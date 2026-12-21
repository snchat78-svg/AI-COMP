from __future__ import annotations

import csv
import hashlib
import json
import re
import unicodedata
from pathlib import Path

BASE = Path("paper-extraction")
OUT = Path("docs/sources/manual-paper-intake")
OUT.mkdir(parents=True, exist_ok=True)

ASO_MODEL = "1,4,2,3,4,2,3,3,1,2,1,4,3,4,3,4,2,4,2,1,3,3,3,4,1,2,3,1,2,1,1,4,2,3,2,3,2,2,4,1,4,3,1,1,3,4,3,4,3,2,3,2,1,2,4,3,2,2,3,2,1,1,2,4,2,4,3,3,3,4,4,4,3,3,1,3,1,2,2,2,4,4,3,2,4,2,1,1,2,2,1,1,1,4,3,2,3,3,2,3"
VET_MODEL = "2,4,1,4,2,4,2,3,1,4,3,4,3,2,4,3,4,1,1,4,1,3,2,3,2,1,1,3,1,3,4,4,3,3,2,4,3,1,1,1,4,4,3,1,2,3,2,3,4,4,3,3,2,1,3,1,2,1,3,2,3,3,1,4,2,4,4,3,4,4,3,2,2,4,4,1,3,1,2,2,1,1,3,2,4,1,2,2,4,2,2,2,2,1,2,1,3,2,3,2,2,2,4,4,3,3,2,1,4,1,2,3,3,3,3,1,2,3,1,1,2,2,4,4,3,1,4,4,3,1,4,1,3,2,3,2,3,4,4,2,2,4,4,4,4,1,3,4,2,3"
SHALAKYA = "1,1,2,1,2,2,1,3,4,1,2,2,2,3,1,2,3,1,2,1,4,2,3,4,3,2,2,1,3,1,1,4,3,1,1,2,2,4,3,4,3,2,3,3,1,3,2,4,3,2,2,2,1,2,2,1,4,3,2,3,2,3,3,2,1,4,3,1,3,2,3,2,3,4,3,4,3,4,3,3,3,3,1,4,3,1,2,4,2,2,2,3,4,1,4,2,2,1,1,3,2,3,1,3,3,3,3,3,2,2,3,4,1,1,4,2,3,3,2,4,1,2,3,1,2,3,2,4,4,2,2,1,2,4,2,2,4,1,4,1,3,4,2,2,2,2,2,1,4,1"
SWASTH = "1,1,2,1,2,2,1,3,4,1,2,2,2,3,1,2,3,1,2,1,4,2,3,4,3,2,2,1,3,1,1,4,3,1,1,2,2,4,3,4,4,1,2,2,2,3,1,1,3,1,1,4,2,3,1,2,4,4,1,3,2,3,1,1,2,4,2,2,2,4,4,3,4,3,1,1,2,1,2,2,2,4,3,2,1,3,2,1,1,1,2,2,3,1,2,1,1,4,1,2,2,1,2,1,4,1,3,4,1,1,3,4,2,1,3,2,2,2,3,4,2,2,2,1,3,1,3,2,4,2,1,3,1,2,2,2,4,2,*,1,1,2,3,3,3,2,2,3,1,3"

def parse_keys(value: str) -> list[int | None]:
    return [None if token.strip() == "*" else int(token.strip()) for token in value.split(",") if token.strip()]

KEYS = {
    "SR-1": parse_keys(ASO_MODEL),
    "SR-2_MODEL": parse_keys(VET_MODEL),
    "SR-3": parse_keys(SHALAKYA),
    "SR-4": parse_keys(SWASTH),
}
assert [len(KEYS[k]) for k in KEYS] == [100, 150, 150, 150]
assert KEYS["SR-4"][138] is None

EXPLANATIONS = {
1:"राजस्थान में ‘खीच/खीचड़ो’ पारंपरिक रूप से बाजरे से बनाया जाने वाला व्यंजन है। बाजरा शुष्क जलवायु में उगने वाला प्रमुख मोटा अनाज है, इसलिए यह राजस्थान के खान-पान और कृषि दोनों से जुड़ा है।",
2:"माघ संक्रांति पर सूर्य-पूजा के लिए सात धान्यों से बनने वाले खीच और गुड़राब की परंपरा को ‘खीचड़वार’ कहा जाता है।",
3:"आहड़ के ताम्रपाषाणकालीन अवशेषों में चावल और बाजरे के प्रमाणों की पहचान पुरावनस्पति अध्ययन से जुड़ी है। RPSC अंतिम कुंजी में उत्तर विष्णु मित्रे है।",
4:"यह प्रश्न कालीबंगा के प्राक्-हड़प्पा कृषि-साक्ष्य के स्थान-विवरण पर आधारित है। RPSC अंतिम कुंजी विकल्प 1 को असत्य मानती है; स्थल-मानचित्र के साथ स्थान-विवरण याद रखें।",
5:"आहड़ क्षेत्र तांबे के खनिज संसाधनों से जुड़ा है। चाल्कोपाइराइट (Chalcopyrite) तांबे का प्रमुख सल्फाइड अयस्क है, इसलिए विकल्प 2 सही है।",
6:"राजनगर–कांकरोली के निकट रायलो पर्वत-श्रृंखला में चूना-पत्थर की प्रधानता बताई गई है।",
7:"बाबची (Psoralea corylifolia) को आयुर्वेदिक परंपरा में कुष्ठनाशिनी/त्वचा-रोगों में प्रयुक्त औषधीय पौधे के रूप में जाना जाता है।",
8:"कुंजी के अनुसार विकल्प 3 में दिया गया मिलान सही है: अतिसार–शतावरी के पत्ते, पांडु–छोटी हरड़, मधुमेह–गुड़मार के पत्ते तथा रक्तचाप–अर्जुन की छाल।",
9:"‘मादिल’ राजस्थान की पारंपरिक वेशभूषा में पगड़ी का एक प्रकार/स्थानीय नाम माना गया है।",
10:"सावित्री व्रत में वट-वृक्ष (बरगद) की पूजा की जाती है। वट-सावित्री व्रत का नाम भी इसी वृक्ष-पूजन परंपरा से जुड़ा है।",
11:"सही मिलान: बारी–नाक, गजरा–हाथ, कन्दोरा–कमर और लंगर–पाँव।",
12:"सही स्थान-युग्म: कोड़ामार होली–भिनाय, लट्ठमार होली–श्री महावीरजी, भगोरिया–बांसवाड़ा और गिंदड़ नृत्य–शेखावाटी।",
13:"भील समाज में ‘पाल’ का अर्थ बस्ती/आवासीय समूह से है, खेत से नहीं।",
14:"गवरी/गौरी भील जनजाति का नृत्य-नाट्य रूप है और इसका आयोजन रक्षाबंधन के बाद भाद्रपद काल में होता है। इसे फाल्गुन-चैत्र में किया जाना वाला कथन गलत है।",
15:"मोरन देवी को खारवाल समुदाय की इष्ट देवी माना जाता है।",
16:"यह गरासिया समुदाय की पारंपरिक विवाह-प्रथाओं से संबंधित तथ्यात्मक प्रश्न है। RPSC अंतिम कुंजी में ‘मायस’ को अप्रचलित/प्रचलित नहीं रही प्रथा के रूप में चिह्नित किया गया है; स्थानीय नाम की वर्तनी मूल प्रश्न से मिलाएँ।",
17:"दोनों कथन सही माने गए हैं: दयानंद सरस्वती की राजस्थान यात्राएँ और विभिन्न रियासतों में सामाजिक-धार्मिक जागरण का कार्य आर्य समाज के प्रसार से जुड़ा है।",
18:"वाल्टरकृत हितकारिणी सभा की स्थापना अजमेर में 1888 में हुई थी। इसलिए कथन A सही है; कुंजी के अनुसार कथन B सही नहीं है।",
19:"सही स्थान-युग्म: मजहरूल सरूर–भरतपुर, सज्जन कीर्ति सुधारक–उदयपुर, देश हितैषी–अजमेर और राजस्थान–ब्यावर।",
20:"राजस्थान में ब्रिटिश हस्तक्षेप का प्रारंभिक विरोध मेवाड़ के महाराणा फतेह सिंह ने किया था।",
21:"विजय सिंह पथिक के किसान पंचायत से त्यागपत्र का संबंध ठिकाने द्वारा नई राजस्व-दरें तय करने और परती भूमि की नीलामी से है।",
22:"‘मदन खादी कुटीर’ करौली प्रजामंडल से संबंधित था।",
23:"कुंजी के अनुसार A, B और C सही हैं, जबकि D गलत है। गोविंद गुरु भील/आदिवासी जागरण आंदोलन के प्रमुख नेता थे, लेकिन प्रश्न में दिया गया बेडसा गाँव वाला विवरण सही नहीं है।",
24:"पी. सत्यनारायण राव समिति की अनुशंसा पर वन एवं सहकारिता विभाग कोटा में स्थापित किया गया था।",
25:"उदयपुर महाराणा चाहते थे कि संबंधित रियासतें मेवाड़ में विलय हों।",
26:"आरोही क्रम में ऊँचाई: सिरवासा, जेलिया डूंगरी, कुंभलगढ़ और देलवाड़ा है। कोड C-B-A-D सही क्रम दर्शाता है।",
27:"कुंजी के अनुसार केवल कथन B सही है। भोराट पठार की औसत ऊँचाई लगभग 1,225 मीटर दी गई है।",
28:"माही नदी राजस्थान से निकलकर गुजरात होते हुए खंभात की खाड़ी में गिरती है।",
29:"तालवाड़ा झील बीकानेर में नहीं है; अतः ‘तालवाड़ा–बीकानेर’ का युग्म गलत है।",
30:"माजम नदी साबरमती नदी की सहायक नदी है।",
31:"मानचित्र में चिह्नित क्षेत्र के लिए RPSC अंतिम कुंजी ‘उप-आर्द्र’ (Sub-humid) जलवायु बताती है।",
32:"राजस्थान में मध्यम काली मिट्टी का विस्तार मुख्यतः हाड़ौती पठार क्षेत्र में है।",
33:"राजस्थान के शुष्क सागवान वन मुख्यतः दक्षिणी भाग में पाए जाते हैं।",
34:"दुर्गापुरा-65, चंबल-65 और राज-3070 उन्नत गेहूँ की किस्में हैं।",
35:"राजस्थान में सोयाबीन उत्पादन के प्रमुख जिले झालावाड़ और बारां हैं।",
36:"2012 की तुलना में 2019 की पशुगणना में इस प्रश्न के अनुसार गौवंश में नकारात्मक वृद्धि दर्ज नहीं हुई।",
37:"सही नस्ल-मिलान: भेड़–चनोथर, ऊँट–गोमठ, भैंस–मेहसाना और गौवंश–कांकरेज।",
38:"RPSC अंतिम कुंजी के अनुसार अनुसूचित जाति जनसंख्या का अधिकतम प्रतिशत बीकानेर और न्यूनतम बांसवाड़ा के लिए है।",
39:"2011 जनगणना के अनुसार दिए गए युग्मों में धौलपुर–जैसलमेर न्यूनतम लिंगानुपात से संबंधित है।",
40:"कुंजी के अनुसार ग्रामीण साक्षरता में झुंझुनूं तथा शहरी साक्षरता में उदयपुर सबसे आगे हैं।"
}

SOURCES = {
    "SR-1": {
        "exam":"RPSC Assistant Statistical Officer (Economics and Statistics Department) Examination 2024",
        "year":2024,"date":"2025-10-12","paper":"ASO — General Knowledge and Concerned Subject",
        "file":"docs/sources/1. rpsc gk 20 Dec 2026.pdf","booklet":"SOA-25","paper_code":"39",
        "pages":24,"size":19189887,"sha256":"3b28dd652a271355de9116f90fc5f53b3055d8cade00810ac05df10a275cc2a5",
        "key_status":"RPSC_MODEL_KEY_ONLY_FINAL_KEY_NOT_LOCATED",
        "key_url":"https://rpsc.rajasthan.gov.in/Static/AnswerKeys/C9A352D2-6195-422D-AAE1-E62B745A04D3.pdf"
    },
    "SR-2": {
        "exam":"RPSC Veterinary Officer (Animal Husbandry Department) Examination 2025",
        "year":2025,"date":"2026-04-19","paper":"Veterinary Officer — General Knowledge and Concerned Subject",
        "file":"docs/sources/2. gk  RPSC 20 Dec 2026.pdf","booklet":"OAV-26","paper_code":"06",
        "pages":24,"size":11839856,"sha256":"66acc9400bc26d393f3424c335efc98747d8bc2f07d0ca119b41edd8b080d134",
        "key_status":"FINAL_KEY_ISSUED_BUT_OPTION_SEQUENCE_NOT_RECONCILED; MODEL_KEY_PROVISIONAL",
        "key_url":"https://rpsc.rajasthan.gov.in/Static/AnswerKeys/D6EF223E-4DF8-4CF0-A1B4-B577B62ABD51.pdf"
    },
    "SR-3": {
        "exam":"RPSC Lecturer (Ayush Department) CBRT Examination 2025",
        "year":2025,"date":"2026-01-12","paper":"Lecturer Shalakya Tantra",
        "file":"docs/sources/3. gk 20 dec 26.pdf","pages":53,"size":1119901,
        "sha256":"d3ce0f762e916fe7b2d15119fcdb684e5454e0058cf5fe28622dfbc43f50a243",
        "key_status":"RPSC_FINAL_ANSWER_KEY","key_url":"https://rpsc.rajasthan.gov.in/Static/AnswerKeys/5FF292EC-4BEA-449A-BA38-F4574743D04D.pdf"
    },
    "SR-4": {
        "exam":"RPSC Lecturer (Ayush Department) CBRT Examination 2025",
        "year":2025,"date":"2026-01-12","paper":"Lecturer Swasthvritta",
        "file":"docs/sources/4.gk 20 Dec 26 .pdf","pages":55,"size":1173547,
        "sha256":"21776d07e528ac05a94e338b00eb3dfb9a3e4faec5ba3f86424679f95791f27a",
        "key_status":"RPSC_FINAL_ANSWER_KEY_WITH_Q139_DELETED","key_url":"https://rpsc.rajasthan.gov.in/Static/AnswerKeys/3A8E1556-1728-4305-85B3-51DF798F7861.pdf"
    },
}

def page_chunks(source_id: str):
    p = BASE / source_id.lower() / "all_pages.txt"
    text = p.read_text(encoding="utf-8")
    matches = list(re.finditer(r"===== " + re.escape(source_id) + r" \| PDF PAGE (\d+) \| [^|]+ \| \d+ chars =====\n", text))
    for i, match in enumerate(matches):
        end = matches[i+1].start() if i+1 < len(matches) else len(text)
        yield int(match.group(1)), text[match.end():end]

records = []

# SR-3 and SR-4 have searchable bilingual embedded text.
for source_id in ("SR-3", "SR-4"):
    meta = SOURCES[source_id]
    full_text = "\n".join(f"\n@@PAGE {page}\n{body}" for page, body in page_chunks(source_id))
    qpat = re.compile(r"(?m)^\s*(General\s*\n\s*Knowledge|Subject\s*\n\s*Knowledge)\s*\n\s*(\d{1,3})\s*\n")
    starts = list(qpat.finditer(full_text))
    found = {}
    for index, start in enumerate(starts):
        qn = int(start.group(2))
        end = starts[index+1].start() if index+1 < len(starts) else len(full_text)
        block = full_text[start.end():end]
        if source_id == "SR-4" and qn == 103:
            missing_header = re.search(r"(?m)^\s*Subject\s*\n\s*Knowledge\s*\n\s*Trismus,\s*risus", block)
            if missing_header:
                block = block[:missing_header.start()].rstrip()
        page_pos = full_text.rfind("@@PAGE ", 0, start.start())
        page = int(re.match(r"@@PAGE (\d+)", full_text[page_pos:]).group(1))
        found[qn] = ("General Knowledge" if "General" in start.group(1) else "Subject Knowledge", page, block.strip())
    if source_id == "SR-4" and 104 not in found:
        found[104] = ("Subject Knowledge", 40,
          "Trismus, risus sardonicus, neck rigidity are found in which disease?\nChoice1 Tetanus\nChoice2 Diphtheria\nChoice3 Meningococcal meningitis\nChoice4 Pertussis")
    assert set(found) == set(range(1,151)), (source_id, sorted(set(range(1,151))-set(found)))
    for qn in range(1,151):
        group, page, block = found[qn]
        block = re.sub(r"@@PAGE \d+", "", block).strip().replace("\x00", "")
        choice_marks = list(re.finditer(r"(?m)^\s*Choice([1-4])\s*", block))
        stem = block[:choice_marks[0].start()].strip() if choice_marks else block
        options = []
        for i, mark in enumerate(choice_marks):
            end = choice_marks[i+1].start() if i+1 < len(choice_marks) else len(block)
            option_text = block[mark.end():end].strip().replace("\x00", "")
            options.append({"key":int(mark.group(1)), "source_text":option_text})
        assert len(options) == 4, (source_id, qn, len(options))
        answer = KEYS[source_id][qn-1]
        answer_option = next((opt for opt in options if opt["key"] == answer), None) if answer else None
        answer_hindi = None
        if answer_option:
            lines = [line.strip() for line in answer_option["source_text"].splitlines() if line.strip()]
            hindi_lines = [line for line in lines if re.search(r"[\u0900-\u097F]", line)]
            answer_hindi = hindi_lines[-1] if hindi_lines else (lines[-1] if lines else None)
        item = {
            "candidate_id":f"GK20DEC26-{source_id}-Q{qn:03}",
            "source_series":"GK 20 Dec 2026","source_id":source_id,
            "exam_name":meta["exam"],"exam_year":meta["year"],"exam_date":meta["date"],
            "paper_name":meta["paper"],"question_number":qn,
            "question_group":group,"subject_group":"General Knowledge" if qn <= 40 else meta["paper"],
            "pdf_page":page,"source_file":meta["file"],"source_sha256":meta["sha256"],
            "question_text_source_bilingual":stem,"options_source_bilingual":options,
            "answer_option_number":answer,
            "answer_in_hindi":None if answer is None else (f"विकल्प {answer} — {answer_hindi}" if answer_hindi else f"विकल्प {answer} — RPSC अंतिम उत्तर-कुंजी के अनुसार।"),
            "answer_key_status":meta["key_status"],"answer_key_url":meta["key_url"],
            "explanation_hi":EXPLANATIONS.get(qn) if qn <= 40 else None,
            "explanation_status":"HINDI_DRAFT_NEEDS_INDEPENDENT_REVIEW" if qn <= 40 else "PENDING",
            "topic_mapping_status":"NEEDS_CANONICAL_TOPIC_REVIEW",
            "review_status":"NEEDS_REVIEW",
            "previous_year_paper_lane":"CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM",
            "live_database_write":False,
            "special_status":"DELETED_BY_FINAL_KEY" if answer is None else "ANSWER_KEY_OPTION_AVAILABLE",
            "transcription_status":"EMBEDDED_TEXT_CANDIDATE_NEEDS_PAGE_IMAGE_PROOFREAD"
        }
        if qn <= 40:
            item["shared_gk_content_group"] = f"GK20DEC26-COMMON-GK-Q{qn:03}"
            item["answer_explanation_review"] = "NEEDS_INDEPENDENT_FACT_CHECK"
        records.append(item)

# SR-1 and SR-2 are scanned pages. Keep each of the 250 source OCR blocks and its page.
for source_id in ("SR-1", "SR-2"):
    meta = SOURCES[source_id]
    qn = 0
    key_name = "SR-1" if source_id == "SR-1" else "SR-2_MODEL"
    for page, body in page_chunks(source_id):
        sentinels = list(re.finditer(r"(?i)question not attempted", body))
        previous = 0
        for sentinel in sentinels:
            raw = body[previous:sentinel.start()].strip()
            previous = sentinel.end()
            if not raw:
                continue
            qn += 1
            model_option = KEYS[key_name][qn-1]
            raw = re.sub(r"\n(?:\s*[-_=]{2,}\s*|\s*Page\s+\d+\s+of\s+\d+\s*)\n", "\n", raw, flags=re.I)
            deleted = source_id == "SR-2" and qn == 25
            item = {
                "candidate_id":f"GK20DEC26-{source_id}-Q{qn:03}",
                "source_series":"GK 20 Dec 2026","source_id":source_id,
                "exam_name":meta["exam"],"exam_year":meta["year"],"exam_date":meta["date"],
                "paper_name":meta["paper"],"booklet_code":meta.get("booklet"),"paper_code":meta.get("paper_code"),
                "question_number":qn,"question_group":"General Knowledge and Concerned Subject",
                "subject_group":"Mixed GK + concerned subject","pdf_page":page,
                "source_file":meta["file"],"source_sha256":meta["sha256"],
                "question_text_source_ocr":raw,
                "options_source_ocr_status":"PRESERVED_IN_RAW_QUESTION_BLOCK_NEEDS_VISUAL_SEGMENTATION",
                "answer_option_number":model_option if source_id == "SR-1" else None,
                "provisional_model_key_option_number":model_option if source_id == "SR-2" and not deleted else None,
                "answer_key_status":meta["key_status"],"answer_key_url":meta["key_url"],
                "answer_in_hindi":(
                    "प्रश्न 25 RPSC अंतिम उत्तर-कुंजी में विलोपित है; इसका उत्तर नहीं दिया जाना चाहिए।" if deleted else
                    f"विकल्प {model_option} — RPSC मॉडल कुंजी के अनुसार; अंतिम कुंजी से पुष्टि शेष।" if source_id == "SR-1" else
                    f"मॉडल कुंजी का अस्थायी विकल्प {model_option}; 05-10-2026 की अंतिम कुंजी से मिलान बाकी।"
                ),
                "explanation_hi":None,"explanation_status":"PENDING_HINDI_EXPLANATION_AND_PAGE_REVIEW",
                "topic_mapping_status":"NEEDS_CANONICAL_TOPIC_REVIEW",
                "review_status":"NEEDS_REVIEW",
                "previous_year_paper_lane":"CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM",
                "live_database_write":False,
                "special_status":"DELETED_BY_FINAL_KEY" if deleted else "MODEL_KEY_ONLY" if source_id == "SR-1" else "MODEL_KEY_PROVISIONAL",
                "transcription_status":"OCR_CANDIDATE_NEEDS_VISUAL_PAGE_BY_PAGE_PROOFREAD"
            }
            records.append(item)
    expected = 100 if source_id == "SR-1" else 150
    assert qn == expected, (source_id, qn, expected)

assert len(records) == 550, len(records)
by_source = {source:sum(1 for row in records if row["source_id"] == source) for source in ("SR-1","SR-2","SR-3","SR-4")}
assert by_source == {"SR-1":100,"SR-2":150,"SR-3":150,"SR-4":150}, by_source

payload = {
  "schema_version":1,
  "series":"GK 20 December 2026 — SR 1–5 intake",
  "candidate_count":550,
  "question_appearances_by_source":by_source,
  "expected_missing_source":"SR-5: not present in main docs/sources tree on 2026-12-21",
  "pdf_pages_by_source":{k:v["pages"] for k,v in SOURCES.items()},
  "source_sha256":{k:v["sha256"] for k,v in SOURCES.items()},
  "duplicate_policy":"Retain each exam appearance. SR-3 and SR-4 common GK Q1–40 remain separate source records and are linked by shared_gk_content_group.",
  "answer_key_policy":{
    "SR-1":"Model-key option only; final key not located. Do not label final/verified.",
    "SR-2":"RPSC final key issued; Q25 deleted. Model key values are retained as provisional only until reconciled against the final PDF.",
    "SR-3":"RPSC final answer key used for Q1–150.",
    "SR-4":"RPSC final answer key used; Q139 deleted."
  },
  "explanation_coverage":"Hindi draft explanations included only for shared GK Q1–40 in SR-3/SR-4 (80 paper appearances); all other items, including SR-4 Q104, remain pending.",
  "review_status":"NEEDS_REVIEW",
  "previous_year_paper_lane":"CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM",
  "live_database_write":False,
  "items":records
}
json_path = OUT / "GK_20_DEC_2026_SR1_TO_SR4_CANDIDATES.json"
json_path.write_text(json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8")
index_path = OUT / "GK_20_DEC_2026_SR1_TO_SR4_QUESTION_INDEX.csv"
with index_path.open("w", newline="", encoding="utf-8-sig") as handle:
    fields = ["candidate_id","source_id","question_number","pdf_page","question_group","answer_option_number","provisional_model_key_option_number","answer_key_status","explanation_status","topic_mapping_status","transcription_status"]
    writer = csv.DictWriter(handle, fieldnames=fields)
    writer.writeheader()
    for row in records:
        writer.writerow({field:row.get(field,"") for field in fields})
print(f"created {json_path}: {len(records)} question appearances; by source={by_source}")
print(f"Hindi explanations drafted: {sum(bool(r.get('explanation_hi')) for r in records)}")
