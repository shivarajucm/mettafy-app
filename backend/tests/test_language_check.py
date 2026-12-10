"""The reply language check, on real replies seen from small local models."""

from app.ai.language_check import reply_ok

KN_ASK = "ಇತ್ತೀಚೆಗೆ ನನಗೆ ರಾತ್ರಿ ನಿದ್ದೆ ಬರುತ್ತಿಲ್ಲ, ತುಂಬಾ ಯೋಚನೆ ಮಾಡುತ್ತೇನೆ"


def test_good_replies_pass():
    assert reply_ok("मुझे समझ आया कि आजकल रात को आपको नींद नहीं आ रही है। "
                    "मैं सिर्फ एक AI हूँ, कोई चिकित्सक नहीं।", "hi")
    assert reply_ok("சமீபத்தில் தூக்கம் வரவில்லை என்று நான் புரிந்துகொள்கிறேன். "
                    "இது மிகவும் சோர்வாக இருக்கும்.", "ta")
    assert reply_ok("ನೀವು ನಿಮ್ಮ ದಿನವನ್ನು ಯೋಜಿಸಲು ಸಹಾಯ ಪಡೆಯಲು ಬಯಸುತ್ತೀರಿ. "
                    "ಮೂರು ಸಣ್ಣ ಕೆಲಸಗಳನ್ನು ಬರೆಯಿರಿ.", "kn")
    assert reply_ok("That sounds hard. Would a short breathing exercise help?", "en")
    assert reply_ok("Inaonekana ni vigumu. Ungependa kujaribu kupumua polepole?", "sw")
    assert reply_ok("听起来很辛苦。要不要试试慢慢呼吸？", "zh")


def test_other_script_in_reply_fails():
    # Telugu letters inside a Kannada reply.
    assert not reply_ok("ನಿಮ್ಮ ದಿನದ ಕೆಲವು ಭಾಗಗಳನ್ನು ಪಟ್ಟಿ ಮಾಡಿ ಮತ್ತು ಅವುಗಳನ್ನು పూర్తి ಮಾಡಿ.", "kn")
    assert not reply_ok("Try a short walk. 试试散步。", "en")


def test_stray_foreign_words_fail():
    reply = ("ನೀವು ಸ್ವಲ್ಪ ಸಮಯಕ್ಕೆ ನಿಮ್ಮ pensamientos ಬಗ್ಗೆ ಯೋಚಿಸುವುದನ್ನು ನಿಲ್ಲಿಸಿ. "
             "ನಿಮಗೆ ಇನ್ನೂ dificultades ಇದ್ದರೆ, ದಯವಿಟ್ಟು ಸಂಪರ್ಕಿಸಿ.")
    assert not reply_ok(reply, "kn", KN_ASK)


def test_allowed_latin_words_pass():
    assert reply_ok("ನಾನು ಒಂದು AI ಒಡನಾಡಿ. Mettafy ಯಲ್ಲಿ ನೀವು ಸುರಕ್ಷಿತರು.", "kn")


def test_person_mixing_languages_is_allowed():
    # Hinglish in, Hinglish out: the person's own script is fine.
    assert reply_ok("Theek hai, aaj raat thoda jaldi sone ki koshish karein.", "hi",
                    "mujhe neend nahi aa rahi")
    # Words the person used themselves are fine.
    assert reply_ok("ನಿಮ್ಮ office deadline ಬಗ್ಗೆ ಹೇಳಿ.", "kn", "office deadline ಇದೆ")


def test_repetition_fails():
    assert not reply_ok("ನಾಳೆಯನ್ನು ಯೋಜಿಸಲು ಸಹಾಯ ಮಾಡಿದು ಮತ್ತು ಮತ್ತು ಮಾನಸದ ಹಿಂದಾನುಗಳನ್ನು. "
                        "ಏಕೆ ಏಕೆ ಕಾರಣವನ್ನು ಬಂದಿದೆ.", "kn")
    assert not reply_ok("ಯೋಚನೆಗಳು ಮತ್ತು ಮಾಡಿದ ಸಂದೇಶಗಳು ಮತ್ತು ಮಾಡಿದ ಸಂದೇಶಗಳು ಮತ್ತು "
                        "ಮಾಡಿದ ಸಂದೇಶಗಳು ಮತ್ತು ಮಾಡಿದ ಸಂದೇಶಗಳು", "kn", KN_ASK)


def test_empty_fails():
    assert not reply_ok("", "en")
    assert not reply_ok("   ", "hi")


def test_latin_glued_to_other_script_fails():
    assert not reply_ok("ದಯವಿಟ್ಟು ಯಾವುದೇ ವೃತ್ತಿಪರರನ್ನುConsulta ಮಾಡಿ.", "kn")
    assert reply_ok("ದಯವಿಟ್ಟು AI ಒಡನಾಡಿಯ ಜೊತೆ ಮಾತನಾಡಿ.", "kn")
