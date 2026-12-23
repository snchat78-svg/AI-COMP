#!/usr/bin/env python3
"""Build review-only Previous Paper candidates for GK SR-13 and SR-14.

Inputs are the page-wise OCR already committed under docs/sources/manual-paper-intake
and the Hindi question/explanation reference pages. The user's PDF remains the primary
source; reference pages are used for transcription and answer/explanation cross-check.
"""
from __future__ import annotations
import json, re, unicodedata, requests
from pathlib import Path
from bs4 import BeautifulSoup

ROOT = Path(".")
RAW = ROOT / "docs/sources/manual-paper-intake/raw-extraction/GK_20_DEC_2026_SR11_TO_SR15"
BANK = ROOT / "apps/mobile/assets/question_bank"
CATALOG = BANK / "rajasthan_offline_catalogue.json"
PUBSPEC = ROOT / "apps/mobile/pubspec.yaml"
LOADER = ROOT / "apps/mobile/lib/data/local_previous_paper_candidates.dart"
TESTS = ROOT / "apps/mobile/test/local_previous_paper_candidates_test.dart"

SOURCE = {
 "sr-11": {"path":"docs/sources/11. gk RPSC 20 dec 26.pdf","sha":"bb0873fd90444b6a9362225ef67f9a7c88e0d38391f96004a86f921311a0a62d"},
 "sr-12": {"path":"docs/sources/12.gk RPSC 20 Dec 26.pdf","sha":"5e27501cb8cc6ac12b1260259ce327b48d732b06b4009902563aab8ba2448b6c"},
 "sr-13": {"path":"docs/sources/13. gk rpsc 20 Dec 2026.pdf","sha":"57083c9373791f088418612ea52a72914a449f6d41b4779732d327d2f0097fb4"},
 "sr-14": {"path":"docs/sources/14. gk RPSC 20 dec26.pdf","sha":"0408a16799f6a95a5f396ad2a4f0ceae3154ce4d02ce8c63dd0dae4c0287304b"},
 "sr-15": {"path":"docs/sources/15. gk RPSC 20dec 26.pdf","sha":"0e6be0a2b0be77081a1578d488f407e38b42872fcb134c8bfb91adc678cc0c54"},
}

SR13_KEY = """1 1 2 3 3 1 4 2 5 3 6 2 7 1 8 3 9 3 10 4
11 2 12 1 13 4 14 1 15 4 16 1 17 4 18 2 19 4 20 3
21 3 22 1 23 2 24 3 25 1 26 2 27 1 28 4 29 3 30 1
31 x 32 1 33 3 34 3 35 1 36 2 37 2 38 1 39 4 40 3
41 4 42 3 43 3 44 4 45 1 46 1 47 2 48 2 49 4 50 2
51 1 52 4 53 3 54 1 55 2 56 3 57 1 58 1 59 4 60 2
61 3 62 1 63 3 64 4 65 1 66 2 67 1 68 1 69 4 70 1
71 3 72 3 73 2 74 1 75 4 76 1 77 2 78 2 79 4 80 3
81 4 82 1 83 2 84 3 85 3 86 1 87 1 88 x 89 1 90 3
91 1 92 3 93 2 94 1 95 4 96 4 97 2 98 3 99 3 100 3"""
SR14_KEY = """1 2 2 3 3 4 4 2 5 1 6 1 7 3 8 2 9 1 10 2
11 1 12 4 13 3 14 2 15 3 16 1 17 4 18 2 19 1 20 3
21 2 22 4 23 1 24 3 25 2 26 4 27 2 28 2 29 4 30 2
31 2 32 3 33 4 34 1 35 2 36 3 37 2 38 1 39 2 40 1
41 1 42 2 43 1 44 2 45 3 46 2 47 2 48 3 49 4 50 2
51 1 52 2 53 2 54 4 55 4 56 2 57 1 58 1 59 3 60 2
61 1 62 2 63 1 64 2 65 3 66 1 67 3 68 1 69 4 70 1
71 1 72 3 73 2 74 2 75 1 76 3 77 1 78 1 79 4 80 2
81 4 82 4 83 3 84 2 85 1 86 3 87 1 88 3 89 2 90 3
91 1 92 2 93 2 94 4 95 4 96 3 97 3 98 1 99 3 100 2"""

def parse_key(raw):
    vals = raw.split()
    out = {}
    for i in range(0, len(vals), 2):
        out[int(vals[i])] = None if vals[i+1].lower() == "x" else int(vals[i+1])
    return out

KEYS = {"sr13": parse_key(SR13_KEY), "sr14": parse_key(SR14_KEY)}
URLS = {
 "sr13":"https://pyqsaarthi.com/paper/rpsc-assistant-engineer-aen-gk-and-gs-pre-2024/",
 "sr14":"https://pyqsaarthi.com/paper/rpsc-senior-teacher-2nd-grade-gk-2025-20260714/",
}

def norm(s):
    return unicodedata.normalize("NFKC", s or "").lower()

def tokens(s):
    out=[]
    for w in norm(s).split():
        w=w.strip(".,:;!?|()[]{}—–\"'“”।")
        if len(w)>1 and w not in {"निम्नलिखित","में","से","कौन","क्या","किस","के","को","का","की","और","तथा","है","था","हेतु","संबंधित","वर्ष","भारत","राजस्थान","सही","विकल्प","उत्तर","चयन"}:
            out.append(w)
    return set(out)

def read_pages(sid):
    raw=(RAW/f"{sid}-all-pages.txt").read_text(encoding="utf-8")
    chunks=re.split(r"(?=^===== SR-\d+ \| PDF PAGE \d+)", raw, flags=re.M)
    pages={}
    for chunk in chunks:
        m=re.search(r"PDF PAGE (\d+)",chunk)
        if m: pages[int(m.group(1))]=chunk
    if len(pages)<20: raise RuntimeError(f"{sid} page OCR incomplete: {len(pages)} pages")
    return pages

def page_locator(stem, pages, extra=""):
    q=tokens(stem)
    scores=[]
    for pg, txt in pages.items():
        t=tokens(txt)
        scores.append((len(q&t)/max(1,len(q)),pg))
    scores.sort(reverse=True)
    if (not scores or scores[0][0] < 0.45) and extra:
        q=tokens(stem+" "+extra)
        scores=[]
        for pg, txt in pages.items():
            t=tokens(txt)
            scores.append((len(q&t)/max(1,len(q)),pg))
        scores.sort(reverse=True)
    if not scores or scores[0][0] < 0.20:
        raise RuntimeError(f"Could not safely locate PDF page for question: {stem[:100]} scores={scores[:3]}")
    return scores[0][1], scores[0][0]

def parse_html(sid):
    r=requests.get(URLS[sid],timeout=45,headers={"User-Agent":"Mozilla/5.0 AI-COMP research cross-check"})
    r.raise_for_status()
    soup=BeautifulSoup(r.text,"html.parser")
    arts=soup.select("article.q")
    if len(arts)!=100: raise RuntimeError(f"{sid}: expected 100 question articles, got {len(arts)}")
    parsed={}
    for art in arts:
        qn_match=re.search(r"Q\.(\d+)", art.select_one(".qn").get_text(" ",strip=True))
        if not qn_match: raise RuntimeError(f"{sid}: question number missing")
        qn=int(qn_match.group(1))
        stem=art.select_one(".qt").get_text(" ",strip=True)
        opts=[]
        for li in art.select("ol.op li"):
            b=li.find("b")
            letter=b.get_text(" ",strip=True).upper() if b else ""
            raw=li.get_text(" ",strip=True)
            text=raw[len(letter):].strip(" .:-") if letter and raw.startswith(letter) else raw.strip()
            opts.append({"key":str("ABCD".index(letter)+1) if letter in "ABCD" else "", "text":text})
        ca=art.select_one(".ca")
        answer_ref=ca.get_text(" ",strip=True) if ca else ""
        m=re.search(r"\(([A-D])\)",answer_ref)
        article_key=("ABCD".index(m.group(1))+1) if m else None
        exp=art.select_one(".ex")
        explanation=exp.get_text(" ",strip=True) if exp else ""
        if len(opts)!=4 or not stem or not explanation:
            raise RuntimeError(f"{sid} Q{qn}: incomplete Hindi stem/options/explanation")
        parsed[qn]={"stem":stem,"options":opts,"article_key":article_key,"answer_ref":answer_ref,"explanation":explanation}
    return parsed

# Concept ids for non-Rajasthan general studies and Educational Psychology. Existing Rajasthan
# concepts are reused wherever the question specifically concerns Rajasthan.
NEW_TAXONOMY = {
 "भारत सामान्य अध्ययन": {
  "भारत की राजव्यवस्था एवं संविधान": [
   ("संविधान एवं संवैधानिक प्रावधान","indian_polity_constitution"),
   ("आपदा प्रबंधन एवं आपदा प्राधिकरण","indian_governance_disaster_management"),
   ("संवैधानिक संस्थाएँ एवं निर्वाचन","indian_polity_constitutional_bodies"),
   ("न्यायपालिका एवं न्यायिक प्रक्रिया","indian_polity_judiciary"),
  ],
  "भारत का इतिहास एवं राष्ट्रीय आंदोलन": [
   ("प्राचीन एवं मध्यकालीन भारत","indian_history_ancient_medieval"),
   ("आधुनिक भारत एवं राष्ट्रीय आंदोलन","indian_history_modern_national_movement"),
   ("सामाजिक-सांस्कृतिक इतिहास","indian_history_culture"),
  ],
  "भारत का भूगोल एवं जनसंख्या": [
   ("भौतिक भूगोल, पर्वत एवं तटीय स्थलरूप","indian_geography_physical"),
   ("नदियाँ, जलवायु एवं मौसम","indian_geography_rivers_climate"),
   ("जनसंख्या एवं जनगणना","indian_geography_population"),
   ("मृदा, कृषि-भूगोल एवं भूमि उपयोग","indian_geography_soils_agriculture"),
  ],
  "भारतीय अर्थव्यवस्था एवं कृषि": [
   ("राष्ट्रीय अर्थव्यवस्था, बजट एवं वित्त","indian_economy_budget"),
   ("उद्योग, व्यापार एवं निर्यात","indian_economy_industry_trade"),
   ("कृषि, फसल एवं ग्रामीण योजनाएँ","indian_economy_agriculture"),
  ],
  "पर्यावरण एवं जैव-विविधता": [
   ("पर्यावरण कानून, जलवायु एवं प्रदूषण","indian_environment_laws_climate"),
   ("वन, जैव-विविधता एवं संरक्षण","indian_environment_biodiversity"),
  ],
  "विज्ञान एवं प्रौद्योगिकी": [
   ("भौतिक एवं रासायनिक विज्ञान","indian_science_physical_chemical"),
   ("जीव विज्ञान एवं स्वास्थ्य","indian_science_biology_health"),
   ("औषधीय वनस्पतियाँ एवं वनस्पति विज्ञान","indian_science_medicinal_plants"),
   ("अंतरिक्ष, रक्षा एवं प्रौद्योगिकी","indian_science_defence_technology"),
  ],
  "समसामयिक घटनाएँ एवं विविध": [
   ("खेल, पुरस्कार एवं समसामयिकी","indian_current_affairs_sports_awards"),
   ("कला, संस्कृति एवं धर्म","indian_culture_religion"),
   ("तर्कशक्ति एवं गणितीय अभियोग्यता","indian_reasoning_quantitative"),
   ("सामान्य अध्ययन — अन्य","indian_general_studies_misc"),
  ],
 },
 "शैक्षिक मनोविज्ञान": {
  "अधिगम एवं विकास": [
   ("अधिगम सिद्धांत एवं रचनावाद","educational_psychology_learning_theories"),
   ("बाल विकास एवं विकासात्मक सिद्धांत","educational_psychology_child_development"),
   ("अधिगम आवश्यकताएँ एवं कक्षा-अनुप्रयोग","educational_psychology_classroom_learning"),
  ],
  "बुद्धि, सृजनात्मकता एवं व्यक्तित्व": [
   ("बुद्धि एवं बहुबुद्धि सिद्धांत","educational_psychology_intelligence"),
   ("सृजनात्मकता एवं नवाचार","educational_psychology_creativity"),
   ("व्यक्तित्व एवं व्यक्तित्व सिद्धांत","educational_psychology_personality"),
  ],
  "प्रेरणा, संवेग एवं नैतिक विकास": [
   ("प्रेरणा एवं अभिप्रेरक","educational_psychology_motivation"),
   ("संवेग एवं संवेगात्मक बुद्धिमत्ता","educational_psychology_emotions"),
   ("नैतिक एवं सामाजिक विकास","educational_psychology_moral_social_development"),
  ],
  "समावेशी शिक्षा": [
   ("सार्वभौमिक अधिगम अभिकल्पना एवं समावेशन","educational_psychology_inclusive_education"),
  ],
 },
}

def ensure_taxonomy():
    data=json.loads(CATALOG.read_text(encoding="utf-8"))
    existing={sub["subject_id"]:sub for sub in data["subjects"]}
    for subject, groups in NEW_TAXONOMY.items():
        sid=subject
        if sid not in existing:
            obj={"subject_id":sid,"subject_label":sid,"topic_groups":[]}
            data["subjects"].append(obj); existing[sid]=obj
        seen={g["topic_name"]:g for g in existing[sid]["topic_groups"]}
        for topic, subs in groups.items():
            if topic not in seen:
                g={"topic_name":topic,"subtopics":[]}
                existing[sid]["topic_groups"].append(g); seen[topic]=g
            known={x["concept_id"] for x in seen[topic]["subtopics"]}
            for label,suffix in subs:
                cid="catalog."+suffix
                if cid not in known:
                    seen[topic]["subtopics"].append({"label":label,"concept_id":cid})
    CATALOG.write_text(json.dumps(data,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")

def C(suffix): return "catalog."+suffix

def map_question(sid, qn, stem):
    t=norm(stem)
    # SR-14 Q49 is India current-affairs, not education psychology.
    if sid=="sr14" and qn==49:
        return "भारत सामान्य अध्ययन","समसामयिक घटनाएँ एवं विविध","सामान्य अध्ययन — अन्य",C("indian_general_studies_misc")
    # Educational Psychology: SR-14's dedicated education-psychology section.
    if sid=="sr14" and 46<=qn<=66:
        if re.search(r"फ्रायड|व्यक्तित्व|शीलगुण",t): return "शैक्षिक मनोविज्ञान","बुद्धि, सृजनात्मकता एवं व्यक्तित्व","व्यक्तित्व एवं व्यक्तित्व सिद्धांत",C("educational_psychology_personality")
        if re.search(r"मनो-सामाजिक प्रेरक|उपलब्धि की आवश्यकता|संबद्धता की आवश्यकता|प्रेरणा",t): return "शैक्षिक मनोविज्ञान","प्रेरणा, संवेग एवं नैतिक विकास","प्रेरणा एवं अभिप्रेरक",C("educational_psychology_motivation")
        if re.search(r"कोहलबर्ग|नैतिक विकास|नैतिक आचरण|नैतिक निर्णय",t): return "शैक्षिक मनोविज्ञान","प्रेरणा, संवेग एवं नैतिक विकास","नैतिक एवं सामाजिक विकास",C("educational_psychology_moral_social_development")
        if re.search(r"संवेग|भावना|भावनाओं",t): return "शैक्षिक मनोविज्ञान","प्रेरणा, संवेग एवं नैतिक विकास","संवेग एवं संवेगात्मक बुद्धिमत्ता",C("educational_psychology_emotions")
        if re.search(r"प्रेरणा|प्रेरक|उपलब्धि",t): return "शैक्षिक मनोविज्ञान","प्रेरणा, संवेग एवं नैतिक विकास","प्रेरणा एवं अभिप्रेरक",C("educational_psychology_motivation")
        if re.search(r"गार्डनर|बुद्धिमत्ता|बुद्धि",t): return "शैक्षिक मनोविज्ञान","बुद्धि, सृजनात्मकता एवं व्यक्तित्व","बुद्धि एवं बहुबुद्धि सिद्धांत",C("educational_psychology_intelligence")
        if re.search(r"सृजनात्मक|कल्पना|जिज्ञासा|नवाचार",t): return "शैक्षिक मनोविज्ञान","बुद्धि, सृजनात्मकता एवं व्यक्तित्व","सृजनात्मकता एवं नवाचार",C("educational_psychology_creativity")
        if re.search(r"यू\.डी\.एल|udl|समावेशी",t): return "शैक्षिक मनोविज्ञान","समावेशी शिक्षा","सार्वभौमिक अधिगम अभिकल्पना एवं समावेशन",C("educational_psychology_inclusive_education")
        if re.search(r"विकास",t) and not re.search(r"विकास दर|विकास परियोजना",t): return "शैक्षिक मनोविज्ञान","अधिगम एवं विकास","बाल विकास एवं विकासात्मक सिद्धांत",C("educational_psychology_child_development")
        return "शैक्षिक मनोविज्ञान","अधिगम एवं विकास","अधिगम सिद्धांत एवं रचनावाद",C("educational_psychology_learning_theories")

    # Question-specific exceptions where the same Hindi keyword could otherwise
    # incorrectly route an India-level question into a Rajasthan topic.
    manual = {
      ("sr13", 1): ("भारत सामान्य अध्ययन","भारत का भूगोल एवं जनसंख्या","जनसंख्या एवं जनगणना",C("indian_geography_population")),
      ("sr13", 4): ("भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","उद्योग, व्यापार एवं निर्यात",C("indian_economy_industry_trade")),
      ("sr13", 16): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","आधुनिक भारत एवं राष्ट्रीय आंदोलन",C("indian_history_modern_national_movement")),
      ("sr13", 20): ("भारत सामान्य अध्ययन","भारत की राजव्यवस्था एवं संविधान","संविधान एवं संवैधानिक प्रावधान",C("indian_polity_constitution")),
      ("sr13", 33): ("भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","राष्ट्रीय अर्थव्यवस्था, बजट एवं वित्त",C("indian_economy_budget")),
      ("sr13", 34): ("भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","राष्ट्रीय अर्थव्यवस्था, बजट एवं वित्त",C("indian_economy_budget")),
      ("sr13", 35): ("भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","कृषि, फसल एवं ग्रामीण योजनाएँ",C("indian_economy_agriculture")),
      ("sr13", 38): ("भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","राष्ट्रीय अर्थव्यवस्था, बजट एवं वित्त",C("indian_economy_budget")),
      ("sr13", 71): ("भारत सामान्य अध्ययन","भारत की राजव्यवस्था एवं संविधान","संवैधानिक संस्थाएँ एवं निर्वाचन",C("indian_polity_constitutional_bodies")),
      ("sr13", 72): ("भारत सामान्य अध्ययन","समसामयिक घटनाएँ एवं विविध","खेल, पुरस्कार एवं समसामयिकी",C("indian_current_affairs_sports_awards")),
      ("sr13", 74): ("भारत सामान्य अध्ययन","समसामयिक घटनाएँ एवं विविध","खेल, पुरस्कार एवं समसामयिकी",C("indian_current_affairs_sports_awards")),
      ("sr13", 75): ("भारत सामान्य अध्ययन","समसामयिक घटनाएँ एवं विविध","खेल, पुरस्कार एवं समसामयिकी",C("indian_current_affairs_sports_awards")),
      ("sr13", 76): ("भारत सामान्य अध्ययन","समसामयिक घटनाएँ एवं विविध","खेल, पुरस्कार एवं समसामयिकी",C("indian_current_affairs_sports_awards")),
      ("sr13", 87): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","प्राचीन एवं मध्यकालीन भारत",C("indian_history_ancient_medieval")),
      ("sr13", 89): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","प्राचीन एवं मध्यकालीन भारत",C("indian_history_ancient_medieval")),
      ("sr13", 90): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","प्राचीन एवं मध्यकालीन भारत",C("indian_history_ancient_medieval")),
      ("sr13", 91): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","आधुनिक भारत एवं राष्ट्रीय आंदोलन",C("indian_history_modern_national_movement")),
      ("sr13", 92): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","आधुनिक भारत एवं राष्ट्रीय आंदोलन",C("indian_history_modern_national_movement")),
      ("sr13", 93): ("भारत सामान्य अध्ययन","समसामयिक घटनाएँ एवं विविध","कला, संस्कृति एवं धर्म",C("indian_culture_religion")),
      ("sr13", 94): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","आधुनिक भारत एवं राष्ट्रीय आंदोलन",C("indian_history_modern_national_movement")),
      ("sr13", 95): ("भारत सामान्य अध्ययन","विज्ञान एवं प्रौद्योगिकी","अंतरिक्ष, रक्षा एवं प्रौद्योगिकी",C("indian_science_defence_technology")),
      ("sr13", 96): ("भारत सामान्य अध्ययन","भारत का भूगोल एवं जनसंख्या","भौतिक भूगोल, पर्वत एवं तटीय स्थलरूप",C("indian_geography_physical")),
      ("sr13", 97): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","आधुनिक भारत एवं राष्ट्रीय आंदोलन",C("indian_history_modern_national_movement")),
      ("sr13", 98): ("भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","कृषि, फसल एवं ग्रामीण योजनाएँ",C("indian_economy_agriculture")),
      ("sr13", 99): ("भारत सामान्य अध्ययन","भारत का भूगोल एवं जनसंख्या","मृदा, कृषि-भूगोल एवं भूमि उपयोग",C("indian_geography_soils_agriculture")),
      ("sr13",100): ("भारत सामान्य अध्ययन","भारत का भूगोल एवं जनसंख्या","नदियाँ, जलवायु एवं मौसम",C("indian_geography_rivers_climate")),
      ("sr14", 16): ("भारत सामान्य अध्ययन","भारत का भूगोल एवं जनसंख्या","भौतिक भूगोल, पर्वत एवं तटीय स्थलरूप",C("indian_geography_physical")),
      ("sr14", 20): ("भारत सामान्य अध्ययन","भारत का भूगोल एवं जनसंख्या","जनसंख्या एवं जनगणना",C("indian_geography_population")),
      ("sr14", 23): ("भारत सामान्य अध्ययन","भारत का भूगोल एवं जनसंख्या","नदियाँ, जलवायु एवं मौसम",C("indian_geography_rivers_climate")),
      ("sr14", 24): ("भारत सामान्य अध्ययन","पर्यावरण एवं जैव-विविधता","वन, जैव-विविधता एवं संरक्षण",C("indian_environment_biodiversity")),
      ("sr14", 25): ("भारत सामान्य अध्ययन","भारत का भूगोल एवं जनसंख्या","भौतिक भूगोल, पर्वत एवं तटीय स्थलरूप",C("indian_geography_physical")),
      ("sr14", 26): ("भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","कृषि, फसल एवं ग्रामीण योजनाएँ",C("indian_economy_agriculture")),
      ("sr14", 27): ("भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","उद्योग, व्यापार एवं निर्यात",C("indian_economy_industry_trade")),
      ("sr14", 28): ("भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","उद्योग, व्यापार एवं निर्यात",C("indian_economy_industry_trade")),
      ("sr14", 29): ("भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","उद्योग, व्यापार एवं निर्यात",C("indian_economy_industry_trade")),
      ("sr14", 30): ("भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","राष्ट्रीय अर्थव्यवस्था, बजट एवं वित्त",C("indian_economy_budget")),
      ("sr14", 31): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","आधुनिक भारत एवं राष्ट्रीय आंदोलन",C("indian_history_modern_national_movement")),
      ("sr14", 32): ("भारत सामान्य अध्ययन","भारत की राजव्यवस्था एवं संविधान","संविधान एवं संवैधानिक प्रावधान",C("indian_polity_constitution")),
      ("sr14", 33): ("भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","कृषि, फसल एवं ग्रामीण योजनाएँ",C("indian_economy_agriculture")),
      ("sr14", 35): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","आधुनिक भारत एवं राष्ट्रीय आंदोलन",C("indian_history_modern_national_movement")),
      ("sr14", 36): ("भारत सामान्य अध्ययन","भारत की राजव्यवस्था एवं संविधान","संविधान एवं संवैधानिक प्रावधान",C("indian_polity_constitution")),
      ("sr14", 37): ("भारत सामान्य अध्ययन","भारत की राजव्यवस्था एवं संविधान","संविधान एवं संवैधानिक प्रावधान",C("indian_polity_constitution")),
      ("sr14", 38): ("भारत सामान्य अध्ययन","भारत की राजव्यवस्था एवं संविधान","संविधान एवं संवैधानिक प्रावधान",C("indian_polity_constitution")),
      ("sr14", 39): ("भारत सामान्य अध्ययन","भारत की राजव्यवस्था एवं संविधान","संविधान एवं संवैधानिक प्रावधान",C("indian_polity_constitution")),
      ("sr14", 40): ("भारत सामान्य अध्ययन","भारत की राजव्यवस्था एवं संविधान","संविधान एवं संवैधानिक प्रावधान",C("indian_polity_constitution")),
      ("sr14", 41): ("भारत सामान्य अध्ययन","भारत की राजव्यवस्था एवं संविधान","संविधान एवं संवैधानिक प्रावधान",C("indian_polity_constitution")),
      ("sr14", 42): ("भारत सामान्य अध्ययन","भारत की राजव्यवस्था एवं संविधान","संवैधानिक संस्थाएँ एवं निर्वाचन",C("indian_polity_constitutional_bodies")),
      ("sr14", 43): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","आधुनिक भारत एवं राष्ट्रीय आंदोलन",C("indian_history_modern_national_movement")),
      ("sr14", 44): ("भारत सामान्य अध्ययन","समसामयिक घटनाएँ एवं विविध","खेल, पुरस्कार एवं समसामयिकी",C("indian_current_affairs_sports_awards")),
      ("sr14", 45): ("भारत सामान्य अध्ययन","भारत की राजव्यवस्था एवं संविधान","न्यायपालिका एवं न्यायिक प्रक्रिया",C("indian_polity_judiciary")),
      ("sr14", 67): ("भारत सामान्य अध्ययन","भारत का भूगोल एवं जनसंख्या","नदियाँ, जलवायु एवं मौसम",C("indian_geography_rivers_climate")),
      ("sr14", 69): ("भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","कृषि, फसल एवं ग्रामीण योजनाएँ",C("indian_economy_agriculture")),
      ("sr14", 87): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","प्राचीन एवं मध्यकालीन भारत",C("indian_history_ancient_medieval")),
      ("sr14", 88): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","आधुनिक भारत एवं राष्ट्रीय आंदोलन",C("indian_history_modern_national_movement")),
      ("sr14", 89): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","प्राचीन एवं मध्यकालीन भारत",C("indian_history_ancient_medieval")),
      ("sr14", 90): ("भारत सामान्य अध्ययन","समसामयिक घटनाएँ एवं विविध","कला, संस्कृति एवं धर्म",C("indian_culture_religion")),
      ("sr14", 91): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","आधुनिक भारत एवं राष्ट्रीय आंदोलन",C("indian_history_modern_national_movement")),
      ("sr14", 92): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","आधुनिक भारत एवं राष्ट्रीय आंदोलन",C("indian_history_modern_national_movement")),
      ("sr14", 93): ("भारत सामान्य अध्ययन","समसामयिक घटनाएँ एवं विविध","कला, संस्कृति एवं धर्म",C("indian_culture_religion")),
      ("sr14", 94): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","आधुनिक भारत एवं राष्ट्रीय आंदोलन",C("indian_history_modern_national_movement")),
      ("sr14", 95): ("भारत सामान्य अध्ययन","विज्ञान एवं प्रौद्योगिकी","अंतरिक्ष, रक्षा एवं प्रौद्योगिकी",C("indian_science_defence_technology")),
      ("sr14", 96): ("भारत सामान्य अध्ययन","भारत का भूगोल एवं जनसंख्या","भौतिक भूगोल, पर्वत एवं तटीय स्थलरूप",C("indian_geography_physical")),
      ("sr14", 97): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","आधुनिक भारत एवं राष्ट्रीय आंदोलन",C("indian_history_modern_national_movement")),
      ("sr14", 98): ("भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","कृषि, फसल एवं ग्रामीण योजनाएँ",C("indian_economy_agriculture")),
      ("sr14", 99): ("भारत सामान्य अध्ययन","भारत का भूगोल एवं जनसंख्या","मृदा, कृषि-भूगोल एवं भूमि उपयोग",C("indian_geography_soils_agriculture")),
      ("sr14",100): ("राजस्थान इतिहास","राजस्थान के प्रमुख व्यक्तित्व","राजस्थान के प्रमुख व्यक्तित्व",C("rajasthan_history_important_personalities_rajasthan_important_personalities")),
      ("sr13",15): ("राजस्थान इतिहास","ऐतिहासिक प्रदेश एवं क्षेत्रीय नाम","ऐतिहासिक भौगोलिक प्रदेश",C("rajasthan_history_historical_regions_historical_regional_names")),
      ("sr13",21): ("भारत सामान्य अध्ययन","भारत की राजव्यवस्था एवं संविधान","संविधान एवं संवैधानिक प्रावधान",C("indian_polity_constitution")),
      ("sr13",22): ("भारत सामान्य अध्ययन","भारत की राजव्यवस्था एवं संविधान","न्यायपालिका एवं न्यायिक प्रक्रिया",C("indian_polity_judiciary")),
      ("sr13",23): ("भारत सामान्य अध्ययन","भारत की राजव्यवस्था एवं संविधान","संविधान एवं संवैधानिक प्रावधान",C("indian_polity_constitution")),
      ("sr13",25): ("राजस्थान राजव्यवस्था एवं प्रशासन","राज्य सरकार","राज्य विधानमंडल",C("rajasthan_polity_and_administration_state_government_state_legislature")),
      ("sr13",27): ("भारत सामान्य अध्ययन","भारत की राजव्यवस्था एवं संविधान","आपदा प्रबंधन एवं आपदा प्राधिकरण",C("indian_governance_disaster_management")),
      ("sr13",28): ("राजस्थान राजव्यवस्था एवं प्रशासन","राज्य सरकार","मुख्यमंत्री एवं मंत्रिपरिषद",C("rajasthan_polity_and_administration_state_government_chief_minister_and_council_of_ministers")),
      ("sr13",30): ("राजस्थान राजव्यवस्था एवं प्रशासन","स्थानीय स्वशासन","नगर निगम एवं नगर परिषद",C("rajasthan_polity_and_administration_local_self_government_municipal_corporation_and_council")),
      ("sr13",32): ("राजस्थान राजव्यवस्था एवं प्रशासन","संवैधानिक एवं वैधानिक निकाय","लोकायुक्त",C("rajasthan_polity_and_administration_constitutional_and_statutory_bodies_lokayukta")),
      ("sr13",39): ("राजस्थान कला एवं संस्कृति","लोक नृत्य एवं संगीत","राजस्थान के लोकगीत",C("rajasthan_art_and_culture_folk_dance_and_music_folk_songs")),
      ("sr13",41): ("राजस्थान भूगोल","झीलें, बाँध एवं नहरें","भूजल संरक्षण एवं जल जीवन मिशन",C("rajasthan_geography_lakes_dams_and_canals_groundwater_conservation_and_jal_jeevan")),
      ("sr13",43): ("राजस्थान कला एवं संस्कृति","महत्वपूर्ण पर्यटन स्थल","जिलावार पर्यटन स्थल",C("rajasthan_art_and_culture_tourism_and_important_places_district_wise_tourist_places")),
      ("sr13",63): ("राजस्थान अर्थव्यवस्था","कृषि एवं पशुपालन","कृषि एवं पशुपालक कल्याण योजनाएँ",C("rajasthan_economy_agriculture_and_livestock_agricultural_and_livestock_welfare_schemes")),
      ("sr13",64): ("राजस्थान अर्थव्यवस्था","योजना एवं विकास","पंच गौरव कार्यक्रम एवं जिला नियोजन",C("rajasthan_economy_planning_and_development_panch_gaurav_program")),
      ("sr13",67): ("राजस्थान अर्थव्यवस्था","कृषि एवं पशुपालन","पशुपालन",C("rajasthan_economy_agriculture_and_livestock_animal_husbandry")),
      ("sr13",68): ("भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","कृषि, फसल एवं ग्रामीण योजनाएँ",C("indian_economy_agriculture")),
      ("sr13",72): ("भारत सामान्य अध्ययन","विज्ञान एवं प्रौद्योगिकी","अंतरिक्ष, रक्षा एवं प्रौद्योगिकी",C("indian_science_defence_technology")),
      ("sr13",73): ("राजस्थान अर्थव्यवस्था","पर्यटन एवं सेवाएँ","पर्यटन अर्थव्यवस्था",C("rajasthan_economy_tourism_and_services_tourism_economy")),
      ("sr13",77): ("राजस्थान इतिहास","ऐतिहासिक प्रदेश एवं क्षेत्रीय नाम","ऐतिहासिक भौगोलिक प्रदेश",C("rajasthan_history_historical_regions_historical_regional_names")),
      ("sr13",88): ("भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","प्राचीन एवं मध्यकालीन भारत",C("indian_history_ancient_medieval")),
      ("sr14",6): ("भारत सामान्य अध्ययन","समसामयिक घटनाएँ एवं विविध","सामान्य अध्ययन — अन्य",C("indian_general_studies_misc")),
      ("sr14",7): ("राजस्थान अर्थव्यवस्था","कृषि एवं पशुपालन","पशुपालन",C("rajasthan_economy_agriculture_and_livestock_animal_husbandry")),
      ("sr14",8): ("राजस्थान अर्थव्यवस्था","ऊर्जा एवं आधारभूत संरचना","सौर ऊर्जा",C("rajasthan_economy_energy_and_infrastructure_solar_energy")),
      ("sr14",14): ("राजस्थान भूगोल","झीलें, बाँध एवं नहरें","भूजल संरक्षण एवं जल जीवन मिशन",C("rajasthan_geography_lakes_dams_and_canals_groundwater_conservation_and_jal_jeevan")),
      ("sr14",17): ("भारत सामान्य अध्ययन","भारत की राजव्यवस्था एवं संविधान","न्यायपालिका एवं न्यायिक प्रक्रिया",C("indian_polity_judiciary")),
      ("sr14",19): ("भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","राष्ट्रीय अर्थव्यवस्था, बजट एवं वित्त",C("indian_economy_budget")),
      ("sr14",21): ("भारत सामान्य अध्ययन","पर्यावरण एवं जैव-विविधता","पर्यावरण कानून, जलवायु एवं प्रदूषण",C("indian_environment_laws_climate")),
      ("sr14",49): ("भारत सामान्य अध्ययन","समसामयिक घटनाएँ एवं विविध","सामान्य अध्ययन — अन्य",C("indian_general_studies_misc")),
      ("sr14",90): ("राजस्थान कला एवं संस्कृति","मेले एवं त्योहार","अन्य प्रमुख मेले",C("rajasthan_art_and_culture_fairs_and_festivals_other_major_fairs")),
      ("sr14",60): ("शैक्षिक मनोविज्ञान","प्रेरणा, संवेग एवं नैतिक विकास","प्रेरणा एवं अभिप्रेरक",C("educational_psychology_motivation")),
      ("sr14",62): ("शैक्षिक मनोविज्ञान","अधिगम एवं विकास","बाल विकास एवं विकासात्मक सिद्धांत",C("educational_psychology_child_development")),
      ("sr14",73): ("राजस्थान कला एवं संस्कृति","लोक नृत्य एवं संगीत","अन्य लोक नृत्य",C("rajasthan_art_and_culture_folk_dance_and_music_other_folk_dances")),
      ("sr14",75): ("राजस्थान अर्थव्यवस्था","कृषि एवं पशुपालन","पशुपालन",C("rajasthan_economy_agriculture_and_livestock_animal_husbandry")),
      ("sr14",84): ("राजस्थान इतिहास","स्वतंत्रता आंदोलन एवं राजस्थान का एकीकरण","राजस्थान में 1857 का विद्रोह",C("rajasthan_history_freedom_movement_and_integration_revolt_of_1857_in_rajasthan")),
      ("sr14",85): ("राजस्थान इतिहास","ऐतिहासिक प्रदेश एवं क्षेत्रीय नाम","ऐतिहासिक भौगोलिक प्रदेश",C("rajasthan_history_historical_regions_historical_regional_names")),
      ("sr14",86): ("राजस्थान कला एवं संस्कृति","भाषा, जनजातियाँ एवं परंपराएँ","लोकदेवता एवं लोकदेवियाँ",C("rajasthan_art_and_culture_language_tribes_and_traditions_folk_deities")),
      ("sr14",87): ("राजस्थान कला एवं संस्कृति","भाषा, जनजातियाँ एवं परंपराएँ","संत एवं संप्रदाय",C("rajasthan_art_and_culture_language_tribes_and_traditions_saints_and_sects")),
      ("sr14",88): ("राजस्थान इतिहास","किसान एवं जनजातीय आंदोलन","बिजौलिया किसान आंदोलन",C("rajasthan_history_peasant_and_tribal_movements_bijolia_movement")),
      ("sr14",89): ("राजस्थान कला एवं संस्कृति","चित्रकला एवं हस्तशिल्प","अन्य राजस्थानी चित्रशैलियाँ",C("rajasthan_art_and_culture_painting_and_handicrafts_other_painting_styles")),
      ("sr14",91): ("राजस्थान कला एवं संस्कृति","महत्वपूर्ण पर्यटन स्थल","जिलावार पर्यटन स्थल",C("rajasthan_art_and_culture_tourism_and_important_places_district_wise_tourist_places")),
      ("sr14",92): ("राजस्थान कला एवं संस्कृति","लोक नृत्य एवं संगीत","अन्य लोक नृत्य",C("rajasthan_art_and_culture_folk_dance_and_music_other_folk_dances")),
      ("sr14",93): ("राजस्थान कला एवं संस्कृति","शिक्षा एवं साहित्य","राजस्थान के इतिहासकार एवं ऐतिहासिक ग्रंथ",C("rajasthan_art_and_culture_education_and_literature_historians_and_historical_texts")),
      ("sr14",94): ("राजस्थान इतिहास","स्वतंत्रता आंदोलन एवं राजस्थान का एकीकरण","स्वतंत्रता सेनानी",C("rajasthan_history_freedom_movement_and_integration_freedom_fighters")),
      ("sr14",95): ("राजस्थान कला एवं संस्कृति","सामाजिक जीवन एवं परंपराएँ","पारंपरिक वेशभूषा एवं पगड़ियाँ",C("rajasthan_art_and_culture_social_life_traditional_clothing")),
      ("sr14",96): ("राजस्थान राजव्यवस्था एवं प्रशासन","राज्य सरकार","राज्यपाल",C("rajasthan_polity_and_administration_state_government_governor")),
      ("sr14",97): ("राजस्थान राजव्यवस्था एवं प्रशासन","राज्य सरकार","मुख्यमंत्री एवं मंत्रिपरिषद",C("rajasthan_polity_and_administration_state_government_chief_minister_and_council_of_ministers")),
      ("sr14",98): ("राजस्थान राजव्यवस्था एवं प्रशासन","राज्य सरकार","राज्यपाल",C("rajasthan_polity_and_administration_state_government_governor")),
      ("sr14",99): ("राजस्थान राजव्यवस्था एवं प्रशासन","राज्य सरकार","राज्य विधानमंडल",C("rajasthan_polity_and_administration_state_government_state_legislature")),
    }
    if (sid, qn) in manual:
        return manual[(sid, qn)]

    # Exact Rajasthan administration topics (SR-14 first section and SR-13 mixed GK).
    if re.search(r"पंचायत|जिला परिषद|पंचायती राज|ग्राम पंचायत",t):
        return "राजस्थान राजव्यवस्था एवं प्रशासन","स्थानीय स्वशासन","पंचायती राज",C("rajasthan_polity_and_administration_local_self_government_panchayati_raj")
    if re.search(r"उच्च न्यायालय|हाई कोर्ट|मुख्य न्यायाधीश",t):
        return "राजस्थान राजव्यवस्था एवं प्रशासन","राज्य सरकार","राजस्थान उच्च न्यायालय",C("rajasthan_polity_and_administration_state_government_rajasthan_high_court")
    if re.search(r"नगरपालिका|नगर पालिका|नगर परिषद|नगर निगम",t):
        return "राजस्थान राजव्यवस्था एवं प्रशासन","स्थानीय स्वशासन","नगर निगम एवं नगर परिषद",C("rajasthan_polity_and_administration_local_self_government_municipal_corporation_and_council")
    if re.search(r"लोक सेवा आयोग|आर\.पी\.एस\.सी|rpsc",t):
        return "राजस्थान राजव्यवस्था एवं प्रशासन","संवैधानिक एवं वैधानिक निकाय","राजस्थान लोक सेवा आयोग",C("rajasthan_polity_and_administration_constitutional_and_statutory_bodies_rpsc")
    if re.search(r"लोकायुक्त",t):
        return "राजस्थान राजव्यवस्था एवं प्रशासन","संवैधानिक एवं वैधानिक निकाय","लोकायुक्त",C("rajasthan_polity_and_administration_constitutional_and_statutory_bodies_lokayukta")
    if re.search(r"राजस्थान उच्च न्यायालय",t):
        return "राजस्थान राजव्यवस्था एवं प्रशासन","राज्य सरकार","राजस्थान उच्च न्यायालय",C("rajasthan_polity_and_administration_state_government_rajasthan_high_court")
    if re.search(r"राज्यपाल|राज्य वित्त आयोग|मुख्यमंत्री",t) and "भारत के संविधान" not in t:
        return "राजस्थान राजव्यवस्था एवं प्रशासन","राज्य सरकार","राज्यपाल एवं राज्य कार्यपालिका",C("rajasthan_polity_and_administration_state_government_governor")
    if re.search(r"जिला कलेक्टर|राज्य महिला आयोग|राज्य विधिक सेवा|राज्य प्रशासन|समाधान साथी|ज्ञान भारतम|संपूर्णता अभियान",t):
        return "राजस्थान राजव्यवस्था एवं प्रशासन","राज्य प्रशासन एवं जनसेवाएँ","प्रशासनिक संस्थाएँ, सेवाएँ एवं राज्य पहल",C("rajasthan_polity_and_administration_state_government_chief_minister_and_council_of_ministers")

    # Rajasthan geography and economy.
    if re.search(r"अरावली|नाग पहाड़|सज्जनगढ़|पर्वत शिखर|रघुनाथगढ़|लीलागढ़",t):
        return "राजस्थान भूगोल","स्थिति एवं भौतिक स्वरूप","अरावली पर्वतमाला",C("rajasthan_geography_location_and_physical_features_aravalli_range")
    if re.search(r"जयसमन्द|जयसमंद|झील",t):
        return "राजस्थान भूगोल","झीलें, बाँध एवं नहरें","अन्य प्रमुख झीलें",C("rajasthan_geography_lakes_dams_and_canals_other_major_lakes")
    if re.search(r"नदी|बैराज|नहर|सिंचाई परियोजना|जलवायु|वायुदाब|वर्षा|कोपेन|सूखा",t):
        if re.search(r"नदी|बैराज",t):
            return "राजस्थान भूगोल","नदियाँ एवं अपवाह तंत्र","अपवाह बेसिन एवं नदी वर्गीकरण",C("rajasthan_geography_rivers_and_drainage_river_basin_classification")
        if re.search(r"नहर|सिंचाई परियोजना",t):
            return "राजस्थान भूगोल","कृषि एवं संसाधन","सिंचाई",C("rajasthan_geography_agriculture_and_resources_irrigation")
        return "राजस्थान भूगोल","जलवायु एवं पर्यावरण","जलवायु प्रदेश",C("rajasthan_geography_climate_and_environment_climate_regions")
    if re.search(r"मृदा|काली मिट्टी|मिट्टी",t):
        return "राजस्थान भूगोल","जलवायु एवं पर्यावरण","मृदाएँ",C("rajasthan_geography_climate_and_environment_soils")
    if re.search(r"वन क्षेत्र|वन विभाग|वन स्थिति|वन रिपोर्ट|राष्ट्रीय उद्यान|अभयारण्य|बायोस्फीयर",t):
        return "राजस्थान भूगोल","जलवायु एवं पर्यावरण","प्राकृतिक वनस्पति एवं संरक्षित क्षेत्र",C("rajasthan_geography_climate_and_environment_natural_vegetation")
    if re.search(r"जनगणना|जनसंख्या|बाल लिंगानुपात|जनजाति",t):
        return "राजस्थान भूगोल","जनसंख्या एवं मानव भूगोल","जनगणना 2011 की मूल बातें",C("rajasthan_geography_population_and_human_geography_census_2011_basics")
    if re.search(r"पशु|पशुधन|भेड़|भेड़ों|दुग्ध|दूध उत्पादन|पशुगणना|पशुधन अनुसंधान",t):
        return "राजस्थान अर्थव्यवस्था","कृषि एवं पशुपालन","पशुपालन एवं पशुधन",C("rajasthan_economy_agriculture_and_livestock_animal_husbandry")
    if re.search(r"खनिज|ताँबा|मैंगनीज|लौह अयस्क|सीसा|जस्ता|कुल्टी|हीरापुर|सीमेंट उद्योग",t):
        return "राजस्थान भूगोल","कृषि एवं संसाधन","खनिज एवं औद्योगिक संसाधन",C("rajasthan_geography_agriculture_and_resources_metallic_minerals")
    if re.search(r"पर्यटन|पर्यटक|विश्व धरोहर|किला|किलों",t):
        return "राजस्थान कला एवं संस्कृति","महत्वपूर्ण पर्यटन स्थल","जिलावार पर्यटन स्थल",C("rajasthan_art_and_culture_tourism_and_important_places_district_wise_tourist_places")
    if re.search(r"सीमेण्ट|सीमेंट|उद्योग|रिफाइनरी|औद्योगिक|निर्यात|आयात|बंदरगाह|पार्क|ज़ोन|एक जिला एक उत्पाद|बजट|जीएसडीपी|आर्थिक समीक्षा|मनरेगा|किसान|कृषि|फसल|काजरी|सौर ऊर्जा|पवन ऊर्जा|डाटा सेंटर|डेटा सेंटर|रोजगार",t):
        return "राजस्थान अर्थव्यवस्था","खनिज एवं उद्योग","औद्योगिक क्षेत्र एवं उद्योग",C("rajasthan_economy_minerals_and_industry_industrial_areas")
    if re.search(r"राजस्थली|हस्तशिल्प|कारीगर|चित्रकला|कला केन्द्र|कला केंद्र|लोक कला|लोक-गायक|लोक नृत्य|राई|रसिया|फाग|बीजण|पपैयो|संगीत",t):
        return "राजस्थान कला एवं संस्कृति","चित्रकला एवं हस्तशिल्प","राजस्थान की लोककलाएँ",C("rajasthan_art_and_culture_painting_and_handicrafts_folk_art_forms")
    if re.search(r"सन्त|संत|सम्प्रदाय|संप्रदाय|लोकदेवता|देवनारायण|रामस्नेही|चरणदास",t):
        return "राजस्थान कला एवं संस्कृति","भाषा, जनजातियाँ एवं परंपराएँ","संत एवं संप्रदाय",C("rajasthan_art_and_culture_language_tribes_and_traditions_saints_and_sects")
    if re.search(r"प्रजामण्डल|प्रजामंडल|प्रजा परिषद|किसान आंदोलन|किसान आन्दोलन|विजयसिंह पथिक|विजय सिंह पथिक|स्वतंत्रता सेनानी|हरिनारायण शर्मा",t):
        return "राजस्थान इतिहास","किसान एवं जनजातीय आंदोलन","प्रजामंडल आंदोलन",C("rajasthan_history_peasant_and_tribal_movements_praja_mandal_movements")
    if re.search(r"हल्दीघाटी|खानवा|युद्ध|हरावल",t):
        return "राजस्थान इतिहास","युद्ध एवं संधियाँ","हल्दीघाटी का युद्ध",C("rajasthan_history_battles_and_treaties_battle_of_haldighati")
    if re.search(r"महाराणा|राठौड़|राठौड़|मध्ययुगीन|मध्यकालीन|बल्बन|बलबन|शेरशाह|अजित सिंह|औरंगजेब|तोपें|दुर्ग|मेवाड़|मारवाड़|बीकानेर",t):
        return "राजस्थान इतिहास","मध्यकालीन राजस्थान","मध्यकालीन राजस्थान",C("rajasthan_history_medieval_rajasthan_early_muslim_invasions_and_resistance")
    if re.search(r"अभिलेख|प्रशस्ति|पुरास्थल|पुरापाषाण|ताम्र भण्डार|ताम्र भंडार|उत्खनन",t):
        return "राजस्थान इतिहास","ऐतिहासिक स्रोत","पुरातात्विक उत्खनन एवं अवशेष",C("rajasthan_history_historical_sources_archaeological_excavations")
    if re.search(r"लेखक|रचना|साहित्य|कवि|विजयदान देथा|वीरमायण|समाचार-पत्र|समाचार पत्र|संपादक|पत्रिका|जिनान|गिनान",t):
        return "राजस्थान कला एवं संस्कृति","शिक्षा एवं साहित्य","राजस्थान के इतिहासकार एवं ऐतिहासिक ग्रंथ",C("rajasthan_art_and_culture_education_and_literature_historians_and_historical_texts")
    if re.search(r"गांधी|गाँधी|स्वतंत्रता|कांग्रेस|क्रांति|क्रान्ति|राष्ट्रीय आंदोलन|राष्ट्रीय आन्दोलन|टैगोर|सरला देवी|राज्यसभा के लिए नामित",t):
        return "भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","आधुनिक भारत एवं राष्ट्रीय आंदोलन",C("indian_history_modern_national_movement")
    
    # India-level general studies.
    if re.search(r"संविधान|अनुच्छेद|राष्ट्रपति|उपराष्ट्रपति|नागरिकता|मूल अधिकार|राज्य नीति निर्देशक|राज्य नीति के निदेशक|कैबिनेट|संसद|राज्यसभा|निर्वाचन आयुक्त|उच्चतम न्यायालय|मुख्य न्यायाधीश|संशोधन अधिनियम|संविधान सभा|सांविधिक",t):
        return "भारत सामान्य अध्ययन","भारत की राजव्यवस्था एवं संविधान","संविधान एवं संवैधानिक प्रावधान",C("indian_polity_constitution")
    if re.search(r"पर्यावरण संरक्षण अधिनियम|ग्रीन हाउस|क्योटो|अपशिष्ट|जैवमण्डल|जीवमण्डल|वन स्थिति रिपोर्ट|राष्ट्रीय उद्यान|पर्यावरण|जलवायु परिवर्तन|बायोस्फीयर",t):
        return "भारत सामान्य अध्ययन","पर्यावरण एवं जैव-विविधता","पर्यावरण कानून, जलवायु एवं प्रदूषण",C("indian_environment_laws_climate")
    if re.search(r"विज्ञान|डीआरडीओ|ड्रdo|बम|कार्बन नैनो|आनुवंशिक इंजीनियरिंग|लसीका|पार्किंसन|डोपामाइन|पीएच|रत्नों का द्रव्यमान|कैरेट|परमाणु भट्टी|जीआईएस|तरंगों",t):
        if re.search(r"लसीका|पार्किंसन|डोपामाइन|आनुवंशिक|दाँत|दांत",t):
            return "भारत सामान्य अध्ययन","विज्ञान एवं प्रौद्योगिकी","जीव विज्ञान एवं स्वास्थ्य",C("indian_science_biology_health")
        if re.search(r"डीआरडीओ|बम|परमाणु भट्टी|जीआईएस",t):
            return "भारत सामान्य अध्ययन","विज्ञान एवं प्रौद्योगिकी","अंतरिक्ष, रक्षा एवं प्रौद्योगिकी",C("indian_science_defence_technology")
        return "भारत सामान्य अध्ययन","विज्ञान एवं प्रौद्योगिकी","भौतिक एवं रासायनिक विज्ञान",C("indian_science_physical_chemical")
    if re.search(r"कार्य को|घनाभ|शंकु|कूट भाषा|व्यक्ति हैं|व्यक्तियों|संख्या.*दिन|आयतन|गणना",t):
        return "भारत सामान्य अध्ययन","समसामयिक घटनाएँ एवं विविध","तर्कशक्ति एवं गणितीय अभियोग्यता",C("indian_reasoning_quantitative")
    if re.search(r"निर्यात|आयात|सेवा क्षेत्र|सकल घरेलू|वित्तीय घाटा|बजट|कृषि सिंचाई|तिलहन|एमएसएमई|सूक्ष्म, लघु|व्यापार|अर्थव्यवस्था|उद्योग|सकल राज्य|निवेश|सेवा क्षेत्र",t):
        return "भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","राष्ट्रीय अर्थव्यवस्था, बजट एवं वित्त",C("indian_economy_budget")
    if re.search(r"फसल|कृषि|शुष्क भूमि कृषि|तिलहन|गेहूँ|गेहूं|खाद|अन्नदाता|किसान",t):
        return "भारत सामान्य अध्ययन","भारतीय अर्थव्यवस्था एवं कृषि","कृषि, फसल एवं ग्रामीण योजनाएँ",C("indian_economy_agriculture")
    if re.search(r"जनगणना|जनसंख्या|नदियाँ|नदियों|नदी|कच्छ|हिमालय|स्थानीय हवा|कायाल|तटीय|मृदा|जलवायु|यूरोप में सर्वाधिक|भौगोलिक",t):
        if re.search(r"जनगणना|जनसंख्या",t):
            return "भारत सामान्य अध्ययन","भारत का भूगोल एवं जनसंख्या","जनसंख्या एवं जनगणना",C("indian_geography_population")
        if re.search(r"मृदा|मिट्टी",t):
            return "भारत सामान्य अध्ययन","भारत का भूगोल एवं जनसंख्या","मृदा, कृषि-भूगोल एवं भूमि उपयोग",C("indian_geography_soils_agriculture")
        if re.search(r"नदी|नदियाँ|नदियों|कच्छ|हिमालय|स्थानीय हवा|कायाल|तटीय",t):
            return "भारत सामान्य अध्ययन","भारत का भूगोल एवं जनसंख्या","भौतिक भूगोल, पर्वत एवं तटीय स्थलरूप",C("indian_geography_physical")
        return "भारत सामान्य अध्ययन","भारत का भूगोल एवं जनसंख्या","नदियाँ, जलवायु एवं मौसम",C("indian_geography_rivers_climate")
    if re.search(r"खेल|पुरस्कार|फिल्म|गेम्स|चैम्पियन|चैंपियन|स्मारक स्तंभ|नौसेना|सम्मेलन",t):
        return "भारत सामान्य अध्ययन","समसामयिक घटनाएँ एवं विविध","खेल, पुरस्कार एवं समसामयिकी",C("indian_current_affairs_sports_awards")
    if re.search(r"बौद्ध|विजयनगर|समुद्रगुप्त|यौधेय|कैबिनेट मिशन|प्राचीन|मध्ययुगीन|भक्ति|राजनीतिक संगठन|अधिवेशन|इतिहास",t):
        return "भारत सामान्य अध्ययन","भारत का इतिहास एवं राष्ट्रीय आंदोलन","प्राचीन एवं मध्यकालीन भारत",C("indian_history_ancient_medieval")
    if re.search(r"लोक कला|धर्म|जिनान|गिनान|राई नृत्य",t):
        return "भारत सामान्य अध्ययन","समसामयिक घटनाएँ एवं विविध","कला, संस्कृति एवं धर्म",C("indian_culture_religion")
    return "भारत सामान्य अध्ययन","समसामयिक घटनाएँ एवं विविध","सामान्य अध्ययन — अन्य",C("indian_general_studies_misc")

def make_asset(sid, parsed, pages):
    keymap=KEYS[sid]
    exam = ("RPSC Assistant Engineer DOP (A-4/2) Combined Competitive Examination 2024 — General Knowledge and General Science"
            if sid=="sr13" else
            "RPSC Senior Teacher (Sec. Edu. Deptt.) Competitive Examination 2025 — General Knowledge Group-C")
    exam_date = "2025-09-28" if sid=="sr13" else "2026-07-14"
    status = "RPSC_OFFICIAL_FINAL_ANSWER_KEY_2025-12-03" if sid=="sr13" else "RPSC_MODEL_ANSWER_KEY_2026-07-30"
    key_url = ("https://rpsc.rajasthan.gov.in/Static/AnswerKeys/9A96BA68-3F69-4A14-A98A-987E06BC2AC7.pdf"
               if sid=="sr13" else
               "https://www.careerpower.in/blog/wp-content/uploads/2026/07/30165246/RPSC-Group-C.pdf")
    source_id="SR-13" if sid=="sr13" else "SR-14"
    pdf=SOURCE["sr-13" if sid=="sr13" else "sr-14"]
    items=[]
    for qn in range(1,101):
        if sid=="sr13" and keymap[qn] is None:
            continue
        row=parsed[qn]
        key=keymap[qn]
        if key is None or key<1 or key>4:
            raise RuntimeError(f"{sid} Q{qn}: missing answer key")
        if sid=="sr14" and row["article_key"]!=key:
            raise RuntimeError(f"{sid} Q{qn}: model key and Hindi reference answer differ: {key} vs {row['article_key']}")
        if sid=="sr13" and row["article_key"]!=key:
            raise RuntimeError(f"{sid} Q{qn}: final key and Hindi reference answer differ: {key} vs {row['article_key']}")
        page,score=page_locator(row["stem"],pages)
        subject,topic,subtopic,concept=map_question(sid,qn,row["stem"])
        option=row["options"][key-1]["text"]
        exp=row["explanation"]
        flag=""
        if sid=="sr13" and qn in (19,41):
            flag="OFFICIAL_FINAL_KEY_MATCHED; PUBLIC_REFERENCE_EXPLANATION_CONFLICTS_WITH_KEY; MANUAL_REVIEW_REQUIRED"
            exp=("आधिकारिक RPSC अंतिम उत्तर-कुंजी के अनुसार सही उत्तर "
                 f"विकल्प {key} है: {option}। उपलब्ध हिन्दी संदर्भ-व्याख्या में उत्तर/तथ्य को लेकर विरोधाभास मिला है; "
                 "इसलिए अंतिम learner display से पहले प्रश्न, अंतिम कुंजी और संबंधित सरकारी स्रोत का स्वतंत्र मिलान आवश्यक है।")
        if sid=="sr14" and qn==90:
            flag="RPSC_MODEL_KEY_MATCHED; HINDI_REFERENCE_EXPLANATION_CONTRADICTS_SELECTED_OPTION; MANUAL_REVIEW_REQUIRED"
            exp=("RPSC model answer key के अनुसार सही उत्तर "
                 f"विकल्प {key} है: {option}। उपलब्ध हिन्दी संदर्भ-व्याख्या में इसी मेले की तिथि को विकल्प से अलग बताया गया है; "
                 "अंतिम learner display से पहले आधिकारिक मेला-स्रोत और model key का स्वतंत्र मिलान आवश्यक है।")
        items.append({
          "candidate_id":f"GK20DEC26-{source_id}-Q{qn:03d}",
          "concept_id":concept,
          "related_concept_ids":[],
          "related_topics":[],
          "canonical_subject":subject,
          "canonical_topic":topic,
          "canonical_subtopic":subtopic,
          "question_number":qn,
          "question_text_hi":row["stem"],
          "options_hi":row["options"],
          "model_key_option_number":key,
          "answer_in_hindi":f"विकल्प {key} — {option}",
          "exam_name":exam,
          "exam_year":2025,
          "exam_date":exam_date,
          "paper_name":"Assistant Engineer GK & GS — Paper Code 34" if sid=="sr13" else "Senior Teacher General Knowledge — Group-C",
          "paper_code":"34" if sid=="sr13" else "SST-26",
          "booklet_code":"NEAP-25" if sid=="sr13" else "SST-26",
          "language":"Hindi",
          "pdf_page":page,
          "source_label":f"RPSC {source_id} — प्रश्न {qn}, PDF पृष्ठ {page}",
          "source_reference":f"{exam}; प्रश्न {qn}; PDF पृष्ठ {page}",
          "source_pdf_url":f"https://github.com/snchat78-svg/AI-COMP/blob/main/{pdf['path']}#page={page}",
          "source_sha256":pdf["sha"],
          "source_page_match_score":round(score,4),
          "reference_page_url":URLS[sid],
          "answer_key_label":"RPSC Official Final Answer Key dated 03-12-2025" if sid=="sr13" else "RPSC Model Answer Key dated 30-07-2026",
          "answer_key_url":key_url,
          "answer_key_status":status,
          "review_status":"NEEDS_REVIEW",
          "canonical_mapping_status":"CONCEPT_MAPPED_NEEDS_INDEPENDENT_TOPIC_REVIEW",
          "previous_year_paper_lane":"CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM",
          "live_database_write":False,
          "learner_display_status":"REVIEW_PENDING_OFFICIAL_KEY",
          "answer_review_flag":flag,
          "explanation_hi":exp,
          "answer_review_status":"OFFICIAL_KEY_MATCHED; INDEPENDENT_REVIEW_PENDING",
          "transcription_status":"HINDI_STEM_AND_FOUR_OPTIONS_TRANSCRIBED; PDF_PAGE_MATCHED; HUMAN_PROOFREAD_PENDING",
          "source_provenance":"USER_REPOSITORY_PDF; OCR_PAGE_LOCATOR; HINDI_REFERENCE; RPSC_ANSWER_KEY",
        })
    count=98 if sid=="sr13" else 100
    if len(items)!=count: raise RuntimeError(f"{sid}: expected {count} valid items, got {len(items)}")
    if len({x["candidate_id"] for x in items})!=count: raise RuntimeError(f"{sid}: candidate id duplication")
    obj={
      "schema_version":1,
      "generated_on":"2026-12-23",
      "description":f"{count} Hindi Previous Paper question candidates from {exam}; four options, answer, explanation, source PDF page and answer-key status. Review-only, not promoted to learner quiz.",
      "source_id":source_id,
      "source_file":pdf["path"],
      "source_sha256":pdf["sha"],
      "reference_page_url":URLS[sid],
      "answer_key_url":key_url,
      "candidate_count":count,
      "review_status":"NEEDS_REVIEW",
      "previous_year_paper_lane":"CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM",
      "live_database_write":False,
      "deleted_by_official_final_key":[31,88] if sid=="sr13" else [],
      "items":items,
    }
    target=BANK/f"gk_20_dec_2026_{sid}_q1_100_candidates.json"
    target.write_text(json.dumps(obj,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    return items

def update_common_gk_pages():
    # SR-11/12/15 share GK Q1-40 with the earlier SR-8 candidates, but every PDF has
    # its own physical page location. Recalculate each page against that paper's OCR.
    base=json.loads((BANK/"gk_20_dec_2026_sr8_q1_40_candidates.json").read_text(encoding="utf-8"))
    catalogue=json.loads(CATALOG.read_text(encoding="utf-8"))
    labels={
        sub["concept_id"]:(subject["subject_label"],group["topic_name"],sub["label"])
        for subject in catalogue["subjects"]
        for group in subject["topic_groups"]
        for sub in group["subtopics"]
    }
    for n in (11,12,15):
        sid=f"sr-{n}"
        path=BANK/f"gk_20_dec_2026_sr{n}_q1_40_candidates.json"
        obj=json.loads(path.read_text(encoding="utf-8"))
        pages=read_pages(sid)
        for item in obj["items"]:
            source=base["items"][item["question_number"]-1]
            marker = re.compile(r"General\s+Knowledge\s+"+str(item["question_number"])+r"\b", re.I)
            marked_pages = [pg for pg, page_text in pages.items() if marker.search(page_text)]
            if marked_pages:
                page,score=marked_pages[0],1.0
            else:
                page,score=page_locator(
                    source["question_text_hi"],
                    pages,
                    " ".join(option["text"] for option in source.get("options_hi", [])),
                )
            item["pdf_page"]=page
            item["answer_key_status"]="RPSC_FINAL_KEY_AVAILABLE_RECONCILIATION_PENDING_2026-10-28"
            item["answer_key_label"]="RPSC Final Answer Key dated 28-10-2026 — per-paper answer mapping pending"
            if item["concept_id"]=="candidate.general_science.botany.medicinal_plants":
                item["concept_id"]="catalog.indian_science_medicinal_plants"
            if item["concept_id"] not in labels:
                raise RuntimeError(f"SR-{n} Q{item['question_number']}: concept is not present in the Hindi master catalogue")
            item["canonical_subject"],item["canonical_topic"],item["canonical_subtopic"]=labels[item["concept_id"]]
            item["source_reference"]=f"{item['exam_name']}; सामान्य ज्ञान प्रश्न {item['question_number']}; PDF पृष्ठ {page}"
            item["source_label"]=f"{item['exam_name']} — सामान्य ज्ञान प्रश्न {item['question_number']} (PDF पृष्ठ {page})"
            item["source_page_match_score"]=round(score,4)
            item["source_page_locator_flag"]="MANUAL_PAGE_VERIFY" if score < 0.45 else "TEXT_MATCHED"
            item["source_sha256"]=SOURCE[sid]["sha"]
            item["source_pdf_url"]=f"https://github.com/snchat78-svg/AI-COMP/blob/main/{SOURCE[sid]['path']}#page={page}"
            item["transcription_status"]="SHARED_GK_STEM_AND_OPTIONS; THIS_PAPER_PDF_PAGE_MATCHED; HUMAN_PROOFREAD_PENDING"
        obj["description"] += " Page locators recalculated against this paper's own source PDF OCR."
        obj["source_sha256"]=SOURCE[sid]["sha"]
        obj["source_file"]=SOURCE[sid]["path"]
        path.write_text(json.dumps(obj,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")

def integrate_loader_and_tests():
    s=LOADER.read_text(encoding="utf-8")
    anchor="""  static const String _sr15GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr15_q1_40_candidates.json';"""
    if anchor not in s: raise RuntimeError("SR-15 loader constant anchor not found")
    if "_sr13GkAssetPath" not in s:
        s=s.replace(anchor,anchor+"""
  static const String _sr13GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr13_q1_100_candidates.json';
  static const String _sr14GkAssetPath =
      'assets/question_bank/gk_20_dec_2026_sr14_q1_100_candidates.json';""")
    anchor2="""    final sr15GkRows = await _readSeriesGkAsset("""
    # Insert new asset load calls after the closing SR15 call, located before SR-8 subject loader.
    load_anchor="""    final sr8SubjectDecoded =
        jsonDecode(await rootBundle.loadString(_sr8SubjectAssetPath));"""
    if load_anchor not in s: raise RuntimeError("loader load insertion anchor not found")
    if "final sr13GkRows =" not in s:
        new_load="""    final sr13GkRows = await _readSeriesGkAsset(
      _sr13GkAssetPath,
      sourceId: 'SR-13',
      examName: 'RPSC Assistant Engineer DOP (A-4/2) Combined Competitive Examination 2024 — General Knowledge and General Science',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/13.',
      expectedCount: 98,
      expectedMaxQuestionNumber: 100,
      answerKeyStatus: 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2025-12-03',
      excludedQuestionNumbers: const <int>{31, 88},
    );
    final sr14GkRows = await _readSeriesGkAsset(
      _sr14GkAssetPath,
      sourceId: 'SR-14',
      examName: 'RPSC Senior Teacher (Sec. Edu. Deptt.) Competitive Examination 2025 — General Knowledge Group-C',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/14.',
      expectedCount: 100,
      expectedMaxQuestionNumber: 100,
      answerKeyStatus: 'RPSC_MODEL_ANSWER_KEY_2026-07-30',
    );

"""
        s=s.replace(load_anchor,new_load+load_anchor)
    # Ensure the SR13/SR14 candidates occur exactly once in the aggregate list.
    all_start = s.index("    final allRows = <LocalPreviousPaperCandidate>[")
    all_end = s.index("    ];", all_start)
    aggregate = s[all_start:all_end]
    if "...sr13GkRows" not in aggregate:
        aggregate = aggregate.replace(
            "      ...sr15GkRows,",
            "      ...sr15GkRows,\n      ...sr13GkRows,\n      ...sr14GkRows,",
        )
        s = s[:all_start] + aggregate + s[all_end:]

    # Generalize the GK asset validator once. Subsequent importer runs must be
    # idempotent: don't add repeated declarations/comparisons to the Dart helper.
    method_start = s.index("  static Future<List<LocalPreviousPaperCandidate>> _readSeriesGkAsset(")
    method_end = s.index("\n  }\n", method_start) + 5
    method = s[method_start:method_end]
    if "int expectedMaxQuestionNumber = 40" not in method:
        method = method.replace(
            "required String sourcePathPrefix,\n  }) async {",
            "required String sourcePathPrefix,\n    int expectedCount = 40,\n"
            "    int expectedMaxQuestionNumber = 40,\n"
            "    String answerKeyStatus = 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28',\n"
            "    Set<int> excludedQuestionNumbers = const <int>{},\n  }) async {",
        )
        method = method.replace("decoded['candidate_count'] != 40", "decoded['candidate_count'] != expectedCount")
        method = method.replace("rows.length != 40", "rows.length != expectedCount")
        method = method.replace("rows.map((item) => item.candidateId).toSet().length != 40", "rows.map((item) => item.candidateId).toSet().length != expectedCount")
        method = method.replace("numbers.length != 40", "numbers.length != expectedCount")
        method = method.replace("item.questionNumber > 40", "item.questionNumber > expectedMaxQuestionNumber")
        method = method.replace(
            "item.answerKeyStatus != 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2026-10-28'",
            "item.answerKeyStatus != answerKeyStatus",
        )
        method = method.replace(
            "if (rows.length != expectedCount ||",
            "final expectedNumbers = Set<int>.from(List<int>.generate(expectedMaxQuestionNumber, (index) => index + 1))..removeAll(excludedQuestionNumbers);\n    if (rows.length != expectedCount ||",
        )
        method = method.replace(
            "numbers.length != expectedCount ||",
            "numbers.length != expectedCount ||\n        numbers.difference(expectedNumbers).isNotEmpty ||\n        expectedNumbers.difference(numbers).isNotEmpty ||",
        )
    expected_decl = "    final expectedNumbers = Set<int>.from(List<int>.generate(expectedMaxQuestionNumber, (index) => index + 1))..removeAll(excludedQuestionNumbers);\n"
    while expected_decl + expected_decl in method:
        method = method.replace(expected_decl + expected_decl, expected_decl)
    expected_pair = "        numbers.difference(expectedNumbers).isNotEmpty ||\n        expectedNumbers.difference(numbers).isNotEmpty ||\n"
    while expected_pair + expected_pair in method:
        method = method.replace(expected_pair + expected_pair, expected_pair)
    s = s[:method_start] + method + s[method_end:]
    LOADER.write_text(s,encoding="utf-8")

    p=PUBSPEC.read_text(encoding="utf-8")
    asset_anchor="    - assets/question_bank/gk_20_dec_2026_sr15_q1_40_candidates.json"
    additions="""
    - assets/question_bank/gk_20_dec_2026_sr13_q1_100_candidates.json
    - assets/question_bank/gk_20_dec_2026_sr14_q1_100_candidates.json"""
    if "gk_20_dec_2026_sr13_q1_100_candidates.json" not in p:
        if asset_anchor not in p: raise RuntimeError("pubspec SR15 asset anchor not found")
        p=p.replace(asset_anchor,asset_anchor+additions)
    PUBSPEC.write_text(p,encoding="utf-8")

    t=TESTS.read_text(encoding="utf-8")
    # Previous-paper total must include 98 + 100 new entries.
    t=t.replace("contain 797 mapped review-only MCQs","contain 995 mapped review-only MCQs")
    t=t.replace("expect(items, hasLength(797));","expect(items, hasLength(995));")
    t=t.replace("expect(items.map((item) => item.candidateId).toSet(), hasLength(797));","expect(items.map((item) => item.candidateId).toSet(), hasLength(995));")
    test_anchor="\n  test('English-section candidates preserve original English questions"
    if test_anchor not in t: raise RuntimeError("test insertion point not found")
    if "SR-13 and SR-14 are source-located Hindi" not in t:
        new_test="""
  test('SR-13 and SR-14 are source-located Hindi four-option key-matched candidates', () async {
    final items = await LocalPreviousPaperCandidates.loadAll();
    final sr13 = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-13-Q')).toList();
    final sr14 = items.where((item) => item.candidateId.startsWith('GK20DEC26-SR-14-Q')).toList();
    expect(sr13, hasLength(98));
    expect(sr14, hasLength(100));
    expect(sr13.map((item) => item.questionNumber).toSet(), hasLength(98));
    expect(sr13.any((item) => item.questionNumber == 31 || item.questionNumber == 88), isFalse);
    expect(sr14.map((item) => item.questionNumber).toSet(), hasLength(100));
    for (final group in <List<LocalPreviousPaperCandidate>>[sr13, sr14]) {
      expect(group.every((item) => item.questionTextHindi.isNotEmpty), isTrue);
      expect(group.every((item) => item.optionsHindi.length == 4), isTrue);
      expect(group.every((item) => item.optionsHindi.every((option) => option.text.isNotEmpty)), isTrue);
      expect(group.every((item) => item.modelKeyOptionNumber >= 1 && item.modelKeyOptionNumber <= 4), isTrue);
      expect(group.every((item) => item.answerInHindi.isNotEmpty), isTrue);
      expect(group.every((item) => item.explanationHindi?.isNotEmpty == true), isTrue);
      expect(group.every((item) => item.pdfPage >= 2 && item.pdfPage <= 32), isTrue);
      expect(group.every((item) => item.sourceReference.isNotEmpty), isTrue);
      expect(group.every((item) => item.reviewStatus == 'NEEDS_REVIEW' &&
          item.previousYearPaperLane == 'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM' &&
          item.liveDatabaseWrite == false), isTrue);
    }
    expect(sr13.every((item) => item.answerKeyStatus == 'RPSC_OFFICIAL_FINAL_ANSWER_KEY_2025-12-03'), isTrue);
    expect(sr14.every((item) => item.answerKeyStatus == 'RPSC_MODEL_ANSWER_KEY_2026-07-30'), isTrue);
  });
"""
        t=t.replace(test_anchor,"\n"+new_test+test_anchor)
    TESTS.write_text(t,encoding="utf-8")

def main():
    ensure_taxonomy()
    p13=read_pages("sr-13"); p14=read_pages("sr-14")
    a13=parse_html("sr13"); a14=parse_html("sr14")
    # Confirm official/model key structures are internally sound.
    if len(KEYS["sr13"])!=100 or len(KEYS["sr14"])!=100: raise RuntimeError("answer key list is incomplete")
    if sum(x is not None for x in KEYS["sr13"].values())!=98: raise RuntimeError("SR13 final key should retain 98 questions")
    if sum(x is not None for x in KEYS["sr14"].values())!=100: raise RuntimeError("SR14 model key should have 100 questions")
    # Article's key answer must match RPSC key for all non-deleted questions.
    for q,k in KEYS["sr13"].items():
        if k is not None and a13[q]["article_key"]!=k: raise RuntimeError(f"SR13 key cross-check mismatch Q{q}")
    for q,k in KEYS["sr14"].items():
        if a14[q]["article_key"]!=k: raise RuntimeError(f"SR14 key cross-check mismatch Q{q}")
    items13=make_asset("sr13",a13,p13)
    items14=make_asset("sr14",a14,p14)
    update_common_gk_pages()
    integrate_loader_and_tests()
    print(f"Built SR13 {len(items13)} candidates; SR14 {len(items14)} candidates; total 198.")
    print("Updated SR11/SR12/SR15 PDF page locators; extended catalogue, loader, pubspec and tests.")

if __name__=="__main__":
    main()
