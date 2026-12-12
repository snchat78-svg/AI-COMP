## Migration version correction — 2026-12-12

- Gilund additive review-draft migration is now numbered `0038_phase_6_56_ahar_banas_gilund_049_057.sql`; migration version `0037` belongs to the existing Dewair battle migration. The duplicate file has been removed and the import-test registry points to `0038`.
- Migration `0038` is source-controlled but has **not** been applied. Live DB remains `NOT_QUERIED`; no user data/database rows were written.
- All 9 Gilund Q&A rows remain Hindi-first and `NEEDS_REVIEW`; content hashes in asset and migration are aligned.

# 2026-12-12 — Ahar-Banas / Gilund ASI inventory increment

## Scope

This increment extends only the existing catalogue concept `catalog.rajasthan_history_ancient_history_ahar_banas_culture`. No subject, parent topic, child concept or migration is added. Stable IDs: ch2_AHB-049 through ch2_AHB-057.

## Questions added

| ID | Hindi question | Answer | Exact evidence locator |
|---|---|---|---|
| ch2_AHB-049 | भारतीय पुरातत्व सर्वेक्षण की राष्ट्रीय महत्त्व के स्मारकों एवं स्थलों की सूची में गिलूंड (भगवानपुरा) किस जिले और तहसील में दर्ज है? | राजसमंद जिले की रेलमगरा तहसील में। | S33, entry 126, printed p.167. |
| ch2_AHB-050 | भारतीय पुरातत्व सर्वेक्षण की सूची में गिलूंड (भगवानपुरा) प्राचीन स्थल के लगभग निर्देशांक क्या दिए गए हैं? | 25°05′ उत्तरी अक्षांश और 74°15′ पूर्वी देशांतर। | S33, entry 126, printed p.167. |
| ch2_AHB-051 | भारतीय पुरातत्व सर्वेक्षण की सूची में गिलूंड (भगवानपुरा) प्राचीन स्थल का अनुमानित विस्तार कितना बताया गया है? | लगभग 460 × 230 मीटर। | S33, entry 126, printed p.167. |
| ch2_AHB-052 | गिलूंड स्थल के पश्चिमी और पूर्वी भाग आसपास के खेतों से लगभग कितने ऊँचे बताए गए हैं? | पश्चिमी भाग लगभग 7 मीटर और पूर्वी भाग लगभग 14 मीटर ऊँचा था। | S33, entry 126, printed p.167. |
| ch2_AHB-053 | गिलूंड के प्रथम कालखंड को ताम्रपाषाणिक मानने का पुरातात्त्विक आधार क्या बताया गया है? | लघु पाषाण उपकरणों के साथ ताँबे की वस्तुओं की उपस्थिति। | S33, entry 126, printed p.167. |
| ch2_AHB-054 | गिलूंड के ताम्रपाषाणिक प्रथम कालखंड में कितने संरचनात्मक उप-काल पहचाने गए थे? | चार संरचनात्मक उप-काल। | S33, entry 126, printed p.167. |
| ch2_AHB-055 | गिलूंड के ताम्रपाषाणिक प्रथम कालखंड के घरों के भीतर खाना पकाने की कौन-सी दो प्रकार की संरचनाएँ मिलीं? | गोलाकार मिट्टी-लेपित ओवन और खुले मुँह वाले चूल्हे। | S33, entry 126, printed p.167. |
| ch2_AHB-056 | भारतीय पुरातत्व सर्वेक्षण की सूची के अनुसार गिलूंड के द्वितीय कालखंड का आरंभ लगभग कब हुआ और इसका संकेत किस मृद्भांड से मिलता है? | लगभग पहली सहस्राब्दी ईसा पूर्व के मध्य में; धूसर मृद्भांड के कटोरे और थालियाँ इसका संकेत देते हैं। | S33, entry 126, printed p.167. |
| ch2_AHB-057 | गिलूंड में शुंग और कुषाण काल के स्तरों से मिले किन मृद्भांडों के आधार पर बसावट का क्रम आरंभिक मध्यकाल तक माना गया है? | लाल मृद्भांड के कटोरे, लाल चमकदार मृद्भांड के छिड़काव-पात्र, काओलिन मृद्भांड के कटोरे और चाकू-धार वाले लाल मृद्भांड के कटोरे। | S33, entry 126, printed p.167. |

## Primary source

S33 — Archaeological Survey of India, Inventory of Monuments and Sites of National Importance, Vol. II, Part 1, Jaipur Circle (2006), entry 126 “Archaeological Sites and Remains (Gilund, Bhagwanpura)”, printed p.167. IGNCA-hosted copy: https://ignca.gov.in/Asi_data/88329.pdf#page=186. The rendered scan page was visually inspected; its footer reads printed page 167 and the entry identifies Gilund/Bhagwanpura. These AI-authored Q&A remain drafts pending independent review.

## Duplicate / integrity audit

- Existing offline assets before increment: 1,427 candidates (399 Chapter 2 + 156 History parallel + 872 parallel-subject candidates).
- New rows: 9; all 9 IDs were absent from the prior global ID set.
- Normalized exact-stem collisions against prior 1,427 rows: 0; within the 9-item batch: 0.
- Semantic near-duplicate review was manually checked against existing AHB-001–048. New items target Gilund location, coordinates, dimensions, mound elevation, Period I classification/sub-period count, domestic cooking features, Period II start evidence and subsequent occupation evidence. The separate Ahar chronology, Balathal chronology, pottery types and exchange questions remain distinct.
- New AHB total: 57. New Chapter 2 total: 408. New global offline inventory: 1,436 (408 + 156 + 872). Subject totals: History 564, Geography 230, Polity & Administration 217, Art & Culture 273, Economy 152. CSV concept references: 1,437, retaining the previous related-concept pointer.
- All new rows have language_code=hi, HTTPS source, exact evidence locator and verification_status=NEEDS_REVIEW. No row was promoted to VERIFIED/PYQ.

## Open gates / resume

- User book's actual printed pp.145–149 were not present in accessible Library; only the previously shared contents-spread image was found. Do not invent additional child-site concepts. Chapter 2 remains IN PROGRESS — NOT COMPLETE; complete scope reconciliation, independent source review, exam-specific syllabus mapping and overall chapter audit before advancing to Chapter 3.
- Batch 26 (RAC-DRESS-001–040) still has 40 reviewer decisions PENDING because RBSE printed pp.59–63 page-image review/sign-off remains blocked. Do not start Batch 27, Phase 6.57 or Indian GK.
- Live DB NOT_QUERIED; no database write or migration/import; no reviewer approval or quiz/Previous Exam eligibility change.
