#!/usr/bin/env python3
from __future__ import annotations
import concurrent.futures, csv, hashlib, json, re, sys, time, unicodedata
from pathlib import Path
from urllib.parse import urljoin
import requests
from bs4 import BeautifulSoup

ROOT=Path('.')
BANK=ROOT/'apps/mobile/assets/question_bank'
LOADER=ROOT/'apps/mobile/lib/data/local_previous_paper_candidates.dart'
PUBSPEC=ROOT/'apps/mobile/pubspec.yaml'
TESTS=ROOT/'apps/mobile/test/local_previous_paper_candidates_test.dart'
TRACKER=ROOT/'docs/sources/manual-paper-intake/GK_20_DEC_2026_SR19_TO_SR25_QUESTION_TRACKER.csv'
AUDIT=ROOT/'docs/sources/manual-paper-intake/GK_20_DEC_2026_SR19_TO_SR25_IMPORT_AUDIT.md'
RAW=ROOT/'docs/sources/manual-paper-intake/raw-extraction/GK_20_DEC_2026_SR19_TO_SR25'
sys.path.insert(0,str(ROOT/'scripts'))
import build_gk_sr13_sr14_previous_paper_candidates as taxonomy

HEADERS={'User-Agent':'Mozilla/5.0 (compatible; AI-COMP previous-paper importer/1.0)','Accept-Language':'hi,en-US,en;q=0.9'}
SPECS={
 'sr19': {'id':'SR-19','path':'docs/sources/19. Gk .pdf','sha':'58d24cec2c3e8242b336ba11f4c923d5d7dc0660507952afd5c9a59e24c7dbbd','exam':'RPSC School Lecturer & Coach (Secondary Education Department) Competitive Exam 2024 — Paper-I General Knowledge','year':2024,'date':'2025-07-03','paper':'School Lecturer & Coach Exam 2024 — Paper-I GK','code':'OC','booklet':'CSL-25','count':100,'status':'RPSC_FINAL_KEY_2026-02-27_REPRODUCED_BY_TOPKARO','label':'RPSC final answer key dated 27-02-2026 (TopKaro reproduction)','url':'https://topkaro.com/rpsc/school-lecturer/previous-year-papers/2024-group-c','keyurl':'https://rpsc.rajasthan.gov.in/Static/AnswerKeys/399E4C04-772F-4408-9791-7D1A337B4190.pdf'},
 'sr20': {'id':'SR-20','path':'docs/sources/20. gk.pdf','sha':'bc941b60346415d19a1f740e19e58bc984a871f355a1e3c7e79a487570f6c47d','exam':'RPSC Public Relations Officer (Information & Public Relations Department) Competitive Exam 2024 — GK & Concerned Subject','year':2024,'date':'2025-05-17','paper':'Public Relations Officer Exam 2024 — GK & Concerned Subject','code':'77','booklet':'IRP-25','count':150,'status':'PYQ_SAARTHI_ANSWER_SOURCE_RPSC_MODEL_KEY_2025-05-26_RECONCILIATION_PENDING','label':'PYQ Saarthi answer/explanation; RPSC model key dated 26-05-2025 to reconcile','url':'https://pyqsaarthi.com/paper/rpsc-public-relation-officer-g-k-and-concerned-subject-2024/','keyurl':'https://rpsc.rajasthan.gov.in/Static/AnswerKeys/3E912BB9-735C-4B1F-B58C-92E8F2C829C8.pdf'},
 'sr22': {'id':'SR-22','path':'docs/sources/22. gk.pdf','sha':'ce854488d157d848dafa844b428ed08e21fd241f190a5f7d77fd25d956dd8c40','exam':'RPSC Librarian Grade-II (School Education Department) Competitive Exam 2024 — Paper-I General Knowledge','year':2024,'date':'2025-02-16','paper':'Librarian Grade-II Exam 2024 — Paper-I GK','code':'25','booklet':'GSL-25','count':100,'status':'PYQ_SAARTHI_ANSWER_SOURCE_RPSC_FINAL_KEY_2025-08-11_RECONCILIATION_PENDING','label':'PYQ Saarthi answer/explanation; RPSC final key dated 11-08-2025 to reconcile','url':'https://pyqsaarthi.com/paper/rpsc-librarian-grade-ii-g-k-paper-i-2024/','keyurl':'https://rpsc.rajasthan.gov.in/Static/AnswerKeys/85D50212-3DCD-4CB5-B3C4-AD49E0FFA34E.pdf'},
 'sr23': {'id':'SR-23','path':'docs/sources/23. gk.pdf','sha':'bc8b5030962d6c8b37a66dd88949005572133fb5e6061c4a7c05528a009aebf9','exam':'RPSC Rajasthan State & Subordinate Services Combined Competitive Exam 2024 — Preliminary GK & GS','year':2024,'date':'2025-02-02','paper':'RAS Pre Exam 2024 — General Knowledge & General Studies','code':'00','booklet':'ASR-24','count':150,'status':'UNLOCKIAS_REPRODUCED_RPSC_FINAL_KEY_DELETED_Q116','label':'UnlockIAS Hindi question/explanation pages reproduce RPSC final-key status; Q116 deleted','url':'https://www.unlockias.in/ras-2024-prelims-question-paper-hindi','keyurl':'https://rpsc.rajasthan.gov.in/Static/AnswerKeys/8F659D53-B8DD-47BE-8CA6-E56AA1A9BE05.pdf','excluded':{116}},
 'sr24': {'id':'SR-24','path':'docs/sources/24. gk.pdf','sha':'3fe0b76ea11a26f521947dabd81204de50a1d24cbac6e948a1f5e250bc6989f0','exam':'RPSC Assistant Professor (College Education Department) Exam 2024 — Paper-II History-II','year':2024,'date':'2024-09-12','paper':'Assistant Professor Exam 2024 — Paper-II History-II','code':'16','booklet':'PAS-24','count':150,'status':'YOURMOCKTEST_SECONDARY_ANSWER_EXPLANATION_RPSC_FINAL_KEY_NOT_RECONCILED','label':'YourMockTest bilingual question and explanation reference; official-key reconciliation pending','url':'https://www.yourmocktest.com/pyq/uppsc-assistant-professor/rpsc-assistant-professor-12th-sept-2024-history-paper-2-previous-year-paper','keyurl':''},
 'sr25': {'id':'SR-25','path':'docs/sources/25. gk.pdf','sha':'33b315d6b05606102fc30c83ad723f8d80b0e9d330d4d36a8c96c58e25e5cdfb','exam':'RPSC Assistant Professor (College Education Department) Exam 2024 — Paper-I History-I','year':2024,'date':'2024-09-12','paper':'Assistant Professor Exam 2024 — Paper-I History-I','code':'15','booklet':'PAS-24','count':150,'status':'YOURMOCKTEST_SECONDARY_ANSWER_EXPLANATION_RPSC_FINAL_KEY_NOT_RECONCILED','label':'YourMockTest bilingual question and explanation reference; official-key reconciliation pending','url':'https://www.yourmocktest.com/pyq/uppsc-assistant-professor/rpsc-assistant-professor-12th-sept-2024-history-paper-1-previous-year-paper','keyurl':''},
}

_session=requests.Session(); _session.headers.update(HEADERS)
def get_soup(url):
    last=None
    for i in range(3):
        try:
            r=_session.get(url,timeout=60); r.raise_for_status()
            return BeautifulSoup(r.text,'html.parser')
        except Exception as e: last=e; time.sleep(2**i)
    raise RuntimeError(f'Could not fetch {url}: {last}')

def clean(s):
    if not s: return ''
    s=unicodedata.normalize('NFKC',s)
    s=re.sub(r'\s+',' ',s).strip()
    s=re.sub(r'\s+([।,;:?!])',r'\1',s)
    return s

def translate_hi(text):
    text=clean(text)
    if not text: return ''
    ordinal_words = {1:'प्रथम',2:'द्वितीय',3:'तृतीय',4:'चतुर्थ',5:'पाँचवाँ',6:'छठा',7:'सातवाँ',8:'आठवाँ',9:'नौवाँ',10:'दसवाँ',11:'ग्यारहवाँ',12:'बारहवाँ',13:'तेरहवाँ',14:'चौदहवाँ',15:'पंद्रहवाँ',16:'सोलहवाँ',17:'सत्रहवाँ',18:'अठारहवाँ',19:'उन्नीसवाँ',20:'बीसवाँ'}
    ordinal_match = re.fullmatch(r'(\d+)(st|nd|rd|th)', text, flags=re.I)
    if ordinal_match:
        number = int(ordinal_match.group(1))
        return ordinal_words.get(number, f'{number}वाँ')
    if re.search(r'[\u0900-\u097f]',text) and len(re.findall(r'[A-Za-z]',text)) < max(5,len(text)//5):
        return text
    if re.fullmatch(r'\d+(?:[.,]\d+)?(?:%|‰)?', text): return text
    if re.fullmatch(r'[A-Da-d]', text): return text.upper()
    if re.fullmatch(r'[A-Z]{1,5}', text): return text
    if re.fullmatch(r'[A-D0-9,\s./+\-]+', text): return text
    if re.fullmatch(r'\d+[A-Za-z]{1,3}|[A-Za-z]{1,3}\d+[A-Za-z0-9]*', text): return text
    last=None
    for attempt in range(5):
        try:
            r=_session.get('https://translate.googleapis.com/translate_a/single',params={'client':'gtx','sl':'en','tl':'hi','dt':'t','q':text},timeout=45)
            r.raise_for_status(); data=r.json()
            out=''.join(x[0] for x in data[0] if x and x[0])
            if out and len(out)>max(3,len(text)*0.18): return clean(out)
        except Exception as e: last=e
        time.sleep(1+attempt)
    raise RuntimeError(f'Translation failed for source text: {text[:100]}: {last}')

def letter_to_num(letter):
    letter=(letter or '').strip().upper()
    return ord(letter[0])-64 if letter and letter[0] in 'ABCD' else 0

def html_text(node): return clean(node.get_text(' ',strip=True) if node else '')

def parse_sr19():
    top=get_soup(SPECS['sr19']['url'])
    out={}
    for a in top.select('article[data-q-n]'):
        n=int(a.get('data-q-n'))
        stem=html_text(a.find('p'))
        opts=[]
        for li in a.select('ol li')[:4]:
            b=li.find('b')
            key=re.search(r'[1-4]',html_text(b)) if b else None
            spans=li.find_all('span')
            val=html_text(spans[0]) if spans else html_text(li)
            val=re.sub(r'✓\s*Correct answer','',val).strip()
            opts.append({'key':str(int(key.group(0)) if key else len(opts)+1),'text':val})
        cor=a.select_one('li[data-q-correct="true"] b')
        ans_match=re.search(r'[1-4]',html_text(cor)) if cor else None
        exp=html_text(a.select_one('[data-q-answer] .rounded-lg p:nth-of-type(2)'))
        if len(opts)!=4 or not stem or not ans_match or not exp: raise RuntimeError(f'SR19 Q{n} incomplete')
        out[n]={'stem_en':stem,'options_en':opts,'answer':int(ans_match.group()),'explanation_en':exp}
    if set(out)!=set(range(1,101)): raise RuntimeError(f'SR19 expected 100 questions; parsed {len(out)}')
    # The RISE page contains the first ten full Hindi solved questions.
    rise=get_soup('https://risecivils.com/pyq/1st-grade/2024/groupc-gk/')
    for a in rise.select('article.pq-q'):
        qn_m=re.search(r'(\d+)',html_text(a.select_one('.pq-qn')))
        if not qn_m: continue
        n=int(qn_m.group(1)); opts=[html_text(x) for x in a.select('.pq-opts li')]
        ansli=a.select_one('.pq-opts li.ok'); ans=opts.index(html_text(ansli))+1 if ansli else 0
        ex=html_text(a.select_one('.pq-ex div'))
        st=html_text(a.select_one('h3.pq-qq'))
        if 1<=n<=100 and len(opts)==4 and ans and ex:
            out[n].update({'stem_hi':st,'options_hi':[{'key':str(i+1),'text':x} for i,x in enumerate(opts)],'answer':ans,'explanation_hi':ex,'url':'https://risecivils.com/pyq/1st-grade/2024/groupc-gk/'})
    return out

def parse_pyqsaarthi(url,expected):
    soup=get_soup(url); out={}
    for a in soup.select('article.q'):
        m=re.search(r'(\d+)',html_text(a.select_one('.qn')))
        if not m: continue
        n=int(m.group(1)); stem=html_text(a.select_one('.qt'))
        opts=[]
        for li in a.select('ol.op li'):
            b=li.find('b'); letter=html_text(b)
            if letter and letter[0].upper() in 'ABCD':
                text=html_text(li); text=re.sub(r'^\s*[ABCD]\s*','',text,flags=re.I)
                opts.append({'key':str(letter_to_num(letter)),'text':text})
        ca=html_text(a.select_one('.ca'))
        am=re.search(r'\(([A-D])\)',ca)
        exp=html_text(a.select_one('.ex'))
        if a.select_one('.qh .dl') or 'हटाया' in exp or 'delete' in exp.lower():
            out[n]={'deleted':True,'stem_hi':stem,'options_hi':opts,'url':url}
            continue
        if len(opts)!=4 or not stem or not am or not exp: raise RuntimeError(f'PyqSaarthi Q{n} incomplete; options={len(opts)} answer={ca} exp={bool(exp)}')
        out[n]={'stem_hi':stem,'options_hi':opts,'answer':letter_to_num(am.group(1)),'explanation_hi':exp,'url':url}
    if set(out)!=set(range(1,expected+1)): raise RuntimeError(f'Expected Q1-{expected}, parsed {len(out)}; missing {sorted(set(range(1,expected+1))-set(out))[:20]}')
    return out

def parse_sr23():
    index=get_soup('https://www.unlockias.in/ras-2024-prelims-question-paper-hindi')
    links={}
    for a in index.find_all('a',href=True):
        href=a['href']
        if '/ras-2024-prelims-question-paper-hindi/q' not in href: continue
        m=re.search(r'/q(\d+)-',href)
        if m: links[int(m.group(1))]=urljoin('https://www.unlockias.in',href)
    if set(links)!=set(range(1,151)): raise RuntimeError(f'RAS detail links incomplete: {len(links)}')
    def one(item):
        n,url=item; soup=get_soup(url); a=soup.find('article')
        if not a: raise RuntimeError(f'RAS Q{n} has no article')
        stem=html_text(a.find('h1'))
        optlis=a.select('header ul li')[:4]
        opts=[]
        for li in optlis:
            spans=li.find_all('span')
            num=re.search(r'[1-4]',html_text(spans[0])) if spans else None
            val=html_text(spans[-1]) if len(spans)>1 else ''
            opts.append({'key':str(int(num.group()) if num else len(opts)+1),'text':val})
        textall=html_text(a)
        if 'अंतिम उत्तर कुंजी में यह प्रश्न विलोपित' in textall or 'प्रश्न विलोपित' in textall:
            return n,{'deleted':True,'stem_hi':stem,'options_hi':opts,'url':url}
        # Answer section is the flex row whose heading is उत्तर.
        answer=0
        for row in a.select('div.flex.flex-col.border-t'):
            h=row.find(['h2','h3'])
            if h and html_text(h)=='उत्तर':
                m=re.search(r'\(([1-4])\)',html_text(row))
                if m: answer=int(m.group(1))
        # Explanation text lives in the row headed क्यों; अवधारणा supplements it.
        explain=''
        for row in a.select('div.flex.flex-col.border-t'):
            h=row.find(['h2','h3'])
            if h and html_text(h)=='क्यों':
                content=row.select_one('div.min-w-0')
                explain=html_text(content)
        if len(opts)!=4 or not stem or not answer or not explain:
            raise RuntimeError(f'RAS Q{n} fields incomplete opts={len(opts)} answer={answer} exp={bool(explain)}')
        return n,{'stem_hi':stem,'options_hi':opts,'answer':answer,'explanation_hi':explain,'url':url}
    out={}
    with concurrent.futures.ThreadPoolExecutor(max_workers=12) as pool:
        for n,row in pool.map(one,sorted(links.items())): out[n]=row
    if len(out)!=150: raise RuntimeError(f'RAS expected 150 pages; got {len(out)}')
    return out

def parse_history(url,expected):
    soup=get_soup(url); out={}
    for a in soup.select('article.pyq-q'):
        title=html_text(a.select_one('.pyq-q-title'))
        qm=re.search(r'(\d+)',title)
        if not qm: continue
        n=int(qm.group(1))
        hi=a.select_one('[data-pyq-hindi] .pyq-hi')
        if not hi: raise RuntimeError(f'History Q{n} missing Hindi body')
        stem_container=hi.select_one('.pyq-md')
        stem=html_text(stem_container) if stem_container else ''
        opts=[]
        for li in hi.select('ol li'):
            v=html_text(li.select_one('.pyq-hi-text'))
            if v: opts.append(v)
        correct=a.select_one('li.pyq-opt-ok[data-pyq-option="correct"]')
        badge=html_text(correct.select_one('.pyq-opt-badge-ok')) if correct else ''
        key=letter_to_num(badge)
        ex=html_text(a.select_one('.pyq-expl .pyq-compact-md'))
        english=html_text(a.select_one('.pyq-q-text'))
        opts_en=[html_text(x) for x in a.select('ol.pyq-opts li .pyq-opt-text')]
        if len(opts)!=4 and len(opts_en)==4:
            opts=[]
        if len(opts)!=4 and len(opts_en)!=4: raise RuntimeError(f'History Q{n} missing four options: Hindi={len(opts)}, English={len(opts_en)}')
        if not stem or not key or not ex: raise RuntimeError(f'History Q{n} incomplete stem={bool(stem)} key={key} expl={bool(ex)}')
        out[n]={'stem_hi':stem,'options_hi':[{'key':str(i+1),'text':x} for i,x in enumerate(opts)] if len(opts)==4 else [],'options_en':[{'key':str(i+1),'text':x} for i,x in enumerate(opts_en)] if len(opts_en)==4 else [],'answer':key,'explanation_en':ex,'stem_en':english}
    if set(out)!=set(range(1,expected+1)): raise RuntimeError(f'History expected {expected}; parsed {len(out)}, missing {sorted(set(range(1,expected+1))-set(out))[:20]}')
    return out

def load_pdf_pages(sid):
    p=RAW/f'sr-{sid[2:] if sid.startswith("sr") else sid}-all-pages.txt'
    text=p.read_text(encoding='utf-8',errors='replace')
    parts=re.split(r'\n===== SR-\d+ \| PDF PAGE (\d+) \| [^|]+\| \d+ chars =====\n',text)
    pages={}
    for i in range(1,len(parts),2): pages[int(parts[i])]=parts[i+1]
    return pages

def tokens(s):
    return [x.lower() for x in re.findall(r'[A-Za-z]{3,}|[\u0900-\u097f]{2,}',unicodedata.normalize('NFKC',s or ''))]
def page_locator(pages,stem,options):
    qt=set(tokens(stem)); ot=set(tokens(' '.join(x['text'] for x in options)))
    # Cover/instruction pages are ignored; compare stem first and options as a secondary signal.
    best=(0.0,2)
    for page,body in pages.items():
        if page<2: continue
        bt=set(tokens(body))
        if not qt: continue
        qscore=len(qt & bt)/len(qt)
        oscore=len(ot & bt)/max(1,len(ot))
        score=0.82*qscore+0.18*oscore
        if score>best[0]: best=(score,page)
    return best[1],best[0]

# New offline-only taxonomy concepts; no DB migration or server taxonomy publication.
taxonomy.NEW_TAXONOMY.setdefault('हिन्दी भाषा',{}).setdefault('हिन्दी व्याकरण एवं भाषा ज्ञान',[]).extend([
 ('शब्द-भंडार, पर्यायवाची एवं विलोम','hindi_vocabulary_synonyms_antonyms'),('संधि एवं समास','hindi_grammar_sandhi_samas'),
 ('उपसर्ग, प्रत्यय एवं शब्द-रचना','hindi_grammar_morphology'),('वाक्य-शुद्धि एवं वाक्य-विन्यास','hindi_grammar_sentence_correction'),
 ('रस, छंद एवं अलंकार','hindi_poetics_ras_chhand_alankar'),('मुहावरे एवं लोकोक्तियाँ','hindi_idioms_proverbs'),
 ('अशुद्धि-शोधन एवं विराम-चिह्न','hindi_grammar_proofreading_punctuation'),])
taxonomy.NEW_TAXONOMY.setdefault('अंग्रेज़ी भाषा',{}).setdefault('English Grammar and Vocabulary',[]).extend([
 ('Synonyms and Antonyms','english_vocabulary_synonyms_antonyms'),('Idioms and Phrases','english_vocabulary_idioms_phrases'),
 ('Tenses, Voice and Narration','english_grammar_tenses_voice_narration'),('Sentence Correction and Usage','english_grammar_sentence_correction'),
 ('Prepositions, Articles and Conjunctions','english_grammar_prepositions_articles'),('Comprehension and Writing','english_reading_comprehension_writing'),])
taxonomy.NEW_TAXONOMY.setdefault('जनसंपर्क एवं पत्रकारिता',{}).setdefault('जनसंपर्क एवं संचार',[]).extend([
 ('जनसंपर्क के सिद्धांत एवं कार्य','public_relations_fundamentals'),('मास कम्युनिकेशन एवं मीडिया','public_relations_mass_communication_media'),
 ('पत्रकारिता, समाचार एवं लेखन','public_relations_journalism_news_writing'),('विज्ञापन, अभियान एवं जनमत','public_relations_advertising_campaigns'),
 ('मीडिया कानून, नैतिकता एवं संगठन','public_relations_media_law_ethics'),])

# Custom classify uses the existing offline catalogue mapper plus language/specialist exceptions.
def classify(sid,qn,stem):
    s=clean(stem).lower()
    def C(x): return 'catalog.'+x
    if sid=='sr20':
        if re.search(r'\b(synonym|antonym|idiom|phrase|preposition|tense|voice|narration|article|conjunction|comprehension|fill in the blank)\b',s):
            return ('अंग्रेज़ी भाषा','English Grammar and Vocabulary','Synonyms and Antonyms' if re.search(r'synonym|antonym',s) else 'Sentence Correction and Usage',C('english_vocabulary_synonyms_antonyms' if re.search(r'synonym|antonym',s) else 'english_grammar_sentence_correction'))
        if re.search(r'\b(पर्यायवाची|विलोम|संधि|समास|रस|छंद|अलंकार|मुहावरा|लोकोक्ति|वाक्य.?शुद्धि|शब्द.?शक्ति|उपसर्ग|प्रत्यय)\b',s):
            suffix='hindi_vocabulary_synonyms_antonyms'; sub='शब्द-भंडार, पर्यायवाची एवं विलोम'
            for pat,suf,label in [('संधि|समास','hindi_grammar_sandhi_samas','संधि एवं समास'),('रस|छंद|अलंकार','hindi_poetics_ras_chhand_alankar','रस, छंद एवं अलंकार'),('मुहावरा|लोकोक्ति','hindi_idioms_proverbs','मुहावरे एवं लोकोक्तियाँ'),('वाक्य.?शुद्धि','hindi_grammar_sentence_correction','वाक्य-शुद्धि एवं वाक्य-विन्यास'),('उपसर्ग|प्रत्यय','hindi_grammar_morphology','उपसर्ग, प्रत्यय एवं शब्द-रचना')]:
                if re.search(pat,s): suffix,sublabel=suf,label; sub=label; break
            return ('हिन्दी भाषा','हिन्दी व्याकरण एवं भाषा ज्ञान',sub,C(suffix))
        if re.search(r'जनसंपर्क|जनसम्पर्क|पत्रकारिता|विज्ञापन|प्रेस|मीडिया|संचार|जनमत|पीआर|public relations|journalism|advertising|mass communication|media relations|press council',s):
            suffix='public_relations_fundamentals'; sub='जनसंपर्क के सिद्धांत एवं कार्य'
            for pat,suf,label in [('पत्रकारिता|समाचार|news|editorial','public_relations_journalism_news_writing','पत्रकारिता, समाचार एवं लेखन'),('विज्ञापन|campaign|advertising','public_relations_advertising_campaigns','विज्ञापन, अभियान एवं जनमत'),('मीडिया|प्रेस|संचार|communication','public_relations_mass_communication_media','मास कम्युनिकेशन एवं मीडिया'),('कानून|नैतिकता|act|ethics','public_relations_media_law_ethics','मीडिया कानून, नैतिकता एवं संगठन')]:
                if re.search(pat,s): suffix,sub=suf,label; break
            return ('जनसंपर्क एवं पत्रकारिता','जनसंपर्क एवं संचार',sub,C(suffix))
    if sid in ('sr24','sr25'):
        if re.search(r'राजस्थान|मेवाड़|मारवाड़|प्रतिहार|चौहान|राठौड़|कछवाहा|सिसोदिया|राजपूत|प्रजामंडल|1857|हल्दीघाटी',s):
            return taxonomy.map_question('other',qn,stem)
        if re.search(r'विश्व युद्ध|फ्रांस|रूस|जर्मनी|इटली|औद्योगिक क्रांति|फ्रांसीसी क्रांति|रूसी क्रांति|यूरोप|अमेरिका|ब्रिटेन|चीन|जापान',s):
            return ('भारत सामान्य अध्ययन','भारत का इतिहास एवं राष्ट्रीय आंदोलन','आधुनिक भारत एवं राष्ट्रीय आंदोलन',C('indian_history_modern_national_movement'))
        if re.search(r'मौर्य|गुप्त|वेद|बौद्ध|जैन|हड़प्पा|हड़प्पा|सिंधु|सातवाहन|चोल|पल्लव|राष्ट्रकूट|हर्षवर्धन|अशोक|कौटिल्य',s):
            return ('भारत सामान्य अध्ययन','भारत का इतिहास एवं राष्ट्रीय आंदोलन','प्राचीन एवं मध्यकालीन भारत',C('indian_history_ancient_medieval'))
    return taxonomy.map_question('other',qn,stem)

def make_asset(sid,raw_items,pages):
    meta=SPECS[sid]; built=[]; tracker=[]
    for qn,row in sorted(raw_items.items()):
        if row.get('deleted'):
            deleted_stem=row.get('stem_hi') or row.get('stem_en') or ''
            deleted_options=row.get('options_hi') or row.get('options_en') or []
            deleted_page,deleted_score=page_locator(pages,deleted_stem,deleted_options)
            tracker.append({'source_id':meta['id'],'exam_name':meta['exam'],'exam_date':meta['date'],'paper_name':meta['paper'],'paper_code':meta['code'],'booklet_code':meta['booklet'],'question_number':qn,'pdf_page':deleted_page,'candidate_id':'','concept_id':'','canonical_subject':'','canonical_topic':'','canonical_subtopic':'','model_key_option':'','answer_key_status':meta['status'],'transcription_status':f'RPSC_FINAL_KEY_DELETED_QUESTION_NOT_IMPORTED_AS_ANSWERABLE; PDF_PAGE_MATCH_SCORE_{deleted_score:.2f}','review_status':'EXCLUDED_BY_OFFICIAL_FINAL_KEY','app_asset_status':'NOT_ADDED_DELETED_QUESTION'})
            continue
        stem_hi=row.get('stem_hi') or translate_hi(row['stem_en'])
        options_hi=row.get('options_hi')
        if not options_hi:
            options_hi=[{'key':str(i+1),'text':translate_hi(x['text'])} for i,x in enumerate(row['options_en'])]
        options_hi=[{'key':str(i+1),'text':clean(x['text']) if isinstance(x,dict) else clean(x)} for i,x in enumerate(options_hi)]
        if len(options_hi)!=4 or any(not x['text'] for x in options_hi): raise RuntimeError(f'{meta["id"]} Q{qn}: bad Hindi options')
        exp=row.get('explanation_hi') or translate_hi(row.get('explanation_en',''))
        exp=clean(exp)
        if not exp: raise RuntimeError(f'{meta["id"]} Q{qn}: no Hindi explanation')
        ans=int(row['answer'])
        if ans<1 or ans>4: raise RuntimeError(f'{meta["id"]} Q{qn}: invalid answer {ans}')
        subject,topic,subtopic,concept=classify(sid,qn,stem_hi+' '+row.get('stem_en',''))
        page,score=page_locator(pages, row.get('stem_en') or stem_hi, row.get('options_en') or options_hi)
        if score < 0.35: raise RuntimeError(f'{meta["id"]} Q{qn}: weak PDF page locator score {score:.2f}')
        english_stem=row.get('stem_en','')
        if not english_stem and row.get('options_en'): english_stem=''
        candidate_id=f'GK20DEC26-{meta["id"]}-Q{qn:03d}'
        item={'candidate_id':candidate_id,'concept_id':concept,'related_concept_ids':[],'related_topics':[],
              'canonical_subject':subject,'canonical_topic':topic,'canonical_subtopic':subtopic,
              'question_number':qn,'question_text_hi':stem_hi,'options_hi':options_hi,
              'model_key_option_number':ans,'answer_in_hindi':f'विकल्प {ans} — {options_hi[ans-1]["text"]}',
              'exam_name':meta['exam'],'exam_year':meta['year'],'exam_date':meta['date'],'paper_name':meta['paper'],
              'paper_code':meta['code'],'booklet_code':meta['booklet'],'language':'Hindi','pdf_page':page,
              'source_label':f'{meta["id"]} — प्रश्न {qn}, PDF पृष्ठ {page}',
              'source_reference':f'{meta["exam"]}; प्रश्न {qn}; PDF पृष्ठ {page}; पेपर कोड {meta["code"]}; पुस्तिका {meta["booklet"]}',
              'source_pdf_url':f'https://github.com/snchat78-svg/AI-COMP/blob/main/{meta["path"]}#page={page}',
              'source_sha256':meta['sha'],'answer_key_label':meta['label'],'answer_key_url':meta['keyurl'],
              'answer_key_status':meta['status'],'review_status':'NEEDS_REVIEW',
              'canonical_mapping_status':'CONCEPT_MAPPED_NEEDS_INDEPENDENT_TOPIC_REVIEW',
              'previous_year_paper_lane':'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM','live_database_write':False,
              'original_question_text_en':english_stem,
              'options_en':row.get('options_en',[]),'explanation_hi':exp,
              'explanation_status':'HINDI_TRANSLATED_ORIGINAL_REFERENCE_EXPLANATION_NEEDS_INDEPENDENT_REVIEW',
              'answer_review_status':'SECONDARY_ANSWER_REFERENCE_NEEDS_OFFICIAL_KEY_RECONCILIATION',
              'transcription_status':f'REFERENCE_TRANSCRIBED; PDF_PAGE_MATCH_SCORE_{score:.2f}; HUMAN_IMAGE_PROOF_PENDING',
              'source_provenance':'USER_REPOSITORY_PDF; PUBLIC_HINDI_OR_ENGLISH_ANSWER_EXPLANATION_REFERENCE; TRANSLATED_WHERE_REQUIRED',
              'reference_page_url':row.get('url') or meta['url']}
        built.append(item)
        tracker.append({'source_id':meta['id'],'exam_name':meta['exam'],'exam_date':meta['date'],'paper_name':meta['paper'],
          'paper_code':meta['code'],'booklet_code':meta['booklet'],'question_number':qn,'pdf_page':page,'candidate_id':candidate_id,
          'concept_id':concept,'canonical_subject':subject,'canonical_topic':topic,'canonical_subtopic':subtopic,
          'model_key_option':ans,'answer_key_status':meta['status'],'transcription_status':item['transcription_status'],
          'review_status':'NEEDS_REVIEW','app_asset_status':'IMPORTED_TO_LOCAL_REVIEW_CANDIDATE_ASSET'})
    excluded=set(meta.get('excluded',set())) | {qn for qn,row in raw_items.items() if row.get('deleted')}
    expected=meta['count']-len(excluded)
    if len(built)!=expected: raise RuntimeError(f'{meta["id"]}: built {len(built)}, expected {expected}')
    # No cross-paper dedupe: enforce unique source-specific IDs only.
    if len({x['candidate_id'] for x in built})!=len(built): raise RuntimeError(f'{sid}: duplicate IDs')
    return built,tracker

def main():
    taxonomy.ensure_taxonomy()
    pdfpages={k:load_pdf_pages(k) for k in SPECS}
    # Fetch/parse reference sources.
    raws={'sr19':parse_sr19(),'sr20':parse_pyqsaarthi(SPECS['sr20']['url'],150),
          'sr22':parse_pyqsaarthi(SPECS['sr22']['url'],100),'sr23':parse_sr23(),
          'sr24':parse_history(SPECS['sr24']['url'],150),'sr25':parse_history(SPECS['sr25']['url'],150)}
    built={}; trackers=[]
    # Run Google translation in a thread pool for English-only fields, one row per candidate.
    # Translation calls are prepared on demand in make_asset; lower concurrency by translating all eligible rows here.
    jobs=[]
    for sid,rows in raws.items():
        for qn,row in rows.items():
            if row.get('deleted'): continue
            if row.get('stem_en') and not row.get('stem_hi'):
                jobs.append((sid,qn,'stem',row['stem_en']))
            if row.get('options_en') and not row.get('options_hi'):
                jobs.append((sid,qn,'options',[x['text'] for x in row['options_en']]))
            if row.get('explanation_en') and not row.get('explanation_hi'):
                jobs.append((sid,qn,'explanation',row['explanation_en']))
    def translate_job(j):
        sid,qn,kind,val=j
        if kind=='options': return sid,qn,kind,[translate_hi(x) for x in val]
        return sid,qn,kind,translate_hi(val)
    translated={}
    with concurrent.futures.ThreadPoolExecutor(max_workers=10) as pool:
        for sid,qn,kind,value in pool.map(translate_job,jobs): translated[(sid,qn,kind)]=value
    for sid,rows in raws.items():
        for qn,row in rows.items():
            if (sid,qn,'stem') in translated: row['stem_hi']=translated[(sid,qn,'stem')]
            if (sid,qn,'options') in translated: row['options_hi']=[{'key':str(i+1),'text':x} for i,x in enumerate(translated[(sid,qn,'options')])]
            if (sid,qn,'explanation') in translated: row['explanation_hi']=translated[(sid,qn,'explanation')]
    for sid,rows in raws.items():
        data,tracker=make_asset(sid,rows,pdfpages[sid]); built[sid]=data; trackers.extend(tracker)
        path=BANK/f'gk_20_dec_2026_{sid}_q1_{SPECS[sid]["count"]}_candidates.json'
        asset={'schema_version':1,'generated_on':'2026-12-24','description':f'{len(data)} source-indexed Hindi Previous Paper candidates from {SPECS[sid]["exam"]}; original paper references and question-specific Hindi answer/explanation. Review-only.',
               'source_id':SPECS[sid]['id'],'source_file':SPECS[sid]['path'],'source_sha256':SPECS[sid]['sha'],
               'reference_page_url':SPECS[sid]['url'],'answer_key_url':SPECS[sid]['keyurl'],'candidate_count':len(data),
               'review_status':'NEEDS_REVIEW','previous_year_paper_lane':'CANDIDATE_ONLY_NOT_IMPORTED_TO_LEARNER_PREVIOUS_EXAM','live_database_write':False,'items':data}
        path.write_text(json.dumps(asset,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
        print(f'{sid}: {len(data)} candidate assets built')
    # Append 100 SR-21 records as tracker-only pending key resolution. Never apply Sanskrit College key to this different booklet.
    for qn in range(1,101):
        trackers.append({'source_id':'SR-21','exam_name':'PTI & Librarian (Secondary Education Department) Exam 2024 — Paper-III General Studies of Rajasthan',
          'exam_date':'2025-10-03','paper_name':'PTI & Librarian Secondary Education Department Exam 2024 — Paper-III Rajasthan GS',
          'paper_code':'40','booklet_code':'SPL-25','question_number':qn,'pdf_page':'','candidate_id':'','concept_id':'',
          'canonical_subject':'राजस्थान सामान्य अध्ययन','canonical_topic':'','canonical_subtopic':'','model_key_option':'',
          'answer_key_status':'OFFICIAL_KEY_NOT_FOUND_FOR_THIS_BOOKLET; DO_NOT_REUSE_SANSKRIT_COLLEGE_KEY',
          'transcription_status':'OCR_AVAILABLE; ANSWER_KEY_IDENTITY_BLOCKER; PAGE_IMAGE_PROOF_PENDING','review_status':'BLOCKED_ANSWER_KEY_PROVENANCE',
          'app_asset_status':'NOT_IMPORTED_PENDING_CORRECT_ANSWER_SOURCE'})
    TRACKER.parent.mkdir(parents=True,exist_ok=True)
    with TRACKER.open('w',newline='',encoding='utf-8-sig') as f:
        w=csv.DictWriter(f,fieldnames=list(trackers[0])); w.writeheader(); w.writerows(trackers)
    total=sum(len(x) for x in built.values())
    if total!=795: raise RuntimeError(f'Expected 795 review candidates (five source-deleted questions excluded) plus 100 SR21 blocked tracker entries; got {total}')
    # Integrate assets in current loader, preserving all earlier assets and order.
    loader=LOADER.read_text(encoding='utf-8')
    # Add constants after the SR18 const.
    anchor="  static const String _sr18GkAssetPath =\n      'assets/question_bank/gk_20_dec_2026_sr18_q1_100_candidates.json';"
    if anchor not in loader: raise RuntimeError('SR18 loader anchor missing')
    consts='\n'.join([f"  static const String _{sid}GkAssetPath =\n      'assets/question_bank/gk_20_dec_2026_{sid}_q1_{SPECS[sid]['count']}_candidates.json';" for sid in built])
    for sid in built:
        if f'_{sid}GkAssetPath' in loader: raise RuntimeError(f'{sid} loader const already exists; avoid duplicate import')
    loader=loader.replace(anchor,anchor+'\n'+consts,1)
    # Add reader declarations before sr8 subject decoding.
    load_anchor="    final sr8SubjectDecoded =\n        jsonDecode(await rootBundle.loadString(_sr8SubjectAssetPath));"
    declarations=[]
    for sid,rows in built.items():
        m=SPECS[sid]
        declarations.append(f"""    final {sid}Rows = await _readSeriesGkAsset(
      _{sid}GkAssetPath,
      sourceId: '{m['id']}',
      examName: '{m['exam']}',
      sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/{m['path']}',
      expectedCount: {len(rows)},
      expectedMaxQuestionNumber: {m['count']},
      answerKeyStatus: '{m['status']}',
      excludedQuestionNumbers: const <int>{{{','.join(map(str,sorted(set(m.get('excluded',set())) | {qn for qn,row in raws[sid].items() if row.get('deleted')})))}}},
    );""")
    # Source prefix exact path prefix should not be over-restricted due spaces; use '.../docs/sources/'
    declarations=[x.replace(f"sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/{SPECS[sid]['path'].split('/')[-1].split('.')[0]} .',", "sourcePathPrefix: 'https://github.com/snchat78-svg/AI-COMP/blob/main/docs/sources/',") for sid,x in zip(built,declarations)]
    loader=loader.replace(load_anchor,'\n'.join(declarations)+'\n\n'+load_anchor,1)
    join_anchor='      ...sr18GkRows,    ];'
    if join_anchor not in loader: raise RuntimeError('allRows SR18 spread anchor missing')
    spreads='\n'.join(f'      ...{sid}Rows,' for sid in built)
    loader=loader.replace(join_anchor,'      ...sr18GkRows,\n'+spreads+'\n    ];',1)
    LOADER.write_text(loader,encoding='utf-8')
    # Register JSON assets.
    pub=PUBSPEC.read_text(encoding='utf-8')
    anchor='    - assets/question_bank/gk_20_dec_2026_sr18_q1_100_candidates.json'
    if anchor not in pub: raise RuntimeError('pubspec SR18 anchor missing')
    adds='\n'.join(f'    - assets/question_bank/gk_20_dec_2026_{sid}_q1_{SPECS[sid]["count"]}_candidates.json' for sid in built)
    pub=pub.replace(anchor,anchor+'\n'+adds,1); PUBSPEC.write_text(pub,encoding='utf-8')
    # Tests: update aggregate count and append batch coverage checks.
    t=TESTS.read_text(encoding='utf-8')
    oldtotal=1235; newtotal=oldtotal+total
    t=re.sub(r'contain \d+ mapped review-only MCQs',f'contain {newtotal} mapped review-only MCQs',t,count=1)
    t=re.sub(r'expect\(items, hasLength\(\d+\)\);',f'expect(items, hasLength({newtotal}));',t,count=1)
    t=re.sub(r'expect\(items\.map\(\(item\) => item\.candidateId\)\.toSet\(\), hasLength\(\d+\)\);',f'expect(items.map((item) => item.candidateId).toSet(), hasLength({newtotal}));',t,count=1)
    t=re.sub(r'expect\(english, hasLength\(\d+\)\);', 'expect(english, hasLength(733));', t, count=1)
    block="\n  test('SR-19, SR-20, SR-22 to SR-25 are source-linked Hindi four-option review candidates', () async {\n    final items = await LocalPreviousPaperCandidates.loadAll();\n"
    for sid,rows in built.items():
        nums=[x['model_key_option_number'] for x in rows]
        block+=f"""
    final {sid} = items.where((item) => item.candidateId.startsWith('GK20DEC26-{SPECS[sid]['id']}-Q')).toList()
      ..sort((a,b) => a.questionNumber.compareTo(b.questionNumber));
    expect({sid}, hasLength({len(rows)}));
    expect({sid}.map((item) => item.questionNumber).toSet(), hasLength({len(rows)}));
    expect({sid}.every((item) => item.questionTextHindi.isNotEmpty && item.optionsHindi.length == 4 &&
        item.answerInHindi.isNotEmpty && item.explanationHindi?.isNotEmpty == true &&
        item.topic.isNotEmpty && item.subtopic.isNotEmpty && item.pdfPage >= 2 &&
        item.reviewStatus == 'NEEDS_REVIEW' && !item.liveDatabaseWrite), isTrue);
"""
    block+='  });\n'
    test_anchor="\n  test('English-section candidates preserve original English questions and all options'"
    if test_anchor not in t: raise RuntimeError('test insertion anchor missing')
    if 'SR-19, SR-20, SR-22 to SR-25 are source-linked' not in t: t=t.replace(test_anchor,block+test_anchor,1)
    TESTS.write_text(t,encoding='utf-8')
    batch_note = f"""

## SR-19 to SR-25 Import Batch A — 2026-12-24

- Added **{total} source-attributed Hindi review candidates** to the local app assets: SR-19 100; SR-20 148; SR-22 98; SR-23 149; SR-24 150; SR-25 150. Five questions are absent from the answerable app assets because the answer-source pages identify them as deleted by RPSC: SR-20 Q68/Q149, SR-22 Q6/Q28, SR-23 Q116. They remain in the 900-row tracker with explicit `EXCLUDED_BY_OFFICIAL_FINAL_KEY` status and are not assigned invented options/answers.
- SR-21 Q1-Q100 are transcription-inventory rows only and remain blocked from app import because the uploaded booklet cover identifies a different sitting (PTI & Librarian Secondary Education Department, SPL-25, handwritten 03-10-2025) from the readily available RPSC/Rise key (Sanskrit College Education, 03-05-2025). The uploaded scan's later questions differ; do not apply that unrelated key.
- Every imported record has its own SR-specific candidate ID, four Hindi options, Hindi answer, translated/original Hindi explanation, exact source-paper question number, PDF page match, paper reference and canonical topic/subtopic. Repeated questions are intentionally retained across separate paper IDs.
- All {total} records remain `NEEDS_REVIEW`, candidate-only, live_database_write=false; no verified-history, Quiz or production DB write. Source-page transcription and answer-key reconciliation still require independent review.
- Aggregate offline candidates expected: **{newtotal}**. English-original records expected: **733** (previous 333 + SR-19 100 + SR-24/25 300).

**NEXT:** investigate the correct SR-21 answer key/source; image-proof question/options for the 795 imported records; reconcile SR-20/22 model/final key and SR-24/25 secondary answers; improve any taxonomy fallback flags; then continue with SR-21 only when answers are supported.

"""
    audit_old=AUDIT.read_text(encoding='utf-8') if AUDIT.exists() else ''
    AUDIT.write_text(audit_old+batch_note,encoding='utf-8')
    work_entry=f"## 2026-12-24 — SR-19 to SR-25 Import Batch A: {total} candidates added\n\n- Candidate assets and app wiring added for SR-19, SR-20, SR-22, SR-23, SR-24 and SR-25. Exact counts: 100, 148, 98, 149, 150 and 150 respectively = **{total} review-only paper appearances**. Five paper questions were deleted in the official final-key record/reproduced explanation pages (SR-20 Q68/Q149; SR-22 Q6/Q28; SR-23 Q116) and remain tracker-only.\n- SR-21 Q1-Q100 remain answer-source blocked; do not reuse the distinct Sanskrit College Paper-III key for the Secondary Education SPL-25 booklet.\n- Each asset row carries SR-specific ID, Hindi question/options/answer/explanation, page locator, source SHA/reference and canonical topic/subtopic. Duplicate stems across papers are not deduplicated.\n- All imported rows are NEEDS_REVIEW and not Quiz/verified/DB eligible. Aggregate local candidate count expected: {newtotal}; English-original count expected: 733.\n\n**NEXT:** resolve SR-21 key provenance; perform page-image proofread and independent key/topic review of the 795 imported records; verify Flutter exact-HEAD tests; then resume at SR-21 Q1 only after answer source is established.\n\n---\n\n"
    for doc in (ROOT/'docs/WORK_LOG.md',ROOT/'docs/PROJECT_CONTINUITY_CHECKPOINT.md'):
        if doc.exists(): doc.write_text(work_entry+doc.read_text(encoding='utf-8'),encoding='utf-8')
    print(f'TOTAL IMPORT CANDIDATES: {total}; SR-21 blocked tracker rows: 100; aggregate local candidates expected: {newtotal}')

if __name__=='__main__': main()
