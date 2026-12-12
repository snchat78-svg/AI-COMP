# 2026-12-12 — गुहिल–सिसोदिया वंश: मौजूदा concept का प्रश्न-विस्तार

**Repository:** `snchat78-svg/AI-COMP` • **Branch:** `main`  
**Phase:** 6.56 — `IN_PROGRESS`  
**Canonical concept:** `catalog.rajasthan_history_major_dynasties_guhila_and_sisodia`  
**Change:** 10 new Hindi Q&A drafts; existing concept only; no taxonomy, API, migration or database change.

## 1. Added questions

| ID | प्रश्न | सीधा उत्तर | स्रोत |
|---|---|---|---|
| HIS-GUH-003 | अतपुर अभिलेख में गुहिल के बाद किन शासकों का क्रम मिलता है? | भोज, महेन्द्र, नागादित्य और शिलादित्य। | S1 §2.3.2, printed pp.41–42 |
| HIS-GUH-004 | इग्नू की इतिहास इकाई के अनुसार 646 ई. में शिलादित्य ने मेवाड़ से किसका प्रभाव समाप्त किया? | कन्नौज के शासक हर्षवर्धन का। | S1 §2.3.2, printed p.42 |
| HIS-GUH-005 | कुछ विद्वानों द्वारा कलभोज की पहचान किस प्रसिद्ध गुहिल शासक के रूप में की गई है? | बप्पा रावल के रूप में। | S1 §2.3.2, printed p.42 |
| HIS-GUH-006 | बप्पा रावल ने किस शासक के अधीन चित्तौड़ में सरदार के रूप में कार्य किया था? | चित्तौड़ के मोरी राजा के अधीन। | S1 §2.3.2, printed p.42 |
| HIS-GUH-007 | इग्नू की इतिहास इकाई में गुहिलों की किन पाँच शाखाओं के नाम दिए गए हैं? | आहड़, मांगलिया, सिसोदिया, चंद्रावत और पीपरा। | S1 §2.3.2, printed p.41 |
| HIS-GUH-008 | 12वीं शताब्दी में राणासिंह के शासनकाल में गुहिल शासक परिवार किन दो शाखाओं में विभाजित हुआ? | रावल और राणा शाखाओं में। | S1 §2.4.1, printed p.46 |
| HIS-GUH-009 | इग्नू की इकाई के अनुसार राणा कही गई गुहिल शाखा किस गाँव से जुड़ी थी? | राजसमंद जिले के सिसोदा गाँव से। | S1 §2.4.1, printed p.46 |
| HIS-GUH-010 | 1303 ई. में चित्तौड़ पर अलाउद्दीन खिलजी के आक्रमण के बाद गुहिलों की मुख्य रावल शाखा का अंत किसकी मृत्यु से जोड़ा गया है? | महारावल रतन सिंह की मृत्यु से। | S1 §2.4.1, printed p.46 |
| HIS-GUH-011 | मेवाड़ के शासकों को ‘महाराणा’ कहे जाने की परंपरा किस शासक के शासनकाल से जोड़ी गई है? | हम्मीर के शासनकाल (1326–1364 ई.) से। | S1 §2.4.1, printed p.46 |
| HIS-GUH-012 | इग्नू की ‘Northern and Western India’ इकाई के अनुसार सिसोदिया शक्ति किस शासक के शासनकाल में चरम पर पहुँची? | राणा कुंभा के शासनकाल में (1433–1468 ई.)। | S2 §24.3.1, printed p.16 |

## 2. Sources and evidence limits

**S1 — Indira Gandhi National Open University (IGNOU), eGyanKosh.** BHIM-162, Unit 2, “Bharatiya States I: Rajputs”, author Dr. Vikas Kumar Verma, §§2.3.2 “The Guhilots (Guhilas)” and 2.4.1 “Sisodia Kingdom of Mewar”, printed pp.41–42 and 46.  
URL: https://egyankosh.ac.in/bitstream/123456789/116353/3/Unit-2.pdf

**S2 — IGNOU, eGyanKosh.** Unit 24, “Northern and Western India”, §24.3.1 “The Guhilas and the Sisodias”, printed p.16.  
URL: https://egyankosh.ac.in/bitstream/123456789/20193/1/Unit-24.pdf

The documents are institutional academic teaching resources and secondary syntheses, not direct transcriptions of the original inscriptions. The PDF page-image/screenshot endpoint was inaccessible in this run; searchable text and printed page/section locators were used. No visual page inspection is claimed.

**Wording guardrails:** Kalabhoja’s identification with Bappa Rawal is attributed to “some scholars” in S1 and is deliberately qualified in the question. The end of the Rawal branch in 1303 and the Maharana designation are textbook-attributed claims requiring independent historical/epigraphic review.

## 3. Duplicate, asset and status checks

- The prior History-parallel asset contained 156 records; new total is 166.
- The full offline bundle increases from 1,441 to **1,451 unique candidates**.
- Subject totals: History **574**, Geography 235, Polity & Administration 217, Art & Culture 273, Economy 152.
- The coverage CSV now contains **1,452 Rajasthan concept references** (one existing related-concept cross-reference).
- IDs HIS-GUH-003–012 were checked against all existing History-parallel IDs and question stems; no ID collision or normalized exact-stem collision was found. New batch internal duplicate count is zero.
- The Guhil–Sisodia concept count increases from 2 to **12** direct Git draft candidates.
- All ten records are Hindi, have HTTPS source URLs and page/section evidence, and remain `NEEDS_REVIEW`.
- No live DB query/import, schema migration, PYQ designation, VERIFIED promotion, quiz admission or production deployment occurred.

## 4. Unchanged gates and next action

Phase 6.56 remains `IN_PROGRESS`; Phase 6.57 remains `PLANNED`; Phase 6.58 and Phase 2.2 remain `BLOCKED`. Batch 26 `RAC-DRESS-001–040` still requires official RBSE page-image inspection and independent review; Batch 27 Saints & Sects remains preparation-only until that gate clears. The user textbook’s printed pp.145–149 are still unavailable, so no further ancient sites were invented.

**Next:** validate this exact main commit with backend and Flutter CI, verify the uploaded test APK if the workflow produces it, and update the continuity checkpoint with exact run evidence. Do not move to Phase 6.57 or insert Batch 27.
