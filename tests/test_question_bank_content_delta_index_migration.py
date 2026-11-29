from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
MIGRATION = (
    ROOT
    / "database"
    / "migrations"
    / "0035_phase_6_56_question_bank_delta_cursor_index.sql"
)


def test_question_bank_delta_cursor_has_commit_ordered_revision_and_index():
    sql = MIGRATION.read_text(encoding="utf-8")

    assert sql.startswith("-- Phase 6.56")
    assert "BEGIN;" in sql
    assert "COMMIT;" in sql
    assert "ADD COLUMN IF NOT EXISTS content_delta_revision BIGINT" in sql
    assert "CREATE SEQUENCE IF NOT EXISTS question_bank_content_delta_revision_seq" in sql
    assert "pg_advisory_xact_lock(4274500, 6556)" in sql
    assert "nextval(''question_bank_content_delta_revision_seq'')" in sql
    assert "CREATE TRIGGER trg_question_bank_content_delta_revision_lock" in sql
    assert "FOR EACH STATEMENT" in sql
    assert "EXECUTE FUNCTION lock_question_bank_content_delta_revision()" in sql
    assert "CREATE TRIGGER trg_question_bank_content_delta_revision" in sql
    assert "FOR EACH ROW" in sql
    assert "EXECUTE FUNCTION assign_question_bank_content_delta_revision()" in sql
    assert "ON question_bank_one_liners(content_delta_revision ASC, one_liner_id ASC)" in sql
    assert "DROP TABLE" not in sql
    assert "DELETE FROM question_bank_one_liners" not in sql
