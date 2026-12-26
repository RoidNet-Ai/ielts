"""The ielts store-panel table.

One row per panel this table draws: `screen` is the capture the panel shows,
`headline` the two lines above the card, `subtitle` the line under them.

Two other maps complete the picture, because a capture that has no panel must
never be a silent gap:

    SHIPPED  captures already represented in the set that shipped before this
             table existed. Their panel numbers are not restated here - the
             shipped images are the record - but the screen is accounted for.
    BLOCKED  captures that cannot go into a set, with the reason.

The panel design (navy ground, 96px grid, 96px Roboto-Bold headline, 52px
Roboto-Regular subtitle, cyan rule, 1032x2197 card at radius 103) is measured
from the shipped en-US panels, and `--check` proves the renderer still
reproduces them.
"""

LOCALES = {
    "en-US": {"dir": "store/fastlane/screenshots/en-US/designed-1290x2796", "captures": "en", "rtl": False},
    "ar-SA": {"dir": "store/fastlane/screenshots/ar-SA/designed-1290x2796", "captures": "ar", "rtl": True},
    "tr-TR": {"dir": "store/fastlane/screenshots/tr-TR/designed-1290x2796", "captures": "tr", "rtl": False},
}

# (number, screen, headline lines, subtitle, status). "new" rows are drawn by
# render_panels.py; "shipped" rows are already committed and are listed so the
# table reads as the whole set.
PANELS = {
    "tr-TR": [
        ("01", "03_band", ["Sınava girmeden", "bandını öğren"], "Dört bölüm, tek tahmin", "new"),
        ("02", "02_quiz", ["Her cevabın", "açıklaması"], "Kaynağıyla birlikte", "new"),
        ("03", "05_stats", ["Nerede", "durduğunu gör"], "Beceriye göre doğruluk ve geçmiş", "new"),
        ("04", "07_dark_quiz", ["Geç saatler için", "koyu tema"], "Aynı açıklamalar, gözler rahat", "new"),
        ("05", "09_search", ["Her soruyu", "tek yerden ara"], "Sonuç, kaynak ve pratik", "new"),
        ("06", "11_onboarding", ["Dört beceri,", "tek yol"], "Dinleme, okuma, yazma, konuşma", "new"),
        ("07", "10_settings", ["Kendi hızını", "belirle"], "Günlük hedef, hatırlatıcı, tema ve dil", "new"),
    ],
    "ar-SA": [
        ("09", "07_dark_quiz", ["الوضع الداكن", "للمراجعة ليلًا"], "الشروح نفسها، أريح للعين", "new"),
    ],
}

# Captures the shipped sets already show. en-US shipped 10 panels from the
# eleven captures and left 04_exam unused; ar-SA shipped 8.
SHIPPED = {
    "en-US": ["01_home", "02_quiz", "03_band", "05_stats", "06_practice", "07_dark_quiz",
              "08_dark_home", "09_search", "10_settings", "11_onboarding"],
    "ar-SA": ["01_home", "02_quiz", "03_band", "05_stats", "06_practice", "08_dark_home",
              "10_settings", "11_onboarding"],
    "tr-TR": [],
}

# Captures that exist but cannot go into a set, and why. Every one of these is a
# screen the app has; none of them is a screen this lane can fix by drawing.
BLOCKED = {
    "tr-TR": {
        "01_home": "free state: the screen carries the Turkish word for free plus '720 sorudan 252 tanesi'",
        "04_exam": "the screen carries a line saying the free plan uses your open questions",
        "06_practice": "the screen carries a free-plan line on the practice list",
        "08_dark_home": "free state: the dark home carries the same free-plan line",
    },
    "ar-SA": {
        "04_exam": "not used by the shipped set",
        "09_search": "the capture renders the English prompt with broken bidi - the colon lands at the start of the second line - and the screen is otherwise empty",
    },
    "en-US": {
        "04_exam": "not used by the shipped set",
    },
}

# The Play slot: store/fastlane/metadata/android/<locale>/images/phoneScreenshots.
# Play takes eight phone screenshots per locale, so the slot is declared here
# rather than inferred from a directory listing, and the panels that do not fit
# are named. Apple's set is the one in LOCALES[..]["dir"] and is not capped.
PLAY = {
    "en-US": {"dir": "store/fastlane/metadata/android/en-US/images/phoneScreenshots",
              "panels": ["01", "02", "03", "04", "05", "06", "07", "08"],
              "apple_only": {"09": "same screen as 01, drawn in the Pro state",
                             "10": "settings, the least informative of the ten"}},
    "ar-SA": {"dir": "store/fastlane/metadata/android/ar/images/phoneScreenshots",
              "panels": ["01", "02", "03", "04", "05", "06", "07", "09"],
              "apple_only": {"08": "settings, dropped to make room for the dark panel"}},
    "tr-TR": {"dir": "store/fastlane/metadata/android/tr-TR/images/phoneScreenshots",
              "panels": ["01", "02", "03", "04", "05", "06", "07"],
              "apple_only": {}},
}
PLAY_CAP = 8

# Words that may never appear in a caption. The rule covers the whole image, so
# each capture is also read at full size before its panel is accepted.
BANNED = ["free", "ücretsiz", "fiyat", "indirim", "price", "discount", "مجاني", "سعر", "خصم"]
