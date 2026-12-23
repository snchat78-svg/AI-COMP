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
        row["question_group"] == ("सामान्य ज्ञान" if int(row["question_number"]) <= 40 else "विषय ज्ञान")
        for row in by_source["SR-9"]
    )


def test_every_sr8_question_has_a_pdf_page_and_only_first_130_are_imported():
    sr8 = [row for row in _rows() if row["source_id"] == "SR-8"]
    assert len(sr8) == 150
    assert all(row["pdf_page"].isdigit() for row in sr8)

    imported = [row for row in sr8 if row["previous_paper_app_status"] == "IMPORTED_TO_REVIEW_ONLY_LOCAL_CANDIDATE_ASSET"]
    assert len(imported) == 130
    assert {int(row["question_number"]) for row in imported} == set(range(1, 131))
    assert all(row["previous_paper_app_status"] == "NOT_IMPORTED" for row in sr8 if int(row["question_number"]) >= 131)

    sr6 = [row for row in _rows() if row["source_id"] == "SR-6"]
    assert {int(row["question_number"]) for row in sr6 if row["previous_paper_app_status"] == "IMPORTED_TO_REVIEW_ONLY_LOCAL_CANDIDATE_ASSET"} == set(range(1, 41))
    assert all(row["previous_paper_app_status"] == "NOT_IMPORTED" for row in sr6 if int(row["question_number"]) >= 41)
    sr7 = [row for row in _rows() if row["source_id"] == "SR-7"]
    assert {int(row["question_number"]) for row in sr7 if row["previous_paper_app_status"] == "IMPORTED_TO_REVIEW_ONLY_LOCAL_CANDIDATE_ASSET"} == set(range(1, 101))
    assert all(row["previous_paper_app_status"] == "NOT_IMPORTED" for row in sr7 if int(row["question_number"]) >= 101)
    sr10 = [row for row in _rows() if row["source_id"] == "SR-10"]
    assert {int(row["question_number"]) for row in sr10 if row["previous_paper_app_status"] == "IMPORTED_TO_REVIEW_ONLY_LOCAL_CANDIDATE_ASSET"} == (set(range(1, 55)) | set(range(56, 101)))
    assert next(row for row in sr10 if int(row["question_number"]) == 55)["previous_paper_app_status"] == "DELETED_BY_OFFICIAL_FINAL_KEY"
    assert all(row["previous_paper_app_status"] == "NOT_IMPORTED" for row in sr10 if int(row["question_number"]) > 100)


def test_sr9_section_split_and_topicwise_candidate_batch():
    import json

    rows = [row for row in _rows() if row["source_id"] == "SR-9"]
    assert len(rows) == 150
    assert all(
        row["question_group"] == ("सामान्य ज्ञान" if int(row["question_number"]) <= 40 else "विषय ज्ञान")
        for row in rows
    )
    assert all(row["subject_hint"] == "रसायन विज्ञान" for row in rows if int(row["question_number"]) >= 41)
    asset = json.loads((ROOT / "apps/mobile/assets/question_bank/sr9_rajasthan_gk_q1_40_candidates.json").read_text(encoding="utf-8"))
    items = asset["items"]
    expected_gk = set(range(1, 41))
    assert asset["candidate_count"] == 40
    assert {item["question_number"] for item in items} == expected_gk
    assert len({item["candidate_id"] for item in items}) == 40
    assert all(len(item["options_hi"]) == 4 for item in items)
    assert all(item["answer_key_status"] == "OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL" for item in items)
    assert all(item["review_status"] == "NEEDS_REVIEW" and item["live_database_write"] is False for item in items)
    imported = {int(row["question_number"]) for row in rows if row["previous_paper_app_status"] == "IMPORTED_TO_REVIEW_ONLY_LOCAL_CANDIDATE_ASSET"}
    chemistry_asset = json.loads((ROOT / "apps/mobile/assets/question_bank/sr9_chemistry_q41_50_candidates.json").read_text(encoding="utf-8"))
    chemistry_items = chemistry_asset["items"]
    expected_chemistry = set(range(41, 51))
    assert chemistry_asset["candidate_count"] == 10
    assert {item["question_number"] for item in chemistry_items} == expected_chemistry
    assert len({item["candidate_id"] for item in chemistry_items}) == 10
    assert all(item["canonical_subject"] == "General Science" for item in chemistry_items)
    assert all(len(item["options_hi"]) == 4 for item in chemistry_items)
    assert all(item["answer_key_status"] == "OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL" for item in chemistry_items)
    assert all(item["review_status"] == "NEEDS_REVIEW" and item["live_database_write"] is False for item in chemistry_items)
    assert {item["question_number"]: item["model_key_option_number"] for item in chemistry_items} == {
        41: 3, 42: 3, 43: 3, 44: 1, 45: 4, 46: 1, 47: 3, 48: 4, 49: 4, 50: 4
    }
    chemistry_next_path = ROOT / "apps/mobile/assets/question_bank/sr9_chemistry_q51_60_candidates.json"
    chemistry_next = json.loads(chemistry_next_path.read_text(encoding="utf-8"))
    chemistry_next_items = chemistry_next["items"]
    expected_chemistry_next = {51, 52, 54, 55, 56, 58, 59, 60}
    assert chemistry_next["candidate_count"] == 8
    assert {item["question_number"] for item in chemistry_next_items} == expected_chemistry_next
    assert len({item["candidate_id"] for item in chemistry_next_items}) == 8
    assert all(item["canonical_subject"] == "General Science" for item in chemistry_next_items)
    assert all(item["canonical_topic"] == "Chemistry" for item in chemistry_next_items)
    assert all(len(item["options_hi"]) == 4 and len(item["options_en"]) == 4 for item in chemistry_next_items)
    assert all(item["answer_key_status"] == "OFFICIAL_RPSC_MODEL_KEY_LISTED_OPTION_NOT_MATCHED_FINAL_KEY_NOT_LOCATED" for item in chemistry_next_items)
    assert all(item["review_status"] == "NEEDS_REVIEW" and item["live_database_write"] is False for item in chemistry_next_items)
    assert {item["question_number"]: item["model_key_option_number"] for item in chemistry_next_items} == {
        51: 3, 52: 2, 54: 1, 55: 2, 56: 4, 58: 1, 59: 3, 60: 1
    }
    assert imported == expected_gk | expected_chemistry | expected_chemistry_next
    assert {int(row["question_number"]) for row in rows if int(row["question_number"]) in {53, 57} and row["previous_paper_app_status"] == "NOT_IMPORTED"} == {53, 57}
    sr9_q53 = next(row for row in rows if int(row["question_number"]) == 53)
    assert sr9_q53["canonical_topic_status"] == "NO_EXISTING_CANONICAL_CONCEPT; PHASE_6_57_GATED"
    sr9_q57 = next(row for row in rows if int(row["question_number"]) == 57)
    assert sr9_q57["previous_paper_app_status"] == "NOT_IMPORTED"
    sr9_q33 = next(row for row in rows if int(row["question_number"]) == 33)
    assert sr9_q33["previous_paper_app_status"] == "IMPORTED_TO_REVIEW_ONLY_LOCAL_CANDIDATE_ASSET"
    assert sr9_q33["answer_key_status"] == "MODEL_KEY_OPTION_MATCHED; FINAL_KEY_AND_INDEPENDENT_REVIEW_PENDING"


def test_sr8_all_150_answers_match_the_recorded_final_key():
    import json

    key_path = ROOT / "docs/sources/manual-paper-intake/answer-keys/SR8_PRASOOTI_TANTRA_FINAL_KEY_2026-10-28.json"
    key = json.loads(key_path.read_text(encoding="utf-8"))
    records = key["records"]
    assert key["total_questions"] == key["answered_questions"] == 150
    assert key["deleted_questions"] == []
    assert [item["question_number"] for item in records] == list(range(1, 151))

    app_paths = [
        ROOT / "apps/mobile/assets/question_bank/gk_20_dec_2026_sr8_q1_40_candidates.json",
        ROOT / "apps/mobile/assets/question_bank/sr8_subject_q41_50_candidates.json",
        ROOT / "apps/mobile/assets/question_bank/sr8_subject_q51_60_candidates.json",
        ROOT / "apps/mobile/assets/question_bank/sr8_subject_q61_70_candidates.json",
        ROOT / "apps/mobile/assets/question_bank/sr8_subject_q71_80_candidates.json",
        ROOT / "apps/mobile/assets/question_bank/sr8_subject_q81_90_candidates.json",
        ROOT / "apps/mobile/assets/question_bank/sr8_subject_q91_100_candidates.json",
        ROOT / "apps/mobile/assets/question_bank/sr8_subject_q101_110_candidates.json",
        ROOT / "apps/mobile/assets/question_bank/sr8_subject_q111_120_candidates.json",
        ROOT / "apps/mobile/assets/question_bank/sr8_subject_q121_130_candidates.json",
    ]
    app_items = [
        item
        for path in app_paths
        for item in json.loads(path.read_text(encoding="utf-8"))["items"]
    ]
    answers = {item["question_number"]: item["correct_option_number"] for item in records}
    assert len(app_items) == 130
    for item in app_items:
        assert answers[item["question_number"]] == item["model_key_option_number"]
        assert item["answer_key_status"] == "RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28"

def test_sr6_gk_q1_q10_are_complete_hindi_review_candidates():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr6_gk_q1_10_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    assert asset["candidate_count"] == 10
    assert asset["review_status"] == "NEEDS_REVIEW"
    assert asset["live_database_write"] is False
    assert {item["question_number"] for item in items} == set(range(1, 11))
    assert len({item["candidate_id"] for item in items}) == 10
    assert all(item["candidate_id"].startswith("GK20DEC26-SR-6-Q") for item in items)
    assert all(item["canonical_subject"] for item in items)
    assert all(item["concept_id"] for item in items)
    assert all(item["question_text_hi"] for item in items)
    assert all(len(item["options_hi"]) == 4 for item in items)
    assert all(item["answer_in_hindi"] and item["explanation_hi"] for item in items)
    assert all(item["pdf_page"] in {2, 3, 4} for item in items)
    assert all(item["answer_key_status"] == "OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL" for item in items)
    assert all(item["review_status"] == "NEEDS_REVIEW" and item["live_database_write"] is False for item in items)
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {
        1: 4, 2: 2, 3: 3, 4: 4, 5: 3, 6: 1, 7: 2, 8: 3, 9: 2, 10: 3
    }


def test_sr6_gk_q11_q19_and_q21_q24_are_complete_hindi_review_candidates():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr6_gk_q11_24_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    expected = set(range(11, 20)) | {21, 22, 23, 24}
    assert asset["candidate_count"] == 13
    assert asset["review_status"] == "NEEDS_REVIEW"
    assert asset["live_database_write"] is False
    assert {item["question_number"] for item in items} == expected
    assert len({item["candidate_id"] for item in items}) == 13
    assert all(item["candidate_id"].startswith("GK20DEC26-SR-6-Q") for item in items)
    assert all(item["concept_id"] and item["canonical_subject"] for item in items)
    assert all(item["question_text_hi"] and item["answer_in_hindi"] for item in items)
    assert all(len(item["options_hi"]) == 4 for item in items)
    assert all(item["explanation_hi"] for item in items)
    assert all(item["pdf_page"] in {4, 5, 6, 7, 8} for item in items)
    assert all(item["answer_key_status"] == "OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL" for item in items)
    assert all(item["review_status"] == "NEEDS_REVIEW" and item["live_database_write"] is False for item in items)
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {
        11: 2, 12: 2, 13: 1, 14: 2, 15: 4, 16: 2, 17: 2,
        18: 4, 19: 1, 21: 3, 22: 3, 23: 1, 24: 2,
    }


def test_sr6_gk_q25_q32_and_q34_q37_are_complete_hindi_review_candidates():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr6_gk_q25_37_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    expected = set(range(25, 33)) | {34, 35, 36, 37}
    assert asset["candidate_count"] == 12
    assert asset["review_status"] == "NEEDS_REVIEW"
    assert asset["live_database_write"] is False
    assert {item["question_number"] for item in items} == expected
    assert len({item["candidate_id"] for item in items}) == 12
    assert all(item["candidate_id"].startswith("GK20DEC26-SR-6-Q") for item in items)
    assert all(item["concept_id"] and item["canonical_subject"] for item in items)
    assert all(item["question_text_hi"] and item["answer_in_hindi"] for item in items)
    assert all(len(item["options_hi"]) == 4 and item["explanation_hi"] for item in items)
    assert all(item["pdf_page"] in {9, 10, 11, 12, 13} for item in items)
    assert all(item["answer_key_status"] == "OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL" for item in items)
    assert all(item["review_status"] == "NEEDS_REVIEW" and item["live_database_write"] is False for item in items)
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {
        25: 1, 26: 3, 27: 3, 28: 1, 29: 3, 30: 1,
        31: 2, 32: 3, 34: 3, 35: 1, 36: 4, 37: 2,
    }


def test_sr6_gk_q38_q40_are_complete_hindi_review_candidates():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr6_gk_q38_40_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    assert asset["candidate_count"] == 3
    assert {item["question_number"] for item in items} == {38, 39, 40}
    assert len({item["candidate_id"] for item in items}) == 3
    assert all(item["concept_id"] and item["canonical_subject"] for item in items)
    assert all(item["question_text_hi"] and item["answer_in_hindi"] for item in items)
    assert all(len(item["options_hi"]) == 4 and item["explanation_hi"] for item in items)
    assert all(item["pdf_page"] == 14 for item in items)
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {38: 4, 39: 4, 40: 3}
    assert asset["review_status"] == "NEEDS_REVIEW" and asset["live_database_write"] is False
    assert all(item["answer_key_status"] == "OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL" for item in items)


def test_sr6_gk_q20_and_q33_are_complete_hindi_review_candidates():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr6_gk_q20_33_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    assert asset["candidate_count"] == 2
    assert {item["question_number"] for item in items} == {20, 33}
    assert len({item["candidate_id"] for item in items}) == 2
    assert all(item["canonical_subject"] and item["concept_id"] for item in items)
    assert all(item["question_text_hi"] and item["answer_in_hindi"] for item in items)
    assert all(len(item["options_hi"]) == 4 and item["explanation_hi"] for item in items)
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {20: 3, 33: 2}
    assert asset["review_status"] == "NEEDS_REVIEW" and asset["live_database_write"] is False


def test_sr7_gk_q1_q10_are_complete_hindi_review_candidates():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr7_gk_q1_10_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    assert asset["candidate_count"] == 10
    assert asset["review_status"] == "NEEDS_REVIEW"
    assert asset["live_database_write"] is False
    assert {item["question_number"] for item in items} == set(range(1, 11))
    assert len({item["candidate_id"] for item in items}) == 10
    assert all(item["candidate_id"].startswith("GK20DEC26-SR-7-Q") for item in items)
    assert all(item["canonical_subject"] and item["concept_id"] for item in items)
    assert all(item["question_text_hi"] and item["answer_in_hindi"] for item in items)
    assert all(len(item["options_hi"]) == 4 and item["explanation_hi"] for item in items)
    assert all(item["pdf_page"] in {2, 3} for item in items)
    assert all(item["answer_key_status"] == "OFFICIAL_RPSC_MODEL_KEY; FINAL_KEY_RECONCILIATION_PENDING" for item in items)
    assert all(item["review_status"] == "NEEDS_REVIEW" and item["live_database_write"] is False for item in items)
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {
        1: 3, 2: 3, 3: 3, 4: 1, 5: 1, 6: 1, 7: 1, 8: 2, 9: 2, 10: 1
    }


def test_sr7_gk_q11_q20_are_complete_hindi_review_candidates():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr7_gk_q11_20_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    assert asset["candidate_count"] == 10
    assert {item["question_number"] for item in items} == set(range(11, 21))
    assert len({item["candidate_id"] for item in items}) == 10
    assert all(item["canonical_subject"] and item["concept_id"] for item in items)
    assert all(item["question_text_hi"] and item["answer_in_hindi"] for item in items)
    assert all(len(item["options_hi"]) == 4 and item["explanation_hi"] for item in items)
    assert all(item["pdf_page"] in {4, 5} for item in items)
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {
        11: 2, 12: 3, 13: 4, 14: 1, 15: 1,
        16: 3, 17: 2, 18: 2, 19: 1, 20: 2,
    }
    assert asset["review_status"] == "NEEDS_REVIEW" and asset["live_database_write"] is False


def test_sr7_gk_q21_q30_are_complete_hindi_review_candidates():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr7_gk_q21_30_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    assert asset["candidate_count"] == 10
    assert {item["question_number"] for item in items} == set(range(21, 31))
    assert len({item["candidate_id"] for item in items}) == 10
    assert all(item["canonical_subject"] and item["concept_id"] for item in items)
    assert all(item["question_text_hi"] and item["answer_in_hindi"] for item in items)
    assert all(len(item["options_hi"]) == 4 and item["explanation_hi"] for item in items)
    assert all(item["pdf_page"] in {6, 7} for item in items)
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {
        21: 3, 22: 4, 23: 4, 24: 3, 25: 4,
        26: 3, 27: 1, 28: 1, 29: 2, 30: 2,
    }
    q24 = next(item for item in items if item["question_number"] == 24)
    assert "MODEL_KEY_CONFLICT_WITH_RBSE_REFERENCE" in q24["answer_review_flag"]
    assert asset["review_status"] == "NEEDS_REVIEW" and asset["live_database_write"] is False


def test_sr7_gk_q31_q40_are_complete_hindi_review_candidates():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr7_gk_q31_40_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    assert asset["candidate_count"] == 10
    assert {item["question_number"] for item in items} == set(range(31, 41))
    assert len({item["candidate_id"] for item in items}) == 10
    assert all(item["canonical_subject"] and item["concept_id"] for item in items)
    assert all(item["question_text_hi"] and item["answer_in_hindi"] for item in items)
    assert all(len(item["options_hi"]) == 4 and item["explanation_hi"] for item in items)
    assert all(item["pdf_page"] in {7, 8, 9} for item in items)
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {
        31: 4, 32: 4, 33: 1, 34: 1, 35: 4,
        36: 4, 37: 2, 38: 4, 39: 4, 40: 1,
    }
    q31 = next(item for item in items if item["question_number"] == 31)
    q39 = next(item for item in items if item["question_number"] == 39)
    assert "MODEL_KEY_OPTION_4_ALIGNS" in q31["answer_review_flag"]
    assert "MODEL_KEY_CONFLICT" in q39["answer_review_flag"]
    assert asset["review_status"] == "NEEDS_REVIEW" and asset["live_database_write"] is False


def test_sr7_gk_q41_q50_are_complete_hindi_review_candidates():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr7_gk_q41_50_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    assert asset["candidate_count"] == 10
    assert {item["question_number"] for item in items} == set(range(41, 51))
    assert len({item["candidate_id"] for item in items}) == 10
    assert all(item["canonical_subject"] and item["concept_id"] for item in items)
    assert all(item["question_text_hi"] and item["answer_in_hindi"] for item in items)
    assert all(len(item["options_hi"]) == 4 and item["explanation_hi"] for item in items)
    assert all(item["pdf_page"] in {9, 10, 11, 12} for item in items)
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {
        41: 1, 42: 1, 43: 4, 44: 2, 45: 2,
        46: 2, 47: 4, 48: 3, 49: 3, 50: 3,
    }
    assert "TESTLINE_SECONDARY_SOURCE" in next(item for item in items if item["question_number"] == 43)["answer_review_flag"]
    assert "TESTLINE_SECONDARY_SOURCE" in next(item for item in items if item["question_number"] == 44)["answer_review_flag"]
    assert asset["review_status"] == "NEEDS_REVIEW" and asset["live_database_write"] is False


def test_sr7_gk_q51_q60_are_complete_hindi_review_candidates():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr7_gk_q51_60_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    assert asset["candidate_count"] == 10
    assert {item["question_number"] for item in items} == set(range(51, 61))
    assert len({item["candidate_id"] for item in items}) == 10
    assert all(item["canonical_subject"] and item["concept_id"] for item in items)
    assert all(item["question_text_hi"] and item["answer_in_hindi"] for item in items)
    assert all(len(item["options_hi"]) == 4 and item["explanation_hi"] for item in items)
    assert {item["question_number"]: item["pdf_page"] for item in items} == {
        51: 13, 52: 13, 53: 13, 54: 13, 55: 13,
        56: 13, 57: 13, 58: 13, 59: 13, 60: 14,
    }
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {
        51: 3, 52: 1, 53: 2, 54: 4, 55: 4,
        56: 1, 57: 2, 58: 2, 59: 4, 60: 2,
    }
    q55 = next(item for item in items if item["question_number"] == 55)
    assert "UNESCO_AND_PIB" in q55["answer_review_flag"]
    assert asset["review_status"] == "NEEDS_REVIEW" and asset["live_database_write"] is False


def test_sr7_gk_q61_q80_are_complete_hindi_review_candidates():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr7_gk_q61_80_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    assert asset["candidate_count"] == 20
    assert {item["question_number"] for item in items} == set(range(61, 81))
    assert len({item["candidate_id"] for item in items}) == 20
    assert all(item["canonical_subject"] and item["concept_id"] for item in items)
    assert all(item["question_text_hi"] and item["answer_in_hindi"] for item in items)
    assert all(len(item["options_hi"]) == 4 and item["explanation_hi"] for item in items)
    expected_pages = {**{q: 15 for q in range(61, 66)}, **{q: 16 for q in range(66, 73)}, **{q: 17 for q in range(73, 79)}, 79: 18, 80: 18}
    assert {item["question_number"]: item["pdf_page"] for item in items} == expected_pages
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {
        61: 4, 62: 2, 63: 2, 64: 1, 65: 2,
        66: 4, 67: 1, 68: 2, 69: 4, 70: 3,
        71: 4, 72: 2, 73: 1, 74: 1, 75: 2,
        76: 1, 77: 4, 78: 4, 79: 3, 80: 2,
    }
    assert asset["review_status"] == "NEEDS_REVIEW" and asset["live_database_write"] is False


def test_sr7_gk_q81_q100_are_complete_hindi_review_candidates():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr7_gk_q81_100_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    assert asset["candidate_count"] == 20
    assert {item["question_number"] for item in items} == set(range(81, 101))
    assert len({item["candidate_id"] for item in items}) == 20
    assert all(item["canonical_subject"] == "Education Psychology" for item in items)
    assert all(item["concept_id"] and item["question_text_hi"] and item["answer_in_hindi"] for item in items)
    assert all(len(item["options_hi"]) == 4 and item["explanation_hi"] for item in items)
    assert {item["question_number"]: item["pdf_page"] for item in items} == {
        **{q: 19 for q in range(81, 85)},
        **{q: 20 for q in range(85, 90)},
        **{q: 21 for q in range(90, 94)},
        **{q: 22 for q in range(94, 98)},
        **{q: 23 for q in range(98, 101)},
    }
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {
        81: 2, 82: 3, 83: 1, 84: 2, 85: 4,
        86: 3, 87: 2, 88: 3, 89: 3, 90: 2,
        91: 1, 92: 1, 93: 2, 94: 2, 95: 3,
        96: 3, 97: 4, 98: 3, 99: 4, 100: 1,
    }
    q83 = next(item for item in items if item["question_number"] == 83)
    assert "TESTLINE_SECONDARY_PAGE_OPTION_2" in q83["answer_review_flag"]
    assert asset["review_status"] == "NEEDS_REVIEW" and asset["live_database_write"] is False


def test_sr10_gk_q1_q20_are_complete_hindi_final_key_review_candidates():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr10_gk_q1_20_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    assert asset["candidate_count"] == 20
    assert {item["question_number"] for item in items} == set(range(1, 21))
    assert len({item["candidate_id"] for item in items}) == 20
    assert all(item["canonical_subject"] and item["concept_id"] for item in items)
    assert all(item["question_text_hi"] and item["answer_in_hindi"] for item in items)
    assert all(len(item["options_hi"]) == 4 and item["explanation_hi"] for item in items)
    assert {item["question_number"]: item["pdf_page"] for item in items} == {
        **{q: 2 for q in range(1, 6)},
        **{q: 3 for q in range(6, 11)},
        **{q: 4 for q in range(11, 16)},
        **{q: 5 for q in range(16, 21)},
    }
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {
        1: 3, 2: 2, 3: 4, 4: 2, 5: 2,
        6: 4, 7: 1, 8: 1, 9: 3, 10: 3,
        11: 1, 12: 3, 13: 3, 14: 3, 15: 3,
        16: 1, 17: 4, 18: 2, 19: 3, 20: 4,
    }
    assert all(item["answer_key_status"] == "OFFICIAL_RPSC_FINAL_KEY_2026-12-08" for item in items)
    assert asset["review_status"] == "NEEDS_REVIEW" and asset["live_database_write"] is False


def test_sr10_gk_q21_q40_are_complete_hindi_final_key_review_candidates():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr10_gk_q21_40_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    assert asset["candidate_count"] == 20
    assert {item["question_number"] for item in items} == set(range(21, 41))
    assert len({item["candidate_id"] for item in items}) == 20
    assert all(item["canonical_subject"] and item["concept_id"] for item in items)
    assert all(item["question_text_hi"] and item["answer_in_hindi"] for item in items)
    assert all(len(item["options_hi"]) == 4 and item["explanation_hi"] for item in items)
    assert {item["question_number"]: item["pdf_page"] for item in items} == {
        21: 5, 22: 5, 23: 6, 24: 6, 25: 6, 26: 6,
        27: 7, 28: 7, 29: 7, 30: 7, 31: 7, 32: 7,
        33: 8, 34: 8, 35: 8, 36: 8, 37: 9, 38: 9, 39: 9, 40: 9,
    }
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {
        21: 3, 22: 4, 23: 3, 24: 4, 25: 2,
        26: 1, 27: 4, 28: 4, 29: 3, 30: 1,
        31: 4, 32: 3, 33: 4, 34: 4, 35: 3,
        36: 1, 37: 4, 38: 3, 39: 1, 40: 1,
    }
    assert all(item["answer_key_status"] == "OFFICIAL_RPSC_FINAL_KEY_2026-12-08" for item in items)
    assert asset["review_status"] == "NEEDS_REVIEW" and asset["live_database_write"] is False


def test_sr10_gk_q41_q60_active_candidates_and_deleted_q55():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr10_gk_q41_60_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    expected = set(range(41, 55)) | set(range(56, 61))
    assert asset["candidate_count"] == 19
    assert {item["question_number"] for item in items} == expected
    assert len({item["candidate_id"] for item in items}) == 19
    assert all(item["canonical_subject"] and item["concept_id"] for item in items)
    assert all(item["question_text_hi"] and item["answer_in_hindi"] for item in items)
    assert all(len(item["options_hi"]) == 4 and item["explanation_hi"] for item in items)
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {
        41: 3, 42: 1, 43: 3, 44: 3, 45: 2, 46: 4, 47: 2, 48: 2, 49: 4, 50: 4,
        51: 4, 52: 1, 53: 2, 54: 3, 56: 1, 57: 2, 58: 4, 59: 4, 60: 1,
    }
    assert all(item["answer_key_status"] == "OFFICIAL_RPSC_FINAL_KEY_2026-12-08" for item in items)
    assert asset["paper_inventory"]["deleted_question_numbers"] == [55]
    assert asset["review_status"] == "NEEDS_REVIEW" and asset["live_database_write"] is False
    rows = [row for row in _rows() if row["source_id"] == "SR-10"]
    deleted = next(row for row in rows if int(row["question_number"]) == 55)
    assert deleted["previous_paper_app_status"] == "DELETED_BY_OFFICIAL_FINAL_KEY"
    assert deleted["answer_key_status"] == "DELETED_BY_RPSC_OFFICIAL_FINAL_KEY_2026-12-08"


def test_sr10_gk_q61_q80_are_complete_hindi_final_key_review_candidates():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr10_gk_q61_80_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    assert asset["candidate_count"] == 20
    assert {item["question_number"] for item in items} == set(range(61, 81))
    assert len({item["candidate_id"] for item in items}) == 20
    assert all(item["canonical_subject"] and item["concept_id"] for item in items)
    assert all(item["question_text_hi"] and item["answer_in_hindi"] for item in items)
    assert all(len(item["options_hi"]) == 4 and item["explanation_hi"] for item in items)
    assert {item["question_number"]: item["pdf_page"] for item in items} == {
        **{q: 14 for q in range(61, 64)},
        **{q: 15 for q in range(64, 67)},
        **{q: 16 for q in range(67, 72)},
        **{q: 17 for q in range(72, 77)},
        **{q: 18 for q in range(77, 81)},
    }
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {
        61: 1, 62: 1, 63: 1, 64: 1, 65: 1,
        66: 4, 67: 2, 68: 2, 69: 2, 70: 4,
        71: 4, 72: 4, 73: 4, 74: 3, 75: 4,
        76: 1, 77: 4, 78: 2, 79: 3, 80: 4,
    }
    assert all(item["answer_key_status"] == "OFFICIAL_RPSC_FINAL_KEY_2026-12-08" for item in items)
    q64 = next(item for item in items if item["question_number"] == 64)
    assert "PERCENTAGE_SOURCE_RECHECK" in q64["answer_review_flag"]
    assert asset["review_status"] == "NEEDS_REVIEW" and asset["live_database_write"] is False


def test_sr10_gk_q81_q100_are_complete_hindi_final_key_review_candidates():
    import json

    path = ROOT / "apps/mobile/assets/question_bank/sr10_gk_q81_100_candidates.json"
    asset = json.loads(path.read_text(encoding="utf-8"))
    items = asset["items"]
    assert asset["candidate_count"] == 20
    assert {item["question_number"] for item in items} == set(range(81, 101))
    assert len({item["candidate_id"] for item in items}) == 20
    assert all(item["canonical_subject"] == "Education Psychology" for item in items)
    assert all(item["concept_id"] and item["question_text_hi"] and item["answer_in_hindi"] for item in items)
    assert all(len(item["options_hi"]) == 4 and item["explanation_hi"] for item in items)
    assert {item["question_number"]: item["pdf_page"] for item in items} == {
        **{q: 19 for q in range(81, 85)},
        **{q: 20 for q in range(85, 90)},
        **{q: 21 for q in range(90, 94)},
        **{q: 22 for q in range(94, 97)},
        **{q: 23 for q in range(97, 101)},
    }
    assert {item["question_number"]: item["model_key_option_number"] for item in items} == {
        81: 4, 82: 2, 83: 4, 84: 2, 85: 3,
        86: 3, 87: 2, 88: 4, 89: 2, 90: 4,
        91: 4, 92: 1, 93: 2, 94: 3, 95: 1,
        96: 3, 97: 2, 98: 2, 99: 1, 100: 1,
    }
    assert all(item["answer_key_status"] == "OFFICIAL_RPSC_FINAL_KEY_2026-12-08" for item in items)
    assert "PAGE_IMAGE_PROOF_REQUIRED" in next(item for item in items if item["question_number"] == 91)["answer_review_flag"]
    assert asset["review_status"] == "NEEDS_REVIEW" and asset["live_database_write"] is False

