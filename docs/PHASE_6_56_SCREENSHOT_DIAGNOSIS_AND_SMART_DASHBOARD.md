# Phase 6.56 continuation — screenshot diagnosis and Smart Dashboard

**Date:** 22 November 2026  
**Status:** Investigation confirmed; offline-first student dashboard quick-start implemented on main on 2026-12-04. Exact-head CI for this increment is pending until the new commit is checked.

## Screenshot diagnosis

The user APK screenshot shows Rajasthan History with 34/34 child topics, 7 parent groups, 0 verified and 368 review-pending. This matches the intended publication boundary, not a reason to bulk-approve records.

The 368 Chapter-2 candidates are:
- कालीबंगा: 311
- आहड़-बनास संस्कृति: 20
- गणेश्वर-जोधपुरा संस्कृति: 18
- बैराठ / विराटनगर: 9
- मत्स्य जनपद: 10

They are AI-authored study-note candidates, not established previous-year questions. They remain `NEEDS_REVIEW`. The learner verified route returns only independently approved records; the separate pending lane/local APK fallback displays drafts with a clear review-pending label. A topic catalogue entry is not proof of complete content coverage.

## Current content checkpoint

PR #123 merged into main at `a3900af50fd5eb8dc13b8db335fc86c911bfe071`. KAL-001–KAL-180 have Hindi-first prose, synchronized across canonical notes, migration 0030 and the offline APK asset, with 60/60 parity for the latest batch. All remain `NEEDS_REVIEW`. Next bounded language batch: KAL-181–KAL-240.

## Work order — issue #124

1. Reconcile verified and pending counts across API, database migration and local fallback; preserve status separation.
2. Exercise the independent reviewer path against exact source bytes/locations, answer correctness, source authority, Hindi clarity, duplicate risk and syllabus applicability. No self-approval or bulk status update.
3. Redesign the Question Bank and home dashboard with an attractive Hindi-first hierarchy, accurate topic progress, distinct verified/draft/PYQ/practice lanes and useful next actions. Preserve auth/email verification, existing tests and previous-paper flows.
4. Continue KAL-181–KAL-240 only with exact notes ↔ SQL ↔ APK asset parity, source locators and regression tests.
5. Run backend tests, Flutter analyze/widget tests, release APK build and artifact verification on the exact merged main head.

## Acceptance boundaries

- Do not mark any AI-authored question `VERIFIED` or PYQ without an independent source review and audit record.
- Do not infer complete syllabus coverage from the 34-topic catalogue or a raw question count.
- Do not mark Phase 6.56 complete or start Phase 6.57 until official syllabus/source identity, live migration and authentic-data mobile E2E gates are proven.
- A merged PR is not proof of a post-merge APK artifact. Record the exact main workflow and artifact ID/hash before saying a new APK is ready.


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


## 2026-11-23 — Current inventory, user review statement and publication gate

The latest canonical Markdown, migration 0030 and offline JSON contain 376 rows, not 368:

- कालीबंगा: 311
- आहड़-बनास संस्कृति: 26
- गणेश्वर-जोधपुरा संस्कृति: 18
- बैराठ / विराटनगर: 11
- मत्स्य जनपद: 10

Static reconciliation found 376/376 matching IDs and Q&A values across all three Git artifacts, with zero exact normalized question-stem or Q&A-pair duplicates. The repository import-count regression test had stale 368 / AHB-20 / BRT-9 expectations; those are being corrected to the current 376 / AHB-26 / BRT-11 inventory.

The user stated that they have checked the questions. This statement is preserved as a user attestation, not as a completed API review event. The existing independent reviewer route requires the separate server-side review token; each VERIFIED decision must write reviewer identity, source-check time and review note to the append-only audit. Until that endpoint succeeds, all 376 remain NEEDS_REVIEW and the learner VERIFIED count must not be inflated.

The dashboard should show the reconciled 376 pending count by child-site, show verified and pending separately, and show source-check/audit status without treating catalogue counts as topic completion. Phase 6.56 remains IN_PROGRESS; Phase 6.57 remains PLANNED; Phase 6.58 remains BLOCKED.


## 2026-11-29 — Authenticated delta/cache follow-on work

A new clean Phase 6.56 continuation branch, `phase-6-56-content-delta-cache-v2`, ports the existing authenticated manifest/delta route and Flutter verified-content cache. It keeps pending Chapter-2 drafts out of the published cache/API. The old timestamp cursor could miss a late-committing transaction; the new cursor uses a database-assigned revision serialized by a transaction-scoped advisory lock acquired before row writes. The cache preserves importance descending ordering.

The branch adds a non-destructive migration 0035, backend cursor/tombstone tests, a PostgreSQL trigger integration fixture and Flutter cache ordering tests. Exact-head CI and release test APK verification are still pending. No live DB migration, real-device authenticated E2E or Phase 6.56 completion is claimed.


## 2026-12-04 — Offline-first student dashboard quick-start

- Continued Phase 6.56; no new phase and no duplicate study store or navigation tree was created.
- Fixed the primary home-screen blocker: the hero action no longer depends on API connection or a selected online subject. Start studying offline opens the existing bundled Rajasthan Study Library directly.
- Removed the duplicate offline-open button from the Study Library card. The card now explains offline availability and keeps the existing online subject selector/question-bank route separate.
- The dashboard status distinguishes synced progress from offline study readiness; existing Firebase auth, verified-email gate, API token handling, online progress, test creation, resume/result flows and server publication rules are unchanged.
- Added a widget regression that taps the primary dashboard action with Firebase/API disabled and verifies the five-subject offline library opens.
- Current main content inventory at the UI increment: 885 distinct candidate IDs across five Rajasthan subjects (History 479; Geography 109; Polity/Administration 130; Art & Culture 75; Economy 92), 137 catalogue concepts, 80 candidate-bearing and 57 without candidates. The 2026-12-04 parallel Phase 6.56 content increment adds six RBSE source-located Dewair candidates to the same existing concept: the bundle now has 891 candidates (History 485), 81/137 candidate-bearing and 56 without candidates. All bundled candidates remain NEEDS_REVIEW; every row has a source URL/evidence locator. This is a study-draft inventory, not VERIFIED questions or PYQs.
- The existing parent-main CI for cc420ec passed backend pytest/API-container build and Flutter analyze/mobile tests/release-mode APK verification. Artifact 15722235844 is a CI test artifact; Firebase distributable gate was skipped. The UI change below requires fresh exact-SHA CI and a fresh APK artifact.
- Acceptance still open: official exam source/syllabus identity and complete reviewed mapping, independent content/source approvals, production database/live learner counts, authenticated real-device E2E and distributable signing. Phase 6.56 remains IN_PROGRESS; 6.57 remains PLANNED; 6.58 and Phase 2.2 remain BLOCKED.


## 2026-12-04 — Parallel content continuation: Dewair (Batch 10)

- Starting main: 8ab3e85fc2ffd3b656d972e873472177f743d5d9. Added six candidate Q&A records under the existing Dewair concept; no new hierarchy.
- Source: official RBSE Class X History and Culture of Rajasthan, printed p.14 / PDF p.25. A separate Tourism-page date “1852” was excluded due to conflict with the RBSE context. PDF screenshot visual check was unavailable, so independent review remains mandatory.
- Offline totals: 891 unique, History 485, Geography 109, Polity 130, Art & Culture 75, Economy 92; 81/137 populated, 56 empty; CSV refs 892. All 891 remain NEEDS_REVIEW.
- Asset, SQL migration 0037, notes, coverage CSV, Python and Flutter integrity assertions updated in the content increment. Exact-head backend/Flutter CI and APK inspection pending.
- Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED.


## 2026-12-04 — Data-driven student dashboard inventory

- Phase 6.56 continues on clean branch `ui/phase-6-56-student-dashboard-library-overview`, based on main `736b0f7ff9c08223e7862fe1c37399d1d3786705`; [PR #149](https://github.com/snchat78-svg/AI-COMP/pull/149); no new phase or duplicate content store.
- The dashboard now calls the same validated offline-bundle loader as the Rajasthan Study Library and shares its Future with the opened library screen. Its four overview values are computed from the loaded data: 5 subjects, 28 main topic groups, 137 subtopics and 891 review-pending Q&A candidates.
- The status note explicitly says the bundled Q&A are review-pending study drafts, not VERIFIED questions and not previous-year papers. No counts are presented as live database or syllabus-coverage counts.
- Added a widget regression for all four asset-derived counts and the review/PYQ separation. Existing login, verified-email gate, API setup, online progress, adaptive test, saved-session and subject/topic navigation behavior is unchanged.
- No source candidate, question ID, taxonomy, CSV coverage row or production database record was added or promoted. All 891 offline candidates remain NEEDS_REVIEW. Exact PR-head CI is pending.
- Phase states remain: 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED; Phase 2.2 BLOCKED.

- Exact-head Flutter run [47278222855](https://github.com/snchat78-svg/AI-COMP/actions/runs/47278222855) passed analysis but initially reported 44 passed / 1 failed: the new widget test's `pumpAndSettle` timed out while the real asset Future was still loading and the indeterminate progress indicator was animating. Existing dashboard navigation tests passed. The final regression uses a small in-memory `OfflineStudyLibraryData` fixture (2/3/4/9) to verify the dashboard renders values from its supplied model rather than hard-coded UI constants. Production default loading is unchanged and still uses the strict validated asset loader. Rerun both required workflows on the corrected final PR head.


## 2026-12-04 — Latest APK screenshot diagnosis and learner-facing correction

The user supplied two screenshots from the installed app. The current view showed (a) an 891 `One-Liners` count in the offline library, (b) 891 `Review-pending Q&A` on the Preparation dashboard, and (c) a separate `Choose online subject` control and subject-open button embedded inside Study Library.

This increment replaces that learner-facing treatment:

- Hide aggregate pending-candidate counts from the dashboard and offline library. Keep the stored review status unchanged. Study material that has not passed independent review is shown in a neutral `अध्ययन नोट्स` lane, not falsely labelled `VERIFIED`.
- Remove the second/online subject selector from the Study Library card. Show one combined subject list: the five currently bundled offline Rajasthan subjects plus any distinct subjects from the live API catalogue. Catalogue-only subjects carry an explicit internet-required label; the catalogue does not itself imply their content has been downloaded or is ready offline.
- Move subject selection into the Quiz section and require an explicit learner choice. Each newly generated subject test receives a fresh persisted shuffle seed; TestEngine shuffles the eligible subject-specific accepted/answer-verified set. Review-pending note rows cannot enter the quiz.
- Provide a separate Previous Exam Papers card. It reuses the existing official paper and verified answer-key reader. If the source pipeline has no eligible record, the UI shows an honest empty state rather than fabricating a paper or answer. Scheduled/automatic display still depends on Phase 2 official-source reachability and successful paper + answer-key verification; this has not yet been proven live.
- Added widget/backend regression coverage for hiding the 891 total, library subject merging/deduplication, the internet-required marker, Previous Exam entry, and fresh random quiz seeds.

**Data safety:** the 891 bundled candidates (five Rajasthan subjects) remain `NEEDS_REVIEW`. This increment does not convert them to VERIFIED, import them into production, call them PYQs, or bypass the independent reviewer. Phase 6.56 remains IN_PROGRESS; live official source bytes/hash, complete syllabus inventory/mappings, independent review, production data parity and authentic-data device E2E remain gates.

**Implementation branch:** `ui/phase-6-56-unified-study-quiz-previous-papers-2026-12-04`. This record describes the work in progress; do not call it merged or APK-verified until exact-head backend + Flutter/APK CI and PR acceptance are recorded.


**Refinement:** The Previous Exam card no longer depends on the Quiz's selected subject. It opens a dedicated subject list, then the subject's existing topic tree with historical questions selected first. Quiz selection remains independent. Shuffle seeds are generated within the persisted 32-bit integer column's valid range, with a regression test for the bound.

## 2026-12-05 — Dashboard learning actions first (Phase 6.56)

- Starting point: live main HEAD 8a7ca6641493bc0570e5cfbdc7793f1fa11312b6, after PR #152 merged.
- New clean branch: ui/phase-6-56-dashboard-learning-actions-first-2026-12-05; PR [#153](https://github.com/snchat78-svg/AI-COMP/pull/153), implementation head 7fab862e9a537b2042f43227310376dcd20a3318.
- Moved the existing Quiz card directly after Study Library and before Previous Exam / API connection settings. Added a student-facing “Choose your next step” section and stable widget keys. The dashboard's visible learning order is now Study Library → Quiz → Previous Exam Papers → connection settings; progress, weak topics and recent sessions remain below.
- Added a widget regression asserting the action order. Existing explicit subject selection, answer-verified quiz eligibility, Previous Exam subject browser, offline library and connection gating are reused without adding a new flow.
- Presentation/order only: no candidate data, subject taxonomy, verification state, API contract, auth, live DB, production migration or secret was changed. All 891 bundled candidates remain NEEDS_REVIEW; no PYQ/VERIFIED claim.
- Phase status unchanged: 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED; Phase 2.2 BLOCKED. Exact PR-head backend, Flutter tests and release test-APK artifact must pass before accepting this UI increment.
