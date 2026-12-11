# Rajasthan Batch 27 — Saints & Sects source preflight

**Prepared:** 2026-12-11  
**Phase:** 6.56 — IN_PROGRESS  
**Status:** SOURCE_PREFLIGHT_ONLY — no candidates added to the question-bank asset  
**Existing concept ID:** `catalog.rajasthan_art_and_culture_language_tribes_and_traditions_saints_and_sects`  
**Canonical gap:** the concept ledger currently has 0 candidates; it is the sole empty Rajasthan concept after Batch 26.

## Sequence gate

Batch 26 (`RAC-DRESS-001–040`) still requires independent page-image review and a topic-completeness sign-off. The official PDF text can be searched, but the page-image rendering/download attempts in the current runtime failed. Do not mark Batch 26 reviewed, promote its status, or merge Batch 27 candidates into the offline bundle until that review gate is explicitly resolved. This file is only parallel source preparation; it does not change phase status or candidate counts.

## Primary source and scope

- Rajasthan Board of Secondary Education, Ajmer, Class X, *History and Culture of Rajasthan*, Chapter 2, “Important Saints and Folk Deities of Rajasthan”, printed pp. 36–47.
- Official source: https://rajeduboard.rajasthan.gov.in/books-2019/books-2022/cls10/HistorynCulture.pdf#page=46
- The textbook's subject-code-79 contents/syllabus page lists Chapter 2 as a 5-mark chapter and names these saints: Dhanna, Pipa, Jambhoji, Jasnathji, Laldas, Saint Haridas, Dadudayal, Mirabai, Saint Ranabai, Saint Mavji, Ram Charan, Maharshi Navalram and Sangliya Dhuni (Sikar). This is the textbook's own chapter scheme, **not** an exam-specific recruitment syllabus mapping.
- Keep folk-deity-only material in its existing separate concepts; this preflight targets saints and sects only.

## Source locator map for the first draft pass

| Saint / topic | RBSE printed-page locator | Candidate themes supported by the chapter |
|---|---:|---|
| Dhanna | 40 | Dhuwa (Tonk), Ramanand, Nirguna devotion, household bhakti and rejection of ostentatious ritualism |
| Pipa | 40–41 | Gagron, Ramanand, renunciation, Ahu–Kalisindh confluence, manuscripts, equality and bhakti |
| Jambhoji | 41 | Vishnoi sect, Pipasar, Samarathal, 29 principles, animal/tree protection, texts and Mukam |
| Jasnathji | 42 | Jasnathi sect, Katariasar, Gorakhmalia, teachings/collections and samadhi |
| Laldas | 42 | Laldasi sect, Dholidub–Mewat, Gadan Chishti, moral purity, syncretic teaching and *Laldas ki Chetavniyan* |
| Saint Haridas | 42 | Niranjani sect, Kapdod–Didwana, Hari Singh Sankhla, Nirguna bhakti, “Alakh Niranjan” and texts |
| Dadudayal | 42–43 | Sambhar, Amer, Naraina, Dadu Khol, teachings, *Daduji ki Vaani*, reform and disciples |
| Mirabai | 43 | Kudki–Merta, Bhojraj, Giridhar Gopal, Dakor, padavlis and madhur bhakti |
| Ranabai | 44 | Harnawa, Chaturdas, Krishna devotion, “second Mira” epithet and samadhi/fair details |
| Mavji | 44 | Saabla, Nishkalank sect, Mahi–Som confluence, Beneshwar, five Chopadas and inclusive discipleship |
| Ram Charan | 44–45 | Sodha, Ram Kishan, Kripa Ramji, Shahpura, Anubhav Vaani, Ramsnehi sect and its branches |
| Maharshi Navalram | 45 | Harsolav, Naval sect, Kartaram/Ramanand tradition, Nirguna teaching, social reform and Jodhpur peeth |
| Sangliya Dhuni | 45–46 | Sangliya (Sikar), Sarvangi sect, Lakkardas, equality, monthly satsang and “Jai Saheb” |

The page locators above are drafting locators from the RBSE chapter text/footer numbering. On creation, every row must also retain the exact subsection/evidence phrase and official HTTPS source URL.

## Planned content and quality gates

Build a balanced first pass across all 13 named saints rather than producing many near-identical birth/death-date questions. Cover independently testable facts where the source supports them: identity and epithet; birthplace/region; guru or formative influence; sect and founder; teachings/principles; major writings; sacred centre/peeth/samadhi; fair or annual observance; prominent disciples/branches; and dated milestones. Aim for concise, natural Hindi Q→A, not copied English phrasing.

Before adding any candidate:
1. Re-read the current 1,315-record bundle and canonical CSV; reuse the existing concept ID and taxonomy only.
2. Check factual wording and date/era precision against the source. Keep CE and Vikram Samvat distinct; do not silently normalize conflicting dates or turn textbook claims into universal facts.
3. Check exact and normalized question-stem uniqueness against every existing candidate and within the new batch; manually inspect semantic near-duplicates.
4. Require a precise printed page plus section/evidence locator and the official source URL for each answer.
5. Keep every new record `NEEDS_REVIEW`; do not call it a PYQ, verified question, syllabus-approved item or live-database row.

## Resume instruction

**After Batch 26's visual review is signed off:** draft the first source-attributed Hindi candidate batch for this exact concept, add regression coverage for IDs/source/evidence/status/uniqueness and inventory snapshots, update the topic note + CSV + study index, then validate backend and Flutter CI on the exact main SHA. Until then, retain this file as preparation only and do not skip the Batch 26 review gate.
