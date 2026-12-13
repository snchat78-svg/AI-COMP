# Class IX Rajasthan One-Liner input pilot — 13 December 2026

## Purpose

Test the existing AI-COMP topic-linked One-Liner storage path with a small Class IX Rajasthan Studies content batch. Scope is deliberately limited to six questions from the World Heritage subject area. The pilot reuses existing concepts and does not change the student dashboard, topic navigation, or offline hierarchy.

## Book and source boundary

- Curriculum context: RBSE Class IX, Rajasthan Ko Jano Part-I: Dharohar evam Sanskriti (2026–27), Chapter 8, “Rajasthan ki Vishwa Virasat”, printed page 78.
- Official RBSE book PDF link: https://rajeduboard.rajasthan.gov.in/books-2019/books-2026/cls9/rajasthanpart1.pdf
- Retrieval note: the official RBSE PDF URL was identified, but the original PDF bytes could not be downloaded/opened from the retrieval runtime during this work unit. This note does not claim that the PDF was downloaded or parsed directly during this pilot.
- Factual evidence: the source URLs stored on the candidate rows point to official UNESCO World Heritage Centre property pages. These corroborate the specific facts used below. The RBSE book chapter/page is recorded as curriculum context, not as the source URL for the detailed facts.

## Question batch

All IDs below are new and all records are staged by migration 0039_phase_6_56_class9_rajasthan_world_heritage_pilot.sql. The status is NEEDS_REVIEW for every row.

| ID | Existing subject/topic mapping | One-Liner question | Answer | Fact source |
|---|---|---|---|---|
| RBSE9-WH-001 | राजस्थान कला एवं संस्कृति → स्थापत्य एवं विरासत → पर्वतीय दुर्ग | यूनेस्को के विवरण में जैसलमेर दुर्ग किस प्रकार के भू-दृश्य में स्थित पहाड़ी दुर्ग का उदाहरण है? | मरुस्थलीय भूभाग में स्थित पहाड़ी दुर्ग। | UNESCO Property 247 |
| RBSE9-WH-002 | राजस्थान कला एवं संस्कृति → महत्वपूर्ण पर्यटन स्थल → जिलावार पर्यटन स्थल | जयपुर के जंतर-मंतर को यूनेस्को की विश्व विरासत सूची में किस वर्ष अंकित किया गया? | 2010 में। | UNESCO Property 1338 |
| RBSE9-WH-003 | राजस्थान कला एवं संस्कृति → महत्वपूर्ण पर्यटन स्थल → जिलावार पर्यटन स्थल | जयपुर शहर को यूनेस्को की विश्व विरासत सूची में किस वर्ष अंकित किया गया? | 2019 में। | UNESCO Property 1605 |
| RBSE9-WH-004 | राजस्थान कला एवं संस्कृति → महत्वपूर्ण पर्यटन स्थल → जिलावार पर्यटन स्थल | यूनेस्को के अनुसार जयपुर का जंतर-मंतर मुख्यतः किस कार्य के लिए बनाया गया खगोलीय स्थल है? | खगोलीय स्थितियों का नग्न आँखों से अवलोकन करने के लिए। | UNESCO Property 1338 |
| RBSE9-WH-005 | राजस्थान कला एवं संस्कृति → महत्वपूर्ण पर्यटन स्थल → जिलावार पर्यटन स्थल | जयपुर के जंतर-मंतर में लगभग कितने मुख्य स्थिर खगोलीय उपकरण हैं? | लगभग 20 उपकरण। | UNESCO Property 1338 |
| RBSE9-WH-006 | राजस्थान कला एवं संस्कृति → महत्वपूर्ण पर्यटन स्थल → जिलावार पर्यटन स्थल | यूनेस्को के अनुसार जयपुर नगर का ऐतिहासिक नियोजन किस प्रकार के नगर-विन्यास मॉडल पर आधारित है? | ग्रिड-आयरन (Grid-iron) मॉडल पर। | UNESCO Property 1605 |

## Reused concept IDs

- Hill Forts: catalog.rajasthan_art_and_culture_architecture_and_heritage_hill_forts
- District-wise Tourist Places: catalog.rajasthan_art_and_culture_tourism_and_important_places_district_wise_tourist_places

Both already exist in the canonical RBSE/Rajasthan topic catalogue and Phase 6.53 database catalogue. No topic/catalogue seed or Flutter asset change is part of this pilot.

## Duplicate and integrity handling

- Before choosing the batch, the existing topic assets were reviewed. Existing questions already cover the six-fort list, general natural defences, Ranthambore as a forest fort, Gagron as river-protected, Mandan as Kumbhalgarh’s architect, water harvesting, and Keoladeo’s 1985 inscription. Those overlapping candidates were excluded.
- New IDs: 6; unique IDs within batch: 6.
- Migration uses ON CONFLICT (concept_id, language_code, content_hash) DO NOTHING.
- SHA-256 Q&A hashes are produced using the domain model's canonical normalization.
- The regression test checks exact question-stem collisions against all three current offline question assets, existing offline concept IDs and the original database concept catalogue.

## Storage and learner visibility

- Destination table: question_bank_one_liners.
- Status: NEEDS_REVIEW on all six rows. The authoring/migration path cannot self-verify.
- Learner verified-list endpoint reads only VERIFIED records. These pending rows are not claimed as student-visible, practice-eligible or historical PYQs.
- The migration file is committed, but it has not been applied to the live database. Prior continuity evidence says migration 0038 was still unapplied and live DB state was NOT_QUERIED. The manual migration workflow was not dispatched in this task.
- The offline question asset remains at 1,621 candidates; these six are SQL-staged rows and are not included in that offline count.

## Code and validation changes

- Migration: database/migrations/0039_phase_6_56_class9_rajasthan_world_heritage_pilot.sql
- Regression test: tests/test_phase_6_56_class9_rajasthan_world_heritage_pilot.py
- No file under apps/mobile/ was changed, so the dashboard, navigation and existing topic hierarchy were left untouched.
- Test workflow run: https://github.com/snchat78-svg/AI-COMP/actions/runs/49113206488 (observed in progress when this note was written; refresh run status before claiming success).

## References

- RBSE Class IX book PDF link: https://rajeduboard.rajasthan.gov.in/books-2019/books-2026/cls9/rajasthanpart1.pdf
- UNESCO Hill Forts of Rajasthan: https://whc.unesco.org/en/list/247
- UNESCO The Jantar Mantar, Jaipur: https://whc.unesco.org/en/list/1338
- UNESCO Jaipur City, Rajasthan: https://whc.unesco.org/en/list/1605
