#!/usr/bin/env python3
import json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import content_vocabulary, content_reading, content_grammar, content_listening
CATS = [
 ("vocabulary","Vocabulary","Band-focused words with Arabic meanings","translate",content_vocabulary.QUESTIONS),
 ("reading","Reading","Timed academic passages","menu_book",content_reading.QUESTIONS),
 ("grammar","Grammar & Use","Structures IELTS rewards","edit_note",content_grammar.QUESTIONS),
 ("listening","Listening (Transcript)","Read-the-audio tasks, no audio files","hearing",content_listening.QUESTIONS),
]
os.makedirs('assets/questions', exist_ok=True)
seen=set(); total=0; man=[]; ar_map={}
for cid,title,sub,icon,qs in CATS:
    for q in qs:
        assert q['id'] not in seen, q['id']; seen.add(q['id'])
        assert len(q['choices'])==4 and 0<=q['answer']<4, q['id']
        if 'ar' in q:
            ar_map[q['id']]=q.pop('ar')
        q['sample']=False
    json.dump({"questions":qs}, open(f'assets/questions/{cid}.json','w'), ensure_ascii=False, indent=1)
    man.append({"id":cid,"title":title,"subtitle":sub,"icon":icon,"endorsement":False})
    total+=len(qs); print(cid, len(qs))
json.dump({"categories":man}, open('assets/questions/manifest.json','w'), ensure_ascii=False, indent=1)
os.makedirs('assets/questions/i18n', exist_ok=True)
json.dump(ar_map, open('assets/questions/i18n/ar.json','w'), ensure_ascii=False, indent=1)
print('ar explanations:', len(ar_map))
print('TOTAL', total)
