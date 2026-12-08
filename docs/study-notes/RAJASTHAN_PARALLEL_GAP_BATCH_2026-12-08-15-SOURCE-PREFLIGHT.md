# Phase 6.56 — Batch 15 source preflight

**Date:** 2026-12-08  
**Status:** Planning/source preflight only; no question candidates added by this document.  
**Selection rule:** Re-read the current main coverage CSV after Batch 14; each selected concept has zero Git candidate rows and already exists in the canonical catalogue.

## Five candidate concepts and source evidence

| Subject → topic → concept | Existing concept ID | Official source and usable locator | Preflight decision |
|---|---|---|---|
| Rajasthan History → युद्ध एवं संधियाँ → 1818 की संधि | `catalog.rajasthan_history_battles_and_treaties_treaty_of_1818` | Rajasthan District Gazetteers, Hanumangarh, historical account of Bikaner; printed page 53 / PDF page locator shown in the official state-hosted gazetteer. It records the Bikaner–East India Company treaty dated 9 March 1818. | Use only Bikaner-specific treaty facts; do not generalize this as one single treaty signed by all Rajputana states. |
| Rajasthan History → किसान एवं जनजातीय आंदोलन → एकी आंदोलन | `catalog.rajasthan_history_peasant_and_tribal_movements_eki_movement` | RBSE Class XII History, Chapter 7 “राजस्थान का स्वाधीनता संग्राम एवं एकीकरण”; study-point section identifies Motilal Tejawat as the initiator. The source locator must be visually checked against the printed page before candidate creation. | Restrict first batch to clearly stated textbook facts; avoid disputed dates/places unless corroborated. |
| Rajasthan History → स्वतंत्रता आंदोलन एवं राजस्थान का एकीकरण → राजस्थान में 1857 का विद्रोह | `catalog.rajasthan_history_freedom_movement_and_integration_revolt_of_1857_in_rajasthan` | RBSE Class XII History, Chapter 7, section “राजस्थान और 1857 का स्वतंत्रता संग्राम” (PDF page 110 / printed page 101) and “अध्ययन बिन्दु” (printed page 167). | Source supports Rajasthan-specific centres and broad participation; keep wording tied to the textbook and avoid sensational casualty details. |
| Rajasthan Geography → कृषि एवं संसाधन → प्रमुख फसलें | `catalog.rajasthan_geography_agriculture_and_resources_major_crops` | Government of Rajasthan Finance Department, *Economic Review 2024-25*, “Agriculture Growth and Farmers Welfare” and crop GVO figures (PDF pp.132–134). | Use date-stamped 2024-25 facts only; do not treat advance estimates as final values. |
| Rajasthan Geography → कृषि एवं संसाधन → पशुधन | `catalog.rajasthan_geography_agriculture_and_resources_livestock` | Government of Rajasthan Finance Department, *Economic Review 2024-25*, “Livestock for Prosperous Farming” (PDF p.159), plus Rajasthan government-hosted 20th Livestock Census 2019 table. | Mark census year explicitly; avoid presenting 2019 counts as current population. |

## Source links

- RBSE Class XII History PDF: https://rajeduboard.rajasthan.gov.in/books-2017/12/Histry.pdf
- Rajasthan Finance Department Economic Review 2024-25: https://finance.rajasthan.gov.in/docs/budget/statebudget/2025-2026/EconomicReviewE.pdf
- Rajasthan Government Hanumangarh District Gazetteer: https://jankalyanfile.rajasthan.gov.in/Content/UploadFolder/DepartmentMaster/100/2023/Sep/30409/1002b8c1601-1f4b-47f8-95a7-c8eaebadc4a8.pdf
- Rajasthan Government 20th Livestock Census 2019 table: https://jankalyanfile.rajasthan.gov.in/Content/UploadFolder/OrderEntry/A_H/2022/Departmental_Activities/O_310322_37b799af-ac1f-4de9-bf9a-942f50873217.pdf

## Gate before Batch 15 drafting

1. Verify the five concepts remain zero-candidate in the latest main CSV at the time of drafting.
2. Inspect the relevant PDF page images for the textbook/gazetteer locators; search snippets alone are not independent source review.
3. Extract only facts directly supported by the cited section/table and attach exact page/heading evidence to every item.
4. Run exact normalized-stem and semantic-near-duplicate review against all current bundle assets.
5. Keep every generated item `NEEDS_REVIEW`; no VERIFIED/PYQ promotion, no live DB write and no taxonomy changes.

Phase 6.56 remains IN_PROGRESS. This preflight does not satisfy independent review, exam-specific syllabus mapping, live DB acceptance or APK release gates.
