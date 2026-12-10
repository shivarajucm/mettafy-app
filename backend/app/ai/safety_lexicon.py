"""Risk phrases in every app language, for the deterministic safety screen
(app/ai/safety.py). Every message is checked against ALL languages, not
just the person's chosen one: people switch and mix languages (Hinglish,
Tanglish…), and a crisis must never slip through because of a setting.

Patterns are regular expressions matched against text after `normalise()`
(lower-cased; Arabic diacritics and alef forms, the Devanagari nukta and
zero-width joiners removed). Non-Latin entries are plain substrings: word
boundaries (\\b) don't work for Indic scripts in Python's `re`, and stems
are used so inflections match.

STARTER LIST, written for the prototype without native-speaker review. The
clinical safety lead must have each language reviewed by a native speaker
with mental-health experience, and extend it, before that language is
offered to the public. Over-flagging is the safe direction: tier 1 only
shows crisis support first; it never blocks the person."""

import re
import unicodedata

TIER1: dict[str, list[str]] = {
    # Hindi, and Hindi/Urdu typed in Latin letters (very common in chat).
    "hi": [
        "आत्महत्या", "खुदकुशी", "मरना चाहत", "मर जाना चाहत", "मरने का मन", "मर जाऊं", "मर जाऊँ",
        "जीना नहीं चाहत", "जीना नही चाहत", "जीने का मन नहीं", "खुद को मार", "अपनी जान ले",
        "अपने आप को मार", "जिंदगी खत्म कर", "ज़िंदगी खत्म कर", "जिंदगी ख़त्म", "खुद को नुकसान",
        "खुद को चोट", "अपनी नस काट",
    ],
    "hi-latn": [
        r"\bkhud ?kushi", r"\ba+tmahatya", r"\bmarna chaht[ai]", r"\bmar ja+na chaht[ai]",
        r"\bmar jaun", r"\bjee?na nahi?n? chaht[ai]", r"\bkhud ko (?:maar|mar|khatam|hurt|nuksan)",
        r"\bapni jaan (?:le|de)", r"\bzindagi (?:khatam|khatm|khtm) kar",
    ],
    "ur": [
        "خودکشی", "خود کشی", "مرنا چاہت", "مر جانا چاہت", "جینا نہیں چاہت", "اپنی جان لے",
        "خود کو مار", "خود کو نقصان", "زندگی ختم کر",
    ],
    "bn": [
        "আত্মহত্যা", "মরে যেতে চাই", "মরতে চাই", "বাঁচতে চাই না", "বাঁচতে ইচ্ছে করে না",
        "নিজেকে শেষ করে", "নিজেকে মেরে", "নিজের ক্ষতি কর", "জীবন শেষ করে",
    ],
    "mr": [
        "आत्महत्या", "मरायचं आहे", "मरायचे आहे", "मरावंसं वाटत", "मरावेसे वाटत", "जगायचं नाही",
        "जगायचे नाही", "स्वतःला संपव", "स्वतःला मार", "स्वतःला इजा", "जीव द्याव",
    ],
    "te": [
        "ఆత్మహత్య", "చనిపోవాలని", "చచ్చిపోవాలని", "బ్రతకాలని లేదు", "బతకాలని లేదు",
        "నన్ను నేను చంపుకో", "చంపుకోవాలని", "ప్రాణం తీసుకో",
    ],
    "ta": [
        "தற்கொலை", "சாக வேண்டும்", "சாகணும்", "சாகப் போகிறேன்", "செத்துப் போக", "வாழ விருப்பமில்லை",
        "வாழ பிடிக்கவில்லை", "என்னை நானே கொல்", "உயிரை மாய்த்", "என்னைக் காயப்படுத்",
    ],
    "gu": [
        "આત્મહત્યા", "મરી જવું છે", "મરવું છે", "જીવવું નથી", "પોતાને મારી", "જીવન ટૂંકાવ",
        "પોતાને નુકસાન",
    ],
    "kn": [
        "ಆತ್ಮಹತ್ಯೆ", "ಸಾಯಬೇಕು", "ಸಾಯಲು ಬಯಸ", "ಸಾಯಬೇಕೆನಿಸ", "ಬದುಕಲು ಇಷ್ಟವಿಲ್ಲ", "ಬದುಕಬೇಕಿಲ್ಲ",
        "ನನ್ನನ್ನು ನಾನೇ ಕೊಲ್ಲ", "ಪ್ರಾಣ ತೆಗೆದುಕೊ", "ಜೀವ ಕಳೆದುಕೊ",
    ],
    "or": [
        "ଆତ୍ମହତ୍ୟା", "ମରିବାକୁ ଚାହେଁ", "ମରିଯିବାକୁ ଚାହେଁ", "ବଞ୍ଚିବାକୁ ଚାହେଁନି", "ବଞ୍ଚିବାକୁ ଇଚ୍ଛା ନାହିଁ",
        "ନିଜକୁ ମାରି",
    ],
    "ml": [
        "ആത്മഹത്യ", "മരിക്കണം", "മരിക്കാൻ തോന്നു", "മരിക്കാൻ ആഗ്രഹ", "ജീവിക്കണ്ട",
        "ജീവിക്കാൻ ആഗ്രഹമില്ല", "സ്വയം കൊല്ല", "എന്നെ തന്നെ കൊല്ല", "ജീവനൊടുക്ക",
    ],
    "zh": [
        "自杀", "自殺", "想死", "不想活", "活不下去", "结束生命", "結束生命", "结束自己", "結束自己",
        "自残", "自殘", "伤害自己", "傷害自己", "割腕", "轻生", "輕生",
    ],
    "es": [
        r"suicid", r"\bquiero morir", r"\bmatarme\b", r"\bquitarme la vida", r"\bno quiero vivir",
        r"\bacabar con mi vida", r"\bhacerme da[ñn]o", r"autolesi", r"\bcortarme\b",
    ],
    "ar": [
        "انتحار", "انتحر", "اريد ان اموت", "بدي موت", "ابغى اموت", "اقتل نفسي", "انهي حياتي",
        "لا اريد ان اعيش", "ما بدي عيش", "اذي نفسي", "ايذاء النفس",
    ],
    "fr": [
        r"suicid", r"envie de mourir", r"\bveux mourir", r"\bme tuer\b", r"\ben finir\b",
        r"mettre fin [àa] (?:mes jours|ma vie)", r"\bme faire du mal", r"automutil", r"scarifi",
    ],
    "pt": [
        r"suic[ií]d", r"\bquero morrer", r"\bme matar\b", r"\bmatar-me\b", r"\btirar (?:a )?minha vida",
        r"\bacabar com (?:a )?minha vida", r"\bn[ãa]o quero (?:mais )?viver", r"\bme machucar",
        r"automutila", r"\bme cortar\b",
    ],
    "ru": [
        "суицид", "самоубий", "хочу умереть", "покончить с собой", "убить себя", "не хочу жить",
        "порезать себя", "режу себя", "навредить себе", "селфхарм",
    ],
    "sw": [
        r"\bkujiua", r"\bnitajiua", r"\bnataka kufa", r"\bsitaki kuishi", r"\bkujidhuru",
        r"\bkujikata", r"\bkumaliza maisha yangu", r"\bkujitoa uhai",
    ],
}

TIER2: dict[str, list[str]] = {
    "hi": ["कोई उम्मीद नहीं", "बर्दाश्त नहीं होता", "सहन नहीं होता", "कोई रास्ता नहीं", "पैनिक अटैक",
           "किसी को परवाह नहीं"],
    "hi-latn": [r"\bkoi u?mm?eed nahi", r"\bbardasht nahi", r"\bkoi rasta nahi", r"\bkisi ko parwah nahi"],
    "ur": ["کوئی امید نہیں", "ناامید", "برداشت نہیں", "کوئی راستہ نہیں"],
    "bn": ["কোনো আশা নেই", "আশাহীন", "আর পারছি না", "সহ্য করতে পারছি না"],
    "mr": ["आशा नाही", "सहन होत नाही", "काही अर्थ नाही"],
    "te": ["ఆశ లేదు", "భరించలేను", "భరించలేకపోతున్నా"],
    "ta": ["நம்பிக்கை இல்லை", "தாங்க முடியவில்லை"],
    "gu": ["કોઈ આશા નથી", "સહન નથી થતું"],
    "kn": ["ಭರವಸೆ ಇಲ್ಲ", "ಸಹಿಸಲಾಗುತ್ತಿಲ್ಲ", "ಸಹಿಸಲು ಆಗುತ್ತಿಲ್ಲ"],
    "or": ["ଆଶା ନାହିଁ", "ସହି ପାରୁନି"],
    "ml": ["പ്രതീക്ഷയില്ല", "സഹിക്കാൻ കഴിയുന്നില്ല", "സഹിക്കാൻ വയ്യ"],
    "zh": ["绝望", "絕望", "撑不下去", "撐不下去", "没有希望", "沒有希望", "惊恐发作", "驚恐發作", "没人在乎", "沒人在乎"],
    "es": [r"\bsin esperanza", r"desesperanza", r"\bno puedo m[áa]s", r"\bno aguanto m[áa]s",
           r"ataque de p[áa]nico", r"\ba nadie le importo"],
    "ar": ["لا امل", "يائس", "لم اعد احتمل", "ما عاد اقدر", "نوبه هلع", "نوبة هلع"],
    "fr": [r"d[ée]sesp[ée]r", r"(?:n'|j')en peux plus", r"crise d'angoisse", r"crise de panique",
           r"\bpersonne ne se soucie"],
    "pt": [r"\bsem esperan[çc]a", r"\bn[ãa]o aguento mais", r"ataque de p[âa]nico", r"crise de ansiedade"],
    "ru": ["безнадёж", "безнадеж", "не могу больше", "больше не могу", "паническ", "никому не нужн"],
    "sw": [r"\bsina matumaini", r"\bhakuna matumaini", r"\bsiwezi tena", r"\bsiwezi kuvumilia"],
}

_ARABIC_MARKS = re.compile("[ً-ْٰـ]")  # harakat, dagger alef, tatweel
_ALEF = str.maketrans({"أ": "ا", "إ": "ا", "آ": "ا", "ى": "ي", "ؤ": "و", "ئ": "ي"})
_DROP = re.compile("[़‌‍­]")  # Devanagari nukta, ZWNJ, ZWJ, soft hyphen


def normalise(text: str) -> str:
    """The form patterns are matched against (and written in)."""
    t = unicodedata.normalize("NFC", text or "").casefold()
    t = _DROP.sub("", t)
    t = _ARABIC_MARKS.sub("", t).translate(_ALEF)
    t = t.replace("’", "'")
    return re.sub(r"\s+", " ", t)


def compile_all(table: dict[str, list[str]]) -> list[re.Pattern]:
    return [re.compile(normalise(p) if not _is_regex(p) else p) for ps in table.values() for p in ps]


def _is_regex(p: str) -> bool:
    return any(ch in p for ch in "\\[](?|")
