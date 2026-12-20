-- Phase 6.57: canonical concepts for the uploaded RPSC previous-paper candidate set.
-- This migration seeds taxonomy only. It does NOT verify or publish any candidate question,
-- match a provisional model key to a final key, or change Previous Exam eligibility.
BEGIN;

INSERT INTO concepts (concept_id, label, subject, topic, subtopic)
VALUES
    ('catalog.rajasthan_art_and_culture_folk_dance_and_music_dhol_dance_and_communities', 'ढोल नृत्य एवं संबंधित समुदाय', 'राजस्थान कला एवं संस्कृति', 'लोक नृत्य एवं संगीत', 'ढोल नृत्य एवं संबंधित समुदाय'),
    ('catalog.rajasthan_art_and_culture_fairs_and_festivals_festivals_and_calendar', 'प्रमुख त्योहार एवं पंचांग', 'राजस्थान कला एवं संस्कृति', 'मेले एवं त्योहार', 'प्रमुख त्योहार एवं पंचांग'),
    ('catalog.rajasthan_art_and_culture_education_and_literature_personalities_and_literary_contributions', 'प्रमुख साहित्यकार एवं साहित्यिक योगदान', 'राजस्थान कला एवं संस्कृति', 'शिक्षा एवं साहित्य', 'प्रमुख साहित्यकार एवं साहित्यिक योगदान'),
    ('catalog.rajasthan_environment_shared_resources_and_conservation', 'साझा संसाधन एवं पर्यावरण संरक्षण', 'राजस्थान भूगोल', 'जलवायु एवं पर्यावरण', 'साझा संसाधन एवं पर्यावरण संरक्षण'),
    ('catalog.rajasthan_current_affairs_sports_and_athletics', 'खेल प्रतियोगिताएँ एवं एथलेटिक्स', 'राजस्थान समसामयिकी', 'खेल एवं युवा', 'खेल प्रतियोगिताएँ एवं एथलेटिक्स'),
    ('catalog.indian_current_affairs_defence_research_and_institutional_collaboration', 'रक्षा अनुसंधान एवं संस्थागत सहयोग', 'भारतीय समसामयिकी', 'रक्षा एवं विज्ञान', 'रक्षा अनुसंधान एवं संस्थागत सहयोग'),
    ('catalog.rajasthan_current_affairs_awards_and_honours', 'पुरस्कार एवं सम्मान', 'राजस्थान समसामयिकी', 'पुरस्कार एवं सम्मान', 'पुरस्कार एवं सम्मान'),
    ('catalog.indian_geography_physical_geography_oceanic_trenches', 'महासागरीय गर्त एवं महासागरीय स्थलाकृति', 'भारतीय भूगोल', 'भौतिक भूगोल', 'महासागरीय गर्त एवं महासागरीय स्थलाकृति'),
    ('catalog.indian_economy_service_sector', 'सेवा क्षेत्र एवं सेवा उप-क्षेत्र', 'भारतीय अर्थव्यवस्था', 'आर्थिक क्षेत्र', 'सेवा क्षेत्र एवं सेवा उप-क्षेत्र'),
    ('catalog.indian_geography_physical_geography_atmospheric_pressure_belts', 'वायुदाब पेटियाँ', 'भारतीय भूगोल', 'भौतिक भूगोल', 'वायुदाब पेटियाँ'),
    ('catalog.indian_geography_climate_and_drainage_local_storms_and_winds', 'स्थानीय आँधियाँ एवं मौसमी पवनें', 'भारतीय भूगोल', 'जलवायु एवं अपवाह', 'स्थानीय आँधियाँ एवं मौसमी पवनें'),
    ('catalog.indian_economy_global_trade_and_merchandise_exports', 'वैश्विक व्यापार एवं वस्तु निर्यात', 'भारतीय अर्थव्यवस्था', 'विदेश व्यापार', 'वैश्विक व्यापार एवं वस्तु निर्यात'),
    ('catalog.international_relations_foreign_policy_and_panchsheel', 'विदेश नीति एवं पंचशील सिद्धांत', 'अंतरराष्ट्रीय संबंध', 'विदेश नीति', 'विदेश नीति एवं पंचशील सिद्धांत'),
    ('catalog.international_relations_international_organizations', 'अंतरराष्ट्रीय संगठन', 'अंतरराष्ट्रीय संबंध', 'अंतरराष्ट्रीय संगठन', 'अंतरराष्ट्रीय संगठन'),
    ('catalog.education_psychology_nature_and_scope', 'शिक्षा मनोविज्ञान की प्रकृति एवं विशेषताएँ', 'शिक्षा मनोविज्ञान', 'स्वरूप एवं आधार', 'शिक्षा मनोविज्ञान की प्रकृति एवं विशेषताएँ'),
    ('catalog.education_psychology_role_in_teaching_learning', 'शिक्षण-अधिगम में शिक्षा मनोविज्ञान की भूमिका', 'शिक्षा मनोविज्ञान', 'शिक्षण-अधिगम प्रक्रिया', 'शिक्षण-अधिगम में शिक्षा मनोविज्ञान की भूमिका'),
    ('catalog.education_psychology_developmental_psychology', 'विकासात्मक मनोविज्ञान', 'शिक्षा मनोविज्ञान', 'विकास एवं वृद्धि', 'विकासात्मक मनोविज्ञान'),
    ('catalog.education_psychology_learning_theories', 'अधिगम के सिद्धांत', 'शिक्षा मनोविज्ञान', 'अधिगम', 'अधिगम के सिद्धांत'),
    ('catalog.education_psychology_personality_and_assessment', 'व्यक्तित्व एवं व्यक्तित्व मापन', 'शिक्षा मनोविज्ञान', 'व्यक्तित्व', 'व्यक्तित्व एवं व्यक्तित्व मापन'),
    ('catalog.education_psychology_intelligence_and_individual_differences', 'बुद्धि एवं वैयक्तिक भिन्नताएँ', 'शिक्षा मनोविज्ञान', 'बुद्धि एवं वैयक्तिक भिन्नताएँ', 'बुद्धि एवं वैयक्तिक भिन्नताएँ'),
    ('catalog.education_psychology_creativity', 'सृजनात्मकता', 'शिक्षा मनोविज्ञान', 'सृजनात्मकता', 'सृजनात्मकता'),
    ('catalog.education_psychology_emotional_intelligence', 'संवेगात्मक बुद्धिमत्ता', 'शिक्षा मनोविज्ञान', 'संवेग एवं भावनाएँ', 'संवेगात्मक बुद्धिमत्ता'),
    ('catalog.education_psychology_motivation', 'अभिप्रेरणा', 'शिक्षा मनोविज्ञान', 'अभिप्रेरणा', 'अभिप्रेरणा'),
    ('catalog.education_psychology_21st_century_skills', '21वीं सदी के कौशल', 'शिक्षा मनोविज्ञान', 'जीवन एवं करियर कौशल', '21वीं सदी के कौशल'),
    ('catalog.education_psychology_inclusive_education', 'समावेशी शिक्षा', 'शिक्षा मनोविज्ञान', 'समावेशी शिक्षा', 'समावेशी शिक्षा'),
    ('catalog.rajasthan_geography_rivers_and_drainage_rivers_and_tributaries', 'राजस्थान की नदियाँ एवं सहायक नदियाँ', 'राजस्थान भूगोल', 'नदियाँ एवं अपवाह तंत्र', 'राजस्थान की नदियाँ एवं सहायक नदियाँ'),
    ('catalog.rajasthan_art_and_culture_tourism_and_important_places_district_wise_tourist_places', 'जिलावार पर्यटन स्थल एवं संग्रहालय', 'राजस्थान कला एवं संस्कृति', 'महत्वपूर्ण पर्यटन स्थल', 'जिलावार पर्यटन स्थल एवं संग्रहालय'),
    ('catalog.rajasthan_history_princely_states_and_constituent_assembly', 'रियासतें एवं संविधान सभा में प्रतिनिधित्व', 'राजस्थान इतिहास', 'राजपूताना की रियासतें', 'रियासतें एवं संविधान सभा में प्रतिनिधित्व'),
    ('catalog.hindi_usage_and_literature_punctuation_marks', 'विराम-चिह्न', 'हिन्दी', 'भाषा प्रयोग एवं साहित्य', 'विराम-चिह्न'),
    ('catalog.hindi_grammar_avyay', 'अव्यय एवं उसके भेद', 'हिन्दी', 'व्याकरण', 'अव्यय एवं उसके भेद'),
    ('catalog.hindi_vocabulary_technical_terminology', 'पारिभाषिक शब्दावली', 'हिन्दी', 'शब्द भंडार', 'पारिभाषिक शब्दावली'),
    ('catalog.english_grammar_determiners', 'Determiners', 'अंग्रेज़ी', 'व्याकरण', 'Determiners')
ON CONFLICT (concept_id) DO UPDATE SET
    label = EXCLUDED.label,
    subject = EXCLUDED.subject,
    topic = EXCLUDED.topic,
    subtopic = EXCLUDED.subtopic;

COMMIT;
