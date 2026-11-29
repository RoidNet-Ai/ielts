#!/usr/bin/env python3
import json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from choice_patches import PATCHES
import content_vocabulary, content_reading, content_grammar, content_listening, content_writing, content_speaking
CATS = [
 ("vocabulary","Vocabulary","Band-focused words with Arabic meanings","translate",content_vocabulary.QUESTIONS),
 ("reading","Reading","Timed academic passages","menu_book",content_reading.QUESTIONS),
 ("grammar","Grammar & Use","Structures IELTS rewards","edit_note",content_grammar.QUESTIONS),
 ("listening","Listening (Transcript)","Read-the-audio tasks, no audio files","hearing",content_listening.QUESTIONS),
 ("writing","Writing","Task 1/2 conventions, structures and model analysis","rate_review",content_writing.QUESTIONS),
 ("speaking","Speaking","Parts 1-3 strategy with sample-answer evaluation","record_voice_over",content_speaking.QUESTIONS),
]
os.makedirs('assets/questions', exist_ok=True)
import hashlib as _hl
def permute(q):
    ch=q['choices']; n=len(ch)
    if n<2: return
    j=' '.join(ch).lower()
    if any(k in j for k in ('all of the above','none of the above','yukaridakilerin hepsi','yukarıdakilerin hepsi','asagidakilerin hepsi','aşağıdakilerin hepsi','hicbiri','hiçbiri','both a and b','a dan b','a ve b')): return
    correct=ch[q['answer']]
    h=int(_hl.sha256(q['id'].encode()).hexdigest(),16)
    target=h % n
    rest=[c for i,c in enumerate(ch) if i!=q['answer']]
    k=(h>>8)%len(rest)
    rest=rest[k:]+rest[:k]
    q['choices']=rest[:target]+[correct]+rest[target:]
    q['answer']=target
seen=set(); total=0; man=[]; ar_map={}
for cid,title,sub,icon,qs in CATS:
    for q in qs:
        assert q['id'] not in seen, q['id']; seen.add(q['id'])
        assert len(q['choices'])==4 and 0<=q['answer']<4, q['id']
        if 'ar' in q:
            ar_map[q['id']]=q.pop('ar')
        q['sample']=False
    for q in qs:
        if q['id'] in PATCHES:
            q['choices'],q['answer']=list(PATCHES[q['id']][0]),PATCHES[q['id']][1]
        permute(q)
    json.dump({"questions":qs}, open(f'assets/questions/{cid}.json','w'), ensure_ascii=False, indent=1)
    man.append({"id":cid,"title":title,"subtitle":sub,"icon":icon,"endorsement":False})
    total+=len(qs); print(cid, len(qs))
json.dump({"categories":man}, open('assets/questions/manifest.json','w'), ensure_ascii=False, indent=1)
os.makedirs('assets/questions/i18n', exist_ok=True)
json.dump(ar_map, open('assets/questions/i18n/ar.json','w'), ensure_ascii=False, indent=1)
print('ar explanations:', len(ar_map))
print('TOTAL', total)
