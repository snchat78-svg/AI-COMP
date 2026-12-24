#!/usr/bin/env python3
"""Restore and execute the audited SR-19..SR-25 Hindi builder implementation with verified payload segments."""
import base64
import gzip
import hashlib
import runpy
from pathlib import Path

root = Path(__file__).resolve().parents[1]
payload_dir = root / "scripts" / "sr19_sr25_payload"
encoded = "".join((payload_dir / f"part{i}.b64").read_text(encoding="ascii").strip() for i in range(8))
compressed = base64.b64decode(encoded, validate=True)
expected_sha256 = "3ad6c17b17875b5e36926b4167a3ce5d4fd9428dcbc7faa6206edeab7c978b6b"
actual_sha256 = hashlib.sha256(compressed).hexdigest()
if actual_sha256 != expected_sha256:
    raise SystemExit(f"Builder payload integrity failure: {actual_sha256}")
implementation = Path(__file__).with_name("build_sr19_sr25_previous_paper_candidates_impl.py")
implementation.write_bytes(gzip.decompress(compressed))
source = implementation.read_text(encoding="utf-8")
marker = "    last=None\n    for attempt in range(5):"
fallback = (
    "    if re.fullmatch(r'\\d+(?:[.,]\\d+)?(?:%|‰)?', text): return text\n"
    "    if re.fullmatch(r'[A-Da-d]', text): return text.upper()\n"
    "    if re.fullmatch(r'[A-Z]{1,5}', text): return text\n"
    "    if re.fullmatch(r'[A-D0-9,\\s./+\\-]+', text): return text\n"
    "    if re.fullmatch(r'\\d+[A-Za-z]{1,3}|[A-Za-z]{1,3}\\d+[A-Za-z0-9]*', text): return text\n"
    + marker
)
if marker not in source:
    raise SystemExit("Hindi translation fallback insertion point not found")
source = source.replace(marker, fallback, 1)

# Add one properly named catch-all history subtopic before taxonomy initialization.
tax_marker = "    taxonomy.ensure_taxonomy()"
tax_patch = """    taxonomy.NEW_TAXONOMY.setdefault("भारत सामान्य अध्ययन", {}).setdefault(
        "भारत का इतिहास एवं राष्ट्रीय आंदोलन", []
    ).append(("इतिहास के विविध विषय एवं कालक्रम", "indian_history_general_topics_and_chronology"))
    taxonomy.NEW_TAXONOMY.setdefault("राजस्थान इतिहास", {}).setdefault(
        "राजस्थान इतिहास के विविध विषय", []
    ).append(("विविध ऐतिहासिक तथ्य एवं संदर्भ", "rajasthan_history_general_topics_and_events"))
"""
if tax_marker not in source:
    raise SystemExit("Taxonomy insertion point not found")
source = source.replace(tax_marker, tax_patch + tax_marker, 1)

# Add targeted, deterministic mappings for common Rajasthan/Indian GS, PR and pedagogy concepts.
classify_marker = "    if sid in ('sr24','sr25'):\\n"
classify_patch = r'''    def M(subject, topic, subtopic, suffix):
        return (subject, topic, subtopic, 'catalog.' + suffix)

    # Rajasthan arts, society and administration.
    if re.search(r'साहिबराम|आदमकद चित्र|चित्रकार|चित्रशैली|फड़ चित्र|मांडणा|भित्तिचित्र', s):
        return M("राजस्थान कला एवं संस्कृति", "चित्रकला एवं हस्तशिल्प", "अन्य राजस्थानी चित्रशैलियाँ", "rajasthan_art_and_culture_painting_and_handicrafts_other_painting_styles")
    if re.search(r'कांठल उत्सव|कांठल|गधा मेला|मेला|महोत्सव|उत्सव|तीज|गणगौर', s):
        return M("राजस्थान कला एवं संस्कृति", "मेले एवं त्योहार", "अन्य प्रमुख मेले", "rajasthan_art_and_culture_fairs_and_festivals_other_major_fairs")
    if re.search(r'ख्याल|लोकनाट्य|लोक नाट्य|रम्मत|गवरी|तमाशा|नौटंकी', s):
        return M("राजस्थान कला एवं संस्कृति", "लोक नृत्य एवं संगीत", "लोक नाट्य", "rajasthan_art_and_culture_folk_dance_and_music_folk_theatre")
    if re.search(r'मृत्यु संस्कार|अंतिम संस्कार|मरणोपरांत|जन्म संस्कार|विवाह संस्कार|विवाह की रस्म|वधू|वर पक्ष|रस्म|लोक-संस्कार|सुरीति', s):
        return M("राजस्थान कला एवं संस्कृति", "सामाजिक जीवन एवं परंपराएँ", "सुरीतियाँ एवं लोक-संस्कार", "rajasthan_art_and_culture_social_life_suriiti_and_positive_customs")
    if re.search(r'परिवार व्यवस्था|संयुक्त परिवार|पितृसत्त|मातृसत्त|कुटुम्ब', s):
        return M("राजस्थान कला एवं संस्कृति", "सामाजिक जीवन एवं परंपराएँ", "परिवार व्यवस्था", "rajasthan_art_and_culture_social_life_family_system")
    if re.search(r'पगड़ी|वेशभूषा|पोशाक|आभूषण|कंठी|बोरला|राखड़ी|नथ|आड़', s):
        return M("राजस्थान कला एवं संस्कृति", "भाषा, जनजातियाँ एवं परंपराएँ", "पारंपरिक वेशभूषा एवं आभूषण", "rajasthan_art_and_culture_language_tribes_and_traditions_traditional_dress_and_ornaments")
    if re.search(r'राजस्थान.*(विधानसभा|विधान सभा|विधानमंडल)|विधानसभा.*राजस्थान|राज्य विधानमंडल', s):
        return M("राजस्थान राजव्यवस्था एवं प्रशासन", "राज्य सरकार", "राज्य विधानमंडल", "rajasthan_polity_and_administration_state_government_state_legislature")
    if re.search(r'राजस्थान.*मुख्यमंत्री|मुख्यमंत्री.*राजस्थान|मुख्य सचिव|राजस्थान के राज्यपाल|राज्यपाल.*राजस्थान', s):
        return M("राजस्थान राजव्यवस्था एवं प्रशासन", "राज्य सरकार", "मुख्यमंत्री एवं मंत्रिपरिषद", "rajasthan_polity_and_administration_state_government_chief_minister_and_council_of_ministers")
    if re.search(r'राज्य मानवाधिकार आयोग|मानवाधिकार आयोग.*राजस्थान', s):
        return M("राजस्थान राजव्यवस्था एवं प्रशासन", "संवैधानिक एवं वैधानिक निकाय", "राज्य मानवाधिकार आयोग", "rajasthan_polity_and_administration_constitutional_and_statutory_bodies_state_human_rights_commission")
    if re.search(r'राजस्थान.*(पंचायत|जिला परिषद|पंचायत समिति)|पंचायती राज.*राजस्थान', s):
        return M("राजस्थान राजव्यवस्था एवं प्रशासन", "स्थानीय स्वशासन", "पंचायती राज", "rajasthan_polity_and_administration_local_self_government_panchayati_raj")
    if re.search(r'राजस्थान.*(नदी|झील|जलवायु|पवन|वर्षा|मृदा|पठार|मरुस्थल|अरावली)', s):
        return M("राजस्थान भूगोल", "नदियाँ एवं अपवाह तंत्र", "अपवाह बेसिन एवं नदी वर्गीकरण", "rajasthan_geography_rivers_and_drainage_river_basin_classification")
    if re.search(r'राजस्थान.*(कोयला|लिग्नाइट|खनिज|उद्योग|कारखाना|सीमेंट|वस्त्र|कृषि|फसल)', s):
        return M("राजस्थान अर्थव्यवस्था", "खनिज एवं उद्योग", "खनन अर्थव्यवस्था", "rajasthan_economy_minerals_and_industry_mining_economy")

    # Educational psychology and pedagogy in teacher examinations.
    if re.search(r'एरिक्सन|एरिकसन|पहचान बनाम पहचान भ्रम|मनोसामाजिक|किशोरावस्था.*पहचान', s):
        return M("शैक्षिक मनोविज्ञान", "अधिगम एवं विकास", "बाल विकास एवं विकासात्मक सिद्धांत", "educational_psychology_child_development")
    if re.search(r'पियाजे|पियाजे का|वायगोत्स्की|विगोत्स्की|सामाजिक निर्माणवाद|सामाजिक रचनावाद|संज्ञानात्मक विकास|आत्मसात|समायोजन|निकटस्थ विकास क्षेत्र', s):
        return M("शैक्षिक मनोविज्ञान", "अधिगम एवं विकास", "अधिगम सिद्धांत एवं रचनावाद", "educational_psychology_learning_theories")
    if re.search(r'ऑलपोर्ट|आलपोर्ट|कैटेल|कैटल|व्यक्तित्व.*सिद्धांत|व्यक्तित्व.*गुण|trait theory', s):
        return M("शैक्षिक मनोविज्ञान", "बुद्धि, सृजनात्मकता एवं व्यक्तित्व", "व्यक्तित्व एवं व्यक्तित्व सिद्धांत", "educational_psychology_personality")
    if re.search(r'बुद्धि|बहुबुद्धि|अभिक्षमता|मानसिक आयु|बुद्धिलब्धि|आईक्यू|iq', s):
        return M("शैक्षिक मनोविज्ञान", "बुद्धि, सृजनात्मकता एवं व्यक्तित्व", "बुद्धि एवं बहुबुद्धि सिद्धांत", "educational_psychology_intelligence")
    if re.search(r'अनुबंधन|पावलॉव|स्किनर|थॉर्नडाइक|प्रबलन|शास्त्रीय अनुबंधन|क्रियाप्रसूत', s):
        return M("शैक्षिक मनोविज्ञान", "अधिगम एवं विकास", "अधिगम सिद्धांत एवं रचनावाद", "educational_psychology_learning_theories")
    if re.search(r'प्रेरणा|अभिप्रेरणा|मास्लो|आवश्यकता पदानुक्रम', s):
        return M("शैक्षिक मनोविज्ञान", "प्रेरणा, संवेग एवं नैतिक विकास", "प्रेरणा एवं अभिप्रेरक", "educational_psychology_motivation")
    if re.search(r'संवेग|भावनात्मक बुद्धि|भावात्मक बुद्धि', s):
        return M("शैक्षिक मनोविज्ञान", "प्रेरणा, संवेग एवं नैतिक विकास", "संवेग एवं संवेगात्मक बुद्धिमत्ता", "educational_psychology_emotions")

    # Public relations, communication and media.
    if sid == 'sr20' and re.search(r'पत्रकार|समाचार|समाचार एजेंसी|प्रेस|मीडिया|संचार|जनसंपर्क|जनसम्पर्क|विज्ञापन|रेडियो|दूरदर्शन|टेलीविजन|प्रसार भारती|पेड न्यूज|paid news|scoop|editorial|news|broadcast|audience research|micro.?blog|social media|press council', s):
        suffix, sub = "public_relations_mass_communication_media", "मास कम्युनिकेशन एवं मीडिया"
        if re.search(r'पत्रकार|समाचार|एजेंसी|संपादकीय|लेखन|scoop|editorial|news', s):
            suffix, sub = "public_relations_journalism_news_writing", "पत्रकारिता, समाचार एवं लेखन"
        elif re.search(r'विज्ञापन|campaign|जनमत|प्रचार', s):
            suffix, sub = "public_relations_advertising_campaigns", "विज्ञापन, अभियान एवं जनमत"
        elif re.search(r'कानून|अधिनियम|नैतिकता|प्रेस परिषद|press council|ethics', s):
            suffix, sub = "public_relations_media_law_ethics", "मीडिया कानून, नैतिकता एवं संगठन"
        else:
            suffix, sub = "public_relations_fundamentals", "जनसंपर्क के सिद्धांत एवं कार्य"
        return M("जनसंपर्क एवं पत्रकारिता", "जनसंपर्क एवं संचार", sub, suffix)

    # Indian science, health, information technology and environment.
    if re.search(r'किडनी|गुर्दा|मोतियाबिंद|नेत्र|रक्त|हृदय|हार्मोन|प्रतिरक्षा|विटामिन|रोग|जीवाणु|विषाणु|पोषण|प्रोटीन|मस्तिष्क|न्यूरॉन|क्लोरोफिल|ऊतक|कोशिका', s):
        return M("भारत सामान्य अध्ययन", "विज्ञान एवं प्रौद्योगिकी", "जीव विज्ञान एवं स्वास्थ्य", "indian_science_biology_health")
    if re.search(r'उपग्रह|इसरो|अंतरिक्ष|रॉकेट|चंद्रयान|मंगलयान|डॉकिंग|रोबोट|नैनो|आईओटी|इंटरनेट ऑफ थिंग्स|सेमीकंडक्टर|कंप्यूटर|साइबर|वेबसाइट|यूआरएल|ब्रॉडबैंड|स्पैम|फायरवॉल|डेटा सुरक्षा', s):
        return M("भारत सामान्य अध्ययन", "विज्ञान एवं प्रौद्योगिकी", "अंतरिक्ष, रक्षा एवं प्रौद्योगिकी", "indian_science_defence_technology")
    if re.search(r'दाब|ऊष्मा|विद्युत|चुंबक|लेज़र|प्रकाश|तरंग|आवृत्ति|परमाणु|अणु|रासायनिक|अम्ल|क्षार|धातु|मिश्रधातु|नाइट्रोजन|ऑक्सीजन|कार्बन', s):
        return M("भारत सामान्य अध्ययन", "विज्ञान एवं प्रौद्योगिकी", "भौतिक एवं रासायनिक विज्ञान", "indian_science_physical_chemical")
    if re.search(r'जैव विविधता|जैव-विविधता|जलवायु परिवर्तन|ग्रीनहाउस|ओजोन|प्रदूषण|पर्यावरण|कार्बन उत्सर्जन|वन संरक्षण|रामसर', s):
        return M("भारत सामान्य अध्ययन", "पर्यावरण एवं जैव-विविधता", "पर्यावरण कानून, जलवायु एवं प्रदूषण", "indian_environment_laws_climate")

    # Indian polity, geography, economy, international relations and history.
    if re.search(r'संविधान|अनुच्छेद|राष्ट्रपति|उपराष्ट्रपति|प्रधानमंत्री|संसद|लोकसभा|राज्यसभा|सर्वोच्च न्यायालय|उच्च न्यायालय|निर्वाचन आयोग|निर्वाचन|मतदाता|जनप्रतिनिधित्व अधिनियम|मौलिक अधिकार|मौलिक कर्तव्य|नीति निदेशक|संशोधन अधिनियम|न्यायपालिका|अधिनियम,? 19', s):
        return M("भारत सामान्य अध्ययन", "भारत की राजव्यवस्था एवं संविधान", "संविधान एवं संवैधानिक प्रावधान", "indian_polity_constitution")
    if re.search(r'संयुक्त राष्ट्र|यूएनओ|unodf|शांति सेना|शांति मिशन|संधि|समझौता|कूटनीति|विदेश नीति|भूटान|नेपाल|श्रीलंका|म्यांमार|पाकिस्तान|बांग्लादेश|सोवियत|रूस के साथ|भारत-रूस|भारत-चीन', s):
        return M("भारत सामान्य अध्ययन", "अंतरराष्ट्रीय संबंध", "भारत के पड़ोसी देशों से संबंध", "international_relations_foreign_policy_and_panchsheel")
    if re.search(r'विश्व बैंक|आईएमएफ|मुद्रास्फीति|बजट|राजकोषीय|मौद्रिक नीति|कर|जीएसटी|निर्यात|आयात|व्यापार|एफआईसीसीआई|उद्योग|निवेश|बाजार|बैंकिंग|वित्तीय|पूंजी निर्माण|रोजगार', s):
        return M("भारत सामान्य अध्ययन", "भारतीय अर्थव्यवस्था एवं कृषि", "राष्ट्रीय अर्थव्यवस्था, बजट एवं वित्त", "indian_economy_budget")
    if re.search(r'द्वीप|महासागर|समुद्र|अक्षांश|देशांतर|अक्षांश|पवन|मानसून|जलवायु|भौतिक भूगोल|पर्वत|पठार|मैदान|तट|नदी|झील|मरुस्थल|भू-आकृति|महाद्वीप|भूकंप|ज्वालामुखी', s):
        return M("भारत सामान्य अध्ययन", "भारत का भूगोल एवं जनसंख्या", "भौतिक भूगोल, पर्वत एवं तटीय स्थलरूप", "indian_geography_physical")
    if re.search(r'जनगणना|जनसंख्या|साक्षरता|लिंगानुपात|जनसंख्या घनत्व|जनसांख्यिकी', s):
        return M("भारत सामान्य अध्ययन", "भारत का भूगोल एवं जनसंख्या", "जनसंख्या एवं जनगणना", "indian_geography_population")
    if re.search(r'कृषि|फसल|हरित क्रांति|खाद्यान्न|सिंचाई|मृदा|मिट्टी|गेहूं|चावल|धान|कपास|दलहन|तिलहन', s):
        return M("भारत सामान्य अध्ययन", "भारतीय अर्थव्यवस्था एवं कृषि", "कृषि, फसल एवं ग्रामीण योजनाएँ", "indian_economy_agriculture")
    if re.search(r'खेल|फुटबॉल|क्रिकेट|हॉकी|ओलंपिक|ओलम्पिक|एएफसी|विश्व कप|टूर्नामेंट|खिलाड़ी|पुरस्कार|सम्मान', s):
        return M("भारत सामान्य अध्ययन", "समसामयिक घटनाएँ एवं विविध", "खेल, पुरस्कार एवं समसामयिकी", "indian_current_affairs_sports_awards")
    if re.search(r'गांधी|नेहरू|सुभाष|कांग्रेस|असहयोग|सविनय अवज्ञा|भारत छोड़ो|क्रांतिकारी|वायसराय|कंपनी शासन|1857|स्वतंत्रता आंदोलन|जलियांवाला|मिंटो|मॉर्ले|साइमन आयोग', s):
        return M("भारत सामान्य अध्ययन", "भारत का इतिहास एवं राष्ट्रीय आंदोलन", "आधुनिक भारत एवं राष्ट्रीय आंदोलन", "indian_history_modern_national_movement")
    if re.search(r'मौर्य|गुप्त|हड़प्पा|हड़प्पा|सिंधु|वेद|बौद्ध|जैन|अशोक|चोल|पल्लव|राष्ट्रकूट|सातवाहन|मुगल|मुग़ल|अकबर|जहांगीर|जहाँगीर|औरंगजेब|दिल्ली सल्तनत|सुल्तान|विजयनगर|बहमनी', s):
        return M("भारत सामान्य अध्ययन", "भारत का इतिहास एवं राष्ट्रीय आंदोलन", "प्राचीन एवं मध्यकालीन भारत", "indian_history_ancient_medieval")
    if re.search(r'इतिहास|सभ्यता|संस्कृति|कलाकृति|स्थापत्य|वास्तुकला|दर्शन|धर्म|साहित्य|पुरातत्व|अभिलेख|शिलालेख|प्रशस्ति', s):
        return M("भारत सामान्य अध्ययन", "भारत का इतिहास एवं राष्ट्रीय आंदोलन", "सामाजिक-सांस्कृतिक इतिहास", "indian_history_culture")

    # History papers need a history-specific destination, never a generic GS bucket.
    if sid in ('sr24','sr25'):
        return M("भारत सामान्य अध्ययन", "भारत का इतिहास एवं राष्ट्रीय आंदोलन", "इतिहास के विविध विषय एवं कालक्रम", "indian_history_general_topics_and_chronology")
'''
if classify_marker not in source:
    raise SystemExit("Classification insertion point not found")
source = source.replace(classify_marker, classify_patch + classify_marker, 1)

# Keep unmatched Rajasthan history questions in a history-specific topic.
old_rj = "            return taxonomy.map_question('other',qn,stem)"
new_rj = (
    "            mapped=taxonomy.map_question('other',qn,stem)\n"
    "            if mapped[2]=='सामान्य अध्ययन — अन्य':\n"
    "                return M('राजस्थान इतिहास','राजस्थान इतिहास के विविध विषय','विविध ऐतिहासिक तथ्य एवं संदर्भ','rajasthan_history_general_topics_and_events')\n"
    "            return mapped"
)
if old_rj not in source:
    raise SystemExit("History mapping fallback point not found")
source = source.replace(old_rj, new_rj, 1)
implementation.write_text(source, encoding="utf-8")
runpy.run_path(str(implementation), run_name="__main__")
