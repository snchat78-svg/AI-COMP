## 2027-01-02 — SR-46–SR-60 page-wise source extraction workflow added

- Revalidated `main` at `ceb71d18a4dd30817cf7a665a12ed8829eaf262a`; the SR-45–SR-60 source inventory audit is already committed. Fifteen source PDFs named SR-46 through SR-60 are present in `docs/sources/`, with exact filenames recorded in the inventory audit.
- Added `.github/workflows/extract-gk-20-dec-sr-46-to-60.yml` by extending the existing SR-41–SR-45 extraction pattern. It validates all 15 inputs, renders every PDF page, prefers embedded text and falls back to Hindi+English OCR, computes each PDF SHA-256, records the per-page method and rendered-image locator, and marks every page `needs_visual_review=true`.
- The workflow uploads rendered pages and all OCR/manifests as a bounded-retention Actions artifact, then safely persists page-wise text/index/manifest under `docs/sources/manual-paper-intake/raw-extraction/GK_20_DEC_2026_SR46_TO_SR60/` on `main` using a non-force rebase/push. Missing/encrypted PDFs or rendered-page mismatches fail the extraction job.
- This is source preparation only. It does not transcribe/approve individual questions, answer keys, Hindi explanations, topics or subtopics; it does not create candidate JSON or loader entries, and does not write the live DB. OCR requires subsequent page-image review; candidates remain subject to answer-key matching, duplicate checks and canonical topic review before app integration.
- The exact-parent test-only repair commit `ceb71d18a4dd30817cf7a665a12ed8829eaf262a` has Backend run [#53298127580](https://github.com/snchat78-svg/AI-COMP/actions/runs/53298127580) and Flutter run [#53298127625](https://github.com/snchat78-svg/AI-COMP/actions/runs/53298127625) in progress at this checkpoint; no mobile-test pass or new APK is claimed.

**NEXT EXACT ACTION:** inspect the SR-46–SR-60 extraction run created by this workflow commit and the exact-HEAD Backend/Flutter runs; persist OCR evidence, then verify covers and official answer keys before creating Hindi-only question candidates.

---

## 2027-01-02 — question-bank regression triage: source-range and Hindi test alignment

- Revalidated `main` at `64efe90bbd8a3da38a85e445d12da245f6298023`. Exact-parent Backend [#53247017796](https://github.com/snchat78-svg/AI-COMP/actions/runs/53247017796) succeeded; Flutter [#53247017769](https://github.com/snchat78-svg/AI-COMP/actions/runs/53247017769) reported 221 passed / 40 failed.
- Corrected test selection so repeated printed question numbers in different subject sections of the same series are not counted as part of another slice. Scoped SR-3/SR-4, SR-21, SR-26/SR-27, SR-30–SR-37, SR-40 and SR-45 tests to their declared question-number ranges and/or Hindi subject. Related-topic lookups now accept primary or related concept mapping while preserving the primary mapping checks.
- Aligned assertions to current bundle evidence: 4,350 candidate IDs/appearances; 2,454 candidates carrying English source fields; SR30 India/World includes international concepts; SR31 duplicate-options flag belongs to Q78; SR30 Q58–Q79 uses local review mapping; SR35 uses the recorded RPSC source title. SR34 Education Psychology completeness checks cover Hindi stem/options/answer/explanation only.
- Replaced `pumpAndSettle` in affected topic navigation widget tests with bounded waits for the expected rendered Hindi title/topic/search result. Added a bounded count wait for the two-result Hindi alias search. The offline Rajasthan history test resets its actual bundle cache and uses the canonical Hindi subject label; it continues to load repository assets.
- No source questions, answer keys, Hindi explanations/options, taxonomy, production database, migrations, secrets or candidate review states were changed. All candidates remain in their existing review-only lanes.
- Four long-running integration widget tests (SR11–SR15, SR16–SR18, SR30 Q59 and SR21 Q1–Q20) remain under investigation; none were skipped or weakened. No APK/release acceptance is claimed.

**NEXT EXACT ACTION:** inspect exact-HEAD Backend and Flutter checks for this repair; fix any additional evidenced failure before SR45 Q66 onward or SR46–SR60 extraction.

---

## 2027-01-02 — SR-45–SR-60 source inventory and Hindi-only intake preflight

- Revalidated default branch `main` at `37c9a5dd2cb260260f220900870ea0db8c44e855`; existing PRs #129, #145 and #146 were read for awareness only. No branch or PR was created or changed.
- Source inventory confirms files named `45. gk.pdf` through `60.pdf` (16 files) in `docs/sources/`. Exact paths, byte sizes and Git blob object IDs are recorded in `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR45_TO_SR60_SOURCE_INVENTORY_AUDIT.md`. Git blob IDs are repository metadata, not computed PDF SHA-256 values.
- SR-45 durable OCR evidence: PDF SHA-256 `7d84d90f330cf1fd906625c41ee82fd89e40d6db6ec8cad9b973c4d56e95a995`; 16/16 pages rendered/OCR-extracted; 28,991 selected text characters. Every page still has `needs_visual_review=true`; visual approval is not claimed. OCR cover identifies a 75-question General Studies-Coach Paper-I, Code OD, provisionally pending image review.
- Existing SR-45 local Previous Paper assets cover Q1–Q65 in seven ranges and contain 64 candidates; Q28 is held for diagram/key discrepancy. Prior intake notes list Q68 and Q71 as officially deleted. No SR-45 candidate asset after Q65 is currently present.
- Repository-tree search found no SR-46–SR-60 raw-extraction folders, question trackers or candidate JSON assets. Thus these source PDFs exist, but their cover identity, printed question counts, question/options, final-key match, page locators and topic mapping have not been established. No SR-46–SR-60 question is claimed extracted or loaded.
- User requirement: every app-visible stem, all available options, answer and explanation for this intake must be Hindi-only; do not add English translations or expose English question/option fields. Keep every new item `NEEDS_REVIEW`, local candidate-only and `live_database_write=false` until visual, final-key, duplicate and topic-review gates pass.
- Exact-parent-head Actions for `37c9a5dd2cb260260f220900870ea0db8c44e855`: Backend tests [#53244850968](https://github.com/snchat78-svg/AI-COMP/actions/runs/53244850968) SUCCESS; Flutter [#53244850913](https://github.com/snchat78-svg/AI-COMP/actions/runs/53244850913) remained IN_PROGRESS at inspection. Dart analysis, release-mode CI APK build, APK verification and upload passed; mobile tests were still running. Artifact [#18443274834](https://github.com/snchat78-svg/AI-COMP/actions/runs/53244850913/artifacts/18443274834), digest `sha256:85f5a7a0c144681a0975661d8c5c8ee95de97999a319a81566715d4d658e3e8e`, is a CI test APK only, not a Firebase-configured signed distributable.
- This audit changes no question asset, loader, pubspec, answer key, taxonomy, coverage CSV, database, migration, secret or reviewer state. Rajasthan one-liner coverage remains separate and unchanged; this work is Previous Paper intake.
- Phase states remain 6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; Phase 2.2 BLOCKED at official-source operational reachability. No acceptance gate is marked complete.

**NEXT EXACT ACTION:** inspect the terminal result of exact-parent Flutter run [#53244850913](https://github.com/snchat78-svg/AI-COMP/actions/runs/53244850913) and repair its first evidenced mobile-test failure before starting SR-45 Q66 onward or SR-46–SR-60 extraction.

---

## 2027-01-02 — SR-41–SR-44 source-language regression and aggregate count repair

- Reconciled live `main` at `7832db332a2e5996a3678008c2dc5dae2c2b1f9f`; existing open PRs #129, #145 and #146 were inspected for awareness only. No branch or PR was created.
- Asset audit: SR-41–SR-44 contain 289 distinct candidate rows (74/72/70/73). Exactly 213 rows have four English options; 76 source rows have no English-option transcription (SR-41 Q26–Q30, 23 SR-43 rows and 48 SR-44 rows). The Hindi four-option records are present. The prior test incorrectly required English options for every source row; the correction preserves source language and does not invent translations.
- The bundled loader returns 4,350 candidate appearances, with 3,815 distinct candidate IDs and 690 local-only concept mappings. The aggregate regression expected the stale value 3,893; corrected it to 4,350 while retaining the distinct-ID and mapping assertions.
- Updated the SR-41–SR-44 focused regression to assert the exact per-paper English-option counts (69/72/47/25), allow only either zero or four English options per row, and continue checking four Hindi options, answer-key status, source locator and review-only safeguards.
- Updated the SR-41–SR-44 integration note to describe source-language omissions accurately. No question content, answer key, canonical taxonomy, live DB, migration, secret, or review state was changed; all 289 remain NEEDS_REVIEW candidates.
- Live Actions at the pre-change HEAD: backend tests [#53087680132](https://github.com/snchat78-svg/AI-COMP/actions/runs/53087680132) SUCCESS; latest Flutter run [#53087674390](https://github.com/snchat78-svg/AI-COMP/actions/runs/53087674390) FAILURE on parent `0c44abdbe78e2ebf1f1004dab19edfbd9fa13c95`. No Flutter run was present for docs-only HEAD `7832db3`; this test-file change will trigger the Flutter workflow. Scheduled official paper processing [#53121078135](https://github.com/snchat78-svg/AI-COMP/actions/runs/53121078135) and answer-key verification [#53130320551](https://github.com/snchat78-svg/AI-COMP/actions/runs/53130320551) succeeded, while official-source discovery [#53111362264](https://github.com/snchat78-svg/AI-COMP/actions/runs/53111362264) failed at discovery. Success of the processing/verification jobs alone does not establish a newly ingested eligible paper.
- Newest listed APK artifact: [#18380881854](https://github.com/snchat78-svg/AI-COMP/actions/runs/53087668733), digest `sha256:3fb1d15853830ce2a0fbd99b0522da00993570a47fabd73eb72ab673ea772e97`, built from older HEAD `5faaa54d8da96fd702dce2521b9a873947f7fda8`; it is not an artifact for the current HEAD or this repair. Treat it as a CI test artifact, not a Firebase-configured signed distributable.
- Phase states remain 6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; 2.2 BLOCKED on operational official-source reachability. No phase acceptance gate is marked complete.

**NEXT EXACT ACTION:** inspect the new exact-HEAD Flutter Actions for this regression commit and repair the first remaining verified mobile-test failure before resuming any SR-40/SR-45 intake.

---

## 2027-01-01 — exact-HEAD CI diagnosis after SR-40/SR-45 seventh tranche

- Revalidated default branch `main` at `47320070f2cd5837d39a4f8cc4ca0bd9483c4ae4` (2026-12-31 11:51:45 UTC; commit “Add SR-40 Q46-49 and SR-45 Q62-65 review candidates”). No branch or PR was created. Existing open PRs #129, #145 and #146 were inspected for awareness only.
- Exact-HEAD push Actions: backend `tests` [#52959589990](https://github.com/snchat78-svg/AI-COMP/actions/runs/52959589990) SUCCESS, pytest **790 passed, 14 warnings**; topic candidate build [#52959589999](https://github.com/snchat78-svg/AI-COMP/actions/runs/52959589999) SUCCESS; Flutter [#52959590006](https://github.com/snchat78-svg/AI-COMP/actions/runs/52959590006) FAILURE.
- Flutter exact-HEAD job passed Dart analysis, release-mode APK build, APK verification and artifact upload, but mobile tests failed: **220 passed, 41 failed**. The job log identifies a stale aggregate expectation (test expects 3,893, loader returns 4,350), a separate SR-41–SR-44 assertion where `optionsEnglish` is empty for at least one row, and multiple `pumpAndSettle` timeouts / missing-topic assertions in `question_bank_screen_test.dart`. The SR-40 Q46–Q49 and SR-45 Q62–Q65 focused tests themselves passed. These are test/data-loader acceptance failures; do not mark Flutter validation green.
- Exact-HEAD APK test artifact [#18326514205](https://github.com/snchat78-svg/AI-COMP/actions/runs/52959590006/artifacts/18326514205), 28,365,471 bytes, digest `sha256:23f5fee1ae449ab28ece55f2a669b6f7b7cc14020caa1f60f1b3ce382ffe36f3`. This is a CI test artifact produced before the mobile-test failure; it is not proof of a Firebase-configured signed distributable or release acceptance.
- No question content, answer keys, taxonomy, source status, live database, migration, secret, or security policy was changed in this evidence/diagnosis unit. Existing SR-40/SR-45 records remain review-only candidates. Phase states remain 6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; 2.2 BLOCKED on official-source operational reachability.

**NEXT EXACT ACTION:** repair the SR-41–SR-44 English-option data/loader mismatch and aggregate candidate-count assertion first, then rerun exact-HEAD Flutter tests before any further SR-40/SR-45 intake.

---

## 2026-12-31 — SR-40/SR-45 seventh intake tranche

- Added 8 additional questions: SR-40 Q46–Q49 (4; original PDF pp.12–13) and SR-45 Q62–Q65 (4; original PDF p.13). Current local loader total for these source papers: SR-40 48, SR-45 64, combined 112.
- Question stems/options cross-checked against repository OCR and published question transcriptions; correct-option numbers reconciled to the official RPSC final keys. Hindi answer and explanatory rationale included in each row.
- Added local assets, pubspec/loader registration and focused Flutter regression tests; aggregate local candidate count assertions updated to 3,893 rows with 690 pending topic mappings.
- Every row remains NEEDS_REVIEW, candidate-only, canonical topic review pending, and live_database_write=false. Original page-image visual review and independent approval remain outstanding. Officially deleted SR40 Q6/Q85 and SR45 Q68/Q71 remain excluded; SR45 Q28 remains deferred due the diagram/key discrepancy.

**NEXT EXACT ACTION:** verify exact-HEAD Flutter tests, Dart analysis and release APK build/verification/upload; then proceed SR-40 Q50 onward and SR-45 Q66 onward.

---

## 2026-12-31 — SR-40/SR-45 sixth intake tranche

- Added 10 more candidates: SR-40 Q41–Q45 (5; original PDF pages 11–12) and SR-45 Q57–Q61 (5; original PDF pages 11–12). Cumulative local loader candidates are SR-40 44 and SR-45 60, combined 104.
- Question text/options were cross-checked with repository OCR and published text; answer-option numbers match the respective RPSC final keys (SR-40 dated 2024-01-10; SR-45 dated 2024-02-13). Hindi answers and explanations are included.
- Registered the two assets with pubspec and loader; added focused tests and updated aggregate counts to 3,885 candidates / 682 pending local concept mappings. Every row remains NEEDS_REVIEW and candidate-only, concept mapping pending, live_database_write=false.
- Original scanned-page visual QA and independent review are still outstanding. Official deleted items remain excluded (SR-40 Q6/Q85, SR-45 Q68/Q71); SR-45 Q28 remains deferred for the Venn diagram/key conflict. No verified learner-PYQ promotion or production DB write.
- Exact-head Flutter/pytest/build-candidate workflows must complete and be inspected before this content is considered validated or an APK is claimed.

**NEXT EXACT ACTION:** inspect exact-head CI, then continue SR-40 Q46 onward and SR-45 Q62 onward.

---

## 2026-12-31 — SR-40/SR-45 fifth intake tranche

- Added another 10 source-attributed MCQ candidates: SR-40 Q36–Q40 (5; original PDF p.11) and SR-45 Q52–Q56 (5; original PDF p.11). Cumulative loader candidates for SR-40: 39; SR-45: 55; combined: 94.
- Verified option numbers against RPSC official final keys (SR-40 key dated 2024-01-10; SR-45 key dated 2024-02-13) and transcribed question text against raw OCR and published question text. All new rows include four options, Hindi answer and explanation, PDF page and source provenance.
- Assets, local loader registrations and focused tests updated; aggregate test now expects 3,875 local rows and 672 pending local topic mappings. Every new row remains NEEDS_REVIEW/candidate-only/local DB false with canonical mapping and visual QA pending.
- Excluded official deletions remain SR-40 Q6/Q85 and SR-45 Q68/Q71. SR-45 Q28 remains deferred because the diagram transcription conflicts with the RPSC key. No verified learner PYQ promotion.
- Exact-head Actions for previous commits have been queued/in progress; new exact-head Flutter analysis/tests and release APK build/verification/upload are still required for this commit.

**NEXT EXACT ACTION:** inspect exact-head CI for this commit, then continue SR-40 Q41 onward and SR-45 Q57 onward.

---

## 2026-12-31 — SR-40/SR-45 fourth intake tranche

- Added 10 more review-only candidates: SR-40 Q31–Q35 (5; source PDF p.10) and SR-45 Q47–Q51 (5; source PDF p.10). Cumulative loader candidates for the two papers: SR-40 34, SR-45 50, combined 84.
- Question stems/options were cross-checked with the source PDF OCR and published question text; each selected option matches the official RPSC final key. Official deleted Qs remain excluded (SR-40 Q6/Q85; SR-45 Q68/Q71); SR-45 Q28 stays deferred due diagram/key disagreement.
- Registered assets in pubspec and offline loader; added exact-range regression tests; aggregate bundle assertions updated to 3,865 candidates and 662 pending local topic mappings. All rows remain NEEDS_REVIEW, candidate-only, concept mapping pending and live_database_write=false.
- Original scan page-image visual QA and independent review have not happened. These rows are not yet in the verified learner Previous Exam API. Current commit still needs exact-HEAD tests, Dart analysis, release APK build/verification/upload.

**NEXT EXACT ACTION:** verify exact-head CI for this tranche, then continue contiguous SR-40 Q36 onward and SR-45 Q52 onward, keeping Q28 deferred.

---

## 2026-12-31 — SR-40/SR-45 third intake tranche

- Added 17 question candidates: SR-40 Q20–Q30 (11; original PDF pp.7–9) and SR-45 Q41–Q46 (6; original PDF p.9). Cumulative local loader candidates: SR-40 29, SR-45 45, combined 74.
- Official deletions remain excluded (SR-40 Q6/Q85; SR-45 Q68/Q71). SR-45 Q28 is still deferred due the diagram-source conflict. Remaining ranges are not yet extracted.
- Added new JSON assets, loader registrations and focused tests; aggregate candidate assertions now expect 3,855 total rows and 652 pending local taxonomy mappings. All candidates remain NEEDS_REVIEW, candidate-only and live DB false; canonical concept approval and original-page visual QA remain pending.
- Exact-head CI on this commit must complete before the integrated candidate bank is considered validated.

**NEXT EXACT ACTION:** inspect exact-head CI and then continue SR-40 Q31 onward and SR-45 Q47 onward.

---

## 2026-12-31 — SR-40/SR-45 second intake tranche

- Added 23 more source-attributed review candidates: SR-40 Q7–Q19 (13; original PDF pp.3–6) and SR-45 Q31–Q40 (10; original PDF p.8). Cumulative locally loaded candidates for these two papers: SR-40 18, SR-45 39, total 57.
- Existing official deletions remain excluded (SR-40 Q6/Q85; SR-45 Q68/Q71). SR-45 Q28 stays deferred pending original Venn-diagram image inspection and key/transcription reconciliation. Other question ranges are not yet extracted in the app.
- Registered the new JSON assets in pubspec and the offline review loader; regression tests assert the added ranges and review-only flags. Updated aggregate local loader assertions to 3,838 records and 635 pending local taxonomy mappings.
- All records preserve the original paper SHA-256 and exact PDF page locators, official final-key URLs/status, four options, Hindi answers and explanations. Canonical concept IDs and reviewer approval remain pending; no learner verified-PYQ promotion or DB write occurred. Original page-image QA remains pending in the raw extraction manifests.
- Exact-head CI for previous content commits had not completed when this update was prepared; this commit also requires a complete green CI/APK cycle before validation.

**NEXT EXACT ACTION:** run exact-head CI for this second tranche; after it passes, continue the next contiguous SR-40 paper questions and remaining SR-45 question ranges without duplicating Q1–Q40.

---

## 2026-12-31 — update aggregate local-loader test after SR-40/SR-45 intake

- Reconciled the aggregate Flutter test with the 34 new SR-40/SR-45 review candidates: total rows 3,815 (from 3,781); pending local-only topic mappings 612 (from 578). This is a count-only assertion update; it does not change question content or promote any candidate.
- Exact-head CI on the immediately preceding intake commit c4c39c98c319a3a2437b7383878703531cd61680 is still running at the time of this update. Re-run and require exact-head Flutter tests, release APK build/verification/upload and backend tests on this commit before calling the intake validated.

**NEXT EXACT ACTION:** verify exact-head CI and inspect any failing candidate guard before expanding to further SR-40/SR-45 question numbers.

---

## 2026-12-31 — SR-40/SR-45 first source-question intake tranche

- At main HEAD 607c9ca187303b280fb38eeff45827000190f417, added 34 candidate records to the existing offline local Previous Paper review loader: SR-45 Q1–Q27 and Q29–Q30 (29 records; Q28 deferred because its Venn-diagram image cannot be reliably reconstructed from OCR and the available transcription conflicts with the official key); SR-40 Q1–Q5 (5 records). SR-40 Q6 and Q85 are official-key deletions; SR-45 Q68 and Q71 are official-key deletions. The other questions are not represented as complete papers yet.
- Each record has Hindi stem, four Hindi options, English stem/options, selected option, Hindi answer and explanation, original paper URL/page, source file SHA-256, RPSC final-key URL/status, topic/subtopic labels, and an explicitly pending canonical-mapping status. The existing local loader groups pending mappings; no concept IDs were assigned. All stay NEEDS_REVIEW, candidate-only and live_database_write=false.
- SR-45 source PDF SHA-256: 7d84d90f330cf1fd906625c41ee82fd89e40d6db6ec8cad9b973c4d56e95a995; key issued 2024-02-13. SR-40 source PDF SHA-256: 5a35d38374b13a86843480cc494d1e437316325bca902d71fcf59c1bc1ee8b7e; key issued 2024-01-10. OCR manifests mark every source page for original-image visual review; this intake records that blocker and does not claim image QA.
- Added the two JSON assets to `pubspec.yaml`, registered them in the offline loader, and added focused regression tests. No server DB writes, migrations, or candidate promotion.
- The parent SR-1 field repair commit `607c9ca` had Backend tests success and Dart analysis success, while its release APK build was still in progress when this content batch was prepared. This content commit must be treated as provisional until its own exact-HEAD Flutter analysis, release APK, APK verification/upload, and mobile tests complete successfully.

**NEXT EXACT ACTION:** verify exact-HEAD CI for this 34-record integration; if any Flutter tests fail, fix the relevant schema/content mismatch before extending extraction into the remaining SR-40 and SR-45 question numbers.

---

## 2026-12-31 — SR-1 Q61–Q70 answer/explanation field repair

- Start-of-work `main` was revalidated at 4f6fe8e8fafa55d92880ac00b6b465bfa7de1689; no branch or PR was created.
- Exact-HEAD Flutter run [#52908654365](https://github.com/snchat78-svg/AI-COMP/actions/runs/52908654365) completed with Dart analysis and release-mode APK build/verification/upload successful, but `flutter test` failed (**78 passed, 169 failed**). The first deterministic failure was the SR-1 shared-loader guard: Q61–Q70 had their detailed Hindi rationale stored in `answer_in_hindi` while `explanation_hi` was an empty/non-string value; Q64–Q70 also stored evidence URLs in that wrong field.
- Corrected only SR-1 Q61–Q70: `answer_in_hindi` now contains the selected official-keyed option text; the existing detailed rationale is moved verbatim into `explanation_hi`; existing evidence URLs are preserved in `explanation_source_urls`. Question stems, options, key option numbers, source pages, source URLs, IDs, topics and official-key status were not changed.
- Added regression assertions for each Q61–Q70 that answer text matches the selected option and Hindi explanation is non-empty. All 99 SR-1 rows remain `NEEDS_REVIEW` and candidate-only; no DB write/promotion occurred.
- This is a repair to an existing Phase 6.56 data/loader acceptance blocker, not SR-40/SR-45 intake. SR-40/SR-45 extraction remains pending. Exact-head CI for the repair commit is not yet available.

**NEXT EXACT ACTION:** verify the repaired commit's exact-HEAD Flutter and Backend Actions; only after the loader/test baseline is green, continue SR-40 then SR-45 extraction from the existing raw page transcription with OCR ambiguity held for image verification.

---

## 2026-12-31 — SR-41 to SR-44 local Previous Paper loader integration

- Main-only implementation; starting HEAD `0596cf075e21f2fd19468ae0bd2e5cad451c83fb`. App integration commit [ccc66d5](https://github.com/snchat78-svg/AI-COMP/commit/ccc66d59c0d32dd693d26003872407539a3d1eb9); tracker status commit [e8a4cdd](https://github.com/snchat78-svg/AI-COMP/commit/e8a4cddafe110da41a335b55d511924ef1ebcfd5). No branch or PR created.
- Registered 11 existing SR-41–SR-44 candidate JSON assets in Flutter `pubspec.yaml` and `LocalPreviousPaperCandidates.loadAll()`: SR-41 **74/75** (Q75 deleted), SR-42 **72/75** (Q20/Q34/Q71 deleted), SR-43 **70/75** (Q7/Q13/Q30/Q42/Q71 deleted), SR-44 **73/75** (Q35/Q58 deleted). Total **289** local review candidates.
- Every integrated record has subject/topic/subtopic labels, Hindi stem, four Hindi and four English options, answer option, Hindi answer/explanation, PDF page/source URL and matching RPSC official-final-key status. Permanent `concept_id` remains blank and each item preserves its `SUBTOPIC_REVIEW_PENDING_SR41`–`SR44` state; the app uses the pre-existing `local-review:` grouping key. This is not a permanent taxonomy assignment or independent syllabus approval.
- All 289 remain `NEEDS_REVIEW`, `CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM`, and `live_database_write=false`. No verified/PYQ/Quiz promotion, production DB write, migration, seed, secret or security change. Canonical Rajasthan hierarchy remains 5 subjects / 28 topic groups / 137 concepts.
- Focused Flutter regression added for candidate IDs/counts, question-number exclusions, supplied topics/subtopics, Hindi and bilingual options, answers/explanations, source provenance, final-key status and review-only safeguards. SR-41–SR-44 tracker statuses now say `REVIEW_ASSET_REGISTERED_IN_LOCAL_PREVIOUS_PAPER_LOADER` for all 289 active rows; official deletions remain excluded.
- SR-40 and SR-45 already have raw page OCR/render outputs. Preliminary cover OCR: SR-40 is a 150-question General Studies Paper-I (Paper Code II, booklet WEPO-32); SR-45 is a 75-question General Studies-Coach paper (Paper Code OD). These cover details still require image verification; no question-level candidates or verified official final-key match is claimed for these two papers.
- Exact-HEAD Flutter/backend Actions for the integration commit are being checked. No new-head APK or Firebase-configured signed distributable is claimed until Actions verifies it. Phase state unchanged: 6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; 2.2 BLOCKED on official-source operational reachability.

**NEXT EXACT ACTION:** verify the SR-40/SR-45 rendered covers and locate matching official RPSC final keys, then transcribe SR-40 first in question-number order while holding any unreadable stems/options.

---

## 2026-12-31 — Phase 6.56 evidence recheck; official page-image gate still blocked

- Reconciled live `main` at start: `90a4538b629381b2f010377501405c2a0074c9e6` (commit “Correct SR-44 Q1-Q75 tracker against final key”). No branch or PR was created. Existing open PRs #129, #145 and #146 were inspected for awareness only; none was used as an implementation lane.
- Retried the supported official PDF page-image route for the existing Batch 18 urban-centre evidence at the Government of Rajasthan Finance Department Economic Review 2024-25 URL: https://finance.rajasthan.gov.in/docs/budget/statebudget/2025-2026/EconomicReviewE.pdf (section “Cities/Urban agglomeration (UAs) with population of 1 lakh and above”, printed p.71). The supported viewer again returned “URL is not accessible via this tool”. A separate retry for the official CGWB Western Region *Ground Water Year Book Rajasthan 2021–22* PDF (Table 4, printed p.16 / PDF p.25) returned the same access failure. This is a viewer/tool reachability blocker, not evidence that the official sources or facts are invalid. No visual page QA or independent review is claimed; RGEO-URB-001–005 and RGEO-RBC-001–005 remain NEEDS_REVIEW.
- Exact-main push run for `90a4538b629381b2f010377501405c2a0074c9e6`: [tests #52722516431](https://github.com/snchat78-svg/AI-COMP/actions/runs/52722516431) SUCCESS; pytest **790 passed, 14 warnings in 8.40s**, API container image build succeeded. This run did not execute Flutter. No exact-HEAD Flutter analysis/test/release APK evidence was found for this SHA; therefore Flutter validation and an APK built from this HEAD are not claimed.
- Newest listed mobile APK artifact at inspection is artifact [#18229965063](https://github.com/snchat78-svg/AI-COMP/actions/runs/52722001528/artifacts/18229965063), 28,159,615 bytes, digest `sha256:8a80cc2688da4a0e703db2042c0a21a2f637094eaa74d85e298583e1e82dbaee`; it was built from older SHA `dd42c4cc689ffa0bd955f56774119e1eb66dc40d`, not current `main`. It is not evidence of a current-HEAD or Firebase-configured signed distributable.
- No new question records, answer keys, source locators, candidate promotions, code changes, DB writes, migrations, seeds, secret changes or security-policy changes were made in this evidence-only unit. Coverage counts and the canonical Rajasthan hierarchy were left unchanged.
- Phase 6.56 remains **IN_PROGRESS**; Phase 6.57 **PLANNED/GATED**; Phase 6.58 **BLOCKED**; Phase 2.2 **BLOCKED** on operational official-source reachability. No phase acceptance gate is cleared by this run.

**NEXT EXACT ACTION:** resume the existing Rajasthan-first Phase 6.56 queue with the first unprocessed, source-backed item whose official page text and exact locator are reachable; run exact/semantic duplicate preflight against the current assets and keep every AI-created record NEEDS_REVIEW. Do not advance to Phase 6.57 or promote any draft.

---

## 2026-12-30 — SR-37 loader metadata repair after exact-main Flutter failure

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

---

## 2026-12-28 — SR-28 Q20–Q30 candidate-count regression repair

- Retried supported page-image access for the official Rajasthan Economic Review 2024-25 English PDF (printed p.71 / PDF page 108); the supported PDF URL remains inaccessible. Searchable official text continues to corroborate the five existing urban-centre values only. No visual QA or independent review is claimed; RGEO-URB-001–005 remain NEEDS_REVIEW.
- Exact-main CI on the pre-fix HEAD `997967c9728431f951711c9a53f1522487ddebde` exposed a deterministic SR-28 metadata mismatch: `gk_20_dec_2026_sr28_statistics_q20_30_candidates.json` contained ten item rows (Q20–Q26, Q28–Q30) but declared `candidate_count: 9`, while the loader and existing regression expected ten. The shared loader guard threw `SR-28 GK candidate asset review guard is invalid`, cascading into unrelated bundle/topic tests.
- Corrected only the asset metadata to `candidate_count: 10` and description “ten readable”; Q27 remains skipped, no question rows or answers changed. Added a focused Flutter regression asserting the metadata count, item count and review-only safety fields.
- Commits: asset [eba3626](https://github.com/snchat78-svg/AI-COMP/commit/eba36269aac20a559e4a4f25e1cb225be71891f2); regression [fc6ea31](https://github.com/snchat78-svg/AI-COMP/commit/fc6ea31a1f7500fd0a945dde9f996d9a362f9c2d). Current main after this work unit: `fc6ea31a1f7500fd0a945dde9f996d9a362f9c2d`.
- Pre-fix exact-head Actions: Flutter [#52082139556](https://github.com/snchat78-svg/AI-COMP/actions/runs/52082139556) failed: 69 passed, 152 failed; first failure was the SR-28 metadata guard, followed by cascading candidate loader/topic screen failures and three 10-minute topic screen timeouts. Candidate-build workflow [#52082139649](https://github.com/snchat78-svg/AI-COMP/actions/runs/52082139649) validated its 240 tracker/key rows but its publish step failed because there was nothing new to commit (the generated files were already on main). Backend [#52082139524](https://github.com/snchat78-svg/AI-COMP/actions/runs/52082139524) passed. Scheduled official answer-key verification [#52094346788](https://github.com/snchat78-svg/AI-COMP/actions/runs/52094346788) and official paper processing [#52083588034](https://github.com/snchat78-svg/AI-COMP/actions/runs/52083588034) passed.
- Newest available APK artifact at inspection: ID `17737045951`, SHA-256 `60fd4f182b0ca84dcebb973b52c2339ada2a37b0597db662576c651fd011d982`, run [#51507771152](https://github.com/snchat78-svg/AI-COMP/actions/runs/51507771152), built 2026-12-24 from older HEAD `70f711143449c71b3507463b70fbe3291071d705`. It is not a build of the repaired HEAD; Firebase-configured signed distributable status is not established.
- Phases: 6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; 2.2 BLOCKED on operational official-source reachability. No database writes, migrations, seeds, candidate promotion or security bypass. Rajasthan topic hierarchy and question-bank coverage counts unchanged.

**NEXT EXACT ACTION:** inspect exact-HEAD Flutter and Backend Actions for `fc6ea31a1f7500fd0a945dde9f996d9a362f9c2d`; resolve the first remaining verified failure before any new content intake.
 
---

## 2026-12-26 — SR-30 GK intake checkpoint

- Added 13 SR-30 Rajasthan GK candidates Q80–87/Q96–100; bilingual options, Hindi answers/explanations, final-key options and exact concept/page provenance. Candidate asset is offline-only and all rows NEEDS_REVIEW.
- Q94 is the only deleted item in the newly processed tail; Q100 is a valid Q2? correction: official final key option 2 (सलहदी तंवर). Q88/Q89/Q90–Q93/Q95 are held due incomplete OCR/number mapping. No question text guessed.
- SR-30 tracker is complete as a 100-question ledger; 13 candidate rows, seven OCR holds, Q94 deleted in this segment. SR-30 app candidate count expectation has risen to 2,820 globally.
- Flutter pubspec, loader and regression test cover the new asset. Exact-head Flutter run #51927072662 and Backend run #51927072710 were queued; phase gates do not pass until their actual results and APK checks are inspected.
- Phase 6.56 remains IN_PROGRESS; 6.57 remains PLANNED/GATED; 6.58 BLOCKED; 2.2 BLOCKED on operational official-source reachability.

**NEXT:** inspect those exact-head CI runs and resolve the first evidence-confirmed failure before advancing the SR26–SR35 source queue.

---

## 2026-12-26 — SR-26/34/35 question-bank reconciliation

- SR-34 Indian/World GK: 25 new offline review candidates; RPSC FINAL key text matched for all 25 (24-01-2025). Q34 deleted; Q9/Q10/Q11/Q14/Q16/Q18/Q37/Q51/Q57 held as OCR unreadable. No screenshot-based QA or independent reviewer sign-off.
- SR-35 Indian/World GK: 28 new offline review candidates; RPSC FINAL key text matched (29-02-2024). Q9/Q33 unreadable; Q15/Q29/Q60/Q78/Q94/Q100 officially deleted. Together with 45 existing Rajasthan-GK items, the 100-row SR-35 tracker records 73 candidate rows, 2 OCR holds, 6 deleted exclusions and 19 later Educational Psychology rows.
- SR-26: all Q1–Q100 already exist in local candidate assets; repaired its 90-row tracker by adding the ten omitted candidate references Q67/Q76/Q78/Q82/Q84/Q88/Q90/Q91/Q93/Q97. Do not create a second set of these questions. Its answer provenance remains RPSC MODEL key (22-10-2024), not final-key verified.
- Flutter offline assets/loader/tests include SR-34 and SR-35. Expected aggregate 2,807 is not CI-verified yet. Prior Flutter lint issue for unused SR32/SR33 path constants was fixed by using those constants in the loader. No tests or APK claims on the new HEAD until exact-main Actions reports.
- All newly drafted entries remain `NEEDS_REVIEW`, candidate-only and `live_database_write=false`; the learner's verified Previous Exam route remains separate.
- Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; 2.2 BLOCKED on official-source operational reachability.

**EXACT NEXT ACTION:** inspect exact-main Flutter and Backend Actions for the latest question-bank test commit; resolve only verified failures, then continue the source-order tracker queues.

---

## 2026-12-26 — Live reconciliation and SR-34 stage-2 update

- SR-34 now has 25 additional Indian/World GK review candidates (Q29–Q33, Q35–Q36, Q38–Q50, Q52–Q56), in `gk_20_dec_2026_sr34_indian_world_gk_q29_57_candidates.json`; source page images and the linked official final-key PDF were unavailable in the current run, so all remain review-only. Q37/Q51/Q57 are OCR skips, Q34 remains deleted, and Q9/Q10/Q11/Q14/Q16/Q18 remain deferred.
- **Supersedes the stale SR-26 Q51–Q100 pending note below:** the five 10-question candidate assets Q51–Q60 through Q91–Q100 are present on `main`, registered in pubspec, and loaded by the local candidate loader. They must not be re-entered. The SR-26 tracker has only 90 question rows; reconcile its omitted ten numbers/deletion evidence before marking the paper bookkeeping fully closed.
- The Previous Paper offline candidate aggregate is expected to increase 2,754 → 2,779. Exact-head Flutter regression is pending; no verified-history or live DB promotion.
- Phases unchanged: 6.56 IN_PROGRESS; 6.57 PLANNED and gated; 6.58 BLOCKED; 2.2 BLOCKED on operational official-source reachability.

**EXACT NEXT ACTION:** inspect SR-34 OCR for Q9, Q10, Q11, Q14, Q16 and Q18; add only complete, source-located four-option items, and log any unreadable remainder before proceeding to SR-35's 30-question Indian/World GK queue.

---

## 2026-12-25 — SR-26 Q1–Q50 Previous Paper import

- Verified source identity: RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan Paper-III, PAS-24, exam 08-09-2024, 100 questions. Official RPSC MODEL key issued 22-10-2024; final key reconciliation not established.
- Added 50 sequential page-matched Hindi review-only candidate rows, in five ten-question assets Q1–10, Q11–20, Q21–30, Q31–40 and Q41–50. All use unique SR-26 question IDs, four substantive Hindi choices, source English text/options, Hindi answer/explanation, exact paper/page reference, source SHA-256, model-key provenance and existing canonical topic/subtopic.
- Local Previous Paper aggregate expectation = **2,279**. Data preflight verified 50 rows, 50 distinct IDs, four Hindi and English options each, non-empty Hindi explanations, explicit SR-26 reference on every item, and no unresolved concept IDs.
- Q11 flagged for an answer-source disagreement; model-key answer retained as review candidate only. Q49 explanation correctly references 30-day compensation payment under Rajasthan Guaranteed Delivery of Public Services Rules 2011 rule 16(1).
- Machine-readable 100-question tracker: `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR26_QUESTION_TRACKER.csv`; Q1–Q50 imported to the local candidate bank; Q51–Q100 still pending.
- Backend run [#51734418672](https://github.com/snchat78-svg/AI-COMP/actions/runs/51734418672) on the prior Q1–Q40 main SHA: **790 passed, 14 warnings**, API image build passed. Q41–Q50 exact-HEAD Backend [#51734692822](https://github.com/snchat78-svg/AI-COMP/actions/runs/51734692822) and Flutter [#51734692831](https://github.com/snchat78-svg/AI-COMP/actions/runs/51734692831) were in progress at the previous status check; no new APK is claimed. Firebase distributable gate is skipped.
- All candidates remain `NEEDS_REVIEW`, candidate-only and `live_database_write=false`. No live DB, migration, seed, verified-history, learner Previous Exam or Quiz promotion. Rajasthan one-liner coverage totals unchanged.

**EXACT NEXT ACTION:** continue **SR-26 Q51–Q60**, using original PDF page images and official answer-key alignment. Finish Q51–Q100 before moving to SR-27.

---

## 2026-12-25 — SR-26 to SR-35 exact-main QA checkpoint

- Latest source/test main SHA: `d1045ed6a17d8f241dfa9909b6ee6c9c621126a6`. Regression fix [d1045ed](https://github.com/snchat78-svg/AI-COMP/commit/d1045ed6a17d8f241dfa9909b6ee6c9c621126a6) corrects an English-option String assertion only.
- Backend exact-head [#51727163615](https://github.com/snchat78-svg/AI-COMP/actions/runs/51727163615): **790 passed, 14 warnings**, API container build PASS.
- Flutter exact-head [#51727163600](https://github.com/snchat78-svg/AI-COMP/actions/runs/51727163600): Dart analysis PASS; client tests still IN_PROGRESS; release APK build/verification/upload not reached; Firebase distributable gate SKIPPED.
- SR26–35 page extraction [#51726716554](https://github.com/snchat78-svg/AI-COMP/actions/runs/51726716554) still processing pages/OCR; no artifact or questions imported yet. Audit contains all ten source paths.
- Phase 6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; 2.2 BLOCKED.

**NEXT:** inspect the completed ten-PDF extraction artifact and official cover/key evidence before adding any question candidate.

---

## 2026-12-25 — SR-26 to SR-35 intake/extraction started

- Current Phase 6.56 work unit: ten existing source PDFs inventoried; no prior SR26–35 extraction or candidate assets existed.
- Regression test repaired at [88efa38](https://github.com/snchat78-svg/AI-COMP/commit/88efa388872c0a0350b09b018c1dbd643c4e7ea8): exact supplementary subject subtopic counts are India GS 42, Educational Psychology 12, Hindi 7, English 6, PR/Journalism 5 (72 total, rather than stale 56).
- Page extraction workflow [commit 8b96536](https://github.com/snchat78-svg/AI-COMP/commit/8b96536e87cc68b492a17e67b5b80239975b9994); run [#51726716554](https://github.com/snchat78-svg/AI-COMP/actions/runs/51726716554) status `in_progress`. Backend run [#51726716569](https://github.com/snchat78-svg/AI-COMP/actions/runs/51726716569) status `in_progress`, both on exact SHA `8b96536e87cc68b492a17e67b5b80239975b9994`.
- No SR26–35 candidate rows yet; source identity/key/page review still pending. Existing 6.56 remains **IN_PROGRESS**; 6.57 **PLANNED/GATED**; 6.58 **BLOCKED**; Phase 2.2 **BLOCKED**.
- No phase gate waived; no live database or Quiz changes.

**NEXT:** validate completed SR26–35 extraction artifact and identify papers/answer-key sources before question candidate authoring.

---

## 2026-12-25 — Phase 6.56 official PDF text audit; visual gate still blocked

- Starting `main` HEAD: `f40cb5f103f58eb99051231f99492031c9e6c8fd`; open PRs #129/#145/#146 inspected for awareness only.
- CGWB official PDF page-image attempt for Table 4 (printed p.16 / PDF p.25) failed through both direct open and supported screenshot (page index 24). No mirror or security bypass used.
- Official-domain PDF text extraction succeeds: Table 4 lines 959–983 list Banganga 8,583, Ghaggar 5,202, Shekhawati 9,751, Sukli 990 and West Banas 1,831 sq km. This corroborates existing Batch 28 text values only; it does not satisfy visual QA or independent review.
- Batch 18 remains 25/25 NEEDS_REVIEW. No new candidate rows, DB/migration/seed changes, promotions or Quiz/Previous Exam publication.
- Exact starting-HEAD backend run [#51717113768](https://github.com/snchat78-svg/AI-COMP/actions/runs/51717113768) remained QUEUED with pytest queued; no exact-HEAD Flutter run or artifact was available. No APK readiness claim.
- Phase status unchanged: **6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; Phase 2.2 BLOCKED**.

**NEXT ACTION:** retry supported page-image access for the official Batch 18 source pages; do not claim visual QA until the original page images are accessible.

---

## 2026-12-24 — Batch 28 exact-HEAD CI diagnosis and Flutter retry

- Reconciled current main HEAD `f3b6ca946fc88a37858929f0a74ca67a41547f33`; the previous Batch 28 increment is already present. Open PRs #129, #145 and #146 were inspected for awareness only; no branch or PR lane was created.
- Exact-HEAD backend workflow [#51506957005](https://github.com/snchat78-svg/AI-COMP/actions/runs/51506957005): **SUCCESS**; pytest and API container image build both passed. The job summary does not expose a reliable pytest count.
- Exact-HEAD Flutter workflow [#51506956796](https://github.com/snchat78-svg/AI-COMP/actions/runs/51506956796): Dart analysis **PASS**; mobile tests **141 passed**. Release APK build failed because Maven Central returned HTTP **429 Too Many Requests** while resolving Kotlin Gradle artifacts; this is a transient dependency-rate-limit failure, not a source/test failure. APK verification/upload were skipped; no APK artifact exists for this HEAD. Firebase distributable configuration gate was skipped.
- Reran only the failed Flutter job (attempt 2) on the same exact SHA; GitHub accepted the retry and it was **QUEUED** at checkpoint time. No Gradle dependency/security workaround was introduced. Latest listed APK artifact #17736023126 belongs to older SHA `a1e8b947a7402ddeeef50d6bcaa0e47f80938359`, so it is not a Batch 28 artifact.
- Batch 28 content remains 5 source-attributed Rajasthan Geography candidates RGEO-RBC-001–005, all NEEDS_REVIEW. No visual QA, independent review, live DB write, migration, syllabus approval, PYQ/VERIFIED/Previous Exam promotion or quiz change is claimed.
- Phase states unchanged: **6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; Phase 2.2 BLOCKED**.

**NEXT ACTION:** verify attempt 2 of Flutter workflow #51506956796 on the exact main SHA; if APK build succeeds, verify/upload its CI test artifact and record the artifact ID/digest, otherwise preserve the precise external dependency blocker.

---

## 2026-12-24 — Rajasthan-first continuation after Batch 18 image-gate recheck (Phase 6.56)

- Live main before this content commit: e7cf3f644fc3d0f4f1a158bd956c021b56c5371a. Open PRs #129, #145 and #146 inspected for awareness only; no PR/branch lane created. Exact starting-HEAD backend run [#51504271932](https://github.com/snchat78-svg/AI-COMP/actions/runs/51504271932) passed; Flutter [#51504271913](https://github.com/snchat78-svg/AI-COMP/actions/runs/51504271913) was still running when this increment began. Newest available APK artifact #17661479077 is from an earlier run/HEAD, not this starting HEAD; it is not evidence of a fresh APK for this change.
- Batch 18 image attempt: official RBSE and Economic Review PDFs could not be opened; supported screenshot call for the new CGWB PDF p.25 also failed. No Batch 18 render artifact was found in the first five artifact pages. No mirrors, local re-render or endpoint/TLS bypass used. Batch 18 remains 25/25 NEEDS_REVIEW with visual QA blocked.
- Bounded alternate Rajasthan work: added five source-attributed Hindi candidates RGEO-RBC-001–005 under the existing river-basin-classification concept from CGWB Ground Water Year Book Rajasthan 2021–22, Table 4, printed p.16/PDF p.25. Exact basin values and dated report context are recorded in the Batch 28 audit. The concept's total offline candidates rise from 3 to 8.
- Updated the offline JSON asset, Python and Flutter regression tests, coverage CSV/Markdown, Batch 18 blocker logs, study-notes index, WORK_LOG, checkpoint, phase registry and roadmap. Offline bundle rises 3,031 → 3,036 rows; parallel asset 1,047 → 1,052; Geography 235 → 240. Existing catalogue hierarchy is unchanged; no taxonomy/DB seed change.
- CGWB Master Plan 2020 says 14 river basins, while its 2021–22 Year Book says 15 main basins. No total-count question was added; no unsupported reconciliation. All five new records remain NEEDS_REVIEW. No DB query/write, migration, reviewer action, syllabus approval, PYQ/VERIFIED/Previous Exam promotion or quiz change.
- Exact new-HEAD CI and release-mode APK verification are pending. Phase states unchanged: **6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; Phase 2.2 BLOCKED**.

**NEXT ACTION:** run exact-HEAD backend pytest/API build and Flutter analyze/mobile tests/release APK verification for Batch 28; record test counts and artifact only if verified.

---

## 2026-12-23 — Exact-HEAD CI evidence and Flutter test-count correction (Phase 6.56)

- App/data implementation: [9369fecf1fb2d8acf6bfdd50ca7ef3b54c38a8c0](https://github.com/snchat78-svg/AI-COMP/commit/9369fecf1fb2d8acf6bfdd50ca7ef3b54c38a8c0); focused regression-test correction: [7839b1487e9c24f642348d45cd6182a06c054866](https://github.com/snchat78-svg/AI-COMP/commit/7839b1487e9c24f642348d45cd6182a06c054866). The only test-fix change updates the English-section candidate count from 325 to 333 because all eight new candidates retain source English stems and options.
- Backend workflow [#51261906208](https://github.com/snchat78-svg/AI-COMP/actions/runs/51261906208) on exact code/test HEAD `7839b1487e9c24f642348d45cd6182a06c054866`: **SUCCESS**; pytest job and API container image build both passed. The connector summary did not expose a reliable final test count for this exact run.
- Flutter workflow [#51261906426](https://github.com/snchat78-svg/AI-COMP/actions/runs/51261906426) on the same exact code/test HEAD: Dart analysis **SUCCESS**; mobile client tests **SUCCESS**. At this checkpoint the release-mode Android APK build step was still **IN_PROGRESS**; APK verification/upload steps had not started and no artifact existed yet. The real Firebase distributable configuration gate was **SKIPPED**, so no Firebase-configured signed production APK is claimed.
- The earlier Flutter run on implementation SHA `9369fec` failed only because the older expected English-section candidate count was 325; the eight new candidates made the correct count 333. That exact assertion was corrected in commit `7839b14`, and the newer exact-HEAD mobile tests passed. Do not use the earlier failure as the final status.
- The newest artifact available before this build was artifact [#17624636638](https://github.com/snchat78-svg/AI-COMP/actions/runs/51239981473/artifacts/17624636638), built from older source SHA `afcc165e5244313c707385963f9c0ae8a680afc5` (26,250,644-byte ZIP, GitHub digest `sha256:6114f834490ef254d6dc6f899c509cc1866cfb7b3005de9135fa3a99324f2a6e`). Its ZIP was inspected and contained a 55,664,235-byte `app-release.apk` (SHA-256 `9c8f099310d3096cb6508ac6eacde466338dc727c7b99e3a49ab399058e35bb3`). It is an older CI test APK, not the current Q51–Q60 build, and must not be distributed as the latest app.
- Exact code/test HEAD remains `7839b1487e9c24f642348d45cd6182a06c054866`; Phase states unchanged: **6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; Phase 2.2 BLOCKED**.

**NEXT ACTION:** continue sequentially with SR-9 Chemistry Q61–Q70 from the preserved original-PDF page renders; keep Q53 and Q57 in the tracker as concept/diagram gates and keep every unreviewed candidate outside verified history and Quiz.

---

## 2026-12-23 — SR-9 Chemistry Q51–Q60 incremental candidate intake (Phase 6.56)

- Implementation commit: [9369fecf1fb2d8acf6bfdd50ca7ef3b54c38a8c0](https://github.com/snchat78-svg/AI-COMP/commit/9369fecf1fb2d8acf6bfdd50ca7ef3b54c38a8c0).
- Added **8 Hindi four-option Previous Paper review candidates**: SR-9 Chemistry Q51, Q52, Q54, Q55, Q56, Q58, Q59 and Q60. Each has a Hindi explanation draft, an independently derived answer, one of the existing General Science/Chemistry concept IDs, exact paper question number, original-PDF page locator, exam reference, and source SHA-256. The local Previous Paper candidate loader and pubspec now include the new asset.
- Original repository source: `docs/sources/9. gk RPSC 20 Dec 26.pdf`, SHA-256 `9962d7f58b3605891bf5e3742777a7f63bd2a48368029ec62baa9c3559dfb6f2`; rendered source pages 12–14 were inspected. PDF p.12 covers Q51–Q53, p.13 Q54–Q58, p.14 Q59–Q60.
- **Official answer-key boundary:** RPSC's official archive lists the Junior Chemist (PHED) 2025 model key on 23-02-2026 ([RPSC archive](https://rpsc.rajasthan.gov.in/viewcommon?Slice=AK); [listed official PDF URL](https://rpsc.rajasthan.gov.in/Static/AnswerKeys/A5D3186D-80CE-4540-AE53-0AF18E4ADD2A.pdf)). The direct PDF could not be retrieved through the supported route in this run. Therefore the eight answer choices are explicitly **independent drafts, not model-key matched or final-key verified**; their status remains NEEDS_REVIEW.
- Q53 (digital storage / GB) is recorded in the tracker but **not imported**, because no appropriate existing canonical concept is available in the current Phase 6.56 catalogue and Phase 6.57 remains gated. Q57 is also recorded but **not imported**, because its A/B/C carbonyl-structure diagram is essential and the current candidate screen cannot render that diagram; a text-only question would be incomplete. Neither paper number is omitted from the tracker.
- Tracker after this batch: **427 / 600** appearances are in the local review-only app asset lane, **172** remain not imported, and **1** is explicitly deleted by an official final key. The aggregate local Previous Paper loader is **677 unique candidates**. These are not live database records, verified-history counts, or Quiz-eligible questions.
- All 8 additions are `NEEDS_REVIEW`; no independent reviewer approval, production DB write, migration, answer-key promotion, verified-history import or Quiz promotion occurred. The Rajasthan one-liner coverage MD/CSV were left unchanged because these are separate paper appearances, not Rajasthan coverage-library additions.
- Focused Python/Flutter validation and exact-HEAD Actions are to be checked after this documentation commit. Phase states remain **6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; Phase 2.2 BLOCKED**.

**NEXT ACTION:** continue sequentially with SR-9 Chemistry Q61–Q70 using the preserved original-PDF page renders; keep all imported answers as NEEDS_REVIEW until the official RPSC model/final key and independent subject review are reconciled. Keep Q53 concept-gated and Q57 diagram-gated; do not create a new concept or skip either paper number.

---

## 2026-12-22 — SR-9 Chemistry Q41–Q50 candidate batch (Phase 6.56)

- Main implementation commit: [68ce4daa4dd87eba5aef8f64134aa939a2c5fa9b](https://github.com/snchat78-svg/AI-COMP/commit/68ce4daa4dd87eba5aef8f64134aa939a2c5fa9b).
- Added 10 SR-9 Chemistry questions Q41–Q50 as topic-mapped, review-only General Science candidates. Every item has a Hindi question, four Hindi options, answer, Hindi explanation, source English provenance, Paper Code 01 / Booklet CJP-26 exam reference, exact PDF page (10–12), source SHA-256 and RPSC model-key URL.
- Model-key answers checked for Q41–Q50: **3, 3, 3, 1, 4, 1, 3, 4, 4, 4**. RPSC key is model/provisional; final key and independent subject review remain pending. No verified-history, Quiz or DB promotion.
- Existing General Science concept IDs are used for topic retrieval; specialist subtopic labels are preserved. No Phase 6.57 taxonomy migration was run.
- SR-9 Previous Paper candidates now total **49**: GK Q1–32 and Q34–40 (39) plus Chemistry Q41–50 (10). Q33 remains excluded from current scope; Q51–Q150 remain unprocessed.
- Aggregate local Previous Paper candidate loader: **429**. This is not a verified-history/live-DB count.
- Phase 6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; Phase 2.2 BLOCKED.

**NEXT ACTION:** process SR-9 Chemistry Q51–Q60, continuing from the existing page-indexed source extraction; do not restart Q1–Q50.

---

## 2026-12-22 CI evidence after SR-9 candidate batch

- Live main before this evidence entry: `d01206bc2f691b76ecfcf6cf2aa8a13bc8efe87a`.
- Backend test run [#50973044257](https://github.com/snchat78-svg/AI-COMP/actions/runs/50973044257) ran on exact test-fix HEAD `d01206bc2f691b76ecfcf6cf2aa8a13bc8efe87a`: **771 passed, 14 warnings**; API container image build also succeeded. The prior 1-failure run was a stale assertion assuming SR-8 was the only paper with imported review candidates; corrected in [d01206b](https://github.com/snchat78-svg/AI-COMP/commit/d01206bc2f691b76ecfcf6cf2aa8a13bc8efe87a).
- Flutter run [#50972844352](https://github.com/snchat78-svg/AI-COMP/actions/runs/50972844352) on app/data commit `e5cb43ad355432114fb38d63c6e8bb755be4b012`: Dart analysis PASS; Flutter tests PASS; release-mode APK build PASS; APK verification PASS; upload PASS. The subsequent `d01206b` commit only changes a Python test assertion and does not change Flutter code/assets.
- CI APK artifact **17512290811**, `ai-comp-mobile-android-apk`, 26,051,369 bytes (artifact). Downloaded APK: `app-release.apk`, 55,389,506 bytes, SHA-256 `bab3d0c56a1126d3bd485c85741a3c7a15e7607605634e1c90f7472ad9111c02`. Artifact ZIP SHA-256 `103f858be34f1313e0c82ab6aaf474449db0c1983814ddd7788aa0b594424aa9`. APK is a **CI test build only**; Firebase-configured distributable gate was skipped, so it is not claimed as a Firebase-configured signed production APK.
- Exact-head CI results above refer to the code/test commits specified; this log-only follow-up may trigger new docs-head Actions.

## 2026-12-22 — SR-9 Rajasthan GK Q1–Q40 candidate batch (Phase 6.56)

- Main-only implementation: [8f1a54934e681beba056c016b1bbacb6732d6d05](https://github.com/snchat78-svg/AI-COMP/commit/8f1a54934e681beba056c016b1bbacb6732d6d05).
- Added 39 topic-mapped, review-only candidate questions for SR-9 Q1–Q32 and Q34–Q40, each with four Hindi options, model-key answer, Hindi explanation draft, exam and page references, source SHA-256, and canonical topic/subtopic IDs. Q33 (India–Oman CEPA) remains in the inventory but is not in the current requested scope.
- Corrected the SR-9 section boundary from the erroneous 50/100 to **40 Rajasthan GK + 110 Chemistry** (Q41–Q150). Manifest and tracker were updated in the implementation commit.
- Candidate loader aggregate is 419; mobile and Python regression tests cover the new batch and split. All 39 records remain NEEDS_REVIEW, candidate-only, no live database, verified-history or Quiz promotion. Final key and independent review remain outstanding.
- Phase state: 6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; Phase 2.2 BLOCKED at official-source operational reachability.
- Full batch audit: [RPSC Junior Chemist SR-9 GK Q1–Q40](RPSC_JUNIOR_CHEMIST_2025_GK_Q1_40_TOPICWISE_CANDIDATES.md).

**NEXT ACTION:** extract SR-9 Chemistry Q41–Q50 as the next 10-question Science batch using page-image evidence and model-key-only status.

---

## 2026-12-22 — SR-6 to SR-10 source-intake audit (Phase 6.56)

- Reconciled live `main` HEAD `0c24851435dde5a19b5195c8d993aaaf450573dc`. Open PRs #129, #145 and #146 were inspected for awareness only; no branch or PR lane was used.
- The committed tracker `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR6_TO_SR10_QUESTION_TRACKER.csv` contains exactly **600 numbered appearances**: SR-6 100, SR-7 100, SR-8 150, SR-9 150, SR-10 100. IDs are unique and each paper's numbering is contiguous. The 600 rows are an intake tracker, not 600 transcribed Hindi questions.
- Tracker audit: **470 rows (SR-6 100, SR-7 100, SR-9 150, SR-10 100)** have blank `pdf_page`, pending Hindi transcription/four options/explanation/topic mapping, model-key-only answer status and `NOT_IMPORTED`. **SR-8 Q1–Q150** have page locators and official final-key option mapping; Q1–Q130 have Hindi stem/four-option drafts, while Q131–Q150 are not imported. SR-8 explanation drafts: Q1–40, Q41–50 and Q51–130 (130 total); canonical mappings are still marked for taxonomy review. All 600 remain `NEEDS_REVIEW`.
- The existing test `tests/test_gk20dec_sr6_sr10_tracker.py` asserts 600 tracker rows, contiguous numbering, SR-8 Q1–Q130 candidate import and final-key consistency. Those 130 are local review-only candidates, not independently reviewed verified PYQs; no SR-6/7/9/10 item is imported.
- Source-text persistence workflow [#50834137586](https://github.com/snchat78-svg/AI-COMP/actions/runs/50834137586) succeeded; its artifact was consumed by the persistence job and no run artifact remains listed. Exact-HEAD test workflow [#50834137729](https://github.com/snchat78-svg/AI-COMP/actions/runs/50834137729) succeeded (pytest and API container image build). The job summary does not expose a reliable test count. No exact-HEAD Flutter workflow or APK was verified for this tracker-only commit.
- The latest tracker commit is [0c248514](https://github.com/snchat78-svg/AI-COMP/commit/0c24851435dde5a19b5195c8d993aaaf450573dc). No learner app, verified-history API, production DB, migration, key status, or review state was changed in this audit.
- Phase states remain **6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; Phase 2.2 BLOCKED**. The SR-6–SR-10 tracker must not be described as question extraction completion or app-visible PYQs.

**NEXT ACTION:** use the persisted SR-6–SR-10 source-text/page-image material to transcribe and visually verify SR-6 Q1–Q100 first, recording exact PDF page locators, all four Hindi options, final-key evidence, explanations and canonical topic mapping before moving to SR-7. Keep every AI-created row `NEEDS_REVIEW` and outside verified history/Quiz.

---

## 2026-12-21 — GK 20 Dec SR series candidate intake

- Four supplied source PDFs extracted as 156 pages and 550 question appearances: SR-1 ASO 100; SR-2 Veterinary Officer 150; SR-3 Lecturer Shalakya Tantra 150; SR-4 Lecturer Swasthvritta 150. SR-5 remains missing from `docs/sources/`.
- Source hashes, exact inventory and answer-key limitations are in `docs/sources/GK_20_DEC_2026_SR_SERIES_MANIFEST.csv`.
- Page extraction workflow `.github/workflows/extract-gk-20-dec-sr-papers.yml`; successful run [50773223320](https://github.com/snchat78-svg/AI-COMP/actions/runs/50773223320), artifact [17425906254](https://github.com/snchat78-svg/AI-COMP/actions/runs/50773223320/artifacts/17425906254).
- Candidate builder `scripts/build_gk20dec_sr_candidate_ledger.py` and publisher workflow `.github/workflows/publish-gk20dec-sr-candidate-ledger.yml`; successful publisher [50776209073](https://github.com/snchat78-svg/AI-COMP/actions/runs/50776209073), candidate commits [f82a337](https://github.com/snchat78-svg/AI-COMP/commit/f82a3377ac8fa9e3ad6739517c9c0b6e9ef52419), then metadata-corrected regeneration [c4ea248](https://github.com/snchat78-svg/AI-COMP/commit/c4ea248ce8131542ca24255690ff90a63bbd30c8).
- Candidate files: `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR1_TO_SR4_CANDIDATES.json` and `GK_20_DEC_2026_SR1_TO_SR4_QUESTION_INDEX.csv`. All 550 have stable source IDs and PDF page/question number/SHA-256 evidence. SR-3/SR-4 have four parsed options each; SR-1/SR-2 are OCR blocks awaiting Hindi correction and options segmentation.
- Review-only boundaries remain strict. 80 Hindi explanatory draft appearances (shared GK Q1–40 in both Lecturer papers); other explanations are pending. SR-1 model key only; SR-2 final-key reconciliation pending with Q25 deleted; SR-3 final key covers 150; SR-4 final key covers 149 with Q139 deleted. None are live Previous Exam verified questions or Quiz eligible.
- Full audit: `docs/study-notes/GK_20_DEC_2026_SR1_TO_SR5_INGESTION_AUDIT_2026-12-21.md`. Continuity and backlog updated. This work is source intake and review-candidate staging, not completion of independent question review or learner-facing import.

**Next:** verify regenerated candidate JSON after explanation-count correction; reconcile answer keys; proofread OCR and translate/segment SR-1/SR-2; complete all Hindi explanations and topic mapping; locate SR-5; implement the separate review-only Previous Exam lane without loosening verified-history gates.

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

## Latest CI status — 2026-12-20

- Flutter mobile run `50588146057` on commit `6e666422d3103523bd8b46e37b66b18752537e03`: `flutter analyze` passed and all mobile tests passed, including the revised no-whole-paper-links empty-state test. The release-mode test APK build was still in progress at the last check; the real-Firebase-configuration gate was skipped, so do not claim a distributable Firebase-configured APK.
- Backend run `50588146043` on the same source/UI correction commit completed successfully: full `pytest` suite and API container image build passed.
- Added regression assertions in `tests/test_rpsc_senior_teacher_gk_group_d_candidates.py` and `tests/test_rpsc_jlo_paper_iv_candidates.py` for full stems, all four options, source provenance, review-only guardrails, and Hindi answer text for the JLO English section. Latest exact-head backend run `50588378669` (commit `fc2e1b687853722cffb5b2805bf799d02bb84b60`) was queued/in progress at the last check; record its final outcome before treating those new assertions as CI-verified.
- An earlier mobile run failed its wording assertion before the text correction; that assertion and UI wording have now been fixed, and the subsequent mobile run passed analyze and tests. Historical failed run IDs remain for audit.

## CI note — 2026-12-20

- Backend workflow run 50587292801 completed successfully: pytest and API container image build both passed on the preceding source-data head.
- Flutter mobile run 50587450067 failed at `flutter analyze` because one old test assertion still referenced undefined `newTitle`. That exact leftover assertion was corrected in commit `1aa495d323538ca3ba1204fee9727d82351beb4c`; the new exact-head Flutter run must be checked before marking the mobile test as passed.
- The Flutter widget test step was skipped in the failed run because analysis stopped first. Do not report mobile tests as passed until a subsequent run completes.

## 2026-12-20 — Both uploaded RPSC paper text batches completed (250 questions; review pending)

- The two uploaded RPSC papers now have full question stems and all four numbered content choices in their candidate ledgers: Senior Teacher GK Group-D 2025 Q1–Q100 (Hindi), and JLO Paper-IV 2025 Q1–Q75 (Hindi) plus Q76–Q150 (English source preserved with Hindi translations).
- All 250 records remain candidate-only, not VERIFIED. JLO rows now explicitly say `NEEDS_REVIEW`, `CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM`, and `live_database_write=false`; Senior Teacher rows also remain `NEEDS_REVIEW` and candidate-only.
- The model keys are not final keys. No learner-facing previous-exam DB import or verified-history promotion was done.
- Taxonomy: Senior Teacher has 100 rows with no canonical concept ID pending reviewed GK/Educational Psychology taxonomy. JLO has 124 existing canonical concept references plus 26 rows using four proposed concepts still needing catalogue seed/approval.
- Review flags: Senior Teacher Q100 answer-note text conflicts with the model-key selected option; preserve the warning until adjudicated. Q53 wording was checked on the PDF page. JLO Q25 and Q74 text were corrected after enlarged page rechecks. All 250 still need independent text/options/answer review; English option glosses need bilingual review.
- **NEXT ACTION:** independently proofread all extracted question/option records, resolve key conflicts, approve/seed taxonomy, then wire eligible records into the topic-filtered question-first learner API/UI. Do not expose review-only candidates as verified previous questions.

---
## 2026-12-20 — Senior Teacher Q1–Q100 full Hindi text/options batch

- Added full Hindi stem plus four answer options for all 100 RPSC Senior Teacher (Secondary Education Department) Competitive Examination 2025, Paper-I General Knowledge (Group-D), booklet SST-26 / code OD questions to `docs/sources/manual-paper-intake/RPSC_SENIOR_TEACHER_2025_GK_GROUP_D_TOPICWISE_CANDIDATES.json`.
- Preserved question number, exam/year/paper, PDF page, existing topic/subtopic labels and the already recorded model-key answer candidate. Every row remains `NEEDS_REVIEW` with `VISUALLY_TRANSCRIBED_NEEDS_INDEPENDENT_REVIEW`; no live DB or verified-history import.
- Independent taxonomy is not complete: canonical concept IDs remain null pending multi-subject GK/Educational Psychology catalogue review. This is not yet the learner-facing Previous Exam list.
- Source page recheck corrected Q53 option 2 wording. Q100 answer note conflicts with the option text selected by the model-key candidate; the record is explicitly flagged for answer adjudication, and no option/answer was silently changed.
- CI status for the preceding code/data head is being tracked separately; this content-only update also requires the next exact-head tests.
- **NEXT ACTION:** independently proofread all 100 transcribed stems/options, resolve flagged answer/explanation issues, approve canonical topic taxonomy, and then start JLO Paper-IV Q1–Q150 full text/options extraction (Hindi translation for English-language questions).

---
## 2026-12-20 — Text-first PYQ correction and learner PDF fallback removal

- User requirement reconfirmed: do not show whole-paper PDF/answer-key PDF links as the learner-facing answer. Extract the question paper into Hindi question + options + Hindi answer records, each linked to exact exam/recruitment/year/paper/shift/question number/page and one canonical topic/subtopic.
- Removed the hard-coded RSSB CET 2024 A15/A11/A17/B23 direct-PDF fallback from apps/mobile/lib/screens/question_bank_screen.dart. Empty Previous Exam topics now show a text-only explanation and retry action when applicable.
- Replaced the old link-opening test with a Flutter widget test that asserts the empty topic shows no “Master Paper”, “प्रश्नपत्र PDF” or “अंतिम उत्तर-कुंजी” content. CI still needs to execute on the exact resulting main head.
- Added the permanent Text-first PYQ requirements to docs/QUESTION_BANK_PRODUCT_CONTRACT.md and detailed source backlog to docs/study-notes/PYQ_TEXT_INGESTION_BACKLOG_2026-12-20.md.
- Source audit: two existing RPSC source PDFs have 250 candidate records (JLO Paper-IV 2025: 150; Senior Teacher GK Group-D 2025: 100). Those ledgers currently contain topic-wise Hindi summaries/answer notes, not fully segmented original MCQ stems and all options. Page-wise OCR and rendered page images are present in workflow artifacts 17311261447 and 17312979977; the artifacts expire 2026-12-26.
- Trust boundary: Senior Teacher's official model key matches candidate options 100/100 but is not a final key; JLO only has a located model key, with final key not located. Senior Teacher taxonomy is pending review; JLO has four proposed concepts. All existing candidate rows remain review-only. No live DB import, VERIFIED promotion, quiz eligibility or Previous Exam data insertion is claimed.
- Existing verified historical API and official paper/key trust gates were not relaxed.
- **NEXT ACTION:** create full original question + all options text records from Senior Teacher Q1–Q100, visually check against page renders, join answers by paper identity + question number, and leave candidates NEEDS_REVIEW. Then process JLO Q1–Q150. Do not use a paper-level link as a substitute.

---
## 2026-12-20 — RPSC original Model Answer Key verification (Phase 6.56 remains IN_PROGRESS)

- Located the [RPSC-hosted Model Answer Key PDF](https://rpsc.rajasthan.gov.in/Static/AnswerKeys/D8FE7ACF-8861-4A28-996F-30792DAF420D.pdf) for Senior Teacher (Sec. Edu. Deptt.) Comp. Exam 2025, General Knowledge (Group-D); exam date 16 July 2026; model-key issue date 06 August 2026.
- Compared every Q1–Q100 response against the candidate JSON: **100/100 match, zero mismatches, zero deleted entries**. Q19=1, Q37=1, Q38=3, Q63=2 and Q65=1 are confirmed by the official model key; secondary alternative values are retained for traceability.
- Q2/Q14/Q83 explanatory disagreements remain separate subject-review items. All 100 Hindi solutions remain drafts and all records remain NEEDS_REVIEW.
- Updated candidate ledger, Hindi topic-wise notes, ingestion audit, source manifest and regression test. The test now checks official-key provenance, complete 100/100 parity and candidate-only safeguards.
- Exact main head before this increment: e002fc24b26666a90e3f0bdd481fa0a98adb187e; backend workflow [50499163403 SUCCESS](https://github.com/snchat78-svg/AI-COMP/actions/runs/50499163403), Flutter workflow [50499163397 SUCCESS](https://github.com/snchat78-svg/AI-COMP/actions/runs/50499163397). The new commit will trigger fresh exact-head workflows.
- **No final-answer-key status is claimed; no live DB write, migration, VERIFIED promotion, quiz eligibility or Previous Exam import.** Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 and Phase 2.2 remain BLOCKED.
- **NEXT ACTION:** independent subject/factual review of Hindi solutions and approved topic taxonomy; check the RPSC Final Answer Key when officially released; only then consider the gated Previous Exam import.


### Follow-up review on 2026-12-20

- Added RBSE textbook + UNESCO supporting references to Q2 and corrected its explanation: the RBSE text identifies Dholi and Bhil men for Jalore Dhol dance and separately lists Kalbelia community dances.
- Q14's exact 1 January 1954 commencement date and Q83's 2023-24 national-rank statement remain fact-review holds; the official model key confirms answer choices only, not the full explanation.
- First new-head backend run reported 761 passed / 1 failed. The sole failure was a stale test assertion expecting old Previous Exam wording; the assertion has now been updated to check the new explicit no-import statement.
---
## 2026-12-19 — RPSC Senior Teacher 2025 GK Group-D manual PYQ intake (Phase 6.56 remains IN_PROGRESS)

- Source: user-uploaded `docs/sources/rpse gk .pdf`; RPSC Senior Teacher (Secondary Education Department) Competitive Examination 2025, Paper-I General Knowledge, Group-D; exam date 16 July 2026; Paper Code OD / Booklet SST-26; 32 PDF pages; 100 MCQs; 200 marks; duration 2 hours + 10 minutes extra. OMR choices 1–4 are answer choices and option 5 means 'Question not attempted'. SHA-256: `b4b120957e68d9b844fccc555e1859a6fc783598ba1bff9be21384ff5fe52a0f`.
- Added page-wise extraction workflow `.github/workflows/extract-rpse-gk-manual-paper.yml`. Run [50497649317 SUCCESS](https://github.com/snchat78-svg/AI-COMP/actions/runs/50497649317): 32/32 page images rendered and Hindi+English OCR/text extraction completed. Artifact [17312979977](https://github.com/snchat78-svg/AI-COMP/actions/runs/50497649317/artifacts/17312979977) expires 26 Dec 2026.
- Created 100 question records for Old Papers candidate lane, each with Hindi question summary, subject/topic/subtopic, answer option, Hindi answer and solution, original PDF page reference and key provenance. Files: `docs/study-notes/hindi/RPSC_SENIOR_TEACHER_2025_GK_GROUP_D_TOPICWISE_QA.md`, `docs/sources/manual-paper-intake/RPSC_SENIOR_TEACHER_2025_GK_GROUP_D_TOPICWISE_CANDIDATES.json`, and audit `docs/study-notes/RPSC_SENIOR_TEACHER_2025_GK_GROUP_D_INGESTION_AUDIT_2026-12-19.md`.
- Initial 2026-12-19 intake finding (superseded by the 2026-12-20 verification above): only secondary reproductions had been identified; the primary RPSC Model Answer Key was located in the subsequent pass.
- Topic/subtopic labels are assigned in Hindi, while canonical catalogue IDs are left unassigned until the multi-subject General Knowledge / Educational Psychology taxonomy is reviewed; the existing offline catalogue only defines the five Rajasthan subjects. No invented global topic IDs.
- Regression: `tests/test_rpsc_senior_teacher_gk_group_d_candidates.py` validates 100 unique records, question/page mapping, Hindi answer/solution fields, answer-key sequence, discrepancy flags and candidate-only trust status.
- **No live DB write, migration, VERIFIED promotion, quiz eligibility or learner-facing Previous Exam import.** All 100 stay `NEEDS_REVIEW`; One-Liner Q&A remains separate.
- Existing status unchanged: **Phase 6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 and Phase 2.2 BLOCKED**. This manual intake does not close unrelated Phase 6.56 review/device/release gates.
- Initial next action (completed): exact-main-head CI passed; primary RPSC Model Answer Key located; 100/100 answer options matched and all five reproduced-key conflicts resolved at model-key level. Remaining work is independent subject/taxonomy review and final-key tracking before gated Previous Exam import.
 
---

## 2026-12-19 — RPSC JLO Paper-IV Hindi-English PYQ source intake (Phase 6.56 remains IN_PROGRESS)

- Source: user-uploaded RPSC Junior Legal Officer (Jaipur Development Authority Department) Competitive Examination 2025, Paper-IV — General Hindi and General English; exam date 2026-07-27; booklet LJJ-26 / paper code 42; 24 pages; 150 questions; 50 marks. Exact source path: docs/sources/manual-paper-intake/ rpsc hindi english.pdf. SHA-256: 966e3f7c38d83cc97d326eba6edfbfa5c4fbef7caf72f326ac90512ebc5ee8b9.
- Extraction workflow [.github/workflows/extract-rpsc-hindi-english.yml](https://github.com/snchat78-svg/AI-COMP/blob/main/.github/workflows/extract-rpsc-hindi-english.yml) completed successfully: [run 50491597984](https://github.com/snchat78-svg/AI-COMP/actions/runs/50491597984); 24/24 rendered page images and Hindi+English OCR/text records. Artifact [17311261447](https://github.com/snchat78-svg/AI-COMP/actions/runs/50491597984/artifacts/17311261447) expires 2026-12-26.
- Added 150 topic-mapped paper candidates: Hindi Q1–75 (PDF pp.2–11) and English Q76–150 (PDF pp.12–23). Topic notes: docs/study-notes/hindi/RPSC_JLO_2025_PAPER_IV_TOPICWISE_QA.md and docs/study-notes/english/RPSC_JLO_2025_PAPER_IV_TOPICWISE_QA.md. Machine-readable ledger: docs/sources/manual-paper-intake/RPSC_JLO_2025_PAPER_IV_TOPICWISE_CANDIDATES.json. Every entry carries question number, question summary in Hindi, answer, option number, PDF page anchor and RPSC key link. Full source details and field caveats: docs/study-notes/RPSC_JLO_2025_PAPER_IV_INGESTION_AUDIT_2026-12-19.md.
- Correct options are copied from the RPSC official **Model Answer Key** issued 2026-08-10: [Paper-IV key](https://rpsc.rajasthan.gov.in/Static/AnswerKeys/F77CFC4B-721F-4F3D-AC46-80E9732AEC85.pdf). This is a model key; a later Final Answer Key was not located in this review. Do not mark final-key-verified.
- Added four proposed taxonomy concepts for content coverage only: Hindi avyay, Hindi punctuation, Hindi technical terminology, English determiners. They are marked PROPOSED and require review plus a DB seed/migration before API selection. The master topic-structure overlay records them; approved catalogue/DB counts are not silently altered.
- Updated intake manifest with source identity, SHA, extraction evidence and statuses. Added regression test tests/test_rpsc_jlo_paper_iv_candidates.py which asserts 150 unique records, 75/75 language split, option-for-option agreement with the RPSC model key, page anchors, Hindi answer notes and proposed-concept guards.
- **Integrity correction:** an initial candidate-generation commit mapped the summary/answer/concept fields incorrectly. This was caught by inspecting sample records before finalization; the corrected JSON and both Markdown topic files are committed in the follow-up fixes. Treat only current files at main HEAD as authoritative.
- Initial regression run [50493065162](https://github.com/snchat78-svg/AI-COMP/actions/runs/50493065162) failed one punctuation-only test assertion (758 passed / 1 failed / 14 warnings); fixed in test commit 71ec1141210c0b770eaaf09ada3d36837e216f9c. Corrected exact code/test run [50493219389](https://github.com/snchat78-svg/AI-COMP/actions/runs/50493219389) **SUCCESS**: 759 passed / 14 warnings and API container image build succeeded. Subsequent phase/audit changes are documentation-only; exact latest-main CI must be checked after those updates.
- **No live DB write, reviewed migration, final answer-key pairing, VERIFIED promotion, quiz eligibility, or learner-facing Previous Exam import was performed.** This source/candidate lane remains separate from One-Liner Q&A. Existing verified Previous Exam gates remain unchanged.
- Phase status unchanged: **6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 and Phase 2.2 BLOCKED**. This bounded paper intake does not close unrelated Phase 6.56 review/device/release gates.
- **NEXT ACTION:** verify exact-head CI; obtain/check final answer-key status; independent Hindi/English subject review of 150 mappings; add proposed concepts only through the reviewed seed/migration path; only then evaluate eligible previous-paper import.

---

## 2026-12-18 — exact-main-head CI/APK verification (Phase 6.56 remains IN_PROGRESS)

- Reconciled live default branch `main`; tested source HEAD: [`d9c8b9a6212fd309b66871d682cc9bca55b40197`](https://github.com/snchat78-svg/AI-COMP/commit/d9c8b9a6212fd309b66871d682cc9bca55b40197). No branch, PR, production DB, migration, secret, reviewer credential, or candidate-status change was made.
- Exact-HEAD backend workflow [#50060086353](https://github.com/snchat78-svg/AI-COMP/actions/runs/50060086353) **SUCCESS**: pytest job completed successfully and API container image built. No test-count figure is recorded here because the retrieved job summary did not expose a reliable count.
- Exact-HEAD Flutter workflow [#50060086371](https://github.com/snchat78-svg/AI-COMP/actions/runs/50060086371) **SUCCESS**: Dart analysis reported “No issues found”; mobile test step passed; release-mode test APK built (55.0 MB), verified non-empty and uploaded. Firebase distributable configuration gate was **SKIPPED**, so this is a CI test APK, not a verified production-signed/Firebase-configured distributable.
- Artifact: [ai-comp-mobile-android-apk #17120980474](https://github.com/snchat78-svg/AI-COMP/actions/runs/50060086371/artifacts/17120980474), 25,855,065-byte ZIP; artifact ZIP SHA-256 `bce89a25b7f785d10095d1db9ca2e1ad332ebd220db46d49464c35c9b9632b36`. This digest identifies the uploaded artifact archive, not a separately measured APK digest.
- Open PRs #145, #146 and #129 were inspected for awareness only; none was used as an implementation lane. Default branch remains `main`.
- Reconciled the current chapter-10 handoff: 3,031 offline rows / 16 assets / 5 subjects / 41 parent groups / 276 concepts; all AI-generated candidates remain `NEEDS_REVIEW`. No verified/PYQ/Previous Exam or live-DB promotion is inferred.
- Batch 18 page-image QA is still blocked: the tracked handoff does not provide a reproducible page-render artifact/page locator for the five RGEO concepts, and the previously reported screenshot endpoint remains inaccessible. No unsupported endpoint, mirror or TLS bypass was attempted; no visual QA or independent review is claimed.
- Phase states unchanged: **6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; Phase 2.2 BLOCKED** by operational official-source reachability. Previous Exam lists remain empty until eligible official paper bytes, matching final key, extracted four-option question, answer consistency, question number and independently supported topic mapping are verified.
- **NEXT ACTION:** recover the supported Batch 18 page-render artifact and exact five-concept page locators, then perform image-based QA; if the endpoint remains inaccessible, record the precise failure and proceed only with a separately source-backed Rajasthan coverage gap.

---

## 2026-12-17 — Chapter 10: प्रगतिशील राजस्थान (Phase 6.56)

- Added 146 Hindi offline Q&A candidates `RKJ10P2-878–1023` from source PDF printed pp.103–112 / PDF pp.109–118. 22 mapped concepts, 16 new subtopics under existing topic groups; zero parent-group additions. All `NEEDS_REVIEW`.
- Existing offline bundle now 3,031 rows / 16 assets; catalogue 5 subjects / 41 parent groups / 276 concepts. Duplicate check against preceding 2,885 rows: 0 ID collisions / 0 normalized exact-stem collisions; no within-batch duplicates.
- Extraction/render run #50057045209 SUCCESS; artifact #17117923627. Chapter 10 asset, catalogue, CSV coverage, Dart loaders, pubspec and Python/Flutter tests updated; full audit in `docs/study-notes/RAJASTHAN_KO_JANO_CLASS10_PART2_CHAPTER10_INCREMENT_2026-12-17.md`.
- Review gates remain open: subject-matter validation, official exam-syllabus mapping, time-sensitive scheme figure cross-check. No live DB writes or PYQ/verified promotion.
- Chapter 8 remains extraction/render-only and is still pending offline question integration; it was not skipped as complete. It was deferred because the user explicitly requested Chapter 10 first.
- **NEXT ACTION:** final-main-head CI check + independent review; then Chapter 8 backfill. Phase 6.56 IN_PROGRESS, 6.57 PLANNED/GATED, 6.58 and Phase 2.2 BLOCKED.

---

## 2026-12-17 — RBSE कक्षा 10 राजस्थान को जानो भाग 2, अध्याय 9 (Phase 6.56)

- स्रोत: repository में सुरक्षित `docs/sources/Rajasthanpart2_ class 10.pdf`; SHA-256 `4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb`. अध्याय 9 **राजस्थान का आर्थिक एवं राजनीतिक परिदृश्य** — मुद्रित पृ.94–102 / PDF पृ.100–108; अध्याय 10 PDF पृ.109 से शुरू.
- **201 हिन्दी प्रश्नोत्तर** जोड़े, IDs `RKJ10P2-677–877`; 3 विषयों और 27 concepts में: अर्थव्यवस्था 119, भूगोल 18, राजव्यवस्था/प्रशासन 64. सभी `NEEDS_REVIEW`.
- सात नए subtopics तीन मौजूदा Economy topic groups के भीतर जोड़े; कोई नया parent topic group नहीं. Offline catalogue अब **5 subjects / 41 topic groups / 260 concepts**. Coverage CSV में सात supplementary concepts जोड़े; core DB seed count 0 और live DB `NOT_QUERIED_LIVE_DB`.
- Duplicate preflight: पिछले 2,684 offline rows के विरुद्ध 0 ID collisions, 0 normalized exact-stem collisions; Chapter 9 batch में 0 exact duplicate stems. Offline bundle कुल **2,885 rows / 15 JSON assets**.
- Asset loader, `OfflineStudyLibraryScreen`, `pubspec.yaml`, Python bundle test, Flutter loader test और offline-library screen test सभी Chapter 9 के लिए अपडेट किए गए. Dashboard, login, navigation, quiz/Previous Exam eligibility और live DB नहीं बदले.
- Extraction/render workflow [run #50008790967 SUCCESS](https://github.com/snchat78-svg/AI-COMP/actions/runs/50008790967), artifact #17094847391. प्रश्न और page locators का विस्तृत record: [अध्याय 9 audit](docs/study-notes/RAJASTHAN_KO_JANO_CLASS10_PART2_CHAPTER9_INCREMENT_2026-12-17.md).
- सभी rows NEEDS_REVIEW; स्वतंत्र विषय-विशेषज्ञ समीक्षा, official exam-syllabus mapping और PYQ सत्यापन बाकी. Phase 6.56 IN_PROGRESS; Phase 6.57 planned/gated; Phase 6.58 और Phase 2.2 blocked. Code CI final main HEAD पर अलग से verify करना है.

**UPDATED HANDOFF:** Chapter 10 को उपयोगकर्ता की स्पष्ट प्राथमिकता पर शुरू करके offline integrate कर दिया गया है (146 candidates, RKJ10P2-878–1023). Chapter 8 अभी extraction/render-only backfill gap है; उसके प्रश्नों का duplicate-screened offline integration बाकी है. Chapter 9 और 10 के independent review तथा official syllabus mapping भी बाकी हैं.

---

## 2026-12-15 — RBSE Class X Rajasthan Ko Jano Part 2, Chapter 2 (Phase 6.56)

- Source inspected: user-provided 119-page `Rajasthanpart2_ class 10.pdf`, SHA-256 `4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb`, size 6,463,460 bytes. Chapter 2 printed pp.9–15 (PDF pp.15–21) reviewed page by page, including study points, exercises and answer key.
- Added **13** Hindi Q&A drafts `RKJ10P2-034–046`; all page-located and `NEEDS_REVIEW`. Distribution: Stone Age / Bagor–Tilwara 4, Kalibanga 1, Ahar–Banas 5, Bairat 3.
- Added one History concept `catalog.rajasthan_history_ancient_history_stone_age_sites_bagor_tilwara` beneath the existing topic group **राजस्थान के प्राचीन सभ्यता स्थल**. Existing concepts and topic group names were preserved.
- Offline question-bank total **2,054** (History 646, Geography 289, Polity 227, Art & Culture 719, Economy 173). Catalogue: 5 subjects / 36 topic groups / **189 concepts**. All new rows remain `NEEDS_REVIEW`.
- New asset is wired into LocalQuestionBankDrafts, pubspec assets, OfflineStudyLibraryScreen and Python/Flutter regression tests.
- Duplicate check against the previous 2,041 bundled rows: zero ID collisions and zero normalized exact-stem collisions. The already-covered Ganeshwar copper association and Ahar–Banas 111-site fact were not repeated.
- No live DB write, migration, independent review, official syllabus mapping, PYQ promotion or Previous Exam eligibility change. Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED/gated; 6.58 and Phase 2.2 BLOCKED.

**NEXT ACTION:** Chapter 2 printed pp.9–15 are processed in this increment. Continue only with any uncovered page facts/checklist items; do not move to Chapter 3 until the Chapter 2 coverage/review gates are satisfied.

---

## Verified handoff — 2026-12-15 (Phase 6.56; Rajasthan Ko Jano full-book content + offline display)

- Latest verified code HEAD before this documentation commit: `58761b0daa2ebbeacb3fb566ed1f4f96c1168212`; all work is directly on `main`.
- User-uploaded RBSE Class IX *Rajasthan Ko Jano, Part 1 (Dharohar evam Sanskriti)* PDF: 94 physical PDF pages. Chapters 1–8, printed pp.1–86, exercises/answer keys and reference pages pp.87–88 reviewed.
- Preserved the prior Chapter 1 asset with 13 rows `RKJ9-001–013`. Added 300 Hindi One-Liner drafts for Chapters 2–8, IDs `RKJ9-014–314` (one ID gap after duplicate screening). Source-specific total: **313**.
- Chapter counts: Ch2=61, Ch3=30, Ch4=48, Ch5=36, Ch6=41, Ch7=41, Ch8=43.
- New batch asset: `apps/mobile/assets/question_bank/rajasthan_ko_jano_class9_part1_chapters2_8_drafts.json`. All 300 rows include question/answer, subject/topic/subtopic/concept ID, chapter, printed page, section heading, source URL, importance and `NEEDS_REVIEW`.
- Similarity screen across the prior 1,708 bundled rows excluded two duplicate/near-duplicate stems. Final 300 IDs are globally unique; no exact duplicate within batch or against existing drafts. All 300 mappings resolve to the catalogue and all page references fall within their chapter's printed page range.
- Added four topic groups: धर्म एवं दर्शन, शिक्षा एवं साहित्य, सामाजिक जीवन एवं परंपराएँ, वैज्ञानिक परंपराएँ; added 33 subtopics across these groups plus one यूनेस्को विश्व धरोहर स्थल एवं संरक्षण subtopic under स्थापत्य एवं विरासत. Catalogue is now 34 main topic groups / 181 concepts. Keoladeo maps to the pre-existing geography concept.
- Local Question Bank loader, `pubspec.yaml`, offline catalogue and regression tests include the new asset. `OfflineStudyLibraryScreen.loadLibraryData()` now also reads the 13 Chapter 1 and 300 Chapter 2–8 rows, making all 313 questions accessible by topic/subtopic in the offline study view. New offline-screen test checks 313 rows, the folk-deities concept and the Rishi/hermitage concept.
- Offline question-bank bundle total: **2,008** (=1,708 prior +300). Offline Study Library view loads 1,621 pre-existing core rows +313 Rajasthan Ko Jano rows; other supplementary draft assets remain available through the question-bank loader.
- CI for code HEAD `58761b0`: backend [run 49439149578](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439149578) **SUCCESS** (pytest and API container image); Flutter [run 49439149541](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439149541): Dart analysis and mobile tests **SUCCESS**; release APK build is **IN_PROGRESS** at handoff time, verification/upload pending, no APK artifact published yet. Firebase distributable-signing gate was skipped.
- All 300 new questions remain `NEEDS_REVIEW`; no independent fact-review, official exam-syllabus alignment, live DB import or Previous Exam promotion is claimed.
- No dashboard, login, navigation or visual-layout change. Offline library data-loading code was extended to surface the new question content.
- **Phase 6.56 remains IN_PROGRESS** until the APK workflow is resolved and subject-matter review is completed; Phase 6.57 stays gated.

**NEXT ACTION:** inspect the result of Flutter workflow run 49439149541 and verify/upload its APK if the build succeeds; then independently review source-linked historical dates, names and technical facts before any row is promoted from NEEDS_REVIEW.

---

## Verified handoff — 2026-12-14 (Phase 6.56; Rajasthan Ko Jano Chapter 1 increment validated)

- Direct-main content/test/documentation commit: [`e68d7dc`](https://github.com/snchat78-svg/AI-COMP/commit/e68d7dc0caab66e1fa9a4a6a4e9cc7f1e0fc2265). Starting HEAD was `8e2a48894d8984f3f5244e8104782b80f0e8cc89`; no branch or PR created.
- New source asset `apps/mobile/assets/question_bank/rajasthan_ko_jano_class9_part1_drafts.json`: 13 Hindi one-liners `RKJ9-001–013`, mapped to existing concepts only; exact ID and normalized-stem collision checks against 1,695 prior rows plus the new batch found zero collisions. Detailed page locators: [Chapter 1 audit](study-notes/RAJASTHAN_KO_JANO_CLASS9_PART1_CHAPTER1_INCREMENT_2026-12-14.md).
- All 94 pages were rendered and visually scanned for structure. Deep item-level analysis for this source in this work unit is limited to Chapter 1 printed pp.1–8, including exercise and answer key; Chapters 2–8 remain pending.
- Current offline bank: **1,708** unique Hindi Q&A drafts across 5 subjects / 30 main topic groups / 147 concepts: History 623, Geography 265, Polity 227, Art & Culture 423, Economy 170. All new rows remain `NEEDS_REVIEW`; not PYQs, not Previous Exam rows, not verified/live DB.
- Exact-HEAD backend [run 49217009867](https://github.com/snchat78-svg/AI-COMP/actions/runs/49217009867): **SUCCESS**, `742 passed, 14 warnings`; API container image build succeeded.
- Exact-HEAD Flutter [run 49217009831](https://github.com/snchat78-svg/AI-COMP/actions/runs/49217009831): **SUCCESS**, Dart analysis passed, **59 mobile tests passed**, release APK build, verification and upload succeeded. The Firebase real-configuration/distributable-signing gate was **SKIPPED**.
- Verified CI artifact [`ai-comp-mobile-android-apk`, ID 16719990279](https://github.com/snchat78-svg/AI-COMP/actions/runs/49217009831/artifacts/16719990279), size 25,704,611 bytes, uploaded ZIP digest `sha256:0ff6de80ae9402bcf3d72a5f1b9bd26e15d4aec5cb64b24fe6e6faa5501d1860`. This is a CI test APK, not a Firebase-configured production-signed distributable.
- Only offline data/loader, manifest, tests and continuity/docs changed. No dashboard, login, navigation, concept hierarchy, Previous Exam API, production DB, migration, secret or reviewer state changed.
- Phase 6.56 **IN_PROGRESS**; Phase 6.57 **PLANNED and gated**; Phase 6.58 and Phase 2.2 **BLOCKED**.

**NEXT ACTION:** deeply analyse Chapter 2, printed pp.9–23, then add only non-duplicate, page-located Hindi drafts under existing concepts.

---

## Latest handoff — 2026-12-14 (Phase 6.56; RBSE Class IX Rajasthan Ko Jano Chapter 1 increment)

- Live main starting HEAD: `8e2a48894d8984f3f5244e8104782b80f0e8cc89`; main only. Existing open PRs #146, #145 and #129 inspected for awareness; no branch or PR created.
- User-uploaded source is the separate 94-page RBSE Class IX `Rajasthan Ko Jano–Bhag 1: Dharohar evam Sanskriti` (2026–27), not the 86-page `Rajasthan Adhyayan Bhag-I` that supplied prior `RADHYAN9` rows.
- All 94 PDF pages were rendered and visually scanned for structure; this bounded unit deeply checked Chapter 1 printed pp.1–8, including exercise and answer key. Chapters 2–8 still require item-level analysis.
- Added 13 Hindi offline candidates `RKJ9-001–013` across existing concepts only: History +5, Geography +3, Art & Culture +5. The 13 were checked against all 1,695 existing offline candidates for normalized exact-stem and ID collisions (zero); each concept resolves to the current 147-concept catalogue. No taxonomy change.
- Offline bundled draft count after the addition: **1,708** (History 623, Geography 265, Polity & Administration 227, Art & Culture 423, Economy 170). All 13 are `NEEDS_REVIEW`; they are not VERIFIED/PYQs/Previous Exam/quiz-eligible or live DB rows.
- Audit: [Chapter 1 item-level source and duplicate audit](study-notes/RAJASTHAN_KO_JANO_CLASS9_PART1_CHAPTER1_INCREMENT_2026-12-14.md). New asset: `apps/mobile/assets/question_bank/rajasthan_ko_jano_class9_part1_drafts.json`.
- Starting-HEAD backend run [49212110101](https://github.com/snchat78-svg/AI-COMP/actions/runs/49212110101) was **FAILURE: 740 passed, 1 failed, 14 warnings**; the sole failure was the stale study-note snapshot assertion requiring the historical `1,621 unique Hindi Q&A draft candidates` baseline in `docs/study-notes/README.md`. This increment preserves that literal historical baseline; exact-head rerun is required.
- Starting-HEAD Flutter run [49212110226](https://github.com/snchat78-svg/AI-COMP/actions/runs/49212110226) passed Dart analysis, mobile tests, release-mode APK build, APK verification and upload. Artifact [16717720719](https://github.com/snchat78-svg/AI-COMP/actions/runs/49212110226/artifacts/16717720719), 25,700,692 bytes, digest `sha256:a4c90d7e162799e9d6dc7337178d3ad50ff2a3ecd1f5a9848dfe0e07f21e7c50`; Firebase production/distributable gate SKIPPED, so this is a CI test APK, not a Firebase-configured production-signed APK.
- Live DB NOT_QUERIED / NOT_APPLIED. No migrations, DB writes, secrets or reviewer decisions changed. Login/dashboard/navigation/catalogue/quiz/test behavior unchanged.
- Phase 6.56 remains **IN_PROGRESS**; 6.57 **PLANNED and gated**; 6.58 and Phase 2.2 **BLOCKED**.

**NEXT ACTION:** deeply analyse Chapter 2 of this uploaded textbook, printed pp.9–23, map facts to existing topics and add a non-duplicative source-located batch; keep every draft NEEDS_REVIEW.


---

## Latest handoff — 2026-12-14 (Phase 6.56; APK verified; first Class IX page-image QA pass)

- Live main HEAD at start of this work: `cc8beb50174899629a7d5d61e3fe282199da5cf9`. Main-only; no branch or PR created. Open PRs #146, #145 and #129 were inspected for awareness only.
- Exact-HEAD backend run [49119960760](https://github.com/snchat78-svg/AI-COMP/actions/runs/49119960760): SUCCESS; `pytest` **741 passed, 14 warnings**, API container image build SUCCESS.
- Exact-HEAD Flutter run [49119960734](https://github.com/snchat78-svg/AI-COMP/actions/runs/49119960734): SUCCESS; Dart analysis SUCCESS, mobile tests **59 passed**, release-mode APK build and artifact verification/upload SUCCESS. Firebase real-configuration/distributable gate was **SKIPPED**; this is a CI test APK, not a Firebase-configured production-signed distributable.
- Verified artifact: [ai-comp-mobile-android-apk, artifact 16678269391](https://github.com/snchat78-svg/AI-COMP/actions/runs/49119960734/artifacts/16678269391), 25,700,704 bytes; uploaded ZIP SHA-256 `8a6db2f54fb9ef9fe3230d9bc2707edf5832480468d44d8239334ca0c8e13571`. Workflow log verified the APK file existed (54.8 MB) and upload completed.
- Resumed the existing Class IX Rajasthan Adhyayan visual-QA next action. The 86-page source PDF is now readable through the supported PDF page-image viewer: TOC (zero-based PDF page 1) and six chapter-opening pages (indices 2, 28, 38, 48, 72, 81) were visually inspected. The images confirm the six chapter headings and printed page ranges: History 1–26; Physical Environment 27–36; Art & Culture 37–46; Economy 47–70; Public Administration 71–79; Water Conservation 80–84.
- This is **chapter-structure/sample visual QA only**, not all 74 question-to-page checks, not a full page-by-page review, and not independent reviewer approval. The asset's 74 records still cite broad chapter page ranges and secondary solution pages; do not promote any record or claim the exact factual statements have been visually verified.
- Offline draft inventory remains **1,695** (not live DB); the 74 `RADHYAN9-001–074` records remain `NEEDS_REVIEW`. Live DB NOT_QUERIED / NOT_APPLIED. No app code, dashboard, navigation, taxonomy, DB, secrets or reviewer status changed.
- Phase 6.56 remains **IN_PROGRESS**; Phase 6.57 **PLANNED** and gated; Phase 6.58 and Phase 2.2 **BLOCKED**.

**NEXT ACTION:** build an item-by-item printed-page evidence map for `RADHYAN9-001–074` from the readable PDF, checking each question and answer against its exact page before requesting independent review; do not start Phase 6.57.

---

## Latest handoff — 2026-12-13 (Phase 6.56; Class IX Rajasthan Adhyayan 74-question batch; tests green)

- Repository: `snchat78-svg/AI-COMP`, main branch only. Latest implementation/test-count commit: `fe6b92f7fd2451b655ac8d3e8b96671a0f2bf1d2`.
- 74 Class IX Rajasthan Adhyayan Part-I Hindi candidates `RADHYAN9-001–074` are registered in the offline question-bank loader; 39 existing concepts used; no new subjects/topics; exact duplicate/ID preflight passed.
- Offline draft total 1,695. All new rows remain NEEDS_REVIEW; they are not VERIFIED, PYQs, Previous Exam rows, or quiz-eligible.
- Exact-head Python CI [49119672203](https://github.com/snchat78-svg/AI-COMP/actions/runs/49119672203) passed: 741 passed, 14 warnings; API container build passed.
- Exact-head Flutter CI [49119672194](https://github.com/snchat78-svg/AI-COMP/actions/runs/49119672194): Dart analysis and mobile tests passed; release APK build was still in progress at last checkpoint. Recheck the run before claiming APK availability.
- Source: 86-page RBSE Class IX Rajasthan Adhyayan Bhag-I PDF, https://rajras.in/wp-content/uploads/2016/11/Rajasthan-Adhyan-Bhag1.pdf. PDF text reader exposed the chapters; local binary download and screenshot/page-image rendering were unavailable. Chapterwise solution pages were secondary answer checks; not a full visual page-by-page audit.
- Live DB: NOT_QUERIED / NOT_APPLIED. No SQL or production DB write. Dashboard, screens, layout, navigation, subjects and topic hierarchy unchanged.
- Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED; 6.58 and 2.2 remain BLOCKED.

**NEXT ACTION:** verify the Flutter release APK step. Then continue independent page-wise content review; only after reviewer approval can records leave NEEDS_REVIEW.

---

## Latest handoff — 2026-12-13 (Phase 6.56; Class IX Rajasthan Adhyayan Part-I full-book first batch added)

- Repository: `snchat78-svg/AI-COMP`, main branch only. New offline asset: `apps/mobile/assets/question_bank/rajasthan_adhyayan_class9_part1_drafts.json`; IDs `RADHYAN9-001–074`.
- Source book: RBSE Class IX `Rajasthan Adhyayan Bhag-I`, 86-page PDF. Printed chapter ranges: historical background 1–26; physical environment 27–36; art/culture 37–46; economy 47–70; public administration 71–79; water conservation 80–84. PDF URL: https://rajras.in/wp-content/uploads/2016/11/Rajasthan-Adhyan-Bhag1.pdf
- Source limitation: web PDF text extraction and contents were accessible, but local binary download and screenshot/page-image rendering failed in this runtime. Chapter-wise solution pages were used for secondary answer checks; do not describe this as full visual page-by-page review.
- Added 74 Hindi Q&A drafts: chapter counts 15 / 13 / 11 / 14 / 12 / 9. Subject counts: History 19; Geography 27; Art & Culture 6; Economy 12; Polity & Administration 10. 39 existing DB-seeded concept IDs used; no new topics/concepts.
- Exact normalized-stem and ID checks against the previous 1,621 offline candidates found zero collisions. Two close duplicates were excluded.
- Offline bank count: 1,621 +74 = 1,695. New asset registered in pubspec/loader; Python and Flutter regression tests updated.
- All 74 remain NEEDS_REVIEW; not VERIFIED, PYQs, Previous Exam records or quiz-eligible. Live DB NOT_QUERIED / NOT_APPLIED. No SQL or production DB write.
- Dashboard, screens, layout, navigation, subject hierarchy and topic catalogue unchanged. Only question data, loader registration, tests and continuity/coverage docs changed.
- Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED; 6.58 and 2.2 BLOCKED. Exact-head CI must be checked before claiming green.

**NEXT ACTION:** inspect exact-head Python and Flutter CI. Keep this batch review-pending until independent textbook/page review is complete.

---

## Latest handoff — 2026-12-13 (Phase 6.56; Class IX Rajasthan six-question pilot — corrected CI green; live DB not applied)

- Repository: snchat78-svg/AI-COMP, main only. Current implementation commit: 5947daad921e3b662c4d80cc9953f1aeeb6f04d6.
- Class IX pilot IDs: RBSE9-WH-001–006. All six are source-backed Hindi One-Liner candidates mapped to existing DB-seeded topics only: Hill Forts (1), Heritage Tourism (4), National Parks and Sanctuaries (1). All remain NEEDS_REVIEW.
- Source context: RBSE Class IX Rajasthan Ko Jano Part-I (2026–27), Chapter 8, printed p.78. Official RBSE PDF URL was identified but PDF bytes could not be downloaded during this work unit. UNESCO official fact source URLs are stored per row. Do not claim that the RBSE PDF itself was downloaded/parsed.
- Initial integration attempt failed correctly in CI run 49113206488 because “District-wise Tourist Places” is offline-catalogue-only and absent from DB concepts. No live database was touched. Migration 0039 was corrected to use only canonical IDs already present in DB migration 0020 and the offline catalogue.
- Corrected exact-head CI: [run 49113857736](https://github.com/snchat78-svg/AI-COMP/actions/runs/49113857736) SUCCESS on commit 5947daad921e3b662c4d80cc9953f1aeeb6f04d6. Backend/PostgreSQL suite: 739 passed, 14 warnings; API container image build succeeded.
- Live database is still NOT_QUERIED / NOT_APPLIED. Prior checkpoint says migration 0038 was unapplied; do not dispatch/apply the production migration until actual live migration history and target database are checked. Passing CI proves the migration works against disposable CI PostgreSQL, not that it is already in the live database.
- No apps/mobile files changed. No student dashboard, screen, navigation, layout, subject hierarchy, or topic catalogue changes. Offline draft bank remains 1,621; six new rows are SQL-staged only and not counted in that bundle.
- Phase status unchanged: Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 and Phase 2.2 BLOCKED.

**NEXT ACTION:** inspect the live database migration history and target before considering a controlled migration apply. Keep all six records NEEDS_REVIEW until a separate reviewer approves the source and answer. Do not change the dashboard or add new topics.

---

## Latest handoff — 2026-12-13 (Phase 6.56; Class IX Rajasthan One-Liner pilot corrected after first Postgres FK test)

- Repository: snchat78-svg/AI-COMP, main only. Pilot migration 0039 and regression test are committed; exact current main HEAD must be refreshed before any further write.
- First exact-head backend run 49113206488 failed: five pilot rows used “District-wise Tourist Places”, which exists in the mobile offline catalogue but is not seeded in the DB concepts table. PostgreSQL correctly rejected the insert with a foreign-key violation; 717 tests passed and 22 failed. This failed run is retained as evidence. It did not touch the live database.
- Corrected migration maps the six Class IX candidates only to three concept IDs already seeded in DB migration 0020 and present in the existing offline hierarchy: Hill Forts (1), Heritage Tourism (4), National Parks and Sanctuaries (1). No new topic IDs, subject catalogue rows, mobile assets or dashboard changes.
- IDs RBSE9-WH-001–006 remain NEEDS_REVIEW, with official UNESCO factual source URLs, RBSE Class IX Chapter 8/page 78 curriculum context, source-evidence notes and canonical Q&A hashes.
- Official RBSE book URL was identified, but its PDF bytes could not be downloaded by the retrieval runtime; do not claim the book PDF was downloaded. UNESCO official pages/report are used as the detailed fact sources.
- Live DB remains NOT_QUERIED / NOT_APPLIED. Migration 0038 was also marked unapplied at the prior checkpoint. Do not dispatch the manual database migration workflow until the actual migration history and target database are confirmed.
- Offline content bundle remains 1,621 rows; the six candidates are only staged in SQL. No app/mobile file was changed, and the dashboard, navigation and existing student-facing topic hierarchy were left untouched.
- Phase status unchanged: Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 and Phase 2.2 BLOCKED.

**NEXT ACTION:** verify the corrected exact-head Postgres CI run; if green, leave the six candidates pending independent review. Do not modify the dashboard or apply the production migration without live DB state verification.

---

## Latest handoff — 2026-12-13 (Phase 6.56; Class IX Rajasthan topic pilot — 6 One-Liners staged, migration not applied)

- Repository: snchat78-svg/AI-COMP, main only. Pilot migration 0039_phase_6_56_class9_rajasthan_world_heritage_pilot.sql was committed at 07e06df560900734e5fe4256132fd096dd2a3463; source-row/hash/topic checks were added at a3ffe94475ee0615d58b5a509dba4d97861fc386. Refresh live main HEAD before any further write.
- Pilot: six Hindi one-liner Q&A candidates RBSE9-WH-001–006 use only existing concept IDs: Rajasthan Hill Forts (1 row), and District-wise Tourist Places (5 rows). No new concept, topic, mobile asset, screen, dashboard, navigation or layout was changed.
- Source scope: RBSE Class IX Rajasthan Ko Jano Part-I: Dharohar evam Sanskriti (2026–27), Chapter 8 “Rajasthan ki Vishwa Virasat”, printed p.78 is the curriculum context. The current RBSE PDF link is recorded in the audit note; the original PDF bytes could not be downloaded by the retrieval runtime in this work unit. The fact URLs on each candidate therefore point to relevant UNESCO World Heritage Centre records (Hill Forts, Jantar Mantar, Jaipur City); the RBSE book/page is recorded as curriculum mapping, not as a claim that the PDF was downloaded.
- All six rows are NEEDS_REVIEW, with source URL, evidence note and SHA-256 content hash. They are not VERIFIED, not historical PYQs, and not eligible for the verified learner question list until a separate reviewer approves them. Migration uses an idempotent conflict key (concept_id, language_code, content_hash).
- Regression test: tests/test_phase_6_56_class9_rajasthan_world_heritage_pilot.py checks six rows, valid hashes/HTTPS evidence, existing catalogue + database concept IDs, and no exact-stem duplicate against the existing offline question assets. Exact-head Actions run 49113206488 was observed in progress at this handoff; verify the completed result before calling the pilot CI-validated.
- Live DB remains NOT_QUERIED / NOT_APPLIED; no live insertion is claimed. The previously recorded migration 0038 was also unapplied at the prior checkpoint. Do not invoke the manual DB migration workflow until the target database’s applied versions and secret target are confirmed. Offline snapshot remains 1,621 rows; the six are staged only in the SQL migration, not added to the offline bundle.
- Phase authority is unchanged: Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 and Phase 2.2 BLOCKED. This is a bounded input-path pilot inside existing concepts, not a phase transition.

**NEXT ACTION:** inspect exact-head backend CI for the migration/test commit; then, only after verifying the live DB migration history, decide on applying the staged SQL. Do not change the student dashboard or add topics.

---

## Latest handoff — 2026-12-13 (Phase 6.56; RBSE full-book 140-question batch committed; review gates unchanged)

- Repository: `snchat78-svg/AI-COMP`, `main` only. Latest data commits: RBSE question asset `ee0c1a86e1cbecf14cd4aab993f1621901450058`; offline topic catalogue `de6e3706900683634d3dbb2aaa11c0e7b36d3b3a`; loader counter `05275f196e7f419582a2e5f934c562618f0e612e`; regression tests `74561d88b58dce258542a2aba4dd9746a51b4abe`; unique-ID total correction `f197d5aea3d3966760012f7baecf2727952b1bb7`. Refresh live main HEAD at each new chat.
- Phase authority: Phase 6.56 `IN_PROGRESS`; Phase 6.57 `PLANNED`; Phase 6.58 `BLOCKED`; Phase 2.2 `BLOCKED`. Do not start Batch 27 / Phase 6.57 until independent Batch 26 review and topic-completeness gates pass.
- Source: complete scanned RBSE Class X *History and Culture of Rajasthan* PDF supplied in this conversation. Its contents list 11 chapters (printed pp.1–168); Chapter 4 pp.59–66 were opened from the uploaded file as page images.
- New batch: 140 simple Hindi Q&A drafts `RBSE-HC-001–140`, each with official RBSE PDF URL and printed-page locator. Chapter counts Ch.1–11: 10, 17, 10, 8, 13, 13, 8, 14, 10, 22, 15. Eight Chapter 4 p.64 candidates were added; existing `RAC-DRESS-001–064` were preserved, so the dress/ornament concept now has 72 candidates. No exact-stem or ID collision against the prior 1,481 rows or within this batch.
- Offline inventory: **1,621 unique Hindi Q&A candidates** / 5 subjects / 30 main topic groups / 147 offline concepts: History 599, Geography 235, Polity & Administration 217, Art & Culture 412, Economy 158. Rajasthan CSV candidate references: 1,622, including one prior related-concept cross-reference. All 147 concepts have direct candidates.
- Ten new offline topics: folk deities, other fairs, other painting styles, folk-art forms, folk songs, folk theatre, other folk dances, Rajasthani literature, district-wise tourist places and important personalities. They are in the offline catalogue and coverage ledger only; mobile topic discovery is API-backed, so online selection awaits the separately gated DB topic-seed phase.
- Review/DB gate: all 140 `RBSE-HC` and 64 prior `RAC-DRESS` rows remain `NEEDS_REVIEW`; independent review is pending. Page-image access is not independent approval. Live DB `NOT_QUERIED`; migration 0038 unapplied; no database writes, question promotion or PYQ admission.
- Loader count is 1,621. Flutter tests cover 140 RBSE rows, 72 dress/ornament rows and unique ID count 1,621. Exact-head Actions checks are required; older CI on `9afc03d` does not validate this change.

**NEXT ACTION:** run/inspect exact-head backend and Flutter CI and fix any failures without phase skipping. Then keep independent Batch 26 review as the next acceptance gate; do not start Phase 6.57 or seed the 10 new API topics until the approval gate is passed.

---
## Previous handoff — 2026-12-13 (superseded by RBSE full-book batch above)

- **Repository:** `snchat78-svg/AI-COMP`, `main` only. Work-unit starting HEAD: `2d261af4292bed7a56ef7d477d24f65ce3ef944e`. Official-source retry audit committed directly to main as [`78fda78`](https://github.com/snchat78-svg/AI-COMP/commit/78fda78eeb400f9e561fa1907b2e436a066b1e97). Resolve live main HEAD afresh on every chat; latest validated code/content HEAD remains `9afc03dfebae400999655da134c7deb9b3fc15f7`.
- **Canonical phase status:** Phase **6.56 IN_PROGRESS**; Phase **6.57 PLANNED**; Phase **6.58 BLOCKED**; Phase **2.2 BLOCKED**. Batch 27 / Phase 6.57 remain gated. No phase transition or acceptance-gate override.
- **Batch 26:** 64 Hindi candidates `RAC-DRESS-001–064` in the existing Traditional Dress & Ornaments concept; all remain `NEEDS_REVIEW`. Independent worksheet decisions remain PENDING for all 64. Topic-completeness approval is not recorded.
- **Source attempt:** official RBSE indexed PDF text again confirms the textbook/Chapter 4 and the contents mapping to printed pp.59–66. The indexed representation did not expose the requested original page images. Screenshot requests for PDF indices 68–72 (printed pp.59–63) all failed. The official RBSE 2021–22 index's Hindi and English Class X PDF links also failed; the previously tried official 2024–25 alternate links remain inaccessible. The NDLI catalogue metadata identifies RBSE as provider, but the catalogue/viewer open attempt failed and no image/bytes were obtained. Full attempt record: [Batch 26 source-text QA](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-11-26-SOURCE-TEXT-QA.md).
- **Outcome:** zero readable original page images, zero visual review decisions and zero independent reviewer decisions in this work unit. Text-layer access and PDF-page locator checks are not visual review or independent approval. Do not promote any candidate.
- Offline inventory remains **1,481 unique Hindi Q&A drafts** across 5 Rajasthan subjects / 28 topic groups / 137 concepts (History 574, Geography 235, Polity & Administration 217, Art & Culture 297, Economy 158); 1,482 CSV concept references. These are offline drafts, not verified PYQs or confirmed live DB rows.
- Existing exact-head CI remains valid only for code/content HEAD `9afc03dfebae400999655da134c7deb9b3fc15f7`: backend run [49079825305](https://github.com/snchat78-svg/AI-COMP/actions/runs/49079825305), 735 passed / 14 warnings and API image build; Flutter run [49079825307](https://github.com/snchat78-svg/AI-COMP/actions/runs/49079825307), analysis clean, 59 tests passed and CI test APK artifact [16661479655](https://github.com/snchat78-svg/AI-COMP/actions/runs/49079825307/artifacts/16661479655). Firebase signing gate was skipped; not a production-signed APK. No code/data changed in this retry; do not rerun CI.
- Live DB remains `NOT_QUERIED`; migration `0038` remains unapplied. No DB writes, question promotion, PYQ admission, or signing change. No alternate host, mirror, TLS bypass or access-control workaround used.

**NEXT ACTION:** continue only the supported official RBSE/NDLI route to obtain readable original pages for printed pp.59–63. When images are available, complete the independent item-by-item review and topic-completeness approval for all 64 candidates. Keep Batch 27 / Phase 6.57 gated until the review gate is explicitly passed.

---
## Migration version correction — 2026-12-12

- Gilund additive review-draft migration is now numbered `0038_phase_6_56_ahar_banas_gilund_049_057.sql`; migration version `0037` belongs to the existing Dewair battle migration. The duplicate file has been removed and the import-test registry points to `0038`.
- Migration `0038` is source-controlled but has **not** been applied. Live DB remains `NOT_QUERIED`; no user data/database rows were written.
- All 9 Gilund Q&A rows remain Hindi-first and `NEEDS_REVIEW`; content hashes in asset and migration are aligned.

## 2026-12-12 — Phase 6.56 Ahar-Banas / Gilund ASI inventory increment

- Start HEAD: main at 45303a504a123a454f553638d73de7ca7acdaddf; work performed on main only.
- Added 9 Hindi one-liner drafts ch2_AHB-049–057 under the existing Ahar-Banas concept, using ASI Inventory of Monuments and Sites of National Importance, Vol. II, Part 1, Jaipur Circle (2006), entry 126, printed p.167. The rendered source-page image was visually inspected; exact evidence locators are in [the item-level audit](study-notes/RAJASTHAN_AHAR_GILUND_ASI_INVENTORY_INCREMENT_2026-12-12.md).
- Duplicate audit vs all 1,427 prior candidates and within batch: 0 normalized exact-stem collisions; 0 duplicate IDs. AHB 48→57; Chapter 2 399→408; global offline inventory 1,427→1,436 (History 564, Geography 230, Polity 217, Culture 273, Economy 152); CSV concept references 1,428→1,437.
- Updated Chapter 2 JSON, offline loader, Python/Flutter regression expectations, AHB coverage CSV, notes, coverage, study index, roadmap, registry and checkpoint. All new rows remain NEEDS_REVIEW.
- Exact-head backend/Flutter CI for this resulting commit is pending; verify exact run IDs and APK artifact before calling this increment validated.
- Open gates unchanged: Batch 26 RAC-DRESS-001–040 independent worksheet 40/40 PENDING; RBSE page-image gate remains unresolved. Actual user-book pp.145–149 were not in accessible Library; only the contents-spread image was found. No additional ancient-site concepts have been invented. Chapter 2 stays IN PROGRESS — NOT COMPLETE.
- Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 and Phase 2.2 BLOCKED. Do not start Batch 27, Indian GK or the next book chapter. Live DB NOT_QUERIED; no DB write/migration, PYQ status or VERIFIED promotion.
- Next: reconcile remaining Chapter 2 site scope with actual book pp.145–149 when accessible, obtain independent review for these ASI-based drafts, retain the Batch 26 gate, and verify exact-head CI.
## 2026-12-12 — Phase 6.56 depth increment: 42 candidates; exact-head CI pending

- Start HEAD: `cda53db47c4b67a37ae0fe3a65a6a3135d4c19b9` on `main`; main-only workflow retained.
- Added 42 Hindi source-attributed candidates across six existing concepts: rainfall 6, climate regions 6, irrigation 8, animal husbandry 6, Rajasthan High Court 8, State Finance Commission 8.
- Updated total 1,427 unique offline candidates; subjects History 555 / Geography 230 / Polity & Administration 217 / Art & Culture 273 / Economy 152; CSV references 1,428 due the retained RGEO-011 Chambal related-concept pointer.
- New IDs and normalized stems checked against all 1,385 previous items and within increment: 0 collisions. All additions remain NEEDS_REVIEW; live DB NOT_QUERIED.
- IMD rainfall normals are 1951–2000; its district frame is dated 1 Jan 2009. Output–Outcome Budget FY 2026–27 numbers are targets, not actual outcomes. Sixth SFC is the historical 2020–25 commission; its PDF image not independently reviewed.
- Python/Flutter tests and learner/offline summary snapshots updated for 1,427. Exact-head CI is pending and must be checked before calling increment validated.
- Previous head's successful backend + Flutter 55 tests/APK artifact: `16598800691`, 25,667,222 bytes, SHA-256 `67aae0c15d14fb4a8f6f46ea640aeae885b6fd7ce931fea5157f9126c14a6297`; signing gate skipped, so test APK only, not production-signed.
- Batch26 `RAC-DRESS-001–040` remains blocked on RBSE pp.59–63 page images and independent review. Phase6.56 IN_PROGRESS; Phase6.57 PLANNED; Phase6.58/2.2 BLOCKED. No Batch27/Indian GK.
- Next: run/inspect exact-head backend and Flutter CI; then continue only existing-concept source-backed depth while separately retaining Batch26 review blocker.

## 2026-12-12 — Phase 6.56 parallel river increment (18 candidates)

- Added 18 Hindi source-attributed candidates on `main` to existing Luni/Banas/Mahi River concepts; no taxonomy or live DB change. Asset commit [048e633](https://github.com/snchat78-svg/AI-COMP/commit/048e6332eb663013e9ce3c20ab35771541770376).
- Corrected existing RGEO-011: Banas is a Chambal tributary, supported by MNIT Jaipur/RPCB Banas Basin report printed p.5 §1.2. Full item/source audit: [river increment](study-notes/RAJASTHAN_RIVERS_LUNI_BANAS_MAHI_INCREMENT_2026-12-12.md).
- Offline inventory 1,385 unique rows; Geography 210; CSV references 1,386 (one related cross-reference). All candidates remain NEEDS_REVIEW; live DB NOT_QUERIED.
- Batch 26 page-image/reviewer gate remains open. Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 and 2.2 BLOCKED. Batch 27 remains prohibited until Batch 26 is independently approved.
- Backend/Flutter exact final-head CI is pending; add final run evidence before treating this increment as validated.
- Next: continue existing Rajasthan topics in parallel with official source locators and duplicate checks; do not move to Batch 27/6.57 or Indian GK.
## 2026-12-12 — Phase 6.56 Batch 26 page-image retry (no acceptance gate cleared)

- Start HEAD: [`781b949615a04f9cec653bf0742967dbc41d6e31`](https://github.com/snchat78-svg/AI-COMP/commit/781b949615a04f9cec653bf0742967dbc41d6e31) on default branch `main`. Open PRs #146/#145/#129 were inspected only.
- The official RBSE PDF's indexed searchable text for Chapter 4 was accessible, but screenshot requests for PDF indices 68–72 (printed pp.59–63) all returned access errors; direct HTTPS PDF download also failed. No page image or visual review was obtained.
- All 40 reviewer worksheet decisions remain PENDING; `RAC-DRESS-001–040` remain `NEEDS_REVIEW`. Text extraction/locator QA does not satisfy the visual or independent-review gate.
- Exact starting-HEAD backend run [48926535440](https://github.com/snchat78-svg/AI-COMP/actions/runs/48926535440): SUCCESS, 729 pytest passed / 14 warnings, API image succeeded. Latest Flutter [48926520192](https://github.com/snchat78-svg/AI-COMP/actions/runs/48926520192) is one documentation-only commit behind the start HEAD; analysis clean, 55 tests passed, release APK built/verified/uploaded. Artifact [16595843034](https://github.com/snchat78-svg/AI-COMP/actions/runs/48926520192/artifacts/16595843034), 25,665,223 bytes, digest `sha256:e2e6df27efaba08927cfcacccea42a824e6331cadcdac9523f20fcfb39073bd4`. Certificate/signing was not independently verified.
- Inventory unchanged at 1,367 offline candidates, all `NEEDS_REVIEW`; 136/137 concepts referenced; live DB NOT_QUERIED. No assets, CSV, Q&A, database, migration or status changed.
- Phase 6.56 `IN_PROGRESS`; 6.57 `PLANNED`; 6.58 and 2.2 `BLOCKED`. No phase transition.
- **Next:** resume only official Batch 26 printed-page image retrieval and independent item/topic review; Batch 27 remains prohibited until this gate is recorded as passed.
## 2026-12-12 — Phase 6.56 evidence refresh (no gate cleared)

- Live main HEAD at start: [`b01e3dff71ef039e835f4a27454d27319fb9af60`](https://github.com/snchat78-svg/AI-COMP/commit/b01e3dff71ef039e835f4a27454d27319fb9af60); default branch `main`. Open PRs #146/#145/#129 were inspected only.
- Batch 26 official RBSE PDF page-image retry failed through both PDF viewer and direct download; no visual QA or independent reviewer approval is claimed. RAC-DRESS-001–040 stay NEEDS_REVIEW.
- Exact-head official pipeline evidence: source discovery [48823989106](https://github.com/snchat78-svg/AI-COMP/actions/runs/48823989106) failed due RSSB/RSSB legacy timeouts and RPSC network unreachable; persisted candidates 0. Processing [48843959889](https://github.com/snchat78-svg/AI-COMP/actions/runs/48843959889) returned selected=0, processed=0, question_candidates=0, answer_key_entries=0. Verification [48860860723](https://github.com/snchat78-svg/AI-COMP/actions/runs/48860860723) returned selected=0, pairs_matched=0, extracted_questions_seen=0, answer_key_entries_seen=0. These successful zero-work downstream runs do not imply paper/key ingestion.
- Exact-head CI at `b01e3dff71ef039e835f4a27454d27319fb9af60`: backend [48778796422](https://github.com/snchat78-svg/AI-COMP/actions/runs/48778796422) 729 passed / 14 warnings and API image build SUCCESS; Flutter [48778796364](https://github.com/snchat78-svg/AI-COMP/actions/runs/48778796364) analysis + 55 tests + release-mode CI APK verify/upload SUCCESS. Artifact [16521405020](https://github.com/snchat78-svg/AI-COMP/actions/runs/48778796364/artifacts/16521405020), 25,665,224 bytes, SHA-256 `7d84ea9fd357e4505e4f6a0105b9a6530aa24b1f584b3dabdb4d520bd53dd68c`; Firebase distributable gate skipped, so not a production-signed/configured APK.
- Offline inventory remains 1,367 unique Hindi drafts, all NEEDS_REVIEW; 136/137 direct concept coverage, one empty concept (Saints & Sects) still blocked by Batch 26. Live DB NOT_QUERIED.
- Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED; 2.2 BLOCKED at official-source reachability. No phase acceptance gate passed in this work unit.
- Next: obtain readable official RBSE page images and independent item-level review for Batch 26 before any Batch 27 insertion.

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

## 2026-12-11 — Phase 6.56 supplementary low-depth content increment

- Added 35 official-source-attributed Hindi Q&A drafts to nine existing concepts, without adding taxonomy: Geography location/extent (4), Aravalli (4), Eastern Plains (3), RIICO industrial areas (6), solar (4), wind (3), power projects (3), heritage tourism (5), Pushkar Fair (3). Asset [edc2f55](https://github.com/snchat78-svg/AI-COMP/commit/edc2f5537abaf7c677e0a897cad71a9631c21e5f); all 35 remain NEEDS_REVIEW.
- Loader and regression snapshots now expect 1,350 total rows / 795 parallel rows / subjects 555, 175, 201, 273, 146. Commits [29f28cd](https://github.com/snchat78-svg/AI-COMP/commit/29f28cda561f6f77f525c0d57faad0f2ab2c2ed7), [dadbfc0](https://github.com/snchat78-svg/AI-COMP/commit/dadbfc04e599414a6e7c9392abe9a55261b99ff7), backend test snapshot fixes [3b874c0](https://github.com/snchat78-svg/AI-COMP/commit/3b874c05a4cc2d8983f278a066f008e6513c3247) and [f696aea](https://github.com/snchat78-svg/AI-COMP/commit/f696aeadd6eb9b4cfc914c08c8d235f083096c5a).
- Full concept counts/IDs/sources: [increment audit](study-notes/RAJASTHAN_LOW_DEPTH_PARALLEL_INCREMENT_2026-12-11.md); study notes under Rajasthan Geography, Economy and Art & Culture. Coverage CSV counts for all nine concepts were updated; exact ledger/asset check returns 0 mismatches.
- Offline totals: 1,350 unique, all NEEDS_REVIEW; direct concept coverage 135/137, any references 136/137, CSV 1,351 references due to one related cross-reference. Direct-depth distribution: 0=2, 1–4=21, 5–9=84, 10–19=22, 20+=8. Live database has not been queried.
- Duplicate checks returned 0 ID collisions and 0 normalized-stem collisions. No live database write, migration, question promotion, PYQ import or quiz eligibility change.
- Flutter exact source/test run [48775014269](https://github.com/snchat78-svg/AI-COMP/actions/runs/48775014269) passed analyze, 55 mobile tests, test APK build/verification/upload; artifact [16518970884](https://github.com/snchat78-svg/AI-COMP/actions/runs/48775014269/artifacts/16518970884). Firebase signing gate skipped, not production-signed.
- Backend runs [48775014320](https://github.com/snchat78-svg/AI-COMP/actions/runs/48775014320) and [48775492037](https://github.com/snchat78-svg/AI-COMP/actions/runs/48775492037) surfaced outdated content-count/snapshot assertions. They were corrected. Exact-head backend CI [48776156933](https://github.com/snchat78-svg/AI-COMP/actions/runs/48776156933) is still in progress; phase validation waits for it.
- Batch 26 visual and independent review remains open. No Batch 27. Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58/Phase 2.2 BLOCKED.

## 2026-12-11 — Phase 6.56 independent question-bank error handling

- On main code/test HEAD [7b7e475](https://github.com/snchat78-svg/AI-COMP/commit/7b7e475b711b49c583f5d997314c511d59ed5749), mobile Question Bank errors now distinguish the VERIFIED one-liner endpoint from the review-pending study-notes endpoint. Simultaneous failures are presented together with explicit per-service guidance and a retry action.
- Regression test exercises both endpoints returning 503 with no bundled note rows. It asserts the UI does not show a false empty state, does not mislabel a review-note error as a verified-question error, and provides the retry action.
- Commits: [3fba3e0](https://github.com/snchat78-svg/AI-COMP/commit/3fba3e0b4028c272c67e3dd6900c3c0133e4bd8c), [3957f1c](https://github.com/snchat78-svg/AI-COMP/commit/3957f1c10d9e9a63f59a1422ad3142c0da85cf37), [aa8d1ca](https://github.com/snchat78-svg/AI-COMP/commit/aa8d1ca77436b026c3fcabbf9e20054496538a93), [1212e0a](https://github.com/snchat78-svg/AI-COMP/commit/1212e0ae68765bf18cec13437a949c655dacb174), [7b7e475](https://github.com/snchat78-svg/AI-COMP/commit/7b7e475b711b49c583f5d997314c511d59ed5749).
- Failed intermediate Flutter attempts [48764186521](https://github.com/snchat78-svg/AI-COMP/actions/runs/48764186521) and [48764445621](https://github.com/snchat78-svg/AI-COMP/actions/runs/48764445621) exposed a duplicate-text assertion and then a mismatched Hindi test string. Corrections are committed; neither failed run is treated as validation.
- Latest exact-head Flutter run [48764667466](https://github.com/snchat78-svg/AI-COMP/actions/runs/48764667466) passed analysis and **55 mobile tests**; release APK compilation remains in progress at this checkpoint; verify/upload pending. Firebase production signing gate skipped.
- Backend exact-head [48764667668](https://github.com/snchat78-svg/AI-COMP/actions/runs/48764667668) passed pytest and API container image build.
- No data/status/DB/migration/quiz/PYQ/syllabus mapping changes. Offline bundle 1,315 rows still all NEEDS_REVIEW. Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 and 2.2 BLOCKED. Batch 26 image-review and independent reviewer gate remains open; Batch 27 must not start yet.

## 2026-12-11 — Phase 6.56 remote review-pending lane test

- Added a widget regression for the server-only pending-question path when the local offline bundle has no rows for the selected concept. It checks that the returned Hindi `NEEDS_REVIEW` Q&A and source evidence render in **अध्ययन नोट्स**, separate from VERIFIED questions.
- Test-only commit [35be31c](https://github.com/snchat78-svg/AI-COMP/commit/35be31c3b48c58fdccd9d3b41594c221fd533b2b) initially failed one expectation because raw IDs are not shown in the learner UI; corrected in [d5fa330](https://github.com/snchat78-svg/AI-COMP/commit/d5fa3302fa187bf3605d5d05e50c8a45edee2afc) to assert visible source evidence. The failed first run is [48762427248](https://github.com/snchat78-svg/AI-COMP/actions/runs/48762427248); do not count it as a pass.
- Exact-head Flutter run [48762604597](https://github.com/snchat78-svg/AI-COMP/actions/runs/48762604597) passed analysis and all **54 mobile tests**; release-mode APK build remained in progress when recorded. APK artifact verification/upload not yet claimed.
- Exact-head backend run [48762604587](https://github.com/snchat78-svg/AI-COMP/actions/runs/48762604587) passed pytest and API image build.
- No Q&A, asset, status, DB, migration, quiz/PYQ eligibility or exam mapping changed. Phase 6.56 remains `IN_PROGRESS`; Batch 26 visual/reviewer gate stays open.

## 2026-12-11 — Phase 6.56 mobile loading-state fix validation

- The pending-question loading UX fix is on main: [52fbe7b](https://github.com/snchat78-svg/AI-COMP/commit/52fbe7b0aa1795a82c3d262945e34320ccdc1e5f); follow-up error/loading precedence correction [16c49fb](https://github.com/snchat78-svg/AI-COMP/commit/16c49fbba3b6830f7a679c51356c6b14e2b80000); regression coverage [64d8720](https://github.com/snchat78-svg/AI-COMP/commit/64d872073355d9154194ab7248d610b417f43ad9) and [3ef5b8e](https://github.com/snchat78-svg/AI-COMP/commit/3ef5b8ecb1c9568ab30abe69751391c1f702030f).
- First mobile CI run [48759675131](https://github.com/snchat78-svg/AI-COMP/actions/runs/48759675131) failed 2 tests; cause and correction are recorded in the Phase 6.56 navigation roadmap. Do not use this as successful validation.
- Latest mobile CI [48760174738](https://github.com/snchat78-svg/AI-COMP/actions/runs/48760174738) passed Dart/Flutter analysis and the mobile test step on exact code/test HEAD `3ef5b8ecb1c9568ab30abe69751391c1f702030f`; release CI APK build was still running at checkpoint time; no artifact verification/upload claimed.
- Backend CI [48759674926](https://github.com/snchat78-svg/AI-COMP/actions/runs/48759674926) passed pytest and API container-image build on the preceding mobile-only code/test head; backend source was unchanged.
- Phase remains 6.56 `IN_PROGRESS`; 6.57 `PLANNED`; 6.58 and Phase 2.2 `BLOCKED`. Batch 26 visual/reviewer acceptance gate is unchanged.

## 2026-12-11 — Phase 6.56 mobile empty-state race fix

- Main-only code commit [52fbe7b](https://github.com/snchat78-svg/AI-COMP/commit/52fbe7b0aa1795a82c3d262945e34320ccdc1e5f): fixed the question-bank empty/loading state so the screen does not say “no questions” while the pending-question API is still loading and the verified list is empty.
- Regression-test commit [64d8720](https://github.com/snchat78-svg/AI-COMP/commit/64d872073355d9154194ab7248d610b417f43ad9): delayed pending API response test verifies spinner/no false empty state, then checks the explicit error state after a 503.
- Exact code/test head: `64d872073355d9154194ab7248d610b417f43ad9`. Backend run [48759674926](https://github.com/snchat78-svg/AI-COMP/actions/runs/48759674926) and Flutter run [48759675131](https://github.com/snchat78-svg/AI-COMP/actions/runs/48759675131) were still IN_PROGRESS at checkpoint time; recheck exact-head CI before marking the slice validated.
- Scope is UI loading/error behavior only. No question bank data, verification status, PYQ, quiz, live DB, schema or phase transition changed. Phase 6.56 remains IN_PROGRESS; Batch 26 visual/reviewer gate is still the next content acceptance gate.

## 2026-12-11 — Restart checkpoint refresh (main-only)

- Repository/default branch: `snchat78-svg/AI-COMP` / `main`. Main HEAD at the start of this checkpoint refresh: `27493e4ea958f15bb1d4a0c3f60cd7264dcd77a8`.
- Commit comparison confirms that all commits after the last code/test commit `16a2e74573039ef749d5bbc042dc6df3ffd40211` through that HEAD changed documentation only. No application source, backend source, tests, question assets, migrations or API contracts changed in that interval.
- Current main-head backend workflow [48754684164](https://github.com/snchat78-svg/AI-COMP/actions/runs/48754684164) completed successfully; the pytest job and API container image build both passed. The earlier mobile workflow [48753321128](https://github.com/snchat78-svg/AI-COMP/actions/runs/48753321128) passed analysis, all mobile tests, release-mode CI APK build, artifact verification and upload on `28528ac54e6cefe2a3ec9d205a3fdbf0b9a96a31`. All later commits through the checkpoint HEAD are docs-only, so the mobile source/test tree is unchanged. Firebase distributable-signing gate was skipped; the artifact is not claimed to be production-signed.
- Batch 26 remains open: 40 `RAC-DRESS-001–040` candidates are still `NEEDS_REVIEW`. The official RBSE Class X textbook searchable text is accessible, but visual page-image attempts for the evidence pages still fail. No independent reviewer sign-off exists. Do not insert Batch 27 or promote any draft.
- Offline bundle remains 1,315 Hindi draft candidates, all `NEEDS_REVIEW`; no live DB import/count, VERIFIED promotion, quiz eligibility or PYQ import is claimed.
- Phase state is unchanged: 6.56 `IN_PROGRESS`; 6.57 `PLANNED`; 6.58 and Phase 2.2 `BLOCKED`. CET 2026 official syllabus bytes/hash and exam mapping remain unverified.
- **Next restart action:** complete Batch 26's per-item visual/source/completeness review with readable official page images and an independent reviewer record. Until then, continue only non-gated Phase 6.56 engineering; do not start Batch 27, Phase 6.57 or Indian-GK content.

## 2026-12-11 — Latest main-head CI recheck and restart gate

- Re-read the repository default branch; current main HEAD at this checkpoint is `28528ac54e6cefe2a3ec9d205a3fdbf0b9a96a31` (documentation-only follow-up to the all-assets loader work).
- Exact-head backend workflow [48753321067](https://github.com/snchat78-svg/AI-COMP/actions/runs/48753321067) and Flutter mobile workflow [48753321128](https://github.com/snchat78-svg/AI-COMP/actions/runs/48753321128) both completed successfully on this SHA. This confirms CI status only; it does not approve any question or source.
- Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 and Phase 2.2 BLOCKED. All 1,315 offline study-note drafts remain NEEDS_REVIEW; no live DB import, VERIFIED promotion, quiz eligibility or Previous Exam import is claimed.
- **Next executable gate:** obtain readable official RBSE textbook printed pages 59–63 and complete Batch 26's independent visual/source/completeness review. The earlier searchable-text pass is not visual QA. Do not start Batch 27 or advance Phase 6.57 before reviewer sign-off. The CET 2026 official syllabus bytes/hash are also still unverified; no exam profile/mapping may be enabled from the mirror checklist.

**All-assets offline study-note loader — validated 2026-12-11:** Code/test head [16a2e74](https://github.com/snchat78-svg/AI-COMP/commit/16a2e74573039ef749d5bbc042dc6df3ffd40211) reads all three draft assets (1,315 rows) with source/status validations and a separate study-note screen regression. Backend [48752207109](https://github.com/snchat78-svg/AI-COMP/actions/runs/48752207109): 727 passed/14 warnings + API image; Flutter [48752207023](https://github.com/snchat78-svg/AI-COMP/actions/runs/48752207023): analysis, mobile tests, release CI APK build/verify/upload passed. Artifact [16503727313](https://github.com/snchat78-svg/AI-COMP/actions/runs/48752207023/artifacts/16503727313), ZIP SHA-256 `e81dc5241e86c237ba8c8422e67049ee759b867429d99e0f25f2f26474cf5ffd`. Firebase signing skipped; not production-signed. No question status, quiz or PYQ pool changed. Phase 6.56 remains IN_PROGRESS.
**All-assets offline study-note loader — code commit 16a2e74 (2026-12-11):** The loader now reads all three local JSON assets and validates 1,315 unique Hindi HTTPS/evidence-backed drafts, all NEEDS_REVIEW; a mobile widget regression checks the Batch 26 traditional-dress topic. Exact-head backend run [48752207109](https://github.com/snchat78-svg/AI-COMP/actions/runs/48752207109) passed pytest + API image; Flutter [48752207023](https://github.com/snchat78-svg/AI-COMP/actions/runs/48752207023) passed analysis/mobile tests, with release CI APK build/verification/upload pending at checkpoint. Firebase signing skipped. No question status, quiz or PYQ pool changed. Phase 6.56 remains IN_PROGRESS.
**Offline question-bank draft-depth audit — 2026-12-11:** Three assets contain 1,315 unique Hindi HTTPS/evidence-backed draft records, all `NEEDS_REVIEW`; five Rajasthan subject counts are 555/164/201/270/125. Direct-primary distribution across 137 concepts: 2 zero, 28 with 1–4, 77 with 5–9, 22 with 10–19, 8 with 20+. Chambal has no direct row and only one related-concept reference; Saints & Sects has none. Any-reference count is 136/137; direct-content count is 135/137. All still need independent review; no live DB count. See [draft-depth audit](study-notes/QUESTION_BANK_DRAFT_DEPTH_AUDIT_2026-12-11.md). Loader follow-up [f8b5692](https://github.com/snchat78-svg/AI-COMP/commit/f8b5692416a8c25882530a8b0cba9efcc5e73a82) makes all three assets visible as local study notes; exact-head CI pending.

**CET 2026 syllabus completeness/date recheck — 2026-12-11:** Expanded the provisional 14-area mirror text checklist to include all listed detailed points (including Rajasthan Public Examination Act 2022, E-Services/AI, Hindi office documents, English letter forms). Mirror page screenshots failed; the mirror says `Signature Not Verified`, so no visual review/authentication is claimed. RSSB notice index lists a 26 Nov CET Graduation press note linked to official URL `https://rssb.rajasthan.gov.in/storage/news_item/1795668300.pdf`; mirrored copy states 16–18 Jan 2027 and 38 districts, while official-host bytes remain inaccessible. No profile, hash, mapping or Q&A created. Full preflight report: [CET 2026 syllabus source preflight](study-notes/RSSB_CET_2026_GRADUATION_SYLLABUS_SOURCE_PREFLIGHT_2026-12-11.md).

**Parallel CET Graduation 2026 syllabus preflight — 2026-12-11:** RSSB's official `/examscheme` page is accessible but its exam list remains “Loading...”; the candidate official RSSB PDF cannot be opened from this runtime. Pages 15–23 of a third-party mirror were inspected only for a provisional 14-area checklist; it visibly carries “Signature Not Verified”. No profile, source row, SHA-256 or concept mapping was created. Full report: [CET 2026 syllabus source preflight](study-notes/RSSB_CET_2026_GRADUATION_SYLLABUS_SOURCE_PREFLIGHT_2026-12-11.md). Phase 6.56 IN_PROGRESS; 6.57 PLANNED; Phase 2.2/6.58 BLOCKED.

**Latest parallel source audit — 2026-12-11:** [RSSB CET 2024 source retrieval audit](study-notes/RAJASTHAN_CET_2024_SOURCE_RETRIEVAL_AUDIT_2026-12-11.md). The four RSSB-hosted CET Graduation 2024 paper PDFs (A11/A15/A17/B23) open; first-page screenshots confirm the booklet code, 150 questions, 300 marks and 3 hours. A15/A17 final-key text is searchable but noisy; A11/B23 keys remain inaccessible. No source bytes/hash, key pairing, PYQ import or exam mapping. A11 Q11 ↔ RAC-DRESS-038 is only a review lead. Phase 2.2/6.58 remain BLOCKED; Phase 6.56 remains IN_PROGRESS.

**Batch 26 locator-integrity follow-up — 2026-12-11:** Audited the full 1,315-record offline bundle and confirmed all 40 `RAC-DRESS-001–040` rows are sequential, single-concept, Hindi, HTTPS RBSE-sourced and `NEEDS_REVIEW`; printed pp.59–63 map to PDF pages 69–73 and no normalized stem collision involving these IDs was found. Added a per-ID Flutter locator regression and an item-by-item reviewer worksheet to the Batch 26 source QA report. This does not constitute visual or independent human approval; exact-head CI for the new test is pending. No candidate data or phase status changed.

**Batch 26 source-text review — 2026-12-11:** Cross-checked all 40 `RAC-DRESS-001–040` Q→A candidates against the searchable official RBSE Class X Chapter 4 text; no clear text/source contradiction was identified in this AI-assisted pass. The candidate locator range is printed pp.59–63 (no current row relies on p.64). See [Batch 26 source-text QA](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-11-26-SOURCE-TEXT-QA.md). This is not page-image inspection or independent reviewer approval. The six screenshot requests and a direct PDF download attempt remained inaccessible; therefore all 40 remain `NEEDS_REVIEW` and the visual-review gate remains open. Next: obtain page images and independent sign-off before Batch 27 insertion; no phase advance.

**Page-image gate recheck — 2026-12-11:** The official RBSE PDF text is searchable, but direct PDF download and page-image rendering for the Batch 26 printed pp.59–64 were attempted again and were inaccessible in this runtime. Therefore all `RAC-DRESS-001–040` remain `NEEDS_REVIEW`; text extraction is not visual QA and is not independent reviewer approval. A preparation-only source map for the sole remaining empty concept “संत एवं संप्रदाय” is now recorded at [Batch 27 source preflight](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-11-27-SOURCE-PREFLIGHT.md). It adds no questions and does not advance Phase 6.56. **Next exact gate:** finish Batch 26 visual review first; only then draft candidates for the existing Saints & Sects concept. Do not start Phase 6.57 or Indian GK.

**Latest main continuation — 2026-12-11 Batch 26 (Phase 6.56):** Added 40 Hindi source-located candidates `RAC-DRESS-001–040` to the existing Rajasthan Art & Culture concept “पारंपरिक वेशभूषा एवं आभूषण”; no taxonomy change. Offline inventory **1,315 unique drafts**; subject totals History 555 / Geography 164 / Polity & Administration 201 / Art & Culture 270 / Economy 125; **136/137** Rajasthan concepts populated; **1 Rajasthan concept remains empty** (“संत एवं संप्रदाय”); **1,316** CSV concept references. All remain NEEDS_REVIEW. [Batch 26 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-11-26.md) · [Topic notes](study-notes/rajasthan-art-culture/traditional-dress-and-ornaments.md). Main-only; no branch/PR. Corrected CI is green: backend [48738371045](https://github.com/snchat78-svg/AI-COMP/actions/runs/48738371045) on final backend/test HEAD passed 727 tests / 14 warnings and API image; Flutter [48738113031](https://github.com/snchat78-svg/AI-COMP/actions/runs/48738113031) on the unchanged mobile tree passed analysis and 51 tests, built/verified/uploaded release-mode APK artifact [16498390921](https://github.com/snchat78-svg/AI-COMP/actions/runs/48738113031/artifacts/16498390921), ZIP SHA-256 `8a233607ba21d6f225189ae85bd1c5fbbbde7f586dfe9db3b35e54182bdb70e6`. Production signing certificate was not independently inspected. Phase 6.56 IN_PROGRESS; 6.57 PLANNED (do not start before acceptance gates); 6.58 BLOCKED; Phase 2.2 BLOCKED at official-source reachability. Next: independently review the 40 candidates and then close the remaining Rajasthan “Saints & Sects” gap.

**Previous main continuation — Batch 25 (2026-12-11):** 46 Hindi drafts were added across dialects, tribe-list classification and public finance. See [Batch 25 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-11-25.md).

# AI-COMP Phase Registry — Single Source of Truth
**Registry policy:** this is the canonical index for phase identity, status, evidence and next actions. Update it when phases start, change status, merge or validate. Other roadmaps explain details but must not redefine status independently.

**Historical main continuation — 2026-12-10 Batch 22 (superseded by the Batch 26 summary above):** Added 20 source-attributed Hindi Q&A drafts to two existing concepts in parallel: Police Administration (10; Rajasthan Police Act, 2007) and Stepwells / Chand Baori (10; Rajasthan Tourism). No taxonomy changes. Offline total **1,165**; subject totals History 555 / Geography 164 / Polity 171 / Art & Culture 168 / Economy 107; **126/137** concepts candidate-bearing; **11** empty; CSV references **1,166**. All 20 remain NEEDS_REVIEW, not PYQs or live DB records. See [Batch 22 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-10-22.md). Batch 21 exact-head CI on `370d31d03050bc9e883916d40ea78d5d31931d2c` passed: backend [48546556443](https://github.com/snchat78-svg/AI-COMP/actions/runs/48546556443) passed **722 tests / 14 warnings** and API image; Flutter [48546556480](https://github.com/snchat78-svg/AI-COMP/actions/runs/48546556480) passed analysis, **50 mobile tests**, release test-APK build, verification and upload (artifact [16406510457](https://github.com/snchat78-svg/AI-COMP/actions/runs/48546556480/artifacts/16406510457)). Firebase signing gate was skipped; this is not production-signed. Batch 22 CI pending. Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED.

**Historical main-line content/UI increment — Batch 18 (2026-12-09):** the mobile Previous Exam empty state now displays direct links to four RSSB CET Graduation Level 2024 official paper PDFs and final answer keys (A15, A11, A17, B23); the app labels them as whole papers, not topic-filtered verified questions. UI implementation commits begin at `fc03469284319f138619af7ea7ddd47862994110`; the test, asset, coverage and documentation increments are on `main`. Batch 18 adds 25 source-attributed Hindi drafts to five previously empty existing Rajasthan Geography concepts. Offline total **1,091**; History 555, Geography 159, Polity 140, Art & Culture 135, Economy 102; 116/137 concepts populated, 21 empty, 1,092 CSV references. All 25 additions remain `NEEDS_REVIEW`; exact normalized-stem collisions against the prior 1,066 and within-batch: zero. No live DB write, exam mapping, answer-key verification or PYQ promotion. Exact tested source head `4baa0d2166a1d7c00e66501cf9aa86b11ddd17be`: backend [run 48324804350](https://github.com/snchat78-svg/AI-COMP/actions/runs/48324804350) passed **719 tests, 14 warnings**, API container image build passed. Flutter [run 48324804672](https://github.com/snchat78-svg/AI-COMP/actions/runs/48324804672) passed analysis and **all 50 mobile tests**, including the official-paper fallback widget; release APK build is still running and artifact verify/upload have not completed as of this handoff.
**Previous Exam data diagnosis:** client navigation and topic-scoped API call are already present. API filters to official papers + matched official final keys + resolved-answer consistency + four options. Source discovery has historically persisted zero paper candidates. RSSB official paper/key URLs are now visible as external source links in the empty state; PDF retrieval from this runtime failed. No bytes, SHA-256, parsed in-app questions or topic mapping are claimed. See [RSSB CET 2024 paper register](study-notes/RAJASTHAN_CET_2024_OFFICIAL_PREVIOUS_PAPERS.md).
**Current Phase 6.56 continuation:** Batch 18 audit: [RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-09-18.md](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-09-18.md); source preflight: [RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-09-18-SOURCE-PREFLIGHT.md](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-09-18-SOURCE-PREFLIGHT.md). All 25 drafts remain NEEDS_REVIEW. RBSE/Economic Review screenshot QA, independent reviewer approval, official exam syllabus byte/hash and mappings, production migration/reviewer credentials and authenticated device E2E remain open.
**Phase state:** 6.56 IN_PROGRESS; 6.57 PLANNED (do not start before 6.56 acceptance); 6.58 BLOCKED; Phase 2.2 BLOCKED.
**Repository:** `snchat78-svg/AI-COMP`
**Persistent content coverage ledger:** [QUESTION_BANK_CONTENT_COVERAGE.md](QUESTION_BANK_CONTENT_COVERAGE.md) + [QUESTION_BANK_CONTENT_COVERAGE.csv](QUESTION_BANK_CONTENT_COVERAGE.csv)  
**Restart checkpoint:** [PROJECT_CONTINUITY_CHECKPOINT.md](PROJECT_CONTINUITY_CHECKPOINT.md)  

**Cross-chat start gate:** Read this registry before every phase and follow [PHASE_CONTINUITY_STANDARD.md](PHASE_CONTINUITY_STANDARD.md). Verify `main` head and latest exact-SHA CI before changing code; do not repeat phases already completed here.
**Continuity setup evidence (updated 2026-10-24):**
- The reusable phase policy is in `docs/PHASE_CONTINUITY_STANDARD.md`; read it before every next phase.
- PR #43 is **merged** as `a3eeb95ef9557e56c0bad3005a8850d4b1013ba6`. Tested code head `6841d953be73608e1f0fd59bddfa2f674b639141` passed backend workflow `39899673677` (512 passed, 14 existing warnings; API container build passed) and Flutter/APK workflow `39899673666` (analyze, client/widget tests, release APK build, artifact verification/upload). APK artifact `12478965187` has ZIP SHA-256 `8e838dcde7a4e87f226b3114abf10b198a05868cf5dda7581cac424ee5675434`.
- Phase 6.56 remains **IN_PROGRESS**. PR #44 merge `44a1da0ef6c5afd79e81e7367ea57fac15dbfc7c` passed backend run [39904691212](https://github.com/snchat78-svg/AI-COMP/actions/runs/39904691212): 517 passed, 14 warnings + API container. PR #45 merge `9694e01c11528157b8a1107fcf78c4c3a1e01ef9` passed run [39906458179](https://github.com/snchat78-svg/AI-COMP/actions/runs/39906458179): 527 passed, 14 warnings + API container. PR #46 merge `ea59fc9e4712b3b646c707e2abf6f30f3690975c`; tested head `c0e293d58c70a3621f5bf6d51741384838c24549` passed run [39907825229](https://github.com/snchat78-svg/AI-COMP/actions/runs/39907825229): 538 passed, 14 warnings; API container build passed. Migrations 0024-0026 add protected author/reviewer workflows, structured topic/subtopic inventory and immutable server-fetched PDF evidence. No official exam profile is seeded; candidate RSSB PDF bytes, version/content and digest remain unverified because this runtime could not retrieve it. Remaining gates: apply migrations through controlled workflow, fetch the actual official PDF from approved API-host networking, independently verify notification/version/full contents, inventory every syllabus topic/subtopic, reconcile/add missing concepts, independently review all concept mappings, and prove real mobile E2E. Do not start Phase 6.57 yet.
- PR #53 merged at `66b93d0e3a8f622a19b495aec758ff0543092380` and reconciled the cross-phase ledger.
- PR [#54](https://github.com/snchat78-svg/AI-COMP/pull/54) merged at `1b3d1e7534f6bf0802caf396020bca0762c1769f`. Tested head `23ae408ccb321b258bd88482b7ad65850984f666` passed [workflow 40073840875](https://github.com/snchat78-svg/AI-COMP/actions/runs/40073840875): **548 passed, 14 warnings; API container build passed**. The manually confirmed `register-and-fetch-official-syllabus` workflow uses the existing protected Render fetch endpoint, defaults to DO_NOT_RUN, restricts official HTTPS hosts, rejects API redirects and never marks a candidate VERIFIED. Its successful CI proves the safeguard code only. A live run still requires migrations 0024–0026 and an `official-source-review` GitHub environment whose author/reviewer secrets match the Render service plus distinct server-side actor IDs. The latest live research run [#16](https://github.com/snchat78-svg/AI-COMP/actions/runs/40167821936) on 2026-10-25 still failed closed: RSSB TCP timeout, legacy RSSB TLS negotiation failure, RPSC TCP timeout/network failure; 0 candidates persisted. Downstream [paper-processing run #11](https://github.com/snchat78-svg/AI-COMP/actions/runs/40173279948) reported 0 question candidates and [answer-key-verification run #9](https://github.com/snchat78-svg/AI-COMP/actions/runs/40176782796) reported 0 selected candidates / 0 matched pairs despite job success. These are empty-queue no-ops, not completion evidence.
- Phase 6.57 must not start before Phase 6.56 acceptance. Phase 6.55 live data/reviewer-secret work remains open; Phase 6.58 remains externally blocked.
- [PR #49](https://github.com/snchat78-svg/AI-COMP/pull/49), branch `phase-6-56-source-fetch-tests-clean`, adds six isolated security regressions without duplicating PR #46's merged implementation. It was squash-merged as `a5b4aafed39dee8831b3b2eef2a17832157d77f9`. Final tested head `0bb1e06c50c9525c1520fe501b0afc1407a04f71` passed 544 tests/14 warnings and API container build in [run 40061803084](https://github.com/snchat78-svg/AI-COMP/actions/runs/40061803084). PR #48 was closed as superseded due to stale branch history. Phase 6.56 remains IN_PROGRESS because live source/migration/inventory/mobile E2E gates are open.
- Latest scheduled source research [run 39908982194](https://github.com/snchat78-svg/AI-COMP/actions/runs/39908982194) failed: current RSSB TCP timeouts, legacy RSSB TLS failure, RPSC network/TCP failures, zero candidates persisted. Do not weaken TLS or treat secondary transcription as official evidence.

## Status rules

- **PLANNED** — scoped, but implementation has not started.
- **IN_PROGRESS** — implementation/validation is being worked on; do not repeat the phase from scratch.
- **IMPLEMENTED_CI_PENDING** — code is in a PR; required CI is not all green yet.
- **MERGED_CODE_DATA_PENDING** — code was merged and relevant CI passed, but live data, secrets, migrations, or deployment acceptance are outstanding.
- **COMPLETED** — acceptance criteria are met, changes are merged, required tests are green, and any phase-specific data/deployment checks are complete.
- **BLOCKED** — a documented external dependency prevents completion.

Never mark a phase **COMPLETED** based only on file creation, a green local check, or a merged PR. Record what is and is not proven. Reuse existing components and extend a phase instead of creating a new duplicate implementation.

## Phase ledger

| Phase ID | Short name | Status | Evidence / work location | Remaining gate / next action |
|---|---|---|---|---|


**User-directed content priority (2026-11-10):** create Subject → Topic → Subtopic One-Liner Q&A study notes before expanding generated MCQs, topic tests, learner mastery or revision. Cover the full examinable-point set rather than a fixed question count. Keep citations/evidence locators and independent review status on each fact. Generic notes remain separate from exam-specific syllabus approval. PR #112 is merged at `949ee0baf4ba7cadf0abe75b1319348617d04d22`. PR [#113](https://github.com/snchat78-svg/AI-COMP/pull/113) is MERGED into `main` at the latest observed merge commit `0ce169c79309932eefc80b101d29d94e9fd24bdb`. The current canonical Kalibangan file contains 287 primary AI-authored Hindi Q&A drafts (KAL-001–KAL-287), 3 separately labelled corroborative points and 2 ASI-hosted photographs. The static file-integrity audit is recorded in the 2026-11-12 registry addendum below; it does not replace live semantic deduplication or independent review. All content remains DRAFTING / NEEDS_REVIEW / NOT COMPLETE. See `docs/study-notes/README.md` for sequence and acceptance rules.

| 1 | Source/exam registry foundation | MERGED | `docs/PHASE_1.md`, `docs/PHASE_1_COMPLETION.md`, `src/ai_comp/database/postgres_registry.py`, `src/ai_comp/research/seed_registry.py` | Reuse the existing conducting-body, exam, category and source registry. Validate live source completeness; do not recreate the registry. |
| 2 | Paper research engine (umbrella) | IN_PROGRESS — operational acceptance pending | `docs/PHASE_2.md`; phases 2.2–2.5.3 below | Follow the dependency chain. The earliest outstanding gate is official-source connectivity/discovery at Phase 2.2; do not restart already-merged code. |
| 2.2 | Durable official-source discovery | BLOCKED — no approved competitive-exam paper bytes/reuse rights and persisted candidates | Existing source registry, robots-aware discovery, bounded fetch and protected review workflow; PRs #87–#102 merged. | Main `bf7586f907861796f796744bc5a3ef5a365773a9`; Render deploy `dep-dbi3tj2vcj2c73c4r3fg` live. Render source-health run #63 attempt 2 confirms RBSE robots 200 `text/plain`, fixed index allowed, HTML index HTTP 200, first 20 same-host PDF links in summary each robots-allowed; summary prints first 20 only, report cap is 200. No PDF bytes/candidates. PR #102 added per-PDF robots evaluation; 597 tests + container build passed. Reuse rights for PDF republishing remain unverified, so no PDF fetch/store/display. RSSB current and RPSC remain network-blocked; legacy RSSB validated TLS fails. Official research run #39 persists 0 candidates. Keep RBSE distinct from RSSB/RPSC; do not promote metadata links as verified papers. | Latest exact-main GitHub Actions evidence (2026-12-01; SHA `f66e7a5441b0696eb976ca5eb209e0ba5f140f16`): [official-source-research #46702153637](https://github.com/snchat78-svg/AI-COMP/actions/runs/46702153637) failed closed; RSSB, legacy RSSB and RPSC DNS resolved but IPv4 TCP timed out, RPSC IPv6 TCP failed, TLS was not reached, and 0 paper candidates persisted. Fixed controls were mixed: `example.com` and `recruitment.rajasthan.gov.in` passed IPv4 TCP/TLS; Land Revenue, Jan Soochna and Board paper controls timed out; `www.rsmssb` DNS failed. [Processing #46723794075](https://github.com/snchat78-svg/AI-COMP/actions/runs/46723794075) and [answer-key verification #46746435793](https://github.com/snchat78-svg/AI-COMP/actions/runs/46746435793) succeeded as empty-queue no-ops (0 question candidates; 0 selected candidates / 0 matched pairs). See [the 2026-12-02 source reachability audit](PHASE_2_2_SOURCE_REACHABILITY_AUDIT_2026-12-02.md).
| 2.3 | Durable paper processing and extraction | MERGED_CODE_DATA_PENDING | Merged PR #16; `docs/PHASE_2_3_DURABLE_PAPER_PROCESSING.md`; existing downloader, SHA-256, private storage and Hindi/English extraction path | Do not rebuild the downloader/hash store. Scheduled processing [run #10](https://github.com/snchat78-svg/AI-COMP/actions/runs/40073489696) completed with exit success but `processed=0`, `question_candidates=0`, `failed=0`. This is an empty-queue run, not successful document ingestion. Resume only after Phase 2.2 persists real candidates; then verify fetched/extracted counters. |
| 2.4 | Official answer-key verification and history ingestion | MERGED_CODE_DATA_PENDING | Merged PR #17; `docs/PHASE_2_4_OFFICIAL_ANSWER_KEY_VERIFICATION.md`; migration `0018_phase2_4_official_answer_key_pairs.sql` | Reuse the existing conservative paper/key pairing and provenance gates. Scheduled verification [run #8](https://github.com/snchat78-svg/AI-COMP/actions/runs/40077069998) completed with exit success but `selected_candidates=0`, `pairs_matched=0`, `extracted_questions_seen=0`, `failed=0`. Treat as empty-queue skip, not verified history. Run only after real papers and answer keys are extracted. |
| 2.5 | Official-source health diagnostics and source-admission policy | MERGED | Merged PRs #25–#29; `docs/PHASE_2_5_SOURCE_HEALTH_AND_SECONDARY_SOURCE_POLICY.md`; `.github/workflows/render-official-source-health.yml` | Diagnostics report DNS/TCP/TLS separately and must remain diagnostic; a retrieved health report or green job alone does not prove papers were discovered. Keep secondary sources disabled until access and reuse rights are reviewed. |
| 2.5.1 | Official RSSB legacy-host fallback | BLOCKED — secure TLS handshake | Merged PR #31; `docs/PHASE_2_5_1_OFFICIAL_RSSB_LEGACY_FALLBACK.md`; source `RSSB_LEGACY_OFFICIAL` | The legacy host passes TCP but fails certificate-validated TLS with `UNSAFE_LEGACY_RENEGOTIATION_DISABLED`. Do not enable unsafe renegotiation, disable certificate validation or relabel the source as verified. |
| 2.5.2 | Registry-aware health polling | COMPLETED | Merged PR #32; phase 2.5.1 source-ID presence guard in the Render health workflow | Confirms the deployed report contains the expected current registry entry; it does not mean the host is reachable. Reuse this guard. |
| 2.5.3 | Honest operational connectivity gate | COMPLETED | Merged PR #33; `docs/PHASE_2_5_3_HEALTH_OPERATIONAL_GATE.md` | The gate correctly fails when no registered official host passes TCP plus certificate-validated TLS. Keep the gate; unblock the source path rather than weakening the check. |

| 6.39 | PostgreSQL learning feedback loop | MERGED (historical README record) | README phase history | No reimplementation; change only for a documented defect |
| 6.40 | Client-facing OpenAPI contracts | MERGED (historical README record) | README phase history | Extend existing contracts |
| 6.41 | Flutter adaptive-preparation foundation | MERGED (historical README record) | README phase history and `apps/mobile/` | Preserve login, timed session, resume and results flows |
| 6.42 | Android build and APK CI | MERGED (historical README record) | README phase history / Flutter Actions | Keep build artifact check green |
| 6.43 | Firebase email/password client authentication | MERGED | [PR #5](https://github.com/snchat78-svg/AI-COMP/pull/5), merge SHA `43a78dafbde7258df3737ae4e077608a178b4f29`; `apps/mobile/lib/main.dart`, `apps/mobile/lib/api/ai_comp_api_client.dart`, `apps/mobile/lib/screens/email_auth_screen.dart` | Firebase client initialization, email/password sign-in/create-account, reset email, sign-out and ID-token forwarding are merged. Do not recreate the auth foundation; Phase 6.44 separately adds verified-email gating/English copy and Phase 6.45 verifies ID tokens server-side. |
| 6.44 | Verified-email gate and English auth UI | MERGED | [PR #6](https://github.com/snchat78-svg/AI-COMP/pull/6), merge SHA `7e001edaad29326c18647247777864c73b0f8902`; `apps/mobile/lib/screens/email_verification_screen.dart`, `apps/mobile/lib/screens/email_auth_screen.dart` | Verification email, resend/check flow, password confirmation, reset email and English auth/dashboard copy are implemented. Preserve the distinction from Phase 6.43 client-auth foundation; real Firebase configuration/device acceptance remains separately gated. |
| 6.45 | Firebase API authentication/runtime | MERGED (historical README record) | README phase history | Secrets stay server-side |
| 6.46 | Free-tier hosting readiness | MERGED (historical README record) | `docs/PHASE_6_46_FREE_HOSTING_READINESS.md` | Actual deployment must be separately verified |
| 6.47 | Fresh APK defaults to the deployed HTTPS API | MERGED | [PR #10](https://github.com/snchat78-svg/AI-COMP/pull/10), merge SHA `a0a2fa12f379bc8d3fc6d78c174353376a0b41db`; `apps/mobile/lib/screens/preparation_home_screen.dart` | Default API base URL is the Render HTTPS endpoint and remains user-editable. This does not by itself prove a live sign-in or API round trip on a device. |
| 6.48 | Safe Firebase auth-verification diagnostics | MERGED | [PR #11](https://github.com/snchat78-svg/AI-COMP/pull/11), merge SHA `0c8dc06865526128dc1c34f0026d6d3efb55bd24`; `src/ai_comp/api/preparation_guidance_routes.py`, `tests/test_authentication_unavailable_logging.py` | Exception-class diagnostics help distinguish infrastructure failures while keeping responses fail-closed; never log tokens, exception messages, headers or learner IDs. |
| 6.49 | Explicit Firebase Admin credentials on Render | MERGED_CODE_DATA_PENDING | [PR #12](https://github.com/snchat78-svg/AI-COMP/pull/12), merge SHA `e1fe8407322ca34a15fa5e51f21928779e647a23`; `src/ai_comp/api/runtime.py`, `tests/test_firebase_api_runtime.py` | Supports loading the configured service-account Secret File via `GOOGLE_APPLICATION_CREDENTIALS` with safe fail-closed startup handling. Verify the live Render file path/project settings and protected API request on-device; do not assume code merge proves deployed auth works. |
| 6.50 | First-test fallback without adaptive history | MERGED | [PR #13](https://github.com/snchat78-svg/AI-COMP/pull/13), merge SHA `2a025d9c183b3ea9ec86c150b88c3094288fcd7c`; `apps/mobile/lib/screens/preparation_home_screen.dart`, `src/ai_comp/api/preparation_guidance_routes.py` | If adaptive practice is unavailable specifically because no adaptive signal exists, the learner can create a MIXED request and continue the existing session flow. Other API errors remain visible and fail normally. |
| 6.51 | Cap practice tests to the verified eligible pool | MERGED | [PR #14](https://github.com/snchat78-svg/AI-COMP/pull/14), merge SHA `b5e3406c20574ca11d374964f403dc874e1e2c26`; `src/ai_comp/api/postgres_preparation_context.py`, `tests/test_postgres_preparation_sessions.py` | Requests cap to the unique accepted/answer-verified non-duplicate pool; empty pools return explicit `409 NO_ELIGIBLE_PREPARATION_QUESTIONS`. Never duplicate or fabricate questions. This code milestone is merged, but the current live pool still depends on verified source-backed records. |
| 6.52 | Verified historical-question read model | MERGED | `docs/PHASE_6_52_VERIFIED_HISTORICAL_QUESTION_POOL.md`; main checkpoint listed in README | Reuse history gates, source-separated pool and readiness APIs |
| 6.53 | Topic catalogue, one-liners, separate past-paper view and subject practice generation | MERGED_CODE_DATA_PENDING | PR #36 merged; follow-up PR #39 merged as squash commit `916fac8f9876b46443573af772bb0e505032aad0`; migrations `0019_phase6_53_topic_one_liners.sql` and `0020_phase6_53_starter_topic_catalogue.sql`; Flutter screen `apps/mobile/lib/screens/question_bank_screen.dart` | Apply migrations through the controlled workflow; configure server secrets; populate/review source-backed one-liners and verify real previous-paper data. Starter catalogue is scaffolding, not official syllabus-completeness proof |
| 6.54 | Topic-wise previous-paper API filtering, counts and integrity | COMPLETED | [PR #40](https://github.com/snchat78-svg/AI-COMP/pull/40) squash-merged as `16f75e3c76e9c830235c39a4dc806710c116bed0`; `docs/PHASE_6_54_TOPIC_PREVIOUS_PAPER_API.md` | Backend pytest + API container passed (workflow run `39742750806`); Flutter analysis, mobile tests, release APK build, artifact verification and upload passed (run `39742750869`; artifact `12409383681`). Live historic-data readiness remains separately gated under Phase 6.58 |
| 6.55 | Source-backed One-Liner Q&A and independent review | MERGED_CODE_DATA_PENDING | [PR #41](https://github.com/snchat78-svg/AI-COMP/pull/41) squash-merged as `abfdfbfa8c8b732012c04a247e443032c93f6d01`; `docs/PHASE_6_55_ONE_LINER_SOURCE_REVIEW.md`; migrations `0021_phase6_55_one_liner_review_workflow.sql` and `0022_phase6_55_seed_one_liner_candidates.sql`; independent review API + audit tests | Backend pytest: 502 passed, 14 warnings; API container build passed (run `39755404955`). Flutter analyze, mobile tests, release APK build, artifact check and upload passed (run `39755200693`, artifact `12414704506`, SHA-256 `87d6bb73ea1794798bc6fde6c17f48fad08d8c0a40f1350e50977ee288161e14`; duplicate run `39755404990` also passed). Live migrations not applied; all 10 Q&A remain `NEEDS_REVIEW` until source/syllabus review; configure distinct author/reviewer secrets and reviewer ID before production use |
| 6.56 | Mobile Question Bank navigation, exam-profile selection and syllabus-to-concept mapping | IN_PROGRESS | PRs #42/#43/#44/#45/#49/#54 merged; `docs/PHASE_6_56_EXAM_SYLLABUS_MAPPING.md`; active content sequence in `docs/PHASE_6_53_TOPICWISE_QUESTION_BANK_ROADMAP.md` | Exact main HEAD `bf8a2b5dc450ed61a645a928ef52f8369974c3df`: backend run `48946528164` SUCCESS (733 passed, 14 warnings, API container built); Flutter run `48946528167` analysis + mobile tests SUCCESS, test APK packaging still IN_PROGRESS, verification/upload pending; Firebase production-signing gate SKIPPED. Remaining gates include official syllabus bytes/hash, complete independently reviewed syllabus inventory, applicability review for canonical concepts, controlled live migrations/secrets, authentic-data E2E, Batch 26 independent page-image review and Chapter 2 pp.145–149. Phase remains IN_PROGRESS; do not start 6.57. |
| 6.56 fetch runbook | Manually gated source candidate + deployed fetch workflow | MERGED_CODE_DATA_PENDING | [PR #54](https://github.com/snchat78-svg/AI-COMP/pull/54), merge SHA `1b3d1e7534f6bf0802caf396020bca0762c1769f`; `.github/workflows/register-and-fetch-official-syllabus.yml`. | Exact-head tests/container passed (run `40073840875`: 548 tests, 14 warnings); workflow was not found among current recent Actions runs as a live fetch. Before dispatch, apply migrations 0024–0026 through the controlled workflow and configure the `official-source-review` GitHub environment secrets, matching server-side tokens and distinct actor IDs. Use the manual workflow with `REGISTER_AND_FETCH`; inspect action output and server audit. A successful CI run is not a fetched PDF. Official source verification, complete syllabus inventory/mappings and mobile E2E remain outstanding. |
| 6.56 inventory | Structured syllabus unit/topic/subtopic inventory | MERGED_CODE_DATA_PENDING | [PR #45](https://github.com/snchat78-svg/AI-COMP/pull/45), merge SHA 9694e01c11528157b8a1107fcf78c4c3a1e01ef9; migration 0025 and author/reviewer endpoints. | Tested head 7b746257cbf06bc6c9d2a5f96a907ab637834adf passed 527 tests/14 warnings + API container (run 39906458179). Official source retrieval/content/hash, real inventory, live migration and E2E remain open. |
| 6.57 | Topic coverage, learner mastery and revision | PLANNED | `docs/PHASE_6_53_TOPICWISE_QUESTION_BANK_ROADMAP.md` | Reuse existing learner-session/results/analytics; browsing alone must not count as mastery |
| 6.58 | Real-data end-to-end proof | BLOCKED on external/live-data gates | Roadmap's official-source connectivity checkpoint and verification gates | Confirm approved official HTTPS/TLS access, apply migrations, configure secrets, ingest paper + matched key and run mobile end-to-end test |

| 7.1 | YouTube Study Notes architecture freeze | DRAFT — REVIEW/REBASE REQUIRED | [PR #19](https://github.com/snchat78-svg/AI-COMP/pull/19), branch `phase-7-1-youtube-study-notes-architecture`, head `19d76655405266338a4a5e077a2a09ab29ccfd1c`; old CI [38916367924](https://github.com/snchat78-svg/AI-COMP/actions/runs/38916367924) passed | Documentation-only architecture contract, not merged and not current-main validated. Its PR base is old main SHA `08f9ebf538422f9320c7e14a17cd791bbd84b8d7`. Before continuing this lane, review against current architecture and rebase/revalidate. PR #20 must not merge before this phase is reviewed and accepted. |
| 7.2 | YouTube Study Notes API contracts and safe URL validation | DRAFT — STACKED ON UNMERGED 7.1 | [PR #20](https://github.com/snchat78-svg/AI-COMP/pull/20), branch `phase-7-2-youtube-notes-api-contracts`, head `fa9171ddd9128916b7f5e0a589b010c7035f0802`; old CI [38916533266](https://github.com/snchat78-svg/AI-COMP/actions/runs/38916533266) passed | Typed contracts, network-free URL parsing and tests exist only on a draft branch; no provider fetch, transcript ingestion or DB writes are included. PR targets the unmerged PR #19 branch and was tested against an older base. Do not recreate these modules; rebase onto current main only after Phase 7.1 review/acceptance, then rerun full current CI and audit the diff. |
| 7.3 | YouTube transcript acquisition and normalization | PLANNED — depends on accepted 7.2 | Proposed only in draft [PR #19](https://github.com/snchat78-svg/AI-COMP/pull/19), delivery plan; no implementation PR in current main | Only start after 7.1 architecture acceptance and 7.2 contracts are merged/retested. Then implement permitted caption/transcript provider, timestamped segment model and unavailable/disabled/multilingual/long-input tests. |
| 7.4 | Deterministic bilingual notes builder | PLANNED — depends on 7.3 | Proposed only in draft PR #19 architecture plan; no implementation PR in current main | Reuse timestamp/provenance-bearing normalized segments; bounded chunking; deterministic Hindi/English/bilingual output and fixture-based quality tests. Do not invent unsupported content. |
| 7.5 | Study-notes persistence and API | PLANNED — depends on 7.4 | Proposed only in draft PR #19 architecture plan; no implementation PR in current main | Add a numbered PostgreSQL migration, explicit migration workflow, authenticated learner ownership checks, job/status/read API, idempotency and disposable-PostgreSQL integration tests. No migration at API startup. |
| 7.6 | Learner-provided visual evidence and OCR | PLANNED — depends on accepted notes contracts/persistence | Proposed only in draft PR #19 architecture plan; no implementation PR in current main | Reuse existing OCR dependencies after code search; constrain image types, byte limits and OCR failures. Only process user-provided/authorized evidence; do not bypass video platform access controls. |
| 7.7 | Flutter study-notes integration | PLANNED — depends on backend API acceptance | Proposed only in draft PR #19 architecture plan; no implementation PR in current main | Add URL form, language selection, progress/retry/error states, notes/timestamp rendering and auth-required tests; preserve the existing exam flows. |
| 7.8 | PDF export and end-to-end hardening | PLANNED — depends on 7.7 | Proposed only in draft PR #19 architecture plan; no implementation PR in current main | Bounded PDF export, long-input/security regression tests, Python/PostgreSQL CI, Flutter tests/build and deployment readiness. Do not claim deployment from CI alone. |
| 7.9 | Optional local/open model adapter | OPTIONAL PLANNED — only after 7.8 | Proposed only in draft PR #19 architecture plan; no implementation PR in current main | Proceed only if memory/CPU/free-hosting budget supports it. The deterministic no-key baseline must remain functional; never require a paid or credentialed API. |

## Anti-duplication checklist (required before every new phase)

1. Read this registry first and select the next **PLANNED** phase; if an item already exists, extend it instead of starting a duplicate.
2. Search existing source files, migrations, API paths, models and tests before adding new ones.
3. State the exact gap this phase closes, in/out of scope, and testable exit criteria in its PR.
4. Add/update tests alongside code. Do not invent fixtures that present unsupported facts as verified.
5. After implementation, record PR number, changed files, test/CI results, merge commit, data/deployment gates and next action here.
6. Update the roadmap and README link only after the registry row is consistent; never claim real content/data complete before verification.

## Append-only change log

| 2026-10-23 | 6.56 | Exact-head CI passed after correcting a stale migration test and updating no-seed policy/roadmap. | PR #43 head `6841d953be73608e1f0fd59bddfa2f674b639141`; backend run `39899673677` (512 passed, 14 warnings; API container build succeeded); Flutter/APK run `39899673666` passed; artifact `12478965187`, ZIP SHA-256 `8e838dcde7a4e87f226b3114abf10b198a05868cf5dda7581cac424ee5675434`. Next: merge this tested code slice, then continue the protected source + applicability author/reviewer workflow within Phase 6.56. |

| Date (UTC) | Phase | Event | Evidence |
|---|---|---|---|
| 2026-10-22 | 6.53 | PR #36 merged; follow-up PR #39 merged after backend and Flutter CI passed on its PR head. | Main merge commit `916fac8f9876b46443573af772bb0e505032aad0` |
| 2026-10-22 | 6.54 | Opened implementation PR with exam/year/shift/source-domain filters, exact filtered canonical-question counts, bounded pagination, mobile filter/count contracts and regression tests. | [PR #40](https://github.com/snchat78-svg/AI-COMP/pull/40), head `0a8931dbddf673e32a86662f1f3569f113955a1e` |
| 2026-10-22 | 6.54 | PR #40 squash-merged after current-head backend and Flutter/APK CI passed; added exact merge evidence and kept real-data caveats under Phase 6.58. | Merge SHA `16f75e3c76e9c830235c39a4dc806710c116bed0`; runs `39742750806`, `39742750869`; APK artifact `12409383681` |
| 2026-10-22 | 6.55 | PR #41 squash-merged after backend tests/container and Flutter analyze/client/APK CI passed. Added separate reviewer authorization, audited decisions, idempotent pending seed candidates and explicit live-data gates. | Merge SHA `abfdfbfa8c8b732012c04a247e443032c93f6d01`; [PR #41](https://github.com/snchat78-svg/AI-COMP/pull/41); backend run `39755404955` (502 passed); Flutter run `39755200693`; APK artifact `12414704506` (SHA-256 `87d6bb73ea1794798bc6fde6c17f48fad08d8c0a40f1350e50977ee288161e14`) |
| 2026-10-22 | 6.56 | Started mobile topic navigation/search work and persisted the full-topic content requirement, per-concept ledger and first-read continuity checkpoint. | Branch `feature/phase-6-56-topic-navigation-coverage`; contract `docs/PHASE_6_56_MOBILE_QUESTION_BANK_NAVIGATION.md`; ledger contains 340 concept rows/14 subjects, 10 pending seed candidates across 6 concepts (Git only; live DB not queried) |
| 2026-10-22 | 6.56 | Merged topic search, bounded topic loading, independent paged One-Liner/Previous-Year states, coverage ledger and continuity docs; phase remains open for exam-profile/syllabus mapping. | Merge SHA `d138d65d758efbde5c04126688566d499063da40`; PR #42; backend run `39758826307`; Flutter run `39758826247`; APK artifact `12416808828` (SHA-256 `10bf4f17bf3ada321c2ce3efab1a99d442f3cc311c34d9a031656f27fcaa1f55`) |
| 2026-10-22 | 6.56 | Opened PR #43 with review-gated exam-profile/syllabus mapping persistence, API filtering, mobile selector and regression tests; source/mapping deliberately remain pending. | [PR #43](https://github.com/snchat78-svg/AI-COMP/pull/43); code/test SHA `0d087f7a2b3ce082a889e6f7d96d0bb6ef6e4742`; backend run `39786195754` passed; Flutter run `39786195694` was in progress after analyze/client/widget tests passed. Official PDF content/hash and every concept mapping remain unverified. |
| 2026-10-22 | 6.56 | Strengthened PR #43 readiness gates: source cannot become VERIFIED without a reviewed full-syllabus inventory, and exam topics are hidden until every catalogue concept has reviewed IN_SCOPE/OUT_OF_SCOPE evidence. | [PR #43](https://github.com/snchat78-svg/AI-COMP/pull/43); code/test SHA `ddb05682058fb2344dd41c473e697ca6cb9f921d`; workflows `39787466831` and `39787466651` were still running at this doc update. Source and concept mapping remain pending. |
| 2026-10-23 | 6.56 | Corrected stale migration-test assumption, retained no-unverified-profile-seed policy, updated roadmap/checkpoint, and merged the tested implementation slice. | PR #43 merge SHA `a3eeb95ef9557e56c0bad3005a8850d4b1013ba6`; tested head `6841d953be73608e1f0fd59bddfa2f674b639141`; backend run `39899673677` passed 512 tests/14 warnings + container; Flutter run `39899673666` passed APK pipeline. Source/inventory/author-review/live-data gates remain open. |

| 2026-10-23 | 6.56 | Merged PR #44 after exact-head backend tests/container passed (517 passed, 14 warnings). | Merge SHA `44a1da0ef6c5afd79e81e7367ea57fac15dbfc7c`; tested head `4189742e9981f8f0d288e1260bd79b0a3b4d4918`; run `39904691212`. Official source remains unverified. |

| 2026-10-23 | 6.56 | Merged PR #45 after latest-head CI passed (527 passed, 14 warnings, API container build passed). | Merge SHA 9694e01c11528157b8a1107fcf78c4c3a1e01ef9; tested head 7b746257cbf06bc6c9d2a5f96a907ab637834adf; run 39906458179. Official RSSB PDF retrieval/content/hash remain unverified. |

| 2026-10-23 | 6.56 | Resumed Phase 6.56 source verification after PR #44 and PR #45 merged; official source retrieval remains blocked in this research runtime. | Candidate URL https://rssb.rajasthan.gov.in/storage/advertisement_item/1782966142.pdf is not retrievable here; secondary transcription is research lead only. Next: protected server-side retrieval with TLS validation, allowlisted host, bounded PDF validation and server-computed SHA-256; do not start Phase 6.57. |

| 2026-10-23 | 6.56 | Merged PR #46 after exact-head backend tests and API container build passed (538 passed, 14 warnings). | Merge SHA `ea59fc9e4712b3b646c707e2abf6f30f3690975c`; tested PR head `c0e293d58c70a3621f5bf6d51741384838c24549`; workflow [39907825229](https://github.com/snchat78-svg/AI-COMP/actions/runs/39907825229). The candidate RSSB PDF has not been retrieved; source verification remains open. |

| 2026-10-24 | 6.56 | Merged PR #49 with six isolated official-source fetch security regressions and refreshed continuity documentation. | Merge SHA `a5b4aafed39dee8831b3b2eef2a17832157d77f9`; tested head `0bb1e06c50c9525c1520fe501b0afc1407a04f71`; workflow `40061803084`: 544 passed, 14 warnings, API container build passed. PR #48 superseded/closed to avoid replaying already-merged changes. Live source/inventory/migration/mobile E2E gates remain open. |
| 2026-10-24 | 2.2 | Merged permanent-TLS fail-fast hardening without changing certificate validation or retry behavior for transient network failures. Phase remains blocked on official-source reachability. | [PR #52](https://github.com/snchat78-svg/AI-COMP/pull/52), merge SHA `5baf6601c7addbecdf849fbcbaa16e966f6b386f`; tested head `36c3db3d91d9bb69d8ccfdb7f9d1e5c3df3f1861`; [workflow 40066852069](https://github.com/snchat78-svg/AI-COMP/actions/runs/40066852069): 545 passed, 14 warnings, API container build passed. Post-merge research run [#14](https://github.com/snchat78-svg/AI-COMP/actions/runs/40066959494) failed closed across all three sources and persisted 0 candidates; network/TLS gate remains unresolved. |

| 2026-10-24 | 6.56 | Merged PR #54 for a manually confirmed workflow that registers a pending syllabus candidate and calls the already-merged protected source-fetch endpoint; no duplicate fetcher was added. | Merge SHA `1b3d1e7534f6bf0802caf396020bca0762c1769f`; tested head `23ae408ccb321b258bd88482b7ad65850984f666`; [workflow 40073840875](https://github.com/snchat78-svg/AI-COMP/actions/runs/40073840875): 548 passed, 14 warnings + API container. Live migration/secrets/source review and E2E remain open. |
| 2026-10-24 | Phase registry continuity | Merged PR #55 to record official-source run #15, empty-queue processing run #10 and answer-key verification run #8; add missing merged Phase 6.43 and 6.47–6.51 rows; correct Phase 6.44 scope. | Merge SHA `8fca0805d64df3eebc5dc8f2a1ac6db0222f4619`; tested head `ce3eb285fb5c3fa4bd4280d713e8a9345e845c19`; [workflow 40077507849](https://github.com/snchat78-svg/AI-COMP/actions/runs/40077507849): 548 passed, 14 warnings, API container build passed. Phase 2.2 remains blocked (0 candidates); Phase 6.56 remains IN_PROGRESS; Phase 6.57 is PLANNED. |
| 2026-10-25 | 6.56 / shared source gate | Rechecked live official-source research and downstream queue consumers on current main. The source workflow failed closed; paper processing and answer-key verification returned successful but empty-queue runs. No phase completed and no phase advanced. | Research run [40167821936](https://github.com/snchat78-svg/AI-COMP/actions/runs/40167821936): all 3 sources blocked/failed, 0 candidates; processing [40173279948](https://github.com/snchat78-svg/AI-COMP/actions/runs/40173279948): 0 question candidates; verification [40176782796](https://github.com/snchat78-svg/AI-COMP/actions/runs/40176782796): 0 selected candidates, 0 matched pairs. Next: satisfy controlled migration/environment gates and execute the existing manual official-PDF fetch; do not duplicate implementation or start 6.57. |

## Migration workflow evidence — 25 October 2026

The operator supplied the logs for successful migration workflow run #3. Its checkout was commit `22d0fcb3a5972b241550b5d64de37207dcc651a2`; inspection of that exact commit shows the migration directory contained only `0001` through `0018`. The log `Applied migration versions: 0018` therefore proves that this historical run applied migration 0018 only; it cannot prove migrations 0019–0026, which were added afterward. Current `main` contains migration files `0001` through `0026`.

**Current live migration status remains NOT_CONFIRMED for 0019–0026, including 0024–0026.** Do not infer live state from the historical green run. The next gate is to verify that repository secret `AI_COMP_DATABASE_URL` points to the intended Supabase `ai-comp-db` database and review the impact of migration 0021 before running the existing controlled workflow on current `main`. Migration 0021 deliberately demotes any legacy `VERIFIED` one-liner lacking independent reviewer identity to `NEEDS_REVIEW`; the number of affected live rows has not been queried. Do not rerun or alter an old workflow run as evidence. Once the current-main migration run is explicitly approved and succeeds, record the exact run/commit and applied versions before progressing to the Phase 6.56 source-fetch gate.

## Controlled database migration result — 25 October 2026

- Current-main controlled migration workflow [run #4](https://github.com/snchat78-svg/AI-COMP/actions/runs/40190212101) completed successfully on commit `dd676617d5c4ac0feb123a309b6ba4984aec531d`.
- Operator-provided job log: `Applied migration versions: 0019, 0020, 0021, 0022, 0023, 0024, 0025, 0026`. This clears the migration-application gate for the migrations included in this run.
- Migration `0021` includes a conservative demotion of any previous `VERIFIED` one-liners lacking independent reviewer identity to `NEEDS_REVIEW`. It has now run; the number of affected rows was not reported and remains unqueried. Do not describe all content as reviewed/verified.
- PR #57 doc-update CI for latest branch head `757ad0c56cf51cc5b30d5f580671028a3bd737cc` passed in [run #583](https://github.com/snchat78-svg/AI-COMP/actions/runs/40190025937); this is separate from the live migration run.
- Next Phase 6.56 gate: ensure the `official-source-review` GitHub Actions environment has matching-but-distinct `AI_COMP_SYLLABUS_ADMIN_TOKEN` / `AI_COMP_SYLLABUS_REVIEW_TOKEN` secrets and the deployed API has distinct server-side `AI_COMP_SYLLABUS_AUTHOR_ID` / `AI_COMP_SYLLABUS_REVIEWER_ID`. Never expose values. Then run only the existing `register-and-fetch-official-syllabus` workflow with `REGISTER_AND_FETCH` after verifying prerequisites. The fetch only creates pending evidence; a human must inspect the exact fetched PDF and full syllabus before source verification. Phase 6.56 remains IN_PROGRESS; Phase 6.57 remains PLANNED.

## Live official-syllabus fetch incident — 26 October 2026

- Render is now live with distinct server-side syllabus author/reviewer tokens and distinct actor IDs. Token values are never recorded in this registry.
- Workflow run reached the API: Render request logs confirm `POST /api/v1/admin/exam-syllabi` returned `201 Created` for `rssb-cet-graduation-2026-candidate-20261026-01`.
- Fetch then returned `502 SOURCE_FETCH_TIMEOUT`; this is a source-network timeout, not a candidate-input validation failure. No official bytes/digest have been confirmed.
- A failed source-fetch attempt is audited. Since candidate registration is insert-only, do not rerun `REGISTER_AND_FETCH` with the same ID. The accompanying fix adds explicit `FETCH_EXISTING` mode to call only the protected fetch endpoint for a previously registered pending candidate.
- The timeout is still an external live acceptance blocker; code changes alone cannot prove outbound reachability to RSSB. If the controlled retry also times out, continue network diagnosis from Render/official-host access and preserve standard TLS validation. No unofficial mirror may be declared an official source.
- **Current phase remains 6.56 IN_PROGRESS. Phase 6.57 remains PLANNED.** Reassess only after successful fetch, exact PDF inspection, complete topic/subtopic inventory, independent mapping review and real mobile E2E evidence.

## Diagnostic endpoint query-parameter root cause — 26 October 2026

Render logs show the user-facing diagnostic link was requested as `/diagnostics/official-source-health?utm_source=chatgpt.com` (HTTP 400). This was caused by link-tracking metadata, not a DNS/TCP/TLS result. A targeted compatibility fix now allows only that exact one tracking parameter while retaining rejection of arbitrary URL/host parameters and duplicate/extra parameters. Exact-head CI must pass and the Render deployment must succeed before asking the operator to reopen the diagnostic URL.

The actual `SOURCE_FETCH_TIMEOUT` on the registered RSSB PDF remains unresolved until the endpoint returns connectivity measurements and the source-fetch path succeeds. Phase 6.56 stays IN_PROGRESS; Phase 6.57 remains PLANNED.

## Render connectivity evidence — 26 October 2026 (run #11)

The link-tracking-parameter fix is on main at `f49511a3ebca0a875c4ba8bae30f8ed66964e0a5` and Render deployment `dep-dbfea6dg1s2s73a8labg` is LIVE. The post-deploy [Render source-health workflow run #11](https://github.com/snchat78-svg/AI-COMP/actions/runs/40274447472) reached the endpoint and received diagnostic results, then exited nonzero because no registered source passed both TCP and certificate-validated TLS. This is an expected operational gate, not a regression in the diagnostic route.

| Source | DNS | IPv4 TCP | IPv4 TLS | IPv6 TCP/TLS |
|---|---|---|---|---|
| `RSSB_OFFICIAL` | OK | FAIL (`TimeoutError`) | NOT_REACHED | NO_RECORDS |
| `RSSB_LEGACY_OFFICIAL` | OK | PASS | FAIL (`SSLError`) | NO_RECORDS |
| `RPSC_OFFICIAL` | OK | FAIL (`TimeoutError`) | NOT_REACHED | TCP FAIL (`OSError`); TLS NOT_REACHED |

**Next action:** keep Phase 2.2 BLOCKED and Phase 6.56 IN_PROGRESS. Investigate official-host outbound reachability using normal DNS/TCP/TLS; do not weaken certificate validation, enable unsafe legacy renegotiation, or use a secondary mirror as official evidence. The existing RSSB syllabus candidate is still `REVIEW_PENDING`; no actual PDF bytes or digest have been confirmed. Retry the official PDF only after a validated official HTTPS route is reachable.


## Permanent Question Bank product split — 26 October 2026

The product contract is documented in [QUESTION_BANK_PRODUCT_CONTRACT.md](QUESTION_BANK_PRODUCT_CONTRACT.md). The learner-facing Question Bank has two separate lanes: (1) **One-Liners**, navigated Subject → Topic → Subtopic and targeting full official-syllabus examinable-point coverage as concise Q → A; and (2) **Previous Year Papers / Old Papers**, holding actual historical and newly published official papers. The existing source-discovery/paper-processing pipeline must continuously check registered official sources and surface new papers after authenticity/integrity and review gates pass. A paper record must not automatically become a verified One-Liner.

Current live status is **not** successful auto-update: latest 26 October source-health measurements report RSSB/RPSC TCP timeouts and legacy RSSB TLS failure, with zero new paper candidates. Keep Phase 2.2 blocked, Phase 6.56 in progress, and do not advance dependent phases until reachable official-source discovery, real paper ingestion, answer-key pairing where available, and live mobile end-to-end checks are evidenced. Do not weaken TLS or substitute unofficial mirrors.


## RPSC official archive-route correction — 26 October 2026

The current official RPSC navigation uses [Question Papers](https://rpsc.rajasthan.gov.in/quespapers) and [Answer Keys](https://rpsc.rajasthan.gov.in/answerkeys). Discovery previously seeded the non-current `viewcommon?Slice=QP/AK` paths; the active fix branch `fix/rpsc-official-paper-archive-routes` switches those seeds to `/quespapers` and `/answerkeys` and updates the regression test to check that titled same-host paper/key links are discovered. This closes an identified discovery-path gap but does **not** resolve or conceal the measured outbound connectivity failure. Phase 2.2 remains BLOCKED; source-health, robots/TLS requirements and nonzero real-candidate persistence are still live acceptance gates.


## Latest source research after RPSC route correction — 26 October 2026

- PR [#63](https://github.com/snchat78-svg/AI-COMP/pull/63) merged the permanent [Question Bank Product Contract](QUESTION_BANK_PRODUCT_CONTRACT.md), explicitly separating One-Liners (Subject → Topic → Subtopic, full-syllabus Q → A coverage) from actual Previous Year Papers.
- PR [#64](https://github.com/snchat78-svg/AI-COMP/pull/64) merged as `9984f3892a62740840b93db276ae13ec77ca8001`; exact-head CI [40279750490](https://github.com/snchat78-svg/AI-COMP/actions/runs/40279750490) passed pytest and API-container build. It corrects RPSC archive seeds from stale `viewcommon?Slice=QP/AK` routes to the official `/quespapers` and `/answerkeys` pages.
- The merge-triggered official-source-research run [#18](https://github.com/snchat78-svg/AI-COMP/actions/runs/40279924824) then failed closed: RSSB current host TCP timeout; RSSB legacy host TLS failure `UNSAFE_LEGACY_RENEGOTIATION_DISABLED`; RPSC IPv4 TCP timeout and IPv6 network unreachable; **0 candidates persisted**.
- Current gate: Phase 2.2 **BLOCKED**; Phase 6.56 **IN_PROGRESS**; Phase 6.57 **PLANNED**; Phase 6.58 **BLOCKED**. No verified official paper, answer-key pairing, syllabus bytes/digest or live Old Papers auto-update has been established by this run.
- Next single dependency gate: restore or identify an approved, reachable official HTTPS route from the scheduled discovery runtime without weakening certificate validation, then rerun the existing discovery workflow and require nonzero real candidate persistence. Only then continue the established processing → answer-key matching → review → mobile E2E chain.


## Render source-egress investigation — 26 October 2026

- Render service details for `ai-comp-api` identify the service as a **Free** web service in the **Oregon** region, on repository branch `main`. Latest observed deploy `dep-dbff7mu7bikc73c54hkg` completed successfully and was `LIVE` on commit `1db1e06cef6e6cfcd6090678a89e8fd95496b21c` at approximately `2026-10-26T06:32:29Z`. This confirms deployment health only; it does not prove official-host connectivity.
- Render app/request logs queried for `/diagnostics/official-source-health` during `2026-10-26T00:00:00Z`–`2026-10-26T12:00:00Z` contained no matching request. Available app logs in that interval included routine `GET /openapi.json` health checks. Therefore no fresh source-health measurement was produced by that log query; retain the last explicit DNS/TCP/TLS evidence from source-health workflow run [#11](https://github.com/snchat78-svg/AI-COMP/actions/runs/40274447472) and source research run [#18](https://github.com/snchat78-svg/AI-COMP/actions/runs/40279924824).
- Official Render documentation explains that outbound requests use region-specific IP ranges shared among services in that region, and documents a special exception for some older Oregon workspaces. See [Render Outbound IP Addresses](https://render.com/docs/outbound-ip-addresses). Current service metadata does not provide the actual outbound CIDRs or establish whether official government hosts are filtering them. **Do not infer an IP block as proven** from TCP timeouts alone.
- Next diagnostic action: from the Render Dashboard service details, inspect **Connect → Outbound** and record the displayed ranges (not secrets); then obtain evidence from the official host/operator or an authorized network contact about whether connections from those ranges are rejected/filtered. Keep certificate validation on. Do not purchase a paid static-IP feature, add a proxy, migrate regions, or change the service architecture without explicit cost/architecture approval and a tested plan.
- Do not retry the already-failed syllabus candidate repeatedly while source reachability is unresolved. The candidate `rssb-cet-graduation-2026-candidate-20261026-01` remains pending until a protected fetch succeeds and the exact official PDF is independently reviewed.
- **Phase status:** Phase 2.2 remains **BLOCKED**; Phase 6.56 remains **IN_PROGRESS**; Phase 6.57 remains **PLANNED**; Phase 6.58 remains **BLOCKED**. No verified paper, key pairing, syllabus bytes/digest, or automatic Old Papers update is established.


## Fresh egress probe after user supplied Render outbound ranges — 26 October 2026

- User confirmed the Render Dashboard **Connect → Outbound** panel lists `74.220.48.0/24` and `74.220.56.0/24` for `ai-comp-api`. These are shared Oregon-region outbound ranges, not a unique static address. Render describes region-specific shared outbound ranges in its [official documentation](https://render.com/docs/outbound-ip-addresses).
- After PR #66 merged at `2ea757053b5eaa1cda3b037e6ddd5776333645a8`, Render deployment `dep-dbfksue7bikc73cbqujg` became LIVE (deployment log at `2026-10-26T12:59:10Z`). The existing source-health probe was safely rerun using job [#121586949254](https://github.com/snchat78-svg/AI-COMP/actions/runs/40274447472). The endpoint responded on attempt 1 and returned a fresh (not cached) source-health report at approximately `2026-10-26T13:02:40Z`. The workflow then failed at its intended operational gate; no paper content was fetched and no database records were changed.
- Fresh results:
  - `RSSB_OFFICIAL`: DNS `OK`; IPv4 TCP `FAIL` (`TimeoutError`); TLS not reached; no IPv6 records.
  - `RSSB_LEGACY_OFFICIAL`: DNS `OK`; IPv4 TCP `PASS`; certificate-validated TLS `FAIL` (`SSLError`); no IPv6 records.
  - `RPSC_OFFICIAL`: DNS `OK`; IPv4 TCP `FAIL` (`TimeoutError`); IPv6 TCP `FAIL` (`OSError`); TLS not reached.
- The measurements are materially unchanged from the preceding probe. The shared CIDRs are now recorded, but the evidence does **not** identify the actual remote-side cause or prove that RSSB/RPSC explicitly block these ranges. The DNS/TCP/TLS health endpoint is diagnostic only.
- **Next single action:** have an authorized official-host/network contact verify whether outbound connections from `74.220.48.0/24` and `74.220.56.0/24` are filtered or rate-limited. If this cannot be verified, compare a tested approved runtime/network route before considering an architecture change. Do not buy dedicated IPs, add a proxy, migrate region or weaken TLS without separate explicit approval. No repeated candidate fetch until there is evidence of a working route.
- **Status unchanged:** Phase 2.2 `BLOCKED`; Phase 6.56 `IN_PROGRESS`; Phase 6.57 `PLANNED`; Phase 6.58 `BLOCKED`. No official paper bytes, answer-key pairing, full syllabus inventory or live auto-update has been verified.


## Phase 2.5 next diagnostic increment — separate general HTTPS control (27 October 2026)

The user supplied Render's shared outbound CIDRs `74.220.48.0/24` and `74.220.56.0/24`. The fresh Render-side report at [source-health job #121586949254](https://github.com/snchat78-svg/AI-COMP/actions/runs/40274447472) remained unchanged: RSSB current-host TCP timeout, legacy RSSB TCP pass/TLS fail, and RPSC TCP timeout/network failure. Those observations do not prove that the official hosts explicitly block the CIDRs.

The next scoped code increment on branch `phase-2-5-egress-control-probe` adds a fixed `example.com:443` connectivity control to all-source reports, kept outside the registered official-source `results` array and permanently marked diagnostic-only. No user-supplied URL is accepted, no HTTP page or paper bytes are fetched, no official-source acceptance gate is weakened, and certificate validation remains enabled. The Render workflow summary will report the control result independently while its gate continues to require an official source to pass TCP plus validated TLS. Single-source probes remain narrowly scoped.

**Acceptance for this increment:** tests prove control/official result separation, no IP leakage and no control probe on single-source runs; exact-head CI passes; the newly deployed Render diagnostic report supplies fresh control-vs-official results. The result can distinguish general egress failure from an official-host-specific failure pattern, but it cannot by itself prove IP blocking. Phase 2.2 remains BLOCKED; Phase 6.56 remains IN_PROGRESS; Phase 6.57 stays PLANNED; Phase 6.58 stays BLOCKED.


## Post-deploy validation of fixed HTTPS control — 27 October 2026

- PR [#68](https://github.com/snchat78-svg/AI-COMP/pull/68) merged at `7564cf4b2dcf251098da6e6662fbe159b5993932`. Exact-head CI [run #609](https://github.com/snchat78-svg/AI-COMP/actions/runs/40449133149) passed **552 tests, 14 warnings**, and the API container build.
- Render deploy `dep-dbg2dlg473hc73fac31g` completed successfully and is `LIVE` for the same commit. Render app logs record `GET /diagnostics/official-source-health` returning `200 OK` at approximately `2026-10-27T04:22:16Z`.
- The first auto-triggered source-health run [#12](https://github.com/snchat78-svg/AI-COMP/actions/runs/40449304879) initially accepted a cached response missing the control field. The existing probe job was rerun (attempt 2, job [122025472235](https://github.com/snchat78-svg/AI-COMP/actions/runs/40449304879/job/122025472235)); its returned report contained the fixed `network_control` object.
- Observed result in that report: `example.com` DNS `OK`; IPv4 TCP `PASS`; certificate-validated IPv4 TLS `PASS`; IPv6 TCP `FAIL` (`OSError`) and TLS `NOT_REACHED`. The report's `cache.cached` value was `true`, so the exact underlying probe timestamp is not exposed; treat this as the cached result returned during the rerun, not a timestamp-precise fresh measurement.
- In the same report, `RSSB_OFFICIAL` remains DNS OK / IPv4 TCP timeout; `RSSB_LEGACY_OFFICIAL` remains TCP PASS / TLS `SSLError`; `RPSC_OFFICIAL` remains IPv4 TCP timeout / IPv6 TCP `OSError`. The workflow still fails at the intentional operational gate because no official host completes TCP + validated TLS. No paper content was fetched and no database was changed.
- This establishes that the Render runtime could complete IPv4 TCP + standard TLS to the fixed general HTTPS control, while the registered government-host paths still failed in that report. It narrows the issue to destination/path-specific connectivity; it does **not** prove that either supplied CIDR is explicitly blocked.
- PR [#70](https://github.com/snchat78-svg/AI-COMP/pull/70) is merged at `688343ad1cb9f9347d55e0e82a9a47f2092f247f`; its exact-head CI [run #613](https://github.com/snchat78-svg/AI-COMP/actions/runs/40455193390) and current-main CI [run #614](https://github.com/snchat78-svg/AI-COMP/actions/runs/40455333691) each passed **552 tests, 14 warnings**, with API container build passing. The cross-runtime diagnostic [run #1](https://github.com/snchat78-svg/AI-COMP/actions/runs/40455333663) completed successfully and produced a read-only comparison (no paper fetch, database access or writes). The Render source-health workflow [run #13](https://github.com/snchat78-svg/AI-COMP/actions/runs/40455333727) returned a `fresh` report and failed only at its intentional official-source reachability gate.
- Cross-runtime result is materially identical in the GitHub-hosted runner and the fresh Render report: fixed `example.com` control DNS OK / IPv4 TCP PASS / certificate-validated IPv4 TLS PASS; IPv6 TCP FAIL (`OSError`). `RSSB_OFFICIAL` DNS OK / IPv4 TCP timeout; `RSSB_LEGACY_OFFICIAL` TCP PASS / certificate-validated TLS `SSLError`; `RPSC_OFFICIAL` IPv4 TCP timeout / IPv6 TCP failure (`OSError`). Neither runtime saw any registered official host pass TCP+TLS.
- Interpretation: general IPv4 HTTPS worked in both tested runtimes while the registered government-host paths remained inaccessible. That is evidence of destination/path-specific connectivity behavior, **not proof** that `74.220.48.0/24` or `74.220.56.0/24` is explicitly blocked. GitHub-hosted runner egress is not stable or guaranteed to be in one region, so this test compares outcomes, not fixed source IPs. No TLS bypass, proxy, paid static IP, region change, or repeat candidate fetch is authorized by this evidence.
- Phase status does not change: Phase 2.2 **BLOCKED**, Phase 6.56 **IN_PROGRESS**, Phase 6.57 **PLANNED**, Phase 6.58 **BLOCKED**. No real paper candidate or syllabus bytes/digest have been verified and no live Old Papers auto-update is claimed.


## Cross-runtime official-source probe — 27 October 2026

- PR #70 merged at `688343ad1cb9f9347d55e0e82a9a47f2092f247f`. Exact-head CI [#613](https://github.com/snchat78-svg/AI-COMP/actions/runs/40455193390) and post-merge/current-main CI [#614](https://github.com/snchat78-svg/AI-COMP/actions/runs/40455333691) both completed successfully with 552 passing tests, 14 warnings and a successful API-container build.
- The read-only GitHub-hosted comparison [run #1](https://github.com/snchat78-svg/AI-COMP/actions/runs/40455333663) completed successfully. The Render health workflow [run #13](https://github.com/snchat78-svg/AI-COMP/actions/runs/40455333727) returned a `fresh` report; it correctly failed at the strict acceptance gate because none of the official sources passed both TCP connect and certificate-validated TLS.
- Both reports showed the fixed general HTTPS control `example.com`: DNS `OK`, IPv4 TCP `PASS`, certificate-validated IPv4 TLS `PASS`; IPv6 TCP `FAIL` (`OSError`), TLS `NOT_REACHED`.
- Both runtimes showed the same official-source failure pattern: `RSSB_OFFICIAL` DNS OK / IPv4 TCP `TimeoutError`; `RSSB_LEGACY_OFFICIAL` TCP PASS / TLS `SSLError`; `RPSC_OFFICIAL` IPv4 TCP `TimeoutError` / IPv6 TCP `OSError`. This makes a deployment-only/cache-only explanation unlikely, but does not establish the precise remote/network cause or prove the shared Render CIDRs are explicitly blocked.
- These workflows only probed DNS/TCP/TLS against fixed registered hosts plus fixed `example.com:443`; they did not fetch source pages or paper documents, access the database, mutate records, or use secrets. The Render workflow remains failed by design until an official source passes the full TCP+TLS gate.
- **Next dependency gate:** request confirmation from an authorized official/network contact on whether connections from the listed Render ranges are filtered; if that cannot be confirmed, evaluate a documented, approved reachable runtime/egress route with cost and security review before any change. Do not weaken TLS, add a proxy, pay for a dedicated IP, migrate region, or re-register/retry the pending candidate without separate evidence and approval.
- **Phase status unchanged:** Phase 2.2 `BLOCKED`; Phase 6.56 `IN_PROGRESS`; Phase 6.57 `PLANNED`; Phase 6.58 `BLOCKED`. No real paper bytes/digest, answer-key pairing, complete syllabus inventory or automatic Old Papers update is proven.


## External source-network unblock — operator/contact action required (27 October 2026)

The existing software and both diagnostic runtimes have now been checked; further code-only retries are not a root-cause fix. The cross-runtime comparison [GitHub-hosted run #1](https://github.com/snchat78-svg/AI-COMP/actions/runs/40455333663) and fresh Render source-health [run #13](https://github.com/snchat78-svg/AI-COMP/actions/runs/40455333727) show the same failure classes:

- Fixed `example.com:443` control: IPv4 TCP and certificate-validated TLS pass in both runtimes.
- `RSSB_OFFICIAL`: DNS resolves, IPv4 TCP times out.
- `RSSB_LEGACY_OFFICIAL`: TCP connects, but standard certificate-validated TLS fails.
- `RPSC_OFFICIAL`: IPv4 TCP times out and IPv6 TCP fails.

The Render Dashboard lists shared outbound CIDRs `74.220.48.0/24` and `74.220.56.0/24`. This is destination/path-specific behavior, **not proof** that those exact CIDRs are explicitly blocked. No source page/paper was fetched by these probes and no database records changed.

Tracked follow-up: [GitHub Issue #74 — approved HTTPS route to official RSSB/RPSC sources](https://github.com/snchat78-svg/AI-COMP/issues/74). The board's publicly listed IT email is `itcell.rssb@rajasthan.gov.in`; confirm the address against the board's current official contact page before sending. Ask the authorized source/network owner whether Render/GitHub cloud egress is filtered and, if so, for a sanctioned reachable official hostname/API/CDN or approved allowlisting route that supports normal certificate-validated HTTPS.

Do not use an unverified alternate domain, unofficial mirror, proxy, paid dedicated IP or region migration as a silent workaround. Any architecture/cost change needs a documented plan and explicit approval. Keep the registered CET syllabus candidate pending; no repeat fetch until route evidence exists.

**Current phase gate:** Phase 2.2 remains **BLOCKED**; Phase 6.56 remains **IN_PROGRESS**; Phase 6.57 remains **PLANNED**; Phase 6.58 remains **BLOCKED**. Resume the existing pipeline only after an approved official route passes DNS/TCP/TLS and real paper candidates persist; then complete exact document/hash review, full syllabus inventory and independent mapping review, answer-key matching, and real mobile E2E.


## Public government-route probe — no contact / no bypass (27 October 2026)

The user explicitly requested that no phone calls or emails be made. No contact has been initiated. The same-runner cross-runtime diagnostic shows `example.com:443` passes IPv4 TCP and certificate-validated TLS, while RSSB/RPSC hosts continue to fail; this does not prove an explicit block of Render's shared outbound CIDRs.

Public research found two additional Rajasthan government portal hosts worth checking at the DNS/TCP/TLS level only: `recruitment.rajasthan.gov.in` (the Board's own public documents reference the unified recruitment portal) and `landrevenue.rajasthan.gov.in` (a Rajasthan government department host where a Board-signed public notice is indexed). Evidence pointers: [Rajasthan Recruitment Portal](https://recruitment.rajasthan.gov.in/) and the [Board-signed notice on Land Revenue's official government host](https://landrevenue.rajasthan.gov.in/). This does **not** establish either portal as a question-paper source; the controls remain diagnostic and outside the official source registry.

The scoped diagnostic increment on branch `phase-2-5-government-route-probe` probes these fixed hosts, reports them separately from the official-source list, and surfaces results in both Render and GitHub-hosted workflow summaries. It performs only DNS/TCP/certificate-validated TLS; it does not fetch page or paper bytes. Caller-supplied hosts remain rejected. Normal TLS, robots, terms, exact-document provenance and answer-key gates remain unchanged. The final operational gate still requires a registered official exam host to pass TCP plus certificate-validated TLS.

**Next decision:** if either government portal passes, inspect its public navigation/robots/access rules and determine whether it actually publishes the specific official paper or syllabus before adding any ingestion source. If both fail or contain no relevant official documents, keep the gate blocked and continue researching officially published public endpoints without contacting the Board, using proxies, or weakening TLS. Phase 2.2 remains BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED.


## Jan Soochna RSSB-papers service route probe — 27 October 2026

The deployed Render source-health run [#14](https://github.com/snchat78-svg/AI-COMP/actions/runs/40462219593) completed its diagnostic stage with a fresh report. It showed:
- `example.com`: IPv4 TCP and certificate-validated TLS PASS.
- `RAJASTHAN_RECRUITMENT_PORTAL_CONTROL`: DNS OK, IPv4 TCP/TLS PASS.
- `RAJASTHAN_LANDREVENUE_PORTAL_CONTROL`: DNS OK, IPv4 TCP/TLS PASS.
- Registered `RSSB_OFFICIAL` and `RPSC_OFFICIAL` remain IPv4 TCP timeouts; `RSSB_LEGACY_OFFICIAL` still fails certificate-validated TLS. The workflow correctly failed its official-source gate; none of the diagnostic controls can satisfy it.
- Public Jan Soochna service listings include **Question Papers of RSSB** and **Answer Key of RSSB** ([Jan Soochna services listing](https://jansoochna.rajasthan.gov.in/Services), [scheme/service listing](https://jansoochna.rajasthan.gov.in/Scheme)). The indexed listing establishes that the service exists, but not that a paper PDF is hosted there or that its data endpoint avoids redirecting to the blocked RSSB host.

The new scoped branch `phase-2-5-jansoochna-route-probe` adds a fixed `jansoochna.rajasthan.gov.in:443` diagnostic control in the existing health report. Like the other government controls, it stays outside the official-source registry and is only DNS/TCP/certificate-validated-TLS; it does not fetch pages or PDFs, cannot produce paper candidates, and cannot make the official-source gate green. No phone call or email has been sent or initiated.

**Next:** after exact-head CI and Render deploy, inspect the Jan Soochna connection result. If reachable, inspect its publicly accessible RSSB Question Papers service and whether the resulting paper URL is a directly hosted approved government document or merely redirects to the blocked RSSB hostname. Only use an exact official paper URL after provenance, access policy, robots/terms and PDF integrity gates pass. Do not treat an index listing alone as an ingested paper.


## Jan Soochna service-index inspection — robots-gated, no paper download (27 October 2026)

- PR [#77](https://github.com/snchat78-svg/AI-COMP/pull/77) merged as `7c7f4111c277c374302dff5c40201d99a2599d27`; exact-head CI [run #623](https://github.com/snchat78-svg/AI-COMP/actions/runs/40462846318) passed pytest and API-container build.
- The fresh post-deploy Render source-health report [workflow #15](https://github.com/snchat78-svg/AI-COMP/actions/runs/40462990677) returned a fresh report at `2026-10-27T06:46:41Z`: Jan Soochna DNS OK, IPv4 TCP PASS, certificate-validated TLS PASS; public Rajasthan Recruitment host also passed; Land Revenue TCP passed but TLS timed out in this run. Registered RSSB current-host and RPSC connections remain TCP timeouts; legacy RSSB still fails certificate-validated TLS. The health workflow failed only at the unchanged registered-official-source acceptance gate; no paper was fetched.
- Jan Soochna's public service listing shows separate “Question Papers of RSSB” and “Answer Key of RSSB” services, but those names alone do not reveal where the document files live.
- PR branch `phase-2-5-jansoochna-service-path` adds `/diagnostics/jansoochna-rssb-service`, a separate read-only endpoint. It must first read `https://jansoochna.rajasthan.gov.in/robots.txt`; it fetches `/Services` or `/Scheme` only when the selected user-agent is allowed. Requests are fixed-host HTTPS, certificate-validated, byte/time bounded, same-host-redirect only. The HTML parser reports matching RSSB question-paper/answer-key links but follows none of them. A link back to `rssb.rajasthan.gov.in` is reported as an external target host but never requested.
- The new endpoint is not listed in public OpenAPI, accepts no user-supplied URL/host, uses a 60-second read-only cache, never writes a paper candidate or source record, and cannot satisfy the official-source gate. An unavailable/disallowing robots file fails closed.
- After CI and deploy, review the service report. If it exposes same-host service detail links, inspect only publicly permitted routes to determine whether the exact official PDF is directly hosted there. Any paper is still pending until exact issuing board/title/exam/year/notification provenance, content type, full PDF bytes, SHA-256, terms/access permissions and review gates pass. If the service links back to blocked RSSB, do not proxy it or route around access restrictions.

**Status unchanged:** Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. No official paper or answer key has yet been ingested by this service-page diagnostic.


## Jan Soochna route diagnostic rollout-race — 27 October 2026

After PR [#78](https://github.com/snchat78-svg/AI-COMP/pull/78) merged as `e72807fa93183ff386622e3b74d010c6521e4291`, its exact-head CI [run #625](https://github.com/snchat78-svg/AI-COMP/actions/runs/40463742466) passed pytest and the API container build. Render deployment began around `2026-10-27T06:54:33Z`.

Render diagnostic workflow [run #16](https://github.com/snchat78-svg/AI-COMP/actions/runs/40463899245) retrieved the updated source-health schema, including a fresh report with Jan Soochna IPv4 TCP/TLS PASS. Its next request to `/diagnostics/jansoochna-rssb-service` returned HTTP 404 because it was made during the live deployment before the new route was consistently available. Therefore, **the Jan Soochna robots/service-page probe itself did not yield a result in run #16**; this is not evidence that robots disallows access or that the service page is unavailable.

The fix branch `fix/jansoochna-diagnostic-deploy-retry` updates only the Render workflow to retry the fixed endpoint up to 18 times, with bounded request timeouts and pauses, until the expected phase/host/robots/pages response schema appears. The final official-source TCP/TLS gate remains unchanged. No calls or emails were made; no paper bytes were downloaded and no phase status was advanced.

**Next:** exact-head tests and container build; deploy; inspect the Jan Soochna endpoint's robots outcome and link report. If robots.txt cannot be read or disallows the pages, stop. If permitted, inspect only public listing links; do not follow external links or fetch the exam PDFs in this diagnostic.


## Jan Soochna robots gate passed; service detail links identified — 27 October 2026

After PR #79 merged at `78ec74b4aa13c5b8992d8e826621cc70d03d73e0`, Render diagnostic workflow [run #17](https://github.com/snchat78-svg/AI-COMP/actions/runs/40464311120) returned the new Jan Soochna report successfully. The relevant evidence from the fresh report is:
- `jansoochna.rajasthan.gov.in`: DNS OK, IPv4 TCP PASS, certificate-validated TLS PASS.
- `robots.txt`: READ; `/Services=True`, `/Scheme=True`.
- Both public pages returned HTTP 200 and exposed same-host RSSB Question Papers service links: `/Services/GetMoreData?q=...` and `/Services?q=...`.
- The earlier diagnostic intentionally did **not** follow either service link and did **not** download PDF bytes. The workflow later failed only at the unchanged registered-official-source gate: RSSB current host and RPSC still timed out; legacy RSSB TLS remained invalid.

The current branch `phase-2-5-jansoochna-detail-inspection` adds a second bounded layer: it checks robots permission for each exact same-host service link before requesting it, refuses redirects so a redirected path cannot bypass robots rules, and accepts only text/HTML/JSON. MIME type is checked before reading a body; if the server responds with a PDF, its body is not read. The detail-page parser only reports likely same-host PDF links / external target hostnames; those links remain unfetched.

This is still source investigation, not paper ingestion. No candidate, source registry record, or database row is created. Do not mark the official route as available until the existing registered RSSB/RPSC hosts pass TCP + certificate-validated TLS or a directly hosted official PDF route is verified through the established review gates. No call or email was made.

## Robots-rule precedence regression fix — 27 October 2026

The initial PR #80 head `f30b154fa8de64e09c737c9dcea8c21d87ec2ead` failed [CI run #629](https://github.com/snchat78-svg/AI-COMP/actions/runs/40464857614): 564 tests passed and one robots-policy regression test failed. Python's standard `RobotFileParser` returned the first matching `Allow: /Services` rule before the longer `Disallow: /Services/GetMoreData` rule. This could cause a service URL explicitly disallowed by the more-specific path rule to be requested.

The fix uses the parsed robots rules but resolves the most-specific matching path first; an `Allow` wins only when specificity ties. Updated code head `164536a1f84319a60e39b3305895108f97f03e5b` passed [CI run #630](https://github.com/snchat78-svg/AI-COMP/actions/runs/40469616564): **565 tests passed, 14 warnings; API container build passed**. Documentation follow-up commit(s) require their own exact-head CI before merge.

**Live gate remains open:** PR #80 must pass final exact-head CI, deploy to Render, and produce a real report showing the service-detail result. No PDF bytes or paper candidates have been fetched. Phase 2.2 remains BLOCKED; Phase 6.56 remains IN_PROGRESS; Phase 6.57 remains PLANNED; Phase 6.58 remains BLOCKED.

## Jan Soochna redirect result and destination metadata — 27 October 2026

PR [#80](https://github.com/snchat78-svg/AI-COMP/pull/80) is merged at `e5963a5737d98c79e5cdf08194e55292d4da86d1`; its exact-head run [#40469895261](https://github.com/snchat78-svg/AI-COMP/actions/runs/40469895261) passed 565 tests, 14 warnings and the API container build. Follow-up PR [#81](https://github.com/snchat78-svg/AI-COMP/pull/81) is merged at `75b85316bd5ee567722ef51fa90a44cfa2be2c36`; its exact-head run [#40470380920](https://github.com/snchat78-svg/AI-COMP/actions/runs/40470380920) also passed 565 tests, 14 warnings and API container build. The Render workflow now requires the `service_link_inspections` field, so a stale index-only response is not accepted.

The fresh Render diagnostic [run #40470532495](https://github.com/snchat78-svg/AI-COMP/actions/runs/40470532495) reached the deployed detail inspection and reported:
- `/Services/GetMoreData`: `REDIRECT_NOT_FOLLOWED`, robots allowed.
- `/Services`: `REDIRECT_NOT_FOLLOWED`, robots allowed.
- No redirect destination was included in that response, and no paper or answer-key bytes were fetched.
- Registered RSSB/RPSC sources still fail the official gate: current RSSB and RPSC TCP timeouts; legacy RSSB certificate-validated TLS failure. The fixed general IPv4 HTTPS control passes.

PR [#82](https://github.com/snchat78-svg/AI-COMP/pull/82) merged at `ee305969d43bcddd95a0a35074ccb56a7dbb3d84`; exact-head CI [#40470902066](https://github.com/snchat78-svg/AI-COMP/actions/runs/40470902066) passed 567 tests, 14 warnings and API container build. Post-deploy source-health [run #40471070621, attempt 2](https://github.com/snchat78-svg/AI-COMP/actions/runs/40471070621) reports both redirects remain on Jan Soochna: `/Services/GetMoreData` redirects to `/Services/ClickablePDF`, and `/Services` redirects to `/Services/GetMoreData`. These destinations were only reported as scheme/host/path; no redirect was followed.

**Phase statuses stay unchanged:** Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. Do not treat a redirected service index as an accessible official paper route.

## Jan Soochna same-host redirect targets — 27 October 2026

After PR #82 deployed at `ee305969d43bcddd95a0a35074ccb56a7dbb3d84`, the post-deploy workflow [#40471070621, attempt 2](https://github.com/snchat78-svg/AI-COMP/actions/runs/40471070621) recorded:
- Public index service link `/Services/GetMoreData` redirected to same-host `https://jansoochna.rajasthan.gov.in/Services/ClickablePDF`.
- Public index service link `/Services` redirected to same-host `https://jansoochna.rajasthan.gov.in/Services/GetMoreData`.
- The diagnostic did not follow either redirect, and did not read any paper/answer-key body bytes. Query and fragment values were omitted from output.
- RSSB current host and RPSC still fail TCP; legacy RSSB still fails certificate-validated TLS. The official-source gate therefore remains blocked.

PR [#83](https://github.com/snchat78-svg/AI-COMP/pull/83) merged at `9844ff2a21f8f6a34aab410d00bd0f4dbd7c3859`; exact-head CI [run #40471579718](https://github.com/snchat78-svg/AI-COMP/actions/runs/40471579718) passed 569 tests, 14 warnings and API container build. Its post-deploy report [#40471826496, attempt 2](https://github.com/snchat78-svg/AI-COMP/actions/runs/40471826496) shows robots-allowed same-host targets `/Services/ClickablePDF` and `/Services/GetMoreData` both return another HTTP 302. No redirect was followed beyond that bounded hop and no paper bytes were fetched.

**Phase status unchanged:** Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. No calls/emails, proxies, TLS bypasses, candidate registration or source registry changes.

## Second Jan Soochna redirect — 27 October 2026

The deployed PR #83 report [#40471826496, attempt 2](https://github.com/snchat78-svg/AI-COMP/actions/runs/40471826496) showed:
- `/Services/GetMoreData` redirects to `/Services/ClickablePDF`; checking that target (robots allowed) returned HTTP 302.
- `/Services` redirects to `/Services/GetMoreData`; checking that target (robots allowed) returned HTTP 302.
- The diagnostic stopped at that target response and did not issue a third request. No PDF or answer-key body bytes were fetched.

Open PR [#84](https://github.com/snchat78-svg/AI-COMP/pull/84) adds only the second response's `Location` destination scheme, host and path, stripping query/fragment. It never requests this second destination. This completes enough metadata discovery to decide whether the chain points to a static document path without downloading or bypassing controls. The official-source gate remains failed: current RSSB/RPSC TCP errors and legacy RSSB validated-TLS failure.

**Phase status unchanged:** Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED.

## PR #85 ephemeral cookie-session experiment — 27 October 2026

PR [#84](https://github.com/snchat78-svg/AI-COMP/pull/84) merged as `96839e53ab0c94a4c72891f4528b84040608f481`; exact-head CI [run #40472275370](https://github.com/snchat78-svg/AI-COMP/actions/runs/40472275370) passed **570 tests, 14 warnings, API container build**. Fresh post-deploy Render source-health [run #40472474696, attempt 2](https://github.com/snchat78-svg/AI-COMP/actions/runs/40472474696) confirms a same-host redirect loop:
- `/Services/GetMoreData` → `/Services/ClickablePDF` → `/Services`
- `/Services` → `/Services/GetMoreData` → `/Services/ClickablePDF`

The diagnostic stops after one robots-approved target request. No third request was made; no PDF or answer-key bytes were read. Registered current RSSB/RPSC source connections still fail TCP; legacy RSSB fails standard certificate-validated TLS. General IPv4 HTTPS works, so this is destination/path-specific evidence, not proof of the network control cause.

Open PR [#85](https://github.com/snchat78-svg/AI-COMP/pull/85) tests the unproven hypothesis that the portal's public redirect behavior expects cookies across requests. It uses one ephemeral in-memory CookieJar and one opener only within a diagnostic run, with auto-redirects disabled. Fixed-host HTTPS validation, exact robots permission, bounded timeout/response size and PDF/binary pre-read rejection remain enabled. Cookie values are neither persisted nor reported. Exact-head CI and post-deploy result remain pending.

**Phase status unchanged:** Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. No candidate/source registry/database writes, no proxy/TLS bypass, no calls or emails.


## Post-merge Recruitment Portal diagnostic — 27 October 2026

PR [#91](https://github.com/snchat78-svg/AI-COMP/pull/91) merged at `0a2d5aef0daa084fbbb5e6f2a281fd38661510f9`; exact-head tests/API build passed [run #40519631423](https://github.com/snchat78-svg/AI-COMP/actions/runs/40519631423). Main deployment `dep-dbgb5efb9u1s73857l0g` reached `live`. The main post-deploy [source-health run #40519877289](https://github.com/snchat78-svg/AI-COMP/actions/runs/40519877289) received the updated diagnostic response from `recruitment.rajasthan.gov.in`, but its first robots request returned `HTTP_ERROR`; overall `ROBOTS_UNAVAILABLE`, pages inspected `0`, paper/answer-key bytes fetched `false`, registry/database changed `false`, candidates promoted `0`. The workflow's unchanged final gate failed as expected because no registered official source passed TCP plus certificate-validated TLS.

Main official-source research [run #40519877291](https://github.com/snchat78-svg/AI-COMP/actions/runs/40519877291) synced the registry but failed closed with RSSB current-host timeout, legacy RSSB unsafe legacy TLS renegotiation error, RPSC network failure, and `paper_candidates_persisted=0`. This route check is exhausted for now; do not probe its index pages again unless robots.txt becomes readable through normal public access. Phase 2.2 remains BLOCKED; Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. No paper bytes, hashes, candidate registration, TLS bypass or contact attempts.


## Officially listed legacy www-hostname diagnostic — 28 October 2026

The registered sources continue to fail normal network checks from both GitHub-hosted Actions and Render. The latest official-source research run [#40646313134](https://github.com/snchat78-svg/AI-COMP/actions/runs/40646313134) persisted 0 paper candidates: current RSSB and RPSC fail TCP, while the legacy RSSB hostname fails certificate-validated TLS. The general HTTPS control passes, so the evidence does not support treating this as a blanket HTTPS outage.

A government-hosted Rajasthan tender PDF explicitly lists `www.rsmssb.rajasthan.gov.in` as a departmental website alongside `https://rssb.rajasthan.gov.in/` ([official government PDF](https://rsmssb.rajasthan.gov.in/link_to_external_file/e%20bid15052024.pdf)). This change adds the documented `www` hostname only to the fixed diagnostic-control list. It checks DNS, TCP and standard certificate-validated TLS from GitHub Actions and, after deployment, from Render. It does not request a webpage or PDF, add the alias to the exam-source registry, admit candidates, or let this control satisfy the official-source gate.

The new check is a route diagnostic, not a claim that the access restriction has been solved. If the alias passes, a separate review must confirm redirects, public robots/terms, source identity and a directly fetchable paper before using the existing protected fetch/review flow. If it fails too, record that evidence and do not try proxy, alternate DNS, unsafe TLS or access-control bypasses. Phase 2.2 remains BLOCKED until real official document bytes and provenance pass the existing gates; Phase 6.56 remains IN_PROGRESS, Phase 6.57 PLANNED and Phase 6.58 BLOCKED.


## Post-deployment results for the legacy www-hostname test — 28 October 2026

PR [#93](https://github.com/snchat78-svg/AI-COMP/pull/93) merged at `2bac4cb16dd31e96d4861752b29a0c77bc442f47`; exact-head tests [#40688149278](https://github.com/snchat78-svg/AI-COMP/actions/runs/40688149278) and PR diagnostic [#40688149274](https://github.com/snchat78-svg/AI-COMP/actions/runs/40688149274) passed. Render deployed the commit to `live`. The cross-runtime check [#40688511687](https://github.com/snchat78-svg/AI-COMP/actions/runs/40688511687) reports `www.rsmssb.rajasthan.gov.in` DNS `ERROR` with 0 returned address records from both the GitHub runner and Render; therefore this documented historical hostname does not provide a usable route in either tested runtime. No page/PDF was fetched from that alias.

Main source-health [#40688511772](https://github.com/snchat78-svg/AI-COMP/actions/runs/40688511772) and official-source research [#40688511742](https://github.com/snchat78-svg/AI-COMP/actions/runs/40688511742) both failed the unchanged official-source gate. Registered current RSSB and RPSC hosts still fail normal TCP connectivity; the registered legacy RSSB host still fails standard certificate-validated TLS; main research persisted **0 paper candidates**. The existing paper-processing and answer-key jobs being green with empty queues does not complete those stages.

## Next route decision: expose robots.txt HTTP response codes — 28 October 2026

The fixed Jan Soochna and recruitment-portal route diagnostics previously summarised a robots response as `HTTP_ERROR` without printing the exact HTTP status retained in the diagnostic JSON. The workflow now surfaces the status for both routes. For Jan Soochna only, the robots.txt request also prefers plain text while allowing ordinary HTTP content negotiation (`Accept: text/plain, */*;q=0.8`); the response must still have `Content-Type: text/plain` before parsing. This tests whether the restrictive Accept header caused the observed 406; it does not change robots rules, request index pages when robots is unavailable, or change the fail-closed policy.

Decision rule: inspect the exact response before any further route action. A 5xx or network/TLS failure remains unreachable and stays blocked. A 4xx is an RFC 9309 “unavailable” robots response, for which the standard says a crawler *may* access resources ([RFC 9309 §2.3.1.3–2.3.1.4](https://www.rfc-editor.org/rfc/rfc9309.html#section-2.3.1.3)); it does not automatically authorize this application to change its stricter fail-closed policy or override an HTTP access-denial response. Any policy revision must be separately reviewed and explicitly documented before index pages are inspected. No redirects/proxies/TLS weakening, DNS override, calls or email.

Status remains **Phase 2.2 BLOCKED**, **Phase 6.56 IN_PROGRESS**, **Phase 6.57 PLANNED**, **Phase 6.58 BLOCKED** until actual paper bytes and provenance pass existing acceptance gates.

| 2026-10-28 | 2.2 | Deployed the bounded robots.txt content-negotiation/status diagnostic; did not alter the official-source gate. Live response still requires confirmation. | main `e733241a2be558108d12ebe3b8b80e90c421cffa`; Render deploy `dep-dbguqh942hec739cknv0` live; prior official-source research run [#40688511742](https://github.com/snchat78-svg/AI-COMP/actions/runs/40688511742) persisted 0 candidates. |

| 2026-10-30 | 2.2 | Started a separate official RBSE paper-archive route investigation with a fixed connectivity-only control; phase acceptance remains blocked pending normal TLS, robots/terms and actual PDF evidence. | Branch `phase-2-2-rbse-paper-archive-control`; official index lists 2025 Secondary/Senior Secondary papers, but Geography PDF fetch timed out and robots was not verified. Control is not source registry admission and cannot promote candidates. |

| 2026-10-30 | 2.2 | Confirmed RBSE host normal TLS reachability from GitHub and deployed Render; started a robots-first, one-index read-only probe. | PR #100 merge `d6a26219aad6462c87ff01ecf2a06bee2f1c8195`; tests/container run `41014567464`; Render live deploy `dep-dbi3k5ivcj2c73c4ieg0`; GitHub/Render cross-runtime health `41014716960`, `41014717223`; branch `phase-2-2-rbse-robots-index-probe`. No PDF bytes/provenance or candidate records yet. |

| 2026-10-30 | 2.2 | RBSE fixed index robots permission confirmed; no PDF retrieved. Started exact per-PDF robots decisions and rights review gate. | Main Render source-health run #60 / `41015710994`: robots 200 `text/plain`, index allowed and HTTP 200, 200 PDF link records capped at 200, zero PDF bytes/candidates. Official RBSE main page disclaimer is informational, not reuse permission. Branch `phase-2-2-rbse-pdf-robots-rights-gate`; Phase 2.2 remains BLOCKED. |

| 2026-10-30 | 2.2 | Deployed per-PDF robots decision logic; live Render report shows the first 20 same-host links allowed by robots, but PDF retrieval remains held pending applicable reuse rights. | PR #102 merge `bf7586f907861796f796744bc5a3ef5a365773a9`; CI run #713 exact-head 597 tests + container; Render deploy `dep-dbi3tj2vcj2c73c4r3fg`; health run #63 attempt 2 `41016698624`; official research run #39 `41016698619` remains 0 candidates. Phase remains BLOCKED. |


## Phase 6.56 continuation — source-grounded One-Liner generation

- Reapplied the existing PR #99 implementation onto current main in branch `phase-6-56-one-liner-candidates-mainline` after the original PR hit a GitHub merge conflict; no force-merge and no old registry/checkpoint rollback.
- Scope: generate draft Q&A for one existing canonical concept from an authorized, bounded source excerpt; exact supporting quotes are checked; canonical deduplication is reused; every saved item remains `NEEDS_REVIEW`; reviewer workflow remains independent.
- This implementation does **not** fetch sources, verify that a URL is authoritative, bulk-generate the whole syllabus, or prove full topic coverage. It is only an authoring building block. All applicable topics/subtopics still require official exam-syllabus mapping, source evidence and independently reviewed Q&A; the 340 starter concepts remain scaffolding.
- Phase 2.2 remains BLOCKED: RBSE per-PDF robots checks passed for the first 20 displayed links, but no PDF bytes or applicable reuse licence have been verified; RSSB/RPSC research still persists zero candidates. Do not bypass robots, validated TLS or copyright/reuse permissions.
- Phase 6.56 remains IN_PROGRESS; Phase 6.57 remains PLANNED; Phase 6.58 remains BLOCKED.


## 2026-10-30 — Phase 6.56 One-Liner format gate merged

- PR [#104](https://github.com/snchat78-svg/AI-COMP/pull/104) merged as `43e5209f70e729e7f68af9e4931e9ed529d08e0f`, adding bounded, source-grounded, per-concept Gemini One-Liner candidate generation. Candidates remain `NEEDS_REVIEW`.
- PR [#105](https://github.com/snchat78-svg/AI-COMP/pull/105) merged as `b68043fbc6b18616bbe75a31abd3b63977addc5a`. Exact tested head `e7957a81573093f77a6d7f97b82d3b3e98239971`; [CI run #721](https://github.com/snchat78-svg/AI-COMP/actions/runs/41025914983) passed **620 tests, 14 warnings**, and the API container image build.
- The merged format gate requires exactly one terminal question mark (`?` or `？`), no line breaks, at most 240 characters for each field, and no question mark in the answer. Structural acceptance is not factual verification.
- Next Phase 6.56 increment: reviewer-facing examinable-point coverage, topic-level near-duplicate handling, and a batch audit showing generated/rejected/duplicate/pending/verified counts separately.
- Open acceptance gates remain: independently verified official exam profile/document and digest; complete reviewed unit/topic/subtopic inventory; all concept mappings; controlled live migrations/secrets; authentic-data mobile E2E. Keep Phase 6.56 **IN_PROGRESS**, Phase 6.57 **PLANNED**, Phase 6.58 **BLOCKED**, and Phase 2.2 **BLOCKED**. No email/calls, proxy, DNS/robots/TLS bypass or unlicensed paper reuse.


## 2026-10-30 — Phase 6.56 topic-level duplicate guard and batch audit merged

- PR [#107](https://github.com/snchat78-svg/AI-COMP/pull/107) was squash-merged to main as `0f8da54ca22ec5e76857587e92df2a9913b92521` from branch `phase-6-56-topic-batch-audit`. This is a scoped continuation of Phase 6.56; it does not start Phase 6.57.
- Implementation/test head `49feab1ce05ec712415b208c141d74fdab0d3b7d` passed backend workflow [#730](https://github.com/snchat78-svg/AI-COMP/actions/runs/41061934522) including full pytest and API container build, plus Flutter workflow [#144](https://github.com/snchat78-svg/AI-COMP/actions/runs/41061934507): analyze, mobile tests, release APK build, APK verification and artifact upload all passed. Artifact [12980571357](https://github.com/snchat78-svg/AI-COMP/actions/runs/41061934507/artifacts/12980571357), SHA-256 `acf231349a7735a485748463bf5eb571a4587cb2a470a58449a644959cb042a8`.
- Scope: bounded read of all existing status states for the same concept/language, Unicode-aware question/answer near-duplicate triage across existing and current-batch items, plus generated/rejected/duplicate/pending-review/verified audit counters. PostgreSQL exact content-hash uniqueness remains the final concurrency-safe gate.
- Fail closed if the existing-topic scan fails or more than 5,000 rows are present; no candidate is saved if the duplicate scan is incomplete. All generated candidates remain `NEEDS_REVIEW`; generated `verified_count=0`; learner content remains VERIFIED-only. No database migration or secret changes.
- Render deployment `dep-dbi9jojm8hqs73auufa0` was observed in `build_in_progress` immediately after merge; verify its final deployment state separately before claiming rollout.
- Phase 2.2 remains **BLOCKED**; Phase 6.56 **IN_PROGRESS**; Phase 6.57 **PLANNED**; Phase 6.58 **BLOCKED**. Official paper bytes/reuse permissions, full syllabus inventory/mapping acceptance, live migration/secrets and authentic data mobile E2E are still open. No email/call, proxy, DNS, robots, TLS or copyright bypass.



## 2026-10-31 — Phase 6.56 examinable-point coverage contract started

- Branch `phase-6-56-examinable-point-coverage`, based on main `83841e01ef1a6a60d1d5a2a72daa53c70def9579`.
- Added `docs/PHASE_6_56_EXAMINABLE_POINT_COVERAGE.md`: atomic examinable-point contract, nine coverage dimensions, explicit incomplete-inventory semantics, reviewer checklist, gap-report counters, and fail-closed rules.
- This is a documentation/acceptance-contract increment, not implementation completion. No database schema/API or real official syllabus data changed. Next coding slice must inspect existing inventory/review schemas and add the smallest additive point/dimension persistence and deterministic report with synthetic fixtures and regression tests.
- Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED; Phase 2.2 BLOCKED; Phase 6.58 BLOCKED. Do not count draft/generated/duplicate items as coverage. No calls/email or security/copyright bypass.


## 2026-11-10 — Kalibangan source expansion (content-only; no phase transition)

- Current content PR [#113](https://github.com/snchat78-svg/AI-COMP/pull/113), branch `content/kalibangan-full-topic-coverage-asi`, now records **215 primary AI-authored Q&A drafts (KAL-001–KAL-160)**, 3 corroborative items and 2 ASI Jodhpur Circle images. All remain `NEEDS_REVIEW`; topic remains DRAFTING / NOT COMPLETE.
- New evidence examined at text level: ASI Part II Ch. 11 “Lithic Tools” (printed pp. 723–765) and Ch. 13 “Ivory and Bone Objects” (printed pp. 809–835). New Q&A are KAL-143–KAL-160. ASI report disclaimer and author-attributed interpretations are retained.
- ASI catalogue confirms listings for Kalibangan Part I, Part II and the Early Harappans (MASI 98). Part I/MASI 98 downloads remain inaccessible to the current reader because their large PDF payload exceeds the reader limit. Part II screenshot renderer also failed due file size; visual figure/plate validation remains open.
- No phase status changed. Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. No app code, live database, APK, learner-facing VERIFIED content or actual PYQs were modified/claimed.


## 2026-11-10 — Kalibangan seal, fauna and crop sources expanded

- Current PR #113 branch now carries **215 primary AI-authored Q&A drafts (KAL-001–KAL-215)**, 3 corroborative items and 2 ASI-hosted photos; all remain `NEEDS_REVIEW`, topic NOT COMPLETE.
- Additional evidence sources reviewed: ZSI *Annual Report 2021–22* pp. 34–35 (Kalibangan zooarchaeology project and faunal counts); ASI *Indian Archaeology 1974–75 — A Review* p. 79 (barley/wheat reassessment and challenge to prior rice identification); B. B. Lal's *Puratattva* No. 7 (1974), pp. 22–23 (Kalibangan overlapping sign inscriptions, his writing-direction inference, seven citadel sealings and seal observations).
- A crop disagreement is now explicitly recorded: museum webpage mentions rice; ASI review documents a palaeobotanical reassessment that rejected the earlier rice identification for cakes/pai. Keep disputed, not promoted to certainty.
- Visual screenshot/plate inspection is still incomplete because the large PDFs exceeded or timed out in the reader. No exam-syllabus approval, independent reviewer signoff, live duplicate scan or learner-facing VERIFIED content.
- Phase status unchanged: Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. No app/live DB/APK changed.

- Addendum: KAL-178 captures ZSI's explicit association of faunal remains with both pre-Harappan and Harappan cultural phases (Annual Report 2021–22, p. 35); all candidates remain NEEDS_REVIEW.

- Faunal follow-up lead only (not yet reviewed): a specialist distributor catalogue lists Supriya Nandy's ZSI *Zooarchaeology of Faunal Remains of Kalibangan* (Occasional Paper No. 430, 2026). The book text and ZSI digital record were not accessed; do not rely on it for facts until an authorized copy is independently reviewed.


## 2026-11-10 — Kalibangan corpus and ZSI timeline expansion

- PR #113 working branch now contains **215 primary AI-authored Q&A drafts (KAL-001–KAL-215)**, 3 separately labelled corroborative items and 2 ASI photographs. All items remain `NEEDS_REVIEW`; topic NOT COMPLETE.
- ASI/IGNCA-hosted *Corpus of Indus Seals and Inscriptions*, ASI Memoirs No. 86 (1987), records Kalibangan's K-1–K-122 catalogue range on printed pp. 298–326. The range is not 122 seals; K-122 is “Miscellaneous — copper objects” (p. 326).
- ASI Memoirs No. 77 (Mahadevan, 1977) documents unique Kalibangan seal 8011, its pink terracotta/boss-back form and raised-seal subtype; the sign list was revised in 1976 after unpublished Lothal/Kalibangan texts were received.
- ZSI 2018–19 and 2020–21 Annual Reports add dated research milestones (14 identified species across three animal classes at the earlier snapshot; then 1,075 specimens/19 species/9 families/6 orders). These remain distinct from the final 2021–22 result.
- PDF text extraction is available but screenshot rendering failed; no plate/image-level review is claimed. Full MASI 98 Early Harappans and Mature Harappan Part I reports remain separate large-PDF access gates.
- All phase states unchanged: Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. No application code, DB, APK or learner-facing VERIFIED content changed.

- Further addendum: KAL-189–KAL-191 record Mahadevan's Appendix §16.2 Kalibangan objects 8123, 8222 and 8401. The possible match between 8222 and B. B. Lal's overlapping-inscription evidence is intentionally left unasserted pending object-number reconciliation. Current total 191 primary Q&A; all NEEDS_REVIEW.


## 2026-11-10 — Kalibangan stratigraphy, trade, seal and chronology expansion

- Current PR #113 branch carries **215 primary AI-authored Q&A drafts (KAL-001–KAL-215)**, 3 corroborative items and 2 ASI photos, all NEEDS_REVIEW; topic NOT COMPLETE.
- New source S16: B. B. Lal, “Kalibangan and the Indus Civilization”, *Essays in Indian Protohistory* (1979), printed pp. 66–94. Added questions on Period I walls/entrance/house masonry and phases; Period II trade objects, sealing impressions, copper/tin sample findings, seal motifs, figurines, writing on pottery/axes, and Lal's Ghaggar-drying hypothesis.
- The 1979 chapter provides uncorrected and MASCA/Clark-corrected radiocarbon ranges with an explicit warning against blind acceptance. Keep source-specific dates separate from Gazetteer estimates pending independent archaeological review.
- Official ASI Part I indexed PDF TOC (searchable record) confirms detailed subchapters for inscribed material and crafts, but large official PDF could not be fetched/read in full. No TOC-only claim is promoted as detailed excavated evidence.
- Full MASI 98 text and visual ASI plate/plan verification remain open. ZSI Occasional Paper 430 remains only a bibliographic lead pending authorized access.
- No phase transition or app/code/data change; Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED.

- Addendum: KAL-215 records a source conflict in cemetery code (B. B. Lal 1979 Fig. 1 says KLB-4; Gazetteer and ASI museum page say KLB-8) and preserves source-specific chronology differences. Pending original plan and radiocarbon-method review; current total 215 primary Q&A, all NEEDS_REVIEW.


## 2026-11-10 — Mahadevan/Pande corpus methodology and current note count

- PR #113 branch now contains **240 primary AI-authored Q&A drafts (KAL-001–KAL-225)**, 3 corroborative items and 2 ASI-hosted images; all remain NEEDS_REVIEW / DRAFTING.
- Mahadevan ASI Memoir No. 77 (1977), pp. 5–6: Kalibangan has 99 inscribed objects in the selected corpus—56 seals, 21 sealings, 20 pottery graffiti and 2 bronze implements; 46 Kalibangan texts came from then-unpublished sources; corpus excludes non-inscribed/illegible objects. These are not the later 1987 K-1–K-122 catalogue count.
- B. M. Pande, *Purātattva* No. 8 (1978), pp. 156–157: documents stratigraphic/spatial methodology for Kalibangan inscriptions, tentative Kalibangan-only signs and the need to study Citadel/Lower City distribution separately.
- All script claims remain source-attributed; the Indus script is not claimed as deciphered. Phase states unchanged.


## 2026-11-10 — NMMA Kalibangan artefacts and earliest ZSI fauna snapshot

- Current PR #113 content branch holds **240 primary AI-authored Q&A drafts (KAL-001–KAL-233)**, 3 corroborative points and 2 ASI photos; all remain NEEDS_REVIEW / NOT COMPLETE.
- S18: ZSI Annual Report 2017–18 p. 45 records approx. 1,400 specimens worked out and 612 identified/registered (6 species, 6 genera, 3 families, 2 orders, Mammalia).
- S19: NMMA Government of India Kalibangan Museum accession records GM-KAM-RJ-775921, 761412, 1393795, 1393288 and 1393832 supply catalogue descriptions of several terracotta bull/buffalo figurines and fragments. Use only with accession ID and provisional-catalogue caveat.
- NMMA landing page declares documented data under correction and subject to validation. Record 761412 has contradictory period/provenance fields; unresolved pending museum register.
- Phase status unchanged; no code/database/APK or learner-facing data changed. Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED.

- Additional NMMA museum records KAL-234–KAL-237 document GM-KAM-RJ-775637 cart, 775897 bird figure, 776047 “birds whistle” and 775543 terracotta cot. Data are provisional catalogue metadata and the NMMA disclaimer remains in force. Current draft total 237 primary Q&A, all NEEDS_REVIEW.

- ZSI Occasional Paper 430 access status updated: the ResearchGate page identifies the 2026 ZSI publication and provides only a “Request full-text” option; no full text was accessible/read and no request was initiated. Treat as a bibliography lead only; current 237 notes do not rely on it.

- Further NMMA records added KAL-238–KAL-240: feeding cup 1392979, terracotta measuring scale 1391780 and possible net-sinker fragment 770761. These are accession-level provisional museum metadata. Kalibangan total is now 240 primary Q&A, all NEEDS_REVIEW.


## 2026-11-10 — ASI Kalibangan TOC audit and chapter reading queue

- Notes PR #113 working branch now has **240 primary Q&A (KAL-001–KAL-240)**, 3 corroborative points and 2 ASI images. All NEEDS_REVIEW; Kalibangan remains DRAFTING / NOT COMPLETE.
- ASI catalogue lists three separate report entries: MASI 98 Early Harappans (2003), Mature Harappan Part I (2015), Part II (2020). The notes now include a contents-only audit mapping MASI 98 Ch. 8–13 and Part I Ch. 5–10 as outstanding reading targets.
- Full MASI 98 and Mature Part I PDFs remain beyond the current reader limit; the TOC only is not treated as archaeological evidence. Part II chapter text is partially reviewed; visual plates/plans remain open.
- Phase status unchanged; no code/live DB/APK change.


## 2026-11-10 — Kalibangan ASI Part II cemetery figure-register follow-up

- PR #113 remains OPEN / DRAFT on `content/kalibangan-full-topic-coverage-asi`; the notes still contain 240 primary AI-authored Q&A, 3 corroborative points and 2 ASI images, all NEEDS_REVIEW.
- ASI Part II Chapter 22's figure register lists Fig. 22.2 KLB-8 cemetery location at p. 1288 and Fig. 22.3 KLB-8 cemetery view at p. 1290. Chapter 23 is Pot Burials; figures also list individual pot-burial plans.
- This is text-index evidence only. Page-image extraction failed; visual check remains open. The KLB-4 label in B. B. Lal 1979 Fig. 1 versus KLB-8 in Gazetteer / ASI Jodhpur Circle / ASI Part II remains a preserved conflict pending original-plan reconciliation.
- Phase states are unchanged: Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. No implementation phase was started or marked complete; no code, live DB or APK changed.


## 2026-11-10 — ASI Part II Chapter 22–23 text increment

- PR #113 branch now carries 264 primary Kalibangan Q&A drafts (KAL-001–KAL-264), 3 corroborative items and 2 ASI photos. The latest 24 items are KAL-241–KAL-264 and cover selected cemetery/pot-burial passages and selected, carefully attributed osteological observations.
- Selected passages were text-read from a same-title Government of India PM Gati Shakti staging-domain rendering to overcome the reader limit; official ASI PDF S6 remains the canonical source. No binary hash comparison or page-image verification was possible; independent page-by-page check remains required.
- Preserved group-size discrepancy: ASI Part II p. 1422 says 6–10 burials/group, secondary Satarupa Bal 2020 (S21) says 8–10. KAL-243 follows ASI provisionally. KLB-4 vs KLB-8 remains open.
- All drafts remain NEEDS_REVIEW. No application code/database/APK/migration changed and no app tests were run. No phase state changed: Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. Ahar-Banas remains NOT STARTED.


## 2026-11-10 — cemetery pottery and individual pot-burial increment

- PR #113 notes now contain 282 primary Q&A drafts (KAL-001–KAL-282), 3 corroborative points and 2 ASI photos. The latest KAL-265–KAL-282 cover select Chapter 23 burial records and Chapter 24 cemetery-pottery observations.
- The Chapter 23 Burial 13 urn inconsistency is explicitly logged: introductory summary p.1430 says no urn; detailed record pp.1444–1445 describes a broken urn. Avoid treating it as settled.
- Text source remains the same-title Government of India PM Gati Shakti staging-domain rendering used as an extraction aid; official ASI PDF S6 is canonical. No hash match or visual plate verification is claimed.
- All drafts NEEDS_REVIEW. No app code, migration, DB, APK or live data changed. Phase states unchanged.


## 2026-11-10 — five-subject master structure and parallel geography Q&A

- Added bilingual [master topic structure](study-notes/MASTER_SUBJECT_TOPIC_STRUCTURE.md) containing all 132 existing canonical concept IDs in the five requested subjects: Rajasthan History 34, Rajasthan Geography 32, Rajasthan Polity & Administration 21, Hindi 24 and English 21. This is the existing catalogue baseline plus a separate proposed gap list, not a claim of complete official syllabus coverage.
- Added 14 Hindi Rajasthan Geography Q&A drafts in `docs/study-notes/rajasthan-geography/initial-source-review.md` using the Rajasthan Government “Rajasthan at a Glance” page. Existing seven migration seed candidates remain separate and NEEDS_REVIEW; no duplicate seed rewrites were done.
- Global content rule recorded: question and answer prose in Hindi across all five subjects. English target words/sentences may appear as examples; explanations/answers remain Hindi.
- No implementation, migration, live database, APK or phase transition. Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED.


## 2026-11-10 — parallel Polity, Hindi and English starter batches

- Added 17 Hindi One-Liner drafts for Rajasthan Polity & Administration in `docs/study-notes/rajasthan-polity-administration/initial-source-review.md`, backed by the Rajasthan Legislative Assembly, RPSC RTI Handbook (updated 12 Dec 2025), e-Committee / Supreme Court of India High Court history, and Rajasthan Third State Finance Commission report. All NEEDS_REVIEW.
- Added 12 Hindi grammar drafts for Hindi → वर्ण एवं वर्णमाला in `docs/study-notes/hindi/initial-source-review.md`, based on Central Hindi Directorate, Ministry of Education, Government of India, *Devanagari Script and Standardization of Hindi Orthography*, revised 2024. Text screenshot retrieval failed due file size; page-image verification is explicitly open.
- Added 14 Hindi-medium drafts for English → Parts of Speech in `docs/study-notes/english/initial-source-review.md`, based on Cambridge Grammar. Question/answer prose is Hindi; only grammar labels/example words remain English. All NEEDS_REVIEW.
- Master structure and notes index now link the first batches. All 132 canonical concept rows remain intact; content batches are only partial subtopic coverage. The current initial notes counts are: Kalibangan 282; Rajasthan Geography 14 new drafts plus 7 old migration candidates; Rajasthan Polity 17; Hindi 12; English 14. No fixed count means completion.
- No app code, DB, migration, APK or learner-visible verified status changed. Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED.


## 2026-11-10 — canonical mapping and table-schema quality correction

- All 57 first-batch questions across Geography (14), Rajasthan Polity (17), Hindi (12) and English (14) now carry the exact stable concept ID for the tested subtopic. Multi-section Geography and Polity tables have consistent column headers for these IDs.
- Corrected English topic mapping: ENG-001–009 → Parts of Speech (9); ENG-010–011 → Tenses (2); ENG-012–014 → Modals (3). The master coverage matrix now shows those separate per-subtopic counts instead of incorrectly placing all 14 under Parts of Speech.
- Corrected the SFC preface locator wording to “प्रस्तावना (Preface)” rather than treating the prefatory Roman page marker as a printed page number.
- All new questions and answers remain in Hindi; English-language words/phrases appear only when they are the subject of the English-language example. All drafts remain NEEDS_REVIEW; no live DB semantic duplicate scan or independent reviewer approval is claimed.
- Current first-batch totals remain Geography 14 + Polity 17 + Hindi 12 + English 14 = 57 new markdown Q&A; Kalibangan remains 282. Seven previous Geography migration seeds remain separate and pending review. No code/database/migration/APK change or phase transition.


## 2026-11-10 — Rajasthan Geography protected-area second batch

- Added RGEO-015–RGEO-029 (15 new Hindi Q&A) under the canonical concept `catalog.rajasthan_geography_climate_and_environment_national_parks_and_sanctuaries`, using the Rajasthan Forest Department's “National Parks and Sanctuaries in Rajasthan” table. The questions cover Mukundara Hills, Band Baretha, Bhensrodgarh, Desert National Park Sanctuary (as labelled in the table), Phulwari ki Naal, Jamwa Ramgarh, Kumbhalgarh, Mount Abu, Tal Chhapar, Sariska, Sitamata, Ramgarh Vishdhari and National Gharial Sanctuary.
- Current Rajasthan Geography markdown total is **29 new Hindi Q&A (RGEO-001–RGEO-029)**, all NEEDS_REVIEW, plus 7 separate older migration seed candidates (Aravalli 1, Thar 1, Luni 2, Banas 1, National Parks/Sanctuaries 2). The old seeds have not been merged into the markdown file or counted as reviewed content.
- Exact/normalized in-file audit after this increment: IDs continuous; 0 normalized duplicate questions; 0 exact normalized Q&A duplicates; each row has a stable concept ID and source locator; all questions/answers under 240 characters. No live DB semantic duplicate scan or independent reviewer check is claimed.
- The master structure, README, roadmap and phase registry/continuity now distinguish the 29 new markdown questions from the 7 older seed candidates. No app code, migration, live DB, APK or learner-visible VERIFIED record changed. Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED.


## 2026-11-10 — English Tenses subtopic expansion

- Added ENG-015–ENG-023 (9 Hindi-question/Hindi-answer Q&A) under canonical concept `catalog.english_grammar_tenses`. Topics include present simple/continuous uses, stative-verb usage, past simple with definite time, present perfect continuity, timetable future use and present tense in future time clauses.
- The previous 14-question English batch is now 23 total: Parts of Speech 9, Tenses 11, Modals 3. All questions/answers remain Hindi; English terms/examples are shown only as the target language content. All remain NEEDS_REVIEW.
- Source references are Cambridge English Grammar Today: Present, Present simple or present continuous, Past simple or present perfect, and Present simple. Cambridge is a grammar reference, not an exam syllabus; RBSE/selected exam applicability must be mapped separately.
- No MCQ generation, app code, database, migrations, APK or learner publication. No phase transition; Phase 6.56 IN_PROGRESS and Phase 6.57 PLANNED.


## 2026-11-10 — consolidated five-subject notes checkpoint

- The canonical master structure covers **132 existing subtopic/concept IDs across 5 subjects and 24 parent topic groups**: Rajasthan History 34; Rajasthan Geography 32; Rajasthan Polity & Administration 21; Hindi 24; English 21. Proposed additional syllabus gaps remain separately listed and are not treated as catalogue entries.
- Current markdown Q&A counts: **Kalibangan 282; Rajasthan Geography 29; Rajasthan Polity 27; Hindi 24; English 23** — total **385 newly drafted Q&A**. Seven older Geography migration seed candidates remain a separate review pool, not added to these markdown counts.
- Hindi is now the question/answer language across all five subject tracks. English examples/target forms remain only where necessary to test English grammar; explanations and answers are Hindi.
- Each newly drafted Q&A row now contains its permanent canonical Concept ID. English entries are split correctly by concept: Parts of Speech 9, Tenses 11, Modals 3. Hindi Sandhi has 12 new Q&A; Rajasthan Polity Lokayukta has 10 new Q&A; English Tenses has 9 new Q&A; Geography protected-area list has 15 new Q&A.
- All questions remain NEEDS_REVIEW. Per-file exact/normalized audits are not a live semantic scan and do not replace independent reviewer approval. Dynamic/current legal facts and official exam syllabus applicability must be checked separately.
- No app code, database, migrations, APK or learner-visible VERIFIED content changed. Phase states remain Phase 6.56 IN_PROGRESS / Phase 6.57 PLANNED; no phase transition or PR merge.


## 2026-11-10 — sequential Kalibangan Chapter 25 continuation

- User direction reaffirmed: **one topic at a time**; complete source coverage, Hindi Q&A, duplicate/fact review and topic checklist before starting another topic. Pause new drafting in Geography, Polity, Hindi and English; retain their current partial drafts without adding parallel batches.
- Added KAL-283–KAL-287 (5 compact Hindi-question/Hindi-answer drafts) from selective text review of ASI Part II Chapter 25 “Small Finds from Cemetery”, printed pp. 1475–1487: Grave 10 copper mirror, bud-shaped faience plumb-bob, Burial 28 shell ear ornament, agate weight and cemetery gold-bead forms. Existing broad copper mirror, faience, shell-bangle, bead and measuring-instrument questions were checked first to avoid obvious repetition.
- Kalibanga now has **287 primary Q&A drafts** (KAL-001–KAL-287), plus 3 separately labelled corroborative items and 2 linked ASI photographs. All remain NEEDS_REVIEW; topic status stays DRAFTING / NOT COMPLETE. The complete multi-subject markdown draft total is now 390 (287 + 29 + 27 + 24 + 23); seven older Geography migration seeds remain separate.
- Chapter 25 text was previously read from a same-title Government of India PM Gati Shakti staging-domain copy as an extraction aid; no binary-hash match to official ASI PDF S6 was made. The canonical source remains the official ASI PDF. The page-image screenshot attempt against the staging copy returned 404, so no plate/image is claimed visually verified. All five new locators and grave/object details require independent re-check against S6.
- The docs-only workflow path was added to .github/workflows/flutter-mobile.yml; on the previous head f0d02f07083af300b72c198f02194bfc58296ce4, Flutter analyze/tests/release APK build and upload all passed. Artifact ID 13745678087 (ai-comp-mobile-android-apk) is available for 14 days. A second build is running for the current notes head 8793c41eb4b5fd8f08c55ee58ae58af9f6c5c278. Backend pytest and API container build passed on f0d02f07083af300b72c198f02194bfc58296ce4; current-head backend run is in progress.
- APK tests the existing Flutter app only. The five new Chapter 25 note drafts are documentation-only and are not in the mobile app, live database or learner-facing verified content. No migrations, app source, production data or learner records changed. PR #113 remains OPEN / DRAFT / UNMERGED; no phase transition. Phase 6.56 remains IN_PROGRESS; Phase 6.57 remains PLANNED.
- Next exact work: complete Kalibanga coverage gaps (MASI 98 and Mature Part I chapters, page/plate check, remaining small finds, seal/faunal/archaeobotanical reconciliation), perform semantic duplicate and independent factual review, verify current exam syllabus applicability, then submit through the existing NEEDS_REVIEW author workflow. Do not start Ahar-Banas or another subject before Kalibanga's acceptance gates are reviewed.


## 2026-11-12 — continuity and Kalibangan integrity audit

- Reconciled the stale PR #113 status against GitHub: PR #113 is merged; current main head observed during this audit is `0ce169c79309932eefc80b101d29d94e9fd24bdb`. The canonical notes file contains 287 primary Q&A drafts (KAL-001–KAL-287), 3 corroborative items and 2 ASI image links.
- Static integrity scan of `docs/study-notes/rajasthan-history/ancient-history/kalibangan.md` (blob `1237c3244a2e9340f1400651492ba98d56975e2b`): 287 rows; IDs continuous and unique; 0 normalized duplicate question stems; 0 normalized duplicate Q&A pairs; 0 missing evidence cells; 0 malformed table rows.
- Scope limitation: this scan does not check facts against the primary reports, compare against live PostgreSQL, detect semantic/concept-level duplicates across files/database, approve official exam applicability, or grant image reuse rights. All 287 drafts remain NEEDS_REVIEW; topic remains DRAFTING / NOT COMPLETE.
- No application code, database, migrations, APK, learner data or phase acceptance gate changed. Historical research blocker remains: full ASI MASI 98 and Mature Harappan Part I chapter review and page-image/plate verification are open; KLB-4/KLB-8 and other source conflicts must remain explicit until reconciled.
- Phase statuses unchanged: Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. Do not start Phase 6.57 or Ahar-Banas before the current topic and prerequisite gates are independently accepted.

**PR #113 exact-head validation evidence (2026-11-10):** Backend workflow [42781714817](https://github.com/snchat78-svg/AI-COMP/actions/runs/42781714817) passed **645 tests, 14 warnings**, and the API container build. Flutter workflow [42781715151](https://github.com/snchat78-svg/AI-COMP/actions/runs/42781715151) passed `flutter analyze`, **19 Flutter tests**, release-mode APK build, artifact verification and upload. Artifact `ai-comp-mobile-android-apk`, ID `13747255331`, ZIP SHA-256 `2ab38f35bcd9d094f70ac96587fcc5de54b7c9b74fc0ded7602cc8d508846d4f`; expiry 2026-11-24. CI used a CI-only Firebase placeholder because the Firebase secret was unavailable; this proves build/test packaging, not live Firebase authentication or device/API E2E. APK remains a debug-signed test build, not a production release.

## 2026-11-12 — single-topic hierarchy and Kalibanga architecture continuation (content branch)

- Review branch: `content/kalibangan-single-topic-hierarchy-structure`; based on the latest observed mainline after PR #114. This work is not merged yet and does not change the canonical mainline phase status.
- The Kalibanga file now contains 304 primary Hindi Q&A drafts (KAL-001–KAL-304): 287 merged in PR #113 plus 17 architecture/urban-planning candidates KAL-288–KAL-304. An internal index groups all questions under 11 subtopics while keeping one canonical topic ID, `catalog.rajasthan_history_ancient_history_kalibangan`.
- The initial 17-question batch is under “नगर-योजना, किलेबंदी, आवास और जल-निकासी” and use ASI Part I “General Features of Structures”, printed p. 130 (S22). The PDF page image has not been independently verified; all new entries remain NEEDS_REVIEW.
- Organization policy is recorded in `docs/study-notes/MASTER_SUBJECT_TOPIC_STRUCTURE.md`: do not split one main topic into scattered main topics; dynasty subtopics contain the rulers' complete chronological histories; jewellery remains one parent topic with nested types/materials/techniques/region subtopics. Question rows are not duplicated for cross-references.
- Static note-file integrity checks on the branch: 304 Q&A rows, KAL-001–KAL-304 continuous and unique, no normalized in-file duplicate question stems or Q&A pairs, and no empty question/answer/evidence cells. The internal 11-subtopic index references all 304 IDs exactly once (0 missing, 0 repeated). Table shape has two supported schemas (287 existing four-column rows and 17 five-column priority rows); schema-aware validation found no malformed rows. No live PostgreSQL semantic duplicate scan or independent factual review is claimed.
- Phase states remain unchanged: Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. Ahar-Banas remains NOT STARTED. No app code, migrations, live DB, learner-visible VERIFIED data or APK changed.


- **2026-11-12 latest subtopic increment:** KAL-301–KAL-304 adds four Hindi One-Liners from the same ASI Part I printed p. 130: brick-bond clay colour/waterlogging, successive road-level reconstruction phases, incised floor tiles and street-side doorways opening into courtyards. These remain inside the existing Kalibanga architecture subtopic; no new topic was created. Branch total is now 304 (KAL-001–KAL-304), all NEEDS_REVIEW. No phase transition or application/database changes.

## 2026-11-18 — ASI Part I architecture coverage extension and Flutter CI reproducibility

- Continued only the existing Kalibanga architecture/urban-planning subtopic; no new main topic or Ahar-Banas content was started.
- Added KAL-305–KAL-311 (7 Hindi One-Liners) from ASI Part I “General Features of Structures”, printed pp. 130–131: brickwork uniformity/finish, probable flat timber wattle-and-daub roofs, four Phase-IX road levels, unpaved earlier-phase roads, fender posts protecting house walls, a cautiously attributed large-house interpretation, and the report's low-rainfall inference from the absence of elaborate street drainage.
- Review-branch total: 311 primary Q&A (KAL-001–KAL-311). All are AI-authored study-note drafts and remain NEEDS_REVIEW. The internal 11-subtopic index assigns each ID once. No PYQ status or learner VERIFIED status is claimed.
- Official ASI PDF text was checked; page-image screenshot rendering and binary download failed due the PDF size exceeding the available inspection limit. Original page/figure visual review remains outstanding.
- CI diagnosis: PR #115's Flutter job installed Flutter 3.50.0 because the workflow used an unpinned stable channel. Ten deprecated_member_use infos for package:flutter/material.dart caused flutter analyze to exit 1 before tests/APK. The previous green run used Flutter 3.47.9. Pin CI to that known-green SDK for reproducibility; plan a separate Flutter 3.50+ migration before upgrading the pinned toolchain. No app Dart source changes are made in this content branch.
- Phase states unchanged: Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. No live DB, migration, learner record or APK changed in this content increment.


## 2026-11-18 — book-aligned topic hierarchy and APK evidence

- User's supplied Table of Contents establishes book Chapter 2 “राजस्थान के प्राचीन सभ्यता स्थल” (p.145; question exercise p.148; Chapter 3 starts p.150) as the current parent topic.
- Kalibanga (311 KAL drafts) and Ahar-Banas (20 AHB drafts) are child-sites in one parent file, not separate main chapters. Ganeshwar-Jodhpura and Bairat remain to be covered inside that same parent. This supersedes earlier site-by-site instruction not to start Ahar-Banas before independent Kalibanga completion.
- All 331 Q&A remain NEEDS_REVIEW. The original ASI page/plate image review and independent factual review remain outstanding.
- Current-head CI for commit c2ff0607a19ca1bef2ec23d006838edbaf97d3de: backend 645 tests and API container build passed; Flutter analyze, 19 mobile tests, release APK build, verification and artifact upload passed using pinned Flutter 3.47.9. Artifact ID 14401031754, SHA-256 cbbd170efaf5efa5895a89b90e73e707883db2c7eb72d6ba854c6fa12d3e46af, expiry 2026-12-02. This is a CI test APK, not live Firebase/device/API E2E evidence.
- Phase states unchanged: Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED.


## 2026-11-18 — Chapter 2 Ganeshwar and Bairat high-yield drafts

- Added 18 GJ and 9 BRT Hindi study-note drafts to the single parent chapter 2 file. Chapter total now 358 Q&A: KAL 311 + AHB 20 + GJ 18 + BRT 9. All remain NEEDS_REVIEW.
- S25: ASI *Indian Archaeology 1981–82 — A Review*, Ganeshwar excavation, printed pp.61–62. S26: ASI Jaipur Circle Inventory (2006), Bairat entry 107, printed p.143. S27: PMML Ashokan-inscription study.
- Page-image screenshot attempts timed out; independent visual review remains open. Phase statuses unchanged.


## 2026-11-18 — Phase 6.56 parent-chapter mobile navigation increment

- Added Flutter parent grouping: main chapter uses the concept `topic` label; expandable children use `subtopic` labels. Child taps preserve canonical concept IDs and open the existing topic detail (verified One-Liner / Previous Year tabs).
- Added idempotent migration 0028 to group the four Chapter-2 ancient-site concepts under “राजस्थान के प्राचीन सभ्यता स्थल” with Hindi child labels; updated the coverage CSV rows while retaining exam-syllabus review status and live DB counts as NOT_QUERIED.
- Added widget test coverage for KAL/AHB/GJ/BRT as four children of one parent and adjusted topic search count assertion. Existing detail tabs and API calls remain unchanged.
- Migration is repository-only and not applied to production. Phase 6.56 remains IN_PROGRESS pending CI, exact-host mobile verification and separate official exam-syllabus gates.


## 2026-11-19 — Phase 6.56 dashboard and Study Library UX continuation

- Previous Phase 6.56 book-chapter question-bank navigation merged in PR #115. Its exact-head CI passed: backend 645 tests + API container, Flutter 20 tests + release APK verification/upload.
- Current continuation branch: `feature/phase-6-59-dashboard-study-library-ux`.
- Dashboard redesign adds a clear welcome/status hero, one-tap Study Library entry, subject selection, parent-chapter → child-site navigation entry, progress cards, and a consolidated practice-test area.
- Subject selection is shared between Study Library and Practice Test. The existing topic API, concept IDs, Q&A detail tabs, Previous Year tabs, auth and session flows are preserved.
- API settings move into an expandable panel: open before connection, collapsed after successful connection. Access token remains memory-only.
- Tests are being extended for the dashboard structure and disabled/offline actions. Current branch must pass complete backend + Flutter checks and produce a verified release APK before Phase 6.56 can be marked complete.
- No live database migration or production deployment is performed by this dashboard-only increment.


## 2026-11-19 — PR #116 dashboard UX merged; Chapter 2 content continues

- PR [#116](https://github.com/snchat78-svg/AI-COMP/pull/116) merged to `main` at merge commit `0b443c4fe23e9a02c30caba5b3e2a024ab8a76cc`; tested head `60d9e005270a3680a55d90e75d784b015ef327cc`.
- Exact-head backend workflow [44481603479](https://github.com/snchat78-svg/AI-COMP/actions/runs/44481603479) passed 645 tests and API container build. Flutter workflow [44481603497](https://github.com/snchat78-svg/AI-COMP/actions/runs/44481603497) passed Flutter analyze, mobile tests, release APK build, artifact verification and upload.
- Android test APK artifact [14509430730](https://github.com/snchat78-svg/AI-COMP/actions/runs/44481603497/artifacts/14509430730), SHA-256 `74344b7faf0b2895df17de7293156984c2708379278244eb70d59323ec937908`, expires 2026-12-03. CI artifact only; no live Firebase/device/API E2E claim.
- Dashboard UX now has a prominent Study Library entry, shared subject selection with Practice Test, parent-chapter → child-site navigation and expandable API settings. The access token remains memory-only.
- This closes the dashboard UI slice, not Phase 6.56 overall. Phase 6.56 remains IN_PROGRESS because official source bytes/hash, full reviewed exam syllabus inventory, complete concept applicability review, controlled production migrations, and authentic-data mobile E2E remain outstanding. Phase 6.57 remains PLANNED and must not be represented as started until those gates pass.
- In parallel, the next content slice remains inside the same book Chapter 2 parent “राजस्थान के प्राचीन सभ्यता स्थल”; Matsya Janapada has been added as child 5 with 10 Hindi AI-authored drafts MTS-001–MTS-010. All are NEEDS_REVIEW; no official syllabus applicability or live DB count is claimed.
- Current content branch: `content/chapter-2-matsya-janapada-high-yield`; proposed changes are subject to PR review and exact-head CI. Do not start book Chapter 3 until Chapter 2's confirmed children receive bounded high-yield coverage, source review and duplicate audit.


## 2026-11-19 — Matsya Janapada content slice merged; Phase 6.56 still active

- PR #117 merged to main at `aad6d2d1883282629cc3780ee7bcb517d09e4c5b`. It adds Matsya Janapada as child 5 under the active Chapter 2 parent and registers 10 Hindi AI-authored drafts MTS-001–MTS-010 in the chapter notes and coverage ledger.
- Chapter 2 count: 368 AI-authored drafts (KAL 311 + AHB 20 + GJ 18 + BRT 9 + MTS 10). All remain NEEDS_REVIEW; static audit found 10 sequential MTS IDs, no duplicate normalized MTS question stems, no duplicate IDs among the 368 chapter rows, and evidence locators on all 10 MTS rows.
- Sources are explicitly attributed: Rajasthan Board *History and Culture of Rajasthan*, Class X, Chapter 1, printed p.7 (S28); S. M. Ali, *The Geography of the Puranas*, Chapter X, printed p.137 (S29). Preserve their differing approximate boundary descriptions; do not present epic narrative as archaeological proof. These are source-backed drafts, not PYQs or approved syllabus content.
- Phase 6.56 remains IN_PROGRESS; Phase 6.57 remains PLANNED; Phase 6.58 remains BLOCKED. No phase transition is claimed. The RSSB official PDF candidate URL still requires actual byte retrieval, issuer/version confirmation, SHA-256 and complete syllabus inventory/review. No named RSSB profile is seeded.
- Current dashboard increment PR #116 is already merged with backend 645 tests, Flutter analyze/tests and APK artifact evidence recorded above.
- Next bounded work: close the Matsya draft review gap using primary/official source checks and the user's exact book pages 145–149, then run Chapter 2-wide duplicate/coverage review. Do not add an unconfirmed sixth child-site or move to Chapter 3 until those checks pass. In parallel, continue Phase 6.56 only through approved source retrieval and reviewed syllabus inventory; do not use a secondary transcription as official evidence.


## 2026-11-19 — Chapter 2 integrity audit and Matsya source-text cross-check

- Static parse of the parent Chapter-2 notes found 368 question rows across five current children: KAL 311, AHB 20, GJ 18, BRT 9 and MTS 10. All 368 IDs are unique and sequential within their child; no blank question/answer or missing/non-standard evidence locator was found; exact normalized-stem duplicate groups: 0.
- A token-similarity triage produced three human-review pairs (KAL-007/008, KAL-009/010, KAL-021/022). They differ by cultural phase/period or mound identity and are not auto-labelled duplicates. Semantic duplication remains a human-review task.
- The 10 Matsya drafts were cross-checked against searchable text of S28 (official RBSE Class X *History and Culture of Rajasthan*) and S29 (S. M. Ali, *The Geography of the Purāṇas*, printed p.137). The source-attributed facts in MTS-001–010 are represented in those cited passages. Preserve differing boundary reconstructions; epic references remain literary tradition.
- PDF page-image inspection failed due timeout/size constraints. The user's exact textbook pp.145–149 were not available, so the placement of Matsya under this specific book Chapter 2 is still unconfirmed. Do not add/remove child sites or start Chapter 3 until those pages are checked.
- This is a static integrity/source-text audit only: all 368 items remain NEEDS_REVIEW; no PYQ, exam-approved, live DB or learner VERIFIED claim is made. Full audit: `docs/reviews/CHAPTER_2_STATIC_AUDIT_2026-11-19.md`.
- Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED. No Phase 6.57 transition is claimed.


## 2026-11-20 — हिंदी प्रश्न-बैंक और शून्य One-Liner की जाँच

- Learner API केवल `verification_status='VERIFIED'` प्रश्न लौटाती है। अध्याय 2 के 368 हिंदी Q&A Git notes में हैं, database में अपने-आप seed नहीं होते; मौजूदा migration 0022 केवल 10 `NEEDS_REVIEW` candidates डालती है।
- Render workspace में API सेवा live है; उसी workspace में Render-managed PostgreSQL नहीं मिला। External DB संभव है; live counts/migration status सत्यापित नहीं हैं।
- Migration 0029 सभी 14 subjects, 61 parent topic groups और catalogue के सभी English child-topic labels को हिंदी में बदलती है, canonical concept IDs स्थिर रखती है और पाँच Chapter-2 children को “राजस्थान के प्राचीन सभ्यता स्थल” में रखती है।
- Mobile Question Bank navigation, search, empty/error states, Q&A labels और previous-paper UI labels हिंदी किए गए हैं।
- कोई draft VERIFIED नहीं किया गया। Independent source-by-source reviewer audit अभी आवश्यक है।
- Phase 6.56 `IN_PROGRESS`; Phase 6.57 `PLANNED`; Phase 6.58 `BLOCKED` ही रहेंगे।


## 2026-11-20 — APK zero-count remediation: Chapter 2 drafts imported into a separate review lane

- User's APK screenshot showed the Rajasthan History subject catalogue loading (34/34 child topics, 7 parent groups) but 0 **VERIFIED** One-Liners.
- Confirmed root cause: the learner One-Liner endpoint was deliberately hard-coded to `verified_only=True`; the 368 AI-authored Chapter-2 rows were only in the Git study-note file and had not been inserted into PostgreSQL.
- Re-parsed the source-of-record `docs/study-notes/rajasthan-history/ancient-history/ancient-civilization-sites.md`: 368 complete Q&A rows, 368 unique draft references, no blank question/answer/evidence fields: KAL 311, AHB 20, GJ 18, BRT 9, MTS 10.
- Added migration `0030_import_chapter_2_hindi_draft_one_liners.sql` with all 368 rows mapped to their existing canonical concept IDs. IDs retain their draft references (`ch2_KAL-001` etc.); each row uses Hindi, source URL/evidence locator, `NEEDS_REVIEW`, NULL reviewed_at and conflict-safe insertion. The content hashes were checked against the established `TopicOneLinerQA.content_hash` separator convention and the existing seed's known hash.
- Added a pending-only query mode in the Postgres repository and a separately authenticated learner endpoint `GET /api/v1/learners/{learner_id}/question-bank/pending-one-liners`. The original `/one-liners` endpoint still returns only `VERIFIED` items. Topic counts now expose verified and pending quantities separately.
- Flutter now loads verified and pending lists separately; the One-Liner tab visibly labels pending rows **AI मसौदा — समीक्षा बाकी**, shows their source locator as unchecked evidence, and keeps previous-paper questions in their independent tab. Parent/child subject summaries show pending counts separately.
- Added backend repository/API tests and Flutter API/widget tests for the pending lane and status label. CI and live database apply are still pending on the current PR head.
- No row is automatically marked `VERIFIED`; all 368 remain review-pending until an independent reviewer checks the exact cited source and answer and writes a review audit.
- Render workspace inspection previously found the API web service but no Render-managed PostgreSQL; external PostgreSQL remains possible. The controlled manual migration workflow must run against the actual configured DB before claiming live import.
- Phase 6.56 remains `IN_PROGRESS`; Phase 6.57 remains `PLANNED`; Phase 6.58 remains `BLOCKED`. Next: pass backend/Flutter CI, merge and deploy, apply migrations 0029/0030 through the controlled workflow, then verify pending/verified counts in the authenticated APK.


## 2026-11-20 — Offline Chapter 2 draft fallback

- Added `apps/mobile/assets/question_bank/rajasthan_history_chapter_2_drafts.json`, generated from the exact 368 rows in database migration 0030/source-of-record. Counts: KAL 311, AHB 20, GJ 18, BRT 9, MTS 10. All carry `NEEDS_REVIEW` and Hindi language code.
- Registered the JSON asset in Flutter `pubspec.yaml`; added `LocalQuestionBankDrafts` with a cached loader, concept-specific queries, total count 368 and five stable per-concept counts.
- The mobile One-Liner screen now loads the server pending lane and the bundled local copy, merges by stable `one_liner_id`, prefers the server representation for duplicates, and fills any missing rows from the APK asset. Sorting by stable source ID gives consistent pagination.
- When the server returns zero rows or the pending endpoint is temporarily unavailable, the local copy still displays with the exact **AI मसौदा — समीक्षा बाकी** label and an explanatory local-copy banner. It never becomes VERIFIED and is never shown as a PYQ.
- Subject, parent chapter and child-topic pending counts use the greater of the live API count and the known bundled local count, so the screenshot's zero pending indicator is corrected even before migration 0030 is live.
- Added tests for 368 asset records, all five group counts, unique IDs, NEEDS_REVIEW-only status, and the screen rendering KAL-001 when the server pending endpoint returns 503. Flutter CI must pass before this offline increment is merged.
- Migration 0030 is still required to synchronize draft content to PostgreSQL and make it available across devices. The bundled fallback guarantees this APK can show the 368 Chapter 2 drafts without waiting for that DB write.
- Phase 6.56 remains `IN_PROGRESS`; 6.57 `PLANNED`; 6.58 `BLOCKED`.


## 2026-11-22 — हिंदी-प्रथम प्रश्न batch 1 और अनिवार्य APK gate

- Chapter-2 के पूरे 368 Hindi Q&A पर lexical audit ने प्रारम्भ में 292 प्रश्नों और 254 उत्तरों में Latin-script terms पाए। यह heuristic scan था; proper names, technical terms और fixed site identifiers को अलग-अलग संभालना आवश्यक था।
- KAL-001–KAL-060 का Hindi-first rewrite पूरा हुआ। अब इन 60 प्रश्नों/उत्तर pairs के prose में KLB fixed identifiers (KLB-I, KLB-II, KLB-1 आदि) को छोड़कर कोई Latin-script word नहीं है। स्रोत-आधारित अर्थ, तिथियाँ, माप और evidence columns सुरक्षित रखे गए। 368 में से 252 प्रश्नों और 211 उत्तरों में अभी भी अन्य Latin-script terms हैं; शेष batches लंबित हैं।
- Audit report: `docs/reviews/CHAPTER_2_HINDI_LANGUAGE_AUDIT_2026-11-22.md`. Regression tests first 60 Hindi rows, site-code preservation और Phase-file-to-APK CI triggers को enforce करते हैं।
- Updated `.github/workflows/flutter-mobile.yml`: Phase 6.56 docs, study notes, coverage ledger और DB migrations के push/PR changes भी Flutter release workflow चलाते हैं। Real Firebase config अब distributable APK artifact के लिए required है; analyze, tests, release build, verify और upload सभी gates हैं।
- कोई draft VERIFIED/PYQ नहीं किया गया। सभी 368 question drafts review-pending रहते हैं।
- Next bounded content batch: KAL-061–KAL-120 Hindi-first rewrite. Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED.
- **APK rule:** every merged content/phase/database increment must have a matching successful main-branch Flutter release run and a verified `ai-comp-mobile-android-apk` artifact. A PR-only build does not replace this main-head artifact check.


## 2026-11-22 — कालीबंगा हिंदी-प्रथम बैच 2 (KAL-061–KAL-120)

- Phase 6.56 के भीतर अगला सीमित भाषा-सुधार बैच पूरा: KAL-061 से KAL-120 तक 60 प्रश्न और 60 उत्तरों को हिंदी-प्रथम रूप दिया गया।
- प्रश्न/उत्तर के अंग्रेज़ी सामान्य पदों को हिंदी में बदला; स्थिर पुरातात्त्विक स्थल-संकेतांक और स्रोत-साक्ष्य/पृष्ठ-लोकेटर सुरक्षित रखे। श्रेणी A–F जैसे स्रोत-निर्धारित वर्ग संकेत सुरक्षित हैं।
- अर्थ, संख्याएँ, माप, स्रोत attribution और सावधानी-सूचनाएँ नहीं बदली गईं; यह भाषा-सुधार है, स्वतंत्र तथ्य-जाँच या परीक्षा-पाठ्यक्रम स्वीकृति नहीं।
- सभी 60 प्रश्न NEEDS_REVIEW ही हैं; कोई VERIFIED/PYQ promotion नहीं।
- Batch 2 lexical audit: 60/60 प्रश्न और 60/60 उत्तरों में देवनागरी prose; केवल स्थिर वर्ग-संकेत A–F को अपवाद रखा गया। Audit report: `docs/reviews/CHAPTER_2_HINDI_LANGUAGE_AUDIT_2026-11-22.md` में batch 2 section जोड़ा गया।
- कुल कालीबंगा हिंदी-प्रथम पूर्ण: KAL-001–KAL-120 (120 प्रश्न/उत्तर pairs)। शेष Chapter 2 rows पर काम लंबित है।
- अगला सीमित बैच: KAL-121–KAL-180।
- Phase 6.56 अभी IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED।
- APK gate अपरिवर्तित: हर merge के बाद main-branch Flutter analyze, mobile tests, release APK build, artifact verification और upload सभी पास तथा artifact मौजूद होना अनिवार्य।


## 2026-11-22 — कालीबंगा हिंदी-प्रथम बैच 3 (KAL-121–KAL-180)

- Phase 6.56 के भीतर KAL-121 से KAL-180 तक 60 अतिरिक्त प्रश्न/उत्तर जोड़े नहीं गए; मौजूदा स्रोत-पंक्तियों का अर्थ-सुरक्षित हिंदी-प्रथम रूपांतरण किया गया।
- संग्रहालय-सूची, पत्थर के औज़ार, हाथीदाँत/हड्डी की वस्तुएँ, हड़प्पाई लिपि-अध्ययन, प्राणी-अस्थि अध्ययन और पुरावनस्पति साक्ष्य से जुड़े प्रश्नों में अंग्रेज़ी सामान्य पदों को हिंदी किया।
- स्रोत-साक्ष्य, पृष्ठ-लोकेटर, संख्याएँ, मापन, व्याख्यात्मक सावधानियाँ तथा स्थिर identifiers (KLB site IDs, catalogue K-IDs) सुरक्षित रखे।
- वही 60 प्रश्न/उत्तर SQL migration 0030 और Flutter offline JSON asset में भी sync किए गए। Migration content hashes को repository की normalized-question + literal backslash-n + normalized-answer convention से पुनर्गणित किया और पुराने migration hash convention से मिलाया।
- Integrity: 60/60 Markdown↔SQL↔APK asset records match; 60/60 rows NEEDS_REVIEW; कोई row VERIFIED/PYQ नहीं।
- Hindi lexical audit: KAL-001–KAL-180 के 180/180 प्रश्न और उत्तरों में देवनागरी prose है; स्थिर KLB/K catalogue IDs तथा A–F source class markers ही exception हैं। Scan report इसी audit file में दर्ज।
- Regression tests अब पहले 180 कालीबंगा rows के Hindi-first स्वरूप और batch 3 के Markdown/SQL/offline-asset parity तथा content hashes जाँचते हैं।
- कुल कालीबंगा हिंदी-प्रथम पूर्ण: KAL-001–KAL-180 (180/311 pairs)। अगला सीमित बैच: KAL-181–KAL-240।
- Phase 6.56 अभी IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED।
- APK नियम: PR validation के बाद merge पर main-branch Flutter analyze, mobile tests, release APK, verify और artifact upload सभी सफल होना चाहिए; main APK artifact सत्यापित किए बिना increment को user-ready न कहें।


## 2026-11-22 — Screenshot diagnosis and Smart Dashboard continuation (issue #124)

- The latest user APK screenshot shows 34/34 child topics, 7 parent groups, 0 VERIFIED and 368 review-pending. The code/docs diagnosis confirms this is the intended publication boundary: Chapter-2 AI-authored candidates are `NEEDS_REVIEW`; learner verified reads return only independently approved records. Pending rows have a separate learner lane/local APK fallback. Do not mark drafts VERIFIED/PYQ to make the count look nonzero.
- Chapter-2 candidate counts: KAL 311, AHB 20, GJ 18, BRT 9, MTS 10 (368 total). PR #123 merged at `a3900af50fd5eb8dc13b8db335fc86c911bfe071`; KAL-001–KAL-180 are Hindi-first and synchronized across canonical notes, SQL migration 0030 and APK offline asset. All remain NEEDS_REVIEW.
- Opened issue [#124](https://github.com/snchat78-svg/AI-COMP/issues/124) for independent reviewer acceptance, count reconciliation, Hindi-first Smart Dashboard/Question Bank redesign, and content continuation. See [screenshot diagnosis and dashboard work record](PHASE_6_56_SCREENSHOT_DIAGNOSIS_AND_SMART_DASHBOARD.md).
- Next bounded content slice: KAL-181–KAL-240 with exact Markdown/SQL/offline-asset parity and regression tests. Dashboard must clearly separate VERIFIED, AI draft/review-pending, PYQ and generated practice; show meaningful topic coverage/progress without equating catalogue rows with completion.
- Main-branch APK artifact after PR #123 was not established by the commit-workflow lookup in this session; require main Actions run + artifact ID/SHA before calling APK ready. Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. No phase transition or bulk verification is claimed.


## 2026-11-22 — User-approved no-reinstall content sync requirement

The user approved a content-first update model so newly published questions/content reach the installed APK without repeated APK downloads. Add this as a required Phase 6.56 product requirement (implementation/acceptance still pending):

- **Cloud content source:** published question-bank content, answers, explanations, topic catalogue and practice sets are served by authenticated/versioned API endpoints; the APK is not the source of truth for future content.
- **Automatic sync:** on app launch/resume and when the learner opens a relevant subject/topic, check a lightweight content revision/manifest; fetch only changed records (delta sync), not the entire bank.
- **Background refresh:** refresh published content in the background when network/connectivity and platform lifecycle permit; show last-sync state and retry safely. Do not promise instant push delivery while the app is closed; use polling/next-open sync unless a separately configured push channel is added.
- **Offline-first:** persist downloaded content in the local database/cache; previously synced questions remain usable offline. Queue safe learner progress locally and reconcile idempotently when online.
- **Publication safety:** only server-published content is synced as published. NEEDS_REVIEW drafts remain clearly labelled and are never silently promoted to VERIFIED or PYQ. Keep source/evidence, language, topic IDs, content revision and status with each record.
- **Compatibility:** content schema/API changes must remain backward-compatible with supported APK versions; if a mandatory app-code change is needed, clearly indicate that a Play Store/APK update is required. Content updates alone must not require reinstall.
- **Verification:** test first install, existing APK upgrade path, delta update, duplicate/idempotent sync, offline read, reconnect/retry, auth expiry, empty update and rollback/corrupt payload handling. Record backend + Flutter CI and exact main-branch APK artifact after merged app-code changes.

This requirement is accepted by the user but is NOT implemented or verified merely by this roadmap entry. Phase 6.56 stays IN_PROGRESS; 6.57 stays PLANNED; 6.58 stays BLOCKED. Preserve current review/PYQ boundaries.


## 2026-11-22 — Automatic content sync implementation slice 1 (manifest API)

**Status: IN_PROGRESS — design scoped; code and tests pending in branch `phase-6-56-content-manifest-api`.**

- Reuse the existing Firebase-authenticated learner API and configured `question_bank_connection_factory`; do not add another authentication system or database connection lifecycle.
- Add read-only endpoint `GET /api/v1/learners/{learner_id}/question-bank/content-manifest`.
- The manifest will provide a deterministic revision derived from the canonical `concepts` catalogue and the **VERIFIED-only** `question_bank_one_liners` publication set, plus aggregate concept/verified/pending counts. Pending drafts are represented only as a count and are never included in the published-content revision or silently promoted.
- No migration is intended for this first slice: derive the manifest from existing `concepts` and `question_bank_one_liners` data and existing `updated_at`/`content_hash` fields.
- Add regression coverage for authenticated access, learner-scope rejection, fail-closed unconfigured DB, deterministic revision, revision changes when catalogue/published question content changes, and exclusion of NEEDS_REVIEW/DRAFT rows from published revision.
- Add a typed Flutter manifest model and authenticated API client reader; verify the route, bearer token and parsed revision/count fields.
- This slice includes the server-side revision contract and a typed Flutter manifest model/API reader with bearer-authenticated client coverage. It does not yet compare or persist revisions, download changed records, perform background refresh, or maintain a downloaded-content cache. The next dependent slice adds automatic manifest comparison, authenticated delta retrieval, persisted local revision and offline-safe cache. Do not claim the installed APK auto-updates until those parts and real API/device E2E are accepted.
- Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. Preserve all prior content verification and APK release gates.

## 2026-11-22 — User directive: Rajasthan-first strict content sequence

The user has explicitly ordered that **all Rajasthan content must be completed before Indian GK begins**. This directive supersedes the earlier parallel subject queue. Current content lane stays Phase 6.56 IN_PROGRESS; no new numbered software phase is implied by this curriculum reorder.

- Sequence: Rajasthan History → Rajasthan Geography → Rajasthan Polity & Administration → Rajasthan Art & Culture → Rajasthan Economy → remaining Rajasthan-specific areas/current affairs → Rajasthan acceptance gate → Indian GK (History, Geography, Polity, Economy, Science/Technology, Art/Culture, national current affairs) → Hindi → English → Mathematics → Reasoning → Computer Awareness.
- Rajasthan is not complete merely because the catalogue has concept rows or draft question counts. Each applicable topic requires source-backed high-yield coverage, duplicate audit, independent-review status and exam-syllabus mapping where available. Preserve NEEDS_REVIEW for AI drafts.
- Immediate active topic remains Rajasthan History book Chapter 2 “राजस्थान के प्राचीन सभ्यता स्थल” in its canonical parent file; existing 368 Q&A candidates are not a verified/complete topic. Finish this parent topic before Chapter 3 and follow the supplied book sequence. Do not begin Indian History/Indus Valley now.
- Learner-facing hierarchy: one main topic card contains its subtopic sections and all important one-liners; Hindi Q&A wording for every subject, with only essential English terms/examples retained in English subject.
- The full sequence and acceptance criteria are recorded in the topic-wise roadmap and study-notes README.

## 2026-11-22 — नवीनतम content स्थिति (PR #126 branch पर; main में अभी merged नहीं)

- User-directed main unit: पूरा पुस्तक-अध्याय/parent topic; उसके सभी child-sites और subtopics एक hierarchy में। Chapter acceptance से पहले अगला main chapter नहीं।
- Active content unit: Rajasthan History Chapter 2 “राजस्थान के प्राचीन सभ्यता स्थल”; 368 candidate drafts across KAL/AHB/GJ/BRT/MTS, all NEEDS_REVIEW.
- KAL-001–KAL-240 Hindi-first; batch KAL-181–KAL-240 synchronized across canonical Markdown, migration 0030, and Flutter offline JSON; content hashes recomputed; branch-side lexical scan passed; parity/language regression tests extended.
- This is not independent fact verification, official syllabus mapping, live DB migration application, or learner publication. Chapter 2 remains IN_PROGRESS.
- Phase states unchanged: Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. Do not mark a phase complete or build-ready until exact-head CI, required deployment/database checks and APK artifact gates pass.


## 2026-11-23 — Latest Chapter 2 and review-status checkpoint

- Current canonical Chapter 2 inventory reconciled to 376 rows: KAL 311, AHB 26, GJ 18, BRT 11 and MTS 10. The earlier 368 figures in prior dated records are historical snapshots.
- Markdown, migration 0030 and offline JSON contain 376/376 matching IDs and Q&A values; exact normalized duplicate stems/pairs: 0. The full 376 learner-facing Q&A text passes the Hindi-first lexical check.
- User states they have checked the questions. No row is marked VERIFIED in this checkpoint: formal review audit events have not been submitted/confirmed through the protected independent-review endpoint.
- Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. Active parent topic remains Rajasthan History Chapter 2. Do not advance to Chapter 3 until source/page verification, official syllabus mapping, independent review and coverage acceptance are closed.


## 2026-11-26 — Rajasthan History Chapter 2: Ahar-Banas content batch AHB-027–032

- Resumed inside the existing Chapter 2 parent topic; no new main topic, concept taxonomy or question table was created. Six additional Hindi-first AI-authored Q&A items AHB-027–AHB-032 were added under the existing canonical Ahar-Banas concept.
- High-yield scope: copper-smelting/heating fire installations described at Ahar/Balathal, Balathal pottery kilns, source-specific Ahar ceramic sub-phases/dates, Phase Ic ceramic traits, and middle/late Ahar-Banas settlement/pottery characteristics.
- Sources: S30, Shinde/Possehl/Sinha-Deshpande, *Puratattva* 32 (2001–02), printed pp. 7–8; S31, Debasri Dasgupta, *Puratattva* 35 (2004–05), printed pp. 103–104. Their IGNCA-hosted scans were text-retrieved. Page-image screenshot attempts failed at the runtime file-size limit; visual inspection is explicitly outstanding and chronology/interpretation remains source-attributed.
- Canonical note now registers 32 AHB rows. New migration `0031_phase_6_56_ahar_banas_one_liners_027_032.sql` adds the six records to the existing `question_bank_one_liners` store with `hi`, source/evidence, `NEEDS_REVIEW`, `reviewed_at=NULL`, and conflict-safe insertion. Migration has not been confirmed applied to a live database.
- Flutter offline JSON now contains 382 rows total; `LocalQuestionBankDrafts` AHB count updated to 32. The chapter-wide expected distribution is KAL 311 + AHB 32 + GJ 18 + BRT 11 + MTS 10 = 382.
- Updated content coverage CSV: AHB seed candidates 32, status PENDING_INDEPENDENT_REVIEW; live DB remains NOT_QUERIED. Updated regression tests for migration 0030+0032 parity, Hindi-first Q&A, offline asset counts and dashboard review count.
- All six new rows are AI-authored study-note drafts, not scraped verbatim questions, not official PYQs, and not verified facts. All 382 chapter candidates remain NEEDS_REVIEW; no protected reviewer audit events, live DB count, official syllabus approval, or APK release are claimed.
- Exact-branch backend/Flutter CI is pending. Next: verify the static tests/CI on the PR head, then keep filling only genuine gaps within this Chapter 2 parent and independently audit source pages/duplicates; do not advance to Chapter 3 or Indian GK. Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED.

## 2026-11-27 — Chapter 2 Ahar-Banas continuation AHB-033–042

- Added ten Hindi-first AI-authored study-note candidates under the existing Ahar-Banas concept: Dhoolkot mound; burial goods and the source's afterlife interpretation; possible textile dyeing/printing blocks; Gilund excavation history; two cultural phases and cautious phase-II dating; five pottery groups; toys/beads/ivory bangles; fired-brick contrast between Gilund and Ahar; explicit attribution difference between RBSE and B.R. Meena on early Ahar excavation/recognition; and the research interpretation of increasing Harappan trade links after c.2600 BCE.
- Sources: S32, Rajasthan Board of Secondary Education, *History and Culture of Rajasthan*, Class X, printed p. 4; S30, Shinde/Possehl/Sinha-Deshpande, *Puratattva* 32 (2001–02), printed pp. 5–6; S23 for the comparison in AHB-041. Text was retrieved, but visual page-image inspection for the large RBSE and IGNCA-hosted scans is still outstanding.
- Canonical Markdown, migration 0032, offline JSON, Hindi-first regression tests, import parity test, local-count map and Question Bank dashboard fixture updated. Chapter 2 now has 392 candidates (KAL 311, AHB 42, GJ 18, BRT 11, MTS 10).
- AHB-041 now follows the RBSE Class X source-specific excavation sequence; the earlier unsupported source-conflict claim was removed by PR #132. AHB-033–042 are all AI-authored paraphrases, not PYQs. PR #132 was merged at `5d8e8fe6611c781477894b1931fc67e32ba515cd` after backend and Flutter/APK checks passed.
- No live database migration/query, independent audit submission, official exam-specific syllabus approval, semantic duplicate audit or authenticated device acceptance is claimed. Chapter 2 remains IN_PROGRESS; Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED.
- PR #129 remains a separate open software continuation. Its branch defines a competing migration 0031 cursor index; because this content batch consumes migration 0032, PR #129 must be rebased and its cursor-index migration renumbered to 0033 (plus tests/docs) before merge. Do not merge its stale migration numbering as-is.


## 2026-11-27 — Ahar-Banas source precision correction

- Source check against the RBSE Class X textbook, printed p.4, confirms its stated excavation sequence: Akshayakirti Vyas (1953), followed by Ratan Chandra Agrawal and H.D. Sankalia. AHB-041 has been rewritten to state that single source's sequence; the earlier assertion of a conflict with S23 has been withdrawn.
- The *Puratattva* 32 article is textually explicit in its Introduction (printed p.5): the Ahar Culture developed and flourished with growing Harappan trade contact after 2600 B.C. AHB-042 is narrowed to this claim and exact page.
- Added forward migration 0033 to update AHB-041/AHB-042 only where the row is still NEEDS_REVIEW and reviewed_at is NULL. It must not overwrite a reviewer decision. Git/offline candidate totals remain 392; live database application/query remains unconfirmed.
- PR #129's cursor-index migration must now be renumbered to 0035 (not 0031/0034), because migration 0033 is reserved for the safe content correction. Update its migration tests and docs after rebase.
- Large PDF page-image screenshot attempts still failed on the runtime size/time limits; textual lines are sourced, visual review remains a separate gate.


## 2026-11-27 — Ahar-Banas coverage continuation AHB-043–048

- Added six S24-based Hindi-first candidate Q&A: Ojiyana terracotta animal figurines; small Balathal satellite sites for resource acquisition; streets/lanes as evidence for planned settlement; Balathal X-ray diffraction analysis interpreted as regional trade-centre evidence; Tan Ware vessel shapes; fine/coarse pottery functions.
- Canonical note, migration 0034, mobile offline asset, Hindi-first and migration-parity tests, local count, dashboard fixture, coverage ledger and Ahar-Banas draft audit updated on branch `content/phase6-56-ahb-one-liners-043-048`.
- Ahar-Banas branch count 48; Chapter 2 branch total 398 = KAL311 + AHB48 + GJ18 + BRT11 + MTS10. All candidates remain NEEDS_REVIEW.
- PR #132 source corrections are merged in main at `5d8e8fe6611c781477894b1931fc67e32ba515cd`; this content branch builds on that change. Main is 392 until this AHB-043–048 PR merges; branch count is 398.
- PR #129 cursor-index migration should use 0035 once this content migration 0034 is merged; do not reuse migration numbers.


## 2026-11-27 — AHB-043–048 merged; 398-row APK verified

- PR [#133](https://github.com/snchat78-svg/AI-COMP/pull/133) was squash-merged into `main` at `2e8dbcd9f7f2f281724ddac8b10d309f7cb99f2c`. Exact PR-head backend run [45950284769](https://github.com/snchat78-svg/AI-COMP/actions/runs/45950284769) passed `pytest tests -q` and the API container build. Flutter run [45950284840](https://github.com/snchat78-svg/AI-COMP/actions/runs/45950284840) passed dependency resolution, `flutter analyze`, `flutter test`, release-mode APK build, artifact verification and upload.
- Current Chapter 2 offline candidate inventory: **398** = KAL 311 + AHB 48 + GJ 18 + BRT 11 + MTS 10. The APK's packaged JSON was extracted and parsed: all 398 rows are Hindi (`language_code=hi`), have source URL/evidence, and remain `NEEDS_REVIEW`. These are AI-authored study-note candidates, not verified facts or PYQs.
- Actions artifact [15176023964](https://github.com/snchat78-svg/AI-COMP/actions/runs/45950284840) was downloaded and inspected. APK SHA-256: `b062946349882632a2235046511dadc5579c6391a41b05416986c05766e7bc91`; artifact ZIP SHA-256: `9d3d50ba7a460683b6abdefb6d852e0e2bb9eaa012b86c60998f059317cebe71`. This is a CI release-mode test APK signed with Flutter's debug key; the real-Firebase distributable gate was skipped, so it is not a production/store-signed release.
- The existing Flutter topic detail view already shows bundled `NEEDS_REVIEW` drafts in the separate `एक-पंक्ति प्रश्नोत्तर` tab and keeps them out of the VERIFIED/PYQ lanes. Install this build to get the 398-row bundle. Verified records still require the protected review process and live database; the app's Firebase/API production configuration and authenticated device E2E are not proven by this artifact.
- Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED. The active software continuation is clean PR [#138](https://github.com/snchat78-svg/AI-COMP/pull/138), branch `phase-6-56-content-delta-cache-v2`, based on current main `71e72d4433259f31dd94467a052401159bd4d139`; latest PR head is `cc852183b8127d402cae608f7b67b5732aa4a17d`. It ports the authenticated manifest/delta API and VERIFIED-only Flutter cache, uses migration `0035_phase_6_56_question_bank_delta_cursor_index.sql`, serializes revision writes with a transaction advisory lock acquired before row locks, and preserves ordering by importance DESC, lower(question_text), then ID. The reviewer route now acquires the same advisory lock before SELECT FOR UPDATE. Exact-head CI runs [backend 46245483602](https://github.com/snchat78-svg/AI-COMP/actions/runs/46245483602) and [Flutter 46245483640](https://github.com/snchat78-svg/AI-COMP/actions/runs/46245483640) are pending. Prior SHA `0968965a5d716fa5e78e2560f4df2d58798117b2` had backend tests + container pass; Flutter analyze passed and 41/42 widget/client tests passed before correcting one ordering-test expectation. Do not merge or mark the feature accepted until latest exact-head backend + Flutter/APK CI and review are clear. Migration 0035 is not live-applied; no database or production data was changed. Do not start Phase 6.57 or expose review-pending rows through the verified cache.


## 2026-11-27 — User-directed parallel Rajasthan subject coverage and offline app lane

- Branch `feature/rajasthan-parallel-offline-study-library` adds an offline catalogue for five Rajasthan subjects, **137 concepts / 28 parent topic groups**, while preserving the canonical IDs and topic hierarchy.
- It packages the existing 398 History Chapter-2 candidates plus 88 additional cross-subject candidates: Geography 36 (29 RGEO note rows + 7 earlier seed rows); Polity & Administration 27; Art & Culture 9 (3 existing Kalbelia seeds + 6 UNESCO-derived additions); Economy 16 from Rajasthan Economic Review 2025-26.
- Total **486** unique IDs/question stems across the APK assets; all are Hindi, carry HTTPS source locators/evidence and remain NEEDS_REVIEW. Geography RGEO-011 is a single question referenced by both Banas and Chambal concepts, therefore the concept ledger records 37 concept references for 36 unique Geography questions.
- Flutter adds an offline dashboard entry and hierarchical subject → main topic → subtopic → Q&A screen. Blank catalogue concepts remain visible with a “प्रश्न तैयारी में” state; no unsupported content is fabricated.
- The CSV coverage ledger and Study Notes README/master structure are refreshed. The branch adds a Python integrity test for 5 subjects, 137 concepts, 486 IDs, Hindi/source/review gates and exact-normalized duplicate stems.
- **Not yet proven:** exact-head CI, release APK from this branch, production Firebase signing, live database import, syllabus applicability, source-page visual checks and independent reviewer audit. Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED.
- Next: open the implementation PR, pass backend and Flutter/APK CI on its exact head, inspect the generated APK, then continue source-backed parallel batches and review/live-import gates. Do not mark the five Rajasthan subjects complete from this first-pass snapshot.


## 2026-11-27 — PR #135 merged; Rajasthan offline APK artifact verified

- PR [#135](https://github.com/snchat78-svg/AI-COMP/pull/135) merged into `main` at `706fd541d100a0fd8a1b2ccae2886409c14fa449` (tested PR head `38c60a36dc362c0ec475e4cf7277b680c894a14c`).
- Exact-head Backend workflow [45958520679](https://github.com/snchat78-svg/AI-COMP/actions/runs/45958520679) passed the complete `pytest tests -q` suite and API container build. Flutter workflow [45958520684](https://github.com/snchat78-svg/AI-COMP/actions/runs/45958520684) passed `flutter analyze`, `flutter test`, release APK build and APK verification/upload.
- Uploaded artifact [15179534142](https://github.com/snchat78-svg/AI-COMP/actions/runs/45958520684/artifacts/15179534142): ZIP SHA-256 `e5fb749e23ac64242d76cd2792a14f7eb89647ab5866d010fada59e611ad36e5`; extracted APK SHA-256 `4b0272d1e6603f7c67654b5bf846e3a8fbc3bdc789fca391573b8f3aa2bb389c`; APK size 53,817,914 bytes.
- The APK itself was inspected. It contains the 398-row Chapter-2 asset, the 88-row parallel subject asset and the 137-concept catalogue. Re-check confirmed 5 subjects, 28 topic groups, 137 unique concepts, 486 unique candidate IDs, 486 unique normalized question stems; all records are Hindi, have HTTPS sources/evidence, and remain NEEDS_REVIEW.
- The build is release-mode for testing but uses the repository's debug signing configuration; do not treat it as a Play Store/production-signed release. No authenticated on-device E2E, live database import or independent review is claimed.
- Content coverage is deliberately transparent: candidate rows touch 32 of 137 concepts. **105 concepts currently have no candidate question** and are shown as “प्रश्न तैयारी में” in the app; continue filling these in parallel across the five Rajasthan subjects. Chapter 2 itself is still not complete (the 398 rows are a candidate inventory, not an accepted full-chapter review).
- Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. Next: create smaller source-backed Hindi batches against uncovered concepts across History, Geography, Polity, Art & Culture and Economy; maintain source locators and zero-duplicate tests. Apply content to the live question bank only through a separately reviewed, hash-safe migration/import workflow.


## 2026-11-29 — Daily build: parallel Rajasthan Q&A increment (PR #137)

- Branch: `daily/2026-11-29-rajasthan-parallel-qna`; PR [#137](https://github.com/snchat78-svg/AI-COMP/pull/137); exact PR head `69531fe23111ab0d0a6cd897c73f0e1cddd35b0f` (open, not merged at checkpoint time).
- Added 13 Hindi, source-attributed Q→A candidates to existing concept IDs: Mahi River 4; State Legislature 2; Pushkar Fair 3; Mining Economy 4.
- Parallel draft asset: 88 → 101 rows; total offline candidate bundle: 486 → 499 proposed rows (History 398 unchanged). Subject totals on the branch: Geography 40; Polity 29; Art & Culture 12; Economy 20.
- Canonical CSV ledger and topic hierarchy updated; all 13 items remain NEEDS_REVIEW and are not PYQs. Live database remains NOT_QUERIED. The branch-only candidate-bearing concept count is 35/137, leaving 102 without candidates; merged main remains at 32/137 and 486 rows until merge.
- Exact normalized stems are guarded by the offline integrity test. Required acceptance: exact-head backend pytest/container build; Flutter analyze/widget tests/release APK; artifact contents and SHA verification. No production signing, live database import, official exam-syllabus mapping or independent reviewer approval is claimed.
- Phase states stay unchanged: Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED.
- Next task: inspect exact-head CI and resolve any failures before merge; then inspect the APK artifact and resume the next source-backed concept gaps without advancing the Rajasthan History parent chapter out of order.


## 2026-11-29 — PR #137 merged; 499-row Rajasthan bundle verified

- PR [#137](https://github.com/snchat78-svg/AI-COMP/pull/137) merged into `main` at `71e72d4433259f31dd94467a052401159bd4d139`; exact tested PR head was `6d72e8695c50a04ab2af15f25435e3646b601954`.
- Backend workflow [46240717569](https://github.com/snchat78-svg/AI-COMP/actions/runs/46240717569) passed the pytest suite and API container build. Flutter/APK workflow [46240717566](https://github.com/snchat78-svg/AI-COMP/actions/runs/46240717566) passed Flutter analysis, mobile tests, release-mode test APK build, APK verification and upload.
- Artifact [15302007924](https://github.com/snchat78-svg/AI-COMP/actions/runs/46240717566/artifacts/15302007924) is the test APK bundle. It is release-mode but uses the CI debug signing key; it is not a production/store-signed release.
- Offline bundle totals: 398 History + 101 parallel candidates = 499 unique Q&A IDs and 499 unique normalized stems. Subject counts: Geography 40, Polity & Administration 29, Art & Culture 12, Economy 20. All 499 remain NEEDS_REVIEW; no verified PYQ or live DB import is claimed. Candidate-bearing concepts: 35/137; 102 concepts still have no candidate.

## 2026-11-29 — Phase 6.56 authenticated verified-content delta/cache continuation

- New clean branch from current main: `phase-6-56-content-delta-cache-v2`. This is a continuation inside Phase 6.56, not a new Phase 6.57 start.
- Ported the existing authenticated content-manifest/delta API, Flutter delta reader, verified-only disk cache and topic-detail cache-first path. NEEDS_REVIEW/DRAFT/REJECTED rows are returned only as status tombstones; only VERIFIED rows may be written to the published cache. The static Rajasthan Chapter-2 pending-review asset remains separate.
- Corrected the stale PR #129 review risks: timestamp cursors could miss a late-committing transaction; reviewer code could take a row lock before the new advisory lock and deadlock with upserts; and cache sort needed the existing lower(question_text) tie-break. The new migration `0035_phase_6_56_question_bank_delta_cursor_index.sql` adds a commit-ordered revision sequence; a transaction-scoped advisory lock is acquired in a BEFORE STATEMENT trigger before row writes, and a row trigger assigns the revision. Keyset pagination uses `(content_delta_revision, one_liner_id)`; cache ordering is importance descending, then lowercased question text, then ID.
- Added API cursor/tombstone tests, a migration guard, Flutter cache-ordering tests and a PostgreSQL integration fixture that checks revision assignment. Exact-head CI on this new branch is still pending. Migration 0035 is not confirmed on the live database; no production DB was changed and no authenticated device E2E is claimed.
- Phase state is unchanged: Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED.
- PR [#138](https://github.com/snchat78-svg/AI-COMP/pull/138) is open on clean branch `phase-6-56-content-delta-cache-v2`; latest head `cc852183b8127d402cae608f7b67b5732aa4a17d` has exact-head backend run [46245483602](https://github.com/snchat78-svg/AI-COMP/actions/runs/46245483602) and Flutter run [46245483640](https://github.com/snchat78-svg/AI-COMP/actions/runs/46245483640) pending. A prior branch head had backend pytest + container pass; Flutter had one ordering-test expectation failure, now corrected. Next: complete latest exact-head CI, inspect the APK if uploaded, and re-run code review on the latest head. Do not start Phase 6.57.


## 2026-11-29 — PR #138 merged; 520-candidate content/UI branch in progress

- PR [#138](https://github.com/snchat78-svg/AI-COMP/pull/138) merged to main at `d33b9a216f0d75519a3fda83ab7bdbf9c85f9a61`. Exact PR head `923fd487fcd610b6bb78ee1fb1e65e30a3a7db87` passed backend workflow [46245551128](https://github.com/snchat78-svg/AI-COMP/actions/runs/46245551128) (685 passed, 14 warnings, API container build passed) and Flutter workflow [46245551103](https://github.com/snchat78-svg/AI-COMP/actions/runs/46245551103) (analyze, mobile tests, release APK build, APK verification/upload all passed).
- Artifact [15303906523](https://github.com/snchat78-svg/AI-COMP/actions/runs/46245551103/artifacts/15303906523), SHA-256 `fed17ca617f46365faabf83993aeafeeb3b650f2d86b3842750ce09495453bc1`, downloaded and inspected. It contains History Chapter 2=398, parallel subjects=101, 5 subjects, 137 concepts (499 candidates). It is a CI debug-signed release-mode test APK, not production/store signed.
- Render service `ai-comp-api` deploy `dep-dc5unql9el5s73d24vtg` is LIVE on merged main. Its service is linked to GitHub main and auto-deploys on commits; current workspace listing does not show a Render-managed PostgreSQL instance. No claim of a completed live DB content import is made.
- New branch `content/rajasthan-parallel-coverage-ui-fix`: total 520 candidate Q&A (History 402: Chapter 2 398 + parallel dynasty 4; Geography 45; Polity 32; Art & Culture 17; Economy 24). Coverage ledger: 39/137 candidate-bearing concepts; 98 no-candidate concepts. Five new subject icon styles and dynamic integrity checks replace old hardcoded 486 count.
- Added note pages for Guhil/Chauhan dynasties, Sambhar Lake, Panchayati Raj, Gangaur and cement industry. All new rows include HTTPS source locators and remain NEEDS_REVIEW. No items promoted to VERIFIED/PYQ and no production DB changed.
- Next: validate the exact branch with backend pytest + container build, Flutter analyze/widget tests and release APK artifact inspection; open/merge its PR only after all gates pass. Keep Phase 6.56 IN_PROGRESS, 6.57 PLANNED; do not skip to the next phase.


## 2026-11-30 — State Election Commission content increment on PR #139

- Continued the current Phase 6.56 Rajasthan offline content branch `content/rajasthan-parallel-coverage-ui-fix` (base `main` at `d33b9a216f0d75519a3fda83ab7bdbf9c85f9a61`); PR [#139](https://github.com/snchat78-svg/AI-COMP/pull/139) remains open.
- Added RSEC-001–RSEC-014 under the existing State Election Commission concept. Source: Government of India, *The Constitution of India* (2024 Second Diglot Edition), Articles 243K, 243O, 243ZA, 243ZG and 324, with printed-page locators.
- Working bundle: 534 unique candidate Q&A (History 402, Geography 45, Polity 46, Art & Culture 17, Economy 24); 40/137 concepts have candidates and 97 remain empty. Every item remains NEEDS_REVIEW.
- Exact and semantic duplicate checks: 0 exact normalized stem collisions against the previous 520-item bundle. One token-overlap candidate with RPO-017 was manually reviewed and is a different concept/fact (municipal election control vs municipal finance commission).
- Rajasthan SEC official “About Us” endpoint timed out; no formation-year, current office-holder, tenure length or live election statistics were added. Live DB remains NOT_QUERIED; no production migration/import, reviewer approval or PYQ claim.
- Phase state unchanged: Phase 2.2 BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. Exact-head CI for this follow-up commit is pending.


## 2026-11-30 — Direct-main study-content increment

- Starting main SHA: `bbad7f19f7e421178fdd8db2058c26baf8a96153`; no branch or PR created.
- Added 29 source-backed Hindi candidates to three existing concept IDs: Jaisamand Lake (9), Folk Instruments (14), Dairy Cooperatives (6). All remain NEEDS_REVIEW.
- The increment is inside Phase 6.56 and does not satisfy outstanding official syllabus/source/live migration/independent reviewer/mobile E2E exit gates. Phase 6.57 remains PLANNED; Phase 2.2 and Phase 6.58 remain BLOCKED.
- Exact resulting main commit SHA and backend/Flutter workflow outcomes are to be read from GitHub after the direct-main push; do not infer completion from this note.


## 2026-11-30 — Parallel Rajasthan gap batch 2 (direct-main increment)

Five existing concept gaps received 36 new source-backed Hindi candidates: Rathore dynasty 6; Pichola–Fateh Sagar 8; Gram Panchayat 8; Beneshwar Fair 6; Major Irrigation Projects 8. Expected bundle: 599 (History Chapter-2 398 + History-dynasty 10 + parallel 191). All NEEDS_REVIEW. The December 2020 Panchayat booklet requires later-amendment review; irrigation facts are scoped to Economic Review 2025–26; Beneshwar month is a source-level general month. Exact new-main CI is pending. Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED.


## 2026-11-30 — Bairat coin-hoard content continuation (direct-main work)

- Continued the existing Rajasthan History → Chapter 2 → Bairat/Viratnagar child-site; added candidate BRT-012 from D. R. Sahni's original excavation report, “Silver Coins”, printed p.21 (digitized scan hosted by a third party). The reported hoard contains 36 silver coins: 8 punch-marked and 28 Greek/Indo-Greek.
- Chapter 2 asset 398 → 399; Bairat concept 11 → 12. Overall offline candidate bundle 599 → 600. Normalized exact question-stem audit against the previous 599 candidates: 0 collisions.
- Source-host caveat and page locator recorded in the canonical notes. The source is a third-party-hosted scan of the primary excavation report; independent expert review remains pending. BRT-012 remains NEEDS_REVIEW.
- Updated the bundled asset, runtime count, Flutter and Python tests, CSV ledger, study-notes README and continuity docs in one bounded change. No new concept/taxonomy, no live DB import/migration, no syllabus mapping, no reviewer approval and no VERIFIED/PYQ promotion.
- Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; Phase 2.2 and 6.58 BLOCKED. Exact-head CI and APK check for this increment are pending.


## 2026-12-01 — Phase 6.56 content continuation via PR #140

- Base main `18dbd051ff63e913b38e656a923e56d7b3ecad92`; branch `daily/2026-12-01-rajasthan-gap-batch-3`; PR https://github.com/snchat78-svg/AI-COMP/pull/140; current change unmerged (merge SHA none). Final exact-head CI pending.
- Five existing concepts received 61 source-attributed Hindi candidates: Kachwaha 5, Indira Gandhi Canal 12, Governor 24, Ramdevra Fair 9, Textile Industry 11. Assets, notes, CSV, Python integrity test and Flutter count test updated together.
- Expected offline bundle: 661 unique candidates (Chapter 2 399; History-parallel 15; parallel subjects 247). Subject totals: History 414, Geography 74, Polity 78, Art & Culture 46, Economy 49. 54/137 concepts have candidate references; 83 remain without candidates. CSV references total 662 due one pre-existing related-concept link.
- Exact normalized question-stem collisions against the full prior bundle: 0. All 61 are NEEDS_REVIEW; Kachwaha facts are official secondary tourism/foundation material; Economic Review data are dated snapshots; Governor facts are general Constitution provisions.
- No DB query/import, production migration, independent review, exam-specific official syllabus mapping, VERIFIED/PYQ promotion or production APK release. Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED. Do not advance Chapter 3.


## 2026-12-01 — Phase 6.56 content continuation, Rajasthan batch 4

- PR #140 is merged at `6b479803f72396cd5e264c15a94bfcdb0790ad7c`; it was not replayed. Existing branch `daily/2026-12-01-rajasthan-gap-batch-3` was fast-forwarded from that merge.
- Added 39 Hindi Q&A drafts across five already-catalogued concepts: Bhati 7, South-Eastern Plateau 8, Chief Minister/Council 6, Teej 8 and Handicraft Industry 10. Details and locators: `docs/study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-01-4.md`.
- Expected offline bundle after batch: 700 unique candidates (Chapter 2 399; History-parallel 22; other parallel 279); subject counts 421/82/84/54/59; 59/137 concepts candidate-bearing, 78 without candidate refs. CSV reference sum 701 due one existing related-concept link. All 39 are NEEDS_REVIEW; 0 normalized exact-stem collisions.
- Hadoti regional district-list disagreement between official sources retained; no combined district-list claim. CM notes exclude already-covered Governor/Articles 163, 164(1) and 167 facts. Handicraft Policy-2022 statistics are historical and the policy period stated in the document ended 31 March 2026.
- Phase status unchanged: 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED; Phase 2.2 BLOCKED. No live DB migration/import, independent review, official syllabus mapping, VERIFIED/PYQ promotion or authenticated mobile E2E.


## 2026-12-02 — verified main restart and Rajasthan batch 5 branch

- Exact main HEAD at restart: `f66e7a5441b0696eb976ca5eb209e0ba5f140f16`; open PR #129 remains stale/non-mergeable and was not reused.
- New clean branch: `daily/2026-12-02-rajasthan-gap-batch-5`, based directly on that main SHA. Proposed increment: 77 candidates across five existing concepts; expected bundle 777, subject totals 430/91/114/64/78, 64/137 concepts candidate-bearing and 73 empty. Source note: `docs/study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-02-5.md`.
- [PR #142](https://github.com/snchat78-svg/AI-COMP/pull/142) is open; initial content commit `6c61af0d42f9d99754065984f79da2757ba6af94`. A continuity-doc follow-up commit will update the branch head; exact final-head CI/APK verification remains pending. All new candidates NEEDS_REVIEW; no live DB query/import, migration, official syllabus mapping, reviewer approval, VERIFIED/PYQ promotion or production APK release.
- Phase status unchanged: 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED; Phase 2.2 BLOCKED.

## 2026-12-02 — Phase 6.56 source and semantic audit follow-up

- On the existing PR #142 branch, HIS-HAD-005 was revised from a second Hada/Chauhan identity prompt to the distinct S1-supported fact that Hadas dominated the Hadoti area for several centuries. Total remains 77 candidates; the five concepts remain 9/9/30/10/19.
- All 30 RPO-PS candidates now point to the complete official India Code Act file, which includes the Second Schedule; exact section/part locators remain attached. Current amendment/rules verification is still an open legal review gate.
- Added a manual highest-overlap semantic near-match audit to the batch source note and an integrity assertion for the Hada rewrite and canonical Act URL. The exact normalized stem check remains 0 collisions. Coverage remains 777 unique candidates, 64/137 candidate-bearing concepts, 73 without candidate refs; CSV reference sum 778.
- S1, S5 and S6 were independently retrieved in this run; S2/S3/S4/S7/S8/S9 were not independently fetched and remain unverified here. All 77 candidates remain NEEDS_REVIEW.
- The prior PR head f98edac77db9eb9d5cc06c289bad769650f2514c passed 698 backend tests (14 warnings), Flutter analysis and 43 tests; its release-mode CI APK was inspected. This source/content follow-up changes the branch head, so those results/artifact do not substitute for exact-new-head checks.
- No live DB query/import, production migration, exam-syllabus mapping, reviewer approval, VERIFIED/PYQ promotion or phase transition. Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED; Phase 2.2 BLOCKED.


## 2026-12-02 — Rajasthan gap batch 6 (Phase 6.56)

- Base main `d65de23c286117699611138a05ca6793206023af` includes PR #143 source-reachability audit. Added 43 Hindi drafts to five existing empty concepts: Haldighati 8, Major Dams 12, Zila Parishad 8, Ghoomar 6, Cooperatives 9.
- Expected inventory 820; subject totals 438/103/122/70/87; 69/137 candidate-bearing concepts and 68 empty; CSV refs 821 due one related-concept link. Exact normalized duplicates against previous 777 and within batch: 0.
- All 43 remain NEEDS_REVIEW; live DB NOT_QUERIED. Act amendments/Rules and independent review, exam syllabus mapping, live DB import and authenticated mobile E2E remain open. Batch 6 exact-head CI pending.
- No phase transition: 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58/2.2 BLOCKED.


## 2026-12-02 — Batch 6 correction pass

- First batch-6 backend run found four stale count assertions (old 777/31/347 inventory); 696 tests passed. Corrected counts to the 820-item bundle and updated the Python subject totals.
- Semantic review replaced the eight initially drafted Zila Parishad rows because several duplicated Panchayat Samiti statutory learning points. Revised ZP questions use Sections 11/35/47/57/82 and remain NEEDS_REVIEW.
- Flutter analysis/mobile tests passed on the preceding batch-6 commit; corrected exact-head backend and Flutter CI must pass before acceptance.


## 2026-12-02 — Batch 5 rail page-locator correction (continued Phase 6.56)

- New clean branch from current main: fix/2026-12-02-railway-source-locators; base SHA cdfcc9cc8f9f2a96673a964ba508e378b90a2b46. Batch 6 code and stale-count/semantic Zila Parishad fixes were already merged into main and were not replayed.
- Corrected only RECO-RR-018 and RECO-RR-019 source_evidence from printed p.161 to p.162 in the offline JSON and Road/Rail topic note. RECO-RR-011–013 remain p.161. Added a regression test locking both page boundaries and NEEDS_REVIEW status.
- Updated Batch 5 source note, Hada and Desert Festival topic notes, study-notes README/master structure, three CSV next-action cells and coverage summary. No new Q&A/IDs; offline inventory remains 820, candidate-bearing concepts 69/137, 68 empty.
- Official-source text excerpts retain disputed Bundi (1241/1242) and Kota (1624/1631) dates as unresolved; Desert Festival 2027 card is an as-of 2026-12-02 snapshot (18–20 February). Economic Review extracted text locates later railway subsections on printed p.162, but screenshot visual QA for its 26,343,144-byte PDF failed; that gate remains open.
- All records remain NEEDS_REVIEW. No live DB query/import, production migration, official syllabus mapping, independent reviewer acceptance, VERIFIED/PYQ promotion or security/TLS change.
- Current exact-main backend run 46816166459 passed; current exact-main Flutter run 46816166491 was in progress at last verification. Run exact PR-head Backend/Flutter CI and inspect release-mode APK artifact before merge.
- No phase transition: 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED; Phase 2.2 BLOCKED.


## 2026-12-02 — Batch 7 direct-main content increment

- Main content commit: a203009975cfeea4692832472b021c39d9b1c790. 25 new Hindi candidates (five each) under five existing empty concepts; History parallel 39→64; total offline candidates 820→845; candidate-bearing concepts 69→74; empty concepts 68→63.
- Exact-head workflows: Backend 46818276068 and Flutter 46818276048 pending at registry update. Do not claim APK until artifact is inspected.
- No phase transition: 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED. All drafts NEEDS_REVIEW; no live DB import, syllabus mapping or independent review.


## 2026-12-03 exact-main verification handoff

- Live main: `35de8bd3f1e4c5c1d958e5e4317c0b21f54e235f` (verified ref); exact-head backend run 46822056929 passed 704 tests/14 warnings + API container; exact-head Flutter run 46822057015 passed analysis + 43 tests + release APK build/verification/upload.
- Inspected artifact 15576205688: ZIP SHA-256 `54bb336a736720d688ec2153b19b796799c40de1cc4a3c4888a1904cca92488c`; contained APK SHA-256 `862a5be43959940ec401b8eb066489902078adbce1eef26bf0fc54e07849ac64`. Firebase distributable gate skipped with placeholder configuration; artifact is not a production distributable.
- Open PR #145/#146 remain dirty against obsolete base cdfcc9; #129 remains stale/conflicting with main's newer delta/cache implementation. No replay.
- No phase transition or live DB/content verification. 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58/2.2 BLOCKED. Next: Chapter 2 official book/syllabus scope audit; add only proven non-duplicate, source-located NEEDS_REVIEW content.


## 2026-12-03 — Rajasthan History gap batch 9: बूंदी एवं कोटा

- Continued Phase 6.56 on the existing Batch 8 PR branch; added 11 Hindi source-attributed Q→A drafts HIS-BK-001–011 under `catalog.rajasthan_history_medieval_rajasthan_bundi_and_kota`, using District & Sessions Court Bundi/Kota, Rajasthan Legislative Assembly and Rajasthan Tourism pages.
- Contradictory Kota separation years (1579 / 1624 / 1631) and disputed Bundi/Kota founding dates were excluded. No unsupported historical date was chosen.
- Offline bundle: **885 unique** (Chapter-2 History 399 + History-parallel 80 + other Rajasthan subject records 406). Subject totals: History 479, Geography 109, Polity 130, Art & Culture 75, Economy 92. Candidate-bearing concepts: 80/137; zero-candidate concepts: 57; CSV references 886 due one existing related-concept cross-reference.
- Python + Flutter integrity tests now cover aggregate counts, all 11 stable IDs, HTTPS/source locators, one question mark, ≤240-character Q/A, NEEDS_REVIEW status and global normalized duplicate detection.
- All additions remain NEEDS_REVIEW; live DB remains NOT_QUERIED; official exam-syllabus mapping and independent reviewer approval remain open. No production DB writes/import, migration execution, VERIFIED/PYQ promotion or phase transition.
- Phase state unchanged: 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED; Phase 2.2 BLOCKED. Exact-head backend/Flutter CI and release-mode test APK artifact are pending on this commit.


## 2026-12-04 — Student dashboard and offline-first quick-start (Phase 6.56)

- Starting head: cc420ec8396e4f4d71ed6a2494f299006908f799; merged PR #148 already included Rajasthan batches 8–9 and exact-main backend/Flutter CI success (runs 47110094222 / 47110094230).
- Audited the current APK dashboard and confirmed the hero CTA was disabled until API connection, even though the existing five-subject offline library works without internet.
- Increment implemented in the following main commit: make the primary dashboard CTA open the existing offline library; distinguish offline-readiness from online progress sync; remove the duplicate offline CTA inside the library card; retain separate authenticated online subject browsing and test/progress paths; add an offline-route widget regression.
- Content inventory at starting head: 885 distinct IDs (History 479, Geography 109, Polity/Administration 130, Art & Culture 75, Economy 92), 80/137 concepts with candidates, 57 without candidates, 886 CSV refs. All bundled rows are NEEDS_REVIEW and include source evidence; none is promoted to VERIFIED/PYQ by this UI work.
- This increment is a continuation of Phase 6.56. Exact-new-head CI/APK and device acceptance remain pending after commit. Phase 6.57 is not started. Phase 6.56 remains IN_PROGRESS; Phase 6.58 and Phase 2.2 remain BLOCKED.


## 2026-12-04 — Parallel Rajasthan gap batch 10: दिवेर का युद्ध (Phase 6.56)

- Starting main: 8ab3e85fc2ffd3b656d972e873472177f743d5d9 (student dashboard offline-first CTA and test-routing fix).
- Added six Hindi Q&A candidates HIS-DEW-001–006 under the existing Dewair concept, based on RBSE Class X History and Culture of Rajasthan, Chapter 1, printed p.14 / PDF p.25. An inconsistent “1852” value on a separate Tourism page was excluded. PDF screenshot visual check was unavailable.
- Offline bundle: 891 unique candidates; History 485, Geography 109, Polity/Administration 130, Art & Culture 75, Economy 92; 81/137 concepts candidate-bearing, 56 without candidates; CSV reference count 892.
- All 891 candidates remain NEEDS_REVIEW. Batch is mirrored in offline asset, migration 0037, canonical notes, coverage CSV and Python/Flutter tests. Exact-head CI/APK and live DB migration verification pending.
- Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED.


## 2026-12-04 — Student dashboard offline inventory continuation

- Phase 6.56 only; clean branch `ui/phase-6-56-student-dashboard-library-overview` starts from exact main `736b0f7ff9c08223e7862fe1c37399d1d3786705`; [PR #149](https://github.com/snchat78-svg/AI-COMP/pull/149).
- The student dashboard's offline library overview is based on the same validated asset loader as the existing Rajasthan Study Library. Displayed counts derive from current data at runtime: 5 subjects, 28 topic groups, 137 subtopics and 891 review-pending Q&A candidates.
- Draft status is disclosed; no VERIFIED/PYQ promotion, production database mutation, new taxonomy or new candidate IDs. Widget tests assert each displayed number and the draft-vs-PYQ distinction.
- This UI increment requires its own exact-head backend/Flutter CI and test-APK inspection. Base-main evidence is recorded above; do not reuse it as branch-head acceptance.
- 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED; 2.2 BLOCKED.

- PR [#149](https://github.com/snchat78-svg/AI-COMP/pull/149) first exact-head Flutter run [47278222855](https://github.com/snchat78-svg/AI-COMP/actions/runs/47278222855) passed analysis but found a test-only `pumpAndSettle` timeout; 44 other tests passed. The final regression uses a small in-memory `OfflineStudyLibraryData` fixture (2/3/4/9) to check model-driven rendering; production loading remains the strict validated asset loader. Retest the corrected final PR head before acceptance.

## 2026-12-04 — Chapter 2 official syllabus scope audit (Phase 6.56)

- Added an evidence-bounded audit of official RPSC Senior Teacher Paper I and archived RAS Prelims 2021 syllabus scope. The sources support broad Rajasthan ancient-civilization / prehistoric-site study but do not enumerate the five Chapter 2 child concepts individually.
- Chapter 2 remains 399 candidate drafts (KAL 311, AHB 48, GJ 18, BRT 12, MTS 10); all NEEDS_REVIEW. Coverage CSV statuses remain NOT_YET_MAPPED_TO_EXAM_SPECIFIC_OFFICIAL_SYLLABUS and PENDING_INDEPENDENT_REVIEW.
- No exam profile, verified syllabus document/hash, full syllabus inventory, applicability decision, reviewer event, content row, live DB write or migration was created. User textbook pages 145–149 still require visual inspection.
- Phase states unchanged: 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED; Phase 2.2 BLOCKED. Next: inspect the exact user textbook pages 145–149 and complete the protected exact-document syllabus/reviewer gates.


## 2026-12-04 — Phase 6.56 unified learner workflow branch

Implementation branch: `ui/phase-6-56-unified-study-quiz-previous-papers-2026-12-04` from exact main `70e463f2ed7c5e95cf67166a230bb3df11c896c4`. The branch removes learner-facing 891 pending totals, removes Study Library's duplicate online-subject picker, merges extra API-catalogue subjects into the same list with an internet-required marker, moves subject selection into Quiz with no default first subject, adds a separate Previous Exam entry that opens the existing historic tab, and assigns a fresh persisted shuffle seed for each newly generated subject test. Only accepted/answer-verified questions are quiz eligible; all 891 drafts remain NEEDS_REVIEW. Automatic paper surfacing reuses Phase 2 source discovery and paper/key verification and is not live-proven due the continuing official-source reachability gate. Backend/Flutter exact-branch CI and review are pending. No production DB write or phase transition. Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED; Phase 2.2 BLOCKED.


**PR #152 review correction:** The Previous Exam destination has its own subject browser, independent of Quiz choice. Quiz shuffle seeds are bounded to the existing signed PostgreSQL INTEGER storage range; test coverage verifies the range. Latest exact-head CI/review remain pending; Phase 6.56 remains IN_PROGRESS.


**PR #152 exact-head snapshot:** SHA `066ad2c9c9028f6b0935495e3164a61f105c32dd`; backend [47324414215](https://github.com/snchat78-svg/AI-COMP/actions/runs/47324414215) success (pytest + API container); Flutter [47324414489](https://github.com/snchat78-svg/AI-COMP/actions/runs/47324414489) analyze + mobile tests pass, release test APK build is still running; no artifact available yet, Firebase distributable gate skipped. Latest Codex review running; PR #152 open/unmerged. Phase 6.56 remains IN_PROGRESS.

**Review update:** Codex reviewed the code implementation at `066ad2c9c9028f6b0935495e3164a61f105c32dd` and completed with no major issues / no unresolved findings. The three later commits through `6442ee8` are docs-only checkpoint updates; no code changed after the reviewed implementation SHA. Flutter release test-APK build is still running; PR #152 remains open.

## 2026-12-05 — Dashboard learning actions first (Phase 6.56)

- Implementation PR: [#153](https://github.com/snchat78-svg/AI-COMP/pull/153), current implementation head `7fab862e9a537b2042f43227310376dcd20a3318`; exact-head checks are running.

- Starting point: live main HEAD 8a7ca6641493bc0570e5cfbdc7793f1fa11312b6, after PR #152 merged.
- New clean branch: ui/phase-6-56-dashboard-learning-actions-first-2026-12-05.
- Moved the existing Quiz card directly after Study Library and before Previous Exam / API connection settings. Added a student-facing “Choose your next step” section and stable widget keys. The dashboard's visible learning order is now Study Library → Quiz → Previous Exam Papers → connection settings; progress, weak topics and recent sessions remain below.
- Added a widget regression asserting the action order. Existing explicit subject selection, answer-verified quiz eligibility, Previous Exam subject browser, offline library and connection gating are reused without adding a new flow.
- Presentation/order only: no candidate data, subject taxonomy, verification state, API contract, auth, live DB, production migration or secret was changed. All 891 bundled candidates remain NEEDS_REVIEW; no PYQ/VERIFIED claim.
- Phase status unchanged: 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED; Phase 2.2 BLOCKED. Exact PR-head backend, Flutter tests and release test-APK artifact must pass before accepting this UI increment.


## 2026-12-07 — Batch 13 five-subject source preflight

- Added planning-only source preflight `docs/study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-07-13-SOURCE-PREFLIGHT.md` for five existing zero-candidate concepts across Rajasthan History (Bijolia movement), Geography (natural vegetation), Polity (RPSC), Art & Culture (Terah Taali), and Economy (wildlife tourism).
- The preflight records official page/PDF URLs and named section/paragraph/table locators. It deliberately excludes unresolved Bijolia chronology questions, current RPSC office-holder names, uncorroborated Terah Taali counts, and undated tourism/protected-area statistics.
- Research-only: no question drafts, concept/taxonomy IDs, CSV coverage rows, JSON assets or learner data changed. The five zero-candidate IDs were observed in the open PR #156 branch snapshot and must be revalidated against main after PR #156 merges.
- Next data step after PR #156 merge: refresh the canonical CSV from main, revalidate the same five concepts, then produce a bounded parallel Hindi Q&A batch with exact evidence locators and exact/semantic duplicate checks. All candidates must remain NEEDS_REVIEW.


## 2026-12-08 — Phase 6.56 Batch 14 status

- Added 25 source-attributed Hindi Q&A drafts across five existing concepts (Begun movement, drought, State Human Rights Commission, Maand singing and state planning); no taxonomy change. Batch audit: [Batch 14](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-08-14.md).
- Offline Git snapshot: 991 unique candidates; subject totals 495/119/140/135/102; candidate-bearing concepts 96/137; 41 empty; CSV references 992. All remain NEEDS_REVIEW; live DB not queried.
- Implementation commit `9990fe3603dfe6fbe7ba9e67aaa25f291c086961`: Flutter workflow passed; backend 714 passed, one stale documentation assertion failed, 14 warnings. Coverage summary corrected in `3809eb094538e8e4476b604e24d6d66759cd06f1`; corrected-head backend rerun pending/unobserved.
- No live DB import, production migration, independent reviewer approval, VERIFIED/PYQ promotion or phase transition. Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED. Next action: backend retest on corrected head, then next source-preflighted five-concept batch.


## 2026-12-08 — Batch 15 source preflight started

- Re-read the main coverage CSV after Batch 14 and confirmed five still-empty existing concepts: 1818 Treaty, Eki movement, Rajasthan in 1857, major crops and livestock.
- Added official-source preflight `docs/study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-08-15-SOURCE-PREFLIGHT.md` with source links, page/section locators and explicit limits for volatile/historic claims. This is research planning only; no Batch 15 questions have been added yet.
- Next: visually inspect cited PDF pages, then draft a bounded five-concept batch with exact evidence and deduplication. Keep candidates NEEDS_REVIEW.
- Backend CI for Batch 14 had one stale coverage-summary assertion; docs were corrected. A rerun against the corrected head has not been observed. Do not report CI green until it is.


## 2026-12-08 — Phase 6.56 Batch 15 five-concept coverage

- Added 25 Hindi Q&A drafts across five existing concepts: Bikaner–British 1818 treaty, Eki movement, Rajasthan in 1857, major crops and livestock. No taxonomy changes.
- Source locators: Hanumangarh District Gazetteer p.53; RBSE Class XII History pp.147–150 and p.157; Rajasthan Economic Review 2024-25, crop tables pp.102–103 and livestock section p.123.
- Offline snapshot: 1016 unique candidates; History 510, Geography 129, Polity 140, Art & Culture 135, Economy 102; 101/137 concepts candidate-bearing, 36 empty; 1017 CSV references. All remain NEEDS_REVIEW, not live DB or PYQ counts.
- Exact normalized question-stem check against existing assets and within Batch 15: zero collisions. Python and Flutter regression coverage updated.
- Crop values are 2024-25 advance estimates; livestock figures are explicitly dated 2019 census / 2022-23. No independent review, syllabus mapping, live DB import, migration or VERIFIED/PYQ promotion.
- Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED. Exact-head backend/Flutter workflows are the next acceptance gate.


## 2026-12-08 — Batch 15 exact-head CI checkpoint

- Implementation/data/test head: `e3a6465592c496141440ffb1a732d4faafe803f5` (Batch 15 assets plus history schema alignment).
- Backend workflow [48024451542](https://github.com/snchat78-svg/AI-COMP/actions/runs/48024451542) passed: **716 tests passed, 14 warnings**, and API container image build passed.
- Flutter workflow [48024451613](https://github.com/snchat78-svg/AI-COMP/actions/runs/48024451613): Dart analysis and all mobile tests passed. Release-mode test APK build is still in progress; artifact verification/upload have not yet completed. Firebase real-config distributable gate was skipped, so no signed distributable APK is claimed.
- Batch 15 remains draft-only: 25 additions, all NEEDS_REVIEW; independent review, exam-specific syllabus mapping and controlled live DB import remain open. Phase 6.56 stays IN_PROGRESS; no phase transition.


## 2026-12-09 — Phase 6.56 Batch 16: five existing History concepts

- Continued the existing Phase 6.56 on `main`; Batch 15 was not repeated, no new branch and no taxonomy IDs were created.
- Added 25 Hindi Q&A drafts across Tribal Resistance (HIS-TRI-001–005), Praja Mandal Movements (HIS-PM-001–005), Freedom Fighters (HIS-FRE-001–005), Matsya Union (HIS-MAT-001–005), and Formation of Greater Rajasthan (HIS-GR-001–005).
- Updated the History offline parallel asset from 111 to 136 records. Current offline bundle: 1,041 candidates; History 535, Geography 129, Polity 140, Art & Culture 135, Economy 102; candidate-bearing concepts 106/137, empty 31; CSV references 1,042.
- Updated five canonical CSV rows to five Git/offline candidates and `PENDING_INDEPENDENT_REVIEW`; live DB values remain `NOT_QUERIED_LIVE_DB`. All new items remain `NEEDS_REVIEW` and are not PYQs or verified content.
- Added source preflight, duplicate audit, study notes, History tracker updates, canonical coverage/master structure summaries and Python/Flutter regression tests. Normalized duplicate audit found zero collisions against the previous 1,016 records and within Batch 16.
- Sources: Rajasthan Heritage Protection & Promotion Authority (Govind Guru/Samp Sabha); RBSE Class XII History printed pp.157, 159, 161; Rajasthan Foundation freedom-fighter profiles; Rajasthan Legislative Assembly history/cabinet and Secretariat RTI Manual 2023.
- Initial CI exposed stale expectations (1,016 aggregate / 111 History-parallel / old subject snapshot); these were corrected to 1,041 / 136 / History 535 / 1,042 CSV references / 106 populated concepts. Corrected backend run [48230466061](https://github.com/snchat78-svg/AI-COMP/actions/runs/48230466061) passed 717 tests (14 warnings) and API image build. Flutter run [48230466046](https://github.com/snchat78-svg/AI-COMP/actions/runs/48230466046) passed analysis and 49 mobile tests; the release-mode test APK build/verification/upload are still in progress.
- No independent source-review approval, exam-specific syllabus mapping, live DB import, migration, answer-key verification, PYQ promotion or Firebase distributable signing. RBSE PDF page-image QA remains open.
- Phase 6.56 remains `IN_PROGRESS`; 6.57 `PLANNED`; 6.58 and Phase 2.2 `BLOCKED`.


## 2026-12-09 — Batch 17 exact-head CI and source-QA checkpoint

- Exact tested code/source head: `76489af9781dd123a3f591a0e112c133fc9f7699`; current main was at documentation-only commit `5341c974e70b2eca0ee46f904f8e8f3703274878` before this handoff update.
- Backend run [48259922192](https://github.com/snchat78-svg/AI-COMP/actions/runs/48259922192): success, 717 tests passed, 14 warnings, API image build passed.
- Flutter run [48259922150](https://github.com/snchat78-svg/AI-COMP/actions/runs/48259922150): success; analysis + 49 mobile tests passed; release-mode test APK build, verification and upload passed. Artifact [16262493321](https://github.com/snchat78-svg/AI-COMP/actions/runs/48259922150/artifacts/16262493321), SHA-256 `3fbaa89c5ca9a4d4f9f4b3e29e8cf978779e6bdca72a28fe82c291365b7c9b2c`. Firebase real-config signing was skipped, so not a distributable-signed production APK.
- Added a bounded source-QA report for all 25 Batch 17 drafts. Official page/index evidence was cross-checked; NMMA indexed record details support the recorded line counts/material/inscription descriptions, and UNESCO directly states the Ranthambore dense-forest context. This is an AI-assisted research QA checkpoint, not independent reviewer approval; all 25 stay `NEEDS_REVIEW`.
- No live DB, migrations, exam profile/source verification, VERIFIED/PYQ promotion or authenticated device E2E was performed. RSSB official syllabus bytes/hash and complete independently reviewed inventory/mappings remain open. Phase 6.56 remains IN_PROGRESS; 6.57 remains PLANNED and must not start yet.


## 2026-12-09 — Batch 18 and Previous Exam fallback handoff

- Previous Exam mobile empty/error state now shows direct RSSB CET Graduation Level 2024 paper + final-key links. The client route was already correctly scoped; the API's verified-only policy and empty official-paper/answer-key ingestion queue explain why no topic questions appeared.
- Four papers are listed in `docs/study-notes/RAJASTHAN_CET_2024_OFFICIAL_PREVIOUS_PAPERS.md`. Direct PDFs could not be fetched from this runtime. No parsed questions, hashes, matched key pairs or topic classifications have been added to the verified PYQ pool.
- Batch 18 adds 25 Hindi drafts to five previously empty Rajasthan Geography concepts. Total 1,091 unique offline drafts; subject totals 555/159/140/135/102; 116/137 concepts populated, 21 empty; CSV references 1,092. All candidates NEEDS_REVIEW; exact-normalized stem check returned 0 collisions against prior 1,066 and within batch.
- New tests cover the RSSB PDF fallback, Batch 18 asset counts and review-pending topic coverage. Exact-head CI pending after all main commits.
- No live DB import, production migration, independent reviewer approval, source verification, exam-syllabus mapping or VERIFIED/PYQ promotion.
- Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED.


## 2026-12-09 — Batch 18 exact-head validation status

- Source/test SHA `4baa0d2166a1d7c00e66501cf9aa86b11ddd17be` is the last code/test head verified for this increment.
- Backend [48324804350](https://github.com/snchat78-svg/AI-COMP/actions/runs/48324804350): 719 passed, 14 warnings; API container build passed.
- Flutter [48324804672](https://github.com/snchat78-svg/AI-COMP/actions/runs/48324804672): Dart analysis and 50 mobile tests passed. The release-mode test APK build was still running at the time of this registry update; no artifact verify/upload result is yet confirmed.
- Phase 6.56 remains IN_PROGRESS. No verified historical question data, live DB migration/import, reviewer attestation or phase transition is claimed.


**2026-12-10 continuation:** Exact latest pre-refresh main head `042e470cfef5089273204aa1df11c104170f6ae4` has successful backend run [48325463112](https://github.com/snchat78-svg/AI-COMP/actions/runs/48325463112) and Flutter run [48325463105](https://github.com/snchat78-svg/AI-COMP/actions/runs/48325463105). Flutter artifact [16297401366](https://github.com/snchat78-svg/AI-COMP/actions/runs/48325463105/artifacts/16297401366) is a test APK (real Firebase distributable gate skipped), not signed production. The five urban-centre candidates RGEO-URB-001–005 now cite the later official Economic Review 2024-25 printed p.71, with the values still identified as Census 2011 and all status NEEDS_REVIEW. PDF screenshot access failed; visual QA/independent sign-off remain open. Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 and 2.2 BLOCKED.

## 2026-12-10 — Batch 19 exact-head CI rerun status

- Latest regression/doc fix commit: `bd80f1b78b00455bdcba1d0b2212c97963b9c9fe` (formats the canonical snapshot assertion as `1,117`). Backend exact-head run [48474578393](https://github.com/snchat78-svg/AI-COMP/actions/runs/48474578393) has been created and is still in progress/initialization; pytest and API image build have not yet completed, so no backend pass is claimed.
- Flutter exact content/test head `e141f3592cff0dfe2a460c70b0a0685ccd530857`: Dart analysis passed and all **50 mobile tests passed**. Release-mode APK build is still running in [48474357999](https://github.com/snchat78-svg/AI-COMP/actions/runs/48474357999); verification and upload are pending; no new APK artifact is yet confirmed. The real Firebase distributable gate was skipped, so only a CI test APK can be claimed if artifact upload succeeds.
- The preceding exact-head backend run [48474411476](https://github.com/snchat78-svg/AI-COMP/actions/runs/48474411476) passed 719 tests / 14 warnings but failed one documentation snapshot assertion because the test expected `1117` while the canonical docs format `1,117`. The assertion is now corrected; rerun pending.
- Batch 19 remains 26 NEEDS_REVIEW drafts, no production DB, migration, PYQ or VERIFIED content changed. Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 and 2.2 BLOCKED.
- Next: confirm run 48474578393 completes with all backend tests and API image build, then verify the APK artifact from run 48474357999.


## 2026-12-10 — Batch 20 implementation handoff

- Phase 6.56 remains IN_PROGRESS. Ten UNESCO-attributed Hindi candidates added to the existing Hill Forts concept; no new taxonomy.
- Bundle/test/docs commit is being validated on main. Do not report Batch 20 CI green until checks for that exact SHA complete.
- Remaining phase gates: official exam syllabus source bytes/hash and topic inventory/mapping; independent review of drafts; controlled live DB migration/import and live learner parity; actual official paper/final-key retrieval and topic mapping; authenticated device E2E. Phase 6.57 remains PLANNED and must not start before these gates.


## 2026-12-10 — Batch 21 implementation handoff

- Phase 6.56 remains IN_PROGRESS. Ten Revenue Administration and eight Havelis candidates added to existing concepts; all NEEDS_REVIEW.
- Batch 21 backend/mobile regression and documentation changes are in the current main commit under CI. Do not claim Batch 21 validated until both workflows pass on the exact SHA.
- Remaining first-pass Rajasthan gaps begin with Police Administration, followed by RTI & Citizen Services, Women & Child Commissions, stepwells, temples and further heritage/culture concepts. Continue in parallel without taxonomy changes.


## 2026-12-10 — Batch 22 implementation handoff

- Phase 6.56 remains IN_PROGRESS. Ten Police Administration and ten Stepwells / Chand Baori candidates added under existing concept IDs; all remain NEEDS_REVIEW.
- Batch 22 exact-head backend/mobile regression and documentation commit validation is pending. Do not report it green until both workflows pass on that exact SHA and the release-mode test APK is verified/uploaded.
- Remaining Rajasthan gaps include RTI & Citizen Services, Women & Child Commissions, temples, chhatris/monuments, dialects, tribes and the remaining Economy concept. Continue without taxonomy changes and do not advance Phase 6.57 early.

## 2026-12-15 — Phase 6.56 exact-main CI and source QA handoff

- Current main HEAD: `74f83758a9217401a14c960cd6e0886b3317c9b0`; prior code/content HEAD: `58761b0daa2ebbeacb3fb566ed1f4f96c1168212`. Open PRs #146/#145/#129 inspected only; main-only work preserved.
- Exact-head backend run [49439599227](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439599227): **742 passed, 14 warnings**, API image build SUCCESS. Exact-head Flutter run [49439599598](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439599598): analyze SUCCESS, **60 tests passed**, release APK build/verification/upload SUCCESS.
- CI test artifact [16832319242](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439599598/artifacts/16832319242), 25,728,936 bytes, SHA-256 `7a1e0070c123648e4c70911fb35e87516aef27dca78bd8101ea0c4b8b4a0eb6a`. Firebase real-config distributable gate SKIPPED; not a production-signed APK.
- Chapter 2–8 batch structural QA: 300 rows, unique IDs/stems, all 300 concept IDs resolve with exact taxonomy labels, all printed pages fall within chapter ranges, all HTTPS/source provenance/Hindi/NEEDS_REVIEW checks pass. No source-fact review.
- Official RBSE PDF page-image endpoint inaccessible in the supported viewer; search produced no accessible PDF result and the original attachment was not mounted. Visual QA and independent review remain blocked; no bypass/mirror used.
- Catalogue state on main is 5 subjects / 34 topic groups / 181 concepts; the current run instruction states 28/137 as canonical. Treat as an unresolved hierarchy discrepancy; do not add/remove concepts or claim canonical alignment until reconciled.
- Phase 6.56 **IN_PROGRESS**; Phase 6.57 **PLANNED/gated**; Phase 6.58 and Phase 2.2 **BLOCKED**. No live DB, migrations, secrets or review states changed.

**Next:** secure normal official PDF page-image access, then independently review source facts. Do not promote any candidate yet.


## 2026-12-15 — RBSE Class X Rajasthan Ko Jano Part 2, Chapter 1 (Phase 6.56)

- User-uploaded 119-page PDF `Rajasthanpart2_ class 10.pdf`, SHA-256 `4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb`, visually reviewed for printed pp.1–8 (PDF pp.7–14).
- Added 33 Hindi Q&A drafts `RKJ10P2-001–033` from printed pp.1–6: History 10, Geography 18, Art & Culture 2, Economy 3. Printed pp.7–8 are chapter summary/exercises; they were checked against earlier facts and yielded no non-duplicate additions.
- Added seven offline concepts (two new topic groups): History regional names, source classification, archaeological sources, foreign travellers; Geography river-basin classification and other saline lakes; Economy merchant communities/trading houses. Catalogue is now **5 subjects / 36 topic groups / 188 concepts**.
- Existing 2,008-row bundle screened: 0 ID collisions and 0 normalized exact-stem collisions. New offline bundle total **2,041** (History 633, Geography 289, Polity 227, Art & Culture 719, Economy 173). All 33 remain `NEEDS_REVIEW`.
- New asset is included in LocalQuestionBankDrafts, pubspec assets and OfflineStudyLibraryScreen; regression tests cover totals, page locators and concept mappings. Dashboard, login, Previous Exam and quiz behavior unchanged.
- `source_url` points to the public RBSE book-index page, not a claimed direct PDF URL; exact uploaded-file digest and PDF/printed-page locators are stored on every row.
- No live DB writes/migrations, independent reviewer approval, official exam-syllabus mapping or VERIFIED/PYQ promotion. Phase 6.56 IN_PROGRESS; 6.57 PLANNED/gated; 6.58 and Phase 2.2 BLOCKED.
- Exact-head CI for this commit is pending; no APK readiness or production-signing claim.

**NEXT ACTION:** process Chapter 2, printed p.9 onward, page by page; keep all AI-authored material NEEDS_REVIEW until independent review.



## 2026-12-15 — Taxonomy ledger regression correction

- Backend run [49463908124](https://github.com/snchat78-svg/AI-COMP/actions/runs/49463908124) on commit `0b152ba6` reported 739 passed / 3 failed. All three failures were stale `181` concept/coverage-row assertions in `tests/test_rajasthan_offline_library_bundle.py`; no runtime/API/database behavior failed.
- Updated assertions to 188 catalogue/CSV concept rows. Seven new supplementary concepts have `seed_candidates_in_git=0` because their Q&A drafts are held in the source-specific offline asset rather than core seed rows; the ledger therefore has 147 positive seed rows and 41 zero core-seed rows, with the existing core seed-reference sum unchanged at 1,622.
- Latest offline asset and app code are unchanged in this corrective commit; Flutter analysis is checked separately on the preceding app-code SHA.


## 2026-12-21 — GK 20 Dec SR-6–SR-10 extraction intake

- Source extraction workflow [50815465448](https://github.com/snchat78-svg/AI-COMP/actions/runs/50815465448) succeeded; artifact [17444871082](https://github.com/snchat78-svg/AI-COMP/actions/runs/50815465448/artifacts/17444871082) verified.
- 5 papers / 164 PDF pages / 600 expected paper-question appearances: SR-6 SI GK & GS 100; SR-7 Senior Teacher GK Group-A 100; SR-8 Ayurveda Lecturer 40 GK + 110 subject; SR-9 Junior Chemist 50 GK + 100 chemistry; SR-10 Lecturer & Coach GK Group-D 100.
- Full source SHA-256, extraction quality, key provenance and resume sequence: [SR-6–SR-10 extraction audit](study-notes/GK_20_DEC_2026_SR6_TO_SR10_EXTRACTION_AUDIT_2026-12-21.md).
- Extraction only; none of the 600 is yet an app-imported complete Hindi question. Existing 250 bundle remains unchanged. Do not import raw/noisy OCR or present model-key answers as final.
- **Next:** question-by-question Hindi transcription + four options + answer-key reconciliation + Hindi explanations + canonical topic mapping + count/duplicate tests, followed by the separate Previous Paper review-candidate lane.


## 2026-12-21 continuation — question-level no-omission tracker and quality checks

- Added [GK_20_DEC_2026_SR6_TO_SR10_QUESTION_TRACKER.csv](../sources/manual-paper-intake/GK_20_DEC_2026_SR6_TO_SR10_QUESTION_TRACKER.csv): **600 unique candidate IDs, exactly covering Q1–100 (SR-6), Q1–100 (SR-7), Q1–150 (SR-8), Q1–150 (SR-9), and Q1–100 (SR-10)**. This is a no-omission checklist, not yet learner-facing question data.
- SR-8 Q1–40 have initial source-page mapping (PDF pp.1–16) from the embedded-text section labels. Their transcription, option, key-to-source, Hindi explanation and topic review status remain pending; page mapping does not mean content review is complete.
- Added `scripts/validate_gk20dec_sr6_to_sr10_tracker.py` to fail if any of the 600 question IDs are missing/duplicated, if SR-8 (40 GK + 110 subject) or SR-9 (50 GK + 100 subject) section boundaries drift, or if any row is prematurely marked imported.
- A quality issue was found in the earlier SR-3/SR-4 shared GK Q38 explanation: it contradicted its own option-4 answer. Corrected both draft explanations to match Census 2011 data: Sri Ganganagar 36.6% (highest) and Dungarpur 3.8% (lowest); both remain independent-review pending. Supporting data: Open India Data citing Census of India 2011, https://openindiadata.org/rajasthan/sc-population-share.
- Hardened the extraction workflow (commit `1f9b47f6388f79aca3ff89008c576937438db1d5`) so its next successful run also commits page-indexed source text and manifest into `docs/sources/manual-paper-intake/raw-extraction/GK_20_DEC_2026_SR6_TO_SR10/`, making the source text durable beyond the 7-day Actions artifact expiry. Current persistence run: [50824026623](https://github.com/snchat78-svg/AI-COMP/actions/runs/50824026623), in progress at last check; verify its conclusion and resulting commit before declaring durable extraction done.
- Added SR-6–SR-10 question coverage validator (commit `50268832551dfaebdfe34f4e23b9a965ed08bcef`). Added 600-row question tracker (commit `d6d786a78c0ba119645cbabc8677b96131f8f81d`), then SR-8 Q1–40 page map (commit `794e6eb696d40029a2629cce0322e9e0e4d618e0`). Corrected prior shared GK Q38 explanation for SR-3/SR-4 (commit `51966f4a94aaad1ff17693812eafb55d8bf2383c`).
- **No SR-6–SR-10 question has been imported into the learner Previous Paper UI yet.** All 600 tracker rows are `NOT_IMPORTED`; do not describe the tracker as question content. Next work is source-page transcription and Hindi four-option conversion in batches, answer-key reconciliation, explanation-writing, topic mapping, QA, then app asset/loader/test updates.


## 2026-12-21 — latest continuation checkpoint (supersedes earlier intake-only notes)

**Source extraction and preservation are complete.** The five 20-Dec GK/RPSC source papers (SR-6 through SR-10) were extracted across 164 PDF pages. The extraction artifact's text is now permanently in Git at `docs/sources/manual-paper-intake/raw-extraction/GK_20_DEC_2026_SR6_TO_SR10/`: manifest, page-index CSV and all five page-wise text files. Recovery workflow [50827356277](https://github.com/snchat78-svg/AI-COMP/actions/runs/50827356277) succeeded (another successful recovery run is [50827238085](https://github.com/snchat78-svg/AI-COMP/actions/runs/50827238085)). Do not repeat OCR/extraction unless source PDFs change.

**No-omission tracker:** `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR6_TO_SR10_QUESTION_TRACKER.csv` has 600 unique sequential IDs: SR-6 100, SR-7 100, SR-8 150, SR-9 150, SR-10 100. SR-8 is split 40 GK + 110 subject; SR-9 is split 50 GK + 100 chemistry. Direct validation on 2026-12-21 confirmed 600 rows, 600 unique IDs and all five expected per-paper question ranges. Exactly 40 SR-8 Q1–Q40 rows are marked imported; 560 others remain NOT_IMPORTED.

**App import completed for the first batch:** SR-8 GK Q1–Q40 are in `apps/mobile/assets/question_bank/gk_20_dec_2026_sr8_q1_40_candidates.json`, each with Hindi stem, four Hindi options, RPSC official final-key answer, Hindi explanation draft, exam/page provenance, canonical concept mapping and `NEEDS_REVIEW`. `apps/mobile/lib/data/local_previous_paper_candidates.dart` now loads this alongside the untouched original 250-item asset, for 290 combined review-only records. `pubspec.yaml` includes the asset. The Previous Paper UI now distinguishes official-final-key items from model-key-only items and displays their Hindi answers/explanations. Topic labels and canonical ‘अन्य प्रमुख झीलें’ topic were added; coverage ledger and catalogue tests were updated. No new candidate is eligible for verified history or Quiz. No live DB write occurred.

**Review boundary:** SR-8 Q1–Q40 Hindi drafts and topic maps still require page-image proofing and independent fact review (notably Q31 has a map on PDF p.12). Remaining SR-8 Q41–Q150 plus all SR-6/SR-7/SR-9/SR-10 items are not yet in the app. SR-6/7/9/10 answers are currently sourced from model keys, not final keys. Never claim all 600 app imports are done.

**CI:** Python test run [50827558023](https://github.com/snchat78-svg/AI-COMP/actions/runs/50827558023) exposed one last snapshot assertion expecting 119 zero-count topics instead of 120. It was corrected in commit `ac8f998e3a1f69d5cc720c3bb6427f87e2dd649b`; new Python run [50827945857](https://github.com/snchat78-svg/AI-COMP/actions/runs/50827945857) was queued at checkpoint. Flutter analyze and mobile client tests passed on commit `bd9783c0f74d8ce306a61339e6528db2c9e3c9b2` run [50827356329](https://github.com/snchat78-svg/AI-COMP/actions/runs/50827356329); release APK build had not yet completed at the last check. Recheck current Actions status before claiming final green.

**Resume next — continue from here, do not redo extraction:**
1. Finish SR-8 Q1–Q40 page-image proofing and independent answer/explanation/topic audit. Correct any questionable OCR/translation before promoting.
2. Build the next app-ready batch SR-8 Q41–Q150 (110 subject questions) with all four Hindi options, final-key answers and Hindi explanations; map to Ayurveda/Prasooti Tantra concepts. Import into separate review-only asset with count validation.
3. Then process SR-9 Q1–Q50 GK / Q51–Q150 Chemistry, followed by SR-6, SR-7 and SR-10. Obtain final answer keys for SR-6/7/9/10 before final-answer promotion; label model keys provisional until then.
4. Update tracker statuses only after a batch actually exists in the app asset and its loader/tests pass. Re-run no-gap tracker and duplicate/source-page checks. Maintain separate paper appearances even when common GK stems recur.


## 2026-12-21 update — SR-8 full page map and final-key ledger

- Mapped **all SR-8 Q1–Q150** to PDF pages in the no-omission tracker. Q41–Q150 page map was generated from page-indexed embedded text; Q77 crosses the printed page boundary in OCR and was manually placed on PDF p.28. There are no unassigned SR-8 question pages.
- Added `docs/sources/manual-paper-intake/answer-keys/SR8_PRASOOTI_TANTRA_FINAL_KEY_2026-10-28.json` containing all 150 keyed options and no deleted questions. The key is attributed to the RPSC final key dated 28-10-2026 and carries the RPSC PDF URL. Its option table was transcribed from a secondary web copy of the final key; any future conflicting value must be checked against the RPSC-hosted PDF. See [key transcription page](https://dailysarkarijobs.com/rpsc-lecturer-ayush-final-answer-key-2026/) and official [RPSC key PDF](https://rpsc.rajasthan.gov.in/Static/AnswerKeys/AD471DFF-8865-438B-8E7C-EA0832B5DEEF.pdf).
- Updated all 150 SR-8 tracker rows to indicate final-key option mapping is available. For Q1–Q40, the app candidate answers were checked against this 150-answer ledger. Q41–Q150 answer key is recorded, but questions/options/explanations still need Hindi authoring and app import.
- Added `tests/test_gk20dec_sr6_sr10_tracker.py`: checks all 600 paper question numbers exactly once, paper splits, all SR-8 page mappings, 40 imported candidate rows only, and Q1–Q40 candidate answers against the 150-option final key. Python run [50828463243](https://github.com/snchat78-svg/AI-COMP/actions/runs/50828463243) completed successfully before this final-key test was added; current validation run [50828754352](https://github.com/snchat78-svg/AI-COMP/actions/runs/50828754352) includes the key-alignment test and is running. Latest known complete Python success: run [50828083162](https://github.com/snchat78-svg/AI-COMP/actions/runs/50828083162) (for checkpoint docs/asset state, before the full-key validator addition).
- The next app-content batch remains SR-8 subject Q41–Q150 (110 questions), now with both source pages and final-key option numbers recorded. No answer/explanation is to be invented where Ayurvedic source facts need verification.


## 2026-12-21 latest batch checkpoint — SR-8 Q61–Q70 added

- Added `apps/mobile/assets/question_bank/sr8_subject_q61_70_candidates.json`: 10 additional subject MCQs (Q61–Q70), each with Hindi stem, exactly four Hindi options, RPSC official final-key answer, Hindi explanation draft, PDF page, concept/topic hint and source provenance. All remain `NEEDS_REVIEW`, candidate-only, no live DB writes, no Quiz/verified-history promotion. Commit `7bbedbadfcd6a14b2951657b9e30b2ca4a38ee53`.
- Loader now loads five candidate assets (original 250 + SR-8 GK Q1–40 + subject Q41–50 + Q51–60 + Q61–70), for **320 total local review candidates**, of which **70 are SR-8 Q1–Q70**. Added asset to pubspec; added loader guards for count, Q number range, four Hindi options, answer/explanation, final-key status and review-only status. Loader commit `cf3cd1c0c6c2bf4aa99cb792a283ffb7098927e7`; pubspec commit `f96a24bd412b0b6c3c23ee24a24bb76eb7ea04ab`.
- Added Flutter test for SR-8 Q61–Q70, and updated combined count expectation to 320 (test commit `3476e34efb670f4e25a4f4759ae9c17b156c1826`). Added/updated Python tracker assertions to require exactly the first 70 SR-8 questions imported, and to compare all imported answer options to the recorded 150-item final key (Python test commit `94e2fe4cf9f134ef51f8fe2e087b3538fdbdf09d`).
- Updated tracker SR-8 Q61–Q70 as imported into the review-only asset; remaining SR-8 Q71–Q150 and all SR-6/7/9/10 questions remain NOT_IMPORTED. Tracker update commit `59e79f897a94dac00a572717224d2a35d3f05192`. Current totals: **70/600 imported; 530/600 remain**.
- Source page and key checks for this batch: SR-8 Q61 p.22 (key option 1), Q62–64 p.23 (1, 3, 1), Q65–67 p.24 (4, 2, 2), Q68–70 p.25 (4, 4, 3). Full options and answer choices were matched to the repository's SR-8 final-key ledger; explanations for Q62–64 and Q69 are explicitly marked as draft with primary-text verification pending.
- A prior Flutter run [50830317825](https://github.com/snchat78-svg/AI-COMP/actions/runs/50830317825) failed because it expected the previous 300-item combined count; it ran before the test was updated for Q51–Q60. The latest Flutter run for the 320-item test source is [50830762790](https://github.com/snchat78-svg/AI-COMP/actions/runs/50830762790), currently in progress; latest Python runs [50830785062](https://github.com/snchat78-svg/AI-COMP/actions/runs/50830785062) and [50830825989](https://github.com/snchat78-svg/AI-COMP/actions/runs/50830825989) are in progress at checkpoint. Do not report latest CI green until they finish.
- Durable OCR/source preservation recovery [50830427770](https://github.com/snchat78-svg/AI-COMP/actions/runs/50830427770) completed successfully; no need to rerun extraction.

**Next resume point:** continue SR-8 subject Q71–Q80 from the archived `sr8-all-pages.txt` (page 26 onwards), use the official final-key ledger for options, transcribe Hindi options/stem, author cited Hindi explanations, add a 10-question review-only asset and loader/test/tracker updates. Then continue sequentially through Q150, followed by SR-9, SR-6, SR-7 and SR-10. Keep source-page and question-number coverage intact; never skip a batch.


## 2026-12-23 — Phase 6.56 continuity + Batch 18 page-image QA gate recheck

- Reconciled live default branch `main` at code/test HEAD `600a5f8bfaec3165c53c74f0a06584bf5d2a3970` (latest commit at check time). No branch or PR was created; open PRs #129, #145 and #146 were inspected for awareness only.
- The latest checkpoint tail records SR-9 Q33 completion and the SR-6–SR-10 GK-first extraction/import work as complete for the currently scoped GK portions. The older top-of-file SR-9 Chemistry Q51–Q60 next-action note is stale relative to the later appended handoff; do not restart those earlier GK batches. The most recent explicit user-facing handoff says GK-first import is complete and awaits the next paper batch (10–15).
- Batch 18 visual QA was re-attempted through the supported repository search for the five concept IDs (RGEO-NMM, RGEO-ENR, RGEO-TRI, RGEO-TRN, RGEO-URB) and the Batch 18 page-render/screenshot artifact. No reproducible render artifact, exact source-page locators, or matching page-image asset was returned. The previously documented screenshot endpoint remains inaccessible. No unofficial mirror, unsupported endpoint, TLS bypass, or substitute image was used; therefore **no visual QA or independent reviewer approval is claimed**. Batch 18's five drafts remain NEEDS_REVIEW.
- Exact-main-HEAD backend workflow [#50991946032](https://github.com/snchat78-svg/AI-COMP/actions/runs/50991946032) SUCCESS on `600a5f8`: **789 passed, 14 warnings**, API container image build SUCCESS. Exact-main-HEAD Flutter workflow [#50991945924](https://github.com/snchat78-svg/AI-COMP/actions/runs/50991945924) SUCCESS: Dart analysis, mobile tests, release-mode CI APK build, APK verification and upload all SUCCESS. Firebase distributable configuration gate was SKIPPED; this is a CI test APK, not a Firebase-configured production distributable.
- Flutter artifact [#17518957506](https://github.com/snchat78-svg/AI-COMP/actions/runs/50991945924/artifacts/17518957506), `ai-comp-mobile-android-apk`, 26,250,637 bytes; GitHub artifact digest `sha256:a7d8b00b583082164c938b5b4deb04d4d7dd2471f21b3d266dd5a87302f30bc9`. No downloaded APK digest was measured in this run.
- Phase states unchanged: **6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; Phase 2.2 BLOCKED** at operational official-source reachability. Previous Exam verified lists remain empty until all official-paper/final-key/extraction/topic/reviewer gates pass. No production DB, migration, secrets, reviewer credentials or candidate status were changed.

**NEXT ACTION:** obtain the supported Batch 18 page-render artifact and exact page locators for all five RGEO concepts, then perform image-based QA; do not advance to Phase 6.57 until every Phase 6.56 gate passes.


## 2026-12-26 — Phase 6.56: official page-image retry and exact-HEAD CI regression repair

- Reconciled live `main` at `db4ad5bfe4dcbffc47238e144b10aebab627fc85`; open PRs #129, #145 and #146 were inspected for awareness only. No branch or PR was created.
- Re-attempted original CGWB Ground Water Year Book 2021–22 page-image QA through the supported PDF viewer and screenshot route (PDF page 25 / printed page 16, Table 4). PDF text remains accessible and confirms the five Batch 18 basin-area values, but the screenshot service returned an internal/inaccessible error. Therefore no visual QA or independent review is claimed; Batch 18 remains 25/25 NEEDS_REVIEW.
- Exact-main CI diagnosis: backend [#51766833585](https://github.com/snchat78-svg/AI-COMP/actions/runs/51766833585) failed one assertion (789 passed, 1 failed, 14 warnings): catalogue concept count observed 379 vs stale expected 357; supplementary India GS taxonomy is 46 vs expected 42. This is recorded as hierarchy drift, not silently accepted or changed because canonical hierarchy/count reconciliation is still required. Flutter [#51766774571](https://github.com/snchat78-svg/AI-COMP/actions/runs/51766774571) failed Dart analysis because ten tests referenced nonexistent `questionTextEnglish`; the actual model field is `originalQuestionTextEnglish`. Mobile tests and APK steps were skipped; no artifact was produced. Firebase distributable gate was skipped.
- Bounded repair: corrected those ten test references to the existing model getter only. No candidate content, taxonomy, database, migration, secrets, review state, Previous Exam or Quiz behavior was changed. Backend count mismatch is intentionally left unresolved pending canonical taxonomy reconciliation.
- Phase states remain **6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; Phase 2.2 BLOCKED** at operational official-source reachability. No exact-main APK artifact is available for this head; no APK-ready claim.

**NEXT ACTION:** verify the exact-main-head backend and Flutter workflows after this regression-test correction; keep the 379-vs-357 catalogue hierarchy mismatch explicit and do not start SR-34 Indian/World GK before the Rajasthan-first scope is reconciled.


### 2026-12-26 — CI artifact inspection addendum

- The newest available Flutter APK artifact found during this run is [artifact #17736463188](https://github.com/snchat78-svg/AI-COMP/actions/runs/51506956796/artifacts/17736463188), from older main SHA `f3b6ca946fc88a37858929f0a74ca67a41547f33` (not the current main HEAD). Flutter workflow #51506956796 passed Dart analysis, mobile tests, release-mode test APK build, APK verification and upload; the Firebase-configured distributable gate was SKIPPED.
- Downloaded and inspected ZIP: 26,517,394 bytes; GitHub digest `sha256:bf8c19a991c3a3263e7e9c1c59067e64777f606f8673c45f89e4437e05c6469c`. It contains `app-release.apk` (56,108,799 bytes), SHA-256 `3d72d6ebc48bce6ef8101d31d16a4edf35e3bc5a4137b92ae679692116ed5d07`. This is an older CI test APK only and does not validate or represent the current main HEAD.


## 2026-12-29 — Phase 6.56 exact-main CI reconciliation and APK workflow test contract

- Live main HEAD at start of this work unit was 431c3dd06461a17406370a2f99d611d811532075. Open PRs were inspected for awareness only; no branch or PR was created. Repository default branch remains main.
- Exact-HEAD Actions on 431c3dd: Backend run [#52272552657](https://github.com/snchat78-svg/AI-COMP/actions/runs/52272552657) failed with **789 passed, 1 failed, 14 warnings**. The single failure was a stale test assertion requiring a mandatory Firebase-distributable step, while the current Flutter workflow intentionally emits a clearly labelled CI preview when the Firebase secret is absent. Flutter run [#52272552658](https://github.com/snchat78-svg/AI-COMP/actions/runs/52272552658) failed with **70 passed, 153 failed**. Dart analysis, release-mode APK build, APK verification and upload all passed; mobile tests then exposed a shared SR-30 candidate-loader validation failure cascading across Previous Paper tests, plus four 10-minute topic-screen timeouts. The first loader exception says SR-30 candidates fail the uniqueness/four-option/source/final-key/review-only guard; it remains unresolved and must be traced to the exact offending asset/field before changing the guard.
- Flutter run artifact [#18040529072](https://github.com/snchat78-svg/AI-COMP/actions/runs/52272552658/artifacts/18040529072) was present, 27,882,783 bytes, SHA-256 c9652fa4260b0680f3772fab70932c1b0b257adf2b1b255d4a8f8397ed1522c6, built from HEAD 431c3dd. This is a CI workflow APK artifact; its production signing/distributable status is not established and it must not be described as store-ready.
- Corrected the stale Backend workflow contract test only: tests/test_chapter_2_hindi_first_language.py now checks the actual conditional Firebase provenance and explicit CI-preview label, rather than demanding the removed unconditional Firebase gate. Commit [458e3d5](https://github.com/snchat78-svg/AI-COMP/commit/458e3d5431dd025e78c214b6760aaca8c7c0baaf). No CI run was returned for this test-only commit because the current workflow path filters do not include this test path; no passing test result is claimed for 458e3d5.
- No question content, topic hierarchy, database, migration, secret, reviewer state or candidate status changed. Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED/GATED; Phase 6.58 BLOCKED; Phase 2.2 BLOCKED on official-source operational reachability. Existing candidates remain NEEDS_REVIEW; no PYQ promotion or live DB writes.

**NEXT EXACT ACTION:** trace and fix the first SR-30 _readSeriesGkAsset rejection with a focused regression, then rerun the full Flutter suite and Backend tests on the resulting exact main HEAD; do not begin Phase 6.57.


## 2026-12-30 — SR-41 to SR-45 raw source extraction initiated

- User-requested SR-41–SR-45 source pre-processing was started on the existing default branch `main`; no branch or PR was created. Immediately before the workflow addition, live main was `63c022370c6deee85cbe64b606dfb3bcc0f8d33b` and the new workflow path was confirmed absent.
- Five original source PDFs were confirmed in `docs/sources/`: `41. gk.pdf` (Git blob `b3874974e5921063e4d2d2b5a1d66a113617a79b`, 1,098,025 bytes), `42. gk.pdf` (`0aced6c4bd34ac1d074df684303d6d1f89071278`, 1,070,765 bytes), `43. gk.pdf` (`825e7af2b381e614cf620f58f66e88edd4950fc7`, 1,037,787 bytes), `44. gk.pdf` (`daa19525382df9a39497fafe596e4f4a48221de9`, 1,004,235 bytes), and `45. gk.pdf` (`0b2f59d0c20e616e31981eba64babced89e12865`, 944,888 bytes). These are Git blob IDs, not computed file SHA-256 values.
- Added `.github/workflows/extract-gk-20-dec-sr-41-to-45.yml` by adapting the established SR-36–SR-40 extraction workflow. The new workflow renders every PDF page, extracts embedded text or Hindi+English OCR, records per-page method/locator and a computed PDF SHA-256 manifest, retains every page image as a workflow artifact, and persists text/index/manifest under `docs/sources/manual-paper-intake/raw-extraction/GK_20_DEC_2026_SR41_TO_SR45`. Each page explicitly remains `needs_visual_review=true`; OCR is not treated as question verification. Persist step fetches and rebases onto latest `main`, then makes a normal non-force push; rebase conflicts fail safely.
- Workflow commit: [9551add4a6f693e0318e56f31fa21352bd141f7b](https://github.com/snchat78-svg/AI-COMP/commit/9551add4a6f693e0318e56f31fa21352bd141f7b). Exact-commit extraction run [#52679810730](https://github.com/snchat78-svg/AI-COMP/actions/runs/52679810730) and backend test run [#52679810853](https://github.com/snchat78-svg/AI-COMP/actions/runs/52679810853) were both IN_PROGRESS at this checkpoint; do not claim extraction completed or backend CI passed for this commit until their terminal results are read.
- At parent HEAD `63c022370c6deee85cbe64b606dfb3bcc0f8d33b`, backend run [#52677527709](https://github.com/snchat78-svg/AI-COMP/actions/runs/52677527709) was SUCCESS. Flutter run [#52677527690](https://github.com/snchat78-svg/AI-COMP/actions/runs/52677527690) remained IN_PROGRESS at inspection: dependency resolution, Dart analysis, release-mode CI APK build, APK verification and upload had passed, but `flutter test` had not completed. Its available preview artifact [#18211111314](https://github.com/snchat78-svg/AI-COMP/actions/runs/52677527690/artifacts/18211111314) had GitHub digest `sha256:2f158960c5ce116ca8bf71e58ea92f708d4fb87d43f2207f5d6945844bd7b91f`; it is not evidence of a passing mobile test suite or a Firebase-configured signed distributable.
- No SR-41–SR-45 cover identity, official answer key, question numbers, question text/options, answer, topic mapping or question candidates have been confirmed yet. No SR-41–SR-45 app asset, loader, pubspec, tracker, candidate count, live DB row, verified PYQ or learner-facing Previous Exam entry was added in this work unit. Do not guess unreadable OCR. App import remains subject to the already-recorded SR-38–SR-40 source-order backlog, cover/key checks, duplicate checks, page-level validation and NEEDS_REVIEW safeguards.
- Phases remain: 6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; Phase 2.2 BLOCKED at operational official-source reachability. No live DB writes, migrations, secrets/reviewer changes, candidate promotion or security bypass.

**NEXT EXACT ACTION:** inspect the completed SR-41–SR-45 extraction run and its page-render artifact, verify each cover identity and locate the matching official answer key before creating any app candidates; keep the SR-38–SR-40 app-import order intact.
