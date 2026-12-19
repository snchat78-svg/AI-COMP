# RPSC Senior Teacher 2025 GK Group-D — Paper intake & topicwise solution audit

**Work date:** 2026-12-19  
**Repo/branch:** snchat78-svg/AI-COMP / main  
**Intake:** MANUAL-RPSC-ST25-GK-GD-20261219

## 1. Paper identity

- Conducting body: Rajasthan Public Service Commission (RPSC).
- Exam: Senior Teacher (Secondary Education Department) Competitive Examination 2025.
- Paper: Paper-I — General Knowledge, Group-D.
- Exam date printed/confirmed across matching paper records: 16 July 2026.
- Cover identifiers visually checked against PDF page 1 image: Paper Code OD; booklet SST-26; barcode 2071393; exam title/year 2025; exam date 16 July 2026; 100 questions; 200 marks; duration 2 hours + 10 minutes extra.
- The OMR has options 1–4 for answer choices and option 5 explicitly means “Question not attempted”; answer option numbers in the candidate ledger refer only to keyed choices 1–4. Numeric option labels are retained (not A–D).
- PDF: 32 pages; 100 MCQs; maximum marks 200. Questions are on PDF pages 2–31; page 32 is rough-work space.
- GitHub source: `docs/sources/rpse gk .pdf`.
- SHA-256: `b4b120957e68d9b844fccc555e1859a6fc783598ba1bff9be21384ff5fe52a0f`.

## 2. Extraction and visual review

- Added workflow: `.github/workflows/extract-rpse-gk-manual-paper.yml`.
- Workflow run [50497649317](https://github.com/snchat78-svg/AI-COMP/actions/runs/50497649317) completed **SUCCESS**.
- 32/32 page images rendered; pagewise Tesseract Hindi+English OCR/text generated.
- Evidence artifact [17312979977](https://github.com/snchat78-svg/AI-COMP/actions/runs/50497649317/artifacts/17312979977) contains extracted text, manifest and 32 rendered page images; expires 26 Dec 2026.
- The paper cover and all page contact sheets were inspected. Page-level JPEGs were checked for OCR ambiguities, including question/options on representative pages.
- Extracted manifest confirms 32 pages and SHA-256 above.

## 3. Key provenance and unresolved differences

- Matching answer-key reproduction: [RISE Civil Services — RPSC Senior Teacher Group-D](https://risecivils.com/pyq/2nd-grade/2025/groupd-gk/en/). It identifies 100 questions and says answers are from RPSC's answer key. The visible page exposes a Q1–Q100 key sequence.
- Comparison source: [GK Group-D answer-key PDF reproduction](https://rojgarresultpress.com/wp-content/uploads/2026/07/RPSC-2nd-Grade-Teacher-Answer-Key-2026-GK-GROUP-D-1-Press.pdf). This is a secondary reproduction, not an RPSC-hosted URL.
- Search did not identify a direct RPSC-hosted 2025 Group-D Model Answer Key PDF URL in this pass. Consequently records use `RPSC_KEY_REPRODUCTION_NOT_PRIMARY_PDF`, not OFFICIAL_FINAL_KEY_VERIFIED.
- The answer-key reproductions disagree on Q19, Q37, Q38, Q63 and Q65. The candidate ledger preserves the RISE-reproduced answer option and stores the competing option from the second reproduction; these five entries are `CONFLICTING_REPRODUCTIONS_REVIEW_REQUIRED`.
- Additional solution-page disagreements:
  - Q2: one explanation site identifies Bhil, while matching RPSC-key reproductions identify Kalbelia.
  - Q14: one explainer says 1 July 1953, while the reproduced key points to option 3 (1 January 1954).
  - Q83: one solution page gives Groundnut/Guar, while two key reproductions give the option containing Soybean/Gram/Total Pulses.
- The paper's fifth OMR bubble is “Question not attempted”; it is not a fifth answer-key choice. Candidate answer labels therefore retain the numeric choices 1–4.
- These conflicts are not silently resolved. They remain review flags.

## 4. Files created/updated for this increment

1. `docs/sources/manual-paper-intake/RPSC_SENIOR_TEACHER_2025_GK_GROUP_D_TOPICWISE_CANDIDATES.json`
   - 100 unique records; Hindi summaries, subject/topic/subtopic, answer option, short solution, exact PDF page, source links and status.
   - Every record is a Previous Year Paper candidate, separate from One-Liner Q&A.
2. `docs/study-notes/hindi/RPSC_SENIOR_TEACHER_2025_GK_GROUP_D_TOPICWISE_QA.md`
   - 100 Hindi question summaries and solutions grouped by subject/topic/subtopic.
3. `docs/study-notes/RPSC_SENIOR_TEACHER_2025_GK_GROUP_D_INGESTION_AUDIT_2026-12-19.md`
   - Source identity, extraction evidence, answer-key provenance, disputes and next gates.
4. `tests/test_rpsc_senior_teacher_gk_group_d_candidates.py`
   - Counts, IDs, page provenance, Hindi fields, statuses and disputed-key cases.
5. `docs/sources/manual-paper-intake/MANIFEST.csv`
   - New manual source entry.
6. `docs/study-notes/README.md`, `docs/PHASE_REGISTRY.md`, `docs/PROJECT_CONTINUITY_CHECKPOINT.md`
   - Documentation/continuity handoff.

## 5. Trust and taxonomy handling

- Each question has a Hindi subject/topic/subtopic path.
- No new global core concept IDs were invented. Canonical catalogue IDs remain unassigned for this paper overlay until the wider General Knowledge/Educational Psychology taxonomy is reviewed.
- All 100 records are `NEEDS_REVIEW`; solution text is `AI_SOLUTION_DRAFT_NEEDS_SUBJECT_REVIEW`.
- No live DB write, schema migration, VERIFIED promotion, answer-key finality claim, quiz eligibility or learner-facing Previous Exam import was performed.
- The Old Papers content is staged separately from the One-Liner Q&A lane.

## 6. Regression and next phase

- New regression test ensures 100 unique question numbers, correct page locators, complete Hindi solution fields, candidate-only status and explicit dispute flags.
- Next gated tasks:
  1. Find and link the primary RPSC-hosted Model/Final Answer Key for Group-D.
  2. Resolve Q19, Q37, Q38, Q63 and Q65 against that document; also inspect Q2/Q14/Q83 explanatory discrepancies.
  3. Subject reviewer checks of historical, polity, economics, geography, current-affairs and educational-psychology explanations.
  4. Review paper-specific taxonomy mapping and assign only existing or approved concept IDs.
  5. Only then use the Previous Exam import/verification pipeline.
