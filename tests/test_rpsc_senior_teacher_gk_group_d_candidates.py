from __future__ import annotations

import json
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "docs/sources/manual-paper-intake/RPSC_SENIOR_TEACHER_2025_GK_GROUP_D_TOPICWISE_CANDIDATES.json"
NOTE = ROOT / "docs/study-notes/hindi/RPSC_SENIOR_TEACHER_2025_GK_GROUP_D_TOPICWISE_QA.md"
EXPECTED_OPTIONS = [4,3,1,3,4,3,4,1,2,3,4,2,4,3,3,1,1,4,1,4,4,2,4,1,1,2,1,3,4,2,2,3,3,4,4,2,1,3,2,4,3,3,3,3,1,4,4,3,3,4,4,4,2,2,2,2,3,3,2,2,3,2,2,4,1,1,3,2,2,2,3,3,4,3,2,4,4,3,3,2,1,3,2,2,3,1,2,1,4,3,2,1,1,4,1,3,4,3,4,1]
PAGE_RANGES = (
    (1, 3, 2), (4, 7, 3), (8, 10, 4), (11, 14, 5), (15, 18, 6),
    (19, 21, 7), (22, 23, 8), (24, 27, 9), (28, 31, 10), (32, 35, 11),
    (36, 38, 12), (39, 40, 13), (41, 43, 14), (44, 46, 15), (47, 50, 16),
    (51, 55, 17), (56, 58, 18), (59, 61, 19), (62, 64, 20), (65, 66, 21),
    (67, 68, 22), (69, 70, 23), (71, 73, 24), (74, 76, 25), (77, 80, 26),
    (81, 83, 27), (84, 88, 28), (89, 93, 29), (94, 97, 30), (98, 100, 31),
)
DISPUTED = {19, 37, 38, 63, 65}
OFFICIAL_MODEL_KEY_URL = "https://rpsc.rajasthan.gov.in/Static/AnswerKeys/D8FE7ACF-8861-4A28-996F-30792DAF420D.pdf"
OFFICIAL_MODEL_KEY_STATUS = "OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL"


def page_for(question_number: int) -> int:
    return next(page for first, last, page in PAGE_RANGES if first <= question_number <= last)


def load():
    payload = json.loads(DATA.read_text(encoding="utf-8"))
    return payload, payload["records"]


def test_all_100_questions_are_unique_and_topic_mapped_in_hindi():
    payload, rows = load()
    assert len(rows) == 100
    assert {r["question_number"] for r in rows} == set(range(1, 101))
    assert len({r["record_id"] for r in rows}) == 100
    for r in rows:
        assert r["subject_group"].strip()
        assert r["topic"].strip()
        assert r["subtopic"].strip()
        assert r["question_summary_hi"].strip()
        assert r["question_text_hi"].strip()
        assert len(r["options_hi"]) == 4
        assert [option["key"] for option in r["options_hi"]] == ["1", "2", "3", "4"]
        assert all(option["text"].strip() for option in r["options_hi"])
        assert r["source_reference"].startswith(
            "RPSC Senior Teacher (Secondary Education Department) Competitive Examination 2025"
        )
        assert f"प्रश्न {r['question_number']}" in r["source_reference"]
        assert f"PDF पृष्ठ {r['paper_pdf_page']}" in r["source_reference"]
        assert r["question_text_status"] == "VISUALLY_TRANSCRIBED_NEEDS_INDEPENDENT_REVIEW"
        assert r["options_text_status"] == "VISUALLY_TRANSCRIBED_NEEDS_INDEPENDENT_REVIEW"
        assert r["answer_in_hindi"].strip()
        assert r["solution_hi"].strip()
        assert r["paper_pdf_page"] == page_for(r["question_number"])
        assert r["candidate_status"] == "NEEDS_REVIEW"
        assert r["solution_status"] == "AI_SOLUTION_DRAFT_NEEDS_SUBJECT_REVIEW"
        assert r["live_database_write"] is False
        assert r["previous_year_paper_lane"] == "CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM"
    assert payload["paper"]["question_count"] == 100
    assert payload["paper"]["pdf_page_count"] == 32
    assert payload["handling"]["live_database_write"] == "NO LIVE DATABASE WRITE"
    q100 = next(row for row in rows if row["question_number"] == 100)
    assert q100["answer_consistency_status"] == "NEEDS_REVIEW_MODEL_KEY_OPTION_TEXT_CONFLICT"
    assert "ANSWER_TEXT_DOES_NOT_MATCH_KEYED_OPTION" in q100["content_review_flags"]


def test_answer_option_sequence_matches_official_rpsc_model_key():
    payload, rows = load()
    assert len(EXPECTED_OPTIONS) == 100
    assert payload["key_evidence"]["primary_official_key_url"] == OFFICIAL_MODEL_KEY_URL
    assert payload["key_evidence"]["official_key_comparison"] == {
        "questions_compared": 100,
        "matching_answer_options": 100,
        "mismatches": 0,
        "deleted_question_entries": 0,
        "result": "ALL_100_OPTIONS_MATCH_CANDIDATE_LEDGER",
    }
    assert payload["key_evidence"]["resolved_reproduction_conflicts"] == sorted(DISPUTED)
    assert payload["key_evidence"]["related_solution_disagreements"] == [2, 14, 83]
    assert payload["key_evidence"]["status"] == (
        "OFFICIAL_RPSC_MODEL_KEY_CONFIRMED; FINAL_KEY_NOT_CONFIRMED_IN_THIS_REVIEW"
    )
    for n, expected in enumerate(EXPECTED_OPTIONS, start=1):
        row = rows[n - 1]
        assert row["answer_option_number"] == expected, n
        assert row["answer_option_label"] == f"विकल्प {expected}", n
        assert row["answer_key_source_url"] == OFFICIAL_MODEL_KEY_URL, n
        assert row["answer_key_status"] == OFFICIAL_MODEL_KEY_STATUS, n
        assert row["answer_key_verification_note"], n
        assert row["candidate_status"] == "NEEDS_REVIEW", n
        assert row["solution_status"] == "AI_SOLUTION_DRAFT_NEEDS_SUBJECT_REVIEW", n
        if n in DISPUTED:
            assert row["alternative_answer_option_reported"] is not None
            assert "Resolved at model-key level" in row["source_dispute_note"]
        else:
            assert row["alternative_answer_option_reported"] is None


def test_hindi_note_covers_all_questions_and_keeps_review_guardrails():
    note = NOTE.read_text(encoding="utf-8")
    assert note.count("### प्रश्न ") == 100
    assert "NEEDS_REVIEW" in note
    assert "learner-facing Previous Exam में import नहीं किया गया" in note
    assert "100/100" in note
    assert "D8FE7ACF-8861-4A28-996F-30792DAF420D.pdf" in note
    for n in range(1, 101):
        assert f"### प्रश्न {n} — PDF पृष्ठ " in note
