# RPSC JLO Paper-IV — manual paper intake and topic-mapping audit

**Work date:** 2026-12-19  
**Repository/branch:** snchat78-svg/AI-COMP / main  
**Intake ID:** MANUAL-RPSC-HIEN-20261219

## 1. Source identity

- **Recruitment/exam:** Rajasthan Public Service Commission (RPSC), Junior Legal Officer (Jaipur Development Authority Department) Competitive Examination 2025.
- **Paper:** Paper-IV — General Hindi and General English.
- **Examination date shown by RPSC:** 27 July 2026.
- **Paper code:** 42. **Booklet code:** LJJ-26.
- **Booklet:** 24 pages; 150 numbered questions; maximum 50 marks.
- **Language split:** Hindi Q1–75 (PDF pp.2–11); English Q76–150 (PDF pp.12–23).
- **Uploaded file:** docs/sources/manual-paper-intake/ rpsc hindi english.pdf
- **SHA-256:** 966e3f7c38d83cc97d326eba6edfbfa5c4fbef7caf72f326ac90512ebc5ee8b9

The file's cover details, bilingual question pages and page count were checked against the page-wise render/extraction. The RPSC model-key PDF independently identifies the same JLO (JDA Department) Competitive Exam-2025, Paper-IV and examination date.

## 2. Extraction evidence

- GitHub Actions extraction workflow: [run 50491597984](https://github.com/snchat78-svg/AI-COMP/actions/runs/50491597984) — **SUCCESS**.
- Workflow file: .github/workflows/extract-rpsc-hindi-english.yml.
- All 24 PDF pages were rendered to page images; Hindi + English Tesseract OCR was applied page by page, with native text extraction where available.
- Uploaded artifact: [rpsc-hindi-english-text-and-page-images, artifact 17311261447](https://github.com/snchat78-svg/AI-COMP/actions/runs/50491597984/artifacts/17311261447). The artifact is temporary and expires 26 December 2026; the uploaded source PDF remains the evidence anchor.
- The page-wise text/OCR extraction is a candidate-generation aid; OCR was not treated as a substitute for the original PDF when resolving unclear glyphs.

## 3. Source-backed answer mapping

- Official answer reference: [RPSC Model Answer Key — Paper-IV](https://rpsc.rajasthan.gov.in/Static/AnswerKeys/F77CFC4B-721F-4F3D-AC46-80E9732AEC85.pdf).
- Model Answer Key issue date: **10 August 2026**.
- The answer key contains option numbers for Q1–Q150 and identifies itself as a **Model Answer Key**. This intake therefore labels all answer-option values MODEL_KEY_ONLY_FINAL_KEY_NOT_LOCATED.
- No later Final Answer Key was located during this review. The candidate set must not be promoted to final-key-verified PYQs until that is resolved.
- Question summaries were written in Hindi as concise paraphrases. Every record retains the original PDF page, question number, page URL and official model-key URL. English items retain necessary original English expressions/examples in their Hindi answer note.

## 4. Files written

1. Hindi topic/subtopic Q&A: docs/study-notes/hindi/RPSC_JLO_2025_PAPER_IV_TOPICWISE_QA.md
   - 75 Hindi paper candidates, Q1–75.
2. English topic/subtopic Q&A (Hindi notes): docs/study-notes/english/RPSC_JLO_2025_PAPER_IV_TOPICWISE_QA.md
   - 75 English paper candidates, Q76–150.
3. Machine-readable candidate ledger: docs/sources/manual-paper-intake/RPSC_JLO_2025_PAPER_IV_TOPICWISE_CANDIDATES.json
   - 150 unique question records, with language, topic group, subtopic, canonical/proposed concept ID, summary, correct option, answer note, source page and key evidence.
4. Source intake manifest: docs/sources/manual-paper-intake/MANIFEST.csv
5. Taxonomy mapping overlay added to docs/study-notes/MASTER_SUBJECT_TOPIC_STRUCTURE.md.

## 5. Taxonomy and trust gates

- Existing stable Hindi/English concept IDs were reused where suitable.
- Four required taxonomy nodes are marked **PROPOSED** and need a reviewed DB seed/migration before API selection: Hindi avyay; Hindi punctuation; Hindi technical terminology; English determiners.
- The paper's full topic mapping is exam-specific. Do not infer that every topic applies to every other RPSC/RSSB recruitment.
- Previous Year Paper records remain separate from the One-Liner Q&A lane.
- **No live database write, production migration, verified-pair creation, quiz admission or learner-facing Previous Exam import was performed.** The existing trust gate remains unchanged.

## 6. Integrity and regression coverage

- Added tests/test_rpsc_jlo_paper_iv_candidates.py to assert 150 unique questions, 75/75 language split, all PDF page references, exact option-number agreement with the RPSC Model Answer Key, Hindi answer notes, and proposed taxonomy status.
- Candidate dataset validation completed after correcting the initial field mapping: 150 unique records; all have a topic concept, answer option, Hindi answer note, paper page and key URL; 26 records use the four proposed taxonomy nodes.
- **Initial CI attempt:** [run 50493065162](https://github.com/snchat78-svg/AI-COMP/actions/runs/50493065162) reported 758 passed / 1 failed / 14 warnings. The single failure was a full-string assertion differing only by a trailing period in the data-lane description; dataset, model-key options and page-reference checks were not the cause. The assertion was corrected.
- **Corrected exact code/test head:** 71ec1141210c0b770eaaf09ada3d36837e216f9c — [tests workflow run 50493219389](https://github.com/snchat78-svg/AI-COMP/actions/runs/50493219389) **SUCCESS**: 759 passed, 14 warnings; API container image build also succeeded. Later changes to phase/audit notes are documentation-only.

## 7. Next gated work

1. Check exact-HEAD backend tests for c89bb655f9819dacdcdc9eec528e4c52cecbbb75.
2. Obtain/check whether RPSC has issued a final answer key for Paper-IV; if available, compare every option against this model-key-derived ledger and update the status.
3. Have a Hindi and an English subject reviewer validate the proposed topic mapping and paraphrased answer notes.
4. Only after reviewer acceptance, add the four taxonomy concepts through the normal reviewed seed/migration path; do not bypass the separate verified Previous Paper API trust gate.
5. Keep the question bank source files and old-paper lane distinct from practice One-Liner drafts.
