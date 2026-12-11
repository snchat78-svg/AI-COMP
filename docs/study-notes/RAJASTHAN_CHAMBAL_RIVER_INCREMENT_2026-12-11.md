# चंबल नदी — 17 direct Hindi Q&A candidates (2026-12-11)

**Repository:** `snchat78-svg/AI-COMP` • **Branch:** `main`  
**Concept:** `catalog.rajasthan_geography_rivers_and_drainage_chambal_river`  
**Asset:** `apps/mobile/assets/question_bank/rajasthan_parallel_subjects_drafts.json`  
**Asset commit:** [b39af7b](https://github.com/snchat78-svg/AI-COMP/commit/b39af7b020d9541ee7babca6dc41b64cb09d83c0)  
**Count:** 17 new direct candidates (11 CWC geography facts + 6 state-tourism facts). All remain `NEEDS_REVIEW`.

## Added candidate IDs

- `RGEO-CHM-001`
- `RGEO-CHM-002`
- `RGEO-CHM-003`
- `RGEO-CHM-004`
- `RGEO-CHM-005`
- `RGEO-CHM-006`
- `RGEO-CHM-007`
- `RGEO-CHM-008`
- `RGEO-CHM-009`
- `RGEO-CHM-010`
- `RGEO-CHM-011`
- `RGEO-CHM-TUR-001`
- `RGEO-CHM-TUR-002`
- `RGEO-CHM-TUR-003`
- `RGEO-CHM-TUR-004`
- `RGEO-CHM-TUR-005`
- `RGEO-CHM-TUR-006`

## Source and page-level review

- **Central Water Commission (CWC), Ministry of Jal Shakti, Government of India**, *Assessment of Water Resources of India, Volume-II: Major Sub-basins*, September 2024, CWC Publication No. CWC/2024/143. Printed p.12, §3.1 “About Chambal Sub-basin”. URL: https://cwc.gov.in/sites/default/files/assessment-water-resources-india-vol-ii.pdf#page=26
  - CWC calls Chambal Charmanvati in ancient times, identifies it as the most important Yamuna tributary and the largest river flowing through Rajasthan, and places its source in the Vindhya range near Mhow, Indore district, at 854m.
  - It identifies Banas as the major left-bank tributary near Rameshwar, Parbati as a major right-bank tributary near Pali, and states that the river is mainly rainfed.
  - The CWC screenshot of printed p.12 was inspected. The report also includes a disclaimer that its assessment is for research/study and not for specific claims/counter-claims. Basin area is therefore phrased as the value stated for the *Chambal sub-basin* in this report, not as a current measured river-only catchment.
- **Rajasthan Tourism, Government of Rajasthan**, “Kota” destination page, sections “Chambal River Front”, “Chambal Garden” and “Chambal River Boat Safari”. Last updated 30-07-2026. URL: https://www.tourism.rajasthan.gov.in/kota.html
  - Supports the listed 2.75km river-front extent from Kota Barrage to Nayapura Pulia, 26 ghats, the department’s heritage-river-front description, the forest-office jetty starting point and 2–3-hour safari details.

## Concept coverage and source QA

- Before this increment, Chambal had no direct candidate; one Banas candidate already had a `related_concept_ids` cross-reference to Chambal.
- New direct candidates: 17; total CSV references for this concept: **18** (17 direct + 1 pre-existing related cross-reference).
- Collision gate versus the previous 1,350 unique candidates and within this batch: 0 duplicate IDs; 0 exact normalized stem collisions.
- All 17 rows use Hindi, HTTPS URLs, non-empty evidence, and `NEEDS_REVIEW`.
- The Rajasthan concept catalogue is unchanged. No live DB read/write, import, migration, VERIFIED promotion, previous-year classification, quiz eligibility or official exam-specific mapping was performed.

## Bundle snapshot after this increment

- Offline bundle: **1,367 unique rows** (399 + 156 + 812).
- Subject totals: History 555, Geography 192, Polity & Administration 201, Art & Culture 273, Economy 146.
- 136/137 concepts now have direct candidate rows; any direct-or-related reference is present in 136/137. Saints & Sects is now the only concept with no candidate reference.
- Direct candidate depth: 1 concept with zero rows; 21 with 1–4; 84 with 5–9; 23 with 10–19; 8 with 20+. The direct content count for Chambal is now 17; the 18th CSV reference is the pre-existing related pointer.
- CSV total: 1,368 Rajasthan concept references.

## Next gates

- All 17 remain `NEEDS_REVIEW`; independent source/answer review is mandatory before any publication.
- Batch 26’s 40 traditional-dress items still await accessible official page images and independent reviewer sign-off. Do not start Batch 27 (Saints & Sects) before Batch 26 closes.
- Phase 6.56 stays `IN_PROGRESS`; Phase 6.57 stays `PLANNED`; Phase 2.2 and Phase 6.58 stay `BLOCKED`.
