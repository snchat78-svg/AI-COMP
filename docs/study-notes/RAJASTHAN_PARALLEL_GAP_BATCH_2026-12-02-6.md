# Rajasthan parallel gap batch 6 — 2 December 2026

**Base main:** `d65de23c286117699611138a05ca6793206023af` · **Phase:** 6.56 IN_PROGRESS · **Added:** 43 Hindi Q→A drafts; all `NEEDS_REVIEW`.

| Existing hierarchy | Concept ID | Draft range | Count |
|---|---|---|---:|
| राजस्थान इतिहास → युद्ध एवं संधियाँ → हल्दीघाटी का युद्ध | `catalog.rajasthan_history_battles_and_treaties_battle_of_haldighati` | HIS-HAL-001–008 | 8 |
| राजस्थान भूगोल → झीलें, बाँध एवं नहरें → प्रमुख बाँध | `catalog.rajasthan_geography_lakes_dams_and_canals_major_dams` | RGEO-DAM-001–012 | 12 |
| राजस्थान राजव्यवस्था एवं प्रशासन → स्थानीय स्वशासन → जिला परिषद | `catalog.rajasthan_polity_and_administration_local_self_government_zila_parishad` | RPO-ZP-001–008 | 8 |
| राजस्थान कला एवं संस्कृति → लोक नृत्य एवं संगीत → घूमर | `catalog.rajasthan_art_and_culture_folk_dance_and_music_ghoomar` | RAC-GHO-001–006 | 6 |
| राजस्थान अर्थव्यवस्था → योजना एवं विकास → सहकारिता | `catalog.rajasthan_economy_planning_and_development_cooperatives` | RECO-COOP-001–009 | 9 |

## Official sources
- Rajasthan Foundation, Battle of Haldighati: https://foundation.rajasthan.gov.in/BraveryStories.aspx
- Rajasthan Tourism, Haldighati: https://www.tourism.rajasthan.gov.in/content/rajasthan-tourism/en/tourist-destinations/haldighati.html
- Central Water Commission, 24-09-2024 Rajasthan reservoir table: https://cwc.gov.in/sites/default/files/dfsitrepca-24.09.2024.pdf
- Rajasthan Pratapgarh District Gazetteer, Table 4.3 p.21 and water-resources section p.22: https://jankalyanfile.rajasthan.gov.in/Content/UploadFolder/DepartmentMaster/100/2023/Sep/30409/100e6c14c4c-f2de-4eb1-b476-363069e0497e.pdf
- India Code, Rajasthan Panchayati Raj Act 1994, Sections 11/35/47/57/82: https://upload.indiacode.nic.in/showfile?actid=AC_RJ_83_1129_00001_00001_1563516015325&filename=complete_acts_of_panchayati_raj_1994.pdf&type=actfile
- Rajasthan Tourism Ghoomar Festival 2025 Rule Sheet: https://www.tourism.rajasthan.gov.in/content/dam/rajasthan-tourism/english/homepage/pdf/rajkaj_1763366907411.pdf
- Rajasthan Tourism G20 Sherpa cultural-programme brief: https://www.tourism.rajasthan.gov.in/content/dam/rajasthan-tourism/english/pdf/office-order-circulars/G20_Sherpa_Meeting.pdf
- Rajasthan Finance Department Economic Review 2025–26: https://finance.rajasthan.gov.in/docs/budget/statebudget/2026-2027/Economicreviewe.pdf

## Audit
- Exact normalized question-stem collisions against the prior 777 candidates: **0**; internal batch duplicates: **0**.
- Haldighati outcome question omitted because Foundation and RBSE accounts differ. Questions retain date, location and named participants only.
- Haldighati distances retain their separate reference points. Dam records use dated CWC/Gazetteer facts; CWC is not live reservoir information; the conflicting Bisalpur district field is omitted.
- Zila Parishad questions were semantically revised to remove near-duplicate Panchayat Samiti facts. They now use Sections 11/35/47/57/82 (territorial extent, Pramukh powers, meetings, standing committees and district-level officers); amendments, Rules and notifications need legal review. Ghoomar rule sheet is a competition rubric, not a full ethnographic account.
- Cooperative figures are the 2025–26 snapshot through December 2025, not current 2026 live figures. Dairy Cooperatives not repeated.
- Finance PDF exceeded direct-open content size; official indexed text was inspected, full PDF recheck remains necessary.

## Inventory and remaining gates
- History Chapter 2 399 + History-parallel 39 + parallel subjects 382 = **820 unique candidates**.
- Subject totals: History 438, Geography 103, Polity 122, Art & Culture 70, Economy 87.
- Candidate references 69/137; 68 concepts still empty; CSV reference sum 821 because one pre-existing item has one related-concept reference.
- Live DB NOT_QUERIED; all 43 NEEDS_REVIEW. No syllabus mapping, independent approval, import/migration, VERIFIED/PYQ promotion, authenticated mobile E2E or production APK release.
- Phase 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 and 2.2 BLOCKED. Next: re-read the live CSV and choose the next five still-empty concepts; do not skip to Chapter 3/Phase 6.57.


## Semantic re-review — Zila Parishad (RPO-ZP-001–008)

- The initial set was compared with existing RPO-GP/RPO-PS questions using token similarity and manual reading. Similar items about corporate-body status, Section 54 delegation, duties/schedules and meeting-official voting were replaced.
- Replacements now use distinct Zila Parishad provisions: Sections 11 (territorial extent/name), 35(1)(f) (disaster-relief sanction), 35(1)(i) (block inspections), 35(1)(j) (annual CEO work report), 47 (quarterly meetings), 57 (five standing committees) and 82(2) (district-level officers).
- All eight candidates remain `NEEDS_REVIEW`. The ₹1 lakh ceiling in Section 35(1)(f) must be checked against current amendments/Rules before publication.


Additional overlap refinement: RPO-ZP-001 now asks specifically which two area types are excluded from Zila Parishad jurisdiction; RPO-ZP-008 asks about statutory CEO eligibility under Section 82(1), not the general appointment of officers. This removes the remaining high-scoring lexical proximity to the Panchayat Samiti formation and Vikas Adhikari appointment questions.


Further semantic de-duplication refinement: HIS-HAL-002 was changed from an Aravalli-range identification fact (which shared its one-word answer with an existing Rajasthan geography question) to the distinct official Tourism fact that the Haldighati pass connects Rajsamand and Pali districts.
