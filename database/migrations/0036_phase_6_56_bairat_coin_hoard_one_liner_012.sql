-- Phase 6.56: append Bairat's review-pending coin-hoard one-liner.
-- The source is D. R. Sahni's primary excavation report (digitized scan),
-- “Silver Coins”, printed p. 21. Keep the record NEEDS_REVIEW.
BEGIN;

INSERT INTO question_bank_one_liners (
    one_liner_id, concept_id, question_text, answer_text, language_code,
    source_url, source_evidence, verification_status, importance_score,
    content_hash, reviewed_at
)
VALUES
  ('ch2_BRT-012', 'catalog.rajasthan_history_ancient_history_bairat', 'बैराठ के ऊपरी मंच पर स्थित मठ में मिले चाँदी के सिक्कों के भंडार में कुल कितने सिक्के थे?', 'कुल 36 सिक्के—8 पंच-चिह्नित और 28 यूनानी व हिंद-यूनानी सिक्के।', 'hi', 'https://www.discoveringbuddha.org/wp-content/uploads/2025/02/1910-Archaeological-Remains-And-Excavations-at-Bairat-DR-Sahni-1910.pdf', 'BRT-012 — S32 — D. R. Sahni, Archaeological Remains and Excavations at Bairat, “Silver Coins”, printed p. 21; ऊपरी मंच के मठ की बाहरी दीवार के निचले कोर्स में उत्तर से चौथे कक्ष के पीछे छोटे मृद्भांड पात्र में कुल 36 चाँदी के सिक्के मिले: 8 पंच-चिह्नित सिक्के कपड़े में लिपटे थे और 28 यूनानी/हिंद-यूनानी सिक्के पात्र में खुले रखे थे। मूल उत्खनन रिपोर्ट की digitized scan third-party host पर उपलब्ध है; स्वतंत्र समीक्षा लंबित।', 'NEEDS_REVIEW', 0.80, '4aad5695a4063fd1a3825357a9971d898f2d155e34c03e25105ec35ed97400b6', NULL)
ON CONFLICT DO NOTHING;

COMMIT;
