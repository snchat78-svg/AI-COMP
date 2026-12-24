# GK 20 Dec 2026 — SR-16 to SR-18 import audit

**State:** source extraction running; no question candidate has been imported yet.

## Source inventory

| Source ID | Repository PDF | Bytes | Git blob SHA | Extracted pages / SHA-256 |
|---|---|---:|---|---|
| SR-16 | `docs/sources/16. rpsc gk 20 Dec 26.pdf` | 11,604,816 | `3fde208265c85b1828eb2956031c8e9b3b6b0345` | Pending extraction manifest |
| SR-17 | `docs/sources/17. RPSC gk 20 Dec26.pdf` | 19,736,000 | `64d56e2a816f6d56948f81127a6f0731180a0083` | Pending extraction manifest |
| SR-18 | `docs/sources/18. rpsc gk gs 20 Dec 26 .pdf` | 24,445,491 | `125f47f33f3ab548e007304dbb276bdea466fe9d` | Pending extraction manifest |

## Extraction workflow

- Helper: `scripts/extract_gk20dec_sr16_sr18_sources.py`
- Workflow: `.github/workflows/extract-gk-20-dec-sr-16-to-18.yml`
- First run: [#51522300017](https://github.com/snchat78-svg/AI-COMP/actions/runs/51522300017), running on workflow-definition commit `57ef6386cfcaea28260fed2ab072599901303af1`.
- Corrected script header on main: `b9e40f5bf538ca6129d8d3ce4354ef1b47ce0cce`; exact corrected-script run [#51522523257](https://github.com/snchat78-svg/AI-COMP/actions/runs/51522523257) is pending behind the first extraction run.
- Expected durable output folder: `docs/sources/manual-paper-intake/raw-extraction/GK_20_DEC_2026_SR16_TO_SR18/`; page images and text artifact: `gk-20-dec-sr-16-to-18-page-extraction`.

## Import boundary

No paper identity, question count, question range, booklet code, answer-key status, question, answer or explanation is asserted until the uploaded PDF's cover and all page-wise extraction are inspected. OCR is not treated as answer proof. Keep separate paper appearances even when stems repeat. Use existing canonical concepts; do not create a taxonomy migration or write to production DB. Every AI-authored question remains `NEEDS_REVIEW`, excluded from VERIFIED history and Quiz.

## Required next steps

1. Check run #51522300017; if it completes, inspect its manifest, page index, all extracted page text and rendered-page artifact. The corrected run #51522523257 should remain a fallback if the first has a script or output issue.
2. Confirm each paper's actual exam name, booklet/paper code, language, question numbering, full page count, and whether the PDF includes GK only or additional subject sections.
3. Create a contiguous no-omission tracker for every question appearance, recording source PDF, exact PDF page, question number, transcription status, four options, answer-key reference/status, Hindi explanation status and canonical topic/subtopic.
4. Reconcile official final/model keys by exact paper/code. Mark deleted/withdrawn items explicitly and never invent an answer when key evidence is absent.
5. Build separate review-only app assets, wire them into `pubspec.yaml` and `LocalPreviousPaperCandidates`, add count/ID/question-range/answer/source/topic/navigation regression tests, and update this audit plus WORK_LOG/checkpoint with the exact commit and next stopping point.
