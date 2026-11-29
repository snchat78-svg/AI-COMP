from __future__ import annotations

import base64
import hashlib
import json
import re
from datetime import datetime
from http import HTTPStatus

from fastapi import APIRouter, Request
from starlette.responses import Response

from ai_comp.api.preparation_guidance_routes import (
    _authenticated_learner_or_error,
    _json_response,
)

router = APIRouter(prefix="/api/v1/learners", tags=["question-bank-content"])

_CONTENT_MANIFEST_SQL = """
SELECT
    (SELECT COUNT(*)::INTEGER FROM concepts) AS topic_count,
    (
        SELECT COUNT(*)::INTEGER
        FROM question_bank_one_liners
        WHERE verification_status = 'VERIFIED'
    ) AS verified_one_liner_count,
    (
        SELECT COUNT(*)::INTEGER
        FROM question_bank_one_liners
        WHERE verification_status IN ('DRAFT', 'NEEDS_REVIEW')
    ) AS review_pending_one_liner_count,
    (
        SELECT MD5(COALESCE(
            STRING_AGG(
                CONCAT_WS(CHR(31), concept_id, label, subject, topic, subtopic),
                CHR(30) ORDER BY concept_id
            ),
            ''
        ))
        FROM concepts
    ) AS catalogue_revision,
    (
        SELECT MD5(COALESCE(
            STRING_AGG(
                CONCAT_WS(CHR(31), one_liner_id, content_hash, updated_at::TEXT),
                CHR(30) ORDER BY one_liner_id
            ),
            ''
        ))
        FROM question_bank_one_liners
        WHERE verification_status = 'VERIFIED'
    ) AS published_questions_revision,
    (
        SELECT COALESCE(MAX(content_delta_revision), 0)::BIGINT
        FROM question_bank_one_liners
    ) AS content_delta_revision
"""

_CONTENT_DELTA_SQL = """
SELECT
    content_delta_revision,
    one_liner_id,
    concept_id,
    question_text,
    answer_text,
    language_code,
    source_url,
    source_evidence,
    verification_status,
    importance_score,
    updated_at
FROM question_bank_one_liners
WHERE (
    %s::BIGINT IS NULL
    OR (content_delta_revision, one_liner_id) > (%s::BIGINT, %s)
)
ORDER BY content_delta_revision, one_liner_id
LIMIT %s
"""


def _non_negative_count(value: object) -> int:
    if isinstance(value, bool) or not isinstance(value, int) or value < 0:
        raise ValueError("content manifest count is invalid")
    return value


def _digest(value: object) -> str:
    if not isinstance(value, str) or re.fullmatch(r"[0-9a-f]{32}", value) is None:
        raise ValueError("content manifest digest is invalid")
    return value


def _encode_delta_cursor(delta_revision: int, one_liner_id: str) -> str:
    if isinstance(delta_revision, bool) or not isinstance(delta_revision, int) or delta_revision < 0:
        raise ValueError("content delta revision is invalid")
    payload = json.dumps(
        {"v": 2, "delta_revision": delta_revision, "one_liner_id": one_liner_id},
        separators=(",", ":"),
        sort_keys=True,
    ).encode("utf-8")
    return base64.urlsafe_b64encode(payload).decode("ascii").rstrip("=")


def _decode_delta_cursor(cursor: str | None) -> tuple[int | None, str]:
    if cursor is None:
        return None, ""
    if not isinstance(cursor, str) or not cursor or len(cursor) > 2048:
        raise ValueError("content delta cursor is invalid")
    try:
        padded = cursor + ("=" * (-len(cursor) % 4))
        payload = json.loads(base64.urlsafe_b64decode(padded.encode("ascii")))
    except (ValueError, UnicodeError, json.JSONDecodeError) as exc:
        raise ValueError("content delta cursor is invalid") from exc
    if (
        not isinstance(payload, dict)
        or set(payload) != {"v", "delta_revision", "one_liner_id"}
        or payload.get("v") != 2
        or isinstance(payload.get("delta_revision"), bool)
        or not isinstance(payload.get("delta_revision"), int)
        or payload["delta_revision"] < 0
        or not isinstance(payload.get("one_liner_id"), str)
        or len(payload["one_liner_id"]) > 128
    ):
        raise ValueError("content delta cursor is invalid")
    return payload["delta_revision"], payload["one_liner_id"]

def _iso_timestamp(value: object) -> str:
    if isinstance(value, datetime):
        parsed = value
    elif isinstance(value, str):
        parsed = datetime.fromisoformat(value)
    else:
        raise ValueError("content delta timestamp is invalid")
    if parsed.tzinfo is None or parsed.utcoffset() is None:
        raise ValueError("content delta timestamp must include a timezone")
    return parsed.isoformat()


@router.get(
    "/{learner_id}/question-bank/content-manifest",
    name="get_question_bank_content_manifest",
)
def get_question_bank_content_manifest(learner_id: str, request: Request) -> Response:
    """Return a stable, authenticated revision for client-side content sync.

    The published revision includes only independently VERIFIED one-liners.
    Draft/review-pending rows are counted for status displays but never enter
    the published revision.
    """
    _, error = _authenticated_learner_or_error(learner_id, request)
    if error is not None:
        return error

    connection_factory = getattr(request.app.state, "question_bank_connection_factory", None)
    if not callable(connection_factory):
        return _json_response(HTTPStatus.SERVICE_UNAVAILABLE, {
            "error": {
                "code": "QUESTION_BANK_NOT_CONFIGURED",
                "message": "The topic question bank is not configured for this server.",
            }
        })

    connection = None
    try:
        connection = connection_factory()
        row = connection.execute(_CONTENT_MANIFEST_SQL).fetchone()
        if row is None or len(row) != 6:
            raise ValueError("content manifest query returned an invalid row")

        topic_count = _non_negative_count(row[0])
        verified_count = _non_negative_count(row[1])
        review_pending_count = _non_negative_count(row[2])
        catalogue_revision = _digest(row[3])
        published_questions_revision = _digest(row[4])
        content_delta_revision = _non_negative_count(row[5])

        revision_material = (
            "ai-comp-content-manifest-v2:"
            f"{catalogue_revision}:{published_questions_revision}:{content_delta_revision}"
        )
        revision = hashlib.sha256(revision_material.encode("ascii")).hexdigest()

        return _json_response(HTTPStatus.OK, {
            "schema_version": 1,
            "revision": revision,
            "catalogue_revision": catalogue_revision,
            "published_questions_revision": published_questions_revision,
            "content_delta_revision": content_delta_revision,
            "topic_count": topic_count,
            "verified_one_liner_count": verified_count,
            "review_pending_one_liner_count": review_pending_count,
        })
    except Exception:
        return _json_response(HTTPStatus.SERVICE_UNAVAILABLE, {
            "error": {
                "code": "QUESTION_BANK_CONTENT_MANIFEST_UNAVAILABLE",
                "message": "Question-bank content revision could not be loaded.",
            }
        })
    finally:
        close = getattr(connection, "close", None)
        if callable(close):
            close()


@router.get(
    "/{learner_id}/question-bank/content-delta",
    name="get_question_bank_content_delta",
)
def get_question_bank_content_delta(
    learner_id: str,
    request: Request,
    cursor: str | None = None,
    limit: int = 100,
) -> Response:
    """Return a bounded, keyset-paginated change feed for one-liner content.

    All review states are returned so clients can remove an item from their
    VERIFIED cache when it is rejected or returned for review. Clients must
    persist only VERIFIED records. A database-assigned revision is used for pagination. A transaction-level
    advisory lock serializes revision assignment until commit, preventing a
    long-running transaction from committing behind a cursor already returned
    to a client. Clients still upsert by one_liner_id.
    """
    _, error = _authenticated_learner_or_error(learner_id, request)
    if error is not None:
        return error
    if not 1 <= limit <= 100:
        return _json_response(HTTPStatus.BAD_REQUEST, {
            "error": {"code": "INVALID_LIMIT", "message": "limit must be between 1 and 100."}
        })
    try:
        cursor_revision, cursor_id = _decode_delta_cursor(cursor)
    except ValueError:
        return _json_response(HTTPStatus.BAD_REQUEST, {
            "error": {"code": "INVALID_CONTENT_DELTA_CURSOR", "message": "The content sync cursor is invalid."}
        })

    connection_factory = getattr(request.app.state, "question_bank_connection_factory", None)
    if not callable(connection_factory):
        return _json_response(HTTPStatus.SERVICE_UNAVAILABLE, {
            "error": {
                "code": "QUESTION_BANK_NOT_CONFIGURED",
                "message": "The topic question bank is not configured for this server.",
            }
        })

    connection = None
    try:
        connection = connection_factory()
        rows = connection.execute(
            _CONTENT_DELTA_SQL,
            (cursor_revision, cursor_revision, cursor_id, limit + 1),
        ).fetchall()
        if not isinstance(rows, (list, tuple)):
            raise ValueError("content delta query returned an invalid page")
        selected = rows[:limit]
        items = []
        for row in selected:
            if len(row) != 11:
                raise ValueError("content delta row has an invalid shape")
            delta_item = {
                "one_liner_id": row[1],
                "verification_status": row[8],
                "updated_at": _iso_timestamp(row[10]),
                "content_delta_revision": _non_negative_count(row[0]),
            }
            # A downgrade is a cache tombstone, not a second way to read drafts.
            # The existing review-pending lane remains the only learner API that
            # returns full NEEDS_REVIEW/DRAFT question text.
            if row[8] == "VERIFIED":
                delta_item.update({
                    "concept_id": row[2],
                    "question_text": row[3],
                    "answer_text": row[4],
                    "language_code": row[5],
                    "source_url": row[6],
                    "source_evidence": row[7],
                    "importance_score": row[9],
                })
            items.append(delta_item)

        has_more = len(rows) > limit
        next_cursor = cursor
        if selected:
            next_cursor = _encode_delta_cursor(
                _non_negative_count(selected[-1][0]),
                selected[-1][1],
            )

        return _json_response(HTTPStatus.OK, {
            "schema_version": 1,
            "items": items,
            "pagination": {
                "limit": limit,
                "returned": len(items),
                "has_more": has_more,
                "next_cursor": next_cursor,
            },
        })
    except Exception:
        return _json_response(HTTPStatus.SERVICE_UNAVAILABLE, {
            "error": {
                "code": "QUESTION_BANK_CONTENT_DELTA_UNAVAILABLE",
                "message": "Question-bank content updates could not be loaded.",
            }
        })
    finally:
        close = getattr(connection, "close", None)
        if callable(close):
            close()


__all__ = ["router"]
