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

## 2026-12-27 — Batch 18 official source-text corroboration

- Official Finance Department Economic Review 2024-25 searchable text, printed p.71, confirms all five RGEO-URB city/urban-agglomeration values and identifies them as Census 2011. Supported page-image screenshot failed; all five remain NEEDS_REVIEW and visual/independent review gates are not passed.
- The exact official source URL and printed-page/section locator are recorded in the candidate provenance and the Batch 18 study-note audit. No content promotion or live data changes.

**NEXT:** retry supported page-image access for the official Economic Review printed p.71; do not clear RGEO-URB review status based on text extraction alone.

---

## 2026-12-27 — Source-priority and official page-image gate correction

- SR-30 Group-B remaining Rajasthan-GK OCR holds Q88–Q93/Q95 were retried against the official RPSC question-paper PDF URL `https://rpsc.rajasthan.gov.in/Static/PreviousQuestionPaper/6FFF087D-A7E3-4B0B-8562-4BF044952FFA.pdf`; supported PDF access failed. Official final-key choices are known, but complete question stems/options are not. Keep these rows held; no guessed import.
- SR-28 Q61–Q70 are Statistics and tracker status explicitly defers them until the Rajasthan/Indian-GK sweep is complete. The higher-level Rajasthan-first/Indian-GK-next order takes precedence over the stale immediate Q61–Q70 handoff.
- Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; Phase 2.2 BLOCKED on operational official-source reachability.

**NEXT:** continue the earliest unresolved Rajasthan-GK tracker item across SR-26–SR-35 from an accessible official/authorized source page; do not advance to SR-28 Statistics until the Rajasthan/Indian-GK sweep is closed.

---

## 2026-12-26 — SR-30 Rajasthan GK/GS additional batch

- Added SR-30 Q80–87/Q96–100 (13 candidates) to the local offline candidate set. Four-option Hindi/English transcription, RPSC final-key answer, Hindi explanation, exact existing concepts and source page/SHA recorded. Candidate file: `gk_20_dec_2026_sr30_rj_gk_q80_87_q96_100_candidates.json`.
- SR-30 final-key reconciliation: Q94 deleted; Q100 is not deleted (option 2, सलहदी तंवर). Q88/Q89/Q90–Q93/Q95 kept out of candidate bank because OCR cannot securely recover matching choices/question-number links.
- SR-30 tracker remains 100 rows; this batch makes 13 more candidate rows and records seven OCR holds plus one deleted row. Expected mobile candidate aggregate 2,820; awaits exact-head CI.
- All newly generated items remain NEEDS_REVIEW; no live database write or verified Previous Exam publication. The verified-only API behavior remains unchanged.
- Phase 6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; Phase 2.2 BLOCKED on source reachability.

**NEXT:** inspect exact-head Flutter/Backend CI, then continue the earliest unprocessed Rajasthan GK/GS or Indian GK question in the source-priority trackers.

---

## 2026-12-26 — SR-26 to SR-35 Previous Paper checkpoint reconciliation

- SR-34: 25 additional Indian/World GK offline candidates with Hindi/English stems/options and Hindi answers/explanations. Their answer choices match RPSC's FINAL answer-key text published 24-01-2025. Q34 is deleted; Q9/Q10/Q11/Q14/Q16/Q18/Q37/Q51/Q57 are logged as unreadable OCR holds with exact source page/reason. All candidates are still `NEEDS_REVIEW`.
- SR-35: 28 additional Indian/World GK offline candidates (Q8, Q30–32, Q34–57) with answer choices matching RPSC's FINAL key text published 29-02-2024. Q9/Q33 are unreadable holds; Q15/Q29/Q60/Q78/Q94/Q100 are deleted. Full 100-row tracker status: 73 candidate rows (45 Rajasthan GK + 28 Indian/World GK), 2 OCR holds, 6 deleted exclusions, 19 Educational Psychology items held for their later lane.
- SR-26: its Q51–Q100 assets were already present; no repeat intake. Ten previously missing tracker rows (Q67/Q76/Q78/Q82/Q84/Q88/Q90/Q91/Q93/Q97) now reconcile the tracker to a complete 100 question-number ledger. Its answer source is still the RPSC MODEL key, not final-key verified.
- Flutter registration, offline loader and regression assertions now include SR-34 and SR-35. Candidate count expectation is 2,807 and awaits exact-main CI confirmation. No claim of passed Dart analysis/mobile tests/release build or APK until the exact run confirms.
- Do not treat any of these local candidate assets as verified learner-facing PYQs. No live DB writes, migration, seed, or candidate promotion. All remain `NEEDS_REVIEW` and candidate-only.
- Phase states unchanged: 6.56 IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 BLOCKED; 2.2 BLOCKED on official-source operational reachability.

**EXACT NEXT ACTION:** verify the latest exact-main Flutter analysis, mobile regression tests, release APK build/verification and Backend CI; then continue the remaining SR-26–SR-35 source-ordered tracker queue without duplicating existing assets.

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

## 2026-12-25 — SR-26 Q1–Q30 import, tracker and handoff

- Source identity verified from cover: RPSC Assistant Professor (Sanskrit Education Department) Competitive Examination 2024 — General Studies of Rajasthan (Paper-III), PAS-24, 08-09-2024, 100 questions.
- Original PDF: `docs/sources/26. gk.pdf`, SHA-256 `b255a92f48be715f0fabba7ac8ce2cf087386d3096be2b4250c3fc9d8b3ef19e`, 24 pages. Official RPSC MODEL key issued 22-10-2024; final-key supersession not independently reconciled.
- Added **30** sequential source-page-matched Hindi question appearances in three assets Q1–10, Q11–20 and Q21–30. Every row has four substantive Hindi options, original English text/options, Hindi answer/explanation, exact PDF page, source SHA, official model-key option/provenance, separate SR-26 ID/reference and existing concept mapping.
- Q11 has an explicit secondary-source disagreement warning; model-key option 4 is retained as a candidate only and independent review remains pending. Candidate IDs are unique across the 30 records; all concept IDs resolve to the existing catalogue.
- Local Previous Paper loader now expects **2,259** total candidate rows. New 100-row tracker: `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR26_QUESTION_TRACKER.csv`. Status: Q1–Q30 imported; Q31–Q33 located on PDF p.7 but not yet transcribed; Q34–Q100 pending. Q31–Q40 is the next exact work unit.
- Backend runs #51732349099 (Q1–10), #51732733361 (Q11–20), and #51732992888 (Q21–30) passed **790 tests, 14 warnings** each and API image build. Flutter Dart analysis passed on the relevant source heads; mobile tests for the three incremental Flutter runs were still in progress at last read. Firebase distributable gate skipped; no release APK is claimed.
- All 30 stay `NEEDS_REVIEW`, candidate-only and `live_database_write=false`. No live DB write, migration, seed, verified-history, Previous Exam publication or Quiz promotion. Rajasthan one-liner coverage remains untouched.
- Audit: [GK_20_DEC_2026_SR26_TO_SR35_INTAKE_AUDIT.md](sources/manual-paper-intake/GK_20_DEC_2026_SR26_TO_SR35_INTAKE_AUDIT.md).

**EXACT NEXT ACTION:** continue **SR-26 Q31–Q40**, starting with the already located page-7 questions Q31–Q33; then continue sequentially through Q100. Preserve any repeated appearance under its SR-specific paper ID.

---

## 2026-12-25 — SR26–35 extraction and exact-main test checkpoint

- Regression test corrected [d1045ed](https://github.com/snchat78-svg/AI-COMP/commit/d1045ed6a17d8f241dfa9909b6ee6c9c621126a6); this fixes a Dart analyzer error in the test file only.
- Backend exact-main run [#51727163615](https://github.com/snchat78-svg/AI-COMP/actions/runs/51727163615): 790 passed, 14 warnings; API container image build succeeded.
- Flutter exact-main run [#51727163600](https://github.com/snchat78-svg/AI-COMP/actions/runs/51727163600): Dart analysis passed; mobile tests were still running; no APK yet; Firebase release gate skipped.
- SR26–35 source extraction [#51726716554](https://github.com/snchat78-svg/AI-COMP/actions/runs/51726716554) remained in page render/OCR; no artifact/text/questions available. Keep all ten file identities and per-paper repeated appearances separate; no guessed counts or official exam identity.
- Phase 6.56 IN_PROGRESS, 6.57 PLANNED/GATED, 6.58 BLOCKED, 2.2 BLOCKED.

**NEXT ACTION:** use the completed page-index and rendered source images to verify all ten paper covers, exam identities, question ranges, source hashes and official answer-key provenance before the first contiguous app candidate batch.

---

## 2026-12-25 — SR-26 to SR-35 source intake start (Phase 6.56)

- Ten PDFs `docs/sources/26. gk.pdf` through `docs/sources/35. gk.pdf` were confirmed in current main; no extraction assets or question candidates exist for these ten papers yet.
- Backend regression assertion corrected for actual supplementary subject hierarchy: India GS 42, Education Psychology 12, Hindi 7, English 6 and PR/Journalism 5 subtopics (72 total).
- New page extraction workflow commit [8b96536](https://github.com/snchat78-svg/AI-COMP/commit/8b96536e87cc68b492a17e67b5b80239975b9994); run [#51726716554](https://github.com/snchat78-svg/AI-COMP/actions/runs/51726716554) `in_progress`; exact-HEAD backend tests [#51726716569](https://github.com/snchat78-svg/AI-COMP/actions/runs/51726716569) `in_progress`.
- This intake is a distinct Previous Paper appearance stream; do not add it to the separate Rajasthan one-liner coverage counts. Retain duplicate question appearances under separate SR references.
- All generated candidates will stay NEEDS_REVIEW; no new concept/parent topic, final-key match, app learner publication or review gate is assumed.

**NEXT ACTION:** finish source extraction/page inventory, inspect covers and keys, then add the first contiguous question batch with four options, Hindi answer/explanation and canonical topic mapping.

---

## 2026-12-25 — Phase 6.56 Rajasthan evidence-gate recheck

- At starting main SHA `f40cb5f103f58eb99051231f99492031c9e6c8fd`, retried official CGWB Table 4 PDF page image (PDF p.25). Direct open and supported screenshot failed; official-domain text extraction succeeded and corroborated the five already-recorded Batch 28 area values at Table 4, printed p.16 / PDF text lines 959–983.
- Text extraction is not visual QA. Batch 18's 25 candidates remain NEEDS_REVIEW; reviewer approval and visual gate are still outstanding. No additional data was added, no phase gate waived, and no hierarchy or live learner content changed.
- Exact-HEAD backend run [#51717113768](https://github.com/snchat78-svg/AI-COMP/actions/runs/51717113768) was queued; no Flutter run/artifact was available for this SHA. Phases remain 6.56 IN_PROGRESS, 6.57 PLANNED/GATED, 6.58 BLOCKED, Phase 2.2 BLOCKED.

**NEXT ACTION:** retry official Batch 18 page-image access through supported means; continue Rajasthan-only, source-backed non-duplicative work if the image gate remains inaccessible.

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

- Source: `docs/sources/Rajasthanpart2_ class 10.pdf`; printed pp.103–112 / PDF pp.109–118; source SHA-256 `4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb`.
- Added 146 Hindi Q→A draft candidates, IDs `RKJ10P2-878–1023`, across 22 concepts. 16 new subtopics were added only inside existing groups; 6 existing subtopics reused. Offline bundle: 3,031 rows / 16 assets; catalogue: 5 subjects / 41 parent topic groups / 276 concepts.
- Duplicate preflight against 2,885 previous offline rows: 0 ID collisions / 0 normalized exact-stem matches; batch duplicates: 0. All remain `NEEDS_REVIEW`.
- Extraction/render [run #50057045209 SUCCESS](https://github.com/snchat78-svg/AI-COMP/actions/runs/50057045209), artifact #17117923627. Offline loader, offline-study screen loader, pubspec, coverage CSV and Python/Flutter regression tests updated. Audit: `docs/study-notes/RAJASTHAN_KO_JANO_CLASS10_PART2_CHAPTER10_INCREMENT_2026-12-17.md`.
- No DB write, migrations, question verification/PYQ promotion or dashboard/login/navigation changes. Official exam mapping and independent subject review pending.
- **NEXT ACTION:** verify final-main-head Python/Flutter/backend CI; independently review Chapter 10 and map to official exam syllabi. Chapter 8 remains extraction/render-only (printed pp.86–93 / PDF pp.92–99) and must be integrated as the next outstanding book-content gap. Phase 6.56 stays IN_PROGRESS; 6.57 PLANNED/GATED; 6.58 and Phase 2.2 BLOCKED.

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

## 2026-12-16 — RBSE Class X Rajasthan Ko Jano Part 2, Chapter 6

- Chapter 5 increment completed immediately before this work: 106 candidates, IDs RKJ10P2-261–366. Chapter 6 processed from the repository-stored exact source PDF.
- Chapter 6 source boundary: printed pp.54–62 / PDF pp.60–68; source SHA-256 `4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb`; exact-source text layer used; rendered-page visual QA completed for all nine pages; independent subject review remains pending.
- Added **124** Hindi Q→A offline draft candidates, IDs RKJ10P2-367–490, across 10 new concepts under the existing History topic **स्वतंत्रता आंदोलन एवं राजस्थान का एकीकरण**. No duplicate main topic created.
- Preflight against 2,374 prior offline drafts: **zero normalized exact-stem matches and zero ID collisions**. Updated source asset, catalogue, loader, pubspec, offline library regression tests and Python tests. Bundle total: **2,498** rows; all Chapter 6 candidates NEEDS_REVIEW.
- No dashboard/UI, login, navigation, quiz eligibility, Previous Exam or live DB changes. Do not promote to VERIFIED/PYQ until independent fact review is complete.

**NEXT ACTION:** independent history review of Chapter 6 IDs RKJ10P2-367–490, run exact-HEAD backend/Flutter CI, then continue roadmap review gates before publication.

---

## 2026-12-15 — RBSE Class X Rajasthan Ko Jano Part 2, Chapter 3 (Phase 6.56)

- मूल PDF repository में उपलब्ध है: docs/sources/Rajasthanpart2_ class 10.pdf; 6,463,460 bytes; SHA-256 4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb. Extractor ने 119-page PDF का text layer पढ़ा और legacy Kruti Dev text को Unicode Hindi में बदला; Chapter 3 printed pp.16–28 / PDF pp.22–34.
- Added **55** Hindi one-liner candidates RKJ10P2-060–114, under the existing subject Rajasthan History. Relevant PDF/printed page and section locators plus exact file hash are recorded in every item. Question stems do not ask for historian/author/source identity.
- Added **7** concepts under **3 existing topic groups**: one under Medieval Rajasthan, one under Major Dynasties and five under Battles & Treaties. No new main topic group or dashboard/navigation change.
- Preflight against the prior **2,067** offline drafts: **0 ID collisions / 0 normalized exact-stem collisions**; no within-batch duplicates; all concept IDs resolve. The 7 new concepts bring the canonical offline catalogue to **5 subjects / 36 topic groups / 196 concepts**.
- Offline question-bank total: **2,122** (History **714**, Geography **289**, Polity & Administration **227**, Art & Culture **719**, Economy **173**). All 55 new rows remain NEEDS_REVIEW.
- Wired into LocalQuestionBankDrafts, offline library asset loading, pubspec, Flutter loader/screen tests and Python bundle validation. Added new rows in QUESTION_BANK_CONTENT_COVERAGE.csv with core seed count 0; these are supplementary offline drafts, not DB seeds.
- Detailed item inventory and mapping: [Chapter 3 increment audit](docs/study-notes/RAJASTHAN_KO_JANO_CLASS10_PART2_CHAPTER3_INCREMENT_2026-12-15.md).
- No independent reviewer approval, visual page review, exam-specific official syllabus mapping, verified/PYQ/Previous Exam promotion, migration or live DB write is claimed. Phase 6.56 remains IN_PROGRESS. The separate Chapter 2 mirror candidates RKJ10P2-047–059 are still not byte-authenticated to the uploaded PDF and remain a review gate.

- **CI:** Backend run [49545430599](https://github.com/snchat78-svg/AI-COMP/actions/runs/49545430599) on main commit `26f5f35a7dc8b28c17fd8e76616037f374ac756a` succeeded: **744 passed, 14 warnings**, API container image built. Flutter run [49545421935](https://github.com/snchat78-svg/AI-COMP/actions/runs/49545421935) on mobile code commit `b47472f12c0bf1915b51891f2c982da3233caae6`: Dart analysis and mobile tests passed; release-mode test APK build/artifact verification was still in progress when this note was written. No production-signed APK is claimed.

**NEXT ACTION:** independently review IDs RKJ10P2-060–114 and reconcile RKJ10P2-047–059 against the uploaded binary before starting Chapter 4; do not advance Phase 6.57 or promote any draft until the review gates close.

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

## Latest handoff — 2026-12-13 (Phase 6.56; Batch 26 expanded to p.63; exact-head CI pending)

- Repository `snchat78-svg/AI-COMP`; work remains **main-only**. Previous main HEAD: [`64fdb5f`](https://github.com/snchat78-svg/AI-COMP/commit/64fdb5f98e1b0d84e745842df3fd7ebc88cd5753). This content, test and documentation increment is committed directly to main; no branch or PR.
- Phase **6.56 remains IN_PROGRESS**; Phase **6.57 remains PLANNED**; Phase **6.58 and Phase 2.2 remain BLOCKED**. Batch 27 and Phase 6.57 stay gated.
- Continued the existing Batch 26 and existing Traditional Dress & Ornaments concept only: added two Hindi candidates `RAC-DRESS-063–064`. They cover children's hansuli, hand/leg kade, moti/loong and the name `kaddulya`, from official RBSE Class X Chapter 4 searchable text immediately before the printed p.63 footer. Both use PDF fragment `#page=73`. The following najarya and solid-gold murki lines are after the p.63 footer (printed p.64) and remain excluded.
- Batch 26 now has **64** source-located Hindi candidates, `RAC-DRESS-001–064`, all `NEEDS_REVIEW`. The independent reviewer worksheet is PENDING for all 64; no page-image visual review or independent sign-off is claimed.
- Latest offline inventory after this increment: **1,481 unique Hindi Q&A drafts** across 5 Rajasthan subjects / 28 topic groups / 137 concepts. Subject totals: History 574, Geography 235, Polity & Administration 217, Art & Culture 297, Economy 158. Parallel asset: 907; CSV references: **1,482** (one retained related-concept cross-reference). Candidate-bearing concepts remain 136/137; Saints & Sects remains the sole empty concept. These are offline drafts, not verified PYQs or live DB records.
- Official PDF searchable text is available, but screenshot requests for PDF indices 68–72 failed and direct HTTPS retrieval did not yield rendered page images. No visual QA was completed.
- Previous implementation HEAD `ea7ddd9` had passing backend/Flutter CI and test APK artifact [16657937668](https://github.com/snchat78-svg/AI-COMP/actions/runs/49070561495/artifacts/16657937668). The new content/test commit requires exact-head backend and Flutter CI; results are pending until Actions completes.
- Live DB remains `NOT_QUERIED`; migration 0038 remains unapplied. No database writes, candidate promotion, PYQ admission or production-signing change.

**NEXT ACTION:** continue supported retrieval of readable official RBSE printed pages 59–63; once images are available, complete independent item-by-item review and topic-completeness approval for all 64 candidates. Keep Batch 27 and Phase 6.57 gated until this acceptance gate is explicitly passed.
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

## 2026-12-12 — Phase 6.56 river depth increment (18 candidates; exact-head CI pending)

- Added 18 source-attributed Hindi Q&A candidates within existing Rajasthan Geography → Rivers & Drainage concepts: Luni 7, Banas 5, Mahi 6. The asset inventory is now 1,385 unique candidates (399 + 156 + 830); subject totals History 555 / Geography 210 / Polity & Administration 201 / Art & Culture 273 / Economy 146. The coverage CSV contains 1,386 concept references because RGEO-011 retains one related Chambal reference.
- Corrected existing `RGEO-011` in place: Banas is a tributary of Chambal, based on MNIT Jaipur/RPCB Banas River Basin report (2018), printed p.5 §1.2. No new concept IDs, learner hierarchy or migration. New IDs: `RGEO-LUN-001–007`, `RGEO-BAN-001–005`, `RGEO-MAH-001–006`.
- Full source and duplicate audit: [Luni–Banas–Mahi increment](study-notes/RAJASTHAN_RIVERS_LUNI_BANAS_MAHI_INCREMENT_2026-12-12.md). Parent [Rivers & Drainage topic note](study-notes/rajasthan-geography/rivers-and-drainage.md) and [source note](study-notes/rajasthan-geography/initial-source-review.md) updated.
- All new candidates and the corrected `RGEO-011` remain `NEEDS_REVIEW`; no live DB write, verified/PYQ promotion, exam-specific syllabus mapping or quiz eligibility change. Batch 26's 40-item visual/independent review gate remains unresolved.
- **Resume:** continue parallel source-backed, low-depth subtopics within the current Rajasthan topic/subject order. Do not bypass Batch 26 sign-off to begin Batch 27, Phase 6.57 or Indian GK.
## 2026-12-12 — Resume point: Phase 6.56 / Batch 26 image-review gate (still blocked)

- Start from the live main checkpoint [`781b949615a04f9cec653bf0742967dbc41d6e31`](https://github.com/snchat78-svg/AI-COMP/commit/781b949615a04f9cec653bf0742967dbc41d6e31); default branch is `main`. Open PRs #146/#145/#129 are awareness-only. Continue on `main` only.
- Batch 26 remains the active next action. Official RBSE Chapter 4 searchable text for printed pp.59–63 was accessible via its indexed text representation, but rendered screenshots for PDF page indices 68–72 all failed and standard direct HTTPS download failed. No visual QA or reviewer decision has occurred.
- Keep `RAC-DRESS-001–040` at `NEEDS_REVIEW`; the 40-row independent worksheet stays PENDING. Do not treat text-layer matching or automated locator checks as visual approval.
- The existing offline inventory, hierarchy and content are unchanged: 1,367 Hindi draft candidates, five Rajasthan subjects, 28 topic groups, 137 concepts; 136/137 concepts have candidates. All drafts remain `NEEDS_REVIEW`; not live DB records or PYQs. The coverage CSV stays unchanged because no content row/count changed.
- **Single next task:** continue the supported official RBSE printed-page image/reviewer gate for Batch 26. If rendered pages remain inaccessible, record the failed attempt and keep the gate blocked; do not start Batch 27 (Saints & Sects), Phase 6.57 or Indian GK.
## 2026-12-12 — Phase 6.56 gate recheck: official paper pipeline and Batch 26 visual review

- Rechecked the official RBSE Class X textbook PDF page-image access for Batch 26. PDF viewer and direct-download paths both failed; searchable text and locator metadata do not replace page-image inspection. No visual QA or independent sign-off is claimed; all 40 dress/ornament candidates remain NEEDS_REVIEW.
- Same-HEAD workflow evidence: source research [48823989106](https://github.com/snchat78-svg/AI-COMP/actions/runs/48823989106) could not reach RSSB/RSSB legacy (timeouts) or RPSC (network unreachable), persisting 0 candidates. Paper processing [48843959889](https://github.com/snchat78-svg/AI-COMP/actions/runs/48843959889) selected/processed 0 and extracted no questions or key entries. Verification [48860860723](https://github.com/snchat78-svg/AI-COMP/actions/runs/48860860723) selected 0 and matched 0 paper/key pairs. Do not treat successful zero-work processing/verification as PYQ ingestion.
- Exact HEAD CI: backend [48778796422](https://github.com/snchat78-svg/AI-COMP/actions/runs/48778796422) 729 passed, 14 warnings, API image built; Flutter [48778796364](https://github.com/snchat78-svg/AI-COMP/actions/runs/48778796364) Dart analysis clean, 55 tests passed, CI test APK verified/uploaded. Artifact [16521405020](https://github.com/snchat78-svg/AI-COMP/actions/runs/48778796364/artifacts/16521405020), SHA-256 `7d84ea9fd357e4505e4f6a0105b9a6530aa24b1f584b3dabdb4d520bd53dd68c`; Firebase distributable configuration gate skipped.
- No content, taxonomy, DB, migration, review status or PYQ records changed. Offline total remains 1,367 NEEDS_REVIEW candidates; 136/137 direct concept coverage.
- Phase 6.56 remains IN_PROGRESS; 6.57 remains PLANNED; 6.58 and 2.2 remain BLOCKED. Next single action: obtain official RBSE pp.59–63 page images and complete independent Batch 26 item decisions before Batch 27.

## 2026-12-11 — Direct Chambal River gap closure (17 Q&A)

Added 17 Hindi study-note candidates under the existing Rajasthan Geography → Rivers & Drainage → Chambal River concept: 11 from Central Water Commission's *Assessment of Water Resources of India, Volume II* (September 2024, printed p.12, §3.1) and 6 from Rajasthan Tourism's Kota destination page. The CWC page image has been visually checked. All candidates remain NEEDS_REVIEW.

- IDs: `RGEO-CHM-001–011` and `RGEO-CHM-TUR-001–006`.
- Offline bundle: **1,367** unique rows (399 + 156 + 812). Subject totals: History 555 / Geography 192 / Polity & Administration 201 / Art & Culture 273 / Economy 146.
- Chambal now has **17 direct concept rows**; its CSV reference count is 18 because a Banas River row already has one related-concept pointer to Chambal. Saints & Sects is the only concept without any direct/related reference.
- Direct depth distribution across 137 concepts: 1 zero, 21 with 1–4, 84 with 5–9, 23 with 10–19, and 8 with 20+. Direct coverage 136/137; any-reference coverage 136/137. CSV references 1,368.
- Duplicate ID and normalized question-stem checks: 0 collisions against the 1,350 preceding rows and within this new batch. All 17 remain NEEDS_REVIEW; no live DB import, PYQ promotion, quiz eligibility, migration or exam syllabus mapping.
- Content and source audit: [Chambal increment](study-notes/RAJASTHAN_CHAMBAL_RIVER_INCREMENT_2026-12-11.md); [topic notes](study-notes/rajasthan-geography/chambal-river.md).
- Batch 26 visual-page and independent-review gate remains open; do not start Batch 27 for Saints & Sects. Phase 6.56 remains IN_PROGRESS.

## 2026-12-11 — Supplementary low-depth Rajasthan increment (35 Q&A)

Added 35 source-attributed Hindi study-note candidates across nine existing concepts: Geography location/extent (4), Aravalli (4), Eastern Plains (3), RIICO industrial areas (6), solar energy (4), wind energy (3), power projects (3), Jaisalmer heritage tourism (5) and Pushkar Fair (3). No concept ID or taxonomy change. All 35 remain NEEDS_REVIEW.

- Offline bundle: **1,350** unique candidates (399 + 156 + 795). Subject totals History 555 / Geography 175 / Polity & Administration 201 / Art & Culture 273 / Economy 146.
- Direct concept-depth distribution across 137 Rajasthan concepts: 2 with zero, 21 with 1–4, 84 with 5–9, 22 with 10–19 and 8 with 20+. Direct rows exist in 135/137; any direct-or-related references exist in 136/137. Saints & Sects remains the only concept with no reference. Chambal still has no direct row and one related-only reference.
- Normalized stem and ID checks across all three assets: zero collisions. CSV contains 1,351 Rajasthan references because one existing asset row has a related-concept cross-reference; live DB remains NOT_QUERIED.
- Full inventory/source audit: [35-question increment audit](study-notes/RAJASTHAN_LOW_DEPTH_PARALLEL_INCREMENT_2026-12-11.md). Topic notes: [Geography](study-notes/rajasthan-geography/location-aravalli-eastern-plains.md), [industrial areas & renewable energy](study-notes/rajasthan-economy/industrial-areas-and-renewable-energy.md), [heritage tourism](study-notes/rajasthan-economy/heritage-tourism.md), [Pushkar Fair](study-notes/rajasthan-art-culture/pushkar-fair.md).
- All candidates await independent source/answer review and official exam-specific syllabus mapping. No live DB import, VERIFIED promotion or PYQ/quiz admission. Batch 26 visual/reviewer gate remains open; do not insert Batch 27 before approval. Phase 6.56 remains IN_PROGRESS.

## 2026-12-11 — Offline study-note loader validated

The local reader now merges all three bundled assets (1,315 rows) and shows topic-specific source-backed Hindi drafts in the separate study-note lane. Tests retain NEEDS_REVIEW and keep the VERIFIED practice and Previous Exam pools independent. Exact-head backend 727 passed/14 warnings + API image; Flutter analysis/mobile tests/release CI APK build/verify/upload passed on `16a2e74573039ef749d5bbc042dc6df3ffd40211`. Artifact 16503727313; ZIP SHA-256 `e81dc5241e86c237ba8c8422e67049ee759b867429d99e0f25f2f26474cf5ffd`; production signing skipped. See the [continuity checkpoint](PROJECT_CONTINUITY_CHECKPOINT.md).

## 2026-12-11 — Offline draft depth and local study-note integration

The offline JSON assets contain 1,315 unique Hindi HTTPS/evidence-bearing drafts, all NEEDS_REVIEW. Direct concept question counts across 137 Rajasthan concepts: 2 with zero, 28 with 1–4, 77 with 5–9, 22 with 10–19, and 8 with 20+. Chambal has no direct questions but one related-concept reference; Saints & Sects has no candidate. See [draft-depth audit](study-notes/QUESTION_BANK_DRAFT_DEPTH_AUDIT_2026-12-11.md).

Code audit found the mobile local loader only read the 399 Chapter 2 asset although the 156 History-parallel and 760 parallel-subject rows were also bundled. Commit `f8b5692416a8c25882530a8b0cba9efcc5e73a82` integrates all three as study notes with a new screen regression; exact-head CI pending. This does not mark drafts VERIFIED or make them quiz/PYQ eligible.

## 2026-12-11 — CET 2026 provisional syllabus checklist expanded

Expanded the existing 14-area checklist from the mirror's searchable text to include the detailed subtopics, notably Rajasthan Public Examination Act 2022, computer E-Services/AI, Hindi office documents (tender/press release) and English official/demi-official/informal letters. PDF screenshot attempts failed, and the mirror says `Signature Not Verified`; no visual/official review is claimed. RSSB notice index links a 26 Nov press note to the Board's PDF URL; mirrored copy states 16–18 Jan 2027 and 38 districts, but official-host bytes remain inaccessible. No exam profile, checksum or mapping created. See [CET 2026 syllabus preflight](study-notes/RSSB_CET_2026_GRADUATION_SYLLABUS_SOURCE_PREFLIGHT_2026-12-11.md).

## 2026-12-11 — Parallel RSSB CET Graduation 2026 syllabus preflight

A provisional 14-area topic checklist has been prepared from rendered pages 15–23 of a third-party mirror only. RSSB's official Syllabus Section page currently exposes a dynamic “Loading...” table, and the candidate RSSB-hosted PDF remains inaccessible here. The mirror visibly says “Signature Not Verified”; therefore its outline is not accepted official evidence. No exam profile, source row, SHA-256, syllabus mapping or candidate questions were created. Continue through existing migration 0023 and protected source workflow after official bytes are retrieved. See [preflight report](study-notes/RSSB_CET_2026_GRADUATION_SYLLABUS_SOURCE_PREFLIGHT_2026-12-11.md).

## 2026-12-11 — Batch 26 locator-integrity follow-up

The exact 1,315-record offline bundle was re-audited. All 40 `RAC-DRESS-001–040` records are sequential and have consistent printed-page ↔ PDF-page locators (59↔69, 60↔70, 61↔71, 62↔72, 63↔73); all remain Hindi `NEEDS_REVIEW` candidates with HTTPS RBSE provenance. Normalized-stem comparison found no Batch 26 collisions. Added a per-ID Flutter regression and a reviewer worksheet. This is not page-image/independent review. The Batch 26 acceptance gate remains open; Batch 27 and Phase 6.57 remain gated.

## 2026-12-11 — Phase 6.56 Batch 26: Traditional dress and ornaments

- Added 40 source-located Hindi Q&A candidates `RAC-DRESS-001–040` to the existing Rajasthan Art & Culture → Language, Tribes & Traditions → Traditional Dress & Ornaments concept. No catalogue/taxonomy changes.
- Primary source: RBSE Class X *History and Culture of Rajasthan*, Chapter 4, printed pp.59–64. Searchable text checked; PDF screenshot/page-image endpoint inaccessible, so visual QA and independent review remain open.
- All 40 remain NEEDS_REVIEW; no PYQ, live DB, VERIFIED or exam-specific mapping claim.
- Expected inventory **1,315 unique**; History 555 / Geography 164 / Polity 201 / Art & Culture 270 / Economy 125; **136/137** Rajasthan concepts populated; one empty concept remains (“संत एवं संप्रदाय”); **1,316** CSV references.
- Exact normalized duplicate check: 0 against previous parallel bundle and 0 within batch; 0 ID collisions. Flutter regression protects 40 new IDs, HTTPS evidence, Hindi/status and totals.
- 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED; 2.2 BLOCKED at official-source reachability. No phase skipped; no branch or PR.
- Next: independently review dress/ornament source pages and topic completeness. Only then tackle the sole remaining empty Rajasthan concept “संत एवं संप्रदाय”; no Indian GK before Rajasthan is complete. CI correction history and final validation: backend [48738371045](https://github.com/snchat78-svg/AI-COMP/actions/runs/48738371045) passed 727 tests / 14 warnings and API image on final backend/test HEAD; unchanged Flutter tree passed analysis + 51 tests and uploaded release-mode APK artifact [16498390921](https://github.com/snchat78-svg/AI-COMP/actions/runs/48738113031/artifacts/16498390921), ZIP SHA-256 `8a233607ba21d6f225189ae85bd1c5fbbbde7f586dfe9db3b35e54182bdb70e6`. Production signing certificate was not independently inspected; details and corrective commits are in [Project Continuity Checkpoint](PROJECT_CONTINUITY_CHECKPOINT.md).

**Files:** [Batch 26 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-11-26.md) · [Dress and ornaments topic notes](study-notes/rajasthan-art-culture/traditional-dress-and-ornaments.md).

## 2026-12-11 — Batch 25 continuation (Phase 6.56)

Added 46 Hindi drafts to five existing concepts: dialects 22; Bhil, Meena and Garasia statutory-list classification 2 each; Public Finance 18. Offline total 1,275; subject totals 555/164/201/230/125; 135/137 concepts populated; 2 empty; CSV refs 1,276. All NEEDS_REVIEW. RBSE/Finance PDF page-image retrieval and independent review remain pending. Initial backend [48719565568](https://github.com/snchat78-svg/AI-COMP/actions/runs/48719565568) had 723 passed/3 failures due stale subject counts and missing explicit B.E. year locators; corrected and rerun pending. Flutter [48719565571](https://github.com/snchat78-svg/AI-COMP/actions/runs/48719565571) passed analysis/51 tests; release APK stage pending. Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED. Corrected-head backend run 48719793325 passed 726 tests / 14 warnings and API image. Flutter run 48719793360 passed analysis and 51 tests; APK build/verification/upload pending; Firebase signing gate skipped. Immediate next action: verify the existing APK job before independent review of Batches 24–25.

## 2026-12-11 — Batch 24 continuation (Phase 6.56)

Latest main — Batch 24 (2026-12-11): added 19 temple and 15 cenotaph/chhatri Q&A drafts to two existing Art & Culture concepts. Offline total 1,229; subject totals 555/164/201/202/107; 130/137 concepts candidate-bearing, 7 empty; CSV references 1,230. All Batch 24 entries NEEDS_REVIEW. RBSE PDF page-image/independent review pending; no PYQ/answer-key ingestion or live DB publication. Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED. RPSC Curator syllabus Unit IX lists Rajasthan temples and cenotaphs; this is only that specific syllabus signal. No phase transition. First exact-head backend run [48715648154](https://github.com/snchat78-svg/AI-COMP/actions/runs/48715648154) had 724 passed and one stale snapshot-total assertion, now corrected from 1,195 to 1,229; rerun is pending. Flutter run [48715648107](https://github.com/snchat78-svg/AI-COMP/actions/runs/48715648107) passed analysis and mobile tests; release APK build is still in progress.

Added 10 RTI/citizen-service candidates and 20 Women/Child Commission candidates under existing Rajasthan Polity concepts. The offline asset, coverage ledger, study notes and regression tests were updated together. All remain NEEDS_REVIEW; no exam-syllabus approval or live DB publication is implied. Batch 18 PDF page-image retrieval was retried through the supported reader; both official RBSE and Economic Review PDFs remained inaccessible, so visual review remains open. Offline inventory: 1,195 unique candidates (History 555, Geography 164, Polity 201, Art & Culture 168, Economy 107), 128/137 concepts candidate-bearing. Phase 6.56 remains IN_PROGRESS; do not start 6.57.

# Phase 6.53–6.58 — Topic-wise Question Bank and Complete Preparation

**Parallel Rajasthan subject rule (user-directed 2026-11-27):** the first coverage pass works across Rajasthan History, Rajasthan Geography, Rajasthan Polity & Administration, Rajasthan Art & Culture and Rajasthan Economy in parallel. The learner-facing offline Rajasthan hierarchy is the existing 5-subject/28-topic-group/137-concept catalogue; the broader 14-subject/340-concept navigation ledger remains separate. Reuse both existing catalogues as appropriate; do not create a new taxonomy. Retain book chapter/topic → subtopic hierarchy; child-sites/dynasties/themes remain nested under their parent topic and question entries are not duplicated. Within one main topic, source/coverage checklists remain intact. Do not advance to the other 9 subjects until this Rajasthan lane has a useful first pass and explicit remaining gaps. A merged PR or green CI is not proof of official content/live data readiness. External blockers remain open; never manufacture evidence or mark a phase complete to advance. The canonical status is always in [PHASE_REGISTRY.md](PHASE_REGISTRY.md).

**Phase/status source of truth:** [AI-COMP Phase Registry](PHASE_REGISTRY.md). Phase 6.53 application code is merged (PR #36 plus follow-up PR #39); the repository CI checks passed on the PR #39 head before merge. This does **not** mean the question content is complete: one-liners and verified historical questions still depend on reviewed/source-backed records, controlled migration application, and server-side secret configuration. The starter topic list is not a substitute for each exam's official syllabus.  
**Base checkpoint:** Phase 6.52 is merged on `main` (commit `ff21194`, checkpoint commit `f7490fb`).  
**Primary outcome:** A learner can choose an exam profile → subject → topic/subtopic and see source-backed previous-exam questions, important one-liners, practice and revision material for that topic.


## User-directed priority — Study Notes first (2026-11-10)

Before expanding MCQ generation, topic tests, mastery or revision, build the learner's study material as **subject → topic → subtopic → one-liner question + direct answer notes**. Notes are the primary study layer; MCQs and tests must be derived from the reviewed notes rather than replacing them.

For each main book chapter, create a focused set of important independent Q&A pairs: identity, location, people, dates, signature finds/features, categories, comparisons, causes/effects and other syllabus-relevant facts. Do not create endless micro-subtopic batches, count-driven questions or obscure object-catalogue minutiae unless they have clear exam value. There is no fixed question-count target; stop the first pass when the high-yield chapter checklist is covered, then run source and duplicate checks and record only material gaps.

Every fact must have a source URL and an exact page/section/heading/evidence locator. New AI-assisted drafts remain `NEEDS_REVIEW` until a separate reviewer checks them. Keep generic reference notes distinct from exam-specific notes until an official syllabus is retrieved and its mapping is independently reviewed. Keep One-Liners, real previous-paper questions, and generated MCQs as separate content types.

The broader subject sequence still uses the 14-category/340-concept navigation ledger; the parallel Rajasthan offline lane uses its separate canonical 5-subject/28-group/137-concept catalogue. Book chapters and main topic groups define the learner-facing hierarchy. The active content slice is Rajasthan History → Book Chapter 2 “राजस्थान के प्राचीन सभ्यता स्थल”, consolidated in [ancient-civilization-sites.md](study-notes/rajasthan-history/ancient-history/ancient-civilization-sites.md). It contains Kalibanga as child-site 1 (KAL-001–KAL-311; 311 drafts), Ahar-Banas as child-site 2 (AHB-001–AHB-048; 48 drafts), Ganeshwar-Jodhpura as child-site 3 (GJ-001–GJ-018; 18 drafts), and Bairat/Viratnagar as child-site 4 (BRT-001–BRT-012; 12 drafts). Existing canonical concept IDs are retained as child references; the four chapter child-sites contain 389 drafts; the separate Matsya Janapada concept contributes 10 more candidates in the same History asset, for 399 History-asset items; all remain NEEDS_REVIEW. Do not start Book Chapter 3 until the important coverage for every chapter-2 site has been completed.

### Kalibangan notes progress — 10 November 2026

- PR #112 merged on main as `949ee0baf4ba7cadf0abe75b1319348617d04d22`; it created the notes-first sequence and a tracker for all 34 Rajasthan History catalogue topics.
- Draft PR [#113](https://github.com/snchat78-svg/AI-COMP/pull/113), branch `content/kalibangan-full-topic-coverage-asi`. The current branch contains KAL-001–KAL-215 (215 primary Q&A), 3 separately labelled corroborative points and two ASI Jodhpur Circle photos. The latest increment adds KAL-143–KAL-160 from ASI Part II Chapters 11 and 13, plus KAL-161–KAL-177 from the B. B. Lal Indus-script paper, ZSI Annual Report 2021–22 and ASI *Indian Archaeology 1974–75 — A Review*.
- Source breadth now includes the Government of Rajasthan Hanumangarh Gazetteer, ASI Kalibangan Vol. II Chapters 11–25, ASI Jodhpur Circle museum description, NCERT, SCERT and B. K. Thapar's UNESCO-hosted chapter.
- Question stems are written by AI in original concise Hindi phrasing; answer facts are paraphrased from source material. No copied verbatim question or PYQ is claimed. Actual PYQs remain a separate verified source type.
- The notes record source disagreements (museum date 1983 vs 1985) and uncertain archaeological interpretations. Every Q&A remains NEEDS_REVIEW. Do not mark Kalibangan complete or advance the subject tracker until ASI Part I/early-Harappan source review (download exceeds current reader size limit), seals/script, full lithic plate/plan review and faunal record, small finds, image rights, independent review and exam-specific mapping are closed.
## 1. User experience contract

The question bank must be navigable without starting a test first:

1. **Choose exam profile** (start with Rajasthan government exams and allow more profiles later). The syllabus selected for one exam must not silently be treated as the syllabus for every other exam.
2. **Choose a subject**: Rajasthan History, Rajasthan Geography, Rajasthan Polity/Administration, Rajasthan Art & Culture, Rajasthan Economy, Indian History/Geography/Polity, General Science, Hindi, English, Mathematics, Reasoning, Computer and other syllabus-backed subjects.
3. **Choose a topic, then a subtopic**. Examples: Rajasthan Geography → Rivers → Luni River; Hindi → Grammar → Sandhi; Mathematics → Percentage → Successive Percentage; Reasoning → Series → Number Series.
4. The topic page must have clearly separated, independently selectable sections/options:
   - **One-Liner Questions & Answers** — the default study view when a learner opens a topic. Display the topic's available one-liner questions together with their direct answers, one by one or in a searchable/paginated list. The content may be authored directly as short question → answer pairs (for example, "राजस्थान की राजधानी क्या है? — जयपुर") and does not need to be an MCQ. Each entry is mapped to the exact topic/subtopic, carries source/evidence metadata where factual verification is required, and has a review status. Support quick revision and mark-for-review.
   - **Previous Year Papers** — a separate option, never blended into the one-liner list. Show the real past-paper question with its original options, exam/body, year/date, shift and question number where available. Show the verified historical answer only when backed by the paired official answer key; preserve the original paper and answer-key provenance. Do not silently turn an unverified answer into a correct answer.
   - **Practice MCQs** — accepted generated questions clearly labelled as practice, never represented as questions that appeared in an exam.
   - **Topic Test / Revision** — reuse the current test-session, result, weak-topic and adaptive-revision infrastructure. Keep one-liner revision distinct from scoring a previous-paper MCQ test.
5. One-liners may be created/maintained directly by an authorized content author/admin as concise question-and-answer pairs. Store/map them to the canonical subject/topic/subtopic and preserve source, language, verification/review status and timestamps where applicable. Bulk import and manual entry must detect duplicates and must not automatically label unverified facts as verified.
6. The topic page should show separate counts for one-liner Q&A, verified previous-year questions, practice MCQs and unreviewed/verification-needed content. Empty states must be section-specific; an empty previous-year pool must not hide available one-liners, and vice versa.
5. Show a topic coverage summary: subtopics in syllabus, covered subtopics, verified historic questions, accepted one-liners, practice-question count, and any unresolved source/verification gap. Provide search and filters for exam, year, content type and subtopic.

## 2. Existing foundations to reuse — do not rebuild

- `concepts` already stores `concept_id, label, subject, topic, subtopic`; `question_concepts` provides question-to-concept links through `PostgresConceptRepository`.
- Phase 2.2–2.4 already provides source registry, paper research/processing, extracted questions, answer-key resolution, provenance, matching and exam appearances.
- Phase 6.52 already reads verified official history into the bounded practice pool, keeps historical and generated items separate, records provenance in test snapshots, and exposes authenticated `GET /api/v1/learners/{learner_id}/question-bank/readiness`.
- Existing generated-question quality gates and preparation/test/results/revision services must stay the source of truth.

Before adding tables, APIs, services or mobile models, search the repository and existing migrations. Extend `concepts`, `question_concepts`, current history repositories, existing fact/material models and current session contracts wherever adequate. Add a migration only for a real missing persisted concept (for example, a provenance-bearing topic fact or explicit syllabus coverage state). Do not create a duplicate question table, a second test engine, a parallel learner progress store, or a second concept taxonomy without documented proof it is necessary.

## 3. Phase sequence and exit criteria

### Phase 6.53 — Syllabus-backed subject/topic taxonomy

**Starter catalogue currently added:** migration `0020_phase6_53_starter_topic_catalogue.sql` seeds 340 canonical concept/topic entries across 14 broad subjects: Rajasthan History, Rajasthan Geography, Rajasthan Polity and Administration, Rajasthan Art and Culture, Rajasthan Economy, Indian History, Indian Geography, Indian Polity, General Science, Hindi, English, Mathematics, Reasoning and Computer Awareness. The seeds use stable `catalog.*` IDs and are idempotent. They are navigation scaffolding, not a claim that every entry is in every recruitment exam's syllabus or that facts/questions for these topics have been verified.

**Deliver:** Canonical subject → topic → subtopic catalogue for the first supported Rajasthan exam profiles, with stable IDs, labels, parent/child relationship, exam applicability and syllabus/source provenance. Map existing `ConceptRecord` rows and linked questions into it; report unmapped, ambiguous and orphaned records.

**Coverage to seed:** Rajasthan History, Geography, Polity/Administration, Art & Culture, Economy; Indian History, Geography and Polity where in the selected syllabus; General Science (Physics/Chemistry/Biology/Environment); Hindi; English; Maths; Reasoning; Computer and other explicitly supported syllabus sections.

**Rules:** Use official exam notifications/syllabi for exam applicability. A generic subject label is not proof that every exam tests that subject. Seed/upsert must be idempotent; IDs must be stable; translated/alternate labels may be search aliases but cannot create duplicate topics.

**Exit tests:** taxonomy parent/child and exam-profile validation; deterministic/idempotent seed tests; old concepts/questions remain readable; coverage report identifies unknown/unmapped items.

### Phase 6.54 — Topic-wise Previous Exam Question API

**Implementation details:** See [Phase 6.54 Topic Previous-Paper API](PHASE_6_54_TOPIC_PREVIOUS_PAPER_API.md) and the [Phase Registry](PHASE_REGISTRY.md) for current status. Extend the existing route/repository; do not rebuild either.

**Deliver:** An authenticated, paginated topic-content API/query that returns eligible historic questions for a selected canonical topic/subtopic, with exam/year/shift/source filters and topic-level counts.

**Eligibility:** Only historical appearances backed by the existing official-paper and matched official answer-key gates enter the verified-history section. Use existing `exam_appearances`, `appearance_sources`, verification and resolved-answer records. Preserve question identity vs. repeated real exam appearances, and deduplicate copied text without erasing distinct exam appearances. Never infer a repeat count from how many websites copied the question.

**Exit tests:** correct topic and subtopic filtering; multiple exam appearances retained with one canonical question identity; source URLs and answer-key status preserved; pagination bounded; learner/auth scope enforced; unverified, secondary-source-only, malformed and unresolved-answer records do not appear as verified historic questions.

### Phase 6.55 — One-Liner Question-and-Answer Bank (manual authoring supported)

**Current implementation status:** PR #41 is merged as `abfdfbfa8c8b732012c04a247e443032c93f6d01`. The workflow and 10 source-backed Hindi candidate Q&As are in Git; all candidates remain `NEEDS_REVIEW` and are **not counted as verified content**. See [Phase 6.55 source-backed content and independent review workflow](PHASE_6_55_ONE_LINER_SOURCE_REVIEW.md) and the [Phase Registry](PHASE_REGISTRY.md). Migrations have not been applied to a live database and separate server-side reviewer credentials are still required. Registry status is `MERGED_CODE_DATA_PENDING`.


**Deliver:** A topic-linked list of short one-liner **questions with direct answers** (not necessarily MCQs), for example a fact question followed by its exact answer. Authorized editors may type/add these pairs directly in the content workflow. Each entry maps to subject/topic/subtopic and stores language, source/evidence, verification/review state, and timestamps. Reuse the repository's existing fact/material models where fit; introduce a separate persisted record only where the current schema cannot represent a reusable topic-linked Q&A pair.

**Trust rules:** Every factual one-liner needs traceable supporting source evidence. For Rajasthan exam facts, prioritize relevant official government/department publications and the official syllabus; use authoritative textbooks/standard references only under the configured source policy. Current/volatile facts (office holders, budgets, rankings, laws/rules) need an as-of date and refresh policy. AI may summarize or propose facts but cannot self-certify them as verified. Keep disputed/out-of-date facts out of the verified set and send them for review.

**Exit tests:** direct/manual Q&A entry and retrieval; source citation/evidence required for verified status; duplicate/near-duplicate checks; topic mapping; dates and formulas rendered faithfully; Hindi/English text preserved; unverified content visibly separated; no fact can be promoted solely because a model generated it.

### Phase 6.56 — Mobile Question Bank navigation and exam-specific syllabus mapping

**Current state:** IN_PROGRESS. Navigation/search/paging is merged in PR #42 at `d138d65d758efbde5c04126688566d499063da40`. Review-gated exam-profile/syllabus-mapping implementation slice is merged in [PR #43](https://github.com/snchat78-svg/AI-COMP/pull/43), merge SHA `a3eeb95ef9557e56c0bad3005a8850d4b1013ba6`. Tested code head `6841d953be73608e1f0fd59bddfa2f674b639141`: backend [run 39899673677](https://github.com/snchat78-svg/AI-COMP/actions/runs/39899673677) passed 512 tests (14 existing warnings) and API-container build; Flutter/APK [run 39899673666](https://github.com/snchat78-svg/AI-COMP/actions/runs/39899673666) passed Flutter analyze, client/widget tests, release APK build, APK verification and artifact upload. Artifact [12478965187](https://github.com/snchat78-svg/AI-COMP/actions/runs/39899673666/artifacts/12478965187) ZIP SHA-256: `8e838dcde7a4e87f226b3114abf10b198a05868cf5dda7581cac424ee5675434`.

**Source caution:** migration 0023 intentionally seeds no exam profile. The candidate RSSB PDF URL remains an unverified research lead; exact official document/version, bytes/content and SHA-256 are not confirmed. Do not label any real exam as syllabus-covered or verified.

**Remaining exit gates (all required):** (1) Protected, auditable source and concept-applicability author/reviewer workflow, with distinct server-side author/reviewer credentials, server-derived reviewer identity, append-only audit and authorization tests. (2) Retrieve and independently verify exact official notification/syllabus bytes over approved HTTPS/TLS, confirm issuing board/title/version/dates, compute SHA-256 and record evidence. (3) Extract every syllabus unit/topic/subtopic with page/section locators. (4) Reconcile each official unit with canonical concepts, add missing concepts and ledger rows, and independently review IN_SCOPE/OUT_OF_SCOPE for every catalogue concept. (5) Controlled live migration and proof that profile-specific subjects/topics remain hidden until all readiness gates pass. (6) Real-data mobile end-to-end evidence and exact-current-main CI recheck.

**Gate:** Phase 6.57 must not start until every Phase 6.56 exit gate is accepted and registry/checkpoint evidence is updated. Phase 6.55 live migration/reviewer-secret gates remain tracked; Phase 6.58 stays blocked until approved source connectivity, authentic past paper + matched answer key, controlled migrations/secrets and E2E proof are available. See [Phase 6.56 implementation contract](PHASE_6_56_EXAM_SYLLABUS_MAPPING.md), [registry](PHASE_REGISTRY.md) and [checkpoint](PROJECT_CONTINUITY_CHECKPOINT.md).

### Phase 6.57 — Syllabus coverage, mastery and revision

**Deliver:** Track study progress by topic and subtopic using the existing learner-session/results/analytics model. Show not started / studying / revision needed / covered states based on explicit criteria, not merely on visiting a screen. Give revision priority to weak topics and past mistakes using existing adaptive services.

**Exit tests:** coverage progress persists for the authenticated learner; only submitted-test outcomes affect mastery; browsing one-liners does not falsely mark MCQs mastered; weak-topic recommendations map back to the canonical topic; learner data remains isolated.

### Phase 6.58 — Real-data completion and end-to-end proof

**Deliver:** Demonstrate the complete chain for a selected first exam profile: official syllabus → seeded topic map → accessible official paper → extracted questions → matched/verified official answer key → topic-linked verified historical question → source-linked one-liner → visible mobile topic page → topic test → saved result/weak-topic revision.

**Critical prerequisite:** The 20 October 2026 operational checkpoint reports that no registered official source currently passes both TCP and certificate-validated TLS from the research runtime. RSSB/RPSC endpoints time out; the legacy RSSB host fails verified TLS. Restore an approved official HTTPS path or authorized runtime/network configuration. Do not weaken TLS, bypass robots/terms/host policies or manufacture questions to inflate counts.

**Latest exact-main operational check (1 December 2026; main SHA `f66e7a5441b0696eb976ca5eb209e0ba5f140f16`):** [source-research run #46702153637](https://github.com/snchat78-svg/AI-COMP/actions/runs/46702153637) found DNS OK but IPv4 TCP timeouts on RSSB, legacy RSSB and RPSC; RPSC IPv6 TCP also failed and TLS was not reached. The fixed `example.com` and recruitment-portal controls passed IPv4 TCP/TLS, while other government controls were mixed. Discovery persisted 0 paper candidates. [Processing #46723794075](https://github.com/snchat78-svg/AI-COMP/actions/runs/46723794075) and [answer-key verification #46746435793](https://github.com/snchat78-svg/AI-COMP/actions/runs/46746435793) were successful empty-queue runs (0 question candidates; 0 selected/matched pairs). This does not prove source access or ingestion. Do not weaken TLS, bypass robots/terms, use proxies or treat empty-queue success as completion. Full measurements: [source reachability audit](PHASE_2_2_SOURCE_REACHABILITY_AUDIT_2026-12-02.md).

**Exit tests:** nonzero real source-backed counts from the live readiness/content endpoints; inspect source and answer-key URLs; end-to-end tests run against real persisted records; verify no fake history or fabricated readiness; capture a mobile test-flow result. A CI run with zero selected papers is not success evidence.

## 4. Current content and completion boundary

- Migration `0019_phase6_53_topic_one_liners.sql` stores short topic-linked direct Q&A, with source evidence, language, importance, deduplication and review state. Only reviewed `VERIFIED` items appear in the learner-facing One-Liner Q&A list.
- Migration `0020_phase6_53_starter_topic_catalogue.sql` makes the subject/topic browser navigable across 14 starter subject categories; it does not seed invented answers or mark a topic as exam-complete.
- The previous-paper tab reads only official-paper + matched official-answer-key verified history and displays options, answer and source provenance separately.
- The generation flow creates new four-option practice MCQs from reviewed one-liner Q&A and verified previous-paper answer facts; it does not add generated items to official history.
- The actual learner-ready content bank is **not populated/completed by migrations alone**. One-liner source entries need to be added/reviewed through the protected authoring flow; previous-year history requires successful official paper discovery and answer-key reconciliation. Migration application, server-secret configuration and fresh CI verification remain deployment gates.

## 4. Completion definition

A topic is shown as **covered** only when:
- its selected exam profile has an authoritative syllabus/topic checklist;
- every required subtopic has an explicit coverage state;
- the verified previous-question count and accepted one-liner count are shown separately;
- unresolved sources, missing papers or unverified facts remain visible;
- the learner has completed the defined revision checks if learner mastery is also shown.

“Complete preparation” is a coverage goal, not a claim that a finite database contains every question ever asked. The app should tell the learner exactly what is verified, what is still missing, and when a source was last checked.

## 5. Cross-cutting quality and safety gates

- Keep manual/source-backed one-liner Q&A, historical exam questions, and generated practice MCQs as distinct content types with explicit source/provenance and separate UI options.
- No answer-key guess is marked official/verified. Preserve correct answers from the paired, verified key.
- Keep all data access bounded, paginated and authenticated, with learner identity bound to the verified Firebase UID on protected learner routes.
- Use deterministic fixtures in CI; live AI providers must not be required for unit tests.
- Add migration up/down or migration-chain checks as required by project conventions, API contract tests, repository integration tests and Flutter tests for every completed phase.
- Maintain the master checkpoint with branch/commit, tests run, CI evidence, live-data caveats and the next exact phase. Do not restart completed Phases 1–6.52.

## 6. No-skip implementation order (checkpoint updated 2026-10-23)

1. **Phase 6.53 — Taxonomy and storage foundation.** Keep starter concepts labelled as scaffolding; only add factual content with attributable evidence and independent review.
2. **Phase 6.54 — Topic-wise previous-paper API.** Preserve exam/year/shift/source filters, bounded paging/count integrity and source separation. Historical appearance claims require authentic paper evidence.
3. **Phase 6.55 — One-Liner Q&A author/reviewer workflow.** Keep all 10 seed candidates `NEEDS_REVIEW`; controlled live migration, separate author/reviewer credentials, independent review and observed DB state are outstanding. Do not count seeds as verified.
4. **Phase 6.56 — Mobile browsing + official exam profile/syllabus/concept mapping.** This is the CURRENT phase: resume PR #43, fix its failed migration test, and require fresh backend + Flutter/APK CI on the exact repair SHA. Then independently verify official source, whole syllabus inventory, missing concepts and every scope decision; keep exam selection unavailable until ready.
5. **Phase 6.57 — Coverage, learner mastery and revision.** Start only after Phase 6.56's full exit gates are accepted. Reuse existing session/results/analytics, measure mastery from actual learner responses and verified topic coverage, and test revision scheduling/weak-topic behavior; opening a page or generating questions is not mastery.
6. **Phase 6.58 — Authentic-data end-to-end proof.** Remains BLOCKED until approved certificate-valid official HTTPS/TLS access, controlled migrations and server secrets, authentic official paper + matching official answer key, source/question provenance, and a real mobile end-to-end result are demonstrated.

### Mandatory phase transition checklist

Before moving any row to the next phase: (a) verify repository/main and PR head, (b) pass code review and current-head CI, (c) satisfy the phase's official-source/live-data/security prerequisites, (d) attach exact SHA, workflow/run and artifact evidence, (e) update registry + checkpoint + this roadmap, and (f) confirm no unresolved acceptance gate. Historic numbering gaps do not authorize skipping listed dependencies; do not invent phase IDs or mark blocked work as done. Parallel maintenance of an earlier data/configuration gate is allowed only when explicitly tracked and never represented as phase completion.

Read [PROJECT_CONTINUITY_CHECKPOINT.md](PROJECT_CONTINUITY_CHECKPOINT.md) and [PHASE_REGISTRY.md](PHASE_REGISTRY.md) before work in every new chat.

This roadmap records required work and observed caveats; it does not claim complete official topic coverage, verified One-Liner data, live DB readiness, or end-to-end production acceptance.


### 2026-10-23 continuity update — PR #44 in review

- Continue within Phase 6.56; do not start Phase 6.57 yet.
- PR #44: https://github.com/snchat78-svg/AI-COMP/pull/44
- Branch: `phase-6-56-syllabus-author-review`
- Scope: server-protected syllabus candidate authoring; separate reviewer credential and server-derived reviewer identity; source review with SHA-256/evidence/full-inventory attestation; concept applicability review; append-only audit migration 0024; security/validation regression tests.
- CI status at checkpoint creation: **not yet evidenced**. Run backend pytest, migration tests and API container build on exact PR head; fix all failures before merge.
- The API records a reviewer attestation; it does not retrieve or independently authenticate official PDF bytes. The candidate RSSB PDF remains unverified until the exact official document/version/content and SHA-256 are independently confirmed over normal certificate-validated HTTPS.
- Next after PR #44 CI is green: inspect any security/test failures, then complete official syllabus inventory and reconcile all official units/subtopics against canonical concepts. Phase 6.56 remains IN_PROGRESS; Phase 6.57 is blocked until all acceptance gates pass.

### 2026-10-23 continuation — PR #45

- PR #44 merged at 44a1da0ef6c5afd79e81e7367ea57fac15dbfc7c. Tested head 4189742e9981f8f0d288e1260bd79b0a3b4d4918 passed backend run 39904691212 (517 passed, 14 warnings; API container build passed).
- PR #45: https://github.com/snchat78-svg/AI-COMP/pull/45 — branch phase-6-56-syllabus-unit-inventory.
- This Phase 6.56 slice models UNIT, TOPIC and SUBTOPIC as rows with parent hierarchy, page/section locator, source evidence, and independent review. Source completeness requires at least one row and every row VERIFIED; PostgreSQL enforces the invariant.
- PR #45 merged; exact-head workflow 39906458179 passed 527 backend tests (14 warnings) and the API container build on head 7b746257cbf06bc6c9d2a5f96a907ab637834adf.
- Research lead only: secondary page https://topkaro.com/rssb/cet-graduation/syllabus transcribes 14 units for RSSB CET Graduation Level 2026, Advertisement 09/2026 dated 1 July 2026. Candidate official URL https://rssb.rajasthan.gov.in/storage/advertisement_item/1782966142.pdf remains inaccessible to this runtime. No PDF bytes, official digest or verified inventory have been collected; do not seed the profile or mark data VERIFIED.
- PR #45 CI is green and merged; the secure source-fetch implementation is also merged in PR #46, regression hardening in PR #49, and the manual candidate-fetch workflow in PR #54. Do not build another fetcher or repeat those phases. Next operational gate: verify migrations 0024–0026 are applied to the intended database, configure the `official-source-review` GitHub Actions environment secrets to match Render's distinct server credentials, then manually run `.github/workflows/register-and-fetch-official-syllabus.yml` with `REGISTER_AND_FETCH` only after confirming the target. This records a `REVIEW_PENDING` candidate and fetch evidence; it does not verify the syllabus. After a successful fetch, independently inspect the actual PDF and every page, complete the unit/topic/subtopic inventory, reconcile concepts and independently review mappings, then run real mobile E2E. Phase 6.56 remains IN_PROGRESS; Phase 6.57 must not start early.\n### 2026-10-23 — PR #45 merged; source verification is next\n\n- PR #44 merged at 44a1da0ef6c5afd79e81e7367ea57fac15dbfc7c; 517 tests passed/14 warnings and API container build passed on tested head 4189742e9981f8f0d288e1260bd79b0a3b4d4918.\n- PR #45 merged at 9694e01c11528157b8a1107fcf78c4c3a1e01ef9; tested head 7b746257cbf06bc6c9d2a5f96a907ab637834adf passed 527 tests/14 warnings and API container build (run 39906458179).\n- Syllabus inventory now has separate hierarchical UNIT/TOPIC/SUBTOPIC rows with reviewer metadata; the DB rejects a complete inventory if any row is missing or unverified.\n- Direct candidate PDF access remains unavailable through this research runtime and outbound DNS resolution failed. Secondary transcription is not official evidence; no profile or VERIFIED inventory was seeded.\n- Next within Phase 6.56: protected official-source fetch using normal TLS validation, host allowlist, time/size limits, PDF validation and server-computed SHA-256; then reviewer inspection, complete inventory reconciliation, mapping reviews, controlled migration and real mobile E2E. Phase 6.57 remains PLANNED.

### 2026-10-23 — PR #46 secure official source fetch

- PR #46: https://github.com/snchat78-svg/AI-COMP/pull/46 — branch `phase-6-56-official-source-fetch`.
- Migration 0026 stores PDF bytes and server-computed digest. Successful and failed source-fetch attempts are append-only; latest failed attempt blocks source verification. The verified digest must match the most recent successful fetch for the saved source URL.
- Endpoint restricts source hosts to an explicit RSSB/RSMSSB HTTPS allowlist, retains normal certificate validation, rechecks redirect targets, disables environment proxies, caps runtime at 12 seconds and content at 10 MiB, parses the PDF and limits page count to 500.
- PR #46 merged at `ea59fc9e4712b3b646c707e2abf6f30f3690975c`; tested head `c0e293d58c70a3621f5bf6d51741384838c24549` passed workflow [39907825229](https://github.com/snchat78-svg/AI-COMP/actions/runs/39907825229): 538 passed, 14 warnings; API container build passed. The actual candidate PDF still cannot be retrieved in this research runtime; no official bytes/hash or real profile have been verified. Next: apply migrations through the controlled workflow, fetch from approved API hosting, independently inspect the exact file/version, complete the full syllabus inventory and concept mapping, and prove live mobile E2E. Phase 6.57 remains PLANNED.


### 2026-10-23 — PR #46 merged; next gate is live-source evidence

- PR #46 merged at `ea59fc9e4712b3b646c707e2abf6f30f3690975c`; tested head `c0e293d58c70a3621f5bf6d51741384838c24549` passed CI run `39907825229` (538 passed, 14 warnings; API container build passed).
- The new protected endpoint fetches only database-registered URLs on an exact RSSB/RSMSSB HTTPS host allowlist, validates redirects and normal TLS, uses time/size bounds, validates the actual PDF, computes SHA-256 from exact bytes and stores immutable evidence. Source VERIFIED requires a matching latest successful fetch; a failed latest fetch blocks approval.
- Actual RSSB PDF retrieval still fails in this research runtime, so no official document/hash/profile is verified. Next: controlled migration `0026`, test the fetch endpoint from approved deployed API networking, independently review official notification/version/page contents, populate and independently review every syllabus unit/topic/subtopic, reconcile all missing concepts, review each concept applicability mapping, then run live mobile E2E. Phase 6.56 remains IN_PROGRESS; Phase 6.57 remains PLANNED.

### 2026-10-24 — Phase 6.56 manual source-fetch bridge (merged)

- Current mainline is still Phase 6.56 IN_PROGRESS; do not start Phase 6.57 early.
- PR [#54](https://github.com/snchat78-svg/AI-COMP/pull/54) merged as `1b3d1e7534f6bf0802caf396020bca0762c1769f`. Tested head `23ae408ccb321b258bd88482b7ad65850984f666` passed [workflow 40073840875](https://github.com/snchat78-svg/AI-COMP/actions/runs/40073840875): 548 tests, 14 warnings, API container build passed. `.github/workflows/register-and-fetch-official-syllabus.yml` uses the existing PR #46 protected PDF fetch endpoint; it does not create a new downloader.
- It defaults to DO_NOT_RUN, requires explicit REGISTER_AND_FETCH confirmation, restricts candidate URLs to approved RSSB/RSMSSB HTTPS hosts, rejects API redirects to prevent forwarding author/reviewer credentials, registers the candidate only as REVIEW_PENDING, and never approves the source automatically.
- Before a live run, apply migrations 0024–0026 with existing workflow `.github/workflows/database-migrations.yml` against the confirmed intended DB, and configure GitHub environment `official-source-review` secrets matching Render `AI_COMP_SYLLABUS_ADMIN_TOKEN`/`AI_COMP_SYLLABUS_REVIEW_TOKEN`. Ensure server-side author/reviewer IDs are distinct. Do not put secrets in Git or chat. PR CI did not execute the workflow against live data.
- A successful network fetch is only a byte-fetch event, not proof of official notification identity or complete syllabus coverage. Independently inspect the PDF, verify issuer/version/date and page contents, complete unit/topic/subtopic inventory, reconcile and review all concept mappings, then test real mobile E2E. The source remains unverified until human review is accepted.

### 2026-11-10 — Kalibangan ASI Part II research continuation

- Updated the current PR #113 branch to **160 primary AI-authored Hindi Q&A drafts (KAL-001–KAL-160)**, 3 separate corroborative points and 2 ASI Jodhpur Circle photographs. The new slice is KAL-143–KAL-160.
- Newly reviewed at text level: ASI Part II, Chapter 11 “Lithic Tools” (printed pp. 723–765) and Chapter 13 “Ivory and Bone Objects” (printed pp. 809–835). Drafts cover lithic raw materials, blade types, flaking methods, cores, cautiously attributed tool-function interpretations, the report's 392 bone/ivory-related objects/materials count, object categories and ivory combs.
- The report's printed disclaimer assigns object identification/description responsibility to the chapter authors; interpretive claims remain attributed, not asserted as institutional certainties. The large PDF also exceeded the browser screenshot renderer limit, so plate/page-image review remains open.
- The ASI Part I and MASI 98 Early Harappan PDFs still exceed the reader size limit (about 17–19 MB); their detailed contents are not claimed as reviewed. Part II Chapter 11 provides a text-level lithic evidence base but does not close Period I report, seals/signs, or plates/plans.
- All 160 primary Q&A and all 3 corroborative items remain `NEEDS_REVIEW`. Topic remains DRAFTING / NOT COMPLETE. No PYQ claim, exam-specific syllabus approval, independent review, live question-bank duplicate check or app publication is claimed.
- Next: continue with ASI Part I/MASI 98 access through normal official publication routes where available; examine seal/sign evidence, faunal and remaining small-find corpora, then carry out figure/plate/plan review and independent review. Do not start Ahar-Banas before Kalibangan passes the topic gate.


### 2026-11-10 — Kalibangan seals, fauna and crop-evidence continuation

- Current Kalibangan content PR #113 now contains **177 primary AI-authored Hindi Q&A drafts (KAL-001–KAL-177)**, 3 separate corroborative items and 2 ASI Jodhpur Circle images. All remain `NEEDS_REVIEW`.
- Added KAL-161–KAL-168 from B. B. Lal, “Some Aspects of the Archaeological Evidence Relating to the Indus Script”, *Puratattva* No. 7 (1974), printed pp. 22–23: two overlapping inscribed Kalibangan potsherds; Lal's right-to-left writing inference; possible boustrophedon second lines; seven repetitive-legend baked-clay sealings from the citadel; seal/sealing function observations; inscribed-object range; and his tentative V-like-sign/vase interpretation. All interpretive conclusions remain attributed to Lal, not called accepted decipherment.
- Added KAL-169–KAL-174 from ZSI *Annual Report 2021–22*, printed pp. 34–35: 5,230 faunal specimens; 36 species/30 genera/18 families/11 orders/5 classes; domestic and wild taxa; dietary refuse; and charring/cut/chopping marks.
- Added KAL-175–KAL-177 from ASI *Indian Archaeology 1974–75 — A Review*, printed p. 79: re-examined plant remains in Kalibangan terracotta cakes and pai, reported as barley and in a few cases wheat; authors question the earlier rice identification because rice epidermis and its characteristic chess-board pattern were absent. This is preserved as a conflict with the ASI Jodhpur Circle museum page's crop list, not resolved as a definitive absence.
- Open report pages and text were inspected. Screenshot renderer timed out on the review PDF and exceeded the size limit on the *Puratattva* PDF; visual page/plate confirmation remains incomplete.
- Next: primary MASI 98 / Part I review, sign corpus and seal distribution, finer faunal taxonomic inventory, archaeobotanical report cross-check, remaining small finds, and exact figure/plate/plan verification. Continue not to mark topic complete or advance to Ahar-Banas before these checks and independent review.

- KAL-178 additionally records ZSI's explicit association of the faunal remains with both pre-Harappan and Harappan cultural phases (Annual Report 2021–22, printed p. 35).

- **Faunal follow-up source lead:** A specialist distributor catalogue lists Supriya Nandy, ZSI *Zooarchaeology of Faunal Remains of Kalibangan* (Occasional Paper No. 430, 2026; ISBN 9788199884809), with domestic/wild species, bone modification and bone measurements chapters. The book itself has not yet been accessed or independently verified; use only as a research lead, not as Q&A evidence. Next research pass should obtain an authorized ZSI/library copy and inspect species tables and bone-modification/measurement chapters before expanding the faunal notes.


### 2026-11-10 — Kalibangan corpus-level seal and faunal-report chronology continuation

- Current branch total: **215 primary AI-authored Q&A drafts (KAL-001–KAL-188)**, 3 corroborative points and 2 ASI Jodhpur Circle photographs. All remain `NEEDS_REVIEW`.
- Added KAL-179–KAL-181 from *Corpus of Indus Seals and Inscriptions*, Vol. 1 “Collections in India”, ASI Memoirs No. 86 (1987), edited by Jagat Pati Joshi and Asko Parpola: Kalibangan's catalogue sequence K-1–K-122 on printed pp. 298–326; K-122 is categorised as “Miscellaneous — copper objects” on printed p. 326. The notes expressly warn that this reference range is not a count of 122 seals.
- Added KAL-182–KAL-186 from Iravatham Mahadevan, *The Indus Script: Texts, Concordance and Tables*, ASI Memoirs No. 77 (1977): unique Kalibangan seal 8011 (pink terracotta, boss reverse); its relief inscription and left-facing rhinoceros field sign; Mahadevan's “raised seal” subtype interpretation; 1976 incorporation of unpublished Lothal/Kalibangan texts; and the original-source-only rule used for corpus entries.
- Added KAL-187–KAL-188 from ZSI Annual Reports: 2018–19 (11 mammalia, 1 aves, 2 reptilia species identified; ongoing) and 2020–21 (1,075 specimens, 19 species, 9 families, 6 orders; ongoing). These are time-stamped progress snapshots, not competing final totals; the completed 2021–22 outcome stays separately recorded in KAL-169–KAL-178.
- PDF text was inspected, but image screenshots failed (404/timeout/content-size limit). No full-plate review is claimed. All facts have page/section locators recorded in the notes file.
- Important terminology correction: the ASI catalogue lists MASI 98 *Kalibangan: Early Harappans* separately from *The Harappans (1960–1969), Part I* (Mature Harappan report, MASI No. 110 series). They are separate reports and separate review gates; do not combine them as “Part I / MASI 98”.
- Remaining research: fully review both large official ASI reports, reconcile K-series item photographs/context/table records and complete sign corpus, secure authorized access to ZSI Occasional Paper 430 text, inspect faunal tables/bone modification/measurements, visual plate/plan review, live question-bank semantic duplicate scan, independent review, image permissions and exam-specific syllabus mapping. Do not advance to Ahar-Banas.

- Added KAL-189–KAL-191 from Mahadevan's *The Indus Script*, Appendix §16.2 (printed p. 24): Kalibangan reference 8123 (terracotta lump sealing, one extant stamp impression); 8222 (inscribed potsherd with overlapping incisions, cross-referenced to *Puratattva* 7, Plate VI-A); and 8401 (oval terracotta object with one large incised sign on each of two flat sides). Reference 8222 is not assumed to be the same physical item discussed by B. B. Lal until an exact object-number cross-match is proven.


### 2026-11-10 — Kalibangan stratigraphy, trade and chronology continuation

- Current working branch contains **214 primary AI-authored Hindi Q&A drafts (KAL-001–KAL-214)**, 3 separately labelled corroborative points and 2 ASI Jodhpur Circle images. All are `NEEDS_REVIEW`.
- New source S16: B. B. Lal, “Kalibangan and the Indus Civilization”, in *Essays in Indian Protohistory* (1979), printed pp. 66–94, available from the IGNCA/ASI Central Archaeological Library digital copy.
- Added KAL-192–KAL-200 on Period I's possible Proto-/Early Harappan classification; overall perimeter/mound height; fortification lengths and wall-width phases; north re-entrant entrance; indirect cart evidence; five structural sub-periods and 1.60 m deposit; English-bond masonry.
- Added KAL-201–KAL-210 on the reported absence of mother-goddess figurines, notable terracotta human-head/bull figures, copper/tin observations based on about twenty specimens, chert cubical weights, terracotta graduated scale, packaging-sealing impressions (reeds/cord/clay), seal themes, the unusual cylinder seal hypothesis, and inscription use beyond seals.
- Added KAL-211–KAL-214 on Lal's Ghaggar-drying hypothesis for the end of Mature Harappan occupation, his uncorrected/corrected radiocarbon ranges, and his caution against blind acceptance of individual dates. These are explicitly source-attributed 1979 interpretations and are not silently substituted for Gazetteer chronology.
- Key source-specific caveats: the cylinder-seal/Mesopotamian trader suggestion, packaging reconstruction, river-desiccation explanation, and corrected dates are hypotheses or historically situated interpretations. Preserve their attribution. Do not infer that the Indus script is deciphered.
- Current chronology ledger now contains multiple source-specific date sets (Gazetteer vs Lal 1979 vs other archaeological syntheses); do not flatten them into a single supposedly uncontested range. Have an independent reviewer compare the exact radiocarbon samples/correction conventions before deciding which date wording, if any, is suitable for a particular exam.
- PDF text/lines were read from the IGNCA/ASI Central Archaeological Library copy; its screenshot renderer was not run successfully in this pass. This source supplements but does not replace MASI 98, Mature Harappan Part I/II or visual plan/plate verification.
- Next: continue page/plate checks for KLB-1/2/3 structures and inscribed material, audit object identity against K-series catalogues, inspect official MASI 98/Part I full reports if authorized access becomes available, and obtain ZSI Occasional Paper 430 for faunal detail. Keep Ahar-Banas NOT STARTED pending Kalibangan review gate.

- **Plan-label/chronology conflict audit:** KAL-215 records that B. B. Lal's 1979 Fig. 1 labels the cemetery mound KLB-4, while the Hanumangarh Gazetteer and ASI Jodhpur Circle use KLB-8. This remains unresolved pending the original excavation plan/register. The same audit preserves Lal's 1979 uncorrected vs MASCA/Clark-corrected radiocarbon ranges separately from the Gazetteer ranges; no single harmonised chronology is claimed.


### 2026-11-10 — Indus-script corpus statistics and methodology continuation

- Current Kalibangan branch count: **225 primary AI-authored Hindi Q&A drafts (KAL-001–KAL-225)**, 3 separate corroborative items and 2 ASI Jodhpur Circle photos. All remain `NEEDS_REVIEW`.
- Added S17: B. M. Pande, “Inscribed Harappan Material from Kalibangan: Some Remarks on Methodology and Approach”, *Purātattva* No. 8 (1975–76 issue; published 1978), printed pp. 156–157.
- Added KAL-216–KAL-220 from Mahadevan's ASI Memoir No. 77 (1977): 99 inscribed objects catalogued from Kalibangan; breakdown 56 seals/21 sealings/20 pottery graffiti/2 bronze implements; 46 unpublished Kalibangan texts; corpus exclusion of 549 non-inscribed or unreadable objects from 3,455 photographed objects; and three broad inscription-bearing object classes.
- Added KAL-221–KAL-225 from Pande: why inscription research must account for medium, spatial/temporal context; vertical and horizontal distribution methods; separate Citadel and Lower City work; cautiously attributed plant-like/triangular signs noted at Kalibangan; and Pande's observation that inscribed copper tablets with an animal/human figure on the reverse were then known only at Mohenjo-daro.
- Important data distinction: Mahadevan's 1977 count of 99 is an inscription corpus with legibility/selection criteria, while the 1987 K-1–K-122 catalogue is a later object reference sequence; neither is a simple count of seals or equivalent totals. The later K-122 “miscellaneous copper objects” category is separately noted.
- Methodological interpretation is not decipherment: neither Pande nor Mahadevan claimed that the Indus script was deciphered. Their spatial/temporal analysis and sign-distribution observations are kept attributed and qualified.
- Current integrity audit must be repeated on the latest file; no live database semantic duplicate scan, independent review or learner publication is performed by this increment.


### 2026-11-10 — NMMA catalogue and first ZSI faunal-project milestone

- Current Kalibangan branch contains **233 primary AI-authored Hindi Q&A drafts (KAL-001–KAL-233)**, 3 separate corroborative items and 2 ASI Jodhpur Circle photos. All candidates remain `NEEDS_REVIEW`.
- Added S18 from ZSI *Annual Report 2017–18*, printed p. 45: approximately 1,400 Kalibangan faunal specimens had been worked out; 612 had been identified and registered, belonging to six species, six genera, three families and two orders of Mammalia. This is an early progress snapshot, not a complete fauna inventory.
- Added S19 from the NMMA Government of India Archaeological Museum Kalibangan catalogue: accession-specific records for terracotta bull GM-KAM-RJ-775921 (including wheel holes and dimensions), a small bull from the early KLB-1 level GM-KAM-RJ-761412, bull fragment GM-KAM-RJ-1393795, buffalo GM-KAM-RJ-1393288 and decorated bull head GM-KAM-RJ-1393832.
- NMMA publicly states that documented data are under correction and subject to validation. The new artefact Q&A therefore reproduce catalogue metadata with accession numbers, not independent excavation-level identifications. GM-KAM-RJ-761412 contains inconsistent catalogue fields (Harappan/Proto-Historic vs “PRE Harappan” provenance and early KLB-1 level); the discrepancy is explicitly preserved.
- No additional image is redistributed. The existing two ASI Jodhpur Circle image links remain subject to reuse permission. No object images from NMMA are used.
- Next research: inspect remaining NMMA accession records against the museum inventory, resolve catalogue-field and mound/period conflicts from ASI excavation registers, seek the ZSI Occasional Paper No. 430 text, and continue page/plate verification. Keep all Q&A NEEDS_REVIEW and Kalibangan DRAFTING.

- Extended NMMA S19 museum-inventory coverage with GM-KAM-RJ-775637 (handmade terracotta cart), GM-KAM-RJ-775897 (hollow bird figurine with a hole), GM-KAM-RJ-776047 (catalogue title “Terracotta birds whistle”, no description field), and GM-KAM-RJ-775543 (handmade terracotta cot with one surviving leg). New items KAL-234–KAL-237 only repeat catalogue metadata; no extra functionality is inferred.

- **ZSI Occasional Paper 430 access status:** ResearchGate's publication record identifies Supriya Nandy's book as published by the Director, ZSI in 2026 and offers only “Request full-text”; a specialist book catalogue lists ISBN 9788199884809 and chapters on domestic/wild species, bone modification and bone measurements. The book text is not public on the accessed page and has not been read. It remains a bibliographic research lead only; no Q&A is based on its contents. No author contact/request was initiated.

- The Kalibangan topic checklist has been re-audited after the NMMA/ZSI additions. It now explicitly separates DRAFTED, PARTIAL, GAP and NOT MAPPED dimensions; remaining partial areas include chronology, cemetery mound identifiers, archaeobotany, seals/sign corpus, fauna, museum catalogue validation and plan/plate evidence. Cross-site comparison and reviewed map inventory remain GAP. Count of Q&A is not a completion threshold.

- NMMA individual catalogue descriptions add KAL-238–KAL-240: GM-KAM-RJ-1392979 spouted terracotta feeding cup; GM-KAM-RJ-1391780 terracotta measuring scale with two sets of incised vertical markings; GM-KAM-RJ-770761 broken round terracotta object catalogued as a **possible** net sinker. These remain provisional catalogue metadata under the NMMA correction/validation caveat.


### 2026-11-10 — primary ASI report chapter audit (contents-only)

- The official ASI catalogue was re-read and the three Kalibangan listings kept distinct: MASI 98 *The Early Harappans* (2003); Mature Harappan *The Harappans (1960–1969), Part I* (2015); Part II (2020).
- Added an explicit TOC-only chapter audit to the Kalibangan notes. MASI 98 reading priorities are Ch. 8 agricultural field, Ch. 9 end of Early Harappan settlement, Ch. 10 pottery, Ch. 11 minor antiquities, Ch. 12 graffiti and Ch. 13 technical reports on pottery/metals/animal remains/plants/seeds. Mature Part I priorities are Ch. 5–7 KLB-1/2/3 stratigraphy/structures, Ch. 8 pottery, Ch. 9 inscribed material and Ch. 10 crafts.
- **Important evidence limit:** MASI 98 and Mature Part I full PDFs still exceed the current reader limit. The chapter names come from official catalogue plus bibliographic TOC metadata; no detailed facts have been added from these TOC lines. Part II is the only report among these for which multiple chapter texts have been reviewed at text level; its visual plate/plan verification remains open.
- This turns the next research pass into a defined chapter-by-chapter reading queue without converting unreviewed contents metadata into historical assertions. Kalibangan remains DRAFTING / NOT COMPLETE; all 240 primary Q&A remain NEEDS_REVIEW.


### 2026-11-10 — ASI Part II cemetery figure-register cross-check (PR #113)

- Re-opened official ASI Part II (Memoirs ASI No. 110, 2020). The front matter assigns object identifications/descriptions to the individual authors and disclaims ASI responsibility for those interpretations; source-based notes should retain author attribution.
- Chapter 22 “The Cemetery” (A.K. Sharma) is listed at pp. 1285–1427, with locating/plotting burials, extended inhumation, rectangular graves without skeletal material and palaeo-pathological study. Chapter 23 pot burials is pp. 1429–1465; cemetery pottery and small finds are Chapters 24–25.
- The official figure register labels Fig. 22.2 as the location of Harappan Cemetery KLB-8 (p. 1288) and Fig. 22.3 as KLB-8 Harappan Cemetery (p. 1290). The figure register also lists plans/sections for individual burials and pot burials, and osteological case captions on pp. 1404–1421.
- KLB-8 now has Gazetteer, ASI Jodhpur Circle and ASI Part II figure-register support, but B. B. Lal 1979 Fig. 1 still labels cemetery KLB-4; the inconsistency is preserved, not silently resolved.
- Screenshot/page-image retrieval for the 13.69 MB ASI PDF failed; figure captions are text-extracted only. No map, burial illustration or pathology plate is considered visually verified, and no Q&A was added from caption-only evidence.
- No new notes count: 240 primary Q&A, 3 corroborative points, 2 ASI images; every item remains NEEDS_REVIEW. Kalibangan remains DRAFTING; Ahar-Banas remains NOT STARTED. No app/code/database/APK changes; automated application tests not run.


### 2026-11-10 — cemetery Chapter 22–23 text increment (content-only)

- Continued PR #113 on the same branch; added KAL-241–KAL-264 from selected readable text passages in ASI Part II Chapter 22 (A.K. Sharma, “The Cemetery”) and Chapter 23 (K.S. Ramachandran, “Pot Burials”). New topics include 88 extended burials across 16 groups, 14 large skeleton-free pits, pit dimensions, selected individual pot burials, burial-chamber construction, and cautiously attributed palaeopathological observations.
- Current notes count is 264 primary AI-authored Hindi Q&A drafts, 3 corroborative items and 2 ASI images. All remain NEEDS_REVIEW; this is not an independent review or syllabus-mapped/verified learner content.
- Selected chapter text was read using a same-title text-readable copy hosted on a Government of India PM Gati Shakti staging subdomain. This was an extraction aid; no binary-hash comparison to the canonical official ASI PDF was possible. Cite S6 (official ASI) and re-check exact pages during independent review. PDF screenshots failed due payload limits; no images/plans were visually verified.
- Preserved a count discrepancy: primary ASI Part II p. 1422 says 6–10 extended burials per group; secondary Satarupa Bal 2020 summary S21 says 8–10. KAL-243 provisionally uses the primary report's range. KLB-4 vs KLB-8 remains unresolved.
- No MCQs/tests, application code, migrations, database, APK or learner data changed. No application tests run; exact/normalized in-file question audit performed after the addition. Phase 2.2 remains BLOCKED; Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED. Kalibangan remains DRAFTING / NOT COMPLETE; Ahar-Banas remains NOT STARTED.


### 2026-11-10 — additional Chapter 23–24 pot-burial and cemetery-pottery coverage

- Added KAL-265–KAL-282 (18 further Q&A) from selected ASI Part II printed pp. 1432, 1439–1459 and 1460–1467. Topics include burial-specific pottery counts, pre-firing graffiti, beads/faience/shell bangle, relative sequence by pit intersection, oblong pit inventories, wind/water laminations, wheel-turned cemetery pottery, absent grey ware/terracotta cakes and a solitary perforated jar.
- Current Kalibangan total: 282 primary AI-authored Q&A, 3 corroborative classroom items, 2 ASI photographs; all remain NEEDS_REVIEW. No MCQ/test generation yet.
- New inconsistency recorded: Chapter 23 introductory summary p. 1430 says Burial 13 lacked an urn, whereas its detailed entry pp. 1444–1445 describes a broken urn. KAL-270 asks only about the two-layer pottery placement and avoids the disputed urn detail.
- New passages were read through the same-title Government of India PM Gati Shakti staging-domain text copy as a text extraction aid. No hash comparison with official ASI S6 and no page-image visual check. All locators need independent official-source verification.
- No phase transition or app/database/APK change. Kalibangan remains DRAFTING / NOT COMPLETE; Ahar-Banas NOT STARTED.


## 2026-11-10 — user-directed five-subject structure and Hindi-only Q&A rule

- Created [MASTER_SUBJECT_TOPIC_STRUCTURE.md](study-notes/MASTER_SUBJECT_TOPIC_STRUCTURE.md), generated directly from the canonical `docs/QUESTION_BANK_CONTENT_COVERAGE.csv`. It enumerates 132 existing subtopic concept IDs across Rajasthan History (34), Rajasthan Geography (32), Rajasthan Polity & Administration (21), Hindi (24) and English (21), grouped under 24 topic categories. It explicitly distinguishes the existing starter catalogue from a final exam-specific official syllabus and records potential coverage gaps separately.
- Language rule: every drafted question and answer is in Hindi, including English-subject notes. For English grammar/vocabulary, retain the target English word/sentence only where required and explain its meaning/rule in Hindi. Keep answers compact and high-information, but one independently testable fact per question.
- Parallel geography pass: added [14 Hindi Q&A drafts](study-notes/rajasthan-geography/initial-source-review.md) under physical features, Thar, climate, rivers/drainage, Eastern Plains and irrigation. They use the Rajasthan State Biodiversity Board / Environment Department “Rajasthan at a Glance” page (last updated there 18 Aug 2026). The original 7 geography seed candidates (5 concept rows) are to be audited, not rewritten. All 14 new drafts remain NEEDS_REVIEW.
- Subject state from the catalogue: 34 History concepts (Kalibangan currently has 282 draft questions in PR #113); 32 Geography concepts (7 seeded candidates + 14 new markdown drafts); 21 Rajasthan Polity concepts; 24 Hindi; 21 English. The 7 geography seeds are migration candidates and must not be counted as independently verified learner content.
- No code/database/APK/migration or learner-visible verified content changed. Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED. Kalibangan is not complete and Ahar-Banas remains not started.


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


## 2026-11-12 — current mainline content integrity checkpoint

- PR #113 is merged into main (observed merge commit `0ce169c79309932eefc80b101d29d94e9fd24bdb`). The canonical Kalibangan file has 287 primary Q&A drafts (KAL-001–KAL-287), 3 corroborative items and 2 ASI image links.
- Static integrity scan of blob `1237c3244a2e9340f1400651492ba98d56975e2b`: 287 well-formed Q&A rows; IDs continuous/unique; no in-file normalized duplicate question stems or Q&A pairs; no empty evidence cells. All items remain NEEDS_REVIEW. This is not a live DB semantic duplicate scan, independent fact review, syllabus approval or image-rights clearance.
- The next content work remains within Kalibangan. Review the separate official MASI 98 Early Harappans report and Mature Harappan Part I chapters, then verify plans/plates and reconcile KLB-4/KLB-8, chronology, burial and object-catalogue conflicts. TOC-only metadata is not factual evidence. Do not start Ahar-Banas until this topic passes its review gates.
- Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED; Phase 2.2 BLOCKED; Phase 6.58 BLOCKED. No application code, DB, migrations, APK or learner data changed in this content integrity audit.

**PR #113 CI/APK evidence (2026-11-10):** exact head `b0fd3873fddb72884c8329730735d15730a2aae3` passed backend run `42781714817` (645 tests, 14 warnings, API container build) and Flutter run `42781715151` (analyze, 19 tests, release-mode APK build, artifact check/upload). Artifact ID `13747255331`; ZIP SHA-256 `2ab38f35bcd9d094f70ac96587fcc5de54b7c9b74fc0ded7602cc8d508846d4f`; expires 2026-11-24. CI compiled with a CI-only Firebase placeholder due unavailable secret; this is not live Firebase login or mobile API E2E. The artifact is a debug-signed test APK.

## 2026-11-12 — hierarchy-first topic continuation

- New review branch `content/kalibangan-single-topic-hierarchy-structure` keeps Rajasthan History → Ancient History → Kalibanga under its existing canonical concept. It contains 304 primary Q&A drafts (KAL-001–KAL-304), all assigned exactly once to the 11 internal subtopics. Do not create separate main topics for these sections.
- KAL-288–KAL-304 add seventeen important Hindi One-Liners under “नगर-योजना, किलेबंदी, आवास और जल-निकासी”, based on the official ASI Part I indexed text, “General Features of Structures”, printed p. 130 (S22). They are AI-authored notes, not PYQs; independent page/image review remains open.
- Branch total: 304 Q&A drafts (KAL-001–KAL-304), all NEEDS_REVIEW. Static file checks show continuous unique IDs, no normalized in-file duplicate questions/Q&A pairs, no missing question/answer/evidence fields and no malformed rows across the two supported table schemas. The subtopic index maps all IDs exactly once. A live DB semantic scan and independent review are still required.
- Permanent hierarchy rule: one main topic holds its nested subtopics. A dynasty is a subtopic whose rulers' chronology, biographies, battles, administration and succession remain inside that dynasty; jewellery is one parent topic with subtopics for type, material, craft, region/community and body placement. Do not scatter a single topic into unrelated main topics.
- No topic transition: Ahar-Banas remains NOT STARTED; Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED; Phase 2.2 and Phase 6.58 BLOCKED.


- Latest same-subtopic extension KAL-301–KAL-304 covers brick-bond clay colour/waterlogging, successive road reconstruction phases, incised floor tiles and street-facing doors that led into house courtyards. Branch count is now 304; these four additions remain in the existing architecture subtopic and do not create a new topic.

## 2026-11-18 — Kalibanga architecture continuation and CI root-cause fix

- Branch content/kalibangan-single-topic-hierarchy-structure continues the single canonical Kalibanga topic. Review-branch total: 311 AI-authored Hindi Q&A drafts, KAL-001–KAL-311; Ahar-Banas remains NOT STARTED.
- KAL-305–KAL-311 extend only “नगर-योजना, किलेबंदी, आवास और जल-निकासी” using ASI Part I printed pp. 130–131. The seven points cover brick quality/finish, probable roof material, Phase-IX road levels, earlier unpaved roads, fender posts, a qualified large-house interpretation and the report's low-rainfall inference.
- The PDF text is indexed at the official ASI publication endpoint, but page-image rendering and binary download did not succeed; all new items remain NEEDS_REVIEW pending original page/figure inspection.
- The Flutter CI regression is environmental/toolchain drift: stable-channel auto-selection moved from 3.47.9 (last green run) to 3.50.0 (failed run). Pin exact flutter-version 3.47.9; rerun the entire Flutter job and backend job before accepting PR #115.
- No Phase 6.56/6.57 or official-source research blocker status changes are authorized by this content-only batch.


## 2026-11-18 — book-aligned chapter workflow correction (supersedes earlier site-by-site main-topic instruction)

- User supplied the book's Table of Contents. Rajasthan History Chapter 2 is “राजस्थान के प्राचीन सभ्यता स्थल” (starts p.145; chapter question section p.148; Chapter 3 begins p.150). Its child-sites must be nested under one parent chapter.
- Consolidated KAL-001–KAL-311 (Kalibanga) and AHB-001–AHB-020 (Ahar-Banas) into one canonical parent file. Existing child concept IDs are preserved; no new per-site main topic has been introduced.
- Next work remains inside Chapter 2: Ganeshwar-Jodhpura, Bairat and any further sites confirmed by the chapter's pages. Only after this parent chapter's high-yield coverage and source/duplicate checks should Chapter 3 “राजस्थान का इतिहास–I” begin.
- New content workflow is bounded: important exam-oriented facts first, no endless obscure measurement/catalogue Q&A, no arbitrary target question count. Preserve source disagreements and NEEDS_REVIEW status.
- Latest CI on the same review branch: backend 645 tests + API container build passed; Flutter 3.47.9 analyze + 19 tests + release APK build/verification/upload passed. APK artifact ID 14401031754, expires 2026-12-02. This APK is a CI test artifact; it is not a claim of real Firebase/device/API end-to-end.


## 2026-11-18 — Ganeshwar-Jodhpura and Bairat high-yield pass

- Added 18 Hindi One-Liner drafts (GJ-001–GJ-018) under Chapter 2 child-site 3, using ASI *Indian Archaeology 1981–82 — A Review*, printed pp. 61–62. Coverage: location/river, Copper Age phases/deposit, copper objects, local ore interpretation, flood platforms, microliths, Jodhpura OCP pottery, painted/incised motifs and graffiti, and report-attributed C14 range.
- Added 9 Hindi One-Liner drafts (BRT-001–BRT-009) under child-site 4, using ASI Jaipur Circle Inventory (2006), entry 107, printed p.143, plus PMML for the two inscription titles. Coverage: district/tehsil/coordinates, Matsya association, Ashokan/Buddhist remains, Bijak-ki-Pahari circular stupa-shrine, 26 wooden octagonal pillars, monastery plan and notification date.
- Chapter 2 now contains 358 primary drafts in the same parent file (KAL311 + AHB20 + GJ18 + BRT9); all remain NEEDS_REVIEW. No fifth child-site was inferred without inspecting the user's book pages 145–149.
- ASI PDF screenshot attempts for the relevant Ganeshwar and Bairat pages timed out. Indexed official text and locators were checked; original page/plan image review remains open.


## 2026-11-18 — mobile topic hierarchy implementation

- Phase 6.56 mobile question bank now renders parent main chapters as expandable groups and child sites/themes beneath them, using the existing concept topic/subtopic metadata and API route.
- Migration 0028 maps only four ToC-confirmed ancient-site concept IDs to Hindi Chapter-2 labels; IDs remain stable. CSV follows the same grouping.
- Search auto-expands the matching parent; one-liner and previous-year detail content is unchanged. Tests cover the four child-sites grouped beneath one book chapter.
- No live DB migration has been applied. Phase 6.56 remains in progress pending exact-head CI and mobile E2E checks.


## 2026-11-19 — dashboard UX and per-phase APK rule

- User requires a polished, attractive dashboard and easy access to every available One-Liner Q&A through Subject → main book chapter → child site/subtopic → Q&A.
- Dashboard now gives Study Library a prominent entry point, uses one shared subject selection for browsing and practice tests, and keeps API settings in an expandable panel.
- A release APK is required at the end of each completed development phase. Do not mark a phase complete until backend tests, Flutter analyze/tests, release APK build, APK verification and artifact upload pass on the same commit. Record the commit SHA, artifact ID, SHA-256 and expiry date.
- Keep draft Q&A honest: only independently reviewed/verified bank entries can appear in verified learner content. Drafts remain NEEDS_REVIEW until approved. Existing Q&A and Previous Year screens remain easy to open from each child topic.


## 2026-11-19 — latest dashboard release and rapid Chapter 2 content continuation

- Dashboard UI continuation PR #116 is merged at `0b443c4fe23e9a02c30caba5b3e2a024ab8a76cc`. Exact tested head `60d9e005270a3680a55d90e75d784b015ef327cc`: backend 645 tests + API container passed; Flutter analyze, mobile tests, release APK build, verification and upload passed. Artifact `14509430730`, SHA-256 `74344b7faf0b2895df17de7293156984c2708379278244eb70d59323ec937908`, expiry 2026-12-03.
- Phase 6.56 overall remains IN_PROGRESS; dashboard UI slice is merged, but official syllabus bytes/hash, complete reviewed inventory and mappings, production migration and authentic-data mobile E2E are still open. Phase 6.57 remains PLANNED and is not started.
- To keep content work fast without violating the phase gate, continue the current parent book chapter “राजस्थान के प्राचीन सभ्यता स्थल” in parallel. Added Matsya Janapada as child-site/topic 5, using existing canonical concept ID `catalog.rajasthan_history_ancient_history_matsya_janapada`; 10 Hindi important one-liner drafts MTS-001–MTS-010 are in the parent notes file and coverage CSV. All remain NEEDS_REVIEW.
- S28 is the Rajasthan Board Class X *History and Culture of Rajasthan*, Chapter 1, printed p.7; S29 is S. M. Ali, *The Geography of the Purāṇas*, Ch. X, printed p.137 (ASI Central Archaeological Library copy). The two references describe approximate Matsya boundaries differently; preserve source-specific attribution. Do not claim epic narrative as archaeological evidence.
- Chapter 2 draft total is now 368 (KAL 311 + AHB 20 + GJ 18 + BRT 9 + MTS 10). This is an AI-authored study-note draft count, not verified questions, PYQs or syllabus-complete coverage.
- Bounded next steps: review user's supplied Chapter-2 pages 145–149 against the five child topics; fill only important factual gaps; run normalized duplicate and source-locator audit; preserve NEEDS_REVIEW; then move to the next book chapter. No endless micro-subtopic expansion.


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

## 2026-11-22 — Strict Rajasthan-first curriculum order (user directive)

**This supersedes the earlier cross-subject parallel queue.** The learner-facing study sequence is a hard dependency chain: complete every Rajasthan-specific subject and important topic before any Indian GK; after Indian GK, proceed to Hindi, English and Mathematics (then Reasoning and Computer Awareness). Do not create Indian-history drafts while Rajasthan History/Geography/Polity/Culture/Economy/remaining Rajasthan GK is incomplete.

### Ordered curriculum gates
1. Rajasthan History — all 34 current catalogue concepts plus every relevant main book chapter/theme; first resume Chapter 2 ancient civilization sites, then follow the verified book chapter sequence and close all remaining history concepts.
2. Rajasthan Geography — all 32 current concepts plus syllabus/source-backed gaps (physical, rivers/lakes, climate, soils, agriculture, irrigation, forests/wildlife, minerals/energy, population, maps and regional geography).
3. Rajasthan Polity & Administration — all 21 current concepts plus applicable administration/local governance/institutions.
4. Rajasthan Art & Culture — all 29 current concepts plus any source-backed gaps (folk deities/saints, fairs, festivals, dance, music, instruments, paintings, architecture, crafts, textiles, ornaments, language/literature).
5. Rajasthan Economy — all 21 current concepts plus budget/economic review, agriculture, livestock, industry, minerals, energy, tourism, infrastructure, employment, cooperatives, development and state schemes.
6. Rajasthan-specific remaining areas/current affairs — census, tribes, society, education, sports, awards, environment, institutions, schemes and dated current affairs; extend existing taxonomy where necessary.
7. Rajasthan acceptance gate: every applicable main topic/subtopic has an examinable-point checklist; important points have source-backed Hindi Q&A; duplicates and disputed facts are resolved or explicitly excluded; independent review status is honest; coverage ledger updated. Only then unlock Indian GK.
8. Indian GK: History → Geography → Polity → Economy → General Science/Technology → Art & Culture → national current affairs.
9. Language/aptitude: Hindi → English → Mathematics → Reasoning → Computer Awareness.

### Topic construction and learner UI
- One main topic is one coherent study unit. Keep all its subtopics grouped under that topic with an internal subtopic index and searchable question list; do not scatter one chapter into separate top-level topic cards.
- Optimize for coverage, not count: each question tests one distinct useful fact. Combine closely related facts only when the question remains unambiguous. Remove exact and semantic duplicates.
- Question and direct answer should be in Hindi for every subject; retain English words only when they are the subject of the English rule/example.
- Every candidate carries canonical concept ID, source URL, precise evidence locator, language and NEEDS_REVIEW status. AI authorship is not verification. Actual PYQs remain a separate provenance-backed pool.
- Use official syllabus/notifications and authoritative Rajasthan Government, department, Gazetteer, Board/NCERT/SCERT and primary archival sources as applicable. Date changing information (budget, office holders, schemes, statistics).
- No fixed question quota. Close the full high-yield examinable-point checklist before advancing to the next main topic.

### Immediate next slice
Resume the existing Rajasthan History Chapter 2 parent file; do not start Indian History or the previously proposed Indus Valley Indian topic. Audit current 368 draft rows and remaining gaps; add only missing, source-backed high-yield questions with exact source locators and parity checks where existing SQL/offline assets are affected. The chapter remains DRAFTING/NEEDS_REVIEW until independent review and applicable exam mapping are complete.

## 2026-11-22 — उपयोगकर्ता का “एक मुख्य टॉपिक, पूरा अध्याय” नियम

एक learner-facing main topic एक पूरा पुस्तक-अध्याय होगा। उसके भीतर सभी संबंधित स्थल/वंश/थीम/subtopics nested रहेंगे; हर स्थल या छोटे subtopic को अलग मुख्य टॉपिक नहीं बनाया जाएगा। एक अध्याय के पूरा होने से पहले अगले पुस्तक-अध्याय पर काम शुरू नहीं होगा।

### एक टॉपिक का पूर्णता-पैक

1. **अध्याय सीमा तय करें:** उपयोगकर्ता की पुस्तक-सूची/वर्तमान आधिकारिक syllabus locator के अनुसार parent chapter, child sites और stable concept IDs सूचीबद्ध करें।
2. **कवरेज मैट्रिक्स:** हर child-site पर लागू बिंदु जाँचें—स्थान/जिला/नदी/मानचित्र; कालक्रम/तिथियाँ; खोज/सर्वेक्षण/उत्खनन; प्रमुख व्यक्ति/संस्थाएँ; विशिष्ट पुरावशेष/स्थापत्य/मृद्भांड/औज़ार; अर्थव्यवस्था/शिल्प/कृषि; धर्म/अनुष्ठान; अभिलेख/लिपि; दफन/मानव/पशु-अवशेष; तुलनात्मक पहचान; और स्रोत-विरोध/अनिश्चितता। जो बिंदु किसी स्थल पर लागू न हो उसे स्पष्ट रूप से N/A करें।
3. **महत्त्वपूर्ण प्रश्न:** प्रत्येक independently testable high-yield तथ्य को एक बार ही पूछें। परिभाषा, नाम, स्थान, क्रम, तिथि, सूची, प्रकार, विशेषता, तुलना और कारण-परिणाम जहाँ परीक्षा-मूल्य हो वहीं शामिल करें। कोई मनमाना प्रश्न-कोटा नहीं; obscure catalogue minutiae या wording बदलकर दोहराव नहीं।
4. **स्रोत-अनुशासन:** हर उत्तर के साथ URL और सटीक मुद्रित पृष्ठ/तालिका/अभिलेख/शीर्षक locator रखें। अनुमान/लेखक की व्याख्या/परंपरा/विवाद को उसी रूप में चिह्नित करें; परस्पर विरोधी दावों को चुपचाप एक न करें।
5. **गुणवत्ता-जाँच:** exact तथा normalized duplicate audit; question-answer correctness audit; सभी तथ्य-सूचकों की पुनःजाँच; cross-site comparison और omitted high-yield point audit।
6. **प्रकाशन-सीमा:** AI draft NEEDS_REVIEW रहेगा। अलग reviewer का source-and-answer audit और review log होने पर ही VERIFIED। वास्तविक PYQ अलग content type और official paper/answer-key evidence के साथ ही।
7. **एकीकृत पैक:** parent topic index, child-subtopic notes, Q&A, source ledger, unresolved-items ledger, coverage checklist और learner topic view एक ही parent hierarchy में। प्रश्न की मूल entry एक ही जगह; अन्य जगह केवल stable ID cross-reference।
8. **आगे बढ़ने का gate:** सभी child-sites की high-yield कवरेज, स्रोत/डुप्लिकेट/समीक्षा की स्थिति और open gaps स्पष्ट होने तक chapter IN_PROGRESS रहेगा। उसके बाद ही अगले book chapter को unlock करें।

**अध्याय 2 पर लागू:** “राजस्थान के प्राचीन सभ्यता स्थल” एक parent topic है; कालीबंगा, आहड़-बनास, गणेश्वर-जोधपुरा, बैराठ/विराटनगर और मत्स्य जनपद इसके child-subtopics हैं। वर्तमान 398 drafts केवल मौजूदा candidate inventory हैं, complete coverage या verified truth का प्रमाण नहीं। पहले इसी parent chapter को पूरा और स्वीकार्य बनाना है।

### 2026-11-22 content increment

- कालीबंगा KAL-181–KAL-240 का Hindi-first pass पूरा; 60/60 rows Markdown, SQL migration 0030 और Flutter offline JSON में sync।
- हिंदी lexical scan: KAL-001–KAL-240 पर शून्य अनपेक्षित Latin-script prose; स्थिर catalogue/site IDs और प्रकाशित पट्ट-संकेत पहचान-चिह्न के रूप में सुरक्षित।
- SQL content hashes पुनर्गणित; language और data-parity regression tests KAL-240 तक बढ़ाए।
- सभी 368 Chapter-2 drafts NEEDS_REVIEW हैं। यह increment न independent fact review है, न live DB apply, न learner publication, न APK release evidence।


## 2026-11-23 — Chapter 2 count correction and active work

Re-read the exact canonical Chapter 2 file, SQL migration 0030 and offline APK JSON. Current count is 376 (KAL 311 + AHB 26 + GJ 18 + BRT 11 + MTS 10), superseding the older 368 snapshot. All three Git artifacts contain the same 376 IDs and Q&A values. Exact normalized question-stem and Q&A-pair duplicates found: 0.

The full 376 question/answer texts pass the Hindi-first lexical rule, including KAL-241–KAL-311. Every item is still NEEDS_REVIEW. The user has stated they checked all items, but the protected review endpoint has not yet written reviewer audit events; do not bulk-change Git or database status without the separate review credential and per-record audit.

Next: complete the Chapter 2 source/syllabus coverage matrix and secure review submission; keep working inside this same parent chapter. Do not start Rajasthan History Chapter 3 or Indian GK until the Chapter 2 acceptance gate is actually closed.


## 2026-11-26 — Chapter 2 Ahar-Banas One-Liner continuation

- Added six Hindi-first Ahar-Banas Q&A drafts AHB-027–AHB-032 from S30 (*Puratattva* 32, 2001–02, printed pp. 7–8) and S31 (*Puratattva* 35, 2004–05, printed pp. 103–104). Scope: copper-working furnace interpretations, pottery kilns, Ahar ceramic sub-phase chronology, ceramic traits, middle/late settlement and pottery transitions.
- These are AI-authored paraphrased study-note drafts, not actual PYQs. PDF page-image verification is pending; preserve source-specific wording and independent review gate.
- Chapter 2 now contains 382 drafts (KAL 311, AHB 32, GJ 18, BRT 11, MTS 10). The six new rows are added to migration 0031 and the offline asset; all remain NEEDS_REVIEW. The corresponding test/coverage/registry/checkpoint updates are part of the same content PR.
- Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED. Do not advance beyond Chapter 2 until every child-site coverage, source-page and independent-review gate passes.

## 2026-11-27 — Ahar-Banas Hindi one-liner continuation

AHB-033–AHB-042 add ten new source-attributed draft Q&A under the existing Ahar-Banas child section. This brings the Chapter 2 draft inventory to 392 (KAL311 + AHB42 + GJ18 + BRT11 + MTS10). Scope adds RBSE textbook facts on Dhoolkot, burials, craft, Gilund chronology, pottery and bricks; AHB-041 records rather than erases the differing S32/S23 excavation attributions; AHB-042 is an attributed research interpretation of post-c.2600 BCE Harappan trade contacts. All candidates stay NEEDS_REVIEW. The static content sweep is not full Chapter 2 completion: page images, official exam mapping, independent audit, live DB and semantic duplication gates remain open. Migration 0032 follows merged content migration 0031; PR #129's stale 0031 cursor-index migration must be renumbered 0033 before merge.


## 2026-11-27 — Ahar-Banas source precision review

AHB-041 was tightened to the RBSE Class X textbook's stated sequence (Akshayakirti Vyas, 1953; subsequently Ratan Chandra Agrawal and H.D. Sankalia); the previous claim that S23 contradicted this sequence was too strong and has been removed. AHB-042 is narrowed to the exact S30 Introduction claim that Ahar Culture grew with increasing Harappan trade contact after 2600 B.C. (printed p.5). Forward migration 0033 applies only to rows still NEEDS_REVIEW with reviewed_at NULL; it must not overwrite independent reviewer events. All 392 main-branch Chapter 2 records remain candidates, not verified. PR #129's cursor-index migration must be renumbered 0035 after rebase because migration 0034 is reserved for AHB-043–048.


## 2026-11-27 — Ahar-Banas content continuation AHB-043–048

AHB-043–048 add six sourced Hindi-first draft Q&A from INFLIBNET/e-PG Pathshala Chapter 27 §4: Ojiyana terracotta cow and painted bull figurines; Balathal resource-supporting satellite sites and planned streets/lanes; ceramic X-ray diffraction evidence interpreted as a regional trading-centre indicator; Tan Ware shapes; and fine/coarse ware uses. This branch takes the Ahar-Banas candidate count to 48 and Chapter 2 to 398 (KAL311 + AHB48 + GJ18 + BRT11 + MTS10). All remain NEEDS_REVIEW. This is a drafting increment, not independent approval, syllabus completion or live publication. Migration 0034 follows content migrations 0031/0032 and source correction migration 0033.


## 2026-11-27 — AHB-043–048 merged; 398-row APK verified

- PR [#133](https://github.com/snchat78-svg/AI-COMP/pull/133) was squash-merged into `main` at `2e8dbcd9f7f2f281724ddac8b10d309f7cb99f2c`. Exact PR-head backend run [45950284769](https://github.com/snchat78-svg/AI-COMP/actions/runs/45950284769) passed `pytest tests -q` and the API container build. Flutter run [45950284840](https://github.com/snchat78-svg/AI-COMP/actions/runs/45950284840) passed dependency resolution, `flutter analyze`, `flutter test`, release-mode APK build, artifact verification and upload.
- Current Chapter 2 offline candidate inventory: **398** = KAL 311 + AHB 48 + GJ 18 + BRT 11 + MTS 10. The APK's packaged JSON was extracted and parsed: all 398 rows are Hindi (`language_code=hi`), have source URL/evidence, and remain `NEEDS_REVIEW`. These are AI-authored study-note candidates, not verified facts or PYQs.
- Actions artifact [15176023964](https://github.com/snchat78-svg/AI-COMP/actions/runs/45950284840) was downloaded and inspected. APK SHA-256: `b062946349882632a2235046511dadc5579c6391a41b05416986c05766e7bc91`; artifact ZIP SHA-256: `9d3d50ba7a460683b6abdefb6d852e0e2bb9eaa012b86c60998f059317cebe71`. This is a CI release-mode test APK signed with Flutter's debug key; the real-Firebase distributable gate was skipped, so it is not a production/store-signed release.
- The existing Flutter topic detail view already shows bundled `NEEDS_REVIEW` drafts in the separate `एक-पंक्ति प्रश्नोत्तर` tab and keeps them out of the VERIFIED/PYQ lanes. Install this build to get the 398-row bundle. Verified records still require the protected review process and live database; the app's Firebase/API production configuration and authenticated device E2E are not proven by this artifact.
- Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED. The active software continuation is clean PR [#138](https://github.com/snchat78-svg/AI-COMP/pull/138), branch `phase-6-56-content-delta-cache-v2`, based on current main `71e72d4433259f31dd94467a052401159bd4d139`; latest PR head is `cc852183b8127d402cae608f7b67b5732aa4a17d`. It ports the authenticated manifest/delta API and VERIFIED-only Flutter cache, uses migration `0035_phase_6_56_question_bank_delta_cursor_index.sql`, serializes revision writes with a transaction advisory lock acquired before row locks, and preserves ordering by importance DESC, lower(question_text), then ID. The reviewer route now acquires the same advisory lock before SELECT FOR UPDATE. Exact-head CI runs [backend 46245483602](https://github.com/snchat78-svg/AI-COMP/actions/runs/46245483602) and [Flutter 46245483640](https://github.com/snchat78-svg/AI-COMP/actions/runs/46245483640) are pending. Prior SHA `0968965a5d716fa5e78e2560f4df2d58798117b2` had backend tests + container pass; Flutter analyze passed and 41/42 widget/client tests passed before correcting one ordering-test expectation. Do not merge or mark the feature accepted until latest exact-head backend + Flutter/APK CI and review are clear. Migration 0035 is not live-applied; no database or production data was changed. Do not start Phase 6.57 or expose review-pending rows through the verified cache.


## 2026-11-27 — Parallel Rajasthan offline study lane

- User priority: do not spend the entire build cycle on one Rajasthan history topic; build a useful first pass across all five Rajasthan-specific subjects concurrently while preserving canonical topic hierarchy.
- Current offline package: 5 subjects, 28 main topic groups, 137 catalogue concepts, 486 question/answer drafts (History 398; Geography 36; Polity 27; Art & Culture 9; Economy 16).
- Flutter offline library opens from the preparation dashboard without API connectivity; empty concepts remain visible, not hidden or filled with fabricated questions.
- All 486 remain NEEDS_REVIEW; all carry source URLs and evidence locators; exact normalized stem audit reports zero duplicates. This does not satisfy full coverage, independent review, official exam syllabus mapping or live DB publication.
- See [RAJASTHAN_PARALLEL_COVERAGE_STATUS_2026-11-27.md](study-notes/RAJASTHAN_PARALLEL_COVERAGE_STATUS_2026-11-27.md). Continue parallel source batches and quality gates within the five Rajasthan subjects.


## 2026-11-27 — PR #135 and verified Rajasthan offline APK

PR [#135](https://github.com/snchat78-svg/AI-COMP/pull/135) merged at `706fd541d100a0fd8a1b2ccae2886409c14fa449`. Exact tested head `38c60a36dc362c0ec475e4cf7277b680c894a14c`: backend workflow [45958520679](https://github.com/snchat78-svg/AI-COMP/actions/runs/45958520679) and Flutter/APK workflow [45958520684](https://github.com/snchat78-svg/AI-COMP/actions/runs/45958520684) succeeded. Artifact [15179534142](https://github.com/snchat78-svg/AI-COMP/actions/runs/45958520684/artifacts/15179534142); extracted APK SHA-256 `4b0272d1e6603f7c67654b5bf846e3a8fbc3bdc789fca391573b8f3aa2bb389c`.

The packaged offline data contains 5 Rajasthan subjects, 28 main topic groups, 137 concept nodes and 486 source-backed Hindi candidates: History 398; Geography 36; Polity & Administration 27; Art & Culture 9; Economy 16. Exact normalized duplicate question-stem count is 0. All 486 remain NEEDS_REVIEW, not verified facts or PYQs. Only 32/137 concepts currently have question candidates; 105 are visible as content gaps. Continue parallel source-backed batches across those uncovered concepts; do not mark full coverage or phase completion until reviewed.




## 2026-11-29 — PR #137 merged; parallel Rajasthan candidate bundle reaches 499

PR [#137](https://github.com/snchat78-svg/AI-COMP/pull/137) merged into `main` at `71e72d4433259f31dd94467a052401159bd4d139`. Its exact PR head `6d72e8695c50a04ab2af15f25435e3646b601954` passed backend workflow [46240717569](https://github.com/snchat78-svg/AI-COMP/actions/runs/46240717569) and Flutter/APK workflow [46240717566](https://github.com/snchat78-svg/AI-COMP/actions/runs/46240717566). The Flutter workflow uploaded test APK artifact [15302007924](https://github.com/snchat78-svg/AI-COMP/actions/runs/46240717566/artifacts/15302007924), which was downloaded and inspected; it is debug-signed for CI testing, not production/store signed.

The offline bundle now has 499 unique Hindi Q&A candidates: History 398; Geography 40; Polity & Administration 29; Art & Culture 12; Economy 20. The 137-concept catalogue has candidate rows in 35 concepts and no candidates in 102. All 499 remain NEEDS_REVIEW, not VERIFIED and not PYQ. Live database import, independent review, official exam-syllabus mapping and full coverage remain outstanding.

## 2026-11-29 — Phase 6.56 verified-content delta/cache continuation

Continue Phase 6.56 on clean branch `phase-6-56-content-delta-cache-v2`, based on current main after PR #137. This bounded slice ports the existing authenticated content-manifest/delta API and Flutter local cache. The cache persists only independently VERIFIED one-liners; review-pending/rejected/draft transitions act as tombstones, and the bundled Rajasthan Chapter-2 review-pending asset remains separate.

The timestamp cursor in stale PR #129 could miss a transaction that committed after the saved timestamp but began earlier. The v2 branch switches to a database-assigned monotonic revision with a transaction-scoped advisory lock acquired by a BEFORE STATEMENT trigger, then a row trigger assigns each change revision. Pagination is by `(content_delta_revision, one_liner_id)`. Cached content preserves the existing API order: importance-score descending, then lowercase question text, then one-liner ID. The reviewer endpoint takes the same transaction advisory lock before its `SELECT ... FOR UPDATE` row lock to avoid a review/upsert lock-order deadlock. The non-destructive migration is `0035_phase_6_56_question_bank_delta_cursor_index.sql`; it has not been applied to the live DB.

Backend cursor/tombstone tests, migration guard, PostgreSQL trigger fixture and Flutter cache-ordering tests are added. Exact-head CI is pending. Phase 6.56 remains IN_PROGRESS; Phase 6.57 remains PLANNED; Phase 6.58 and Phase 2.2 remain BLOCKED. PR [#138](https://github.com/snchat78-svg/AI-COMP/pull/138) is open on clean branch `phase-6-56-content-delta-cache-v2`; latest head `cc852183b8127d402cae608f7b67b5732aa4a17d` has backend run [46245483602](https://github.com/snchat78-svg/AI-COMP/actions/runs/46245483602) and Flutter run [46245483640](https://github.com/snchat78-svg/AI-COMP/actions/runs/46245483640) in progress. Prior Flutter run exposed one incorrect test expectation (not a product ordering mismatch), which was corrected. Next: complete exact-head CI and inspect the test APK artifact if uploaded. Do not start Phase 6.57.


## 2026-11-29 — 520-row parallel Rajasthan content and offline library fix

The current feature branch `content/rajasthan-parallel-coverage-ui-fix` continues the Rajasthan-first parallel content lane. It adds 21 candidates while preserving the book/topic hierarchy and the separate Chapter-2 asset:

- History: 398 Chapter-2 candidates + 4 separate Guhil/Chauhan dynasty candidates = 402.
- Geography: 45 (five new Sambhar Lake items).
- Polity & Administration: 32 (three new Panchayati Raj items).
- Art & Culture: 17 (five new Gangaur items).
- Economy: 24 (four new cement-industry items).
- Total: **520 unique Q&A candidates** across 137 concepts. The ledger currently has candidate rows in **39** concepts; **98** remain without candidates.

The batch uses official/primary source pages: Rajasthan Foundation (major dynasties and cement industry), Wetlands of India Portal (Sambhar Lake), IGPRGVS Government of Rajasthan (Panchayati Raj) and Rajasthan Tourism (Gangaur). Each candidate records the exact source section and remains `NEEDS_REVIEW`; no candidate is self-approved.

The Flutter offline loader's former `questions.length == 486` check was a release-blocking bug after the content bundle grew. It is replaced by schema/count-bound, HTTPS, concept-reference, ID uniqueness and normalized-stem checks. Five subject cards now have individual icons/accent colours; the dashboard button no longer hardcodes the old “486 Q&A” string. Backend/Flutter tests and a new release test APK are required before merging. Phase 6.56 remains IN_PROGRESS; no move to Phase 6.57 is implied by adding content or a green CI.


## 2026-11-30 — Rajasthan State Election Commission Q→A batch

Added 14 concise Hindi Q→A candidates RSEC-001–RSEC-014 under the existing `catalog.rajasthan_polity_and_administration_constitutional_and_statutory_bodies_state_election_commission` concept and the hierarchy Rajasthan Polity & Administration → Constitutional and Statutory Bodies → State Election Commission. The primary source is the Government of India 2024 Constitution edition: Article 243K (printed p.115), 243O (p.117), 243ZA (p.122), 243ZG (p.125) and 324 (p.172). Exact normalized duplicate stems against the prior 520-item bundle: 0; the only token-overlap hit is RPO-017 (State Finance Commission), which asks a different fact and uses a different concept.

The working offline branch total is now 534 candidates (History 402; Geography 45; Polity 46; Art & Culture 17; Economy 24), across 40/137 candidate-bearing concepts; 97 concepts remain empty. All remain NEEDS_REVIEW. The Rajasthan SEC “About Us” page timed out on direct retrieval, so no current Commissioner, local-rule tenure, establishment date or changing election statistics were added. No exam-specific syllabus mapping, independent review, live DB import, VERIFIED content or PYQ is claimed. Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 and Phase 2.2 BLOCKED.


## 2026-11-30 — Parallel Rajasthan content increment (direct main)

A single bounded cross-subject batch extends three existing canonical subtopics without changing taxonomy:

| Subject → main topic → subtopic | New IDs | Count | Source |
|---|---|---:|---|
| राजस्थान भूगोल → झीलें, बाँध एवं नहरें → जयसमंद झील | RGEO-046–RGEO-054 | 9 | Rajasthan Tourism, “Jaisamand Lake” |
| राजस्थान कला एवं संस्कृति → लोक नृत्य एवं संगीत → लोक वाद्ययंत्र | RAC-FI-001–RAC-FI-014 | 14 | Rajasthan Tourism, *Rhythm of the Desert*, PDF pp.3–5 |
| राजस्थान अर्थव्यवस्था → कृषि एवं पशुपालन → डेयरी सहकारी समितियाँ | RECO-021–RECO-026 | 6 | Rajasthan Government Gopalan–Dairy Department, “तीन स्तरीय संरचना” |

**Integrity result before commit:** 29 new IDs; all use existing catalogue concept IDs, Hindi Q→A, HTTPS source and a page/section locator; all `NEEDS_REVIEW`. The normalized question-stem comparison against the 534 pre-existing candidates produced 0 exact repeats. Candidate bundle is 563 total (398 Chapter-2 History + 4 dynasty candidates + 161 parallel candidates). The parallel subject split is Geography 54, Polity 46, Art & Culture 31, Economy 30.

This is a draft-content increase, not syllabus coverage completion. Official exam-profile mapping, independent item review, source page re-check, controlled live database state and mobile authenticated E2E are still open. Keep Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 and Phase 2.2 BLOCKED. Do not count these Git assets as live database records, VERIFIED questions or PYQs.


## 2026-11-30 — Parallel Rajasthan gap batch 2

- [Five-topic source-backed batch notes](RAJASTHAN_PARALLEL_GAP_BATCH_2026-11-30-2.md): 36 Hindi Q&A candidates across five existing concepts.
- इतिहास → प्रमुख राजवंश → राठौड़ वंश: HIS-RAT-001–006 (6).
- भूगोल → झीलें, बाँध एवं नहरें → पिछोला एवं फतेह सागर: RGEO-055–062 (8).
- राजव्यवस्था → स्थानीय स्वशासन → ग्राम पंचायत: RPO-GP-001–008 (8).
- कला-संस्कृति → मेले एवं त्योहार → बेणेश्वर मेला: RAC-BF-001–006 (6).
- अर्थव्यवस्था → कृषि एवं पशुपालन → प्रमुख सिंचाई परियोजनाएँ: RECO-027–034 (8).
- All 36 remain NEEDS_REVIEW. Exact normalized question stems were checked against the 563-candidate prior bundle; no exact repeats. No DB import, syllabus mapping or reviewer approval.

**Integrity:** 36 candidates; 5 existing concepts; no new taxonomy. The normalized question-stem check found zero exact duplicates against the 563-item baseline. All candidates remain NEEDS_REVIEW. The Panchayat training booklet is dated Dec 2020 and requires current-law amendment review; irrigation project counts are 2025–26 snapshot data. Do not advance Phase 6.57 until Phase 6.56 exit gates are satisfied.


## 2026-11-30 — Chapter 2 Bairat continuation: BRT-012

The existing Bairat/Viratnagar child-site receives one additional high-yield candidate: the coin hoard from the monastery at Bijak-ki-Pahari. D. R. Sahni's *Archaeological Remains and Excavations at Bairat*, “Silver Coins”, printed p.21, records 36 silver coins (8 punch-marked and 28 Greek/Indo-Greek). The original excavation report is available here as a digitized scan hosted outside an official government domain; the ASI Jaipur Circle inventory separately cites Sahni's Bairat excavation report/reprint. Treat the historical claim as source-attributed and still awaiting independent review.

- Chapter 2 candidate count: 398 → 399; Bairat: 11 → 12.
- Offline bundle: 599 → 600 (399 Chapter-2 + 10 History parallel + 191 parallel-subject drafts).
- The new normalized question stem had no exact collision against the previous 599 items.
- BRT-012 and all other bundled candidates remain NEEDS_REVIEW. This is not a PYQ, not live DB content, not official exam-syllabus mapping and not independent approval.
- Phase 6.56 remains IN_PROGRESS. Do not start Chapter 3, Phase 6.57 or Indian GK; continue Chapter 2's remaining source/scope/review gates.


## 2026-12-01 — Rajasthan parallel gap batch 3

- PR: https://github.com/snchat78-svg/AI-COMP/pull/140; branch: `daily/2026-12-01-rajasthan-gap-batch-3`; base main: `18dbd051ff63e913b38e656a923e56d7b3ecad92`.
- Added 61 source-attributed Hindi candidates across five existing concept IDs: Kachwaha 5, Indira Gandhi Canal 12, Governor 24, Ramdevra Fair 9, Textile Industry 11. See [batch source note](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-01-3.md).
- Offline inventory: 661 unique candidates (Chapter 2 399; History-parallel 15; parallel subjects 247). Subject totals: History 414, Geography 74, Polity 78, Art & Culture 46, Economy 49. 54/137 Rajasthan concepts have candidates; 83 remain empty. CSV reference sum 662 includes one existing related-concept reference.
- Exact normalized duplicate stems against the full previous bundle: 0. All new items remain NEEDS_REVIEW. No live DB import/query, production migration, syllabus mapping, reviewer approval, VERIFIED/PYQ promotion or production APK release.
- Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED. Next task: choose the next five source-ready empty concept IDs across the same Rajasthan subjects and add one bounded source-backed batch without changing hierarchy. Do not start Chapter 3 or mark a phase complete.


## 2026-12-01 — Parallel Rajasthan gap batch 4

Added 39 source-attributed Hindi candidates across five existing topic concepts: Bhati dynasty (HIS-BHA-001–007), South-Eastern Plateau (RGEO-075–082), Chief Minister/Council (RPO-CM-001–006), Teej (RAC-TEE-001–008), and Handicraft Industry (RECO-HAND-001–010). See [batch source note](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-01-4.md).

The offline bundle is expected to contain 700 unique candidates: Chapter 2=399, History-parallel=22, other parallel subjects=279. All new records remain NEEDS_REVIEW. Exact normalized question stems have 0 collisions. The batch avoids already-covered Governor/Article 163/164(1)/167 facts, explicitly leaves the Hadoti district-list discrepancy unresolved, and dates Handicraft Policy-2022 values as historical; its stated term ended 31 March 2026.

**No phase transition:** 6.56 IN_PROGRESS, 6.57 PLANNED, 6.58 BLOCKED, Phase 2.2 BLOCKED. Live DB, official exam-syllabus mapping, independent review, migrations and authentic mobile E2E remain open.


## 2026-12-02 — Rajasthan parallel gap batch 5

- Base main: `f66e7a5441b0696eb976ca5eb209e0ba5f140f16`; clean branch: `daily/2026-12-02-rajasthan-gap-batch-5`.
- Added 77 source-attributed Hindi candidates across five existing concepts: Hada dynasty 9, Sabarmati River 9, Panchayat Samiti 30, Desert Festival 10 and Road/Rail Infrastructure 19. See [batch source note](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-02-5.md).
- Expected offline bundle: 777 unique candidates (History asset 399; History-parallel 31; parallel subjects 347). Subject totals: History 430, Geography 91, Polity 114, Art & Culture 64, Economy 78. 64/137 concepts have candidates; 73 remain empty; CSV reference sum 778 due one related-concept link.
- All 77 remain NEEDS_REVIEW. Exact normalized stems were checked against all 700 prior candidates: 0 collisions. Hada conquest/Kota separation years are excluded due official-source disagreement; Sabarmati rainfall is an atlas estimate; Panchayat Samiti statutory content awaits current amendment/rules review; Desert Festival 2027 dates are as-of 2026-12-02; Economic Review road data are as of March 2025 and its conflicting five-year investment amounts are excluded.
- [PR #142](https://github.com/snchat78-svg/AI-COMP/pull/142) is open; initial content commit `6c61af0d42f9d99754065984f79da2757ba6af94`. A continuity-doc follow-up commit is being added; exact final branch-head CI/APK verification is still required.
- No live DB query/import, production migration, official exam-syllabus mapping, reviewer approval, VERIFIED/PYQ promotion or phase transition. Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED.

## 2026-12-02 — Batch 5 source/semantic audit follow-up

- HIS-HAD-005 was rewritten to remove a semantic overlap with HIS-HAD-001 and now asks the S1-supported “several centuries” duration fact. All 30 Panchayat Samiti records use the complete official India Code Act URL with section and Second Schedule locators.
- Manual highest-overlap semantic review decisions are recorded in the batch source note; exact normalized stem collisions remain 0. The automated test now locks the revised Hada fact and exact Act URL. All 77 drafts remain NEEDS_REVIEW.
- Inventory remains 777 unique candidates; subject totals 430/91/114/64/78; 64/137 concepts candidate-bearing, 73 without candidates; CSV references 778 due one related-concept link.
- Source reachability this run: S1/S5/S6 retrieved; S2/S3/S4/S7/S8/S9 not independently fetched. Latest Act amendments/rules, exam-specific syllabus mapping, live DB semantic match and reviewer approval remain open.
- PR #142 remains open on its existing clean branch. The earlier head's CI/APK results must not be reused for this follow-up; run exact-new-head backend, Flutter and APK checks before accepting the increment.
- **No phase transition:** 6.56 IN_PROGRESS, 6.57 PLANNED, 6.58 BLOCKED, Phase 2.2 BLOCKED. Next bounded task: source-check and fill five different existing empty Rajasthan concepts without changing the hierarchy.


## 2026-12-02 — Rajasthan gap batch 6 (Phase 6.56)

Added 43 source-attributed Hindi Q→A drafts to five existing empty concepts: Haldighati, Major Dams, Zila Parishad, Ghoomar and Cooperatives. Details in [batch 6 source audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-02-6.md). Expected offline inventory 820; all additions NEEDS_REVIEW; no phase transition.


## 2026-12-02 — Batch 5 official-source follow-up and railway locator correction

- Current verified main base for this audit: cdfcc9cc8f9f2a96673a964ba508e378b90a2b46. The 820-candidate Batch 6 is already on main; no count-fix or Zila Parishad semantic work is replayed.
- Corrected RECO-RR-018/019 to printed p.162 and preserved RECO-RR-011–013 on p.161; regression coverage checks exact locators/status. No new candidate or concept ID.
- Tourism excerpts retain Bundi/Kota date conflicts without promoting a disputed year; the 2027 Desert Festival card is an as-of 2026-12-02 18–20 February snapshot. Economic Review screenshot rendering failed for its 26.3 MB PDF; visual QA remains open.
- Inventory 820, 69/137 candidate-bearing concepts, 68 without candidate references. All drafts NEEDS_REVIEW; live DB NOT_QUERIED.
- Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED. After exact-head CI/APK checks, the next content unit is the next five distinct empty concept IDs only.


## 2026-12-02 — Rajasthan gap batch 7

- Base main: d305f775d9bf7d6bbd97be78c7ae8dd365c2a522. Added 25 Hindi drafts across five previously empty concepts under existing “मध्यकालीन राजस्थान”: Mewar, Marwar, Amber-Jaipur, Bikaner and Jaisalmer.
- No repeated Bhati/Rathore/Kachhwaha candidate facts; exact normalized duplicate regression covers all 845 drafts. Jaipur capital-year candidate remains flagged for independent corroboration.
- Inventory 845; History parallel 64; candidate-bearing concepts 74/137; 63 without candidate references. All NEEDS_REVIEW. Phase 6.56 IN_PROGRESS; later gates unchanged.


## 2026-12-02 — Batch 7 source-to-locator audit (no new candidate batch)

Before selecting another concept, audited the previous batch's provenance. Corrected mismatched source_url fields for HIS-AMJ-005 (Rajasthan Tourism Heritage Walk PDF, printed p.2) and HIS-BIK-005 (ULB Bikaner official History/City Profile, paragraph 2). Added regression tests. ULB page text confirms 30 March 1949 integration; Jaipur PDF retrieval failed and its claim remains NEEDS_REVIEW. Udaipur and Jodhpur official tourism page locators were also checked. This is a quality repair, not new coverage or phase completion. Next content selection must come from the current CSV after checking the Chapter 2 completion gates.


## 2026-12-03 — Rajasthan parallel gap batch 8 (Phase 6.56)

- Base main: `35de8bd3f1e4c5c1d958e5c4317c0b21f54e235f`; clean branch: `daily/2026-12-03-rajasthan-gap-batch-8`.
- Added 29 Hindi Q→A drafts to five existing zero-candidate concepts: Khanwa (HIS-KHA-001–005, 5), Soils (RGEO-SOIL-001–006, 6), State Information Commission (RPO-SIC-001–008, 8), Bhavai (RAC-BHAV-001–005, 5), and Desert Tourism (RECO-DT-001–005, 5). No taxonomy changes.
- Sources: RBSE Class X history text; Rajasthan Agriculture Department-hosted strategy document §4.3; India Code RTI Act §15; Rajasthan Foundation + Jawahar Kala Kendra; RTDC Desert Circuit. Exact HTTPS locators/date and review caveats are in the source note and topic notes.
- Soil claims are qualitative only; no old-document statistics used as current data. Bhavai pot-count disagreement was explicitly excluded. RTI §16 tenure was excluded pending current-rule review. RTDC duration/route are date-stamped snapshots, not tariffs/availability.
- Offline bundle: 845 → **874 unique candidates** (Chapter 2 399; History-parallel 69; parallel subjects 406). Subject totals History 468, Geography 109, Polity 130, Art & Culture 75, Economy 92. Candidate-bearing concepts 74 → **79/137**; zero concepts 63 → **58**; CSV references 875 including one existing related-concept cross-reference.
- Exact NFKC/case-folded normalized question-stem collisions: **0** against previous bundle and within batch. Python/Flutter integrity tests update IDs, source/status, CSV parity, bundle counts and full duplicate guard.
- All 29 remain NEEDS_REVIEW; official syllabus mapping, independent review, live DB and full topic coverage remain open. Chapter 2 is still 399 drafts and not complete. No production data or app behavior changed.
- **No phase transition:** 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED; Phase 2.2 BLOCKED. Exact branch-head CI/APK checks pending.


## 2026-12-03 — Rajasthan History gap batch 9: बूंदी एवं कोटा

- Continued Phase 6.56 on the existing Batch 8 PR branch; added 11 Hindi source-attributed Q→A drafts HIS-BK-001–011 under `catalog.rajasthan_history_medieval_rajasthan_bundi_and_kota`, using District & Sessions Court Bundi/Kota, Rajasthan Legislative Assembly and Rajasthan Tourism pages.
- Contradictory Kota separation years (1579 / 1624 / 1631) and disputed Bundi/Kota founding dates were excluded. No unsupported historical date was chosen.
- Offline bundle: **885 unique** (Chapter-2 History 399 + History-parallel 80 + other Rajasthan subject records 406). Subject totals: History 479, Geography 109, Polity 130, Art & Culture 75, Economy 92. Candidate-bearing concepts: 80/137; zero-candidate concepts: 57; CSV references 886 due one existing related-concept cross-reference.
- Python + Flutter integrity tests now cover aggregate counts, all 11 stable IDs, HTTPS/source locators, one question mark, ≤240-character Q/A, NEEDS_REVIEW status and global normalized duplicate detection.
- All additions remain NEEDS_REVIEW; live DB remains NOT_QUERIED; official exam-syllabus mapping and independent reviewer approval remain open. No production DB writes/import, migration execution, VERIFIED/PYQ promotion or phase transition.
- Phase state unchanged: 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED; Phase 2.2 BLOCKED. Exact-head backend/Flutter CI and release-mode test APK artifact are pending on this commit.


## 2026-12-04 — Student dashboard library overview (Phase 6.56 continuation)

The dashboard now derives its offline study-library overview from the same validated Rajasthan asset loader used by the Study Library screen. Its summary presents the current bundle as 5 subjects, 28 main topic groups, 137 subtopics and 891 review-pending Q&A candidates. The review-pending caveat explicitly says these are study drafts, not VERIFIED questions or previous-year papers. The existing Subject → Topic → Subtopic hierarchy, Firebase login/email-verification, online progress and adaptive test flows remain unchanged. A widget test covers the four values and the separation language. Work is on clean branch `ui/phase-6-56-student-dashboard-library-overview` from main `736b0f7ff9c08223e7862fe1c37399d1d3786705`; [PR #149](https://github.com/snchat78-svg/AI-COMP/pull/149); exact branch-head CI remains required. Phase 6.56 stays IN_PROGRESS; do not start 6.57 until all live syllabus/source/review/migration/mobile E2E gates pass.

## 2026-12-04 — Chapter 2 official syllabus scope audit

- Source-backed audit: [CHAPTER_2_OFFICIAL_SYLLABUS_SCOPE_AUDIT_2026-12-04.md](reviews/CHAPTER_2_OFFICIAL_SYLLABUS_SCOPE_AUDIT_2026-12-04.md). Official RPSC Senior Teacher Paper I broadly names Rajasthan ancient-civilization sites and their importance; archived RAS Prelims 2021 explicitly covers Rajasthan prehistoric sites from Paleolithic to Chalcolithic/Bronze Age and ancient Rajasthan history/culture.
- No individual child concept is approved by broad syllabus wording alone. Keep all five Chapter 2 CSV rows NOT_YET_MAPPED_TO_EXAM_SPECIFIC_OFFICIAL_SYLLABUS and PENDING_INDEPENDENT_REVIEW; all 399 drafts remain NEEDS_REVIEW.
- No sixth site or new Q&A is justified until the exact user-provided textbook pages 145–149 are visually checked. Next single task: inspect those pages, then reconcile the chapter's complete child-site list and only then decide whether a source-located content gap exists.


## 2026-12-04 — Unified student workflow correction (Phase 6.56)

This is the latest learner-facing design and supersedes the immediately preceding dashboard-overview note that counted 891 pending Q&A on the student home screen.

- Remove pending-draft aggregate count from dashboard and offline Study Library. Keep the underlying 891 bundled rows `NEEDS_REVIEW`; do not bulk-promote or relabel them VERIFIED. Learner content calls this material `अध्ययन नोट्स`, with actual verified one-liners and previous exam papers kept distinct.
- Replace the separate Study Library `Choose online subject` dropdown/button with one catalogue grid. Show the five currently bundled Rajasthan subjects as offline; append distinct API-catalogue subjects to the same list with an honest internet-required marker. Do not claim those catalogue-only subjects have bundled offline content.
- Move explicit subject selection to the Quiz section. The user must select a subject before starting; no default first-subject selection. Reuse the current subject-scoped generation/session/TestEngine path, persisting a fresh random shuffle seed for each new quiz. Only accepted/answer-verified eligible items are admitted to a test; NEEDS_REVIEW offline notes are not eligible.
- Add a separate Previous Exam Papers entry using the existing question-bank topic and historical-paper API. The historical tab opens first; only official paper records paired with a verified matching answer key can be shown. An empty queue remains an honest empty state. New papers should surface through the existing official-source scheduled discovery/processing/answer-key pipeline without learner upload only when those jobs succeed; this is **not currently live-proven** because Phase 2.2/6.58 source reachability and real paper/key data gates remain blocked.
- Regression tests are added for: no pending counts in student-facing screens; unified offline/online subject list and duplicate suppression; online-only marker; Previous Exam entry opens the historical tab; and random quiz shuffle seed changes per test.
- All learner-facing changes remain on clean branch `ui/phase-6-56-unified-study-quiz-previous-papers-2026-12-04` from the exact main head 70e463f2ed7c5e95cf67166a230bb3df11c896c4. PR creation, exact-head CI/APK validation and review are still pending at this documentation point.

**No phase transition:** Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 BLOCKED; Phase 2.2 BLOCKED. No production DB write, live status promotion or verified-question/PYQ claim. Next gates: pass exact branch-head CI/review, then inspect the user's actual textbook pages 145–149 and continue the existing protected official-syllabus/reviewer workflow.


**Refinement:** Previous Exam has its own subject-browse screen, so learners do not have to select a Quiz subject before viewing papers. The Quiz seed helper uses a fresh random value bounded to the signed 32-bit integer column. Review found and fixed the original out-of-range seed risk before merge.

## 2026-12-05 — Student dashboard learning path order (Phase 6.56)

Implementation PR [#153](https://github.com/snchat78-svg/AI-COMP/pull/153) keeps the existing Study Library, Quiz and Previous Exam implementations but makes those learner actions the first dashboard section, before API connection and progress/diagnostic cards. The displayed order is Study Library → Quiz → Previous Exam Papers → connection settings. A clear “Choose your next step” heading explains that study notes work offline while quizzes and previous-paper browsing need the connected service. A widget regression protects the order. This reuses the current subject-scoped Quiz/TestEngine, Previous Exam browser, and offline library; it creates no duplicate flows or content store. Phase 6.56 remains IN_PROGRESS; 6.57 remains PLANNED; 6.58 and Phase 2.2 remain BLOCKED. No candidate, DB, secret, migration or verification-state change is part of this slice.


## 2026-12-06 — Exact-main continuation and content-ledger integrity

- PR [#153](https://github.com/snchat78-svg/AI-COMP/pull/153) is merged at live main HEAD `295190b0ebf9eb56a77ee0936695fb1461876848`. Its student dashboard order change is validated by exact-HEAD backend run [47521139010](https://github.com/snchat78-svg/AI-COMP/actions/runs/47521139010) and Flutter run [47521139084](https://github.com/snchat78-svg/AI-COMP/actions/runs/47521139084); backend tests/container, Flutter analysis/mobile tests and release-mode test APK verification/upload passed.
- Inspected artifact [15933656730](https://github.com/snchat78-svg/AI-COMP/actions/runs/47521139084/artifacts/15933656730): ZIP SHA-256 `e36eac5a9ef84ef88b74161cfefbf20c3c7b224561db4d9c9a6a203fc7429697`; extracted APK SHA-256 `15663bdc8192e26488b960367ae15cf187649e85b3fb5c427824cac0f2c95316`. Firebase distributable signing/config gate is skipped; do not call this store-signed.
- Reconciled canonical progress docs against the existing assets and CSV: 891 unique offline candidate drafts; History 485, Geography 109, Polity 130, Art & Culture 75, Economy 92; 81/137 candidate-bearing Rajasthan concepts, 56 without candidates, and 892 CSV references due one related-concept link. Chapter 2 remains KAL311/AHB48/GJ18/BRT12 child-site drafts plus MTS10 as a separate concept in the same JSON asset.
- Added a regression that checks aggregate asset counts, five subject totals, CSV candidate-reference arithmetic and the current README/master/coverage summary. No Q&A, candidate ID, source fact, CSV row or JSON asset was changed by this synchronization repair.
- Open PRs #129, #145 and #146 remain stale/non-mergeable; PR #129's verified-only delta-cache implementation is superseded by merged PR #138. Do not replay these branches.
- No production migration, live DB query/import, secret change, status promotion, PYQ creation or source-security change. Chapter 2 pages 145–149 remain uninspected; Phase 6.56 IN_PROGRESS, 6.57 PLANNED, 6.58 BLOCKED and Phase 2.2 BLOCKED.


## 2026-12-06 — Parallel Rajasthan Art & Culture gap batch 11 (Phase 6.56)

- Added 22 source-attributed Hindi Q→A candidates to three existing empty concepts under the same parent topic “चित्रकला एवं हस्तशिल्प”: Phad Painting 6 (RAC-PHAD-001–006), Blue Pottery 8 (RAC-BLU-001–008), and Thewa Art 8 (RAC-THE-001–008).
- Sources: Rajasthan Tourism “Shopping in Rajasthan” → “PHADS AND PICHWAIS” and “BLUE POTTERY”; Rajasthan Tourism “Pratapgarh” → “THEWA ART”. Precise HTML section/paragraph locators and source cautions are recorded in the [batch 11 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-06-11.md).
- Exact normalized question-stem comparison against the pre-existing 891-item bundle and within the new batch found 0 collisions. The semantic shortlist distinguishes craft-specific questions from the prior broad handicraft-policy mentions.
- Proposed offline inventory: 913 unique candidates; Art & Culture 97; total Rajasthan candidate-bearing concepts 84/137; 53 remain empty; CSV references 914 due one pre-existing cross-reference. Every candidate remains NEEDS_REVIEW; live DB NOT_QUERIED; no PYQ or VERIFIED claims.
- Phase 6.56 stays IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED. Next: exact-head backend + Flutter/APK CI, then continue the next official-source-supported empty Rajasthan subtopics without moving the phase.


## 2026-12-07 — Phase 6.56 Art & Culture parallel gap batch 12

- [PR #156](https://github.com/snchat78-svg/AI-COMP/pull/156), clean branch `content/phase-6-56-art-crafts-gap-batch-12-2026-12-07`, starts at exact main `0a43a85b82dba8d5308242e2b5f9279347ad6060`. Initial content commit: `8f8629c090b8c37cbf3df08e97203d674f6191e6`.
- Adds 28 concise Hindi Q→A drafts under two existing concept IDs within Rajasthan Art & Culture → चित्रकला एवं हस्तशिल्प: Kishangarh miniature style RAC-KIS-001–008; Bandhani RAC-BAN-001–008; Lahariya RAC-LAH-001–012. No hierarchy or taxonomy changes.
- Updated offline asset, two CSV concept rows, canonical topic note, source/duplicate audit, README/master snapshots and the Python exact-count/source/status regression. Full offline-set preflight: 941 unique candidate IDs and zero exact normalized question-stem collisions.
- Official Rajasthan handicrafts pages are linked with their page titles and body-paragraph locators. Indexed official page content was available, but live direct-page confirmation and independent reviewer acceptance remain open. The conflicting Bandhani etymology was deliberately excluded; the 5,000-year tie-dye claim was also excluded. Mewar School remains an unfilled concept pending better source evidence.
- Proposed branch counts: 941 unique Hindi Q&A drafts; subject totals 485/109/130/125/92; 86/137 candidate-bearing concepts; 51 empty; 942 CSV concept references. All remain NEEDS_REVIEW; not live DB counts and not PYQs.
- No production migration/import, secrets, TLS, source-reuse policy, auth, dashboard or app flow changes. Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 and 2.2 BLOCKED. The three source URL/locator mismatches were corrected and latest head `8490e7ac63d3deb63ca8ef9e6c4323996d00ac5c` passed exact-head backend, Flutter tests and release-mode test-APK verification/upload (see evidence below).

**Next continuation after Batch 13:** select the next five still-empty concepts from the current main CSV only after verifying Batch 13 rows, then continue parallel source-backed content within Phase 6.56. Keep every new candidate NEEDS_REVIEW and do not move to Phase 6.57 before Phase 6.56 acceptance.


**Batch 12 CI correction:** The first PR head's backend pytest + container build passed. Flutter analysis passed but the existing mobile offline-asset integrity test asserted the previous 428 parallel / 913 total / Art & Culture 97 snapshot. It has been updated for 456 / 941 / 125 and explicitly checks the 28 RAC-KIS/BAN/LAH IDs. Re-run both workflows against the corrected PR head; the failed attempt produced no APK.


**Batch 12 exact-head verification:** Corrected implementation/test commit `f068d7f60ac6b33d8e835dbf76aa6eed8269bd8b` passed backend run [47783568278](https://github.com/snchat78-svg/AI-COMP/actions/runs/47783568278): 713 passed / 14 existing warnings and API container build passed. Flutter run [47783568297](https://github.com/snchat78-svg/AI-COMP/actions/runs/47783568297) passed analysis and 49 mobile tests, built and verified the release-mode test APK, and uploaded artifact [16044051048](https://github.com/snchat78-svg/AI-COMP/actions/runs/47783568297/artifacts/16044051048). Inspected ZIP SHA-256 `e9f4028fd6b8d7e4d845674b0fa02d4ff4658b795f71e519f360fe68a6317825`; APK SHA-256 `2c763e3ff6e3cc7d42b3adeb853713ff13c1b6826cb8aaaf9d577dfbdb04e48f`. Firebase distributable gate skipped; test APK only. The direct-page source confirmation and independent-review limitations remain open; all additions remain NEEDS_REVIEW.


**Batch 12 final provenance-correction verification (2026-12-07):** Latest PR head `8490e7ac63d3deb63ca8ef9e6c4323996d00ac5c` includes all three provenance URL/locator fixes and their regression assertion. Exact-head backend [47786348496](https://github.com/snchat78-svg/AI-COMP/actions/runs/47786348496) passed 713 tests (14 warnings) and API container build; Flutter [47786348497](https://github.com/snchat78-svg/AI-COMP/actions/runs/47786348497) passed analysis and 49 tests, built/verified/uploaded test APK artifact [16045905882](https://github.com/snchat78-svg/AI-COMP/actions/runs/47786348497/artifacts/16045905882). ZIP SHA-256 `ba43d4ddaba5442915a5f86358737c5371aab30f1d5e7a64f77940b9398eaf1a`; APK 54,638,871 bytes, SHA-256 `d4767f7bdd6b77fabab98b92577a9c0c57d4ea25ee26e2081b9d7c34848c9395`. Firebase distributable gate remains skipped; this is a release-mode CI test APK, not a signed distributable. All 28 additions remain NEEDS_REVIEW; independent live-page confirmation remains open.


## 2026-12-07 — Batch 13 five-subject source preflight

- Added planning-only source preflight `docs/study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-07-13-SOURCE-PREFLIGHT.md` for five existing zero-candidate concepts across Rajasthan History (Bijolia movement), Geography (natural vegetation), Polity (RPSC), Art & Culture (Terah Taali), and Economy (wildlife tourism).
- The preflight records official page/PDF URLs and named section/paragraph/table locators. It deliberately excludes unresolved Bijolia chronology questions, current RPSC office-holder names, uncorroborated Terah Taali counts, and undated tourism/protected-area statistics.
- Research-only: no question drafts, concept/taxonomy IDs, CSV coverage rows, JSON assets or learner data changed. The five zero-candidate IDs were observed in the open PR #156 branch snapshot and must be revalidated against main after PR #156 merges.
- Next data step after PR #156 merge: refresh the canonical CSV from main, revalidate the same five concepts, then produce a bounded parallel Hindi Q&A batch with exact evidence locators and exact/semantic duplicate checks. All candidates must remain NEEDS_REVIEW.


## 2026-12-08 — Phase 6.56 continuation: Batch 13 five-subject coverage

- Re-read main after PR #156 merged (e722bafb86caddbd4a467c14a6eff39f24ec2dc3) and revalidated five zero-candidate concepts directly in the canonical CSV.
- Added 25 source-attributed Hindi Q&A drafts across five existing concepts: Bijolia movement (5), Natural Vegetation (5), RPSC (5), Terah Taali (5), Wildlife Tourism (5). No taxonomy changes.
- Updated offline assets, CSV, backend and Flutter integrity tests, canonical topic notes and batch audit. All remain NEEDS_REVIEW; no VERIFIED/PYQ promotion or live DB write.
- Git/offline snapshot: 966 unique candidates; History 490, Geography 114, Polity 135, Art & Culture 130, Economy 97; 91/137 concepts candidate-bearing, 46 empty; 967 CSV references. These are not live database counts.
- Exact normalized question-stem collisions against all three existing assets and within the batch: 0.
- Next acceptance: exact-head backend/Flutter CI, independent source review, exam-specific syllabus mapping, controlled DB import and Firebase distributable/mobile E2E gates. Phase 6.56 stays IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED.
## 2026-12-08 — Phase 6.56 Batch 14 continuation

- Added 25 Hindi Q&A drafts across five existing concepts: Begun movement, drought, State Human Rights Commission, Maand singing and state planning. Batch audit: [Batch 14 source and integrity audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-08-14.md).
- Offline snapshot: 991 unique candidates; History 495, Geography 119, Polity 140, Art & Culture 135, Economy 102; 96/137 concepts candidate-bearing and 41 empty; 992 CSV references. All candidates remain NEEDS_REVIEW; not live DB or PYQ counts.
- Implementation commit `9990fe3603dfe6fbe7ba9e67aaa25f291c086961`: Flutter passed; backend 714 passed / 1 failed because the coverage markdown summary still stated 966. Corrected that summary in `3809eb094538e8e4476b604e24d6d66759cd06f1`; corrected-head backend rerun remains pending/unobserved.
- Phase 6.56 stays IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED. Next acceptance: rerun backend on corrected head, then source-preflight next empty concepts. No phase skip.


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


## 2026-12-09 — Phase 6.56 Batch 16: five History coverage gaps

**Implemented on `main`:** 25 Hindi source-attributed Q&A drafts under five existing concepts (5 each): Tribal Resistance, Praja Mandal Movements, Freedom Fighters, Matsya Union and Formation of Greater Rajasthan. No new catalogue concepts or phase transition.

- History parallel asset increased 111 → 136; aggregate offline Rajasthan candidates 1,016 → 1,041.
- Current offline totals: History 535, Geography 129, Polity 140, Art & Culture 135, Economy 102; 106/137 concepts have candidates and 31 remain empty; canonical CSV has 1,042 concept references due one existing related-concept cross-reference.
- Each new record carries an existing concept ID, Hindi question and direct answer, HTTPS URL, evidence locator and `NEEDS_REVIEW` status. Five CSV rows now show five Git/offline candidates and `PENDING_INDEPENDENT_REVIEW`; live DB remains unqueried.
- Added source preflight, duplicate audit, movement and freedom/integration notes, History tracker, and Python/Flutter count/provenance regression assertions. Zero normalized question-stem collisions against the prior 1,016 and within Batch 16.
- Initial CI revealed stale aggregate/subject/asset counts; the assertions and learner-facing snapshot summaries were corrected. Corrected backend [48230466061](https://github.com/snchat78-svg/AI-COMP/actions/runs/48230466061) completed successfully: 717 tests passed, 14 warnings, and API image build passed. Flutter [48230466046](https://github.com/snchat78-svg/AI-COMP/actions/runs/48230466046) passed analysis and 49 mobile tests; release-mode test APK build/verification/upload remain in progress. Firebase distributable signing was skipped.
- Source review and exam-specific syllabus mapping remain pending; RBSE PDF screenshot/page-image QA remains open. No live DB import, migration, PYQ promotion or verified-question publication.

**Next:** complete corrected-head CI; then independent source/syllabus review and select the next five zero-candidate existing concepts. Phase 6.56 remains `IN_PROGRESS`; do not advance to 6.57 ahead of its acceptance gates.


## 2026-12-09 — Phase 6.56 Batch 17: historical sources and metallic minerals

**Implemented on main:** added 25 Hindi source-attributed drafts across four existing Rajasthan History concepts (inscriptions, coins, copper plates, forts/monuments) and one existing Rajasthan Geography concept (metallic minerals). No new catalogue IDs or phase transition.

- History parallel asset: 136 → 156; Rajasthan subject draft asset: 506 → 511; total offline candidates: 1,041 → 1,066.
- Totals: History 555, Geography 134, Polity 140, Art & Culture 135, Economy 102; 111/137 candidate-bearing concepts, 26 empty; 1,067 CSV references.
- Updated the canonical CSV, Python test assertions and Flutter bundle tests. Five concept rows now show five offline candidates and PENDING_INDEPENDENT_REVIEW. All new facts remain NEEDS_REVIEW; zero normalized question-stem collisions against the old 1,041 and within Batch 17.
- Added historical-source notes, metallic-mineral notes, source preflight and duplicate audit. NMMA detail pages could not be directly fetched in this runtime; record-specific metadata remains draft-only pending independent inspection.
- First backend exact-head run [48259217424](https://github.com/snchat78-svg/AI-COMP/actions/runs/48259217424) returned 717 passed / 1 failed / 14 warnings; failure was only stale coverage-summary text. Documentation was corrected in `e2ea9360243593a070df798ae168a0a827f6e8e4`. Flutter run [48259217361](https://github.com/snchat78-svg/AI-COMP/actions/runs/48259217361) passed analysis and 49 mobile tests; release-mode CI test APK build was pending at last check. Exact-head rerun is being triggered.
- No live DB import, migration, PYQ designation, verified-question promotion or signed production APK claim. Phase 6.56 remains IN_PROGRESS.

**Next:** close corrected-head backend/Flutter/APK CI, then independently review NMMA entries and official exam syllabus applicability before considering live DB import. Continue with the next empty concept rows only after these gates.


## 2026-12-09 — Batch 17 corrected-head CI checkpoint

- Batch 17 implementation commit `e68fac64e48f321628551fc5f36ea096aa13c219`; coverage/docs sync commit `e2ea9360243593a070df798ae168a0a827f6e8e4` corrected the stale top-level coverage snapshot that caused the first backend run to fail one assertion.
- Exact corrected-head backend run [48259922192](https://github.com/snchat78-svg/AI-COMP/actions/runs/48259922192): **717 tests passed, 14 warnings; API container image build passed**.
- Flutter run [48259922150](https://github.com/snchat78-svg/AI-COMP/actions/runs/48259922150): Dart/Flutter analysis and **49 mobile tests passed** on the retry. First release-mode APK build attempt failed because Maven Central returned HTTP 429 while resolving Kotlin Gradle plugin dependencies; a single job retry is currently building the test APK. Verification/upload remain pending. Firebase real-config distributable signing gate is skipped; no signed distributable APK is claimed.
- Batch 17 candidates remain `NEEDS_REVIEW`; no live DB import, official exam-syllabus certification, PYQ labeling or phase transition.


## 2026-12-09 — Batch 17 final CI and source-QA handoff (Phase 6.56)

- Exact tested source head `76489af9781dd123a3f591a0e112c133fc9f7699`. Backend workflow [48259922192](https://github.com/snchat78-svg/AI-COMP/actions/runs/48259922192) succeeded: **717 passed, 14 warnings**, API image build passed.
- Flutter workflow [48259922150](https://github.com/snchat78-svg/AI-COMP/actions/runs/48259922150) succeeded: analysis and **49 mobile tests passed**; release-mode test APK build, artifact verification and upload completed. Artifact [16262493321](https://github.com/snchat78-svg/AI-COMP/actions/runs/48259922150/artifacts/16262493321), SHA-256 `3fbaa89c5ca9a4d4f9f4b3e29e8cf978779e6bdca72a28fe82c291365b7c9b2c`. Firebase real-config distributable signing remains skipped; do not call this a production/store-signed APK.
- Research/source QA for all 25 Batch 17 drafts is recorded in [the source-QA report](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-09-17-SOURCE-QA.md). Government of Rajasthan Act/department/tourism pages, IGNCA, UNESCO and NMMA indexed catalogue records were checked against the drafted claims. This is not the required independent reviewer attestation; all candidates remain `NEEDS_REVIEW`. NMMA record-level detail and original object/inscription review must still be confirmed by the designated reviewer.
- Important bounds: the 2.25-lakh coin figure is only a first-phase documentation milestone; the official RSSB CET Graduation 2026 PDF bytes, notification/version and SHA-256 remain unverified; no exam profile is seeded. No live DB query/import, migration, source verification, reviewer status promotion or mobile authenticated E2E was done.
- **Next in Phase 6.56:** unblock approved official RSSB PDF retrieval; apply existing migrations 0024–0026 and configure distinct author/reviewer secrets via protected operations; complete reviewed syllabus UNIT/TOPIC/SUBTOPIC inventory and concept applicability mapping; then review/publish content only through the existing protected workflow and prove a real authenticated mobile round trip. Do not rebuild the existing fetcher/review APIs, do not repeat Batch 17, and do not start Phase 6.57 before the 6.56 acceptance gate.


## 2026-12-09 — Batch 18 parallel Rajasthan Geography coverage and Previous Exam source fallback

**Implemented on main:** Added 25 Hindi source-attributed drafts across five existing, previously empty Rajasthan Geography concepts: Non-Metallic Minerals, Energy Resources, Tribes & Distribution, Transport Corridors and Urban Centres. No new catalogue IDs or hierarchy nodes were created. All entries remain NEEDS_REVIEW.

- Offline bundle: 1,091 unique Q&A drafts; History 555, Geography 159, Polity 140, Art & Culture 135, Economy 102.
- Coverage: 116/137 concepts have candidate references; 21 remain empty; CSV references 1,092 because of one pre-existing related-concept cross-reference.
- Exact normalized stem collisions against the prior 1,066 and inside Batch 18: 0. This is not a substitute for semantic similarity review or independent fact review.
- Primary sources: Rajasthan DMG Non-Metallic Minerals; RRECL FAQ; RBSE Class X *History and Culture of Rajasthan*; Rajasthan Economic Review 2024-25; Rajasthan Economic Review 2022-23 (Census 2011). The source audit records which facts are dated and page-image QA limits.
- See [Batch 18 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-09-18.md) and [source preflight](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-09-18-SOURCE-PREFLIGHT.md).

**Previous Exam diagnosis/fix:** The mobile screen already calls the topic-scoped historical question API. The API returns only official-paper + matched official-final-key + resolved-answer verified MCQs. With zero ingested official candidates, the UI was correctly empty. The empty/error state now displays direct RSSB CET Graduation 2024 links to master papers A15/A11/A17/B23 and their final answer keys. The PDF resources are full papers, not topic-mapped in-app MCQs. Direct retrieval from this runtime failed, so no PDF bytes, digest, extracted questions or topic mapping are claimed. Source register: [RSSB CET 2024 official papers](study-notes/RAJASTHAN_CET_2024_OFFICIAL_PREVIOUS_PAPERS.md).

**Next acceptance:** verify exact-head Backend + Flutter CI and inspect the artifact; visually inspect cited RBSE/Economic Review pages and obtain independent review; retrieve original RSSB paper/key bytes through existing protected workflow, then map each numbered question to canonical topic only after final-key verification. Phase 6.56 remains IN_PROGRESS; do not start 6.57. Phase 6.58 and Phase 2.2 remain BLOCKED.


## 2026-12-09 — Batch 18 exact-head CI checkpoint

- Exact code/test SHA: `4baa0d2166a1d7c00e66501cf9aa86b11ddd17be`.
- Backend [48324804350](https://github.com/snchat78-svg/AI-COMP/actions/runs/48324804350) passed **719 tests, 14 warnings**, and API container image build.
- Flutter [48324804672](https://github.com/snchat78-svg/AI-COMP/actions/runs/48324804672) passed Dart analysis and **50 mobile tests**, including the RSSB official-paper empty-state link test. The release-mode APK build was still running when this roadmap was updated; no artifact verify/upload is claimed yet.
- This CI verifies the app changes and content bundle but does not verify a live learner sign-in, deployed question DB, RSSB paper PDF retrieval, final-key matching, or topic-mapped PYQ availability.
- Continue Phase 6.56. Next priority: confirm APK artifact, then retrieve official paper/key bytes through approved protected workflow, extract numbered questions, match the final key and map question-specific canonical concepts. All Batch 18 candidates remain NEEDS_REVIEW; no 6.57 transition.


## 2026-12-10 — Phase 6.56 Batch 19 parallel Rajasthan content increment

- Added 26 Hindi source-attributed One-Liner Q&A drafts to five pre-existing empty concepts: Census 2011 basics (5), Municipal Corporation & Council (6), District Administration (5), Mewar School of Painting (5), and Employment & Skill Development (5). No new taxonomy IDs or hierarchy rows.
- Rechecked sources: Rajasthan Medical & Health Department Census 2011 table; Constitution of India 2026 Part IX-A; Rajasthan District Gazetteers, Pratapgarh pp.469–471; RBSE Class X *History and Culture of Rajasthan* pp.68–69; Rajasthan Employment Wing EEMS functions page. Constitution and Gazetteer screenshots were reviewed; RBSE page image retrieval failed, so its visual QA remains open.
- Corrected Census 2011 growth value from 21.31 to the source table's rounded 21.3 percent. All demographic facts remain explicitly dated 2011.
- Exact normalized question stems are unique against the previous 1,091 and within the 26-item batch. Bundle totals now **1,117** unique: History 555, Geography 164, Polity 151, Art & Culture 140, Economy 107; 121/137 concepts now have candidates, 16 remain empty; CSV references 1,118. All 26 remain NEEDS_REVIEW.
- GitHub first exact-head checks exposed stale bundle-count assertions (backend 15 failures with 704 passes; Flutter 49 passes/1 failure). These failures are stale expected counts after the content increment; the regression tests and ledger snapshots are being synchronized before rerunning.
- No production DB write, live migration, verified promotion, PYQ creation, exam-specific official-syllabus mapping or phase transition. Phase 6.56 remains IN_PROGRESS; Phase 6.57 remains PLANNED; Phase 6.58 and Phase 2.2 remain BLOCKED.


## 2026-12-10 — Batch 19 exact-head CI rerun status

- Latest regression/doc fix commit: `bd80f1b78b00455bdcba1d0b2212c97963b9c9fe` (formats the canonical snapshot assertion as `1,117`). Backend exact-head run [48474578393](https://github.com/snchat78-svg/AI-COMP/actions/runs/48474578393) has been created and is still in progress/initialization; pytest and API image build have not yet completed, so no backend pass is claimed.
- Flutter exact content/test head `e141f3592cff0dfe2a460c70b0a0685ccd530857`: Dart analysis passed and all **50 mobile tests passed**. Release-mode APK build is still running in [48474357999](https://github.com/snchat78-svg/AI-COMP/actions/runs/48474357999); verification and upload are pending; no new APK artifact is yet confirmed. The real Firebase distributable gate was skipped, so only a CI test APK can be claimed if artifact upload succeeds.
- The preceding exact-head backend run [48474411476](https://github.com/snchat78-svg/AI-COMP/actions/runs/48474411476) passed 719 tests / 14 warnings but failed one documentation snapshot assertion because the test expected `1117` while the canonical docs format `1,117`. The assertion is now corrected; rerun pending.
- Batch 19 remains 26 NEEDS_REVIEW drafts, no production DB, migration, PYQ or VERIFIED content changed. Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 and 2.2 BLOCKED.
- Next: confirm run 48474578393 completes with all backend tests and API image build, then verify the APK artifact from run 48474357999.


## 2026-12-10 — Phase 6.56 Batch 20: Hill Forts of Rajasthan

- Added ten source-attributed Hindi Q→A drafts under one previously empty, existing concept: Rajasthan Art & Culture → Architecture & Heritage → Hill Forts. Reused the canonical concept ID; no taxonomy change.
- Primary source: UNESCO World Heritage Centre, [Hill Forts of Rajasthan](https://whc.unesco.org/en/list/247), “Brief Synthesis” and “Outstanding Universal Value — Brief Synthesis”. All candidates remain NEEDS_REVIEW.
- Offline total now **1,127**: History 555, Geography 164, Polity & Administration 151, Art & Culture 150, Economy 107; **122/137** concepts populated, **15** empty, **1,128** CSV references. Exact-normalized duplicate check is enforced by the full-bundle test.
- Batch 19 CI is confirmed: backend run [48474578393](https://github.com/snchat78-svg/AI-COMP/actions/runs/48474578393) passed **720 tests / 14 warnings** and API image build; Flutter run [48474357999](https://github.com/snchat78-svg/AI-COMP/actions/runs/48474357999) passed analysis, **50 mobile tests**, release-mode test APK build/verification/upload. Test APK artifact [16366019410](https://github.com/snchat78-svg/AI-COMP/actions/runs/48474357999/artifacts/16366019410); ZIP SHA-256 `2a29a8e83334176b27f4be2f721f8418fe2408d2e7867902411311b21e900ea4`; APK SHA-256 `71e7bd14724ca91220eaa72471dce039802824b9c567994c57a7f3962b1d72dc`. Firebase distributable-signing gate was skipped, so this is a test APK, not production-signed.
- Batch 20 new content/test/doc commit validation is pending. No live DB write, migration, independent reviewer approval, exam-syllabus mapping, answer-key match, PYQ creation or VERIFIED promotion. Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 and Phase 2.2 BLOCKED.
- Next: finish independent source review and extend the same notes-first coverage lane through the remaining 15 empty existing Rajasthan concepts. Continue Phase 6.56 acceptance gates; do not skip to 6.57.


## 2026-12-10 — Phase 6.56 Batch 21: Revenue Administration + Havelis (parallel)

- Added 18 source-attributed Hindi Q→A drafts under two existing previously empty concepts: Rajasthan Polity & Administration → Administration & Law → Revenue Administration (10), and Rajasthan Art & Culture → Architecture & Heritage → Havelis (8). No new taxonomy or app catalogue ID.
- Revenue primary sources: Rajasthan Land Revenue (Land Records) Rules, 1957 (official updated text PDF), Rules 119/118-A/348/369/399, plus Apna Khata portal. The Rule 119 page image was inspectable; the Rule 348 page screenshot endpoint returned an access error, so its visual QA remains open. Havelis source: Rajasthan Tourism Shekhawati page, including the region, period, Kanhaiyalal Bagla Haveli and Mandawa descriptions.
- All 18 remain NEEDS_REVIEW; all source URLs HTTPS and source-evidence locators recorded. Full bundle exact-normalized-stem test reports zero collisions. New offline total **1,145**: History 555, Geography 164, Polity 161, Art & Culture 158, Economy 107; **124/137** populated, **13** empty, **1,146** CSV references.
- Batch 20 exact-head CI is confirmed on 59fffc7e68dcf3b790dc78e29c18df85df43cb6c: backend [run 48520133179](https://github.com/snchat78-svg/AI-COMP/actions/runs/48520133179) passed **721 tests / 14 warnings** and API image build; Flutter [run 48520133045](https://github.com/snchat78-svg/AI-COMP/actions/runs/48520133045) passed analysis and **50 mobile tests**, built and verified the release-mode test APK, and uploaded artifact [16393210001](https://github.com/snchat78-svg/AI-COMP/actions/runs/48520133045/artifacts/16393210001). Firebase distributable-signing gate was skipped; test APK is not production-signed.
- Batch 21 source/test/docs changes are in the current main commit under exact-head validation. No production DB write, live migration, independent reviewer approval, exam-specific syllabus mapping, PYQ extraction or VERIFIED promotion. Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 and Phase 2.2 BLOCKED.
- Next within Phase 6.56: continue remaining Rajasthan gaps with Police Administration and one Architecture/Heritage concept in parallel; complete full topic checklists, independent review, live database parity and authenticated mobile E2E. Do not start Phase 6.57 before Phase 6.56 gates clear.


## 2026-12-10 — Phase 6.56 Batch 22: Police Administration + Stepwells (parallel)

- Added 20 Hindi Q→A drafts under two existing zero-candidate concepts: Police Administration (10; Rajasthan Police Act, 2007, sections 8, 12–19, 29–30) and Stepwells (10; Chand Baori, Abhaneri, Rajasthan Tourism). No new subject/topic/concept IDs.
- Police source: [Rajasthan Police Act, 2007](https://police.rajasthan.gov.in/old/Rajpolice/pdf/policeact-english.pdf). Relevant pages were checked with PDF screenshots. The hosted copy is the department's 2007 text; full amendment/current-law review remains open, so all related drafts remain NEEDS_REVIEW.
- Stepwell source: [Rajasthan Tourism — Chand Baori](https://www.tourism.rajasthan.gov.in/content/rajasthan-tourism/en/tourist-destinations/chand-baori.html), covering Abhaneri, King Chanda/Nikumbha association, 9th-century context, water/heat purpose, 3,500 steps, three-sided stair flights, pavilion, community use and Harshat Mata temple.
- All 20 remain NEEDS_REVIEW; HTTPS provenance and section/paragraph locators are recorded. Duplicate normalization found zero collisions. New offline total **1,165**: History 555, Geography 164, Polity 171, Art & Culture 168, Economy 107; **126/137** populated, **11** empty, **1,166** CSV references.
- Batch 21 CI was confirmed on `370d31d03050bc9e883916d40ea78d5d31931d2c`: backend [48546556443](https://github.com/snchat78-svg/AI-COMP/actions/runs/48546556443) passed **722 tests / 14 warnings** and API image; Flutter [48546556480](https://github.com/snchat78-svg/AI-COMP/actions/runs/48546556480) passed analysis and **50 mobile tests**, release-mode test APK build/verification/upload. Artifact [16406510457](https://github.com/snchat78-svg/AI-COMP/actions/runs/48546556480/artifacts/16406510457). Firebase signing gate skipped; not production-signed.
- Batch 22 asset/test/docs changes are committed on main; exact-head CI is pending. No production DB write, live migration, independent review approval, exam-syllabus mapping, PYQ extraction or VERIFIED promotion. Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED.
- Next within Phase 6.56: RTI & Citizen Services and Women & Child Commissions in parallel; extend temples/chhatris and other heritage topics; complete topic-specific independent review, official exam syllabus mapping, live-data parity and authenticated mobile E2E. Do not start Phase 6.57 before all gates clear.


## 2026-12-12 — Phase 6.56 Guhil–Sisodia depth increment (10 candidates)

- Added `HIS-GUH-003–012` within the existing `catalog.rajasthan_history_major_dynasties_guhila_and_sisodia` concept; existing concept 2→12 direct drafts, no taxonomy change. Detailed audit: [Guhil–Sisodia increment](study-notes/RAJASTHAN_GUHILA_SISODIA_INCREMENT_2026-12-12.md).
- Sources: IGNOU BHIM-162 Unit 2 §§2.3.2/2.4.1 (printed pp.41–42, 46), and IGNOU Unit 24 §24.3.1 (printed p.16). Searchable text and exact printed locators used; the screenshot/page-image endpoint was inaccessible, so no visual inspection is claimed. All remain NEEDS_REVIEW.
- Offline bundle = 1,451 unique candidates (History 574, Geography 235, Polity 217, Art & Culture 273, Economy 152); History-parallel = 166; parallel-subjects = 877; CSV references = 1,452. Python and Flutter expectations/regressions updated.
- Duplicate scan across all existing bundle rows and new batch: 0 ID collisions and 0 normalized exact-stem collisions. No live DB, migration, PYQ/verified promotion, exam-profile mapping or quiz-eligibility change.
- Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 and Phase 2.2 BLOCKED. Batch 26 page-image/independent review gate remains 40/40 pending; Batch 27 remains blocked.
- Exact-head backend/Flutter CI for the latest main state is pending. **Next:** validate this exact main SHA and update the checkpoint/registry after observed results; do not skip any gate.

## 2026-12-15 — Phase 6.56 continuation: CI resolved; independent source review still blocked

- The previously pending Flutter build from code HEAD `58761b0` has since completed successfully; current docs-only main HEAD `74f83758` also has exact-head checks green. Backend [49439599227](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439599227): 742 passed / 14 warnings + API image. Flutter [49439599598](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439599598): Dart analysis + 60 tests + release-mode APK verification/upload all passed.
- CI APK [16832319242](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439599598/artifacts/16832319242), ZIP SHA-256 `7a1e0070c123648e4c70911fb35e87516aef27dca78bd8101ea0c4b8b4a0eb6a`; Firebase distributable gate SKIPPED, so not a production distributable.
- 300 Chapter 2–8 rows pass structural integrity checks (IDs/stems unique, taxonomy labels resolve, printed page ranges valid, Hindi/HTTPS/source locator/NEEDS_REVIEW). This does not verify the underlying facts.
- Normal official PDF viewer access failed with an inaccessible/internal error; no page image was received. The source attachment was not available in the run container. Do not mark visual QA or independent review complete.
- Current offline catalogue says 34 topic groups / 181 concepts, whereas the supplied canonical handoff says 28 / 137. No taxonomy edits made; discrepancy remains open. No later phase may start.
- Phase 6.56 remains IN_PROGRESS; 6.57 remains PLANNED and gated; 6.58 and 2.2 remain BLOCKED.

**Next:** retry official page-image viewing only through the normal supported endpoint; after readable images are available, independently fact-check the batch and record item-level decisions.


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


## 2026-12-15 — Phase 6.56 parallel mirror gap-fill: RBSE Class X Part 2, Chapter 2

- Added 13 supplementary Hindi candidates `RKJ10P2-047–059` from a separate third-party public PDF mirror for printed pp.9–12. Original uploaded PDF bytes were unavailable in the active Library/repository workspace; the mirror was not hash-matched to the uploaded SHA-256 and is explicitly not treated as the same binary source.
- Questions cover Ganeshwar exchange/agricultural impact; Kalibanga street-width hierarchy, drainage flow, fortified-area social strata, dietary evidence and pre-Harappan wall thickness; Ahar shared hearths, house walls/roofs and ornaments; and Bairat rock-shelter tools plus Painted Grey Ware sequence.
- All rows map to existing concept IDs. Cross-asset screen of 2,054 earlier rows found zero ID collisions and zero normalized exact-stem collisions. No taxonomy, DB, migration, Previous Exam, PYQ or verified status changed.
- Offline bundle becomes 2,067 candidates (History 659, Geography 289, Polity 227, Art & Culture 719, Economy 173). Both LocalQuestionBankDrafts and OfflineStudyLibraryScreen include the new asset; regression coverage checks topic visibility.
- PDF text parsing was available; page screenshot endpoint failed. No visual review, hash identity, independent fact review or official syllabus mapping is claimed. Phase 6.56 remains IN_PROGRESS; Phase 6.57 remains PLANNED/gated; 6.58 and Phase 2.2 remain BLOCKED.

**NEXT ACTION:** obtain original PDF bytes or a hash-matched copy, independently review the mirror-derived candidates and their point mappings, then complete Chapter 2 coverage/reviewer gates. Do not advance to Chapter 3 or Phase 6.57 before these gates pass.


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

## 2026-12-27 — SR-27 Statistics/Mathematics completion and next content priority

- Completed the SR-27 150-question paper tracker and imported all 146 readable candidates through Q150. Officially deleted Q47/Q54/Q113 remain excluded; Q101 is an explicit OCR conflict skip (do not fabricate a candidate).
- New SR-27 ranges: Statistics Q61–Q100 (40 candidates); Q102–Q110 (9); Mathematics Q111–Q112/Q114–Q120 (9); Q121–Q130 (10); Q131–Q140 (10); Q141–Q150 (10). All have four Hindi options, answer in Hindi, explanation draft, final-key option, source PDF/page and canonical/local topic mapping.
- Registered assets, offline loader and per-range Flutter tests. Global candidate aggregate assertion is 3,059 (was 2,971 before the 88 new SR-27 candidate appearances). Latest runs `52046254750` (Flutter) and `52046254591` (backend tests) were still queued at checkpoint time; tracker close-out backend run `52046272142` was also queued. Await exact-head CI before claiming validation or publishing an APK.
- All new rows remain `NEEDS_REVIEW`, offline candidate-only, no live DB write, no verified-history promotion. Original page-image visual QA and independent proofreading are still pending.

**NEXT:** follow the cross-paper order—reconcile and finish the deferred SR-34 Indian GK items Q9, Q10, Q11, Q14, Q16 and Q18 where full stems/options can be recovered; record any unreadable item as OCR skip without guessing. Then inspect any further Indian GK tracker gaps before moving back to Hindi/English/Maths/Science. Continue from `docs/PROJECT_CONTINUITY_CHECKPOINT.md` first.

---

## 2026-12-27 — SR-28 Statistics Q20–Q60 incremental import

- Added 33 SR-28 Hindi review candidates: Q20–26/Q28–30 (10); Q31/Q32/Q34–Q39 (8); Q41/Q42/Q44–Q50 (9); Q51/Q52/Q54/Q55/Q57/Q59 (6). All include four Hindi options, answer/explanation, source PDF page and final-key status.
- Q23 Sambal Gram Scheme is mapped to Rajasthan Economy → Planning & Development → State Planning. Other items are mapped to existing Statistics, Probability, Sampling, Hypothesis Testing, Multivariate Analysis and Experimental Design concepts.
- Q27/Q33/Q53/Q56/Q58/Q60 are skipped for formula/option transcription ambiguity; Q40 and Q43 are official deletions. Q56 is not a deletion (final-key option 4) but is held because the factorial options are unreadable.
- Assets are wired in pubspec and LocalPreviousPaperCandidates; per-range tests added; tracker rows updated. Expected aggregate review candidate count is 3,092. Exact-head CI/APK is not yet verified.
- All newly added records remain NEEDS_REVIEW, candidate-only, no live DB write or Quiz promotion; original page-image visual review and independent proofreading remain pending.

**NEXT:** continue SR-28 Q61–Q70; inspect every stem, option and formula against source transcription, and skip unreadable content with a tracker reason. Finish SR-28 before moving to SR-29 and preserve the cross-paper order defined in the project checkpoint.

---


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
