# SR-19 to SR-25 — Source-page visual QA log

## 2026-12-24 — SR-21 Q1-Q10

### Corrected paper identity

- Source: `docs/sources/21. gk.pdf`, SHA-256 `b7f797e21475e325b6ff3a9207e21074d39546ea694057e2fd162c87d95388fe`.
- Inspected rendered cover image from GitHub Actions artifact #17765181559, PDF p.1. Handwritten identity is “PTI & Librarian (Sans. Edu. Deptt)”; handwritten exam date is 03/05/2025. Printed identifiers: Paper Code 40, Booklet SPL-25, Paper-III, General Studies of Rajasthan; 100 questions, 24 pages.
- This is the Sanskrit College Education Department sitting. Earlier OCR text incorrectly suggested Secondary Education / 03-10-2025.
- RPSC official model-key PDF: https://rpsc.rajasthan.gov.in/Static/answerkeys/2EDF7267-B6C7-4340-8797-0BA184FCFA1E.pdf — Paper-III, exam date 03-05-2025, issue date 15-05-2025.
- RISE bilingual question and explanation references: https://risecivils.com/pyq/librarian-pti/2024/gs-rajasthan/ and https://risecivils.com/pyq/librarian-pti/2024/gs-rajasthan/en/.

### Visual proof and answer-key reconciliation

| Question | Source PDF page | RPSC model-key option | Image proof |
|---:|---:|---:|---|
| 1 | 2 | 1 | Hindi stem and four substantive options matched |
| 2 | 2 | 4 | Hindi stem and four substantive options matched |
| 3 | 2 | 3 | Hindi stem and four substantive options matched |
| 4 | 2 | 3 | Hindi stem and four substantive options matched |
| 5 | 2 | 3 | Hindi stem and four substantive options matched |
| 6 | 3 | 4 | Hindi stem and four substantive options matched |
| 7 | 3 | 4 | Hindi stem and four substantive options matched |
| 8 | 3 | 1 | Hindi stem and four substantive options matched |
| 9 | 3 | 2 | Hindi stem and four substantive options matched |
| 10 | 3 | 2 | Hindi stem and four substantive options matched |

- The original paper prints a fifth “Question not attempted / अनुत्तरित प्रश्न” response bubble. It is a no-response marker and is correctly excluded; each app candidate has exactly four content choices.
- Q1-Q10 Hindi question text, four options and PDF page locators were checked against source-image pages 2-3. All ten option positions match the RPSC official model key.
- Hindi explanations are based on the RISE reference and still require independent review. The RPSC document is a **model key**, not a final key; no candidate is marked verified.
- Topic mapping: Q1 Rajasthan language/literature; Q2 folk deities; Q3 Eki movement; Q4 Rajasthani script/writing; Q5 Bijolia movement; Q6 archaeological excavations; Q7 Vaishnava seats/sects; Q8 medieval invasion/resistance; Q9 Chauhan dynasty; Q10 Rajasthani literature.
- Imported into the existing Previous Exam local candidate route as SR-21 Q1-Q10. All ten remain `NEEDS_REVIEW`, candidate-only, `live_database_write=false`.
- SR-21 Q11-Q100 are not yet imported. Continue in sequential 10-question blocks; keep original paper locators and never promote model-key matches to final verified status without final-key reconciliation.


## 2026-12-24 — SR-21 Q11-Q20 source-image review

**Paper identity:** PTI & Librarian (Sanskrit College Education Department), Paper-III General Studies of Rajasthan, exam 03-05-2025; Paper Code 40 / Booklet SPL-25.

| Question | Source PDF page | RPSC model-key option | Image proof / content match |
|---:|---:|---:|---|
| 11 | 3 | 3 | Hindi stem and four substantive options matched |
| 12 | 4 | 2 | Three Ranakpur Temple statements and four answer options matched |
| 13 | 4 | 4 | Four painting-school options matched |
| 14 | 4 | 1 | Rajasthan Kesari publication-place stem and four options matched |
| 15 | 4 | 3 | Charchari composition stem and four options matched |
| 16 | 4 | 1 | Bulak ornament stem and four options matched |
| 17 | 4 | 3 | Tourism industry-status year and four options matched |
| 18 | 4 | 4 | Chaitra festival stem and four options matched |
| 19 | 5 | 2 | Chandrasen statement set and four options matched |
| 20 | 5 | 1 | 1857 ruler-cooperation stem and four options matched |

- RPSC official model-key sequence is 3,2,4,1,3,1,3,4,2,1 for Q11-Q20. This is a model key, not a final key; retain reconciliation pending.
- Explanations were checked against subject references: Rajputana/Rajasthani literature (Raas); Rajasthan Tourism and Cornell Library (Ranakpur); RBSE Class X History & Culture (Bikaner/Matheran family); VMOU Rajasthan source material (Rajasthan Kesari/Wardha); RajRAS literature/folksong material (Charchari); RajRAS jewellery notes (Bulak); Rajasthan Tourism Policy 2020 (1989 industry status); Rajasthan/Government reference material (Ghudla in Chaitra); Rajasthan history references (Rao Chandrasen's death location); and RISE/Rajasthan history references (Bundi's 1857 stance).
- New exact subtopics: catalog.rajasthan_art_and_culture_painting_and_handicrafts_bikaner_school and catalog.rajasthan_art_and_culture_fairs_and_festivals_ghudla_festival.
- Q11-Q20 are loaded via the existing Previous Exam subject → topic → subtopic route; all remain NEEDS_REVIEW, candidate-only. No answer is labeled verified and no Quiz/production DB promotion occurred.
