# Phase 2.2 official-source reachability audit — 2 December 2026

**Repository:** [snchat78-svg/AI-COMP](https://github.com/snchat78-svg/AI-COMP)  
**Exact main SHA audited:** `f66e7a5441b0696eb976ca5eb209e0ba5f140f16`  
**Audit type:** read-only review of scheduled GitHub Actions evidence. No source registry, database, production migration, secret, network, TLS, robots or source-admission setting was changed by this audit.

## 1. Official-source discovery and network preflight

[Official-source-research run #46702153637](https://github.com/snchat78-svg/AI-COMP/actions/runs/46702153637) ran on `main` at `2026-12-01T17:21:19Z`–`17:22:58Z`. The workflow synced 2 conducting bodies, 12 exams, 22 paper categories and 3 sources, then failed closed because no registered official source completed discovery.

The diagnostic preflight is explicitly marked `probes_are_diagnostic_only=true` and used a two-second connection timeout. Its recorded results were:

| Registered source | DNS | IPv4 TCP | IPv4 TLS | IPv6 TCP |
|---|---|---|---|---|
| `RSSB_OFFICIAL` — `rssb.rajasthan.gov.in` | OK | FAIL — `TimeoutError` | NOT_REACHED | NO_RECORDS |
| `RSSB_LEGACY_OFFICIAL` — `rsmssb.rajasthan.gov.in` | OK | FAIL — `TimeoutError` | NOT_REACHED | NO_RECORDS |
| `RPSC_OFFICIAL` — `rpsc.rajasthan.gov.in` | OK | FAIL — `TimeoutError` | NOT_REACHED | FAIL — `OSError` |

TLS was not reached on these official hosts because TCP connection establishment failed. This run therefore supplies no new TLS verdict for the legacy host; it does not erase the older certificate/renegotiation history.

### Fixed diagnostic controls

| Control host | DNS | IPv4 TCP/TLS | Interpretation |
|---|---|---|---|
| `example.com` | OK | PASS / PASS | General HTTPS egress worked over IPv4 |
| `recruitment.rajasthan.gov.in` | OK | PASS / PASS | This government control worked over IPv4 |
| `landrevenue.rajasthan.gov.in` | OK | FAIL / NOT_REACHED | TCP timeout |
| `jansoochna.rajasthan.gov.in` | OK | FAIL / NOT_REACHED | TCP timeout |
| `rajeduboard.rajasthan.gov.in` | OK | FAIL / NOT_REACHED | TCP timeout |
| `www.rsmssb.rajasthan.gov.in` | ERROR | NOT_TESTED | DNS lookup failed |

The mixed control results mean this is not evidence of a total outbound-network outage. They also do **not** prove that a specific official host blocks a particular shared IP or that the cause is a firewall, routing policy, origin outage or access rule. No such cause is inferred.

The official-source research summary reports `paper_candidates_persisted=0`. Registry metadata sync is not paper ingestion.

## 2. Downstream queue checks

Both downstream scheduled runs used the same exact main SHA:

- [Official paper processing #46723794075](https://github.com/snchat78-svg/AI-COMP/actions/runs/46723794075), `2026-12-01T19:13:13Z`: workflow conclusion SUCCESS, `question_candidates=0`, `failed=0`. This was an empty-queue no-op, not proof of document fetch/extraction.
- [Official answer-key verification #46746435793](https://github.com/snchat78-svg/AI-COMP/actions/runs/46746435793), `2026-12-01T21:13:23Z`: workflow conclusion SUCCESS, `selected_candidates=0`, `pairs_matched=0`, `failed=0`. This was an empty-queue no-op, not verified exam history.

No real paper bytes, document SHA-256, extracted question candidates, answer-key pairs or complete official exam syllabus were established by these runs.

## 3. Stale Phase 6.56 PR audit

[PR #129](https://github.com/snchat78-svg/AI-COMP/pull/129) remains open but is based on old main SHA `845776cd493838ace5f250cf278cd9588ffa31da`, has 30 commits, and is currently non-mergeable. Its proposed timestamp-based delta cursor and migration `0031_phase_6_56_question_bank_delta_cursor_index.sql` are superseded by current main:

- `src/ai_comp/api/question_bank_content_manifest.py` already uses the database-assigned `content_delta_revision` ordering and revision-v2 cursor.
- `apps/mobile/lib/data/question_bank_content_sync.dart` and the current Question Bank screen already contain the VERIFIED-only offline cache/sync path.
- Current main uses migration `0035_phase_6_56_question_bank_delta_cursor_index.sql`; migration `0031` is already the Ahar-Banas content migration.

Therefore PR #129 must not be rebased, merged or replayed over current main. It remains open pending maintainer closure; no duplicate delta/cache implementation was started.

## 4. Phase status and one next task

- **Phase 2.2:** BLOCKED — registered official source discovery still persists zero paper candidates.
- **Phase 6.56:** IN_PROGRESS — existing navigation, syllabus and offline-content code is not equivalent to official syllabus/source/live-data acceptance.
- **Phase 6.57:** PLANNED — do not start until Phase 6.56 gates pass.
- **Phase 6.58:** BLOCKED — real-data end-to-end proof is unavailable.

**Next task:** obtain an approved, reachable official HTTPS route for the existing source registry/crawler, then rerun the existing discovery workflow and require at least one real, provenance-preserving paper candidate with retrievable bytes and SHA-256 before invoking the existing processing and answer-key workflows. Keep certificate validation, robots/terms and reuse-rights checks intact. Do not use a proxy, alternate DNS, unsafe TLS, an unofficial mirror or a guessed source URL to force progress.

## Evidence links

- [Source research and diagnostic run #46702153637](https://github.com/snchat78-svg/AI-COMP/actions/runs/46702153637)
- [Paper processing run #46723794075](https://github.com/snchat78-svg/AI-COMP/actions/runs/46723794075)
- [Answer-key verification run #46746435793](https://github.com/snchat78-svg/AI-COMP/actions/runs/46746435793)
- [Current main source-delta implementation](https://github.com/snchat78-svg/AI-COMP/blob/main/src/ai_comp/api/question_bank_content_manifest.py)
- [Current main cache/sync implementation](https://github.com/snchat78-svg/AI-COMP/blob/main/apps/mobile/lib/data/question_bank_content_sync.dart)
- [Current main delta cursor migration 0035](https://github.com/snchat78-svg/AI-COMP/blob/main/database/migrations/0035_phase_6_56_question_bank_delta_cursor_index.sql)
