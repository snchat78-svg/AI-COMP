# AI-COMP Master Roadmap — Operational Checkpoint

**Checkpoint date:** 20 October 2026  
**Repository:** [snchat78-svg/AI-COMP](https://github.com/snchat78-svg/AI-COMP)  
**Main snapshot reviewed:** [c75f273](https://github.com/snchat78-svg/AI-COMP/commit/c75f273a91277b8a29586802c4276ad077b8c885)

## Executive status

### Manual Previous Paper content checkpoint — 25 December 2026 (SR-1 closed)

Phase 6.56 manual content progress: SR-1 Q1-Q100 is now imported into Flutter as 99 active, source-page visual-matched review candidates. The official RPSC 29-06-2026 final key deletes Q52, which is excluded. Consolidated asset path is apps/mobile/assets/question_bank/sr1_gk_q1_100_candidates.json; loader and regression tests now assert the 99 active records and aggregate 2,229 candidate count. All candidates remain NEEDS_REVIEW and candidate-only; no VERIFIED/Quiz promotion, live database write or migration. SR-1 Q58 has a retained specialist-review flag for printed systematic-sampling notation.

SR-3 and SR-4 already have their common GK Q1-Q40 (40 each) imported. SR-2 has 150 OCR records but final-key option order still needs content-based reconciliation; its Q1-Q10 is now the next slice. SR-3 Q41-Q150 and SR-4 Q41-Q150 (excluding deleted Q139) remain pending. SR-5 still has no PDF in the current main source tree. Detailed audit and QA logs: docs/sources/manual-paper-intake/GK_20_DEC_2026_SR1_TO_SR5_IMPORT_AUDIT.md and GK_20_DEC_2026_SR1_Q1_TO_Q100_VISUAL_QA_LOG.md.

Exact next content action: begin SR-2 Q1-Q10 from source-page images, segment the four actual choices, reconcile each correct answer by answer content to RPSC final key, map topics/subtopics and write Hindi explanation drafts. Keep Phase 6.56 IN_PROGRESS; Phase 6.57 remains gated. Do not treat this manual import lane as resolving the separate Phase 2.2 official-source connectivity blocker.

### Latest manual Previous Paper content checkpoint — 25 December 2026

The manual Previous Paper content lane (Phase 6.56) has added 80 review-only app candidates from SR-3 Q1-Q40 and SR-4 Q1-Q40. The two app assets are registered in Flutter's asset bundle and loaded through the existing Previous Exam topic/subtopic route. The aggregate offline candidate-loader expectation is 2,130. All 80 rows are source-located and have Hindi question/options, answer, explanation draft and canonical concept mapping, but per-paper PDF-image proofread and independent review remain pending. They are NOT VERIFIED, not promoted into the final learner bank/Quiz, and no live DB write was made.

The SR-1 to SR-4 structured intake inventory contains 550 records; 80 are now in the app. SR-1 has 100 OCR-only items with unsegmented options and model-key-only status; SR-2 has 150 unsegmented OCR items and unresolved final-key option-order reconciliation; SR-3 has 110 subject questions still awaiting Hindi explanations/taxonomy review; SR-4 has 110 subject source records awaiting review, but Q139 is deleted and must be excluded from active import. No SR-5 PDF exists in the current main source tree. Detailed audit: docs/sources/manual-paper-intake/GK_20_DEC_2026_SR1_TO_SR5_IMPORT_AUDIT.md.

Exact next content slice: SR-1 Q1-Q10, including page-image option segmentation, model-key check, Hindi explanations and canonical mapping. Phase 6.56 remains IN_PROGRESS; Phase 6.57 remains gated. Do not treat this manual-source batch as resolving the separate Phase 2.2 official-source connectivity blocker.

AI-COMP has a substantial backend and Flutter-client foundation, and the recent source-research work is merged. It is **not yet proven end-to-end as a complete exam-intelligence platform**. The current critical path is to restore and verify allowed connectivity to official exam sources, persist real paper candidates, process them, run official answer-key reconciliation, and confirm the learner's verified question pool is populated.

Do not repeat the already implemented registry, downloader, OCR, verification, test-session, or adaptive-learning foundations. Extend them only where the current evidence shows a gap.

## Recent work reviewed

| Area | Repository evidence | Assessment |
|---|---|---|
| Phase 2.2 — Durable official-source discovery | Merged PR #15; later discovery hardening and source-health changes are also on main | Code and tests exist. Operational discovery is still blocked until official-source connectivity is proven and candidates persist. |
| Phase 2.3 — Durable paper processing | Merged PR #16; bounded downloader, SHA-256 deduplication, private Supabase Storage, Hindi/English OCR, extraction CLI and scheduled/manual workflow | Implemented in code. Real documents still must flow through it. |
| Phase 2.4 — Official answer-key verification/history ingestion | Merged PR #17; migration 0018_phase2_4_official_answer_key_pairs.sql, conservative paper/key matching, provenance and history ingestion | Implemented in code. Live migration state and actual appearance counts are not confirmed by the repository alone. |
| Phase 2.5 — Source reachability diagnostics | PRs #25–#29 merged; bounded DNS/TCP/TLS probes, fixed-host Render diagnostic endpoint, and improved GitHub Actions result logging | Diagnostic endpoint deployed; it does not itself restore network access or discover papers. Inspect the source-specific TCP/TLS result table before calling the blocker fixed. |
| Phase 2.5.1 — Official RSSB legacy archive fallback | PR #31 merged; registers `RSSB_LEGACY_OFFICIAL` as a separate official source under existing robots/host/TLS policies | Live TCP passes but TLS fails due unsafe legacy renegotiation requirement; no candidates were persisted. Not operationally resolved. |
| Phase 2.5.2 — Registry-aware health polling | PR #32 merged; Render health workflow waits until the current report includes `RSSB_LEGACY_OFFICIAL` | Fixes stale old-deployment success; does not prove any site is reachable. |
| Phase 2.5.3 — Operational connectivity gate | PR #33 merged; main CI and Docker build passed. Health job requires TCP + certificate-validated TLS on at least one official source | Live health correctly fails: no registered official source currently passes both checks. This is a real external source-access blocker, not a code-test failure. |

| Phase 6.47 — APK default API URL | Merged PR #10 | Client defaults to the HTTPS Render API URL, editable by the user. This does not by itself prove login or database access works on a real device. |
| Phase 6.51 — Eligible-pool test selection | Merged PR #14 | A test is capped to available unique eligible questions; an empty verified pool correctly remains an explicit error rather than creating fake or duplicate history. |
| Phase 6.52 — Verified historical question pool | Merged PR #34 at `ff21194`; strict official-history repository, matched answer-key gates, provenance in snapshots, authenticated readiness API and mobile pool status | Backend/PostgreSQL suite + Docker pass on main; Flutter analyze/mobile tests pass, and an APK artifact from the same mobile source was verified. Live source ingestion remains blocked, so actual eligible pool may still be zero. |

## Master Roadmap coverage

| Master phase | Current implementation assessment | What is still unproven or incomplete |
|---|---|---|
| **1. Source & exam registry** | Registry, conducting-body/exam/source/category foundations and Rajasthan seeds exist. | Completeness of live official archives and real source coverage. Do not recreate the registry. |
| **2. Paper research engine** | Controlled discovery, safe fetching, file hashing, private object storage, OCR/extraction and scheduled/manual workflows exist. Phase 2.5 diagnostics and strict operational health gate are merged. | Latest Render report confirms: current RSSB and RPSC TCP connections fail; the official legacy RSSB host passes TCP but fails verified TLS with `UNSAFE_LEGACY_RENEGOTIATION_DISABLED`. Research run 39408528273 persisted zero candidates. Do not weaken TLS or bypass robots/terms/host policy. The unresolved external blocker is an approved official HTTPS endpoint reachable from the research runtime. |
| **3. Structured question DB & answer verification** | Structured extraction, answer-key records, provenance, migration 0018 and conservative reconciliation exist. | Confirm migration 0018 was applied to the intended Supabase database, then verify real extracted-question and answer-key counts. Live migration state is not inferable from merged code. |
| **4. Matching & exam history** | Exact/normalized/semantic/concept matching, master identity and official appearance ingestion exist. Phase 6.52 loads only explicit matched-paper / verified-key historical items and deduplicates exact stems in the learner pool. | Live evidence rows must exist and be checked. The source/key provenance is displayed for historical questions when they reach a test; no complete question-wise history browser is claimed. |
| **5. User material analysis** | Backend foundations for material matching and generated-question storage are present in the audited codebase. | A complete photo/PDF upload → OCR/text → concept extraction → generation → test flow, and its upload UI in the mobile app, are not yet proven end-to-end. |
| **6. Test engine** | Persistent sessions, timed session flow, answer/navigation/resume/submit, unique eligible-pool capping and separate historical/generated source selection are implemented. The mobile dashboard can read and display readiness counts. | Verify the current live pool endpoint and complete a real test only after the pool returns eligible records. Do not use duplicates or unverified items to meet a requested count. |
| **7. Results & analytics** | Persistent results, answer review, explanations and weak-topic analytics foundations exist. | Validate against real learner sessions and the live database/API. |
| **8. Personalized preparation** | Adaptive recommendations, learning history/feedback and mobile dashboard/auth/session flows exist. | Verify live Firebase sign-in and API-side UID binding on a device; previous Firebase Admin credential configuration had a reported deployment issue and its live resolution must be tested. |
| **9. Continuous research** | Scheduled/manual source discovery, processing and verification workflows exist. | Scheduled jobs do not equal continuous successful ingestion. Prove the full chain from source access → candidates → extracted questions/key entries → verified history → eligible practice pool. |

## Mobile app: what the available APK lets you inspect

The Flutter client includes Firebase email/password sign-in and verification, password reset, preparation dashboard, adaptive/mixed practice setup, timed questions, answer saving/navigation/review markers, persistent-session resume, and submitted-result/answer review flows.

The APK is a **release-mode test build signed with a debug key**, not a production/store-signed application. It is intended to let you inspect the current client UI and test the API flow. It does not mean that every Master Roadmap feature is already present in the app, that the live learner pool has questions, or that production distribution is ready.

The last validated mobile build (Phase 6.51, 16 October) passed dependency resolution, flutter analyze, Flutter tests, APK build, artifact verification and upload. A fresh build is also run as part of this checkpoint change. Comparison of the 45 commits from the Phase 6.51 merge to the reviewed main snapshot showed no changes under apps/mobile/**; the later changes were in research/backend/docs/workflows.

## Live operational facts and boundaries

- Render's latest confirmed live deployment is commit `ca433d76855a293512d84e803e348b8699e9dc4b` for https://ai-comp-api.onrender.com.
- The merged health workflow [run 39409525917](https://github.com/snchat78-svg/AI-COMP/actions/runs/39409525917) retrieved the current three-source table and then correctly failed because none of the official hosts completed both TCP and certificate-validated TLS.
- Official research run [39408528273](https://github.com/snchat78-svg/AI-COMP/actions/runs/39408528273) persisted zero candidates. Green paper-processing/verification jobs with zero selected rows do not establish a populated question bank.
- Phase 6.52 adds the missing code path from verified `exam_appearances` to the practice pool, but it is still pending CI/merge in this checkpoint branch. The real count depends on the live readiness endpoint plus existing source-backed DB records.
- Migration 0018's current live state and secret configuration must still be checked through existing workflow/database evidence. Never put secrets in chat or source control.
- Do not put database URLs, passwords, Firebase service-account JSON or Supabase service-role keys in source control or chat.

## Exact next sequence — resume here, without repeating completed phases

1. Phase 6.52 is merged. Backend tests and Docker build are green; Flutter analyze/tests are green and the identical mobile source produced a verified test APK. The final main-branch packaging run may still be finishing.
2. Confirm the deployed `/api/v1/learners/{learner_id}/question-bank/readiness` endpoint responds and reports the actual eligible, verified-history and generated-question counts.
3. Restore one approved official HTTPS path from the research runtime. The current-source timeout and legacy TLS failure must be fixed by a supported endpoint or authorized network/hosting change—not by weakening certificate verification, enabling unsafe legacy renegotiation, or bypassing robots/terms.
4. Run `official-source-research` and stop if it fails or persists zero candidates.
5. Run `official-paper-processing`; validate download/dedup/storage/extraction counters.
6. Run `official-answer-key-verification`; inspect review states, matched pairs, resolved answer records and real source-linked exam appearances.
7. Refresh the mobile dashboard and confirm the readiness counts increase. Start and submit a timed test only when the eligible count is nonzero; check historical provenance on questions pulled from exam history.

**Resume checkpoint:** Phase 6.52 pool integration → approved official TCP + certificate-validated TLS → nonzero persisted discovery → extraction/OCR → official answer-key reconciliation → source-backed exam history → readiness endpoint and mobile test. Never treat an empty-queue green job as end-to-end completion. Do not restart Phase 1 or reimplement Phases 2.2–2.4.


## 2026-12-23 content-work checkpoint — GK Previous Paper SR-11 to SR-15

This content batch is separate from the existing Phase 6.56 official-source pipeline; it does not change or bypass that phase's verification gates.

- Processed the GK/GS section for all five source PDFs and added **318 examination-context candidate entries**: SR-11 40, SR-12 40, SR-13 98, SR-14 100 and SR-15 40. SR-13 Q31/Q88 are excluded because the RPSC official final key deletes them.
- The first 40 GK questions in SR-11/SR-12/SR-15 match across those three papers. Each paper keeps its own exam identity, answer-key reference and source-PDF page. Total distinct normalized Hindi stems: 238; repeated exam appearances: 80.
- Every candidate has a Hindi stem, four Hindi options, Hindi answer/explanation, concept mapping and source-page provenance. The master topic catalogue now has 311 subtopic concepts, including India General Studies and Educational Psychology; the offline Rajasthan Study screen continues to expose only its original five Rajasthan subjects.
- All 318 records intentionally remain `NEEDS_REVIEW` and `CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM`; no production DB writes or reviewer approvals were made. Manual explanation flags: SR-13 Q19/Q41 and SR-14 Q90. SR-14 is linked to a model key, not a final key. SR-11/12/15 shared GK Q1–Q40 are confirmed by the 28-10-2026 RPSC Lecturer (Ayush) publication as having the same answers across all eight subject papers; each asset retains its own subject-specific final-key PDF URL and official-final-key status.
- Detailed records: `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR11_TO_SR15_QUESTION_TRACKER.csv`; audit: `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR11_TO_SR15_IMPORT_AUDIT.md`.

**Scope boundary:** SR-11, SR-12 and SR-15 contain 110 specialist Ayurveda questions each after GK Q1–Q40. Those 330 subject-specialist questions are not part of this GK import and remain outside this batch.

**Next content actions:** complete independent answer-key reconciliation and page-image proofread; resolve the three flagged explanations; obtain reviewer approval before any promotion to the verified learner question bank. Only after that, proceed to any wider specialist Ayurveda import as its own subject-wise batch. Do not repeat the SR-11–SR-15 extraction or replace these trackers.


## 2026-12-24 content continuation — SR-19 to SR-25 / SR-21 Q1-Q10

This is a manual-user-source Previous Paper content lane under Phase 6.56. It does **not** clear the official-source connectivity gate in Phase 2.2, and it does not promote any item into the verified history or Quiz pool.

- SR-19..SR-25 tracker inventory remains **900** paper appearances. Current app candidate assets contain **805** rows: SR-19 100, SR-20 148, SR-21 10, SR-22 98, SR-23 149, SR-24 150, SR-25 150. Five questions remain excluded because the RPSC final-key record marks them deleted (SR-20 Q68/Q149; SR-22 Q6/Q28; SR-23 Q116).
- Corrected SR-21's earlier OCR-based identity mismatch by inspecting the original cover image from artifact #17765181559. It is PTI & Librarian (Sanskrit College Education), Paper-III, General Studies of Rajasthan; exam 03-05-2025, Paper Code 40 / Booklet SPL-25. The previous Secondary Education / 03-10-2025 blocker was false.
- Added SR-21 Q1-Q10 with source-image matching on PDF pp.2-3, four substantive Hindi options, Hindi answers/explanations, official RPSC model-key option matches and mapped subtopics. RPSC key is a model key issued 15-05-2025; final-key reconciliation and independent review remain pending. Q4 uses a new offline-only Rajasthan-script subtopic.
- Aggregate offline Previous Paper candidate count is **2040** and English-original count is **743**. The new items are `NEEDS_REVIEW`, candidate-only and `live_database_write=false`. No production DB mutation, VERIFIED promotion, Previous Exam approval or Quiz admission occurred.
- Regression coverage added for loader counts, model-key values, option counts, page locators, concept-ID namespace and subject → topic → subtopic navigation. Exact-head backend and Flutter GitHub Actions are running; record pass/fail and APK artifact only after the same-head jobs finish.
- Detailed tracker: `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR19_TO_SR25_QUESTION_TRACKER.csv`; visual QA: `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR19_TO_SR25_VISUAL_QA_LOG.md`; full import audit: `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR19_TO_SR25_IMPORT_AUDIT.md`.

**Next content slice:** SR-21 Q11-Q20, in order, with original page-image proof, exact four-option transcription, official model-key position, Hindi explanation, canonical concept mapping, tracker update and tests. Keep Phase 6.56 `IN_PROGRESS`; Phase 6.57 remains gated until official syllabus inventory/mapping and independent-review acceptance are satisfied. Continue to show Phase 2.2's approved-official-HTTPS blocker separately.


## 2026-12-24 — Manual Previous Paper content lane: SR-21 Q1-Q20

This remains a Phase 6.56 source-backed review-only content increment, not a Phase 6.57 sign-off and not a replacement for the official-source connectivity gate tracked under Phase 2.2.

- SR-21 cover corrected to PTI & Librarian (Sanskrit College Education Department), Paper-III General Studies of Rajasthan, 03-05-2025, Paper Code 40 / Booklet SPL-25.
- SR-21 Q1-Q20 now have source-image checked Hindi questions, four substantive options, RPSC 15-05-2025 model-key options, Hindi explanatory drafts and canonical subject/topic/subtopic mappings. Source pages 2-5 were visually checked.
- App candidate asset count for SR-19..SR-25 is **815** of 900 paper appearances; the five RPSC-deleted questions remain excluded. SR-21 has 20 imported and 80 remaining.
- Aggregate offline Previous Paper candidates: **2050**; English-original candidates: **753**. Two offline-only concepts were added (Bikaner painting style; Ghudla festival).
- All candidates remain NEEDS_REVIEW, candidate-only and live_database_write=false. No final-key approval, production DB write, migration or Quiz promotion.
- Updated content tests, Flutter Previous Exam topic-navigation regression tests, tracker and QA log. The old Q1-Q10 asset filename was replaced by the truthful Q1-Q20 filename.
- Current workflow status is being verified against exact main HEAD; do not claim an APK or CI pass until successful jobs complete.

**Next action:** SR-21 Q21-Q30, sequentially, with the same source-image/key/explanation/taxonomy/test gates. Phase 6.56 remains IN_PROGRESS; Phase 6.57 remains gated; Phase 2.2 official-source HTTPS/access blocker remains separate and active.

## 2026-12-30 — Current CI repair and source-order handoff

- Verified main parent before repair: `8833824d7c2cba5b24ce1a076f557095eec0ed37`. Exact-HEAD Backend run [#52547628117](https://github.com/snchat78-svg/AI-COMP/actions/runs/52547628117) completed SUCCESS. Exact-HEAD Flutter run [#52547627923](https://github.com/snchat78-svg/AI-COMP/actions/runs/52547627923) completed FAILURE: dependency resolution, Dart analysis, release-mode APK build, APK verification and upload all succeeded; `flutter test` failed with **78 passed, 168 failed**.
- The test run uploaded artifact [#18165551895](https://github.com/snchat78-svg/AI-COMP/actions/runs/52547627923/artifacts/18165551895), 28,159,862 bytes, GitHub digest `sha256:0ed9d01c467282d320fb4d488dee79e1a0574bc2c46f4f526a37e6f8bee44c2c`. This run is not an approved final APK because the full mobile suite failed; the CI artifact is for preview/testing only.
- First common loader failure was the SR-37 guard in `LocalPreviousPaperCandidates._readSeriesGkAsset`. Two underlying source-data defects were isolated:
  - Q50 had blank `concept_id` and a conflict-only `canonical_mapping_status`, so it had no permissible local review topic lookup. Kept the permanent concept ID blank and set an explicit `SUBTOPIC_REVIEW_PENDING_LOCAL_SR37_HOSPITAL_MANAGEMENT_STATISTICS` mapping status. The official-key/statistics conflict flags and answer position remain unchanged.
  - Q101–Q105 had a field transposition: the Hindi explanations were in `pdf_page`, integer 22 was in `explanation_hi`, and source page references/anchors included the explanation text. The canonical SR-37 tracker records all five on PDF page 22. Restored each existing Hindi explanation to `explanation_hi`, set `pdf_page=22`, and corrected the source-reference and PDF-page URL locators to page 22.
- Added regression assertions for Q50's local-only review mapping and Q101–Q105's Hindi explanation, page number and page locators. No question stem, option, final-key option, answer, source PDF, permanent concept ID, reviewer state or learner publish state was changed.
- SR-37 remains 149 active review-only candidates (Q1–Q149); Q150 remains officially deleted/excluded. All stay `NEEDS_REVIEW`, `CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM`, `live_database_write=false`. Expected local review total remains 3,781.
- The failed run also showed Question Bank widget timeouts and one offline one-liner topic assertion failure. Reassess them after the shared candidate-loader exception is fixed; they are not yet classified as independent product defects.
- No live database write, migration, VERIFIED/Quiz promotion or secret change occurred. Phase 6.56 remains **IN_PROGRESS**; Phase 6.57 remains **PLANNED/GATED**; Phase 6.58 and Phase 2.2 retain their prior blockers.

**NEXT EXACT ACTION:** inspect Backend and Flutter Actions for this repair commit at its exact main SHA. If Flutter has any remaining failures, isolate and fix the first evidenced issue, then rerun full mobile tests and Backend CI. Only after exact-head validation, continue SR-38 from its original source PDF and RPSC final answer key, then SR-39 and SR-40. Keep the earlier SR-1–SR-35 content gaps visible; do not declare SR-1–SR-40 complete.
