# राजस्थान parallel gap batch 11 — 2026-12-06

**Base main:** `a83598683457f4db528be3ce0fb93c6a097ccd1f`  
**Branch:** `content/phase-6-56-rajasthan-art-crafts-gap-batch-11-2026-12-06`  
**Phase:** 6.56 IN_PROGRESS; no phase transition.  
**Scope:** चित्रकला एवं हस्तशिल्प parent topic के तीन पहले से मौजूद empty concepts; कोई नया concept ID या taxonomy नहीं।

## Bounded parallel increment

| Existing subtopic | Concept ID | Candidate IDs | Added |
|---|---|---|---:|
| फड़ चित्रकला | `catalog.rajasthan_art_and_culture_painting_and_handicrafts_phad_painting` | RAC-PHAD-001–006 | 6 |
| नीली मृद्भांड कला | `catalog.rajasthan_art_and_culture_painting_and_handicrafts_blue_pottery` | RAC-BLU-001–008 | 8 |
| थेवा कला | `catalog.rajasthan_art_and_culture_painting_and_handicrafts_thewa_art` | RAC-THE-001–008 | 8 |
| **कुल** | **3 existing concepts** | | **22** |

All additions use Hindi question → direct answer, source URL + section locator, `language_code=hi`, and `verification_status=NEEDS_REVIEW`. No live DB write, migration, reviewer approval, VERIFIED/PYQ promotion or exam-syllabus mapping.

## Official source register

**S1 — Department of Tourism, Government of Rajasthan.** “Shopping in Rajasthan.”  
URL: https://www.tourism.rajasthan.gov.in/shopping-in-rajasthan.html  
- “PHADS AND PICHWAIS”, HTML line 976: scroll painting, 15–30-foot cloth, Pabuji and Devnarayan, Joshis of Shahpura near Bhilwara, Bhagwat Purana and folk stories.
- “BLUE POTTERY”, HTML lines 1019–1021: quartz base; Jaipur route from Persia/Afghanistan; material ingredients; copper/cobalt oxides; motifs/products; practice centres. The no-crack statement is explicitly attributed to the portal in RAC-BLU-008 and is not asserted as a general scientific law.
- Accessed 2026-12-06. Source is a government tourism information page, not a technical ceramics manual.

**S2 — Department of Tourism, Government of Rajasthan.** “Pratapgarh.”  
URL: https://www.tourism.rajasthan.gov.in/content/rajasthan-tourism/en/tourist-destinations/Pratapgarh.html  
- “THEWA ART”, HTML lines 996–997: jewellery-making technique; worked gold sheet on molten glass; Pratapgarh; Mughal-age origin statement; 23K gold and multicoloured glass; special glass treatment; hand-crafted duration of about one month; motifs.
- Page displays LAST UPDATE 30-July-2026; accessed 2026-12-06.
- Tourism source describes the craft; independent craft/history review remains required.

## Exact and semantic duplicate checks

- 22 new IDs were checked against all existing IDs in the 406-item parallel asset; no ID collision.
- NFKC/casefold/whitespace-normalised exact question-stem check across the 406 existing rows and the 22 new rows: 0 collisions.
- Semantic shortlist: existing `RECO-HAND-003` mentions Thewa only as one example in an economy/handicraft-industry question; `RECO-HAND-004` names Blue Pottery in a policy-list question. The new entries test craft-specific material, technique, geography and motifs under their already-existing Art & Culture concepts. They are related at subject level, but not repeated question-answer facts.
- Candidate texts are concise (question/answer each ≤240 characters); facts remain source-attributed and review-pending.

## Resulting offline inventory in this branch

- Parallel-subject asset: 406 → 428 items; Art & Culture 75 → 97.
- Total bundle: 891 → 913 unique Hindi candidates.
- Rajasthan concepts with candidates: 81/137 → 84/137; empty concepts: 56 → 53.
- CSV concept-reference rows: 892 → 914 (one pre-existing related-concept cross-reference remains).
- History 485, Geography 109, Polity & Administration 130 and Economy 92 are unchanged.
- All 913 candidates remain NEEDS_REVIEW; these are Git/offline drafts only, not live DB records and not actual PYQs.

## Visual/review limits

The source pages were checked as HTML text. No PDF/image-derived factual claim is used in this batch. Independent reviewer validation, exam-specific official-syllabus mapping and learner publication remain outstanding.
