# राजस्थान कला-संस्कृति — Batch 12 source और duplicate audit

**तिथि:** 07 दिसम्बर 2026  
**Phase:** 6.56 IN_PROGRESS (कोई phase transition नहीं)  
**Base main:** 0a43a85b82dba8d5308242e2b5f9279347ad6060  
**Branch:** content/phase-6-56-art-crafts-gap-batch-12-2026-12-07  
**दायरा:** राजस्थान कला एवं संस्कृति → चित्रकला एवं हस्तशिल्प → किशनगढ़ चित्रशैली तथा बंधेज एवं लहरिया  
**नई प्रविष्टियाँ:** 28 Hindi Q→A drafts; सभी NEEDS_REVIEW

## मौजूदा concept IDs

| Concept ID | उपविषय | नई IDs | संख्या |
|---|---|---|---:|
| catalog.rajasthan_art_and_culture_painting_and_handicrafts_kishangarh_school | किशनगढ़ चित्रशैली | RAC-KIS-001–008 | 8 |
| catalog.rajasthan_art_and_culture_painting_and_handicrafts_bandhani_and_leheriya | बंधेज एवं लहरिया | RAC-BAN-001–008; RAC-LAH-001–012 | 20 |

कोई नया taxonomy node, migration, live DB record या Previous Year Paper नहीं बनाया गया।

## आधिकारिक स्रोत और locator

1. [Rajasthan Government Handicrafts — Kishangarh Shaili-Miniature](https://handmadeinrajasthan.rajasthan.gov.in/content/industries/handmadeinrajasthandepartment/artandcraft/Painting/kishangarhshaili-miniature.html) — “Kishangarh Shaili Miniature” मुख्य अनुच्छेद: बणी-ठणी, प्रमुख चित्रकार, कृष्ण-विषय, रामायण, शिकार, व्यक्तिचित्र और राजा सावंत सिंह।
2. [Rajasthan Government Handicrafts — Bandhani](https://handmadeinrajasthan.rajasthan.gov.in/content/industries/handmadeinrajasthandepartment/artandcraft/textilework/bandhani.html) — पहला विवरण अनुच्छेद तथा “Overview”/ऐतिहासिक विवरण: बांधनी की बिंदुदार टाई-डाई तकनीक, वैकल्पिक नाम, तकनीक-प्रकार, उत्पाद-नाम और छठी सदी के चित्रों का उल्लेख।
3. [Rajasthan Government Handicrafts — Bandhej](https://handmadeinrajasthan.rajasthan.gov.in/content/industries/handmadeinrajasthandepartment/artandcraft/textilework/tyeanddyetobereplacedwithbandhejandlehriya.html) — “Main Centers for Bandhani” तथा Leheriya/Mothra के अनुच्छेद: राजस्थान के मुख्य केंद्र, बंधेज बनाम लहरिया की बनावट और मोथरा का कोणीय पैटर्न।
4. [Rajasthan Government Handicrafts — Lahariya](https://handmadeinrajasthan.rajasthan.gov.in/content/industries/handmadeinrajasthandepartment/artandcraft/textilework/lahariya.html) — पहला मुख्य अनुच्छेद तथा कपड़े/तकनीक के अनुच्छेद: नाम का अर्थ, सूती/रेशमी कपड़ा, तिरछा रोल, अंतराल पर बाँधना, पंखे जैसी तहें, प्राकृतिक रंग/धुलाई।
5. [Rajasthan Government Handicrafts — Tye And Dye](https://handmadeinrajasthan.rajasthan.gov.in/content/industries/handmadeinrajasthandepartment/artandcraft/textilework/tyeanddye.html) — Leheriya तथा Bandhni/Bandhej वाले अनुच्छेद: लाल-पीले पारंपरिक रंग, परिधान, पुष्पीय/ज्यामितीय रूपांकन और गहरे आधार रंग।

**स्रोत-पठन सीमा:** 07-12-2026 को आधिकारिक सरकारी domain के indexed page text को देखा गया; इस runtime में direct page-open उपलब्ध नहीं हुआ। इसलिए कोई item VERIFIED नहीं है। Reviewer को live page खोलकर तथ्य/locator पुनः जाँचना होगा। ऊपर locator page title और संबंधित अनुच्छेद पर आधारित है; कोई अनदेखा page number/HTML line number नहीं गढ़ा गया।

## Exact और semantic duplicate audit

- Batch के 28 IDs नए हैं; parallel-subject JSON में इन IDs का पूर्व अस्तित्व नहीं था।
- Global automated test पूरे 941-item offline set के normalized Hindi question stems पर exact collision शून्य होने की जाँच करता है।
- Semantic shortlist में RECO-HAND-001 (हस्तशिल्प उद्योग) केवल बंधेज/लहरिया को सामान्य tie-dye craft के रूप में सूचीबद्ध करता है; नए प्रश्न विशिष्ट तकनीक, केंद्र, डिज़ाइन, उत्पाद और निर्माण-विधि पूछते हैं, इसलिए वही learning point दोहराया नहीं गया।
- RECO-RR-017 में किशनगढ़ केवल एक सड़क कॉरिडोर के स्थान-नाम के रूप में है; यह किशनगढ़ चित्रशैली से संबंधित नहीं है।
- Bandhani पृष्ठ की Sanskrit “banda” और Bandhej पृष्ठ की Hindi “Bandhan” वाली अलग व्युत्पत्ति को unresolved conflict मानकर प्रश्नों से बाहर रखा गया। ऐतिहासिक 5,000-वर्ष वाली tie-dye claim को भी स्रोत-आधारित पुष्टिकरण के बिना नहीं जोड़ा गया।
- Mewar School को इस batch में शामिल नहीं किया गया; उसके लिए पर्याप्त विशिष्ट स्रोत/locator अभी अलग से जाँचना है।

## Offline counts after this proposal

- Parallel-subject JSON: 428 → **456**
- Total Rajasthan offline drafts: 913 → **941**
- Subject totals: History 485, Geography 109, Polity 130, Art & Culture **125**, Economy 92
- Concepts with candidate references: 84/137 → **86/137**
- Concepts with no candidate references: 53 → **51**
- CSV references: 914 → **942** (एक existing related-concept cross-reference सहित)

ये Git/offline draft counts हैं, live database counts नहीं। सभी 941 drafts NEEDS_REVIEW; कोई PYQ, syllabus-approved या verified status नहीं।

## Remaining gates

Live page confirmation, exam-specific official syllabus mapping, independent content review, protected review workflow, controlled production migration, live DB counts और authentic-data mobile E2E अभी खुले हैं। Phase 6.56 IN_PROGRESS; Phase 6.57 PLANNED; Phase 6.58 और Phase 2.2 BLOCKED।


**Pull request:** [#156](https://github.com/snchat78-svg/AI-COMP/pull/156) — current head initially opened at `8f8629c090b8c37cbf3df08e97203d674f6191e6`; exact-head checks pending.

## Codex source-locator review correction — 2026-12-07

- Automated PR review identified three Q&A rows whose source URLs did not match their stated evidence locators. Corrected the row-level provenance rather than weakening or dismissing the finding.
- RAC-BAN-005 now links to the official **Bandhej** page and its “Main Centers for Bandhani” paragraph (Jodhpur, Jaipur and Udaipur).
- RAC-LAH-009 now links to the official **Tye And Dye** page and its Leheriya paragraph, which explicitly states the original red/yellow colour pairing. Its question now names the Rajasthan Government Handicrafts portal rather than Rajasthan Tourism.
- RAC-LAH-012 now links to the official **Bandhej** page and its “Mothra” paragraph (opposing diagonal lines at 45 degrees forming small diamonds).
- The official-domain indexed page text was rechecked on 2026-12-07. Direct page-open remained unavailable in this runtime; these entries therefore remain NEEDS_REVIEW pending independent live-page confirmation. No fact was promoted to VERIFIED and no status/PYQ state changed.
- Added an automated regression asserting the exact URL suffix and named evidence locator for all three rows.
