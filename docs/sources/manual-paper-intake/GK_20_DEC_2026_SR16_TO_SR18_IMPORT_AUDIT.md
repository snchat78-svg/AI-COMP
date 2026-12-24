# GK 20 Dec 2026 — SR-16 to SR-18 import audit

## Source identity and results

| Paper | Exam | Code / booklet | Exam date | PDF pages | Q range | Imported candidates |
|---|---|---|---|---:|---|---:|
| SR-16 | RPSC Agriculture Department Exam 2024 — General Knowledge (Paper-I) | 00 / DAG-25 | 2025-10-12 | 16 | Q1–Q40 | 40 |
| SR-17 | RPSC Senior Teacher (Secondary Education Department) Competitive Examination 2025 — General Knowledge Group-B | OB / SST-26 | 2026-07-13 | 32 | Q1–Q100 | 100 |
| SR-18 | RPSC Sub-Inspector / Platoon Commander Combined Competitive Examination 2025 — GK & GS Paper-II | 03 / IHS-26 | 2026-04-05 | 32 | Q1–Q100 | 100 |

Total: 240 paper appearances (40 + 100 + 100).

## Answer-key provenance

- SR-16: direct RPSC-hosted model answer key dated 09-12-2025.
- SR-17: Group-B model key dated 28-07-2026; reproduced copy was checked against the Hindi solved-paper answer for each question.
- SR-18: Paper-II model key dated 07-04-2026; reproduced copy was checked against the Hindi solved-paper answer for each question.
- All 240 question-level key comparisons are enforced by the builder and Flutter regression test.

## Quality boundary

All candidate rows remain NEEDS_REVIEW. Hindi explanations are original concise draft rationales, not independently approved. Stems/options, topic mapping and page locators still require human proofreading. No production DB write, VERIFIED promotion, Quiz admission or schema migration occurred.

## No-omission validation

- Each paper is checked for an exact contiguous question-number range.
- Each row carries 4 Hindi options, matched model-key option, Hindi answer/explanation draft, source PDF hash/link, page locator and canonical subject/topic/subtopic.
- Full tracker: GK_20_DEC_2026_SR16_TO_SR18_QUESTION_TRACKER.csv.

## Next work

1. Page-image proofread each paper in question-number order and correct any PDF/reference OCR discrepancy.
2. Independently review the Hindi explanations and canonical topic/subtopic assignments.
3. Keep model-key status distinct from final-key status and leave all 240 candidates outside the VERIFIED and Quiz pools until review approval.
4. Verify exact-HEAD backend and Flutter tests, including APK build/artifact if repository signing configuration allows it.
