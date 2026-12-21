

## Final publication checkpoint — 2026-12-21

- Successful candidate publisher run: [50776209073](https://github.com/snchat78-svg/AI-COMP/actions/runs/50776209073), completed SUCCESS.
- Candidate data commit (after explanation metadata correction and regeneration): [c4ea248ce8131542ca24255690ff90a63bbd30c8](https://github.com/snchat78-svg/AI-COMP/commit/c4ea248ce8131542ca24255690ff90a63bbd30c8). Initial generated version was [f82a337](https://github.com/snchat78-svg/AI-COMP/commit/f82a3377ac8fa9e3ad6739517c9c0b6e9ef52419).
- Verified files on main: `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR1_TO_SR4_CANDIDATES.json` (550 records; 1,144,951 characters) and `GK_20_DEC_2026_SR1_TO_SR4_QUESTION_INDEX.csv` (550 indexed rows; 118,564 characters).
- Deterministic builder validation completed: SR-1=100, SR-2=150, SR-3=150, SR-4=150. All source-question appearance IDs are unique. SR-3/SR-4 each have exactly four parsed options for each of their 150 questions. SR-4 Q104 was restored from PDF page 40. All 550 rows remain review-only and no live DB write was performed.
- The committed builder currently includes **80 Hindi explanatory draft appearances**: the common GK Q1–Q40 in both SR-3 and SR-4. It does **not** yet include explanations for all 550 questions. The other 470 appearances have explanation pending. Question/answer Hindi readiness also differs by source: SR-3/SR-4 contain bilingual embedded text and answer-key option evidence; SR-1/SR-2 are raw OCR blocks and need Hindi translation, four-option segmentation and answer/explanation completion.
- SR-1 has only a model-key answer status; SR-2 final key Q25 is deleted and the other 149 final-key options are not yet reconciled against the question booklet; SR-3 has a final key for 150; SR-4 has a final key for 149, with Q139 deleted. Do not infer a deleted-question answer.
- The first publisher attempt [50776044638](https://github.com/snchat78-svg/AI-COMP/actions/runs/50776044638) failed only at a non-fast-forward push because main changed concurrently. The publisher was updated to fetch/rebase; retry [50776209073](https://github.com/snchat78-svg/AI-COMP/actions/runs/50776209073) succeeded. The explanation metadata was then corrected and regenerated successfully in [50776654616](https://github.com/snchat78-svg/AI-COMP/actions/runs/50776654616), producing final candidate commit [c4ea248](https://github.com/snchat78-svg/AI-COMP/commit/c4ea248ce8131542ca24255690ff90a63bbd30c8).
- **Not yet wired into learner Previous Exam:** the existing mobile loader currently requires exactly 250 fully Hindi/topic-mapped records with a different schema. The new 550-question source ledger is intentionally kept separate until SR-1/SR-2 translation and option segmentation, full Hindi explanation coverage, canonical topic mapping, duplicate review and independent approval are complete. Do not simply change the loader count from 250 or merge raw OCR into learner screens.

### Exact next work
1. Reconcile SR-2 final key PDF options against all 150 paper questions; mark Q25 deleted, and keep any unresolved option pending.
2. Check whether RPSC published the SR-1 ASO final key; until confirmed keep 100 model-key records provisional.
3. Visually proofread all 156 page images, particularly SR-1/SR-2 Hindi OCR and all options; verify SR-4 Q104 page 40.
4. Translate and segment SR-1/SR-2 into Hindi stems and four choices; produce Hindi answers and explanations for every non-deleted question in SR-1 to SR-4. Existing 80 GK explanation drafts are starting material, not independently reviewed content.
5. Map each of the 550 appearances into approved canonical subject/topic/subtopic concepts; preserve common GK repeated appearances as distinct paper appearances with canonical-content deduplication.
6. Obtain SR-5 and repeat the pipeline; it remains missing.
7. Build a separate review-only Flutter loader/lane for this series after schema validation; keep verified history and Quiz untouched until all trust gates pass.

**Correction to earlier draft note:** only 80 explanation draft appearances are currently committed in the generated candidate file (SR-3/SR-4 GK Q1–40). SR-4 Q104 has a recovered question stem but no committed explanation yet. The builder metadata was corrected in commit `15478b940a1564907ea48e80a114c5fd88aa681e`; the candidate-publisher workflow will regenerate the JSON from this source.


## 2026-12-21 — Page extraction and 550-question candidate build

The first successful extraction artifact is GitHub Actions run [50773223320](https://github.com/snchat78-svg/AI-COMP/actions/runs/50773223320), artifact `gk-20-dec-sr-1-to-4-page-extraction` (36,307,833 bytes; 7-day retention). It contains a page image for every PDF page, page-indexed OCR/embedded text, manifest and SHA-256 hashes.

| Source | PDF pages | Questions/appearances | SHA-256 |
|---|---:|---:|---|
| SR-1 ASO | 24 | 100 | `3b28dd652a271355de9116f90fc5f53b3055d8cade00810ac05df10a275cc2a5` |
| SR-2 Veterinary Officer | 24 | 150 | `66acc9400bc26d393f3424c335efc98747d8bc2f07d0ca119b41edd8b080d134` |
| SR-3 Lecturer Shalakya Tantra | 53 | 150 | `d3ce0f762e916fe7b2d15119fcdb684e5454e0058cf5fe28622dfbc43f50a243` |
| SR-4 Lecturer Swasthvritta | 55 | 150 | `21776d07e528ac05a94e338b00eb3dfb9a3e4faec5ba3f86424679f95791f27a` |
| **Total** | **156** | **550 appearances** | — |

The 550 figure counts paper appearances, not unique intellectual question texts. SR-3 and SR-4 each contain a 40-question GK section with common content; both paper appearances are retained rather than dropping one as a duplicate. A shared-content group links the common-GK numbers for future canonical deduplication.

### Answer-key evidence and limitations

- **SR-1 ASO:** RPSC model key for Assistant Statistical Officer (Economics and Statistics Department) Exam-2024, issued 03-12-2025, covers 100 questions. No final key has been confirmed. Store the 100 options as model-key-only, never final/verified. Official PDF: `https://rpsc.rajasthan.gov.in/Static/AnswerKeys/C9A352D2-6195-422D-AAE1-E62B745A04D3.pdf`.
- **SR-2 Veterinary Officer:** An RPSC final key was issued 05-10-2026 and Question 25 is deleted. The model-key answer sequence has not been reconciled with the final-key PDF; therefore model options stay provisional and Q25 has no answer. Official PDF: `https://rpsc.rajasthan.gov.in/Static/AnswerKeys/D6EF223E-4DF8-4CF0-A1B4-B577B62ABD51.pdf`.
- **SR-3 Shalakya Tantra:** RPSC final key dated 28-10-2026 covers all 150 questions. Official PDF: `https://rpsc.rajasthan.gov.in/Static/AnswerKeys/5FF292EC-4BEA-449A-BA38-F4574743D04D.pdf`.
- **SR-4 Swasthvritta:** RPSC final key dated 28-10-2026 provides 149 answers; Q139 is deleted. Official PDF: `https://rpsc.rajasthan.gov.in/Static/AnswerKeys/3A8E1556-1728-4305-85B3-51DF798F7861.pdf`.

The answer-key dates/status and deleted-question facts were cross-checked against RPSC-linked notice indexes and the full subject-wise answer table. The official PDF bytes for SR-2 final key could not be retrieved in this environment, so its option sequence remains intentionally unreconciled. SR-1 final-key status is likewise not confirmed.

### Candidate data builder

Added deterministic builder `scripts/build_gk20dec_sr_candidate_ledger.py` (commit `0f0482013c581c704147c2ec5726ea163df13694`) and publisher workflow `.github/workflows/publish-gk20dec-sr-candidate-ledger.yml` (commit `1fe0de62dda17e891422a59705c88d9ab2c2599d`). The publisher workflow validates 100/150/150/150 numbering, requires exactly four parsed choices for each SR-3/SR-4 question (including recovered SR-4 Q104), and commits:
- `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR1_TO_SR4_CANDIDATES.json`
- `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR1_TO_SR4_QUESTION_INDEX.csv`

The generated candidate structure is expected to contain 550 unique source-question appearance IDs with exact source page, question number, PDF SHA-256, answer-key status and review flags. SR-1/SR-2 are preserved as raw OCR question blocks; SR-3/SR-4 have bilingual embedded-text stems and four options. All 550 remain `NEEDS_REVIEW`, candidate-only, `live_database_write=false`, and excluded from the learner verified Previous Exam/Quiz lane.

Hindi explanatory drafts cover only the shared GK Q1–40 in SR-3 and SR-4 (80 paper appearances). SR-4 Q104 has a recovered question stem but no committed explanation. All other question explanations are pending; do not describe this batch as explanation-complete. All 550 topic assignments remain pending canonical topic review. SR-1/SR-2 OCR text and all embedded-text pages still require image-by-image proofreading before learner publication.

## Handoff — next exact steps

1. Confirm successful publisher runs [50776209073](https://github.com/snchat78-svg/AI-COMP/actions/runs/50776209073) and [50776654616](https://github.com/snchat78-svg/AI-COMP/actions/runs/50776654616); verify the 550-row JSON/index exist on main.
2. Reconcile SR-2's 149 non-deleted final-key options and locate SR-1's final key if RPSC published one.
3. Review each source page against each candidate stem/options; repair OCR, especially Hindi text in SR-1/SR-2 and the recovered SR-4 Q104.
4. Write and fact-check Hindi answers plus explanations for the remaining questions; no auto-generated boilerplate should be passed off as an explanation.
5. Assign all 550 candidate records to canonical subject/topic/subtopic IDs and create any missing taxonomy concepts.
6. Extend the existing 250-record candidate asset loader and tests through a separate review-only asset/import path. Do not change old 250-row fixtures without updating their exact count assertions.
7. Obtain SR-5 PDF, then run the same extraction, question-count, answer-key and duplicate checks before closing the series.
8. Only after source identity, question transcription, final answer key, explanation, taxonomy and independent review pass may any record be considered for the verified Previous Exam path. Do not bypass the existing official-paper + matched-final-key eligibility gate.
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
