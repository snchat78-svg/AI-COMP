# RPSC Junior Chemist 2025 — Chemistry Q51–Q60 topic-wise candidate audit

**Phase:** 6.56 — incremental Previous Paper review-candidate intake  
**Implementation:** [main commit 9369fecf1fb2d8acf6bfdd50ca7ef3b54c38a8c0](https://github.com/snchat78-svg/AI-COMP/commit/9369fecf1fb2d8acf6bfdd50ca7ef3b54c38a8c0)  
**Candidate asset:** `apps/mobile/assets/question_bank/sr9_chemistry_q51_60_candidates.json`  
**Question source:** [repository PDF, page 12](https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/9.%20gk%20RPSC%2020%20dec%2026.pdf#page=12), [page 13](https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/9.%20gk%20RPSC%2020%20dec%2026.pdf#page=13), [page 14](https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/9.%20gk%20RPSC%2020%20dec%2026.pdf#page=14).  
**Source SHA-256:** `9962d7f58b3605891bf5e3742777a7f63bd2a48368029ec62baa9c3559dfb6f2`  
**Booklet metadata:** RPSC Junior Chemist (PHED) Examination 2025; Paper-I, Paper Code 01, Booklet CJP-26; exam date 01-02-2026.

## Intake decisions

| Question | PDF page | Candidate / disposition | Existing concept / reason |
|---|---:|---|---|
| 51 | 12 | Imported — `GK20DEC26-SR-9-Q051` | General Science → Chemistry → weak-base anion exchanger |
| 52 | 12 | Imported — `GK20DEC26-SR-9-Q052` | General Science → Chemistry → carbon-14 decay / half-life |
| 53 | 12 | **Held in tracker; not imported** | GB/digital storage belongs to Computer Fundamentals; no suitable current concept. Do not mis-map to Chemistry or start gated Phase 6.57. |
| 54 | 13 | Imported — `GK20DEC26-SR-9-Q054` | General Science → Chemistry → primary standards in volumetric analysis |
| 55 | 13 | Imported — `GK20DEC26-SR-9-Q055` | General Science → Chemistry → Dacron / PET condensation polymer |
| 56 | 13 | Imported — `GK20DEC26-SR-9-Q056` | General Science → Chemistry → isodiaphers / neutron excess |
| 57 | 13 | **Held in tracker; not imported** | Question depends on the original A/B/C molecular-structure diagram. The current Previous Paper candidate renderer does not display the diagram; a text-only question is incomplete. |
| 58 | 13 | Imported — `GK20DEC26-SR-9-Q058` | General Science → Chemistry → alkyl-radical stability and potential energy |
| 59 | 14 | Imported — `GK20DEC26-SR-9-Q059` | General Science → Chemistry → Michaelis–Menten enzyme kinetics |
| 60 | 14 | Imported — `GK20DEC26-SR-9-Q060` | General Science → Chemistry → spin-only magnetic moment |

The eight imported items contain a Hindi question, four Hindi options, a Hindi answer, an explanatory draft, exam metadata and exact source page. English source stems/options are retained in candidate provenance for proofing. The question text and options were checked against the rendered original PDF pages in extraction artifact #17444871082. No question number was silently dropped.

## Answer-key and review status

RPSC's official answer-key archive lists the Junior Chemist (PHED) Examination 2025 model answer key dated **23-02-2026**: [official RPSC answer-key archive](https://rpsc.rajasthan.gov.in/viewcommon?Slice=AK). The linked [official PDF](https://rpsc.rajasthan.gov.in/Static/AnswerKeys/A5D3186D-80CE-4540-AE53-0AF18E4ADD2A.pdf) could not be retrieved through the supported route during this run. Consequently:

- The eight stored answers are independent subject-based drafts only. **No RPSC model-key option match or final-key verification is claimed.**
- Every row remains `NEEDS_REVIEW`; a future key reconciliation may change an answer or mark an item deleted.
- No candidate has been promoted to verified Previous Exam history or Quiz.
- Q53 remains pending canonical-subject coverage; Q57 remains pending a supported source-diagram rendering path.

## Local counts after implementation

- New asset: **8** records, all unique, four-option, page-located and review-only.
- SR-9 Chemistry asset coverage: prior Q41–Q50 (10) plus Q51, Q52, Q54–Q56, Q58–Q60 (8); Q53 and Q57 remain tracked but not imported.
- SR-6–SR-10 tracker: **427 imported review candidates / 172 not imported / 1 officially deleted = 600 numbered appearances**.
- Aggregate local Previous Paper candidate loader: **677**. This is not a live DB count.

The separate Rajasthan one-liner coverage ledger was not changed: this audit records source-paper appearances in the distinct Previous Paper lane. No database migration, production database write, new taxonomy group, independent review decision, or candidate promotion occurred.

## Next action

Continue sequentially with SR-9 Chemistry Q61–Q70 from the preserved original PDF page renders. Keep Q53 and Q57 visible as gated tracker entries, and do not mark the SR-9 batch or Phase 6.56 complete until the official key and independent subject-review gates pass.

## CI evidence

- Backend exact-head workflow [#51261906208](https://github.com/snchat78-svg/AI-COMP/actions/runs/51261906208) on test-fix commit `7839b1487e9c24f642348d45cd6182a06c054866`: pytest and API image build SUCCESS.
- Flutter exact-head workflow [#51261906426](https://github.com/snchat78-svg/AI-COMP/actions/runs/51261906426) on the same commit: Dart analysis and mobile tests SUCCESS. At documentation time, release-mode APK build was still in progress; verification/upload had not run and no current artifact was available. Firebase distributable configuration gate was skipped.
- The only test-fix was the English-section total from 325 to 333 to account for the eight additional candidates retaining English source stems/options. An earlier run failed that stale count; the newer exact-head mobile tests passed.
