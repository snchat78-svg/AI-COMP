# Rajasthan Geography — Batch 28: River-basin area table facts

Date: 2026-12-24  
Phase: 6.56 IN_PROGRESS  
Branch: main  
Scope: five dated Hindi Q&A drafts under one existing Geography concept.

## Added candidates

| ID | प्रश्न का तथ्य | उत्तर |
|---|---|---:|
| RGEO-RBC-001 | CGWB Year Book 2021–22, Table 4: Shekhawati basin area | 9,751 वर्ग किमी |
| RGEO-RBC-002 | उसी तालिका में Ghaggar basin area | 5,202 वर्ग किमी |
| RGEO-RBC-003 | उसी तालिका में Banganga basin area | 8,583 वर्ग किमी |
| RGEO-RBC-004 | उसी तालिका में Sukli basin area | 990 वर्ग किमी |
| RGEO-RBC-005 | उसी तालिका में West Banas basin area | 1,831 वर्ग किमी |

All five are under the existing concept: राजस्थान भूगोल → नदियाँ एवं अपवाह तंत्र → अपवाह बेसिन एवं नदी वर्गीकरण. The concept already contained three Class X Chapter 1 candidates; these five add a separate, dated government-table data set. The combined concept now has eight offline drafts.

## Official source and evidence

Central Ground Water Board, Western Region Jaipur, *Ground Water Year Book Rajasthan 2021–22* (September 2022), Table 4, “Distribution and Density of NHS (monitored) in River Basins”, printed p.16 / PDF p.25. Official PDF: https://www.cgwb.gov.in/old_website/Regions/WR/Reports/GWY%20Book%20Rajasthan%202021-22%20English.pdf#page=25

The five answers are copied from the Table 4 “Area in sq km” column. Question wording explicitly names the 2021–22 report so the values are not presented as current basin-area updates.

## Source and taxonomy safeguards

- Exact and semantic duplicate preflight across all 17 Rajasthan question-bank JSON assets found no existing Q&A for these five basin-area values. Existing river questions on Aravalli drainage division, Luni, Banas, Mahi and internal drainage were not repeated.
- CGWB's Master Plan for Artificial Recharge to Groundwater in India (2020) says 14 basins (printed section 8.17 / PDF p.116), while the CGWB 2021–22 Year Book says 15 main basins (printed p.15) and gives Table 4. No total-count item was created; the differing counts are not reconciled.
- The Table 4 text is searchable. A supported screenshot request for PDF p.25 returned “URL is not accessible via this tool”. Therefore no page-image visual QA or independent reviewer approval is claimed.
- All five records remain NEEDS_REVIEW. No live DB query/write, core seed, migration, exam syllabus approval, PYQ confirmation, VERIFIED promotion, learner Previous Exam publication or Quiz eligibility change.

## Validation contract

Python and Flutter regression tests check the five exact IDs, Hindi question/answer pairs, concept hierarchy, official PDF URL, Table 4 page locator, dated-report wording and NEEDS_REVIEW state. Global ID and normalized-stem uniqueness checks remain enabled.

**Next exact action:** continue with the next Rajasthan source-backed gap only after refreshing the coverage CSV and running the full duplicate preflight; keep the Batch 18 page-image gate blocked until the official source pages become accessible through supported means.


## 2026-12-27 — Batch 18 urban-centre source-text recheck

- Opened the official Government of Rajasthan Economic Review 2024-25 English PDF from the Finance Department: `https://finance.rajasthan.gov.in/docs/budget/statebudget/2025-2026/EconomicReviewE.pdf`.
- Its searchable text at the section “Cities/Urban agglomeration (UAs) with population of 1 lakh and above”, printed p.71, independently confirms all five existing RGEO-URB values: Jaipur 30.46 lakh; Jodhpur 11.38 lakh; Kota 10.02 lakh; Bikaner 6.44 lakh; Banswara 1.01 lakh. The paragraph explicitly identifies the figures as Census 2011.
- The official PDF text therefore corroborates the five candidate values and their Census-2011 date label. A supported screenshot request for the PDF page (attempted around the printed p.71 location) returned “URL is not accessible via this tool”; visual page-image QA remains blocked.
- No question text/value or candidate ID changed. All five remain NEEDS_REVIEW; no independent reviewer approval, live DB write, seed, migration, verified/PYQ promotion, or syllabus applicability is claimed.
- Source-text confirmation is not a substitute for page-image review. Retain the exact official PDF URL and section/printed-page locator on each record.

**NEXT:** keep the five RGEO-URB candidates in NEEDS_REVIEW until a supported page image or independent reviewer can complete the visual check; continue only with a separate, non-duplicative official-source task in the Rajasthan-first queue.
