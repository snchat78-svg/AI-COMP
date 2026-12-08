# Rajasthan parallel gap batch 15 — 2026-12-08

**Phase:** 6.56 IN_PROGRESS  
**Scope:** 25 Hindi one-liner Q&A drafts across five existing concepts.  
**Status:** All NEEDS_REVIEW; not VERIFIED, not PYQs, not live database records.

## Batch coverage

| Subject | Existing concept | Draft IDs | Count | Evidence |
|---|---|---|---:|---|
| History | 1818 की संधि (Bikaner–British treaty) | HIS-T1818-001–005 | 5 | Hanumangarh District Gazetteer, printed p.53 |
| History | एकी आंदोलन | HIS-EKI-001–005 | 5 | RBSE Class XII History, printed p.157 |
| History | राजस्थान में 1857 का विद्रोह | HIS-1857-001–005 | 5 | RBSE Class XII History, printed pp.147–150, 167–168 |
| Geography | प्रमुख फसलें | RGEO-CROP-001–005 | 5 | Rajasthan Economic Review 2024-25, Table 4.3, pp.102–103 |
| Geography | पशुधन | RGEO-LIVE-001–005 | 5 | Rajasthan Economic Review 2024-25, p.123 |

## Source and integrity review

- Source pages were opened/read for the Bikaner treaty, Eki movement, 1857 Rajasthan section, crop production tables and livestock section.
- 2024-25 crop figures are explicitly advance estimates. Livestock population uses 2019 Census; product-share data is labelled 2022-23.
- The 1857 note excludes casualty counts and tactical/attack-sequence details. Eki note excludes disputed location claims and casualty counts.
- No concept IDs or taxonomy nodes were created. No verified/PYQ state was assigned.
- Candidate IDs are unique; exact normalized question-stem collision check against current assets and within Batch 15 returned zero collisions.

## New offline snapshot

- Total: **1016 unique Hindi Q&A draft candidates**.
- Subject totals: History 510, Geography 129, Polity & Administration 140, Art & Culture 135, Economy 102.
- Candidate-bearing concepts: 101/137; empty concepts: 36; CSV references: 1017 due one related-concept cross-reference.
- These are Git/offline candidate counts only; live database count remains NOT_QUERIED_LIVE_DB.

## Next gates

1. Exact-head backend tests and Flutter analysis/tests.
2. Inspect failures and source locators; do not promote verification status on CI alone.
3. Independent reviewer verification and exam-specific official syllabus mapping.
4. Controlled live DB import only after review; Previous Exam records must remain separate from AI-generated study drafts.
5. Firebase-configured signed APK and mobile E2E remain separate release gates.

Phase 6.56 remains IN_PROGRESS; 6.57 PLANNED; 6.58 and Phase 2.2 BLOCKED.
