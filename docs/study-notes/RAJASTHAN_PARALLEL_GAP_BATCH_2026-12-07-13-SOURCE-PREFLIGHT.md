# Rajasthan parallel gap batch 13 — source preflight (2026-12-07)

**Status:** source preflight completed and converted into Batch 13 on 2026-12-08. After PR #156 merged, the canonical main CSV was re-read: all five listed concepts still had zero candidates. Five existing concepts now each have five source-attributed Q&A drafts (25 total), all NEEDS_REVIEW. No taxonomy IDs were changed.

## Selected existing concept IDs

| Subject | Topic / subtopic | Existing concept ID |
|---|---|---|
| राजस्थान इतिहास | किसान एवं जनजातीय आंदोलन → बिजौलिया किसान आंदोलन | `catalog.rajasthan_history_peasant_and_tribal_movements_bijolia_movement` |
| राजस्थान भूगोल | जलवायु एवं पर्यावरण → प्राकृतिक वनस्पति | `catalog.rajasthan_geography_climate_and_environment_natural_vegetation` |
| राजस्थान राजव्यवस्था एवं प्रशासन | राजस्थान के राज्य स्तरीय संस्थान → राज्य लोक सेवा आयोग | `catalog.rajasthan_polity_and_administration_rajasthan_state_institutions_state_public_service_commission` |
| राजस्थान कला एवं संस्कृति | लोक नृत्य एवं संगीत → तेरह ताली | `catalog.rajasthan_art_and_culture_folk_dance_and_music_terah_taali` |
| राजस्थान अर्थव्यवस्था | पर्यटन एवं सेवाएँ → वन्यजीव पर्यटन | `catalog.rajasthan_economy_tourism_and_services_wildlife_tourism` |

## Official evidence locators checked

1. **Bijolia peasant movement**
   - Rajasthan Legislative Assembly Secretariat, Digital Museum, “People’s Movements in Rajputana”: [official page](https://assembly.rajasthan.gov.in/DigitalMuseum/PeopleMovements.html), paragraph 1. It groups Bijolia with other agrarian movements and describes the focus as agrarian rights, abolition of begar, opposition to exploitative jagirdari and spread of liberal ideas.
   - Board of Revenue for Rajasthan, “History” → “स्वाधीनता संग्राम और किसान आंदोलन”: [official page](https://landrevenue.rajasthan.gov.in/content/landrevenuenew/en/board-of-revenue-for-raj-dep/about-us/history.html), paragraph beginning “सन् 1921 के बिजौलिया के किसानों…”.
   - **Chronology hold:** the available institutional summaries do not establish one unambiguous start/end chronology for a safe exam question. Keep start/end-year, phase-duration and agreement-date questions out of this first batch. Safer questions can cover agrarian grievances, begar, jagirdari and movement significance with precise locators.

2. **Natural vegetation**
   - Forest Department, Government of Rajasthan, “Natural Forests”: [official page](https://forest.rajasthan.gov.in/content/raj/forest/en/footernav/forest-resource/forest-in-rajasthan/natural-forests.html), main forest-distribution paragraph; “four broad forest types”; “Tropical Thorn Forests”; “Tropical Dry Deciduous Forests”; and “Central Indian Sub-tropical Hill Forests”. The page gives west/east-south distribution, thorn-forest species and districts, and dry-deciduous locations/species. Use this page's four-category classification consistently; do not merge it with other summaries that use three categories.

3. **Rajasthan Public Service Commission**
   - RPSC, “Information Handbook under the Right to Information Act, 2005” (cover states updated 12-12-2025): [official PDF](https://rpsc.rajasthan.gov.in/Static/Others/RPSC_RTI.pdf), printed pages 4–6, paragraphs on Article 315 and Article 320. It identifies RPSC as a body under Article 315 and lists Article 320 consultation areas: recruitment methods, appointments/promotions/transfers and candidate suitability, disciplinary matters, legal-cost claims, injury-pension claims, and matters referred by the Government.
   - Avoid names/designations of current Chairman/Members from the handbook roster: they are changeable and require a fresh current-page check. Article-level and function facts are the safer first-draft scope.

4. **Terah Taali**
   - Rajasthan Foundation, “Dance forms of Rajasthan”: [official page](https://foundation.rajasthan.gov.in/DanceformsofRajasthan.aspx), subsection “Terah Taali Folk Dance”, paragraph immediately below the heading. It says women from the Kamad group perform it, sitting on the floor, with many manjiras wrapped around the body and struck with one held in the hand.
   - Keep exact counts and precise body placement of individual cymbals out of the first batch unless separately corroborated by an accessible official source. The Foundation text is enough for performer/community and broad performance-method facts.

5. **Wildlife tourism**
   - Rising Rajasthan, Government of Rajasthan, “Tourism”: [official portal](https://rising.rajasthan.gov.in/tourism), section “Opportunities” → “Eco-Tourism”. The page lists eco-tourism inventory (national parks, wildlife sanctuaries, tiger reserves, conservation reserves and biological parks) and section “Rajasthan Landscape” gives sector/economic indicators. These portal figures were retrieved on 2026-12-07 and must be date-stamped, not treated as timeless.
   - Rajasthan State Biodiversity Board, “Wild Life Protection Areas”: [official page](https://environment.rajasthan.gov.in/content/environment/en/rajasthan-state-biodiversity-board/about-rajasthan/wild-life-protection-areas.html), section “Wild Life Protection Areas”, table “National Parks” and table “Sanctuaries”. It lists protected areas, districts and main wildlife. Prefer park/district/species facts with these explicit row locators; recheck inventory counts before publication.

## Drafting and review gates

- Completed: PR #156 merged at SHA e722bafb86caddbd4a467c14a6eff39f24ec2dc3; main CSV re-read and all five concepts reconfirmed empty before this batch.
- Reuse existing IDs only; target concise Hindi question + direct answer pairs covering distinct examinable points, not quota filler. Check exact normalized stems and semantic learning-point overlap against the complete current offline bundle.
- For every row, add exact HTTPS source URL and a specific page/section/paragraph/table locator. Use current dates for statistics/rosters/inventory facts; avoid unstable values when stable facts suffice.
- All new material must remain `NEEDS_REVIEW`; do not mark it VERIFIED, map it to an official exam syllabus without evidence, call it a PYQ, or import it into production.
- Keep One-Liner study notes separate from real Previous Exam Papers.

**Result:** 25 Hindi Q&A candidates have been added under these five concepts. See RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-08-13.md. All remain NEEDS_REVIEW; live DB NOT_QUERIED; independent review and exam-specific syllabus mapping remain pending.
