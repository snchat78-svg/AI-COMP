# GK 20 December 2026 — SR 1–5 source ingestion audit

**Updated:** 2026-12-21  
**Repository:** `snchat78-svg/AI-COMP`  
**Workstream:** Phase 6.56 — previous-paper text intake; no Phase 6.57 promotion.

## Source inventory confirmed from the main branch

The repository tree currently contains four files matching the 20 December 2026 GK SR series:

| Series ID | Repository source path | Bytes | Initial SHA-256 status |
|---|---|---:|---|
| SR-1 | `docs/sources/1. rpsc gk 20 Dec 2026.pdf` | 19,189,887 | Pending extraction manifest |
| SR-2 | `docs/sources/2. gk  RPSC 20 Dec 2026.pdf` | 11,839,856 | Pending extraction manifest |
| SR-3 | `docs/sources/3. gk 20 dec 26.pdf` | 1,119,901 | Pending extraction manifest |
| SR-4 | `docs/sources/4.gk 20 Dec 26 .pdf` | 1,173,547 | Pending extraction manifest |
| SR-5 | Not found in `docs/sources/` on main | — | Missing source; do not fabricate |

The filenames are intake labels, not proof of official RPSC publication. The cover-page publisher, exam/recruitment identity, booklet/series code, actual question count, paper date and answer-key identity must be read from the documents before assigning official metadata.

## Extraction workflow committed

- Workflow: `.github/workflows/extract-gk-20-dec-sr-papers.yml`
- Initial commit: `f534b059aab49da9bff47f7a94bce2f328655987`
- Trigger commit (adds visible run name): `5ea95ff99836386e0e2c218e26bfcd593470c4d6`
- First Actions run: [50773223320](https://github.com/snchat78-svg/AI-COMP/actions/runs/50773223320)
- Follow-up exact-head run: [50773300667](https://github.com/snchat78-svg/AI-COMP/actions/runs/50773300667)
- The extractor renders every PDF page, records embedded text and Hindi+English OCR where text-layer extraction is sparse, writes source/page-indexed text and SHA-256 manifests, and packages all page images for visual review. The workflow artifact is configured for seven-day retention.

**At this checkpoint the extraction job is still running.** Page/question counts, source hashes and answer-key findings have not yet been produced. No question has yet been claimed as extracted, answered, topic-mapped or imported from this new series.

## Required record shape and acceptance gates

Each actual printed question must become one candidate record with:
- Stable ID composed from source series, paper identity and printed question number.
- Exact Hindi question wording; preserve original English alongside Hindi when the source is English.
- All four printed content options, unchanged in meaning and order.
- Exact source file, SHA-256, PDF page, printed question number and source label.
- Answer choice, Hindi answer text and a stepwise Hindi explanation.
- Evidence for the answer: matching answer key when present, otherwise cited/independent factual verification; unresolved answers remain explicitly pending.
- Subject → canonical topic → subtopic mapping, plus related topic references only where genuinely relevant.
- Duplicate comparison against existing candidate/history records before insertion.

Question numbering must be reconciled page by page against the original images. Cover instructions, sample questions, answer-key pages and OMR bubbles are not separate MCQs. A paper count is accepted only after question-number continuity, printed start/end numbering and page inventory are reconciled.

## Trust boundary

All new rows must remain `NEEDS_REVIEW`, `CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM`, and `live_database_write=false` until source identity, every transcription/option, answer/explanation, taxonomy and independent-review checks pass. Do not relax the existing verified Previous Exam API gates, and do not admit candidates to Quiz.

## Next action

1. Collect the extraction artifacts and record page count/SHA-256 for SR-1 through SR-4.
2. Inspect page images and transcribe every printed question and answer-key page; verify numbering gaps and duplicates.
3. Confirm whether SR-5 is in another source location or obtain that missing PDF.
4. Prepare per-paper Hindi candidate ledgers with answers/explanations and reviewed canonical mappings.
5. Extend the existing candidate review lane/tests without changing the verified history trust gate.
6. Update this audit, source manifest, `PYQ_TEXT_INGESTION_BACKLOG_2026-12-20.md`, and `PROJECT_CONTINUITY_CHECKPOINT.md` after each completed batch.
