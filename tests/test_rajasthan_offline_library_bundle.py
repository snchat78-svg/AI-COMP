from __future__ import annotations

import json
import unicodedata
from collections import Counter
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
ASSETS = ROOT / "apps" / "mobile" / "assets" / "question_bank"


def _normalise(value: str) -> str:
    return " ".join(unicodedata.normalize("NFKC", value).casefold().split())


def _bundle():
    history = json.loads((ASSETS / "rajasthan_history_chapter_2_drafts.json").read_text(encoding="utf-8"))
    parallel = json.loads((ASSETS / "rajasthan_parallel_subjects_drafts.json").read_text(encoding="utf-8"))
    catalogue = json.loads((ASSETS / "rajasthan_offline_catalogue.json").read_text(encoding="utf-8"))
    return history, parallel["items"], catalogue


def test_rajasthan_offline_bundle_has_five_subjects_137_concepts_and_499_candidates():
    history, parallel, catalogue = _bundle()
    assert len(history) == 398
    assert len(parallel) == 101
    assert len(history) + len(parallel) == 499
    assert [subject["subject_label"] for subject in catalogue["subjects"]] == [
        "राजस्थान इतिहास",
        "राजस्थान भूगोल",
        "राजस्थान राजव्यवस्था एवं प्रशासन",
        "राजस्थान कला एवं संस्कृति",
        "राजस्थान अर्थव्यवस्था",
    ]
    concepts = [
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    ]
    assert len(concepts) == 137
    assert len(concepts) == len(set(concepts))


def test_all_offline_candidates_are_hindi_source_attributed_and_review_pending():
    history, parallel, _ = _bundle()
    items = [*history, *parallel]
    assert len({item["one_liner_id"] for item in items}) == 499
    for item in items:
        assert item["language_code"] == "hi", item["one_liner_id"]
        assert item["verification_status"] == "NEEDS_REVIEW", item["one_liner_id"]
        assert item["question_text"].strip(), item["one_liner_id"]
        assert item["answer_text"].strip(), item["one_liner_id"]
        assert item["source_url"].startswith("https://"), item["one_liner_id"]
        assert item["source_evidence"].strip(), item["one_liner_id"]


def test_offline_bundle_has_no_exact_normalised_duplicate_question_stems():
    history, parallel, _ = _bundle()
    items = [*history, *parallel]
    stems = [_normalise(item["question_text"]) for item in items]
    assert len(stems) == 499
    assert len(stems) == len(set(stems))


def test_every_candidate_and_cross_reference_resolves_to_the_master_catalogue():
    history, parallel, catalogue = _bundle()
    concepts = {
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    }
    for item in [*history, *parallel]:
        assert item["concept_id"] in concepts, item["one_liner_id"]
        for related_id in item.get("related_concept_ids", []):
            assert related_id in concepts, item["one_liner_id"]


def test_parallel_subject_draft_counts_match_the_five_subject_dashboard():
    _, parallel, _ = _bundle()
    counts = Counter(item["subject"] for item in parallel)
    assert counts == {
        "राजस्थान भूगोल": 40,
        "राजस्थान राजव्यवस्था एवं प्रशासन": 29,
        "राजस्थान कला एवं संस्कृति": 12,
        "राजस्थान अर्थव्यवस्था": 20,
    }


def test_assembly_candidates_use_their_matching_official_source_pages():
    _, parallel, _ = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}
    assert items["RPO-001"]["source_url"].endswith("/Introduction.aspx")
    assert items["RPO-002"]["source_url"].endswith("/HouseTenure.aspx")
    assert items["RPO-003"]["source_url"].endswith("/Introduction.aspx")
    assert items["RPO-004"]["source_url"].endswith("/HouseTenure.aspx")


def test_2026_11_29_batch_is_hierarchical_source_backed_and_review_pending():
    _, parallel, _ = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}
    expected = {
        "p655_mahi_origin": ("राजस्थान भूगोल", "नदियाँ एवं अपवाह तंत्र", "माही नदी"),
        "p655_mahi_entry": ("राजस्थान भूगोल", "नदियाँ एवं अपवाह तंत्र", "माही नदी"),
        "p655_mahi_perennial_tributary": ("राजस्थान भूगोल", "नदियाँ एवं अपवाह तंत्र", "माही नदी"),
        "p655_mahi_basin_districts": ("राजस्थान भूगोल", "नदियाँ एवं अपवाह तंत्र", "माही नदी"),
        "p655_rla_rules_first_framed": ("राजस्थान राजव्यवस्था एवं प्रशासन", "राज्य सरकार", "राज्य विधानमंडल"),
        "p655_rla_min_sessions": ("राजस्थान राजव्यवस्था एवं प्रशासन", "राज्य सरकार", "राज्य विधानमंडल"),
        "p655_pushkar_kartik_purnima": ("राजस्थान कला एवं संस्कृति", "मेले एवं त्योहार", "पुष्कर मेला"),
        "p655_pushkar_livestock_animals": ("राजस्थान कला एवं संस्कृति", "मेले एवं त्योहार", "पुष्कर मेला"),
        "p655_pushkar_fair_activities": ("राजस्थान कला एवं संस्कृति", "मेले एवं त्योहार", "पुष्कर मेला"),
        "p655_mining_major_minor_minerals": ("राजस्थान अर्थव्यवस्था", "खनिज एवं उद्योग", "खनन अर्थव्यवस्था"),
        "p655_mining_sole_producer": ("राजस्थान अर्थव्यवस्था", "खनिज एवं उद्योग", "खनन अर्थव्यवस्था"),
        "p655_mining_revenue_fy2324": ("राजस्थान अर्थव्यवस्था", "खनिज एवं उद्योग", "खनन अर्थव्यवस्था"),
        "p655_mining_gsdp_share_fy2324": ("राजस्थान अर्थव्यवस्था", "खनिज एवं उद्योग", "खनन अर्थव्यवस्था"),
    }
    assert len(expected) == 13
    for item_id, hierarchy in expected.items():
        item = items[item_id]
        assert (item["subject"], item["topic"], item["subtopic"]) == hierarchy
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"].startswith("https://")
        assert item["source_evidence"].strip()
