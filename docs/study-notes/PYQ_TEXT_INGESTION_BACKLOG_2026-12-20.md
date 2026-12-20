# Previous Year Questions — text-ingestion backlog

**Updated:** 2026-12-20  
**Repository:** snchat78-svg/AI-COMP  
**Branch:** main  
**Product rule:** learner-facing PYQs must be extracted, topic-mapped Hindi text records, not direct whole-paper PDF links.

## Current source inventory

| Source paper | Candidate count | Existing content | Current limitation |
|---|---:|---|---|
| RPSC Senior Teacher (Secondary Education Department) Competitive Exam 2025, Paper-I — General Knowledge, Group-D, Booklet SST-26 / Code OD | 100 | Hindi question summaries, answer option, Hindi answer/solution draft, PDF page, model-key provenance and topic/subtopic labels | Full original MCQ stems/options are in the page-wise OCR artifact, not yet fully segmented into per-question records. Canonical taxonomy IDs and independent subject review remain pending. Official model key matches 100/100 options, but it is not a final key. |
| RPSC Junior Legal Officer (JDA Department) Competitive Exam 2025, Paper-IV — General Hindi and General English, Booklet LJJ-26 / Code 42 | 150 | Hindi question summaries, answer option, Hindi answer note, PDF page, model-key provenance and topic/subtopic mapping | Full original stems/options are in the page-wise OCR artifact, not yet fully segmented into per-question records. Four proposed taxonomy concepts need review/seed. Only the RPSC model key has been located; final-key verification and independent Hindi/English review remain pending. |

The two paper ledgers currently contain **250 candidate records**, not 250 approved/verified PYQs. The current candidate text is a topic-wise summary, not a substitute for the full question and its printed options.

## Extraction evidence already available

- Senior Teacher paper: 32/32 pages rendered; Hindi/English page OCR completed by workflow run [50497649317](https://github.com/snchat78-svg/AI-COMP/actions/runs/50497649317); artifact [17312979977](https://github.com/snchat78-svg/AI-COMP/actions/runs/50497649317/artifacts/17312979977).
- JLO Paper-IV: 24/24 pages rendered; Hindi/English page OCR completed by workflow run [50491597984](https://github.com/snchat78-svg/AI-COMP/actions/runs/50491597984); artifact [17311261447](https://github.com/snchat78-svg/AI-COMP/actions/runs/50491597984/artifacts/17311261447).
- The extraction artifacts contain page images and all_pages.txt. OCR is candidate evidence only; unclear text/options must be checked against the rendered original page image.
- These workflow artifacts are temporary and currently have an expiry of 2026-12-26. The durable source PDFs and candidate ledgers remain in docs/sources/manual-paper-intake/.

## Required work sequence

1. Segment the full original Hindi question stem and every printed answer option into one record per actual question, preserving question number and source PDF page.
2. Correct OCR mistakes against the rendered source page; retain the original text and record any translation separately.
3. Join the extracted question to the existing candidate answer record by paper identity + question number; do not join by summary text alone.
4. Preserve the official model-key answer status exactly. Locate/check the final answer key when available; until then keep answer-key-only/model-key candidates out of verified history.
5. Review and approve Subject → Topic → Subtopic mapping using the master catalogue. Senior Teacher GK requires an approved General Knowledge/Educational Psychology taxonomy; JLO's proposed Hindi/English concepts require reviewed catalogue seeds.
6. Run duplicate, option-count, missing-answer, source-page and provenance validation. A PDF page citation alone is not a question record.
7. Only after independent content review and the final-key gates, import eligible rows through the existing verified-history repository/API. Do not weaken the existing /question-bank/previous-papers trust gates.
8. Add Flutter/API acceptance tests proving that text question cards appear for eligible records and that empty topic states never show whole-paper PDF links.

## Mobile correction already committed on 2026-12-20

- Removed the hard-coded RSSB CET 2024 A15/A11/A17/B23 paper-PDF and answer-key-PDF fallback cards from apps/mobile/lib/screens/question_bank_screen.dart.
- Empty Previous Exam topic state now explains that questions must be extracted, mapped and answer-checked; it does not provide a whole-paper PDF as a substitute.
- Replaced the old link-opening widget test with a text-only/no-PDF-links acceptance test in apps/mobile/test/question_bank_screen_test.dart.
- This UI correction does not claim that any of the 250 candidate rows have been imported or verified.

## Exact next checkpoint

Begin with the Senior Teacher paper pages and create full question+options text records for Q1–Q100, joined to the current 100 answer candidates. Page-level OCR is available, but every stem/option must be visually checked against the page render. Then continue with JLO Paper-IV Q1–Q150. Keep all rows in a review-only candidate lane until the key, taxonomy and independent-review gates pass.
