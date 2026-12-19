# Manual Paper Intake

This folder tracks papers supplied manually for AI-COMP question-bank ingestion.

## How to submit a paper

1. Attach the PDF in the AI-COMP ChatGPT conversation using the **+ / attachment** button.
2. In the message, mention the exam/recruitment, year, paper/stage, shift and subject when known. Unknown details can be left blank.
3. The paper is inspected page by page. Text/OCR extraction, question numbering, options, answer-key separation, duplicate checks and topic mapping are performed before any questions are added.
4. Original document bytes should be stored in the existing **private** AI-COMP paper storage (Supabase Storage bucket `ai-comp-papers`) where the configured ingestion workflow supports it. Do not put service-role keys, database URLs or other credentials in this repository or chat.
5. This folder stores the intake manifest and processing notes, not an unrestricted public upload endpoint.

## Public repository warning

AI-COMP's GitHub repository is public. Do not commit private, personal, paid, restricted or otherwise non-redistributable documents here. Publicly redistributable source files may be added only after checking their provenance and reuse rights. The ChatGPT attachment route is the recommended way to submit a paper for review.

## File naming suggestion

`EXAM_YEAR_PAPER_OR_SHIFT_SUBJECT.pdf`

Example: `RSSB_LAB_ASSISTANT_2024_PAPER_1.pdf`

## Processing rules

- Preserve source wording, numbering and options; do not silently rewrite the original paper.
- Never infer exam/year/shift from a filename alone.
- Never guess missing answers. Keep unresolved answers pending review.
- Deduplicate by stable document identity/content hash and question matching.
- Keep previous-year paper records separate from AI-generated one-liner questions.
- Record exact processing evidence and failures; an empty queue is not successful ingestion.

See `MANIFEST.csv` for the intake tracking fields.
