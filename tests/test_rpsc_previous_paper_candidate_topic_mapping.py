from __future__ import annotations

import json
import re
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
CATALOGUE = ROOT / "database/migrations/0020_phase6_53_starter_topic_catalogue.sql"
NEW_TOPICS = ROOT / "database/migrations/0040_phase6_57_seed_rpsc_previous_paper_topics.sql"
SENIOR = ROOT / "docs/sources/manual-paper-intake/RPSC_SENIOR_TEACHER_2025_GK_GROUP_D_TOPICWISE_CANDIDATES.json"
JLO = ROOT / "docs/sources/manual-paper-intake/RPSC_JLO_2025_PAPER_IV_TOPICWISE_CANDIDATES.json"
MOBILE_ASSET = ROOT / "apps/mobile/assets/question_bank/rpsc_previous_year_question_candidates.json"

CONCEPT_ROW = re.compile(
    r"\('((?:catalog\.)[^']+)',\s*'((?:[^']|'')*)',\s*"
    r"'((?:[^']|'')*)',\s*'((?:[^']|'')*)',\s*'((?:[^']|'')*)'\)"
)


def _concepts(path: Path) -> dict[str, tuple[str, str, str]]:
    sql = path.read_text(encoding="utf-8")
    return {
        match.group(1): tuple(value.replace("''", "'") for value in match.groups()[2:5])
        for match in CONCEPT_ROW.finditer(sql)
    }


def _records() -> tuple[list[dict], list[dict]]:
    senior = json.loads(SENIOR.read_text(encoding="utf-8"))["records"]
    jlo = json.loads(JLO.read_text(encoding="utf-8"))["records"]
    return senior, jlo


def test_all_250_source_questions_have_canonical_subject_topic_subtopic_mappings() -> None:
    seeded = _concepts(CATALOGUE) | _concepts(NEW_TOPICS)
    senior, jlo = _records()
    records = senior + jlo

    assert len(senior) == 100
    assert len(jlo) == 150
    assert len(records) == 250
    for row in records:
        concept_id = row["canonical_concept_id"]
        assert concept_id in seeded, row["record_id"]
        assert (
            row["canonical_subject"],
            row["canonical_topic"],
            row["canonical_subtopic"],
        ) == seeded[concept_id], row["record_id"]
        assert row["canonical_mapping_status"] == "NEEDS_INDEPENDENT_TOPIC_REVIEW"
        assert all(related in seeded for related in row.get("related_concept_ids", []))
        assert row["canonical_concept_id"] not in row.get("related_concept_ids", [])
        assert row["candidate_status"] == "NEEDS_REVIEW"
        assert row["previous_year_paper_lane"] == (
            "CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM"
        )
        assert row["live_database_write"] is False


def test_mobile_candidate_asset_is_a_complete_projection_of_both_source_ledgers() -> None:
    senior, jlo = _records()
    rows = senior + jlo
    payload = json.loads(MOBILE_ASSET.read_text(encoding="utf-8"))
    items = payload["items"]
    by_id = {item["candidate_id"]: item for item in items}

    assert payload["candidate_count"] == 250
    assert payload["review_status"] == "NEEDS_REVIEW"
    assert payload["live_database_write"] is False
    assert len(by_id) == 250
    assert set(by_id) == {row["record_id"] for row in rows}

    for row in rows:
        item = by_id[row["record_id"]]
        assert item["concept_id"] == row["canonical_concept_id"]
        assert item["question_text_hi"] == row["question_text_hi"]
        assert len(item["options_hi"]) == 4
        assert item["model_key_option_number"] == row["answer_option_number"]
        assert item["review_status"] == "NEEDS_REVIEW"
        assert item["previous_year_paper_lane"] == (
            "CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM"
        )
        assert item["live_database_write"] is False


def test_english_section_keeps_original_text_and_hindi_display_options() -> None:
    payload = json.loads(MOBILE_ASSET.read_text(encoding="utf-8"))
    english = [
        item for item in payload["items"]
        if item.get("original_question_text_en")
    ]

    assert len(english) == 75
    assert all(len(item.get("options_en", [])) == 4 for item in english)
    assert all(len(item["options_hi"]) == 4 for item in english)


def test_chhatris_concept_is_not_filled_with_unrelated_paper_questions() -> None:
    payload = json.loads(MOBILE_ASSET.read_text(encoding="utf-8"))
    concept_id = (
        "catalog.rajasthan_art_and_culture_architecture_and_heritage_cenotaphs_and_chhatris"
    )

    assert not any(item["concept_id"] == concept_id for item in payload["items"])
