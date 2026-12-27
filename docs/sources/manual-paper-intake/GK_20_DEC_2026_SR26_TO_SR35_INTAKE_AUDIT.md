## 2026-12-26 — SR-30 Rajasthan GK tail

## 2026-12-27 — SR-28 Q125–Q150 intake
- Added 20 readable candidates Q125–Q128, Q130, Q132, Q134–Q138, Q141–Q146 and Q148–Q150 in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr28_gk_q125_150_candidates.json`, with four Hindi/English options, official RPSC final-key option and Hindi explanation draft. Registered loader, pubspec and regression test.
- Q129 is officially deleted. Q131, Q133, Q139 and Q140 were skipped because OCR damaged the stem/options; Q147 is held because the official key conflicts with commonly cited authorship and needs original-page verification. All skip reasons are in the asset and tracker.
- Reconciled SR-28 tracker Q125–Q150 keys/deleted/candidate/skip statuses. New candidates remain review-only, no live DB write; original uploaded PDF page-image and independent subject QA pending.
- SR-28 source-order intake Q61–Q150 is now represented by added review candidates, official-deleted exclusions and exact OCR/ambiguity skips. Next: reconcile SR-27 backlog and verify SR-26/SR-29/SR-30 tracker counts; do not mark the entire SR-26–SR-31 task complete until those passes finish.

## 2026-12-27 — SR-28 Q101–Q124 intake
- Added seven readable candidates Q116 and Q119–Q124 in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr28_gk_q101_124_candidates.json`, with four Hindi/English options, official RPSC final-key answer and Hindi explanation draft. Registered app loader/pubspec and regression test.
- Q117–Q118 are officially deleted. Q101–Q115 skipped because mathematical, differential-equation, complex-analysis, special-function and integral expressions/options are corrupted in OCR; precise range/page and reason recorded.
- Tracker Q101–Q124 updated for all final-key options, deleted, candidate and OCR-skip states. Candidate records remain review-only; original page-image QA and independent proofreading pending. No live DB write.
- Next source-order range: Q125–Q150. Officially deleted Q129 remains excluded.

## 2026-12-27 — SR-28 Q81–Q100 intake
- Added 13 readable candidates Q81–Q86, Q88–Q92, Q94 and Q98 in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr28_gk_q81_100_candidates.json`; each includes four Hindi/English options, official RPSC final-key option and Hindi explanation draft. Registered app loader/pubspec and regression test.
- Q95 is officially deleted and excluded. Q87, Q93, Q96, Q97, Q99 and Q100 skipped without guessing because year/percentage, Gini numeric value, matrix/equation/limit expressions are corrupted in OCR; page and reason recorded.
- Updated SR-28 tracker Q81–Q100 to final-key/deleted/candidate/skipped status. Candidates remain review-only; page-image QA and independent proofreading pending. No live DB write.
- Next source-order range: SR-28 Q101–Q120, then Q121–Q140 and Q141–Q150.

## 2026-12-27 — SR-28 Q61–Q80 source-order intake
- Added 11 readable candidates Q64, Q66, Q67, Q70, Q72–Q75 and Q77–Q79 in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr28_statistics_q61_80_candidates.json`, each with four Hindi/English options, official RPSC final-key option and Hindi explanation draft. Registered in app loader and `pubspec.yaml`; added regression test.
- Q69 is confirmed officially deleted. Q61–Q63, Q65, Q68, Q71, Q76 and Q80 were skipped without guessing because factorial/exponential formulas, option order or formula alternatives are corrupted in current OCR; exact PDF page and reason are stored in the JSON and tracker.
- Reconciled SR-28 tracker Q61–Q150 against RPSC final key: updated every final-key option; corrected deleted markers to Q69, Q95, Q117, Q118, Q129. Earlier wrong “deleted” labels for Q100, Q116 and Q128 were corrected because the official key has options 4, 2 and 2 respectively.
- Source: RPSC official final answer key published 02-09-2024 (single-page PDF); original page-image screenshot attempt failed, so all items remain review-only. No live DB write.
- Next SR-28 source-order queue starts Q81–Q100. Preserve question-number order, exclude only official-deleted questions, and skip unreadable options with precise page/reason. After finishing SR-28 Q61–Q150, reconcile SR-27 QA and earlier SR-26–SR-31 trackers.

## 2026-12-27 — SR-31 official final-key corrections
- Rechecked the official RPSC final-key PDF against the uploaded OSF-32 booklet. Corrected Q77 to option 1 (Avidity), Q78 to option 1 (Vitamin A; options 3 and 4 are duplicate names for Riboflavin/B₂ and are explicitly quality-flagged), and Q104 to option 3 (146.23 lakh).
- Patched the three candidate JSON records, the two regression-test expected-key maps, and SR-31 tracker key fields. All remain `NEEDS_REVIEW`; no live DB write or learner-verified publication.
- Official final key: `https://rpsc.rajasthan.gov.in/Static/AnswerKeys/9EAD9D7D-1B82-4FC5-8FFD-E3C1A8D69E21.pdf` (published 29-07-2024).

## 2026-12-27 — SR-31 Food Safety Officer Q131–Q150 intake complete
- Added the final 20 valid questions Q131–Q150 in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr31_food_safety_q131_150_candidates.json`: food storage, food-law history, allergens, aseptic packaging, HACCP/GHP/GMP, packaging science, and Rajasthan history/culture/folk traditions. Each record has four bilingual options, RPSC final-key answer and Hindi explanation draft.
- Registered the asset in `pubspec.yaml` and `LocalPreviousPaperCandidates`, added regression coverage for all question numbers, key choices and source page references, and updated 20 tracker rows.
- Combined SR-31 concerned-subject batches now cover Q29–Q42, Q44–Q49, Q51–Q71, Q73–Q79, Q80–Q105, Q107–Q129 and Q131–Q150; prior Rajasthan GK/Indian GK assets cover Q1–Q28 except official-deleted Q16. The only intentionally excluded booklet questions are Q16, Q43, Q50, Q72, Q106 and Q130, all marked deleted in the official final answer key.
- All newly added candidates remain `NEEDS_REVIEW`, local-offline only and not written to the live database or learner-verified previous-exam bank. Uploaded-repository PDF page-image QA, independent Hindi explanations and specialist concept mapping still need their separate review pass.
- Next exact paper work is SR-28 Statistics Q61–Q150, then reconcile SR-27 review/page-image QA and verify SR-26/SR-29/SR-30 tracker counts before marking the broader SR-26–SR-31 task done.

## 2026-12-27 — SR-31 Food Safety Officer Q107–Q129 intake
- Added 23 valid concerned-subject questions Q107–Q129 in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr31_food_safety_q107_129_candidates.json`, covering animal husbandry, veterinary microbiology, dairy, food standards, preservation and food chemistry. Each has four Hindi/English options, RPSC official final-key answer and Hindi explanation draft.
- Registered in `pubspec.yaml` and `LocalPreviousPaperCandidates`; added regression test for all question numbers, final-key choices and page references; updated 23 tracker rows.
- Booklet printed-page mapping: Q107–Q109 p.21; Q110–Q114 p.22; Q115–Q120 p.23; Q121–Q125 p.25; Q126–Q129 p.26. Q130 is officially deleted and excluded. Candidate-only; source page-image QA, independent explanation proofing and taxonomy review remain pending. No live database write.
- Next valid SR-31 range: Q131–Q150 (20 questions). After that SR-31 source intake is complete apart from the official-deleted Q16, Q43, Q50, Q72, Q106 and Q130, plus any clearly logged OCR failures/review issues. Continue then with SR-28 Statistics Q61–Q150 and SR-27 review/QA reconciliation before calling SR-26–SR-31 finished.

## 2026-12-27 — SR-31 Food Safety Officer Q101–Q105 intake
- Added five valid questions Q101–Q105 to `apps/mobile/assets/question_bank/gk_20_dec_2026_sr31_food_safety_q101_105_candidates.json`: Karnal bunt and trimethylamine, MSP recommendation body, Seeds (Control) Order 1983, Rajasthan poultry census and Marwari sheep breed. All have four Hindi/English options, RPSC official final-key option and Hindi explanation draft.
- Registered the asset in `pubspec.yaml` and `LocalPreviousPaperCandidates`, added a regression test and updated five tracker rows. OSF-32 booklet places Q101–Q105 on printed page 20. Q106 is officially deleted and excluded.
- All five remain review-only; original uploaded-PDF page-image QA, independent explanations and concept mapping remain pending. No live DB write.
- Next source-order batch: Q107–Q129 (Q130 deleted), then Q131–Q150. After SR-31 is reconciled, process SR-28 Statistics backlog and SR-27 QA backlog before declaring SR-26–SR-31 complete.

## 2026-12-27 — SR-31 Food Safety Officer Q80–Q100 intake
- Added 21 valid questions Q80–Q100 in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr31_food_safety_q80_100_candidates.json`, covering environment, microbiology, plant biotechnology, statistics, geography, crop science, horticulture and plant protection. All include four Hindi/English options, official RPSC final-key answer and Hindi explanation draft.
- Registered the asset in `pubspec.yaml` and `LocalPreviousPaperCandidates`, added a regression test for every question number/key/page, and updated 21 tracker rows. Page mapping from OSF-32 booklet text: Q80–Q82 p.17; Q83–Q87 p.18; Q88–Q93 p.19; Q94–Q100 p.20.
- All remain review-only; original uploaded-PDF page-image QA, independent proofreading and specialist taxonomy review remain pending. No live database write.
- Next SR-31 source range is Q101–Q105 (Q106 deleted), then Q107–Q129 (Q130 deleted), then Q131–Q150. After SR-31, process SR-28 Statistics Q61–Q150 and reconcile SR-27's review backlog. Do not declare the SR-26–SR-31 task complete yet.

## 2026-12-27 — SR-31 Food Safety Officer Q73–Q79 intake
- Added seven valid questions Q73–Q79 in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr31_food_safety_q73_79_candidates.json`; each includes four bilingual options, official RPSC final-key answer and Hindi explanation draft. Q73–Q76 are printed page 16; Q77–Q79 page 17.
- Registered asset in `pubspec.yaml` and `LocalPreviousPaperCandidates`, added regression test and updated the seven tracker rows. Q78 has duplicate equivalent options (Riboflavin and Vitamin B₂): it is kept review-only with explicit ambiguity flag despite the official key marking option 3.
- Q72 is officially deleted and excluded. Original uploaded-PDF page-image QA, subject-taxonomy review and independent explanation proofing remain pending; no live database write.
- Next SR-31 valid range: Q80–Q105 (Q106 deleted), then Q107–Q129 (Q130 deleted), then Q131–Q150. After SR-31, finish SR-28 statistics queue and SR-27 QA/reconciliation.

## 2026-12-27 — SR-31 Food Safety Officer Q51–Q71 intake
- Added 21 valid concerned-subject questions Q51–Q71 in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr31_food_safety_q51_71_candidates.json`: food microbiology, nutrition, food biochemistry, toxicology and physiology. Each has four bilingual options, official RPSC final-key option, Hindi answer and explanation draft.
- Registered asset in `pubspec.yaml` and `LocalPreviousPaperCandidates`; added regression test for exact question numbers, key options, printed page labels and review-only safeguards. Updated 21 tracker rows to candidate-added.
- Published OSF-32 booklet text places Q51–Q61 on page 12, Q62–Q64 on page 13, Q65 on page 14, Q66–Q70 on page 15 and Q71 on page 16. Q72 is officially deleted and excluded. The uploaded repository PDF still needs direct page-image QA; all candidate records remain review-only with no live DB write.
- Next SR-31 valid range is Q73–Q105 (Q106 deleted), then Q107–Q129 (Q130 deleted), then Q131–Q150. After SR-31, process SR-28 Statistics Q61–Q150 and resolve the SR-27 QA backlog before declaring SR-26–SR-31 complete.

## 2026-12-27 — SR-31 Food Safety Officer Q44–Q49 intake
- Added six valid questions Q44–Q49 in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr31_food_safety_q44_49_candidates.json`: probiotics, canning-industry contamination, acidophilus milk, ale yeast, sauerkraut fermentation and beer substrate. Four Hindi/English options, RPSC final-key answer and Hindi explanation draft included.
- Registered in `pubspec.yaml` and `LocalPreviousPaperCandidates`, added regression test, and updated six tracker rows. Q44–Q48 are printed page 11; Q49 is page 12. All remain offline review-only with no live DB write; original uploaded-PDF page-image QA and specialist-concept review remain open.
- Next exact SR-31 valid range: Q51–Q71 (Q50 deleted; Q72 deleted), then Q73–Q105 (Q106 deleted), Q107–Q129 (Q130 deleted), Q131–Q150. Q43 was already officially deleted. Continue to exclude official deletions and only skip unreadable items when page number and reason are logged.

## 2026-12-27 — SR-31 Food Safety Officer Q29–Q42 intake
- Added 14 bilingual candidate questions Q29–Q42 in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr31_food_safety_q29_42_candidates.json`, each with four Hindi/English options, RPSC final-key option, Hindi answer and explanation draft. Chemistry Q29–Q38 use existing General Science Chemistry concepts; Food Microbiology Q39–Q42 are assigned specialist concept IDs and flagged for taxonomy review.
- Registered in `pubspec.yaml` and `LocalPreviousPaperCandidates`; added regression test for all 14 question numbers, keys, pages and review-only safeguards. Updated corresponding SR-31 tracker rows.
- Source booklet text confirms Q29–31 on printed page 8, Q32–35 on page 9 and Q36–42 on page 10; RPSC final answer key published 29-07-2024 confirms options. Original repository PDF page-image QA and independent Hindi explanation proofing remain pending. No live database write or learner-facing publication.
- Next exact SR-31 source range: Q44–Q49 (Q43 deleted; Q50 deleted), then Q51–Q71 (Q72 deleted), then Q73–Q105 (Q106 deleted), then Q107–Q129 (Q130 deleted), then Q131–Q150. Continue exact paper order; exclude only official deletions and logged OCR-unreadable items. After SR-31, finish SR-28 Statistics Q61–Q150 and reconcile SR-27's 8 review rows. Do not say SR-26–31 is complete until all valid readable items are processed and all trackers reconcile.

## 2026-12-27 — SR-30 Q58–Q79 additional paper-section intake
- Added 22 review-only candidates in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr30_other_section_q58_79_candidates.json`: Q58 (Indian polity/trade-union mapping), Q61 (world-history/current-affairs mapping), and Q59–Q60/Q62–Q79 (Education Psychology). Each has four Hindi/English options, RPSC official final-key option, Hindi answer and explanation draft.
- Added the asset to `pubspec.yaml` and `LocalPreviousPaperCandidates`; added a regression test for the 22 question numbers and key options. Updated SR-30 tracker Q58–Q79 to `CANDIDATE_ADDED` / `NEEDS_REVIEW`.
- Source: repository paper `docs/sources/30. gk.pdf` (SHA-256 `6799174efaa1111b1f5472e657ea611269f0425b3ad145f199004582b393564c`), RPSC official final key (29-02-2024). The independent published transcription was used to capture question text. **Original PDF page-image QA is still pending for Q59–Q79**; only Q58 retains the page 13 location already in the tracker. This is review-only, not learner-published and not live-database written.
- Q58–Q79 are now accounted for in the local candidate loader; next SR-30 content gap is none from the currently tracked 100 question numbers other than previously logged unreadable/deleted entries. The next work should resume the exact unfinished SR-26–SR-31 paper queue: SR-28 Statistics Q61–Q150 (exclude official deletions and previously added candidates), then SR-31 Food Safety Officer concerned-subject Q29–Q150 (exclude official deletions/confirmed unreadable items). SR-27 still needs its 8 review-status rows and original-page QA reconciled before any claim of full completion.
- Do not promote these records until page-image transcription, Hindi explanations, and concept mappings have been independently proofread.

- Source `docs/sources/30. gk.pdf`, SHA-256 `6799174efaa1111b1f5472e657ea611269f0425b3ad145f199004582b393564c`, Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam 2022, GK Paper-I Group-B, booklet STB-22, paper OB.
- Added 13 review-only questions Q80–Q87/Q96–Q100 to `apps/mobile/assets/question_bank/gk_20_dec_2026_sr30_rj_gk_q80_87_q96_100_candidates.json`. All 13 have four Hindi/English options, Hindi answer/explanation, RPSC official final-key option, current canonical concept and source page/hash.
- Correction to earlier tracker state: RPSC final-key Q94 is deleted; Q100 is **valid, option 2 (सलहदी तंवर)**. Do not mark Q100 deleted.
- Q88 matching-code choices unreadable, Q89 absent in OCR, Q90–Q93 and Q95 have ambiguous question-to-stem mappings on the two-column OCR p22; hold with reasons. Original page-image QA pending.
- Q82 date-specific forest-area value cites Forest Department Administrative Report 2021–22 p10, 32,864.62 sq km as of 31-03-2022; do not present as current.
- SR-30 tracker remains 100/100 with 13 candidates, 7 OCR holds and Q94 deleted. Asset is registered/loaded offline and has a regression test. Expected candidate aggregate 2,820.
- Exact source-content/test head `6684ddf9dcc58346604aac2189f0cf2e23076594`: Flutter job `160547385831` and Backend job `160547385809` were running at the last poll; current docs-only main head `39352290f8b596660970d29ba096ddaf7a4f72a1` has an additional Backend run #51927188421 queued. No passing results or APK artifact verified yet.
- All 13 additions remain NEEDS_REVIEW and candidate-only; no live database writes or Previous Exam verified-history publication.

**NEXT:** inspect those exact-head jobs and APK gate; then process next live pending source queue without repeating existing assets.

---

## 2026-12-26 — Source intake reconciliation update

This section supersedes older statements below that reported SR-26 Q51–Q100 as pending or said SR-26–SR35 candidates were not yet wired.

### SR-26
- Source: `docs/sources/26. gk.pdf`, SHA-256 `b255a92f48be715f0fabba7ac8ce2cf087386d3096be2b4250c3fc9d8b3ef19e`; RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III), PAS-24; exam date 08-09-2024; 100 questions.
- Sequential candidate assets Q1–Q100 are already present in ten-question ranges and loaded offline; no repeat extraction was done for Q51–Q100.
- The tracker had 90 rows and omitted Q67, Q76, Q78, Q82, Q84, Q88, Q90, Q91, Q93 and Q97. These ten references were restored from the matching existing asset records. Tracker now has all question numbers 1–100, with unique candidate IDs and page/key/concept references.
- Answer source status remains the official RPSC MODEL key issued 22-10-2024; later final-key reconciliation is not established. Q93 and Q97 keep their pre-existing review flags. No candidate was promoted.

### SR-34
- Source: `docs/sources/34. gk.pdf`, SHA-256 `29906ce52fd060d585ac7a255b16c7a9db8e036f6bec666610118d229f8c1ff0`; Senior Physical Education Teacher (Sec. Edu. Dept.) Comp. Exam - 2022; GK and Others (Paper-I); 30-04-2023; 100 questions.
- Candidate asset: `apps/mobile/assets/question_bank/gk_20_dec_2026_sr34_indian_world_gk_q29_57_candidates.json`; 25 Indian/World GK candidates Q29–33, Q35–36, Q38–50 and Q52–56.
- Official RPSC FINAL key published 24-01-2025: `https://rpsc.rajasthan.gov.in/Static/answerkeys/9C91FCB4-6BE2-4E0E-AC23-EA0962477439.pdf`. Its indexed text was checked 26-12-2026; all 25 candidate key options match. Direct key-PDF screenshot rendering and original paper page-image retrieval returned internal errors, so visual QA remains pending.
- Q34 officially deleted. Q9/Q10/Q11/Q14/Q16/Q18/Q37/Q51/Q57 are logged as OCR-unreadable (PDF-page locators/reasons are in the tracker and asset metadata). Educational Psychology is a later separate paper lane. All candidates remain NEEDS_REVIEW, local/offline only.

### SR-35
- Source: `docs/sources/35. gk.pdf`, SHA-256 `c0e382ac552484e1c14a67bca0ab1af626ea26bdb2370b3986148617bd76c52f`; Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022; GK (Group-A); booklet STA-22; paper OA; 30-07-2023; 100 questions.
- Candidate asset: `apps/mobile/assets/question_bank/gk_20_dec_2026_sr35_indian_world_gk_q8_q30_57_candidates.json`; 28 Indian/World GK candidates Q8 and Q30–57 excluding Q33, plus existing Rajasthan GK asset with 45 candidates.
- Official RPSC FINAL key published 29-02-2024: `https://rpsc.rajasthan.gov.in/Static/AnswerKeys/983D5E90-D905-402D-9132-2DCD0BD1037F.pdf`. Indexed official text checked 26-12-2026; all 28 candidate options match. Direct screenshot rendering/original source page-image review remains pending.
- Full 100-row tracker status: 73 local review candidates (45 Rajasthan + 28 Indian/World GK), Q9/Q33 OCR holds, six official deletions Q15/Q29/Q60/Q78/Q94/Q100, and 19 Educational Psychology items reserved for the later subject lane. No question number is missing from the tracker.

### Flutter integration and gates
- SR-34 and SR-35 assets are registered in mobile pubspec, loaded through `LocalPreviousPaperCandidates`, and covered by source/key/review guard regression tests. Expected bundle count is 2,807, awaiting exact-main CI.
- All SR-34/SR-35 AI-authored candidates remain NEEDS_REVIEW; no live DB write, verified Previous Exam publication, migration, seed or independent reviewer approval.
- Exact current-head CI and APK verification are pending; do not treat an older APK artifact as current or Firebase production-signed.
- SR-26–SR-35 first-priority paper processing should continue from each live tracker, not from the old broad inventory wording. Never repeat a question appearance already present in its paper-local asset.

**NEXT:** verify exact-current-main Backend/Flutter CI, then audit the next source-order pending tracker range (without duplicating existing candidate IDs).

---

## 2026-12-25 — Stage 2 Indian/World GK: SR-33 completed (12 candidates)

- Source: `docs/sources/33. gk.pdf`; SHA-256 `b9c28f30aa46fb29d75397f261aacd492c54d1fb4c1c14c7fe2dc7277d65e8b7`; 16 pages. Exam: **Assistant Engineer - Civil (Local Self Govt. Deptt.) Comp. Exam - 2022**, GK/GS & Civil Engineering, date **21-05-2023**, 120 questions.
- Official RPSC final answer key published **20-06-2024**: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/6D36A888-E9F3-4625-A244-E627101F0633.pdf. Independent question-paper text/page reference: https://quizcurrent.com/question-papers/region/rajasthan-government-jobs/engineer/pdf/2712.
- Added all **12 deferred Indian/World GK questions**: Q1, Q5, Q14, Q16, Q17, Q22, Q25, Q27–Q30 and Q37. Correct key options respectively: 3,2,1,3,3,4,2,3,4,3,3,2.
- Question topics include Manipur's Instrument of Accession, Rowlatt Satyagraha, Fourth Five-Year Plan, Union Budget 2023–24 priorities, ECLGS, Grand Canyon formation, Andes, PMAY-U credit-linked subsidy tenure, AMRUT, HRIDAY, NULM individual SEP loan and the India-built Buzi Bridge in Mozambique.
- Candidates contain Hindi/English stems, four Hindi/English options, RPSC final-key answer, Hindi explanation, PDF page, existing Indian/international taxonomy mapping, and source provenance. Q30's NULM individual SEP limit uses the scheme's ₹2 lakh maximum, confirmed against a bank's official NULM scheme page; page OCR options were degraded but English/Hindi wording and official final key agree.
- Asset: `apps/mobile/assets/question_bank/gk_20_dec_2026_sr33_indian_world_gk_q1_37_candidates.json`, registered in `pubspec.yaml`, loader and regression test. Expected review-only candidate bank count **2,742 → 2,754**.
- SR-33 tracker: 12 rows marked `CANDIDATE_REVIEW_ONLY`; no remaining Indian/World GK stage-2 deferred entries. All 12 remain `NEEDS_REVIEW`, candidate-only and `live_database_write=false`. Original page-image visual QA and proofreading pending; no learner-facing publication.
 
**NEXT:** continue with **SR-34** Indian/World GK (34 deferred questions), then SR-35 (30 questions). Do not repeat Rajasthan GK or completed SR-29/SR-30/SR-31/SR-32/SR-33 candidate records. After stage 2, continue Hindi → English → Mathematics → Science.

---

## 2026-12-25 — Stage 2 Indian/World GK: SR-32 completed (4 candidates)

- Source: `docs/sources/32. gk.pdf`; SHA-256 `74c82057159d57ce07a20162595239d99c948d0fed23e273ce5bca189d517e01`; 32 PDF pages. Exam: **Assistant Town Planner (Town Planning Department) Comp. Exam - 2022 — GK & Concerned Subject**, date **16-06-2023**, 150 questions.
- Official RPSC final answer key published **24-06-2024**: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/7A3EDE39-1D21-407E-A5E3-908B17F00455.pdf.
- Added all **4 deferred Indian/World GK questions: Q27, Q30, Q31, Q32**. Their topics are Saudi Arabia–India undersea grid link proposal, BIS Learning Science via Standards, WHO malaria-free certification of Azerbaijan/Tajikistan, and APEDA's International Food & Drink Exhibition in London.
- All four have Hindi/English stems, four Hindi/English options, final-key answer, Hindi explanation, existing Indian/international topic mapping and exact PDF page provenance. Supporting source cross-checks: BIS/PIB 22-03-2023 https://www.pib.gov.in/Pressreleaseshare.aspx?PRID=1909598&lang=2&reg=48; WHO 29-03-2023 https://www.who.int/news/item/29-03-2023-who-certifies-azerbaijan-and-tajikistan-as-malaria-free; APEDA/PIB 23-03-2023 https://www.pib.gov.in/Pressreleaseshare.aspx?PRID=1910067&lang=2&reg=48. India's proposed Saudi Arabia interconnection is described as a proposal, not a completed cable link.
- Asset: `apps/mobile/assets/question_bank/gk_20_dec_2026_sr32_indian_world_gk_q27_32_candidates.json`; registered in `pubspec.yaml`, loaded in `LocalPreviousPaperCandidates`, covered by regression test and reflected in 150-question tracker. Expected bundle count **2,738 → 2,742**.
- Four tracker rows marked candidate review-only. Remaining SR-32 Indian/World GK deferred count: zero. All four remain `NEEDS_REVIEW`, candidate-only, `live_database_write=false`; original page-image visual QA remains pending and there has been no learner-facing publication.
 
**NEXT:** continue stage 2 with **SR-33** (12 deferred Indian/World GK questions), then SR-34 (34) and SR-35 (30). Do not reprocess SR-32 Q27 or Q30–Q32 or any previously completed Rajasthan GK. After the stage-2 sweep, continue Hindi → English → Mathematics → Science.

---

## 2026-12-25 — Stage 2 Indian/World GK: SR-31 completed (6 candidates)

- Source: `docs/sources/31. gk.pdf`; SHA-256 `117eb4c6dffb019f000883bfd28920889a708a140ed111838cd7a6b6af4cb135`; 32 pages. Exam: **Food Safety Officer (Medical And Health Services Deptt.) Comp. Exam - 2022**, exam date **27-06-2023**, paper code 00, booklet OSF-32, 150 questions.
- Official RPSC final answer key published **29-07-2024**: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/9EAD9D7D-1B82-4FC5-8FFD-E3C1A8D69E21.pdf. Independent question transcription/options/answers: https://www.studyfry.com/rpsc-food-safety-officer-exam-paper-27-june-2023/3.
- Added the **six deferred Indian/World GK questions Q22–Q27**. Topics: Baljeet Kaur and 8000m climbing; One World TB Summit; IMPRINT India Scheme; Ajay Banga/World Bank; Asia-Pacific malaria conclave; 76th World Health Assembly theme. Q21 Rajasthan Millets Conclave remains in the earlier Rajasthan GK batch and was not duplicated.
- Each candidate has Hindi and English stem, four Hindi and English options, official final-key option, Hindi explanation, canonical topic mapping and PDF-page provenance. Original PDF page-image visual QA remains pending.
- Flutter asset `apps/mobile/assets/question_bank/gk_20_dec_2026_sr31_indian_world_gk_q22_27_candidates.json` registered in `pubspec.yaml`, wired in `LocalPreviousPaperCandidates` and covered by an SR-31 regression test. Expected review-only candidate count increased **2,732 → 2,738**.
- SR-31 150-question tracker updated: 6 rows to `CANDIDATE_ADDED`; no Indian/World GK stage-2 deferred rows remain.
- All 6 remain `NEEDS_REVIEW`, candidate-only, `live_database_write=false`; no live write or learner-facing publication.

**NEXT:** process SR-32 Indian/World GK Q27 and Q30–Q32; then SR-33, SR-34 and SR-35 deferred questions. Do not repeat the completed Rajasthan GK or SR-29/SR-30/SR-31 Indian/World GK work. After stage 2, continue Hindi → English → Mathematics → Science.

---

## 2026-12-25 — Stage 2 Indian/World GK: SR-29 completed (30 candidates)

- Source: `docs/sources/29. gk.pdf`; SHA-256 `b5d3be63b830be18773226f93f80fee2a4cde2bf329c9fa10e48136ff65a3f3f`; 32 PDF pages. Exam: **RPSC Revenue Officer Gr. II & Executive Officer Gr. IV Comp. Re-Exam - 2022 — G.K. & Others**, exam date **23-03-2025**, paper code 01, booklet ORE-25, 120 questions.
- Official RPSC final answer key published **22-07-2025**: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/DA8E329E-8CE9-483A-9D46-A11C3032F7FD.pdf. Independent full paper transcription with answers/explanations: https://pyqsaarthi.com/paper/rpsc-eo-ro-g-k-and-others-2022/.
- Added **30 Indian/World GK priority candidates**: Q43, Q45, Q47, Q51, Q53, Q55–Q58, Q60–Q63, Q66, Q71–Q80, Q111–Q113, Q117, Q118 and Q120. This exact set matches the SR-29 stage-2 tracker queue.
- Candidate records contain Hindi and English question stems, four Hindi and English options, final RPSC answer-key option number, Hindi answer/explanation, exact PDF page and existing Indian topic/subtopic mapping. Source text reconciled with the independent transcription; original PDF page-image QA remains pending.
- Q54 was officially deleted by RPSC and was not part of the deferred batch; it remains excluded and was not reintroduced.
- Flutter asset: `apps/mobile/assets/question_bank/gk_20_dec_2026_sr29_indian_world_gk_q43_120_candidates.json`. Registered in `pubspec.yaml`, loaded by `LocalPreviousPaperCandidates`, and covered by an SR-29 regression test. Expected bundled review-only count increased **2,702 → 2,732**.
- Tracker `GK_20_DEC_2026_SR29_QUESTION_TRACKER.csv` updated 30 rows to `CANDIDATE_ADDED`; 120 paper questions remain tracked, and no stage-2 deferred entries remain in SR-29.
- All 30 remain `NEEDS_REVIEW`, `CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM`, `live_database_write=false`; no live database or learner-facing publication. CI status is not yet claimed.
 
**NEXT:** continue stage 2 with **SR-31**, using its six deferred Indian/World GK question numbers from its tracker. Then SR-32, SR-33, SR-34 and SR-35. Do not repeat any prior Rajasthan GK or SR-30/SR-29 Indian/World GK candidates. After stage 2 is complete continue Hindi → English → Mathematics → Science.

---

## 2026-12-25 — Stage 2 Indian/World GK: SR-30 completed (29 candidates)

- Paper: **Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022 — General Knowledge (Paper-I, Group B)**; exam date 30-07-2023; booklet STB-22; paper code OB; source `docs/sources/30. gk.pdf`; SHA-256 `6799174efaa1111b1f5472e657ea611269f0425b3ad145f199004582b393564c`.
- Official RPSC final answer key published 29-02-2024: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/CB023630-267E-42B4-A3B4-84AC5F87CC20.pdf. Question transcription and Hindi/English choices cross-checked against the uploaded OCR text and independent question/explanation page: https://topkaro.com/rpsc/senior-teacher/previous-year-papers/2022-group-b.
- Added **29 Indian/World GK candidates**: Q10, Q16, Q29–Q32, Q34–Q48, Q50–Q57. Each record contains Hindi and English stem, four Hindi and English options, official final-key answer option, Hindi explanation, canonical Indian subject/topic mapping, source PDF page and answer-key provenance.
- Q49 was officially deleted by RPSC and is not in the deferred queue; Q11 and Q12 were already deleted and excluded in the earlier paper pass. No deleted question has been reintroduced.
- Flutter asset: `apps/mobile/assets/question_bank/gk_20_dec_2026_sr30_indian_world_gk_q10_57_candidates.json`; registered in `pubspec.yaml`, wired into `LocalPreviousPaperCandidates`, covered by a regression test and the SR-30 tracker rows updated from deferred to `CANDIDATE_ADDED`. Expected bundled review-only candidate count increased **2,673 → 2,702**.
- All 29 remain `NEEDS_REVIEW`, `CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM`, `live_database_write=false`. No live database write or learner-facing publication. Original PDF page-image visual QA and independent proofreading are still pending; regression test has been authored but CI outcome is not yet confirmed.
- This batch is complete; the next chronological unfinished Indian/World GK queue is **SR-29** (30 questions). Other known deferred batches remain: SR-31 (6), SR-32 (4), SR-33 (12), SR-34 (34), SR-35 (30). Do not repeat the 29 SR-30 items.

**NEXT:** process SR-29 Indian/World GK questions Q43, Q45, Q47, Q51, Q53, Q55–Q63, Q66, Q71–Q80, Q111–Q113, Q117–Q118 and Q120. Verify every exact question and four options against the original paper; use the official 22-07-2025 final-key option. Then continue SR-31 → SR-32 → SR-33 → SR-34 → SR-35. Only after Indian/World GK is complete proceed Hindi → English → Mathematics → Science.

---

## 2026-12-25 — SR-35 Rajasthan GK/GS priority intake completed (45 candidates)

- Source: `docs/sources/35. gk.pdf`; SHA-256 `c0e382ac552484e1c14a67bca0ab1af626ea26bdb2370b3986148617bd76c52f`; 24 PDF pages. Verified exam: **Sr. Teacher (Sec. Edu. Deptt.) Comp. Exam - 2022, GK (Group - A)**, held **30-07-2023** (re-exam); booklet `STA-22`, paper code `OA`, 100 questions.
- RPSC official FINAL answer key published **29-02-2024**: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/983D5E90-D905-402D-9132-2DCD0BD1037F.pdf. Used final-key options, not provisional answers.
- Added **45 Rajasthan GK/GS candidates**: Q1–Q7, Q10–Q14, Q16–Q28, Q79–Q93 and Q95–Q99. Questions cover Rajasthan art/culture, history, polity/administration, geography, economy, sports, schemes and current affairs. All have Hindi stems, English stems, four Hindi/English options, final-key option number, Hindi answer/explanation, PDF-page provenance and catalogue concept mapping.
- Six official deletions excluded: Q15, Q29, Q60, Q78, Q94, Q100 (final key marks `*`). Indian Constitution/Polity Q8–Q9 and Indian/world GK Q30–Q57 (30 questions) deferred to priority stage 2. Educational Psychology Q58–Q59 and Q61–Q77 (19 questions) remains separate for later processing. All 100 numbers appear in the paper tracker `GK_20_DEC_2026_SR35_QUESTION_TRACKER.csv`.
- The initial OCR had some damaged lines/numbering; cross-checked the question order against an independent paper transcription/reference and mapped it to the RPSC official final key. No question was guessed. Original PDF page-image visual proofing remains pending.
- Flutter asset: `apps/mobile/assets/question_bank/gk_20_dec_2026_sr35_rj_gk_q1_100_candidates.json`; registered in `pubspec.yaml`, wired to `LocalPreviousPaperCandidates`, and covered by an SR-35 regression test. Expected bundled candidate count increased **2,628 → 2,673**. Every record remains `NEEDS_REVIEW`, candidate-only and `live_database_write=false`; no learner-facing Previous Exam/Quiz or live database write occurred.
- This completes the Rajasthan GK/GS first-pass sweep through **SR-26 to SR-35**. It does **not** complete the full papers: the later-priority Indian/world GK, Hindi, English, Mathematics, Science, and separated Educational Psychology portions still require their ordered processing.
- External cross-check references: RPSC official final key above; independent question transcription and explanations: https://topkaro.com/rpsc/senior-teacher/previous-year-papers/2022.
 
**NEXT:** begin **priority stage 2 — Indian/World GK** across SR-26 to SR-35, starting from the existing deferred-question tracker rows. Do not reprocess any Rajasthan GK candidate already recorded. Continue exact question-number tracking, use official final-key answers, add Hindi explanations, and keep repeated occurrences in separate papers as separate paper records. After that proceed in the agreed order: Hindi → English → Mathematics → Science. Keep review-only/no-live-write guard until independent proofing is complete.

---

## 2026-12-25 — SR-34 Rajasthan GK/GS priority intake completed (42 candidates)

- Source: `docs/sources/34. gk.pdf`; SHA-256 `29906ce52fd060d585ac7a255b16c7a9db8e036f6bec666610118d229f8c1ff0`; 24 PDF pages. Exam: **Senior Physical Education Teacher (Sec. Edu. Dept.) Comp. Exam - 2022**, Paper-I, GK and Others, held **30-04-2023**, 100 numbered questions.
- RPSC official FINAL answer key: https://rpsc.rajasthan.gov.in/Static/answerkeys/9C91FCB4-6BE2-4E0E-AC23-EA0962477439.pdf. Published **24-01-2025**. Its answer-key page explicitly marks Q34 with `*` (deleted). Do not create a candidate for Q34.
- Added **42 Rajasthan GK/GS candidates**: Q1–Q8, Q12–Q13, Q15, Q17, Q19–Q28, Q79–Q80, Q82–Q95, Q97–Q100. This intentionally collects Rajasthan GK from both the opening GK section and the last Rajasthan-specific segment Q79–Q100 before processing Indian GK or the intervening Educational Psychology section.
- Candidate data includes the Hindi question, four options, answer aligned to the official final-key option, Hindi answer/explanation, PDF page, source provenance, answer key reference and catalogue topic/subtopic mapping. Question Q3's year was restored as **1921** from independent question-source corroboration because the uploaded-source OCR dropped the leading digits.
- Q34 excluded as officially deleted; Q81 and Q96 skipped because the OCR does not reliably preserve the full matching/chronology options. No guessed reconstructions. Full 100-question tracker: `GK_20_DEC_2026_SR34_QUESTION_TRACKER.csv`.
- Remaining order for SR-34: 34 Indian/world GK questions (Q9–Q11, Q14, Q16, Q18, Q29–Q33, Q35–Q57) are deferred to priority stage 2; Educational Psychology Q58–Q78 (21 questions) remains separated from requested subject priority. Q81/Q96 need a clear page image to revisit.
- New catalogue topic added for **निर्यात प्रोत्साहन एवं व्यापार मेले**: `catalog.rajasthan_economy_trade_and_commerce_export_promotion_and_trade_expos`, used for SR-34 Q23. Asset: `apps/mobile/assets/question_bank/gk_20_dec_2026_sr34_rj_gk_q1_100_candidates.json`.
- Asset registered in `pubspec.yaml`, loaded by `LocalPreviousPaperCandidates`, and covered by an SR-34 regression test. Expected bundled review-only candidate count increased **2,586 → 2,628**. Cumulative review candidate records for SR-26 through SR-34: **399** (311 through SR-30 + SR-31's 21 + SR-32's 29 + SR-33's 17 + SR-34's 42; the previously verified 340 through SR-32 plus 17 + 42 = 399).
- All 42 remain `NEEDS_REVIEW`, candidate-only, `live_database_write=false`; no live database write and no learner-facing Previous Exam/Quiz publication. The original page-image visual QA for OCR-derived candidates is still pending. Regression tests have been written; no CI success is claimed until verified from GitHub Actions.
- Commits: taxonomy `95f3e87`; candidate asset `93f88b8`; pubspec `f4c7d86`; offline loader `2bacfca`; regression test/count `2c516e3`; candidate metadata correction `640814b`; 100-question tracker `09c3521`.

**NEXT:** continue with **SR-35**. Verify its exam identity and official final answer key; extract all readable Rajasthan GK/GS first, preserving exact paper question numbers and final-key answers. Skip unreadable items with question number/page/reason. Keep Indian/world GK deferred until the Rajasthan-first sweep SR-26–SR-35 is done. Do not repeat SR-32, SR-33 or SR-34 completed candidate work.

---

## 2026-12-25 — SR-33 Rajasthan GK/GS priority intake (17 candidates)

- Source: `docs/sources/33. gk.pdf`; SHA-256 `b9c28f30aa46fb29d75397f261aacd492c54d1fb4c1c14c7fe2dc7277d65e8b7`; 16 PDF pages.
- Verified exam identity from RPSC: **Assistant Engineer - Civil (Local Self Govt. Deptt.) Comp. Exam - 2022**, subject **G.K, G.S. & Civil Engg.**, exam date **21-05-2023**, 120 questions. RPSC official final answer key published **20-06-2024**: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/6D36A888-E9F3-4625-A244-E627101F0633.pdf.
- Added **17 Rajasthan GK/GS candidates** from Q1–Q40: Q2, Q13, Q15, Q18–Q21, Q23–Q24, Q26, Q32–Q36, Q39–Q40. All have Hindi/English stems, four Hindi/English options, official final-key option, Hindi answer/explanation, PDF page and existing topic/subtopic mapping.
- Q3, Q4 and Q31 skipped because OCR did not preserve all the choices/details sufficiently to transcribe without guessing. They are recorded with question numbers, known pages and reasons in the tracker.
- Stage-2 Indian/world GK deferred: Q1, Q5, Q14, Q16, Q17, Q22, Q25, Q27–Q30 and Q37 (12 questions). Science/technology deferred to later Science priority: Q6–Q12 and Q38 (8 questions).
- Official final key marks Q49 and Q62 with `*`; both are excluded. Q41–Q120 otherwise form the Civil Engineering subject section and are deferred until the user's requested subject-priority sequence is complete.
- Complete 120-question tracker: `GK_20_DEC_2026_SR33_QUESTION_TRACKER.csv`: 17 candidate-only; 2 official deletions; 12 Indian/world GK deferred; 8 science/technology deferred; 3 OCR skips; 78 remaining Civil Engineering questions deferred.
- Flutter asset `apps/mobile/assets/question_bank/gk_20_dec_2026_sr33_rj_gk_q1_40_candidates.json` registered in pubspec, wired into `LocalPreviousPaperCandidates`, and covered by an SR-33-specific regression test. Expected bundled review-only candidate count increased **2,569 → 2,586**. Across SR-26–SR-33, recorded candidate count is **357** (previous 340 + SR-33 17).
- All 17 records remain `NEEDS_REVIEW`, candidate-only, `live_database_write=false`; no live database write and no learner-facing Previous Exam/Quiz publication occurred. Original PDF page-image visual QA remains pending for these OCR-derived candidates.
- Commits: asset `fc65a19`; pubspec `c1e498c`; offline loader `2648a6d`; regression test/global count `090dbb7`; tracker `a917678`.

**NEXT:** continue with **SR-34**. Verify exam identity and official final key, process Rajasthan GK/GS first, skip unreadable items with precise reasons, and leave Indian/world GK for the later stage. Resume from SR-34; no need to repeat SR-32 or SR-33.

---

## 2026-12-25 — SR-32 Rajasthan GK/GS priority intake (29 candidates)

- Source: `docs/sources/32.gk.pdf`; SHA-256 `74c82057159d57ce07a20162595239d99c948d0fed23e273ce5bca189d517e01`. RPSC final key identifies **Assistant Town Planner (Town Planning Department) Comp. Exam - 2022 — GK & Concerned Subject**, exam date **16-06-2023**, 150 numbered questions, 32 PDF pages. Cover OCR reads booklet `PTAS2` and paper code `0`; both are explicitly labelled OCR-only pending visual verification.
- RPSC Official FINAL answer key published **24-06-2024**: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/7A3EDE39-1D21-407E-A5E3-908B17F00455.pdf.
- Added **29 Rajasthan GK/GS candidates** from the GK section Q1–Q40: Q1–Q9, Q11–Q13, Q15–Q21, Q26, Q28–Q29, Q33–Q34 and Q36–Q40. Each has Hindi and English stem, four Hindi/English choices, final-key option, Hindi answer/explanation, exact original PDF page, existing catalogue concept mapping and answer-key/source provenance.
- Q14 is marked `*` in the final key and is excluded. Indian/world GK Q27, Q30–Q32 is deferred to priority stage 2. OCR-unreadable/incomplete questions Q10, Q22–Q25 and Q35 are skipped with question number/page and reason in the 150-row tracker. Do not guess or promote them without stronger source evidence.
- Tracker `GK_20_DEC_2026_SR32_QUESTION_TRACKER.csv` reconciles all 150 numbers: 29 review candidates, 8 official deletions (Q14, Q43, Q44, Q76, Q85, Q87, Q96, Q138), 4 stage-2 Indian/world GK deferrals (Q27, Q30–Q32), 6 OCR skips (Q10, Q22–Q25, Q35), and 103 remaining concerned-subject questions deferred.
- Flutter asset: `apps/mobile/assets/question_bank/gk_20_dec_2026_sr32_rj_gk_q1_40_candidates.json`; registered in `pubspec.yaml`, wired to `LocalPreviousPaperCandidates`, and covered by an SR-32-specific regression test. Expected bundled review-only bank count increased **2,540 → 2,569**. Across SR-26–SR-32, recorded candidate count is **340** (prior 311 + SR-32 29).
- All 29 remain `NEEDS_REVIEW`, candidate-only and `live_database_write=false`; there was no live database write and no learner-facing Previous Exam/Quiz publication. Q21 has a PLFS age-group/metric-scope recheck flag; Q8's quoted text attribution needs independent reference recheck.
- Integrity boundary: source text in the repository is Tesseract Hindi+English OCR. Original PDF page-image visual QA could not be completed in this environment; every candidate remains flagged for page-image proofing before publication. Do not say the 29 are fully visually proofread. Regression tests were authored but CI success has not yet been verified.
- Commits: candidate asset `f7cf89e` then cover-OCR metadata correction `1de787a`; pubspec `022105a`; offline loader `b788db8`; regression test/global count `bfa74c0`; 150-question tracker `a7e7739`.

**NEXT:** continue with **SR-33**. Verify its exam identity and official key; add all readable Rajasthan GK/GS first, page by page, with Hindi explanations. Keep Indian/world GK deferred until the Rajasthan-first sweep is complete through SR-35. Revisit SR-32 skipped OCR items only if readable original page images become accessible. Preserve candidate-only and no-live-write guards.
 
---

## 2026-12-25 — SR-31 Rajasthan GK/GS priority intake (21 candidates)

- Source identity: **RPSC Food Safety Officer (Medical and Health Services Deptt.) Competitive Examination 2022**; exam date **27-06-2023**, GK and Concerned Subject, booklet **OSF-32**, paper code 00, 150 questions, 32 PDF pages. Repository PDF: `https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/31.%20gk.pdf`; SHA-256 `117eb4c6dffb019f000883bfd28920889a708a140ed111838cd7a6b6af4cb135`.
- Official RPSC FINAL key, published **29-07-2024**: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/9EAD9D7D-1B82-4FC5-8FFD-E3C1A8D69E21.pdf. Added 21 Rajasthan GK/GS candidates: Q1–Q15, Q17–Q21 and Q28. Q16 is marked `*` (deleted) and its full bilingual stem/four choices are preserved under `excluded_questions`.
- Each candidate includes bilingual stem, four bilingual options, official final-key option, Hindi answer/explanation, canonical offline topic, exact PDF page and provenance. Q14 added an exact offline subtopic for Rajasthan State Environment Policy.
- Q22–Q27 remain Indian/world GK for priority stage 2. Q29–Q150 remain concerned-subject questions for later processing. A 150-row tracker accounts for every printed question and records official deletion markers at Q16, Q43, Q50, Q72, Q106 and Q130.
- Registered asset in Flutter pubspec and local loader; added regression coverage; whole bundled review-only bank expected count **2,540** (prior 2,519). All records remain `NEEDS_REVIEW`, candidate-only and `live_database_write=false`. No live DB write or learner-facing Previous Exam/Quiz publication.
- Integrity boundary: repository OCR was cross-checked against an independently indexed full bilingual booklet transcription and the RPSC final key. PDF screenshot inspection could not be completed because the screenshot endpoint was inaccessible; original page-image visual QA remains pending.

**NEXT:** start SR-32. Verify cover/booklet identity and official answer key; process readable Rajasthan GK/GS first with Hindi answers and explanations. Continue through SR-35 before Indian GK stage 2.

---

## User-approved extraction priority and exception policy (2026-12-25)

**Apply this policy to every source paper in the SR-26–SR-35 intake queue.**

1. Rajasthan GK/GS first.
2. Indian GK second.
3. Hindi third.
4. English fourth.
5. Mathematics fifth.
6. Science sixth.

Process by category priority while preserving each question's paper identity, original number, source page and answer-key provenance. Before closing a paper, account for every printed question number. Use explicit statuses for valid candidates, official deleted/cancelled questions, and skipped/unreadable items.

When a question cannot be confidently read, understood, or mapped, skip it rather than guessing. Record the paper, question number, PDF page, source locator and reason in the tracker, then continue with the next question. Do not invent a stem, option, answer, explanation or taxonomy mapping. Revisit skipped items only when stronger source evidence becomes available.

Only move to the next paper after all understandable questions in the current paper have been processed and every number has been reconciled. Keep all existing review-only and no-live-database-write safeguards.

---

## 2026-12-25 — SR-27 candidate intake Q1–Q60

- Q51–Q60 processed against source pages 11–13. RPSC final key values are **2,3,3,*,1,2,4,4,1,4**.
- Q54 is marked `*` in the RPSC final key. Preserve its original bilingual question and four choices in `excluded_questions`, mark the tracker `EXCLUDED_DELETED`, and never expose it as an answerable MCQ.
- Q51–Q53 and Q55–Q60 are nine Hindi MCQ candidates, four options each, Hindi answer and explanation, official final key provenance, source PDF page, and exact subject/topic/subtopic concepts.
- The ninth batch adds Statistics concepts: NSSO/official statistical system, central absolute deviation, CPI weight calculation, F-distribution mode, crop productivity index, stratified sampling, correlation, SRSWOR estimator and null hypothesis. Existing Statistics taxonomy includes the new ANOVA, probability distribution, multivariate and sampling-distribution subtopics added for SR27 Q41–50.
- Registered in pubspec and offline loader with expected candidate count 9 and explicit Q54 excluded set; tests assert correct count, valid sequence, final key numbers and excluded record. Global candidate count test increased to 2,387. Tracker updated through Q60.
- Total question-number accounting for SR27 Q1–Q60: **58 valid candidates; Q47 and Q54 officially deleted**.
- All valid items are still review-only, candidate-only, no live writes.
- Next Q61–Q70 from source pages 13–15.

---

## 2026-12-25 — SR-27 candidate intake Q1–Q50

- Q41–Q50 processed against source PDF pages 9–11. The RPSC final key marks Q47 with `*` (deleted). All four printed choices and Hindi/English question text for Q47 are preserved in `excluded_questions` but it is excluded from the answerable MCQ candidates and learner quiz bank. Tracker row Q47 is flagged `EXCLUDED_DELETED`.
- Valid candidate counts to date: Q1–Q46 (46); Q47 excluded (1); Q48–Q50 (3): **49 valid candidate items plus one deleted record** across first 50 source question numbers.
- Q41–Q50 final key sequence: **1,1,3,2,1,3,*,3,3,1**.
- Added dedicated taxonomy entries under Statistics and Quantitative Analysis for ANOVA/experimental design, probability distributions, multivariate analysis and sampling distributions.
- Batch asset is registered in pubspec and loader with Q47 explicitly excluded from expected candidate sequence. Regression tests were added and the complete candidate count test updated to 2,378.
- Current SR-27 coverage: Q1–Q50 of 150 accounted for (49 valid candidates; Q47 officially deleted). Next Q51–Q60.

---

## 2026-12-25 — SR-27 candidate intake Q1–Q40

- The third and fourth ten-question batches are now committed; Q31–Q40 are matched to original source pages p.7–9 and use the RPSC final key published 01-04-2025.
- Official final-key options Q31–Q40: **3,3,4,3,1,3,4,2,2,3**.
- Topic mapping covers AI technology, tax settlement/public finance, higher education, environmental conservation, NTPC talent development, district administration, defence expenditure, water resources, district development planning and cinema/culture.
- Official/non-RPSC source checks confirm AI Krish and AI Bhoomi (PIB), Rajasthan Amnesty Scheme notification, Alok Shukla (Goldman Prize), NTPC award (NTPC/PIB), 2023 military-spending rank (SIPRI), WRIS March 2024 launch coverage, ₹500 crore district scheme provision and Chidananda Naik’s Cannes award. RPSC official final key is used for Q33 and Q36 answer numbers.
- Q31–Q40 asset is registered in pubspec and offline candidate loader; a regression test and tracker rows were added.
- All 40 SR-27 question appearances remain review-only and not visible as published student Previous Exam questions.
- Current SR-27 contiguous candidate coverage: Q1–Q40 (40/150). Next Q41–Q50.

---

## 2026-12-25 — SR-27 candidate intake Q1–Q30

- Added SR-27 Q21–Q30 as a third ten-question offline candidate batch; original source pages Q21–Q25=p.6 and Q26–Q30=p.7.
- RPSC official final-key options Q21–Q30: **1,4,4,2,2,1,1,3,2,1**.
- Mapped to existing Rajasthan Geography (climate regions, soils, physical features, forest cover, minerals), Rajasthan Economy (agro-food parks, Yuva Sambal, DPAP, sugar industry) and Indian Environment.
- Added one precise existing-catalogue subtopic, “क्षेत्रीय उच्चभूमियाँ एवं मैदान”, because the existing taxonomy did not have a fitting concept for regional physiographic pairs in Q24. No broad empty topic was created.
- Q21 original question has a crop-season classification issue (sesame described as Rabi); final-key option is recorded as published, but item stays explicitly flagged for review.
- Q21–Q30 are registered as offline candidates, tracker and tests updated. They remain `NEEDS_REVIEW` and learner-hidden/no live DB writes.
- Current contiguous SR-27 range: Q1–Q30 (30/150). Next Q31–Q40.

---

## 2026-12-25 — SR-27 candidate intake Q1–Q20

- SR-27 verified as RPSC Assistant Statistical Officer (Agriculture Department) Competitive Examination 2024, exam date 25-08-2024, paper code 00, booklet OSA-24, 32 pages and 150 questions. Official final answer key was published 01-04-2025.
- Added two 10-question offline candidate assets. Q1–Q10 are matched to original paper pages 2–3; Q11–Q13 to page 4; Q14–Q19 to page 5; Q20 to page 6.
- Official final-key option sequences: Q1–Q10 = **1,1,2,3,4,1,4,4,3,2**; Q11–Q20 = **2,2,2,3,4,4,2,1,3,1**.
- Both assets carry Hindi question text, four Hindi/English answer choices, final-key answer number, Hindi explanation, source page, source digest and existing topic/subtopic taxonomy. They are registered in pubspec and the local Previous Paper candidate loader, with dedicated data regression tests. Tracker `GK_20_DEC_2026_SR27_QUESTION_TRACKER.csv` updated through Q20.
- All 20 remain `NEEDS_REVIEW` candidate-only records; no learner-visible import or live DB write.
- SR-27 remaining: Q21–Q150 (130). Continue in strict 10-question order, then perform whole-paper validation before starting SR-28.

---

## 2026-12-25 — SR-26 extraction and sequential question candidate intake complete (100/100)

- SR-26 original 24-page PDF was page-rendered and matched with OCR/transcribed content. Ten candidate assets now cover Q1–Q100 sequentially in 10-question batches. The final two assets are Q81–Q90 (original pages 18–20) and Q91–Q100 (original pages 20–22).
- RPSC official MODEL key Q81–Q100 option numbers: 81=1, 82=4, 83=2, 84=1, 85=2, 86=1, 87=4, 88=2, 89=1, 90=2, 91=4, 92=2, 93=2, 94=2, 95=2, 96=1, 97=2, 98=3, 99=3, 100=4.
- New files registered in Flutter offline assets and loader; dedicated regression tests added; tracker now has all question rows populated with the exact mapped topic/subtopic, model key option, page number, review status and candidate asset status.
- Live-main validation read all ten source candidate assets: **100 records; 100 distinct question numbers; no gaps from 1 to 100; 100 distinct candidate IDs; all records contain Hindi/English stem, four Hindi/English answer options, answer, explanation, subject/topic/subtopic mapping; all have valid review-only and no-live-write guards; all ten assets are registered in both `pubspec.yaml` and offline loader.**
- Important official-source cross-checks: Ministry of Defence/PIB confirms Jaipur Military Station plastic road (Q82) and Lt Gen Manjinder Singh assumed Sapta Shakti Command (Q91); WHO/UN confirms Yoga for Self and Society (Q88); Sahitya Akademi confirms Sonali Suthar / Sudh Sodhun Jag Angane (Q90); Rajasthan Modified Budget confirms 8.26% medical-health allocation (Q96) and ₹25 lakh Sports Life Insurance cover (Q100); Raj Bhavan confirms Q98 appointments; CDOS/Embassy records confirm India Stonemart 2026 details for Q99.
- All 100 are still review-only candidates. This is not a verified or student-visible Previous Exam import. The RPSC document is a MODEL answer key; final-key reconciliation remains pending. Specific unresolved flags are stored per-question, not hidden.
- Exact next source: `docs/sources/27 gk .pdf` (SR-27). Verify its source identity and keys before sequential ingestion, then proceed Q1 onwards in 10-question batches.

---

## 2026-12-25 — SR-26 Q81–Q90 candidate batch added

- Added Q81–Q90 as ten page-matched candidate records in the offline question bank. Pages: Q81–Q84 original PDF p.18; Q85–Q89 p.19; Q90 p.20.
- RPSC official model key options: 81=1 Punjab, 82=4 Jaipur Military Station, 83=2 Lok Bandhu, 84=1 Skeet, 85=2 A/B/C constituencies, 86=1 Railway Stadium Jaipur, 87=4 98.39%, 88=2 Yoga for Self and Society, 89=1 35–33, 90=2 Sonali Suthar.
- The new file has Hindi questions/options/answers/explanations, original English provenance/options, page references, source digest and existing catalogue mappings. It is registered in `pubspec.yaml` and the offline loader; tests and tracker are updated.
- Independent source checks support Q82 (Ministry of Defence/PIB, 26 June 2024), Q88 (WHO/UN), and Q90 (Sahitya Akademi 2024 Yuva Puraskar list). Event records still require review for Q81, Q83, Q85–Q87 and Q89.
- Q81–Q90 are still `NEEDS_REVIEW` and candidate-only; no live database or student quiz/Previous Exam write.
- Current SR-26 contiguous question appearances in local offline candidate files: Q1–Q90 (90 of 100).

**NEXT:** finish Q91–Q100, then independently audit the complete 100-question SR-26 paper before moving to SR-27.

---

## 2026-12-25 — SR-26 Q71–Q80 imported into local candidate bank

- Added the seventh and eighth ten-question SR-26 candidate batches, bringing the sequential offline candidate range to **Q1–Q80 (80/100)**. The new Q71–Q80 file is registered in pubspec and the Flutter candidate loader, and a data regression test checks exact order, model-key option numbers, four options, Hindi explanations, page provenance and review-only status.
- Q71–Q74 are on original PDF page 16; Q75–Q79 on page 17; Q80 on page 18. RPSC official model key options are Q71=2, Q72=3, Q73=1, Q74=1, Q75=1, Q76=4, Q77=1, Q78=2, Q79=4, Q80=3.
- Existing taxonomy mappings include disability employment, RIICO industrial park, rural food/welfare scheme, agro-processing policy, livestock, national sustainable agriculture, export commodities, investment promotion, solar energy and social welfare.
- Q80 is retained with a primary Aastha Card scheme-notification lookup flag; do not promote until that source review is complete.
- Tracker updated through Q80. All entries remain `NEEDS_REVIEW` and candidate-only; no production database or learner-visible Previous Exam/Quiz write.

**NEXT:** SR-26 Q81–Q90, then Q91–Q100. Do not jump to SR-27 before SR-26 is fully covered.

---

## 2026-12-25 — extraction completed; SR-26 candidate import now Q1–Q70

- Correction to the older status at the top of this file: the ten-source extraction workflow **#51726716554** completed successfully. Artifact `gk-20-dec-sr-26-to-35-page-extraction` (artifact ID `17825334742`, downloaded size approximately 71 MiB; ZIP SHA-256 `d2bb5738943877ea9e89fcf61847b34d9f8081e6a0058b7857ef4e827adcc1ab`) contains source page images, page index, OCR text and manifest for all ten PDFs.
- The manifest marks **SR-26 through SR-35: EXTRACTED (10/10)**. It records original PDF page counts: SR-26 24; SR-27 32; SR-28 32; SR-29 32; SR-30 24; SR-31 32; SR-32 32; SR-33 16; SR-34 24; SR-35 24. Original PDF byte SHA-256 values are recorded in `docs/sources/manual-paper-intake/raw-extraction/GK_20_DEC_2026_SR26_TO_SR35/manifest.json`.
- Page-wise extracted text is persisted as `sr-26-all-pages.txt` through `sr-35-all-pages.txt` alongside `page-index.csv`. Rendered page images are in the workflow artifact under each `sr-NN/page-images/` folder.
- SR-26 identity verified from cover and official answer key: RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III), PAS-24, exam 08-09-2024, 100 questions. Model key issued 22-10-2024; final-key reconciliation is not established.
- Current SR-26 local offline candidate assets cover **Q1–Q70** in seven sequential ten-question files. Q61–Q70 newly added with Hindi and English question/options, model-key answers, explanations, PDF page references and mappings to existing subject/topic/subtopic concept IDs. The tracker has been corrected through Q70.
- New Q61–Q70 source pages: questions 61–65 on PDF page 14; 66–69 on page 15; 70 on page 16. Model key options: 61=2, 62=4, 63=1, 64=3, 65=4, 66=2, 67=3, 68=2, 69=3, 70=3.
- Q63 requires separate primary-document review on its project-financing identity; preserve the official model-key option as a review candidate, not a verified final answer.
- All candidates remain `NEEDS_REVIEW` and `CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM`; no live database write or promotion has taken place.

**NEXT:** SR-26 Q71–Q80; then Q81–Q90 and Q91–Q100. Only after all 100 SR-26 question appearances are processed should SR-27 be started. Keep paper-local IDs so repeated questions in other papers remain separate appearances.

---

## 2026-12-25 — latest exact-main validation checkpoint

- Main test-fix commit: [d1045ed](https://github.com/snchat78-svg/AI-COMP/commit/d1045ed6a17d8f241dfa9909b6ee6c9c621126a6) changes only a Flutter test assertion (String vs option-object).
- Backend [#51727163615](https://github.com/snchat78-svg/AI-COMP/actions/runs/51727163615) on that exact SHA: 790 passed, 14 warnings; API image build passed.
- Flutter [#51727163600](https://github.com/snchat78-svg/AI-COMP/actions/runs/51727163600): Dart analysis passed, mobile tests still in progress, APK build not yet reached; Firebase release gate skipped.
- Extraction [#51726716554](https://github.com/snchat78-svg/AI-COMP/actions/runs/51726716554) remains on page render/OCR; no manifest, artifact or candidate records yet. Do not infer question counts or call the source an official RPSC paper before cover/key corroboration.

**NEXT ACTION:** inspect all ten completed cover/page renders and SHA-256 manifest, then map first sequential candidate range to the source-backed official key.

---

# GK 20 Dec 2026 — SR-26 to SR-35 intake audit

## Source inventory

All ten PDF source paths below were found in the live repository tree. Git blob IDs and byte sizes are repository inventory values (not SHA-256 file hashes). The extraction workflow computes and persists SHA-256 from the actual PDF bytes.

| Series | Repository PDF path | Bytes | Git blob ID | Cover identity | Printed question total | Extraction status |
|---|---|---:|---|---|---:|---|
| SR-26 | `docs/sources/26. gk.pdf` | 1,624,698 | `3bad050f44cbf768dfd408db24902fc8892d2606` | Pending cover review | Pending | Extraction in progress |
| SR-27 | `docs/sources/27 gk .pdf` | 1,941,435 | `77ca811d0fbd52f2a19ac6ce949d72bb2ce9879a` | Pending cover review | Pending | Extraction in progress |
| SR-28 | `docs/sources/28. gk.pdf` | 1,663,803 | `989ee2f2f63875368601f9ad69b5c28577c2ab46` | Pending cover review | Pending | Extraction in progress |
| SR-29 | `docs/sources/29. gk.pdf` | 2,214,850 | `17458cb04760bc8a6be2c12a02471139e6c1d564` | Pending cover review | Pending | Extraction in progress |
| SR-30 | `docs/sources/30. gk.pdf` | 8,206,849 | `45b3a3c009d6cafcb4c337c5a3b1ad7eb7e12337` | Pending cover review | Pending | Extraction in progress |
| SR-31 | `docs/sources/31. gk.pdf` | 3,511,725 | `32d46720f90fd6ffec53199b8eb1917470b7606b` | Pending cover review | Pending | Extraction in progress |
| SR-32 | `docs/sources/32. gk.pdf` | 1,723,546 | `7bb1a9a7db130c315d491e5d8e09ab35615f26c6` | Pending cover review | Pending | Extraction in progress |
| SR-33 | `docs/sources/33. gk.pdf` | 1,020,679 | `bbc345c7d150b0874cc9d37113b1b6c7bffec1c6` | Pending cover review | Pending | Extraction in progress |
| SR-34 | `docs/sources/34. gk.pdf` | 1,260,957 | `dfc244d8a45a15fa71f1ba5d26d5569e934abb6d` | Pending cover review | Pending | Extraction in progress |
| SR-35 | `docs/sources/35. gk.pdf` | 1,511,997 | `4051c3271a5d34ca159adbd2c0ef72ff3d59ccde` | Pending cover review | Pending | Extraction in progress |

The exact repository source file SHA-256, PDF page count, embedded-text/OCR page map and per-page rendered image names will be taken from the workflow manifest, not inferred from Git blob IDs.

## Processing rules

- Use the original uploaded PDF page images and page-indexed source text. The extraction workflow creates no question records.
- Inspect every cover before recording exam identity, paper/stage, subject, date or printed question count.
- Extract all printed questions sequentially. Preserve all actual four answer options; exclude non-answer response bubbles.
- Map to the existing Hindi subject → topic → subtopic hierarchy. User-requested domains include Rajasthan/Indian GK-GS, Hindi, English, science and mathematics wherever present in the source.
- Every factual answer needs source-backed answer-key provenance when available; unresolved answers remain explicitly pending rather than guessed as verified.
- Each candidate needs Hindi question, four Hindi options, Hindi answer and question-specific Hindi explanation, original paper number, exact source PDF page, paper reference, source file hash, canonical concept ID, and NEEDS_REVIEW/candidate-only flags.
- Do not deduplicate across separate papers. A repeated question gets a distinct SR-specific ID and the exact reference/page for each paper.
- No Rajasthan one-liner coverage totals, live database records, quiz rows, verified-history rows, migration or seed are changed by this source intake.

## Current checkpoint

- Source files: 10/10 present.
- Page-wise extraction workflow: [run #51726716554](https://github.com/snchat78-svg/AI-COMP/actions/runs/51726716554).
- Backend regression workflow: [run #51726716569](https://github.com/snchat78-svg/AI-COMP/actions/runs/51726716569).
- Implemented commits: [88efa38 test correction](https://github.com/snchat78-svg/AI-COMP/commit/88efa388872c0a0350b09b018c1dbd643c4e7ea8), [8b96536 extraction workflow](https://github.com/snchat78-svg/AI-COMP/commit/8b96536e87cc68b492a17e67b5b80239975b9994).
- No SR26–35 question candidates are currently in the app assets. Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED/GATED; Phase 6.58 BLOCKED; Phase 2.2 BLOCKED.

**NEXT ACTION:** validate the extraction manifest and inspect all ten PDF covers; then begin the first contiguous candidate batch only after establishing official answer-key references and existing canonical topic mapping.
undefined
## 2026-12-25 — SR-26 Q1–Q30 candidate intake completed

- Verified cover: **RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III)**, date 08-09-2024, booklet PAS-24, 100 printed questions.
- Original source: `docs/sources/26. gk.pdf`, PDF pages 24, SHA-256 `b255a92f48be715f0fabba7ac8ce2cf087386d3096be2b4250c3fc9d8b3ef19e`.
- RPSC official MODEL answer key (issued 22-10-2024): [official PDF](https://rpsc.rajasthan.gov.in/Static/AnswerKeys/FA7674E5-7517-486A-85D6-2BCC224CABE9.pdf). This has not been independently reconciled against any later final key.
- Added 30 consecutive local Previous Paper candidate appearances, Q1–Q30, across three assets: `gk_20_dec_2026_sr26_q1_10_candidates.json`, `...sr26_q11_20_candidates.json`, `...sr26_q21_30_candidates.json`. The loader, pubspec and Flutter tests include all three batches; expected local candidate aggregate is 2,259.
- Every item has four substantive Hindi options, Hindi answer/explanation, original English stem/options, existing canonical topic/subtopic, exact original PDF page, unique SR-26 question ID, exam/paper/booklet reference, source SHA-256 and RPSC model-key provenance. The fifth OMR bubble “Question not attempted” is not treated as an answer option.
- Page locators: Q1–5 PDF p.2; Q6–10 p.3; Q11–16 p.4; Q17–22 p.5; Q23–27 p.6; Q28–30 p.7. Q31–33 were located on p.7 but not yet transcribed; Q34–100 remain sequentially pending.
- RPSC model-key option sequence Q1–Q30: **4, 1, 3, 4, 2, 4, 3, 1, 3, 1, 4, 2, 4, 4, 2, 1, 4, 4, 4, 2, 4, 2, 2, 2, 1, 4, 1, 1, 3, 2**.
- Q11 is review-flagged: the RPSC model key selects option 4 (Kapil Muni — Kartik Amavasya), but government tourism / RBSE references place the Kolayat Kapil Muni fair on Kartik Purnima and Diggi Kalyanji on Shravan Amavasya; one secondary practice source disagrees with the RPSC option. The RPSC model-key answer is kept as the candidate key with independent review explicitly pending.
- Machine-readable no-omission ledger for all 100 questions: [GK_20_DEC_2026_SR26_QUESTION_TRACKER.csv](GK_20_DEC_2026_SR26_QUESTION_TRACKER.csv). It records Q1–Q30 imported, Q31–Q33 page-located but not transcribed, and Q34–Q100 not yet transcribed.
- Backend run [#51732349099](https://github.com/snchat78-svg/AI-COMP/actions/runs/51732349099) (Q1–10) and [#51732733361](https://github.com/snchat78-svg/AI-COMP/actions/runs/51732733361) (Q11–20): **790 passed, 14 warnings** each; API image build passed. Q21–30 backend [#51732992888](https://github.com/snchat78-svg/AI-COMP/actions/runs/51732992888) also succeeded. Flutter Dart analysis passed on the three source heads checked; mobile tests were still running at this checkpoint. Firebase distributable gate was skipped; no fresh APK or signed production APK is claimed.
- All 30 remain `NEEDS_REVIEW`, `CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM`, `live_database_write=false`. No live database write, migration, seed, verified-history, learner Previous Exam or Quiz promotion occurred. These are Previous Paper appearances, not the separate Rajasthan one-liner coverage totals.

**NEXT EXACT ACTION:** continue with **SR-26 Q31–Q40** from the source-page sequence (Q31–33 already located on PDF p.7), then proceed through Q100 without skipping numbers.

---

## 2026-12-25 — SR-26 Q1–Q50 import complete

- **50/100** question appearances extracted from original page images and added to the Flutter Previous Paper local candidate loader in five sequential 10-question assets: Q1–10, Q11–20, Q21–30, Q31–40 and Q41–50.
- Cover-verified exam: RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III), PAS-24, date 08-09-2024, 100 printed questions. Official RPSC MODEL key issued 22-10-2024; later final-key reconciliation has not been independently established.
- Original source PDF: `docs/sources/26. gk.pdf`, 24 pages, SHA-256 `b255a92f48be715f0fabba7ac8ce2cf087386d3096be2b4250c3fc9d8b3ef19e`.
- All 50 candidate IDs are unique (`GK20DEC26-SR-26-Q001`–`Q050`). Each item includes four substantive Hindi options, original English question/options, Hindi answer/explanation, exact page and paper reference, source SHA-256, RPSC model-key answer, and existing canonical concept. No concept IDs are missing.
- Page map: Q1–5 p.2; Q6–10 p.3; Q11–16 p.4; Q17–22 p.5; Q23–27 p.6; Q28–33 p.7; Q34–37 p.8; Q38–42 p.9; Q43–46 p.10; Q47–50 p.11.
- Q11 remains independently review-flagged because a secondary practice source conflicts with the official RPSC model key. Model-key option 4 remains in the candidate, not verified.
- Q49 explains that Rajasthan Guaranteed Delivery of Public Services Rules, 2011 rule 16(1) requires compensation payment within **30 days**, not 60 days.
- Local Previous Paper loader aggregate expected count after these records: **2,279**. The 100-question tracker below records Q1–Q50 imported, Q51–Q100 pending.
- Backend on prior exact main Q1–Q40 commit [#51734418672](https://github.com/snchat78-svg/AI-COMP/actions/runs/51734418672) passed 790 tests, 14 warnings and API container build. Backend [#51734692822](https://github.com/snchat78-svg/AI-COMP/actions/runs/51734692822) and Flutter [#51734692831](https://github.com/snchat78-svg/AI-COMP/actions/runs/51734692831) for Q41–Q50 were still in progress when logged. No new APK is claimed; the Firebase distributable gate is not satisfied.
- All 50 remain `NEEDS_REVIEW`, candidate-only, `live_database_write=false`. No live database, migration, verified-history, learner Previous Exam or Quiz promotion has happened. Rajasthan one-liner coverage data is separate and unchanged.

### Machine-readable tracker
[GK_20_DEC_2026_SR26_QUESTION_TRACKER.csv](GK_20_DEC_2026_SR26_QUESTION_TRACKER.csv) now contains 100 question-number rows: Q1–Q50 imported; Q51–Q100 not yet transcribed/imported.

**NEXT EXACT ACTION:** continue with **SR-26 Q51–Q60** from the original source PDF; keep every paper appearance separate and proceed through Q100 before switching to SR-27.

---


## 2026-12-25 — SR-28 Rajasthan GK Q1–Q19 priority batch

- Source identity: RPSC Statistical Officer (Statistics Dept.) Competitive Examination 2023 — G.K. & Others; exam date 25-02-2024; booklet SOS-32; 32 PDF pages; 150 questions; source file `docs/sources/28. gk.pdf`; SHA-256 `2ba1aa46f2b23a709287daed3088cd15d45a7998dc1b30a22806844179359143`.
- Inspected the original page images for pages 1–5. Q1–Q19 contain Rajasthan GK/GS; Q20 begins the Statistics section.
- Official RPSC FINAL answer key published 02-09-2024: `https://rpsc.rajasthan.gov.in/Static/answerkeys/582EAB3D-DC58-4454-9BF0-6F643CBDF29A.pdf`. Final-key choices Q1–Q19: **2,1,1,2,2,3,4,3,3,4,4,2,2,2,2,2,3,1,1**. No deleted marker occurs in Q1–Q19.
- Added 19 candidate appearances across `apps/mobile/assets/question_bank/gk_20_dec_2026_sr28_q1_10_candidates.json` and `...sr28_q11_19_candidates.json`. Page map: Q1–Q5 p.2; Q6–Q9 p.3; Q10–Q17 p.4; Q18–Q19 p.5. Every record has four Hindi and English answer options, Hindi answer/explanation, answer-key status, source PDF hash/page, paper/booklet identity and existing canonical concept mapping.
- Subject/topic mapping coverage: Rajasthan Geography (Mahi basin, drainage, rainfall, soils, Aravalli peaks, vegetation, crops, conservation reserve, Thar/desertification, Census, livestock); Rajasthan Economy (irrigation, power, wind, mineral mining, exporter/industry initiatives, agricultural scheme); Rajasthan Art & Culture (Musi Maharani Chhatri).
- Assets registered in pubspec/loader; regression tests added. Whole offline candidate count now expected **2,406** (2,387 + 19). Exact integration commits listed in the continuity checkpoint.
- New 150-question tracker: `GK_20_DEC_2026_SR28_QUESTION_TRACKER.csv`; rows Q1–Q19 = candidate-added review-only; Q20–Q150 = deferred until global Rajasthan/Indian GK sweep is complete. Official-key deleted questions remain labelled for later source audit.
- All candidates review-only; no live DB, learner Previous Exam/Quiz publish, seed or migration.

**NEXT:** identify SR-29 from its cover; inspect all relevant question pages; extract Rajasthan GK/GS and Indian GK first through SR-35. Then Hindi, English, Mathematics and Science, then return to remaining Statistics/subject sections in source order.


## 2026-12-25 — SR-29 Rajasthan GK/GS priority stage through Q119

- Source: `docs/sources/29. gk.pdf`; RPSC Revenue Officer Grade-II & Executive Officer Grade-IV Competitive Re-Exam 2022, Local Self Government Department, exam date 23-03-2025, ORE-25, 120 questions, 32 pages, SHA-256 `b5d3be63b830be18773226f93f80fee2a4cde2bf329c9fa10e48136ff65a3f3f`.
- Answer source: RPSC Official FINAL key published 22-07-2025, `https://rpsc.rajasthan.gov.in/Static/AnswerKeys/DA8E329E-8CE9-483A-9D46-A11C3032F7FD.pdf`.
- Processed 89 Rajasthan GK/GS candidate items: Q1–42, Q44, Q46, Q48–50, Q52, Q59, Q64–65, Q67–70, Q81–110, Q114–116 and Q119. Every record carries four substantive Hindi/English choices, final-key option number, Hindi explanation, original page, source hash and canonical topic/subtopic. All remain review-only.
- Q81–Q110 are municipality act/local self-government content from original PDF pages 22–28. New taxonomy ID: `catalog.rajasthan_polity_and_administration_local_self_government_rajasthan_municipalities_act_2009`. Added Q114–Q116 state-specific urban schemes and Q119 Rajasthan's DAY-NULM implementation context.
- Q54 is deleted by the RPSC final key (*); preserved with complete stem and four choices in the excluded audit record, not loaded as a valid MCQ.
- Deferred to Indian GK/national-stage sweep: Q43,45,47,51,53,55–58,60–63,66,71–80,111–113,117,118,120. These are tracked as deferred, not silently dropped.
- Tracker `GK_20_DEC_2026_SR29_QUESTION_TRACKER.csv` now has 120 question-number rows: 89 candidate-added, 1 excluded-deleted, 30 deferred. No unreadable question was skipped in this batch.
- Offline Flutter candidate bank total expected: 2,495. Assets registered in pubspec and loader; tests cover all four new SR-29 batches and global unique count. All records still `NEEDS_REVIEW`/candidate-only/`live_database_write=false`.
- Relevant integration commits: pubspec `5aa55946312b13781ee588e8429333be27f6f81a`; offline loader `a949dd5b50968c6affb16f5e4f37a4d132f0abc3`; test/count `047f17ad89e5ee60420e36dd072585a9c3822d71`; tracker `ccdf1acb2b7f28cbeda3d9693a2fa0d5dff508fe`.

**NEXT:** perform SR-30 cover verification and page-image extraction, Rajasthan GK/GS first. Continue global Rajasthan-first sweep through SR-35 before processing the SR-29 deferred Indian GK questions.


## 2026-12-25 — SR-30 Rajasthan GK/GS priority intake (24 candidates)

- Source: docs/sources/30. gk.pdf; RPSC Senior Teacher (Secondary Education Dept.) Comp. Exam 2022, General Knowledge (Paper-I, Group-B), booklet STB-22, paper code OB, exam date 30-07-2023, 100 questions, 24 PDF pages; source SHA-256 6799174efaa1111b1f5472e657ea611269f0425b3ad145f199004582b393564c.
- Official Group-B final key published 29-02-2024: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/CB023630-267E-42B4-A3B4-84AC5F87CC20.pdf.
- Added 24 Rajasthan GK/GS candidates: Q1–Q9, Q13–Q15, Q17–Q23, Q25–Q28, Q33. Topics include Rajasthan folk deities, painting, festivals, integration, tribes, dialects, state administration, RPSC, HRC, local government, current affairs, animal insurance, industry recognition and sportspersons.
- Q10 (Governor's ordinance approval) and Q16 (11th Schedule) classified as Indian GK and deferred. Official final-key deletions Q11, Q12, Q24 are separately preserved in excluded_questions. Q49, Q94 and Q100 also have '*' in the final key and are marked for later category-stage audit.
- Assets: Q1–9 (c836aab), Q13–15 (b0b08f1), Q17–23 (d077e3e), Q25–28 (968f8ed) and Q33 (85c7b6c). Registered in pubspec and offline loader. New concept mappings all validated; tests assert 24 items, expected keys/pages/options/explanations/deletion audit. Global expected count now 2,519.
- New 100-row tracker GK_20_DEC_2026_SR30_QUESTION_TRACKER.csv; 24 Rajasthan candidates, 3 Rajasthan-deleted items, Indian/world GK deferred, rest of paper section to be categorized on later pass.
- Candidate-only, NEEDS_REVIEW, live_database_write=false. No student-facing import or live database write.

**NEXT:** continue SR-31 Rajasthan GK/GS first; complete the SR-26–SR-35 Rajasthan GK/GS sweep before processing deferred Indian GK, then move to Hindi/English/Math/Science.
