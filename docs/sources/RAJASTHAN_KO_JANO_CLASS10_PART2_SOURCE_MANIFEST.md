# Source manifest — RBSE Class 10, Rajasthan Ko Jano Part 2

- **पुस्तक:** राजस्थान को जानो भाग 2 — राजस्थान का गौरवशाली अतीत, शौर्य से शिखर तक
- **बोर्ड / सत्र:** BSER / RBSE, 2026–27
- **उपयोगकर्ता द्वारा अपलोड किया गया नाम:** `Rajasthanpart2_ class 10.pdf`
- **आकार:** 6,463,460 bytes
- **पृष्ठ:** 119
- **SHA-256:** `4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb`
- **GitHub binary status:** **मूल PDF repository में stored है:** `docs/sources/Rajasthanpart2_ class 10.pdf` (main branch)। Git blob SHA: `1c195da61367a7ee76a378908a33b2a492071516`; file size और SHA-256 ऊपर दिए गए मानों से मेल खाते हैं।
- **RBSE official book index:** https://rajeduboard.rajasthan.gov.in/books/left.htm
- **वैकल्पिक public viewer:** https://docs.aglasem.com/view/1aba3560-e50d-11f1-bd54-0aa932765c8b — third-party link; इस copy और user-uploaded file के byte-for-byte identical होने की पुष्टि नहीं की गई है।

## Parallel gap-fill source — separate, not byte-authenticated

- **Public mirror URL:** https://apnigovt.com/wp-content/uploads/2026/12/Rajasthan-Ko-Jano-II-Class-10.pdf
- **Scope used:** Chapter 2, printed pp.9–12 (mirror PDF pp.15–18), covering Ganeshwar, Kalibanga, Ahar–Banas and Bairat.
- **Important identity limit:** the mirror is a third-party copy. Its bytes were not compared with the uploaded source digest above. Do not treat these 13 questions as extracted from the original upload or attach the original SHA-256 to their records.
- **Parallel asset:** `apps/mobile/assets/question_bank/rajasthan_ko_jano_class10_part2_chapter2_parallel_drafts.json`, IDs `RKJ10P2-047–059`. Each record carries the mirror URL and printed-page locator.
- The PDF text layer was readable, but the page screenshot endpoint returned an error. These are text-grounded candidates only, not visually reviewed or independently approved. All remain `NEEDS_REVIEW`.

## Chapter 3 extraction — exact uploaded binary

- **Chapter:** अध्याय 3 — “मुस्लिम आक्रमणों का प्रतिरोध व मेवाड़ का उत्कर्ष”.
- **Scope:** printed pp.16–28 / PDF pp.22–34. Searchable Unicode Hindi text was extracted from all 119 pages after detecting the legacy Kruti Dev text encoding; weak text-layer pages have OCR fallback in the reproducible helper.
- **Extraction code:** `scripts/extract_rkj_part2_chapter3.py`; workflow: `.github/workflows/extract-rkj-part2-chapter3.yml`.
- **Question asset:** `apps/mobile/assets/question_bank/rajasthan_ko_jano_class10_part2_chapter3_drafts.json`, IDs `RKJ10P2-060–114` (55 Hindi one-liner candidates).
- **Source integrity:** each item carries the exact uploaded PDF SHA-256, PDF page and printed page. All entries are `NEEDS_REVIEW`; text extraction is not a visual page review or independent historical fact approval.
- **Taxonomy:** 7 concepts were added under 3 existing topic groups; no new main topic group was created.

## पुनः उपयोग का नियम

इसी uploaded PDF की पहचान के लिए SHA-256 का मिलान करें। किसी public mirror या replacement edition को तभी वही source मानें जब उसके downloaded bytes का hash इस hash से match हो। अलग edition, page numbering या answer key को चुपचाप substitute न करें।

## Processing checkpoints

- Chapter 1: printed pp.1–8 / PDF pp.7–14; 33 drafts `RKJ10P2-001–033`.
- Chapter 2: printed pp.9–15 / PDF pp.15–21; 13 original-file drafts `RKJ10P2-034–046`, plus 13 mirror-only gap-fill candidates `RKJ10P2-047–059` (not byte-authenticated).
- Chapter 3: printed pp.16–28 / PDF pp.22–34; 55 drafts `RKJ10P2-060–114` (source-located on relevant text pages and exercises).
- प्रति प्रश्न asset में uploaded-file SHA-256, PDF page, printed page और section heading दर्ज हैं।
- सभी generated Q&A items `NEEDS_REVIEW` हैं; independent factual review आवश्यक है।


## Chapter 5 processing checkpoint — 2026-12-16

- Original PDF identity unchanged: 6,463,460 bytes; SHA-256 `4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb`; printed pp.38–53 / PDF pp.44–59.
- Extraction workflow `.github/workflows/extract-rkj-part2-chapter5.yml` succeeded; final visual-QA run `49730888957` rendered source pages 44–59 for review.
- 104 Hindi one-liner drafts `RKJ10P2-261–RKJ10P2-364`, all `NEEDS_REVIEW`, each with PDF/printed page and section locator.
- 10 new subtopic concepts integrated into existing subject/topic groups. Existing concepts reused where appropriate.
- Duplicate check against previous 2,268 offline rows found no exact stem or ID collision after one similar prompt was reworded.
- Offline total becomes 2,372. Live DB and verified Previous Exam pool unchanged. Independent fact review and exact-head CI remain gates.


## Chapter 5 exercise coverage refinement — 2026-12-16

- Added exercise objective items 4 and 6 as `RKJ10P2-365–366`, source-located to printed p.52 / PDF p.58 and checked against the answer key at printed p.53 / PDF p.59.
- Chapter 5 draft count 106; global offline bundle 2,374; both new items remain `NEEDS_REVIEW`.


## Chapter 7 processing checkpoint — 2026-12-16

- Original PDF identity unchanged: 6,463,460 bytes; SHA-256 `4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb`; printed pp.63–85 / PDF pp.69–91.
- Exact-source extraction/render workflow [run 49802917594](https://github.com/snchat78-svg/AI-COMP/actions/runs/49802917594) succeeded; artifact [17004265257](https://github.com/snchat78-svg/AI-COMP/actions/runs/49802917594/artifacts/17004265257) contains all 23 page images and extracted text.
- Added 186 Hindi one-liner drafts `RKJ10P2-491–676`, mapped to 15 concepts (six reused and nine newly added subtopics); all remain `NEEDS_REVIEW`.
- Normalized exact-stem and ID-collision check against previous 2,498 offline rows: zero exact stem matches, zero ID collisions. Semantic near-duplicate and independent fact review remain open.
- Chapter 7 study points, exercises and objective answer key were included. No live DB import/migration or VERIFIED/PYQ promotion.

