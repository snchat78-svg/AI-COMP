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

## Initial SR-16 Q1–Q10 review — 2026-12-24

Scope is deliberately limited to comparing the ten candidate stems/options and PDF-page locators with the preserved OCR text extracted from the source PDF. This is **not** a page-image sign-off; image-level proofreading and independent content approval remain open.

- Source locator check: Q1–Q4 → PDF p.2; Q5–Q7 → p.3; Q8–Q9 → p.4; Q10 → p.5. Candidate records carry those same page numbers.
- **Page-image proof completed for SR-16 Q1–Q40:** inspected the rendered original pages p.2–p.15 from extraction artifact #17741757643 and visually compared every Hindi stem and four-option set with the bundled candidate records. All 40 stems/options and all candidate PDF page locators match the rendered source pages; no omission or transcription/option mismatch was found in this pass. PDF p.1 is the booklet instruction/cover page and p.16 is blank. Tracker `transcription_status` is updated for all 40 SR-16 rows to `PDF_IMAGE_VISUAL_MATCHED_Q_TEXT_AND_FOUR_OPTIONS; PAGE_LOCATOR_MATCHED; HUMAN_FACT_AND_EXPLANATION_REVIEW_PENDING`. This is a transcription/page-locator pass only—not content, answer-explanation or topic approval.
- The direct RPSC model key dated 09-12-2025 gives Q1–Q10 option sequence **2, 2, 4, 1, 3, 3, 3, 1, 4, 4**. The ten candidate `model_key_option_number` values match this sequence. This is a MODEL key, not a final-key approval.
- Source page/question map visually checked: p.2 Q1–Q4; p.3 Q5–Q7; p.4 Q8–Q9; p.5 Q10–Q12; p.6 Q13–Q15; p.7 Q16–Q18; p.8 Q19–Q22; p.9 Q23–Q24; p.10 Q25–Q28; p.11 Q29–Q30; p.12 Q31–Q33; p.13 Q34–Q36; p.14 Q37–Q38; p.15 Q39–Q40.
- Q1: Hindwi's catalogue attributes *द्रौपदी-विनय* to रामनाथ कविया. Current explanation is only a minimal answer restatement and should be improved before approval.
- Q6: RPSC's model key gives option 3 (जयपुर). Several exam-preparation pages give option 2 (अजमेर), while GKToday reproduces option 3 (जयपुर); a RISE Civil Services history note also says Ajmer but distinguishes the Rajputana Deshi Rajya Lok Parishad from the Rajputana Provincial Sabha. Preserve the RPSC model-key option as the source-key answer, but require a reliable primary historical reference or any RPSC final key before content approval.
- Q7: secondary Rajasthan-history references place the देश-हितैषिणी सभा at उदयपुर on 2 July 1877 under महाराणा सज्जन सिंह. Current answer option 3 aligns, but its explanation is generic and should be replaced with the date/place/purpose context after source review.
- Q8: RPSC's model key gives option 1 (both statements incorrect). A specialist secondary history note flags the Khadlai Ashram attribution and distinguishes it from related Bagar Seva Mandir / anti-liquor work. The founder and the exact objective in statement (B) need primary-source reconciliation; do not treat the model-key match as historical verification.
- Q3, Q6, Q7, Q8 and Q10 currently have generic or insufficiently explanatory draft rationales. These remain explanation-review items; no approval was applied.
- No candidate JSON, answer, topic mapping, review status or learner/Quiz data was changed during this check. All ten remain `NEEDS_REVIEW`.

References checked:
- RPSC Agriculture Department Exam 2024 Paper-I GK model key: https://rpsc.rajasthan.gov.in/Static/AnswerKeys/41B1C02B-4748-4E32-BE1E-DBDC71A5D71F.pdf
- Additional Q6 cross-check (Jaipur vs Ajmer): https://www.gktoday.in/question/where-was-the-headquarters-of-the-rajputana-provincial-organisation-of-the-all-india-states-peoples-conference-531252 and https://risecivils.com/content/ras/prelims/rajasthan-history/praja-mandal-movements-and-quit-india/en/
- Academic historical context for Desh Hitais hini Sabha (Udaipur, 02-07-1877, marriage reform and polygamy): https://www.ijirset.com/upload/2013/december/102_Role.pdf
- *द्रौपदी-विनय* attribution: https://www.hindwi.org/khand-kavya/draupadi-winay-raamnath-kaviya-khand-kavya
- देश-हितैषिणी सभा context: https://ignitebitacademy.co.in/rbse-books/raj-adhyayan-2/004-social-reforms-and-eradication-of-evil-practices-in-rajastha
- Q6 conflicting secondary answers: https://rajrevision.pages.dev/rpsc/agriculture/Agriculture-DepttExam-2024/read and https://zonetech.in/question-answer/where-was-the-headquarters-of-%27rajputana-prantiya-sabha%27-established--c19f633ff5d8
- Khadlai Ashram attribution caveat: https://risecivils.com/content/ras/prelims/rajasthan-history/tribal-movements/
## SR-16 explanation and taxonomy triage — 2026-12-24

- A deterministic scan of the 40 Hindi explanation drafts initially identified 26 fallback/template explanations. Two were then upgraded with source-specific reasoning: Q7 now records the date, place, presiding ruler and social-reform purpose of the Desh Hitaishini Sabha; Q13 explains all four folk-song matches. **24/40** explanations still rely on broad fallback/template reasoning: Q1, Q6, Q8, Q10, Q11, Q15, Q17, Q19–Q21, Q24–Q29, Q31–Q35 and Q38–Q40. Some other explanations may still need factual strengthening even if they do not match a fallback phrase.
- Priority explanation flags: Q6/Q7 need the specific organization/sabha context; Q8 must explain why each Khadlai Ashram statement is judged right/wrong; Q10 must explain each Maharana Pratap alliance statement; Q13 and Q24 need the actual folk-song/physiographic matches rather than a generic matching heuristic; Q34 needs the specific Rajasthan BESS allocation context rather than a statement-combination heuristic.
- Initial taxonomy triage flags Q6 (AISPC/Rajputana Provincial Sabha currently sits under press/literature awareness), Q7 (Desh Hitaishini Sabha is a general social-reform association, not specifically Arya Samaj), Q10 (Maharana Pratap's alliance deserves a Mewar resistance/coalition concept rather than an early-invasion label), Q17 (southernmost physical feature needs a more exact physiographic subtopic), Q22 (PLFS unemployment may fit employment/labour statistics better than general state planning), and Q40 (Rajasthan RERA tribunal may warrant a more precise regulatory/legal subtopic). These are review flags only; taxonomy IDs were not changed.
- No SR-16 candidate explanation, answer-key number, topic ID or learner status was changed in this triage. All 40 SR-16 rows and all 240 batch candidates remain `NEEDS_REVIEW`.
- Explanation draft updates: [script commit 6ed8473](https://github.com/snchat78-svg/AI-COMP/commit/6ed84737c79900fcf459d09817796440ed351b00) adds reproducible question-specific text for Q7 and Q13; [asset commit 421e213](https://github.com/snchat78-svg/AI-COMP/commit/421e2137f0c4656ccfc7ce942cd1e88f73c5f37b) updates those two displayed drafts. `explanation_status` remains `HINDI_DRAFT_AI_AUTHORED_NEEDS_INDEPENDENT_REVIEW`.