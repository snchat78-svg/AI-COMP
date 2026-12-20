from __future__ import annotations

import json
import re
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
DATA = (
    ROOT
    / "docs"
    / "sources"
    / "manual-paper-intake"
    / "RPSC_JLO_2025_PAPER_IV_TOPICWISE_CANDIDATES.json"
)
HINDI_NOTE = ROOT / "docs" / "study-notes" / "hindi" / "RPSC_JLO_2025_PAPER_IV_TOPICWISE_QA.md"
ENGLISH_NOTE = ROOT / "docs" / "study-notes" / "english" / "RPSC_JLO_2025_PAPER_IV_TOPICWISE_QA.md"

# RPSC official Paper-IV Model Answer Key, issued 2026-08-10, Q1-Q150.
OFFICIAL_MODEL_KEY_OPTIONS = (
    2, 3, 2, 1, 3, 2, 2, 4, 2, 3, 2, 3, 3, 1, 1, 1, 1, 3, 1, 4,
    1, 4, 3, 4, 4, 2, 4, 1, 3, 3, 2, 1, 2, 1, 4, 3, 1, 4, 1, 2,
    1, 2, 2, 1, 3, 1, 4, 2, 2, 1, 1, 4, 4, 3, 1, 4, 1, 4, 1, 3,
    4, 1, 4, 1, 2, 1, 3, 2, 3, 1, 2, 2, 3, 4, 3, 2, 4, 2, 4, 4,
    2, 3, 4, 1, 3, 4, 1, 3, 2, 4, 2, 2, 2, 1, 4, 3, 3, 4, 2, 2,
    4, 3, 1, 2, 4, 2, 2, 1, 1, 1, 3, 2, 1, 2, 4, 2, 3, 4, 4, 2,
    4, 3, 3, 4, 2, 4, 4, 1, 4, 4, 3, 4, 3, 3, 3, 1, 3, 3, 4, 4,
    1, 1, 2, 4, 1, 2, 3, 1, 1, 2,
)

def _records() -> tuple[dict, list[dict]]:
    payload = json.loads(DATA.read_text(encoding="utf-8"))
    return payload, payload["records"]


def _pdf_page(question_number: int) -> int:
    ranges = (
        (1, 8, 2), (9, 16, 3), (17, 24, 4), (25, 31, 5),
        (32, 39, 6), (40, 46, 7), (47, 53, 8), (54, 60, 9),
        (61, 67, 10), (68, 75, 11), (76, 80, 12), (81, 86, 13),
        (87, 92, 14), (93, 99, 15), (100, 106, 16), (107, 113, 17),
        (114, 119, 18), (120, 125, 19), (126, 131, 20),
        (132, 139, 21), (140, 145, 22), (146, 150, 23),
    )
    return next(page for first, last, page in ranges if first <= question_number <= last)


def test_paper_has_150_unique_topic_mapped_questions_split_by_language() -> None:
    payload, records = _records()
    assert len(records) == 150
    assert {row["question_number"] for row in records} == set(range(1, 151))
    assert sum(row["language"] == "Hindi" for row in records) == 75
    assert sum(row["language"] == "English" for row in records) == 75
    assert len({row["record_id"] for row in records}) == 150
    for row in records:
        assert row["question_text_hi"].strip()
        assert len(row["options_hi"]) == 4
        assert [option["key"] for option in row["options_hi"]] == ["1", "2", "3", "4"]
        assert all(option["text"].strip() for option in row["options_hi"])
        assert row["source_reference"].startswith(
            "RPSC Junior Legal Officer (JDA Department) Competitive Examination 2025"
        )
        assert f"प्रश्न {row['question_number']}" in row["source_reference"]
        assert f"PDF पृष्ठ {row['paper_pdf_page']}" in row["source_reference"]
        assert row["candidate_status"] == "NEEDS_REVIEW"
        assert row["previous_year_paper_lane"] == "CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM"
        assert row["live_database_write"] is False
        assert row["question_text_status"].startswith("VISUALLY_TRANSCRIBED")
        assert row["options_text_status"].startswith("VISUALLY_TRANSCRIBED")
        if row["language"] == "English":
            assert row["question_text_en"].strip()
            assert len(row["options_en"]) == 4
            assert row["question_display_policy"] == "PRESERVE_ENGLISH_TEST_TEXT_AND_OPTIONS_WITH_HINDI_TRANSLATION"
    assert all(row["canonical_concept_id"].startswith("catalog.") for row in records)
    assert payload["handling"]["data_lane"].rstrip(".") == (
        "Previous Year Paper candidate records; separate from One-Liner Q&A drafts"
    )
    assert payload["handling"]["live_database"] == "NO LIVE DATABASE WRITE"


def test_every_answer_matches_the_rpsc_official_model_key_and_has_page_provenance() -> None:
    _, records = _records()
    records_by_number = {row["question_number"]: row for row in records}
    assert len(OFFICIAL_MODEL_KEY_OPTIONS) == 150
    for number, expected_option in enumerate(OFFICIAL_MODEL_KEY_OPTIONS, start=1):
        row = records_by_number[number]
        assert row["answer_option_number"] == expected_option, number
        assert row["paper_pdf_page"] == _pdf_page(number), number
        assert row["answer_key_status"] == "MODEL_KEY_ONLY_FINAL_KEY_NOT_LOCATED"
        assert row["answer_key_url"].startswith("https://rpsc.rajasthan.gov.in/")
        assert row["paper_page_url"].endswith(f"#page={_pdf_page(number)}")
        assert row["paper_reference"].endswith(f"PDF p.{_pdf_page(number)}")
        assert row["question_summary_hi"].strip(), number
        assert row["answer_in_hindi"].strip(), number
        assert re.search(r"[\u0900-\u097F]", row["answer_in_hindi"]), number
        if row["language"] == "English":
            selected_hindi_option = row["options_hi"][expected_option - 1]["text"]
            assert row["answer_in_hindi"] == f"विकल्प {expected_option} — {selected_hindi_option}", number
            assert row["answer_model_key_text_original"].strip(), number


def test_proposed_taxonomy_nodes_are_not_misrepresented_as_live_concepts() -> None:
    _, records = _records()
    proposed = {
        row["canonical_concept_id"]
        for row in records
        if row["taxonomy_status"] == "SEEDED_IN_MIGRATION_0040_NOT_LIVE_APPLIED"
    }
    assert proposed == {
        "catalog.hindi_grammar_avyay",
        "catalog.hindi_usage_and_literature_punctuation_marks",
        "catalog.hindi_vocabulary_technical_terminology",
        "catalog.english_grammar_determiners",
    }
    assert all(
        row["taxonomy_status"] == "SEEDED_IN_MIGRATION_0040_NOT_LIVE_APPLIED"
        for row in records
        if row["canonical_concept_id"] in proposed
    )


def test_hindi_and_english_notes_cover_all_questions_with_paper_and_key_links() -> None:
    _, records = _records()
    for path, language in ((HINDI_NOTE, "Hindi"), (ENGLISH_NOTE, "English")):
        note = path.read_text(encoding="utf-8")
        expected = [row for row in records if row["language"] == language]
        assert note.count("### प्रश्न ") == len(expected)
        assert note.count("RPSC official Model Answer Key") >= len(expected)
        for row in expected:
            assert f"### प्रश्न {row['question_number']} — PDF पृष्ठ {row['paper_pdf_page']}" in note
