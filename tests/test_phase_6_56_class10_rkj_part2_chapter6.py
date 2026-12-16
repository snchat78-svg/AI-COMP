from __future__ import annotations

import json
import re
from pathlib import Path
import unicodedata

ROOT = Path(__file__).resolve().parents[1]
ASSET = ROOT / "apps/mobile/assets/question_bank/rajasthan_ko_jano_class10_part2_chapter6_drafts.json"
CATALOGUE = ROOT / "apps/mobile/assets/question_bank/rajasthan_offline_catalogue.json"
EXPECTED_SHA256 = "4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb"
PREVIOUS_ASSETS = [
    "rajasthan_history_chapter_2_drafts.json",
    "rajasthan_history_parallel_drafts.json",
    "rajasthan_parallel_subjects_drafts.json",
    "rajasthan_adhyayan_class9_part1_drafts.json",
    "rajasthan_ko_jano_class9_part1_drafts.json",
    "rajasthan_ko_jano_class9_part1_chapters2_8_drafts.json",
    "rajasthan_ko_jano_class10_part2_chapter1_drafts.json",
    "rajasthan_ko_jano_class10_part2_chapter2_drafts.json",
    "rajasthan_ko_jano_class10_part2_chapter2_parallel_drafts.json",
    "rajasthan_ko_jano_class10_part2_chapter3_drafts.json",
    "rajasthan_ko_jano_class10_part2_chapter4_drafts.json",
    "rajasthan_ko_jano_class10_part2_chapter5_drafts.json",
]


def normalized_stem(value: str) -> str:
    value = unicodedata.normalize("NFKC", value).casefold()
    return re.sub(r"[^\w]", "", value, flags=re.UNICODE)


def test_class10_part2_chapter6_drafts_have_complete_source_provenance():
    payload = json.loads(ASSET.read_text(encoding="utf-8"))
    rows = payload["items"]
    assert len(rows) == 124
    ids = [row["one_liner_id"] for row in rows]
    assert ids == [f"RKJ10P2-{number}" for number in range(367, 491)]
    assert len(set(ids)) == len(ids)
    assert payload["source_sha256"] == EXPECTED_SHA256
    assert payload["pdf_page_range"] == [60, 68]
    assert payload["printed_page_range"] == [54, 62]
    assert payload["chapter_number"] == 6
    assert payload["chapter_title"] == "1857 का स्वतंत्रता संग्राम एवं राजस्थान"
    for row in rows:
        assert row["chapter_number"] == 6
        assert row["language_code"] == "hi"
        assert row["verification_status"] == "NEEDS_REVIEW"
        assert row["question_text"].endswith(("?", "।"))
        assert row["answer_text"].strip()
        assert row["source_file_sha256"] == EXPECTED_SHA256
        assert row["source_url"].startswith("https://")
        assert "PDF पृ." in row["source_evidence"]
        assert "मुद्रित पृ." in row["source_evidence"]
        assert row["pdf_page_number"] == row["printed_page"] + 6
        assert 54 <= row["printed_page"] <= 62
        assert 60 <= row["pdf_page_number"] <= 68


def test_class10_part2_chapter6_concepts_exist_in_offline_catalogue():
    payload = json.loads(ASSET.read_text(encoding="utf-8"))
    catalogue = json.loads(CATALOGUE.read_text(encoding="utf-8"))
    concepts = {
        concept["concept_id"]
        for subject in catalogue["subjects"]
        for topic in subject["topic_groups"]
        for concept in topic["subtopics"]
    }
    assert all(row["concept_id"] in concepts for row in payload["items"])
    assert len({row["concept_id"] for row in payload["items"]}) == 10


def test_class10_part2_chapter6_question_stems_are_unique():
    payload = json.loads(ASSET.read_text(encoding="utf-8"))
    stems = [normalized_stem(row["question_text"]) for row in payload["items"]]
    assert len(stems) == len(set(stems))


def test_class10_part2_chapter6_stems_do_not_duplicate_prior_offline_assets():
    payload = json.loads(ASSET.read_text(encoding="utf-8"))
    current = {normalized_stem(row["question_text"]) for row in payload["items"]}
    previous = set()
    prior_rows = 0
    for name in PREVIOUS_ASSETS:
        file_path = ROOT / "apps/mobile/assets/question_bank" / name
        decoded = json.loads(file_path.read_text(encoding="utf-8"))
        rows = decoded if isinstance(decoded, list) else decoded.get("items", [])
        prior_rows += len(rows)
        previous.update(normalized_stem(row["question_text"]) for row in rows)
    assert prior_rows == 2374
    assert current.isdisjoint(previous)


def test_class10_part2_chapter6_taxonomy_labels_match_catalogue():
    payload = json.loads(ASSET.read_text(encoding="utf-8"))
    catalogue = json.loads(CATALOGUE.read_text(encoding="utf-8"))
    mapping = {}
    for subject in catalogue["subjects"]:
        for topic in subject["topic_groups"]:
            for subtopic in topic["subtopics"]:
                mapping[subtopic["concept_id"]] = (
                    subject["subject_label"], topic["topic_name"], subtopic["label"]
                )
    for row in payload["items"]:
        assert (row["subject"], row["topic"], row["subtopic"]) == mapping[row["concept_id"]]
