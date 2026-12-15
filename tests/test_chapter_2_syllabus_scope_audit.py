import csv
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


def test_chapter_2_scope_audit_does_not_overclaim_site_level_syllabus_mapping() -> None:
    audit = (
        ROOT
        / "docs"
        / "reviews"
        / "CHAPTER_2_OFFICIAL_SYLLABUS_SCOPE_AUDIT_2026-12-04.md"
    ).read_text(encoding="utf-8")
    assert "https://rpsc.rajasthan.gov.in/Static/Syllabus/0146A331-A4EE-4F82-A9EF-5A7A7CF7760A.pdf" in audit
    assert "https://rpsc.rajasthan.gov.in/Static/Syllabus/B13ED99F-4224-410C-B96B-201870C67C0B.pdf" in audit
    assert "PDF page 1, lines 8–14" in audit
    assert "PDF page 2, lines 15–17" in audit
    assert "Site-by-site exam applicability is **not** approved by this audit." in audit
    assert "user-provided textbook contents/pages 145–149 have not been visually inspected" in audit
    for concept_id in (
        "catalog.rajasthan_history_ancient_history_kalibangan",
        "catalog.rajasthan_history_ancient_history_ahar_banas_culture",
        "catalog.rajasthan_history_ancient_history_ganeshwar_jodhpura_culture",
        "catalog.rajasthan_history_ancient_history_bairat",
        "catalog.rajasthan_history_ancient_history_matsya_janapada",
    ):
        assert concept_id in audit


def test_chapter_2_coverage_rows_remain_unmapped_and_review_pending() -> None:
    path = ROOT / "docs" / "QUESTION_BANK_CONTENT_COVERAGE.csv"
    with path.open(encoding="utf-8-sig", newline="") as stream:
        rows = list(csv.DictReader(stream))
    chapter_rows = [
        row for row in rows
        if row["topic"] == "राजस्थान के प्राचीन सभ्यता स्थल"
    ]
    assert len(chapter_rows) == 6
    assert sum(int(row["seed_candidates_in_git"]) for row in chapter_rows) == 414
    assert {
        row["concept_id"] for row in chapter_rows
    } == {
        "catalog.rajasthan_history_ancient_history_kalibangan",
        "catalog.rajasthan_history_ancient_history_ahar_banas_culture",
        "catalog.rajasthan_history_ancient_history_ganeshwar_jodhpura_culture",
        "catalog.rajasthan_history_ancient_history_bairat",
        "catalog.rajasthan_history_ancient_history_matsya_janapada",
        "catalog.rajasthan_history_ancient_history_stone_age_sites_bagor_tilwara",
    }
    assert all(
        row["exam_syllabus_status"] == "NOT_YET_MAPPED_TO_EXAM_SPECIFIC_OFFICIAL_SYLLABUS"
        for row in chapter_rows
    )
    assert all(row["coverage_status"] == "PENDING_INDEPENDENT_REVIEW" for row in chapter_rows)
