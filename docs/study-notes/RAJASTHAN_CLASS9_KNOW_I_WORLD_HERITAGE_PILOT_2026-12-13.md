# Class IX Rajasthan One-Liner input pilot — 13 December 2026

## Purpose

Test the existing AI-COMP topic-linked One-Liner storage path with a small Class IX Rajasthan Studies content batch. The pilot uses existing concepts that are present in both the mobile topic hierarchy and the database catalogue. No student dashboard, mobile navigation, screen, layout, or offline topic hierarchy change is included.

## Book and source boundary

- Curriculum context: RBSE Class IX, *Rajasthan Ko Jano Part-I: Dharohar evam Sanskriti* (2026–27), Chapter 8, “Rajasthan ki Vishwa Virasat”, printed page 78.
- Official RBSE book PDF link: https://rajeduboard.rajasthan.gov.in/books-2019/books-2026/cls9/rajasthanpart1.pdf
- Retrieval note: the official RBSE PDF URL was identified, but the original PDF bytes could not be downloaded/opened from the retrieval runtime during this work unit. This note does not claim that the PDF itself was downloaded or parsed in this pilot.
- Factual evidence: each candidate carries a fact-specific UNESCO World Heritage Centre source URL. The RBSE chapter/page is recorded as curriculum context; UNESCO URLs are the factual evidence sources for these six entries.

## Question batch

All six IDs are new. All remain `NEEDS_REVIEW`.

| ID | Existing subject → topic → subtopic | One-Liner question | Answer | Fact source |
|---|---|---|---|---|
| RBSE9-WH-001 | राजस्थान कला एवं संस्कृति → स्थापत्य एवं विरासत → पर्वतीय दुर्ग | यूनेस्को के विवरण में जैसलमेर दुर्ग किस प्रकार के भू-दृश्य में स्थित पहाड़ी दुर्ग का उदाहरण है? | मरुस्थलीय भूभाग में स्थित पहाड़ी दुर्ग। | UNESCO Property 247 |
| RBSE9-WH-002 | राजस्थान अर्थव्यवस्था → पर्यटन एवं सेवाएँ → विरासत पर्यटन | जयपुर के जंतर-मंतर को यूनेस्को की विश्व विरासत सूची में किस वर्ष अंकित किया गया? | 2010 में। | UNESCO Property 1338 |
| RBSE9-WH-003 | राजस्थान अर्थव्यवस्था → पर्यटन एवं सेवाएँ → विरासत पर्यटन | जयपुर शहर को यूनेस्को की विश्व विरासत सूची में किस वर्ष अंकित किया गया? | 2019 में। | UNESCO Property 1605 |
| RBSE9-WH-004 | राजस्थान अर्थव्यवस्था → पर्यटन एवं सेवाएँ → विरासत पर्यटन | यूनेस्को के अनुसार जयपुर का जंतर-मंतर मुख्यतः किस कार्य के लिए बनाया गया खगोलीय स्थल है? | खगोलीय स्थितियों का नग्न आँखों से अवलोकन करने के लिए। | UNESCO Property 1338 |
| RBSE9-WH-005 | राजस्थान अर्थव्यवस्था → पर्यटन एवं सेवाएँ → विरासत पर्यटन | जयपुर के जंतर-मंतर में लगभग कितने मुख्य स्थिर खगोलीय उपकरण हैं? | लगभग 20 उपकरण। | UNESCO Property 1338 |
| RBSE9-WH-006 | राजस्थान भूगोल → जलवायु एवं पर्यावरण → राष्ट्रीय उद्यान एवं अभयारण्य | केवलादेव राष्ट्रीय उद्यान प्रवासी जलपक्षियों के लिए किस कारण से महत्त्वपूर्ण है? | यह प्रवासी जलपक्षियों का प्रमुख शीतकालीन पड़ाव है। | UNESCO Keoladeo National Park periodic report |

## Reused database concept IDs

- Hill Forts (1 row): `catalog.rajasthan_art_and_culture_architecture_and_heritage_hill_forts`
- Heritage Tourism (4 rows): `catalog.rajasthan_economy_tourism_and_services_heritage_tourism`
- National Parks and Sanctuaries (1 row): `catalog.rajasthan_geography_climate_and_environment_national_parks_and_sanctuaries`

All three IDs are present in database migration `0020_phase6_53_starter_topic_catalogue.sql` and in the existing offline topic catalogue. No new concept IDs or topic seed are needed.

## First integration attempt and correction

The initial migration draft incorrectly mapped five Jaipur/Jantar Mantar entries to the offline-only concept “District-wise Tourist Places”. That concept exists in the mobile offline catalogue but is absent from the database `concepts` seed. Exact-head Postgres CI run [49113206488](https://github.com/snchat78-svg/AI-COMP/actions/runs/49113206488) correctly rejected the migration with a foreign-key violation; 717 tests passed and 22 failed (the failed integration tests cascaded from migration 0039). No live database was touched.

The migration was corrected before any live apply:
- Jantar Mantar and Jaipur heritage questions were mapped to the existing database topic Heritage Tourism.
- Keoladeo migratory-waterfowl importance was mapped to the existing National Parks and Sanctuaries topic.
- The Hill Forts question continues to use the existing Hill Forts topic.

The corrected test now explicitly asserts the 1 / 4 / 1 topic distribution and checks each referenced ID against both the offline catalogue and database catalogue seed.

## Duplicate and integrity handling

- Existing overlapping questions about the six-fort list, natural defences, Gagron, Ranthambore, Mandan, hill-fort water harvesting, Keoladeo district, and Keoladeo's 1985 inscription were excluded.
- New IDs: 6; unique IDs within batch: 6.
- Migration uses `ON CONFLICT (concept_id, language_code, content_hash) DO NOTHING`.
- Content hashes are the canonical domain-model SHA-256 Q&A hashes.
- Regression tests check the pending status, HTTPS source URLs, evidence, content hashes, short One-Liner lengths, existing seeded topics, and exact question-stem duplicates against all three current offline assets.

## Storage and learner visibility

- Destination table: `question_bank_one_liners`.
- Every row is `NEEDS_REVIEW`. The migration does not mark any item `VERIFIED`.
- Learner verified-list routes expose only `VERIFIED` rows. These six pending candidates are not claimed as student-visible, practice eligible, or historical PYQs.
- Migration 0039 is committed but has not been applied to the live database. The prior checkpoint reports migration 0038 was also unapplied and live DB state `NOT_QUERIED`. The manual migration workflow was not dispatched. Do not apply until current live migration history and target are confirmed.
- Offline content total remains 1,621; the six candidates are staged only in the SQL migration, not added to the offline question bundle.

## Code and validation

- Migration: `database/migrations/0039_phase_6_56_class9_rajasthan_world_heritage_pilot.sql`
- Regression test: `tests/test_phase_6_56_class9_rajasthan_world_heritage_pilot.py`
- No file under `apps/mobile/` was changed; dashboard, navigation, layout and current topic hierarchy remain untouched.
- Corrected exact-head CI run [49113857736](https://github.com/snchat78-svg/AI-COMP/actions/runs/49113857736) passed on commit 5947daad921e3b662c4d80cc9953f1aeeb6f04d6: 739 passed, 14 warnings; API container image build succeeded. This validates migration application in disposable CI PostgreSQL only, not the live database.

## References

- RBSE Class IX book PDF link: https://rajeduboard.rajasthan.gov.in/books-2019/books-2026/cls9/rajasthanpart1.pdf
- UNESCO Hill Forts of Rajasthan: https://whc.unesco.org/en/list/247
- UNESCO The Jantar Mantar, Jaipur: https://whc.unesco.org/en/list/1338
- UNESCO Jaipur City, Rajasthan: https://whc.unesco.org/en/list/1605
- UNESCO Keoladeo National Park periodic report: https://whc.unesco.org/document/162870#page=25
