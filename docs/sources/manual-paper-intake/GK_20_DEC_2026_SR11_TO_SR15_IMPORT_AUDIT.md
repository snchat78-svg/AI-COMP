# GK SR-11 to SR-15 import audit — 23 December 2026

## Scope and result

This import covers the **General Knowledge / General Studies section** of the five source PDFs, not the specialist subject sections that follow the GK section in the three Lecturer (Ayush) papers.

| Source | Paper / section | GK questions represented | Import result |
|---|---|---:|---|
| SR-11 | RPSC Lecturer (Ayush) — Samhita Maulik Siddhant | 40 (Q1–Q40) | 40 review candidates |
| SR-12 | RPSC Lecturer (Ayush) — Panchkarma | 40 (Q1–Q40) | 40 review candidates |
| SR-13 | RPSC Assistant Engineer — GK & GS | 98 valid questions | 98 review candidates; final-key-deleted Q31 and Q88 excluded |
| SR-14 | RPSC Senior Teacher — GK Group-C | 100 (Q1–Q100) | 100 review candidates |
| SR-15 | RPSC Lecturer (Ayush) — Kaumarbhritya | 40 (Q1–Q40) | 40 review candidates |
| **Total** | **Five source papers** | **318 exam appearances** | **318 app review candidates** |

There are **238 distinct Hindi question stems** across those 318 exam appearances. The 80 extra appearances are not 80 new unique questions: SR-11, SR-12 and SR-15 share the same Q1–Q40 GK set, with a separate paper identity, answer-key reference and physical PDF page locator retained for each exam. The CSV tracker has 320 rows because it also records SR-13 Q31 and Q88 as deleted by the official final key; those two rows are **not imported questions**.

## Source extraction and provenance

The five source PDFs are retained in `docs/sources/`. Full page-wise extracted text and rendered-page inventory are committed under:

`docs/sources/manual-paper-intake/raw-extraction/GK_20_DEC_2026_SR11_TO_SR15/`

Each imported candidate records its source PDF path, SHA-256, question number, page locator, paper/exam identity, answer-key status, Hindi stem, four Hindi options, answer and Hindi explanation. The loader validates candidate IDs, question-number coverage, option count, source-page metadata, answer-key status and the review-only safeguards.

Source SHA-256 values:

| Source | SHA-256 |
|---|---|
| SR-11 | `bb0873fd90444b6a9362225ef67f9a7c88e0d38391f96004a86f921311a0a62d` |
| SR-12 | `5e27501cb8cc6ac12b1260259ce327b48d732b06b4009902563aab8ba2448b6c` |
| SR-13 | `57083c9373791f088418612ea52a72914a449f6d41b4779732d327d2f0097fb4` |
| SR-14 | `0408a16799f6a95a5f396ad2a4f0ceae3154ce4d02ce8c63dd0dae4c0287304b` |
| SR-15 | `0e6be0a2b0be77081a1578d488f407e38b42872fcb134c8bfb91adc678cc0c54` |

## Answer-key handling

- **SR-11 / SR-12 / SR-15:** the respective RPSC Lecturer final-key PDFs dated 28-10-2026 are linked on each candidate. The common Q1–Q40 stems/options were re-compared against each paper's own page-wise extraction. The RPSC Lecturer (Ayush) final-key publication confirms that Questions 1–40 carry the same answers across all eight subject papers. In the app, the current status deliberately remains `RPSC_FINAL_KEY_AVAILABLE_RECONCILIATION_PENDING_2026-10-28` until each paper's option mapping is independently reconciled; do not mark the question-level mapping verified merely because a final-key PDF exists. These candidates remain `NEEDS_REVIEW` until transcription/topic review is approved.
  - [SR-11 final key](https://rpsc.rajasthan.gov.in/Static/AnswerKeys/92ADD780-8613-464A-9F34-2FB53FA174A6.pdf)
  - [SR-12 final key](https://rpsc.rajasthan.gov.in/Static/AnswerKeys/27EB8308-310B-4203-8834-89CF78A20AE7.pdf)
  - [SR-15 final key](https://rpsc.rajasthan.gov.in/Static/AnswerKeys/D7728C7E-ECC8-4352-908A-6A908BC563E3.pdf)
- **SR-13:** candidates are linked to the RPSC official final key dated 03-12-2025. Q31 and Q88 are excluded because the final key deletes them. The earlier Q19/Q41 explanation conflicts have now been resolved against the Government of Rajasthan Economic Review 2024-25: Table 6.1 ranks Sikar first for 2024 domestic tourist visits, and the review explicitly identifies JICA as the funding agency for RWSLIP. Hindi explanations and government-source links were updated in the app candidates; transcription/topic review remains pending.
  - [SR-13 RPSC final key](https://rpsc.rajasthan.gov.in/Static/AnswerKeys/9A96BA68-3F69-4A14-A98A-987E06BC2AC7.pdf)
- **SR-14:** the linked source is the RPSC Model Answer Key dated 30-07-2026, **not a final key**. The earlier Q90 explanation conflict is now resolved against Rajasthan Tourism's official Dungarpur page, which states that the Baneshwar fair is held on Magh Purnima; thus option 3 (Magh Amavasya) is the incorrectly matched pair, consistent with the RPSC model key. The Hindi explanation and government-source link were updated; independent transcription/topic review remains pending.
  - [SR-14 model-key copy](https://www.careerpower.in/blog/wp-content/uploads/2026/07/30165246/RPSC-Group-C.pdf)

## App integration and review status

Candidate assets:
- `apps/mobile/assets/question_bank/gk_20_dec_2026_sr11_q1_40_candidates.json`
- `apps/mobile/assets/question_bank/gk_20_dec_2026_sr12_q1_40_candidates.json`
- `apps/mobile/assets/question_bank/gk_20_dec_2026_sr13_q1_100_candidates.json`
- `apps/mobile/assets/question_bank/gk_20_dec_2026_sr14_q1_100_candidates.json`
- `apps/mobile/assets/question_bank/gk_20_dec_2026_sr15_q1_40_candidates.json`

The app loader, `pubspec.yaml`, question-bank UI and tests include these assets. The master catalogue adds India General Studies and Educational Psychology categories and keeps the five-subject Rajasthan offline study-space unchanged. Candidate rows are accessible through the Previous Exam local review lane and are topic/concept mapped.

**All 318 entries remain `NEEDS_REVIEW` and `CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM`; `live_database_write=false`.** This is intentional: adding candidate records to the app's review lane is not the same as reviewer approval or promotion into the verified learner question bank. Do not count these as approved quiz questions.

Quality checks on the final five candidate assets:
- 318 records; 4 non-empty Hindi options per record.
- Hindi question, answer and explanation present on every record.
- Every `concept_id` exists in the master catalogue (311 total topic concepts).
- 238 distinct normalized Hindi question stems; 80 repeat appearances explained by the common SR-11/SR-12/SR-15 GK set.
- SR-13 Q31/Q88 are not imported.
- The three earlier answer/explanation conflict flags (SR-13 Q19/Q41 and SR-14 Q90) were cleared only after cross-checking the Rajasthan Government Economic Review 2024-25 and Rajasthan Tourism official pages. Their `answer_review_status` now records the government-source match, while the overall candidate `review_status` remains `NEEDS_REVIEW` for independent transcription/topic review.

## Out of scope / next work

SR-11, SR-12 and SR-15 each continue with 110 specialist Ayurveda subject questions after the 40-question GK section. Those 330 subject-specific questions are **not part of this GK import** and have not been entered in this GK batch. Import them only as separate subject-wise Previous Paper candidates if that wider scope is requested and the relevant Ayurveda topic catalogue is prepared.

Next for this GK batch: visually proofread every page/question and complete independent answer/topic review. The earlier SR-13 Q19/Q41 and SR-14 Q90 explanation conflicts were reconciled against Rajasthan Government Economic Review and Rajasthan Tourism sources on 23-12-2026, but reviewer approval is still pending. Only after all trust gates pass may candidates be considered for verified Previous Exam/learner bank. No production database write, schema migration or reviewer approval was performed in this batch.

## 2026-12-23 — canonical topic/subtopic alignment audit

All 318 active candidate appearances were checked against the 311-concept offline catalogue and the per-question tracker. The first pass found semantic miscategorizations and stale display labels; the app JSON and tracker were corrected using existing concepts only. No taxonomy or database migration was created.

- Corrected 26 appearances to a more appropriate existing concept/subject/topic/subtopic and normalized 3 further subtopic labels to the exact catalogue spelling.
- Main corrections include SR-13 Q14 (cement industry), Q16 (Constitution), Q36/Q44/Q62/Q65 (industrial policy), Q42/Q49 (export commodities), Q46 (pH/physical-chemical science), Q57 (Parkinson's/biology and health), Q66 (GSDP/public finance), Q70 (State Finance Commission), Q78 (land classification/revenue), Q82 (historians and historical texts).
- SR-14 corrections include Q4 (Women & Child Commission), Q9 (High Court), Q10 (citizen services), Q11 (manuscript/history institutions), Q14 (urban development/housing), Q15 (Chief Minister's awards), Q68/Q74 (animal husbandry), Q76 (natural vegetation), Q78 (early Muslim invasions/resistance), and Q80 (Marwar succession).
- SR-14 Q80 has Marwar as its primary concept and a Mewar related-concept reference. The same paper appearance remains one candidate ID; concept-based Previous Exam lookup can retrieve it from both related topics.
- Final structural comparison: **318 unique IDs; 0 missing catalogue concepts; 0 candidate subject/topic/subtopic mismatches against the offline catalogue; 0 tracker mapping mismatches; 104 canonical concepts represented across 7 subject labels.**

This audit confirms taxonomy consistency only. It is not an independent content fact-check or reviewer approval. All records stay `NEEDS_REVIEW`, candidate-only, and `live_database_write=false`.

## Detailed tracker

See [GK_20_DEC_2026_SR11_TO_SR15_QUESTION_TRACKER.csv](GK_20_DEC_2026_SR11_TO_SR15_QUESTION_TRACKER.csv) for every exam appearance, source page, concept mapping, answer-key state and review flag.
