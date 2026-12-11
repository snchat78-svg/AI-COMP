# Rajasthan supplementary low-depth question increment — 2026-12-11

**Repository:** `snchat78-svg/AI-COMP` • **Branch:** `main`  
**Asset:** `apps/mobile/assets/question_bank/rajasthan_parallel_subjects_drafts.json`  
**Asset commit:** [edc2f55](https://github.com/snchat78-svg/AI-COMP/commit/edc2f5537abaf7c677e0a897cad71a9631c21e5f)  
**Scope:** 35 new Hindi Q→A candidates distributed across nine already-existing canonical concepts. No taxonomy, concept ID, API, migration, or verified-question pool changes.

## 1. Offline bundle snapshot after this increment

| Asset | Rows |
|---|---:|
| Rajasthan History Chapter 2 | 399 |
| Rajasthan History parallel/dynasty | 156 |
| Rajasthan parallel subjects | 795 |
| **Total** | **1,350** |

Five Rajasthan subject totals on the current offline bundle:

| Subject | Draft candidates |
|---|---:|
| राजस्थान इतिहास | 555 |
| राजस्थान भूगोल | 175 |
| राजस्थान राजव्यवस्था एवं प्रशासन | 201 |
| राजस्थान कला एवं संस्कृति | 273 |
| राजस्थान अर्थव्यवस्था | 146 |
| **Total** | **1,350** |

All 35 new candidates are Hindi, have HTTPS source URLs and evidence locators, and remain `NEEDS_REVIEW`. They are local Git/offline study-note candidates, not confirmed PYQs, not VERIFIED questions and not live database rows. No live DB read/write or migration was performed.

## 2. Existing concept increments

| Existing concept | New IDs | Added | Current concept draft count |
|---|---|---:|---:|
| स्थिति एवं विस्तार | RLOC-001–004 | 4 | 5 |
| अरावली पर्वतमाला | RARG-001–004 | 4 | 5 |
| पूर्वी मैदानी प्रदेश | REPL-001–003 | 3 | 4 |
| औद्योगिक क्षेत्र | RECO-IND-001–006 | 6 | 7 |
| सौर ऊर्जा | RECO-SOLAR-001–004 | 4 | 5 |
| पवन ऊर्जा | RECO-WIND-001–003 | 3 | 4 |
| विद्युत परियोजनाएँ | RECO-POWER-001–003 | 3 | 5 |
| विरासत पर्यटन | RECO-HER-001–005 | 5 | 6 |
| पुष्कर मेला | RAC-PUSH-004–006 | 3 | 6 |

No item was inserted under the separate Batch 27 “संत एवं संप्रदाय” preflight concept; that content gate remains closed until Batch 26 is visually and independently reviewed.

## 3. New Q→A inventory

| Draft ID | प्रश्न | सीधा उत्तर | आधिकारिक स्रोत URL |
|---|---|---|---|
| `RLOC-001` | राजस्थान भारत के किस भौगोलिक भाग में स्थित है? | भारत के उत्तर-पश्चिमी कोने में। | https://foundation.rajasthan.gov.in/Geography.aspx |
| `RLOC-002` | राजस्थान भारत के कुल भू-क्षेत्रफल का लगभग कितना प्रतिशत भाग घेरता है? | लगभग 10.4 प्रतिशत। | https://foundation.rajasthan.gov.in/Geography.aspx |
| `RLOC-003` | राजस्थान की सीमा किन पाँच भारतीय राज्यों से लगती है? | पंजाब, हरियाणा, उत्तर प्रदेश, मध्य प्रदेश और गुजरात से। | https://foundation.rajasthan.gov.in/Geography.aspx |
| `RLOC-004` | कर्क रेखा राजस्थान के किस जिले से होकर गुजरती है? | बांसवाड़ा जिले से। | https://foundation.rajasthan.gov.in/Geography.aspx |
| `RARG-001` | अरावली पर्वतमाला का सर्वोच्च शिखर कौन-सा है? | गुरु शिखर। | https://environment.rajasthan.gov.in/content/environment/en/rajasthan-state-biodiversity-board/about-rajasthan/physiography-of-rajasthan.html |
| `RARG-002` | गुरु शिखर की ऊँचाई कितनी बताई गई है? | 1,722 मीटर। | https://environment.rajasthan.gov.in/content/environment/en/rajasthan-state-biodiversity-board/about-rajasthan/physiography-of-rajasthan.html |
| `RARG-003` | अरावली पर्वतमाला का विस्तार दक्षिण-पश्चिम में गुरु शिखर से उत्तर-पूर्व में किस स्थान तक बताया गया है? | खेतड़ी तक। | https://environment.rajasthan.gov.in/content/environment/en/rajasthan-state-biodiversity-board/about-rajasthan/physiography-of-rajasthan.html |
| `RARG-004` | राजस्थान राज्य जैव-विविधता बोर्ड के अनुसार अरावली के उत्तर-पश्चिम और दक्षिण-पूर्व में राज्य का कितना-कितना भाग स्थित है? | लगभग 60 प्रतिशत उत्तर-पश्चिम में और 40 प्रतिशत दक्षिण-पूर्व में। | https://environment.rajasthan.gov.in/content/environment/en/rajasthan-state-biodiversity-board/about-rajasthan/physiography-of-rajasthan.html |
| `REPL-001` | अरावली पर्वतमाला के किन दिशाओं में स्थित क्षेत्र को राजस्थान का पूर्वी मैदानी प्रदेश कहा गया है? | अरावली के उत्तर-पूर्व, पूर्व और दक्षिण-पूर्व में स्थित क्षेत्र को। | https://foundation.rajasthan.gov.in/Topographicaldivisions.aspx |
| `REPL-002` | राजस्थान फाउंडेशन के अनुसार पूर्वी मैदानी प्रदेश राज्य के लगभग कितने प्रतिशत क्षेत्र में फैला है? | लगभग 23.3 प्रतिशत। | https://foundation.rajasthan.gov.in/Topographicaldivisions.aspx |
| `REPL-003` | राजस्थान फाउंडेशन के टोपोग्राफिकल विवरण में पूर्वी मैदानी प्रदेश के अंतर्गत किन जिलों का उल्लेख है? | टोंक, अजमेर, भीलवाड़ा, चित्तौड़गढ़ और भरतपुर। | https://foundation.rajasthan.gov.in/Topographicaldivisions.aspx |
| `RECO-IND-001` | RIICO की पूर्ववर्ती संस्था राजस्थान स्टेट इंडस्ट्रियल एंड मिनरल डेवलपमेंट कॉरपोरेशन (RSIMDC) किस तारीख को स्थापित हुई थी? | 28 मार्च 1969 को। | https://riico.rajasthan.gov.in/AboutUsDept.aspx?menu_id=66 |
| `RECO-IND-002` | RSIMDC का RIICO और RSMDC में विभाजन कब हुआ? | 1 जनवरी 1980 को। | https://riico.rajasthan.gov.in/AboutUsDept.aspx?menu_id=66 |
| `RECO-IND-003` | RIICO ने औद्योगिक क्षेत्रों के विकास और प्रबंधन के लिए राजस्थान में कितने क्षेत्रीय कार्यालय स्थापित किए हैं? | 33 क्षेत्रीय कार्यालय। | https://riico.rajasthan.gov.in/AboutUsDept.aspx?menu_id=66 |
| `RECO-IND-004` | RIICO की वेबसाइट पर उपलब्ध प्रोफाइल के अनुसार निगम ने अब तक कितने औद्योगिक क्षेत्र विकसित किए हैं? | 472 औद्योगिक क्षेत्र। | https://riico.rajasthan.gov.in/AboutUsDept.aspx?menu_id=66 |
| `RECO-IND-005` | RIICO द्वारा विकसित औद्योगिक क्षेत्रों में कौन-सी प्रमुख भौतिक सुविधाएँ उपलब्ध कराई जाती हैं? | सड़कें, बिजली आपूर्ति, स्ट्रीट लाइट, जलापूर्ति और जल-निकासी व्यवस्था। | https://riico.rajasthan.gov.in/AboutUsDept.aspx?menu_id=66 |
| `RECO-IND-006` | RIICO के प्रोफाइल पृष्ठ के अनुसार उसके औद्योगिक क्षेत्रों में कितनी से अधिक औद्योगिक इकाइयाँ उत्पादन में हैं? | 45,694 से अधिक औद्योगिक इकाइयाँ। | https://riico.rajasthan.gov.in/AboutUsDept.aspx?menu_id=66 |
| `RECO-SOLAR-001` | RRECL के पोर्टल पर भड़ला सोलर पार्क के प्रथम चरण की कितनी क्षमता चालू बताई गई है? | 65 मेगावाट। | https://energy.rajasthan.gov.in/rrecl/sm/jankalyan-category-and-entry-type/149419/197/4/18 |
| `RECO-SOLAR-002` | RRECL के अनुसार भड़ला सोलर पार्क के द्वितीय चरण की चालू क्षमता कितनी है? | 680 मेगावाट। | https://energy.rajasthan.gov.in/rrecl/sm/jankalyan-category-and-entry-type/149419/197/4/18 |
| `RECO-SOLAR-003` | भड़ला सोलर पार्क के तृतीय चरण की चालू क्षमता कितनी बताई गई है? | 1,000 मेगावाट। | https://energy.rajasthan.gov.in/rrecl/sm/jankalyan-category-and-entry-type/149419/197/4/18 |
| `RECO-SOLAR-004` | भड़ला सोलर पार्क के चतुर्थ चरण की चालू क्षमता कितनी बताई गई है? | 500 मेगावाट। | https://energy.rajasthan.gov.in/rrecl/sm/jankalyan-category-and-entry-type/149419/197/4/18 |
| `RECO-WIND-001` | राजस्थान में सौर, पवन और अन्य नवीकरणीय ऊर्जा परियोजनाओं को बढ़ावा देने वाली राज्य की नोडल एजेंसी कौन-सी है? | राजस्थान अक्षय ऊर्जा निगम लिमिटेड (RRECL)। | https://energy.rajasthan.gov.in/rrecl/pages/sm/department-page/375532/3319 |
| `RECO-WIND-002` | RRECL के अनुसार हाइब्रिड ऊर्जा परियोजना का सामान्य अर्थ क्या है? | ऐसी परियोजना जिसमें सौर और पवन या एक से अधिक नवीकरणीय तकनीकें साझा ग्रिड में बिजली दें। | https://energy.rajasthan.gov.in/rrecl/pages/sm/department-page/375532/3319 |
| `RECO-WIND-003` | RRECL पोर्टल पर पवन ऊर्जा परियोजना विकसित करने के इच्छुक डेवलपर को प्रारंभ में क्या करना होता है? | पोर्टल पर आवेदन पंजीकृत कर आवश्यक दस्तावेज और शुल्क जमा करने होते हैं। | https://energy.rajasthan.gov.in/rrecl/pages/sm/department-page/375532/3319 |
| `RECO-POWER-001` | 12 अगस्त 2026 तक राजस्थान की स्थापित अक्षय ऊर्जा क्षमता कितनी से अधिक पहुँचने की सूचना दी गई? | 50,000 मेगावाट से अधिक। | https://energy.rajasthan.gov.in/Avvnl/home/press-release/249358 |
| `RECO-POWER-002` | राजस्थान की एकीकृत स्वच्छ ऊर्जा नीति-2024 में वर्ष 2030 तक कितनी अक्षय ऊर्जा क्षमता विकसित करने का लक्ष्य बताया गया? | 125 गीगावाट। | https://energy.rajasthan.gov.in/Avvnl/home/press-release/249358 |
| `RECO-POWER-003` | सरकारी प्रेस विज्ञप्ति के अनुसार लगभग ढाई वर्षों में राजस्थान ने कितनी अक्षय ऊर्जा क्षमता जोड़ी थी? | 26,552 मेगावाट; इसमें 25,000 मेगावाट से अधिक योगदान सौर ऊर्जा का बताया गया। | https://energy.rajasthan.gov.in/Avvnl/home/press-release/249358 |
| `RECO-HER-001` | जैसलमेर दुर्ग को किस अन्य नाम से जाना जाता है? | सोनार किला (Golden Fort)। | https://www.tourism.rajasthan.gov.in/jaisalmer.html |
| `RECO-HER-002` | राजस्थान पर्यटन के विवरण के अनुसार जैसलमेर का मूल दुर्ग किस शासक ने किस वर्ष बनवाया था? | रावल जैसल ने 1156 ई. में। | https://www.tourism.rajasthan.gov.in/jaisalmer.html |
| `RECO-HER-003` | जैसलमेर दुर्ग की कौन-सी विशेषता इसे केवल दर्शनीय स्थल से अलग बनाती है? | इसके भीतर दुकानें, होटल और प्राचीन हवेलियाँ हैं तथा पीढ़ियों से लोग वहाँ रहते आए हैं। | https://www.tourism.rajasthan.gov.in/jaisalmer.html |
| `RECO-HER-004` | जैसलमेर दुर्ग के भीतर स्थित जैन मंदिर किन शताब्दियों के बताए गए हैं? | 12वीं से 15वीं शताब्दी के। | https://www.tourism.rajasthan.gov.in/jaisalmer.html |
| `RECO-HER-005` | जैसलमेर दुर्ग के जैन मंदिर किन दो तीर्थंकरों को समर्पित बताए गए हैं? | ऋषभदेवजी और शंभवदेवजी। | https://www.tourism.rajasthan.gov.in/jaisalmer.html |
| `RAC-PUSH-004` | राजस्थान पर्यटन विभाग के अनुसार पुष्कर मेला प्रतिवर्ष कितने दिनों का ऊँट एवं पशु मेला होता है? | पाँच दिनों का। | https://www.tourism.rajasthan.gov.in/pushkar-fair.html |
| `RAC-PUSH-005` | पुष्कर मेले में पर्यटकों के आकर्षण के लिए किन तीन प्रतियोगिताओं का उल्लेख किया गया है? | मटका फोड़, सबसे लंबी मूँछ और दुल्हन प्रतियोगिता। | https://www.tourism.rajasthan.gov.in/pushkar-fair.html |
| `RAC-PUSH-006` | राजस्थान पर्यटन के अनुसार पुष्कर मेले में हाल के वर्षों में किस खेल का प्रदर्शनी मैच भी शामिल किया गया? | फुटबॉल; स्थानीय पुष्कर क्लब और विदेशी पर्यटकों की टीम के बीच। | https://www.tourism.rajasthan.gov.in/pushkar-fair.html |

## 4. Source register and locators

- **S1 — Rajasthan Foundation — Geography.** https://foundation.rajasthan.gov.in/Geography.aspx
- **S2 — Rajasthan State Biodiversity Board — Physiography of Rajasthan.** https://environment.rajasthan.gov.in/content/environment/en/rajasthan-state-biodiversity-board/about-rajasthan/physiography-of-rajasthan.html
- **S3 — Rajasthan Foundation — Topographical divisions.** https://foundation.rajasthan.gov.in/Topographicaldivisions.aspx
- **S4 — RIICO — About / Profile.** https://riico.rajasthan.gov.in/AboutUsDept.aspx?menu_id=66
- **S5 — RRECL — Bhadla Solar Park.** https://energy.rajasthan.gov.in/rrecl/sm/jankalyan-category-and-entry-type/149419/197/4/18
- **S6 — RRECL — Developer Connect Portal FAQ.** https://energy.rajasthan.gov.in/rrecl/pages/sm/department-page/375532/3319
- **S7 — Government of Rajasthan Energy Department / AVVNL — press release 13-08-2026.** https://energy.rajasthan.gov.in/Avvnl/home/press-release/249358
- **S8 — Rajasthan Tourism — Jaisalmer.** https://www.tourism.rajasthan.gov.in/jaisalmer.html
- **S9 — Rajasthan Tourism — Pushkar Fair.** https://www.tourism.rajasthan.gov.in/pushkar-fair.html

The source locators recorded in the candidate JSON point to the named section, project/phase description, profile paragraph, or press-release date. Time-bound figures are worded as date-specific snapshots rather than timeless values. RIICO webpage counts are attributed to the page snapshot last updated 04-12-2026. Renewable capacity additions in S7 refer to the department's 13-08-2026 press release and are tied to its stated 12-08-2026 position.

## 5. Duplicate and integrity checks

- Compared all 35 IDs against the previous 1,315 candidate rows across the three offline assets: **0 duplicate ID collisions**.
- Normalised question stems and compared against the previous 1,315 rows and within this increment: **0 exact-normalised stem collisions**.
- New IDs within this increment: **35 unique**.
- New rows: 35/35 Hindi, 35/35 HTTPS source URL, 35/35 non-empty evidence, 35/35 `NEEDS_REVIEW`.
- No changes to any old question text/status, live DB, PYQ matching, quiz eligibility or exam syllabus mapping.

## 6. Updated concept coverage

The 137-concept Rajasthan catalogue remains unchanged. Offline direct-content distribution after the increment:

| Direct candidate rows per concept | Concepts |
|---|---:|
| 0 | 2 |
| 1–4 | 21 |
| 5–9 | 84 |
| 10–19 | 22 |
| 20+ | 8 |
| **Total** | **137** |

Direct candidate rows exist for 135/137 concepts; any direct-or-related reference exists in 136/137. Chambal remains without a direct concept-specific row (one related reference only); Saints & Sects remains the only concept with no direct or related candidate. The coverage CSV contains **1,351 Rajasthan references**, because one existing asset row is also cross-referenced to a related concept; this is not a second unique question.

## 7. Review limits and next work

- These are AI-authored source paraphrases; no independent reviewer has approved them. All stay `NEEDS_REVIEW`.
- No official exam-specific syllabus mapping was created; `exam_syllabus_status` remains `NOT_YET_MAPPED_TO_EXAM_SPECIFIC_OFFICIAL_SYLLABUS`.
- Dynamic/dated facts (RIICO webpage totals; installed renewable capacity and policy targets; Bhadla phase capacities; history/heritage dates) require an independent reviewer to re-open the linked official pages and confirm the page version/context before publication.
- Do not use these drafts in the VERIFIED One-Liner endpoint, quiz pool or Previous Exam/PYQ pool.
- Batch 26's 40 traditional-dress candidates still await accessible official page images and independent sign-off. Do not insert Batch 27 before that gate closes.
- Phase 6.56 remains `IN_PROGRESS`; Phase 6.57 remains `PLANNED`; Phase 2.2 and 6.58 remain `BLOCKED`.
