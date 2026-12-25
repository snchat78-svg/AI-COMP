## 2026-12-25 — latest exact-main validation checkpoint

- Main test-fix commit: [d1045ed](https://github.com/snchat78-svg/AI-COMP/commit/d1045ed6a17d8f241dfa9909b6ee6c9c621126a6) changes only a Flutter test assertion (String vs option-object).
- Backend [#51727163615](https://github.com/snchat78-svg/AI-COMP/actions/runs/51727163615) on that exact SHA: 790 passed, 14 warnings; API image build passed.
- Flutter [#51727163600](https://github.com/snchat78-svg/AI-COMP/actions/runs/51727163600): Dart analysis passed, mobile tests still in progress, APK build not yet reached; Firebase release gate skipped.
- Extraction [#51726716554](https://github.com/snchat78-svg/AI-COMP/actions/runs/51726716554) remains on page render/OCR; no manifest, artifact or candidate records yet. Do not infer question counts or call the source an official RPSC paper before cover/key corroboration.

**NEXT ACTION:** inspect all ten completed cover/page renders and SHA-256 manifest, then map first sequential candidate range to the source-backed official key.

---

# GK 20 Dec 2026 — SR-26 to SR-35 intake audit

## Source inventory

All ten PDF source paths below were found in the live repository tree. Git blob IDs and byte sizes are repository inventory values (not SHA-256 file hashes). The extraction workflow computes and persists SHA-256 from the actual PDF bytes.

| Series | Repository PDF path | Bytes | Git blob ID | Cover identity | Printed question total | Extraction status |
|---|---|---:|---|---|---:|---|
| SR-26 | `docs/sources/26. gk.pdf` | 1,624,698 | `3bad050f44cbf768dfd408db24902fc8892d2606` | Pending cover review | Pending | Extraction in progress |
| SR-27 | `docs/sources/27 gk .pdf` | 1,941,435 | `77ca811d0fbd52f2a19ac6ce949d72bb2ce9879a` | Pending cover review | Pending | Extraction in progress |
| SR-28 | `docs/sources/28. gk.pdf` | 1,663,803 | `989ee2f2f63875368601f9ad69b5c28577c2ab46` | Pending cover review | Pending | Extraction in progress |
| SR-29 | `docs/sources/29. gk.pdf` | 2,214,850 | `17458cb04760bc8a6be2c12a02471139e6c1d564` | Pending cover review | Pending | Extraction in progress |
| SR-30 | `docs/sources/30. gk.pdf` | 8,206,849 | `45b3a3c009d6cafcb4c337c5a3b1ad7eb7e12337` | Pending cover review | Pending | Extraction in progress |
| SR-31 | `docs/sources/31. gk.pdf` | 3,511,725 | `32d46720f90fd6ffec53199b8eb1917470b7606b` | Pending cover review | Pending | Extraction in progress |
| SR-32 | `docs/sources/32. gk.pdf` | 1,723,546 | `7bb1a9a7db130c315d491e5d8e09ab35615f26c6` | Pending cover review | Pending | Extraction in progress |
| SR-33 | `docs/sources/33. gk.pdf` | 1,020,679 | `bbc345c7d150b0874cc9d37113b1b6c7bffec1c6` | Pending cover review | Pending | Extraction in progress |
| SR-34 | `docs/sources/34. gk.pdf` | 1,260,957 | `dfc244d8a45a15fa71f1ba5d26d5569e934abb6d` | Pending cover review | Pending | Extraction in progress |
| SR-35 | `docs/sources/35. gk.pdf` | 1,511,997 | `4051c3271a5d34ca159adbd2c0ef72ff3d59ccde` | Pending cover review | Pending | Extraction in progress |

The exact repository source file SHA-256, PDF page count, embedded-text/OCR page map and per-page rendered image names will be taken from the workflow manifest, not inferred from Git blob IDs.

## Processing rules

- Use the original uploaded PDF page images and page-indexed source text. The extraction workflow creates no question records.
- Inspect every cover before recording exam identity, paper/stage, subject, date or printed question count.
- Extract all printed questions sequentially. Preserve all actual four answer options; exclude non-answer response bubbles.
- Map to the existing Hindi subject → topic → subtopic hierarchy. User-requested domains include Rajasthan/Indian GK-GS, Hindi, English, science and mathematics wherever present in the source.
- Every factual answer needs source-backed answer-key provenance when available; unresolved answers remain explicitly pending rather than guessed as verified.
- Each candidate needs Hindi question, four Hindi options, Hindi answer and question-specific Hindi explanation, original paper number, exact source PDF page, paper reference, source file hash, canonical concept ID, and NEEDS_REVIEW/candidate-only flags.
- Do not deduplicate across separate papers. A repeated question gets a distinct SR-specific ID and the exact reference/page for each paper.
- No Rajasthan one-liner coverage totals, live database records, quiz rows, verified-history rows, migration or seed are changed by this source intake.

## Current checkpoint

- Source files: 10/10 present.
- Page-wise extraction workflow: [run #51726716554](https://github.com/snchat78-svg/AI-COMP/actions/runs/51726716554).
- Backend regression workflow: [run #51726716569](https://github.com/snchat78-svg/AI-COMP/actions/runs/51726716569).
- Implemented commits: [88efa38 test correction](https://github.com/snchat78-svg/AI-COMP/commit/88efa388872c0a0350b09b018c1dbd643c4e7ea8), [8b96536 extraction workflow](https://github.com/snchat78-svg/AI-COMP/commit/8b96536e87cc68b492a17e67b5b80239975b9994).
- No SR26–35 question candidates are currently in the app assets. Phase 6.56 remains IN_PROGRESS; Phase 6.57 PLANNED/GATED; Phase 6.58 BLOCKED; Phase 2.2 BLOCKED.

**NEXT ACTION:** validate the extraction manifest and inspect all ten PDF covers; then begin the first contiguous candidate batch only after establishing official answer-key references and existing canonical topic mapping.
undefined