from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ASSET = ROOT / "apps/mobile/assets/question_bank/rajasthan_ko_jano_class10_part2_chapter5_drafts.json"
CATALOGUE = ROOT / "apps/mobile/assets/question_bank/rajasthan_offline_catalogue.json"
EXPECTED_SHA256 = "4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb"


def test_class10_part2_chapter5_drafts_have_complete_source_provenance():
    payload = json.loads(ASSET.read_text(encoding="utf-8"))
    rows = payload["items"]
    assert len(rows) == 104
    ids = [row["one_liner_id"] for row in rows]
    assert ids == [f"RKJ10P2-{number}" for number in range(261, 365)]
    assert len(set(ids)) == len(ids)
    assert payload["source_sha256"] == EXPECTED_SHA256
    assert payload["pdf_page_range"] == [44, 59]
    assert payload["printed_page_range"] == [38, 53]
    for row in rows:
        assert row["chapter_number"] == 5
        assert row["language_code"] == "hi"
        assert row["verification_status"] == "NEEDS_REVIEW"
        assert row["question_text"].endswith("?")
        assert row["answer_text"].strip()
        assert row["source_file_sha256"] == EXPECTED_SHA256
        assert row["source_url"].startswith("https://")
        assert "PDF पृ." in row["source_evidence"]
        assert "मुद्रित पृ." in row["source_evidence"]
        assert row["pdf_page_number"] == row["printed_page"] + 6
        assert 38 <= row["printed_page"] <= 53
        assert 44 <= row["pdf_page_number"] <= 59


def test_class10_part2_chapter5_concepts_exist_in_offline_catalogue():
    payload = json.loads(ASSET.read_text(encoding="utf-8"))
    catalogue = json.loads(CATALOGUE.read_text(encoding="utf-8"))
    known = {
        concept["concept_id"]
        for subject in catalogue["subjects"]
        for topic in subject["topic_groups"]
        for concept in topic["subtopics"]
    }
    assert all(row["concept_id"] in known for row in payload["items"])
    assert len({row["concept_id"] for row in payload["items"]}) >= 15


def test_class10_part2_chapter5_question_stems_are_unique():
    payload = json.loads(ASSET.read_text(encoding="utf-8"))
    normalized = [
        "".join(ch for ch in row["question_text"].casefold() if ch.isalnum())
        for row in payload["items"]
    ]
    assert len(normalized) == len(set(normalized))
