from __future__ import annotations

import csv
import json
import unicodedata
from collections import Counter
from pathlib import Path

from ai_comp.domain.topic_question_bank import TopicOneLinerQA


ROOT = Path(__file__).resolve().parents[1]
ASSETS = ROOT / "apps" / "mobile" / "assets" / "question_bank"


def _normalise(value: str) -> str:
    return " ".join(unicodedata.normalize("NFKC", value).casefold().split())


def _bundle():
    history = json.loads((ASSETS / "rajasthan_history_chapter_2_drafts.json").read_text(encoding="utf-8"))
    history_parallel = json.loads((ASSETS / "rajasthan_history_parallel_drafts.json").read_text(encoding="utf-8"))
    parallel = json.loads((ASSETS / "rajasthan_parallel_subjects_drafts.json").read_text(encoding="utf-8"))
    catalogue = json.loads((ASSETS / "rajasthan_offline_catalogue.json").read_text(encoding="utf-8"))
    return history, history_parallel, parallel["items"], catalogue


def test_offline_bundle_keeps_five_rajasthan_subjects_plus_india_gs_and_psychology_support():
    history, history_parallel, parallel, catalogue = _bundle()
    assert len(history) == 408
    assert len(history_parallel) == 166
    assert len(parallel) == 1052
    assert len(history) + len(history_parallel) + len(parallel) == 1626
    assert [subject["subject_label"] for subject in catalogue["subjects"][:5]] == [
        "राजस्थान इतिहास",
        "राजस्थान भूगोल",
        "राजस्थान राजव्यवस्था एवं प्रशासन",
        "राजस्थान कला एवं संस्कृति",
        "राजस्थान अर्थव्यवस्था",
    ]
    assert [subject["subject_label"] for subject in catalogue["subjects"][5:]] == [
        "भारत सामान्य अध्ययन",
        "शैक्षिक मनोविज्ञान",
        "हिन्दी भाषा",
        "अंग्रेज़ी भाषा",
        "जनसंपर्क एवं पत्रकारिता",
    ]
    concepts = [
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    ]
    assert len(concepts) == 357
    assert len(concepts) == len(set(concepts))
    supplementary_subtopic_counts = {
        subject["subject_label"]: sum(len(group["subtopics"]) for group in subject["topic_groups"])
        for subject in catalogue["subjects"][5:]
    }
    assert supplementary_subtopic_counts == {
        "भारत सामान्य अध्ययन": 42,
        "शैक्षिक मनोविज्ञान": 12,
        "हिन्दी भाषा": 7,
        "अंग्रेज़ी भाषा": 6,
        "जनसंपर्क एवं पत्रकारिता": 5,
    }


def test_all_offline_candidates_are_hindi_source_attributed_and_review_pending():
    history, history_parallel, parallel, _ = _bundle()
    items = [*history, *history_parallel, *parallel]
    assert len({item["one_liner_id"] for item in items}) == 1626
    for item in items:
        assert item["language_code"] == "hi", item["one_liner_id"]
        assert item["verification_status"] == "NEEDS_REVIEW", item["one_liner_id"]
        assert item["question_text"].strip(), item["one_liner_id"]
        assert item["answer_text"].strip(), item["one_liner_id"]
        assert item["source_url"].startswith("https://"), item["one_liner_id"]
        assert item["source_evidence"].strip(), item["one_liner_id"]


def test_offline_bundle_has_no_exact_normalised_duplicate_question_stems():
    history, history_parallel, parallel, _ = _bundle()
    items = [*history, *history_parallel, *parallel]
    stems = [_normalise(item["question_text"]) for item in items]
    assert len(stems) == 1626
    assert len(stems) == len(set(stems))


def test_every_candidate_and_cross_reference_resolves_to_the_master_catalogue():
    history, history_parallel, parallel, catalogue = _bundle()
    concepts = {
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    }
    for item in [*history, *history_parallel, *parallel]:
        assert item["concept_id"] in concepts, item["one_liner_id"]
        for related_id in item.get("related_concept_ids", []):
            assert related_id in concepts, item["one_liner_id"]


def test_parallel_subject_draft_counts_match_the_five_subject_dashboard():
    _, _, parallel, _ = _bundle()
    counts = Counter(item["subject"] for item in parallel)
    assert counts == {
        "राजस्थान भूगोल": 240,
        "राजस्थान राजव्यवस्था एवं प्रशासन": 217,
        "राजस्थान कला एवं संस्कृति": 412,
        "राजस्थान अर्थव्यवस्था": 158,
        "राजस्थान इतिहास": 25,
    }


def test_assembly_candidates_use_their_matching_official_source_pages():
    _, _, parallel, _ = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}
    assert items["RPO-001"]["source_url"].endswith("/Introduction.aspx")
    assert items["RPO-002"]["source_url"].endswith("/HouseTenure.aspx")
    assert items["RPO-003"]["source_url"].endswith("/Introduction.aspx")
    assert items["RPO-004"]["source_url"].endswith("/HouseTenure.aspx")


def test_2026_11_29_batch_is_hierarchical_source_backed_and_review_pending():
    _, _, parallel, _ = _bundle()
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



def test_2026_11_29_parallel_gap_batch_maps_to_existing_hierarchy_and_trusted_sources():
    _, _, parallel, _ = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}
    expected = {
        "RGEO-030": [
                "राजस्थान भूगोल",
                "झीलें, बाँध एवं नहरें",
                "सांभर झील"
        ],
        "RGEO-031": [
                "राजस्थान भूगोल",
                "झीलें, बाँध एवं नहरें",
                "सांभर झील"
        ],
        "RGEO-032": [
                "राजस्थान भूगोल",
                "झीलें, बाँध एवं नहरें",
                "सांभर झील"
        ],
        "RGEO-033": [
                "राजस्थान भूगोल",
                "झीलें, बाँध एवं नहरें",
                "सांभर झील"
        ],
        "RGEO-034": [
                "राजस्थान भूगोल",
                "झीलें, बाँध एवं नहरें",
                "सांभर झील"
        ],
        "RPO-028": [
                "राजस्थान राजव्यवस्था एवं प्रशासन",
                "स्थानीय स्वशासन",
                "पंचायती राज"
        ],
        "RPO-029": [
                "राजस्थान राजव्यवस्था एवं प्रशासन",
                "स्थानीय स्वशासन",
                "पंचायती राज"
        ],
        "RPO-030": [
                "राजस्थान राजव्यवस्था एवं प्रशासन",
                "स्थानीय स्वशासन",
                "पंचायती राज"
        ],
        "RAC-GAN-001": [
                "राजस्थान कला एवं संस्कृति",
                "मेले एवं त्योहार",
                "गणगौर"
        ],
        "RAC-GAN-002": [
                "राजस्थान कला एवं संस्कृति",
                "मेले एवं त्योहार",
                "गणगौर"
        ],
        "RAC-GAN-003": [
                "राजस्थान कला एवं संस्कृति",
                "मेले एवं त्योहार",
                "गणगौर"
        ],
        "RAC-GAN-004": [
                "राजस्थान कला एवं संस्कृति",
                "मेले एवं त्योहार",
                "गणगौर"
        ],
        "RAC-GAN-005": [
                "राजस्थान कला एवं संस्कृति",
                "मेले एवं त्योहार",
                "गणगौर"
        ],
        "RECO-017": [
                "राजस्थान अर्थव्यवस्था",
                "खनिज एवं उद्योग",
                "सीमेंट उद्योग"
        ],
        "RECO-018": [
                "राजस्थान अर्थव्यवस्था",
                "खनिज एवं उद्योग",
                "सीमेंट उद्योग"
        ],
        "RECO-019": [
                "राजस्थान अर्थव्यवस्था",
                "खनिज एवं उद्योग",
                "सीमेंट उद्योग"
        ],
        "RECO-020": [
                "राजस्थान अर्थव्यवस्था",
                "खनिज एवं उद्योग",
                "सीमेंट उद्योग"
        ]
}
    assert len(expected) == 17
    for item_id, hierarchy in expected.items():
        item = items[item_id]
        assert (item["subject"], item["topic"], item["subtopic"]) == tuple(hierarchy)
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"].startswith("https://")
        assert item["source_evidence"].strip()


def test_2026_11_29_parallel_batch_uses_topic_specific_source_domains():
    _, _, parallel, _ = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}
    assert "indianwetlands.in" in items["RGEO-030"]["source_url"]
    assert "igprgvs.rajasthan.gov.in" in items["RPO-029"]["source_url"]
    assert "tourism.rajasthan.gov.in" in items["RAC-GAN-001"]["source_url"]
    assert "foundation.rajasthan.gov.in" in items["RECO-018"]["source_url"]




def test_2026_12_16_rkj_class10_part2_chapter3_contains_90_hindi_review_only_candidates():
    asset = ASSETS / "rajasthan_ko_jano_class10_part2_chapter3_drafts.json"
    payload = json.loads(asset.read_text(encoding="utf-8"))
    items = payload["items"]
    assert len(items) == 90
    assert [item["one_liner_id"] for item in items] == [
        f"RKJ10P2-{number:03d}" for number in range(60, 150)
    ]
    assert len({item["concept_id"] for item in items}) >= 10
    assert all(item["language_code"] == "hi" for item in items)
    assert all(item["verification_status"] == "NEEDS_REVIEW" for item in items)
    assert all("4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb" in item["source_evidence"] for item in items)
    assert all("PDF पृ." in item["source_evidence"] and "मुद्रित पृ." in item["source_evidence"] for item in items)
    assert all(not any(term in item["question_text"] for term in ("किस इतिहासकार", "किस लेखक", "किस स्रोत के अनुसार")) for item in items)

    _, _, _, catalogue = _bundle()
    concepts = {
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    }
    assert all(item["concept_id"] in concepts for item in items)
    counts = Counter(item["concept_id"] for item in items)
    assert counts["catalog.rajasthan_history_medieval_rajasthan_early_muslim_invasions_and_resistance"] == 2
    assert counts["catalog.rajasthan_history_major_dynasties_gurjara_pratihara"] == 4
    assert counts["catalog.rajasthan_history_major_dynasties_chauhan"] == 14
    assert counts["catalog.rajasthan_history_battles_and_treaties_battle_of_kasindra"] == 2
    assert counts["catalog.rajasthan_history_battles_and_treaties_battles_of_tarain"] == 4
    assert counts["catalog.rajasthan_history_battles_and_treaties_battle_of_bhutala"] == 1
    assert counts["catalog.rajasthan_history_battles_and_treaties_battle_of_sarangpur"] == 1
    assert counts["catalog.rajasthan_history_battles_and_treaties_battle_of_giri_sumel"] == 2
    assert counts["catalog.rajasthan_history_medieval_rajasthan_mewar"] == 44
    assert counts["catalog.rajasthan_history_medieval_rajasthan_marwar"] == 8

def test_2026_11_29_history_parallel_batch_uses_major_dynasty_concepts():
    history, history_parallel, parallel, _ = _bundle()
    items = {item["one_liner_id"]: item for item in history_parallel}
    expected = {
        "HIS-GUH-001": "catalog.rajasthan_history_major_dynasties_guhila_and_sisodia",
        "HIS-GUH-002": "catalog.rajasthan_history_major_dynasties_guhila_and_sisodia",
        "HIS-CHH-001": "catalog.rajasthan_history_major_dynasties_chauhan",
        "HIS-CHH-002": "catalog.rajasthan_history_major_dynasties_chauhan",
    }
    assert set(expected).issubset(items)
    for item_id, concept_id in expected.items():
        item = items[item_id]
        assert item["concept_id"] == concept_id
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert "foundation.rajasthan.gov.in" in item["source_url"]
        assert item["source_evidence"].strip()


def test_2026_11_30_state_election_commission_batch_uses_existing_concept_and_official_constitution():
    _, _, parallel, catalogue = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}
    expected_ids = {f"RSEC-{number:03d}" for number in range(1, 15)}
    assert expected_ids.issubset(items)
    concept_ids = {
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    }
    assert "catalog.rajasthan_polity_and_administration_constitutional_and_statutory_bodies_state_election_commission" in concept_ids
    candidates = [item for item in parallel if item["concept_id"] == "catalog.rajasthan_polity_and_administration_constitutional_and_statutory_bodies_state_election_commission"]
    assert len(candidates) == 14
    expected_locators = {
        "RSEC-001": "243K(1)", "RSEC-002": "243K(1)", "RSEC-003": "243K(2)",
        "RSEC-004": "243K(2)", "RSEC-005": "243K(2)", "RSEC-006": "243K(3)",
        "RSEC-007": "243ZA(1)", "RSEC-008": "243K(4)", "RSEC-009": "243ZA(2)",
        "RSEC-010": "243O(b)", "RSEC-011": "243ZG(b)", "RSEC-012": "243O(a)",
        "RSEC-013": "243ZG(a)", "RSEC-014": "324(1)",
    }
    for item_id, locator in expected_locators.items():
        item = items[item_id]
        assert item["concept_id"] == "catalog.rajasthan_polity_and_administration_constitutional_and_statutory_bodies_state_election_commission"
        assert item["subject"] == "राजस्थान राजव्यवस्था एवं प्रशासन"
        assert item["topic"] == "संवैधानिक एवं वैधानिक निकाय"
        assert item["subtopic"] == "राज्य निर्वाचन आयोग"
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"] == "https://www.legislative.gov.in/static/uploads/2025/08/7af1daa22d65f9d04c00ae9b9aa5a799.pdf"
        assert locator in item["source_evidence"]
        assert "printed p." in item["source_evidence"]


def test_2026_11_30_parallel_gap_batch_covers_three_existing_rajasthan_concepts():
    _, _, parallel, catalogue = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}
    expected = {
        **{f"RGEO-{number:03d}": ("राजस्थान भूगोल", "झीलें, बाँध एवं नहरें", "जयसमंद झील",
           "catalog.rajasthan_geography_lakes_dams_and_canals_jaisamand_lake", "tourism.rajasthan.gov.in")
           for number in range(46, 55)},
        **{f"RAC-FI-{number:03d}": ("राजस्थान कला एवं संस्कृति", "लोक नृत्य एवं संगीत", "लोक वाद्ययंत्र",
           "catalog.rajasthan_art_and_culture_folk_dance_and_music_folk_instruments", "tourism.rajasthan.gov.in")
           for number in range(1, 15)},
        **{f"RECO-{number:03d}": ("राजस्थान अर्थव्यवस्था", "कृषि एवं पशुपालन", "डेयरी सहकारी समितियाँ",
           "catalog.rajasthan_economy_agriculture_and_livestock_dairy_cooperatives", "department.rajasthan.gov.in")
           for number in range(21, 27)},
    }
    concept_ids = {
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    }
    assert len(expected) == 29
    assert set(expected).issubset(items)
    for item_id, (subject, topic, subtopic, concept_id, domain) in expected.items():
        item = items[item_id]
        assert (item["subject"], item["topic"], item["subtopic"]) == (subject, topic, subtopic)
        assert item["concept_id"] == concept_id
        assert concept_id in concept_ids
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert domain in item["source_url"]
        assert item["source_evidence"].strip()


def test_2026_11_30_parallel_gap_batch_fills_five_existing_rajasthan_concepts():
    _, history_parallel, parallel, catalogue = _bundle()
    parallel_items = {item["one_liner_id"]: item for item in parallel}
    history_items = {item["one_liner_id"]: item for item in history_parallel}
    concepts = {
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    }
    expected_parallel = {
        **{f"RGEO-{number:03d}": ("राजस्थान भूगोल", "झीलें, बाँध एवं नहरें", "पिछोला एवं फतेह सागर",
           "catalog.rajasthan_geography_lakes_dams_and_canals_pichola_and_fateh_sagar", "tourism.rajasthan.gov.in")
           for number in range(55, 63)},
        **{f"RPO-GP-{number:03d}": ("राजस्थान राजव्यवस्था एवं प्रशासन", "स्थानीय स्वशासन", "ग्राम पंचायत",
           "catalog.rajasthan_polity_and_administration_local_self_government_gram_panchayat", "rajasthan.gov.in")
           for number in range(1, 9)},
        **{f"RAC-BF-{number:03d}": ("राजस्थान कला एवं संस्कृति", "मेले एवं त्योहार", "बेणेश्वर मेला",
           "catalog.rajasthan_art_and_culture_fairs_and_festivals_beneshwar_fair", "tourism.rajasthan.gov.in")
           for number in range(1, 7)},
        **{f"RECO-{number:03d}": ("राजस्थान अर्थव्यवस्था", "कृषि एवं पशुपालन", "प्रमुख सिंचाई परियोजनाएँ",
           "catalog.rajasthan_economy_agriculture_and_livestock_major_irrigation_projects", "finance.rajasthan.gov.in")
           for number in range(27, 35)},
    }
    expected_history = {f"HIS-RAT-{number:03d}" for number in range(1, 7)}
    assert len(expected_parallel) == 30
    assert expected_history.issubset(history_items)
    assert set(expected_parallel).issubset(parallel_items)
    for item_id, (subject, topic, subtopic, concept_id, domain) in expected_parallel.items():
        item = parallel_items[item_id]
        assert (item["subject"], item["topic"], item["subtopic"]) == (subject, topic, subtopic)
        assert item["concept_id"] == concept_id
        assert concept_id in concepts
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert domain in item["source_url"]
        assert item["source_evidence"].strip()
    for item_id in expected_history:
        item = history_items[item_id]
        assert item["concept_id"] == "catalog.rajasthan_history_major_dynasties_rathore"
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert "tourism.rajasthan.gov.in" in item["source_url"]
        assert item["source_evidence"].strip()


def test_2026_11_30_gap_batch_coverage_ledger_matches_offline_assets():
    _, history_parallel, parallel, _ = _bundle()
    expected = {
        "catalog.rajasthan_history_major_dynasties_rathore": 7,
        "catalog.rajasthan_geography_lakes_dams_and_canals_pichola_and_fateh_sagar": 8,
        "catalog.rajasthan_polity_and_administration_local_self_government_gram_panchayat": 8,
        "catalog.rajasthan_art_and_culture_fairs_and_festivals_beneshwar_fair": 7,
        "catalog.rajasthan_economy_agriculture_and_livestock_major_irrigation_projects": 8,
    }
    counts = Counter(item["concept_id"] for item in [*history_parallel, *parallel])
    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(
        encoding="utf-8", newline=""
    ) as stream:
        rows = {row["concept_id"]: row for row in csv.DictReader(stream)}
    for concept_id, expected_count in expected.items():
        assert counts[concept_id] == expected_count
        assert rows[concept_id]["seed_candidates_in_git"] == str(expected_count)
        assert rows[concept_id]["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
        assert rows[concept_id]["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"
        assert rows[concept_id]["exam_syllabus_status"] == "NOT_YET_MAPPED_TO_EXAM_SPECIFIC_OFFICIAL_SYLLABUS"



def test_2026_11_30_bairat_coin_hoard_candidate_is_source_located_and_matches_coverage_ledger():
    history, _, _, _ = _bundle()
    items = {item["one_liner_id"]: item for item in history}
    item = items["ch2_BRT-012"]
    assert item["concept_id"] == "catalog.rajasthan_history_ancient_history_bairat"
    assert item["question_text"] == "बैराठ के ऊपरी मंच पर स्थित मठ में मिले चाँदी के सिक्कों के भंडार में कुल कितने सिक्के थे?"
    assert item["answer_text"] == "कुल 36 सिक्के—8 पंच-चिह्नित और 28 यूनानी व हिंद-यूनानी सिक्के।"
    assert item["language_code"] == "hi"
    assert item["verification_status"] == "NEEDS_REVIEW"
    assert item["source_url"].endswith("1910-Archaeological-Remains-And-Excavations-at-Bairat-DR-Sahni-1910.pdf")
    assert "printed p. 21" in item["source_evidence"]
    assert "36" in item["source_evidence"] and "8" in item["source_evidence"] and "28" in item["source_evidence"]

    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(
        encoding="utf-8", newline=""
    ) as stream:
        rows = {row["concept_id"]: row for row in csv.DictReader(stream)}
    row = rows["catalog.rajasthan_history_ancient_history_bairat"]
    assert row["seed_candidates_in_git"] == "12"
    assert row["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
    assert row["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"
    assert row["exam_syllabus_status"] == "NOT_YET_MAPPED_TO_EXAM_SPECIFIC_OFFICIAL_SYLLABUS"


def test_2026_12_01_parallel_batch_maps_to_five_existing_concepts_and_official_sources():
    _, history_parallel, parallel, catalogue = _bundle()
    history_items = {item["one_liner_id"]: item for item in history_parallel}
    parallel_items = {item["one_liner_id"]: item for item in parallel}
    expected_history = {
        f"HIS-KAC-{number:03d}": "catalog.rajasthan_history_major_dynasties_kachwaha"
        for number in range(1, 6)
    }
    expected_parallel = {
        **{f"RGEO-{number:03d}": ("catalog.rajasthan_geography_lakes_dams_and_canals_indira_gandhi_canal", "finance.rajasthan.gov.in") for number in range(63, 75)},
        **{f"RPO-GOV-{number:03d}": ("catalog.rajasthan_polity_and_administration_state_government_governor", "legislative.gov.in") for number in range(1, 25)},
        **{f"RAC-RM-{number:03d}": ("catalog.rajasthan_art_and_culture_fairs_and_festivals_ramdevra_fair", "rajeduboard.rajasthan.gov.in") for number in range(1, 10)},
        **{f"RECO-TEX-{number:03d}": ("catalog.rajasthan_economy_minerals_and_industry_textile_industry", "finance.rajasthan.gov.in") for number in range(1, 12)},
    }
    assert len(expected_history) + len(expected_parallel) == 61
    concepts = {
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    }
    assert set(expected_history.values()).issubset(concepts)
    assert set(value[0] for value in expected_parallel.values()).issubset(concepts)
    for item_id, concept_id in expected_history.items():
        item = history_items[item_id]
        assert item["concept_id"] == concept_id
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"] == "https://www.tourism.rajasthan.gov.in/jaipur.html"
        assert item["source_evidence"].strip()
    for item_id, (concept_id, domain) in expected_parallel.items():
        item = parallel_items[item_id]
        assert item["concept_id"] == concept_id
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert domain in item["source_url"]
        assert item["source_evidence"].strip()
    assert "Article 213" in parallel_items["RPO-GOV-024"]["source_evidence"]
    assert "पृ.144" in parallel_items["RAC-RM-006"]["source_evidence"]
    assert "Table 5.3" in parallel_items["RECO-TEX-010"]["source_evidence"]


def test_coverage_ledger_counts_primary_and_related_concept_references():
    history, history_parallel, parallel, _ = _bundle()
    items = [*history, *history_parallel, *parallel]
    references = Counter()
    for item in items:
        references[item["concept_id"]] += 1
        for related_id in item.get("related_concept_ids", []):
            references[related_id] += 1

    expected_addendum = {
        "RAC-DRESS-041": "अटापटी अमरशाही, उदयशाही, खंजरशाही, शिवशाही, विजयशाही और शाहजहानी।",
        "RAC-DRESS-044": "रुई (कपास) से।",
        "RAC-DRESS-047": "चौकड़ी, चौकड़ी का जाल, पतंगा और धनक।",
        "RAC-DRESS-048": "इसमें चमकीली गुलाबी धारियाँ होती थीं।",
        "RAC-DRESS-053": "टुकरी; जालोर और मारोठ में।",
        "RAC-DRESS-054": "छतापटी (Chatapati)।",
        "RAC-DRESS-058": "रेशम के मोटे टाँकों से कढ़ाई करके बीच-बीच में काँच के टुकड़े लगाए जाते थे।",
        "RAC-DRESS-061": "नथ, बेसर, बारी, बोगली, कांटा, चूनी, चोप और भँवरकड़ी।",
        "RAC-DRESS-062": "कड़ा, लंगर, पायल, पायजेब, घुँघरू, नूपुर, झाँझर और नेवरी।",
    }
    items_by_id = {item["one_liner_id"]: item for item in items}
    for item_id, expected_answer in expected_addendum.items():
        assert items_by_id[item_id]["answer_text"] == expected_answer
        assert items_by_id[item_id]["verification_status"] == "NEEDS_REVIEW"
        assert "आधिकारिक searchable PDF text से मिलान किया" in items_by_id[item_id]["source_evidence"]

    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        rows = list(csv.DictReader(handle))
    for row in rows:
        assert int(row["seed_candidates_in_git"]) == references[row["concept_id"]], row["concept_id"]
    assert sum(int(row["seed_candidates_in_git"]) for row in rows) == len(items) + sum(len(item.get("related_concept_ids", [])) for item in items)



def test_2026_12_01_parallel_gap_batch_4_adds_five_existing_concepts():
    history, history_parallel, parallel, catalogue = _bundle()
    history_items = {item["one_liner_id"]: item for item in history_parallel}
    parallel_items = {item["one_liner_id"]: item for item in parallel}
    history_expected = {f"HIS-BHA-{number:03d}": "catalog.rajasthan_history_major_dynasties_bhati" for number in range(1, 8)}
    parallel_expected = {
        **{f"RGEO-{number:03d}": ("catalog.rajasthan_geography_location_and_physical_features_south_eastern_plateau", "forest.rajasthan.gov.in") for number in range(75, 83)},
        **{f"RPO-CM-{number:03d}": ("catalog.rajasthan_polity_and_administration_state_government_chief_minister_and_council_of_ministers", "legislative.gov.in") for number in range(1, 7)},
        **{f"RAC-TEE-{number:03d}": ("catalog.rajasthan_art_and_culture_fairs_and_festivals_teej", "bundi.rajasthan.gov.in") for number in range(1, 9)},
        **{f"RECO-HAND-{number:03d}": ("catalog.rajasthan_economy_minerals_and_industry_handicraft_industry", "istart.rajasthan.gov.in") for number in range(1, 11)},
    }
    concepts = {subtopic["concept_id"] for subject in catalogue["subjects"] for group in subject["topic_groups"] for subtopic in group["subtopics"]}
    assert len(history_expected) + len(parallel_expected) == 39
    assert set(history_expected.values()).issubset(concepts)
    assert set(value[0] for value in parallel_expected.values()).issubset(concepts)
    for item_id, concept_id in history_expected.items():
        item = history_items[item_id]
        assert item["concept_id"] == concept_id
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"].startswith("https://")
        assert item["source_evidence"].strip()
    for item_id, (concept_id, domain) in parallel_expected.items():
        item = parallel_items[item_id]
        assert item["concept_id"] == concept_id
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert domain in item["source_url"]
        assert item["source_evidence"].strip()

def test_2026_12_02_parallel_gap_batch_5_adds_five_existing_concepts():
    history, history_parallel, parallel, catalogue = _bundle()
    history_items = {item["one_liner_id"]: item for item in history_parallel}
    parallel_items = {item["one_liner_id"]: item for item in parallel}
    history_expected = {
        f"HIS-HAD-{number:03d}": "catalog.rajasthan_history_major_dynasties_hada"
        for number in range(1, 10)
    }
    parallel_expected = {
        **{f"RGEO-SAB-{number:03d}": ("catalog.rajasthan_geography_rivers_and_drainage_sabarmati_river", "phedwater.rajasthan.gov.in") for number in range(1, 10)},
        **{f"RPO-PS-{number:03d}": ("catalog.rajasthan_polity_and_administration_local_self_government_panchayat_samiti", "indiacode.nic.in") for number in range(1, 31)},
        **{f"RAC-DF-{number:03d}": ("catalog.rajasthan_art_and_culture_fairs_and_festivals_desert_festival", "tourism.rajasthan.gov.in") for number in range(1, 11)},
        **{f"RECO-RR-{number:03d}": ("catalog.rajasthan_economy_energy_and_infrastructure_road_and_rail_infrastructure", "finance.rajasthan.gov.in") for number in range(1, 20)},
    }
    assert len(history_expected) + len(parallel_expected) == 77
    concepts = {
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    }
    assert set(history_expected.values()).issubset(concepts)
    assert set(value[0] for value in parallel_expected.values()).issubset(concepts)
    for item_id, concept_id in history_expected.items():
        item = history_items[item_id]
        assert item["concept_id"] == concept_id
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"].startswith("https://")
        assert item["source_evidence"].strip()
    for item_id, (concept_id, domain) in parallel_expected.items():
        item = parallel_items[item_id]
        assert item["concept_id"] == concept_id
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert domain in item["source_url"]
        assert item["source_evidence"].strip()
        assert item["subject"] and item["topic"] and item["subtopic"]
    panchayat_act_url = "https://upload.indiacode.nic.in/showfile?actid=AC_RJ_83_1129_00001_00001_1563516015325&filename=the_rajasthan_panchayati_raj_act%2C_1994.pdf&type=actfile"
    for number in range(1, 31):
        item = parallel_items[f"RPO-PS-{number:03d}"]
        assert item["source_url"] == panchayat_act_url
        assert item["source_evidence"].startswith("S2 —"), item["one_liner_id"]

    panchayati_note = (ROOT / "docs" / "study-notes" / "rajasthan-polity" / "panchayati-raj.md").read_text(encoding="utf-8")
    assert "**S1 — Institute of Governance and Panchayati Raj" in panchayati_note
    assert "**S2 — Government of India, India Code." in panchayati_note
    panchayat_rows = [line for line in panchayati_note.splitlines() if line.startswith("| RPO-PS-")]
    assert len(panchayat_rows) == 30
    assert all("| S2 — " in line for line in panchayat_rows)


def test_2026_12_02_hada_005_is_a_distinct_duration_fact_after_semantic_review():
    _, history_parallel, _, _ = _bundle()
    item = {record["one_liner_id"]: record for record in history_parallel}["HIS-HAD-005"]
    assert item["question_text"] == "हाड़ा राजपूतों ने हाड़ौती क्षेत्र पर कितने समय तक प्रभुत्व बनाए रखा?"
    assert item["answer_text"] == "कई शताब्दियों तक।"
    assert "several centuries" in item["source_evidence"]
    assert item["verification_status"] == "NEEDS_REVIEW"



def test_2026_12_02_parallel_gap_batch_6_adds_five_existing_concepts():
    _, history_parallel, parallel, catalogue = _bundle()
    history_items = {item["one_liner_id"]: item for item in history_parallel}
    parallel_items = {item["one_liner_id"]: item for item in parallel}
    history_expected = {
        f"HIS-HAL-{number:03d}": "catalog.rajasthan_history_battles_and_treaties_battle_of_haldighati" for number in range(1, 9)
    }
    parallel_expected = {
        **{f"RGEO-DAM-{number:03d}": ("catalog.rajasthan_geography_lakes_dams_and_canals_major_dams", "cwc.gov.in" if number <= 8 else "jankalyanfile.rajasthan.gov.in") for number in range(1, 13)},
        **{f"RPO-ZP-{number:03d}": ("catalog.rajasthan_polity_and_administration_local_self_government_zila_parishad", "indiacode.nic.in") for number in range(1, 9)},
        **{f"RAC-GHO-{number:03d}": ("catalog.rajasthan_art_and_culture_folk_dance_and_music_ghoomar", "tourism.rajasthan.gov.in") for number in range(1, 7)},
        **{f"RECO-COOP-{number:03d}": ("catalog.rajasthan_economy_planning_and_development_cooperatives", "finance.rajasthan.gov.in") for number in range(1, 10)},
    }
    assert len(history_expected) + len(parallel_expected) == 43
    concepts = {sub["concept_id"] for subject in catalogue["subjects"] for group in subject["topic_groups"] for sub in group["subtopics"]}
    assert set(history_expected.values()).issubset(concepts)
    assert {value[0] for value in parallel_expected.values()}.issubset(concepts)
    for item_id, concept_id in history_expected.items():
        item = history_items[item_id]
        assert item["concept_id"] == concept_id
        assert item["language_code"] == "hi" and item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"] in {"https://foundation.rajasthan.gov.in/BraveryStories.aspx", "https://www.tourism.rajasthan.gov.in/content/rajasthan-tourism/en/tourist-destinations/haldighati.html"} and item["source_evidence"].strip()
    for item_id, (concept_id, domain) in parallel_expected.items():
        item = parallel_items[item_id]
        assert item["concept_id"] == concept_id
        assert item["language_code"] == "hi" and item["verification_status"] == "NEEDS_REVIEW"
        assert domain in item["source_url"] and item["source_evidence"].strip()
        assert item["subject"] and item["topic"] and item["subtopic"]
    assert "1986" in parallel_items["RGEO-DAM-010"]["answer_text"]
    assert "Section 35(1)(f)" in parallel_items["RPO-ZP-003"]["source_evidence"]
    assert "Section 35(1)(i)" in parallel_items["RPO-ZP-004"]["source_evidence"]
    assert "Section 35(1)(j)" in parallel_items["RPO-ZP-005"]["source_evidence"]
    assert "Section 47" in parallel_items["RPO-ZP-006"]["source_evidence"]
    assert "Section 57" in parallel_items["RPO-ZP-007"]["source_evidence"]
    assert "Section 82(1)" in parallel_items["RPO-ZP-008"]["source_evidence"]
    assert "December 2025" in parallel_items["RECO-COOP-001"]["source_evidence"]


def test_2026_12_02_batch5_rail_source_locators_match_printed_page_boundaries():
    _, _, parallel, _ = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}

    # The general Railways/electrification subsections end on printed p.161;
    # infrastructure development and technological safety continue on p.162.
    for item_id in ("RECO-RR-011", "RECO-RR-012", "RECO-RR-013"):
        assert "मुद्रित पृ.161" in items[item_id]["source_evidence"]
        assert items[item_id]["verification_status"] == "NEEDS_REVIEW"
    for item_id in ("RECO-RR-018", "RECO-RR-019"):
        assert "मुद्रित पृ.162" in items[item_id]["source_evidence"]
        assert "मुद्रित पृ.161" not in items[item_id]["source_evidence"]
        assert items[item_id]["verification_status"] == "NEEDS_REVIEW"

    topic_note = (ROOT / "docs" / "study-notes" / "rajasthan-economy" / "road-rail-infrastructure.md").read_text(encoding="utf-8")
    source_note = (ROOT / "docs" / "study-notes" / "RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-02-5.md").read_text(encoding="utf-8")
    assert "RECO-RR-018" in topic_note and "मुद्रित पृ.162" in topic_note
    assert "RECO-RR-019" in topic_note and "मुद्रित पृ.162" in topic_note
    assert "PDF visual gate remains OPEN" in source_note
    assert "26,343,144-byte PDF" in source_note


def test_2026_12_02_medieval_rajasthan_batch_covers_five_existing_empty_concepts():
    _, history_parallel, _, catalogue = _bundle()
    prefixes = ("HIS-MEW-", "HIS-MAR-", "HIS-AMJ-", "HIS-BIK-", "HIS-JAI-")
    batch = [item for item in history_parallel if item["one_liner_id"].startswith(prefixes)]
    assert len(batch) == 25
    assert len({item["one_liner_id"] for item in batch}) == 25
    expected = {
        "catalog.rajasthan_history_medieval_rajasthan_mewar": "HIS-MEW-",
        "catalog.rajasthan_history_medieval_rajasthan_marwar": "HIS-MAR-",
        "catalog.rajasthan_history_medieval_rajasthan_amber_jaipur": "HIS-AMJ-",
        "catalog.rajasthan_history_medieval_rajasthan_bikaner": "HIS-BIK-",
        "catalog.rajasthan_history_medieval_rajasthan_jaisalmer": "HIS-JAI-",
    }
    concepts = {s["concept_id"] for subject in catalogue["subjects"] for group in subject["topic_groups"] for s in group["subtopics"]}
    for concept_id, prefix in expected.items():
        rows = [item for item in batch if item["concept_id"] == concept_id]
        assert len(rows) == 5
        assert {item["one_liner_id"] for item in rows} == {f"{prefix}{n:03d}" for n in range(1, 6)}
        assert concept_id in concepts
        for item in rows:
            assert item["language_code"] == "hi"
            assert item["verification_status"] == "NEEDS_REVIEW"
            assert item["source_url"].startswith("https://")
            assert item["source_evidence"].strip()
    all_items = [*json.loads((ASSETS / "rajasthan_history_chapter_2_drafts.json").read_text(encoding="utf-8")),
                 *json.loads((ASSETS / "rajasthan_history_parallel_drafts.json").read_text(encoding="utf-8")),
                 *json.loads((ASSETS / "rajasthan_parallel_subjects_drafts.json").read_text(encoding="utf-8"))["items"]]
    stems = [_normalise(item["question_text"]) for item in all_items]
    assert len(stems) == 1626
    assert len(stems) == len(set(stems))


def test_2026_12_02_batch7_source_urls_match_fact_locators():
    _, history_parallel, _, _ = _bundle()
    by_id = {item["one_liner_id"]: item for item in history_parallel}
    assert by_id["HIS-AMJ-005"]["source_url"] == (
        "https://www.tourism.rajasthan.gov.in/content/dam/rajasthan-tourism/english/pdf/Heritage_Walk_Mail.pdf"
    )
    assert "printed p.2" in by_id["HIS-AMJ-005"]["source_evidence"]
    assert by_id["HIS-AMJ-005"]["verification_status"] == "NEEDS_REVIEW"
    assert by_id["HIS-BIK-005"]["source_url"] == (
        "https://www.lsg.urban.rajasthan.gov.in/content/raj/udh/ulb-bikaner/en/about-/history-city-profile.html"
    )
    assert "paragraph 2" in by_id["HIS-BIK-005"]["source_evidence"]
    assert by_id["HIS-BIK-005"]["verification_status"] == "NEEDS_REVIEW"


def test_2026_12_02_batch7_coverage_csv_keeps_exact_ten_columns():
    coverage_path = ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv"
    with coverage_path.open(encoding="utf-8", newline="") as handle:
        reader = csv.DictReader(handle)
        assert len(reader.fieldnames or []) == 10
        rows = {row["concept_id"]: row for row in reader}
    for slug in ("mewar", "marwar", "amber_jaipur", "bikaner", "jaisalmer"):
        concept_id = f"catalog.rajasthan_history_medieval_rajasthan_{slug}"
        assert rows[concept_id]["seed_candidates_in_git"] == "5"
        assert rows[concept_id]["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
        assert "NEEDS_REVIEW" in rows[concept_id]["next_action"]


def test_2026_12_03_parallel_gap_batch_8_adds_five_existing_concepts():
    history, history_parallel, parallel, catalogue = _bundle()
    history_items = {item["one_liner_id"]: item for item in history_parallel}
    parallel_items = {item["one_liner_id"]: item for item in parallel}
    expected_history = {
        f"HIS-KHA-{number:03d}": "catalog.rajasthan_history_battles_and_treaties_battle_of_khanwa"
        for number in range(1, 6)
    }
    expected_parallel = {
        **{f"RGEO-SOIL-{number:03d}": ("catalog.rajasthan_geography_climate_and_environment_soils", "राजस्थान भूगोल", "जलवायु एवं पर्यावरण", "मृदाएँ", "environment.rajasthan.gov.in") for number in range(1, 7)},
        **{f"RPO-SIC-{number:03d}": ("catalog.rajasthan_polity_and_administration_constitutional_and_statutory_bodies_state_information_commission", "राजस्थान राजव्यवस्था एवं प्रशासन", "संवैधानिक एवं वैधानिक निकाय", "राज्य सूचना आयोग", "indiacode.nic.in") for number in range(1, 9)},
        **{f"RAC-BHAV-{number:03d}": ("catalog.rajasthan_art_and_culture_folk_dance_and_music_bhavai", "राजस्थान कला एवं संस्कृति", "लोक नृत्य एवं संगीत", "भवाई", None) for number in range(1, 6)},
        **{f"RECO-DT-{number:03d}": ("catalog.rajasthan_economy_tourism_and_services_desert_tourism", "राजस्थान अर्थव्यवस्था", "पर्यटन एवं सेवाएँ", "मरुस्थलीय पर्यटन", "rtdc.tourism.rajasthan.gov.in") for number in range(1, 6)},
    }
    concepts = {sub["concept_id"] for subject in catalogue["subjects"] for group in subject["topic_groups"] for sub in group["subtopics"]}
    assert len(expected_history) == 5 and len(expected_parallel) == 24
    for item_id, concept_id in expected_history.items():
        item = history_items[item_id]
        assert item["concept_id"] == concept_id and concept_id in concepts
        assert item["language_code"] == "hi" and item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"].startswith("https://rajeduboard.rajasthan.gov.in/")
        assert "मुद्रित पृ.12" in item["source_evidence"]
    for item_id, (concept_id, subject, topic, subtopic, domain) in expected_parallel.items():
        item = parallel_items[item_id]
        assert item["concept_id"] == concept_id and concept_id in concepts
        assert (item["subject"], item["topic"], item["subtopic"]) == (subject, topic, subtopic)
        assert item["language_code"] == "hi" and item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"].startswith("https://") and "2026-12-03" in item["source_evidence"]
        if domain is None:
            assert "foundation.rajasthan.gov.in" in item["source_url"] or "jkk.artandculture.rajasthan.gov.in" in item["source_url"]
        else:
            assert domain in item["source_url"]
    all_items = [*history, *history_parallel, *parallel]
    all_ids = [x["one_liner_id"] for x in all_items]
    stems = [_normalise(x["question_text"]) for x in all_items]
    assert len(all_items) == len(all_ids) == len(set(all_ids)) == len(stems) == len(set(stems)) == 1626
    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    for concept_id, count in {
        "catalog.rajasthan_history_battles_and_treaties_battle_of_khanwa": 5,
        "catalog.rajasthan_geography_climate_and_environment_soils": 6,
        "catalog.rajasthan_polity_and_administration_constitutional_and_statutory_bodies_state_information_commission": 8,
        "catalog.rajasthan_art_and_culture_folk_dance_and_music_bhavai": 6,
        "catalog.rajasthan_economy_tourism_and_services_desert_tourism": 5,
    }.items():
        assert ledger[concept_id]["seed_candidates_in_git"] == str(count)
        assert ledger[concept_id]["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
        assert ledger[concept_id]["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"
        assert "NEEDS_REVIEW" in ledger[concept_id]["next_action"]
    source_note = (ROOT / "docs" / "study-notes" / "RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-03-8.md").read_text(encoding="utf-8")
    for marker in ("§4.3", "§15(1)", "Folk Dance Repertory", "Desert Circuit", "printed p.12"):
        assert marker in source_note


def test_2026_12_03_bundi_kota_history_batch_uses_existing_concept_and_official_locators():
    _, history_parallel, _, catalogue = _bundle()
    items = {item["one_liner_id"]: item for item in history_parallel}
    concept_id = "catalog.rajasthan_history_medieval_rajasthan_bundi_and_kota"
    ids = {f"HIS-BK-{number:03d}" for number in range(1, 12)}
    assert ids.issubset(items)
    assert concept_id in {
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    }
    expected_sources = {
        "HIS-BK-001": ("kota.dcourts.gov.in", "Rao Deva"),
        "HIS-BK-002": ("kota.dcourts.gov.in", "Rao Ratan Singh"),
        "HIS-BK-003": ("assembly.rajasthan.gov.in", "Origin & Growth"),
        "HIS-BK-004": ("assembly.rajasthan.gov.in", "capital"),
        "HIS-BK-005": ("assembly.rajasthan.gov.in", "Rajpramukh"),
        "HIS-BK-006": ("tourism.rajasthan.gov.in/bundi.html", "Chhatr Mahal"),
        "HIS-BK-007": ("tourism.rajasthan.gov.in/bundi.html", "Umed Singh"),
        "HIS-BK-008": ("tourism.rajasthan.gov.in/bundi.html", "miniatures"),
        "HIS-BK-009": ("tourism.rajasthan.gov.in/kota.html", "Rao Madho Singh Museum"),
        "HIS-BK-010": ("bundi.dcourts.gov.in", "Prabandh Sar"),
        "HIS-BK-011": ("bundi.dcourts.gov.in", "Mulki Haqim"),
    }
    for item_id, (source_marker, evidence_marker) in expected_sources.items():
        item = items[item_id]
        assert item["concept_id"] == concept_id
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"].startswith("https://")
        assert source_marker in item["source_url"]
        assert evidence_marker.casefold() in item["source_evidence"].casefold()
        assert item["question_text"].count("?") + item["question_text"].count("？") == 1
        assert len(item["question_text"]) <= 240
        assert len(item["answer_text"]) <= 240


def test_2026_12_04_dewair_batch_uses_rbse_locator_and_existing_concept():
    _, history_parallel, _, catalogue = _bundle()
    items = {item["one_liner_id"]: item for item in history_parallel}
    concept_id = "catalog.rajasthan_history_battles_and_treaties_battle_of_dewair"
    expected = {
        "HIS-DEW-001": ("RBSE की इतिहास पुस्तक के अनुसार दिवेर के मुगल थाने पर हमला किस वर्ष हुआ?","1582 ई. में।"),
        "HIS-DEW-002": ("दिवेर के मुगल थाने पर तैनात किस अधिकारी की कुंवर अमरसिंह ने हत्या की थी?","मुगल अधिकारी सुल्तान खान की।"),
        "HIS-DEW-003": ("RBSE पाठ्यपुस्तक के अनुसार दिवेर में सुल्तान खान को किसने मारा था?","कुंवर अमरसिंह ने।"),
        "HIS-DEW-004": ("कुंवर अमरसिंह ने सुल्तान खान को किस हथियार के एक वार से मारा था?","भाले के एक वार से।"),
        "HIS-DEW-005": ("दिवेर विजय के बाद महाराणा प्रताप ने किस प्रकार के क्षेत्र पर नियंत्रण प्राप्त किया?","उस पर्वतीय क्षेत्र पर।"),
        "HIS-DEW-006": ("कर्नल जेम्स टॉड ने दिवेर को किस उपमा से वर्णित किया?","‘मेवाड़ का मैराथन’ (Marathon of Mewar) कहा।"),
    }
    assert set(expected).issubset(items)
    catalogue_ids = {
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    }
    assert concept_id in catalogue_ids
    for item_id, (question, answer) in expected.items():
        item = items[item_id]
        assert item["concept_id"] == concept_id
        assert item["question_text"] == question
        assert item["answer_text"] == answer
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"] == "https://rajeduboard.rajasthan.gov.in/books-2019/books-2022/cls10/HistorynCulture.pdf#page=25"
        assert "मुद्रित पृ.14" in item["source_evidence"]
        assert "PDF p.25" in item["source_evidence"]
        assert "स्वतंत्र समीक्षा लंबित" in item["source_evidence"]
        assert len(item["question_text"]) <= 240
        assert len(item["answer_text"]) <= 240

    all_items = [
        *json.loads((ASSETS / "rajasthan_history_chapter_2_drafts.json").read_text(encoding="utf-8")),
        *history_parallel,
        *json.loads((ASSETS / "rajasthan_parallel_subjects_drafts.json").read_text(encoding="utf-8"))["items"],
    ]
    ids = [item["one_liner_id"] for item in all_items]
    stems = [_normalise(item["question_text"]) for item in all_items]
    assert len(all_items) == len(set(ids)) == len(stems) == len(set(stems)) == 1626

    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    row = ledger[concept_id]
    assert row["seed_candidates_in_git"] == "6"
    assert row["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
    assert row["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"

    expected_hashes = {
        "HIS-DEW-001": "552fcb85c15236ff7705fb51a8f46a6f22730351509530a3a046c4a484816b84",
        "HIS-DEW-002": "1c4e138faa4846788651c771483a296717086dc9f5b360056cfa88c956204479",
        "HIS-DEW-003": "0bdc0f096897745ad00554ba772a61e0f0e8ff1ff7a270ce140fe5d372115620",
        "HIS-DEW-004": "3911b7b5b59d2f679bf25bd5c6c38746afccd30a82286111af2afa470ab6839b",
        "HIS-DEW-005": "232854626f77039f87a9eca5436149a93800a87304bbc9528e5e301795169f07",
        "HIS-DEW-006": "d0c194725e896fd938b2273ea4db35b3bdd03f39616ef5cfe9509c17f114dfde",
    }
    migration = (
        ROOT / "database" / "migrations"
        / "0037_phase_6_56_dewair_battle_one_liners.sql"
    ).read_text(encoding="utf-8")
    for item_id, (question, answer) in expected.items():
        candidate = TopicOneLinerQA(
            one_liner_id=item_id,
            concept_id=concept_id,
            question_text=question,
            answer_text=answer,
        )
        assert candidate.content_hash == expected_hashes[item_id]
        assert f"'{expected_hashes[item_id]}'" in migration



def test_current_study_note_snapshots_match_offline_assets_and_coverage_csv():
    """Keep the learner-facing progress summaries tied to the canonical data."""
    history, history_parallel, parallel, _ = _bundle()
    subject_counts = Counter(item["subject"] for item in parallel)
    assert {
        "राजस्थान इतिहास": len(history) + len(history_parallel),
        **subject_counts,
    } == {
        "राजस्थान इतिहास": 25,
        "राजस्थान भूगोल": 240,
        "राजस्थान राजव्यवस्था एवं प्रशासन": 217,
        "राजस्थान कला एवं संस्कृति": 412,
        "राजस्थान अर्थव्यवस्था": 158,
    }

    coverage_path = ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv"
    with coverage_path.open(encoding="utf-8", newline="") as handle:
        rajasthan_rows = [
            row for row in csv.DictReader(handle)
            if row["subject"].startswith("राजस्थान")
        ]
    reference_counts = [int(row["seed_candidates_in_git"] or 0) for row in rajasthan_rows]
    assert len(rajasthan_rows) == 267
    assert sum(reference_counts) == 1627
    assert sum(count > 0 for count in reference_counts) == 148
    assert sum(count == 0 for count in reference_counts) == 119

    summary = "1,621 unique Hindi Q&A draft candidates"
    subject_summary = (
        "History 599, Geography 240, Polity & Administration 217, "
        "Art & Culture 412, Economy 158"
    )
    for relative_path in (
        "docs/QUESTION_BANK_CONTENT_COVERAGE.md",
        "docs/study-notes/README.md",
        "docs/study-notes/MASTER_SUBJECT_TOPIC_STRUCTURE.md",
    ):
        document = (ROOT / relative_path).read_text(encoding="utf-8")
        assert summary in document, relative_path
        assert subject_summary in document, relative_path

    master = (ROOT / "docs" / "study-notes" / "MASTER_SUBJECT_TOPIC_STRUCTURE.md").read_text(encoding="utf-8")
    assert "[57 Q&A; parent chapter 2 के उपविषय 2 में]" in master
    assert "[12 Q&A; parent chapter 2 के उपविषय 4 में]" in master
    assert "10 Q&A; अलग concept, Chapter 2 asset में NEEDS_REVIEW" in master



def test_2026_12_12_guhila_sisodia_increment_is_source_located_review_pending_and_unique():
    _, history_parallel, _, _ = _bundle()
    by_id = {item["one_liner_id"]: item for item in history_parallel}
    expected = {
        "HIS-GUH-003": ("अतपुर अभिलेख", "शिलादित्य", "Unit 2", "printed pp.41–42"),
        "HIS-GUH-004": ("646", "हर्षवर्धन", "Unit 2", "printed p.42"),
        "HIS-GUH-005": ("कलभोज", "बप्पा रावल", "Unit 2", "printed p.42"),
        "HIS-GUH-006": ("सरदार के रूप में", "मोरी राजा", "Unit 2", "printed p.42"),
        "HIS-GUH-007": ("पाँच शाखाओं", "चंद्रावत", "Unit 2", "printed p.41"),
        "HIS-GUH-008": ("किन दो शाखाओं", "रावल और राणा", "Unit 2", "printed p.46"),
        "HIS-GUH-009": ("राणा कही गई", "सिसोदा", "Unit 2", "printed p.46"),
        "HIS-GUH-010": ("रावल शाखा", "रतन सिंह", "Unit 2", "printed p.46"),
        "HIS-GUH-011": ("महाराणा", "हम्मीर", "Unit 2", "printed p.46"),
        "HIS-GUH-012": ("सिसोदिया शक्ति", "राणा कुंभा", "Unit 24", "printed p.16"),
    }
    concept_id = "catalog.rajasthan_history_major_dynasties_guhila_and_sisodia"
    assert len(expected) == 10
    for item_id, (question_marker, answer_marker, unit_marker, page_marker) in expected.items():
        item = by_id[item_id]
        assert item["concept_id"] == concept_id
        assert question_marker in item["question_text"]
        assert answer_marker in item["answer_text"]
        assert unit_marker in item["source_evidence"]
        assert page_marker in item["source_evidence"]
        assert "egyankosh.ac.in" in item["source_url"]
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_evidence"].strip()
    concept_items = [item for item in history_parallel if item["concept_id"] == concept_id]
    assert len(concept_items) == 12
    assert len({item["one_liner_id"] for item in concept_items}) == 12

def test_2026_12_06_art_crafts_gap_batch_11_is_source_backed_and_hierarchical():
    _, _, parallel, catalogue = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}
    expected = {
        "RAC-PHAD-001": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_phad_painting", "फड़ चित्रकला", "tourism.rajasthan.gov.in", "PHADS AND PICHWAIS"),
        "RAC-PHAD-002": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_phad_painting", "फड़ चित्रकला", "tourism.rajasthan.gov.in", "PHADS AND PICHWAIS"),
        "RAC-PHAD-003": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_phad_painting", "फड़ चित्रकला", "tourism.rajasthan.gov.in", "PHADS AND PICHWAIS"),
        "RAC-PHAD-004": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_phad_painting", "फड़ चित्रकला", "tourism.rajasthan.gov.in", "PHADS AND PICHWAIS"),
        "RAC-PHAD-005": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_phad_painting", "फड़ चित्रकला", "tourism.rajasthan.gov.in", "PHADS AND PICHWAIS"),
        "RAC-PHAD-006": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_phad_painting", "फड़ चित्रकला", "tourism.rajasthan.gov.in", "PHADS AND PICHWAIS"),
        "RAC-BLU-001": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_blue_pottery", "नीली मृद्भांड कला", "tourism.rajasthan.gov.in", "BLUE POTTERY"),
        "RAC-BLU-002": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_blue_pottery", "नीली मृद्भांड कला", "tourism.rajasthan.gov.in", "BLUE POTTERY"),
        "RAC-BLU-003": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_blue_pottery", "नीली मृद्भांड कला", "tourism.rajasthan.gov.in", "BLUE POTTERY"),
        "RAC-BLU-004": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_blue_pottery", "नीली मृद्भांड कला", "tourism.rajasthan.gov.in", "BLUE POTTERY"),
        "RAC-BLU-005": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_blue_pottery", "नीली मृद्भांड कला", "tourism.rajasthan.gov.in", "BLUE POTTERY"),
        "RAC-BLU-006": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_blue_pottery", "नीली मृद्भांड कला", "tourism.rajasthan.gov.in", "BLUE POTTERY"),
        "RAC-BLU-007": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_blue_pottery", "नीली मृद्भांड कला", "tourism.rajasthan.gov.in", "BLUE POTTERY"),
        "RAC-BLU-008": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_blue_pottery", "नीली मृद्भांड कला", "tourism.rajasthan.gov.in", "BLUE POTTERY"),
        "RAC-THE-001": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_thewa_art", "थेवा कला", "tourism.rajasthan.gov.in", "THEWA ART"),
        "RAC-THE-002": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_thewa_art", "थेवा कला", "tourism.rajasthan.gov.in", "THEWA ART"),
        "RAC-THE-003": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_thewa_art", "थेवा कला", "tourism.rajasthan.gov.in", "THEWA ART"),
        "RAC-THE-004": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_thewa_art", "थेवा कला", "tourism.rajasthan.gov.in", "THEWA ART"),
        "RAC-THE-005": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_thewa_art", "थेवा कला", "tourism.rajasthan.gov.in", "THEWA ART"),
        "RAC-THE-006": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_thewa_art", "थेवा कला", "tourism.rajasthan.gov.in", "THEWA ART"),
        "RAC-THE-007": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_thewa_art", "थेवा कला", "tourism.rajasthan.gov.in", "THEWA ART"),
        "RAC-THE-008": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_thewa_art", "थेवा कला", "tourism.rajasthan.gov.in", "THEWA ART")
    }
    assert len(expected) == 22
    catalogue_ids = {
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    }
    for item_id, (concept_id, subtopic, source_marker, evidence_marker) in expected.items():
        item = items[item_id]
        assert item["concept_id"] == concept_id
        assert concept_id in catalogue_ids
        assert item["subject"] == "राजस्थान कला एवं संस्कृति"
        assert item["topic"] == "चित्रकला एवं हस्तशिल्प"
        assert item["subtopic"] == subtopic
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert source_marker in item["source_url"]
        assert evidence_marker in item["source_evidence"]
        assert item["question_text"].count("?") == 1
        assert len(item["question_text"]) <= 240
        assert len(item["answer_text"]) <= 240

    new_items = [item for item in parallel if item["one_liner_id"] in expected]
    assert len(new_items) == 22
    assert len({item["one_liner_id"] for item in new_items}) == 22
    assert all(item["source_url"].startswith("https://") for item in new_items)
    assert all(item["verification_status"] == "NEEDS_REVIEW" for item in new_items)

    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    for concept_id, expected_count in (("catalog.rajasthan_art_and_culture_painting_and_handicrafts_phad_painting", "8"), ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_blue_pottery", "8"), ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_thewa_art", "8")):
        row = ledger[concept_id]
        assert row["seed_candidates_in_git"] == expected_count
        assert row["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
        assert row["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"



def test_2026_12_07_art_crafts_gap_batch_12_is_source_backed_and_hierarchical():
    _, _, parallel, catalogue = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}
    expected = {}
    for number in range(1, 9):
        expected[f"RAC-KIS-{number:03d}"] = (
            "catalog.rajasthan_art_and_culture_painting_and_handicrafts_kishangarh_school",
            "किशनगढ़ चित्रशैली",
            "Kishangarh Shaili-Miniature",
        )
    for number in range(1, 9):
        expected[f"RAC-BAN-{number:03d}"] = (
            "catalog.rajasthan_art_and_culture_painting_and_handicrafts_bandhani_and_leheriya",
            "बंधेज एवं लहरिया",
            "Bandhani",
        )
    for number in range(1, 13):
        expected[f"RAC-LAH-{number:03d}"] = (
            "catalog.rajasthan_art_and_culture_painting_and_handicrafts_bandhani_and_leheriya",
            "बंधेज एवं लहरिया",
            "Lahariya",
        )
    expected["RAC-BAN-005"] = (
        "catalog.rajasthan_art_and_culture_painting_and_handicrafts_bandhani_and_leheriya",
        "बंधेज एवं लहरिया",
        "Main Centers for Bandhani",
    )
    expected["RAC-LAH-009"] = (
        "catalog.rajasthan_art_and_culture_painting_and_handicrafts_bandhani_and_leheriya",
        "बंधेज एवं लहरिया",
        "Tye And Dye",
    )
    expected["RAC-LAH-012"] = (
        "catalog.rajasthan_art_and_culture_painting_and_handicrafts_bandhani_and_leheriya",
        "बंधेज एवं लहरिया",
        "Mothra",
    )
    catalogue_ids = {
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    }
    assert len(expected) == 28
    for item_id, (concept_id, subtopic, evidence_marker) in expected.items():
        item = items[item_id]
        assert item["concept_id"] == concept_id
        assert concept_id in catalogue_ids
        assert item["subject"] == "राजस्थान कला एवं संस्कृति"
        assert item["topic"] == "चित्रकला एवं हस्तशिल्प"
        assert item["subtopic"] == subtopic
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"].startswith("https://handmadeinrajasthan.rajasthan.gov.in/")
        assert evidence_marker in item["source_evidence"]
        assert item["question_text"].count("?") == 1
        assert len(item["question_text"]) <= 240
        assert len(item["answer_text"]) <= 240
    source_locator_contracts = {
        "RAC-BAN-005": (
            "/tyeanddyetobereplacedwithbandhejandlehriya.html",
            "Main Centers for Bandhani",
        ),
        "RAC-LAH-009": ("/tyeanddye.html", "Tye And Dye"),
        "RAC-LAH-012": (
            "/tyeanddyetobereplacedwithbandhejandlehriya.html",
            "Mothra",
        ),
    }
    for item_id, (url_suffix, locator) in source_locator_contracts.items():
        assert items[item_id]["source_url"].endswith(url_suffix)
        assert locator in items[item_id]["source_evidence"]

    new_items = [item for item in parallel if item["one_liner_id"] in expected]
    assert len(new_items) == 28
    assert len({item["one_liner_id"] for item in new_items}) == 28
    assert len(parallel) == 1052
    assert len([item for item in parallel if item["subject"] == "राजस्थान कला एवं संस्कृति"]) == 412
    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    expected_counts = {
        "catalog.rajasthan_art_and_culture_painting_and_handicrafts_kishangarh_school": "10",
        "catalog.rajasthan_art_and_culture_painting_and_handicrafts_bandhani_and_leheriya": "20",
    }
    for concept_id, expected_count in expected_counts.items():
        row = ledger[concept_id]
        assert row["seed_candidates_in_git"] == expected_count
        assert row["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
        assert row["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"


def test_2026_12_08_parallel_gap_batch_13_covers_five_existing_concepts():
    _, history_parallel, parallel, catalogue = _bundle()
    history_items = {item["one_liner_id"]: item for item in history_parallel}
    parallel_items = {item["one_liner_id"]: item for item in parallel}
    expected_history = {
        f"HIS-BIJ-{number:03d}": "catalog.rajasthan_history_peasant_and_tribal_movements_bijolia_movement"
        for number in range(1, 6)
    }
    expected_parallel = {}
    for number in range(1, 6):
        expected_parallel[f"RGEO-NV-{number:03d}"] = ("catalog.rajasthan_geography_climate_and_environment_natural_vegetation", "राजस्थान भूगोल", "जलवायु एवं पर्यावरण", "प्राकृतिक वनस्पति", "forest.rajasthan.gov.in")
        expected_parallel[f"RPO-RPSC-{number:03d}"] = ("catalog.rajasthan_polity_and_administration_rajasthan_state_institutions_state_public_service_commission", "राजस्थान राजव्यवस्था एवं प्रशासन", "राजस्थान के राज्य स्तरीय संस्थान", "राज्य लोक सेवा आयोग", "rpsc.rajasthan.gov.in")
        expected_parallel[f"RAC-TT-{number:03d}"] = ("catalog.rajasthan_art_and_culture_folk_dance_and_music_terah_taali", "राजस्थान कला एवं संस्कृति", "लोक नृत्य एवं संगीत", "तेरह ताली", "foundation.rajasthan.gov.in" if number in (1, 5) else "rajeduboard.rajasthan.gov.in")
        expected_parallel[f"RECO-WT-{number:03d}"] = ("catalog.rajasthan_economy_tourism_and_services_wildlife_tourism", "राजस्थान अर्थव्यवस्था", "पर्यटन एवं सेवाएँ", "वन्यजीव पर्यटन", "environment.rajasthan.gov.in" if number in (1, 2, 3) else "rising.rajasthan.gov.in")
    assert len(expected_history) == 5
    assert len(expected_parallel) == 20
    catalogue_ids = {subtopic["concept_id"] for subject in catalogue["subjects"] for group in subject["topic_groups"] for subtopic in group["subtopics"]}
    for item_id, concept_id in expected_history.items():
        item = history_items[item_id]
        assert item["concept_id"] == concept_id
        assert concept_id in catalogue_ids
        assert item["topic"] == "किसान एवं जनजातीय आंदोलन"
        assert item["subtopic"] == "बिजौलिया किसान आंदोलन"
        assert item["source_url"] == "https://rajeduboard.rajasthan.gov.in/books-2017/12/Histry.pdf"
        assert "मुद्रित पृ." in item["source_evidence"]
        assert item["verification_status"] == "NEEDS_REVIEW"
    for item_id, (concept_id, subject, topic, subtopic, source_marker) in expected_parallel.items():
        item = parallel_items[item_id]
        assert item["concept_id"] == concept_id
        assert concept_id in catalogue_ids
        assert (item["subject"], item["topic"], item["subtopic"]) == (subject, topic, subtopic)
        assert source_marker in item["source_url"]
        assert item["source_url"].startswith("https://")
        assert item["source_evidence"].strip()
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["language_code"] == "hi"
        assert item["question_text"].endswith("?")
        assert item["question_text"].count("?") == 1
        assert len(item["question_text"]) <= 240
        assert len(item["answer_text"]) <= 240
    assert len(history_parallel) == 166
    assert len(parallel) == 1052
    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    for concept_id in ["catalog.rajasthan_history_peasant_and_tribal_movements_bijolia_movement","catalog.rajasthan_geography_climate_and_environment_natural_vegetation","catalog.rajasthan_polity_and_administration_rajasthan_state_institutions_state_public_service_commission","catalog.rajasthan_art_and_culture_folk_dance_and_music_terah_taali","catalog.rajasthan_economy_tourism_and_services_wildlife_tourism"]:
        assert ledger[concept_id]["seed_candidates_in_git"] == ("7" if concept_id.endswith("terah_taali") else "5")
        assert ledger[concept_id]["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
        assert ledger[concept_id]["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"


def test_2026_12_08_parallel_gap_batch_14_covers_five_existing_concepts():
    _, history_parallel, parallel, catalogue = _bundle()
    history_items = {item["one_liner_id"]: item for item in history_parallel}
    parallel_items = {item["one_liner_id"]: item for item in parallel}
    expected_history = {f"HIS-BEG-{n:03d}": "catalog.rajasthan_history_peasant_and_tribal_movements_begun_movement" for n in range(1, 6)}
    expected_parallel = {}
    for n in range(1, 6):
        expected_parallel[f"RGEO-DRO-{n:03d}"] = ("catalog.rajasthan_geography_climate_and_environment_drought","राजस्थान भूगोल","जलवायु एवं पर्यावरण","सूखा","dmrelief.rajasthan.gov.in")
        expected_parallel[f"RPO-SHRC-{n:03d}"] = ("catalog.rajasthan_polity_and_administration_constitutional_and_statutory_bodies_state_human_rights_commission","राजस्थान राजव्यवस्था एवं प्रशासन","संवैधानिक एवं वैधानिक निकाय","राज्य मानवाधिकार आयोग","home.rajasthan.gov.in")
        expected_parallel[f"RAC-MAAN-{n:03d}"] = ("catalog.rajasthan_art_and_culture_folk_dance_and_music_maand","राजस्थान कला एवं संस्कृति","लोक नृत्य एवं संगीत","मांड गायन","tourism.rajasthan.gov.in")
        expected_parallel[f"RECO-PLAN-{n:03d}"] = ("catalog.rajasthan_economy_planning_and_development_state_planning","राजस्थान अर्थव्यवस्था","योजना एवं विकास","राज्य नियोजन","indiacode.nic.in" if n <= 4 else "lsg.urban.rajasthan.gov.in")
    catalogue_ids = {sub["concept_id"] for subject in catalogue["subjects"] for group in subject["topic_groups"] for sub in group["subtopics"]}
    assert len(expected_history) == 5 and len(expected_parallel) == 20
    for item_id, concept_id in expected_history.items():
        item = history_items[item_id]
        assert item["concept_id"] == concept_id and concept_id in catalogue_ids
        assert item["subject"] == "राजस्थान इतिहास"
        assert item["topic"] == "किसान एवं जनजातीय आंदोलन"
        assert item["subtopic"] == "बेगूँ किसान आंदोलन"
        assert item["source_url"] == "https://rajeduboard.rajasthan.gov.in/books-2017/12/Histry.pdf"
        assert "बेगूँ आन्दोलन" in item["source_evidence"]
        assert item["verification_status"] == "NEEDS_REVIEW"
    for item_id, (concept_id, subject, topic, subtopic, marker) in expected_parallel.items():
        item = parallel_items[item_id]
        assert item["concept_id"] == concept_id and concept_id in catalogue_ids
        assert (item["subject"], item["topic"], item["subtopic"]) == (subject,topic,subtopic)
        assert marker in item["source_url"] and item["source_url"].startswith("https://")
        assert item["source_evidence"].strip()
        assert item["verification_status"] == "NEEDS_REVIEW" and item["language_code"] == "hi"
        assert item["question_text"].endswith("?") and item["question_text"].count("?") == 1
        assert len(item["question_text"]) <= 240 and len(item["answer_text"]) <= 240
    assert len(history_parallel) == 166 and len(parallel) == 1052
    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    for concept_id in ["catalog.rajasthan_history_peasant_and_tribal_movements_begun_movement","catalog.rajasthan_geography_climate_and_environment_drought","catalog.rajasthan_polity_and_administration_constitutional_and_statutory_bodies_state_human_rights_commission","catalog.rajasthan_art_and_culture_folk_dance_and_music_maand","catalog.rajasthan_economy_planning_and_development_state_planning"]:
        assert ledger[concept_id]["seed_candidates_in_git"] == ("6" if concept_id.endswith("_maand") else "5")
        assert ledger[concept_id]["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
        assert ledger[concept_id]["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"



def test_2026_12_08_batch_15_adds_five_source_backed_existing_concepts():
    history, history_parallel, parallel, catalogue = _bundle()
    items = [*history, *history_parallel, *parallel]
    by_id = {item["one_liner_id"]: item for item in items}
    expected_history = {
        **{f"HIS-T1818-{n:03d}": ("catalog.rajasthan_history_battles_and_treaties_treaty_of_1818", "jankalyanfile.rajasthan.gov.in") for n in range(1, 6)},
        **{f"HIS-EKI-{n:03d}": ("catalog.rajasthan_history_peasant_and_tribal_movements_eki_movement", "rajeduboard.rajasthan.gov.in") for n in range(1, 6)},
        **{f"HIS-1857-{n:03d}": ("catalog.rajasthan_history_freedom_movement_and_integration_revolt_of_1857_in_rajasthan", "rajeduboard.rajasthan.gov.in") for n in range(1, 6)},
    }
    expected_parallel = {
        **{f"RGEO-CROP-{n:03d}": ("catalog.rajasthan_geography_agriculture_and_resources_major_crops", "राजस्थान भूगोल", "कृषि एवं संसाधन", "प्रमुख फसलें") for n in range(1, 6)},
        **{f"RGEO-LIVE-{n:03d}": ("catalog.rajasthan_geography_agriculture_and_resources_livestock", "राजस्थान भूगोल", "कृषि एवं संसाधन", "पशुधन") for n in range(1, 6)},
    }
    catalogue_ids = {
        sub["concept_id"] for subject in catalogue["subjects"]
        for group in subject["topic_groups"] for sub in group["subtopics"]
    }
    assert len(expected_history) == 15 and len(expected_parallel) == 10
    for item_id, (concept_id, domain) in expected_history.items():
        item = by_id[item_id]
        assert item["concept_id"] == concept_id and concept_id in catalogue_ids
        assert item["subject"] == "राजस्थान इतिहास"
        assert domain in item["source_url"]
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["language_code"] == "hi" and item["source_evidence"].strip()
        assert item["question_text"].endswith("?") and item["question_text"].count("?") == 1
        assert len(item["question_text"]) <= 240 and len(item["answer_text"]) <= 240
    for item_id, (concept_id, subject, topic, subtopic) in expected_parallel.items():
        item = by_id[item_id]
        assert item["concept_id"] == concept_id and concept_id in catalogue_ids
        assert (item["subject"], item["topic"], item["subtopic"]) == (subject, topic, subtopic)
        assert "finance.rajasthan.gov.in" in item["source_url"]
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["language_code"] == "hi" and item["source_evidence"].strip()
        assert item["question_text"].endswith("?") and item["question_text"].count("?") == 1
        assert len(item["question_text"]) <= 240 and len(item["answer_text"]) <= 240
    assert len(history_parallel) == 166 and len(parallel) == 1052
    assert len(items) == 1626
    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    for concept_id in {v[0] for v in expected_history.values()} | {v[0] for v in expected_parallel.values()}:
        assert ledger[concept_id]["seed_candidates_in_git"] == "5"
        assert ledger[concept_id]["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
        assert ledger[concept_id]["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"



def test_2026_12_09_batch_16_adds_five_existing_history_concepts():
    history, history_parallel, parallel, catalogue = _bundle()
    items = [*history, *history_parallel, *parallel]
    by_id = {item["one_liner_id"]: item for item in items}
    expected = {
        **{f"HIS-TRI-{n:03d}": ("catalog.rajasthan_history_peasant_and_tribal_movements_tribal_resistance", "jkk.artandculture.rajasthan.gov.in", "किसान एवं जनजातीय आंदोलन", "जनजातीय प्रतिरोध आंदोलन") for n in range(1, 6)},
        **{f"HIS-PM-{n:03d}": ("catalog.rajasthan_history_peasant_and_tribal_movements_praja_mandal_movements", "rajeduboard.rajasthan.gov.in", "किसान एवं जनजातीय आंदोलन", "प्रजामंडल आंदोलन") for n in range(1, 6)},
        **{f"HIS-FRE-{n:03d}": ("catalog.rajasthan_history_freedom_movement_and_integration_freedom_fighters", "foundation.rajasthan.gov.in", "स्वतंत्रता आंदोलन एवं राजस्थान का एकीकरण", "स्वतंत्रता सेनानी") for n in range(1, 6)},
        **{f"HIS-MAT-{n:03d}": ("catalog.rajasthan_history_freedom_movement_and_integration_matsya_union", "assembly.rajasthan.gov.in", "स्वतंत्रता आंदोलन एवं राजस्थान का एकीकरण", "मत्स्य संघ") for n in range(1, 6)},
        **{f"HIS-GR-{n:03d}": ("catalog.rajasthan_history_freedom_movement_and_integration_formation_of_greater_rajasthan", "assembly.rajasthan.gov.in", "स्वतंत्रता आंदोलन एवं राजस्थान का एकीकरण", "वृहद राजस्थान का गठन") for n in range(1, 6)},
    }
    catalogue_ids = {
        sub["concept_id"] for subject in catalogue["subjects"]
        for group in subject["topic_groups"] for sub in group["subtopics"]
    }
    assert len(expected) == 25
    assert len({item["one_liner_id"] for item in history_parallel}) == len(history_parallel)
    for item_id, (concept_id, domain, topic, subtopic) in expected.items():
        item = by_id[item_id]
        assert item["concept_id"] == concept_id and concept_id in catalogue_ids
        assert item["subject"] == "राजस्थान इतिहास"
        assert (item["topic"], item["subtopic"]) == (topic, subtopic)
        assert domain in item["source_url"] and item["source_url"].startswith("https://")
        assert item["source_evidence"].strip()
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["language_code"] == "hi"
        assert item["question_text"].endswith("?") and item["question_text"].count("?") == 1
        assert len(item["question_text"]) <= 240 and len(item["answer_text"]) <= 240
    assert len(history_parallel) == 166
    assert len(items) == 1626
    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    for concept_id in {details[0] for details in expected.values()}:
        assert ledger[concept_id]["seed_candidates_in_git"] == "5"
        assert ledger[concept_id]["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
        assert ledger[concept_id]["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"


def test_2026_12_09_batch_17_adds_five_existing_source_concepts():
    history, history_parallel, parallel, catalogue = _bundle()
    items = [*history, *history_parallel, *parallel]
    by_id = {item["one_liner_id"]: item for item in items}
    specs = {
        "HIS-INS": ("catalog.rajasthan_history_historical_sources_inscriptions", "राजस्थान इतिहास", "ऐतिहासिक स्रोत", "अभिलेख", {"001":"jkk.artandculture.rajasthan.gov.in", "002":"nmma.nic.in", "003":"nmma.nic.in", "004":"nmma.nic.in", "005":"nmma.nic.in"}),
        "HIS-COIN": ("catalog.rajasthan_history_historical_sources_coins", "राजस्थान इतिहास", "ऐतिहासिक स्रोत", "सिक्के", {"001":"ignca.gov.in", "002":"jkk.artandculture.rajasthan.gov.in", "003":"ignca.gov.in", "004":"nmma.nic.in", "005":"nmma.nic.in"}),
        "HIS-CP": ("catalog.rajasthan_history_historical_sources_copper_plates", "राजस्थान इतिहास", "ऐतिहासिक स्रोत", "ताम्रपत्र", {"001":"tourism.rajasthan.gov.in", "002":"nmma.nic.in", "003":"nmma.nic.in", "004":"nmma.nic.in", "005":"nmma.nic.in"}),
        "HIS-FORT": ("catalog.rajasthan_history_historical_sources_forts_and_historical_monuments", "राजस्थान इतिहास", "ऐतिहासिक स्रोत", "दुर्ग एवं ऐतिहासिक स्मारक", {"001":"whc.unesco.org", "002":"tourism.rajasthan.gov.in", "003":"whc.unesco.org", "004":"whc.unesco.org", "005":"whc.unesco.org"}),
        "RGEO-MET": ("catalog.rajasthan_geography_agriculture_and_resources_metallic_minerals", "राजस्थान भूगोल", "कृषि एवं संसाधन", "धात्विक खनिज", {"001":"istart.rajasthan.gov.in", "002":"mines.rajasthan.gov.in", "003":"mines.rajasthan.gov.in", "004":"mines.rajasthan.gov.in", "005":"mines.rajasthan.gov.in"}),
    }
    expected = {
        f"{prefix}-{number}": (concept, subject, topic, subtopic, domain)
        for prefix, (concept, subject, topic, subtopic, domains) in specs.items()
        for number, domain in domains.items()
    }
    catalogue_ids = {
        sub["concept_id"] for subject in catalogue["subjects"]
        for group in subject["topic_groups"] for sub in group["subtopics"]
    }
    assert len(expected) == 25
    for item_id, (concept, subject, topic, subtopic, domain) in expected.items():
        item = by_id[item_id]
        assert item["concept_id"] == concept and concept in catalogue_ids
        assert (item["subject"], item["topic"], item["subtopic"]) == (subject, topic, subtopic)
        assert domain in item["source_url"] and item["source_url"].startswith("https://")
        assert item["source_evidence"].strip()
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["language_code"] == "hi"
        assert item["question_text"].endswith("?") and item["question_text"].count("?") == 1
        assert len(item["question_text"]) <= 240 and len(item["answer_text"]) <= 240
    assert len(history_parallel) == 166
    assert len(parallel) == 1052
    assert len(items) == 1626
    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    for concept in {v[0] for v in specs.values()}:
        assert ledger[concept]["seed_candidates_in_git"] == "5"
        assert ledger[concept]["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
        assert ledger[concept]["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"

# Batch 17 canonical count and source-provenance regression coverage is maintained here.

def test_2026_12_09_batch_18_fills_five_existing_empty_geography_concepts():
    """Batch 18 adds source-attributed drafts without changing the canonical taxonomy."""
    _, _, parallel, catalogue = _bundle()
    expected = {
        "RGEO-NMM-001": "catalog.rajasthan_geography_agriculture_and_resources_non_metallic_minerals",
        "RGEO-ENR-001": "catalog.rajasthan_geography_agriculture_and_resources_energy_resources",
        "RGEO-TRI-001": "catalog.rajasthan_geography_population_and_human_geography_tribes_and_distribution",
        "RGEO-TRN-001": "catalog.rajasthan_geography_population_and_human_geography_transport_corridors",
        "RGEO-URB-001": "catalog.rajasthan_geography_population_and_human_geography_urban_centres",
    }
    batch = [item for item in parallel if item["one_liner_id"].startswith(("RGEO-NMM-", "RGEO-ENR-", "RGEO-TRI-", "RGEO-TRN-", "RGEO-URB-"))]
    assert len(batch) == 25
    assert len({item["one_liner_id"] for item in batch}) == 25
    assert all(item["verification_status"] == "NEEDS_REVIEW" for item in batch)
    assert all(item["language_code"] == "hi" for item in batch)
    assert all(item["source_url"].startswith("https://") and item["source_evidence"].strip() for item in batch)
    catalogue_ids = {
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    }
    assert set(expected.values()).issubset(catalogue_ids)
    for concept_id in expected.values():
        rows = [item for item in batch if item["concept_id"] == concept_id]
        assert len(rows) == 5, concept_id
        assert all(item["subject"] == "राजस्थान भूगोल" for item in rows)
    assert any("जनगणना 2011" in item["question_text"] for item in batch if item["concept_id"] == expected["RGEO-URB-001"])
    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        rows = {row["concept_id"]: row for row in csv.DictReader(handle)}
    for concept_id in expected.values():
        assert rows[concept_id]["seed_candidates_in_git"] == "5"
        assert rows[concept_id]["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
        assert rows[concept_id]["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"


def test_2026_12_10_parallel_gap_batch_19_adds_26_source_backed_questions():
    """Batch 19 fills five existing Rajasthan concepts across four subjects."""
    _, _, parallel, catalogue = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}
    expected = {
        **{f"RGEO-CEN-{n:03d}": ("catalog.rajasthan_geography_population_and_human_geography_census_2011_basics", "राजस्थान भूगोल", "जनसंख्या एवं मानव भूगोल", "जनगणना 2011 की मूल बातें", "rajswasthya.rajasthan.gov.in") for n in range(1, 6)},
        **{f"RPO-MUN-{n:03d}": ("catalog.rajasthan_polity_and_administration_local_self_government_municipal_corporation_and_council", "राजस्थान राजव्यवस्था एवं प्रशासन", "स्थानीय स्वशासन", "नगर निगम एवं नगर परिषद", "legislative.gov.in") for n in range(1, 7)},
        **{f"RPO-DIS-{n:03d}": ("catalog.rajasthan_polity_and_administration_administration_and_law_district_administration", "राजस्थान राजव्यवस्था एवं प्रशासन", "प्रशासन एवं कानून", "जिला प्रशासन", "jankalyanfile.rajasthan.gov.in") for n in range(1, 6)},
        **{f"RAC-MEW-{n:03d}": ("catalog.rajasthan_art_and_culture_painting_and_handicrafts_mewar_school", "राजस्थान कला एवं संस्कृति", "चित्रकला एवं हस्तशिल्प", "मेवाड़ चित्रशैली", "rajeduboard.rajasthan.gov.in") for n in range(1, 6)},
        **{f"RECO-EMP-{n:03d}": ("catalog.rajasthan_economy_planning_and_development_employment_and_skill_development", "राजस्थान अर्थव्यवस्था", "योजना एवं विकास", "रोजगार एवं कौशल विकास", "employment.livelihoods.rajasthan.gov.in") for n in range(1, 6)},
    }
    assert len(expected) == 26
    concept_ids = {
        sub["concept_id"] for subject in catalogue["subjects"]
        for group in subject["topic_groups"] for sub in group["subtopics"]
    }
    assert set(expected).issubset(items)
    for item_id, (concept, subject, topic, subtopic, domain) in expected.items():
        item = items[item_id]
        assert item["concept_id"] == concept and concept in concept_ids
        assert (item["subject"], item["topic"], item["subtopic"]) == (subject, topic, subtopic)
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert domain in item["source_url"]
        assert item["source_url"].startswith("https://")
        assert item["source_evidence"].strip()
        assert item["question_text"].endswith("?")
        assert item["question_text"].count("?") + item["question_text"].count("？") == 1
        assert len(item["question_text"]) <= 240 and len(item["answer_text"]) <= 240
    all_items = [
        *json.loads((ASSETS / "rajasthan_history_chapter_2_drafts.json").read_text(encoding="utf-8")),
        *json.loads((ASSETS / "rajasthan_history_parallel_drafts.json").read_text(encoding="utf-8")),
        *parallel,
    ]
    assert len(all_items) == 1626
    assert len({item["one_liner_id"] for item in all_items}) == 1626
    stems = [_normalise(item["question_text"]) for item in all_items]
    assert len(stems) == len(set(stems)) == 1626
    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    expected_counts = {
        "catalog.rajasthan_geography_population_and_human_geography_census_2011_basics": 5,
        "catalog.rajasthan_polity_and_administration_local_self_government_municipal_corporation_and_council": 6,
        "catalog.rajasthan_polity_and_administration_administration_and_law_district_administration": 5,
        "catalog.rajasthan_art_and_culture_painting_and_handicrafts_mewar_school": 7,
        "catalog.rajasthan_economy_planning_and_development_employment_and_skill_development": 5,
    }
    for concept_id, count in expected_counts.items():
        assert ledger[concept_id]["seed_candidates_in_git"] == str(count)
        assert ledger[concept_id]["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
        assert ledger[concept_id]["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"


    
def test_2026_12_10_batch_20_hill_forts_adds_ten_source_backed_candidates():
    """Batch 20 fills the existing Hill Forts concept without adding taxonomy."""
    _, _, parallel, catalogue = _bundle()
    by_id = {item["one_liner_id"]: item for item in parallel}
    concept_id = "catalog.rajasthan_art_and_culture_architecture_and_heritage_hill_forts"
    expected_ids = {f"RAC-HF-{number:03d}" for number in range(1, 11)}
    assert expected_ids.issubset(by_id)
    catalogue_ids = {
        sub["concept_id"] for subject in catalogue["subjects"]
        for group in subject["topic_groups"] for sub in group["subtopics"]
    }
    assert concept_id in catalogue_ids
    candidates = [by_id[item_id] for item_id in expected_ids]
    assert len(candidates) == 10
    for item in candidates:
        assert item["concept_id"] == concept_id
        assert (item["subject"], item["topic"], item["subtopic"]) == (
            "राजस्थान कला एवं संस्कृति", "स्थापत्य एवं विरासत", "पर्वतीय दुर्ग"
        )
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"] == "https://whc.unesco.org/en/list/247"
        assert "UNESCO World Heritage Centre" in item["source_evidence"]
        assert item["question_text"].endswith("?")
        assert item["question_text"].count("?") + item["question_text"].count("？") == 1
        assert len(item["question_text"]) <= 240 and len(item["answer_text"]) <= 240
    all_items = [
        *json.loads((ASSETS / "rajasthan_history_chapter_2_drafts.json").read_text(encoding="utf-8")),
        *json.loads((ASSETS / "rajasthan_history_parallel_drafts.json").read_text(encoding="utf-8")),
        *parallel,
    ]
    assert len(parallel) == 1052
    assert len(all_items) == 1626
    assert len({item["one_liner_id"] for item in all_items}) == 1626
    stems = [_normalise(item["question_text"]) for item in all_items]
    assert len(stems) == len(set(stems)) == 1626
    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    row = ledger[concept_id]
    assert row["seed_candidates_in_git"] == "15"
    assert row["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
    assert row["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"



def test_2026_12_10_batch_21_revenue_and_haveli_candidates_use_existing_concepts():
    """Batch 21 closes two existing gaps with official-source-attributed Hindi Q&A."""
    _, _, parallel, catalogue = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}
    specs = {
        "catalog.rajasthan_polity_and_administration_administration_and_law_revenue_administration": {
            "prefix": "RPO-REV", "count": 10,
            "subject": "राजस्थान राजव्यवस्था एवं प्रशासन",
            "topic": "प्रशासन एवं कानून", "subtopic": "राजस्व प्रशासन",
        },
        "catalog.rajasthan_art_and_culture_architecture_and_heritage_havelis": {
            "prefix": "RAC-HAV", "count": 8,
            "subject": "राजस्थान कला एवं संस्कृति",
            "topic": "स्थापत्य एवं विरासत", "subtopic": "हवेलियाँ",
        },
    }
    catalogue_ids = {
        sub["concept_id"] for subject in catalogue["subjects"]
        for group in subject["topic_groups"] for sub in group["subtopics"]
    }
    for concept_id, spec in specs.items():
        assert concept_id in catalogue_ids
        expected_ids = {f'{spec["prefix"]}-{n:03d}' for n in range(1, spec["count"] + 1)}
        assert expected_ids.issubset(items)
        candidates = [items[item_id] for item_id in expected_ids]
        assert len(candidates) == spec["count"]
        for item in candidates:
            assert item["concept_id"] == concept_id
            assert (item["subject"], item["topic"], item["subtopic"]) == (
                spec["subject"], spec["topic"], spec["subtopic"]
            )
            assert item["language_code"] == "hi"
            assert item["verification_status"] == "NEEDS_REVIEW"
            assert item["source_url"].startswith("https://")
            assert item["source_evidence"].strip()
            assert item["question_text"].endswith("?")
            assert item["question_text"].count("?") + item["question_text"].count("？") == 1
            assert len(item["question_text"]) <= 240 and len(item["answer_text"]) <= 240
    revenue = [items[f"RPO-REV-{n:03d}"] for n in range(1, 11)]
    assert all("landrevenue.rajasthan.gov.in" in item["source_url"] for item in revenue[:9])
    assert revenue[9]["source_url"] == "https://apnakhata.rajasthan.gov.in/LrcLogin.aspx"
    havelis = [items[f"RAC-HAV-{n:03d}"] for n in range(1, 9)]
    assert all(item["source_url"] == "https://www.tourism.rajasthan.gov.in/shekhawati.html" for item in havelis)
    all_items = [
        *json.loads((ASSETS / "rajasthan_history_chapter_2_drafts.json").read_text(encoding="utf-8")),
        *json.loads((ASSETS / "rajasthan_history_parallel_drafts.json").read_text(encoding="utf-8")),
        *parallel,
    ]
    assert len(parallel) == 1052
    assert len(all_items) == 1626
    assert len({item["one_liner_id"] for item in all_items}) == 1626
    stems = [_normalise(item["question_text"]) for item in all_items]
    assert len(stems) == len(set(stems)) == 1626
    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    for concept_id, expected_count in ((list(specs)[0], "10"), (list(specs)[1], "9")):
        row = ledger[concept_id]
        assert row["seed_candidates_in_git"] == expected_count
        assert row["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
        assert row["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"




def test_2026_12_11_batch_23_rti_and_women_child_commissions_use_existing_concepts():
    """Batch 23 adds source-located RTI and commission drafts without taxonomy changes."""
    _, _, parallel, catalogue = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}
    specs = {
        "catalog.rajasthan_polity_and_administration_administration_and_law_rti_and_citizen_services": ("RPO-RTI", "सूचना का अधिकार एवं नागरिक सेवाएँ", 10),
        "catalog.rajasthan_polity_and_administration_rajasthan_state_institutions_state_commissions_for_women_and_children": ("RPO-WCC", "महिला एवं बाल आयोग", 20),
    }
    concepts = {sub["concept_id"] for subject in catalogue["subjects"] for group in subject["topic_groups"] for sub in group["subtopics"]}
    for concept_id, (prefix, subtopic, count) in specs.items():
        assert concept_id in concepts
        for n in range(1, count + 1):
            item = items[f"{prefix}-{n:03d}"]
            assert item["concept_id"] == concept_id
            assert item["subject"] == "राजस्थान राजव्यवस्था एवं प्रशासन"
            assert item["subtopic"] == subtopic
            assert item["language_code"] == "hi"
            assert item["verification_status"] == "NEEDS_REVIEW"
            assert item["source_url"].startswith("https://")
            assert item["source_evidence"].strip()
            assert item["question_text"].endswith("?")
            assert len(item["question_text"]) <= 240 and len(item["answer_text"]) <= 240
    assert "120 days" in items["RPO-RTI-003"]["source_evidence"]
    assert items["RPO-RTI-010"]["source_url"].endswith("rti_rules_2005.pdf&type=rule")
    assert "Section 3(2)" in items["RPO-WCC-003"]["source_evidence"]
    assert "23 February 2010" in items["RPO-WCC-011"]["source_evidence"]
    all_items = [
        *json.loads((ASSETS / "rajasthan_history_chapter_2_drafts.json").read_text(encoding="utf-8")),
        *json.loads((ASSETS / "rajasthan_history_parallel_drafts.json").read_text(encoding="utf-8")),
        *parallel,
    ]
    assert len(parallel) == 1052 and len(all_items) == 1626
    ids = [item["one_liner_id"] for item in all_items]
    stems = [_normalise(item["question_text"]) for item in all_items]
    assert len(ids) == len(set(ids)) == len(stems) == len(set(stems)) == 1626


def test_2026_12_10_batch_22_police_administration_and_stepwells_use_existing_concepts():
    """Batch 22 fills Police Administration and Stepwells from official sources."""
    _, _, parallel, catalogue = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}
    specs = {
        "catalog.rajasthan_polity_and_administration_administration_and_law_police_administration": {
            "prefix": "RPO-POL", "count": 10,
            "subject": "राजस्थान राजव्यवस्था एवं प्रशासन",
            "topic": "प्रशासन एवं कानून", "subtopic": "पुलिस प्रशासन",
        },
        "catalog.rajasthan_art_and_culture_architecture_and_heritage_stepwells": {
            "prefix": "RAC-SW", "count": 10,
            "subject": "राजस्थान कला एवं संस्कृति",
            "topic": "स्थापत्य एवं विरासत", "subtopic": "बावड़ियाँ",
        },
    }
    catalogue_ids = {
        sub["concept_id"] for subject in catalogue["subjects"]
        for group in subject["topic_groups"] for sub in group["subtopics"]
    }
    for concept_id, spec in specs.items():
        assert concept_id in catalogue_ids
        expected_ids = {f'{spec["prefix"]}-{n:03d}' for n in range(1, spec["count"] + 1)}
        assert expected_ids.issubset(items)
        for item_id in expected_ids:
            item = items[item_id]
            assert item["concept_id"] == concept_id
            assert (item["subject"], item["topic"], item["subtopic"]) == (
                spec["subject"], spec["topic"], spec["subtopic"]
            )
            assert item["language_code"] == "hi"
            assert item["verification_status"] == "NEEDS_REVIEW"
            assert item["source_url"].startswith("https://")
            assert item["source_evidence"].strip()
            assert item["question_text"].endswith("?")
            assert item["question_text"].count("?") + item["question_text"].count("？") == 1
            assert len(item["question_text"]) <= 240 and len(item["answer_text"]) <= 240
    police = [items[f"RPO-POL-{n:03d}"] for n in range(1, 11)]
    assert items["RPO-POL-001"]["answer_text"] == "राजस्थान राज्य सरकार के पास।"
    assert "Section 12" in items["RPO-POL-001"]["source_evidence"]
    assert all(item["source_url"] == "https://police.rajasthan.gov.in/old/Rajpolice/pdf/policeact-english.pdf" for item in police)
    stepwells = [items[f"RAC-SW-{n:03d}"] for n in range(1, 11)]
    assert items["RAC-SW-006"]["answer_text"] == "लगभग 3,500 सीढ़ियाँ।"
    assert "3,500" in items["RAC-SW-006"]["source_evidence"]
    assert all(item["source_url"] == "https://www.tourism.rajasthan.gov.in/content/rajasthan-tourism/en/tourist-destinations/chand-baori.html" for item in stepwells)
    all_items = [
        *json.loads((ASSETS / "rajasthan_history_chapter_2_drafts.json").read_text(encoding="utf-8")),
        *json.loads((ASSETS / "rajasthan_history_parallel_drafts.json").read_text(encoding="utf-8")),
        *parallel,
    ]
    assert len(parallel) == 1052
    assert len(all_items) == 1626
    assert len({item["one_liner_id"] for item in all_items}) == 1626
    stems = [_normalise(item["question_text"]) for item in all_items]
    assert len(stems) == len(set(stems)) == 1626
    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    for concept_id, expected_count in ((list(specs)[0], "10"), (list(specs)[1], "11")):
        row = ledger[concept_id]
        assert row["seed_candidates_in_git"] == expected_count
        assert row["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
        assert row["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"



def test_2026_12_11_batch_24_temples_and_chhatris_use_existing_concepts_and_official_sources():
    _, _, parallel, catalogue = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}
    temple_concept = "catalog.rajasthan_art_and_culture_architecture_and_heritage_temples"
    chhatri_concept = "catalog.rajasthan_art_and_culture_architecture_and_heritage_cenotaphs_and_chhatris"
    expected_ids = {f"RAC-TEM-{number:03d}" for number in range(1, 20)} | {
        f"RAC-CHH-{number:03d}" for number in range(1, 16)
    }
    assert len(expected_ids) == 34
    assert expected_ids.issubset(items)
    concepts = {
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    }
    assert temple_concept in concepts and chhatri_concept in concepts
    for item_id in expected_ids:
        item = items[item_id]
        is_temple = item_id.startswith("RAC-TEM-")
        expected_concept = temple_concept if is_temple else chhatri_concept
        assert item["concept_id"] == expected_concept
        assert item["subject"] == "राजस्थान कला एवं संस्कृति"
        assert item["topic"] == "स्थापत्य एवं विरासत"
        assert item["subtopic"] == ("मंदिर" if is_temple else "छतरियाँ एवं स्मारक")
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"].startswith("https://")
        assert item["source_evidence"].strip()
        if is_temple:
            assert "rajeduboard.rajasthan.gov.in" in item["source_url"]
            assert "printed p." in item["source_evidence"]
        else:
            assert "tourism.rajasthan.gov.in" in item["source_url"]
            assert "heading" in item["source_evidence"]
    assert len([item for item in parallel if item["concept_id"] == temple_concept]) == 24
    assert len([item for item in parallel if item["concept_id"] == chhatri_concept]) == 16


def test_2026_12_11_batch_25_language_tribe_classification_and_public_finance_sources():
    _, _, parallel, catalogue = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}
    expected = {}
    expected.update({f"RAC-DIA-{n:03d}": "catalog.rajasthan_art_and_culture_language_tribes_and_traditions_rajasthani_dialects" for n in range(1, 23)})
    expected.update({f"RAC-BHIL-{n:03d}": "catalog.rajasthan_art_and_culture_language_tribes_and_traditions_bhil" for n in range(1, 3)})
    expected.update({f"RAC-MEE-{n:03d}": "catalog.rajasthan_art_and_culture_language_tribes_and_traditions_meena" for n in range(1, 3)})
    expected.update({f"RAC-GAR-{n:03d}": "catalog.rajasthan_art_and_culture_language_tribes_and_traditions_garasia" for n in range(1, 3)})
    expected.update({f"RECO-PF-{n:03d}": "catalog.rajasthan_economy_planning_and_development_public_finance_basics" for n in range(1, 19)})
    assert len(expected) == 46
    assert set(expected).issubset(items)
    concepts = {
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    }
    for item_id, concept in expected.items():
        item = items[item_id]
        assert item["concept_id"] == concept
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"].startswith("https://")
        assert item["source_evidence"].strip()
        assert concept in concepts
    for number in range(1, 23):
        item = items[f"RAC-DIA-{number:03d}"]
        assert "rajeduboard.rajasthan.gov.in" in item["source_url"]
        assert "printed p.12" in item["source_evidence"]
    for number in range(1, 3):
        for prefix in ("RAC-BHIL", "RAC-MEE", "RAC-GAR"):
            item = items[f"{prefix}-{number:03d}"]
            assert "sje.rajasthan.gov.in" in item["source_url"]
            assert "Scheduled Tribes in Rajasthan" in item["source_evidence"]
    for number in range(1, 19):
        item = items[f"RECO-PF-{number:03d}"]
        assert "finance.rajasthan.gov.in" in item["source_url"]
        if number >= 10:
            assert "B.E. 2026-27" in item["source_evidence"]
    assert items["RECO-PF-017"]["answer_text"] == "लगभग ₹79,492.52 करोड़, जो GSDP का 3.69 प्रतिशत है।"

def test_2026_12_11_batch_26_traditional_dress_and_ornaments_is_source_located():
    """Batch 26 plus RBSE p.64 extension holds 72 Hindi review-pending candidates under one existing concept."""
    _, _, parallel, catalogue = _bundle()
    concept_id = "catalog.rajasthan_art_and_culture_language_tribes_and_traditions_traditional_dress_and_ornaments"
    catalogue_ids = {
        sub["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for sub in group["subtopics"]
    }
    assert concept_id in catalogue_ids
    items = {item["one_liner_id"]: item for item in parallel}
    expected_ids = {f"RAC-DRESS-{number:03d}" for number in range(1, 65)} | {f"RBSE-HC-{number:03d}" for number in range(133, 141)}
    assert expected_ids.issubset(items)
    assert sum(item["concept_id"] == concept_id for item in parallel) == 72

    printed_page = {
        **{f"RAC-DRESS-{n:03d}": 59 for n in range(1, 10)},
        **{f"RAC-DRESS-{n:03d}": 60 for n in range(10, 15)},
        **{f"RAC-DRESS-{n:03d}": 61 for n in range(15, 24)},
        **{f"RAC-DRESS-{n:03d}": 62 for n in range(24, 31)},
        **{f"RAC-DRESS-{n:03d}": 63 for n in range(31, 41)},
        **{f"RAC-DRESS-{n:03d}": 59 for n in range(41, 44)},
        **{f"RAC-DRESS-{n:03d}": 60 for n in range(44, 47)},
        **{f"RAC-DRESS-{n:03d}": 61 for n in range(47, 50)},
        **{f"RAC-DRESS-{n:03d}": 62 for n in range(50, 59)},
        **{f"RAC-DRESS-{n:03d}": 63 for n in range(59, 65)},
        **{f"RBSE-HC-{n:03d}": 64 for n in range(133, 141)},
    }
    for item_id in expected_ids:
        item = items[item_id]
        page = printed_page[item_id]
        assert item["concept_id"] == concept_id
        assert item["subject"] == "राजस्थान कला एवं संस्कृति"
        assert item["topic"] == "भाषा, जनजातियाँ एवं परंपराएँ"
        assert item["subtopic"] == "पारंपरिक वेशभूषा एवं आभूषण"
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"] == (
            "https://rajeduboard.rajasthan.gov.in/books-2019/books-2022/cls10/HistorynCulture.pdf"
            f"#page={page + 10}"
        )
        assert f"मुद्रित पृ. {page}" in item["source_evidence"]
        assert item["question_text"].endswith("?")
        assert item["question_text"].count("?") == 1
        assert len(item["question_text"]) <= 240
        assert len(item["answer_text"]) <= 240

    assert items["RAC-DRESS-021"]["answer_text"] == (
        "एक ओर तिरछी धारियाँ लहरिया कहलाती हैं; दोनों ओर से आकर एक-दूसरे को काटने वाली धारियाँ मोठड़ा कहलाती हैं।"
    )
    assert items["RAC-DRESS-014"]["answer_text"] == "सिलाई, रंगाई और छपाई।"
    assert items["RAC-DRESS-039"]["answer_text"] == (
        "कानों में मुर्कियाँ, लौंग, झाले और छेलकड़ी; हाथों में बाजूबंद, कड़ा और नरमुख।"
    )
    assert items["RAC-DRESS-063"]["answer_text"] == "गले में हँसुली, हाथों और पैरों में कड़े तथा कानों में मोती या लौंग।"
    assert items["RAC-DRESS-064"]["answer_text"] == "कड़ूल्या।"

    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    row = ledger[concept_id]
    assert row["seed_candidates_in_git"] == "72"
    assert row["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
    assert row["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"
    rajasthan_rows = [
        record for record in ledger.values()
        if record["subject"].startswith("राजस्थान")
    ]
    counts = [int(record["seed_candidates_in_git"] or 0) for record in rajasthan_rows]
    assert len(rajasthan_rows) == 267
    assert sum(counts) == 1627
    assert sum(value > 0 for value in counts) == 148
    assert sum(value == 0 for value in counts) == 119

    all_items = [
        *json.loads((ASSETS / "rajasthan_history_chapter_2_drafts.json").read_text(encoding="utf-8")),
        *json.loads((ASSETS / "rajasthan_history_parallel_drafts.json").read_text(encoding="utf-8")),
        *parallel,
    ]
    ids = [item["one_liner_id"] for item in all_items]
    stems = [_normalise(item["question_text"]) for item in all_items]
    assert len(all_items) == 1626
    assert len(ids) == len(set(ids)) == len(stems) == len(set(stems)) == 1626

def test_2026_12_11_low_depth_parallel_increment_adds_35_existing_concept_candidates():
    """The supplementary low-depth batch adds reviewed-later drafts without taxonomy changes."""
    _, history_parallel, parallel, catalogue = _bundle()
    by_id = {item["one_liner_id"]: item for item in parallel}
    specs = {
        "RLOC": (4, "catalog.rajasthan_geography_location_and_physical_features_location_and_extent",
                 "राजस्थान भूगोल", "स्थिति एवं भौतिक स्वरूप", "स्थिति एवं विस्तार", "foundation.rajasthan.gov.in"),
        "RARG": (4, "catalog.rajasthan_geography_location_and_physical_features_aravalli_range",
                 "राजस्थान भूगोल", "स्थिति एवं भौतिक स्वरूप", "अरावली पर्वतमाला", "environment.rajasthan.gov.in"),
        "REPL": (3, "catalog.rajasthan_geography_location_and_physical_features_eastern_plains",
                 "राजस्थान भूगोल", "स्थिति एवं भौतिक स्वरूप", "पूर्वी मैदानी प्रदेश", "foundation.rajasthan.gov.in"),
        "RECO-IND": (6, "catalog.rajasthan_economy_minerals_and_industry_industrial_areas",
                     "राजस्थान अर्थव्यवस्था", "खनिज एवं उद्योग", "औद्योगिक क्षेत्र", "riico.rajasthan.gov.in"),
        "RECO-SOLAR": (4, "catalog.rajasthan_economy_energy_and_infrastructure_solar_energy",
                       "राजस्थान अर्थव्यवस्था", "ऊर्जा एवं आधारभूत संरचना", "सौर ऊर्जा", "energy.rajasthan.gov.in"),
        "RECO-WIND": (3, "catalog.rajasthan_economy_energy_and_infrastructure_wind_energy",
                      "राजस्थान अर्थव्यवस्था", "ऊर्जा एवं आधारभूत संरचना", "पवन ऊर्जा", "energy.rajasthan.gov.in"),
        "RECO-POWER": (3, "catalog.rajasthan_economy_energy_and_infrastructure_power_projects",
                       "राजस्थान अर्थव्यवस्था", "ऊर्जा एवं आधारभूत संरचना", "विद्युत परियोजनाएँ", "energy.rajasthan.gov.in"),
        "RECO-HER": (5, "catalog.rajasthan_economy_tourism_and_services_heritage_tourism",
                     "राजस्थान अर्थव्यवस्था", "पर्यटन एवं सेवाएँ", "विरासत पर्यटन", "tourism.rajasthan.gov.in"),
        "RAC-PUSH": (3, "catalog.rajasthan_art_and_culture_fairs_and_festivals_pushkar_fair",
                     "राजस्थान कला एवं संस्कृति", "मेले एवं त्योहार", "पुष्कर मेला", "tourism.rajasthan.gov.in"),
    }
    expected_ids = set()
    total_new = 0
    catalogue_ids = {
        sub["concept_id"] for subject in catalogue["subjects"]
        for group in subject["topic_groups"] for sub in group["subtopics"]
    }
    for prefix, (count, concept_id, subject, topic, subtopic, domain) in specs.items():
        ids = {f"{prefix}-{number:03d}" for number in (
            range(4, 7) if prefix == "RAC-PUSH" else range(1, count + 1)
        )}
        if prefix == "RAC-PUSH":
            ids = {f"RAC-PUSH-{number:03d}" for number in range(4, 7)}
        assert len(ids) == count
        expected_ids.update(ids)
        total_new += count
        assert concept_id in catalogue_ids
        for item_id in ids:
            item = by_id[item_id]
            assert item["concept_id"] == concept_id
            assert (item["subject"], item["topic"], item["subtopic"]) == (subject, topic, subtopic)
            assert domain in item["source_url"]
            assert item["source_url"].startswith("https://")
            assert item["language_code"] == "hi"
            assert item["verification_status"] == "NEEDS_REVIEW"
            assert item["question_text"].strip() and item["answer_text"].strip()
            assert item["question_text"].endswith("?")
            assert item["question_text"].count("?") + item["question_text"].count("？") == 1
            assert item["source_evidence"].strip()
            assert len(item["question_text"]) <= 240 and len(item["answer_text"]) <= 240

    assert total_new == 35
    assert len(expected_ids) == 35
    assert expected_ids.issubset(by_id)
    new_rows = [by_id[item_id] for item_id in expected_ids]
    assert len({item["one_liner_id"] for item in new_rows}) == 35
    assert len({_normalise(item["question_text"]) for item in new_rows}) == 35
    assert len(parallel) == 1052
    all_items = [
        *json.loads((ASSETS / "rajasthan_history_chapter_2_drafts.json").read_text(encoding="utf-8")),
        *history_parallel,
        *parallel,
    ]
    stems = [_normalise(item["question_text"]) for item in all_items]
    ids = [item["one_liner_id"] for item in all_items]
    assert len(all_items) == 1626
    assert len(ids) == len(set(ids)) == 1626
    assert len(stems) == len(set(stems)) == 1626

    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    expected_counts = {
        "catalog.rajasthan_geography_location_and_physical_features_location_and_extent": "5",
        "catalog.rajasthan_geography_location_and_physical_features_aravalli_range": "5",
        "catalog.rajasthan_geography_location_and_physical_features_eastern_plains": "4",
        "catalog.rajasthan_economy_minerals_and_industry_industrial_areas": "7",
        "catalog.rajasthan_economy_energy_and_infrastructure_solar_energy": "5",
        "catalog.rajasthan_economy_energy_and_infrastructure_wind_energy": "4",
        "catalog.rajasthan_economy_energy_and_infrastructure_power_projects": "5",
        "catalog.rajasthan_economy_tourism_and_services_heritage_tourism": "6",
        "catalog.rajasthan_art_and_culture_fairs_and_festivals_pushkar_fair": "7",
    }
    for concept_id, count in expected_counts.items():
        assert ledger[concept_id]["seed_candidates_in_git"] == count
        assert ledger[concept_id]["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"
        assert ledger[concept_id]["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"

def test_2026_12_11_chambal_river_direct_increment_adds_17_officially_located_candidates():
    """Direct Chambal River study-note candidates are added under the existing concept."""
    _, history_parallel, parallel, catalogue = _bundle()
    concept_id = "catalog.rajasthan_geography_rivers_and_drainage_chambal_river"
    catalogue_ids = {
        sub["concept_id"] for subject in catalogue["subjects"]
        for group in subject["topic_groups"] for sub in group["subtopics"]
    }
    assert concept_id in catalogue_ids
    by_id = {item["one_liner_id"]: item for item in parallel}
    expected = {
        **{f"RGEO-CHM-{n:03d}": "cwc.gov.in" for n in range(1, 12)},
        **{f"RGEO-CHM-TUR-{n:03d}": "tourism.rajasthan.gov.in" for n in range(1, 7)},
    }
    assert len(expected) == 17
    assert set(expected).issubset(by_id)
    assert sum(item["concept_id"] == concept_id for item in parallel) == 17
    for item_id, domain in expected.items():
        item = by_id[item_id]
        assert item["concept_id"] == concept_id
        assert item["subject"] == "राजस्थान भूगोल"
        assert item["topic"] == "नदियाँ एवं अपवाह तंत्र"
        assert item["subtopic"] == "चंबल नदी"
        assert domain in item["source_url"]
        assert item["source_url"].startswith("https://")
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["question_text"].strip() and item["answer_text"].strip()
        assert item["question_text"].endswith("?")
        assert item["question_text"].count("?") + item["question_text"].count("？") == 1
        assert item["source_evidence"].strip()
        assert len(item["question_text"]) <= 240 and len(item["answer_text"]) <= 240
    assert by_id["RGEO-CHM-001"]["answer_text"] == "चर्मण्वती।"
    assert by_id["RGEO-CHM-005"]["answer_text"] == "854 मीटर।"
    assert by_id["RGEO-CHM-009"]["answer_text"] == "1,42,221 वर्ग किलोमीटर।"
    assert by_id["RGEO-CHM-TUR-003"]["answer_text"] == "कुल 26 घाट।"

    new_rows = [by_id[item_id] for item_id in expected]
    assert len({_normalise(item["question_text"]) for item in new_rows}) == 17
    assert len(parallel) == 1052
    all_items = [
        *json.loads((ASSETS / "rajasthan_history_chapter_2_drafts.json").read_text(encoding="utf-8")),
        *history_parallel,
        *parallel,
    ]
    ids = [item["one_liner_id"] for item in all_items]
    stems = [_normalise(item["question_text"]) for item in all_items]
    assert len(all_items) == 1626
    assert len(ids) == len(set(ids)) == 1626
    assert len(stems) == len(set(stems)) == 1626

    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    row = ledger[concept_id]
    # 17 direct new rows plus the pre-existing Banas→Chambal related reference.
    assert row["seed_candidates_in_git"] == "18"
    assert row["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
    assert row["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"
    assert row["exam_syllabus_status"] == "NOT_YET_MAPPED_TO_EXAM_SPECIFIC_OFFICIAL_SYLLABUS"



def test_2026_12_12_luni_banas_mahi_increment_and_banas_source_correction():
    """18 new source-located Hindi candidates extend three existing river concepts."""
    _, _, parallel, catalogue = _bundle()
    by_id = {item["one_liner_id"]: item for item in parallel}
    expected = {
        **{f"RGEO-LUN-{n:03d}": ("catalog.rajasthan_geography_rivers_and_drainage_luni_river",
            "लूणी नदी", "phedwater.rajasthan.gov.in", "मुद्रित पृ. 1") for n in range(1, 8)},
        **{f"RGEO-BAN-{n:03d}": ("catalog.rajasthan_geography_rivers_and_drainage_banas_river",
            "बनास नदी", "environment.rajasthan.gov.in", "मुद्रित पृ. 5") for n in range(1, 6)},
        **{f"RGEO-MAH-{n:03d}": ("catalog.rajasthan_geography_rivers_and_drainage_mahi_river",
            "माही नदी", "phedwater.rajasthan.gov.in", "मुद्रित पृ. 1") for n in range(1, 7)},
    }
    assert len(expected) == 18
    catalogue_ids = {
        sub["concept_id"] for subject in catalogue["subjects"]
        for group in subject["topic_groups"] for sub in group["subtopics"]
    }
    for item_id, (concept, subtopic, host, locator) in expected.items():
        item = by_id[item_id]
        assert item["concept_id"] == concept
        assert concept in catalogue_ids
        assert (item["subject"], item["topic"], item["subtopic"]) == (
            "राजस्थान भूगोल", "नदियाँ एवं अपवाह तंत्र", subtopic
        )
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert host in item["source_url"]
        assert locator in item["source_evidence"]
        assert item["question_text"].endswith("?")
        assert item["source_url"].startswith("https://")
    corrected = by_id["RGEO-011"]
    assert corrected["question_text"] == "बनास नदी किस नदी की सहायक नदी है?"
    assert corrected["answer_text"] == "चंबल नदी की।"
    assert "environment.rajasthan.gov.in" in corrected["source_url"]
    assert "मुद्रित पृ. 5" in corrected["source_evidence"]

    counts = Counter(item["concept_id"] for item in parallel)
    assert counts["catalog.rajasthan_geography_rivers_and_drainage_luni_river"] == 9
    assert counts["catalog.rajasthan_geography_rivers_and_drainage_banas_river"] == 7
    assert counts["catalog.rajasthan_geography_rivers_and_drainage_mahi_river"] == 10

    all_items = [
        *json.loads((ASSETS / "rajasthan_history_chapter_2_drafts.json").read_text(encoding="utf-8")),
        *json.loads((ASSETS / "rajasthan_history_parallel_drafts.json").read_text(encoding="utf-8")),
        *parallel,
    ]
    ids = [item["one_liner_id"] for item in all_items]
    stems = [_normalise(item["question_text"]) for item in all_items]
    assert len(all_items) == 1626
    assert len(ids) == len(set(ids)) == 1626
    assert len(stems) == len(set(stems)) == 1626


def test_2026_12_12_phase656_depth_increment_adds_42_official_source_candidates():
    history, history_parallel, parallel, _ = _bundle()
    concepts = {
    "rain": "catalog.rajasthan_geography_climate_and_environment_rainfall",
    "climate": "catalog.rajasthan_geography_climate_and_environment_climate_regions",
    "irrigation": "catalog.rajasthan_geography_agriculture_and_resources_irrigation",
    "livestock": "catalog.rajasthan_economy_agriculture_and_livestock_animal_husbandry",
    "court": "catalog.rajasthan_polity_and_administration_state_government_rajasthan_high_court",
    "sfc": "catalog.rajasthan_polity_and_administration_rajasthan_state_institutions_state_finance_commission"
}
    by_id = {item["one_liner_id"]: item for item in parallel}
    expected = {}
    expected.update({f"RGEO-RNF-{n:03d}": (concepts["rain"], "राजस्थान भूगोल", "जलवायु एवं पर्यावरण", "वर्षा", "imdpune.gov.in", "मुद्रित पृ. 8") for n in range(1, 7)})
    expected.update({f"RGEO-CRG-{n:03d}": (concepts["climate"], "राजस्थान भूगोल", "जलवायु एवं पर्यावरण", "जलवायु प्रदेश", "imdpune.gov.in", "मुद्रित पृ. 3–4") for n in range(1, 7)})
    expected.update({f"RGEO-IRR-{n:03d}": (concepts["irrigation"], "राजस्थान भूगोल", "कृषि एवं संसाधन", "सिंचाई", "finance.rajasthan.gov.in", "मुद्रित पृ. 223") for n in range(1, 9)})
    expected.update({f"RECO-AH-{n:03d}": (concepts["livestock"], "राजस्थान अर्थव्यवस्था", "कृषि एवं पशुपालन", "पशुपालन", "finance.rajasthan.gov.in", "मुद्रित पृ.") for n in range(1, 7)})
    expected.update({f"RPO-HC-{n:03d}": (concepts["court"], "राजस्थान राजव्यवस्था एवं प्रशासन", "राज्य सरकार", "राजस्थान उच्च न्यायालय", "ecommitteesci.gov.in", "e-Committee") for n in range(1, 9)})
    expected.update({f"RPO-SFC-{n:03d}": (concepts["sfc"], "राजस्थान राजव्यवस्था एवं प्रशासन", "राजस्थान के राज्य स्तरीय संस्थान", "राज्य वित्त आयोग", "finance.rajasthan.gov.in", "मुद्रित पृ.") for n in range(1, 9)})
    assert len(expected) == 42 and set(expected).issubset(by_id)
    counts = Counter(item["concept_id"] for item in parallel)
    assert {key: counts[key] for key in concepts.values()} == {
        concepts["rain"]: 7, concepts["climate"]: 8, concepts["irrigation"]: 10,
        concepts["livestock"]: 7, concepts["court"]: 10, concepts["sfc"]: 10,
    }
    for item_id, (concept, subject, topic, subtopic, host, locator) in expected.items():
        item = by_id[item_id]
        assert item["concept_id"] == concept
        assert (item["subject"], item["topic"], item["subtopic"]) == (subject, topic, subtopic)
        assert host in item["source_url"] and locator in item["source_evidence"]
        assert item["source_url"].startswith("https://")
        assert item["language_code"] == "hi" and item["verification_status"] == "NEEDS_REVIEW"
        assert item["question_text"].endswith("?") and item["question_text"].count("?") == 1
        assert item["question_text"].strip() and item["answer_text"].strip()
    all_items = [*history, *history_parallel, *parallel]
    ids = [item["one_liner_id"] for item in all_items]
    stems = [_normalise(item["question_text"]) for item in all_items]
    assert len(all_items) == len(ids) == len(set(ids)) == 1626
    assert len(stems) == len(set(stems)) == 1626
    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    expected_counts = {concepts["rain"]:"7",concepts["climate"]:"8",concepts["irrigation"]:"10",concepts["livestock"]:"7",concepts["court"]:"10",concepts["sfc"]:"10"}
    for concept_id, count in expected_counts.items():
        assert ledger[concept_id]["seed_candidates_in_git"] == count
        assert ledger[concept_id]["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
        assert ledger[concept_id]["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"


def test_gilund_asi_inventory_candidates_are_page_located_hindi_drafts():
    items = json.loads((ASSETS / "rajasthan_history_chapter_2_drafts.json").read_text(encoding="utf-8"))
    ahar = [item for item in items if item["concept_id"] == "catalog.rajasthan_history_ancient_history_ahar_banas_culture"]
    gilund = [item for item in ahar if item["one_liner_id"].startswith("ch2_AHB-0") and 49 <= int(item["one_liner_id"].split("-")[-1]) <= 57]
    assert len(ahar) == 57
    assert len(gilund) == 9
    assert {item["one_liner_id"] for item in gilund} == {f"ch2_AHB-{number:03d}" for number in range(49, 58)}
    assert all(item["language_code"] == "hi" for item in gilund)
    assert all(item["verification_status"] == "NEEDS_REVIEW" for item in gilund)
    assert all(item["source_url"] == "https://ignca.gov.in/Asi_data/88329.pdf#page=186" for item in gilund)
    assert all("entry 126" in item["source_evidence"] and "printed p. 167" in item["source_evidence"] for item in gilund)
    assert len({item["question_text"] for item in gilund}) == 9


def test_2026_12_12_thar_desert_increment_adds_five_source_backed_candidates_to_existing_concept():
    _, _, parallel, _ = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}
    expected_ids = {
        "RGEO-THAR-004",
        "RGEO-THAR-005",
        "RGEO-THAR-006",
        "RGEO-THAR-007",
        "RGEO-THAR-008",
    }
    assert len(expected_ids) == 5
    assert expected_ids <= set(items)
    for item_id in expected_ids:
        item = items[item_id]
        assert item["concept_id"] == "catalog.rajasthan_geography_location_and_physical_features_thar_desert"
        assert (item["subject"], item["topic"], item["subtopic"]) == (
            "राजस्थान भूगोल",
            "स्थिति एवं भौतिक स्वरूप",
            "थार मरुस्थल",
        )
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"].startswith("https://")
        assert "printed p." in item["source_evidence"]
    assert items["RGEO-THAR-004"]["source_url"].endswith("SMC%20Manual%20RFBDP.pdf#page=11")
    assert items["RGEO-THAR-005"]["source_url"] == items["RGEO-THAR-004"]["source_url"]
    for item_id in ("RGEO-THAR-006", "RGEO-THAR-007", "RGEO-THAR-008"):
        assert "environment_policy.pdf#page=20" in items[item_id]["source_url"]
    assert len(parallel) == 1052

    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    thar = ledger["catalog.rajasthan_geography_location_and_physical_features_thar_desert"]
    assert thar["seed_candidates_in_git"] == "8"
    assert thar["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"
    assert thar["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"


def test_2026_12_13_cement_industry_increment_is_source_attributed_and_review_pending():
    _, _, parallel, _ = _bundle()
    concept_id = "catalog.rajasthan_economy_minerals_and_industry_cement_industry"
    rows = [item for item in parallel if item["concept_id"] == concept_id]
    additions = {
        item["one_liner_id"]: item
        for item in rows
        if item["one_liner_id"].startswith("RECO-CEM-")
    }
    assert len(rows) == 10
    assert set(additions) == {f"RECO-CEM-{n:03d}" for n in range(1, 7)}
    expected = {
        "RECO-CEM-001": ("33 में से 25 जिलों में।", "25 जिलों"),
        "RECO-CEM-002": ("चित्तौड़गढ़, नागौर, जैसलमेर, पाली, झुंझुनूं, सिरोही, अजमेर, बाँसवाड़ा और उदयपुर।", "महत्वपूर्ण सीमेंट-ग्रेड"),
        "RECO-CEM-003": ("23 प्रमुख सीमेंट संयंत्र।", "प्रमुख सीमेंट संयंत्रों की संख्या"),
        "RECO-CEM-004": ("55 मिलियन टन प्रति वर्ष।", "annual installed capacity 55 million tonnes"),
        "RECO-CEM-005": ("जैसलमेर, चित्तौड़गढ़, नागौर और झुंझुनूं में।", "40 से अधिक प्रमुख सीमेंट संयंत्र स्थापित करने की संभावना"),
        "RECO-CEM-006": ("प्रथम स्थान।", "cement production में प्रथम"),
    }
    for item_id, (answer, evidence) in expected.items():
        item = additions[item_id]
        assert item["answer_text"] == answer
        assert item["language_code"] == "hi"
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["source_url"].startswith("https://mines.rajasthan.gov.in/")
        assert "अंतिम अद्यतन: 03-12-2026" in item["source_evidence"]
        assert evidence in item["source_evidence"]


def test_2026_12_13_rbse_full_book_increment_is_source_located_and_review_pending():
    _, _, parallel, catalogue = _bundle()
    rows = [item for item in parallel if item["one_liner_id"].startswith("RBSE-HC-")]
    assert len(rows) == 140
    assert {item["one_liner_id"] for item in rows} == {f"RBSE-HC-{n:03d}" for n in range(1, 141)}
    concepts = {
        sub["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for sub in group["subtopics"]
    }
    assert all(item["concept_id"] in concepts for item in rows)
    for item in rows:
        matching = [
            (subject["subject_label"], group["topic_name"], sub["label"])
            for subject in catalogue["subjects"]
            for group in subject["topic_groups"]
            for sub in group["subtopics"]
            if sub["concept_id"] == item["concept_id"]
        ]
        assert matching == [(item["subject"], item["topic"], item["subtopic"])]
    assert all(item["language_code"] == "hi" for item in rows)
    assert all(item["verification_status"] == "NEEDS_REVIEW" for item in rows)
    assert all("HistorynCulture.pdf" in item["source_url"] for item in rows)
    assert all("मुद्रित पृ." in item["source_evidence"] for item in rows)
    assert all(item["question_text"].endswith("?") for item in rows)
    assert all(len(item["question_text"]) <= 240 and len(item["answer_text"]) <= 240 for item in rows)
    chapter_four_extension = [item for item in rows if item["one_liner_id"] >= "RBSE-HC-133"]
    assert len(chapter_four_extension) == 8
    assert all("मुद्रित पृ. 64" in item["source_evidence"] for item in chapter_four_extension)


def test_2026_12_14_rkj_class9_chapter1_batch_is_page_located_and_review_pending():
    """New RBSE Class IX Rajasthan Ko Jano rows stay separate, mapped, and review-gated."""
    history, history_parallel, parallel, catalogue = _bundle()
    adhyayan = json.loads(
        (ASSETS / "rajasthan_adhyayan_class9_part1_drafts.json").read_text(encoding="utf-8")
    )["items"]
    new_batch = json.loads(
        (ASSETS / "rajasthan_ko_jano_class9_part1_drafts.json").read_text(encoding="utf-8")
    )["items"]
    assert len(new_batch) == 13
    expected_ids = {f"RKJ9-{number:03d}" for number in range(1, 14)}
    assert {item["one_liner_id"] for item in new_batch} == expected_ids
    assert all(item["language_code"] == "hi" for item in new_batch)
    assert all(item["verification_status"] == "NEEDS_REVIEW" for item in new_batch)
    assert all(item["source_url"] == "https://rajeduboard.rajasthan.gov.in/books-2019/books-2026/cls9/rajasthanpart1.pdf" for item in new_batch)
    assert all("मुद्रित पृ." in item["source_evidence"] for item in new_batch)
    assert all(item["question_text"].endswith("?") for item in new_batch)
    assert all(len(item["question_text"]) <= 240 and len(item["answer_text"]) <= 240 for item in new_batch)

    catalogue_ids = {
        sub["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for sub in group["subtopics"]
    }
    assert all(item["concept_id"] in catalogue_ids for item in new_batch)
    prior = [*history, *history_parallel, *parallel, *adhyayan]
    combined = [*prior, *new_batch]
    ids = [item["one_liner_id"] for item in combined]
    stems = [_normalise(item["question_text"]) for item in combined]
    assert len(prior) == 1700
    assert len(combined) == 1713
    assert len(ids) == len(set(ids)) == 1713
    assert len(stems) == len(set(stems)) == 1713
    by_id = {item["one_liner_id"]: item for item in new_batch}
    assert by_id["RKJ9-001"]["answer_text"].startswith("1 नवम्बर 1956")
    assert "मुद्रित पृ. 2" in by_id["RKJ9-001"]["source_evidence"]
    assert by_id["RKJ9-004"]["answer_text"] == "प्रो. विष्णु श्रीधर वाकणकर।"
    assert "मुद्रित पृ. 3" in by_id["RKJ9-004"]["source_evidence"]
    assert by_id["RKJ9-005"]["answer_text"] == "कुरजां पक्षी को।"
    assert "मुद्रित पृ. 7" in by_id["RKJ9-005"]["source_evidence"]
    assert by_id["RKJ9-006"]["answer_text"] == "‘पातल’ महाराणा प्रताप और ‘पीथल’ पृथ्वीराज राठौड़ के लिए।"
    assert "मुद्रित पृ. 5" in by_id["RKJ9-006"]["source_evidence"]


def test_2026_12_15_rkj_class10_part2_chapter2_is_page_located_and_review_pending():
    asset = json.loads(
        (ASSETS / "rajasthan_ko_jano_class10_part2_chapter2_drafts.json").read_text(encoding="utf-8")
    )
    items = asset["items"]
    expected_ids = {f"RKJ10P2-{number:03d}" for number in range(34, 47)}
    assert {item["one_liner_id"] for item in items} == expected_ids
    assert len({_normalise(item["question_text"]) for item in items}) == 13
    assert all(item["language_code"] == "hi" for item in items)
    assert all(item["verification_status"] == "NEEDS_REVIEW" for item in items)
    assert all(item["source_file_sha256"] == "4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb" for item in items)
    assert all("PDF पृ." in item["source_evidence"] for item in items)
    assert all("मुद्रित पृ." in item["source_evidence"] for item in items)
    assert all(item["source_url"] == "https://rajeduboard.rajasthan.gov.in/books/left.htm" for item in items)
    assert Counter(item["concept_id"] for item in items) == {
        "catalog.rajasthan_history_ancient_history_stone_age_sites_bagor_tilwara": 4,
        "catalog.rajasthan_history_ancient_history_kalibangan": 1,
        "catalog.rajasthan_history_ancient_history_ahar_banas_culture": 5,
        "catalog.rajasthan_history_ancient_history_bairat": 3,
    }


def test_2026_12_16_rkj_class10_part2_chapter4_adds_111_hindi_review_only_candidates():
    asset = ASSETS / "rajasthan_ko_jano_class10_part2_chapter4_drafts.json"
    payload = json.loads(asset.read_text(encoding="utf-8"))
    items = payload["items"]
    assert len(items) == 111
    assert [item["one_liner_id"] for item in items] == [
        f"RKJ10P2-{number:03d}" for number in range(150, 261)
    ]
    assert len({_normalise(item["question_text"]) for item in items}) == 111
    assert all(item["language_code"] == "hi" for item in items)
    assert all(item["verification_status"] == "NEEDS_REVIEW" for item in items)
    assert all(item["chapter_number"] == 4 for item in items)
    assert all(item["chapter_title"] == "राजस्थान की प्रमुख रियासतें" for item in items)
    assert all(item["source_file_sha256"] == "4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb" for item in items)
    assert all("PDF पृ." in item["source_evidence"] and "मुद्रित पृ." in item["source_evidence"] for item in items)
    assert all(item["source_url"].startswith("https://") for item in items)
    _, _, _, catalogue = _bundle()
    concepts = {
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    }
    assert all(item["concept_id"] in concepts for item in items)
    counts = Counter(item["concept_id"] for item in items)
    expected = {
        "catalog.rajasthan_history_princely_states_rajputana_overview": 2, "catalog.rajasthan_history_princely_states_jhalawar": 2, "catalog.rajasthan_history_princely_states_bharatpur": 3,
        "catalog.rajasthan_history_princely_states_shahpura": 1, "catalog.rajasthan_history_princely_states_alwar": 1, "catalog.rajasthan_history_princely_states_karauli": 2,
        "catalog.rajasthan_history_princely_states_sirohi": 3, "catalog.rajasthan_history_princely_states_kishangarh": 2, "catalog.rajasthan_history_princely_states_pratapgarh": 1,
        "catalog.rajasthan_history_princely_states_tonk": 1, "catalog.rajasthan_history_princely_states_vagad": 3, "catalog.rajasthan_history_princely_states_dholpur": 1,
        "catalog.rajasthan_history_princely_states_lawa_thikana": 1, "catalog.rajasthan_history_princely_states_neemrana_thikana": 1, "catalog.rajasthan_history_princely_states_kushalgarh_thikana": 1,
        "catalog.rajasthan_history_princely_states_ajmer_merwara": 2,
        "catalog.rajasthan_history_social_reform_sati_abolition": 5, "catalog.rajasthan_history_social_reform_samadhi_regulation": 2, "catalog.rajasthan_history_social_reform_female_infanticide_and_tyag": 6,
        "catalog.rajasthan_history_social_reform_arya_samaj_and_reform": 4, "catalog.rajasthan_history_social_reform_child_marriage_and_sharda_act": 3,
        "catalog.rajasthan_history_modern_education_education_in_princely_states": 12, "catalog.rajasthan_history_modern_education_female_education": 2, "catalog.rajasthan_history_modern_education_missionary_education": 5,
        "catalog.rajasthan_history_princely_welfare_public_welfare_measures": 14, "catalog.rajasthan_history_princely_welfare_administrative_reforms": 5,
        "catalog.rajasthan_history_princely_cultural_heritage_architecture_and_observatories": 5, "catalog.rajasthan_history_princely_cultural_heritage_literature_and_libraries": 7,
        "catalog.rajasthan_history_medieval_rajasthan_mewar": 2,
        "catalog.rajasthan_history_medieval_rajasthan_marwar": 2,
        "catalog.rajasthan_history_medieval_rajasthan_amber_jaipur": 4,
        "catalog.rajasthan_history_medieval_rajasthan_jaisalmer": 2,
        "catalog.rajasthan_history_medieval_rajasthan_bikaner": 1,
        "catalog.rajasthan_history_medieval_rajasthan_bundi_and_kota": 3
    }
    assert counts == expected


def test_chapter9_supplementary_concepts_are_covered_as_offline_review_pending():
    asset_path = ASSETS / "rajasthan_ko_jano_class10_part2_chapter9_drafts.json"
    chapter9 = json.loads(asset_path.read_text(encoding="utf-8"))["items"]
    counts = Counter(item["concept_id"] for item in chapter9)
    expected = {
        "catalog.rajasthan_economy_agriculture_and_livestock_land_classification_and_revenue": 21,
        "catalog.rajasthan_economy_agriculture_and_livestock_land_revenue_collection": 6,
        "catalog.rajasthan_economy_minerals_and_industry_agro_based_industries": 7,
        "catalog.rajasthan_economy_minerals_and_industry_glass_and_chemical_industries": 9,
        "catalog.rajasthan_economy_minerals_and_industry_wool_and_engineering_industries": 10,
        "catalog.rajasthan_economy_minerals_and_industry_cottage_and_small_industries": 6,
        "catalog.rajasthan_economy_trade_and_commerce_export_commodities": 2,
    }
    assert {key: counts[key] for key in expected} == expected
    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(
        encoding="utf-8", newline=""
    ) as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    for concept_id, count in expected.items():
        row = ledger[concept_id]
        assert row["seed_candidates_in_git"] == "0"
        assert row["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"
        assert row["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
        assert f"{count} candidate(s)" in row["next_action"]
        assert "NEEDS_REVIEW" in row["next_action"]


def test_chapter10_candidates_are_source_located_deduplicated_and_offline_mapped():
    asset_path = ASSETS / "rajasthan_ko_jano_class10_part2_chapter10_drafts.json"
    chapter10 = json.loads(asset_path.read_text(encoding="utf-8"))["items"]
    expected = {
        "catalog.rajasthan_art_and_culture_language_tribes_and_traditions_dnt_nt_snt_communities": 21,
        "catalog.rajasthan_economy_trade_and_commerce_banjara_traditional_trade": 6,
        "catalog.rajasthan_economy_minerals_and_industry_gadia_lohar_iron_craft": 5,
        "catalog.rajasthan_economy_agriculture_and_livestock_rabari_pastoral_economy": 5,
        "catalog.rajasthan_art_and_culture_folk_dance_and_music_kalbelia_dance": 6,
        "catalog.rajasthan_art_and_culture_language_tribes_and_traditions_folk_deities": 5,
        "catalog.rajasthan_polity_and_administration_administration_and_law_nomadic_community_welfare": 24,
        "catalog.rajasthan_economy_planning_and_development_panch_gaurav_program": 14,
        "catalog.rajasthan_economy_agriculture_and_livestock_agricultural_and_livestock_welfare_schemes": 3,
        "catalog.rajasthan_geography_lakes_dams_and_canals_groundwater_conservation_and_jal_jeevan": 5,
        "catalog.rajasthan_economy_energy_and_infrastructure_solar_energy": 7,
        "catalog.rajasthan_economy_energy_and_infrastructure_road_and_rail_infrastructure": 3,
        "catalog.rajasthan_economy_energy_and_infrastructure_civil_aviation_and_air_connectivity": 3,
        "catalog.rajasthan_economy_energy_and_infrastructure_urban_development_and_housing": 4,
        "catalog.rajasthan_economy_minerals_and_industry_industrial_policy_msme_clusters": 6,
        "catalog.rajasthan_economy_minerals_and_industry_mining_economy": 5,
        "catalog.rajasthan_geography_climate_and_environment_natural_vegetation": 3,
        "catalog.rajasthan_economy_planning_and_development_sports_and_youth_development": 4,
        "catalog.rajasthan_economy_planning_and_development_education_and_scholarship_programmes": 6,
        "catalog.rajasthan_economy_planning_and_development_health_services_and_arogya": 4,
        "catalog.rajasthan_economy_planning_and_development_social_security_and_child_welfare": 3,
        "catalog.rajasthan_economy_planning_and_development_tribal_and_minority_development": 4,
    }
    assert len(chapter10) == 146
    ids = [item["one_liner_id"] for item in chapter10]
    assert ids == [f"RKJ10P2-{number}" for number in range(878, 1024)]
    stems = [_normalise(item["question_text"]) for item in chapter10]
    assert len(set(stems)) == 146
    assert dict(Counter(item["concept_id"] for item in chapter10)) == expected
    assert all(item["verification_status"] == "NEEDS_REVIEW" for item in chapter10)
    assert all(item["language_code"] == "hi" for item in chapter10)
    assert all(item["chapter_number"] == 10 for item in chapter10)
    assert all(item["source_file_sha256"] == "4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb" for item in chapter10)
    assert all(109 <= item["pdf_page_number"] <= 118 for item in chapter10)
    assert all(item["printed_page"] == item["pdf_page_number"] - 6 for item in chapter10)
    with (ROOT / "apps" / "mobile" / "assets" / "question_bank" / "rajasthan_offline_catalogue.json").open(encoding="utf-8") as handle:
        catalogue = json.load(handle)
    concept_ids = {
        subtopic["concept_id"]
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for subtopic in group["subtopics"]
    }
    assert set(expected).issubset(concept_ids)
    with (ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv").open(encoding="utf-8", newline="") as handle:
        ledger = {row["concept_id"]: row for row in csv.DictReader(handle)}
    for concept_id, count in expected.items():
        row = ledger[concept_id]
        assert row["verified_count_live_db"] == "NOT_QUERIED_LIVE_DB"
        assert row["coverage_status"] == "PENDING_INDEPENDENT_REVIEW"
        assert f"Chapter 10 increment +{count}" in row["next_action"]
        assert "NEEDS_REVIEW" in row["next_action"]
    loader = (ROOT / "apps" / "mobile" / "lib" / "data" / "local_question_bank_drafts.dart").read_text(encoding="utf-8")
    screen_loader = (ROOT / "apps" / "mobile" / "lib" / "screens" / "offline_study_library_screen.dart").read_text(encoding="utf-8")
    pubspec = (ROOT / "apps" / "mobile" / "pubspec.yaml").read_text(encoding="utf-8")
    asset_name = "rajasthan_ko_jano_class10_part2_chapter10_drafts.json"
    assert asset_name in loader and asset_name in screen_loader and asset_name in pubspec


def test_2026_12_24_river_basin_area_batch_is_source_backed_and_review_only():
    _, _, parallel, _ = _bundle()
    items = {item["one_liner_id"]: item for item in parallel}
    expected = {
        "RGEO-RBC-001": ("शेखावाटी", "9,751"),
        "RGEO-RBC-002": ("घग्घर", "5,202"),
        "RGEO-RBC-003": ("बाणगंगा", "8,583"),
        "RGEO-RBC-004": ("सुकली", "990"),
        "RGEO-RBC-005": ("पश्चिमी बनास", "1,831"),
    }
    source_url = "https://www.cgwb.gov.in/old_website/Regions/WR/Reports/GWY%20Book%20Rajasthan%202021-22%20English.pdf#page=25"
    for item_id, (basin, area) in expected.items():
        item = items[item_id]
        assert item["concept_id"] == "catalog.rajasthan_geography_rivers_and_drainage_river_basin_classification"
        assert (item["subject"], item["topic"], item["subtopic"]) == (
            "राजस्थान भूगोल", "नदियाँ एवं अपवाह तंत्र", "अपवाह बेसिन एवं नदी वर्गीकरण"
        )
        assert basin in item["question_text"]
        assert "2021–22" in item["question_text"]
        assert item["answer_text"] == f"{area} वर्ग किलोमीटर।"
        assert item["source_url"] == source_url
        assert "Table 4" in item["source_evidence"]
        assert "printed p.16 / PDF p.25" in item["source_evidence"]
        assert item["verification_status"] == "NEEDS_REVIEW"
        assert item["language_code"] == "hi"
    ids = [item["one_liner_id"] for item in parallel]
    stems = [_normalise(item["question_text"]) for item in parallel]
    assert len(ids) == len(set(ids))
    assert len(stems) == len(set(stems))
