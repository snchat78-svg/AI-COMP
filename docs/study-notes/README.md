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

## 2026-12-26 — SR-30 remaining Rajasthan GK review intake

- Added Q80–Q87 and Q96–Q100 (13 review candidates) to `gk_20_dec_2026_sr30_rj_gk_q80_87_q96_100_candidates.json`, with bilingual four-option questions, Hindi answers/explanations, source page/SHA, RPSC final-key option and existing concept mapping.
- Q94 is deleted by the final key. Q100 is valid and keyed to option 2 (सलहदी तंवर). Q88/Q89/Q90–Q93/Q95 remain OCR/number-mapping holds. The original page image check is still pending.
- Pubspec, offline candidate loader and Flutter regression test have been updated. All items are still NEEDS_REVIEW and are not learner-facing verified PYQs.
- Expected local aggregate count: 2,820; exact-main CI runs #51927072662 (Flutter) and #51927072710 (Backend) are queued.

**NEXT:** read those exact-head checks; then move to the next unprocessed paper candidate in source order without repeating IDs.

---

## 2026-12-26 — Previous Paper asset and tracker checkpoint

- SR-34 Indian/World GK asset: `gk_20_dec_2026_sr34_indian_world_gk_q29_57_candidates.json`; 25 answer-key-matched review candidates. Official RPSC FINAL key text published 24-01-2025; Q34 deleted; OCR holds Q9/Q10/Q11/Q14/Q16/Q18/Q37/Q51/Q57. Original source-image visual QA and independent proofreading remain pending.
- SR-35 Indian/World GK asset: `gk_20_dec_2026_sr35_indian_world_gk_q8_q30_57_candidates.json`; 28 review candidates. Official RPSC FINAL key text published 29-02-2024; OCR holds Q9/Q33; deleted Q15/Q29/Q60/Q78/Q94/Q100. Combined with the existing 45 Rajasthan GK candidates, its 100-row tracker has 73 candidates, 2 OCR holds, 6 deleted and 19 Educational Psychology later-lane questions.
- SR-26 Q51–Q100 five ten-question assets were already present; the tracker alone omitted Q67/Q76/Q78/Q82/Q84/Q88/Q90/Q91/Q93/Q97. These ten rows are now recovered from the existing assets, making the SR-26 tracker 100/100. Do not re-enter them.
- SR-34/35 new candidates are registered in Flutter pubspec, loaded by `LocalPreviousPaperCandidates` and covered by regression assertions. Expected local candidate appearances: 2,807; exact-main CI verification is pending.
- Candidate assets remain offline review-only and are not verified-history or learner-visible PYQs. No database writes, seeds, migrations or candidate promotion.

**NEXT EXACT ACTION:** verify current-main Flutter/Backend CI and the 2,807 candidate-bundle regression; then continue the next still-pending paper queue in source order.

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

## 2026-12-25 — SR26–35 intake checkpoint

- Source list and identity audit: [GK_20_DEC_2026_SR26_TO_SR35_INTAKE_AUDIT.md](../sources/manual-paper-intake/GK_20_DEC_2026_SR26_TO_SR35_INTAKE_AUDIT.md).
- Extraction workflow [#51726716554](https://github.com/snchat78-svg/AI-COMP/actions/runs/51726716554) is still rendering/OCR-ing all ten PDFs; no question records or app candidates have been generated.
- Exact-main backend [#51727163615](https://github.com/snchat78-svg/AI-COMP/actions/runs/51727163615): 790 passed, 14 warnings and API build success. Exact-main Flutter [#51727163600](https://github.com/snchat78-svg/AI-COMP/actions/runs/51727163600): Dart analysis pass; mobile tests in progress; APK not yet built; Firebase distributable gate skipped.
- Previous Paper intake is separate from Rajasthan one-liner counts. Repeated question appearances are not cross-paper deduplicated.

---

## 2026-12-25 — GK SR-26 to SR-35 source intake

- Ten original PDFs are present and inventoried in [SR-26 to SR-35 intake audit](../sources/manual-paper-intake/GK_20_DEC_2026_SR26_TO_SR35_INTAKE_AUDIT.md).
- Page-wise extraction workflow [#51726716554](https://github.com/snchat78-svg/AI-COMP/actions/runs/51726716554) is `in_progress`; backend regression run [#51726716569](https://github.com/snchat78-svg/AI-COMP/actions/runs/51726716569) is `in_progress`.
- This work is Previous Paper ingestion, separate from Rajasthan one-liner study-note coverage. Do not add question appearances to the Rajasthan coverage totals. Repeat appearances must preserve per-paper references; all drafts remain NEEDS_REVIEW.

---

## 2026-12-24 — Rajasthan Geography Batch 28

Subject totals: History 599, Geography 240, Polity & Administration 217, Art & Culture 412, Economy 158.

- [Batch 28 audit](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-24-28.md): five dated CGWB 2021–22 Table 4 basin-area candidates (RGEO-RBC-001–005), all NEEDS_REVIEW.
- [Batch 28 source preflight](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-24-28-SOURCE-PREFLIGHT.md): official URL, exact table/page locators, duplicate scope and unresolved 14/15-basin publication difference.
- Batch 18 page-image gate was re-attempted through supported routes and remains blocked; no visual QA is claimed.

---

## 2026-12-23 — SR-9 Chemistry Q51–Q60 exact-HEAD CI update

- Implementation: [9369fecf1fb2d8acf6bfdd50ca7ef3b54c38a8c0](https://github.com/snchat78-svg/AI-COMP/commit/9369fecf1fb2d8acf6bfdd50ca7ef3b54c38a8c0); Flutter test count correction: [7839b1487e9c24f642348d45cd6182a06c054866](https://github.com/snchat78-svg/AI-COMP/commit/7839b1487e9c24f642348d45cd6182a06c054866).
- Backend exact-HEAD pytest + API image: PASS. Flutter exact-HEAD Dart analysis + mobile tests: PASS. Release-mode APK build was still running at this checkpoint; verify/upload not yet completed; Firebase signing gate skipped.
- The Q51–Q60 audit records the 8 inserted review-only candidates and the two held question numbers Q53/Q57.

---

## 2026-12-23 — SR-9 Chemistry Q51–Q60 incremental candidates

- [Eight Hindi topic-wise candidates](RPSC_JUNIOR_CHEMIST_2025_CHEMISTRY_Q51_60_TOPICWISE_CANDIDATES.md) for Q51, Q52, Q54–Q56 and Q58–Q60. Q53 is held because no current canonical topic exists; Q57 is held because its question depends on an A/B/C source diagram not rendered by the current app.
- Implementation: [9369fecf1fb2d8acf6bfdd50ca7ef3b54c38a8c0](https://github.com/snchat78-svg/AI-COMP/commit/9369fecf1fb2d8acf6bfdd50ca7ef3b54c38a8c0). All eight are NEEDS_REVIEW, answer drafts not reconciled to the RPSC official model/final key, and candidate-only—not verified Previous Exam or Quiz records.
- Source PDF SHA-256 `9962d7f58b3605891bf5e3742777a7f63bd2a48368029ec62baa9c3559dfb6f2`; source pages 12–14 were checked via rendered page images.

---

## 2026-12-22 — SR-9 Chemistry Q41–Q50

- [10 topic-wise Hindi MCQ candidates](RPSC_JUNIOR_CHEMIST_2025_CHEMISTRY_Q41_50_TOPICWISE_CANDIDATES.md), four Hindi options, provisional model-key answers, Hindi explanations, exam references and PDF page locators.
- Implementation: [68ce4daa4dd87eba5aef8f64134aa939a2c5fa9b](https://github.com/snchat78-svg/AI-COMP/commit/68ce4daa4dd87eba5aef8f64134aa939a2c5fa9b). Model key issued 23-02-2026; final key and independent subject review pending. All 10 remain NEEDS_REVIEW and candidate-only.

---

## 2026-12-22 — SR-9 RPSC Junior Chemist 2025 Rajasthan GK

- [39 topic-wise Hindi MCQ candidates (Q1–Q32, Q34–Q40)](RPSC_JUNIOR_CHEMIST_2025_GK_Q1_40_TOPICWISE_CANDIDATES.md), with four Hindi options, model-key answer, explanation drafts, exam/page references and canonical topic/subtopic IDs.
- Implementation: [8f1a54934e681beba056c016b1bbacb6732d6d05](https://github.com/snchat78-svg/AI-COMP/commit/8f1a54934e681beba056c016b1bbacb6732d6d05). Source SHA-256 `9962d7f58b3605891bf5e3742777a7f63bd2a48368029ec62baa9c3559dfb6f2`; RPSC model key issued 23-02-2026; final key and independent review remain pending.
- Correct section split: 40 Rajasthan GK + 110 Chemistry (Q41–Q150). All 39 entries remain NEEDS_REVIEW and candidate-only.

---

## 2026-12-20 — RPSC Senior Teacher 2025 GK Group-D key verification

- [Hindi topic-wise questions and solutions](hindi/RPSC_SENIOR_TEACHER_2025_GK_GROUP_D_TOPICWISE_QA.md): 100 questions; all option numbers checked against the official RPSC Model Answer Key (100/100 match).
- [Ingestion audit](RPSC_SENIOR_TEACHER_2025_GK_GROUP_D_INGESTION_AUDIT_2026-12-19.md): source identity, key provenance, historical conflicts and remaining subject-review gates.
- [Official RPSC Model Answer Key PDF](https://rpsc.rajasthan.gov.in/Static/AnswerKeys/D8FE7ACF-8861-4A28-996F-30792DAF420D.pdf) (issued 06-08-2026; model/provisional, not final).
- All records remain NEEDS_REVIEW; no Previous Exam/live-database import.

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

## 2026-12-17 — RBSE Class X Part 2, Chapter 10

- [अध्याय 10 audit](RAJASTHAN_KO_JANO_CLASS10_PART2_CHAPTER10_INCREMENT_2026-12-17.md): **146 unique Hindi question-answer drafts**, IDs RKJ10P2-878–1023, printed pp.103–112 / PDF pp.109–118. Mapped to 22 concepts across the five existing subjects and 41 parent topic groups; 16 new subtopics within existing groups; all NEEDS_REVIEW.
- Extraction + page-render workflow [#50057045209](https://github.com/snchat78-svg/AI-COMP/actions/runs/50057045209) SUCCESS; artifact #17117923627. Preflight against all 2,885 previous offline rows: 0 ID collisions, 0 normalized exact-stem collisions; within Chapter 10: 0 exact duplicates.
- Question asset, catalogue, coverage ledger, offline loaders, pubspec asset registration, Python/Flutter regressions are wired. Bundle: **3,031 rows / 16 JSON assets**. No live DB write, dashboard/login/navigation change, VERIFIED/PYQ/Previous Exam promotion.
- **NEXT ACTION:** independent fact review + official syllabus mapping for Chapter 10; verify Python/Flutter CI on final main HEAD. Chapter 8 (printed pp.86–93 / PDF pp.92–99) remains extraction/render-only; its question integration is still pending.

---

## 2026-12-17 — RBSE Class X Part 2, Chapter 9

- [अध्याय 9 audit](RAJASTHAN_KO_JANO_CLASS10_PART2_CHAPTER9_INCREMENT_2026-12-17.md): **201 unique Hindi question-answer drafts**, IDs RKJ10P2-677–877, printed pp.94–102 / PDF pp.100–108. Mapped across 27 concepts in Economy, Geography and Polity/Administration. Seven new supplementary subtopics under existing groups; all NEEDS_REVIEW.
- Extraction workflow [#50008790967](https://github.com/snchat78-svg/AI-COMP/actions/runs/50008790967) SUCCESS; rendered text/page-image artifact #17094847391. Exact-stem collision preflight against 2,684 previous drafts: 0; within Chapter 9: 0.
- Loader, offline study library, pubspec, Python/Flutter regressions and coverage ledger updated. No live DB write/PYQ/VERIFIED promotion. Final-main code CI status must be checked after current documentation sync.
- **NEXT ACTION:** independent review + official syllabus mapping, then backfill Chapter 8 (printed pp.86–93 / PDF pp.92–99; extraction-only so far) before Chapter 10.

---

## 2026-12-16 — RBSE Class X Part 2, Chapter 6

- [अध्याय 6 audit](RAJASTHAN_KO_JANO_CLASS10_PART2_CHAPTER6_INCREMENT_2026-12-16.md): 124 Hindi source-located one-liner drafts, IDs RKJ10P2-367–RKJ10P2-490, under ten concepts in the existing 1857 history topic. All NEEDS_REVIEW; page-image QA complete (all nine pages); independent history review pending.

- Exact Chapter4 CI status: backend run [49720348401](https://github.com/snchat78-svg/AI-COMP/actions/runs/49720348401) **SUCCESS** (pytest + API container image). Flutter run [49720177840](https://github.com/snchat78-svg/AI-COMP/actions/runs/49720177840) has **Dart analysis + mobile tests SUCCESS**; release-mode APK build remained **IN_PROGRESS** at last check. Firebase distributable-signing gate SKIPPED; do not label this a production-signed APK.

## 2026-12-16 — RBSE Class X Rajasthan Ko Jano Part 2, Chapter 4: राजस्थान की प्रमुख रियासतें (Phase 6.56)

- Source PDF: `docs/sources/Rajasthanpart2_ class 10.pdf`, 6,463,460 bytes; SHA-256 `4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb`; printed pp.29–37 / PDF pp.35–43.
- Added **111 Hindi Q&A drafts `RKJ10P2-150–260`**. The last 10 questions cover the objective/short-answer exercise on printed p.37 along with the page-wise narrative facts.
- 28 new concepts and 5 topic groups; six existing state concepts reused. ID collision 0; normalized exact-stem collision vs previous 2,157 drafts 0; no within-batch duplicate stems.
- All rows remain `NEEDS_REVIEW`; text extraction, not rendered-page visual review. No independent approval/PYQ/Previous Exam/live DB claim.
- Offline bank total **2,268**: History 860, Geography 289, Polity 227, Art & Culture 719, Economy 173; 5 subjects / 41 topic groups / 224 concepts.
- Audit and full question inventory: [Chapter 4 increment audit](RAJASTHAN_KO_JANO_CLASS10_PART2_CHAPTER4_INCREMENT_2026-12-16.md). Loader/catalogue/offline screen/asset manifest/Python + Flutter tests integrated. Dashboard and UX unchanged.
- Chapter3 exact-commit CI backend [49717468974](https://github.com/snchat78-svg/AI-COMP/actions/runs/49717468974) and Flutter [49717469034](https://github.com/snchat78-svg/AI-COMP/actions/runs/49717469034) both SUCCESS. Chapter4 final code HEAD CI is pending; earlier failures were test-only defects documented in the audit.

**NEXT ACTION:** confirm final Chapter4 backend and Flutter CI, then page-image and independent review for all 111 rows; resolve Chapter2 mirror and Chapter3 review gates before Phase 6.57.

---

## 2026-12-16 — RBSE Class X Rajasthan Ko Jano Part 2, Chapter 4: राजस्थान की प्रमुख रियासतें (Phase 6.56)

- Source of record: repository PDF `docs/sources/Rajasthanpart2_ class 10.pdf`, 6,463,460 bytes; SHA-256 `4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb`; printed pp.29–37 / PDF pp.35–43.
- Added **101 Hindi Q&A drafts `RKJ10P2-150–250`** across five topic groups: राजपूताना की प्रमुख रियासतें एवं ठिकाने, सामाजिक सुधार, आधुनिक शिक्षा, लोककल्याण/प्रशासन, कला/स्थापत्य/साहित्य.
- 28 new concept IDs plus 6 existing riyasat concepts reused. Exact ID collision 0; normalized exact-stem collision against prior 2,157 drafts 0; Chapter4 internal duplicate stems 0.
- All rows are `NEEDS_REVIEW`; text extraction was used, not rendered-page image review or independent subject-matter approval.
- Offline bank now **2,258** rows: History 850, Geography 289, Polity & Administration 227, Art & Culture 719, Economy 173; 5 subjects / 41 topic groups / 224 concepts.
- Full audit/inventory: [Chapter 4 source and duplicate audit](RAJASTHAN_KO_JANO_CLASS10_PART2_CHAPTER4_INCREMENT_2026-12-16.md). Loader, catalogue, offline screen, pubspec, Python and Flutter regression tests updated. Dashboard/UI/login/navigation/quiz/Previous Exam unchanged.
- Chapter3 exact-commit CI is green: backend [49717468974](https://github.com/snchat78-svg/AI-COMP/actions/runs/49717468974) SUCCESS; Flutter [49717469034](https://github.com/snchat78-svg/AI-COMP/actions/runs/49717469034) SUCCESS. Chapter4 final-HEAD CI is pending at this entry; first Chapter4 checks found two test assertion defects, corrected in later commits.

**NEXT ACTION:** confirm backend + Flutter Actions on the final Chapter4 code HEAD, then independently review all 101 Chapter4 records and clear the Chapter2 mirror and Chapter3 review gates before Phase 6.57.

---

## 2026-12-16 — RBSE Class X Rajasthan Ko Jano Part 2, Chapter 3 expansion (Phase 6.56)

- मूल 119-पृष्ठ PDF `docs/sources/Rajasthanpart2_ class 10.pdf` repository में उपलब्ध है; size 6,463,460 bytes; SHA-256 `4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb`। Extraction pipeline ने hash/size verify किए और Kruti Dev text को Unicode Hindi में बदला। Text extraction हुआ है; rendered-page visual review नहीं।
- पहले के 55 प्रश्न `RKJ10P2-060–114` के बाद **35 अतिरिक्त page-located Hindi one-liners `RKJ10P2-115–149`** जुड़े। Chapter 3 total **90** candidates।
- Duplicate preflight: previous 2,122 offline draft rows के विरुद्ध 0 ID collision और 0 normalized exact-stem collision; new 35 भी आपस में unique। सभी question rows `NEEDS_REVIEW` हैं।
- 35 additions existing 6 concepts में map हुए; कोई नया subject/topic group/concept नहीं। Offline catalogue: 5 subjects / 36 topic groups / 196 concepts।
- Offline question-bank total **2,157** (History **749**, Geography **289**, Polity & Administration **227**, Art & Culture **719**, Economy **173**)। Existing loader और Python/Flutter regression tests updated; dashboard/layout/login/navigation नहीं बदले।
- Independent subject-matter review, visual page review, official exam-syllabus/PYQ mapping, Previous Exam promotion, migration या live DB write नहीं हुआ। Phase 6.56 **IN_PROGRESS**; Phase 6.57 gated; Phase 6.58 और Phase 2.2 blocked।
- Chapter 3 exact implementation commit `f907371b98ae4c3b1d13fc5b20b10998e94cb685` पर backend run [49717468974](https://github.com/snchat78-svg/AI-COMP/actions/runs/49717468974) और Flutter run [49717469034](https://github.com/snchat78-svg/AI-COMP/actions/runs/49717469034) दोनों **SUCCESS** हैं। ये Chapter 3 commit validate करते हैं, Chapter 4 को नहीं।

**NEXT ACTION:** exact-commit backend/Flutter CI verify करें; फिर Chapter 3 IDs 060–149 का page-image और independent fact review पूरा करें; Chapter 2 mirror-only IDs 047–059 को original PDF से authenticate करें। इन gates से पहले Chapter 4/Phase 6.57 न शुरू करें।

---

## 2026-12-15 — RBSE Class X Rajasthan Ko Jano Part 2, Chapter 2 parallel gap-fill (Phase 6.56)

- Added 13 additional Hindi candidates `RKJ10P2-047–059` from a separate public third-party mirror for printed pp.9–12. The mirror bytes were **not** hash-matched to the user-uploaded PDF; the new records preserve that provenance caveat and remain `NEEDS_REVIEW`.
- New asset: `apps/mobile/assets/question_bank/rajasthan_ko_jano_class10_part2_chapter2_parallel_drafts.json`. Candidates map to existing Ganeshwar, Kalibanga, Ahar–Banas and Bairat concepts; no taxonomy changes.
- Duplicate screen against the prior 2,054 bundled rows: 0 ID collisions and 0 normalized exact-stem collisions. These are supplementary one-liners, not verified facts/PYQs/Previous Exam rows.
- Offline bundle after integration: **2,067** (History 659, Geography 289, Polity 227, Art & Culture 719, Economy 173); 5 subjects / 36 topic groups / 189 concepts unchanged.
- Added the asset to LocalQuestionBankDrafts, OfflineStudyLibraryScreen and pubspec; regression tests cover loader and topic-level visibility. No dashboard, login, navigation or layout changes.
- PDF text layer was accessible; page-image screenshot endpoint failed. No visual page review, original-byte match, independent review, official syllabus mapping, live DB write, migration or VERIFIED/PYQ promotion is claimed.

**NEXT ACTION:** authenticate this mirror against the original uploaded PDF (or obtain the original bytes), then independently review IDs 047–059 and close the Phase 6.56 examinable-point gates before Chapter 3 or Phase 6.57.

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

## Verified handoff — 2026-12-15 (Phase 6.56; Rajasthan Ko Jano Class IX full-book content increment)

- Main-only changes; no feature branch or PR. Source: user-uploaded 94-page RBSE Class IX Rajasthan Ko Jano, Part 1 (Dharohar evam Sanskriti), session 2026–27.
- Full PDF sequence reviewed: Chapters 1–8 printed pp.1–86, exercises and answer keys, and reference list pp.87–88. Existing Chapter 1 asset keeps its 13 rows unchanged.
- Added 300 new Hindi one-liner drafts RKJ9-014–314 across Chapters 2–8. Chapter counts: अध्याय 2: 61, अध्याय 3: 30, अध्याय 4: 48, अध्याय 5: 36, अध्याय 6: 41, अध्याय 7: 41, अध्याय 8: 43. Asset: apps/mobile/assets/question_bank/rajasthan_ko_jano_class9_part1_chapters2_8_drafts.json.
- This source has 313 draft candidates. Offline question-bank bundle total is 2,008 (=1,708 prior +300); subject counts: History 623, Geography 271, Polity 227, Art & Culture 717, Economy 170.
- Similarity screening excluded two near-duplicate stems (six hill forts UNESCO year; author of Prithviraj Raso). See study-notes/RAJASTHAN_KO_JANO_CLASS9_PART1_FULL_BOOK_AUDIT_2026-12-15.md.
- Added four main topic groups (धर्म एवं दर्शन; शिक्षा एवं साहित्य; सामाजिक जीवन एवं परंपराएँ; वैज्ञानिक परंपराएँ) and the required subtopics, plus one UNESCO World Heritage subtopic. Keoladeo maps to the existing Geography → Climate & Environment → National Parks & Sanctuaries concept.
- Loader, asset manifest, offline catalogue, tests and study-notes audit updated. All additions remain NEEDS_REVIEW; independent factual review, official exam-syllabus mapping, live DB import and Previous Exam promotion are not done.
- Dashboard, login and navigation unchanged. Phase 6.56 remains IN_PROGRESS until CI and independent source review are completed; Phase 6.57 stays gated.

NEXT ACTION: verify the updated Flutter tests and release build, then independently check source-linked historical/date/author facts before promoting any row.

---

**2026-12-14 RBSE कक्षा 9 — राजस्थान को जानो भाग–1, अध्याय 1:** मुद्रित पृ.1–8 के deep review से 13 प्रश्न `RKJ9-001–013` जोड़े गए। स्रोत, उत्तर-सूची मिलान, page locators और duplicate audit: [अध्याय 1 increment audit](RAJASTHAN_KO_JANO_CLASS9_PART1_CHAPTER1_INCREMENT_2026-12-14.md). सभी `NEEDS_REVIEW`; शेष अध्याय pending.

---

**2026-12-13 RBSE full-book extension:** the user-supplied scanned RBSE Class X *History and Culture of Rajasthan* PDF has been processed in a first pass across all 11 chapters. 140 Hindi candidates `RBSE-HC-001–140` were added with printed-page source locators. Eight p.64 rows extend the existing Traditional Dress & Ornaments concept to 72 candidates; `RAC-DRESS-001–064` are preserved. All candidates remain `NEEDS_REVIEW`; the uploaded page images enable source reading but independent reviewer sign-off is pending. [Question table](rajasthan-art-culture/traditional-dress-and-ornaments.md) · [Source QA](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-11-26-SOURCE-TEXT-QA.md).

**2026-12-13 सीमेंट उद्योग:** मौजूदा concept में 6 प्रश्न `RECO-CEM-001–006` जोड़े गए; आधिकारिक खान एवं भूविज्ञान विभाग के “Limestone” section से paragraph-level locators लिए गए हैं। 03-12-2026 page snapshot में बदल सकने वाले plant-count/capacity/rank facts date-stamped हैं। सभी NEEDS_REVIEW. [विस्तृत प्रश्न, स्रोत और duplicate audit](RAJASTHAN_CEMENT_INDUSTRY_INCREMENT_2026-12-13.md).

# AI-COMP Subject-wise Study Notes

**Historical pre-Class-IX-supplement baseline (kept for the core-bundle regression audit):** 1,621 unique Hindi Q&A draft candidates — History 599, Geography 235, Polity & Administration 217, Art & Culture 412, Economy 158.


**Pre-increment main snapshot — 2026-12-14:** **1,708 unique Hindi Q&A draft candidates** across 5 Rajasthan subjects, 30 main topic groups and 147 concepts: History 623, Geography 265, Polity & Administration 227, Art & Culture 423, Economy 170. All 1,708 bundled records are `NEEDS_REVIEW`, not verified PYQs or live DB records. The Class IX Rajasthan Adhyayan Part-I addition contributes 74 Hindi candidates `RADHYAN9-001–074` across six chapters and 39 existing DB-seeded concepts; see [Class IX full-book batch and page-image QA](RAJASTHAN_ADHYAYAN_CLASS9_PART1_FULL_BOOK_BATCH_2026-12-13.md). The separate RBSE Class X full-book increment contains 140 Hindi questions `RBSE-HC-001–140` across all 11 textbook chapters; see [RBSE source QA](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-11-26-SOURCE-TEXT-QA.md). The Class IX Rajasthan Ko Jano supplement now has 13 Chapter 1 candidates RKJ9-001–013 and 300 Chapters 2–8 candidates RKJ9-014–314; all remain NEEDS_REVIEW. The coverage CSV is the core concept-seed ledger; source-specific supplement counts are recorded in the audit documents. The coverage CSV is a concept ledger and can contain related-concept references; do not treat its row count as a unique question count.


**2026-12-12 गुहिल–सिसोदिया वंश विस्तार:** existing concept में 10 Hindi candidates `HIS-GUH-003–012` जोड़े गए; अब इस concept पर 12 drafts हैं। IGNOU BHIM-162 Unit 2 और Unit 24 के searchable text से printed page/section evidence लिया गया; PDF page-image inspection उपलब्ध नहीं हुआ। सभी NEEDS_REVIEW. [विस्तृत प्रश्न व स्रोत audit](RAJASTHAN_GUHILA_SISODIA_INCREMENT_2026-12-12.md).

**2026-12-12 Thar Desert increment:** five source-located Hindi questions RGEO-THAR-004–008 extend the existing Thar Desert concept, from the Rajasthan Forest Department technical manual (printed p.11) and Rajasthan State Environment Policy 2010 (printed p.16). All remain NEEDS_REVIEW. [Full source and duplicate audit](RAJASTHAN_THAR_DESERT_INCREMENT_2026-12-12.md).

**2026-12-12 Ahar-Banas / Gilund increment:** 9 source-backed Hindi Q&A were added under the existing Ahar-Banas concept from ASI Jaipur Circle inventory entry 126, printed p.167. All remain NEEDS_REVIEW. See [full audit](RAJASTHAN_AHAR_GILUND_ASI_INVENTORY_INCREMENT_2026-12-12.md).

**2026-12-12 Rajasthan rivers increment:** 18 new Hindi Q&A candidates were added to the existing Luni (7), Banas (5) and Mahi (6) concepts. RGEO-011 was corrected to Banas → Chambal using the direct MNIT Jaipur/RPCB Banas basin report. All remain NEEDS_REVIEW. See [full source and duplicate audit](RAJASTHAN_RIVERS_LUNI_BANAS_MAHI_INCREMENT_2026-12-12.md).

**2026-12-12 Phase 6.56 depth increment:** 42 more Hindi Q&A candidates were added within six existing low-depth concepts: rainfall (6), climate regions (6), irrigation (8), animal husbandry (6), Rajasthan High Court (8) and State Finance Commission (8). All remain NEEDS_REVIEW; IMD climatology is explicitly dated to its 1951–2000 rainfall normal, and FY 2026–27 budget values are explicitly targets. See [42-question audit](RAJASTHAN_PHASE_6_56_DEPTH_INCREMENT_2026-12-12.md).

**2026-12-12 Batch 26 gate retry:** the official RBSE PDF's indexed searchable text was accessible, but page screenshots for PDF indices 68–72 (printed pp.59–63) and the standard direct HTTPS download failed. No visual page review or independent reviewer sign-off was obtained. All 40 candidates remain `NEEDS_REVIEW`; Batch 27 remains preparation-only. See [the latest access/review record](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-11-26-SOURCE-TEXT-QA.md).


**Next empty Rajasthan concept — preparation only:** [Batch 27 source preflight: Saints & Sects](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-11-27-SOURCE-PREFLIGHT.md). Batch 26 page-image/independent review must be completed before candidate insertion; no Batch 27 rows are in the offline asset yet.


**Batch 26 source-text QA:** all 40 dress/ornament draft statements were compared with the searchable RBSE Chapter 4 text; visual page-image review and separate reviewer sign-off remain open. [See QA report](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-11-26-SOURCE-TEXT-QA.md).

**Purpose:** Build source-backed Q&A as subject → book main chapter/topic → internal site/dynasty/theme subtopics before generating MCQ practice and tests. The learner UI should show the book chapter as the main topic, not every site or small subtopic as a separate main topic.

**Canonical coverage policy:** [Question Bank Content Coverage](../QUESTION_BANK_CONTENT_COVERAGE.md)  
**Canonical concept ledger:** [QUESTION_BANK_CONTENT_COVERAGE.csv](../QUESTION_BANK_CONTENT_COVERAGE.csv)  
**Phase status:** [Phase Registry](../PHASE_REGISTRY.md)

## Content-first order

1. Create study notes as concise one-liner questions with direct answers.
2. Break each concept into independently testable knowledge points. Include definitions, identity, names, places, dates, lists, classifications, comparisons, causes/effects, sequences, formulas/rules, exceptions and relevant applications.
3. Attach a reliable source URL and a precise page/section/heading/evidence locator to every factual answer.
4. Check exact and near-duplicate meaning before adding a candidate.
5. Keep all newly drafted facts in `NEEDS_REVIEW` until a separate reviewer checks the source and answer. AI drafting is not independent verification.
6. Maintain a topic coverage checklist. A topic stays `DRAFTING`, `PARTIALLY_COVERED` or `NEEDS_REVIEW` while any material point is missing or disputed.
7. After notes are reviewed, generate practice MCQs from those notes. Keep generated MCQs separate from actual previous-year questions and their official answer-key provenance.
8. Later map the notes to each exam's official syllabus. A generic reference note must not be labelled as an exam-specific verified syllabus item without an independently reviewed mapping.

## Master topic structure

See [Master Subject–Topic–Subtopic Structure](MASTER_SUBJECT_TOPIC_STRUCTURE.md) for the working hierarchy rules. The current offline Rajasthan catalogue is the five Rajasthan subjects, 28 main topic groups and 137 canonical concepts; its exact labels/IDs are authoritative in `rajasthan_offline_catalogue.json` and the coverage CSV. The broader 14-subject/340-concept navigation catalogue remains separate.

## Subject order from the existing catalogue

The existing 340 concept rows across 14 navigation subjects remain the working catalogue. They are not proof that any one examination syllabus is complete.

1. Rajasthan History — 34 concepts
2. Rajasthan Geography — 32
3. Rajasthan Polity and Administration — 21
4. Rajasthan Art and Culture — 29
5. Rajasthan Economy — 21
6. Indian History — 23
7. Indian Geography — 20
8. Indian Polity — 25
9. General Science — 25
10. Hindi — 24
11. English — 21
12. Mathematics — 22
13. Reasoning — 23
14. Computer Awareness — 20

- [RTI, Women & Child Commissions](rajasthan-polity-administration/rti-and-women-child-commissions.md): Batch 23 adds 10 RTI and 20 commission drafts; all NEEDS_REVIEW.

- [Rajasthan Geography — Chambal River](rajasthan-geography/chambal-river.md): 17 direct questions from the CWC 2024 sub-basin report and Rajasthan Tourism; all NEEDS_REVIEW.
- [Chambal River direct-gap audit](RAJASTHAN_CHAMBAL_RIVER_INCREMENT_2026-12-11.md): source-page review, 17 IDs and duplicate/integrity checks.

## Latest supplementary topic notes

- [Rajasthan Geography — location, Aravalli and Eastern Plains](rajasthan-geography/location-aravalli-eastern-plains.md): 11 source-attributed candidates; all NEEDS_REVIEW.
- [Rajasthan Economy — industrial areas and renewable energy](rajasthan-economy/industrial-areas-and-renewable-energy.md): 16 candidates across industrial areas, solar, wind and power projects; all NEEDS_REVIEW.
- [Rajasthan Economy — heritage tourism](rajasthan-economy/heritage-tourism.md): 5 Jaisalmer heritage-tourism candidates; all NEEDS_REVIEW.
- [Low-depth parallel increment audit](RAJASTHAN_LOW_DEPTH_PARALLEL_INCREMENT_2026-12-11.md): full list of 35 new IDs, source register and duplicate/integrity checks.

## Subject progress trackers

- [Rajasthan History — all 34 catalogue topics](rajasthan-history/README.md). Work through the list in order and close each topic's coverage gaps before moving forward.
- [Rajasthan History — historical sources](rajasthan-history/historical-sources.md).
- [Rajasthan Geography — metallic minerals](rajasthan-geography-metallic-minerals.md).
- [Rajasthan Art & Culture — Architecture and Heritage](rajasthan-art-culture/architecture-and-heritage.md): Hill Forts (10) and Havelis (8) source-attributed drafts; all NEEDS_REVIEW and awaiting independent review.
- [Rajasthan Polity & Administration — Revenue Administration](rajasthan-polity-administration/revenue-administration.md): 10 source-attributed drafts from Land Records Rules and Apna Khata; all NEEDS_REVIEW.
- [Rajasthan Polity & Administration — Police Administration](rajasthan-polity-administration/police-administration.md): 10 drafts from the Rajasthan Police Act, 2007; all NEEDS_REVIEW.

## Historical Rajasthan offline snapshot after Batch 13 — 2026-12-08 (superseded)

The earlier main offline Rajasthan snapshot at that checkpoint contained **966 unique Hindi Q&A draft candidates** across 5 subjects, 28 main topic groups and 137 canonical concepts: History 490, Geography 114, Polity & Administration 135, Art & Culture 130, Economy 97. Candidate references appear in **91/137 concepts** and **46 concepts have no candidate references**. The CSV has 967 references because one existing candidate carries a related-concept cross-reference. These are Git/offline counts only; all 966 items remain NEEDS_REVIEW, are not PYQs, and have not been confirmed as live database records. See [Batch 13 source and duplicate audit](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-08-13.md).

## First content slice

- Subject: Rajasthan History
- Topic: Ancient History
- Main topic: Book Chapter 2 — राजस्थान के प्राचीन सभ्यता स्थल
- Notes: [Combined chapter-2 notes](rajasthan-history/ancient-history/ancient-civilization-sites.md)
- Child-site 1: Kalibanga — `catalog.rajasthan_history_ancient_history_kalibangan`, 311 KAL drafts (11 internal headings).
- Child-site 2: Ahar-Banas — `catalog.rajasthan_history_ancient_history_ahar_banas_culture`, 57 AHB drafts.
- Child-site 3: Ganeshwar-Jodhpura — `catalog.rajasthan_history_ancient_history_ganeshwar_jodhpura`, 18 GJ drafts.
- Child-site 4: Bairat/Viratnagar — `catalog.rajasthan_history_ancient_history_bairat`, 12 BRT drafts.
- Current state: `DRAFTING / NOT COMPLETE`; the four book-chapter child-sites contain 389 drafts (KAL 311 + AHB 48 + GJ 18 + BRT 12). The separate Matsya Janapada concept adds 10 candidates in the same History offline asset, making that asset 399. All remain `NEEDS_REVIEW`; further child-site scope requires ToC/page confirmation. The book TOC image shows the Chapter 2 start at p.145, chapter questions at p.148 and next chapter at p.150. No exam-specific official-syllabus mapping is claimed.

## Standard for every notes file

Each notes file must include:
- stable catalogue concept ID and hierarchical subject/topic/subtopic;
- concise, unambiguous Hindi Q → A pairs (English terms in brackets where useful);
- source reference IDs with URLs and exact evidence locators;
- a topic checklist showing covered, not-applicable and still-missing knowledge-point dimensions;
- known source conflicts, uncertain claims and excluded myths/unsupported facts;
- explicit status and a next research/review action.

Do not create a fixed question-count ceiling. Add Q&As until all syllabus-relevant and source-supported examinable points have been considered, duplicates removed and independent review completed.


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


## 2026-11-10 — sequential topic rule

- Kalibanga now contains 287 AI-authored Hindi Q&A drafts (KAL-001–KAL-287), 3 separately labelled corroborative items and 2 ASI photographs. All Q&A remain NEEDS_REVIEW; the topic is not complete.
- User-directed workflow: finish Kalibanga first. Other subject drafts are parked; do not create fresh parallel question batches until the active topic passes its source, coverage, duplicate and independent-review gates.
- APK CI now also runs on documentation-note pull requests. Its APK represents the existing mobile app; documentation drafts are not automatically included in the app or live database.


## 2026-11-12 — hierarchy-first continuation

- Current review branch `content/kalibangan-single-topic-hierarchy-structure` keeps Kalibanga as one canonical topic and adds an 11-subtopic index inside that topic file.
- KAL-288–KAL-304 add 17 Hindi One-Liners under the existing “नगर-योजना, किलेबंदी, आवास और जल-निकासी” subtopic. They are AI-authored, source-located drafts, not PYQs, and remain NEEDS_REVIEW.
- The hierarchy examples are now permanent: dynasty histories stay under one dynasty subtopic; rulers are nested in chronological internal sections; a broad jewellery topic remains one parent topic with material/type/technique/region subtopics. No unrelated top-level topic proliferation.
- The new branch is not merged yet. No app code, database, migration, learner-visible verified content or APK changed.


- Latest subtopic extension: KAL-301–KAL-304 adds clay bonding-material colour and waterlogging, road reconstruction phases, incised floor tiles and street-side doors opening into courtyards. These remain within the same Kalibanga architecture subtopic. Review-branch total: 304 primary Q&A; all remain NEEDS_REVIEW.


## 2026-11-18 — hierarchy-first continuation

- Kalibanga review branch count is now 311 primary Hindi Q&A drafts (KAL-001–KAL-311), with KAL-305–KAL-311 added under the existing architecture subtopic from official ASI Part I printed pp. 130–131. All remain NEEDS_REVIEW; the page-image and figure checks are open.
- PR #115 remains an open review branch until all required checks pass. Flutter workflow SDK drift from 3.47.9 to 3.50.0 was the cause of the analyzer failure; the workflow is being pinned to the known-green 3.47.9 environment pending rerun.
- No Ahar-Banas, second subject, live DB publication, or phase transition is started by this update.


## 2026-11-18 — parent chapter workflow

Book chapters, not every internal site/subheading, are the main topic units. All relevant sites for a chapter must be nested below the same parent topic. For Rajasthan History Chapter 2, use [the combined ancient-civilization-sites file](rajasthan-history/ancient-history/ancient-civilization-sites.md); do not split Kalibanga and Ahar-Banas into separate main topics.


## 2026-11-18 — chapter 2 child-site question batches

The shared parent chapter now contains 358 primary Hindi drafts (KAL 311 + AHB 20 + GJ 18 + BRT 9); all remain NEEDS_REVIEW. New source locators are ASI *Indian Archaeology 1981–82 — A Review*, Ganeshwar excavation pp.61–62, and ASI Jaipur Circle Inventory entry 107, Bairat p.143, with PMML support for the two inscription names. No new main topic was created.

## 2026-11-22 — User-approved strict Rajasthan-first study sequence

The user has explicitly reset the content priority. Follow this strict sequence and do not begin Indian GK while any Rajasthan subject/topic has material coverage or review gaps:

1. **Complete Rajasthan History** — all existing catalogue concepts and book chapters: sources, ancient sites, dynasties, regional states, battles/treaties, architecture, 1857, peasant/tribal movements, Prajamandal, integration, freedom fighters, personalities and all remaining syllabus-backed history themes.
2. **Complete Rajasthan Geography** — physical/location, boundaries, divisions/districts, relief, climate, rivers, lakes, soils, forests, wildlife, protected areas, minerals, energy, irrigation, agriculture, population, maps and regional geography.
3. **Complete Rajasthan Polity & Administration** — constitutional/administrative structure, Governor, CM/Council, Assembly, High Court, districts/divisions, local government, Panchayati Raj, commissions, institutions and state administration.
4. **Complete Rajasthan Art & Culture** — folk deities/saints, sects, fairs/festivals, dances, music, instruments, paintings, architecture, handicrafts, textiles, ornaments, language/dialects, literature and regional traditions.
5. **Complete Rajasthan Economy** — state budget and economic review by year, agriculture, livestock, irrigation, industries, MSME, minerals, energy, tourism, infrastructure, employment, banking/cooperatives, poverty/development indicators and current state schemes.
6. **Complete remaining Rajasthan-specific syllabus areas** — census/demography, tribes, society, education, sports, awards, institutions, environment, schemes and Rajasthan current affairs. Add/extend canonical concept rows rather than create a parallel taxonomy.
7. Only after the Rajasthan completion gate is independently accepted, start **Indian GK** (History → Geography → Polity → Economy → Science/Technology → Art/Culture → national current affairs).
8. Only after Indian GK, cover **Hindi → English → Mathematics → Reasoning → Computer Awareness**, in that order unless a specific official exam syllabus requires a justified reorder.

### One-Liner coverage standard
- Keep the hierarchy Subject → one main topic/chapter → subtopic; show the whole topic in one coherent learner-facing unit. Subtopics are sections within it, not scattered unrelated topic cards.
- Draft concise Hindi question → direct Hindi answer, including English subject questions/answers in Hindi with only necessary English terms/examples retained.
- Use a high-yield checklist (definitions, identities, names, places, dates, sequence, classifications, differences, causes/effects, data/tables/maps, formulas/rules/exceptions and current facts where relevant). No fixed question count; include all important examinable points and avoid repetition/obscure trivia.
- Every factual draft has a reliable source URL and precise page/section/table/notification locator; mark source date for changing facts.
- AI-created content remains NEEDS_REVIEW until independent review. Do not label it VERIFIED or PYQ. Keep real PYQs and practice content separate.
- Finish one main topic fully (content coverage, source audit, duplicate audit, review status and ledger update) before starting another topic.

### Immediate active content
Resume Rajasthan History → Book Chapter 2 “राजस्थान के प्राचीन सभ्यता स्थल” in its canonical parent file. The current 368 candidate Q&A (311 KAL + 20 AHB + 18 GJ + 9 BRT + 10 MTS) are draft/review-pending, not a completed or verified topic. Complete the missing high-yield site coverage, reconcile source conflicts and exact/semantic duplicates, then continue the next history chapter in the supplied book order. India topics are explicitly deferred.

## 2026-11-22 — एक parent topic में पूरा पुस्तक-अध्याय

एक main learner topic पूरा chapter होगा; उसके सभी child sites/themes/subtopics उसी के अंदर रहेंगे। Rajasthan History Chapter 2 “राजस्थान के प्राचीन सभ्यता स्थल” के child units कालीबंगा, आहड़-बनास, गणेश्वर-जोधपुरा, बैराठ/विराटनगर और मत्स्य जनपद हैं। मौजूदा 368 Q&A drafts completion प्रमाणित नहीं करते; प्रत्येक child-site की coverage, source locator, duplicate और independent review gate बाकी है।

**वर्तमान content increment:** कालीबंगा KAL-001–KAL-240 हिंदी-प्रथम हैं (KAL-181–KAL-240 अभी PR #126 branch पर); SQL migration 0030 और offline APK JSON में parity regression जोड़ी गई। सभी drafts NEEDS_REVIEW ही हैं। पूरा Chapter 2 स्वीकार होने से पहले अध्याय 3 या India topics शुरू नहीं होंगे।


## 2026-11-23 — Current Chapter 2 inventory

The exact current Chapter 2 parent file contains 376 question–answer candidates: KAL 311, AHB 26, GJ 18, BRT 11 and MTS 10. Markdown, migration 0030 and offline JSON reconcile at 376/376; exact normalized question-stem and Q&A-pair duplicates: 0. Full learner-facing Q&A text passes the Hindi-first lexical rule.

All entries remain NEEDS_REVIEW. The user has stated that they checked the set, but the formal review endpoint has not yet recorded per-item source-check audit events. Finish the protected review submission and Chapter 2 coverage gates before advancing to the next main topic.


## 2026-11-26 — Current Rajasthan History Chapter 2 inventory and next batch

Chapter 2 remains the active parent topic. The content branch `content/phase6-56-ahb-one-liners-027-032` adds AHB-027–AHB-032 to the existing Ahar-Banas child section. Chapter total is now **382 AI-authored Hindi-first candidate Q&A**: KAL 311 + AHB 32 + GJ 18 + BRT 11 + MTS 10. New facts cover copper-working furnaces, Balathal pottery kilns, Ahar's source-specific ceramic phases, and middle/late settlement and pottery transitions.

Canonical Markdown, migration 0030 + new migration 0031, and the Flutter offline asset are being kept in parity. All 382 remain `NEEDS_REVIEW`; source-page visual re-check, official exam-syllabus mapping, independent per-item audit, live database migration status and learner publication remain outstanding. No PYQ/VERIFIED claim is made. Finish the entire Chapter 2 parent and its five nested child-site audits before Chapter 3 or Indian GK.

## 2026-11-27 — Ahar-Banas content continuation AHB-033–042

The Ahar-Banas child-section now contains **42 Hindi-first AI-authored draft Q&A**. Ten new items add RBSE textbook facts on Dhoolkot, burial goods, possible textile-printing blocks, Gilund excavation history/phases/pottery/artifacts and fired-brick use; AHB-041 records a source-attribution difference rather than flattening it, and AHB-042 captures the research interpretation of growing Harappan trade contacts after c.2600 BCE. Chapter 2 total: **392** (KAL 311 + AHB 42 + GJ 18 + BRT 11 + MTS 10). New SQL migration 0032 and the bundled Flutter JSON are updated together. Every one of the 392 candidate rows remains NEEDS_REVIEW. Page-image inspection, independent review, official exam-syllabus mapping, live database reconciliation and semantic duplicate review remain open; Chapter 2 is not complete.


## 2026-11-27 — Ahar-Banas source correction

The follow-up source check corrected two items without changing the 392-row chapter total. AHB-041 now reports the RBSE textbook's excavation sequence (Akshayakirti Vyas, 1953; then R.C. Agrawal and H.D. Sankalia) without treating the earlier S23 note as a proven contradiction. AHB-042 cites S30's precise statement on growing Harappan contact after 2600 B.C., printed p.5. Forward migration 0033 only updates still-review-pending rows and preserves any reviewer decision. All 392 remain NEEDS_REVIEW; no live database apply is claimed.


## 2026-11-27 — Ahar-Banas one-liner continuation AHB-043–048

Six additional Hindi-first AI-authored draft Q&A were added from INFLIBNET/e-PG Pathshala, Chapter 27, §4: Ojiyana terracotta animal figurines, Balathal satellite sites and planned lanes, X-ray diffraction evidence interpreted as a regional trade centre, Tan Ware forms, and functional differences between fine/coarse pottery. Ahar-Banas now has 48 drafts; this branch's Chapter 2 total is 398 (KAL311 + AHB48 + GJ18 + BRT11 + MTS10). Migration 0034 and offline JSON are intended to match. All 398 remain NEEDS_REVIEW; no PYQ/VERIFIED claim, live DB apply or complete-Chapter-2 claim is made.


## 2026-11-27 — Ahar-Banas latest branch inventory AHB-001–048

The source correction PR #132 is merged into main at `5d8e8fe6611c781477894b1931fc67e32ba515cd`. The follow-up branch `content/phase6-56-ahb-one-liners-043-048` adds six S24-backed Q&A and contiguous migration 0034, bringing this branch's Chapter 2 total to **398** (KAL311 + AHB48 + GJ18 + BRT11 + MTS10). All 398 remain NEEDS_REVIEW; main remains 392 until this content PR merges. Exact normalized duplicate tests are added. PR #129 delta cursor index is next migration 0035. No live DB publication, source-page visual review, independent reviewer approval or Chapter 2 completion is claimed.


## 2026-11-27 — Offline Rajasthan library implementation

The Flutter implementation adds a dashboard entry to a self-contained offline study library. It loads the existing Chapter-2 asset plus the 88-row cross-subject draft batch and the 137-concept catalogue. Subject, main topic and subtopic navigation is available without an API connection; every row shows Hindi Q&A and source evidence. The implementation rejects an invalid bundle count or any item missing Hindi status, HTTPS source or evidence. Flutter tests and exact-head APK CI are pending; do not call this production-ready until those checks pass.


## 2026-11-27 — Rajasthan Offline Study Library APK

PR #135 is merged and the offline Flutter library is included in the latest verified CI APK. The dashboard entry opens five Rajasthan subjects without API connectivity and preserves subject → main topic → subtopic navigation. Bundle: 398 Rajasthan History Chapter-2 candidates and 88 parallel candidates across Geography, Polity & Administration, Art & Culture and Economy; 137 concepts and 486 Q&A total. Exact-head backend and Flutter CI passed; artifact ID 15179534142. The APK is debug-signed for testing, not a production/store-signed release. All candidates remain NEEDS_REVIEW; 105 catalogue concepts still have no question candidate and are explicitly marked “प्रश्न तैयारी में”.


## 2026-11-29 — Offline bundle update after PR #137

PR #137 merged at `71e72d4433259f31dd94467a052401159bd4d139`. The offline library now bundles **499** source-attributed Hindi-first candidates: History 398, Geography 40, Polity & Administration 29, Art & Culture 12 and Economy 20. The exact-head backend and Flutter tests/APK workflows passed; artifact [15302007924](https://github.com/snchat78-svg/AI-COMP/actions/runs/46240717566/artifacts/15302007924) was inspected. It is a CI debug-signed release-mode test APK, not store-signed.

The catalogue has 137 concepts: 35 candidate-bearing and 102 still empty. Every bundled item remains NEEDS_REVIEW; do not label any as VERIFIED or PYQ. The source notes, concept ledger and offline asset must stay in parity.


## 2026-11-30 — State Election Commission constitutional notes

- Rajasthan Polity & Administration now has **46** offline candidates; 14 new items RSEC-001–RSEC-014 sit under the existing `catalog.rajasthan_polity_and_administration_constitutional_and_statutory_bodies_state_election_commission` concept.
- The batch uses the Government of India 2024 Constitution edition, with exact Article 243K/243O/243ZA/243ZG/324 printed-page locators. It does not invent a fixed Commissioner tenure or current Rajasthan election statistics.
- The Rajasthan SEC “About Us” endpoint timed out during direct retrieval; Rajasthan-specific office-holder/rule/history facts remain excluded pending an accessible official source.
- All 14 candidates remain NEEDS_REVIEW; no actual PYQ or live DB publication.


## 2026-11-30 — Parallel Rajasthan content continuation

- **भूगोल → झीलें, बाँध एवं नहरें → जयसमंद झील:** RGEO-046–RGEO-054, 9 Hindi source-backed Q→A candidates from the Rajasthan Tourism “Jaisamand Lake” page.
- **कला एवं संस्कृति → लोक नृत्य एवं संगीत → लोक वाद्ययंत्र:** RAC-FI-001–RAC-FI-014, 14 candidates from the Rajasthan Tourism-hosted *Rhythm of the Desert* PDF (PDF pp.3–5).
- **अर्थव्यवस्था → कृषि एवं पशुपालन → डेयरी सहकारी समितियाँ:** RECO-021–RECO-026, 6 candidates from the Rajasthan Government Gopalan–Dairy Department “तीन स्तरीय संरचना” page.
- Total increment: 29; all are `NEEDS_REVIEW`, not PYQ. Exact normalized question-stem comparison against the prior 534-item bundle found no repeats.
- Offline assets after this content increment: **563** total candidates (History 402; Geography 54; Polity 46; Art & Culture 31; Economy 30), 137 canonical concepts. No live DB query/import or exam-specific syllabus approval is implied.


## 2026-11-30 — Parallel Rajasthan gap batch 2

- [Five-topic source-backed batch notes](RAJASTHAN_PARALLEL_GAP_BATCH_2026-11-30-2.md): 36 Hindi Q&A candidates across five existing concepts.
- इतिहास → प्रमुख राजवंश → राठौड़ वंश: HIS-RAT-001–006 (6).
- भूगोल → झीलें, बाँध एवं नहरें → पिछोला एवं फतेह सागर: RGEO-055–062 (8).
- राजव्यवस्था → स्थानीय स्वशासन → ग्राम पंचायत: RPO-GP-001–008 (8).
- कला-संस्कृति → मेले एवं त्योहार → बेणेश्वर मेला: RAC-BF-001–006 (6).
- अर्थव्यवस्था → कृषि एवं पशुपालन → प्रमुख सिंचाई परियोजनाएँ: RECO-027–034 (8).
- All 36 remain NEEDS_REVIEW. Exact normalized question stems were checked against the 563-candidate prior bundle; no exact repeats. No DB import, syllabus mapping or reviewer approval.


## 2026-11-30 — बैराठ मठ का चाँदी-सिक्का भंडार

- Chapter 2 के मौजूदा बैराठ/विराटनगर child-site में **BRT-012** जोड़ा: मठ में मिले 36 चाँदी के सिक्कों में 8 पंच-चिह्नित और 28 यूनानी/हिंद-यूनानी सिक्के। स्रोत D. R. Sahni की मूल उत्खनन रिपोर्ट, मुद्रित पृ.21; उपलब्ध scan third-party host पर है और स्वतंत्र समीक्षा बाकी है।
- Chapter 2 398 → 399; Bairat 11 → 12; पूरी offline library 599 → 600 candidates. Zero exact normalized question-stem collision against the previous 599.
- BRT-012 remains `NEEDS_REVIEW`; no DB import, syllabus mapping or PYQ/VERIFIED promotion. Exact-main CI/APK validation pending.


## 2026-12-01 — Parallel Rajasthan gap batch 3

- [Five-topic source note](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-01-3.md): 61 Hindi Q→A candidates across Kachwaha dynasty (5), Indira Gandhi Canal (12), Governor (24), Ramdevra Fair (9) and Textile Industry (11).
- Topic notes: [Major Dynasties](rajasthan-history/major-dynasties.md), [Indira Gandhi Canal](rajasthan-geography/indira-gandhi-canal.md), [Governor](rajasthan-polity/governor.md), [Ramdevra Fair](rajasthan-art-culture/ramdevra-fair.md), [Textile Industry](rajasthan-economy/textile-industry.md).
- Offline inventory: 661 unique candidates = Chapter 2 History 399 + History-parallel 15 + parallel subjects 247. Subject totals: History 414, Geography 74, Polity 78, Art & Culture 46, Economy 49.
- 54/137 Rajasthan concepts have candidate references; 83 remain empty. CSV concept-reference sum is 662 because existing RGEO-011 is cross-referenced to a second concept; unique item count is 661.
- Exact normalized stem check against the full previous 600-record bundle: 0 collisions. All 61 remain NEEDS_REVIEW. No live DB import/query, syllabus mapping, reviewer approval, VERIFIED/PYQ promotion or production APK release.


## 2026-12-02 — पाँच Rajasthan topic gaps का parallel content pass

- [Batch 5 source और semantic audit](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-02-5.md): 77 Hindi Q→A drafts — हाड़ा वंश 9, साबरमती नदी 9, पंचायत समिति 30, मरु महोत्सव 10, सड़क/रेल आधारभूत संरचना 19.
- Canonical topic notes: [प्रमुख राजवंश](rajasthan-history/major-dynasties.md), [नदियाँ एवं अपवाह तंत्र](rajasthan-geography/rivers-and-drainage.md), [पंचायती राज](rajasthan-polity/panchayati-raj.md), [मेले एवं त्योहार](rajasthan-art-culture/fairs-and-festivals.md), [सड़क एवं रेल आधारभूत संरचना](rajasthan-economy/road-rail-infrastructure.md).
- Offline inventory: 777 unique candidates; subject totals 430/91/114/64/78; 64/137 concepts candidate-bearing and 73 still without candidates. CSV reference sum 778 due one related-concept link.
- Hada HIS-HAD-005 was rewritten after a semantic near-match review. Panchayat Samiti items now use the complete official India Code Act file URL. Exact normalized stem collisions remain 0; the semantic shortlist decisions are in the source note.
- All 77 remain NEEDS_REVIEW. Live DB not queried; no exam-specific official syllabus mapping, reviewer approval, import, VERIFIED/PYQ promotion or production APK release.


## 2026-12-02 — Rajasthan gap batch 6

- [Batch 6 audit](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-02-6.md): 43 Hindi Q→A drafts under five existing concepts: [Haldighati](rajasthan-history/battles-and-treaties.md), [Major Dams](rajasthan-geography/lakes-dams-and-canals.md), [Zila Parishad](rajasthan-polity/panchayati-raj.md), [Ghoomar](rajasthan-art-culture/folk-dance-and-music.md), [Cooperatives](rajasthan-economy/cooperatives.md).
- Inventory 820; subject totals 438/103/122/70/87; 69/137 concepts have candidates and 68 remain empty. All additions NEEDS_REVIEW; live DB untouched.


## 2026-12-02 — Batch 5 official-source follow-up and rail locator correction

- S2–S4 (Bundi/Kota history), S7–S8 (Desert Festival) and S9 (Economic Review) official-source text excerpts were rechecked. Conflicting Bundi/Kota years remain excluded from candidate facts; the 2027 Desert Festival card is recorded as 18–20 February as of 2026-12-02.
- Economic Review railway locators: RECO-RR-018/019 printed p.162; RECO-RR-011–013 printed p.161. The 26.3 MB PDF page screenshots did not render; visual QA and independent reviewer approval remain open.
- Batch 6 has already added 43 candidates; current offline draft inventory is 820 unique, with 69/137 concepts candidate-bearing and 68 without candidate references. This is not live DB or verified coverage.


## 2026-12-02 — मध्यकालीन राजस्थान batch 7

मेवाड़, मारवाड़, आमेर-जयपुर, बीकानेर और जैसलमेर के पाँच-पाँच (कुल 25) Hindi Q→A drafts existing concept IDs के अंतर्गत जोड़े गए। [Topic note](rajasthan-history/medieval-rajasthan.md) में source register और review limits हैं। सभी NEEDS_REVIEW; कोई PYQ/VERIFIED claim नहीं। History parallel 39→64; offline total 820→845; History 438→463; live DB NOT_QUERIED.


## 2026-12-03 — Rajasthan History: बूंदी एवं कोटा (Batch 9)

- Added 11 source-located Hindi drafts HIS-BK-001–011 to the existing “मध्यकालीन राजस्थान → बूंदी एवं कोटा” concept. See [canonical notes](rajasthan-history/medieval-rajasthan.md#बूंदी-एवं-कोटा) and [source/duplicate audit](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-03-9.md).
- Offline inventory is now **885** unique candidates; History 479, Geography 109, Polity 130, Art & Culture 75, Economy 92. Candidate refs exist in 80/137 concepts; 57 remain empty. All 11 new items remain NEEDS_REVIEW; no DB publication or phase transition.


## 2026-12-04 — राजस्थान इतिहास: दिवेर का युद्ध (Batch 10)

- [Batch 10 source note](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-04-10.md): six Hindi Q→A candidates HIS-DEW-001–006 in the existing युद्ध एवं संधियाँ → दिवेर का युद्ध concept.
- Source locator: RBSE Class X History and Culture of Rajasthan, Chapter 1, printed p.14 / PDF p.25. The conflicting “1852” value on a separate Tourism page was excluded.
- Offline inventory: **891** unique candidates; History 485, Geography 109, Polity/Administration 130, Art & Culture 75, Economy 92; 81/137 concepts have candidate references and 56 remain empty.
- All additions are NEEDS_REVIEW; the PDF visual check, independent review and exam-specific syllabus mapping remain open. The 14-subject/340-concept navigation catalogue is still not proof of any exam's complete syllabus.

## 2026-12-04 — Chapter 2 official syllabus scope audit

- [Audit report](../reviews/CHAPTER_2_OFFICIAL_SYLLABUS_SCOPE_AUDIT_2026-12-04.md) records two official RPSC syllabus documents and their exact PDF locators.
- RPSC Senior Teacher Paper I broadly includes Rajasthan ancient-civilization sites and their importance; archived RAS Prelims 2021 covers prehistoric sites from Paleolithic to Chalcolithic/Bronze Age and ancient Rajasthan historical/cultural themes.
- These are broad-scope signals, not site-by-site approvals. KAL 311 + AHB 48 + GJ 18 + BRT 12 + MTS 10 = 399; all remain NEEDS_REVIEW. No new site or Q&A was added.


## 2026-12-06 — चित्रकला एवं हस्तशिल्प (Batch 11)

- [फड़ चित्रकला, नीली मृद्भांड कला और थेवा कला](rajasthan-art-culture/painting-and-handicrafts.md): 22 Hindi Q→A drafts across three pre-existing concepts; all NEEDS_REVIEW.
- [Source/duplicate audit](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-06-11.md). Proposed branch inventory 913; subject totals 485/109/130/97/92; 84/137 concepts candidate-bearing and 53 remain empty. Live DB NOT_QUERIED; no PYQ or VERIFIED promotion.


## 2026-12-07 — चित्रकला एवं हस्तशिल्प (Batch 12)

- [किशनगढ़ चित्रशैली और बंधेज/लहरिया](rajasthan-art-culture/painting-and-handicrafts.md): 28 नए Hindi Q→A drafts — किशनगढ़ 8, बांधनी 8, लहरिया 12 — दो pre-existing concept IDs के अंतर्गत।
- [Batch 12 source/duplicate audit](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-07-12.md) में official Rajasthan handicrafts pages, paragraph locators, etymology conflict और semantic shortlist दर्ज हैं।
- प्रस्तावित offline count 941 unique drafts; Art & Culture 125; candidate references 86/137; 51 concepts empty; CSV references 942. सभी NEEDS_REVIEW; live DB NOT_QUERIED.


**Current content proposal:** [PR #156](https://github.com/snchat78-svg/AI-COMP/pull/156) — 28 drafts for Kishangarh and Bandhej/Lahariya; all NEEDS_REVIEW and awaiting exact-head checks/review.



## 2026-12-10 — Batch 20: पर्वतीय दुर्ग

- [स्थापत्य एवं विरासत — पर्वतीय दुर्ग](rajasthan-art-culture/architecture-and-heritage.md): 10 Hindi Q→A drafts from the UNESCO World Heritage Centre entry; all NEEDS_REVIEW.
- [Batch 20 source and duplicate audit](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-10-20.md). No new concept IDs or live database/PYQ/VERIFIED records.


## 2026-12-10 — Batch 21: Revenue Administration and Havelis

- [राजस्व प्रशासन](rajasthan-polity-administration/revenue-administration.md): 10 Hindi Q→A drafts using the Rajasthan Land Records Rules and Apna Khata official portal.
- [हवेलियाँ](rajasthan-art-culture/architecture-and-heritage.md): 8 Hindi Q→A drafts from the Rajasthan Tourism Shekhawati page.
- [Batch 21 source and duplicate audit](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-10-21.md). Existing concepts reused; all candidates NEEDS_REVIEW.


## 2026-12-10 — Batch 22: Police Administration and Stepwells

- [Police Administration](rajasthan-polity-administration/police-administration.md): 10 Hindi Q→A drafts mapped to the existing Police Administration concept using the Rajasthan Police Act, 2007.
- [Chand Baori / Stepwells](rajasthan-art-culture/architecture-and-heritage.md): 10 Hindi Q→A drafts mapped to the existing Stepwells concept using Rajasthan Tourism.
- [Batch 22 source and duplicate audit](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-10-22.md). No new taxonomy IDs; all records remain NEEDS_REVIEW.


## Batch 25 study-note links

- [Language, Tribes & Traditions](rajasthan-art-culture/language-tribes-and-traditions.md): dialect and limited official scheduled-tribe list drafts; all NEEDS_REVIEW.
- [Public Finance](rajasthan-economy/public-finance.md): dated FY 2026–27 B.E. data; all NEEDS_REVIEW.
- [Batch 24 source QA](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-11-24-SOURCE-QA.md): text cross-check only; visual/independent QA pending.

## 2026-12-15 — Rajasthan Ko Jano full-book QA handoff

- The 300 Chapter 2–8 candidates pass structural checks for unique IDs/stems, existing concept resolution with matching subject/topic/subtopic labels, printed page ranges, Hindi, HTTPS source and `NEEDS_REVIEW`.
- Official PDF page-image access was attempted normally but the viewer returned an inaccessible/internal error. No page images or independent fact review; all 300 remain NEEDS_REVIEW.
- Exact-main CI and artifact evidence: backend [49439599227](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439599227), 742 passed / 14 warnings; Flutter [49439599598](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439599598), 60 tests + analyze + release APK verify/upload passed. CI artifact [16832319242](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439599598/artifacts/16832319242), SHA-256 `7a1e0070c123648e4c70911fb35e87516aef27dca78bd8101ea0c4b8b4a0eb6a`; Firebase distributable gate skipped.
- Current catalogue has 34 topic groups / 181 concepts; supplied handoff states 28 / 137. No hierarchy change made; this remains an explicit reconciliation item.


## CI regression correction — 2026-12-15

- First exact-HEAD Flutter run [49463908130](https://github.com/snchat78-svg/AI-COMP/actions/runs/49463908130) failed during Dart analysis only: the newly updated aggregate test had two missing semicolons. The same focused test also contained the former 2,008-row sum; it now explicitly loads and checks all 33 Class X Part 2 rows and asserts 2,041 total.
- Corrected subject attribution after reading the actual asset records: 10 History, 18 Geography, 2 Art & Culture, 3 Economy. Correct total bundle by subject: History 633, Geography 289, Polity 227, Art & Culture 719, Economy 173.
- Corrected History notes: Inscriptions gain RKJ10P2-022–024 (3); archaeology RKJ10P2-021 is counted under its new archaeology concept. All content remains NEEDS_REVIEW.


## RBSE Class X Rajasthan Ko Jano Part 2 — Chapter 7 — 2026-12-16

- [अध्याय 7 — राजस्थान में राजनैतिक संघर्ष और जन आंदोलन (186 Hindi draft one-liners)](RAJASTHAN_KO_JANO_CLASS10_PART2_CHAPTER7_INCREMENT_2026-12-16.md)
- स्रोत: मूल PDF पृ.69–91 / मुद्रित पृ.63–85; SHA-256 `4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb`.
- IDs `RKJ10P2-491–676`; 15 canonical concepts; नौ नए subtopics मौजूदा History topic groups में जोड़े गए। सभी NEEDS_REVIEW.
- Exact-source extraction/render [run 49802917594](https://github.com/snchat78-svg/AI-COMP/actions/runs/49802917594); 23 page images और exercise answer-key check complete.

## RPSC Senior Teacher 2025 — GK Group-D (16 July 2026)

- Hindi topic-wise questions and solutions: [RPSC Senior Teacher GK Group-D](hindi/RPSC_SENIOR_TEACHER_2025_GK_GROUP_D_TOPICWISE_QA.md) — 100 question candidates, all NEEDS_REVIEW.
- Machine-readable Previous Year Paper ledger: [candidate JSON](../sources/manual-paper-intake/RPSC_SENIOR_TEACHER_2025_GK_GROUP_D_TOPICWISE_CANDIDATES.json).
- Intake audit: [source, key discrepancies and gates](RPSC_SENIOR_TEACHER_2025_GK_GROUP_D_INGESTION_AUDIT_2026-12-19.md).
- The source PDF remains at `docs/sources/rpse gk .pdf`. No live DB write or learner-facing Previous Exam import has occurred.
