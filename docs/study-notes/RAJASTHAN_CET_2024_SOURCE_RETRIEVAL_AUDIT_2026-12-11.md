# RSSB CET Graduation 2024 — source retrieval audit

**Audit date:** 2026-12-11  
**Purpose:** read-only source validation for Phase 2.2 / Phase 6.56 Previous Exam; no import or verification status promotion.  
**Source boundary:** primary paper and answer-key files hosted on `rssb.rajasthan.gov.in`. Secondary catalogues were used only to discover the official file links; they are not approved evidence for learner-facing answers.

## 1. Official question-paper files opened

The four registered question-paper URLs were opened from the RSSB storage domain. The PDF text view identifies each file as a 32-page paper. The first-page images were inspected and visibly show the booklet ID, 150 questions, 300 maximum marks and 3-hour duration for each paper.

| Booklet | Exam date / shift | Official RSSB paper URL | PDF pages | Cover-page check |
|---|---|---|---:|---|
| A11 | 27 Sep 2024 · Shift 2 | https://rssb.rajasthan.gov.in/storage/questionpaper_item/1732105313.pdf | 32 | A11; 150 Q; 300 marks; 3h |
| A15 | 27 Sep 2024 · Shift 1 | https://rssb.rajasthan.gov.in/storage/questionpaper_item/1732105342.pdf | 32 | A15; 150 Q; 300 marks; 3h |
| A17 | 28 Sep 2024 · Shift 3 | https://rssb.rajasthan.gov.in/storage/questionpaper_item/1732105366.pdf | 32 | A17; 150 Q; 300 marks; 3h |
| B23 | 28 Sep 2024 · Shift 4 | https://rssb.rajasthan.gov.in/storage/questionpaper_item/1732105403.pdf | 32 | B23; 150 Q; 300 marks; 3h |

The A11 paper text includes a question asking what the insertion of a gold nail between the teeth is called. This appears conceptually related to offline draft `RAC-DRESS-038` (“रख़न” / “चूँप”), but the A11 final-key PDF could not be retrieved in this audit. It is only a *potential mapping lead*: do not call it a confirmed PYQ, do not assign its correct option, and do not create an exam appearance until the official paired key and source bytes are validated.

## 2. Official final answer-key retrieval

| Booklet | Registered official RSSB key URL | Current audit result |
|---|---|---|
| A11 | https://rssb.rajasthan.gov.in/storage/answerkey_item/1739428607.pdf | Direct open returned inaccessible; no key text or byte hash captured |
| A15 | https://rssb.rajasthan.gov.in/storage/answerkey_item/1739428560.pdf | Searchable official PDF text was available; the key identifies A15 and 27-09-2024 and includes answer rows through question 150 plus RSSB Secretary digital-signature metadata dated 2025-02-12. The extracted table has OCR/row-boundary noise; not imported |
| A17 | https://rssb.rajasthan.gov.in/storage/answerkey_item/1739428730.pdf | Searchable official PDF text was available; the key identifies A17 and 28-09-2024 and includes answer rows through question 150 plus RSSB Secretary digital-signature metadata dated 2025-02-12. The extracted table has OCR/row-boundary noise; not imported |
| B23 | https://rssb.rajasthan.gov.in/storage/answerkey_item/1739428850.pdf | Direct open returned inaccessible; no key text or byte hash captured |

For the question paper files, the indexed PDF view and first-page screenshots support the booklet identity and paper format, but this runtime did not provide original downloaded bytes. For the keys, a clean byte-level retrieval and SHA-256 are still outstanding for all four. Searchable text availability is not equivalent to a successfully downloaded, checksummed, fully parsed answer-key file.

## 3. In-app acceptance remains unchanged

- No question-paper or answer-key bytes were downloaded into the repository or question database.
- No SHA-256 digest was generated for any of the eight PDFs.
- No question text/options were imported, no key was paired, no correct option was promoted, and no topic mapping or exam appearance was created.
- The four external links remain fallback links only. The app must continue to show in-app Previous Exam questions only when the existing Phase 2.2–2.4 pipeline has admitted official paper evidence, paired the official final key, resolved the option, and mapped the question to a reviewed canonical topic.
- Phase 2.2 remains BLOCKED until the approved API-host route retrieves official source bytes with checksum and provenance. Phase 6.56 remains IN_PROGRESS; Phase 6.58 remains BLOCKED.
- Do not weaken TLS, bypass robots/source admission or substitute third-party answer tables.

## 4. Evidence / exact links

- RSSB paper A11: https://rssb.rajasthan.gov.in/storage/questionpaper_item/1732105313.pdf
- RSSB paper A15: https://rssb.rajasthan.gov.in/storage/questionpaper_item/1732105342.pdf
- RSSB paper A17: https://rssb.rajasthan.gov.in/storage/questionpaper_item/1732105366.pdf
- RSSB paper B23: https://rssb.rajasthan.gov.in/storage/questionpaper_item/1732105403.pdf
- RSSB question-paper archive: https://rssb.rajasthan.gov.in/oldpapers
- Prior offline source register: [RAJASTHAN_CET_2024_OFFICIAL_PREVIOUS_PAPERS.md](RAJASTHAN_CET_2024_OFFICIAL_PREVIOUS_PAPERS.md)
- Current workflow acceptance policy: [Phase 2.2 source reachability audit](../PHASE_2_2_SOURCE_REACHABILITY_AUDIT_2026-12-02.md)

