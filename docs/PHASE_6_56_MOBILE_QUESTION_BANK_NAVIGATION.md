## 2026-12-24 — SR16–SR18: 240 Hindi Previous Paper candidates topic-mapped

- Source PDFs inspected and extracted page by page. Source identity and hashes are recorded in `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR16_TO_SR18_IMPORT_AUDIT.md`; extraction text, source manifest, per-page index and rendered-image artifact are preserved under `docs/sources/manual-paper-intake/raw-extraction/GK_20_DEC_2026_SR16_TO_SR18/`.
- **SR-16:** RPSC Agriculture Department Exam 2024, Paper-I GK, paper 00 / booklet DAG-25, 12-10-2025, PDF 16 pages, Q1–Q40 (40).
- **SR-17:** RPSC Senior Teacher 2025, Paper-I GK Group-B, paper OB / booklet SST-26, 13-07-2026, PDF 32 pages, Q1–Q100 (100).
- **SR-18:** RPSC Sub-Inspector / Platoon Commander 2025, Paper-II GK & GS, paper 03 / booklet IHS-26, 05-04-2026, PDF 32 pages, Q1–Q100 (100).
- Added **240** Hindi four-option candidate rows with paper-specific question number, PDF page, source PDF/hash/URL, answer-key URL/status, canonical subject/topic/subtopic, Hindi answer and explanation draft. Full 240-row no-omission tracker: `GK_20_DEC_2026_SR16_TO_SR18_QUESTION_TRACKER.csv`. Question-number continuity and per-question key-option/reference comparisons are hard-checked by the builder workflow.
- Candidate assets are bundled in `pubspec.yaml`, loaded by `LocalPreviousPaperCandidates`, and visible in the existing Previous Exam topic/subtopic route as review-pending cards. Canonical catalogue now includes two additional Education Psychology and two International Relations subtopics; no duplicate question store or schema migration was added.
- Builder workflow [#51526603701](https://github.com/snchat78-svg/AI-COMP/actions/runs/51526603701) succeeded after the explanation-prefix correction. Final 40/100/100 assets have zero generic “सामान्य अध्ययन — अन्य” mappings and automated inspection found no repeated “है। है।” / “हैं। है।” explanation prefix.
- Exact-main backend workflow [#51526749191](https://github.com/snchat78-svg/AI-COMP/actions/runs/51526749191): pytest and API image build **SUCCESS**. Exact-main Flutter workflow [#51526749089](https://github.com/snchat78-svg/AI-COMP/actions/runs/51526749089): Dart analysis **PASS**; mobile tests were **IN_PROGRESS** at this checkpoint. Release build/artifact not yet confirmed. Real Firebase distributable-config gate was skipped, so no Firebase-configured distributable APK is claimed.
- All 240 records remain `NEEDS_REVIEW`, candidate-only; SR-16 has an RPSC-hosted model key, SR-17 and SR-18 have reproduced copies of RPSC model keys. Question transcription, explanation and topic mapping require independent human proofread; no final-key/VERIFIED/Quiz promotion, production DB write or migration occurred.

**NEXT ACTION:** verify exact-main Flutter mobile test and release APK steps. Fix only a confirmed test failure. Then page-image proofread all 240 Hindi stems/options in question order, independently review explanations/topic mappings, and reconcile any final keys before approval.

## 2026-12-24 — SR11–SR15 Previous Exam review-status clarity

- UI copy commit: [c0a2618ab54a25d128d9d7bf616b558df64fef12](https://github.com/snchat78-svg/AI-COMP/commit/c0a2618ab54a25d128d9d7bf616b558df64fef12). The Previous Exam subject/topic screen now explicitly explains that source-based items are visible as **समीक्षा लंबित** and must not be treated as verified or Quiz-eligible until independent topic review and any required final-key reconciliation are complete.
- Extended real-asset navigation regression test: [e83cd93c3bf58fc0c9c8927adb0661ebca04912b](https://github.com/snchat78-svg/AI-COMP/commit/e83cd93c3bf58fc0c9c8927adb0661ebca04912b). The test checks that this honest status guidance appears before opening the real mapped subtopics for SR-11 Q1, SR-12 Q1, SR-13 Q14, SR-14 Q4 and SR-15 Q1; the detail view must display the source-linked card, answer option and Hindi explanation without labeling it verified.
- Exact code/test workflows: Flutter [#51509784438](https://github.com/snchat78-svg/AI-COMP/actions/runs/51509784438) and backend [#51509784252](https://github.com/snchat78-svg/AI-COMP/actions/runs/51509784252) are **IN_PROGRESS** on test head `e83cd93c3bf58fc0c9c8927adb0661ebca04912b`. Do not claim the new widget test or a fresh APK passed until exact results are available.
- Candidate scope remains **318 paper appearances / 238 distinct stems**, all `NEEDS_REVIEW`; no human review, VERIFIED/Previous Exam approval, quiz admission, production DB write or migration occurred.

**NEXT ACTION:** verify the exact code/test workflows above and the fresh APK artifact if the release build and upload steps succeed. Keep every paper appearance under its mapped canonical subject/topic/subtopic and preserve the review-only boundary.

## 2026-12-24 — SR11–SR15 real-candidate topic navigation check

- Starting main HEAD: `70f711143449c71b3507463b70fbe3291071d705`; test-only commit: [bd6ff9118847f8a535aec74923eff6b543886b73](https://github.com/snchat78-svg/AI-COMP/commit/bd6ff9118847f8a535aec74923eff6b543886b73).
- Confirmed the app already wires local SR-11, SR-12, SR-13, SR-14 and SR-15 candidate assets into `LocalPreviousPaperCandidates`. `PreviousExamSubjectsScreen` merges local candidate subjects; `QuestionBankScreen(previousPapersOnly: true)` builds the chapter/subtopic list from canonical subject/topic/subtopic fields; the detail view filters candidates by canonical `concept_id` (including declared related concept IDs) and renders the Hindi question, four options, provisional/final-key boundary, answer and explanation in a visibly review-pending card.
- Added a Flutter widget regression test using actual asset records SR-11 Q1, SR-12 Q1, SR-13 Q14, SR-14 Q4 and SR-15 Q1. It opens each candidate through its mapped subject → topic → subtopic route and asserts the paper-specific candidate card, Hindi answer and explanation appear; it also asserts the item is not presented as a verified answer.
- Exact-HEAD checks are running on the test commit: Flutter mobile workflow [#51509414236](https://github.com/snchat78-svg/AI-COMP/actions/runs/51509414236) and backend workflow [#51509414240](https://github.com/snchat78-svg/AI-COMP/actions/runs/51509414240). No pass/fail or APK artifact is claimed until those runs finish.
- Scope was deliberately limited to navigation regression coverage. The 318 SR-11–SR-15 source-paper appearances remain `NEEDS_REVIEW` and candidate-only; no answer-key approval, independent human review, VERIFIED/Previous Exam publication, quiz admission, live database write or migration was performed.

**NEXT ACTION:** verify both exact-HEAD Actions runs. If the new widget test fails, fix only the failing navigation/assertion and rerun. Once Flutter analysis/tests and the release build are confirmed, record the exact artifact/commit. Keep Phase 6.56 active and do not use Phase 6.57 taxonomy migration as a shortcut around the independent-review gate.

## 2026-12-13 — Phase 6.56 Batch 26 p.63 child-ornament completion

- Added `RAC-DRESS-063–064` within the existing Traditional Dress & Ornaments concept: children's common ornaments (hansuli, kade, moti/loong) and the term `kaddulya`, from official RBSE searchable text immediately before the printed p.63 footer.
- Batch 26 now contains 64 candidates. Global offline bundle is 1,481 unique candidates; parallel-subject asset 907; Art & Culture 297; coverage ledger references 1,482. All items remain NEEDS_REVIEW.
- The p.63 footer follows the children's common-ornament paragraph. The later najarya and solid-gold murki statements are on printed p.64 and remain out of scope.
- Page-image/independent-review acceptance is still blocked. Screenshot and download attempts yielded no rendered page images. Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58/2.2 BLOCKED. Batch 27 remains gated.
- Next: continue supported access attempts for official RBSE pp.59–63 images, then independently review all 64 candidates and topic completeness.

## 2026-12-11 — Latest main restart: 17 direct Chambal questions + 35 low-depth increment

- **Repository/branch:** `snchat78-svg/AI-COMP` / `main`. Chambal asset commit [b39af7b](https://github.com/snchat78-svg/AI-COMP/commit/b39af7b020d9541ee7babca6dc41b64cb09d83c0); Flutter offline loader/test sync commits [c0963c2](https://github.com/snchat78-svg/AI-COMP/commit/c0963c2b367130975e627e2b873b03f98e27f65d) and [f1205c2](https://github.com/snchat78-svg/AI-COMP/commit/f1205c2c1148f5a23abac58dd21121bde271fa3b).
- **New Chambal coverage:** 17 direct Hindi Q&A rows under the pre-existing concept `catalog.rajasthan_geography_rivers_and_drainage_chambal_river`: `RGEO-CHM-001–011` from Central Water Commission 2024 *Assessment of Water Resources of India*, printed p.12 §3.1; `RGEO-CHM-TUR-001–006` from Rajasthan Tourism’s Kota page. The CWC printed page was visually inspected. Topic note [Chambal River](study-notes/rajasthan-geography/chambal-river.md) and full source/QA audit [here](study-notes/RAJASTHAN_CHAMBAL_RIVER_INCREMENT_2026-12-11.md). All 17 remain `NEEDS_REVIEW`.
- **35-question supplementary increment remains:** nine low-depth existing concepts in Geography, Economy and Art & Culture; asset commit [edc2f55](https://github.com/snchat78-svg/AI-COMP/commit/edc2f5537abaf7c677e0a897cad71a9631c21e5f); audit [35-question increment](study-notes/RAJASTHAN_LOW_DEPTH_PARALLEL_INCREMENT_2026-12-11.md).
- **Current offline totals:** 1,367 unique candidates (399 + 156 + 812). Subject totals: History 555, Geography 192, Polity & Administration 201, Art & Culture 273, Economy 146. Direct rows in 136/137 concepts; Saints & Sects is the only concept with no direct or related reference. Direct-depth distribution: 0=1, 1–4=21, 5–9=84, 10–19=23, 20+=8. CSV references=1,368 because the existing Banas candidate carries one related Chambal reference in addition to the 1,367 unique rows. Chambal CSV count is 18 = 17 direct + 1 related.
- **Integrity:** ID and exact-normalized-stem checks return 0 collisions. CSV corrected in [ba7b379](https://github.com/snchat78-svg/AI-COMP/commit/ba7b37943460b26f05d9a82c17d2ee24da9dab2e); backend regression tests and a Dewair hash correction are in [f4f6556](https://github.com/snchat78-svg/AI-COMP/commit/f4f65561f676a7233b5dd7452781c961263d3d58) and [cac50bc](https://github.com/snchat78-svg/AI-COMP/commit/cac50bc75705c6f3957e245bf95b24185208318c).
- **CI:** Backend exact-head run [48778288049](https://github.com/snchat78-svg/AI-COMP/actions/runs/48778288049) passed pytest and API container image. Latest Flutter run [48778288102](https://github.com/snchat78-svg/AI-COMP/actions/runs/48778288102) passed Dart analysis and all 55 mobile tests; release-mode test APK compilation is in progress at this checkpoint. Prior exact app/test run [48777315870](https://github.com/snchat78-svg/AI-COMP/actions/runs/48777315870) completed APK build/verification/upload; artifact [16519153253](https://github.com/snchat78-svg/AI-COMP/actions/runs/48777315870/artifacts/16519153253), archive size 25,665,220 bytes, expires 2026-12-25. Firebase distributable-signing gate skipped, so it is not a production-signed APK.
- No live DB import/write, migration, VERIFIED promotion, PYQ tagging, quiz admission, or exam-specific syllabus mapping. All 1,367 offline candidates stay `NEEDS_REVIEW`.
- **Do not skip gates:** Batch 26’s 40 traditional-dress candidates still await accessible official page images and independent reviewer sign-off. Do not insert Batch 27 under Saints & Sects before Batch 26 closes. Phase 6.56 `IN_PROGRESS`; Phase 6.57 `PLANNED`; Phase 6.58 and Phase 2.2 `BLOCKED`.
- Next: verify final artifact from Flutter run 48778288102 and exact latest-main CI after the continuity/doc updates; then continue other low-depth existing concepts in parallel. Keep Saints & Sects content blocked pending Batch 26 approval.

## 2026-12-11 — Offline study bundle expanded to 1,350 rows

- The local Rajasthan study-note loader now expects **1,350** offline rows across three assets (399 + 156 + 795). All candidates remain `NEEDS_REVIEW`; the VERIFIED one-liner, Quiz and Previous Exam pools are not changed.
- Added 35 candidates to nine existing concepts and added a regression map for all 35 IDs/source hosts in the offline bundle test.
- Flutter exact run [48775014269](https://github.com/snchat78-svg/AI-COMP/actions/runs/48775014269) passed analysis and all 55 mobile tests; release test APK was built, verified and uploaded as artifact [16518970884](https://github.com/snchat78-svg/AI-COMP/actions/runs/48775014269/artifacts/16518970884). Firebase production-signing gate skipped.
- Backend count tests were refreshed; latest exact-head backend run [48776156933](https://github.com/snchat78-svg/AI-COMP/actions/runs/48776156933) is in progress. Wait for pytest + API image before claiming full CI validation.
- The new rows are study notes only, not VERIFIED questions or actual PYQs. Batch 26 visual-review and independent-review gate still blocks Batch 27.

## 2026-12-11 — Independent verified-question and study-note error lanes

- Updated `TopicQuestionBankDetailScreen` so a failure from the verified one-liner endpoint is not mislabeled with the pending-notes error. A pending-notes endpoint failure gets its own study-notes title; simultaneous failures show one combined state with separate service guidance and a retry action.
- Removed duplicate title/body copy, which previously caused a text finder to match the same failure phrase twice.
- Commits: [3fba3e0](https://github.com/snchat78-svg/AI-COMP/commit/3fba3e0b4028c272c67e3dd6900c3c0133e4bd8c), [3957f1c](https://github.com/snchat78-svg/AI-COMP/commit/3957f1c10d9e9a63f59a1422ad3142c0da85cf37), [aa8d1ca](https://github.com/snchat78-svg/AI-COMP/commit/aa8d1ca77436b026c3fcabbf9e20054496538a93), [1212e0a](https://github.com/snchat78-svg/AI-COMP/commit/1212e0ae68765bf18cec13437a949c655dacb174), and [7b7e475](https://github.com/snchat78-svg/AI-COMP/commit/7b7e475b711b49c583f5d997314c511d59ed5749).
- Added a widget regression where both independent APIs return 503 and no local review-pending bundle row exists. The screen must show both distinct service errors with one retry action and must not show a false empty state or label pending failure as a verified-question-only failure.
- CI history: [48764186521](https://github.com/snchat78-svg/AI-COMP/actions/runs/48764186521) and [48764445621](https://github.com/snchat78-svg/AI-COMP/actions/runs/48764445621) each caught and documented a test-copy/assertion mismatch; these attempts failed one mobile test and are not counted as successful.
- Latest exact code/test run [48764667466](https://github.com/snchat78-svg/AI-COMP/actions/runs/48764667466) passed Dart analysis and all **55 mobile tests**. Release-mode APK compilation is still running at checkpoint time; APK verify/upload pending. Firebase distributable signing gate skipped.
- Backend [48764667668](https://github.com/snchat78-svg/AI-COMP/actions/runs/48764667668) passed pytest and API image build.
- This is UI/error-state and test work only. No Q&A data/status/bundle, VERIFIED lane, quiz/PYQ pool, DB, API contract or migration changed. Phase 6.56 stays IN_PROGRESS; Batch 26 visual page-image review and independent approval remain mandatory before Batch 27.

## 2026-12-11 — Server-backed review-pending notes regression

Added a widget test for a concept with **no matching offline bundle rows** where the authenticated pending-one-liner endpoint returns a Hindi `NEEDS_REVIEW` item. The test asserts the returned Q&A appears in the distinct **अध्ययन नोट्स** lane, preserves visible source evidence and is not labelled as a verified question. Its content is a synthetic test fixture only; no factual Rajasthan Q&A was added.

- Initial test commit [35be31c](https://github.com/snchat78-svg/AI-COMP/commit/35be31c3b48c58fdccd9d3b41594c221fd533b2b) ran with workflow [48762427248](https://github.com/snchat78-svg/AI-COMP/actions/runs/48762427248); 53 tests passed and this new test failed because it expected the internal ID to appear on screen. The screen intentionally shows source evidence, not the raw record ID.
- Corrected the assertion to check the visible source-evidence string in [d5fa330](https://github.com/snchat78-svg/AI-COMP/commit/d5fa3302fa187bf3605d5d05e50c8a45edee2afc).
- On exact test head `d5fa3302fa187bf3605d5d05e50c8a45edee2afc`, Flutter analysis and the complete 54-test mobile suite passed in run [48762604597](https://github.com/snchat78-svg/AI-COMP/actions/runs/48762604597). Release-mode APK build was still running at checkpoint time; verification/upload are not yet claimed. Firebase signing gate is skipped.
- Backend run [48762604587](https://github.com/snchat78-svg/AI-COMP/actions/runs/48762604587) passed pytest and API container image build. This increment changes only a mobile widget test; no backend/API implementation changed.
- No product question data, offline assets, verification status, quiz/PYQ pool or syllabus mapping changed.

## 2026-12-11 — Pending-load empty-state fix: second CI attempt

The first Flutter run [48759675131](https://github.com/snchat78-svg/AI-COMP/actions/runs/48759675131) exposed two failed widget assertions: the existing verified-source error test was obscured by a loading state, and the new delayed-response test needed one additional frame pump after the mock request started. Dart analysis passed on that attempt.

Corrections:
- [16c49fb](https://github.com/snchat78-svg/AI-COMP/commit/16c49fbba3b6830f7a679c51356c6b14e2b80000) displays a completed source error before a different source's loading spinner, while retaining the no-false-empty-state loading gate.
- [3ef5b8e](https://github.com/snchat78-svg/AI-COMP/commit/3ef5b8ecb1c9568ab30abe69751391c1f702030f) pumps the request-start frame before the delayed-response assertion.

Latest exact code/test head: `3ef5b8ecb1c9568ab30abe69751391c1f702030f`. Flutter workflow [48760174738](https://github.com/snchat78-svg/AI-COMP/actions/runs/48760174738): Dart/Flutter analysis and the complete mobile test step passed; release-mode CI APK build was still running at this checkpoint. Artifact verification/upload are not yet claimed. Firebase signing gate remains skipped.

The backend workflow [48759674926](https://github.com/snchat78-svg/AI-COMP/actions/runs/48759674926) passed pytest and API image build on the preceding mobile-only code/test head; no backend files were changed in this UI-only slice.

## 2026-12-11 — Prevent premature empty state during pending-question loading

A mobile UX race was found in `TopicQuestionBankDetailScreen`: when a concept had no bundled local drafts, the pending loader marked the section as loaded and stopped its loading flag before the remote pending-question request completed. If the verified request had already returned an empty page, the UI could briefly claim there were no questions while review-pending records were still being fetched.

- Fix commit: [52fbe7b](https://github.com/snchat78-svg/AI-COMP/commit/52fbe7b0aa1795a82c3d262945e34320ccdc1e5f). The empty-state gate now waits while either one-liner source is loading and no rows are available. When local drafts are empty, the pending loading state remains active until the server request resolves; when local drafts exist, they remain visible immediately.
- Regression test commit: [64d8720](https://github.com/snchat78-svg/AI-COMP/commit/64d872073355d9154194ab7248d610b417f43ad9). The widget test holds the pending API response with a completer, verifies that the empty state is not shown while the request is in flight, then returns the expected 503 and verifies the explicit study-note error state.
- Exact code/test HEAD: `64d872073355d9154194ab7248d610b417f43ad9`. Backend workflow [48759674926](https://github.com/snchat78-svg/AI-COMP/actions/runs/48759674926) and Flutter mobile workflow [48759675131](https://github.com/snchat78-svg/AI-COMP/actions/runs/48759675131) were in progress when this checkpoint was written; do not report either as passed until their exact-head results are checked.
- No question text, IDs, source, review status, quiz pool, Previous Exam data, API contract, schema or migration was changed. Phase 6.56 remains IN_PROGRESS; the Batch 26 independent visual-review gate remains open.

# Phase 6.56 — Mobile Question Bank Navigation and Topic Search

**Status:** IN_PROGRESS; the first navigation/search/paging slice was merged in PR #42 as d138d65d758efbde5c04126688566d499063da40. Official exam-profile/syllabus mapping remains the next acceptance gate.  
**Exam-syllabus implementation slice:** in branch `phase-6-56-exam-syllabus-mapping`; see [Exam Syllabus Mapping](PHASE_6_56_EXAM_SYLLABUS_MAPPING.md). The API contract, database migration, repository, client and selector are being validated in a separate PR; do not treat them as merged or CI-passing until the registry records exact evidence.  
**Canonical state:** [Phase Registry](PHASE_REGISTRY.md).  
**Persistent restart location:** [Project Continuity Checkpoint](PROJECT_CONTINUITY_CHECKPOINT.md).  
**Full subject/topic content goal:** [One-Liner coverage policy](QUESTION_BANK_CONTENT_COVERAGE.md) and [per-concept CSV ledger](QUESTION_BANK_CONTENT_COVERAGE.csv).

## 2026-12-11 — Previous Exam source retrieval status (parallel lane)

The four registered RSSB CET Graduation 2024 paper URLs (A11/A15/A17/B23) were opened on the RSSB storage domain; first-page screenshots show 32 pages, 150 questions, 300 marks and 3 hours. A15 and A17 official final answer-key searchable text was accessible but contains OCR/table row noise. A11 and B23 direct key retrieval remained inaccessible. No paper/key bytes, SHA-256, verified pairs, parsed question records or topic mappings were added. A11 Q11 may correspond to a dress/ornament draft; this is only a review lead. Details: [source retrieval audit](study-notes/RAJASTHAN_CET_2024_SOURCE_RETRIEVAL_AUDIT_2026-12-11.md). The learner-facing Previous Exam list remains verified-data-only, with external source links as fallback.

## 2026-12-11 — All-assets offline study note fallback

A data audit found the app bundled 1,315 draft records across three assets, while the prior `LocalQuestionBankDrafts` reader loaded only the 399 Chapter 2 rows. Commit `f8b5692416a8c25882530a8b0cba9efcc5e73a82` updates that one reader to load and concept-filter all 1,315 records, validating unique IDs, Hindi, HTTPS evidence and `NEEDS_REVIEW`. The detail screen displays these in the separate **अध्ययन नोट्स** lane only. The VERIFIED One-Liner endpoint, quiz-eligible pool and Previous Exam lane are unchanged. Exact-head CI still required.

## 2026-12-11 — Full offline draft loader implementation

The shared loader now reads Chapter 2 (399), History-parallel (156), and parallel-subject (760) assets, merging **1,315** source-attributed Hindi drafts by exact canonical concept ID. It validates globally unique IDs, question/answer/evidence, HTTPS source and NEEDS_REVIEW status. Local rows render in the existing separate **अध्ययन नोट्स** section; verified Q&A, quiz and Previous Exam sources remain separate. Code/test commits: [f8b5692](https://github.com/snchat78-svg/AI-COMP/commit/f8b5692416a8c25882530a8b0cba9efcc5e73a82) and [16a2e74](https://github.com/snchat78-svg/AI-COMP/commit/16a2e74573039ef749d5bbc042dc6df3ffd40211). On exact SHA 16a2e74 the backend CI passed and Flutter analysis + mobile tests passed; APK build/verification/upload was pending at checkpoint.
## 2026-12-11 — All-assets loader CI and APK validated

Code/test head [16a2e74](https://github.com/snchat78-svg/AI-COMP/commit/16a2e74573039ef749d5bbc042dc6df3ffd40211) now loads all 1,315 bundled Hindi source-attributed drafts. Exact-head backend [48752207109](https://github.com/snchat78-svg/AI-COMP/actions/runs/48752207109) passed 727 tests/14 warnings and API image build; Flutter [48752207023](https://github.com/snchat78-svg/AI-COMP/actions/runs/48752207023) passed analysis, mobile tests, release CI APK build, verification and upload. Artifact [16503727313](https://github.com/snchat78-svg/AI-COMP/actions/runs/48752207023/artifacts/16503727313), ZIP SHA-256 `e81dc5241e86c237ba8c8422e67049ee759b867429d99e0f25f2f26474cf5ffd`. Firebase signing skipped; this is not a production-signed APK. All local drafts remain NEEDS_REVIEW and are not Previous Exam or quiz-eligible records.
## Existing code to extend

- Dashboard's existing subject selection in PreparationHomeScreen.
- Existing QuestionBankScreen groups the existing concept catalogue by the `topic` field (main chapter) and expands matching `subtopic` concepts (sites/themes). Each child retains its canonical concept_id and opens the existing detail screen.
- Existing topic detail screen with separate One-Liner Q&A and Previous Year tabs.
- Existing authenticated endpoints/client methods for topic listing, verified one-liners and filtered previous papers.
- Existing current-session/test/result flows must remain untouched.

Do not create a parallel topic taxonomy, duplicate content APIs, a new question store, or another test engine.

## Scope in this implementation

- Fetch the topic list through bounded API pages, stopping on the first partial/empty page and enforcing a client-side safety bound.
- Add search across topic label, topic group, subtopic, subject and canonical concept ID.
- Display main-chapter and child-topic totals plus verified one-liner counts without treating catalogue presence as complete coverage.
- Keep One-Liner Q&A and Previous Year Papers as separate tabs, each with independent loading, error/retry and honest empty states.
- Load each content section with separate bounded 100-item requests and separate offsets/loading/error state; provide an explicit Load More action rather than assuming the first page is the complete bank.
- Preserve question source/evidence and official paper/answer-key provenance.

## CI evidence for the merged slice

- Backend tests and API container build passed on PR head c70313064c341b3f517c045a2dc63969b2c58341 (run 39758826307).
- Flutter analyze, all mobile/widget tests, release APK build, artifact verification and upload passed on the same PR head (run 39758826247; artifact 12416808828; SHA-256 10bf4f17bf3ada321c2ce3efab1a99d442f3cc311c34d9a031656f27fcaa1f55).

## Exam-profile/syllabus boundary

The current API's topic catalogue returns generic subjects and concepts; it does not yet prove which topics belong to each specific recruitment exam's official syllabus. This PR must not show the 340-row starter catalogue as a completed exam syllabus or invent exam applicability. Official exam-profile selection/filtered coverage requires sourced exam-notification/syllabus mappings and remains an explicit next gate. The content ledger marks those mappings NOT_YET_MAPPED_TO_EXAM_SPECIFIC_OFFICIAL_SYLLABUS until researched and checked.

## Full topic content objective

The mobile screen must be able to browse the complete ledger, and every applicable topic must eventually have at least five distinct, source-backed, independently reviewed VERIFIED One-Liner Q&A items as a baseline. AI analysis may draft additional candidates, including likely exam-important definitions, dates, facts, comparisons, formulas, rules, examples and common confusions as appropriate, but generated candidates remain NEEDS_REVIEW until the independent review endpoint accepts them. See the [coverage policy](QUESTION_BANK_CONTENT_COVERAGE.md); do not mark topics covered from an empty/partial list or from candidates still in Git.

Current snapshot from repository files only: 340 catalogue concept rows across 14 subjects; 10 candidate seeds across 6 concepts; 334 concepts have no candidate in the current seed migration. No live database count was queried and no migration application is claimed.

## Exit tests

- Flutter analyze and all mobile tests pass.
- Widget tests prove all topic pages can load, topic/subtopic search filters results, One-Liner and Previous Year empty/error states remain independent, and each section can page independently.
- Android release APK build, verification and artifact upload pass on current PR head.
- Existing authentication, dashboard, create/resume session, submit/result and adaptive practice paths continue to pass.
- Phase Registry and continuity checkpoint include current branch, PR, CI evidence, open exam-syllabus mapping gate, live migration gates and next action before merge.

## Next within Phase 6.56

A first implementation slice is now on `phase-6-56-exam-syllabus-mapping`: migration `0023_phase6_56_exam_syllabus_mapping.sql`, a repository that only reads independently reviewed mappings, `GET /question-bank/exam-profiles`, optional `exam_id` filtering for subjects/topics, and a separate mobile exam-syllabus selector. Tests were added for unreviewed-profile/learner-scope behavior and client filter parameters. Its PR and current-head CI status must be recorded in the checkpoint after review.

**Still open:** the official RSSB CET Graduation Level 2026 PDF URL is identified but direct file retrieval/content/SHA-256 has not been independently confirmed. The seed deliberately stays `REVIEW_PENDING`; all 340 generic concepts currently remain unmapped to that exam and no exam-scoped subjects should be shown. Next retrieve/hash/review the actual official document, extract its complete unit/subtopic inventory and exact evidence locators, add any concepts missing from the current catalogue, review every applicable/out-of-scope concept, and only then enable the profile selector. Do not infer official coverage from secondary syllabi.

Keep Phase 6.55's live migration/reviewer-secret gates visible. Continue Q&A authoring from `QUESTION_BANK_CONTENT_COVERAGE.csv` only after official profile scope is established; each topic needs full examinable-point coverage, not merely a fixed count, and draft candidates must remain `NEEDS_REVIEW` until independent review.

## 2026-11-18 — book-chapter grouped mobile navigation

- Mobile navigation is parent chapter → expandable child site/topic → existing content detail. It uses the existing `concepts.topic` and `concepts.subtopic` fields returned by the same topics API; no duplicate navigation API or question store is introduced.
- Migration `0028_book_chapter_hierarchy_for_question_bank.sql` updates only four confirmed Rajasthan History ancient-site concept labels/topic/subtopic values to the user's Chapter 2 parent. Canonical concept IDs are unchanged.
- Search filters child rows and opens the matching parent group automatically. A single group is expanded by default; multiple groups stay collapsed by default. One-Liner Q&A and Previous Year tabs, their paging and evidence display remain unchanged.
- Widget tests cover the four Chapter-2 child sites under one parent. Other book chapters remain on their existing catalogue topic values until the user's ToC confirms their grouping.
- The migration is in Git only; it has not been applied to any live database. Fresh backend and Flutter CI must pass on the exact commit before merging.


## 2026-11-19 — dashboard refresh and one-tap study entry

- Continued Phase 6.56 rather than creating a parallel dashboard flow.
- Dashboard order is now: welcome/status hero → study library → exam syllabus (when available) → verified-pool status → progress → practice test → focus topics → recent tests.
- A clear Study Library card selects a subject and opens the existing question-bank screen. That screen continues to show book chapters as expandable parent groups and sites/themes as child topics; selecting a child opens its One-Liner Q&A and Previous Year tabs.
- Practice Test reuses the same selected subject from Study Library; duplicate subject selectors and duplicate browse controls were removed.
- API connection settings remain accessible in an expandable panel. They are expanded until the first successful connection and collapsed after connection, without storing the access token.
- Dashboard uses responsive cards, a high-contrast welcome panel, clearer progress metrics and large touch targets. Existing Firebase auth, API authentication, session resume, results and adaptive-test logic remain unchanged.
- Phase exit requirement: Flutter analyze, all mobile widget/client tests, backend regression tests, Android release APK build, APK verification and artifact upload must all pass on the same commit. A phase is not completed by code merge alone.


## 2026-11-20 — हिंदी प्रश्न-बैंक और शून्य One-Liner समस्या

- कोड जाँच से कारण पुष्ट: learner API केवल `verification_status='VERIFIED'` वाले प्रश्न लौटाती है। मोबाइल उसी endpoint को उपयोग करता है। इसलिए GitHub के Markdown/CSV में मौजूद drafts API में अपने-आप नहीं आते और शून्य verified count दिख सकता है।
- अध्याय 2 में Git पर 368 हिंदी Q&A drafts हैं (कालीबंगा 311, आहड़-बनास 20, गणेश्वर-जोधपुरा 18, बैराठ 9, मत्स्य जनपद 10)। सभी `NEEDS_REVIEW` हैं। Migration 0022 केवल 10 अतिरिक्त starter candidates डालती है और वे भी `NEEDS_REVIEW` हैं।
- Render workspace में API सेवा `ai-comp-api` live है; उसी workspace में Render-managed PostgreSQL instance नहीं मिला। बाहरी PostgreSQL संभव है; इस जाँच में live DB counts और migration state सत्यापित नहीं हुए।
- नई migration `0029_hindi_question_bank_catalogue.sql` विषय, मुख्य अध्याय और उप-विषय नामों को हिंदी में बदलती है; स्थायी `concept_id` नहीं बदलते। अध्याय 2 के पाँचों उप-विषय “राजस्थान के प्राचीन सभ्यता स्थल” के नीचे रखे जाते हैं।
- मोबाइल Question Bank स्क्रीन के खोज, नेविगेशन, खाली/error संदेश, प्रश्न/उत्तर labels और पुराने प्रश्न lane के UI labels हिंदी किए गए।
- किसी draft को `VERIFIED` नहीं किया गया। स्वतंत्र reviewer स्रोत, प्रश्न, उत्तर, भाषा, topic mapping और duplicate जाँचकर मौजूदा review endpoint से audit note के साथ publish करेगा।
- Phase 6.56 `IN_PROGRESS`; Phase 6.57 `PLANNED`; Phase 6.58 `BLOCKED` रहेंगे। यह increment official syllabus gates या live database migration को complete नहीं बताता।
- शाखा: `fix/question-bank-hindi-catalogue-zero-count-diagnosis`. अगला क्रम: बाहरी DB की सुरक्षित पहचान, migration लागू करना, 368 drafts को existing author flow से `NEEDS_REVIEW` के रूप में load करना, independent review और authenticated APK में live count जाँचना।

See [zero One-Liner diagnosis](PHASE_6_56_ZERO_ONE_LINER_DIAGNOSIS_HINDI.md).


## 2026-12-04 — Unified learner library, Quiz subject choice and Previous Exam entry

**Status:** Phase 6.56 continuation; implementation is on branch `ui/phase-6-56-unified-study-quiz-previous-papers-2026-12-04`. Exact-head CI, PR review and merge are still pending.

- The old subject dropdown and browse button have been removed from the Study Library dashboard card. The single Study Library destination now places the five bundled Rajasthan offline subjects and any additional API-catalogue subjects in one subject grid. Additional catalogue-only subjects are explicitly marked `इंटरनेट चाहिए`; they are not falsely declared downloaded/offline.
- Learner-facing dashboard/library no longer shows the aggregate `891` review-pending count, nor per-chapter/per-subtopic pending counts. Existing records retain their original `NEEDS_REVIEW` status; the draft lane is described as `अध्ययन नोट्स`, never `VERIFIED` or PYQ. No bulk status update, live DB write or content migration is part of this UI change.
- A separate `Previous Exam Papers` dashboard card opens the existing authenticated topic catalogue and selects its existing previous-papers tab first. Only records returned by the existing official-paper + matching verified-answer-key endpoint are shown with paper identity, answer and source provenance. The empty state remains honest when no eligible official records exist.
- Automatic availability is intended to reuse the existing Phase 2 source-registry/discovery → paper processing → answer-key verification pipeline. It is not yet live-proven: official RSSB/RPSC access and verified paper/key ingestion remain blocked under Phase 2.2 / Phase 6.58. No claim of immediate or push delivery is made.
- Quiz subject selection is now inside the Quiz section, not Study Library. The student must explicitly choose a subject; no first-catalogue subject is silently preselected. The existing subject-scoped generation/session path remains in use, and each new test persists a fresh random shuffle seed. Existing TestEngine performs the shuffle; only its accepted/answer-verified eligible pool can enter a session. The 891 study-note drafts are not eligible.
- Regression coverage checks the unified subject list/dedupe and online-only marker, no pending count in learner UI, separate Previous Exam navigation, historic tab selection, and fresh quiz shuffle seeds.
- Phase 6.56 remains IN_PROGRESS. The source-document/hash, full syllabus inventory, mapping review, independent one-liner review, live database parity and authentic-data/device E2E gates remain open; do not start Phase 6.57.


**Refinement:** Previous Exam now opens a dedicated subject browser, independently of the Quiz selection. Selecting a subject then opens its topic tree with the Previous Year tab first. Each new Quiz stores a random shuffle seed in the signed PostgreSQL INTEGER range (0 through 2,147,483,647); a regression test checks the storage boundary.


**Validation checkpoint — 2026-12-04:** on PR #152 current head `066ad2c9c9028f6b0935495e3164a61f105c32dd`, backend tests + API container passed in run 47324414215. Flutter analyze + mobile tests passed in run 47324414489; release-mode APK build/verification/upload not yet completed and no artifact is available at this snapshot. Firebase distributable gate skipped. Current-head Codex review still running; keep PR open and phase 6.56 IN_PROGRESS until both clear.

**Review update:** Codex review completed on implementation SHA `066ad2c9c9028f6b0935495e3164a61f105c32dd` with no major issues and no unresolved findings. Three follow-up commits through `6442ee8` update only continuity/phase/navigation documentation and contain no source/test code changes. Flutter release-mode test APK build and artifact upload remain pending at this snapshot.

## 2026-12-10 — Notes-first Batch 20 continuation

- Phase 6.56 remains IN_PROGRESS. Added ten UNESCO-source-attributed Hindi Q&A candidates to the existing Hill Forts concept in the offline bundle; no taxonomy or separate question API was created. See [Batch 20 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-10-20.md) and [Hill Forts note](study-notes/rajasthan-art-culture/architecture-and-heritage.md).
- The all-bundle regression test now checks 1,127 unique candidate IDs/stems, existing concept resolution, the Art & Culture total (150) and the 10 new Hill Fort candidates. New exact-head CI is pending.
- Official exam syllabus bytes/hash, full topic inventory/mapping, independent review, live database parity and authenticated-device E2E remain open; Phase 6.57 must not begin until Phase 6.56 acceptance criteria are met.


## 2026-12-10 — Phase 6.56 Batch 21 parallel content

- Added 10 Revenue Administration and 8 Havelis Hindi Q&A candidates to existing offline concepts; no API, taxonomy or test-engine change. See [Batch 21 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-10-21.md) and associated topic notes.
- Full bundle/test totals: 1,145 unique candidates; parallel asset 590; Polity 161 / Art & Culture 158; 124/137 concepts populated and 13 empty. All new drafts are excluded from verified one-liner sync until independent approval.
- Batch 21 exact-head CI passed on `370d31d03050bc9e883916d40ea78d5d31931d2c`: backend 722 tests/14 warnings plus API image; Flutter analysis + 50 tests + release-mode test APK verification/upload (artifact 16406510457). Firebase signing gate skipped; not production-signed. Official exam syllabus mapping, independent review, live database parity and authenticated-device E2E remain open; Phase 6.57 must not start early.


## 2026-12-10 — Phase 6.56 Batch 22 parallel content

- Added 10 Police Administration and 10 Stepwells/Chand Baori Hindi Q&A candidates under existing offline concepts; no new API, taxonomy or test engine. See [Batch 22 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-10-22.md) and associated topic notes.
- Offline totals: 1,165 unique candidates; parallel asset 610; Polity 171 / Art & Culture 168; 126/137 concepts populated and 11 empty. Python full-bundle tests cover IDs, hierarchy, source provenance and exact-stem uniqueness; Flutter asset/source tests cover the new IDs and the actual offline library loader.
- Batch 22 exact-head CI is pending. Official exam syllabus mapping, independent review, live database parity and authenticated-device E2E remain open; Phase 6.57 must not start early.
