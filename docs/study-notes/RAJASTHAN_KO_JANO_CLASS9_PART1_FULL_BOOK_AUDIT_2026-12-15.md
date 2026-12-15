# RBSE कक्षा 9 — राजस्थान को जानो भाग–1: पूर्ण पुस्तक One-Liner कवरेज ऑडिट

तारीख: 15 दिसम्बर 2026  
स्रोत: उपयोगकर्ता द्वारा अपलोड की गई 94-पृष्ठ PDF, राजस्थान को जानो भाग–1 (धरोहर एवं संस्कृति), सत्र 2026–27।  
पुस्तक PDF URL: https://rajeduboard.rajasthan.gov.in/books-2019/books-2026/cls9/rajasthanpart1.pdf

## पृष्ठ कवरेज

94 PDF पृष्ठों की क्रम-संरचना जाँची गई। अध्याय 1–8 के मुद्रित पृष्ठ 1–86, अभ्यास प्रश्न और उत्तर-कुंजी, तथा संदर्भ-सूची के मुद्रित पृष्ठ 87–88 शामिल हैं। अध्याय 1 के पहले से बने 13 प्रश्न यथावत रखे गए; नया batch अध्याय 2–8 के लिए है।

| अध्याय | मुद्रित पृष्ठ | नए One-Liner |
|---|---:|---:|
| 1. प्रारंभिक अध्याय | 1–8 | पहले से मौजूद 13 |
| 2. लोक संस्कृति | 9–23 | 61 |
| 3. कला, स्थापत्य और संगीत | 24–34 | 30 |
| 4. धर्म एवं दर्शन | 35–48 | 48 |
| 5. शिक्षा, साहित्य और भाषा | 49–57 | 36 |
| 6. सामाजिक जीवन | 58–70 | 41 |
| 7. वैज्ञानिक परंपराएँ | 71–77 | 41 |
| 8. विश्व विरासत | 78–86 | 43 |
| **अध्याय 2–8 कुल** | **9–86** | **300** |

## Question Bank परिणाम

- अध्याय 2–8 के **300** नए हिंदी One-Liner drafts तैयार किए गए। अध्याय 1 के 13 प्रश्न अलग asset में यथावत हैं। इस पुस्तक के लिए कुल **313** source-located candidates हैं।
- नए प्रश्नों के IDs RKJ9-014 से RKJ9-314 तक हैं; duplicate-screen में निकाले गए एक reserved ID slot के कारण क्रम में एक gap है।
- सभी नए records NEEDS_REVIEW हैं; ये verified PYQ या Previous Exam records नहीं हैं और अभी live DB में import नहीं हुए हैं।
- हर record में subject, topic, subtopic, concept ID, प्रश्न, उत्तर, HTTPS source URL, अध्याय, मुद्रित पृष्ठ, section heading और importance score मौजूद है।
- नए मुख्य topic groups: धर्म एवं दर्शन; शिक्षा एवं साहित्य; सामाजिक जीवन एवं परंपराएँ; वैज्ञानिक परंपराएँ। इन चारों में कुल 33 उपविषय जोड़े गए। स्थापत्य एवं विरासत में यूनेस्को विश्व धरोहर स्थल एवं संरक्षण नया subtopic है। केवलादेव को मौजूदा राजस्थान भूगोल → जलवायु एवं पर्यावरण → राष्ट्रीय उद्यान एवं अभयारण्य में map किया गया।
- शेष प्रश्न पहले से मौजूद लोकदेवता, लोकनृत्य, मेले-त्योहार, स्थापत्य, मंदिर, दुर्ग, चित्रकला, लोकसंगीत, वाद्ययंत्र और पर्यटन concepts में रखे गए।

## Duplicate audit

अध्याय 2–8 के 302 candidate stems को मौजूदा 1,708 bundled drafts से normalized stem और near-stem similarity द्वारा मिलाया गया। दो near-duplicates शामिल नहीं किए गए:
1. राजस्थान के छह पहाड़ी दुर्गों को यूनेस्को सूची में शामिल करने का वर्ष — पहले से मौजूद RBSE-HC-051।
2. पृथ्वीराज रासो के रचयिता — पहले से मौजूद RADHYAN9-036।

अंतिम batch में 300 नए records हैं और IDs globally unique हैं। यह automated similarity screen है, independent factual review नहीं।

## अगले review gates

- पुस्तक-आधारित दावे उसी पुस्तक से लिए गए हैं; अलग historical fact-check और official exam-syllabus mapping अभी नहीं हुई है।
- तिथियों, लेखक-ग्रंथ जोड़ों, स्थापत्य विवरणों और अन्य ऐतिहासिक तथ्यों की विषय-विशेषज्ञ समीक्षा आवश्यक है।
- सभी नए प्रश्न NEEDS_REVIEW रहेंगे। Live DB queried/imported नहीं हुई; कोई प्रश्न quiz या Previous Exam pool में promote नहीं हुआ।
- Dashboard, login, navigation या visual layout नहीं बदले गए। Offline Study Library का data loader अब Chapter 1 के 13 और Chapters 2–8 के 300 प्रश्न भी पढ़ता है; concept-wise display का Flutter regression test pass है।

## मुख्य फाइलें

- apps/mobile/assets/question_bank/rajasthan_ko_jano_class9_part1_drafts.json
- apps/mobile/assets/question_bank/rajasthan_ko_jano_class9_part1_chapters2_8_drafts.json
- apps/mobile/assets/question_bank/rajasthan_offline_catalogue.json
- apps/mobile/lib/data/local_question_bank_drafts.dart
- apps/mobile/test/local_question_bank_drafts_test.dart
- apps/mobile/pubspec.yaml


## Offline display integration and CI verification

- `OfflineStudyLibraryScreen.loadLibraryData()` now loads both `rajasthan_ko_jano_class9_part1_drafts.json` and `rajasthan_ko_jano_class9_part1_chapters2_8_drafts.json`. The offline study topic screen receives their 313 question rows through `itemsForConcept()`.
- A new widget test asserts all 313 textbook rows are available, `RKJ9-014` appears under the folk-deities concept, 11 rows appear under the Rishi/hermitage concept, and all four new main topics appear in the catalogue.
- On code HEAD `58761b0daa2ebbeacb3fb566ed1f4f96c1168212`, backend pytest and API container image workflow [49439149578](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439149578) succeeded. Flutter analyze and mobile tests in [49439149541](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439149541) succeeded. Release APK build was still in progress at the time of this audit update; verification/upload had not completed and no artifact was available. The Firebase distributable-signing gate was skipped.


## 2026-12-15 — Follow-up structural QA and page-image access attempt

- Re-read the 300 Chapter 2–8 JSON rows programmatically. Checks passed: 300 unique IDs; 300 unique normalized question stems; every concept ID exists in the current catalogue; every subject/topic/subtopic label matches that concept; all printed-page locators are valid for the chapter's printed page range; all rows are Hindi, HTTPS-sourced and `NEEDS_REVIEW`.
- The official PDF URL was opened through the supported viewer; it returned an inaccessible/internal error. Search for the exact official PDF did not return an accessible result. The original upload was not mounted in this run, so no page images were inspected. This does not constitute independent factual verification.
- All 300 Chapter 2–8 rows and the 13 Chapter 1 rows remain `NEEDS_REVIEW`. No promotion, live DB import, syllabus approval or Previous Exam classification.
- Exact-head checks: backend [49439599227](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439599227) — 742 passed, 14 warnings, API image built; Flutter [49439599598](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439599598) — analysis and 60 tests passed, release APK built/verified/uploaded. Artifact [16832319242](https://github.com/snchat78-svg/AI-COMP/actions/runs/49439599598/artifacts/16832319242), 25,728,936 bytes, SHA-256 `7a1e0070c123648e4c70911fb35e87516aef27dca78bd8101ea0c4b8b4a0eb6a`; Firebase signing gate skipped.
- Taxonomy discrepancy: current offline catalogue has 34 topic groups / 181 concepts; supplied canonical handoff says 28 / 137. No change made; reconcile explicitly before further taxonomy-dependent completion claims.
