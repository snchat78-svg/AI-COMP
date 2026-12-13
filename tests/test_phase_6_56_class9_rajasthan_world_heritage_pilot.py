from __future__ import annotations

import json
import re
from pathlib import Path

from ai_comp.domain.topic_question_bank import OneLinerVerificationStatus, TopicOneLinerQA


MIGRATION_PATH = Path(
    "database/migrations/0039_phase_6_56_class9_rajasthan_world_heritage_pilot.sql"
)
CATALOGUE_MIGRATION_PATH = Path("database/migrations/0020_phase6_53_starter_topic_catalogue.sql")
OFFLINE_CATALOGUE_PATH = Path("apps/mobile/assets/question_bank/rajasthan_offline_catalogue.json")
OFFLINE_QUESTION_PATHS = (
    Path("apps/mobile/assets/question_bank/rajasthan_history_chapter_2_drafts.json"),
    Path("apps/mobile/assets/question_bank/rajasthan_history_parallel_drafts.json"),
    Path("apps/mobile/assets/question_bank/rajasthan_parallel_subjects_drafts.json"),
)


def _seed_rows():
    sql = MIGRATION_PATH.read_text(encoding="utf-8")
    row_pattern = re.compile(
        r"\(\s*'([^']+)',\s*'([^']+)',\s*'((?:''|[^'])*)',\s*'((?:''|[^'])*)',"
        r"\s*'([^']*)',\s*'([^']*)',\s*'((?:''|[^'])*)',\s*'NEEDS_REVIEW',"
        r"\s*([0-9.]+),\s*'([0-9a-f]{64})',\s*NULL\s*\)",
        re.DOTALL,
    )
    rows = []
    for values in row_pattern.findall(sql):
        (
            one_liner_id, concept_id, raw_question, raw_answer, language_code,
            source_url, raw_evidence, importance, stored_hash,
        ) = values
        question_text = raw_question.replace("''", "'")
        answer_text = raw_answer.replace("''", "'")
        source_evidence = raw_evidence.replace("''", "'")
        item = TopicOneLinerQA(
            one_liner_id=one_liner_id,
            concept_id=concept_id,
            question_text=question_text,
            answer_text=answer_text,
            language_code=language_code,
            source_url=source_url,
            source_evidence=source_evidence,
            verification_status=OneLinerVerificationStatus.NEEDS_REVIEW,
            importance_score=float(importance),
        )
        rows.append((item, stored_hash))
    return sql, rows


def test_class9_pilot_has_six_valid_pending_source_backed_rows() -> None:
    sql, rows = _seed_rows()
    assert len(rows) == 6
    assert len({item.one_liner_id for item, _ in rows}) == 6
    assert all(item.one_liner_id.startswith("RBSE9-WH-") for item, _ in rows)
    for item, stored_hash in rows:
        assert item.verification_status is OneLinerVerificationStatus.NEEDS_REVIEW
        assert item.source_url and item.source_url.startswith("https://")
        assert item.source_evidence.strip()
        assert len(item.question_text) <= 240
        assert len(item.answer_text) <= 240
        assert item.content_hash == stored_hash
        assert item.reviewed_at is None
    assert "ON CONFLICT (concept_id, language_code, content_hash) DO NOTHING" in sql
    assert "'VERIFIED'" not in sql
    assert "'REJECTED'" not in sql


def test_class9_pilot_uses_only_existing_catalogue_topics() -> None:
    _, rows = _seed_rows()
    sql_catalogue = CATALOGUE_MIGRATION_PATH.read_text(encoding="utf-8")
    offline_catalogue = json.loads(OFFLINE_CATALOGUE_PATH.read_text(encoding="utf-8"))
    existing_concepts = set()
    for subject in offline_catalogue["subjects"]:
        for group in subject["topic_groups"]:
            for subtopic in group["subtopics"]:
                existing_concepts.add(subtopic["concept_id"])
    concept_counts = {}
    for item, _ in rows:
        assert item.concept_id in existing_concepts
        assert f"('{item.concept_id}'" in sql_catalogue
        concept_counts[item.concept_id] = concept_counts.get(item.concept_id, 0) + 1

    assert concept_counts == {
        "catalog.rajasthan_art_and_culture_architecture_and_heritage_hill_forts": 1,
        "catalog.rajasthan_economy_tourism_and_services_heritage_tourism": 4,
        "catalog.rajasthan_geography_climate_and_environment_national_parks_and_sanctuaries": 1,
    }


def test_class9_pilot_has_no_exact_question_stem_duplicates_in_offline_bank() -> None:
    _, rows = _seed_rows()
    existing = []
    for path in OFFLINE_QUESTION_PATHS:
        payload = json.loads(path.read_text(encoding="utf-8"))
        if isinstance(payload, dict):
            existing.extend(payload.get("items", []))
        elif isinstance(payload, list):
            existing.extend(payload)
    existing_stems = {
        (item["concept_id"], " ".join(item["question_text"].casefold().split()))
        for item in existing
    }
    for item, _ in rows:
        stem = " ".join(item.question_text.casefold().split())
        assert (item.concept_id, stem) not in existing_stems
