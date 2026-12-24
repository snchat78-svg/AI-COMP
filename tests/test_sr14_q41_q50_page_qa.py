import json
from pathlib import Path


def test_sr14_q41_q50_page_image_review_contract():
    path = Path(__file__).parents[1] / "apps/mobile/assets/question_bank/gk_20_dec_2026_sr14_q1_100_candidates.json"
    bank = json.loads(path.read_text(encoding="utf-8"))
    assert bank["source_id"] == "SR-14"
    assert bank["source_sha256"] == "0408a16799f6a95a5f396ad2a4f0ceae3154ce4d02ce8c63dd0dae4c0287304b"
    assert bank["candidate_count"] == 100
    assert bank["review_status"] == "NEEDS_REVIEW"
    assert bank["live_database_write"] is False
    assert bank["previous_year_paper_lane"] == "CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM"
    items = [item for item in bank["items"] if 41 <= item["question_number"] <= 50]
    assert [item["question_number"] for item in items] == list(range(41, 51))
    assert [item["pdf_page"] for item in items] == [15, 16, 16, 16, 16, 17, 17, 17, 17, 18]
    assert [item["model_key_option_number"] for item in items] == [1, 2, 1, 2, 3, 2, 2, 3, 4, 2]
    expected_concepts = [
        "catalog.indian_polity_constitution",
        "catalog.indian_polity_constitutional_bodies",
        "catalog.indian_history_modern_national_movement",
        "catalog.indian_current_affairs_sports_awards",
        "catalog.indian_polity_judiciary",
        "catalog.educational_psychology_learning_theories",
        "catalog.educational_psychology_learning_theories",
        "catalog.educational_psychology_child_development",
        "catalog.indian_general_studies_misc",
        "catalog.educational_psychology_moral_social_development",
    ]
    assert [item["concept_id"] for item in items] == expected_concepts
    for item in items:
        assert item["candidate_id"] == f"GK20DEC26-SR-14-Q{item['question_number']:03d}"
        assert item["source_sha256"] == bank["source_sha256"]
        assert item["source_pdf_url"].endswith(f"#page={item['pdf_page']}")
        assert len(item["options_hi"]) == 4
        assert [option["key"] for option in item["options_hi"]] == ["1", "2", "3", "4"]
        assert item["review_status"] == "NEEDS_REVIEW"
        assert item["canonical_mapping_status"] == "CONCEPT_MAPPED_NEEDS_INDEPENDENT_TOPIC_REVIEW"
        assert item["answer_key_status"] == "RPSC_MODEL_ANSWER_KEY_2026-07-30"
        assert item["answer_review_status"] == "RPSC_MODEL_KEY_MATCHED; FINAL_KEY_RECONCILIATION_PENDING; INDEPENDENT_REVIEW_PENDING"
        assert item["transcription_status"] == "HINDI_STEM_AND_FOUR_OPTIONS_TRANSCRIBED; PDF_PAGE_MATCHED; HUMAN_PROOFREAD_PENDING"
        assert item["previous_year_paper_lane"] == "CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM"
        assert item["live_database_write"] is False
        assert item["learner_display_status"] == "REVIEW_PENDING_OFFICIAL_KEY"
    for question_number in (41, 42, 43, 44, 45, 48, 49, 50):
        item = next(x for x in items if x["question_number"] == question_number)
        assert "https://" in item["explanation_hi"]
