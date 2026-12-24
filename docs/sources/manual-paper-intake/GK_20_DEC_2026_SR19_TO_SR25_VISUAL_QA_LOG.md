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
