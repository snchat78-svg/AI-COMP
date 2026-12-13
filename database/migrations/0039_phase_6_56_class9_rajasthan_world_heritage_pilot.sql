-- Phase 6.56 Class IX Rajasthan study pilot.
-- Six source-backed One-Liner Q&A candidates mapped only to existing Rajasthan concepts.
-- RBSE Class IX "Rajasthan Ko Jano Part-I: Dharohar evam Sanskriti" (2026-27),
-- Chapter 8, printed p.78 is the curriculum context. Supporting fact URLs are
-- UNESCO World Heritage Centre records; this pilot does not create new topics,
-- alter mobile navigation, or mark any item VERIFIED / historical PYQ.
BEGIN;

INSERT INTO question_bank_one_liners (
    one_liner_id, concept_id, question_text, answer_text, language_code,
    source_url, source_evidence, verification_status, importance_score,
    content_hash, reviewed_at
)
VALUES
(
    'RBSE9-WH-001',
    'catalog.rajasthan_art_and_culture_architecture_and_heritage_hill_forts',
    'यूनेस्को के विवरण में जैसलमेर दुर्ग किस प्रकार के भू-दृश्य में स्थित पहाड़ी दुर्ग का उदाहरण है?',
    'मरुस्थलीय भूभाग में स्थित पहाड़ी दुर्ग।',
    'hi',
    'https://whc.unesco.org/en/list/247',
    'RBSE कक्षा 9, राजस्थान को जानो भाग–1 (2026–27), अध्याय 8 ‘राजस्थान की विश्व विरासत’, मुद्रित पृ.78—विषय-संदर्भ; तथ्य UNESCO World Heritage Centre, Property 247 के Jaisalmer विवरण से मिलान किया गया।',
    'NEEDS_REVIEW', 0.90,
    '6c17885f97f2b0433f3dac6cb642b4691889545103d96dd60692d2e67d1efd02',
    NULL
),
(
    'RBSE9-WH-002',
    'catalog.rajasthan_art_and_culture_tourism_and_important_places_district_wise_tourist_places',
    'जयपुर के जंतर-मंतर को यूनेस्को की विश्व विरासत सूची में किस वर्ष अंकित किया गया?',
    '2010 में।',
    'hi',
    'https://whc.unesco.org/en/list/1338',
    'RBSE कक्षा 9, राजस्थान को जानो भाग–1 (2026–27), अध्याय 8 ‘राजस्थान की विश्व विरासत’, मुद्रित पृ.78—विषय-संदर्भ; वर्ष UNESCO World Heritage Centre, Property 1338 से मिलान किया गया।',
    'NEEDS_REVIEW', 0.95,
    '7a8ae4e2b8b984e23a7abc3c8c84b0e846a2f3ce512ae6afbf2181a88593a2fa',
    NULL
),
(
    'RBSE9-WH-003',
    'catalog.rajasthan_art_and_culture_tourism_and_important_places_district_wise_tourist_places',
    'जयपुर शहर को यूनेस्को की विश्व विरासत सूची में किस वर्ष अंकित किया गया?',
    '2019 में।',
    'hi',
    'https://whc.unesco.org/en/list/1605',
    'RBSE कक्षा 9, राजस्थान को जानो भाग–1 (2026–27), अध्याय 8 ‘राजस्थान की विश्व विरासत’, मुद्रित पृ.78—विषय-संदर्भ; वर्ष UNESCO World Heritage Centre, Property 1605 से मिलान किया गया।',
    'NEEDS_REVIEW', 0.95,
    '0e312f9dc101543e9c6632d0914c604b19f34e88fad373537ca131f3b4420eb7',
    NULL
),
(
    'RBSE9-WH-004',
    'catalog.rajasthan_art_and_culture_tourism_and_important_places_district_wise_tourist_places',
    'यूनेस्को के अनुसार जयपुर का जंतर-मंतर मुख्यतः किस कार्य के लिए बनाया गया खगोलीय स्थल है?',
    'खगोलीय स्थितियों का नग्न आँखों से अवलोकन करने के लिए।',
    'hi',
    'https://whc.unesco.org/en/list/1338',
    'RBSE कक्षा 9, राजस्थान को जानो भाग–1 (2026–27), अध्याय 8 ‘राजस्थान की विश्व विरासत’, मुद्रित पृ.78—विषय-संदर्भ; कार्य UNESCO World Heritage Centre, Property 1338 के विवरण से मिलान किया गया।',
    'NEEDS_REVIEW', 0.90,
    '46c9bf29234b47d811ab3742f062af3a3b7edde5bd0ca1535803849e658e1aca',
    NULL
),
(
    'RBSE9-WH-005',
    'catalog.rajasthan_art_and_culture_tourism_and_important_places_district_wise_tourist_places',
    'जयपुर के जंतर-मंतर में लगभग कितने मुख्य स्थिर खगोलीय उपकरण हैं?',
    'लगभग 20 उपकरण।',
    'hi',
    'https://whc.unesco.org/en/list/1338',
    'RBSE कक्षा 9, राजस्थान को जानो भाग–1 (2026–27), अध्याय 8 ‘राजस्थान की विश्व विरासत’, मुद्रित पृ.78—विषय-संदर्भ; संख्या UNESCO World Heritage Centre, Property 1338 के विवरण से मिलान की गई।',
    'NEEDS_REVIEW', 0.85,
    'c5168adacc4357af13f732ef7674d3b87c48ddb32873e58fa62a3c994463f1ef',
    NULL
),
(
    'RBSE9-WH-006',
    'catalog.rajasthan_art_and_culture_tourism_and_important_places_district_wise_tourist_places',
    'यूनेस्को के अनुसार जयपुर नगर का ऐतिहासिक नियोजन किस प्रकार के नगर-विन्यास मॉडल पर आधारित है?',
    'ग्रिड-आयरन (Grid-iron) मॉडल पर।',
    'hi',
    'https://whc.unesco.org/en/list/1605',
    'RBSE कक्षा 9, राजस्थान को जानो भाग–1 (2026–27), अध्याय 8 ‘राजस्थान की विश्व विरासत’, मुद्रित पृ.78—विषय-संदर्भ; नगर-विन्यास UNESCO World Heritage Centre, Property 1605 से मिलान किया गया।',
    'NEEDS_REVIEW', 0.90,
    'bb528543495c5ec2143cf5f50825b513fe4dbe0d50763517fd18359188038162',
    NULL
)
ON CONFLICT (concept_id, language_code, content_hash) DO NOTHING;

COMMIT;
