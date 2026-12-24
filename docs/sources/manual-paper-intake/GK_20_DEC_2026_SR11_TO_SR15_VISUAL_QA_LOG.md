# GK SR-11 to SR-15 — source-page visual QA log

## Current checkpoint — 23 December 2026

**Status: partial visual review only.** This file records completed source-page checks so later sessions can continue without repeating them. It does not approve or promote candidate questions.

## Completed batch: common Ayush GK Q1–Q10

- Scope: SR-11 (Samhita Maulik Siddhant), SR-12 (Panchkarma) and SR-15 (Kaumarbhritya), General Knowledge Q1–Q10. This is **30 paper appearances representing 10 common question stems**.
- Source PDFs already stored in `docs/sources/`; page-wise text and manifest already persisted under `docs/sources/manual-paper-intake/raw-extraction/GK_20_DEC_2026_SR11_TO_SR15/`. No source PDF was re-extracted for this QA batch.
- The rendered-page artifact came from successful extraction workflow [#51273948112](https://github.com/snchat78-svg/AI-COMP/actions/runs/51273948112), artifact [#17637517528](https://github.com/snchat78-svg/AI-COMP/actions/runs/51273948112/artifacts/17637517528). It contains the original page renders for all five PDFs (SR-11 56 pages, SR-12 52, SR-13 32, SR-14 32, SR-15 53). Artifact expiry: **30 December 2026 07:17 UTC**.
- Visually compared the Hindi stems and all four options for Q1–Q10 against PDF pages 1–4. Page sequence: Q1–Q2 p.1; Q3 spans p.1–2; Q4–Q5 p.2; Q6 spans p.2–3; Q7–Q8 p.3–4; Q9–Q10 p.4. The three paper-specific page-1 renders were separately inspected; pages 2–4 have identical rendered-image SHA-256 values across SR-11, SR-12 and SR-15, consistent with their common GK section.
- **Transcription correction found and applied:** Q9, option 3 is printed as English “Jootiyam” with Hindi **“जूतियां”** on source PDF p.4. All three app candidate assets previously stored singular “जूती”. Corrected the Hindi option text in the SR-11, SR-12 and SR-15 JSON assets. The English source-option text and keyed answer were not changed.
- SR-11 Q1–Q10 were also compared with the RPSC official final answer key dated 28-10-2026 ([official PDF](https://rpsc.rajasthan.gov.in/Static/AnswerKeys/92ADD780-8613-464A-9F34-2FB53FA174A6.pdf)). Keyed option sequence: **1, 1, 2, 1, 2, 2, 1, 3, 4, 1**. All ten candidate option numbers match this source key.
- This batch did **not** independently reconcile the SR-12 and SR-15 per-paper answer-key PDFs. Their existing answer-key status remains `RPSC_FINAL_KEY_AVAILABLE_RECONCILIATION_PENDING_2026-10-28`; do not mark those answers independently verified on the basis of the shared question text alone.
- Added a Flutter regression test that asserts Q9 option 3 is exactly “जूतियां” for SR-11, SR-12 and SR-15, and that the entries remain review-only.
- **Review boundary unchanged:** all 30 appearances remain `NEEDS_REVIEW`, candidate-only, and `live_database_write=false`. This is source-page transcription QA plus the stated SR-11 key comparison—not expert reviewer approval, verified Previous Exam import, live DB write or Quiz promotion.


## Completed batch: common Ayush GK Q11–Q20

- Scope: SR-11, SR-12 and SR-15 Q11–Q20 = **30 paper appearances / 10 common question stems**. Visually inspected original source pages 4–9, including continuation pages for Q11, Q16, Q18 and Q20. SR-11, SR-12 and SR-15 page-5 renders were inspected separately because their image bytes differ; pages 6–9 were byte-identical across the three PDFs.
- Source-faithful Hindi corrections applied to all three candidate assets and synchronized in the per-question tracker:
  - Q11: corrected the ornament name in the stem from `कन्दोरा` to source spelling `कन्दौरा`.
  - Q13: restored the four printed options exactly as `खेतों`, `बस्तियां`, `जाड़या`, `केलड़ी`; answer text now says `विकल्प 2 — बस्तियां` (the prior assets had normalized/expanded option text).
  - Q14: replaced the paraphrased stem with the source-faithful Hindi wording beginning “भील जनजाति द्वारा किए जाने वाले ‘गवरी नृत्य’…”.
  - Q15: corrected the stem verb to `मानी जाती है?` and option 4 from `लुहार` to source spelling `लौहार`.
- SR-11 Q11–Q20 were matched against the RPSC official final answer key dated 28-10-2026 ([official PDF](https://rpsc.rajasthan.gov.in/Static/AnswerKeys/92ADD780-8613-464A-9F34-2FB53FA174A6.pdf)). Option sequence **2, 2, 2, 3, 1, 2, 3, 1, 2, 1** matches the candidate values.
- SR-12 and SR-15 per-paper keys were not directly accessible for this check and remain `RPSC_FINAL_KEY_AVAILABLE_RECONCILIATION_PENDING_2026-10-28`. Do not mark their keys independently reconciled.
- Added regression tests for Q11/Q13/Q14/Q15 source text/options for all three papers, the review-only guard, and the SR-11 Q1–Q20 official-key option sequence. No review status or Quiz/learner-bank eligibility was changed.

**Review boundary:** Q1–Q20 are visually proofread for the common SR-11/12/15 set; only SR-11 Q1–Q20 have direct official final-key comparison in this session. Every record remains `NEEDS_REVIEW`, candidate-only and `live_database_write=false`.


## Completed batch: common Ayush GK Q21–Q30

- Scope: SR-11, SR-12 and SR-15 Q21–Q30 = **30 paper appearances / 10 common question stems**. Inspected source PDF pages 9–12; continuation boundaries for Q23 and Q26 were checked. Rendered pages 9–12 are byte-identical across all three source PDFs.
- Source-faithful corrections applied to all three paper-specific JSON candidate assets and synchronized in the CSV tracker:
  - Q26: corrected peak name from `सिरवासा` to printed `सिरवसा`.
  - Q29 option 3: corrected to printed `तलवाड़ा (झील) – बीकानेर (जिला)`.
  - Q30 option 1: preserved the original Hindi print `माजय`; the English option identifies it as “Mazam”. To avoid hiding the print variation while retaining identification, the answer display is `विकल्प 1 — माजय (Mazam)`, and the Hindi explanation records that the standard river name is माजम (Mazam). Do not silently normalize the source option back to `माजम`.
- SR-11 Q21–Q30 candidate option sequence matches the RPSC official final key dated 28-10-2026: **4, 2, 3, 4, 3, 2, 2, 1, 3, 1**. Combined SR-11 Q1–Q30 sequence is now covered by the regression tests.
- SR-12 and SR-15 per-paper answer keys are still not independently reconciled; their candidate key status remains reconciliation-pending. Shared paper text is not a substitute for paper-specific answer-key matching.
- Added Flutter regression coverage for Q26/Q29/Q30 exact Hindi spellings, the Q30 English “Mazam” trace, review-only guardrails and SR-11 Q21–Q30 key sequence.
- A spelling distinction is retained intentionally for Q29 option 1: the candidate uses the standard place-name `पचपदरा` while the corresponding English option spells “Pachpadra”; the source scan's Hindi letterform is not as unambiguous as the three corrected items above. This is not counted as a proven correction.

**Review boundary:** common-set Q1–Q30 are now visually proofread across SR-11/12/15 (90 paper appearances / 30 stems); direct official answer-key matching in this session is complete for SR-11 Q1–Q30 only. All 90 appearances remain `NEEDS_REVIEW`, candidate-only and `live_database_write=false`.


## Completed batch: common Ayush GK Q31–Q40

- Scope: SR-11, SR-12 and SR-15 Q31–Q40 = **30 paper appearances / 10 shared question stems**. Compared source renders for PDF pages 12–16. Pages 12–15 are byte-identical across the three PDFs. Page 16 differs later in the Ayush specialist section, but Q39–Q40's question text and options were visually checked and are the same in all three papers.
- Source corrections across the three candidate JSONs and tracker:
  - Q31: restored the printed Hindi stem `ऊपर दिए गए मानचित्र में छायांकित क्षेत्र में कौन सी जलवायु मिलती है?` and four printed choices `उप आर्द्र / अति आर्द्र / आर्द्र / अर्द्ध शुष्क`.
  - **Q31 diagram completeness fix:** the source question depends on a shaded Rajasthan climate-region map. The old candidate card had only a text/PDF-page reference and therefore could not show the map in the offline app. Cropped the map from the stored source PDF render, committed `apps/mobile/assets/question_bank/illustrations/sr11_q31_rajasthan_climate_zone.webp`, added optional `question_image_asset` handling in the local candidate model and rendered it inside the review-pending question card. Registered the WebP in `pubspec.yaml`. The same common map asset is referenced by SR-11/12/15 Q31.
  - Q32: restored the source options `मरुस्थल / अर्द्ध मरुस्थल / अरावली / हाड़ौती पठार`.
  - Q33: aligned the question and all four Hindi options to the printed source text.
  - Q34: restored the printed crop-variety stem and choice suffixes `गेहूँ की / जौ की / बाजरा की / सोयाबीन की`.
  - Q35 and Q36: aligned the Hindi stems to the printed question wording.
  - Q38 option 4: corrected `श्रीगंगानगर` to the source-printed `गंगानगर`; updated the answer display accordingly.
- SR-11 Q31–Q40 candidate option numbers match the RPSC official final key dated 28-10-2026: **1, 4, 3, 1, 1, 2, 2, 4, 3, 4**. Together with previously checked Q1–Q30, SR-11 GK Q1–Q40 now has direct final-key option comparison. A regression test locks this Q31–Q40 sequence.
- SR-12 and SR-15 per-paper final key files remain unreconciled; their candidate key status has not been promoted. The same question text/map across papers is not proof of their own answer-key correspondence.
- Regression tests cover the Q31 image path and text/options, Q38 printed district-name option, and review-only/no-live-write guard. No candidate was promoted to verified learner Previous Exam or Quiz.

**Review boundary:** common-set Q1–Q40 are visually proofread across SR-11/12/15 (120 paper appearances / 40 stems); SR-11 Q1–Q40 are matched to its official final key. SR-12 and SR-15 still require their individual key reconciliation. All remain `NEEDS_REVIEW`, candidate-only and `live_database_write=false`.



## Completed batch: SR-13 GK Q1–Q10

- Scope: SR-13 Assistant Engineer DOP (A-4/2) GK & GS; source PDF pages 2–4. Visually checked the first ten Hindi stems and all four answer choices (question paper includes a fifth “अनुत्तरित प्रश्न” response which is an exam response status, not a content answer option; candidate data retains the four substantive choices).
- The candidate page references for Q1–Q10 match PDF pages 2–4. No question is omitted from the numbered Q1–Q10 block; original question numbering and page provenance were retained.
- **Correction:** Q10 irrigation project B is printed as `कालितीर`, not `कालीतीर`. Corrected the Hindi stem and explanation in SR-13 candidate JSON and synchronized the tracker row. All other Q1–Q10 stems/options were visually consistent with source page renders; no invented question or option was introduced.
- Checked option numbers against RPSC official final answer key for Assistant Engineer (DOP A-4/2) Combined Competitive (Pre.) Exam 2024, GK & GS, exam held 28-09-2025, final key published 03-12-2025. Official PDF: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/9A96BA68-3F69-4A14-A98A-987E06BC2AC7.pdf. Q1–Q10 sequence **1, 3, 1, 2, 3, 2, 1, 3, 3, 4** exactly matches the SR-13 candidate model-key options. Added a regression assertion for this sequence and Q10 source spelling.
- Confirmed all 98 SR-13 candidates already identify the same official RPSC final-key PDF URL and `RPSC_OFFICIAL_FINAL_ANSWER_KEY_2025-12-03`; no answer status was promoted.
- Review remains separate from verification: all ten rows stay `NEEDS_REVIEW`, candidate-only, `live_database_write=false`. The official option letter/number match is not expert approval of explanations or canonical topic placement.



## Completed batch: SR-13 GK Q11–Q20

- Scope: SR-13 GK Q11–Q20; visually inspected original source pages 4–7 (Q11–Q12 p.4, Q13–Q15 p.5, Q16–Q19 p.6, Q20 p.7). All ten Hindi stems and four substantive answer choices were checked against the page images; the fifth “अनुत्तरित प्रश्न” marker remains correctly excluded from the answer-option list.
- **Correction:** Q12's printed numeric options are **-1.66, 2.91, -2.09, 1.93**. The prior candidate asset omitted the minus signs on options 1 and 3. Restored both negative signs and corrected the answer display to `विकल्प 1 — -1.66`; the existing explanation already stated the negative decrease. Updated the tracker row as well.
- Checked against RPSC official final key (same official PDF used for SR-13 Q1–Q10, final key published 03-12-2025). Q11–Q20 answer-option sequence **2, 1, 4, 1, 4, 1, 4, 2, 4, 3** matches the candidate key numbers. Added a Flutter regression test for this sequence, both negative values, answer text and candidate-only guard.
- Q11, Q13–Q20 stems/options matched the visible Hindi source print in this pass; no other proven correction was made. Answers and explanations remain review pending despite official key option matching.
- All SR-13 rows remain `NEEDS_REVIEW`, candidate-only and `live_database_write=false`; no verified Previous Exam/Quiz promotion or production write occurred.



## Completed batch: SR-13 GK Q21–Q30

- Scope: SR-13 GK Q21–Q30; visually checked source PDF pages 7–10 (Q21 p.7; Q22–Q24 p.8; Q25–Q28 p.9; Q29–Q30 p.10). All ten Hindi stems and four substantive choices match the source renders; the fifth `अनुत्तरित प्रश्न` line is a no-response marker and is not represented as a substantive option.
- No new source-transcription correction was required in Q21–Q30. Candidate page locators and Hindi wording/options match the displayed original print.
- RPSC official final key sequence **3, 1, 2, 3, 1, 2, 1, 4, 3, 1** matches the SR-13 candidate model-key options. Added regression test for all ten positions and the candidate-only/no-live-write guard.
- Q11–Q20 correction already logged above: Q12 source options include `-1.66` and `-2.09`; both negative signs restored in JSON/tracker/answer display. All 20 rows across Q11–Q30 remain review pending.
- Every SR-13 row remains `NEEDS_REVIEW`, candidate-only and `live_database_write=false`. Official key match does not itself verify explanations or topic assignment.



## Completed batch: SR-13 GK Q32–Q40 (Q31 deleted)

- Scope: SR-13 Q32–Q40; visually checked source pages 11–14 (Q32 p.11, Q33–Q35 p.12, Q36–Q38 p.13, Q39–Q40 p.14). All nine source Hindi stems and four substantive answer choices match the original print; no correction was needed in this batch.
- Q31 is intentionally excluded because the RPSC final key marks Q31 as deleted (`*`). Candidate data remains correctly at 98 questions and does not contain SR-13 Q31.
- RPSC official final key Q32–Q40 option sequence **1, 3, 3, 1, 2, 2, 1, 4, 3** matches the candidate model-key sequence. Added a regression test for these nine entries and explicit Q31 exclusion.
- Q32–Q40 remain `NEEDS_REVIEW`, candidate-only and `live_database_write=false`. This page/key audit is not approval of explanations or topic mapping.



## Completed batch: SR-13 GK Q41–Q50

- Scope: SR-13 Q41–Q50; visually checked source PDF pages 14–17 (Q41 p.14, Q42–Q44 p.15, Q45–Q49 p.16, Q50 p.17). All ten Hindi stems and four substantive choices match the original pages; paper's fifth “अनुत्तरित प्रश्न” response is not a substantive MCQ option.
- No question-stem/option transcription correction was required in Q41–Q50. Candidate page references remain as shown above.
- Found and corrected a non-transcription explanation contradiction in Q43. The old explanation said “A,C,D” but then incorrectly claimed the final key counted only A,C. UNESCO World Heritage Centre's official records establish that Gagron, Ranthambore, Kumbhalgarh and Jaisalmer are members of “Hill Forts of Rajasthan”; Jaipur City and Jantar Mantar are separately listed UNESCO properties. The explanation now correctly supports option 3 (A,C,D), with links to official UNESCO pages: https://whc.unesco.org/en/list/247/, https://whc.unesco.org/en/list/1605/, https://whc.unesco.org/en/list/1338/.
- Matched Q41–Q50 model-key numbers against RPSC official final key (03-12-2025): **4, 3, 3, 4, 1, 1, 2, 2, 4, 2**. All ten match. Added Flutter regression test for the key sequence and Q43 explanation's inclusion of Kumbhalgarh/Jaisalmer and Jantar Mantar, and absence of contradictory text.
- All ten candidates remain `NEEDS_REVIEW`, candidate-only and `live_database_write=false`; no live write or learner-bank/Quiz promotion.



## Completed batch: SR-13 GK Q51–Q60

- Scope: SR-13 Q51–Q60; visually inspected original source PDF pages 17–19 (Q51–Q53 p.17, Q54–Q57 p.18, Q58–Q60 p.19). All ten stems and four substantive options were compared with source-page images; fifth “अनुत्तरित प्रश्न” response marker is not treated as an answer choice.
- **Source correction Q54:** stem wording is `में दीर्घकालिक शोथ` (candidate previously had `दीर्घकाली शोथ`); option 1 is printed `वुचेरेरिया बैंक्रॉफ्टाई` (candidate had `वूचेरेरिया बैंक्रोफ्टाई`). Corrected question, option, answer display and explanation in SR-13 JSON; synchronized Q54 tracker row.
- Other Q51–Q53 and Q55–Q60 Hindi question stems/options and page references matched the source images; no further text corrections were needed.
- RPSC official final key Q51–Q60 sequence **1, 4, 3, 1, 2, 3, 1, 1, 4, 2** matches all candidate model keys. Added Flutter regression assertion for the sequence and Q54 source spelling; all rows remain review-only.
- Full candidate status remains `NEEDS_REVIEW`, candidate-only and `live_database_write=false`; no promoted Previous Exam/Quiz or live database write.


## Completed batch: SR-13 GK Q61–Q70

- Scope: SR-13 Q61–Q70; visually inspected source PDF pages 19–22 (Q61 p.19, Q62–Q63 p.20, Q64–Q67 p.21, Q68–Q70 p.22). All ten Hindi stems, four substantive answer choices and page locators matched original source scans; no new stem/option transcription fixes were needed.
- Corrected two contradictory explanations:
  - Q66 answer is **12.02%**; the prior explanation incorrectly said 10.02%. Rajasthan Government Economic Review 2024–25 reports current-price GSDP growth of 12.02% for 2024–25. Corrected Hindi explanation and embedded the Finance Department's official source link: https://finance.rajasthan.gov.in/docs/budget/statebudget/2025-2026/EconomicReviewE.pdf#page=38.
  - Q69 answer is **रेनू यादव** for Rajasthan Under-23 women's team. Prior explanation's final clause incorrectly named Deepali Sharma; the 1-Aug-2025 team-staff report identifies Renu Yadav as U-23 head coach and Deepali Sharma as U-15 head coach. Corrected the explanation and added the contemporary report link: https://epaper.rashtradoot.com/uploads/newspaper/2347758119RDKota-1august2025.pdf#page=10.
- RPSC official final-key Q61–Q70 sequence **3, 1, 3, 4, 1, 2, 1, 1, 4, 1** matches all candidate model keys. Added regression test for the sequence and corrected Q66/Q69 explanation facts.
- All ten candidates remain `NEEDS_REVIEW`, candidate-only and `live_database_write=false`; official key match does not itself verify canonical topic placement or grant learner-bank eligibility.



## Completed batch: SR-13 GK Q51–Q60

- Scope: SR-13 Q51–Q60; visually inspected original source PDF pages 17–19 (Q51–Q53 p.17, Q54–Q57 p.18, Q58–Q60 p.19). All ten stems and four substantive options were compared with source-page images; fifth “अनुत्तरित प्रश्न” response marker is not treated as an answer choice.
- **Source correction Q54:** stem wording is `में दीर्घकालिक शोथ` (candidate previously had `दीर्घकाली शोथ`); option 1 is printed `वुचेरेरिया बैंक्रॉफ्टाई` (candidate had `वूचेरेरिया बैंक्रोफ्टाई`). Corrected question, option, answer display and explanation in SR-13 JSON; synchronized Q54 tracker row.
- Other Q51–Q53 and Q55–Q60 Hindi question stems/options and page references matched source images; no further text corrections were needed.
- RPSC official final key Q51–Q60 sequence **1, 4, 3, 1, 2, 3, 1, 1, 4, 2** matches all candidate model keys. Added Flutter regression assertion for the sequence and Q54 source spelling; all rows remain review-only.
- Full candidate status remains `NEEDS_REVIEW`, candidate-only and `live_database_write=false`; no promoted Previous Exam/Quiz or live database write.


## Completed batch: SR-13 GK Q61–Q70

- Scope: SR-13 Q61–Q70; visually inspected source PDF pages 19–22 (Q61 p.19, Q62–Q63 p.20, Q64–Q67 p.21, Q68–Q70 p.22). All ten Hindi stems, four substantive answer choices and page locators matched original source scans; no new stem/option transcription fixes were needed.
- Corrected two contradictory explanations:
  - Q66 answer is **12.02%**; the prior explanation incorrectly said 10.02%. Rajasthan Government Economic Review 2024–25 reports current-price GSDP growth of 12.02% for 2024–25. Corrected Hindi explanation and embedded Finance Department source: https://finance.rajasthan.gov.in/docs/budget/statebudget/2025-2026/EconomicReviewE.pdf#page=38.
  - Q69 answer is **रेनू यादव** for Rajasthan Under-23 women's team. Prior explanation's final clause incorrectly named Deepali Sharma; the 1-Aug-2025 team-staff report identifies Renu Yadav as U-23 head coach and Deepali Sharma as U-15 head coach. Corrected Hindi explanation and added contemporary report: https://epaper.rashtradoot.com/uploads/newspaper/2347758119RDKota-1august2025.pdf#page=10.
- RPSC official final-key Q61–Q70 sequence **3, 1, 3, 4, 1, 2, 1, 1, 4, 1** matches all candidate model keys. Added regression test for the sequence and corrected Q66/Q69 explanation facts.
- All ten candidates remain `NEEDS_REVIEW`, candidate-only and `live_database_write=false`; official key match does not itself verify canonical topic placement or grant learner-bank eligibility.


## Completed batch: SR-13 GK Q71–Q80

- Scope: SR-13 Q71–Q80; visually checked source PDF pages 23–26 (Q71–Q73 p.23; Q74–Q76 p.24; Q77–Q79 p.25; Q80 p.26). All ten Hindi stems, four substantive choices and page locators match the original scans. Fifth `अनुत्तरित प्रश्न` is not a substantive answer choice.
- Corrected the Q73 explanation contradiction: the answer is **आई क्रिएटिव माइंड्स**, not `माय क्रिएटिव वर्ल्ड`. First India News (30-07-2025) confirms the 10th International Tourism Conference and Travel Awards were hosted by I Creative Minds: https://firstindia.co.in/news/jaipur/diya-commends-tourism-dept-on-best-cultural-destination-honour-for-rajasthan. Updated the Hindi explanation with source link.
- No question-stem/option transcription change was required in Q71–Q80. RPSC official final-key sequence **3, 3, 2, 1, 4, 1, 2, 2, 4, 3** matches candidate model-key values. Added regression test for the sequence, Q73 rationale and review-only guard.
- All ten remain `NEEDS_REVIEW`, candidate-only and `live_database_write=false`; no verified-bank or Quiz promotion/live write.



## Completed batch: SR-13 GK Q51–Q60

- Scope: SR-13 Q51–Q60; visually inspected original source PDF pages 17–19 (Q51–Q53 p.17, Q54–Q57 p.18, Q58–Q60 p.19). All ten stems and four substantive options were compared with source-page images; fifth “अनुत्तरित प्रश्न” response marker is not treated as an answer choice.
- **Source correction Q54:** stem wording is `में दीर्घकालिक शोथ` (candidate previously had `दीर्घकाली शोथ`); option 1 is printed `वुचेरेरिया बैंक्रॉफ्टाई` (candidate had `वूचेरेरिया बैंक्रोफ्टाई`). Corrected question, option, answer display and explanation in SR-13 JSON; synchronized Q54 tracker row.
- Other Q51–Q53 and Q55–Q60 Hindi question stems/options and page references matched source images; no further text corrections were needed.
- RPSC official final key Q51–Q60 sequence **1, 4, 3, 1, 2, 3, 1, 1, 4, 2** matches all candidate model keys. Added Flutter regression assertion for the sequence and Q54 source spelling; all rows remain review-only.


## Completed batch: SR-13 GK Q61–Q70

- Scope: SR-13 Q61–Q70; visually inspected source PDF pages 19–22 (Q61 p.19, Q62–Q63 p.20, Q64–Q67 p.21, Q68–Q70 p.22). All ten Hindi stems, four substantive answer choices and page locators matched original source scans; no new stem/option transcription fixes were needed.
- Corrected two contradictory explanations: Q66 answer is **12.02%**, not 10.02%; linked Rajasthan Government Economic Review 2024–25. Q69 answer is **रेनू यादव** for U-23; the previous final clause had wrongly named Deepali Sharma (U-15 coach). Corrected and linked the 01-Aug-2025 staff report.
- RPSC official final-key Q61–Q70 sequence **3, 1, 3, 4, 1, 2, 1, 1, 4, 1** matches all candidate model keys. Added tests for key sequence and corrected explanation facts.


## Completed batch: SR-13 GK Q71–Q80

- Scope: SR-13 Q71–Q80; visually checked source PDF pages 23–26 (Q71–Q73 p.23; Q74–Q76 p.24; Q77–Q79 p.25; Q80 p.26). All ten Hindi stems, four substantive choices and page locators match the original scans. Fifth `अनुत्तरित प्रश्न` is not a substantive answer choice.
- Corrected Q73 explanation contradiction: correct organizer is **आई क्रिएटिव माइंड्स**, not `माय क्रिएटिव वर्ल्ड`; First India News (30-07-2025) confirms I Creative Minds hosted the event. Updated Hindi explanation and source link.
- No stem/option transcription fixes in Q71–Q80. RPSC official key sequence **3, 3, 2, 1, 4, 1, 2, 2, 4, 3** matches all candidate keys; added regression test.


## Completed batch: SR-13 GK Q81–Q87 and Q89–Q90 (Q88 deleted)

- Scope: visually inspected original source PDF pages 26–28. Q81–Q83 p.26, Q84–Q86 p.27, and Q87/Q89/Q90 p.28. Q88 remains excluded because the RPSC final key marks it deleted (`*`).
- Hindi stems and four substantive options for the nine included questions match the source scans; no proven transcription correction was needed. The fifth `अनुत्तरित प्रश्न` response remains excluded from substantive choices.
- Official final-key sequence for Q81–Q87 and Q89–Q90 is **4, 1, 2, 3, 3, 1, 1, 1, 3** and matches candidates. Added test asserting nine rows, exact sequence, explicit absence of Q88 and review-only/no-live-write guards.
- All nine remain `NEEDS_REVIEW`, candidate-only, `live_database_write=false`; no production write or learner Previous Exam/Quiz promotion.



## Completed batch: SR-13 GK Q91–Q100 — SR-13 source-page review complete

- Scope: SR-13 Q91–Q100; visually inspected original PDF pages 29–31 (Q91–Q93 p.29, Q94–Q97 p.30, Q98–Q100 p.31). All ten Hindi stems, four substantive options and source page locators match the original paper. Fifth `अनुत्तरित प्रश्न` is not treated as a substantive answer choice.
- No stem/option transcription correction was needed in Q91–Q100. Answers and explanations were checked for internal consistency in this pass; no further mismatch found.
- RPSC official final-key sequence Q91–Q100 is **1, 3, 2, 1, 4, 4, 2, 3, 3, 3** and matches all candidate model keys. Added regression test for the sequence, full SR-13 count of 98 active candidates, deleted Q31/Q88 absence, official-key status and candidate-only/no-live-write rules.
- **SR-13 intake/page QA closure:** all 98 active GK & GS question candidates have now been visually checked against stored source page renders in sequential blocks; official final-key option numbers have been matched for every active question. The paper's deleted Q31 and Q88 remain excluded. This does not constitute independent approval of every explanation/topic mapping; candidate states remain `NEEDS_REVIEW`.



## Completed batch: SR-14 GK Q1–Q10

- Scope: SR-14 RPSC Senior Teacher (Sec. Edu. Deptt.) Competitive Examination 2025 — General Knowledge Group-C; visually checked PDF pages 2–5. Q1–Q2 p.2; Q3–Q5 p.3; Q6–Q9 p.4; Q10 p.5. All ten Hindi stems, all four substantive answer choices and page locators match the source-page renders; no transcription correction was required. The fifth printed “अनुत्तरित प्रश्न” response is an unattempted marker, not a content answer choice.
- **Official key source:** updated the SR-14 candidate asset's top-level and all 100 per-question `answer_key_url` values from the CareerPower mirror to the direct RPSC-hosted PDF: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/D6EB3123-6EC7-4532-9C35-1DF7E17D73F7.pdf. The PDF header identifies exam date **14-07-2026** and **Model Answer Key Issue Date 30-07-2026**. This is the RPSC *model* answer key, not a final answer key. Source listing and direct official PDF are confirmed by the official RPSC link surfaced via the PYQSathi source-page link; the PDF itself is hosted at rpsc.rajasthan.gov.in.
- Model-key sequence Q1–Q10 **2, 3, 4, 2, 1, 1, 3, 2, 1, 2** matches every SR-14 candidate model-key option.
- Strengthened explanations with statutory/primary references:
  - Q1: Rajasthan Panchayati Raj Act, 1994, sections 47 and 48(1): Zila Parishad meeting at least every three months; quorum one-third. India Code PDF: https://upload.indiacode.nic.in/showfile?actid=AC_RJ_83_1129_00001_00001_1563516015325&filename=complete_acts_of_panchayati_raj_1994.pdf&type=actfile.
  - Q2: Rajasthan High Court Rules, 1952, rules 21–22 (appointment of Administrative Judge and administrative business): https://hcraj.nic.in/hcraj/hcraj_admin/uploadfile/rule/Rules_of_the_High_Court_Of_Judicature_for_Rajasthan_1952176163387168.pdf.
  - Q3: Rajasthan Municipalities Act, 2009, section 55 (Executive Committee): https://www.lsg.urban.rajasthan.gov.in/content/dam/raj/udh/lsgs/lsg-jaipur/pdf/Rajasthan%20Municipal%20AcT%20English.pdf#page=31.
  - Q4: Rajasthan State Commission for Women Act, 1999, section 8(e) requires absence without leave for **three consecutive** meetings, not two: https://indiacode.ecourtsindia.com/rajasthan-state-commission-women-act-1999/section/8/.
  - Q5: Rajasthan Panchayati Raj Act, 1994 and 13-10-2026 Rajasthan Gazette notification (which recites earlier delegation notifications and authorises district collectors to appoint administrators; also describes handling resignation/replacement by a Gram Vikas Adhikari): https://egazette.servantsofknowledge.in/details/in.gazette.rajasthan_extraordinary.2026-10-13.5120373/. This is a later Gazette clarification of the delegated appointment process; it does not create a general free-standing power to dismiss administrators. Model-key answer remains only statement (I).
  - Q7: ICAR-CAZRI office order dated 11-05-2026 confirms Dr. Hanuman Sahay Jat assumed Director charge on 08-05-2026: https://www.cazri.res.in/intra/pdf/circulars/1dir3-2026.pdf.
  - Q8: PTI report dated 28-04-2026 confirms the Kunda ki Dhani/Dekla PM-KUSUM Component-C plant at 4.9 MW: https://www.moneycontrol.com/news/business/rajasthan-commissions-largest-solar-power-plant-under-pm-kusum-scheme-13902454.html.
  - Q9: RSLSA official Patron-in-Chief page identifies the Rajasthan High Court Chief Justice as Patron-in-Chief: https://rajasthan.nalsa.gov.in/patron-in-chief/.
  - Q10: Rajasthan DIPR's verified bulletin dated 28-04-2026 reports the launch of the Samadhan Saathi WhatsApp chatbot and its public-scheme information role: https://www.youtube.com/watch?v=d3gjs_NL4zY.
- Q6 answer “सीकर” is retained from the RPSC model key. **Independent hometown verification remains unresolved:** this pass did not locate a reliable primary government bio/order confirming Shankar Lal Kumawat's native district. The Hindi explanation explicitly states that limitation rather than presenting an unverified independent fact.
- Updated all 100 SR-14 `answer_review_status` fields to `RPSC_MODEL_KEY_MATCHED; FINAL_KEY_RECONCILIATION_PENDING; INDEPENDENT_REVIEW_PENDING`. Candidate `answer_key_status` remains `RPSC_MODEL_ANSWER_KEY_2026-07-30`; no status has been promoted to final-key verified. Added a Flutter test for Q1–Q10 model-key order, exact model-key status, independent-review state, review-only/no-live-write guards, and the Q5/Q6/Q7/Q10 explanation safeguards.
- All ten candidates remain `NEEDS_REVIEW`, candidate-only and `live_database_write=false`. No learner Previous Exam/Quiz promotion or production DB write.

**Review boundary:** this is complete visual transcription and official *model-key* comparison for SR-14 Q1–Q10, with several fact explanations cross-checked. Q6's native-district fact and RPSC final-answer-key reconciliation remain pending.




## Completed batch: SR-14 GK Q11–Q20

- Scope: SR-14 General Knowledge Group-C; visually checked original PDF pages 5–8. Q11 p.5; Q12–Q14 p.6; Q15–Q17 p.7; Q18–Q20 p.8. All ten Hindi stems, four substantive options, and page locators matched the page images; no stem/option transcription correction was needed. The printed fifth “अनुत्तरित प्रश्न” is a no-response marker, not an MCQ content option.
- Matched the question numbers to the direct RPSC-hosted **Model Answer Key** (exam 14-07-2026; model key issued 30-07-2026). Official sequence Q11–Q20: **1, 4, 3, 2, 3, 1, 4, 2, 1, 3**. This is explicitly a model key, not a final key. Official PDF: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/D6EB3123-6EC7-4532-9C35-1DF7E17D73F7.pdf.
- Explanation strengthening/corrections:
  - Q11: kept model-key pairing (Rajasthan Oriental Research Institute, Jodhpur; Director, Rajasthan Sanskrit Academy, Jaipur), but explicitly says independent primary appointment order was not found. The government RORI page identifies the institute; secondary exam-current-affairs sources provide the pairing, but do not substitute for the original appointment notification.
  - Q12: clarified that a contemporaneous Rashtradoot report dated 11-05-2026 says **both men's and women's Kho-Kho teams received runner-up trophies**; thus statement that the men's team received the winner's trophy is incorrect. Source, e-paper p.7: https://epaper.rashtradoot.com/uploads/newspaper/2415672174RDjalore-11may2026.pdf#page=7.
  - Q13: added match detail from The Times of India (04-05-2026): Jaipur beat Ganganagar **21–19, 21–16** in the boys' final: https://timesofindia.indiatimes.com/city/jaipur/jaipur-win-both-boys-and-girls-titles-at-rajasthan-sub-junior-state-shootingball-championship-in-jodhpur/articleshow/130809666.cms.
  - Q14: retained model-key answer (Government of India and Haryana Government) but clearly states the original Budget 2026–27 paragraph was not independently retrieved/matched in this review. It links the Rajasthan Finance Department budget documents index; this fact remains model-key-only pending direct document confirmation.
  - Q15: retained Gayatri A. Rathore — Innovation from the RPSC model key; the award recipient-wise official order/list was not located, so independent primary confirmation is pending.
  - Q17: corrected/expanded explanation from the official India Justice Report 2026. Rajasthan is ranked **third** among large and mid-sized states (p.26); methodology says ranking is based on **11 indicators**, not 21 (p.18): https://indiajusticereport.org/files/IJR_Consumer%20Justice%20Report_2026_English.pdf#page=18.
  - Q18: added Royal Meteorological Society reference confirming Bora is a cold, dry katabatic wind descending toward the Adriatic, not the Caspian coast: https://www.rmets.org/metmatters/anabatic-and-katabatic-flow-metmatters-guide-mountain-winds.
  - Q20: added UN World Population Prospects 2024 source. Germany's 2024 population is listed as **84,696 thousand**: https://www.un.org/development/desa/pd/sites/www.un.org.development.desa.pd/files/files/documents/2024/Jul/wpp2024_summary_of_results_final_web.pdf#page=69.
- Added a Flutter regression test for the ten-option model-key sequence, evidence links/factual statements, model-key-only answer status, independent-review-pending caveats, and candidate-only/no-live-write restrictions.
- All 100 SR-14 candidates remain `NEEDS_REVIEW`, candidate-only, `live_database_write=false`. All have `answer_key_status=RPSC_MODEL_ANSWER_KEY_2026-07-30` and `answer_review_status=RPSC_MODEL_KEY_MATCHED; FINAL_KEY_RECONCILIATION_PENDING; INDEPENDENT_REVIEW_PENDING`. No row has been promoted to final-key verified, learner Previous Exam, or Quiz.

**Review boundary:** SR-14 Q1–Q20 now have source-page visual transcription QA and answer-number matching to the RPSC model key. Independent primary-source gaps remain for Q6 hometown, Q11 appointment, Q14 Budget detail, Q15 award recipient/category; final RPSC answer-key reconciliation remains pending.




## Completed batch: SR-14 GK Q21–Q30

- Scope: SR-14 General Knowledge Group-C; visually checked original page renders pp.8–11. Q21 p.8; Q22–Q25 p.9; Q26–Q28 p.10; Q29–Q30 p.11. All ten Hindi stems, four substantive options, and page locators match the source scans; no question/option transcription correction was required. The fifth printed "अनुत्तरित प्रश्न" is a no-response marker, not a content option.
- **Official model-key comparison:** read the original one-page RPSC PDF directly from the Commission's website. It identifies the 14-07-2026 exam and is explicitly titled **Model Answer Key**, issued 30-07-2026. Q21–Q30 sequence **2, 4, 1, 3, 2, 4, 2, 2, 4, 2** matches all ten candidate model-key options. Direct RPSC PDF: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/D6EB3123-6EC7-4532-9C35-1DF7E17D73F7.pdf. It is not a final answer key.
- Strengthened source-backed explanations:
  - Q21: explained that UNEP's published global municipal solid waste estimate is 2.1 billion tonnes in 2023, which supports the "over 2 billion tonnes" choice; UNEP projects 3.8 billion tonnes by 2050. The explanation cites the UNEP waste information page, and carefully distinguishes that published municipal-waste estimate from the paper's GEO-7 wording: https://www.unep.org/en/what-we-do/chemicals-and-pollution-action/moving-towards-zero-waste.
  - Q24: UNESCO announced Cold Desert Biosphere Reserve's inclusion in the World Network on 27-09-2025, bringing India's total to 13; the reserve is in Himachal Pradesh's Lahaul–Spiti region. UNESCO sources: https://www.unesco.org/en/articles/5th-wcbr-designates-cold-desert-indias-13th-unesco-biosphere-reserve and https://www.unesco.org/en/mab/cold-desert.
  - Q26: listed all four PM-AASHA components — PSS, PDPS, MIS and PSF — and explains why the three components named in the question are all included. Ministry of Agriculture & Farmers Welfare / PIB release, 12-08-2025: https://www.pib.gov.in/PressReleasePage.aspx?PRID=2155528&lang=2&reg=48.
  - Q27: corrected the factual explanation: Economic Survey 2025–26 gives MSME contributions as 35.4% of manufacturing, **48.58% of exports**, and 31.1% of GDP; MSMEs are the second-largest employer after agriculture. Therefore the question's ~30% export share statement is not correct. Finance Ministry / PIB, 29-01-2026: https://www.pib.gov.in/PressReleasePage.aspx?PRID=2219984&lang=1&reg=1.
  - Q28: corrected the explanation's park name to **Pavagada (पावागड़ा)**. The answer option wording was not altered because it reproduces the source paper; the explanation clarifies that Pavagada Solar Park is in Pavagada taluk, Tumakuru district, **Karnataka**, not Punjab. Official Tumakuru District Administration page: https://tumkur.nic.in/en/solar-park/.
  - Q29: Economic Survey 2025–26 confirms that the US remained the largest destination for Indian software exports in FY25 (52.9% share); Europe's share rose to 32.8% but remained smaller. It also confirms India's global commercial-services-export share increased from 2% to 4.3%, computer services exceeded two-thirds of software-services exports, and services surplus cushioned the merchandise deficit. Source: https://www.indiabudget.gov.in/economicsurvey/doc/echapter.pdf (paras 4.18, 4.20, 4.59).
  - Q30: Economic Survey 2025–26 para 7.9 gives global services FDI average as **53.5%** during 2022–24 (not 65.3%), while the four named sectors together absorbed over 88% of services FDI. Para 4.20 says FY25 total exports grew 6.1% to a record USD 825.3 billion, primarily because of services exports. Hence only statements (ii) and (iii) are correct, matching model-key option 2. Source: https://www.indiabudget.gov.in/economicsurvey/doc/echapter.pdf (paras 7.9 and 4.20).
- Added a Flutter regression test for the exact Q21–Q30 RPSC model-key sequence, model-key/final-key-pending/independent-review-pending status, review-only/no-write guards, and the source-backed Q21/Q24/Q26/Q27/Q28/Q29/Q30 facts.
- All candidates remain `NEEDS_REVIEW`, candidate-only, `live_database_write=false`; each keeps `answer_key_status=RPSC_MODEL_ANSWER_KEY_2026-07-30` and `answer_review_status=RPSC_MODEL_KEY_MATCHED; FINAL_KEY_RECONCILIATION_PENDING; INDEPENDENT_REVIEW_PENDING`. No previous-exam learner-bank or Quiz promotion, no live database write.

**Review boundary:** SR-14 Q21–Q30 text/options/page references are visually checked and option numbers match the RPSC **model** key. Independent final-key reconciliation remains pending. All SR-14 review statuses remain pending as above.




## Completed batch: SR-14 GK Q31–Q40

- Scope: SR-14 General Knowledge Group-C; visually checked original source PDF pages 12–15. Q31–Q33 p.12; Q34–Q35 p.13; Q36–Q38 p.14; Q39–Q40 p.15. All ten Hindi stems, four substantive answer choices and page locators match the original scan. No stem/option transcription change was needed. The fifth printed `अनुत्तरित प्रश्न` is a no-response marker, not a fifth substantive option.
- Matched the answer sequence **2, 3, 4, 1, 2, 3, 2, 1, 2, 1** against the direct RPSC-hosted 30-07-2026 *Model Answer Key* for exam dated 14-07-2026. All ten candidate model-key numbers match. This remains a model key, not a final key.
- **Q33 official data check:** replaced the unsourced generic explanation with the Ministry of Agriculture & Farmers Welfare's `Agricultural Statistics at a Glance 2024–25`, Table 2.14(b), page 89. Nine oilseeds' 2024–25 production: Rajasthan **9.20 million tonnes**, Madhya Pradesh **8.25 million tonnes**, Maharashtra **7.79 million tonnes**; this confirms the answer's descending order. The explanation cites the Ministry's original PDF: https://www.desagri.gov.in/wp-content/uploads/2024/11/Agricultural-Statisitcs-at-a-Glance-2024-25_%E0%A4%95%E0%A5%83%E0%A4%B7%E0%A4%BF-%E0%A4%B8%E0%A4%BE%E0%A4%82%E0%A4%96%E0%A5%8D%E0%A4%AF%E0%A4%BF%E0%A4%95%E0%A5%80-%E0%A4%8F%E0%A4%95-%E0%A4%9D%E0%A4%B2%E0%A4%95-2024%E2%80%9325.pdf#page=119 (Table 2.14(b)).
- Other explanation checks in this block: Q31 Cabinet Mission seats included General/Muslim/Sikh communities in relevant allocation; Q32 nominated Rajya Sabha members is the Irish constitutional feature; Q34 Articles 15 and 29–30 are the stated citizen-only rights while Articles 14/23–24 apply to persons; Q35 Ambedkar's 4-Nov-1948 first reading statement is correct, Madras election statement is false; Q36 CAA schedule covers Pakistan/Afghanistan/Bangladesh and specified communities; Q37 Article 57 concerns re-election eligibility; Q38 Article 37 says DPSPs are not enforceable by any court; Q39 Article 352(3) defines Union Cabinet for written advice; Q40 Tenth Schedule para 6 sends Rajya Sabha member disqualification question to the Chairman.
- Added a Flutter regression test asserting the ten model-key numbers, SR-14 model-key/final-key-pending/independent-review-pending status, Q33 source production data and the review-only/no-live-write controls.
- All ten remain `NEEDS_REVIEW`, candidate-only and `live_database_write=false`; `answer_key_status=RPSC_MODEL_ANSWER_KEY_2026-07-30`. No learner Previous Exam/Quiz promotion and no production DB write.

**Review boundary:** SR-14 Q31–Q40 stems/options/pages are visually matched, model-key numbers match, and Q33 has direct official statistical backing. The RPSC final answer key and independent reviewer/topic approval are still pending for the entire SR-14 set.




## Completed batch: SR-14 GK Q41–Q50 — source-page visual QA (24 December 2026)

- Recovered and inspected the existing page-render artifact **#17637517528** (gk-20-dec-sr-11-to-15-page-extraction, run [#51273948112](https://github.com/snchat78-svg/AI-COMP/actions/runs/51273948112)); it was still available and had not expired. No unsupported screenshot endpoint or mirror was used.
- Visually compared the Hindi stems and four substantive answer options against the original SR-14 scan: **Q41 p.15; Q42–Q45 p.16; Q46–Q49 p.17; Q50 p.18**. All ten page locators, question numbers, Hindi stems and four option texts match the rendered source pages. The printed fifth “अनुत्तरित प्रश्न” marker is not treated as a fifth content option. No transcription correction was required.
- Added primary/reference sources to the Hindi explanations for Q41 (Constitution Articles 64–65), Q42 (India Code 2023 Act s.7), Q43 (MEA original Nehru–Liaquat Agreement), Q44 (PIB UPI launch and India–Sri Lanka DPI cooperation), Q45 (official Constitution Article 139), Q48 (IGNOU development principles), Q49 (Quad Foreign Ministers' Joint Statement) and Q50 (NCBI Kohlberg overview). Q46–Q47 remain limited to the current answer/explanation draft; no unsupported independent theory claim was added.
- Candidate metadata still records RPSC's **30-07-2026 MODEL** key, not a final key. The official model-key PDF URL was attempted again in this run but was inaccessible through the supported web retrieval route; this run therefore does **not** claim a fresh key re-fetch or final-key reconciliation. Previously recorded model-key option values are preserved: **1,2,1,2,3,2,2,3,4,2**.
- Added tests/test_sr14_q41_q50_page_qa.py to guard the ten contiguous question IDs, exact source PDF pages, model-key option sequence as currently recorded, existing concept mappings, four Hindi options, source digest, and all NEEDS_REVIEW / no-live-write / not-in-learner-PYQ restrictions.
- All ten candidates remain NEEDS_REVIEW; topic mappings remain pending independent review; answer-key final reconciliation and human proofreading remain pending. No production DB write, migration, reviewer credential, verified-history promotion, Quiz promotion or learner Previous Exam publication occurred.
- Rajasthan five-subject/41-topic/244-concept hierarchy and Rajasthan one-liner coverage MD/CSV were not changed: this is a separate SR-14 national-GK paper-candidate audit, not a Rajasthan coverage-library increment.

**Next exact action:** continue **SR-14 GK Q51–Q60** from the preserved page renders, using pages 18–20 as indicated by the tracker (confirm each locator), and keep the same model-key/final-key/reviewer gates.

## Ordered continuation

1. Continue with the next untouched block, **SR-14 GK Q51–Q60**, using original-page renders. Do not revisit Q1–Q50 unless a new concrete discrepancy is found.
2. Continue Q21–Q40 for the same three papers; preserve each paper's own PDF page locator and answer-key identity even where the question pages are shared.
3. Then visually inspect SR-13 Q1–Q100 and SR-14 Q1–Q100 in sequential blocks. Keep SR-13 Q31 and Q88 excluded because the official final key deleted them.
4. Reconcile each paper's official answer key independently. SR-14 currently has a model key, not a final key.
5. Keep every candidate outside verified learner Previous Exam/Quiz until independent question transcription, answer and topic review are approved. Never change the `NEEDS_REVIEW` or no-live-write guard merely because an image batch was visually checked.

### Render-artifact continuity

The rendered images are currently available in artifact #17637517528 until its stated expiry. If continuation happens after the artifact expires, recreate **page renders only** from the repository-stored PDFs; the already persisted page-wise text, question assets and tracker do not need to be re-extracted. Record the new artifact/run ID here before continuing.
