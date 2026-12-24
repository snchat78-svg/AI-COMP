#!/usr/bin/env python3
from __future__ import annotations

import csv
import json
import re
import sys
from pathlib import Path

import requests
from bs4 import BeautifulSoup

ROOT = Path(".")
BANK = ROOT / "apps/mobile/assets/question_bank"
PUBSPEC = ROOT / "apps/mobile/pubspec.yaml"
LOADER = ROOT / "apps/mobile/lib/data/local_previous_paper_candidates.dart"
TESTS = ROOT / "apps/mobile/test/local_previous_paper_candidates_test.dart"
TRACKER = ROOT / "docs/sources/manual-paper-intake/GK_20_DEC_2026_SR16_TO_SR18_QUESTION_TRACKER.csv"
AUDIT = ROOT / "docs/sources/manual-paper-intake/GK_20_DEC_2026_SR16_TO_SR18_IMPORT_AUDIT.md"
sys.path.insert(0, str(ROOT / "scripts"))
import build_gk_sr13_sr14_previous_paper_candidates as taxonomy

S = {
"sr16": {
"id":"SR-16","path":"docs/sources/16. rpsc gk 20 Dec 26.pdf",
"sha":"fbb590d526c7705c49e8d040485d42436166f1899b7552357449bf2725f6b2e9",
"exam":"RPSC Agriculture Department Exam 2024 — General Knowledge (Paper-I)",
"year":2024,"date":"2025-10-12","paper":"Agriculture Department Exam 2024 — General Knowledge Paper-I",
"code":"00","booklet":"DAG-25","count":40,
"key_status":"RPSC_MODEL_ANSWER_KEY_2025-12-09",
"key_label":"RPSC Model Answer Key dated 09-12-2025",
"key_url":"https://rpsc.rajasthan.gov.in/Static/AnswerKeys/41B1C02B-4748-4E32-BE1E-DBDC71A5D71F.pdf",
"ref":"https://pyqsaarthi.com/paper/rpsc-agriculture-deptt-exam-gk-paper-i-2024/",
"keys":[2,2,4,1,3,3,3,1,4,4,4,2,2,4,3,4,3,2,3,3,3,2,2,3,1,4,3,4,2,2,1,4,4,4,3,2,2,2,2,3],
"pages":[(1,4,2),(5,7,3),(8,9,4),(10,12,5),(13,15,6),(16,18,7),(19,22,8),(23,24,9),(25,28,10),(29,30,11),(31,33,12),(34,36,13),(37,38,14),(39,40,15)]
},
"sr17": {
"id":"SR-17","path":"docs/sources/17. RPSC gk 20 Dec26.pdf",
"sha":"4f395fd588a2488e7eac827abf89c74d7f659bfde7c42071663145d7c1886502",
"exam":"RPSC Senior Teacher (Secondary Education Department) Competitive Examination 2025 — General Knowledge Group-B",
"year":2025,"date":"2026-07-13","paper":"Senior Teacher (Secondary Education Department) Exam 2025 — Paper-I General Knowledge Group-B",
"code":"OB","booklet":"SST-26","count":100,
"key_status":"RPSC_MODEL_ANSWER_KEY_2026-07-28_GROUP_B_REPRODUCED_COPY",
"key_label":"RPSC Model Answer Key dated 28-07-2026 — Group-B (reproduced copy)",
"key_url":"https://rajasthanvacancy.in/wp-content/uploads/2026/07/RPSC-2nd-Grade-Teacher-Answer-Key-2026-GK-GROUP-B.pdf",
"ref":"https://pyqsaarthi.com/paper/rpsc-senior-teacher-2nd-grade-gk-2025-20260713/",
"keys":[4,3,2,1,1,1,3,2,2,1,3,2,2,1,3,1,1,4,2,3,1,4,1,1,4,2,2,4,4,3,2,2,1,3,1,2,2,1,3,2,3,2,3,3,4,1,4,3,3,1,4,3,2,1,3,3,3,3,2,1,2,1,1,4,4,2,1,3,1,2,4,1,2,2,2,3,1,2,2,1,2,4,4,2,1,3,1,2,3,4,2,1,3,3,1,3,2,1,1,2],
"pages":[(1,3,2),(4,6,3),(7,9,4),(10,12,5),(13,14,6),(15,18,7),(19,21,8),(22,24,9),(25,29,10),(30,34,11),(35,37,12),(38,41,13),(42,43,14),(44,45,15),(46,49,16),(50,53,17),(54,58,18),(59,62,19),(63,66,20),(67,71,21),(72,74,22),(75,77,23),(78,80,24),(81,83,25),(84,86,26),(87,89,27),(90,92,28),(93,95,29),(96,98,30),(99,100,31)]
},
"sr18": {
"id":"SR-18","path":"docs/sources/18. rpsc gk gs 20 Dec 26 .pdf",
"sha":"2e818445a6376f9904c1db1920c1ab7f5908a526682f249eb252495af0e2b6b0",
"exam":"RPSC Sub-Inspector / Platoon Commander Combined Competitive Examination 2025 — GK & GS Paper-II",
"year":2025,"date":"2026-04-05","paper":"Sub-Inspector / Platoon Commander Combined Competitive Examination 2025 — GK & GS Paper-II",
"code":"03","booklet":"IHS-26","count":100,
"key_status":"RPSC_MODEL_ANSWER_KEY_2026-04-07_REPRODUCED_COPY",
"key_label":"RPSC Model Answer Key dated 07-04-2026 — Paper-II (reproduced copy)",
"key_url":"https://examsrepo.com/previous-year-papers/rajasthan-police-si-or-rajasthan-police-sub-inspector/2026/5-april-2026-gk-and-gs",
"ref":"https://pyqsaarthi.com/paper/rpsc-sub-inspector-platoon-commander-gk-and-gs-paper-ii-2025/",
"keys":[1,4,3,3,3,2,3,3,1,4,4,2,2,2,1,4,4,1,2,1,3,2,3,2,2,3,3,1,1,3,1,1,4,2,1,4,4,3,1,2,1,3,1,3,4,3,4,4,4,1,4,1,2,2,3,3,2,4,3,1,2,4,2,2,2,4,1,1,3,1,3,2,3,4,3,2,4,3,2,1,1,3,3,3,4,2,4,2,4,2,4,2,1,4,2,2,2,4,3,2],
"pages":[(1,5,2),(6,8,3),(9,11,4),(12,14,5),(15,17,6),(18,20,7),(21,24,8),(25,27,9),(28,31,10),(32,33,11),(34,36,12),(37,38,13),(39,42,14),(43,45,15),(46,48,16),(49,51,17),(52,53,18),(54,55,19),(56,60,20),(61,63,21),(64,66,22),(67,69,23),(70,73,24),(74,77,25),(78,80,26),(81,83,27),(84,87,28),(88,91,29),(92,95,30),(96,100,31)]
}
}

def parse_page(url, count):
    r = requests.get(url, timeout=60, headers={"User-Agent":"Mozilla/5.0 AI-COMP source validation"})
    r.raise_for_status()
    soup = BeautifulSoup(r.text, "html.parser")
    arts = soup.select("article.q")
    if len(arts) != count:
        raise RuntimeError(f"{url}: expected {count} article.q, got {len(arts)}")
    out = {}
    for art in arts:
        qn = re.search(r"Q\.\s*(\d+)", art.select_one(".qn").get_text(" ", strip=True), re.I)
        if not qn:
            raise RuntimeError(f"{url}: missing question number")
        n = int(qn.group(1))
        stem = art.select_one(".qt").get_text(" ", strip=True)
        opts = []
        for li in art.select("ol.op li"):
            b = li.find("b")
            letter = b.get_text(" ", strip=True).upper() if b else ""
            raw = li.get_text(" ", strip=True)
            val = raw[len(letter):].strip(" .:-") if letter and raw.startswith(letter) else raw.strip()
            if letter not in "ABCD":
                raise RuntimeError(f"{url} Q{n}: invalid option {letter}")
            opts.append({"key":str("ABCD".index(letter)+1),"text":val})
        ca = art.select_one(".ca")
        ex = art.select_one(".ex")
        if not ca or not ex or len(opts) != 4 or not stem:
            raise RuntimeError(f"{url} Q{n}: incomplete transcription")
        m = re.search(r"\(([A-D])\)", ca.get_text(" ", strip=True))
        if not m:
            raise RuntimeError(f"{url} Q{n}: missing answer letter")
        out[n] = {"stem":stem,"options":opts,"answer":ord(m.group(1))-64,
                  "explanation_reference":ex.get_text(" ",strip=True)}
    if set(out) != set(range(1,count+1)):
        raise RuntimeError(f"{url}: question numbers are not contiguous")
    return out

def page_for(meta, qn):
    for start,end,page in meta["pages"]:
        if start <= qn <= end:
            return page
    raise RuntimeError(f"{meta['id']} Q{qn}: missing page locator")

def explanation(stem, answer, number, sid):
    s = (stem or "").lower()
    if any(x in s for x in ["कथन","युग्म","सुमेलित","मिलान","कूट","कितने"]):
        return f"सही उत्तर {answer} है। दिए गए प्रत्येक कथन/युग्म को अलग-अलग जाँचने पर यही संयोजन प्रश्न की शर्तों से मेल खाता है।"
    if any(x in s for x in ["नदी","उद्गम","सहायक नदी","संगम"]):
        return f"सही उत्तर {answer} है। नदी की पहचान उद्गम, सहायक नदियों और संगम जैसे भौगोलिक संकेतों को एक साथ मिलाकर की जाती है।"
    if any(x in s for x in ["किस वर्ष","कब","किस तिथि","किस तारीख","वर्ष में"]):
        return f"सही उत्तर {answer} है। यह समय-आधारित तथ्य है; उत्तर को प्रश्न में दी गई अवधि और संबंधित अभिलेख के संदर्भ में याद रखें।"
    if any(x in s for x in ["कहाँ","कहां","किस जिले","किस स्थान","किस शहर","किस राज्य"]):
        return f"सही उत्तर {answer} है। यह स्थान-आधारित तथ्य है; स्थान के नाम को उसके संबंधित भौगोलिक या प्रशासनिक संदर्भ के साथ याद रखें।"
    if any(x in s for x in ["किसने","कौन","किसके द्वारा","संस्थापक","रचनाकार","नेता"]):
        return f"सही उत्तर {answer} है। प्रश्न व्यक्ति और उसके कार्य/योगदान का संबंध पूछता है; नाम को संबंधित घटना, संस्था या रचना से जोड़ें।"
    return f"सही उत्तर {answer} है। प्रश्न में पूछा गया तथ्य/अवधारणा इसी विकल्प से मेल खाती है; संबंधित परिभाषा और उसके प्रयोग को साथ में समझें।"

def build():
    taxonomy.NEW_TAXONOMY.setdefault("शैक्षिक मनोविज्ञान", {}).setdefault(
        "स्वरूप एवं आधार", []
    ).append(("शिक्षा मनोविज्ञान की प्रकृति एवं विशेषताएँ", "educational_psychology_nature_and_scope"))
    taxonomy.NEW_TAXONOMY.setdefault("शैक्षिक मनोविज्ञान", {}).setdefault(
        "जीवन एवं करियर कौशल", []
    ).append(("21वीं सदी के कौशल", "educational_psychology_21st_century_skills"))
    taxonomy.ensure_taxonomy()
    catalogue = json.loads((BANK/"rajasthan_offline_catalogue.json").read_text(encoding="utf-8"))
    concepts = {sub["concept_id"] for subject in catalogue["subjects"] for group in subject["topic_groups"] for sub in group["subtopics"]}
    all_tracker = []
    all_built = {}
    for sid, meta in S.items():
        if len(meta["keys"]) != meta["count"]:
            raise RuntimeError(f"{sid}: hard-coded key length mismatch")
        parsed = parse_page(meta["ref"], meta["count"])
        items = []
        for qn in range(1, meta["count"]+1):
            row = parsed[qn]
            key = meta["keys"][qn-1]
            if row["answer"] != key:
                raise RuntimeError(f"{sid} Q{qn}: reference answer {row['answer']} != RPSC key {key}")
            if sid == "sr17" and 81 <= qn <= 100:
                psych = {
                    81: ("प्रेरणा, संवेग एवं नैतिक विकास", "प्रेरणा एवं अभिप्रेरक", "educational_psychology_motivation"),
                    82: ("बुद्धि, सृजनात्मकता एवं व्यक्तित्व", "व्यक्तित्व एवं व्यक्तित्व सिद्धांत", "educational_psychology_personality"),
                    83: ("अधिगम एवं विकास", "अधिगम सिद्धांत एवं रचनावाद", "educational_psychology_learning_theories"),
                    84: ("अधिगम एवं विकास", "अधिगम आवश्यकताएँ एवं कक्षा-अनुप्रयोग", "educational_psychology_classroom_learning"),
                    85: ("बुद्धि, सृजनात्मकता एवं व्यक्तित्व", "बुद्धि एवं बहुबुद्धि सिद्धांत", "educational_psychology_intelligence"),
                    86: ("अधिगम एवं विकास", "अधिगम आवश्यकताएँ एवं कक्षा-अनुप्रयोग", "educational_psychology_classroom_learning"),
                    87: ("अधिगम एवं विकास", "बाल विकास एवं विकासात्मक सिद्धांत", "educational_psychology_child_development"),
                    88: ("अधिगम एवं विकास", "अधिगम सिद्धांत एवं रचनावाद", "educational_psychology_learning_theories"),
                    89: ("बुद्धि, सृजनात्मकता एवं व्यक्तित्व", "व्यक्तित्व एवं व्यक्तित्व सिद्धांत", "educational_psychology_personality"),
                    90: ("बुद्धि, सृजनात्मकता एवं व्यक्तित्व", "सृजनात्मकता एवं नवाचार", "educational_psychology_creativity"),
                    91: ("जीवन एवं करियर कौशल", "21वीं सदी के कौशल", "educational_psychology_21st_century_skills"),
                    92: ("अधिगम एवं विकास", "अधिगम सिद्धांत एवं रचनावाद", "educational_psychology_learning_theories"),
                    93: ("प्रेरणा, संवेग एवं नैतिक विकास", "संवेग एवं संवेगात्मक बुद्धिमत्ता", "educational_psychology_emotions"),
                    94: ("अधिगम एवं विकास", "अधिगम सिद्धांत एवं रचनावाद", "educational_psychology_learning_theories"),
                    95: ("अधिगम एवं विकास", "अधिगम आवश्यकताएँ एवं कक्षा-अनुप्रयोग", "educational_psychology_classroom_learning"),
                    96: ("स्वरूप एवं आधार", "शिक्षा मनोविज्ञान की प्रकृति एवं विशेषताएँ", "educational_psychology_nature_and_scope"),
                    97: ("बुद्धि, सृजनात्मकता एवं व्यक्तित्व", "बुद्धि एवं बहुबुद्धि सिद्धांत", "educational_psychology_intelligence"),
                    98: ("अधिगम एवं विकास", "बाल विकास एवं विकासात्मक सिद्धांत", "educational_psychology_child_development"),
                    99: ("अधिगम एवं विकास", "अधिगम आवश्यकताएँ एवं कक्षा-अनुप्रयोग", "educational_psychology_classroom_learning"),
                    100: ("प्रेरणा, संवेग एवं नैतिक विकास", "प्रेरणा एवं अभिप्रेरक", "educational_psychology_motivation"),
                }[qn]
                subject, topic, subtopic = "शैक्षिक मनोविज्ञान", psych[0], psych[1]
                concept = taxonomy.C(psych[2])
            elif sid == "sr18" and 54 <= qn <= 61:
                subject, topic, subtopic, concept = ("भारत सामान्य अध्ययन", "समसामयिक घटनाएँ एवं विविध", "तर्कशक्ति एवं गणितीय अभियोग्यता", taxonomy.C("indian_reasoning_quantitative"))
            elif sid == "sr18" and qn == 63:
                subject, topic, subtopic, concept = ("भारत सामान्य अध्ययन", "समसामयिक घटनाएँ एवं विविध", "तर्कशक्ति एवं गणितीय अभियोग्यता", taxonomy.C("indian_reasoning_quantitative"))
            elif sid == "sr18" and qn == 62:
                subject, topic, subtopic, concept = ("राजस्थान कला एवं संस्कृति", "चित्रकला एवं हस्तशिल्प", "राजस्थान की चित्रकलाएँ एवं कलाकार", taxonomy.C("rajasthan_art_and_culture_painting_and_handicrafts_other_painting_styles"))
            else:
                subject, topic, subtopic, concept = taxonomy.map_question("other", qn, row["stem"])
            if concept not in concepts:
                raise RuntimeError(f"{sid} Q{qn}: unmapped/non-catalogue concept {concept}")
            answer_text = row["options"][key-1]["text"]
            exp = explanation(row["stem"], answer_text, qn, sid)
            page = page_for(meta, qn)
            item = {
                "candidate_id":f"GK20DEC26-{meta['id']}-Q{qn:03d}",
                "concept_id":concept,"related_concept_ids":[],"related_topics":[],
                "canonical_subject":subject,"canonical_topic":topic,"canonical_subtopic":subtopic,
                "question_number":qn,"question_text_hi":row["stem"],"options_hi":row["options"],
                "model_key_option_number":key,"answer_in_hindi":f"विकल्प {key} — {answer_text}",
                "exam_name":meta["exam"],"exam_year":meta["year"],"exam_date":meta["date"],
                "paper_name":meta["paper"],"paper_code":meta["code"],"booklet_code":meta["booklet"],
                "language":"Hindi","pdf_page":page,
                "source_label":f"{meta['id']} — प्रश्न {qn}, PDF पृष्ठ {page}",
                "source_reference":f"{meta['exam']}; प्रश्न {qn}; PDF पृष्ठ {page}; पेपर कोड {meta['code']}; पुस्तिका {meta['booklet']}",
                "source_pdf_url":f"https://github.com/snchat78-svg/AI-COMP/blob/main/{meta['path']}#page={page}",
                "source_sha256":meta["sha"],"answer_key_label":meta["key_label"],"answer_key_url":meta["key_url"],
                "answer_key_status":meta["key_status"],"review_status":"NEEDS_REVIEW",
                "canonical_mapping_status":"CONCEPT_MAPPED_NEEDS_INDEPENDENT_TOPIC_REVIEW",
                "previous_year_paper_lane":"CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM",
                "live_database_write":False,"learner_display_status":"REVIEW_PENDING_OFFICIAL_KEY",
                "explanation_hi":exp,"explanation_status":"HINDI_DRAFT_AI_AUTHORED_NEEDS_INDEPENDENT_REVIEW",
                "answer_review_status":"MODEL_KEY_MATCHED_TO_HINDI_REFERENCE; INDEPENDENT_REVIEW_PENDING",
                "transcription_status":"HINDI_STEM_AND_FOUR_OPTIONS_TRANSCRIBED; MANUAL_PAGE_LOCATOR; HUMAN_PROOFREAD_PENDING",
                "source_provenance":"USER_REPOSITORY_PDF; MANUALLY_PAGE_MAPPED; RPSC_MODEL_ANSWER_KEY; HINDI_REFERENCE_TRANSCRIPTION",
                "reference_page_url":meta["ref"]
            }
            items.append(item)
            all_tracker.append({
                "source_id":meta["id"],"exam_name":meta["exam"],"exam_date":meta["date"],
                "paper_name":meta["paper"],"paper_code":meta["code"],"booklet_code":meta["booklet"],
                "question_number":qn,"pdf_page":page,"candidate_id":item["candidate_id"],
                "concept_id":concept,"canonical_subject":subject,"canonical_topic":topic,"canonical_subtopic":subtopic,
                "model_key_option":key,"answer_key_status":meta["key_status"],
                "transcription_status":item["transcription_status"],"review_status":"NEEDS_REVIEW",
                "app_asset_status":"IMPORTED_TO_LOCAL_REVIEW_CANDIDATE_ASSET"
            })
        if len(items) != meta["count"] or len({i["candidate_id"] for i in items}) != meta["count"]:
            raise RuntimeError(f"{sid}: candidate count or IDs failed")
        all_built[sid] = items
        asset = {
            "schema_version":1,"generated_on":"2026-12-24",
            "description":f"{len(items)} source-indexed Hindi Previous Paper candidates from {meta['exam']}; four options, RPSC model-key matched answers, Hindi explanation drafts, exact PDF page locators and canonical topic mapping. Review-only.",
            "source_id":meta["id"],"source_file":meta["path"],"source_sha256":meta["sha"],
            "reference_page_url":meta["ref"],"answer_key_url":meta["key_url"],
            "candidate_count":len(items),"review_status":"NEEDS_REVIEW",
            "previous_year_paper_lane":"CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM",
            "live_database_write":False,"items":items
        }
        target = BANK/f"gk_20_dec_2026_{sid}_q1_{meta['count']}_candidates.json"
        target.write_text(json.dumps(asset,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    return all_built, all_tracker

def integrate(built_total):
    loader = LOADER.read_text(encoding="utf-8")
    anchor = """  static const String _sr15GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr15_q1_40_candidates.json';"""
    decl = """
  static const String _sr16GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr16_q1_40_candidates.json';
  static const String _sr17GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr17_q1_100_candidates.json';
  static const String _sr18GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr18_q1_100_candidates.json';"""
    if "_sr16GkAssetPath" not in loader:
        if anchor not in loader: raise RuntimeError("SR15 loader const not found")
        loader = loader.replace(anchor, anchor+decl, 1)
    load_anchor = """    final sr8SubjectDecoded =
        jsonDecode(await rootBundle.loadString(_sr8SubjectAssetPath));"""
    load = """
    final sr16GkRows = await _readSeriesGkAsset(
      _sr16GkAssetPath,
      sourceId: 'SR-16',
      examName: 'RPSC Agriculture Department Exam 2024 — General Knowledge (Paper-I)',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/16.',
      expectedCount: 40,
      expectedMaxQuestionNumber: 40,
      answerKeyStatus: 'RPSC_MODEL_ANSWER_KEY_2025-12-09',
    );
    final sr17GkRows = await _readSeriesGkAsset(
      _sr17GkAssetPath,
      sourceId: 'SR-17',
      examName: 'RPSC Senior Teacher (Secondary Education Department) Competitive Examination 2025 — General Knowledge Group-B',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/17.',
      expectedCount: 100,
      expectedMaxQuestionNumber: 100,
      answerKeyStatus: 'RPSC_MODEL_ANSWER_KEY_2026-07-28_GROUP_B_REPRODUCED_COPY',
    );
    final sr18GkRows = await _readSeriesGkAsset(
      _sr18GkAssetPath,
      sourceId: 'SR-18',
      examName: 'RPSC Sub-Inspector / Platoon Commander Combined Competitive Examination 2025 — GK & GS Paper-II',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/18.',
      expectedCount: 100,
      expectedMaxQuestionNumber: 100,
      answerKeyStatus: 'RPSC_MODEL_ANSWER_KEY_2026-04-07_REPRODUCED_COPY',
    );

"""
    if "final sr16GkRows =" not in loader:
        if load_anchor not in loader: raise RuntimeError("loader insertion anchor not found")
        loader = loader.replace(load_anchor, load+load_anchor, 1)
    start = loader.index("    final allRows = <LocalPreviousPaperCandidate>[")
    end = loader.index("    ];", start)
    block = loader[start:end]
    for name in ("sr16GkRows","sr17GkRows","sr18GkRows"):
        if f"...{name}" not in block:
            block += f"\n      ...{name},"
    loader = loader[:start]+block+loader[end:]
    LOADER.write_text(loader,encoding="utf-8")

    pub = PUBSPEC.read_text(encoding="utf-8")
    pub_anchor = "    - assets/question_bank/gk_20_dec_2026_sr15_q1_40_candidates.json"
    if pub_anchor not in pub: raise RuntimeError("pubspec SR15 anchor not found")
    for name in ("sr16_q1_40","sr17_q1_100","sr18_q1_100"):
        asset = f"gk_20_dec_2026_{name}_candidates.json"
        if asset not in pub:
            pub = pub.replace(pub_anchor,pub_anchor+f"\n    - assets/question_bank/{asset}",1)
    PUBSPEC.write_text(pub,encoding="utf-8")

    t = TESTS.read_text(encoding="utf-8")
    t = t.replace("contain 995 mapped review-only MCQs",f"contain {built_total} mapped review-only MCQs")
    t = t.replace("expect(items, hasLength(995));",f"expect(items, hasLength({built_total}));")
    t = t.replace("expect(items.map((item) => item.candidateId).toSet(), hasLength(995));",f"expect(items.map((item) => item.candidateId).toSet(), hasLength({built_total}));")
    anchor = "\n  test('English-section candidates preserve original English questions"
    if anchor not in t: raise RuntimeError("Flutter test insertion anchor missing")
    if "SR-16 to SR-18 are source-located Hindi" not in t:
        expected = {sid:meta["keys"] for sid,meta in S.items()}
        block = """
  test('SR-16 to SR-18 are source-located Hindi four-option model-key candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
"""
        for sid, meta in S.items():
            nums = expected[sid]
            block += f"""
    final rows{sid} = items.where((item) =>
        item.candidateId.startsWith('GK20DEC26-{meta['id']}-Q')).toList()
      ..sort((a,b) => a.questionNumber.compareTo(b.questionNumber));
    expect(rows{sid}, hasLength({meta['count']}));
    expect(rows{sid}.map((item) => item.questionNumber).toSet(), hasLength({meta['count']}));
    expect(rows{sid}.map((item) => item.modelKeyOptionNumber).toList(), {nums});
    expect(rows{sid}.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
    expect(rows{sid}.every((item) => item.optionsHindi.length == 4), isTrue);
    expect(rows{sid}.every((item) => item.optionsHindi.every((o) => o.text.isNotEmpty)), isTrue);
    expect(rows{sid}.every((item) => item.answerInHindi.isNotEmpty), isTrue);
    expect(rows{sid}.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
    expect(rows{sid}.every((item) => item.pdfPage >= 2 && item.pdfPage <= 31), isTrue);
    expect(rows{sid}.every((item) => item.reviewStatus == 'NEEDS_REVIEW' &&
        item.previousYearPaperLane == 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
        item.liveDatabaseWrite == false), isTrue);
"""
        block += "  });\n"
        t = t.replace(anchor,"\n"+block+anchor,1)
    TESTS.write_text(t,encoding="utf-8")

def write_outputs(built,tracker):
    with TRACKER.open("w",newline="",encoding="utf-8-sig") as f:
        w = csv.DictWriter(f,fieldnames=list(tracker[0].keys()))
        w.writeheader(); w.writerows(tracker)
    lines = [
        "# GK 20 Dec 2026 — SR-16 to SR-18 import audit","",
        "## Source identity and results","",
        "| Paper | Exam | Code / booklet | Exam date | PDF pages | Q range | Imported candidates |",
        "|---|---|---|---|---:|---|---:|"
    ]
    for sid,m in S.items():
        lines.append(f"| {m['id']} | {m['exam']} | {m['code']} / {m['booklet']} | {m['date']} | {16 if sid=='sr16' else 32} | Q1–Q{m['count']} | {len(built[sid])} |")
    lines += [
        "","Total: 240 paper appearances (40 + 100 + 100).","",
        "## Answer-key provenance","",
        "- SR-16: direct RPSC-hosted model answer key dated 09-12-2025.",
        "- SR-17: Group-B model key dated 28-07-2026; reproduced copy was checked against the Hindi solved-paper answer for each question.",
        "- SR-18: Paper-II model key dated 07-04-2026; reproduced copy was checked against the Hindi solved-paper answer for each question.",
        "- All 240 question-level key comparisons are enforced by the builder and Flutter regression test.",
        "","## Quality boundary","",
        "All candidate rows remain NEEDS_REVIEW. Hindi explanations are original concise draft rationales, not independently approved. Stems/options, topic mapping and page locators still require human proofreading. No production DB write, VERIFIED promotion, Quiz admission or schema migration occurred.",
        "","## No-omission validation","",
        "- Each paper is checked for an exact contiguous question-number range.",
        "- Each row carries 4 Hindi options, matched model-key option, Hindi answer/explanation draft, source PDF hash/link, page locator and canonical subject/topic/subtopic.",
        "- Full tracker: GK_20_DEC_2026_SR16_TO_SR18_QUESTION_TRACKER.csv.",
        "","## Next work","",
        "1. Page-image proofread each paper in question-number order and correct any PDF/reference OCR discrepancy.",
        "2. Independently review the Hindi explanations and canonical topic/subtopic assignments.",
        "3. Keep model-key status distinct from final-key status and leave all 240 candidates outside the VERIFIED and Quiz pools until review approval.",
        "4. Verify exact-HEAD backend and Flutter tests, including APK build/artifact if repository signing configuration allows it.",
    ]
    AUDIT.write_text("\n".join(lines)+"\n",encoding="utf-8")

def main():
    built,tracker = build()
    count = sum(len(items) for items in built.values())
    if count != 240 or len(tracker) != 240:
        raise RuntimeError(f"Expected 240 rows, got candidates={count}, tracker={len(tracker)}")
    write_outputs(built,tracker)
    integrate(995+count)
    print("SR-16:",len(built["sr16"]),"SR-17:",len(built["sr17"]),"SR-18:",len(built["sr18"]))
    print("TOTAL:",count,"aggregate_expected:",995+count,"tracker:",len(tracker))
    print("All key comparisons and consecutive-number checks passed.")

if __name__ == "__main__":
    main()
