# Original writing/speaking strategy questions written for this app.
import json, os
ROOT = os.path.join(os.path.dirname(__file__), "..", "assets", "questions")
def load(cat):
    with open(os.path.join(ROOT, cat + ".json"), encoding="utf-8") as f:
        return json.load(f)["questions"]
def save(cat, qs):
    with open(os.path.join(ROOT, cat + ".json"), "w", encoding="utf-8") as f:
        json.dump({"questions": qs}, f, ensure_ascii=False, indent=1); f.write("\n")
AR = {}
def add(cat, items):
    qs = load(cat); have = {x["id"] for x in qs}; n = 0
    for it in items:
        if it["id"] not in have: qs.append(it); n += 1
    save(cat, qs); print(cat, "added", n, "total", len(qs))
def build(prefix, start, data, source):
    items=[]
    for i,(text,correct,wrongs,ar) in enumerate(data):
        choices=wrongs.copy(); pos=i%4; choices.insert(pos,correct)
        qid=f"{prefix}{start+i:03d}"
        AR[qid]=ar+f" الجواب: {correct}."
        items.append({"id":qid,"q":text,"choices":choices,"answer":pos,
            "explanation":ar.replace("السبب: ","")+" Arabic: "+ar,
            "source":source,"sample":False})
    return items

WRITING = [
 ("In Writing Task 2, the introduction should:", "paraphrase the question and give your position", ["copy the question word for word","list every example you know","start with a personal story"], "السبب: المقدمة تعيد صياغة السؤال وتوضح موقفك."),
 ("A good Task 2 essay usually has:", "an introduction, two or three body paragraphs and a conclusion", ["one very long paragraph","only a conclusion","ten short paragraphs"], "السبب: بنية واضحة: مقدمة وفقرات جسم وخاتمة."),
 ("Each body paragraph should start with:", "a clear topic sentence", ["a statistic with no explanation","the word 'firstly' only","a question to the reader"], "السبب: جملة موضوع واضحة في بداية كل فقرة."),
 ("Which linking word shows contrast?", "However", ["Moreover","Therefore","For example"], "السبب: However تفيد التناقض."),
 ("Which linking word gives a result?", "Therefore", ["However","Meanwhile","In contrast"], "السبب: Therefore تفيد النتيجة."),
 ("In Task 1, you should NOT:", "give your personal opinion", ["describe main trends","compare figures","write an overview"], "السبب: في المهمة الأولى لا تعطي رأيك الشخصي."),
 ("The minimum word count for Task 1 is:", "150 words", ["100 words","200 words","250 words"], "السبب: الحد الأدنى للمهمة الأولى 150 كلمة."),
 ("The minimum word count for Task 2 is:", "250 words", ["150 words","200 words","300 words"], "السبب: الحد الأدنى للمهمة الثانية 250 كلمة."),
 ("Paraphrasing means:", "saying the same idea in different words", ["copying exactly","making the text longer only","translating word by word"], "السبب: إعادة الصياغة هي قول الفكرة بكلمات مختلفة."),
 ("A strong conclusion should:", "restate your position and main points briefly", ["add a brand new idea","ask the examiner a question","repeat the introduction exactly"], "السبب: الخاتمة تعيد موقفك ونقاطك الرئيسية باختصار."),
 ("Which sentence is formal enough for Task 2?", "Many people believe that technology has changed education.", ["Kids these days love phones a lot.","You know, tech is really cool.","I reckon school is boring."], "السبب: الأسلوب الرسمي يناسب المهمة الثانية."),
 ("To support a main idea, you should give:", "an explanation and an example", ["only a famous quote","three new ideas","your name and age"], "السبب: ادعم الفكرة بشرح ومثال."),
 ("In a process diagram (Task 1), use mainly:", "the passive voice and sequence words", ["your opinions","future plans only","questions"], "السبب: في وصف العمليات استخدم المبني للمجهول وكلمات التسلسل."),
 ("A map description (Task 1) should compare:", "what changed between the two maps", ["your favourite places","prices in the town","the weather"], "السبب: قارن ما تغير بين الخريطتين."),
 ("Which word describes a small increase?", "a slight rise", ["a dramatic surge","a sharp fall","a complete collapse"], "السبب: slight rise تعني ارتفاعًا بسيطًا."),
 ("Which word describes a fast, large fall?", "a sharp decline", ["a steady growth","a slight rise","a stable level"], "السبب: sharp decline تعني انخفاضًا حادًا."),
 ("'The figure remained stable' means it:", "did not change much", ["rose quickly","fell to zero","doubled"], "السبب: remained stable تعني بقي ثابتًا تقريبًا."),
 ("In Task 2, if the question asks 'To what extent do you agree?', you should:", "state how much you agree and defend it", ["describe both sides with no position","write only examples","ask for more information"], "السبب: حدد درجة موافقتك ودافع عنها."),
 ("A 'discuss both views' essay must:", "cover both views and give your opinion", ["cover one view only","avoid an opinion","list statistics only"], "السبب: ناقش الرأيين وأعطِ رأيك."),
 ("Good time management in Writing is about:", "20 minutes for Task 1 and 40 for Task 2", ["60 minutes for Task 1","10 minutes for both","writing Task 2 first always"], "السبب: نحو 20 دقيقة للمهمة الأولى و40 للثانية."),
 ("Before writing, planning helps you:", "organise ideas and avoid repeating yourself", ["write faster without thinking","use more difficult words only","skip the conclusion"], "السبب: التخطيط ينظم الأفكار ويمنع التكرار."),
 ("Which is the best overview sentence?", "Overall, sales rose in both countries, but growth was faster in the first.", ["Sales were 20 in 2000 and 30 in 2001 and 40 in 2002.","I think sales are interesting.","The chart is a bar chart with two countries."], "السبب: النظرة العامة تلخص الاتجاه الرئيسي بدون أرقام."),
 ("Using a wide range of vocabulary means:", "using varied words accurately, not repeating the same word", ["using the longest words you know","inventing new words","using slang"], "السبب: تنوع المفردات مع الدقة، لا تكرار نفس الكلمة."),
 ("A sentence with a range of structures is:", "Although prices rose, demand remained high because incomes grew.", ["Prices rose. Demand stayed. Incomes grew.","Prices, prices, prices rose.","Rising prices and demand."], "السبب: جملة مركبة تظهر تنوع التراكيب."),
 ("Spelling and punctuation errors:", "can lower your score if they make meaning unclear", ["never matter","raise your score","are required"], "السبب: الأخطاء التي تعيق المعنى تخفض الدرجة."),
 ("In General Training Task 1, you write:", "a letter", ["an essay","a report about a chart","a story"], "السبب: في التدريب العام المهمة الأولى رسالة."),
 ("A formal letter should end with:", "Yours faithfully or Yours sincerely", ["See you soon","Love from","Bye for now"], "السبب: نهاية رسمية للرسالة الرسمية."),
 ("Which phrase introduces an example?", "For instance", ["In conclusion","On the other hand","As a result"], "السبب: For instance تقدم مثالًا."),
 ("Which phrase adds another point?", "Furthermore", ["However","Instead","In contrast"], "السبب: Furthermore تضيف نقطة أخرى."),
 ("To compare two figures, you can write:", "twice as high as", ["very high high","more high than","highly than"], "السبب: twice as high as للمقارنة الدقيقة."),
 ("'Approximately' is used when a figure is:", "not exact", ["exactly correct","very large","very small"], "السبب: approximately تعني تقريبًا، الرقم غير دقيق."),
 ("In Task 2, memorised essays are risky because:", "they may not answer the actual question", ["examiners love them","they are always too short","they use good grammar"], "السبب: المقالات المحفوظة قد لا تجيب عن السؤال الفعلي."),
 ("A clear position means the reader knows:", "exactly what you think about the topic", ["your age","where you live","how fast you write"], "السبب: الموقف الواضح يبين رأيك بدقة."),
 ("Paragraphs help the reader by:", "grouping related ideas together", ["making the essay look longer","hiding weak ideas","avoiding linking words"], "السبب: الفقرات تجمع الأفكار المرتبطة."),
 ("Which is a good topic sentence?", "One major benefit of online learning is flexibility.", ["Online learning is a thing.","Many things can be said.","In my country, many people."], "السبب: جملة موضوع واضحة ومحددة."),
 ("Data in Task 1 should be:", "selected and grouped, not every number listed", ["copied in full","invented if missing","put in the introduction"], "السبب: اختر الأرقام المهمة وجمّعها، لا تسرد كل رقم."),
 ("If you finish early, you should:", "check grammar, spelling and word count", ["add a new paragraph with new ideas","leave immediately","rewrite everything"], "السبب: راجع القواعد والإملاء وعدد الكلمات."),
 ("Writing in pencil or pen in the test:", "follow the test centre instructions on the day", ["is always forbidden","must be in colour","does not matter at all"], "السبب: اتبع تعليمات مركز الاختبار في اليوم نفسه."),
 ("A band 7 essay shows:", "clear ideas, good organisation and varied language with some errors", ["perfect English with no errors","very short paragraphs","only simple sentences"], "السبب: الدرجة 7: أفكار واضحة وتنظيم جيد ولغة متنوعة مع بعض الأخطاء."),
]
add("writing", build("wr",22,WRITING,"RoidNet original, IELTS-style"))

SPEAKING = [
 ("In Speaking Part 2, you speak for:", "1 to 2 minutes", ["10 seconds","5 minutes","30 minutes"], "السبب: في الجزء الثاني تتحدث من دقيقة إلى دقيقتين."),
 ("Before Part 2, you get:", "1 minute to prepare and make notes", ["10 minutes to write an essay","no time at all","a dictionary"], "السبب: دقيقة واحدة للتحضير والملاحظات."),
 ("Speaking Part 3 questions are:", "more abstract and about society in general", ["only about your family","yes/no only","about spelling"], "السبب: أسئلة الجزء الثالث أعم وأكثر تجريدًا."),
 ("If you do not understand a question, you should:", "ask the examiner to repeat or explain it", ["stay silent","answer a different question","leave the room"], "السبب: اطلب من الممتحن إعادة السؤال أو شرحه."),
 ("Fluency means:", "speaking smoothly without long pauses", ["speaking very fast","using only difficult words","never making mistakes"], "السبب: الطلاقة هي الكلام بسلاسة دون توقفات طويلة."),
 ("Which answer develops the idea best? Q: 'Do you like your city?'", "Yes, it is lively and has good transport, although traffic can be slow at peak times.", ["Yes.","City good.","I live in a city with buildings and roads and people."], "السبب: جواب مباشر مع سبب وتفصيل."),
 ("Using idioms in Speaking:", "can help if used naturally and correctly", ["must be in every sentence","always lowers your score","replaces grammar"], "السبب: التعابير الاصطلاحية تساعد إذا استُخدمت طبيعيًا وبصحة."),
 ("Pronunciation is judged on:", "how clearly the examiner can understand you", ["having a British accent only","speaking loudly","speed only"], "السبب: النطق يُقيّم بوضوح فهم الممتحن لك."),
 ("If you make a grammar mistake while speaking:", "correct yourself briefly and continue", ["stop and start again from the beginning","apologise for a minute","stay silent"], "السبب: صحح بسرعة وتابع."),
 ("Part 1 topics are usually about:", "your life, home, work or studies and interests", ["world politics","advanced science","history dates"], "السبب: الجزء الأول عن حياتك واهتماماتك."),
 ("A good Part 2 answer follows:", "the points on the cue card in order", ["a memorised story about another topic","only the first point","no structure at all"], "السبب: اتبع نقاط بطاقة الموضوع بالترتيب."),
 ("Which phrase buys thinking time naturally?", "That's an interesting question; let me think.", ["Errr... ummm... (long silence)","I don't know, next question.","What?"], "السبب: عبارة طبيعية لكسب وقت للتفكير."),
 ("Giving examples in Part 3:", "makes your answer stronger and clearer", ["is forbidden","wastes time always","lowers fluency"], "السبب: الأمثلة تقوي الجواب وتوضحه."),
 ("Which is a good way to compare in Part 3?", "In the past people wrote letters, whereas today they send messages instantly.", ["Past letters. Today messages.","People old, people new.","Letters good, messages good."], "السبب: مقارنة واضحة بتركيب جيد."),
 ("The examiner will:", "ask questions and listen; they are not your enemy", ["correct every mistake immediately","give you your score at the end","write your answers for you"], "السبب: الممتحن يسأل ويستمع، ليس عدوك."),
 ("Memorised answers are risky because:", "they may not match the question and sound unnatural", ["they are always perfect","examiners reward them","they improve pronunciation"], "السبب: الأجوبة المحفوظة قد لا تناسب السؤال وتبدو غير طبيعية."),
 ("To show range of vocabulary, you can:", "use precise words and paraphrase instead of repeating", ["repeat 'good' many times","use words you are unsure of","speak in your first language"], "السبب: كلمات دقيقة وإعادة صياغة بدل التكرار."),
 ("Which sentence uses a conditional well?", "If I had more free time, I would learn to play the piano.", ["If I have time yesterday, I play piano.","I would if time more.","Free time piano learn."], "السبب: جملة شرطية صحيحة تظهر تنوع القواعد."),
 ("Speaking test length is about:", "11 to 14 minutes", ["5 minutes","30 minutes","1 hour"], "السبب: اختبار المحادثة نحو 11 إلى 14 دقيقة."),
 ("In Part 1, answers should be:", "short but with a reason or detail", ["one word","five minutes long","memorised paragraphs"], "السبب: أجوبة قصيرة مع سبب أو تفصيل."),
 ("If the examiner stops you in Part 2, it usually means:", "you have spoken enough and time is up", ["you failed","your answer was wrong","the test is cancelled"], "السبب: إيقافك يعني أن الوقت انتهى وتحدثت بما يكفي."),
 ("Eye contact and friendly tone:", "help you sound natural and confident", ["are forbidden","lower your score","replace answers"], "السبب: التواصل البصري والنبرة الودودة يساعدان على الطبيعية."),
 ("Which answer is best? Q: 'How do you usually travel to work?'", "I usually take the bus because it is cheap, though it can be crowded in the morning.", ["Bus.","I travel by bus, bus, bus every day bus.","Work is important for money and life."], "السبب: جواب واضح مع سبب وتفصيل."),
 ("Using linking words like 'because', 'so' and 'although':", "helps organise your ideas clearly", ["is only for writing","confuses the examiner","must be avoided"], "السبب: كلمات الربط تنظم أفكارك بوضوح."),
 ("If you cannot remember a word, you can:", "describe it in other words and continue", ["stop speaking","use your first language only","end the test"], "السبب: صِف الكلمة بكلمات أخرى وتابع."),
 ("Part 3 answers should be:", "longer, with reasons, examples and discussion", ["one word","only personal stories","yes or no"], "السبب: أجوبة الجزء الثالث أطول مع أسباب وأمثلة."),
 ("Which phrase introduces your opinion politely?", "In my view,", ["You are wrong because","Listen to me now","Obviously everyone knows"], "السبب: In my view تقدم رأيك بأدب."),
 ("Recording yourself practising helps you:", "hear pauses, mistakes and pronunciation problems", ["memorise the examiner","avoid speaking","improve writing only"], "السبب: التسجيل يكشف التوقفات والأخطاء ومشاكل النطق."),
 ("A band 7 speaker can:", "speak at length with some hesitation and a range of language", ["speak perfectly with no errors","only use simple sentences","never pause"], "السبب: متحدث الدرجة 7 يتكلم مطولًا بلغة متنوعة مع بعض التردد."),
 ("When describing a person in Part 2, mention:", "who they are, how you know them and why they matter to you", ["only their age","their address","nothing personal"], "السبب: اذكر من هو وكيف تعرفه ولماذا يهمك."),
 ("Which is natural small talk before the test starts?", "Answering the examiner's greeting politely and briefly", ["Asking for your score","Reading your notes aloud","Staying silent and looking down"], "السبب: رد التحية بأدب وباختصار."),
 ("Stress on the wrong syllable can:", "make a word hard to understand", ["improve fluency","raise your score","not matter at all"], "السبب: النبر الخاطئ قد يصعّب فهم الكلمة."),
 ("To extend an answer, add:", "a reason, an example or a comparison", ["the same sentence again","a long silence","an unrelated topic"], "السبب: أضف سببًا أو مثالًا أو مقارنة."),
 ("Which answer best fits Part 3? Q: 'Will online education replace schools?'", "Probably not completely, because schools also teach social skills, but online learning will keep growing.", ["Yes.","Schools are buildings with teachers and students inside them.","I like my school very much."], "السبب: رأي متوازن مع سبب في الجزء الثالث."),
 ("Practising with a partner helps because:", "you get used to real questions and timing", ["you can memorise together only","it replaces studying vocabulary","the examiner knows your partner"], "السبب: التدريب مع شريك يعودك على الأسئلة والتوقيت."),
 ("If a question is about a topic you know little about:", "say so briefly, then give a general opinion", ["invent facts confidently","refuse to answer","change the topic completely"], "السبب: اعترف باختصار ثم أعطِ رأيًا عامًا."),
 ("Good intonation means:", "your voice rises and falls naturally to show meaning", ["speaking in one flat tone","shouting key words","whispering"], "السبب: التنغيم الجيد: صوت يرتفع وينخفض طبيعيًا."),
 ("At the end of the speaking test, you should:", "thank the examiner politely and leave when told", ["ask for your band score","demand another question","take the cue card home"], "السبب: اشكر الممتحن بأدب وغادر عند الطلب."),
]
add("speaking", build("sp",23,SPEAKING,"RoidNet original, IELTS-style"))
prev={}
try:
    with open("/tmp/ielts_ar_new.json",encoding="utf-8") as f: prev=json.load(f)
except Exception: pass
prev.update(AR)
with open("/tmp/ielts_ar_new.json","w",encoding="utf-8") as f: json.dump(prev,f,ensure_ascii=False)
print("ar new total",len(prev))
