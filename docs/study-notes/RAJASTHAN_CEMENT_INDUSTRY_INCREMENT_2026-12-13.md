# 2026-12-13 — राजस्थान सीमेंट उद्योग: आधिकारिक-स्रोत प्रश्न-विस्तार

**Repository:** `snchat78-svg/AI-COMP` • **Branch:** `main`  
**Phase:** 6.56 — `IN_PROGRESS`  
**Existing concept:** `catalog.rajasthan_economy_minerals_and_industry_cement_industry`  
**New rows:** 6 (RECO-CEM-001–006) • **Concept total:** 4 → 10 • **Global offline bundle:** 1,451 → 1,457

## 1. Added Hindi question-answer candidates

| ID | प्रश्न | सीधा उत्तर | स्रोत locator |
|---|---|---|---|
| RECO-CEM-001 | खान एवं भूविज्ञान विभाग के अनुसार राजस्थान के कितने जिलों में सीमेंट-ग्रेड चूना पत्थर पाया जाता है? | 33 में से 25 जिलों में। | “Limestone”, पहला अनुच्छेद; 25/33 districts |
| RECO-CEM-002 | खान एवं भूविज्ञान विभाग ने सीमेंट-ग्रेड चूना पत्थर के लिए किन नौ जिलों का विशेष उल्लेख किया है? | चित्तौड़गढ़, नागौर, जैसलमेर, पाली, झुंझुनूं, सिरोही, अजमेर, बाँसवाड़ा और उदयपुर। | “Limestone”, पहला अनुच्छेद; important cement-grade districts |
| RECO-CEM-003 | राजस्थान खान एवं भूविज्ञान विभाग के 03-12-2026 को अद्यतन पृष्ठ के अनुसार राज्य में कितने प्रमुख सीमेंट संयंत्र मौजूद थे? | 23 प्रमुख सीमेंट संयंत्र। | “Limestone”, दूसरा अनुच्छेद; major cement plants |
| RECO-CEM-004 | उसी विभागीय विवरण में राजस्थान के प्रमुख सीमेंट संयंत्रों की वार्षिक स्थापित क्षमता कितनी बताई गई है? | 55 मिलियन टन प्रति वर्ष। | “Limestone”, दूसरा अनुच्छेद; annual installed capacity |
| RECO-CEM-005 | खान एवं भूविज्ञान विभाग के अनुसार 40 से अधिक प्रमुख सीमेंट संयंत्र स्थापित करने की संभावना किन जिलों में बताई गई है? | जैसलमेर, चित्तौड़गढ़, नागौर और झुंझुनूं में। | “Limestone”, दूसरा अनुच्छेद; future potential only |
| RECO-CEM-006 | खान एवं भूविज्ञान विभाग के अनुसार देश में सीमेंट उत्पादन के मामले में राजस्थान का स्थान क्या है? | प्रथम स्थान। | “Limestone”, दूसरा अनुच्छेद; production rank |

## 2. Source register and temporal scope

**S1 — Department of Mines & Geology, Government of Rajasthan.** “Limestone”, within its mineral-information page.  
URL: https://mines.rajasthan.gov.in/dmgcms/page?menuName=7mNDHM7a6lMXQWl3OsFRH0%3B455611%3Bj3gn6G58v&theme=Red

Exact HTML locators:
- Paragraph 1: total districts containing cement-grade limestone (25 out of 33) and the list of nine important districts.
- Paragraph 2: current major cement-plant count (23), annual installed capacity (55 million tonnes), potential to establish more than 40 major cement plants in Jaisalmer, Chittorgarh, Nagaur and Jhunjhunu, and the State's reported national cement-production rank.
- Footer: “Last Update 03-12-2026”.

The 23-plant count, 55 Mt annual capacity and production-rank statement are explicitly tied to the page's 03-12-2026 update snapshot. “More than 40” is a development potential, not an operational plant count. The page reports 21,660 million tonnes of limestone of all grades, but this fact is deliberately **not** converted to a question: Rajasthan Foundation separately reports a different limestone reserve figure (2.5 billion tonnes) in its Cement page, and scopes/date bases have not been reconciled.

## 3. Duplicate and content quality checks

- Compared all six IDs and normalized question stems against the full previous 1,451-row bundle and within this addition: zero ID collisions; zero exact normalized-stem collisions.
- Compared against all four prior direct Cement Industry candidates (RECO-017–020): raw materials, suitable districts, white-cement locations and western-region water/power conditions are not repeated.
- All six rows reuse the canonical Cement Industry concept; no new subject/topic/concept was created.
- Each record has Hindi question and answer, HTTPS official source URL, paragraph-level source locator, dated page snapshot and `NEEDS_REVIEW`.
- No source claim is treated as an official previous-year question, syllabus-mapped fact, independently approved question or live DB record.

## 4. Bundle snapshot after increment

| Measure | Before | After |
|---|---:|---:|
| Chapter 2 asset | 408 | 408 |
| History parallel asset | 166 | 166 |
| Parallel-subject asset | 877 | 883 |
| **All offline drafts** | **1,451** | **1,457** |
| History | 574 | 574 |
| Geography | 235 | 235 |
| Polity & Administration | 217 | 217 |
| Art & Culture | 273 | 273 |
| Economy | 152 | 158 |
| CSV concept references | 1,452 | 1,458 |
| Cement Industry direct candidates | 4 | 10 |

Candidate-bearing concepts remain 136/137. All 1,457 offline drafts remain `NEEDS_REVIEW`; no live DB query/import or migration was performed.

## 5. Verification gates and next task

Automated asset regression checks validate globally unique IDs and normalized question stems, canonical concept membership, Hindi content, HTTPS provenance and NEEDS_REVIEW status. The Python bundle test and Flutter local-draft test now explicitly assert the six IDs and their source locators. Automated checks do not replace an independent subject-matter reviewer.

Phase 6.56 remains `IN_PROGRESS`; Phase 6.57 remains `PLANNED`; Phase 6.58 and Phase 2.2 remain `BLOCKED`. Batch 26 `RAC-DRESS-001–040` remains 40/40 independent-review decisions PENDING because the official RBSE pp.59–63 page-image gate is unresolved. No Batch 27, Indian GK, live DB write, migration, status promotion, Previous Exam/PYQ admission or production-signing change occurred.

**Next:** obtain the required independent reviewer decision for Batch 26 after the official RBSE page images become accessible through the supported viewer; until then, do not start Phase 6.57 or Batch 27.
