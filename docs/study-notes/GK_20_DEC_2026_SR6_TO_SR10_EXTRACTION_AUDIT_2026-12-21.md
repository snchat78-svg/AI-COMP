# GK 20 Dec 2026 — SR-6 to SR-10 extraction audit

**Checkpoint date:** 2026-12-21  
**Repository branch:** `main`  
**Extraction workflow:** [run 50815465448](https://github.com/snchat78-svg/AI-COMP/actions/runs/50815465448) — completed successfully  
**Workflow commit:** `c87e12c13ecef0626cc0af533ebb3a17eb1db817`  
**Artifact:** `gk-20-dec-sr-6-to-10-page-extraction`, artifact ID `17444871082` (68,720,121 bytes; expires 2026-12-28)  
**Artifact SHA-256:** `da42d811b2d6f490b6ff89235b78ed8c32e3d1a748e39ebc067f91e7a94c4739`

## Source inventory

All five configured PDFs exist and completed extraction. All PDF pages were rendered into page images and included in the artifact. The following counts come from the printed booklet cover or the embedded paper header; they are not yet a count of imported app records.

| Source | Paper identity from cover | Exam date | Questions | PDF pages | Text extraction | PDF SHA-256 |
|---|---|---:|---:|---:|---|---|
| SR-6 | RPSC Sub Inspector / Platoon Commander Comb. Comp. Exam 2025, Paper-II, G.K. & G.S., Paper Code 05 | 06-04-2026 | 100 | 32 | 31 embedded-text pages; final rough-work page OCR | `c6aafa2715d5df77018cdb71718f5f4beb102521407324558233dafd6dcce323` |
| SR-7 | RPSC Senior Teacher (Sec. Edu. Dept.) Comp. Exam 2025, Paper-I, General Knowledge, Group-A | 12-07-2026 | 100 | 24 | Hindi+English OCR on all pages | `ec24a93200c1d68687e7211220c65aea15096c5906142d2ac5529174a33a6d26` |
| SR-8 | RPSC Lecturer (Ayush Dept.) CBRT Exam 2025, Prasooti Tantra and Stree Roga | 12-01-2026 | 150 (40 GK + 110 subject) | 52 | Embedded bilingual text on all pages | `8ba9bd6779712f127b647b076d363066c08c45e697962e3afb3eca24a2823000` |
| SR-9 | RPSC Junior Chemist (PHED) Exam 2025, G.K. & Concerned Subject | 01-02-2026 | 150 (40 Rajasthan GK + 110 Chemistry) | 32 | Hindi+English OCR on all pages | `9962d7f58b3605891bf5e3742777a7f63bd2a48368029ec62baa9c3559dfb6f2` |
| SR-10 | RPSC Lecturer & Coach (Sec. Edu. Deptt.) Comp. Exam 2025, Paper-I, G.K., Group-D | 11-06-2026 | 100 | 24 | Hindi+English OCR on all pages | `1b468c225521e06765fd0a6b4b6d34851e59baa8c74abf6e81720b121d7bf614` |

**Inventory total:** 164 PDF pages, 164 rendered page images, 333,188 selected text/OCR characters and 600 booklet question appearances. SR-8 and SR-9 section splits are supported by original paper pages and the RPSC syllabus. SR-9 has 40 Rajasthan GK questions (Q1–Q40); Chemistry begins at Q41 and runs through Q150.

## Answer-key provenance checked

| Source | Key located | Status to use in candidate records |
|---|---|---|
| SR-6 | RPSC SI Paper-II GK & GS model key, issued 07-04-2026 | Model-key answer only until final-key check |
| SR-7 | RPSC Senior Teacher GK Group-A model key, issued 28-07-2026 | Model-key answer only until final-key check |
| SR-8 | RPSC final key for Lecturer (Ayurved) Prasooti Tantra and Stree Roga, dated 28-10-2026 | Final key; retain any deleted-question status from the full key |
| SR-9 | RPSC Junior Chemist model key, issued 23-02-2026 | Model-key answer only; final-key check still required |
| SR-10 | RPSC Lecturer & Coach GK Group-D model key, issued 10-07-2026 | Model-key answer only until final-key check |

Reference pages / key documents located during this checkpoint:
- SR-6 key: [QuestionPaper.in listing identifying the official RPSC archive entry](https://www.questionpaper.in/question-papers/view/rajasthan-si-year-2025-06-apr-2026-paper-ii-gk-and-gs-model-answer-key) and [answer-key document copy](https://cdn-images.prepp.in/public/image/rajasthan-police-si-2025-paper-2-gk-and-general-science-answer-key-pdf-apr-06-2026-1776411040.pdf).
- SR-7 key: [Group-A model key table](https://rajasthanvacancy.in/wp-content/uploads/2026/07/RPSC-2nd-Grade-Teacher-Answer-Key-2026-GK-GROUP-A.pdf).
- SR-8 key: [RPSC official final answer-key PDF](https://rpsc.rajasthan.gov.in/Static/AnswerKeys/AD471DFF-8865-438B-8E7C-EA0832B5DEEF.pdf).
- SR-9 key: [Junior Chemist model key document](https://cdn-images.prepp.in/public/image/Junior_Chemist_d29b50e1d9790b960df8828656646114.pdf).
- SR-10 key: [Lecturer & Coach Group-D model key transcription / archive page](https://examsrepo.com/previous-year-papers/rpsc-school-lecturer-or-rajasthan-public-service-commission-school-lecturer/2026/g-k-group-d).

## Current completion boundary

- Extraction is complete; **question-by-question transcription, four-option segmentation, Hindi cleanup, Hindi explanation writing, answer-key reconciliation, topic mapping and learner-facing candidate import are not yet complete**.
- Do not call the 600 expected booklet appearances 600 imported questions. The new artifact is source evidence only.
- Do not add source-PDF hyperlinks as a substitute for question records in Previous Paper. The intended learner experience is question, four Hindi options, Hindi answer, Hindi explanation, exam/paper/question number and exact source page.
- Do not alter the already-existing 250-question offline candidate bundle or its tests while building this new intake. Keep all new rows `NEEDS_REVIEW`, `live_database_write=false`, outside verified history and Quiz until the transcription, key and explanation checks pass.
- OCR for SR-7, SR-9 and SR-10 is noisy and mixes two-column bilingual layout. Each question and its choices must be checked against the page image; OCR-only text is not publish-ready.
- Preserve separate paper appearances when identical/common questions recur across sources. Deduplicate only as canonical content references, never by deleting exam provenance.

## Resume sequence — do not restart extraction

1. Read this audit and the project continuity checkpoint first.
2. Build the SR-6–SR-10 candidate ledger against the exact 600-question paper inventory; preserve section groups (especially SR-8 40/110 and SR-9 40/110), question numbers, PDF page, source hash and four source options.
3. Transcribe/correct every question and all four choices into Hindi; retain source English in provenance only where useful.
4. Reconcile answer options with the identified keys. Model keys remain provisional; the SR-8 final key is authoritative, including any deleted items.
5. Write a fact-based Hindi explanation for every non-deleted question and independently check it against reliable sources. No explanation may be fabricated from an uncertain OCR fragment.
6. Map each question to the existing canonical subject/topic/subtopic/concept ID. Create a new topic group only where the existing taxonomy genuinely lacks a suitable concept, and update the coverage CSV.
7. Run duplicate/coverage assertions: 100 SR-6 + 100 SR-7 + 150 SR-8 + 150 SR-9 + 100 SR-10, with no missing question numbers, four options per active item, answer/explanation coverage and page/source provenance.
8. Only after validation, wire the reviewed Hindi records into the distinct Previous Paper review-candidate lane; do not change verified-history or Quiz eligibility gates. Update mobile tests and this checkpoint after each completed batch.

**No live database write or verified-question promotion occurred in this extraction phase.**


## No-omission tracker added (2026-12-21)

The 600-row checklist is maintained at `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR6_TO_SR10_QUESTION_TRACKER.csv`. It contains a unique ID for every expected booklet question and verifies the SR-8 40/110 and SR-9 50/100 splits. Run `python scripts/validate_gk20dec_sr6_to_sr10_tracker.py` from the repository root to assert all 600 question numbers exist exactly once. The initial page map for SR-8 GK Q1–40 maps those questions to PDF pp.1–16. All rows remain `NOT_IMPORTED`; this checklist is not learner-facing question content.

The extractor is now configured to preserve `all_pages.txt`, page-index CSV and manifest in Git after the Actions run. Persistence run [50824026623](https://github.com/snchat78-svg/AI-COMP/actions/runs/50824026623) was still in progress at the last checkpoint; verify that it succeeds and the raw-extraction folder appears before treating this persistence enhancement as complete.

Quality review also caught and corrected a contradictory shared SR-3/SR-4 GK Q38 explanation, supported by Census 2011 district shares: Sri Ganganagar 36.6% and Dungarpur 3.8% (highest/lowest respectively). Source: https://openindiadata.org/rajasthan/sc-population-share. The draft remains review-pending.


## Artifact persistence recovery workflow

The prior extractor's persistence copy step failed on a folder-name mismatch after the 164-page extraction and artifact upload had succeeded. Added `.github/workflows/persist-gk-sr6-sr10-extraction.yml` to download that already-successful artifact from run `50824026623` (artifact `17448146530`) and commit the five page-indexed text files, manifest and page-index CSV into `docs/sources/manual-paper-intake/raw-extraction/GK_20_DEC_2026_SR6_TO_SR10/`. This recovery reuses the completed artifact and does not rerun OCR. Workflow trigger is this audit update; verify run success and resulting commit before marking raw text persistence complete.


Persistence retry note: previous recovery attempt successfully downloaded/extracted the artifact and staged all 7 source files, but its push was rejected because two workflow runs raced with concurrent main-branch commits. The recovery workflow now serializes runs and rebases onto latest main before committing. This audit change triggers a retry; verify the new run's result.


## 2026-12-21 — latest continuation checkpoint (supersedes earlier intake-only notes)

**Source extraction and preservation are complete.** The five 20-Dec GK/RPSC source papers (SR-6 through SR-10) were extracted across 164 PDF pages. The extraction artifact's text is now permanently in Git at `docs/sources/manual-paper-intake/raw-extraction/GK_20_DEC_2026_SR6_TO_SR10/`: manifest, page-index CSV and all five page-wise text files. Recovery workflow [50827356277](https://github.com/snchat78-svg/AI-COMP/actions/runs/50827356277) succeeded (another successful recovery run is [50827238085](https://github.com/snchat78-svg/AI-COMP/actions/runs/50827238085)). Do not repeat OCR/extraction unless source PDFs change.

**No-omission tracker:** `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR6_TO_SR10_QUESTION_TRACKER.csv` has 600 unique sequential IDs: SR-6 100, SR-7 100, SR-8 150, SR-9 150, SR-10 100. SR-8 is split 40 GK + 110 subject; SR-9 is split 50 GK + 100 chemistry. Direct validation on 2026-12-21 confirmed 600 rows, 600 unique IDs and all five expected per-paper question ranges. Exactly 40 SR-8 Q1–Q40 rows are marked imported; 560 others remain NOT_IMPORTED.

**App import completed for the first batch:** SR-8 GK Q1–Q40 are in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr8_q1_40_candidates.json`, each with Hindi stem, four Hindi options, RPSC official final-key answer, Hindi explanation draft, exam/page provenance, canonical concept mapping and `NEEDS_REVIEW`. `apps/mobile/lib/data/local_previous_paper_candidates.dart` now loads this alongside the untouched original 250-item asset, for 290 combined review-only records. `pubspec.yaml` includes the asset. The Previous Paper UI now distinguishes official-final-key items from model-key-only items and displays their Hindi answers/explanations. Topic labels and canonical ‘अन्य प्रमुख झीलें’ topic were added; coverage ledger and catalogue tests were updated. No new candidate is eligible for verified history or Quiz. No live DB write occurred.

**Review boundary:** SR-8 Q1–Q40 Hindi drafts and topic maps still require page-image proofing and independent fact review (notably Q31 has a map on PDF p.12). Remaining SR-8 Q41–Q150 plus all SR-6/SR-7/SR-9/SR-10 items are not yet in the app. SR-6/7/9/10 answers are currently sourced from model keys, not final keys. Never claim all 600 app imports are done.

**CI:** Python test run [50827558023](https://github.com/snchat78-svg/AI-COMP/actions/runs/50827558023) exposed one last snapshot assertion expecting 119 zero-count topics instead of 120. It was corrected in commit `ac8f998e3a1f69d5cc720c3bb6427f87e2dd649b`; new Python run [50827945857](https://github.com/snchat78-svg/AI-COMP/actions/runs/50827945857) was queued at checkpoint. Flutter analyze and mobile client tests passed on commit `bd9783c0f74d8ce306a61339e6528db2c9e3c9b2` run [50827356329](https://github.com/snchat78-svg/AI-COMP/actions/runs/50827356329); release APK build had not yet completed at the last check. Recheck current Actions status before claiming final green.

**Resume next — continue from here, do not redo extraction:**
1. Finish SR-8 Q1–Q40 page-image proofing and independent answer/explanation/topic audit. Correct any questionable OCR/translation before promoting.
2. Build the next app-ready batch SR-8 Q41–Q150 (110 subject questions) with all four Hindi options, final-key answers and Hindi explanations; map to Ayurveda/Prasooti Tantra concepts. Import into separate review-only asset with count validation.
3. Then process SR-9 Q1–Q50 GK / Q51–Q150 Chemistry, followed by SR-6, SR-7 and SR-10. Obtain final answer keys for SR-6/7/9/10 before final-answer promotion; label model keys provisional until then.
4. Update tracker statuses only after a batch actually exists in the app asset and its loader/tests pass. Re-run no-gap tracker and duplicate/source-page checks. Maintain separate paper appearances even when common GK stems recur.


## 2026-12-21 update — SR-8 full page map and final-key ledger

- Mapped **all SR-8 Q1–Q150** to PDF pages in the no-omission tracker. Q41–Q150 page map was generated from page-indexed embedded text; Q77 crosses the printed page boundary in OCR and was manually placed on PDF p.28. There are no unassigned SR-8 question pages.
- Added `docs/sources/manual-paper-intake/answer-keys/SR8_PRASOOTI_TANTRA_FINAL_KEY_2026-10-28.json` containing all 150 keyed options and no deleted questions. The key is attributed to the RPSC final key dated 28-10-2026 and carries the RPSC PDF URL. Its option table was transcribed from a secondary web copy of the final key; any future conflicting value must be checked against the RPSC-hosted PDF. See [key transcription page](https://dailysarkarijobs.com/rpsc-lecturer-ayush-final-answer-key-2026/) and official [RPSC key PDF](https://rpsc.rajasthan.gov.in/Static/AnswerKeys/AD471DFF-8865-438B-8E7C-EA0832B5DEEF.pdf).
- Updated all 150 SR-8 tracker rows to indicate final-key option mapping is available. For Q1–Q40, the app candidate answers were checked against this 150-answer ledger. Q41–Q150 answer key is recorded, but questions/options/explanations still need Hindi authoring and app import.
- Added `tests/test_gk20dec_sr6_sr10_tracker.py`: checks all 600 paper question numbers exactly once, paper splits, all SR-8 page mappings, 40 imported candidate rows only, and Q1–Q40 candidate answers against the 150-option final key. Python run [50828463243](https://github.com/snchat78-svg/AI-COMP/actions/runs/50828463243) completed successfully before this final-key test was added; current validation run [50828754352](https://github.com/snchat78-svg/AI-COMP/actions/runs/50828754352) includes the key-alignment test and is running. Latest known complete Python success: run [50828083162](https://github.com/snchat78-svg/AI-COMP/actions/runs/50828083162) (for checkpoint docs/asset state, before the full-key validator addition).
- The next app-content batch remains SR-8 subject Q41–Q150 (110 questions), now with both source pages and final-key option numbers recorded. No answer/explanation is to be invented where Ayurvedic source facts need verification.


## 2026-12-21 latest batch checkpoint — SR-8 Q61–Q70 added

- Added `apps/mobile/assets/question_bank/sr8_subject_q61_70_candidates.json`: 10 additional subject MCQs (Q61–Q70), each with Hindi stem, exactly four Hindi options, RPSC official final-key answer, Hindi explanation draft, PDF page, concept/topic hint and source provenance. All remain `NEEDS_REVIEW`, candidate-only, no live DB writes, no Quiz/verified-history promotion. Commit `7bbedbadfcd6a14b2951657b9e30b2ca4a38ee53`.
- Loader now loads five candidate assets (original 250 + SR-8 GK Q1–40 + subject Q41–50 + Q51–60 + Q61–70), for **320 total local review candidates**, of which **70 are SR-8 Q1–Q70**. Added asset to pubspec; added loader guards for count, Q number range, four Hindi options, answer/explanation, final-key status and review-only status. Loader commit `cf3cd1c0c6c2bf4aa99cb792a283ffb7098927e7`; pubspec commit `f96a24bd412b0b6c3c23ee24a24bb76eb7ea04ab`.
- Added Flutter test for SR-8 Q61–Q70, and updated combined count expectation to 320 (test commit `3476e34efb670f4e25a4f4759ae9c17b156c1826`). Added/updated Python tracker assertions to require exactly the first 70 SR-8 questions imported, and to compare all imported answer options to the recorded 150-item final key (Python test commit `94e2fe4cf9f134ef51f8fe2e087b3538fdbdf09d`).
- Updated tracker SR-8 Q61–Q70 as imported into the review-only asset; remaining SR-8 Q71–Q150 and all SR-6/7/9/10 questions remain NOT_IMPORTED. Tracker update commit `59e79f897a94dac00a572717224d2a35d3f05192`. Current totals: **70/600 imported; 530/600 remain**.
- Source page and key checks for this batch: SR-8 Q61 p.22 (key option 1), Q62–64 p.23 (1, 3, 1), Q65–67 p.24 (4, 2, 2), Q68–70 p.25 (4, 4, 3). Full options and answer choices were matched to the repository's SR-8 final-key ledger; explanations for Q62–64 and Q69 are explicitly marked as draft with primary-text verification pending.
- A prior Flutter run [50830317825](https://github.com/snchat78-svg/AI-COMP/actions/runs/50830317825) failed because it expected the previous 300-item combined count; it ran before the test was updated for Q51–Q60. The latest Flutter run for the 320-item test source is [50830762790](https://github.com/snchat78-svg/AI-COMP/actions/runs/50830762790), currently in progress; latest Python runs [50830785062](https://github.com/snchat78-svg/AI-COMP/actions/runs/50830785062) and [50830825989](https://github.com/snchat78-svg/AI-COMP/actions/runs/50830825989) are in progress at checkpoint. Do not report latest CI green until they finish.
- Durable OCR/source preservation recovery [50830427770](https://github.com/snchat78-svg/AI-COMP/actions/runs/50830427770) completed successfully; no need to rerun extraction.

**Next resume point:** continue SR-8 subject Q71–Q80 from the archived `sr8-all-pages.txt` (page 26 onwards), use the official final-key ledger for options, transcribe Hindi options/stem, author cited Hindi explanations, add a 10-question review-only asset and loader/test/tracker updates. Then continue sequentially through Q150, followed by SR-9, SR-6, SR-7 and SR-10. Keep source-page and question-number coverage intact; never skip a batch.


## 2026-12-22 — SR-9 Rajasthan GK batch and section correction

- Original paper pages and the RPSC syllabus confirm **40 Rajasthan GK questions (Q1–Q40)** and **110 Chemistry questions (Q41–Q150)**. The prior 50/100 split in the earlier manifest/tracker was incorrect and is corrected.
- Added 39 Hindi four-option candidates for Q1–Q32 and Q34–Q40. Q33 concerns India–Oman CEPA and is excluded from the current Rajasthan GK / General Science scope without renumbering later questions.
- Implementation commit: [8f1a54934e681beba056c016b1bbacb6732d6d05](https://github.com/snchat78-svg/AI-COMP/commit/8f1a54934e681beba056c016b1bbacb6732d6d05). Candidate asset, mobile loader, Flutter tests, backend tracker test, series manifest and 600-row tracker now use the corrected section boundary.
- Model key issued 23-02-2026 is provisional; final key not located. All 39 rows remain NEEDS_REVIEW and candidate-only. No production DB writes, migration, verified-history/Quiz promotion or independent reviewer approval.
- The 1,091-row Rajasthan offline one-liner content coverage ledger is separate and is not increased by Previous Paper appearances.

**Next:** extract SR-9 Chemistry Q41–Q50 using exact PDF pages, four Hindi options and model-key-only status.


## 2026-12-22 — SR-9 Chemistry Q41–Q50 candidate batch

- Added 10 Hindi four-option review-only candidates for Chemistry Q41–Q50 from the original SR-9 booklet PDF pp.10–12. Candidate asset: `apps/mobile/assets/question_bank/sr9_chemistry_q41_50_candidates.json`.
- Implementation commit: [68ce4daa4dd87eba5aef8f64134aa939a2c5fa9b](https://github.com/snchat78-svg/AI-COMP/commit/68ce4daa4dd87eba5aef8f64134aa939a2c5fa9b). Model-key options matched for Q41–Q50 are 3, 3, 3, 1, 4, 1, 3, 4, 4, 4. The RPSC key issued 23-02-2026 is provisional/model; final key and independent review remain pending.
- Updated the 600-row tracker with exact pages, Hindi transcription/four-option status, model-key-only status, topic/subtopic mapping status and candidate-only import status. SR-9 now has 49 records in the local candidate assets (39 GK + 10 Chemistry); Q33 remains excluded from the current scope and Q51–Q150 remain pending.
- Aggregate local candidate loader count is 429. No live DB write, verified Previous Exam promotion, Quiz promotion or Phase 6.57 migration occurred.

**Next:** SR-9 Chemistry Q51–Q60. Continue from PDF page 12 / Question 51; do not redo Q41–Q50.


## 2026-12-22 — GK-first batches SR-6 through SR-10 completed

**GK coverage is complete for all five preserved 20-Dec source papers.** The 320 expected GK question appearances are accounted for as follows:

| Source | GK question range | Active app candidates | Notes |
|---|---:|---:|---|
| SR-6 RPSC SI Paper-II GK & GS | Q1–Q40 | 40 | Q1–Q40 in five review-only candidate asset batches |
| SR-7 RPSC Senior Teacher Group-A GK | Q1–Q100 | 100 | Q81–Q100 are Education Psychology questions but remain part of the same GK Group-A paper |
| SR-8 RPSC Lecturer (Ayush) Prasooti Tantra | Q1–Q40 | 40 | Existing official-final-key GK candidate batch |
| SR-9 RPSC Junior Chemist GK | Q1–Q40 | 40 | Q33 India–Oman CEPA has now been added; the RPSC model key gives option 1 (Oman) |
| SR-10 RPSC Lecturer & Coach Group-D GK | Q1–Q100 | 99 | Q55 is explicitly deleted by the RPSC official final key dated 08-12-2026; all other questions are active candidates |

**Total:** 320 paper question appearances, 319 active Previous Paper review candidates, one formally deleted question (SR-10 Q55). No paper question number is silently skipped. Candidate-loader aggregate is expected to contain **669 rows / 649 unique candidate IDs** (original 250 and existing paper records plus these SR-6/SR-7/SR-9/SR-10 additions). This count is a local review-only bundle count, not live database, verified history, or Quiz eligibility.

### SR-10 import details

- Added apps/mobile/assets/question_bank/sr10_gk_q1_20_candidates.json (20), sr10_gk_q21_40_candidates.json (20), sr10_gk_q41_60_candidates.json (19 active questions, Q55 deleted), sr10_gk_q61_80_candidates.json (20), and sr10_gk_q81_100_candidates.json (20).
- All active records have four Hindi options, Hindi answer and explanation, official RPSC final-key option, paper and exact PDF page provenance. Q81–Q100 use the existing Education Psychology taxonomy while preserving the GK Group-D paper identity.
- Q43, Q47, Q49 and Q64 include explicit source-check notes where relevant; Q91 has a page-image proof warning because of noisy OCR option lines.
- Loader guards, pubspec assets, tracker statuses and per-batch Flutter/Python tests were updated. Q55 remains only in the source inventory with DELETED_BY_OFFICIAL_FINAL_KEY status and is not loaded as a learner question.

### SR-9 Q33 completion

- Updated sr9_rajasthan_gk_q1_40_candidates.json from 39 to 40 questions, inserting Q33 in sequence with four Hindi options (Oman, Algeria, New Zealand, Nigeria), model-key option 1, Hindi explanation, and PDF page 8 provenance.
- Answer-key file: RPSC Junior Chemist (PHED) model key issued 23-02-2026. Q33 option 1 is corroborated by the Ministry of Commerce release confirming the India–Oman CEPA signing on 18-12-2025. Final answer key reconciliation for SR-9 is still pending; keep the item NEEDS_REVIEW.
- Updated SR-9 loader coverage to require 40 unique GK candidates; updated tracker, backend coverage test, and Flutter SR-9 GK test to include Q33.

### Quality/test status at this checkpoint

- SR-10 Q64 review flag now includes the exact PERCENTAGE_SOURCE_RECHECK test marker; SR-10 Q81–Q100 Flutter test no longer refers to a nonexistent canonicalSubject getter.
- Added the previously missing Flutter coverage test for SR-10 GK Q21–Q40.
- Latest workflow runs triggered by the final SR-9 Q33/test update are 50990537779 (Python tests) and 50990537685 (Flutter mobile client), both still in progress at checkpoint time. Older failed runs belong to earlier intermediate commits and must not be used as the final result. Recheck the latest runs before claiming CI green.

**Next user-facing handoff:** GK-first import is complete; user can now provide the next batch of papers (10–15). Do not redo SR-6/SR-7/SR-8/SR-9/SR-10 GK extraction. All candidate records remain review-only; no production database, verified history or Quiz promotion occurred.
