# राजस्थान को जानो भाग 2 — कक्षा 10, अध्याय 5 प्रश्न-बैंक ऑडिट

**तिथि:** 16 दिसंबर 2026  
**अध्याय:** 5 — राजस्थान की प्रेरक परम्पराएँ (सु-रीतियाँ)  
**मुद्रित पृष्ठ:** 38–53 | **मूल PDF पृष्ठ:** 44–59  
**स्रोत:** `docs/sources/Rajasthanpart2_ class 10.pdf`  
**SHA-256:** `4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb`

## स्रोत और पृष्ठ जाँच

- Repository की मूल PDF: 119 पृष्ठ, 6,463,460 bytes; SHA-256 ऊपर दिया गया।
- Chapter 5 PDF पृष्ठ 44 पर शुरू होता है; Chapter 6 PDF पृष्ठ 60 पर। इसलिए अध्याय-सीमा PDF 44–59 / मुद्रित 38–53 है।
- Pinned extractor ने 119 पृष्ठों का पाठ निकाला; कमजोर text-layer पृष्ठों पर Hindi/English OCR fallback सक्षम है।
- Chapter 5 के सभी 16 मूल पृष्ठों के 135-dpi rendered scans बनाए और दृश्य जाँच की गई। पाठ, scans और chapter marker index extraction artifact में संग्रहीत हैं।
- Workflow: `.github/workflows/extract-rkj-part2-chapter5.yml`; अंतिम सफल visual-QA run `49730888957`; workflow commit `141c467d134fa14e0cfabd2214ad15a40eb86515`; artifact ID `16967827106` (Actions artifact की retention सीमित है)।

## शामिल विषय

सुरीति का अर्थ; शौर्य व लोक-रक्षा; कुंई/बेरी, टांका, जोहड़/नाड़ी, बावड़ी, खड़ीन और रहट; कुआँ पूजन, समंदर हिलोरना और जल-लोकगीत; जाम्भोजी, खेजड़ली, पेड़/वन्यजीव और ओरण; गोपालन, यायावर पशुपालन और गोचर; संयुक्त परिवार; अतिथि सत्कार; नारी सम्मान; वचन-पालन व आण; डोळी भूमि; वंशावली लेखन; पारिवारिक उद्यम; हुंडी; धर्म-भाई, शोक-सहायता और लावण/लाह।

## दर्ज कार्य

- **106 हिन्दी one-liner draft प्रश्न**, IDs `RKJ10P2-261` से `RKJ10P2-366` तक।
- प्रत्येक रिकॉर्ड में उत्तर, विषय/मुख्य टॉपिक/उप-विषय, importance score, मुद्रित/PDF page, section heading, source URL और SHA-256 evidence है।
- **10 नए canonical subtopic concepts** मौजूदा topic groups में जोड़े गए; जहाँ उपयुक्त था वहाँ पहले से मौजूद लोकदेवता, जल-संरक्षण, परिवार, पशुपालन, प्राकृतिक वनस्पति और हस्तशिल्प concepts पुनः उपयोग किए गए।
- पूर्ववर्ती 2,268 offline rows के विरुद्ध ID तथा exact normalized-stem जाँच में collision/duplicate नहीं मिला। एक मिलता-जुलता आतिथ्य-गीत प्रश्न अलग प्रश्न से बदला गया।
- Offline question bundle कुल **2,374** rows का हो गया; Chapter 5 JSON, loader, Flutter asset manifest और regression tests अपडेट किए गए।

## Review और सुरक्षा स्थिति

सभी 104 रिकॉर्ड `NEEDS_REVIEW` हैं। वे सत्यापित Previous Exam प्रश्न नहीं हैं और live database, verified-history pool या quiz eligibility में publish नहीं हुए। Text extraction तथा scan review स्रोत locator की पुष्टि करते हैं, ऐतिहासिक तथ्य की स्वतंत्र विशेषज्ञ पुष्टि नहीं। ऐतिहासिक दावों, संख्याओं, तिथियों और स्थानीय शब्दों की subject-expert review अभी आवश्यक है।

## अगला कार्य

1. Exact-head CI और Flutter tests का परिणाम जाँचना।
2. 104 candidates की स्वतंत्र तथ्य-समीक्षा करके आवश्यक सुधार करना।
3. स्वीकृत समीक्षा के बाद ही Phase 6.57 publication/seed gate पर जाना; dashboard/live database इस increment में न बदलना।
4. इसके बाद roadmap के अनुसार Chapter 6 का स्रोत-परीक्षण और प्रश्न निर्माण शुरू करना।


## अभ्यास-पृष्ठ के objective प्रश्नों का अतिरिक्त कवरेज

- मुद्रित पृष्ठ 52 / PDF पृष्ठ 58 के वस्तुनिष्ठ प्रश्न 4 और 6 को अलग one-liners के रूप में जोड़ा गया: खेजड़ली कथन की वक्ता अमृता देवी बिश्नोई; और ग्रामीण आत्मनिर्भरता में स्थानीय शिल्प व कारीगरों के हुनर की भूमिका। दोनों का उत्तर-कुंजी पृष्ठ 53 / PDF 59 से मिलान किया गया।
- कुल Chapter 5 candidates अब 106 हैं; ID सीमा `RKJ10P2-261–RKJ10P2-366`; कुल offline bundle 2,374। सभी अभी `NEEDS_REVIEW` हैं।
