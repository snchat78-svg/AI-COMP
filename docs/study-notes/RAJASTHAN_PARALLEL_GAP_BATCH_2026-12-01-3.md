# Rajasthan parallel gap batch 3 — 2026-12-01

**Branch:** daily/2026-12-01-rajasthan-gap-batch-3  
**PR:** https://github.com/snchat78-svg/AI-COMP/pull/140  
**Base main:** 18dbd051ff63e913b38e656a923e56d7b3ecad92  
**Phase:** 6.56 IN_PROGRESS; 6.57 PLANNED; 6.58 BLOCKED; Phase 2.2 BLOCKED.

| Subject → topic → subtopic | Concept ID | IDs | Count | Source locator |
|---|---|---|---:|---|
| राजस्थान इतिहास → प्रमुख राजवंश → कछवाहा वंश | catalog.rajasthan_history_major_dynasties_kachwaha | HIS-KAC-001–005 | 5 | Rajasthan Tourism “Jaipur”/“Amber Palace”; Rajasthan Foundation PDF p.44 |
| राजस्थान भूगोल → झीलें, बाँध एवं नहरें → इंदिरा गांधी नहर | catalog.rajasthan_geography_lakes_dams_and_canals_indira_gandhi_canal | RGEO-063–074 | 12 | Economic Review 2025-26, pp.168, 184 |
| राजस्थान राजव्यवस्था एवं प्रशासन → राज्य सरकार → राज्यपाल | catalog.rajasthan_polity_and_administration_state_government_governor | RPO-GOV-001–024 | 24 | Constitution 20 May 2026 edition, pp.70–75, 80–81, 92–93, 98–99 |
| राजस्थान कला एवं संस्कृति → मेले एवं त्योहार → रामदेवरा मेला | catalog.rajasthan_art_and_culture_fairs_and_festivals_ramdevra_fair | RAC-RM-001–009 | 9 | RBSE Class X History and Culture of Rajasthan, Chapter 10, p.144 |
| राजस्थान अर्थव्यवस्था → खनिज एवं उद्योग → वस्त्र उद्योग | catalog.rajasthan_economy_minerals_and_industry_textile_industry | RECO-TEX-001–011 | 11 | Economic Review 2025-26, pp.97, 101 |

**Increment:** 61 unique Hindi candidates; exact HTTPS URLs and page/section locators recorded. All NEEDS_REVIEW. Kachwaha facts use official government tourism/foundation secondary sources; Constitution, RBSE textbook and Economic Review are authoritative official texts for their respective claims.

## Duplicate audit

- Exact normalized question-stem collisions against the full pre-existing offline bundle (Chapter 2 + History-parallel + parallel subjects): 0.
- RPO-GOV-003 asks the President's Article 155 warrant for appointing a Governor; RPO-022 concerns appointment of the Lokayukta, so the office and authority differ.
- RECO-TEX-010 asks only the “Textiles” product value in Table 5.3; RECO-016 asks total State exports. Different scopes/answers, not duplicate.
- Kachwaha/Amber vs Rathore/Jodhpur founding questions and Ramdevra vs Beneshwar fair questions refer to distinct entities/facts.
- RGEO-063–074 add project attributes; they do not repeat RGEO-013's basic canal identification or RECO-028's project list.

## Inventory after this batch

- Chapter 2 History asset: 399 (unchanged).
- History-parallel asset: 15 (10 → 15).
- Parallel-subject asset: 247 (191 → 247).
- **Total unique offline candidates: 661** (600 → 661).
- Subject totals: History 414; Geography 74; Polity & Administration 78; Art & Culture 46; Economy 49.
- Rajasthan catalogue: 137 concepts; 54 have candidate references; 83 remain without a candidate. CSV reference sum is 662 because pre-existing RGEO-011 has one related-concept reference; unique item count remains 661.

## Non-claims / gates

No live DB query/import, production migration, reviewer approval, official exam-specific syllabus mapping, VERIFIED promotion, PYQ label or production APK release. Economic Review values are 2025-26 report snapshots. Chapter 2 remains in progress; this parallel batch does not mark it complete or advance to Chapter 3.
