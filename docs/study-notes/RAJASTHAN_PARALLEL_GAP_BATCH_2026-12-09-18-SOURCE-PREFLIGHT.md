# Phase 6.56 — Batch 18 source preflight

Date: 2026-12-09  
Branch: `main`  
Scope: five zero-candidate concepts in the existing Rajasthan Geography catalogue; 25 Hindi Q&A drafts. No taxonomy IDs were added.

| Concept | Source | Source locator | Boundaries |
|---|---|---|---|
| अधात्विक खनिज | [Rajasthan Department of Mines & Geology — Non-Metallic Minerals](https://mines.rajasthan.gov.in/dmgcms/page?menuName=7mNDHM7a6lMXQWl3OsFRH0%3B455611%3Bj3gn6G58v&theme=Default) | Barytes, Calcite, Clay, Dolomite and Feldspar sections. | Resource estimates are quoted as the Department's published estimates, not annual production or current reserves. Confirm future revisions before using them as current statistics. |
| ऊर्जा संसाधन | [RRECL — Developer Connect Portal FAQ](https://energy.rajasthan.gov.in/rrecl/pages/sm/department-page/375532/3319) | Role of RRECL; types of renewable sectors; solar park; hybrid energy; support to farmers. | Policy and program details can change. These candidates remain drafts and require independent review. |
| जनजातियाँ एवं वितरण | [RBSE — History and Culture of Rajasthan, Class X](https://rajeduboard.rajasthan.gov.in/books-2019/books-2022/cls10/HistorynCulture.pdf#page=133) | “Wagadi” and “Bhili and other Hilly Dialects” sections in the language/dialect chapter. | PDF text extraction identifies Wagadi, Gujarati influence and Bhil/Meena/Garasiya statements. Page screenshot retrieval failed in this runtime; reviewer must visually inspect the printed page before approval. |
| परिवहन गलियारे | [Government of Rajasthan — Economic Review 2024-25](https://finance.rajasthan.gov.in/docs/budget/statebudget/2025-2026/EconomicReviewE.pdf#page=176) | Delhi-Mumbai Industrial Corridor and Western Dedicated Freight Corridor; printed p.139. | The WDFC distance/share and DMIC influence band are dated document facts. Reconfirm against later Economic Review editions before presenting as the latest status. PDF screenshot retrieval failed in this runtime; reviewer visual check remains open. |
| शहरी केंद्र | [Government of Rajasthan — Economic Review 2022-23](https://finance.rajasthan.gov.in/docs/budget/statebudget/2023-2024/economicreviewE.pdf#page=180) | Figure 7.7, “Cities/Urban Agglomerations with population of 1 lakh and above”; Census 2011. | Values are Census 2011 rounded lakh figures reproduced in the 2022-23 review. They are explicitly dated, not current population estimates. PDF screenshot retrieval failed in this runtime; reviewer visual check remains open. |

## Batch 18 candidate IDs

- अधात्विक खनिज: RGEO-NMM-001–005
- ऊर्जा संसाधन: RGEO-ENR-001–005
- जनजातियाँ एवं वितरण: RGEO-TRI-001–005
- परिवहन गलियारे: RGEO-TRN-001–005
- शहरी केंद्र: RGEO-URB-001–005

Every item uses an existing canonical concept ID, Hindi question/answer, an HTTPS source URL, a section/figure locator and `NEEDS_REVIEW` status.

## Review and publication gates

1. AI-assisted exact normalized question-stem comparison against all prior 1,066 candidates and within Batch 18 found **zero collisions**. This does not replace semantic near-match review.
2. The RBSE and Economic Review PDFs returned extracted text, but screenshot retrieval returned an internal error. A reviewer must visually inspect the relevant pages before approval.
3. No live database query/import, production migration, answer verification, syllabus mapping or independent reviewer sign-off occurred.
4. All 25 additions remain `NEEDS_REVIEW`; none is a confirmed PYQ or `VERIFIED` item.

**Phase 6.56 remains IN_PROGRESS.** Continue on the same main-line content lane, using the refreshed CSV before selecting another empty concept. Do not start Phase 6.57.


## 2026-12-10 — updated official urban-statistics edition

For `RGEO-URB-001–005`, the later Government of Rajasthan *Economic Review 2024-25* was checked. Its section “Cities/Urban agglomeration (UAs) with population of 1 lakh and above” on printed p.71 explicitly attributes the five values to Census 2011 and states Jaipur 30.46 lakh, Jodhpur 11.38 lakh, Kota 10.02 lakh, Bikaner 6.44 lakh and Banswara 1.01 lakh. The canonical JSON source reference was updated from the 2022-23 review to this 2024-25 official edition. These remain historical Census 2011 numbers.

The source's searchable text is available, but screenshot calls for the Economic Review and RBSE PDFs still returned an internal “not accessible” error on 2026-12-10. No page-image QA or independent approval is claimed. All 25 Batch 18 records remain `NEEDS_REVIEW`.


## 2026-12-24 — page-image gate status

The official RBSE and Economic Review PDFs were re-opened through the supported route; both were inaccessible. No relevant Batch 18 page-render artifact was found in the available GitHub Actions artifact pages. Do not locally bypass the failed endpoint or claim visual QA. All Batch 18 drafts remain NEEDS_REVIEW pending a supported page-image review.
