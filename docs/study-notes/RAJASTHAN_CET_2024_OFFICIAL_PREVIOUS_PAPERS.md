# RSSB CET Graduation Level 2024 — official previous-paper links

This is the source register used by the mobile Previous Exam empty-data fallback. The links point to the RSSB official storage host. Each item opens the whole paper or the final answer key; it is **not yet a topic-filtered in-app question set**.

| Master paper | Exam date / shift | Official question paper | Official final answer key |
|---|---|---|---|
| A15 | 27 September 2024 · Shift 1 | [Paper PDF](https://rssb.rajasthan.gov.in/storage/questionpaper_item/1732105342.pdf) | [Final key PDF](https://rssb.rajasthan.gov.in/storage/answerkey_item/1739428560.pdf) |
| A11 | 27 September 2024 · Shift 2 | [Paper PDF](https://rssb.rajasthan.gov.in/storage/questionpaper_item/1732105313.pdf) | [Final key PDF](https://rssb.rajasthan.gov.in/storage/answerkey_item/1739428607.pdf) |
| A17 | 28 September 2024 · Shift 1 | [Paper PDF](https://rssb.rajasthan.gov.in/storage/questionpaper_item/1732105366.pdf) | [Final key PDF](https://rssb.rajasthan.gov.in/storage/answerkey_item/1739428730.pdf) |
| B23 | 28 September 2024 · Shift 2 | [Paper PDF](https://rssb.rajasthan.gov.in/storage/questionpaper_item/1732105403.pdf) | [Final key PDF](https://rssb.rajasthan.gov.in/storage/answerkey_item/1739428850.pdf) |

## 2026-12-11 — read-only source retrieval recheck

The four RSSB-hosted question-paper URLs were opened and their cover pages inspected. All four identify the expected booklet (A11/A15/A17/B23), 32-page booklet, 150 questions, 300 maximum marks and 3-hour duration. The A15 and A17 official final-key PDFs exposed searchable indexed text through question 150 and RSSB Secretary signature metadata; their extracted table text has row/OCR noise. The A11 and B23 final-key PDFs remained inaccessible in this retrieval.

No source bytes or SHA-256 digests were obtained, and no question, answer, topic tag or exam appearance was imported. The A11 Q11 mention of a gold nail between teeth may correspond to draft `RAC-DRESS-038`, but it is **not** a confirmed PYQ because the A11 official key has not been validated. Full evidence and limitations: [RSSB CET 2024 source retrieval audit](RAJASTHAN_CET_2024_SOURCE_RETRIEVAL_AUDIT_2026-12-11.md).

## In-app historical question acceptance

A question may be shown as a verified Previous Exam MCQ only after the original official paper bytes and final answer-key bytes are retrieved, checksummed and provenance-recorded; the paper/key pair is matched; the printed question number and exam/shift are preserved; four options are extracted; the correct option is resolved against the final key; and the question is independently mapped to a canonical topic. Keep the existing Phase 2.2–2.4 and Phase 6.52 read-model gates. Do not copy study-note drafts into the PYQ table or guess topic tags.

## Runtime observation on 2026-12-09

The direct RSSB PDF URLs returned “not accessible” through the current web retrieval runtime; a direct download attempt from the execution container also failed. The mobile app therefore opens the official RSSB URLs externally when the in-app verified-history query returns no records. No bytes, SHA-256 digests, parsed question text or topic mappings are claimed to have been imported by this checkpoint. Re-test approved deployed API-host retrieval through the existing protected Phase 6.56/Phase 2.2 source workflow; do not weaken TLS or bypass source admission.
