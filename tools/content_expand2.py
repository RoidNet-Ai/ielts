# Original reading passages and listening transcripts written for this app.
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
def q(qid, text, choices, answer, expl, ar, source):
    AR[qid] = ar
    return {"id": qid, "q": text, "choices": choices, "answer": answer,
            "explanation": expl, "source": source, "sample": False}

# (passage, [(question, choices, answer, english why, arabic why), ...])
READING = [
 ("Many cities now paint roofs white or cover them with plants. A white roof reflects sunlight instead of absorbing it, so rooms below stay cooler and air conditioners work less. Green roofs go further: soil and leaves slow rainwater, give insects a home, and clean the air a little. Both cost more than a normal roof at first, but owners often save the extra money through lower energy bills within a few years.",
  [("What is the main idea of the passage?",["White and green roofs can cool buildings and save money","Air conditioners should be banned in cities","Plants grow better on roofs than in gardens","Normal roofs are always the cheapest choice"],0,"The passage explains benefits and savings of both roof types.","الفكرة الرئيسية: الأسطح البيضاء والخضراء تبرد المباني وتوفر المال."),
   ("Why does a white roof keep rooms cooler?",["It absorbs more sunlight","It reflects sunlight","It stops all rain","It makes walls thicker"],1,"White surfaces reflect sunlight.","السطح الأبيض يعكس ضوء الشمس."),
   ("Which benefit belongs only to green roofs in the passage?",["Lower energy bills","Cooler rooms","A home for insects","Higher first cost"],2,"Only green roofs are said to house insects.","الأسطح الخضراء فقط ذُكر أنها مأوى للحشرات."),
   ("According to the passage, the extra cost is often recovered through:",["selling plants","lower energy bills","higher rent","government gifts"],1,"Owners save through lower energy bills.","يُسترد المال من انخفاض فواتير الطاقة.")]),
 ("Sleep helps memory. In one study, students who slept after learning new words remembered more of them the next day than students who stayed awake. Scientists think the brain replays new information during deep sleep and stores it more strongly. Short naps can help too, but they do not replace a full night of sleep, especially before an exam.",
  [("What did the study find?",["Staying awake improves memory","Sleep after learning improves memory","Naps are better than night sleep","Words are hardest to learn at night"],1,"Sleeping students remembered more words.","النوم بعد التعلم يحسن الذاكرة."),
   ("During deep sleep, the brain:",["forgets new information","replays and stores new information","stops working completely","learns new languages"],1,"The brain replays and stores information.","الدماغ يعيد المعلومات ويخزنها أثناء النوم العميق."),
   ("Short naps, according to the passage:",["can help but do not replace full sleep","are useless","replace night sleep fully","harm memory"],0,"Naps help but are not a replacement.","القيلولة تساعد لكنها لا تعوض نوم الليل."),
   ("The passage is mainly about:",["exam timetables","sleep and memory","how to learn languages","brain diseases"],1,"The topic is sleep and memory.","الموضوع: النوم والذاكرة.")]),
 ("Bicycles are becoming common in large cities again. They are cheap, quiet, and do not pollute the air. However, riders need safe roads. Cities that build protected cycle lanes see more people cycling, including children and older adults. Without safe lanes, many people say they would like to cycle but feel afraid of traffic.",
  [("Why are bicycles popular again?",["They are fast on highways","They are cheap, quiet and clean","They need no roads","They carry heavy goods"],1,"Cheap, quiet and non-polluting.","الدراجات رخيصة وهادئة ولا تلوث."),
   ("What do riders need most, according to the passage?",["Expensive bicycles","Safe roads","Long holidays","Electric motors"],1,"Riders need safe roads.","الراكبون يحتاجون طرقًا آمنة."),
   ("Protected cycle lanes lead to:",["fewer cyclists","more people cycling","more traffic jams only","closed shops"],1,"More people cycle when lanes are protected.","المسارات المحمية تزيد عدد راكبي الدراجات."),
   ("Many people do not cycle because:",["they dislike exercise","they fear traffic","bicycles are illegal","roads are too wide"],1,"Fear of traffic stops them.","الخوف من حركة المرور يمنعهم.")]),
 ("Farmers in dry regions are learning to save water. Drip irrigation sends water slowly to the roots of plants, drop by drop, instead of flooding whole fields. This can cut water use by half while crops grow just as well. The pipes cost money at first, so some governments help small farmers buy them.",
  [("How does drip irrigation work?",["It floods fields quickly","It sends water slowly to roots","It uses rain only","It sprays water into the air"],1,"Water goes drop by drop to roots.","الماء يصل قطرة قطرة إلى الجذور."),
   ("Drip irrigation can:",["double water use","cut water use by half","stop crops growing","replace sunlight"],1,"It can halve water use.","يمكن أن يخفض استخدام الماء إلى النصف."),
   ("Why do governments help some farmers?",["Pipes cost money at first","Farmers dislike water","Crops need no water","Fields are too small"],0,"The system costs money at first.","الأنابيب تكلف مالًا في البداية."),
   ("The best title is:",["Farming without water","Saving water on farms","The history of pipes","Dry regions of the world"],1,"The passage is about saving water in farming.","العنوان: توفير الماء في المزارع.")]),
 ("Public libraries are changing. People still borrow books, but many now come for free internet, study space, language classes, and help with job applications. In some towns the library is the only warm, free indoor place where anyone can sit all day. Librarians say their job is now as much about people as about books.",
  [("What do people use libraries for now, besides books?",["Only sleeping","Internet, study space and classes","Selling goods","Watching films only"],1,"Internet, study space, classes and job help.","الإنترنت ومكان الدراسة والدروس."),
   ("In some towns, the library is:",["the only free warm indoor place","closed all winter","only for children","a private club"],0,"It is the only warm free indoor place.","المكتبة المكان الداخلي المجاني الدافئ الوحيد."),
   ("Librarians now work:",["only with books","as much with people as with books","only online","without visitors"],1,"Their job is about people too.","عمل أمين المكتبة صار عن الناس أيضًا."),
   ("The main idea is:",["libraries are closing","libraries are changing their role","books are disappearing","internet is free everywhere"],1,"Libraries are changing.","المكتبات تتغير أدوارها.")]),
 ("Honey bees help farmers by carrying pollen between flowers. Without bees, many fruit and vegetable crops would produce much less food. In recent years bee numbers have fallen in some regions, mainly because of disease, farm chemicals, and loss of wild flowers. Planting flower strips beside fields is one simple way to help them.",
  [("How do bees help farmers?",["They eat insects","They carry pollen between flowers","They make rain","They protect soil"],1,"Bees carry pollen.","النحل ينقل حبوب اللقاح."),
   ("Without bees, many crops would:",["grow faster","produce much less food","need no water","change colour"],1,"Crops would produce less.","المحاصيل ستنتج طعامًا أقل."),
   ("Bee numbers have fallen mainly because of:",["too many flowers","disease, chemicals and flower loss","cold winters only","more farmers"],1,"Disease, chemicals and loss of wild flowers.","المرض والمواد الكيميائية وفقدان الزهور البرية."),
   ("One simple way to help bees is:",["planting flower strips","using more chemicals","removing all flowers","keeping bees indoors"],0,"Plant flower strips beside fields.","زراعة شرائط زهور بجانب الحقول.")]),
 ("Online courses let students learn from home at any hour. Recorded lessons can be paused and replayed, which helps learners who need more time. But some students miss asking questions face to face and lose motivation without classmates. Experts say the best results often come from mixing online lessons with regular meetings with a teacher.",
  [("One advantage of recorded lessons is:",["they cannot be paused","they can be replayed","they need a classroom","they are always short"],1,"Lessons can be paused and replayed.","يمكن إيقاف الدروس وإعادتها."),
   ("Some online students lose motivation because:",["lessons are too easy","they miss classmates and face-to-face questions","teachers talk too much","courses are free"],1,"They miss people and direct questions.","يفتقدون الزملاء والأسئلة المباشرة."),
   ("Experts recommend:",["online lessons only","classrooms only","mixing online lessons with teacher meetings","no homework"],2,"A mix works best.","المزج بين الدروس عبر الإنترنت ولقاء المعلم أفضل."),
   ("The passage mainly discusses:",["the price of courses","advantages and limits of online learning","how to record lessons","school buildings"],1,"Pros and cons of online learning.","مزايا التعلم عبر الإنترنت وحدوده.")]),
 ("Plastic bags are light and cheap, but they can last for hundreds of years in nature. Many countries now charge money for each bag in shops. After such charges began, bag use often fell by more than half within a year. Shoppers quickly learned to bring their own reusable bags.",
  [("Why are plastic bags a problem?",["They are heavy","They last for hundreds of years in nature","They are expensive","They break easily"],1,"They last for centuries.","الأكياس البلاستيكية تبقى مئات السنين."),
   ("Many countries now:",["give free bags","charge money for each bag","ban all shops","make bags heavier"],1,"Shops charge for bags.","المتاجر تفرض مبلغًا على كل كيس."),
   ("After charges began, bag use:",["rose quickly","fell by more than half","stayed the same","ended in one day"],1,"Use fell by over half.","انخفض الاستخدام أكثر من النصف."),
   ("Shoppers learned to:",["buy more bags","bring reusable bags","shop less often","use paper only"],1,"They bring reusable bags.","المتسوقون يحضرون أكياسًا قابلة لإعادة الاستخدام.")]),
]
items=[]; n=29
for passage, qs in READING:
    for text, choices, ans, why, ar in qs:
        items.append(q(f"rd{n:03d}", f"PASSAGE (original): {passage}\n\n{text}",
            choices, ans, why+f" Arabic: {ar}", ar+f" الجواب: {choices[ans]}.",
            "Original passage, IELTS-style")); n+=1
add("reading", items)

# (transcript, [(question, choices, answer, why, arabic), ...])
LISTENING = [
 ("Woman: 'I would like to join the gym.' Man: 'We have two plans. Monthly is 40 dollars. Yearly is 300 dollars.' Woman: 'Yearly is cheaper in the end. I will take that.'",
  [("How much is the monthly plan?",["30 dollars","40 dollars","300 dollars","400 dollars"],1,"Monthly is 40 dollars.","الخطة الشهرية 40 دولارًا."),
   ("Which plan does the woman choose?",["Monthly","Yearly","Neither","Both"],1,"She chooses yearly.","تختار الخطة السنوية."),
   ("Why does she choose it?",["It is cheaper in the end","It starts later","It has a pool","It is free"],0,"Yearly is cheaper in the end.","السنوية أرخص في النهاية.")]),
 ("Man: 'The train to the airport leaves at 6:15 from platform 3.' Woman: 'Is there a later one?' Man: 'Yes, at 6:45, but it stops at every station.'",
  [("When does the first train leave?",["6:15","6:45","7:15","5:45"],0,"The first train leaves at 6:15.","القطار الأول يغادر 6:15."),
   ("From which platform?",["Platform 1","Platform 2","Platform 3","Platform 4"],2,"Platform 3.","الرصيف 3."),
   ("The later train:",["is faster","stops at every station","goes to another city","is cancelled"],1,"It stops at every station.","القطار اللاحق يقف في كل محطة.")]),
 ("Student: 'Can I borrow this book for three weeks?' Librarian: 'Normally two weeks, but you can renew it online once.' Student: 'Great, I will do that.'",
  [("How long can the student borrow the book at first?",["One week","Two weeks","Three weeks","Four weeks"],1,"Normally two weeks.","عادة أسبوعان."),
   ("How can she keep it longer?",["Pay money","Renew it online","Ask a friend","Return and borrow again"],1,"Renew online once.","التجديد عبر الإنترنت مرة واحدة."),
   ("How many times can she renew it?",["Once","Twice","Three times","Never"],0,"Once.","مرة واحدة.")]),
 ("Woman: 'I need a room for two nights, from Friday.' Hotel clerk: 'We have a double room for 90 dollars a night, breakfast included.' Woman: 'Perfect.'",
  [("How many nights does she need?",["One","Two","Three","Seven"],1,"Two nights.","ليلتان."),
   ("From which day?",["Monday","Wednesday","Friday","Sunday"],2,"From Friday.","من يوم الجمعة."),
   ("Breakfast is:",["extra","included","not served","only on Sunday"],1,"Breakfast is included.","الفطور مشمول.")]),
 ("Man: 'My phone screen is broken. How long will repair take?' Technician: 'About two hours. It costs 60 dollars.' Man: 'OK, I will wait in the cafe next door.'",
  [("What is broken?",["The battery","The screen","The camera","The speaker"],1,"The screen is broken.","الشاشة مكسورة."),
   ("Repair takes about:",["20 minutes","Two hours","Two days","A week"],1,"About two hours.","نحو ساعتين."),
   ("Where will the man wait?",["At home","In the cafe next door","In the shop","At work"],1,"In the cafe next door.","في المقهى المجاور.")]),
 ("Teacher: 'The exam is on Tuesday morning in Room 12. Bring a pencil and your student card.' Student: 'Can we use a dictionary?' Teacher: 'No, dictionaries are not allowed.'",
  [("When is the exam?",["Monday morning","Tuesday morning","Tuesday evening","Friday morning"],1,"Tuesday morning.","صباح الثلاثاء."),
   ("Where is the exam?",["Room 2","Room 12","Room 20","The library"],1,"Room 12.","الغرفة 12."),
   ("Students must bring:",["A dictionary","A pencil and student card","A computer","Food and drink"],1,"A pencil and student card.","قلم رصاص وبطاقة طالب.")]),
 ("Woman: 'I would like to book a table for four people at 7 tonight.' Waiter: 'Inside or outside?' Woman: 'Outside, please, if the weather stays fine.'",
  [("For how many people?",["Two","Three","Four","Six"],2,"Four people.","أربعة أشخاص."),
   ("At what time?",["6","7","8","9"],1,"At 7 tonight.","الساعة 7 مساءً."),
   ("She prefers to sit:",["Inside","Outside","At the bar","Near the kitchen"],1,"Outside.","في الخارج.")]),
 ("Man: 'I lost my wallet on the bus yesterday.' Officer: 'What colour is it?' Man: 'Brown, with my driving licence inside.' Officer: 'A brown wallet was found this morning. Come to the office.'",
  [("What did the man lose?",["His phone","His wallet","His keys","His bag"],1,"He lost his wallet.","فقد محفظته."),
   ("What colour is it?",["Black","Brown","Blue","Red"],1,"Brown.","بنية اللون."),
   ("Where should he go?",["The bus station cafe","The office","The police car","Home"],1,"Come to the office.","يذهب إلى المكتب.")]),
 ("Student: 'I want to change my course from morning to evening.' Secretary: 'Evening classes are full this month. Next month there is a place.' Student: 'Then I will wait until next month.'",
  [("What does the student want?",["A new teacher","To change to evening classes","To leave the school","A morning class"],1,"Change from morning to evening.","التغيير إلى دروس مسائية."),
   ("Evening classes this month are:",["Empty","Full","Cancelled","Free"],1,"They are full.","الدروس المسائية ممتلئة هذا الشهر."),
   ("The student will:",["Wait until next month","Leave","Pay more","Study online"],0,"Wait until next month.","سينتظر حتى الشهر المقبل.")]),
 ("Woman: 'Does this bus go to the university?' Driver: 'No, you need number 24 from the next stop.' Woman: 'Thank you. How often does it come?' Driver: 'Every ten minutes.'",
  [("Which bus goes to the university?",["Number 14","Number 24","Number 42","This bus"],1,"Number 24.","الحافلة رقم 24."),
   ("Where does she catch it?",["Here","The next stop","The university","The station"],1,"From the next stop.","من الموقف التالي."),
   ("It comes every:",["Five minutes","Ten minutes","Twenty minutes","Hour"],1,"Every ten minutes.","كل عشر دقائق.")]),
 ("Man: 'I would like to open a bank account.' Clerk: 'You need your passport and proof of address.' Man: 'I have my passport, but the address letter is at home.' Clerk: 'Bring it tomorrow and we will finish.'",
  [("What does the man want?",["A loan","A bank account","A credit card","To close an account"],1,"Open a bank account.","فتح حساب بنكي."),
   ("What is he missing?",["His passport","Proof of address","Money","A photo"],1,"Proof of address is at home.","إثبات العنوان في البيت."),
   ("When will they finish?",["Today","Tomorrow","Next week","Never"],1,"Tomorrow.","غدًا.")]),
 ("Woman: 'My flight lands at 9 in the evening. Can you meet me?' Brother: 'Of course. I will wait at the arrivals gate with a sign.' Woman: 'Great. I will have one red suitcase.'",
  [("When does the flight land?",["9 in the morning","9 in the evening","7 in the evening","Midnight"],1,"9 in the evening.","9 مساءً."),
   ("Where will her brother wait?",["The car park","The arrivals gate","The cafe","Outside the airport"],1,"At the arrivals gate.","عند بوابة الوصول."),
   ("Her suitcase is:",["Blue","Black","Red","Green"],2,"One red suitcase.","حقيبة حمراء واحدة.")]),
 ("Teacher: 'For homework, read pages 20 to 25 and answer questions 1 to 5.' Student: 'Is it for tomorrow?' Teacher: 'No, for Thursday. Tomorrow we have a listening test.'",
  [("Which pages must students read?",["10 to 15","20 to 25","25 to 30","1 to 5"],1,"Pages 20 to 25.","الصفحات 20 إلى 25."),
   ("Homework is for:",["Tomorrow","Thursday","Friday","Monday"],1,"For Thursday.","ليوم الخميس."),
   ("Tomorrow there is:",["A writing test","A listening test","No class","A trip"],1,"A listening test.","اختبار استماع.")]),
]
items=[]; n=22
for transcript, qs in LISTENING:
    for text, choices, ans, why, ar in qs:
        items.append(q(f"li{n:03d}", f"TRANSCRIPT (original, read instead of audio): {transcript}\n\n{text}",
            choices, ans, why+f" Arabic: {ar}", ar+f" الجواب: {choices[ans]}.",
            "Original transcript, IELTS-style")); n+=1
add("listening", items)
prev={}
try:
    with open("/tmp/ielts_ar_new.json",encoding="utf-8") as f: prev=json.load(f)
except Exception: pass
prev.update(AR)
with open("/tmp/ielts_ar_new.json","w",encoding="utf-8") as f: json.dump(prev,f,ensure_ascii=False)
print("ar new total",len(prev))
