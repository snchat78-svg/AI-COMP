#!/usr/bin/env python3
"""Validate that the SR-6 to SR-10 intake tracker covers every booklet question."""

from __future__ import annotations

import csv
from collections import Counter, defaultdict
from pathlib import Path

TRACKER = Path(
    "docs/sources/manual-paper-intake/"
    "GK_20_DEC_2026_SR6_TO_SR10_QUESTION_TRACKER.csv"
)
EXPECTED = {
    "SR-6": (100, "सामान्य ज्ञान एवं सामान्य विज्ञान"),
    "SR-7": (100, "सामान्य ज्ञान"),
    "SR-8": (150, None),
    "SR-9": (150, None),
    "SR-10": (100, "सामान्य ज्ञान"),
}


def main() -> None:
    with TRACKER.open(encoding="utf-8-sig", newline="") as handle:
        rows = list(csv.DictReader(handle))

    assert len(rows) == 600, f"Expected 600 question rows, found {len(rows)}"
    by_source: dict[str, list[dict[str, str]]] = defaultdict(list)
    ids = [row["candidate_id"] for row in rows]
    assert len(ids) == len(set(ids)), "Duplicate candidate_id found"

    for row in rows:
        source = row["source_id"]
        assert source in EXPECTED, f"Unexpected source ID: {source}"
        by_source[source].append(row)
        number = int(row["question_number"])
        assert row["candidate_id"] == f"GK20DEC26-{source}-Q{number:03d}"
        assert len(row["source_sha256"]) == 64
        assert row["source_file"]
        assert row["review_status"] == "NEEDS_REVIEW"
        assert row["previous_paper_app_status"] == "NOT_IMPORTED"

        if source == "SR-8":
            expected_group = "सामान्य ज्ञान" if number <= 40 else "विषय ज्ञान"
            expected_subject = (
                "सामान्य ज्ञान"
                if number <= 40
                else "आयुर्वेद — प्रसूति तंत्र एवं स्त्री रोग"
            )
            assert row["question_group"] == expected_group
            assert row["subject_hint"] == expected_subject
        elif source == "SR-9":
            expected_group = "सामान्य ज्ञान" if number <= 50 else "विषय ज्ञान"
            expected_subject = "सामान्य ज्ञान" if number <= 50 else "रसायन विज्ञान"
            assert row["question_group"] == expected_group
            assert row["subject_hint"] == expected_subject

    for source, (expected_count, all_subject) in EXPECTED.items():
        source_rows = by_source[source]
        numbers = sorted(int(row["question_number"]) for row in source_rows)
        assert len(source_rows) == expected_count, (
            f"{source}: expected {expected_count} rows, found {len(source_rows)}"
        )
        assert numbers == list(range(1, expected_count + 1)), (
            f"{source}: missing or repeated question numbers"
        )
        if all_subject:
            assert all(row["subject_hint"] == all_subject for row in source_rows)

    print("PASS: 600 unique question IDs; all SR-6 to SR-10 booklet numbers are covered.")
    print("PASS: SR-8 40/110 and SR-9 50/100 GK/subject splits are correct.")
    print("NOTE: This tracker is an intake checklist, not learner-facing question content.")


if __name__ == "__main__":
    main()
