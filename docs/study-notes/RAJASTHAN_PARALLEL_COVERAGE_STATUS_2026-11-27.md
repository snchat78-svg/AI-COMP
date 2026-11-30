# राजस्थान के पाँच विषय — Parallel Offline Coverage Checkpoint

**तिथि:** 27 नवम्बर 2026  
**कार्यान्वयन शाखा:** `feature/rajasthan-parallel-offline-study-library`  
**नियंत्रक सूची:** [QUESTION_BANK_CONTENT_COVERAGE.csv](../QUESTION_BANK_CONTENT_COVERAGE.csv)  
**कैनोनिकल taxonomy:** [MASTER_SUBJECT_TOPIC_STRUCTURE.md](MASTER_SUBJECT_TOPIC_STRUCTURE.md)

## Product direction

अब Rajasthan lane के पाँच विषयों पर parallel काम होगा: राजस्थान इतिहास, भूगोल, राजव्यवस्था एवं प्रशासन, कला एवं संस्कृति और अर्थव्यवस्था। हर विषय अपने मौजूदा स्थायी concept IDs और Subject → Main Topic → Subtopic क्रम में रहेगा। किसी एक अध्याय को दूसरे Rajasthan विषय के काम को रोकने की आवश्यकता नहीं; लेकिन एक parent topic के भीतर उसके child-subtopics बिखरेंगे नहीं।

यह पाँच विषयों का offline first-pass bundle है, 137 concepts का पूर्ण-content completion नहीं। जिन concepts में प्रश्न नहीं हैं वे भी ऐप में दिखाई देते हैं और स्पष्ट रूप से “प्रश्न तैयारी में” चिह्नित हैं। प्रश्न-संख्या कोई completion प्रमाण नहीं।

## Offline APK bundle — वर्तमान candidate snapshot

| विषय | Master concepts | Bundled One-Liners |
|---|---:|---:|
| राजस्थान इतिहास | 34 | 402 (Chapter 2 = 398; parallel dynasties = 4) |
| राजस्थान भूगोल | 32 | 45 |
| राजस्थान राजव्यवस्था एवं प्रशासन | 21 | 46 |
| राजस्थान कला एवं संस्कृति | 29 | 17 |
| राजस्थान अर्थव्यवस्था | 21 | 24 |
| **कुल** | **137** | **534** |

इन 534 candidate rows के लिए:
- सभी `language_code=hi`, HTTPS source URL और evidence locator रखते हैं।
- सभी `NEEDS_REVIEW` हैं; कोई self-approved `VERIFIED` record नहीं बनाया गया।
- ये AI-authored/paraphrased study notes हैं; वास्तविक PYQ नहीं।
- तीन offline assets: Chapter-2 history drafts, parallel subject drafts और Rajasthan offline catalogue।
- exact normalized question-stem audit: 534 IDs unique और 0 exact duplicate stems।
- राजस्थान भूगोल का RGEO-011 दो canonical concepts (बनास और चंबल) को cross-reference करता है; मूल प्रश्न एक ही बार रखा गया है।

## विषयवार source batches

**भूगोल — 36:** RGEO-001–029, पहले से मौजूद 7 official-source seed candidates सहित। प्राथमिक स्रोत: राजस्थान सरकार “Rajasthan at a Glance” और वन विभाग की संरक्षित क्षेत्र तालिका। वर्षा/तापमान/क्षेत्र-वर्गीकरण को स्रोत के scope में ही रखा गया है।

**राजव्यवस्था एवं प्रशासन — 27:** RPO-001–027। स्रोतों में राजस्थान विधानसभा, RPSC, सर्वोच्च न्यायालय e-Committee, राज्य वित्त आयोग की रिपोर्ट और लोकायुक्त अधिनियम/सचिवालय शामिल हैं। कानून/नियम का वर्तमान संशोधित संस्करण स्वतंत्र रूप से पुनः जाँचना बाकी है।

**कला एवं संस्कृति — 9:** कालबेलिया परंपरा के पहले से मौजूद 3 candidate + UNESCO Intangible Cultural Heritage विवरण से 6 नये Q&A। बाकी 28 concepts अभी content gaps हैं।

**अर्थव्यवस्था — 16:** राजस्थान सरकार की *Economic Review 2025-26* से कृषि, पशुपालन, ऊर्जा, पर्यटन और निर्यात के Q&A। हर बदलने वाले आँकड़े के प्रश्न में वित्त-वर्ष/दिसम्बर 2025 जैसी cut-off रखी गई है। PDF text-layer locators मिले हैं; संबंधित पृष्ठों की image-level visual review अभी बाकी है।

**इतिहास — 398:** राजस्थान इतिहास पुस्तक-अध्याय 2 के पाँच child-sites; यह अभी पूरा पुस्तक-अध्याय या आधिकारिक परीक्षा syllabus completion नहीं है।

## ऐप में अनुभव

Dashboard → **Open Rajasthan Offline Study Library** → विषय → मुख्य topic → उप-विषय → हिंदी प्रश्न/उत्तर/स्रोत। यह offline route API connection के बिना उपलब्ध होगा। खाली concepts छिपाए नहीं जाएँगे। Verified One-Liners, pending drafts और वास्तविक previous-paper questions की existing separation बनी रहेगी।

## अगली प्राथमिकताएँ

1. Exact-head Flutter analysis/widget tests और release APK build।
2. 486-row offline bundle integrity, duplicate/source/status tests।
3. Pending content को नियंत्रित migration के माध्यम से server question bank में लाने से पहले unique key/hash parity test; live DB status अभी NOT_QUERIED।
4. पाँच Rajasthan subjects के बचे हुए concept gaps पर छोटे source-backed parallel batches; विशेष रूप से history chapter 3 onwards, geography, polity, art/culture और economy।
5. PDF page-image visual review, legal/policy currentness, official exam syllabus mapping और independent reviewer audit।
6. उसके बाद ही approved study notes से practice MCQ; वास्तविक PYQ अलग रखे जाएँ।

**स्थिति:** Offline library implementation branch में है; CI/APK और live DB publication अभी सत्यापित नहीं हैं। Phase 6.56/6.57/6.58 के canonical states Phase Registry से ही लिए जाएँ।


## 2026-11-27 — APK and merge acceptance

- PR #135 merged into main at `706fd541d100a0fd8a1b2ccae2886409c14fa449`.
- Exact-head backend workflow [45958520679](https://github.com/snchat78-svg/AI-COMP/actions/runs/45958520679) passed pytest and API container build; exact-head Flutter workflow [45958520684](https://github.com/snchat78-svg/AI-COMP/actions/runs/45958520684) passed analyze, all widget/client tests, release APK build, artifact verification and upload.
- APK artifact [15179534142](https://github.com/snchat78-svg/AI-COMP/actions/runs/45958520684/artifacts/15179534142). SHA-256 of APK: `4b0272d1e6603f7c67654b5bf846e3a8fbc3bdc789fca391573b8f3aa2bb389c`. This is release-mode CI APK using debug signing, not production/store signing.
- APK contents rechecked: 398 History Chapter-2 candidates + 88 cross-subject candidates = 486 unique IDs and zero exact normalized duplicate stems. All Hindi, HTTPS/evidence-backed, NEEDS_REVIEW.
- Coverage status: 137 catalogue concepts; 32 concepts with candidate questions; 105 concepts with no questions. Keep blanks visible and create parallel important-question batches; do not fabricate fill or claim full coverage.


## 2026-11-29 — स्रोतयुक्त समानांतर One-Liner batch

नई शाखा `daily/2026-11-29-rajasthan-parallel-qna` पर 13 हिंदी Q→A candidates जोड़े गए हैं: भूगोल—माही नदी 4; राजव्यवस्था—विधानसभा कार्य-संचालन 2; कला-संस्कृति—पुष्कर मेला 3; अर्थव्यवस्था—खनन 4। सभी मौजूदा stable concept IDs पर हैं, सभी HTTPS source locator सहित `NEEDS_REVIEW` हैं।

- Geography Mahi: Ground Water Department, *Hydrogeological Atlas of Rajasthan — Mahi River Basin* (2013), printed p. 1. Relevant page image was inspected.
- State Legislature: Rajasthan Legislative Assembly, “Introduction” → “Process for Conduct of the Business”.
- Pushkar Fair: Rajasthan Tourism Hindi Pushkar page, paragraph “उत्सव और आस्था की नगरी - पुष्कर”.
- Mining Economy: Rising Rajasthan portal, “Mines and Minerals” → “Rajasthan Landscape” → “Sector Performance”; FY 2023–24 metrics are explicitly date-scoped.

Bundle reconciliation target on this branch: History 398 + parallel candidates 101 = **499** unique candidates across 137 concepts. Exact normalized question stems are regression-tested; no live DB import, independent approval, official syllabus mapping or PYQ status is claimed. Three gaps move from 0 to candidate-present (Mahi River, Pushkar Fair, Mining Economy); total candidate-bearing concepts become 35/137, with 102 still empty. History remains on Chapter 2 and has not skipped ahead to later chapters.

Next action: review source evidence and exact/semantic duplicates for these 13 new candidates, then continue the next highest-priority visible gap without changing phase states.


## 2026-11-29 — PR #137 merged and exact APK artifact checked

- PR #137 merged to main at `71e72d4433259f31dd94467a052401159bd4d139`. The exact PR head passed backend workflow [46240717569](https://github.com/snchat78-svg/AI-COMP/actions/runs/46240717569) and Flutter/APK workflow [46240717566](https://github.com/snchat78-svg/AI-COMP/actions/runs/46240717566).
- Artifact [15302007924](https://github.com/snchat78-svg/AI-COMP/actions/runs/46240717566/artifacts/15302007924) was downloaded and inspected. This is a CI debug-signed release-mode test APK, not a production/store-signed release.
- Offline package: 499 unique Q&A candidates (History 398; Geography 40; Polity 29; Art & Culture 12; Economy 20), 137 concepts, 35 concepts with candidates and 102 empty. All remain NEEDS_REVIEW. No live database import or independent review is claimed.
- Next implementation lane remains Phase 6.56; 6.57 is PLANNED, not started.


## 2026-11-29 — parallel gap batch and offline-loader correction

Latest working branch: `content/rajasthan-parallel-coverage-ui-fix` (from main after PR #138).

- Chapter-2 History asset is kept at **398**; four Guhil/Chauhan dynasty candidates are in a new separate History-parallel asset. History overall: 402.
- Geography: 45; Polity & Administration: 32; Art & Culture: 17; Economy: 24. Total: **520** candidates across the five subjects and 137 concepts.
- Added topic-specific official-source batches: Sambhar Lake 5; Panchayati Raj 3; Gangaur 5; cement industry 4; major dynasties 4. See the corresponding Markdown note files in `docs/study-notes`.
- Current asset audit: 520 unique IDs, unique normalized Hindi question stems, valid existing concept IDs, HTTPS source links, evidence locators and `NEEDS_REVIEW` states. Candidate-bearing concepts: **39/137**; still-empty concepts: **98**.
- Fixed offline library's stale hard-coded 486-item integrity check. It now validates five subjects, non-empty bounded bundle, source URL/evidence, Hindi/review state, existing concept IDs and duplicate IDs/stems. The dashboard no longer displays a stale static “486 Q&A” count.
- Added distinct subject card icons: History, Geography, Polity, Art & Culture and Economy. Chapter 2 remains a single parent chapter; parallel dynasty questions are not mixed into its 398 child-site rows.
- The API-backed screen in the screenshot still shows **0 verified / 398 pending** until independent review and controlled database publication occur. Offline Git assets do not alter live verified-count values.
- APK build/tests for this new 520-row branch are pending; do not call the new build installable until exact-head backend + Flutter/APK CI pass. No live database migration/import or candidate approval was performed.


## 2026-11-30 — State Election Commission constitutional batch

मौजूदा concept `catalog.rajasthan_polity_and_administration_constitutional_and_statutory_bodies_state_election_commission` के अंतर्गत RSEC-001–RSEC-014 के 14 हिंदी Q→A candidates जोड़े गए। स्रोत: भारत सरकार का *The Constitution of India* (Second Diglot Edition, 2024), Articles 243K, 243O, 243ZA, 243ZG और 324 के सटीक printed-page locators। सभी NEEDS_REVIEW; Rajasthan-specific SEC rules/current office-holder, official exam mapping और independent review बाकी।

| विषय | Master concepts | Bundled One-Liners |
|---|---:|---:|
| राजस्थान इतिहास | 34 | 402 (Chapter 2 = 398; parallel dynasties = 4) |
| राजस्थान भूगोल | 32 | 45 |
| राजस्थान राजव्यवस्था एवं प्रशासन | 21 | 46 |
| राजस्थान कला एवं संस्कृति | 29 | 17 |
| राजस्थान अर्थव्यवस्था | 21 | 24 |
| **कुल** | **137** | **534** |

40/137 concepts में candidates हैं; 97 concepts अभी बिना candidate हैं। 534/534 items Hindi, HTTPS/evidence-located और NEEDS_REVIEW हैं। Live DB counts NOT_QUERIED; no production import, VERIFIED promotion or PYQ claim.


## 2026-11-30 — Parallel Rajasthan content increment (direct main)

A single bounded cross-subject batch extends three existing canonical subtopics without changing taxonomy:

| Subject → main topic → subtopic | New IDs | Count | Source |
|---|---|---:|---|
| राजस्थान भूगोल → झीलें, बाँध एवं नहरें → जयसमंद झील | RGEO-046–RGEO-054 | 9 | Rajasthan Tourism, “Jaisamand Lake” |
| राजस्थान कला एवं संस्कृति → लोक नृत्य एवं संगीत → लोक वाद्ययंत्र | RAC-FI-001–RAC-FI-014 | 14 | Rajasthan Tourism, *Rhythm of the Desert*, PDF pp.3–5 |
| राजस्थान अर्थव्यवस्था → कृषि एवं पशुपालन → डेयरी सहकारी समितियाँ | RECO-021–RECO-026 | 6 | Rajasthan Government Gopalan–Dairy Department, “तीन स्तरीय संरचना” |

**Integrity result before commit:** 29 new IDs; all use existing catalogue concept IDs, Hindi Q→A, HTTPS source and a page/section locator; all `NEEDS_REVIEW`. The normalized question-stem comparison against the 534 pre-existing candidates produced 0 exact repeats. Candidate bundle is 563 total (398 Chapter-2 History + 4 dynasty candidates + 161 parallel candidates). The parallel subject split is Geography 54, Polity 46, Art & Culture 31, Economy 30.

This is a draft-content increase, not syllabus coverage completion. Official exam-profile mapping, independent item review, source page re-check, controlled live database state and mobile authenticated E2E are still open. Keep Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 and Phase 2.2 BLOCKED. Do not count these Git assets as live database records, VERIFIED questions or PYQs.
