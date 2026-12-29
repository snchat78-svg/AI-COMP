# SR-1 to SR-5 Previous Paper import audit

**Updated:** 25 December 2026  
**Repository:** snchat78-svg/AI-COMP, main  
**Lane:** Phase 6.56 manual Previous Paper content; all imported rows are review-only

## Paper/source inventory

| Source | Paper identity | Source questions | Active after official deleted question | App candidates currently added |
|---|---|---:|---:|---:|
| SR-1 | RPSC Assistant Statistical Officer (Economics & Statistics), Exam 2024; Paper 39 / SOA-25 | 100 | 99 (Q52 deleted) | **99 / 99 active** |
| SR-2 | RPSC Veterinary Officer (Animal Husbandry), Exam 2025; Paper 06 / OAV-26 | 150 | 149 active (Q25 deleted) | 149 raw OCR review records visible; options/key matching pending |
| SR-3 | RPSC Lecturer (Ayush), Shalakya Tantra, 2025 | 150 | 150 | 150 (Q1-Q40 GK + Q41-Q150 subject review) |
| SR-4 | RPSC Lecturer (Ayush), Swasthvritta, 2025 | 150 source records | 149 (Q139 deleted) | 149 (Q1-Q40 GK + Q41-Q150 subject review, less Q139) |
| SR-5 | Source PDF absent from current main source tree | — | unknown | 0 |

Source PDF files currently present for SR-1–SR-4 are in docs/sources/. No SR-5 PDF or SR-5 candidate inventory was found in the current main tree. The structured SR-1–SR-4 inventory and hashes are in GK_20_DEC_2026_SR1_TO_SR4_CANDIDATES.json.

## SR-1 completion — Q1-Q100 processed

- Added **99 active app candidates from 100 paper question numbers**. Question 52 was expressly deleted by the RPSC official final answer key dated 29-06-2026 and is not included in the active app asset.
- App asset: apps/mobile/assets/question_bank/sr1_gk_q1_100_candidates.json. All entries have unique SR-1/Q-number candidate IDs, Hindi and English question text, four Hindi and four English choices, final-key option number, Hindi answer, Hindi explanation draft, canonical subject/topic/subtopic, paper name, source PDF page and official answer-key link.
- All original PDF page images covering question content were visually checked, p.2–p.22. Page map: Q1–6 p.2; Q7–11 p.3; Q12–16 p.4; Q17–21 p.5; Q22–24 p.6; Q25–27 p.7; Q28–32 p.8; Q33–37 p.9; Q38–42 p.10; Q43–48 p.11; Q49–54 p.12; Q55–60 p.13; Q61–63 p.14; Q64–66 p.15; Q67–71 p.16; Q72–75 p.17; Q76–78 p.18; Q79–82 p.19; Q83–88 p.20; Q89–94 p.21; Q95–100 p.22.
- The fifth printed 'Question not attempted' bubble was not treated as a substantive choice. Four actual options are saved for every active candidate.
- Official final-key answer sequence is recorded per active row. Q58 remains flagged because the systematic-sampling notation in the printed question requires independent subject-matter reconciliation; the official final-key option is preserved, but its explanation is explicitly provisional.
- Loader uses expectedCount 99, maximum question number 100 and excludedQuestionNumbers {52}. The Flutter data test checks consecutive active question IDs (with Q52 omitted), official key sequence, PDF page locators, four Hindi/English options, answer/explanation presence and review-only status.
- Two supplementary offline taxonomy concepts were added: Jasnathi sect / Nathdwara painting style; other precise subtopics include middle Mahi basin, conservation reserves and Indian statistics. The complete offline catalogue has **357 concepts**.

## SR-2 — raw OCR candidates now bundled; answer/option processing remains open

- Added 149 active source-located candidate appearances from the SR-2 ledger to the mobile Previous Paper review lane. The RPSC final answer key published 05-10-2026 marks Q25 deleted; it is intentionally excluded. Official final-key PDF: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/D6EF223E-4DF8-4CF0-A1B4-B577B62ABD51.pdf.
- New asset: `apps/mobile/assets/question_bank/gk_20_dec_2026_sr2_raw_ocr_q1_150_candidates.json`; source PDF SHA-256 remains `66acc9400bc26d393f3424c335efc98747d8bc2f07d0ca119b41edd8b080d134`.
- These 149 entries are explicitly raw OCR blocks, not four-option MCQs. Option segmentation, Hindi translation, answer-option order reconciliation against the final key, explanations, original-page visual proofreading and permanent topic/subtopic mapping remain pending. The UI labels them accordingly and does not show a guessed answer option.

## SR-3 — Q41-Q150 added to the local review-only Previous Paper lane

- Existing GK Q1-Q40 candidates remain unchanged. Added the remaining 110 subject-knowledge candidates Q41-Q150 in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr3_ayush_q41_150_candidates.json`. Each has the source-paper reference/page, four Hindi/English options, and the RPSC final-key option.
- All 110 remain NEEDS_REVIEW and local-review-only. Hindi explanations, permanent canonical topic/subtopic mapping, specialist answer/explanation proofreading and original page-image proofreading remain pending. No learner verified/Quiz publication or live database write.

## SR-4 — Q41-Q150 added, with official deletion excluded

- Existing GK Q1-Q40 candidates remain unchanged. Added 109 active subject-knowledge candidates Q41-Q150 except Q139 in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr4_ayush_q41_150_candidates.json`. Each has the source-paper reference/page, four Hindi/English options, and the RPSC final-key option. Q139 is not included because the RPSC final answer key deletes it.
- All 109 remain NEEDS_REVIEW and local-review-only. Hindi explanations, permanent canonical topic/subtopic mapping, specialist answer/explanation proofreading and original page-image proofreading remain pending. No learner verified/Quiz publication or live database write.

## SR-5 — source blocked

No SR-5 PDF is present in the current main source tree. Do not infer its paper identity or make up question/answer data. Add it only after the actual source PDF is uploaded.

## App totals and quality status

- New manual series records in app: SR-1 99 + SR-2 149 raw OCR + SR-3 150 + SR-4 149 = **547 active paper appearances** (368 added in the 29 December batch). SR-5 remains blocked because its source PDF is missing.
- Aggregate offline Previous Paper review-bank expectation after the SR-2/SR-3/SR-4 import: **3,460 records**. This total includes 149 raw OCR-only SR-2 entries with no parsed options; it must not be described as 3,460 answer-complete MCQs.
- All newly imported candidates remain NEEDS_REVIEW and CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM; live_database_write=false. No VERIFIED promotion, learner Previous Exam approval, Quiz admission, live database write or schema migration occurred.
- Latest exact-main runs triggered after the SR-1 completion: backend/tests #51716841397 and Flutter client #51716841336. Both were queued at the last status check; no pass or APK success is claimed.

## Exact next work

1. SR-2: continue in question order Q1-Q150. For each active question, inspect the original page, split the four printed options, translate into Hindi, reconcile the semantic answer against the RPSC final key (not the provisional position), write a fact-specific Hindi explanation, and map to a canonical subject/topic/subtopic. Keep Q25 excluded.
2. SR-3: complete technical explanations, repair OCR Hindi, inspect the original page for each question Q41-Q150 and replace temporary group mapping with the right permanent Shalakya Tantra subtopic. The RPSC final-key option is present but still needs subject-expert review.
3. SR-4: complete the same review for Q41-Q150, explicitly excluding deleted Q139. Q104 needs a reviewed Hindi transcription of the question and its options.
4. Obtain and verify the actual SR-5 PDF before creating any candidate rows; the current repository does not contain that source.
5. Continue SR-21 Q21-Q100 sequentially after these current candidate-import fixes, following its 100-row tracker and existing model-key caveat.
6. Continue all remaining SR-1–SR-35 tracker backlogs in source order. Preserve separate paper appearances, exclude official deletions, log unreadable questions instead of guessing, and keep all rows review-only until source/answer/explanation/topic gates pass.

**Do not redo SR-1 Q1-Q100, SR-3/SR-4 Q1-Q40, SR-2 candidate insertion, or the newly inserted SR-3/SR-4 Q41+ candidate rows. The full SR-1–SR-35 content project is not complete.**


## 29 December 2026 — APK review-lane content import and one-liner fallback

- Code/data commit: [80d3c62](https://github.com/snchat78-svg/AI-COMP/commit/80d3c62b37477f40b8b4b3d579ec7faccda06e30).
- Added SR-2 active Q1-Q150 except official-deleted Q25 as 149 raw OCR review records; no options or answer option are guessed. Added SR-3 Q41-Q150 (110) and SR-4 Q41-Q150 excluding deleted Q139 (109) as bilingual 4-option, official-final-key review candidates. All remain NEEDS_REVIEW, topic mapping pending/local review grouping, explanations pending and live_database_write=false.
- Aggregate candidate loader expected count: 3,460 (previous 3,092 + 368 new review records). Regression tests assert 149/110/109 counts, source state, deleted exclusions, review-only state and no false explanation availability.
- The UI now labels SR-2 as raw OCR with option/key matching pending and states when a Hindi explanation is not yet available; it avoids presenting an unverified option as the answer.
- The local one-liner subject → topic → subtopic fallback was added in code commit [a381a4b](https://github.com/snchat78-svg/AI-COMP/commit/a381a4b5161561b3bdfa50ff8ee0c74cdc518e23): online topic endpoint failure falls back to the bundled catalogue and 3,036 local Hindi study notes. This is still offline study material, not a Previous Exam MCQ or Quiz source.
- SR-5 remains blocked: its actual PDF is absent from `docs/sources/`; do not invent a paper or question content.
