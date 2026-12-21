## 2026-12-21 — GK 20 Dec SR1–SR4 candidate staging completed

- Added 550 source-question appearances across four supplied papers: ASO 100, Veterinary Officer 150, Lecturer Shalakya Tantra 150, Lecturer Swasthvritta 150. Each record has source ID, printed question number, PDF page, source PDF SHA-256, answer-key status and review-only guardrails.
- Candidate JSON and index are committed in [f82a337](https://github.com/snchat78-svg/AI-COMP/commit/f82a3377ac8fa9e3ad6739517c9c0b6e9ef52419): `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR1_TO_SR4_CANDIDATES.json` and `GK_20_DEC_2026_SR1_TO_SR4_QUESTION_INDEX.csv`.
- Builder run [50776209073](https://github.com/snchat78-svg/AI-COMP/actions/runs/50776209073) passed; extraction artifact [17425906254](https://github.com/snchat78-svg/AI-COMP/actions/runs/50773223320/artifacts/17425906254).
- Current explanation coverage is **80 appearance records** for shared GK Q1–40 in the two Lecturer papers. Other 470 explanations remain pending. SR-1/SR-2 remain raw OCR blocks pending visual correction, Hindi translation and four-option segmentation.
- SR-1 model key only; SR-2 final key available but Q25 deleted and the other 149 options need reconciliation; SR-3 final key covers 150; SR-4 final key covers 149 with Q139 deleted. No guessed answer is assigned to deleted questions.
- SR-5 source is still missing. Keep every new candidate review-only; no live database import, Previous Exam verified-history admission or Quiz admission.
- **Next:** proofread page images, reconcile answer keys, translate/segment SR-1/SR-2, complete Hindi answers/explanations for all eligible questions, map all papers to approved canonical topics and deduplicate repeated questions while preserving exam appearances, then add a separate review-only candidate lane to Flutter. Full audit: [GK SR1–SR5 ingestion audit](GK_20_DEC_2026_SR1_TO_SR5_INGESTION_AUDIT_2026-12-21.md).

## 2026-12-21 — GK 20 Dec SR 1–5 intake started

- Four SR PDFs are present in `docs/sources/`; SR-5 is missing from the main-branch source tree. The per-paper source list, file sizes and missing-series warning are in [the SR-series manifest](../sources/GK_20_DEC_2026_SR_SERIES_MANIFEST.csv).
- Added a page-wise Hindi/English extraction workflow and started runs [50773223320](https://github.com/snchat78-svg/AI-COMP/actions/runs/50773223320) and [50773300667](https://github.com/snchat78-svg/AI-COMP/actions/runs/50773300667). It is configured to save page text, OCR, page images and file SHA-256 evidence. At this checkpoint the job is still running; no page/question counts or answer keys are claimed yet.
- Full audit and exact handoff: [GK 20 Dec SR1–SR5 ingestion audit](GK_20_DEC_2026_SR1_TO_SR5_INGESTION_AUDIT_2026-12-21.md).
- Source filenames are not accepted as proof of RPSC or another official issuer. Cover identity and source provenance must be verified.
- Do not publish drafts, infer missing answers or weaken the official paper + matched answer-key trust gate. All extracted rows must remain candidate-only until transcription, answer/explanation and topic review are complete.
- Next: inspect all extraction pages and answer-key pages, create one structured Hindi candidate per question, deduplicate against the full existing question bank, locate the missing SR-5 PDF, then wire only review-pending records into Previous Exam.

# Previous Year Questions — text-ingestion backlog

**Updated:** 2026-12-20  
**Repository:** snchat78-svg/AI-COMP  
**Branch:** main  
**Product rule:** learner-facing PYQs must be extracted, topic-mapped Hindi text records, not direct whole-paper PDF links.

## Current source inventory

| Source paper | Candidate count | Existing content | Current limitation |
|---|---:|---|---|
| RPSC Senior Teacher (Secondary Education Department) Competitive Exam 2025, Paper-I — General Knowledge, Group-D, Booklet SST-26 / Code OD | 100 | Full Hindi question text + all four options for Q1–Q100, exam/question/page references, topic/subtopic labels and Hindi answer/solution drafts | All 100 are review-only; `canonical_concept_id` is null on all rows pending approved GK/Educational Psychology taxonomy. The official key is a model key, not final. Q100 has a flagged answer-note vs keyed-option conflict. |
| RPSC Junior Legal Officer (JDA Department) Competitive Exam 2025, Paper-IV — General Hindi and General English, Booklet LJJ-26 / Code 42 | 150 | Q1–Q75: full Hindi stems + four options. Q76–Q150: original English stems/options plus Hindi translations. All have exam/question/page references and Hindi answer notes. | All 150 are `NEEDS_REVIEW` / `CANDIDATE_ONLY`. 124 use existing canonical concepts; 26 records rely on four proposed concept IDs that still need taxonomy DB seeds/approval. Only the RPSC model key is located; final key and independent Hindi/English review remain pending. |

The two paper ledgers currently contain **250 complete text candidate records**, not 250 approved/verified PYQs. All 250 have one question stem and all four numbered content options. The JLO English section also preserves source English and provides Hindi translations. The fifth OMR bubble (Question not attempted) is intentionally not stored as a content option.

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

## JLO English-section Hindi answer text — 2026-12-20

- For Q76–Q150, each selected option now has a learner-facing Hindi answer string in `answer_in_hindi`, constructed from the corresponding Hindi option gloss and the RPSC model-key option number.
- The previous answer-key wording is retained in `answer_model_key_text_original` for audit; original English question/option text also remains intact.
- These answer strings remain provisional/model-key-derived and marked for bilingual review. They are not independently verified or final-key-confirmed.

## Mobile correction already committed on 2026-12-20

- Removed the hard-coded RSSB CET 2024 A15/A11/A17/B23 paper-PDF and answer-key-PDF fallback cards from apps/mobile/lib/screens/question_bank_screen.dart.
- Empty Previous Exam topic state now explains that questions must be extracted, mapped and answer-checked; it does not provide a whole-paper PDF as a substitute.
- Replaced the old link-opening widget test with a text-only/no-PDF-links acceptance test in apps/mobile/test/question_bank_screen_test.dart.
- This UI correction does not claim that any of the 250 candidate rows have been imported or verified.

## Completed text extraction batch — Senior Teacher Q1–Q100 (2026-12-20)

- Added `question_text_hi` and four complete `options_hi` entries for all 100 questions in `RPSC_SENIOR_TEACHER_2025_GK_GROUP_D_TOPICWISE_CANDIDATES.json`.
- Each row now carries exact exam/recruitment name, year, Paper-I, General Knowledge Group-D, printed question number and PDF page in `source_reference`.
- Existing topic/subtopic labels, candidate model-key answer and Hindi answer/solution drafts are retained. The data is still a source-backed **candidate/review dataset**, not a verified learner-facing import.
- All 100 question stems and all 100 four-option sets are marked `VISUALLY_TRANSCRIBED_NEEDS_INDEPENDENT_REVIEW`. The model-key status remains `OFFICIAL_RPSC_MODEL_KEY_CONFIRMED_MODEL_KEY_NOT_FINAL`, all candidate rows remain `NEEDS_REVIEW`, and all `canonical_concept_id` values remain null pending taxonomy approval.
- Q53 option 2 was corrected after page-image recheck. Q100 has an explicit `NEEDS_REVIEW_MODEL_KEY_OPTION_TEXT_CONFLICT` warning because its answer note does not match the current keyed option text; the key option was not silently altered.
- No live DB import, VERIFIED status, Previous Exam API admission or quiz eligibility has been granted.

## Completed text extraction batch — JLO Paper-IV Q1–Q150 (2026-12-20)

- Q1–Q75 (PDF pp.2–11): manually transcribed Hindi question stems and all four numbered content options.
- Q76–Q150 (PDF pp.12–23): preserved each original English stem and all four original English options, and added Hindi instruction/stem translations plus Hindi option glosses. English grammar examples/options are retained in source English so the tested grammar is not silently rewritten.
- Each record includes an exact RPSC JLO exam/year/Paper-IV/language/question-number/PDF-page source reference.
- Q25 option 1 (“रवाना हो जाओ”) and Q74 idiom (“तूती बोलना”) were checked against enlarged page images and corrected.
- All 150 JLO records now explicitly have `candidate_status=NEEDS_REVIEW`, `previous_year_paper_lane=CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM`, `live_database_write=false`, and full-text/options review statuses. The RPSC key remains model-only; no final key was located.
- 124 records reference existing canonical concepts; 26 records require review/seed for four proposed concepts: Hindi punctuation, Hindi अव्यय, Hindi technical terminology, and English determiners.
- No live DB import, VERIFIED status, Previous Exam API admission or quiz eligibility has been granted.

**Combined extraction count:** Senior Teacher GK Group-D Q1–Q100 (100) + JLO Paper-IV Q1–Q150 (150) = **250/250 source questions with full four-option text candidates**. All 250 remain in review-only lanes.

## 2026-12-20 — Primary/related topic mapping and offline Previous Exam navigation

- All 250 source questions are bundled in `apps/mobile/assets/question_bank/rpsc_previous_year_question_candidates.json`, with the Hindi stem, four options, source exam/year/paper/question number/PDF page, provisional model-key answer and review-only flags.
- Every row has one primary canonical concept mapping. Senior Teacher Q1–Q100 has 100/100 primary mappings; JLO Q1–Q150 uses the canonical concepts and four previously missing JLO concepts now seeded by migration. The migration also seeds 17 additional canonical topics needed for explicit cross-topic links.
- Added 32 secondary related-topic links across 27 Senior Teacher questions. The same original question can appear from a second genuinely related subtopic without duplicating its record. Example: Senior Teacher Q1 about ornaments is discoverable under both traditional dress/ornaments and ornaments/traditional crafts.
- The mobile reader filters by primary or related concept ID. Previous Exam subject list and subject topic list now merge online catalogue data with bundled local candidate subjects/topics when the live taxonomy API has not yet been migrated or cannot be reached.
- "छतरियाँ एवं स्मारक" deliberately has no candidate from these two uploaded papers. The test asserts that unrelated questions do not appear there.
- Added tests for all 250 source records, all four options, canonical primary/related IDs, English-source preservation, candidate-only status, and mobile filtering. Python tests and Docker build passed on main head `3c69e8b96b1d0ed6033fe69a03923dc0cadc08ee`; Flutter analyze passed, but two subject-navigation widget tests failed because `pumpAndSettle` waited on the new FutureBuilder spinner. Replaced the spinner with stable loading text in commit `b4b37939942f5ee848093c603227ed259e64443e`; verify new mobile CI before claiming pass.
- Subject identifiers in the newly seeded migration and candidate bundle are normalized to existing canonical subject names so the app does not create duplicate Hindi/English subject groups. Display labels still go through the Hindi label mapper.
- **Important boundary:** migration 0040 has been committed but is not applied to the live database; candidate records are not written to the verified historical question tables. All 250 stay `NEEDS_REVIEW`, all use provisional/model-key answer status, and none are test/quiz eligible. No verified-history trust gate was relaxed.

**Resume:** check CI for commit `b4b37939942f5ee848093c603227ed259e64443e`; fix any remaining navigation/render tests. Then configure and apply the taxonomy migration through the approved DB migration workflow, complete source proofread/final-key/answer adjudication, and add only fully verified questions to the existing historical paper tables/API.

## Latest completion status — 2026-12-20 (250 PYQ source records mapped and mobile offline lane wired)

- The bundled mobile candidate asset has 250/250 questions with full Hindi learner-facing stems, all four answer choices, model-key answer option, exam/year/paper/question number/PDF page/source reference, a canonical primary topic concept, and the related topic links where supported.
- Primary mapping coverage: Senior Teacher 100/100 and JLO 150/150. Candidate asset contains 107 unique primary concept IDs, 32 explicit secondary related-topic links across 27 Senior Teacher questions, and 16 normalized subject groups; all 16 display in Hindi through the label catalogue.
- Secondary topic tags are not duplicate question records: the same source question can be found from its primary topic and from a genuinely related topic. The bundle does not contain any unrelated “छतरियाँ एवं स्मारक” match; this topic remains empty for these two papers until a relevant source paper is ingested.
- Previous Exam now merges server topics with the offline candidate bundle, exposes bundled-only subjects/topics when needed, directly lists subtopics in Previous Exam mode, and renders a separate `समीक्षा लंबित` card lane with source label, all four options, original English for JLO English items and provisional model-key answer. Existing strict verified-history API remains separate.
- Backend workflow `50597364311` on commit `61149e02eba4b42f0ae79a562aade0b7df62dd4d` completed successfully: full Python test suite and API container image passed.
- Flutter workflow `50597364355` on commit `61149e02eba4b42f0ae79a562aade0b7df62dd4d` reached `flutter analyze` success and all mobile widget tests success. The release-mode test APK build was still running at the last check; artifact verification/upload had not yet run. The required Firebase-configured distribution gate was skipped because the real Firebase config secret was not available, so this is not yet a distributable production APK.
- Migration `0040_phase6_57_seed_rpsc_previous_paper_topics.sql` is committed but **not yet applied to the live database**. Candidate question rows are **not** written to the verified historical question tables/API.
- All 250 records remain `NEEDS_REVIEW`, `CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM`, and `live_database_write=false`. RPSC model keys are provisional, not final. Senior Teacher Q100 answer/explanation conflict remains flagged. No question is test/quiz eligible.
- **Next:** complete the Firebase-configured app release path and apply migration 0040 via the approved database migration workflow; then finish independent source transcription/answer review, locate final keys when available, adjudicate flagged records, and promote only fully verified questions through the existing official-source historical-question pipeline.

## Exact next checkpoint

Independently proofread all 250 extracted stems/options against the rendered page images (including the JLO English-to-Hindi glosses); resolve the Senior Teacher Q100 answer-text/key mismatch and any other answer disputes; check every answer against the original paper and a final key if RPSC issues one; approve/seed the 100 Senior Teacher GK/Educational Psychology mappings and the four proposed JLO concepts; then build the question-first learner API/UI path that returns Hindi question, options, answer and exact source label. Keep every row review-only until the content, key, taxonomy and independent-review gates pass.
