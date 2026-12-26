#!/usr/bin/env python3
"""Compose 135 store images from emulator captures. Almarai headlines en/ar;
Turkish uses Quicksand (Almarai lacks ğ ş ı İ glyphs, verified via cmap)."""
import os, sys
from PIL import Image, ImageDraw, ImageFont, ImageOps

CAP = sys.argv[1] if len(sys.argv) > 1 else 'captures'
OUT = sys.argv[2] if len(sys.argv) > 2 else 'store/final'
FONTS = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'fonts')
BG = (6, 60, 92); GRID = (20, 71, 101); ACCENT = (56, 189, 248); WHITE = (255,255,255); SUB=(203,225,240)

FRAMES = ['01_home','02_quiz','03_band','04_stats','05_practice','06_exam','07_search','08_dark_quiz','09_dark_home','10_review']
COPY = {
 'en': [('Your route to band 7','720 questions across six skills'),
        ('Every answer explained','With the source behind it'),
        ('Know your band before the test','Four sections in, an estimate out'),
        ('See where you stand','Accuracy by skill and exam history'),
        ('Practice your weak spots','Random, hard and timed sets'),
        ('Timed mock exams','Real exam pressure, clear results'),
        ('Search every question','Each result cites its source'),
        ('Dark mode for late study','Same explanations, easier on the eyes'),
        ('Progress you can watch','Daily goal, streak and band target'),
        ('Review your missed questions','Turn mistakes into marks')],
 'ar': [('طريقك إلى درجة 7','720 سؤالاً في ست مهارات'),
        ('كل إجابة مع شرحها','ومعها المصدر'),
        ('اعرف درجتك قبل الاختبار','أربعة أقسام وتقدير واحد'),
        ('اعرف أين تقف','دقة كل مهارة وسجل الاختبارات'),
        ('تدرّب على نقاط ضعفك','مجموعات عشوائية وصعبة وموقوتة'),
        ('اختبارات محاكاة موقوتة','ضغط الاختبار الحقيقي ونتائج واضحة'),
        ('ابحث في كل سؤال','كل نتيجة مع مصدرها'),
        ('وضع ليلي للدراسة المتأخرة','نفس الشرح، أريح للعين'),
        ('تقدّم تراه يومًا بيوم','هدف يومي وسلسلة أيام وهدف الدرجة'),
        ('راجع أسئلتك الخاطئة','حوّل أخطاءك إلى درجات')],
 'tr': [("Band 7'ye giden yolunuz",'Altı beceride 720 soru'),
        ('Her cevap açıklanır','Kaynağıyla birlikte'),
        ('Sınava girmeden bandınızı öğrenin','Dört bölümden tek tahmin'),
        ('Nerede olduğunuzu görün','Beceriye göre doğruluk ve sınav geçmişi'),
        ('Zayıf noktalarınızı çalışın','Rastgele, zor ve süreli setler'),
        ('Süreli deneme sınavları','Gerçek sınav baskısı, net sonuçlar'),
        ('Her soruda arama','Her sonuç kaynağını gösterir'),
        ('Gece çalışması için koyu tema','Aynı açıklamalar, gözlerinize daha kolay'),
        ('İlerlemenizi izleyin','Günlük hedef, seri ve band hedefi'),
        ('Yanlışlarınızı tekrar edin','Hataları puana çevirin')],
}
FEATURE = {
 'en': ('IELTS Band Journey','720 questions · six skills · band 7 route'),
 'ar': ('رحلة الباند IELTS','720 سؤالاً · ست مهارات · طريقك إلى 7'),
 'tr': ('IELTS Band Yolculuğu','720 soru · altı beceri · Band 7 yolu'),
}

def font(locale, size, bold=True):
    if locale == 'tr':
        name = 'Quicksand-Bold.ttf' if bold else 'Quicksand-Medium.ttf'
    else:
        name = 'Almarai-ExtraBold.ttf' if bold else 'Almarai-Regular.ttf'
    return ImageFont.truetype(os.path.join(FONTS, name), size)

def wrap(draw, text, fnt, max_w):
    words = text.split(); lines=[]; cur=''
    for w in words:
        t = (cur+' '+w).strip()
        if draw.textlength(t, font=fnt) <= max_w or not cur: cur=t
        else: lines.append(cur); cur=w
    if cur: lines.append(cur)
    return lines

def panel(locale, idx, capture_path, W, H, head_size, sub_size, top_pad, device_w):
    img = Image.new('RGB', (W,H), BG)
    d = ImageDraw.Draw(img)
    step = max(48, W//14)
    for x in range(0, W, step): d.line([(x,0),(x,H)], fill=GRID, width=2)
    for y in range(0, H, step): d.line([(0,y),(W,y)], fill=GRID, width=2)
    head, sub = COPY[locale][idx]
    rtl = locale == 'ar'
    hf = font(locale, head_size); sf = font(locale, sub_size, bold=False)
    lines = wrap(d, head, hf, W-160)
    y = top_pad
    for ln in lines:
        d.text((W//2, y), ln, font=hf, fill=WHITE, anchor='ma',
               direction='rtl' if rtl else 'ltr', language='ar' if rtl else None)
        y += int(head_size*1.25)
    y += 10
    d.text((W//2, y), sub, font=sf, fill=SUB, anchor='ma',
           direction='rtl' if rtl else 'ltr', language='ar' if rtl else None)
    y += int(sub_size*1.6)
    bar_w = int(W*0.12)
    d.rounded_rectangle([W//2-bar_w//2, y, W//2+bar_w//2, y+max(6,H//300)], radius=4, fill=ACCENT)
    y += int(H*0.025)
    cap = Image.open(capture_path).convert('RGB')
    if '06_exam' in capture_path:
        cap = cap.crop((0, int(cap.height*0.182), cap.width, cap.height))
    dev_h = int(device_w * cap.height / cap.width)
    if y + dev_h > H - 30:  # shrink to fit whole screen, never crop rows
        dev_h = H - 30 - y; device_w = int(dev_h * cap.width / cap.height)
    cap = cap.resize((device_w, dev_h), Image.LANCZOS)
    x = (W-device_w)//2
    radius = max(24, device_w//22)
    mask = Image.new('L', (device_w, dev_h), 0)
    ImageDraw.Draw(mask).rounded_rectangle([0,0,device_w,dev_h], radius=radius, fill=255)
    img.paste(cap, (x,y), mask)
    d.rounded_rectangle([x,y,x+device_w,y+dev_h], radius=radius, outline=ACCENT, width=max(3,W//400))
    return img

def feature(locale, capture_path):
    W,H = 1024,500
    img = Image.new('RGB',(W,H),BG); d=ImageDraw.Draw(img)
    for x in range(0,W,64): d.line([(x,0),(x,H)],fill=GRID,width=2)
    for y in range(0,H,64): d.line([(0,y),(W,y)],fill=GRID,width=2)
    title, tag = FEATURE[locale]; rtl = locale=='ar'
    tf = font(locale, 64); sf = font(locale, 34, bold=False)
    # shrink title to fit left zone
    while d.textlength(title, font=tf) > 560 and tf.size > 30:
        tf = font(locale, tf.size-4)
    tx = 980 if rtl else 44
    anchor = 'ra' if rtl else 'la'
    # For RTL keep text in left zone visually: anchor right at x=600
    if rtl: tx, anchor = 600, 'ra'
    d.text((tx,150), title, font=tf, fill=WHITE, anchor=anchor,
           direction='rtl' if rtl else 'ltr', language='ar' if rtl else None)
    lines = wrap(d, tag, sf, 540)
    y=250
    for ln in lines:
        d.text((tx,y), ln, font=sf, fill=SUB, anchor=anchor,
               direction='rtl' if rtl else 'ltr', language='ar' if rtl else None)
        y += 48
    d.rounded_rectangle([44 if not rtl else 450, y+8, 44+120 if not rtl else 570, y+16], radius=4, fill=ACCENT)
    cap = Image.open(capture_path).convert('RGB')
    dev_w=300; dev_h=int(dev_w*cap.height/cap.width)
    cap=cap.resize((dev_w,dev_h),Image.LANCZOS)
    mask=Image.new('L',(dev_w,dev_h),0)
    ImageDraw.Draw(mask).rounded_rectangle([0,0,dev_w,dev_h],radius=28,fill=255)
    img.paste(cap,(680,40),mask)
    d.rounded_rectangle([680,40,680+dev_w,40+dev_h],radius=28,outline=ACCENT,width=3)
    return img

def save(img, path):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    img.save(path, optimize=True); print(path, img.size)

total=0
for locale in ['en','ar','tr']:
    for i, fr in enumerate(FRAMES):
        phone = os.path.join(CAP, f'{locale}-phone', fr+'.png')
        tablet = os.path.join(CAP, f'{locale}-tablet', fr+'.png')
        n = f'{i+1:02d}.png'
        save(panel(locale,i,phone,1290,2796,78,40,64,1030), f'{OUT}/{locale}/apple-iphone/{n}'); total+=1
        save(panel(locale,i,tablet,2064,2752,92,46,70,1500), f'{OUT}/{locale}/apple-ipad/{n}'); total+=1
        if i < 8:
            save(panel(locale,i,phone,1080,1920,62,34,44,720), f'{OUT}/{locale}/play-phone/{n}'); total+=1
            save(panel(locale,i,tablet,1200,1920,64,36,48,900), f'{OUT}/{locale}/play-7in/{n}'); total+=1
            save(panel(locale,i,tablet,1600,2560,84,46,64,1200), f'{OUT}/{locale}/play-10in/{n}'); total+=1
    save(feature(locale, os.path.join(CAP,f'{locale}-phone','01_home.png')), f'{OUT}/{locale}/play-feature/featureGraphic.png'); total+=1
print('TOTAL', total)
