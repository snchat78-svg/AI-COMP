# Rajasthan History — Batch 16 source and duplicate audit

**Date:** 2026-12-09  
**Phase:** 6.56 `IN_PROGRESS`  
**Change type:** 25 new offline Hindi Q&A drafts across five existing empty concepts. No new taxonomy.

## Batch contents

| Existing concept | Draft IDs | Count | Source |
|---|---|---:|---|
| जनजातीय प्रतिरोध आंदोलन | HIS-TRI-001–005 | 5 | Rajasthan Heritage Protection & Promotion Authority; National Tribal Freedom Struggle Museum |
| प्रजामण्डल आंदोलन | HIS-PM-001–005 | 5 | RBSE Class XII History, printed pp.157, 159, 161 |
| स्वतंत्रता सेनानी | HIS-FRE-001–005 | 5 | Rajasthan Foundation, National Freedom Struggle in Rajasthan |
| मत्स्य संघ | HIS-MAT-001–005 | 5 | Rajasthan Legislative Assembly; Secretariat RTI Manual 2023 |
| वृहद राजस्थान का गठन | HIS-GR-001–005 | 5 | Rajasthan Legislative Assembly history and cabinet records |

Detailed question-answer tables are in [movement notes](rajasthan-history/peasant-and-tribal-movements.md) and [freedom/integration notes](rajasthan-history/freedom-movement-and-integration.md). Source locators and exclusions are in the [Batch 16 source preflight](RAJASTHAN_PARALLEL_GAP_BATCH_2026-12-09-16-SOURCE-PREFLIGHT.md).

## Integrity and inventory

- Candidate IDs added: **25**; no collisions with existing IDs.
- Exact normalized question-stem collisions against the 1,016 pre-existing bundle: **0**; within Batch 16: **0**.
- All items have Hindi question → direct answer, an existing `concept_id`, an HTTPS source URL, evidence locator, and `NEEDS_REVIEW`.
- No independent verification, official exam-specific syllabus mapping, live DB import, migration, answer-key approval or PYQ claim.
- New offline totals: **1,041 unique candidates**; History 535, Geography 129, Polity & Administration 140, Art & Culture 135, Economy 102.
- Candidate-bearing concepts: **106/137**; empty concepts: **31**. CSV concept references: **1,042** (one pre-existing related-concept cross-reference remains).
- These are Git/offline asset counts only, not live database counts or student-visible verified totals.

## Cautions

- The Matsya Union's formation date was not used in the questions; the batch uses the official list of constituent states, recorded cabinet roles and the later merger date.
- Historical violence, casualty counts and tactical/action-sequence detail were excluded.
- RBSE PDF page-image verification is still open; all PDF-sourced facts remain `NEEDS_REVIEW`.

## Next acceptance gates

1. Exact-head backend test and Flutter/mobile asset validation.
2. Inspect test/APK workflow results; do not call the Firebase-gated distributable APK signed unless that gate actually passes.
3. Independent history/source review and exam-specific official syllabus mapping.
4. Only after review, plan controlled live DB import through the existing authoring/review path.
5. Continue to the next still-empty concepts within Phase 6.56; do not advance the phase while its required gates remain open.
