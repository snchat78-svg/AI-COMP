-- Phase 6.56: commit-ordered change revisions for safe question-bank delta pagination.
BEGIN;

-- Sequence gaps are harmless. The transaction-scoped advisory lock ensures a
-- later writer cannot allocate a revision until the current writer commits or
-- rolls back; a long-running transaction therefore cannot become visible
-- behind a cursor already returned for a later revision.
CREATE SEQUENCE IF NOT EXISTS question_bank_content_delta_revision_seq
    AS BIGINT
    START WITH 1;

ALTER TABLE question_bank_one_liners
    ADD COLUMN IF NOT EXISTS content_delta_revision BIGINT NOT NULL DEFAULT 0;

-- Acquire the transaction-scoped lock before row locks are taken by the
-- INSERT/UPDATE statement. Holding it until COMMIT serializes revision
-- assignment in commit order and avoids late commits appearing behind cursors.
CREATE OR REPLACE FUNCTION lock_question_bank_content_delta_revision()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $
BEGIN
    PERFORM pg_advisory_xact_lock(4274500, 6556);
    RETURN NULL;
END;
$;

CREATE OR REPLACE FUNCTION assign_question_bank_content_delta_revision()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $
BEGIN
    NEW.content_delta_revision :=
        nextval('question_bank_content_delta_revision_seq');
    RETURN NEW;
END;
$;

DROP TRIGGER IF EXISTS trg_question_bank_content_delta_revision_lock
    ON question_bank_one_liners;
CREATE TRIGGER trg_question_bank_content_delta_revision_lock
BEFORE INSERT OR UPDATE ON question_bank_one_liners
FOR EACH STATEMENT
EXECUTE FUNCTION lock_question_bank_content_delta_revision();

DROP TRIGGER IF EXISTS trg_question_bank_content_delta_revision
    ON question_bank_one_liners;
CREATE TRIGGER trg_question_bank_content_delta_revision
BEFORE INSERT OR UPDATE ON question_bank_one_liners
FOR EACH ROW
EXECUTE FUNCTION assign_question_bank_content_delta_revision();

CREATE INDEX IF NOT EXISTS idx_question_bank_one_liners_delta_revision_id
    ON question_bank_one_liners(content_delta_revision ASC, one_liner_id ASC);

COMMIT;
