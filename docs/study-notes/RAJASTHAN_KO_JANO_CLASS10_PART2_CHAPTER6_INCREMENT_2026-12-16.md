# राजस्थान को जानो भाग 2 — कक्षा 10, अध्याय 6 प्रश्न-बैंक ऑडिट

**तिथि:** 16 दिसंबर 2026  
**अध्याय:** 6 — 1857 का स्वतंत्रता संग्राम एवं राजस्थान  
**मुद्रित पृष्ठ:** 54–62 | **मूल PDF पृष्ठ:** 60–68  
**स्रोत:** `docs/sources/Rajasthanpart2_ class 10.pdf`  
**SHA-256:** `4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb`

## स्रोत और दायरा

- मूल PDF रिपॉज़िटरी में है; इसकी पहचान 119 पृष्ठ, 6,463,460 bytes और ऊपर दिए SHA-256 से है।
- अध्याय 6 की सीमा PDF पृष्ठ 60–68 / मुद्रित पृष्ठ 54–62 है। अध्याय शीर्षक तथा पृष्ठ-सीमा all-pages extraction के chapter-marker index से जाँची गई।
- उपलब्ध exact-source extraction artifact के text layer से अध्याय के सभी नौ पृष्ठ पढ़े गए। `extract-rkj-part2-chapter6-source` run #49741102149 succeeded and produced artifact #16971752886 (SHA-256 `d4be39cb8a066d4bd919e3fa69656f6b65c69be05acf4e11d86e69aba45e66a8`). All nine rendered pages (PDF 60–68, 160 dpi) were visually checked for page completeness, legibility, chapter flow and exercise/answer-key placement. The independent history-specialist review remains pending.
- पाठ्य-विवरण, अध्ययन-बिन्दु, अभ्यासार्थ प्रश्न और उसी पृष्ठ की वस्तुनिष्ठ उत्तरमाला को प्रश्न-कवरेज में शामिल किया गया।

## प्रश्न-बैंक में जोड़ा गया कार्य

- **124 हिन्दी one-liner Q→A draft candidates**, IDs `RKJ10P2-367` से `RKJ10P2-490` तक।
- सभी records में concept ID, subject/topic/subtopic, उत्तर, importance score, मूल PDF page, मुद्रित page, section locator, source URL और source-file SHA-256 दर्ज हैं।
- प्रश्नों को मौजूदा **राजस्थान इतिहास → स्वतंत्रता आंदोलन एवं राजस्थान का एकीकरण** topic के भीतर दस उप-विषयों में रखा गया। नया duplicate main topic नहीं बनाया गया।
- प्रमुख कवरेज: राजनीतिक/आर्थिक/धार्मिक कारण; कारतूस विवाद व मंगल पांडे; अखिल भारतीय प्रसार; छह राजस्थान छावनियाँ व ब्रिटिश अधिकारी; नसीराबाद-नीमच; अन्य रियासतों की जनभागीदारी; एरिनपुरा-आऊवा-बिथोड़ा-चेलावास; कोटा जनविद्रोह; तांत्या टोपे अभियान; स्वरूप, प्रमुख नेता और परिणाम।
- प्रश्नों को प्रत्यक्ष तथ्य, तिथि-स्थान, व्यक्ति-पद, घटना-क्रम और अभ्यास-प्रश्न के अलग-अलग exam-style angles में बदला गया; इन्हें वास्तविक PYQ के रूप में चिह्नित नहीं किया गया।
- पूर्ववर्ती 2,374 local offline rows के विरुद्ध normalized exact-stem check में **कोई exact match नहीं** मिला; नई batch के सभी IDs और normalized stems भी unique हैं।
- Offline bundle कुल **2,498** draft rows हुआ; Chapter 6 asset loader, pubspec registration, offline catalogue और regression tests में जोड़ा गया।

## विषय-श्रेणी वितरण

- **1857 की पृष्ठभूमि, कारण एवं कारतूस विवाद:** 16 प्रश्न।
- **क्रांति की योजना एवं अखिल भारतीय प्रसार:** 10 प्रश्न।
- **राजस्थान की सैनिक छावनियाँ एवं अधिकारी:** 9 प्रश्न।
- **नसीराबाद एवं नीमच का विद्रोह:** 13 प्रश्न।
- **अन्य रियासतों में विद्रोह एवं जनभागीदारी:** 10 प्रश्न।
- **एरिनपुरा, आऊवा एवं चेलावास:** 20 प्रश्न।
- **कोटा का जनविद्रोह:** 16 प्रश्न।
- **तांत्या टोपे का राजस्थान अभियान:** 10 प्रश्न।
- **क्रांति का स्वरूप एवं प्रमुख क्रांतिकारी:** 5 प्रश्न।
- **1857 के परिणाम एवं महत्व:** 15 प्रश्न।

## CI स्थिति

- CI verification on the Chapter 6 integration: backend pytest run #49743263963 **SUCCESS — 753 passed, 14 warnings**; Flutter run #49743258879 has **Dart analysis SUCCESS and mobile client tests SUCCESS**. The release-mode APK build step is still **IN_PROGRESS** (Firebase distributable-signing gate skipped because real signing configuration is not available in this workflow); do not claim a signed/production APK or full workflow success until the build/artifact steps finish.


## Review और publication gates

- सभी 124 नए प्रश्न `NEEDS_REVIEW` हैं। कोई प्रश्न `VERIFIED`, PYQ, Previous Exam या quiz-eligible नहीं है।
- दृश्य page-image QA पूरी है; स्वतंत्र इतिहास-विषयक समीक्षा अभी लंबित है। Source locators को extracted text और rendered pages से मिलाया गया है, लेकिन इससे हर ऐतिहासिक दावे की स्वतंत्र पुष्टि नहीं मानी जा सकती।
- कोटा विद्रोह के प्रशासनिक नियंत्रण की अवधि के लिए पाठ में पाँच और छह माह दोनों उल्लेख मिलते हैं; इस विवादित अवधि को प्रश्न के रूप में शामिल नहीं किया गया।
- Live DB `NOT_QUERIED / NOT_APPLIED`; कोई migration, live write या dashboard/UI परिवर्तन नहीं किया गया।

## अगला कार्य

1. स्वतंत्र इतिहास-विषयक समीक्षा और तथ्य-जाँच पूरी करें।
2. Exact-HEAD backend/Python और Flutter tests के परिणाम दर्ज करें।
3. पाठ्यपुस्तक-आधारित candidates को आधिकारिक भर्ती-परीक्षा syllabus और वास्तविक PYQ से अलग-अलग map करें।
4. Review gate बंद होने तक Phase 6.57 promotion, live DB, Previous Exam और quiz pool में कोई बदलाव न करें।
