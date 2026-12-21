"""No-omission inventory and import-state checks for the 20 Dec SR papers."""

from __future__ import annotations

import csv
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TRACKER = ROOT / "docs/sources/manual-paper-intake/GK_20_DEC_2026_SR6_TO_SR10_QUESTION_TRACKER.csv"

EXPECTED = {"SR-6": 100, "SR-7": 100, "SR-8": 150, "SR-9": 150, "SR-10": 100}


def _rows() -> list[dict[str, str]]:
    with TRACKER.open(encoding="utf-8-sig", newline="") as handle:
        return list(csv.DictReader(handle))


def test_all_600_paper_question_numbers_are_present_once():
    rows = _rows()
    assert len(rows) == 600

    by_source: dict[str, list[dict[str, str]]] = defaultdict(list)
    candidate_ids = []
    for row in rows:
        by_source[row["source_id"]].append(row)
        candidate_ids.append(row["candidate_id"])
        question_number = int(row["question_number"])
        assert row["candidate_id"] == (
            f"GK20DEC26-{row['source_id']}-Q{question_number:03d}"
        )
        assert len(row["source_sha256"]) == 64
        assert row["review_status"] == "NEEDS_REVIEW"

    assert len(candidate_ids) == len(set(candidate_ids)) == 600
    assert set(by_source) == set(EXPECTED)
    for source, expected_count in EXPECTED.items():
        numbers = sorted(int(row["question_number"]) for row in by_source[source])
        assert numbers == list(range(1, expected_count + 1)), source


def test_mixed_paper_section_splits_are_preserved():
    by_source: dict[str, list[dict[str, str]]] = defaultdict(list)
    for row in _rows():
        by_source[row["source_id"]].append(row)

    assert all(
        row["question_group"] == ("सामान्य ज्ञान" if int(row["question_number"]) <= 40 else "विषय ज्ञान")
        for row in by_source["SR-8"]
    )
    assert all(
        row["question_group"] == ("सामान्य ज्ञान" if int(row["question_number"]) <= 50 else "विषय ज्ञान")
        for row in by_source["SR-9"]
    )


def test_every_sr8_question_has_a_pdf_page_and_only_first_40_are_imported():
    sr8 = [row for row in _rows() if row["source_id"] == "SR-8"]
    assert len(sr8) == 150
    assert all(row["pdf_page"].isdigit() for row in sr8)

    imported = [row for row in sr8 if row["previous_paper_app_status"] == "IMPORTED_TO_REVIEW_ONLY_LOCAL_CANDIDATE_ASSET"]
    assert len(imported) == 40
    assert {int(row["question_number"]) for row in imported} == set(range(1, 41))
    assert all(row["previous_paper_app_status"] == "NOT_IMPORTED" for row in sr8 if int(row["question_number"]) >= 41)

    other_sources = [row for row in _rows() if row["source_id"] != "SR-8"]
    assert all(row["previous_paper_app_status"] == "NOT_IMPORTED" for row in other_sources)
