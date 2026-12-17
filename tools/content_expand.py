# Original IELTS-style questions written for this app (not official IELTS
# material). Appends new items to the bank and Arabic explanations; safe to
# re-run because existing ids are skipped.
import json, os
ROOT = os.path.join(os.path.dirname(__file__), "..", "assets", "questions")
def load(cat):
    with open(os.path.join(ROOT, cat + ".json"), encoding="utf-8") as f:
        return json.load(f)["questions"]
def save(cat, qs):
    with open(os.path.join(ROOT, cat + ".json"), "w", encoding="utf-8") as f:
        json.dump({"questions": qs}, f, ensure_ascii=False, indent=1)
        f.write("\n")
AR = {}
def add(cat, items):
    qs = load(cat); have = {q["id"] for q in qs}; n = 0
    for it in items:
        if it["id"] in have: continue
        qs.append(it); n += 1
    save(cat, qs); print(cat, "added", n, "total", len(qs))
def q(qid, text, choices, answer, expl, ar, source):
    AR[qid] = ar
    return {"id": qid, "q": text, "choices": choices, "answer": answer,
            "explanation": expl, "source": source, "sample": False}

# --- Vocabulary: (word, correct meaning, 3 distractors, arabic meaning)
VOCAB = [
 ("inevitable","certain to happen",["easy to avoid","hard to notice","quick to finish"],"حتمي، لا يمكن تجنبه"),
 ("significant","important or large enough to notice",["very small","not related","easy to copy"],"مهم أو كبير بشكل ملحوظ"),
 ("decline","to become less or worse",["to grow fast","to stay hidden","to agree fully"],"ينخفض أو يتراجع"),
 ("demonstrate","to show clearly",["to hide carefully","to guess quickly","to forget slowly"],"يُظهر بوضوح / يبرهن"),
 ("consequence","a result of an action",["a reason before an event","a type of question","a short summary"],"نتيجة أو عاقبة"),
 ("essential","very necessary",["not needed","slightly useful","easy to replace"],"ضروري جدًا"),
 ("factor","one thing that affects a result",["a final answer only","a written report","a strong opinion"],"عامل مؤثر"),
 ("global","relating to the whole world",["only in one city","inside a building","very local"],"عالمي"),
 ("impact","a strong effect",["a weak colour","a small tool","a short visit"],"تأثير قوي"),
 ("individual","one single person",["a large group","a public building","a shared rule"],"فرد واحد"),
 ("major","large or important",["tiny and unimportant","hidden from view","easy to break"],"رئيسي أو كبير"),
 ("obtain","to get something",["to lose something","to refuse something","to sell something"],"يحصل على"),
 ("previous","happening before",["happening later","happening now","never happening"],"سابق"),
 ("require","to need something",["to offer something","to avoid something","to repeat something"],"يتطلب / يحتاج"),
 ("resource","something useful that can be used",["a useless object","a strict rule","a short story"],"مورد مفيد"),
 ("similar","almost the same",["completely different","very expensive","hard to find"],"متشابه"),
 ("specific","clearly defined and exact",["general and vague","loud and public","slow and weak"],"محدد ودقيق"),
 ("strategy","a plan to reach a goal",["a random guess","a final result","a daily habit only"],"استراتيجية / خطة"),
 ("sufficient","enough",["too little","more than needed","not available"],"كافٍ"),
 ("traditional","following old customs",["very new and modern","rare and unknown","simple to change"],"تقليدي"),
 ("benefit","an advantage or good result",["a problem or loss","a strict limit","a hidden cost"],"فائدة أو ميزة"),
 ("challenge","a difficult task or problem",["an easy answer","a quick success","a free gift"],"تحدٍّ أو مهمة صعبة"),
 ("environment","the natural world around us",["a school subject only","a type of machine","a city centre only"],"البيئة"),
 ("evidence","facts that show something is true",["a personal feeling","a future plan","a short opinion"],"دليل أو أدلة"),
]
items=[]
for i,(w,correct,dist,ar) in enumerate(VOCAB):
    choices = dist.copy(); pos = i % 4; choices.insert(pos, correct)
    items.append(q(f"v{37+i:03d}", f"Choose the word closest in meaning to {w.upper()}:",
        choices, pos, f"{w.capitalize()} means {correct}. Arabic: {ar}",
        f"{w.capitalize()} تعني: {ar}. الجواب: {correct}.",
        "Original, IELTS band 6-7 vocabulary"))
add("vocabulary", items)

# --- Grammar: (sentence, choices, answer, english rule, arabic rule)
GRAMMAR = [
 ("She has lived in this city _____ 2019.",["for","since","from","until"],1,"Use since with a starting point in time.","نستخدم since مع نقطة بداية في الزمن."),
 ("If it rains tomorrow, we _____ at home.",["stay","stayed","will stay","would stayed"],2,"First conditional: if + present, will + verb.","الشرط الأول: if + مضارع، ثم will + فعل."),
 ("The report _____ by the team last week.",["wrote","was written","writes","is write"],1,"Passive past: was + past participle.","المبني للمجهول في الماضي: was + التصريف الثالث."),
 ("He is interested _____ learning new languages.",["on","at","in","for"],2,"Interested in + noun or -ing.","نقول interested in ثم اسم أو فعل ing."),
 ("There are _____ students in the class today.",["much","many","a little","less"],1,"Many is used with countable plural nouns.","many مع الأسماء المعدودة بصيغة الجمع."),
 ("I have _____ finished my homework.",["yet","already","still","ever"],1,"Already is used in positive present perfect sentences.","already في جمل المضارع التام المثبتة."),
 ("The more you practise, _____ you become.",["the better","more better","best","the best"],0,"The more..., the better... is a fixed pattern.","نمط ثابت: the more... the better..."),
 ("She asked me where I _____.",["live","lived","lives","living"],1,"Reported speech moves the tense back.","في الكلام المنقول نرجع بالزمن خطوة."),
 ("You _____ smoke in the hospital. It is forbidden.",["must not","do not have to","might not","would not"],0,"Must not means it is forbidden.","must not تعني ممنوع."),
 ("By 2030, the city _____ a new airport.",["builds","will have built","built yesterday","is build"],1,"Future perfect: will have + past participle.","المستقبل التام: will have + التصريف الثالث."),
 ("Neither the teacher nor the students _____ in the room.",["was","were","is","be"],1,"With neither...nor, the verb agrees with the nearer subject.","مع neither...nor يوافق الفعل الفاعل الأقرب."),
 ("He suggested _____ a break.",["to take","take","taking","took"],2,"Suggest is followed by -ing.","بعد suggest يأتي فعل ing."),
 ("The book, _____ was written in 1990, is still popular.",["who","which","where","when"],1,"Which refers to things.","which تعود على الأشياء."),
 ("I wish I _____ more time to study.",["have","had","has","having"],1,"Wish + past simple for a present wish.","wish + ماضٍ بسيط لأمنية في الحاضر."),
 ("She speaks English _____ than her brother.",["more fluent","fluently","more fluently","most fluent"],2,"Comparative adverb: more fluently than.","صيغة المقارنة للظرف: more fluently than."),
 ("The data _____ that prices are rising.",["show","shows","showing","shown"],0,"Data is treated as plural in academic writing.","data تُعامل كجمع في الكتابة الأكاديمية."),
 ("He denied _____ the money.",["take","to take","taking","took"],2,"Deny is followed by -ing.","بعد deny يأتي فعل ing."),
 ("_____ the bad weather, the match continued.",["Because","Despite","Although","Unless"],1,"Despite + noun phrase.","despite يتبعها اسم أو عبارة اسمية."),
 ("She is used to _____ early.",["get up","getting up","got up","gets up"],1,"Be used to + -ing means be accustomed to.","be used to + ing تعني معتاد على."),
 ("The students, as well as the teacher, _____ present.",["was","were","is","be"],1,"The main subject here is plural in meaning with as well as in this exam pattern; were fits the plural group.","الفاعل هنا جمع في المعنى، فنستخدم were."),
 ("I look forward to _____ from you.",["hear","hearing","heard","hears"],1,"Look forward to + -ing.","بعد look forward to يأتي فعل ing."),
 ("Hardly had he arrived _____ it started to rain.",["than","when","then","that"],1,"Hardly...when is a fixed pattern.","نمط ثابت: hardly...when."),
 ("The harder she worked, _____ results she got.",["the better","better","best","more good"],0,"The harder..., the better... pattern.","نمط: the harder... the better..."),
 ("He would rather _____ at home tonight.",["stay","stays","staying","stayed"],0,"Would rather + base verb.","would rather + فعل أساسي."),
 ("It is important that every student _____ on time.",["arrive","arrives","arrived","arriving"],0,"Subjunctive after it is important that: base verb.","بعد it is important that نستخدم الفعل الأساسي."),
 ("She had her car _____ yesterday.",["repair","repaired","repairing","repairs"],1,"Have something done: have + object + past participle.","have + مفعول + تصريف ثالث تعني جعل شخصًا يفعل الشيء."),
 ("_____ you study, you will not pass.",["If","Unless","Because","Although"],1,"Unless means if not.","unless تعني إذا لم."),
 ("The number of cars _____ increased.",["have","has","are","were"],1,"The number of takes a singular verb.","the number of تأخذ فعلًا مفردًا."),
 ("A number of cars _____ parked outside.",["is","was","are","be"],2,"A number of takes a plural verb.","a number of تأخذ فعلًا جمعًا."),
 ("He stopped _____ coffee because it kept him awake.",["drink","to drink","drinking","drank"],2,"Stop + -ing means quit an activity.","stop + ing تعني التوقف عن نشاط."),
 ("She remembered _____ the door before leaving.",["lock","locking","locked","locks"],1,"Remember + -ing looks back at a past action.","remember + ing تعني تذكّر فعل حدث في الماضي."),
 ("The film was so boring that I _____ asleep.",["fall","fell","fallen","falls"],1,"Past simple fell after was.","الماضي البسيط fell."),
 ("No sooner had we left _____ the phone rang.",["than","when","then","that"],0,"No sooner...than is a fixed pattern.","نمط ثابت: no sooner...than."),
 ("He is capable _____ solving the problem.",["to","of","for","with"],1,"Capable of + -ing.","capable of + ing."),
 ("The teacher made the students _____ the exercise again.",["do","to do","doing","did"],0,"Make someone + base verb.","make + شخص + فعل أساسي."),
 ("I would prefer tea _____ coffee.",["than","to","from","over than"],1,"Prefer X to Y.","نقول prefer X to Y."),
]
items=[]
for i,(s,choices,ans,rule,ar) in enumerate(GRAMMAR):
    items.append(q(f"gr{25+i:03d}", s, choices, ans, rule+f" Arabic: {ar}",
        ar+f" الجواب: {choices[ans]}.", "Original, IELTS grammar"))
add("grammar", items)
with open("/tmp/ielts_ar_new.json","w",encoding="utf-8") as f: json.dump(AR,f,ensure_ascii=False)
print("ar new",len(AR))
