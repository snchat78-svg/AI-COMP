# SR-41 to SR-44 — local Previous Paper loader integration (2026-12-31)

| Source | Paper questions | Local review candidates | Officially deleted |
|---|---:|---:|---|
| SR-41 | 75 | 74 | Q75 |
| SR-42 | 75 | 72 | Q20, Q34, Q71 |
| SR-43 | 75 | 70 | Q7, Q13, Q30, Q42, Q71 |
| SR-44 | 75 | 73 | Q35, Q58 |
| **Total** | **300** | **289** | **11** |

The 11 existing assets are registered in Flutter pubspec and loaded from `LocalPreviousPaperCandidates.loadAll()`. Rows have supplied subject/topic/subtopic labels, Hindi stems and four Hindi options, answer, Hindi explanation, source page/URL and RPSC official-final-key status. English stems/options are retained only where present in the source: an asset audit confirms 213 of the 289 rows have four English options, while 76 have no English-option transcription (SR-41 Q26–Q30, 23 SR-43 rows, and 48 SR-44 rows). These source-language omissions are intentional; no English translations are fabricated.

Permanent `concept_id` remains empty, and each row retains its `SUBTOPIC_REVIEW_PENDING_SRxx` state. The app groups these using the pre-existing `local-review:` key derived from the supplied labels. This is local review grouping, not approved permanent taxonomy mapping. The canonical 5-subject/28-topic/137-concept Rajasthan hierarchy is unchanged.

All 289 remain `NEEDS_REVIEW`, `CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM`, and `live_database_write=false`. No DB writes, migrations, seeds, candidate promotion or Quiz/PYQ eligibility change occurred. A focused Flutter regression covers the integrated records and deletion ledger.

SR-40 and SR-45 raw OCR and rendered page extraction already exist, but cover-image review and official final-key matching remain. Preliminary OCR: SR-40 150 questions, General Studies Paper-I, Code II, booklet WEPO-32; SR-45 75 questions, General Studies-Coach, Code OD. No question candidates are claimed for them yet.

**Next:** authenticate both covers and official final keys, then transcribe SR-40 first and SR-45 second; keep unreadable items held rather than guessing.
