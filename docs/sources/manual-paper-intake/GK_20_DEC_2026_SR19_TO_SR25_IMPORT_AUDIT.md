# GK 20 Dec 2026 — SR-19 to SR-25 import audit

## Extraction result

The page-wise extraction workflow [#51577217771](https://github.com/snchat78-svg/AI-COMP/actions/runs/51577217771) completed successfully. It rendered all pages, selected embedded text or Hindi-English Tesseract OCR page by page, uploaded the page-image artifact, and persisted the OCR text and manifest on `main`.

- Rendered pages: **216** (32 + 32 + 24 + 24 + 40 + 32 + 32).
- Source artifact: [gk-20-dec-sr-19-to-25-page-extraction, artifact #17765181559](https://github.com/snchat78-svg/AI-COMP/actions/runs/51577217771).
- Persistent OCR: `docs/sources/manual-paper-intake/raw-extraction/GK_20_DEC_2026_SR19_TO_SR25/`.
- Manifest SHA-256 values are listed below. OCR is a transcription candidate; it is not independent page-image proof or fact approval.

## Paper inventory

| ID | Cover identity / subject | Booklet / paper code | Pages | Expected questions | Source file | Source SHA-256 |
|---|---|---:|---:|---:|---|---|
| SR-19 | School Lecturer & Coach (Secondary Education Department) Group Exam 2024 — Paper-I GK; cover records exam date 03-07-2025 | CSL-25 / OC | 32 | 100 | `docs/sources/19. Gk .pdf` | `58d24cec2c3e8242b336ba11f4c923d5d7dc0660507952afd5c9a59e24c7dbbd` |
| SR-20 | Public Relations Officer (Information & Public Relations Department) Competitive Exam 2024 — GK & Concerned Subject; exam 17-05-2025 | IRP-25 / 77 | 32 | 150 | `docs/sources/20. gk.pdf` | `bc941b60346415d19a1f740e19e58bc984a871f355a1e3c7e79a487570f6c47d` |
| SR-21 | PTI & Librarian (Sanskrit College Education Department) Exam 2024 — Paper-III, General Studies of Rajasthan; original cover reads 03-05-2025 | SPL-25 / 40 | 24 | 100 | `docs/sources/21. gk.pdf` | `b7f797e21475e325b6ff3a9207e21074d39546ea694057e2fd162c87d95388fe` |
| SR-22 | Librarian Grade-II (School Education) Competitive Exam 2024 — Paper-I GK; exam 16-02-2025 | GSL-25 / 25 | 24 | 100 | `docs/sources/22. gk.pdf` | `ce854488d157d848dafa844b428ed08e21fd241f190a5f7d77fd25d956dd8c40` |
| SR-23 | Rajasthan State & Subordinate Services Combined (Pre.) Competitive Exam 2024 — GK & GS; exam 02-02-2025 | ASR-24 / 00 | 40 | 150 | `docs/sources/23. gk.pdf` | `bc8b5030962d6c8b37a66dd88949005572133fb5e6061c4a7c05528a009aebf9` |
| SR-24 | Assistant Professor (College Education Department) Exam 2024 — Paper-II History-II; cover records 12-09-2024 | PAS-24 / 16 | 32 | 150 | `docs/sources/24. gk.pdf` | `3fe0b76ea11a26f521947dabd81204de50a1d24cbac6e948a1f5e250bc6989f0` |
| SR-25 | Assistant Professor (College Education Department) Exam 2024 — Paper-I History-I; cover records 12-09-2024 | PAS-24 / 15 | 32 | 150 | `docs/sources/25. gk.pdf` | `33b315d6b05606102fc30c83ad723f8d80b0e9d330d4d36a8c96c58e25e5cdfb` |

**Inventory total: 900 paper appearances** (100 + 150 + 100 + 100 + 150 + 150 + 150). The 900 count is the printed booklet count from the seven cover pages, not an estimate from OCR.

## Answer / explanation sources identified

- SR-19: TopKaro page for School Lecturer Paper-I 2024 Group-C reports all 100 questions, explanations and RPSC final key dated 27-02-2026: https://topkaro.com/rpsc/school-lecturer/previous-year-papers/2024-group-c
- SR-20: PYQ Saarthi PRO 2024 page reports 150 questions and explanations; exam date 17-05-2025. The RPSC official model answer key is dated 26-05-2025: https://pyqsaarthi.com/paper/rpsc-public-relation-officer-g-k-and-concerned-subject-2024/ ; official key: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/3E912BB9-735C-4B1F-B58C-92E8F2C829C8.pdf
- SR-21: Original rendered cover identifies **PTI & Librarian (Sanskrit College Education Department) Exam 2024**, Paper-III, General Studies of Rajasthan, Paper Code 40 / Booklet SPL-25, handwritten exam date **03-05-2025**. The prior OCR-based reading “Secondary Education / 03-10-2025” was incorrect. This matches the RISE 100-question paper and RPSC official model answer key issued 15-05-2025: https://rpsc.rajasthan.gov.in/Static/answerkeys/2EDF7267-B6C7-4340-8797-0BA184FCFA1E.pdf ; RISE Hindi question/answer/explanation reference: https://risecivils.com/pyq/librarian-pti/2024/gs-rajasthan/ . Use model-key options as provisional; final-key reconciliation is still pending.
- SR-22: PYQ Saarthi has all 100 questions/explanations; RPSC final answer key published 11-08-2025: https://pyqsaarthi.com/paper/rpsc-librarian-grade-ii-g-k-paper-i-2024/ ; official final key: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/85D50212-3DCD-4CB5-B3C4-AD49E0FFA34E.pdf
- SR-23: GovtExamKit provides a retyped 150-question paper and official-answer-key references: https://govtexamkit.com/exams/rj-ras/papers/rpsc-ras-2024-pre/ ; paper PDF: https://rajras.in/wp-content/uploads/2025/10/RAS-Pre-Paper-2024.pdf
- SR-24: YourMockTest page matches uploaded Paper-II History-II Q1 and provides bilingual questions, answers and explanations for 150 questions: https://www.yourmocktest.com/pyq/uppsc-assistant-professor/rpsc-assistant-professor-12th-sept-2024-history-paper-2-previous-year-paper
- SR-25: YourMockTest page matches uploaded Paper-I History-I Q1 and provides bilingual questions, answers and explanations for 150 questions: https://www.yourmocktest.com/pyq/uppsc-assistant-professor/rpsc-assistant-professor-12th-sept-2024-history-paper-1-previous-year-paper

## Import rules and quality gates

1. Create 900 unique IDs using `GK20DEC26-SR-19-Q001` … `GK20DEC26-SR-25-Q150` as appropriate. Never deduplicate across papers: repeated stems retain separate paper references and source page locators.
2. Preserve all actual four answer choices in Hindi; preserve source English stem/options when present. Never treat the fifth “Question not attempted” bubble as a content answer choice.
3. Map each question to the appropriate Hindi subject → topic → subtopic. Expected domains include Rajasthan history/geography/polity/economy/culture; Indian history/polity/geography/economy/environment/science; Mathematics/reasoning; Hindi; English; and specialist subjects including Public Relations/Journalism and History.
4. Store Hindi answer and an explanation that actually explains the relevant fact, rule, formula, event, author, text or concept. Do not populate a batch with empty or generic filler explanations.
5. Keep model/final key provenance explicit. Deleted/withdrawn/ambiguous key entries must remain flagged and must not be guessed.
6. Each candidate remains `NEEDS_REVIEW` and outside verified history/Quiz until transcription, answer and taxonomy review is complete. No live database write or taxonomy migration is authorized by this import.
7. Before considering a paper complete, verify question-number continuity against its cover count, compare OCR stems/options with rendered source pages, validate source refs/page locators, and test that the local Previous Exam topic/subtopic route displays each record.

## Exact current stopping point

- Extraction is complete and all 900 cover-listed appearances are inventoried.
- No SR-19…SR-25 candidate assets or app loader entries have been created yet.
- **Next implementation:** begin with SR-19 Q1–Q100, using TopKaro + RPSC final key; then proceed SR-20 Q1–Q150, SR-21 Q1–Q100, SR-22 Q1–Q100, SR-23 Q1–Q150, SR-24 Q1–Q150 and SR-25 Q1–Q150. Persist each completed verified batch, not all at the end.


## SR-19 to SR-25 Import Batch A — 2026-12-24

- Added **795 source-attributed Hindi review candidates** to the local app assets: SR-19 100; SR-20 148; SR-22 98; SR-23 149; SR-24 150; SR-25 150. Five questions are absent from the answerable app assets because the answer-source pages identify them as deleted by RPSC: SR-20 Q68/Q149, SR-22 Q6/Q28, SR-23 Q116. They remain in the 900-row tracker with explicit `EXCLUDED_BY_OFFICIAL_FINAL_KEY` status and are not assigned invented options/answers.
- SR-21 Q1-Q100 are the Sanskrit College Education Paper-III sitting (03-05-2025); the earlier Secondary Education mismatch was an OCR cover-reading error. SR-21 Q1-Q10 are now app review-only candidates. Q11-Q100 have the correct official model-key option numbers in the tracker and await sequential page-image proofreading and Hindi explanation import.
- Every imported record has its own SR-specific candidate ID, four Hindi options, Hindi answer, translated/original Hindi explanation, exact source-paper question number, PDF page match, paper reference and canonical topic/subtopic. Repeated questions are intentionally retained across separate paper IDs.
- All 795 records remain `NEEDS_REVIEW`, candidate-only, live_database_write=false; no verified-history, Quiz or production DB write. Source-page transcription and answer-key reconciliation still require independent review.
- Aggregate offline candidates expected: **2030**. English-original records expected: **733** (previous 333 + SR-19 100 + SR-24/25 300).

**NEXT:** investigate the correct SR-21 answer key/source; image-proof question/options for the 795 imported records; reconcile SR-20/22 model/final key and SR-24/25 secondary answers; improve any taxonomy fallback flags; then continue with SR-21 only when answers are supported.



## SR-21 identity correction and Batch B — 2026-12-24

- Re-inspected the original rendered SR-21 cover (artifact #17765181559, PDF p.1). The handwritten text reads **“PTI & Librarian (Sans. Edu. Deptt)”** and **03/05/2025**; this is the Sanskrit College Education Department sitting, not Secondary Education / 03-10-2025. Printed identifiers are Paper Code **40**, Booklet **SPL-25**, Paper-III, General Studies of Rajasthan, 100 questions, 24 pages.
- Matched original scan Q1-Q10 (PDF pp.2-3) against the bilingual RISE question/answer/explanation reference. All ten Hindi stems and four content options visually match the source. The fifth “अनुत्तरित प्रश्न” response bubble is not an MCQ option.
- Verified provisional answer positions against the RPSC official model key issued 15-05-2025 for this exact sitting: **1, 4, 3, 3, 3, 4, 4, 1, 2, 2**. Model-key status is retained; final-key reconciliation and independent review remain pending.
- Added **10** app candidates SR-21 Q1-Q10, with source-page locators, Hindi question/four options/answer/explanation and original English stem/options. Added offline-only subtopic “राजस्थानी लिपि एवं लेखन परंपरा” for Q4. The new asset is loaded through the existing Previous Exam subject → topic → subtopic route.
- Updated the 900-row tracker to the correct paper identity, date and model-key source for all SR-21 rows. Q1-Q10 are marked imported; Q11-Q100 remain pending sequential image proof and content import.
- Current SR-19..SR-25 local candidate assets: **805** (previous 795 + 10). Aggregate offline Previous Paper candidates: **2040** (previous 2030 + 10). English-original candidates: **743** (previous 733 + 10). All remain `NEEDS_REVIEW`, candidate-only, `live_database_write=false`; no final-key/VERIFIED/Quiz promotion or production database write.
- Visual QA record: `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR19_TO_SR25_VISUAL_QA_LOG.md`.

**Exact next action:** process **SR-21 Q11-Q20** from original page renders in order. Verify Hindi stem/four content options/page locators, use the official model key (final-key reconciliation pending), add Hindi explanation from the RISE reference with independent review pending, and synchronize tracker/assets/tests. Do not redo Q1-Q10 or restore the incorrect Secondary Education / 03-10-2025 identity.


## SR-21 Batch C — Q11-Q20 imported — 2026-12-24

- Added 10 additional Hindi Previous Paper candidates, SR-21 Q11-Q20. Original source pages: Q11 PDF p.3; Q12-Q18 PDF p.4; Q19-Q20 PDF p.5. All stems, four substantive MCQ options and page locators were compared with rendered source images. The fifth “Question not attempted” response bubble remains excluded.
- RPSC official model-key positions for Q11-Q20: **3, 2, 4, 1, 3, 1, 3, 4, 2, 1**. Final-key reconciliation and independent review remain pending.
- Added Hindi answer and explanatory draft for each question, with supporting reference checks: Rajasthan literature/Raas; Ranakpur temple; Bikaner painting school; Rajasthan Kesari/Wardha; Charchari; Bulak; tourism industry status; Ghudla; Rao Chandrasen; and Rajasthan rulers in 1857.
- Added two exact offline-only taxonomy subtopics: **बीकानेर चित्रशैली** and **घुड़ला त्योहार**. Other questions map to existing canonical concepts, including temple architecture, PR/journalism, folk songs, traditional ornaments, tourism economy, Rathore dynasty and 1857 rebellion.
- Candidate asset consolidated as gk_20_dec_2026_sr21_q1_20_candidates.json, loader and pubspec updated, old Q1-Q10 filename removed. Regression test now validates all 20 key positions, four options, page locators, concept namespace, review status and non-Quiz/non-DB lane. Topic navigation widget samples cover the new mapped subject/subtopics.
- Updated all 20 SR-21 tracker rows: correct Sanskrit College identity/date, official model-key options, original PDF page numbers and topic/subtopic mappings. The total tracker remains **900** source-paper appearances.
- Current SR-19..SR-25 review candidates in app assets: **815** (SR-19 100, SR-20 148, SR-21 20, SR-22 98, SR-23 149, SR-24 150, SR-25 150). Five deleted questions remain excluded. Aggregate offline Previous Paper candidate count: **2050**; English-original candidates: **753**.
- All SR-21 Q1-Q20 remain NEEDS_REVIEW, candidate-only, live_database_write=false. No final-key/VERIFIED promotion, Previous Exam approval, Quiz admission, production DB write or migration was performed.
- Supporting references used for the explanation drafts include: Rajasthan Tourism Ranakpur Temple page; Rajasthan Board Class X History & Culture; VMOU Rajasthan history / journalism material; RajRAS/Rajasthan Gyan subject notes; Rajasthan Tourism Policy 2020; IGNOU Ek Bharat Shreshtha Bharat Rajasthan section; and RISE Civil Services exact-paper key. The RPSC official model key remains the answer-option source.

**Exact next action:** process **SR-21 Q21-Q30** sequentially from source PDF p.5 onward. Visually verify stems/four options/page locators, cross-check official model-key options, research answer/explanation facts, add canonical subject/topic/subtopic mappings, then synchronize asset, loader, tracker, tests and QA log. Do not redo Q1-Q20 or promote candidates.


## SR-21 Batch D — Q21–Q30 reviewed; six candidates added — 2026-12-29

- Added six readable review candidates Q22, Q23, Q25, Q27, Q29 and Q30 in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr21_q21_30_candidates.json`. Each has Hindi/English stem/options, source page, canonical concept, RPSC official model-key option and a Hindi explanation draft. All remain NEEDS_REVIEW and candidate-only.
- Q21 (PDF p.5) is **held**, not answered: the RPSC model-key option names Pur-Banera as the “not an iron-ore mining area”, but the Rajasthan Department of Mines & Geology lists Pur-Banera among iron-ore deposits. Resolve the source/key conflict before any answer is shown.
- Q24 (p.6), Q26 (p.6) and Q28 (p.7) are explicitly skipped because OCR corrupted/incompletely extracted the mountain-peak match, industry-location options and irrigation-project matching/options. Do not reconstruct missing text.
- The tracker now contains page, source, candidate/status, hold and skip details for every Q21–Q30 number. SR-21 has **26 app review candidates** (Q1–Q20 plus six Q21–Q30 entries); Q31–Q100 remain pending.
- Aggregate offline Previous Paper loader expected total: **3,466**. The six new records are review-only; no live database write, VERIFIED promotion or Quiz admission. Original page-image verification and independent answer/explanation proofing remain pending.


## SR-21 Batch E — Q31–Q40 source-order intake — 2026-12-29

- Added nine readable review-only candidates Q31–Q35 and Q37–Q40 in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr21_q31_40_candidates.json`, with four Hindi/English options, PDF page and existing canonical concepts. RPSC official model-key positions are recorded; final-key reconciliation and independent review remain pending.
- Q36 (PDF p.8) was skipped because OCR corrupted the forest-type features/options; no answer was guessed.
- SR-21 app candidates now total **35** (Q1–Q20 + Q22/Q23/Q25/Q27/Q29/Q30 + Q31–Q35/Q37–Q40). Q21 remains held for source/key conflict; Q24/Q26/Q28/Q36 are skipped/held. Q41–Q100 remain pending.
- Aggregate offline Previous Paper loader expected total: **3,475**. New questions remain NEEDS_REVIEW and local review-only, with no live database write.


## SR-21 Batch F — Q41–Q50 reviewed — 2026-12-29

- Added four source-mapped, bilingual review candidates Q41, Q42, Q43 and Q50 in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr21_q41_50_candidates.json`; each has four Hindi/English options, PDF page, canonical concept, RPSC official model-key option and a Hindi explanation draft.
- Q44–Q46, Q48 and Q49 remain pending page/option/key or answer-source verification. Q47 is explicitly held because the OCR/model-key reading appears inconsistent with Article 164(2), which makes the State Council of Ministers collectively responsible to the Legislative Assembly. These are not silently dropped.
- SR-21 now has **39 app review candidates** (20 + 6 + 9 + 4); Q51–Q100 remain the next sequence, subject to existing paper tracker states. All imported records are NEEDS_REVIEW and candidate-only.
- Aggregate offline Previous Paper loader expected total: **3,479**. No live DB write or VERIFIED/Quiz promotion.


## SR-21 Batch G — Q44–Q60 source-order intake — 2026-12-29

- Added nine readable review candidates Q44, Q45, Q48, Q51, Q52, Q53, Q54, Q55 and Q60 in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr21_q44_60_candidates.json`. Each has four Hindi/English options, page locator, canonical catalogue concept, RPSC model-key option and Hindi explanation draft.
- Corrected Q41 in the Q41–Q50 asset: original number is 14 commercial courts (not 4; OCR dropped the leading digit); the source-order option D is option 4 (“only statement I”), matching the RPSC model key.
- Q46 is held because English OCR says 180 Assembly sittings but Hindi OCR says 80; Q47 is held due possible Article 164(2) conflict; Q49 needs a bibliographic author source; Q56 needs statutory appeal-period verification; Q57–Q59 are skipped/pending because option digits, matching pairs and tenure years are corrupted by OCR.
- SR-21 app review candidates now total **48**: earlier 39 + nine new questions. Q21 remains held, Q24/Q26/Q28/Q36 and Q57–Q59 skipped, Q46/Q47/Q49/Q56 pending/held. Q61–Q100 remain to process.
- Aggregate offline Previous Paper loader expected count: **3,488**. All additions remain NEEDS_REVIEW, candidate-only; no live DB write or VERIFIED/Quiz promotion.
