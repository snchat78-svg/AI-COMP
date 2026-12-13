from __future__ import annotations

import json
import re
from pathlib import Path

ASSET = Path("apps/mobile/assets/question_bank/rajasthan_adhyayan_class9_part1_drafts.json")
CATALOGUE = Path("apps/mobile/assets/question_bank/rajasthan_offline_catalogue.json")
DB_CATALOGUE = Path("database/migrations/0020_phase6_53_starter_topic_catalogue.sql")
OLD_ASSETS = (
    Path("apps/mobile/assets/question_bank/rajasthan_history_chapter_2_drafts.json"),
    Path("apps/mobile/assets/question_bank/rajasthan_history_parallel_drafts.json"),
    Path("apps/mobile/assets/question_bank/rajasthan_parallel_subjects_drafts.json"),
)
PDF_URL = "https://rajras.in/wp-content/uploads/2016/11/Rajasthan-Adhyan-Bhag1.pdf"


def _normalise(value: str) -> str:
    return " ".join(re.sub(r"[^\w]+", " ", value.casefold()).split())


def test_class9_adhyayan_full_book_batch_uses_existing_seeded_topics_and_is_pending() -> None:
    rows = json.loads(ASSET.read_text(encoding="utf-8"))["items"]
    assert len(rows) == 74
    assert {row["one_liner_id"] for row in rows} == {
        f"RADHYAN9-{number:03d}" for number in range(1, 75)
    }

    catalogue = json.loads(CATALOGUE.read_text(encoding="utf-8"))
    topics = {}
    for subject in catalogue["subjects"]:
        for group in subject["topic_groups"]:
            for subtopic in group["subtopics"]:
                topics[subtopic["concept_id"]] = (subject["subject_label"], group["topic_name"], subtopic["label"])
    db_seed = DB_CATALOGUE.read_text(encoding="utf-8")
    used = {row["concept_id"] for row in rows}
    assert len(used) == 39
    assert all(f"('{concept_id}'" in db_seed for concept_id in used)

    chapter_counts: dict[str, int] = {}
    for row in rows:
        assert row["concept_id"] in topics
        assert (row["subject"], row["topic"], row["subtopic"]) == topics[row["concept_id"]]
        assert row["language_code"] == "hi"
        assert row["source_url"] == PDF_URL
        assert row["verification_status"] == "NEEDS_REVIEW"
        assert row["question_text"].strip() and row["answer_text"].strip()
        assert row["source_evidence"].startswith(row["one_liner_id"])
        assert "मुद्रित पृ." in row["source_evidence"] and "अध्याय" in row["source_evidence"]
        assert 0 <= row["importance_score"] <= 1
        chapter = re.search(r"अध्याय (\d+)", row["source_evidence"])
        assert chapter is not None
        chapter_counts[chapter.group(1)] = chapter_counts.get(chapter.group(1), 0) + 1
    assert chapter_counts == {"1": 15, "2": 13, "3": 11, "4": 14, "5": 12, "6": 9}


def test_class9_adhyayan_batch_has_no_exact_stem_or_id_duplicates() -> None:
    rows = json.loads(ASSET.read_text(encoding="utf-8"))["items"]
    previous = []
    for path in OLD_ASSETS:
        data = json.loads(path.read_text(encoding="utf-8"))
        previous.extend(data if isinstance(data, list) else data["items"])
    prior_ids = {row["one_liner_id"] for row in previous}
    prior_stems = {(row["concept_id"], _normalise(row["question_text"])) for row in previous}
    for row in rows:
        assert row["one_liner_id"] not in prior_ids
        assert (row["concept_id"], _normalise(row["question_text"])) not in prior_stems
