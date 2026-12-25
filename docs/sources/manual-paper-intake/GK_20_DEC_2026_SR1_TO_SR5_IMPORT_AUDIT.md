# SR-1 to SR-5 Previous Paper import audit

**Updated:** 2026-12-25  
**Repository:** snchat78-svg/AI-COMP, main  
**Lane:** Phase 6.56 manual Previous Paper content, review-only

## Source inventory

The main-branch source inventory has PDFs for SR-1 through SR-4:

| Source | Paper | PDF pages | Structured source records | Current app import |
|---|---|---:|---:|---:|
| SR-1 | RPSC Assistant Statistical Officer (Economics and Statistics Department) Examination 2024 | 24 | 100 | 0 |
| SR-2 | RPSC Veterinary Officer (Animal Husbandry Department) Examination 2025 | 24 | 150 | 0 |
| SR-3 | RPSC Lecturer (Ayush Department) CBRT Examination 2025 — Lecturer Shalakya Tantra | 53 | 150 | 40 (Q1-Q40 GK) |
| SR-4 | RPSC Lecturer (Ayush Department) CBRT Examination 2025 — Lecturer Swasthvritta | 55 | 150 source records | 40 (Q1-Q40 GK) |
| SR-5 | No source PDF in current docs/sources tree | — | 0 | 0 |

Source record counts and source hashes are in GK_20_DEC_2026_SR1_TO_SR4_CANDIDATES.json. The inventory marks SR-5 as missing. Source PDFs for SR-1–SR-4 are present in docs/sources/. There is no file named for SR-5 in the current main tree.

## Work completed in this batch

- Added 40 SR-3 GK candidates and 40 SR-4 GK candidates, for **80 distinct paper appearances**.
- Each paper keeps its own candidate IDs (GK20DEC26-SR-3-Q001..Q040 and GK20DEC26-SR-4-Q001..Q040), source PDF URL/page locator, exam/paper name, and answer-key provenance. Identical common GK questions are intentionally not deduplicated across papers.
- Reused the curated common GK Hindi stem/options, answer, Hindi explanation draft and canonical mapping already in the mobile asset for SR-11, after checking all 40 answer-option numbers per SR against the SR-3/SR-4 structured intake rows. SR-3 source status is RPSC_FINAL_ANSWER_KEY; SR-4 is RPSC_FINAL_ANSWER_KEY_WITH_Q139_DELETED.
- Added the two JSON assets to Flutter pubspec.yaml, loaded them through LocalPreviousPaperCandidates, and added loader tests. App aggregate candidate count is expected to be **2,130**.

## Remaining work and source-quality gates

### SR-1 — 100 records

All rows are OCR candidates. Four options are not segmented into options_hi/English options; page-by-page visual segmentation and corrected Hindi transcription are required. The structured source says the answer source is model-key-only and the final key has not been located. Hindi explanations and canonical topic mappings are pending.

### SR-2 — 150 records

All rows preserve OCR blocks but do not yet have four parsed options. The final key exists, but the source intake says the model-key option sequence has not been reconciled to the final-key option order. Do not use the provisional answer as final. Hindi explanations, page-image review and canonical topic mappings are pending.

### SR-3 — Q41-Q150 (110 records)

Questions/options and RPSC final-key answer positions are in the structured source. Hindi explanations and canonical topic/subtopic review are pending. Start with Q41-Q50, validate each technical Shalakya Tantra answer/explanation against authoritative subject references, and preserve original source page references. Q1-Q40 are already in the app and must not be repeated.

### SR-4 — Q41-Q150 (110 source records)

Questions/options and final-key metadata are in the structured source. Hindi explanations and canonical topic/subtopic review are pending. Q139 is marked deleted in the final key and must remain excluded from the active app question bank; import the remaining active questions only. Q1-Q40 are already in the app and must not be repeated.

### SR-5 — source blocked

No SR-5 PDF or source candidate file exists in the current main-branch source tree. Do not infer or generate SR-5 questions. Resume only after the actual SR-5 paper PDF is added.

## Safety/quality state

All 80 imported records remain NEEDS_REVIEW and CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM; all have live_database_write=false. Source-image proofread and independent fact/explanation review remain pending. They are not marked VERIFIED, not promoted to the final learner Previous Exam bank and not admitted to Quiz.

## Exact next step

1. Start SR-1 Q1-Q10 from the existing PDF; visually segment each complete question and four options, check against RPSC model key, add Hindi answer/explanation and canonical mapping.
2. Continue SR-1 in question-number order with no gaps.
3. Process SR-2 only after final-key option-order reconciliation.
4. Complete SR-3 Q41-Q150, then SR-4 Q41-Q150 excluding deleted Q139.
5. Add SR-5 only after its source file is present.

**Do not redo SR-3/SR-4 Q1-Q40. Do not claim all SR-1–SR-5 papers complete.**
