## 2026-12-24 — Rajasthan river-basin area increment (Batch 28)

- Added five Hindi one-liner drafts RGEO-RBC-001–005 under the existing Rajasthan Geography → नदियाँ एवं अपवाह तंत्र → अपवाह बेसिन एवं नदी वर्गीकरण concept.
- Source: Central Ground Water Board, Western Region Jaipur, Ground Water Year Book Rajasthan 2021–22, Table 4 “Distribution and Density of NHS (monitored) in River Basins”, printed p.16 / PDF p.25. Date-stamped values: Shekhawati 9,751; Ghaggar 5,202; Banganga 8,583; Sukli 990; West Banas 1,831 sq km. These are the report's 2021–22 table values, not claimed as current updates.
- Exact/semantic duplicate preflight across the 17 Rajasthan JSON assets found no existing basin-area Q&A for these five basin/value pairs. Coverage ledger now shows 148/267 Rajasthan concepts with Git candidates and 119 still empty; the total candidate reference count is 1,627. The concept already had three separate Class X Chapter 1 candidates; the combined concept count is now eight. No new concept, topic or hierarchy.
- A separate CGWB Master Plan (2020) describes 14 basins, while the 2021–22 Year Book says 15 main basins; no “total basins” question was created and the counts were not merged.
- The Year Book text and Table 4 were searchable. The supported PDF screenshot call for PDF p.25 returned “URL is not accessible via this tool”; no image-based QA is claimed. All five additions remain NEEDS_REVIEW and require independent review.
- Subject totals: History 599, Geography 240, Polity & Administration 217, Art & Culture 412, Economy 158.
- Offline bundle grows from 3,031 to **3,036** rows; the parallel-subject asset grows from 1,047 to **1,052**, with Geography from 235 to **240**. Asset count remains 16. No core DB seed, live DB query/write, migration, syllabus approval, PYQ/VERIFIED promotion or Previous Exam publication.

> **Scope note (2026-12-22):** This markdown and companion CSV track the separate Rajasthan offline one-liner/study-note candidate library. SR-6–SR-10 Previous Paper appearances are recorded separately in `docs/sources/manual-paper-intake/GK_20_DEC_2026_SR6_TO_SR10_QUESTION_TRACKER.csv` and paper-specific candidate assets; do not add those records to one-liner totals or treat either count as live DB/verified content.

## 2026-12-17 — RBSE कक्षा 10 राजस्थान को जानो भाग 2, अध्याय 10 coverage handoff

- Chapter 10 **प्रगतिशील राजस्थान** से 146 हिन्दी offline Q&A drafts `RKJ10P2-878–1023` जोड़े गए; printed pp.103–112 / PDF pp.109–118. 22 concepts mapped; 16 new subtopics existing topic groups के भीतर. सभी `NEEDS_REVIEW`.
- Catalogue: 5 subjects / 41 parent groups / 276 concepts. Coverage CSV में 266 राजस्थान coverage rows हैं; Chapter 10 के 16 नए concept rows में `seed_candidates_in_git=0` ही है क्योंकि ये source-specific offline drafts हैं, core DB seed rows नहीं. Existing core-seed counts unchanged हैं; core seed reference sum 1,622 बना हुआ है.
- Offline question bundle 3,031 rows / 16 assets; duplicate preflight: 0 ID collisions, 0 normalized exact-stem collisions against previous 2,885 offline rows. Extraction/render run [#50057045209 SUCCESS](https://github.com/snchat78-svg/AI-COMP/actions/runs/50057045209), artifact #17117923627.
- Chapter 10 source asset, loaders, pubspec, coverage ledger and Python/Flutter tests updated. Full audit: `docs/study-notes/RAJASTHAN_KO_JANO_CLASS10_PART2_CHAPTER10_INCREMENT_2026-12-17.md`.
- Chapter 8 (printed pp.86–93 / PDF pp.92–99) remains extraction/render-only; question integration is outstanding. Chapter 10 was prioritized at the user's explicit request. Independent review and official syllabus mapping remain pending.

**NEXT ACTION:** verify Python/Flutter CI on the latest main HEAD; independently review Chapter 10 and map it to the chosen exam syllabi; then complete Chapter 8 question extraction, duplicate screening and offline integration.

---

## 2026-12-17 — RBSE कक्षा 10 राजस्थान को जानो भाग 2, अध्याय 9 (Phase 6.56)

- स्रोत: repository में सुरक्षित `docs/sources/Rajasthanpart2_ class 10.pdf`; SHA-256 `4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb`. अध्याय 9 **राजस्थान का आर्थिक एवं राजनीतिक परिदृश्य** — मुद्रित पृ.94–102 / PDF पृ.100–108; अध्याय 10 PDF पृ.109 से शुरू.
- **201 हिन्दी प्रश्नोत्तर** जोड़े, IDs `RKJ10P2-677–877`; 3 विषयों और 27 concepts में: अर्थव्यवस्था 119, भूगोल 18, राजव्यवस्था/प्रशासन 64. सभी `NEEDS_REVIEW`.
- सात नए subtopics तीन मौजूदा Economy topic groups के भीतर जोड़े; कोई नया parent topic group नहीं. Offline catalogue अब **5 subjects / 41 topic groups / 260 concepts**. Coverage CSV में सात supplementary concepts जोड़े; core DB seed count 0 और live DB `NOT_QUERIED_LIVE_DB`.
- Duplicate preflight: पिछले 2,684 offline rows के विरुद्ध 0 ID collisions, 0 normalized exact-stem collisions; Chapter 9 batch में 0 exact duplicate stems. Offline bundle कुल **2,885 rows / 15 JSON assets**.
- Asset loader, `OfflineStudyLibraryScreen`, `pubspec.yaml`, Python bundle test, Flutter loader test और offline-library screen test सभी Chapter 9 के लिए अपडेट किए गए. Dashboard, login, navigation, quiz/Previous Exam eligibility और live DB नहीं बदले.
- Extraction/render workflow [run #50008790967 SUCCESS](https://github.com/snchat78-svg/AI-COMP/actions/runs/50008790967), artifact #17094847391. प्रश्न और page locators का विस्तृत record: [अध्याय 9 audit](docs/study-notes/RAJASTHAN_KO_JANO_CLASS10_PART2_CHAPTER9_INCREMENT_2026-12-17.md).
- सभी rows NEEDS_REVIEW; स्वतंत्र विषय-विशेषज्ञ समीक्षा, official exam-syllabus mapping और PYQ सत्यापन बाकी. Phase 6.56 IN_PROGRESS; Phase 6.57 planned/gated; Phase 6.58 और Phase 2.2 blocked. Code CI final main HEAD पर अलग से verify करना है.

**UPDATED HANDOFF:** Chapter 10 अब उपयोगकर्ता की प्राथमिकता पर शुरू और integrate है (146 candidates). Chapter 8 extraction/render-only backfill gap है; इसके प्रश्नों का duplicate-screened offline integration बाकी है. Chapter 9/10 independent review और official exam-syllabus mapping भी लंबित हैं.

---

## 2026-12-16 — RBSE Class X Rajasthan Ko Jano Part 2, Chapter 6 (Phase 6.56)

- Chapter 6: **1857 का स्वतंत्रता संग्राम एवं राजस्थान**, printed pp.54–62 / PDF pp.60–68 of `docs/sources/Rajasthanpart2_ class 10.pdf` (SHA-256 `4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb`).
- Added **124 Hindi one-liner candidates** `RKJ10P2-367–490` across ten new subtopics under the existing History topic **स्वतंत्रता आंदोलन एवं राजस्थान का एकीकरण**. No duplicate main topic. All `NEEDS_REVIEW`.
- Distribution: causes/cartridge 16; national spread 10; Rajasthan cantonments 9; Nasirabad–Neemuch 13; other princely states 10; Erinpura–Auwa–Chelawas 20; Kota 16; Tantya Tope 10; revolt nature/leaders 5; consequences 15.
- Nine source page renders completed and visually checked. Independent historian review and exam-specific syllabus mapping are pending. No PYQ/verified/Previous Exam/quiz promotion and no live DB write.
- Offline bundle now **2,498 candidates / 13 assets**, 5 subjects / 41 main topic groups / 244 concepts. Chapter 6 source asset is wired in LocalQuestionBankDrafts, OfflineStudyLibraryScreen and pubspec. Regression tests added/updated.
- Full audit: [Chapter 6 increment audit](docs/study-notes/RAJASTHAN_KO_JANO_CLASS10_PART2_CHAPTER6_INCREMENT_2026-12-16.md).

**NEXT ACTION:** finish Python and Flutter CI fixes, then independent historical fact-review and separate official exam-syllabus/PYQ mapping before any promotion.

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

## Supplementary textbook asset — 2026-12-14

RBSE Class IX *Rajasthan Ko Jano–Bhag 1: Dharohar evam Sanskriti* Chapter 1 adds 13 Hindi candidates `RKJ9-001–013` to existing concepts only. They are bundled in `apps/mobile/assets/question_bank/rajasthan_ko_jano_class9_part1_drafts.json`, all `NEEDS_REVIEW`. The canonical CSV remains the core concept-seed coverage ledger; it is not the complete count of supplementary Class IX textbook asset rows. Item-level locators and duplicate audit: [Chapter 1 audit](study-notes/RAJASTHAN_KO_JANO_CLASS9_PART1_CHAPTER1_INCREMENT_2026-12-14.md). Current offline bundle total is 1,708; no live DB query or write occurred.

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

## Previous offline-bank baseline before Class IX Adhyayan addition

Before adding this batch, the offline bank contained **1,621 unique Hindi Q&A draft candidates**: History 599, Geography 235, Polity & Administration 217, Art & Culture 412, Economy 158. The current total after the 74-row increment is 1,695.

## 2026-12-13 — RBSE Class IX Rajasthan Adhyayan Part-I: six-chapter One-Liner increment

- Added 74 Hindi Q&A drafts `RADHYAN9-001–074` across six chapters: 15 / 13 / 11 / 14 / 12 / 9.
- Existing-topic counts: History 19, Geography 27, Art & Culture 6, Economy 12, Polity & Administration 10. All use 39 existing database-seeded concept IDs. No subject or topic created.
- Exact normalized-stem and ID checks against all previous 1,621 offline drafts found zero collisions; two similar questions were excluded.
- Source: 86-page RBSE Class IX `Rajasthan Adhyayan Bhag-I` PDF. Web PDF text extraction and contents were available, but local binary download and visual page screenshots were not. Chapter-wise solutions were secondary checks; all rows remain NEEDS_REVIEW.
- Offline bank total: **1,695**. No live DB query/write; no question promotion, PYQ or quiz admission. Dashboard/navigation/topic hierarchy unchanged. Audit: [Class IX Adhyayan batch](study-notes/RAJASTHAN_ADHYAYAN_CLASS9_PART1_FULL_BOOK_BATCH_2026-12-13.md).

**Latest snapshot:** **1,695 unique Hindi Q&A draft candidates** across 5 Rajasthan subjects, 30 main topic groups and 147 concepts: History 618, Geography 262, Polity & Administration 227, Art & Culture 418, Economy 170. The Rajasthan CSV ledger has 1,622 candidate references (one retained related-concept cross-reference). All candidates remain `NEEDS_REVIEW`; none are verified PYQs or confirmed live DB rows. All 147 offline concepts have direct candidate coverage. RBSE full-book batch `RBSE-HC-001–140` adds 140 questions; Chapter 4 now has 72 candidates including the preserved `RAC-DRESS-001–064`.

## 2026-12-13 — Class IX Rajasthan One-Liner input pilot (6 SQL-staged candidates)

A bounded pilot adds six Hindi candidates from RBSE Class IX Rajasthan Ko Jano Part-I: Dharohar evam Sanskriti (2026–27), Chapter 8, using three already-existing database concepts: Hill Forts (1), Heritage Tourism (4) and National Parks and Sanctuaries (1). Migration 0039_phase_6_56_class9_rajasthan_world_heritage_pilot.sql carries IDs RBSE9-WH-001–006; each has a UNESCO factual source URL, RBSE Chapter 8/page 78 curriculum context, evidence note, content hash and NEEDS_REVIEW status. Initial PostgreSQL test run 49113206488 found that District-wise Tourist Places is only offline-catalogue metadata and is not seeded in DB. The mapping was corrected to existing DB-seeded concepts; corrected exact-head CI run [49113857736](https://github.com/snchat78-svg/AI-COMP/actions/runs/49113857736) passed: 739 tests, 14 warnings, API image build successful. This is disposable PostgreSQL CI evidence only; live DB remains unqueried and unapplied.

The official RBSE PDF URL was identified, but its bytes could not be retrieved in this work unit. The question fact sources are UNESCO records/reports. The six SQL rows are not included in the 1,621 offline draft count; live DB remains unqueried/unmodified. No new topic IDs or dashboard/mobile changes were made. See [the pilot audit](study-notes/RAJASTHAN_CLASS9_KNOW_I_WORLD_HERITAGE_PILOT_2026-12-13.md).

## 2026-12-13 — RBSE Class X History and Culture of Rajasthan: full-book first pass

- The user supplied the complete scanned RBSE Class X textbook PDF. Its contents list 11 chapters, printed pp.1–168. A chapter-spanning first-pass set of **140 new Hindi one-liner Q&A drafts** `RBSE-HC-001–140` was added; every row carries the official RBSE PDF URL and printed-page locator.
- Chapter distribution (Ch.1–11): **10, 17, 10, 8, 13, 13, 8, 14, 10, 22, 15**. Chapter 4 adds eight p.64 questions while preserving all prior `RAC-DRESS-001–064`, bringing that concept to 72 candidates.
- Bundle total: **1,621** (1,481 prior +140). Subject totals: History 599, Geography 235, Polity & Administration 217, Art & Culture 412, Economy 158. Offline hierarchy: 147 concepts /30 main topic groups; each now has direct candidate coverage.
- Ten new offline concept IDs were added: folk deities, other fairs, other painting styles, folk-art forms, folk songs, folk theatre, other folk dances, Rajasthani literature, tourist places and important personalities. These are in the offline catalogue and CSV but not yet seeded into the API-backed online topic list.
- Exact question stems and IDs were compared against the prior 1,481 records and within this increment; no collisions found. All 140 remain `NEEDS_REVIEW`; this source pass is not independent reviewer approval or PYQ verification. Live DB `NOT_QUERIED`; migration 0038 unapplied; no DB writes.
- Phase 6.56 remains `IN_PROGRESS`; 6.57 `PLANNED`; 6.58 and Phase 2.2 `BLOCKED`. Batch 27 / Phase 6.57 remain gated by the independent Batch 26 review and topic-completeness acceptance.

## 2026-12-13 — Batch 26 p.63 child-ornament completion (2 additional questions)

Added `RAC-DRESS-063–064` to the existing Traditional Dress & Ornaments concept. The official RBSE searchable text places the children's hansuli/kade/moti-or-loong list and the name `kaddulya` immediately before the printed p.63 footer; both locators are printed p.63 / PDF page 73. The following najarya and solid-gold murki lines occur after that footer and remain excluded as p.64. The two new candidates have distinct IDs and stems, remain `NEEDS_REVIEW`, and do not clear the page-image/independent-review gate.

## 2026-12-13 — Batch 26 RBSE pp.59–63: 22 additional questions

Added `RAC-DRESS-041–062` to the existing Traditional Dress & Ornaments concept using the official RBSE searchable text for Chapter 4, printed pp.59–63 (p.64 excluded). New facts and exact section/page locators are in [the topic note](study-notes/rajasthan-art-culture/traditional-dress-and-ornaments.md) and [the source-text QA addendum](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-11-26-SOURCE-TEXT-QA.md). Exact IDs and normalized stems were compared with the previous 1,457 candidates and the new 22; zero collisions. All new records remain NEEDS_REVIEW. The PDF screenshot requests and standard HTTPS download failed, so visual review and independent approval remain pending.

**Latest snapshot:** 1,479 unique Hindi Q&A drafts across 5 subjects, 28 topic groups and 137 concepts: History 574, Geography 235, Polity & Administration 217, Art & Culture 295, Economy 158. CSV references: 1,480 (one related-concept cross-reference). Candidate-bearing concepts: 136/137. All records remain NEEDS_REVIEW; live DB NOT_QUERIED.

## 2026-12-13 — सीमेंट उद्योग में 6 आधिकारिक-स्रोत प्रश्न

Existing Rajasthan Economy → Minerals & Industry → Cement Industry concept में छह अलग Hindi Q&A candidates `RECO-CEM-001–006` जोड़े गए। स्रोत: Rajasthan Government, Department of Mines & Geology, “Limestone” section, paragraphs 1–2; page footer last updated 03-12-2026. Plant count/capacity/rank facts are date-stamped; “40+ plants” is explicitly future potential, not an existing count. Existing concept ID reused; exact/normalized-stem and ID collision scan against all 1,451 prior rows plus this batch found zero collisions. The concept now has 10 drafts; all six additions remain NEEDS_REVIEW. [Question/source/duplicate audit](study-notes/RAJASTHAN_CEMENT_INDUSTRY_INCREMENT_2026-12-13.md).

**Latest offline snapshot:** 1,479 unique Hindi Q&A draft candidates across 5 Rajasthan subjects, 28 main topics and 137 concepts: History 574, Geography 235, Polity & Administration 217, Art & Culture 295, Economy 158. CSV references: 1,480 concept references (one retained RGEO-011 related-concept cross-reference). All remain NEEDS_REVIEW; no PYQs/live DB rows. 136/137 concepts have candidates; संत एवं संप्रदाय remains empty. Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58/2.2 BLOCKED.

## 2026-12-12 — गुहिल–सिसोदिया वंश में 10 प्रश्नों का विस्तार

Existing Rajasthan History → Major Dynasties → Guhila & Sisodia concept was expanded from 2 to 12 source-attributed Hindi candidates (`HIS-GUH-003–012`). Sources: IGNOU BHIM-162 Unit 2 §§2.3.2/2.4.1 and IGNOU Unit 24 §24.3.1; searchable text and printed page/section locators used, but PDF page-image inspection was unavailable. All 10 remain NEEDS_REVIEW; independent historical review pending. [Full question/source/duplicate audit](study-notes/RAJASTHAN_GUHILA_SISODIA_INCREMENT_2026-12-12.md).

## 2026-12-12 — Current main offline snapshot

**1,451 unique Hindi Q&A draft candidates** across five Rajasthan subjects, 28 main topic groups and 137 canonical concepts. Subject totals: History 574, Geography 235, Polity & Administration 217, Art & Culture 273, Economy 152. CSV references: 1,452 (one retained related-concept reference). All candidates remain NEEDS_REVIEW; no PYQ or live DB status is inferred. Latest source-backed addition: AHB-049–057 (Gilund; ASI entry 126, printed p.167). See [increment audit](study-notes/RAJASTHAN_AHAR_GILUND_ASI_INVENTORY_INCREMENT_2026-12-12.md).

## 2026-12-12 — Thar Desert depth increment (5 candidates)

Added five Hindi source-located candidates RGEO-THAR-004–008 to the existing Thar Desert concept. The Geography total is now 235 and the global offline bundle is 1,441 unique candidates (History 564, Geography 235, Polity & Administration 217, Art & Culture 273, Economy 152); CSV references total 1,442. All five remain NEEDS_REVIEW. Evidence: Rajasthan Forest Department Technical Manual on Soil & Water Conservation, §1.2, printed p.11, and Rajasthan State Environment Policy 2010, §4.1.2, printed p.16. The 61% figure and severe-wind-erosion scope require independent reviewer confirmation. [Full Q&A/source/duplicate audit](study-notes/RAJASTHAN_THAR_DESERT_INCREMENT_2026-12-12.md).

## 2026-12-12 — 18 source-backed river questions and RGEO-011 correction

Added 7 Luni, 5 Banas and 6 Mahi Hindi Q&A candidates to existing river concepts. Corrected RGEO-011 in place: Banas is a tributary of Chambal, supported by the direct MNIT Jaipur/RPCB Banas River Basin report (2018, printed p.5 §1.2). No taxonomy changes. Offline inventory is 1,385 unique candidates; subject totals History 555 / Geography 210 / Polity 201 / Art & Culture 273 / Economy 146; 1,386 concept references due the retained Banas→Chambal cross-reference. All candidates remain NEEDS_REVIEW; live DB NOT_QUERIED. [Full item-level source and duplicate audit](study-notes/RAJASTHAN_RIVERS_LUNI_BANAS_MAHI_INCREMENT_2026-12-12.md).

## 2026-12-12 — Batch 26 review-gate status refresh (counts unchanged)

The official RBSE Chapter 4 indexed searchable text around printed pp.59–63 was accessible on the latest retry, but rendered PDF page screenshots for PDF indices 68–72 all failed and the standard direct HTTPS download failed. No page-image visual inspection or independent reviewer decision is recorded. All 40 `RAC-DRESS-001–040` remain `NEEDS_REVIEW`; all worksheet decisions remain PENDING. Do not start Batch 27 until this gate and topic-completeness review pass. No candidate, source, ID, status or coverage count changed in this update; the CSV is intentionally unchanged. See the [Batch 26 source-text QA and access record](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-11-26-SOURCE-TEXT-QA.md).
## Historical direct concept-depth audit before the low-depth increment — 2026-12-11 (superseded)

Three JSON assets were audited: 399 Chapter 2 + 156 History parallel + 760 parallel-subject rows = **1,315 unique Hindi candidates**. All remain NEEDS_REVIEW, all have HTTPS sources and evidence, and there are no duplicate one-liner IDs. The five subject totals are History 555 / Geography 164 / Polity & Administration 201 / Art & Culture 270 / Economy 125.

The 137-concept direct-primary distribution is: 2 concepts with 0 direct rows; 28 with 1–4; 77 with 5–9; 22 with 10–19; and 8 with 20+. One of the zero-direct concepts (चंबल नदी) has one related-concept cross-reference but no direct Chambal question; संत एवं संप्रदाय has neither direct nor related candidate. Thus 136/137 is the any-reference count, while direct concept content exists for only 135/137. None of the draft rows are VERIFIED, and live DB counts were not queried. See [draft-depth audit](study-notes/QUESTION_BANK_DRAFT_DEPTH_AUDIT_2026-12-11.md).

# AI-COMP One-Liner Content Coverage — Permanent Requirement

## Current main offline snapshot — 2026-12-11

The current main branch contains **1,385 unique Hindi Q&A draft candidates** across 5 Rajasthan subjects, 28 main topic groups and 137 concepts. Subject totals: History 555, Geography 210, Polity & Administration 201, Art & Culture 273, Economy 146. Direct candidate rows now exist in **136/137 concepts**; **1 concept has no candidate reference** (संत एवं संप्रदाय). The CSV contains **1,386 Rajasthan concept references**, because one older candidate carries a related-concept cross-reference in addition to the 1,367 unique rows. All 1,385 remain NEEDS_REVIEW; they are Git/offline drafts, not verified questions, confirmed PYQs or live database counts. Batch 26 adds 40 dress/ornament candidates; the supplementary low-depth increment adds 35 candidates to nine existing concepts; the Chambal direct-gap increment adds 17 questions to the existing Chambal concept; Batch 25 adds 46 candidates across five existing concepts; Batch 24 adds 34 temple/chhatri candidates.

### Latest increment — Batch 26 (2026-12-11)

Added 40 Hindi source-located drafts to the existing traditional dress and ornaments concept (RAC-DRESS-001–040). All NEEDS_REVIEW. See [Batch 26 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-11-26.md) and [topic notes](study-notes/rajasthan-art-culture/traditional-dress-and-ornaments.md). RBSE printed pp.59–64 text was checked; page-image QA and independent review remain open. No live DB/PYQ promotion.


## 2026-12-11 — Batch 26 review gate and next Rajasthan concept

At the Batch 26 checkpoint, before the later two increments, the 40 candidates (`RAC-DRESS-001–040`) brought the offline total to **1,315** (History 555, Geography 164, Polity & Administration 201, Art & Culture 270, Economy 125); the only concept without any direct/related candidate reference was **संत एवं संप्रदाय**. The current total is recorded in the main snapshot above. The exact-head backend CI passed **727 tests / 14 warnings** and built the API image; Flutter analysis and **51 tests** passed and the CI APK artifact was uploaded. The exact run IDs and artifact digest are recorded in the [continuity checkpoint](PROJECT_CONTINUITY_CHECKPOINT.md).

The RBSE textbook text for Batch 26 is available, but the Chapter 4 page-image/download attempts for printed pp.59–64 remain inaccessible. The 40 entries therefore remain `NEEDS_REVIEW`; no independent visual approval, syllabus mapping, live DB parity, PYQ verification or production migration is claimed.

A preparation-only source map for the sole empty existing concept is now available: [Batch 27 — Saints & Sects preflight](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-11-27-SOURCE-PREFLIGHT.md). It uses RBSE Class X Chapter 2, printed pp.36–47, and adds no candidate data. Batch 27 content work must wait until the Batch 26 review gate is cleared. Phase 6.56 stays IN_PROGRESS; Phase 6.57 must not start.


## 2026-12-11 — Batch 26 text QA

All 40 dress/ornament Q→A drafts were checked against the searchable text layer of the official RBSE Class X Chapter 4. No clear text/source contradiction was identified in this AI-assisted review. Their evidence locators are printed pp.59–63. The corresponding PDF page screenshots and direct download remained inaccessible; this is not visual review or independent reviewer sign-off. All 40 remain NEEDS_REVIEW. Full record: [Batch 26 source-text QA](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-11-26-SOURCE-TEXT-QA.md). Batch 27 remains preparation-only until the visual/reviewer gate is cleared.


### Batch 26 locator-integrity follow-up — 2026-12-11

Read-only re-audit confirmed the 40 IDs' printed-page/PDF-fragment alignment (59→69 through 63→73) and zero normalized stem collisions involving Batch 26 against the then-current 1,315-record bundle. A Flutter regression now guards this page mapping; the source QA report contains a per-item independent-review worksheet. The content remains `NEEDS_REVIEW`; visual inspection, independent sign-off and completeness approval remain open. No candidate count changed.

## Current main offline snapshot — 2026-12-11

The current main branch contains **1,385 unique Hindi Q&A draft candidates** across 5 Rajasthan subjects, 28 main topic groups and 137 concepts. Subject totals: History 555, Geography 210, Polity & Administration 201, Art & Culture 273, Economy 146. Direct concept-specific rows now exist in **136/137 concepts**; **1 concept remains without any direct or related reference** (संत एवं संप्रदाय). The CSV contains **1,386 Rajasthan concept references** because one pre-existing candidate carries a related-concept cross-reference in addition to the 1,367 unique questions. All 1,385 remain NEEDS_REVIEW; they are Git/offline drafts, not verified questions, confirmed PYQs or live database counts.

The direct-primary distribution over the 137 Rajasthan concepts is: 1 concept with 0 direct rows; 21 concepts with 1–4; 84 with 5–9; 23 with 10–19; and 8 with 20+. Chambal now has 17 direct rows plus one pre-existing related-concept reference. Saints & Sects is the only concept with neither direct nor related candidate. Direct rows exist in 136/137 concepts; the any-reference count remains 136/137. See the [original direct-depth audit](study-notes/QUESTION_BANK_DRAFT_DEPTH_AUDIT_2026-12-11.md), the [35-question low-depth audit](study-notes/RAJASTHAN_LOW_DEPTH_PARALLEL_INCREMENT_2026-12-11.md), and the [17-question Chambal audit](study-notes/RAJASTHAN_CHAMBAL_RIVER_INCREMENT_2026-12-11.md).

**Latest supplementary increment:** 35 additional source-attributed Hindi Q&A drafts were added to nine existing low-depth concepts: Location & Extent (4), Aravalli (4), Eastern Plains (3), Industrial Areas (6), Solar Energy (4), Wind Energy (3), Power Projects (3), Heritage Tourism (5), and Pushkar Fair (3). No taxonomy changes. The complete inventory/source audit is [here](study-notes/RAJASTHAN_LOW_DEPTH_PARALLEL_INCREMENT_2026-12-11.md); topic notes: [Geography](study-notes/rajasthan-geography/location-aravalli-eastern-plains.md), [industrial areas & renewable energy](study-notes/rajasthan-economy/industrial-areas-and-renewable-energy.md), [heritage tourism](study-notes/rajasthan-economy/heritage-tourism.md) and [Pushkar Fair](study-notes/rajasthan-art-culture/pushkar-fair.md). All 35 remain NEEDS_REVIEW; no live DB/PYQ/verified promotion.

### Latest direct gap closure — Chambal River (2026-12-11)

Added 17 direct Q&A candidates under the existing Chambal River concept: 11 from the Central Water Commission's 2024 *Assessment of Water Resources of India*, printed p.12, §3.1, and 6 from the Rajasthan Tourism Kota page. The CWC printed page was visually inspected. All 17 remain NEEDS_REVIEW. See [Chambal River topic notes](study-notes/rajasthan-geography/chambal-river.md) and the [full source/QA audit](study-notes/RAJASTHAN_CHAMBAL_RIVER_INCREMENT_2026-12-11.md). No concept/taxonomy change.

### Batch 26 review gate remains open

The 40 traditional dress and ornaments candidates `RAC-DRESS-001–040` remain NEEDS_REVIEW pending accessible official printed-page images and independent reviewer sign-off. The latest offline bundle is now 1,367 unique rows; see the current snapshot above. Do not start the Batch 27 Saints & Sects content increment before the Batch 26 gate closes. Phase 6.56 stays IN_PROGRESS; Phase 6.57 PLANNED; Phase 2.2 and Phase 6.58 BLOCKED.

## Historical snapshot after Batch 14 — 2026-12-08 (superseded)

The preceding main snapshot contained **991 unique Hindi Q&A draft candidates** across 5 Rajasthan subjects, 28 main topic groups and 137 concepts. Subject totals: History 495, Geography 119, Polity & Administration 140, Art & Culture 135, Economy 102. Candidate references appear in **96/137 concepts**; **41 concepts remain empty**. The CSV contains 992 concept references because one existing candidate has a related-concept cross-reference. All 991 remain NEEDS_REVIEW; they are offline draft candidates, not verified questions, not confirmed PYQs and not live database counts.


**Canonical phase/status source:** [Phase Registry](PHASE_REGISTRY.md)  
**Machine-readable topic ledger:** [QUESTION_BANK_CONTENT_COVERAGE.csv](QUESTION_BANK_CONTENT_COVERAGE.csv)  
**Roadmap:** [Topic-wise Question Bank roadmap](PHASE_6_53_TOPICWISE_QUESTION_BANK_ROADMAP.md)  
**Last checkpoint:** 2026-12-09

## Historical proposed offline Rajasthan snapshot — 2026-12-07

The proposed Phase 6.56 content branch contains **941 unique Hindi Q&A draft candidates** across the existing 5 Rajasthan subjects, 28 main topic groups and 137 concepts. Subject totals: History 485, Geography 109, Polity & Administration 130, Art & Culture 125, Economy 92. Candidate references appear in 86/137 concepts; 51 concepts still have zero candidate references. The CSV contains 942 concept references because one existing record has a related-concept cross-reference. These are Git/offline draft counts for the branch, not verified/live DB counts. All 941 candidates remain NEEDS_REVIEW, are not PYQs, and have not been confirmed as live database records.

The 2026-12-03 content increments add 40 candidates under ten existing concepts: Batch 8 added Khanwa (5), Soils (6), State Information Commission (8), Bhavai (5), Desert Tourism (5); Batch 9 adds Bundi & Kota (11). On 2026-12-04, Batch 10 adds six candidates to the existing Battle of Dewair concept using the RBSE Class X history textbook (printed p.14 / PDF p.25). All remain NEEDS_REVIEW; independent review and exam-specific syllabus mapping are pending. See [Batch 8 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-03-8.md), [Batch 9 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-03-9.md), and [Batch 10 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-04-10.md).

## 2026-12-06 — Art & Culture gap batch 11

Added 22 Hindi Q&A drafts under three existing empty concepts within Rajasthan Art & Culture → चित्रकला एवं हस्तशिल्प: Phad Painting (6), Blue Pottery (8) and Thewa Art (8). See [batch 11 source and duplicate audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-06-11.md) and [canonical study notes](study-notes/rajasthan-art-culture/painting-and-handicrafts.md). All remain NEEDS_REVIEW; no new taxonomy, live DB import, PYQ claim, independent approval or exam mapping.

## Historical main offline snapshot after Batch 14 — 2026-12-08

After PR #156 merged, Batch 13 added 25 source-attributed Hindi Q&A drafts across five previously empty existing concepts. Batch 14 then added 25 more candidates across five existing concepts (Begun movement, drought, State Human Rights Commission, Maand singing and state planning). Current main assets contain **991 unique Hindi Q&A draft candidates** across 5 Rajasthan subjects, 28 topic groups and 137 concepts. Subject totals: History 495, Geography 119, Polity & Administration 140, Art & Culture 135, Economy 102. Candidate references appear in **96/137 concepts**; **41 concepts remain empty**. The CSV contains 992 concept references because one existing item has a related-concept cross-reference. All 991 candidates remain NEEDS_REVIEW, are not PYQs and have not been confirmed as live database records. See [Batch 13 source and duplicate audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-08-13.md) and [Batch 14 source and duplicate audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-08-14.md).

## Non-negotiable product goal

The Question Bank must eventually cover **every applicable subject, topic and subtopic for each supported exam profile** with concise, useful One-Liner Questions & Answers. Do not treat the current starter catalogue as proof of full syllabus coverage. Use each exam's official notification/syllabus to mark topic applicability; different exams may include different topics.

The assistant/implementation agent should proactively analyse the topic and draft important question-answer candidates. This includes definitions, dates, people/places, facts, differences/comparisons, cause/effect, lists, formulas and calculation methods as appropriate to the subject. AI drafting is allowed; AI self-certification is not. Every factual candidate needs an attributable source URL and a short locator/evidence note and stays NEEDS_REVIEW until an independent reviewer confirms it.

## What “complete topic coverage” means (explicit product rule)

**The user’s intended meaning of coverage is full examinable-point coverage, not merely reaching a question count.** For every applicable official-syllabus topic/subtopic, analyse the topic and its authoritative sources until all syllabus-relevant, reasonably testable knowledge points have been considered and covered. Do not label a topic complete just because it has five (or any fixed number of) questions.

**Question-bank format: write each item as a clear question followed by its short, direct answer (Q → A).** Do not store only a bare fact sentence as the final learner-facing One-Liner. A factual line may be used in research notes, but turn it into an exam-useful question, for example:
- Fact note: “The Luni River drains into the Rann of Kutch.”
- One-liner: “Where does the Luni River drain? — Into the Rann of Kutch.”
- Where a fact has multiple separately testable parts, create separate questions for those parts rather than hiding several answers inside one overloaded question. Do not inflate coverage with superficial rewordings of the same fact.

For each topic, use a documented completion checklist tailored to its content and syllabus. Consider the applicable lenses below, then mark each as covered / not applicable / still missing, with evidence:
- Definitions, meaning, identity and distinguishing features.
- All named people, places, institutions, events and dates/years required by the syllabus.
- Categories, lists, examples, classifications and their members.
- Differences, comparisons, relationships, causes/effects and sequences.
- Formulae, units, methods, rules, legal provisions, exceptions and boundary conditions.
- Important data and exam-relevant static facts; date-stamp facts that can change.
- Diagrams, maps, tables, works or named items when they are part of the official syllabus/source.
- Common confusions and frequently testable distinctions, without duplicating an already-covered fact.
- Every official-syllabus subtopic and any subtopic discovered in authoritative source material that is genuinely required by that syllabus.

The checklist is complete only after the source-backed knowledge points have been reviewed for omissions, candidate questions cover those points without material gaps, duplicates have been removed, and independent review accepts the set. If a topic is broad, split it into smaller concepts/subtopics in the ledger first. A source or a human reviewer may justify why a lens is not applicable; never silently skip it.

The “at least five distinct Q&As per applicable subtopic” rule below is a **minimum progress floor**, not the definition of completeness and not permission to stop at five. A narrow topic may warrant fewer only with a documented reviewer rationale; a broad or high-weight topic will usually need substantially more. Report status as NOT_STARTED / DRAFTING / NEEDS_REVIEW / PARTIALLY_COVERED / VERIFIED_COMPLETE (or the repository’s equivalent) so a partial set is never presented as fully complete.

## Coverage standard

For the initial baseline, target **at least 5 distinct, non-duplicate, source-backed, independently verified one-liners per applicable subtopic**. This is a minimum baseline, not a limit: important/high-weight topics may need more. A topic is not "fully covered" just because it has five questions if those five repeat the same fact or omit required parts of the official syllabus.

For a topic to be counted as VERIFIED_COMPLETE, all must be true:

1. The topic is mapped to the selected exam profile using an official exam notification/syllabus, with source and date.
2. The topic-specific completion checklist above is complete with no unresolved syllabus-relevant knowledge-point gaps; at least five accepted distinct Q&As are present as a minimum floor, unless the exam-specific syllabus/reviewer documents why a smaller number is appropriate.
3. Each accepted item is phrased as a clear question with a concise direct answer and carries concept_id, Hindi/English language, HTTPS source URL, source evidence/section locator, importance score, source-check date, independent reviewer, review note and VERIFIED status.
4. No unresolved disputed/current/outdated claim is counted as covered. Volatile facts carry an as-of date and refresh rule.
5. Coverage summaries distinguish drafted, needs_review, verified, and rejected; candidates in Git migration files are not proof of live database population.
6. Empty/null coverage stays visible. Never inflate the count with duplicates, generated MCQs, previous-paper appearances copied between sites, or unreviewed candidates.

## How to build the content

For each ledger row, analyse the exact topic/subtopic; research the official exam syllabus and authoritative primary government/department/official reference first; draft concise question → direct answer pairs; attach URL + section/page/heading evidence; calculate/check duplicate hash against the existing canonical store; add candidates through the existing one-liner authoring path as NEEDS_REVIEW; and send them to a separate reviewer. Use the existing question_bank_one_liners, PostgresTopicQuestionBankRepository, authoring endpoint and independent-review endpoint. Do not create a duplicate Q&A table or a parallel taxonomy.

Use the following lenses as applicable (not every lens fits every subject):
- Core definition/meaning and identifying feature.
- Key place, person, date/year, event, institution or legal provision.
- Important categories, lists, examples and classifications.
- Differences, relationships, comparisons and cause/effect.
- Formulas, units, rules, exceptions, and a small checked calculation/example.
- Exam-relevant static facts plus as-of date and refresh rule for changing facts.
- Common confusions and boundary conditions; no question should conceal ambiguity.
- Hindi wording and terms that match the relevant syllabus; maintain English candidates where that exam requires them.

## Current inventory snapshot (from Git, not live DB)

**Rajasthan offline study library — 2026-12-02 main snapshot:** 5 subjects, 28 topic groups, 137 canonical concepts and **820 unique Hindi Q&A draft candidates**. Subject totals: History 438 (History asset 399 + History-parallel 39), Geography 103, Polity 122, Art & Culture 70, Economy 87. Candidate references exist in **69/137** concepts; **68** have no candidate reference. The CSV reference total is 821 because one existing item has one related-concept reference. All offline items remain `NEEDS_REVIEW`; live DB is `NOT_QUERIED_LIVE_DB`, exam-specific official syllabus mapping and independent review are pending. This offline library is separate from the broader 340-row/14-subject starter navigation catalogue and the original database seed migration.


The broader starter catalogue migration defines **340 concept/topic rows across 14 navigation subjects**. The original candidate seed migration 0022_phase6_55_seed_one_liner_candidates.sql contains **10 pending Hindi candidates across 6 concept IDs**; the remaining **334 catalogue concept IDs have no candidate in that migration**. This historical DB seed count is not the current offline Rajasthan library count above. The database has not been queried here, so live counts are recorded as NOT_QUERIED_LIVE_DB; do not interpret that as a measured database count. No seeded candidate is considered verified merely because it exists in Git.

The 14 starter categories are Rajasthan History, Rajasthan Geography, Rajasthan Polity and Administration, Rajasthan Art and Culture, Rajasthan Economy, Indian History, Indian Geography, Indian Polity, General Science, Hindi, English, Mathematics, Reasoning and Computer Awareness. These are broad navigation groupings only; they must be reconciled to each chosen exam's official syllabus, and extra official syllabus topics must be added to the catalogue/ledger.

The current catalogue row count by subject is:

| Subject | Concepts in current catalogue |
|---|---:|
| Rajasthan History | 34 |
| Rajasthan Geography | 32 |
| Rajasthan Polity and Administration | 21 |
| Rajasthan Art and Culture | 29 |
| Rajasthan Economy | 21 |
| Indian History | 23 |
| Indian Geography | 20 |
| Indian Polity | 25 |
| General Science | 25 |
| Hindi | 24 |
| English | 21 |
| Mathematics | 22 |
| Reasoning | 23 |
| Computer Awareness | 20 |
| **Total** | **340** |

At five baseline Q&A per concept, the naive full-catalogue baseline would be 1,700 Q&As; the actual applicable target must first be reconciled to each exam's official syllabus. The original database seed migration has 10 candidates across 6 concepts (all pending review); 334 concepts have no candidate in that migration. The separate offline Rajasthan asset counts are stated in the dated snapshot above.

## Ledger contract

QUESTION_BANK_CONTENT_COVERAGE.csv has one row per current catalogue concept and records:
- subject/topic/subtopic and stable concept_id;
- exam-syllabus mapping status;
- candidate count currently present in Git migration seeds;
- live verified count (currently NOT_QUERIED_LIVE_DB);
- baseline target of 5 verified unique Q&A;
- current gap and next concrete action.

Whenever a content seed, review, syllabus mapping, source check or live migration changes, update this CSV and record the commit/evidence in Phase Registry. Do not mark a ledger row covered without the evidence described above. For new concepts, add a row rather than leaving it invisible.

## Persistent restart instructions for every new chat/session

1. Open PROJECT_CONTINUITY_CHECKPOINT.md first.
2. Read PHASE_REGISTRY.md, then this file, then the CSV ledger before touching code or content.
3. Continue the phase currently marked IN_PROGRESS or the next PLANNED phase. Do not repeat merged phases; reopen them only for a concrete defect.
4. Prioritize the oldest/highest-gap ledger rows and source the facts. Keep all unreviewed candidates NEEDS_REVIEW.
5. Record completed work, PR/commit SHA, CI, live migration status, verified candidate counts and the exact next action back into the checkpoint/registry.


## Product separation: One-Liners vs Previous Year Papers (permanent requirement)

See the full [Question Bank Product Contract](QUESTION_BANK_PRODUCT_CONTRACT.md). Keep these as two separate learner-facing lanes:

- **One-Liners:** Subject → Topic → Subtopic → concise Q → A. The target is full examinable-point coverage for every topic applicable to the selected exam's official syllabus, with evidence, deduplication and independent review. A question-count threshold alone does not prove completeness.
- **Previous Year Papers / Old Papers:** actual historical and newly published paper artifacts from official sources, with paper identity, year, source provenance, original document and verified matching answer-key information where available.
- Existing official-source discovery/processing should poll registered sources on schedule and automatically surface newly published papers only after integrity and review gates pass. A paper appearing here does not automatically promote its questions into the approved One-Liner bank.
- Record blocked/failed connectivity honestly. As of 2026-10-26, the official-source network/TLS gate remains blocked; no successful live auto-update has been demonstrated. Do not claim otherwise or weaken TLS.


## 2026-10-30 generation workflow checkpoint

PR [#104](https://github.com/snchat78-svg/AI-COMP/pull/104) merged the concept-by-concept generator, which requires an authorized operator to supply a bounded excerpt and locator from a checked source. PR [#105](https://github.com/snchat78-svg/AI-COMP/pull/105) added a deterministic short-Q&A shape gate and merged at `b68043fbc6b18616bbe75a31abd3b63977addc5a` after exact-head CI passed 620 tests and the API container build. This remains an authoring building block: it does not perform automatic source discovery or generate/certify the full 340-concept catalogue in one run. Continue to treat every catalogue row as a coverage obligation to reconcile against each chosen official exam syllabus; do not count a draft, AI importance score, question count, or Git seed as VERIFIED_COMPLETE.


## One-Liner format gate — 30 October 2026

AI-generated candidates must be short direct Q&A, not essay snippets: one question ending in exactly one `?` or `？`, no line breaks, at most 240 characters for each field, and a concise non-question answer. The application enforces these structural rules before persistence; malformed items are rejected. This is not a factual verification or completeness signal. Keep all candidates NEEDS_REVIEW until an independent reviewer verifies source authority, exact evidence, answer correctness, date-sensitivity and fit to the selected exam's reviewed syllabus. A per-topic count is not proof that all examinable points are covered.


## 2026-11-27 Ahar-Banas candidate coverage note

AHB-033–AHB-042 extend the existing Ahar-Banas subtopic to 42 source-attributed Hindi draft Q&A. Newly represented dimensions: site/mound terminology, burial goods, possible textile craft, Gilund excavation sequence, culture phases, pottery grouping, artifacts, brick technology, contested excavation attribution, and regional trade interpretation. This is a **draft-authoring coverage pass**, not a completeness certification. Verify these points against printed source page images; reconcile textbook chapter scope and official exam-specific syllabus; run semantic deduplication; obtain an independent reviewer event for every candidate; apply/query migrations in the live database; and verify authenticated learner-facing content. Keep AHB's syllabus map NOT_YET_MAPPED_TO_EXAM_SPECIFIC_OFFICIAL_SYLLABUS and live DB state NOT_QUERIED until evidenced.


## 2026-11-27 — AHB-041/042 source correction

AHB-041 now reflects the RBSE textbook's stated sequence, not an inferred conflict between two sources. AHB-042 now narrows the wording to the exact *Puratattva* 32 Introduction claim on printed p.5. Migration 0033 applies the revised text/hash/source evidence only to still-unreviewed database rows. The ledger count/status does not change: AHB has 42 Git/offline candidates, NOT_YET_MAPPED_TO_EXAM_SPECIFIC_OFFICIAL_SYLLABUS, and NOT_QUERIED_LIVE_DB.


## 2026-11-27 — Ahar-Banas AHB-043–048 coverage addition

S24 (INFLIBNET/e-PG Pathshala, Chapter 27, §4) is now represented for Ojiyana's terracotta cow/painted-bull figurines, Balathal satellite sites and planned streets/lanes, X-ray diffraction evidence of a regional ceramic trade centre, Tan Ware forms and fine/coarse pottery function. AHB now has 48 draft candidates; Chapter 2 branch count is 398. These remain NEEDS_REVIEW and do not satisfy semantic review, official exam-specific mapping, independent page review or live DB acceptance.


## 2026-11-27 — five-subject Rajasthan offline snapshot

The offline bundle currently contains 486 Hindi-first, source-attributed candidates across five Rajasthan subjects and 137 canonical concepts: History 398, Geography 36, Polity & Administration 27, Art & Culture 9, Economy 16. Every row remains NEEDS_REVIEW, none is a verified PYQ, live DB import is NOT_QUERIED, and the official syllabus mapping is not accepted. See [parallel coverage checkpoint](study-notes/RAJASTHAN_PARALLEL_COVERAGE_STATUS_2026-11-27.md). The CSV concept ledger remains the detailed count/status authority.




## Offline bundle candidate snapshot — 29 November 2026 (merged)

PR #137 is merged into `main`. The latest verified offline bundle contains **499** unique Hindi Q&A candidates across five Rajasthan subjects: History 398, Geography 40, Polity & Administration 29, Art & Culture 12 and Economy 20. The 137-concept catalogue has candidate rows in **35/137** concepts; **102** concepts still have no candidate. Exact normalized question-stem uniqueness is tested, but every item remains NEEDS_REVIEW. Git/offline candidate rows are not live DB publication, independent factual verification, official-syllabus mapping or PYQ evidence.


## Offline bundle candidate snapshot — 29 November 2026 (520-row parallel update)

The latest working branch `content/rajasthan-parallel-coverage-ui-fix` contains **520** unique Hindi Q&A candidates across the five Rajasthan offline subjects:

| Subject | Chapter/topic asset counts | Candidates |
|---|---|---:|
| Rajasthan History | Chapter 2: 398; parallel Guhil/Chauhan lane: 4 | 402 |
| Rajasthan Geography | includes Sambhar Lake: 5 | 45 |
| Rajasthan Polity & Administration | includes Panchayati Raj: 3 | 32 |
| Rajasthan Art & Culture | includes Gangaur: 5 | 17 |
| Rajasthan Economy | includes cement industry: 4 | 24 |
| **Total** |  | **520** |

The 137-concept catalogue has candidates in **39 concepts** and **98 concepts** with no candidate yet. Every new and existing bundle row remains `NEEDS_REVIEW`; none is claimed VERIFIED, a live database publication or an actual PYQ. Live DB counts remain `NOT_QUERIED_LIVE_DB`. The updated app loader validates the live bundle structure, concept references, unique IDs and normalized question stems rather than relying on the stale hard-coded 486 count. See the five new topic note pages linked in [study-notes README](study-notes/README.md).


## 2026-11-30 — State Election Commission candidate snapshot (Git/offline only)

The working five-subject offline branch now contains **534** Hindi Q&A candidates: History 402 (Chapter 2 remains 398; separate dynasty asset 4), Geography 45, Polity & Administration 46, Art & Culture 17 and Economy 24. The catalogue remains 137 concepts; candidate-bearing concepts are 40/137 and 97 have no candidate. All 534 remain NEEDS_REVIEW. The 14 new State Election Commission items use the existing concept `catalog.rajasthan_polity_and_administration_constitutional_and_statutory_bodies_state_election_commission` and the official Constitution of India 2024 edition, Articles 243K, 243O, 243ZA, 243ZG and 324. Live DB remains NOT_QUERIED; official exam-syllabus mapping and independent review are not accepted. These are study-note drafts, not actual PYQs.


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

This content increment changes draft candidate counts only. `verified_count_live_db` remains `NOT_QUERIED_LIVE_DB`; exam-specific syllabus applicability remains unmapped. No item is VERIFIED or a PYQ.


## 2026-11-30 — Bairat coin-hoard draft increment

The existing Bairat/Viratnagar concept now has 12 source-attributed candidate Q&As after adding BRT-012 on the 36-coin monastery hoard. Chapter 2 has 399 draft candidates and the full Rajasthan offline bundle has 600. BRT-012 cites D. R. Sahni's primary excavation report, printed p.21; its digitized copy is hosted on a third-party site and requires independent expert review. The CSV continues to record `PENDING_INDEPENDENT_REVIEW`, `NOT_QUERIED_LIVE_DB`, and `NOT_YET_MAPPED_TO_EXAM_SPECIFIC_OFFICIAL_SYLLABUS`. Candidate counts are not verified coverage or live database counts.


## 2026-12-01 — Parallel Rajasthan gap batch 3

- Added 61 Hindi candidates to five existing concepts: HIS-KAC-001–005 (5), RGEO-063–074 (12), RPO-GOV-001–024 (24), RAC-RM-001–009 (9), RECO-TEX-001–011 (11).
- Offline inventory now has 661 unique candidates: Chapter 2 History 399, History-parallel 15, parallel subjects 247. Subject totals: History 414, Geography 74, Polity 78, Art & Culture 46, Economy 49.
- 54/137 Rajasthan concepts have candidate references; 83 still have no candidate. CSV reference sum is 662 due one existing related-concept link (RGEO-011); it is not a unique-record count.
- All 61 remain NEEDS_REVIEW; exact normalized stem collisions against the previous full bundle: 0. Source locators are in the topic notes and batch source note.
- No live DB query/import, production migration, independent reviewer approval, official exam-specific syllabus mapping or PYQ/VERIFIED promotion.


## 2026-12-01 — Parallel Rajasthan gap batch 4

- Added 39 Hindi Q&A candidates to five existing concepts: Bhati dynasty 7, South-Eastern Plateau 8, Chief Minister/Council 6, Teej 8 and Handicraft Industry 10.
- Updated inventory: 700 unique offline candidates — Chapter 2 399, History-parallel 22, other parallel 279. Subject totals History 421, Geography 82, Polity 84, Art & Culture 54, Economy 59.
- Candidate refs now appear in 59/137 Rajasthan concepts; 78 concepts still have no candidate refs. CSV reference sum 701 because one existing question has a related-concept link.
- All 39 remain NEEDS_REVIEW. Normalized exact stem collisions against the full bundle: 0. Hadoti district-list disagreement retained; no disputed consolidated list used. CM appointments/advice facts are not repeated. Handicraft Policy-2022 is dated historical information; the policy's stated term ended 31 March 2026.
- No live DB query/import, migration, official exam-specific syllabus mapping, independent approval, VERIFIED/PYQ promotion or production APK claim.


## 2026-12-02 — Parallel Rajasthan gap batch 5 and audit follow-up

- Added 77 Hindi Q&A candidates to five existing concepts: Hada 9, Sabarmati 9, Panchayat Samiti 30, Desert Festival 10 and Road/Rail Infrastructure 19.
- Offline inventory: 777 unique candidates (History asset 399, History-parallel 31, parallel subjects 347); subject totals History 430, Geography 91, Polity 114, Art & Culture 64, Economy 78.
- Candidate references: 64/137 concepts; 73 concepts remain without candidate references. CSV reference sum 778 because one existing item is cross-referenced to a second concept; this is not a unique-item count.
- Replaced the overlapping Hada lineage wording in HIS-HAD-005 with the separately sourced “several centuries” duration fact. Updated all 30 RPO-PS source URLs to the complete official India Code Act file; exact section/schedule locators remain in each item's evidence.
- Exact normalized stem collisions remain 0. A manual highest-overlap semantic shortlist and decisions are recorded in the batch source note. All 77 remain NEEDS_REVIEW.
- Live DB remains NOT_QUERIED; no production import/migration, official exam-specific syllabus mapping, reviewer approval, VERIFIED/PYQ promotion or publication.


## 2026-12-02 — Rajasthan gap batch 6

- Added 43 candidates to five existing concepts: Haldighati 8, Major Dams 12, Zila Parishad 8, Ghoomar 6 and Cooperatives 9. New offline inventory: 820; subject totals 438/103/122/70/87.
- Candidate refs 69/137; 68 concepts remain empty; CSV refs 821 due one related reference. Exact normalized collisions against previous 777 candidates and within batch are 0. All new records NEEDS_REVIEW.
- No live DB import, exam mapping, independent approval, VERIFIED/PYQ promotion or phase transition. Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58/2.2 BLOCKED.


## 2026-12-02 — Batch 5 official-source follow-up and railway page-locator correction

- Current main after Batch 6 contains 820 unique Hindi draft candidates: History 438, Geography 103, Polity 122, Art & Culture 70, Economy 87. Candidate references exist in 69/137 concepts; 68 remain without candidate references. CSV reference sum 821 is due to one related-concept link. Counts are Git/offline inventory, not live DB data.
- Official Tourism text excerpts show conflicting Bundi dates (1241 vs 24 June 1242) and Kota separation dates (1624 vs 1631); conflicting years remain excluded. The Tourism 2027 Desert Festival card shows 18–20 February as of 02-12-2026.
- Economic Review 2025-26 locator correction: RECO-RR-018/019 are on printed p.162 (“Technological Advancement & Safety” and “Railway Infrastructural Development”); RECO-RR-011–013 remain on p.161. PDF screenshot rendering failed, so visual page QA remains open.
- No candidate count or status changed by this source correction. Every draft remains NEEDS_REVIEW; live DB NOT_QUERIED; exam-specific official syllabus mapping and independent reviewer approval remain open.


## 2026-12-02 — मध्यकालीन राजस्थान batch 7

- Offline bundle: **845 unique drafts** (History Chapter 2: 399; History parallel: 64; other Rajasthan parallel: 382). Subject totals: History 463, Geography 103, Polity 122, Art & Culture 70, Economy 87.
- Added 25 Hindi drafts across five previously empty concepts: Mewar, Marwar, Amber-Jaipur, Bikaner and Jaisalmer (5 each). Candidate-bearing concepts: 74/137; 63 concepts remain without candidate references. CSV reference total 846 due one related-concept link.
- Official government sources and exact section/page locators are recorded in the topic note. Automated exact normalized duplicate test covers all 845 stems. All drafts NEEDS_REVIEW; no live DB or syllabus mapping claim.


## 2026-12-02 — Batch 7 source-to-locator correction

- Corrected two record-level URL mismatches without changing candidate IDs/counts/status: HIS-AMJ-005 now links the Rajasthan Tourism Heritage Walk PDF (S7, printed p.2); HIS-BIK-005 now links the official ULB Bikaner History/City Profile page (S5, paragraph 2).
- ULB Bikaner official page text was retrieved and states Rajasthan integration on 30-3-1949. The Heritage Walk PDF could not be retrieved during this audit; Jaipur capital-year remains an unverified NEEDS_REVIEW draft requiring independent corroboration.
- Official Rajasthan Tourism Udaipur and Jodhpur pages were retrieved and the named Udaipur/Gogunda and Jodhpur headings match the locators recorded for those candidates. No independent historical approval is claimed.
- Offline inventory remains 845; IDs/stems unchanged; all 845 remain NEEDS_REVIEW; no DB/syllabus change.

## 2026-12-04 — Chapter 2 official syllabus scope audit

RPSC Senior Teacher Paper I broadly includes Rajasthan ancient-civilization sites and their importance; archived RAS Prelims 2021 covers Rajasthan prehistoric sites from Paleolithic to Chalcolithic/Bronze Age and ancient Rajasthan historical/cultural themes. The two official documents do not enumerate KAL/AHB/GJ/BRT/MTS individually. Therefore the five Chapter 2 concepts remain NOT_YET_MAPPED_TO_EXAM_SPECIFIC_OFFICIAL_SYLLABUS and PENDING_INDEPENDENT_REVIEW; their 399 AI-authored candidates remain NEEDS_REVIEW. See [audit](reviews/CHAPTER_2_OFFICIAL_SYLLABUS_SCOPE_AUDIT_2026-12-04.md).


## 2026-12-08 — Five-subject gap batch 14

Added 25 source-attributed Hindi Q&A drafts across five existing concepts: Begun movement, drought, State Human Rights Commission, Maand singing and state planning. All remain NEEDS_REVIEW. The content is not independently verified, not mapped to a specific exam syllabus, not imported into the live DB and not PYQ material. See [Batch 14 source and duplicate audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-08-14.md).

## 2026-12-07 — Art & Culture gap batch 12

Added 28 Hindi Q&A drafts under two existing concepts within Rajasthan Art & Culture → चित्रकला एवं हस्तशिल्प: Kishangarh miniature style (8) and the combined Bandhej/Lahariya concept (8 Bandhani + 12 Leheriya). See [batch 12 source/duplicate audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-07-12.md) and [canonical topic notes](study-notes/rajasthan-art-culture/painting-and-handicrafts.md). All remain NEEDS_REVIEW. The official portal has conflicting Bandhani etymology on two pages; that fact was excluded. No new taxonomy, live DB import, PYQ claim, syllabus approval, independent review or production migration.


**Historical content PR:** [#156 — Kishangarh, Bandhej and Lahariya batch 12](https://github.com/snchat78-svg/AI-COMP/pull/156) was merged before the current main snapshot. Historical proposed-branch totals above should not be confused with current-main or live-DB totals.


## 2026-12-08 — Batch 15 exact-head CI checkpoint

- Implementation/data/test head: `e3a6465592c496141440ffb1a732d4faafe803f5` (Batch 15 assets plus history schema alignment).
- Backend workflow [48024451542](https://github.com/snchat78-svg/AI-COMP/actions/runs/48024451542) passed: **716 tests passed, 14 warnings**, and API container image build passed.
- Flutter workflow [48024451613](https://github.com/snchat78-svg/AI-COMP/actions/runs/48024451613): Dart analysis and all mobile tests passed. Release-mode test APK build is still in progress; artifact verification/upload have not yet completed. Firebase real-config distributable gate was skipped, so no signed distributable APK is claimed.
- Batch 15 remains draft-only: 25 additions, all NEEDS_REVIEW; independent review, exam-specific syllabus mapping and controlled live DB import remain open. Phase 6.56 stays IN_PROGRESS; no phase transition.


## 2026-12-09 — Phase 6.56 Batch 16

Added 25 source-attributed Hindi drafts under five existing empty concepts: Tribal Resistance (Govind Guru), Praja Mandal Movements, Freedom Fighters, Matsya Union and Formation of Greater Rajasthan. Batch 16 did not add any catalogue concept or alter exam applicability.

The offline snapshot is **1,041 unique candidates**: History 535, Geography 129, Polity & Administration 140, Art & Culture 135, Economy 102. Draft references cover **106/137 concepts**, with **31 still empty**; the coverage CSV has 1,042 concept references because one earlier candidate has a related-concept cross-reference. All 25 new records remain NEEDS_REVIEW; all totals refer to Git/offline assets, not the live DB or verified PYQs. See [Batch 16 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-09-16.md) and [source preflight](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-09-16-SOURCE-PREFLIGHT.md).

Exact/normalized question-stem audit against the previous 1,016 records and within Batch 16 returned zero collisions. The first CI attempt exposed stale total-count assertions in Python and Flutter tests plus stale learner-facing snapshot text; these were updated to 1,041 total / 535 History / 136 parallel-history records. Corrected backend run [48230466061](https://github.com/snchat78-svg/AI-COMP/actions/runs/48230466061) passed 717 tests (14 warnings) and API image build. Flutter analysis and 49 mobile tests passed in run [48230466046](https://github.com/snchat78-svg/AI-COMP/actions/runs/48230466046); release-mode test APK build/verification/upload remain in progress. No independent review, exam-specific syllabus mapping, live DB import, migration, answer verification or PYQ promotion is claimed.


## 2026-12-09 — Phase 6.56 Batch 17

Added 25 source-attributed Hindi drafts under four existing Rajasthan History concepts (inscriptions, coins, copper plates, forts/monuments) and one existing Rajasthan Geography concept (metallic minerals). No catalogue concept or hierarchy was added. The offline inventory is **1,066 unique candidates**: History 555, Geography 134, Polity & Administration 140, Art & Culture 135, Economy 102. Candidate references cover **111/137 concepts**, with **26 still empty**; the CSV has **1,067 references** because one pre-existing candidate carries a related-concept cross-reference. All new records remain NEEDS_REVIEW; no live DB query/import, PYQ confirmation, syllabus approval or verification is claimed. See [Batch 17 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-09-17.md) and [source preflight](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-09-17-SOURCE-PREFLIGHT.md).

The complete normalized question-stem audit across the prior 1,041 candidates and Batch 17 found zero collisions; all 1,066 IDs and stems are unique. NMMA detail pages surfaced as official catalogue records but were not directly accessible in this runtime; their record-specific fields remain NEEDS_REVIEW pending independent catalogue inspection.


## 2026-12-09 — Batch 18 five-concept Geography increment

Added 25 source-attributed Hindi Q&A drafts under five previously empty existing concepts: Non-Metallic Minerals, Energy Resources, Tribes & Distribution, Transport Corridors and Urban Centres (5 each). Offline inventory is **1,091 unique candidates**; Geography 159; candidate-bearing concepts 116/137; 21 still empty; CSV references 1,092. All records remain NEEDS_REVIEW; live DB is NOT_QUERIED_LIVE_DB. Exact normalized stem collisions against the previous 1,066 candidates and within Batch 18: zero. See [Batch 18 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-09-18.md) and [source preflight](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-09-18-SOURCE-PREFLIGHT.md).


## 2026-12-10 — Batch 19 parallel Rajasthan content increment

Added 26 source-attributed Hindi question-answer drafts to five existing previously empty concepts: Census 2011 basics (5), Municipal Corporation & Council (6), District Administration (5), Mewar School of Painting (5), and Employment & Skill Development (5). The offline bundle now contains **1,117 unique candidates**: History 555, Geography 164, Polity & Administration 151, Art & Culture 140, Economy 107. Candidate-bearing concepts: **121/137**; still empty: **16**; CSV references: **1,118**. Exact normalized question-stem collisions across all 1,117 items: zero. All 26 remain NEEDS_REVIEW. Constitution and district-gazetteer page images were checked; census data was checked against the Rajasthan Medical & Health Department HTML table; RBSE PDF text was searchable but its screenshot was inaccessible. No live DB query/import, official exam-syllabus approval, PYQ claim or VERIFIED promotion occurred. See [Batch 19 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-10-19.md).


## 2026-12-10 — Batch 20: Hill Forts of Rajasthan

Added 10 UNESCO-source-attributed Hindi Q&A drafts under the existing Art & Culture → Architecture & Heritage → Hill Forts concept. All remain NEEDS_REVIEW. Offline total: **1,127**; Art & Culture: **150**; candidate-bearing concepts: **122/137**; 15 remain empty; CSV references: **1,128**. No new concept, live DB write, independent approval, PYQ or VERIFIED promotion. See [Batch 20 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-10-20.md) and [Hill Forts study note](study-notes/rajasthan-art-culture/architecture-and-heritage.md).


## 2026-12-10 — Batch 21: Revenue Administration and Havelis

Added 18 source-attributed Hindi Q&A drafts to two existing Rajasthan concepts: Revenue Administration (10; Rajasthan Land Records Rules and Apna Khata) and Havelis (8; Rajasthan Tourism Shekhawati page). All remain NEEDS_REVIEW. Offline total: **1,145**; Polity & Administration: **161**; Art & Culture: **158**; candidate-bearing concepts: **124/137**; 13 remain empty; CSV references: **1,146**. Exact normalized-stem regression reports zero collisions. No new concept, production DB import, syllabus approval, PYQ or VERIFIED promotion. See [Batch 21 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-10-21.md), [Revenue Administration note](study-notes/rajasthan-polity-administration/revenue-administration.md), and [Architecture and Heritage note](study-notes/rajasthan-art-culture/architecture-and-heritage.md).


## 2026-12-10 — Batch 22: Police Administration and Stepwells

Added 20 source-attributed Hindi Q&A drafts to two existing Rajasthan concepts: Police Administration (10; Rajasthan Police Act, 2007) and Stepwells (10; Chand Baori, Abhaneri, Rajasthan Tourism). All remain NEEDS_REVIEW. Offline total: **1,195**; Polity & Administration **171**; Art & Culture **168**; candidate-bearing concepts **128/137**; 11 remain empty; CSV references **1,196**. Exact normalized-stem regression reports zero collisions. No new concept, live DB import, independent review approval, PYQ or VERIFIED promotion. See [Batch 22 audit](study-notes/RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-10-22.md), [Police Administration note](study-notes/rajasthan-polity-administration/police-administration.md), and [Architecture and Heritage — Stepwells](study-notes/rajasthan-art-culture/architecture-and-heritage.md).

## 2026-12-12 — Phase 6.56 existing-concept depth increment (42 candidates)

Added 42 source-attributed Hindi Q&A candidates to six existing concepts: rainfall 6, climate regions 6, irrigation 8, animal husbandry 6, Rajasthan High Court 8 and State Finance Commission 8. No new concept IDs, taxonomy, DB records or migration. Offline inventory is now 1,427 unique Hindi Q&A draft candidates (History 555, Geography 230, Polity & Administration 217, Art & Culture 273, Economy 152); CSV references are 1,428 because RGEO-011 retains one related-concept Chambal cross-reference. The six concepts now carry 7 / 8 / 10 / 7 / 10 / 10 references respectively. All additions remain NEEDS_REVIEW; live DB NOT_QUERIED. IMD climatology is based on the report's 1951–2000 rainfall normals and district frame as of 1 January 2009. FY 2026–27 irrigation/livestock figures are budget targets, not actual realized outcomes. See [42-question audit](study-notes/RAJASTHAN_PHASE_6_56_DEPTH_INCREMENT_2026-12-12.md).

## 2026-12-15 — Rajasthan Ko Jano Chapter 2–8 structural QA / review blocker

- Re-audited the 300 rows in `rajasthan_ko_jano_class9_part1_chapters2_8_drafts.json`: 300 unique IDs, 300 unique normalized stems, 300/300 concept IDs resolve to the live offline catalogue and their subject/topic/subtopic labels match exactly; all 300 printed-page locators are inside their chapter's recorded page range. All are Hindi, have HTTPS source URLs and remain `NEEDS_REVIEW`.
- This is structural QA only. The official PDF page-image endpoint returned an inaccessible/internal error; no page images were available and no independent fact review was performed. Do not promote or claim source facts verified.
- Exact-main CI: backend [49439599227](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439599227), 742 passed / 14 warnings + API image; Flutter [49439599598](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439599598), analysis + 60 tests + release APK verification/upload SUCCESS. Artifact [16832319242](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439599598/artifacts/16832319242), 25,728,936 bytes, SHA-256 `7a1e0070c123648e4c70911fb35e87516aef27dca78bd8101ea0c4b8b4a0eb6a`; Firebase signing gate SKIPPED, CI-only APK.
- Catalogue currently contains 34 topic groups / 181 concepts, while supplied canonical handoff says 28 / 137. No taxonomy edits made; reconcile before declaring canonical coverage complete.


## 2026-12-15 — Taxonomy ledger regression correction

- Backend run [49463908124](https://github.com/snchat78-svg/AI-COMP/actions/runs/49463908124) on commit `0b152ba6` reported 739 passed / 3 failed. All three failures were stale `181` concept/coverage-row assertions in `tests/test_rajasthan_offline_library_bundle.py`; no runtime/API/database behavior failed.
- Updated assertions to 188 catalogue/CSV concept rows. Seven new supplementary concepts have `seed_candidates_in_git=0` because their Q&A drafts are held in the source-specific offline asset rather than core seed rows; the ledger therefore has 147 positive seed rows and 41 zero core-seed rows, with the existing core seed-reference sum unchanged at 1,622.
- Latest offline asset and app code are unchanged in this corrective commit; Flutter analysis is checked separately on the preceding app-code SHA.


## 2026-12-16 — Chapter 7: राजस्थान में राजनैतिक संघर्ष और जन आंदोलन

- Added 186 source-located Hindi drafts `RKJ10P2-491–676` from original PDF pp.69–91 / printed pp.63–85; extraction/render [run 49802917594](https://github.com/snchat78-svg/AI-COMP/actions/runs/49802917594) succeeded.
- 15 concepts are covered; 9 new taxonomy subtopics were added under existing History topic groups and 6 existing concepts reused. CSV rows for new concepts retain `seed_candidates_in_git=0` because the candidates live in a source-specific offline asset, not the core DB seed set.
- Exact normalized question-stem match against previous 2,498 offline candidates: 0. All 186 remain NEEDS_REVIEW; independent fact review and exam-specific syllabus mapping pending.
