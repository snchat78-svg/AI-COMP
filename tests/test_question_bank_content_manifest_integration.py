from __future__ import annotations

import os
from pathlib import Path

import pytest
from fastapi.testclient import TestClient

from ai_comp.api.app import create_postgres_app
from ai_comp.database.connection import connect_postgres
from ai_comp.database.migrations import MigrationRunner


pytestmark = pytest.mark.integration


def test_question_bank_content_manifest_executes_against_postgres():
    dsn = os.getenv("AI_COMP_DATABASE_URL", "").strip()
    if not dsn:
        pytest.skip("AI_COMP_DATABASE_URL is not configured")

    migrations_dir = Path(__file__).resolve().parents[1] / "database" / "migrations"
    with connect_postgres(dsn) as connection:
        MigrationRunner(migrations_dir).apply(connection)

    app = create_postgres_app(
        dsn=dsn,
        learner_identity_provider=lambda _request: "manifest-integration-learner",
    )
    client = TestClient(app)
    response = client.get(
        "/api/v1/learners/manifest-integration-learner/question-bank/content-manifest"
    )

    assert response.status_code == 200, response.text
    payload = response.json()
    assert payload["schema_version"] == 1
    assert len(payload["revision"]) == 64
    assert all(character in "0123456789abcdef" for character in payload["revision"])
    assert payload["topic_count"] >= 0
    assert payload["verified_one_liner_count"] >= 0
    assert payload["review_pending_one_liner_count"] >= 0
    assert payload["content_delta_revision"] >= 0


def test_question_bank_content_delta_executes_against_postgres():
    dsn = os.getenv("AI_COMP_DATABASE_URL", "").strip()
    if not dsn:
        pytest.skip("AI_COMP_DATABASE_URL is not configured")

    migrations_dir = Path(__file__).resolve().parents[1] / "database" / "migrations"
    with connect_postgres(dsn) as connection:
        MigrationRunner(migrations_dir).apply(connection)

    from hashlib import sha256
    from uuid import uuid4

    one_liner_id = f"delta-integration-{uuid4().hex}"
    content_hash = sha256(one_liner_id.encode("utf-8")).hexdigest()
    with connect_postgres(dsn) as connection:
        concept = connection.execute(
            "SELECT concept_id FROM concepts ORDER BY concept_id LIMIT 1"
        ).fetchone()
        if concept is None:
            pytest.skip("No canonical concepts exist for the delta integration fixture")
        connection.execute(
            """
            INSERT INTO question_bank_one_liners (
                one_liner_id, concept_id, question_text, answer_text,
                language_code, source_evidence, verification_status,
                importance_score, content_hash
            )
            VALUES (%s, %s, 'Integration test question?', 'Test answer',
                    'hi', 'synthetic integration fixture', 'NEEDS_REVIEW',
                    0.5, %s)
            """,
            (one_liner_id, concept[0], content_hash),
        )
        assigned = connection.execute(
            """
            SELECT content_delta_revision
            FROM question_bank_one_liners
            WHERE one_liner_id = %s
            """,
            (one_liner_id,),
        ).fetchone()
        assert assigned is not None and assigned[0] > 0

    app = create_postgres_app(
        dsn=dsn,
        learner_identity_provider=lambda _request: "delta-integration-learner",
    )
    client = TestClient(app)
    response = client.get(
        "/api/v1/learners/delta-integration-learner/question-bank/content-delta",
        params={"limit": 1},
    )

    assert response.status_code == 200, response.text
    payload = response.json()
    assert payload["schema_version"] == 1
    assert isinstance(payload["items"], list)
    assert len(payload["items"]) <= 1
    assert payload["pagination"]["limit"] == 1
    assert payload["pagination"]["returned"] == len(payload["items"])
    assert isinstance(payload["pagination"]["has_more"], bool)
    if payload["items"]:
        item = payload["items"][0]
        assert item["one_liner_id"]
        assert item["verification_status"]
        assert item["updated_at"]
        assert item["content_delta_revision"] >= 0
        if item["verification_status"] == "VERIFIED":
            assert item["question_text"]
            assert item["answer_text"]
        else:
            assert "question_text" not in item
            assert "answer_text" not in item
