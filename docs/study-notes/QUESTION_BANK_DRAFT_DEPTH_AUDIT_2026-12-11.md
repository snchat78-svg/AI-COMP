# Rajasthan offline question-bank draft-depth audit

**Audit date:** 2026-12-11  
**Audited main code/data head:** `f8b5692416a8c25882530a8b0cba9efcc5e73a82`  
**Status:** read-only data and taxonomy audit; no question text, source, asset, CSV row or review status was modified.  
**Important:** all listed rows are offline Git drafts with `NEEDS_REVIEW`; they are not verified questions, confirmed PYQs or live-database counts.

## 1. Three-asset bundle integrity

| Bundled asset | Rows |
|---|---:|
| Chapter 2 ancient-site drafts | 399 |
| History parallel/dynasty drafts | 156 |
| Rajasthan parallel-subject drafts | 760 |
| **Total** | **1,315** |

The audit checked all 1,315 rows:
- 1,315 unique one-liner IDs; no duplicate IDs.
- All 1,315 are Hindi (`hi`), `NEEDS_REVIEW`, have non-empty question/answer/evidence and HTTPS source URLs.
- Five bundled Rajasthan subjects: History 555, Geography 164, Polity & Administration 201, Art & Culture 270, Economy 125.
- The offline Rajasthan catalogue contains 137 canonical concepts across 28 main topic groups and five subjects. It does not itself contain all 14 broad CET Graduation 2026 syllabus areas.

## 2. Direct concept depth (primary `concept_id`, not related references)

| Direct draft rows on a concept | Concepts |
|---|---:|
| 0 | 2 |
| 1–4 | 28 |
| 5–9 | 77 |
| 10–19 | 22 |
| 20+ | 8 |
| **Total** | **137** |

A direct concept-specific row is counted only when that row's own `concept_id` equals the canonical concept ID. A `related_concept_ids` cross-reference is not a substitute for a question that belongs to the concept.

### Zero direct rows

| Concept | Direct rows | Related-only reference | Meaning |
|---|---:|---:|---|
| संत एवं संप्रदाय | 0 | 0 | Completely unreferenced gap; existing Batch 27 preflight is ready, but insertion is gated by Batch 26 independent review. |
| चंबल नदी | 0 | 1 | A different river question points to Chambal as a related concept; no Chambal-specific question is bundled. The mobile local loader filters by exact `concept_id`, so related-only references do not appear as direct Chambal study notes. |

This explains the prior coverage summary: 136/137 concepts have *some* primary-or-related candidate reference, and संत एवं संप्रदाय is the sole unreferenced concept. The stricter direct-content count is 135/137, because Chambal has only a related reference.

### Concepts with fewer than five direct drafts

The baseline target in the coverage CSV is **five independently reviewed VERIFIED items per applicable concept**. The table below only measures the number of Git draft candidates; it does not mean a target is satisfied. All 1,315 remain NEEDS_REVIEW, and live DB counts were not queried.

| Subject | Main topic | Subtopic | Direct drafts |
|---|---|---|---:|
| राजस्थान कला एवं संस्कृति | भाषा, जनजातियाँ एवं परंपराएँ | संत एवं संप्रदाय | 0 |
| राजस्थान भूगोल | नदियाँ एवं अपवाह तंत्र | चंबल नदी | 0 |
| राजस्थान अर्थव्यवस्था | कृषि एवं पशुपालन | पशुपालन | 1 |
| राजस्थान अर्थव्यवस्था | खनिज एवं उद्योग | औद्योगिक क्षेत्र | 1 |
| राजस्थान अर्थव्यवस्था | ऊर्जा एवं आधारभूत संरचना | सौर ऊर्जा | 1 |
| राजस्थान अर्थव्यवस्था | ऊर्जा एवं आधारभूत संरचना | पवन ऊर्जा | 1 |
| राजस्थान अर्थव्यवस्था | पर्यटन एवं सेवाएँ | विरासत पर्यटन | 1 |
| राजस्थान भूगोल | स्थिति एवं भौतिक स्वरूप | स्थिति एवं विस्तार | 1 |
| राजस्थान भूगोल | स्थिति एवं भौतिक स्वरूप | अरावली पर्वतमाला | 1 |
| राजस्थान भूगोल | स्थिति एवं भौतिक स्वरूप | पूर्वी मैदानी प्रदेश | 1 |
| राजस्थान भूगोल | जलवायु एवं पर्यावरण | वर्षा | 1 |
| राजस्थान अर्थव्यवस्था | ऊर्जा एवं आधारभूत संरचना | विद्युत परियोजनाएँ | 2 |
| राजस्थान इतिहास | प्रमुख राजवंश | गुहिल एवं सिसोदिया वंश | 2 |
| राजस्थान इतिहास | प्रमुख राजवंश | चौहान वंश | 2 |
| राजस्थान कला एवं संस्कृति | भाषा, जनजातियाँ एवं परंपराएँ | भील जनजाति | 2 |
| राजस्थान कला एवं संस्कृति | भाषा, जनजातियाँ एवं परंपराएँ | मीणा जनजाति | 2 |
| राजस्थान कला एवं संस्कृति | भाषा, जनजातियाँ एवं परंपराएँ | गरासिया जनजाति | 2 |
| राजस्थान भूगोल | नदियाँ एवं अपवाह तंत्र | लूणी नदी | 2 |
| राजस्थान भूगोल | नदियाँ एवं अपवाह तंत्र | बनास नदी | 2 |
| राजस्थान भूगोल | जलवायु एवं पर्यावरण | जलवायु प्रदेश | 2 |
| राजस्थान भूगोल | कृषि एवं संसाधन | सिंचाई | 2 |
| राजस्थान राजव्यवस्था एवं प्रशासन | राज्य सरकार | राजस्थान उच्च न्यायालय | 2 |
| राजस्थान राजव्यवस्था एवं प्रशासन | राजस्थान के राज्य स्तरीय संस्थान | राज्य वित्त आयोग | 2 |
| राजस्थान कला एवं संस्कृति | मेले एवं त्योहार | पुष्कर मेला | 3 |
| राजस्थान भूगोल | स्थिति एवं भौतिक स्वरूप | थार मरुस्थल | 3 |
| राजस्थान अर्थव्यवस्था | कृषि एवं पशुपालन | कृषि के प्रतिरूप | 4 |
| राजस्थान अर्थव्यवस्था | खनिज एवं उद्योग | खनन अर्थव्यवस्था | 4 |
| राजस्थान अर्थव्यवस्था | खनिज एवं उद्योग | सीमेंट उद्योग | 4 |
| राजस्थान भूगोल | नदियाँ एवं अपवाह तंत्र | माही नदी | 4 |
| राजस्थान भूगोल | नदियाँ एवं अपवाह तंत्र | आंतरिक अपवाह | 4 |

## 3. CET Graduation 2026 scope vs current offline candidate bundle

The provisional 14-area syllabus preflight is not an official approved mapping. Compared with the current **offline asset** snapshot, there is source-backed Rajasthan content in five broad Rajasthan subject families, but there are no offline question-draft assets yet for India-specific History/Geography/Economy, Science & Technology, Reasoning & Mathematics, Current Affairs & Civic Duties, Public Health, Computer Knowledge, General Hindi or General English. Some of these broad exam areas have a Rajasthan sub-part that is already represented in the five bundled subjects; this is partial overlap, not full area coverage.

Do not show a named CET profile as mapped/ready until the official RSSB advertisement bytes, SHA-256, full syllabus inventory and independent concept-applicability review are completed.

## 4. Updated sequence for future content batches

1. Complete the Batch 26 printed-page visual review and independent reviewer/completeness sign-off. Until that gate is cleared, do not insert Batch 27.
2. After sign-off, insert the already-prepared Batch 27 candidates for the existing **संत एवं संप्रदाय** concept; do not create a new concept ID.
3. Then prepare direct, topic-specific Chambal River candidates under the existing concept; do not count the related-reference row as direct content.
4. Expand the remaining 28 concepts with 1–4 direct rows, using the existing official/source-attributed authoring rules and duplicate checks.
5. For all drafts, preserve NEEDS_REVIEW until independent review. The five-VERIFIED baseline requires actual review and accepted records, not just candidate quantity.

## 5. Parallel mobile loader finding

At the audited main head, all three JSON assets were included in `pubspec.yaml`, and tests inspected the 760/156 parallel assets, but `LocalQuestionBankDrafts.loadForConcept()` read only the Chapter 2 asset (399 rows). The implementation follow-up in commit `f8b5692416a8c25882530a8b0cba9efcc5e73a82` changes the shared local loader to read all three assets and adds a topic-screen regression for `RAC-DRESS-001`. Exact-head Flutter/backend CI must pass before calling that integration validated.



## 2026-12-11 — Mobile display follow-up

The source-data audit remains read-only. The mobile loader implementation in [f8b5692](https://github.com/snchat78-svg/AI-COMP/commit/f8b5692416a8c25882530a8b0cba9efcc5e73a82) now reads all three previously bundled assets instead of Chapter 2 alone; [16a2e74](https://github.com/snchat78-svg/AI-COMP/commit/16a2e74573039ef749d5bbc042dc6df3ffd40211) adjusts the widget regression to test the rendering lane separately from real asset loading. All candidates remain NEEDS_REVIEW.


## 2026-12-11 — All-assets loader exact-head CI

Loader commit 16a2e74573039ef749d5bbc042dc6df3ffd40211 passed backend 727 tests/14 warnings + API container build and Flutter analysis, all mobile tests, release CI APK build, verification and upload. Artifact 16503727313; archive SHA-256 `e81dc5241e86c237ba8c8422e67049ee759b867429d99e0f25f2f26474cf5ffd`. The APK is not production-signed. The underlying draft-depth counts and review states have not changed.
