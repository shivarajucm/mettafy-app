// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class L10nUr extends L10n {
  L10nUr([String locale = 'ur']) : super(locale);

  @override
  String get accountRestoreTitle => 'اپنا اکاؤنٹ بحال کریں؟';

  @override
  String get accountRestoreBody =>
      'یہ اکاؤنٹ حذف کر دیا گیا تھا۔ اس میں سب کچھ محفوظ رکھا گیا ہے اور جیسا آپ نے چھوڑا تھا ویسا ہی اب واپس آ سکتا ہے۔';

  @override
  String get accountRestoreAction => 'میرا اکاؤنٹ بحال کریں';

  @override
  String get accountRestoreNotNow => 'ابھی نہیں';

  @override
  String get accountRestoreDeclined =>
      'آپ کا اکاؤنٹ حذف شدہ ہی رہے گا۔ اسے ہمیشہ کے لیے مٹانے کے لیے ہم سے رابطہ کریں۔';

  @override
  String get engTitle => 'Guided assessment';

  @override
  String get engGuidedTitle => 'Guided assessments';

  @override
  String get engGuidedIntro =>
      'Several short steps in one sitting: questions, simple games and, only if you choose, voice or video. You can leave out any step.';

  @override
  String engContinueProgress(int done, int total) {
    return 'Continue · $done of $total steps done';
  }

  @override
  String engAssignedContinue(int done, int total) {
    return 'From your professional · $done of $total steps done';
  }

  @override
  String engAboutMinutes(int minutes) {
    return 'About $minutes min';
  }

  @override
  String engMinShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get engProBadge => 'Pro';

  @override
  String get engDraftBadge => 'Preview: not yet reviewed';

  @override
  String engOptional(String what) {
    return '$what (optional)';
  }

  @override
  String get engOnlyIfNeeded => 'Only if your answers call for it';

  @override
  String get engYouCanLeaveOut => 'You can leave this out';

  @override
  String get engModeQuick => 'Quick';

  @override
  String get engModeStandard => 'Standard';

  @override
  String get engModeComprehensive => 'In depth';

  @override
  String get engModalityQuestions => 'Questions';

  @override
  String get engModalityVisual => 'Games';

  @override
  String get engModalityAudio => 'Listening or voice';

  @override
  String get engModalityVideo => 'Video';

  @override
  String get engLayerValidated => 'Standard questionnaire';

  @override
  String get engLayerCognitive => 'Thinking task';

  @override
  String get engLayerSelfReport => 'How you feel now';

  @override
  String get engLayerExploratory => 'Exploratory';

  @override
  String get engWhatItLooksAt => 'What it looks at';

  @override
  String get engBeforeYouStart => 'Before you start';

  @override
  String get engWhatItCannotDo => 'What it cannot do';

  @override
  String get engBeginPathway => 'Begin';

  @override
  String get engBackToAssess => 'Back to assessments';

  @override
  String get engPathwayMissing => 'We couldn\'t load this assessment.';

  @override
  String get engProTitle => 'Part of Mettafy Pro';

  @override
  String get engProBody =>
      'This guided assessment comes with Mettafy Pro. The single questionnaires and help in a crisis stay free.';

  @override
  String get engSeePlans => 'See plans';

  @override
  String get engTryAgain => 'Try again';

  @override
  String get engClose => 'Close';

  @override
  String get engPause => 'Pause';

  @override
  String engProgressLabel(int percent) {
    return '$percent% done';
  }

  @override
  String get engPausedToast =>
      'Paused. Pick up where you left off from Assessments.';

  @override
  String get engLeaveTitle => 'Stop this assessment?';

  @override
  String get engLeaveBody =>
      'Your progress in this assessment and any recordings will be deleted. Questionnaire results you already finished stay in your history.';

  @override
  String get engKeepGoing => 'Keep going';

  @override
  String get engLeaveAndDelete => 'Stop and delete';

  @override
  String get engPausedTitle => 'Paused';

  @override
  String engPausedBody(int done, int total) {
    return '$done of $total steps done. Carry on whenever you\'re ready.';
  }

  @override
  String get engResume => 'Carry on';

  @override
  String get engProcessingTitle => 'Putting your report together';

  @override
  String get engProcessingBody =>
      'We\'re measuring your recordings. This usually takes under a minute, and you can leave this screen: the report will be waiting.';

  @override
  String get engDoneTitle => 'All done. Thank you.';

  @override
  String get engDoneBody => 'Your report is ready.';

  @override
  String get engDoneReview =>
      'Your report is ready. Some of your answers are in a range where we suggest talking with a professional.';

  @override
  String get engSeeReport => 'See your report';

  @override
  String get engEndedTitle => 'This assessment has ended';

  @override
  String get engEndedBody =>
      'You can start a new one any time from Assessments.';

  @override
  String engRetryTitle(String task) {
    return '$task may not have measured well';
  }

  @override
  String get engRetryBody =>
      'Noise, an interruption or a short recording can affect it. You can try once more, or carry on: the report will say it may be less reliable.';

  @override
  String get engCarryOn => 'Carry on';

  @override
  String get engSkipThisStep => 'I can\'t do this step';

  @override
  String get engStepNotSupported =>
      'This step isn\'t available on this device.';

  @override
  String get engConsentTitle => 'Before you begin';

  @override
  String get engConsentIntro =>
      'This assessment helps you understand how you\'ve been. It can\'t diagnose anything, and it isn\'t a substitute for a professional.';

  @override
  String get engConsentAck =>
      'I understand this is a check-in, not a diagnosis';

  @override
  String get engConsentProcessing =>
      'Mettafy may score my answers and tasks to build my report';

  @override
  String get engConsentOptional => 'Optional';

  @override
  String get engConsentAudio => 'Record my voice for the speaking steps';

  @override
  String get engConsentAudioBody =>
      'We measure timing and pauses, never who you are. Without this, the speaking steps are left out.';

  @override
  String get engConsentVideo => 'Record video for the video conversation';

  @override
  String get engConsentVideoBody =>
      'We check whether your face is visible and the lighting, never your emotions. Needs your voice too.';

  @override
  String get engConsentKeep => 'Keep my recordings for 7 days';

  @override
  String get engConsentKeepBody =>
      'Otherwise they are deleted as soon as they\'ve been measured.';

  @override
  String get engConsentRevocable =>
      'You can change these any time in Privacy, and delete recordings from your report.';

  @override
  String get engAgreeContinue => 'Agree and continue';

  @override
  String get engReadyTitle => 'A quick check';

  @override
  String get engReadyIntro =>
      'Find a quiet spot where you won\'t be interrupted for a few minutes.';

  @override
  String get engReadyNothingNeeded => 'Nothing to set up for this one.';

  @override
  String get engMicrophone => 'Microphone';

  @override
  String get engCamera => 'Camera';

  @override
  String get engDeviceReady => 'Ready';

  @override
  String get engDeviceDenied => 'Permission not given';

  @override
  String get engDeviceUnsupported => 'Not available on this device';

  @override
  String get engDeviceChecking => 'Checking…';

  @override
  String get engDeniedNote =>
      'Steps that need it will be left out. You can allow it in your device settings and come back.';

  @override
  String get engSoundQuestion => 'Can you play sound right now?';

  @override
  String get engSoundOn => 'Yes, sound is on';

  @override
  String get engSoundOff => 'Not right now';

  @override
  String get engStart => 'Start';

  @override
  String get engBegin => 'Begin';

  @override
  String get engLeaveOut => 'Leave this out';

  @override
  String get engNotNow => 'Skip';

  @override
  String get engSkipNote =>
      'Skipped steps are listed in your report so it\'s clear what it is based on.';

  @override
  String get engContinue => 'Continue';

  @override
  String get engStartTask => 'I\'m ready';

  @override
  String get engDone => 'Done';

  @override
  String get engSaving => 'Saving';

  @override
  String get engKeyboardHint =>
      'On a computer you can press the space bar instead of tapping.';

  @override
  String get engTargetIntro1 => 'Shapes will appear one at a time in the box.';

  @override
  String get engTargetIntro2 =>
      'Tap as quickly as you can when you see this shape, and do nothing for any other.';

  @override
  String get engToneIntro1 =>
      'You\'ll hear a high tone and a low tone, in random order.';

  @override
  String get engToneIntro2 =>
      'Tap as quickly as you can when you hear the high tone, and do nothing for the low one.';

  @override
  String get engTapLabel => 'Response area. Tap or press space.';

  @override
  String get engTapHint => 'Tap only for the target. It\'s fine to miss a few.';

  @override
  String get engPlayHigh => 'Play the high tone';

  @override
  String get engPlayLow => 'Play the low tone';

  @override
  String get engMemoryIntro1 =>
      'We\'ll show you some shapes, one at a time. Try to remember them.';

  @override
  String engMemoryIntro2(int count) {
    return 'There are $count shapes. Afterwards you\'ll pick them out from a larger set, and again a little later.';
  }

  @override
  String engMemoryShapeOf(int n, int total) {
    return 'Shape $n of $total';
  }

  @override
  String get engMemoryPick => 'Pick the shapes you saw.';

  @override
  String get engMemoryPickAgain =>
      'One more time: pick the shapes you saw at the start.';

  @override
  String engMemoryWait(int seconds) {
    return 'Breathe slowly for a moment. $seconds s';
  }

  @override
  String get engPatternIntro1 =>
      'Each puzzle is a grid with one piece missing. Choose the piece that fits the pattern.';

  @override
  String engPatternIntro2(int seconds) {
    return 'You have up to $seconds seconds for each. Take your time; there\'s no penalty for guessing.';
  }

  @override
  String engPatternOf(int n, int total) {
    return 'Puzzle $n of $total';
  }

  @override
  String engSecondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String get engPatternChoose => 'Which piece completes it?';

  @override
  String engOptionN(int n) {
    return 'Option $n';
  }

  @override
  String get engSwitchIntro1 =>
      'A shape appears with a rule above it: COLOUR or SHAPE.';

  @override
  String get engSwitchIntro2 =>
      'For COLOUR: blue goes left, orange goes right. For SHAPE: circle goes left, square goes right.';

  @override
  String get engSwitchKeys =>
      'On a computer, use F or ← for left and J or → for right.';

  @override
  String get engSwitchCueColour => 'COLOUR';

  @override
  String get engSwitchCueShape => 'SHAPE';

  @override
  String get engColourBlue => 'Blue';

  @override
  String get engColourOrange => 'Orange';

  @override
  String get engShapeCircle => 'Circle';

  @override
  String get engShapeSquare => 'Square';

  @override
  String get engFacesIntro1 =>
      'You\'ll see photos of faces. Choose the word that best fits each expression.';

  @override
  String get engFacesIntro2 =>
      'Go with your first impression. There\'s no time limit.';

  @override
  String get engFaceImage => 'A face showing an expression';

  @override
  String get engSliderUntouched =>
      'Not answered yet: move the slider, or leave it blank.';

  @override
  String get engMicOn => 'Microphone on';

  @override
  String get engCameraAndMicOn => 'Camera and microphone on';

  @override
  String get engVoicePrivacyTitle => 'Your voice stays private';

  @override
  String get engVoicePrivacyBody =>
      'We measure how you speak (pace and pauses), not who you are. The recording is deleted once measured unless you chose to keep it.';

  @override
  String get engStoryFirst =>
      'First, you\'ll read a short story. Then you\'ll tell it back in your own words.';

  @override
  String engSpeakFor(int seconds, int min) {
    return 'Speak for up to $seconds seconds (at least $min if you can).';
  }

  @override
  String get engReadStory => 'Read the story';

  @override
  String get engStoryThen =>
      'When you\'re ready, start recording and tell the story back in your own words. The text will be hidden.';

  @override
  String get engStartRecording => 'Start recording';

  @override
  String get engRetellNow => 'Tell the story back in your own words.';

  @override
  String engRecordingTime(int elapsed, int total) {
    return '$elapsed of $total s';
  }

  @override
  String get engStopRecording => 'Stop';

  @override
  String engRecordedSeconds(int seconds) {
    return 'You recorded $seconds seconds.';
  }

  @override
  String get engRecordingShort =>
      'That\'s a little short to measure well. You can record again, or send it as it is.';

  @override
  String get engSendRecording => 'Use this recording';

  @override
  String get engRecordAgain => 'Record again';

  @override
  String get engUploading => 'Sending securely…';

  @override
  String get engMicUnavailable => 'We couldn\'t use the microphone';

  @override
  String get engMicUnavailableBody =>
      'Check the permission in your device settings, or skip this step.';

  @override
  String get engVideoPrivacyTitle => 'Your video stays private';

  @override
  String get engVideoPrivacyBody =>
      'We check whether your face is visible, the lighting and the sound. We never read emotions from your face. The video is deleted once measured unless you chose to keep it.';

  @override
  String engVideoHow(int count, int seconds) {
    return 'We\'ll ask $count short questions. Answer each for up to $seconds seconds, or move on whenever you like.';
  }

  @override
  String get engTurnOnCamera => 'Turn on camera';

  @override
  String get engPreviewNotRecording => 'Preview, not recording';

  @override
  String get engCheckFraming =>
      'Make sure your face is in the frame and well lit.';

  @override
  String get engStartVideo => 'Start recording';

  @override
  String engQuestionOf(int n, int total) {
    return 'Question $n of $total';
  }

  @override
  String get engNextQuestion => 'Next question';

  @override
  String get engFinishVideo => 'Finish';

  @override
  String get engCameraUnavailable => 'We couldn\'t use the camera';

  @override
  String get engCameraUnavailableBody =>
      'Check the permission in your device settings, or skip this step.';

  @override
  String get engReportTitle => 'Your report';

  @override
  String get engReportNotReady =>
      'Your report isn\'t ready yet. Try again in a moment.';

  @override
  String get engSafetyTitle => 'You don\'t have to handle this alone';

  @override
  String get engSafetyBody =>
      'Some of your answers suggest you may be going through something very hard. Talking to someone now can help.';

  @override
  String get engTalkNow => 'Talk to someone now';

  @override
  String get engReviewTitle => 'A professional review is suggested';

  @override
  String get engReviewBody =>
      'Some results are in a range where talking with a psychologist or psychiatrist could help.';

  @override
  String get engSectionScreening => 'Questionnaires';

  @override
  String get engSectionTasks => 'Thinking tasks';

  @override
  String get engSectionSpeech => 'Speaking (exploratory)';

  @override
  String get engSectionVideo => 'Video (exploratory)';

  @override
  String get engSectionNext => 'What might help';

  @override
  String get engSectionMissing => 'What this report is based on';

  @override
  String get engSectionLimits => 'Keep in mind';

  @override
  String get engSectionRecordings => 'Your recordings';

  @override
  String get engNotDone => 'Not done';

  @override
  String get engLowQuality =>
      'This may not have measured well (noise, interruption or a short recording).';

  @override
  String engPreviously(String value, String date) {
    return 'Last time: $value on $date';
  }

  @override
  String get engNothingMissing => 'Every step was completed.';

  @override
  String get engQualityNote =>
      'Steps marked as possibly less reliable are shown with a note.';

  @override
  String get engNoCombinedScore =>
      'We don\'t add these results into one score: they measure different things.';

  @override
  String get engRecordingsGone =>
      'Your recordings were deleted after they were measured.';

  @override
  String engRecordingsKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recordings are kept for now.',
      one: '1 recording is kept for now.',
    );
    return '$_temp0 They are deleted automatically after 7 days.';
  }

  @override
  String get engDeleteRecordings => 'Delete recordings now';

  @override
  String get engDeleteRecordingsTitle => 'Delete your recordings?';

  @override
  String get engDeleteRecordingsBody =>
      'The recordings are removed for good. Your report stays as it is.';

  @override
  String get engDelete => 'Delete';

  @override
  String get engRecordingsDeleted => 'Recordings deleted';

  @override
  String engVersions(
    String pathway,
    String rules,
    String report,
    String scoring,
  ) {
    return 'Assessment v$pathway · rules $rules · report $report · task scoring $scoring';
  }

  @override
  String get assessScaleFreqNotAtAll => 'Not at all';

  @override
  String get assessScaleFreqSeveralDays => 'Several days';

  @override
  String get assessScaleFreqMoreThanHalfTheDays => 'More than half the days';

  @override
  String get assessScaleFreqNearlyEveryDay => 'Nearly every day';

  @override
  String get assessScaleOftenNotAtAll => 'بالکل نہیں';

  @override
  String get assessScaleOftenRarely => 'کبھی کبھار';

  @override
  String get assessScaleOftenSometimes => 'کبھی کبھی';

  @override
  String get assessScaleOftenOften => 'اکثر';

  @override
  String get assessScaleOftenMostOfTheTime => 'زیادہ تر وقت';

  @override
  String get assessScaleNeverNever => 'Never';

  @override
  String get assessScaleNeverAlmostNever => 'Almost never';

  @override
  String get assessScaleNeverSometimes => 'Sometimes';

  @override
  String get assessScaleNeverFairlyOften => 'Fairly often';

  @override
  String get assessScaleNeverVeryOften => 'Very often';

  @override
  String get assessScaleSeverityNone => 'None';

  @override
  String get assessScaleSeverityMild => 'Mild';

  @override
  String get assessScaleSeverityModerate => 'Moderate';

  @override
  String get assessScaleSeveritySevere => 'Severe';

  @override
  String get assessScaleSeverityVerySevere => 'Very severe';

  @override
  String get assessScaleMuchNotAtAll => 'Not at all';

  @override
  String get assessScaleMuchALittle => 'A little';

  @override
  String get assessScaleMuchSomewhat => 'Somewhat';

  @override
  String get assessScaleMuchMuch => 'Much';

  @override
  String get assessScaleMuchVeryMuch => 'Very much';

  @override
  String get assessScaleSatisfiedVerySatisfied => 'Very satisfied';

  @override
  String get assessScaleSatisfiedSatisfied => 'Satisfied';

  @override
  String get assessScaleSatisfiedNeither => 'Neither';

  @override
  String get assessScaleSatisfiedDissatisfied => 'Dissatisfied';

  @override
  String get assessScaleSatisfiedVeryDissatisfied => 'Very dissatisfied';

  @override
  String get assessScaleAgreeStronglyDisagree => 'Strongly disagree';

  @override
  String get assessScaleAgreeDisagree => 'Disagree';

  @override
  String get assessScaleAgreeNeutral => 'Neutral';

  @override
  String get assessScaleAgreeAgree => 'Agree';

  @override
  String get assessScaleAgreeStronglyAgree => 'Strongly agree';

  @override
  String get assessScaleHardlyHardlyEver => 'Hardly ever';

  @override
  String get assessScaleHardlySomeOfTheTime => 'Some of the time';

  @override
  String get assessScaleHardlyOften => 'Often';

  @override
  String get assessScaleTimeAtNoTime => 'At no time';

  @override
  String get assessScaleTimeSomeOfTheTime => 'Some of the time';

  @override
  String get assessScaleTimeLessThanHalfOfTheTime =>
      'Less than half of the time';

  @override
  String get assessScaleTimeMoreThanHalfOfTheTime =>
      'More than half of the time';

  @override
  String get assessScaleTimeMostOfTheTime => 'Most of the time';

  @override
  String get assessScaleTimeAllOfTheTime => 'All of the time';

  @override
  String get assessWbWhyMood =>
      'زیادہ تر دنوں کا رنگ موڈ سے طے ہوتا ہے۔ اچھے اور مشکل لمحوں کے بارے میں ایک ساتھ پوچھنے سے صرف ایک کے مقابلے میں زیادہ منصفانہ تصویر بنتی ہے۔';

  @override
  String get assessWbWhySleep =>
      'نیند توانائی، موڈ اور توجہ پر اثر ڈالتی ہے۔ آپ کے جوابات سے ہمیں سونے سے پہلے سکون کی صحیح سرگرمیاں تجویز کرنے میں مدد ملتی ہے۔';

  @override
  String get assessWbWhyStress =>
      'جو تناؤ ختم نہیں ہوتا وہ اکثر نیند اور موڈ میں ظاہر ہوتا ہے۔ اس سے ہمیں پتا چلتا ہے کہ کہیں یہ بڑھ تو نہیں رہا۔';

  @override
  String get assessWbWhyConnection =>
      'دوسروں سے جڑا ہوا محسوس کرنا بہبود کی سب سے مضبوط حفاظتوں میں سے ایک ہے۔';

  @override
  String get assessInsWellbeingTitle => 'بہبود کی جانچ';

  @override
  String get assessStemTwoWeeks => 'پچھلے دو ہفتوں میں';

  @override
  String get assessInsWellbeingSummary =>
      'روزمرہ کے چار پہلوؤں پر ایک جامع نظر: موڈ، نیند، تناؤ اور تعلق۔ اس سے پتا چلتا ہے کہ کون سے پہلو اچھے چل رہے ہیں اور کن پر کچھ توجہ دینا مفید ہو سکتا ہے، اور ہر ایک کے لیے تجاویز بھی ملتی ہیں۔';

  @override
  String get assessInsWellbeingConcern => 'ایک یا زیادہ پہلو';

  @override
  String get assessInsWellbeingWhy =>
      'یہ جانچ روزمرہ کے کئی پہلوؤں کو دیکھتی ہے تاکہ آپ کا پلان اس پر توجہ دے جو اس وقت آپ کے لیے سب سے اہم ہے۔';

  @override
  String get assessWbQ1 => 'آپ کتنی بار خوش اور اچھے موڈ میں رہے؟';

  @override
  String get assessWbQ2 => 'آپ نے کتنی بار اداس، بجھا بجھا یا مایوس محسوس کیا؟';

  @override
  String get assessWbQ3 =>
      'آپ نے کتنی بار اُن کاموں سے لطف اٹھایا جو آپ کو عام طور پر پسند ہیں؟';

  @override
  String get assessWbQ4 =>
      'آپ نے کتنی بار آنے والے دنوں کے بارے میں امید محسوس کی؟';

  @override
  String get assessWbQ5 => 'آپ کتنی بار تازہ دم ہو کر جاگے؟';

  @override
  String get assessWbQ6 => 'کتنی بار سونا یا سوتے رہنا مشکل رہا؟';

  @override
  String get assessWbQ7 => 'آپ نے دن کے دوران کتنی بار نیند یا تھکن محسوس کی؟';

  @override
  String get assessWbQ8 =>
      'آپ نے کتنی بار سونے کا وقت کافی حد تک باقاعدہ رکھا؟';

  @override
  String get assessWbQ9 =>
      'آپ نے کتنی بار بےچینی محسوس کی یا ذہن کو آرام نہیں دے سکے؟';

  @override
  String get assessWbQ10 =>
      'آپ نے کتنی بار محسوس کیا کہ دن کے تقاضے آپ سنبھال سکتے ہیں؟';

  @override
  String get assessWbQ11 => 'آپ نے کتنی بار چڑچڑاپن یا جلد غصہ محسوس کیا؟';

  @override
  String get assessWbQ12 =>
      'کتنی بار آپ کے پاس ایسا وقت تھا جو صرف آپ کا اپنا لگا؟';

  @override
  String get assessWbQ13 =>
      'آپ نے کتنی بار اپنے آس پاس کے لوگوں سے قربت محسوس کی؟';

  @override
  String get assessWbQ14 =>
      'آپ نے کتنی بار تنہائی محسوس کی یا خود کو الگ تھلگ پایا؟';

  @override
  String get assessWbQ15 =>
      'ضرورت کے وقت کتنی بار آپ کے پاس بات کرنے کو کوئی تھا؟';

  @override
  String get assessWbQ16 =>
      'کتنی بار آپ کا دل معمول سے زیادہ اکیلے رہنے کو چاہا؟';

  @override
  String get assessInsPhq9Title => 'موڈ کی جانچ';

  @override
  String get assessInsPhq9Summary =>
      'یہ دیکھتی ہے کہ اداسی، تھکن اور دلچسپی کی کمی کتنی بار آپ کے راستے میں آئی۔ اس سے آپ کو وضاحت کے ساتھ ایک درجہ اور آگے کے لیے تجاویز ملتی ہیں۔';

  @override
  String get assessInsPhq9Concern => 'اداسی';

  @override
  String get assessInsPhq9Why =>
      'یہ سوالات موڈ کی ایک عام استعمال ہونے والی اسکریننگ کا حصہ ہیں۔ یہ مل کر بتاتے ہیں کہ اداسی روزمرہ زندگی پر کتنا اثر ڈال رہی ہے۔';

  @override
  String get assessInsPhq9Topic1 => 'کاموں میں دلچسپی یا خوشی';

  @override
  String get assessInsPhq9Topic2 => 'اداسی یا ناامیدی محسوس کرنا';

  @override
  String get assessInsPhq9Topic3 => 'نیند: بہت کم یا بہت زیادہ';

  @override
  String get assessInsPhq9Topic4 => 'تھکن یا توانائی کی کمی';

  @override
  String get assessInsPhq9Topic5 => 'بھوک: بہت کم یا بہت زیادہ';

  @override
  String get assessInsPhq9Topic6 => 'آپ اپنے بارے میں کیسا محسوس کرتے رہے ہیں';

  @override
  String get assessInsPhq9Topic7 => 'روزمرہ کاموں پر توجہ دینا';

  @override
  String get assessInsPhq9Topic8 =>
      'معمول سے آہستہ چلنا پھرنا یا بولنا، یا بےقراری محسوس کرنا';

  @override
  String get assessInsPhq9Topic9 =>
      'یہ خیال کہ نہ ہونا بہتر ہوتا، یا خود کو نقصان پہنچانے کے خیالات';

  @override
  String get assessInsGad7Title => 'گھبراہٹ کی جانچ';

  @override
  String get assessInsGad7Summary =>
      'یہ دیکھتی ہے کہ فکر، گھبراہٹ اور بےچینی کتنی بار آپ کے راستے میں آئی۔ اس سے آپ کو وضاحت کے ساتھ ایک درجہ اور آگے کے لیے تجاویز ملتی ہیں۔';

  @override
  String get assessInsGad7Concern => 'فکر اور گھبراہٹ';

  @override
  String get assessInsGad7Why =>
      'یہ سوالات گھبراہٹ کی ایک عام استعمال ہونے والی اسکریننگ کا حصہ ہیں۔ یہ بتاتے ہیں کہ فکر روزمرہ زندگی پر کتنا اثر ڈال رہی ہے۔';

  @override
  String get assessInsGad7Topic1 => 'گھبراہٹ یا بےچینی محسوس کرنا';

  @override
  String get assessInsGad7Topic2 => 'فکر کو روک یا قابو کر پانا';

  @override
  String get assessInsGad7Topic3 => 'بہت سی مختلف باتوں کی فکر کرنا';

  @override
  String get assessInsGad7Topic4 => 'آرام کرنے میں مشکل';

  @override
  String get assessInsGad7Topic5 => 'اتنی بےقراری کہ ٹک کر بیٹھنا مشکل ہو';

  @override
  String get assessInsGad7Topic6 => 'جلدی ناراض یا چڑچڑا ہو جانا';

  @override
  String get assessInsGad7Topic7 => 'یہ محسوس کرنا کہ کچھ برا ہونے والا ہے';

  @override
  String get assessInsPss10Title => 'تناؤ کی جانچ';

  @override
  String get assessStemLastMonth => 'پچھلے ایک مہینے میں';

  @override
  String get assessInsPss10Summary =>
      'یہ دیکھتی ہے کہ حال ہی میں زندگی کتنی غیر متوقع، بےقابو اور بوجھل محسوس ہوئی ہے۔ یہ محسوس کیے گئے تناؤ کو ناپتی ہے، کسی بیماری کو نہیں۔';

  @override
  String get assessInsPss10Concern => 'تناؤ';

  @override
  String get assessInsPss10Why =>
      'یہ سوالات ناپتے ہیں کہ زندگی آپ کو کتنی تناؤ بھری لگی ہے، جو اس سے مختلف ہے کہ کتنا کچھ ہو رہا ہے۔';

  @override
  String get assessInsPss10Topic1 => 'کسی غیر متوقع بات سے پریشان ہونا';

  @override
  String get assessInsPss10Topic2 => 'اہم چیزوں پر قابو نہ رکھ پانے کا احساس';

  @override
  String get assessInsPss10Topic3 => 'گھبراہٹ اور تناؤ محسوس کرنا';

  @override
  String get assessInsPss10Topic4 =>
      'ذاتی مسائل سنبھالنے میں اعتماد محسوس کرنا';

  @override
  String get assessInsPss10Topic5 =>
      'یہ محسوس کرنا کہ چیزیں آپ کی مرضی کے مطابق ہو رہی ہیں';

  @override
  String get assessInsPss10Topic6 =>
      'یہ محسوس کرنا کہ سب کچھ سنبھالا نہیں جا رہا';

  @override
  String get assessInsPss10Topic7 => 'چڑچڑاہٹ پر قابو رکھ پانا';

  @override
  String get assessInsPss10Topic8 =>
      'یہ محسوس کرنا کہ سب کچھ آپ کے قابو میں ہے';

  @override
  String get assessInsPss10Topic9 => 'اپنے اختیار سے باہر کی باتوں پر غصہ آنا';

  @override
  String get assessInsPss10Topic10 => 'مشکلات کا حد سے زیادہ بڑھ جانا';

  @override
  String get assessInsIsiTitle => 'نیند کی جانچ';

  @override
  String get assessInsIsiSummary =>
      'یہ نیند آنے، سوتے رہنے، جلدی جاگ جانے اور نیند کے آپ کے دنوں پر اثر کو دیکھتی ہے۔ اس سے آپ کو ایک درجہ اور بہتر راتوں کے لیے تجاویز ملتی ہیں۔';

  @override
  String get assessInsIsiConcern => 'نیند کی مشکلات';

  @override
  String get assessInsIsiWhy =>
      'یہ سوالات نیند کی ایک عام استعمال ہونے والی اسکریننگ کا حصہ ہیں۔ یہ بتاتے ہیں کہ نیند آپ کے دنوں پر کتنا اثر ڈال رہی ہے۔';

  @override
  String get assessInsIsiTopic1 => 'نیند آنے میں مشکل';

  @override
  String get assessInsIsiTopic2 => 'سوتے رہنے میں مشکل';

  @override
  String get assessInsIsiTopic3 => 'بہت جلدی جاگ جانا';

  @override
  String get assessInsIsiTopic4 => 'اپنی موجودہ نیند سے اطمینان';

  @override
  String get assessInsIsiTopic5 => 'نیند کے مسائل دوسروں کو کتنے نظر آتے ہیں';

  @override
  String get assessInsIsiTopic6 => 'اپنی نیند کے بارے میں فکر یا پریشانی';

  @override
  String get assessInsIsiTopic7 =>
      'نیند آپ کے روزمرہ کاموں پر کیسے اثر ڈالتی ہے';

  @override
  String get assessInsBrsTitle => 'حوصلے کی جانچ';

  @override
  String get assessStemInGeneral => 'عام طور پر اپنے بارے میں سوچتے ہوئے';

  @override
  String get assessInsBrsSummary =>
      'یہ دیکھتی ہے کہ مشکل وقت کے بعد آپ عام طور پر کیسے سنبھلتے ہیں۔ یہ ایک ایسی طاقت بتاتی ہے جسے آپ بڑھا سکتے ہیں، کوئی کمزوری نہیں۔';

  @override
  String get assessInsBrsConcern => 'مشکل وقت کے بعد سنبھلنا';

  @override
  String get assessInsBrsWhy =>
      'یہ جاننا کہ آپ عام طور پر ناکامیوں سے کیسے ابھرتے ہیں، ہمیں ایسی مشقیں تجویز کرنے میں مدد دیتا ہے جو پہلے سے کارآمد چیزوں کو آگے بڑھائیں۔';

  @override
  String get assessInsBrsTopic1 => 'مشکل وقت کے بعد جلدی سنبھل جانا';

  @override
  String get assessInsBrsTopic2 => 'تناؤ بھرے حالات سے گزرنے میں مشکل';

  @override
  String get assessInsBrsTopic3 => 'کسی تناؤ بھرے واقعے سے سنبھلنا';

  @override
  String get assessInsBrsTopic4 => 'کچھ برا ہونے پر دوبارہ سنبھلنا مشکل لگنا';

  @override
  String get assessInsBrsTopic5 => 'مشکل وقت سے گزر جانا';

  @override
  String get assessInsBrsTopic6 => 'ناکامیوں سے ابھرنے میں بہت وقت لگنا';

  @override
  String get assessInsUcla3Title => 'تنہائی کی جانچ';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary =>
      'دوسروں سے جڑا ہوا محسوس کرنے کے بارے میں تین مختصر سوال۔ تنہائی عام ہے اور یہ بدل سکتی ہے۔';

  @override
  String get assessInsUcla3Concern => 'دوسروں سے کٹا ہوا محسوس کرنا';

  @override
  String get assessInsUcla3Why =>
      'کٹا ہوا محسوس کرنا نیند، موڈ اور تناؤ پر اثر ڈالتا ہے۔ تین سوال یہ دیکھنے کے لیے کافی ہیں کہ اس پر توجہ دینا ضروری ہے یا نہیں۔';

  @override
  String get assessInsUcla3Topic1 => 'ساتھ کی کمی';

  @override
  String get assessInsUcla3Topic2 => 'خود کو الگ تھلگ محسوس کرنا';

  @override
  String get assessInsUcla3Topic3 => 'دوسروں سے کٹا ہوا محسوس کرنا';

  @override
  String get assessInsWho5Title => 'بہبود کا اشاریہ';

  @override
  String get assessInsWho5ShortTitle => 'بہبود کا اشاریہ';

  @override
  String get assessInsWho5Summary =>
      'مثبت بہبود کے بارے میں پانچ مختصر سوال: موڈ، سکون، توانائی، آرام اور دلچسپی۔ زیادہ جوابات کا مطلب بہتر بہبود ہے۔';

  @override
  String get assessInsWho5Concern => 'کم بہبود';

  @override
  String get assessInsWho5Why =>
      'یہ مثبت بہبود کا ایک مختصر اور عام استعمال ہونے والا پیمانہ ہے۔';

  @override
  String get assessInsWho5Topic1 => 'خوش اور اچھے موڈ میں رہنا';

  @override
  String get assessInsWho5Topic2 => 'پُرسکون اور مطمئن محسوس کرنا';

  @override
  String get assessInsWho5Topic3 => 'چست اور توانا محسوس کرنا';

  @override
  String get assessInsWho5Topic4 => 'تازہ دم ہو کر جاگنا';

  @override
  String get assessInsWho5Topic5 => 'روزمرہ زندگی میں دلچسپی کی چیزیں ہونا';

  @override
  String get assessInsAsrsTitle => 'توجہ کی جانچ';

  @override
  String get assessInsAsrsSummary =>
      'روزمرہ زندگی میں توجہ اور بےقراری کو دیکھتی ہے۔';

  @override
  String get assessInsAsrsConcern => 'توجہ';

  @override
  String get assessInsPcptsd5Title => 'صدمے سے متعلق جانچ';

  @override
  String get assessInsPcptsd5Summary =>
      'یہ دیکھتی ہے کہ ماضی کا کوئی مشکل تجربہ اب بھی آپ پر کیسے اثر ڈال رہا ہو سکتا ہے۔';

  @override
  String get assessInsPcptsd5Concern => 'ایک مشکل تجربہ';

  @override
  String get assessInsMdqTitle => 'موڈ میں اتار چڑھاؤ کی جانچ';

  @override
  String get assessInsMdqSummary =>
      'غیر معمولی حد تک زیادہ توانائی یا موڈ کے ادوار کو دیکھتی ہے۔';

  @override
  String get assessInsMdqConcern => 'موڈ میں اتار چڑھاؤ';

  @override
  String get assessAreaWellbeing => 'بہبود';

  @override
  String get assessAreaMood => 'موڈ';

  @override
  String get assessAreaAnxiety => 'گھبراہٹ';

  @override
  String get assessAreaStress => 'تناؤ';

  @override
  String get assessAreaSleep => 'نیند';

  @override
  String get assessAreaResilience => 'حوصلہ';

  @override
  String get assessAreaLoneliness => 'تنہائی';

  @override
  String get assessAreaFocused => 'خصوصی';

  @override
  String get assessDomainMood => 'موڈ';

  @override
  String get assessDomainSleep => 'نیند';

  @override
  String get assessDomainStress => 'تناؤ';

  @override
  String get assessDomainConnection => 'تعلق';

  @override
  String get assessTimeframeTwoWeeks => 'پچھلے دو ہفتے';

  @override
  String get assessTimeframeMonth => 'پچھلا مہینہ';

  @override
  String get assessTimeframeSixMonths => 'پچھلے چھ مہینے';

  @override
  String get assessTimeframeGeneral => 'عام طور پر';

  @override
  String get assessTimeframeEver => 'کبھی بھی';

  @override
  String get assessBandTypical => 'معمول کے مطابق';

  @override
  String get assessBandSomewhatElevated => 'کچھ زیادہ';

  @override
  String get assessBandElevated => 'زیادہ';

  @override
  String get assessBandTypicalLower => 'معمول کے مطابق';

  @override
  String get assessBandSomewhatElevatedLower => 'کچھ زیادہ';

  @override
  String get assessBandElevatedLower => 'زیادہ';

  @override
  String assessBandSentence(String band) {
    return 'آپ کا نتیجہ درجے کے $band حصے میں ہے';
  }

  @override
  String get assessWhenTwoWeeks => 'پچھلے دو ہفتوں';

  @override
  String get assessWhenMonth => 'پچھلے مہینے';

  @override
  String get assessWhenGeneral => 'عام حالات';

  @override
  String assessNotDiagnosisNote(String when) {
    return 'یہ اسکریننگ کا نتیجہ ہے، تشخیص نہیں۔ یہ $when کے بارے میں آپ کے جوابات کو ظاہر کرتا ہے اور بدل سکتا ہے۔';
  }

  @override
  String get assessStepTalkTitle => 'بات کر کے دیکھیں';

  @override
  String get assessStepTalkDetail => 'اپنے AI ساتھی کے ساتھ، ابھی';

  @override
  String get assessStepProTitle => 'کسی ماہر سے بات کرنے پر غور کریں';

  @override
  String get assessStepProDetail => 'دیکھیں اس ہفتے کس کے پاس وقت ہے';

  @override
  String get assessStepRemindTitle => 'دو ہفتے بعد دوبارہ جانچ کریں';

  @override
  String get assessStepRemindDetail =>
      'ہم آپ کو ایک بار، خاموشی سے یاد دلائیں گے';

  @override
  String get assessStepGentlerTitle => 'اس ہفتے ایک ہلکا معمول';

  @override
  String get assessStepGentlerDetail =>
      'چھوٹے سیشن، کم توانائی والے دنوں کے لیے چنے گئے';

  @override
  String get assessStepRoutineTitle => 'اپنا معمول جاری رکھیں';

  @override
  String get assessStepRoutineReady => 'آج کا آپ کا پلان تیار ہے';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return 'آج: $total میں سے $done مکمل';
  }

  @override
  String get assessIncompleteHeadline => 'یہ جانچ ابھی مکمل نہیں ہوئی';

  @override
  String assessIncompleteBody(int answered, int total) {
    return 'آپ نے $total میں سے $answered سوالوں کے جواب دیے ہیں۔ ہم ادھورے جوابات سے نتیجہ نہیں دکھاتے، کیونکہ یہ گمراہ کن ہو سکتا ہے۔';
  }

  @override
  String get assessIncompleteNextLabel => 'آپ کے اختیارات';

  @override
  String assessResumeFromQuestion(int number) {
    return 'سوال $number سے جاری رکھیں';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تقریباً $count منٹ باقی',
      one: 'تقریباً ایک منٹ باقی',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => 'نئے سرے سے شروع کریں';

  @override
  String get assessStartAgainFresh => 'پہلے سوال سے شروع کریں';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آپ کے $count محفوظ جوابات مٹ جائیں گے',
      one: 'آپ کا ایک محفوظ جواب مٹ جائے گا',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline => 'آپ کے جوابات معمول کے درجے میں ہیں';

  @override
  String get assessTypicalBody =>
      'یہ جانچ کرنے والے زیادہ تر لوگوں کے مقابلے میں، آپ کے جوابات اس وقت کسی خاص فکر کی طرف اشارہ نہیں کرتے۔ اگر حالات بدلیں تو آپ کسی بھی وقت اسے دوبارہ کر سکتے ہیں۔';

  @override
  String get assessNextKeepGoing => 'یوں ہی جاری رکھیں';

  @override
  String get assessMildHeadline => 'آپ کے جوابات کچھ زیادہ درجے میں ہیں';

  @override
  String assessMildBody(String concern, String when) {
    return 'کچھ جوابات بتاتے ہیں کہ $when کے دوران کبھی کبھی $concern کی وجہ سے مشکل پیش آتی رہی ہے۔ اس پر نظر رکھنا مفید ہے، اور چھوٹی تبدیلیاں اکثر مدد کرتی ہیں۔ اسکریننگ اس کی وجہ نہیں بتا سکتی۔';
  }

  @override
  String get assessNextWhatYouCanDo => 'آگے آپ کیا کر سکتے ہیں';

  @override
  String get assessElevatedHeadline => 'آپ کے جوابات زیادہ درجے میں ہیں';

  @override
  String assessElevatedBody(String concern, String when) {
    return 'کئی جوابات بتاتے ہیں کہ $when کے دوران $concern کی وجہ سے مشکل پیش آتی رہی ہے۔ اس پر توجہ دینا ضروری ہے، اور ایسا ہونا عام ہے۔ اسکریننگ اس کی وجہ نہیں بتا سکتی۔';
  }

  @override
  String get assessReviewHeadline => 'کسی ماہر سے جائزہ لینے کا مشورہ ہے';

  @override
  String get assessReviewBody =>
      'آپ کے کچھ جوابات بتاتے ہیں کہ جلد ہی کسی مستند ماہر سے بات کرنا مددگار ہوگا۔ یہ تشخیص نہیں ہے۔ یہ اس بات کی یاد دہانی ہے کہ مدد کے لیے تربیت یافتہ کسی شخص سے تفصیل سے بات کی جائے۔';

  @override
  String get assessNextMeantime => 'تب تک';

  @override
  String get assessStepBreathingResetTitle => 'تین منٹ کی سانس کی مشق';

  @override
  String get assessStepBreathingResetDetail => 'ابھی کے لیے';

  @override
  String get assessStepSleepTitle => 'نیند میں مدد';

  @override
  String get assessStepSleepDetail =>
      'سونے سے پہلے سکون کی آڈیو اور نیند کے نرم معمولات';

  @override
  String get assessStepStressTitle => 'تناؤ کے لیے سانس کی مشق';

  @override
  String get assessStepStressDetail =>
      'مختصر مشقیں جو ذہن کو آرام دینے میں مدد کرتی ہیں';

  @override
  String get assessStepTakeMoodCheck => 'موڈ کی جانچ کریں';

  @override
  String get assessStepTakeSleepCheck => 'نیند کی جانچ کریں';

  @override
  String get assessStepTakeStressCheck => 'تناؤ کی جانچ کریں';

  @override
  String get assessStepTakeLonelinessCheck => 'تنہائی کی جانچ کریں';

  @override
  String assessStepTakeCheckWhy(String area) {
    return 'تجویز اس لیے کہ $area نمایاں رہا';
  }

  @override
  String get assessAreasReviewBody =>
      'کئی پہلو ایک ساتھ نمایاں ہیں۔ ایک مستند ماہر اسے سمجھنے میں آپ کی مدد کر سکتا ہے۔ یہ تشخیص نہیں ہے۔ یہ اس بات کی یاد دہانی ہے کہ مدد کے لیے تربیت یافتہ کسی شخص سے تفصیل سے بات کی جائے۔';

  @override
  String get assessAreasTypicalBody =>
      'موڈ، نیند، تناؤ اور تعلق میں آپ کے جوابات اس وقت کسی خاص فکر کی طرف اشارہ نہیں کرتے۔ اگر حالات بدلیں تو آپ کسی بھی وقت اسے دوبارہ کر سکتے ہیں۔';

  @override
  String get assessAreasOneHeadline => 'زیادہ تر پہلو معمول کے درجے میں ہیں';

  @override
  String assessAreasOneBody(String area) {
    return '$area وہ پہلو ہے جس پر کچھ توجہ دینا مفید ہے۔ اسکریننگ اس کی وجہ نہیں بتا سکتی، اور ایسی چیزیں اکثر بدل جاتی ہیں۔';
  }

  @override
  String get assessAreasSomeHeadline =>
      'کچھ پہلوؤں پر تھوڑی توجہ کی ضرورت ہو سکتی ہے';

  @override
  String assessAreasSomeBody(String areas) {
    return '$areas نمایاں ہیں۔ یہ عام بات ہے، اور ایک میں چھوٹی تبدیلی اکثر دوسروں میں بھی مدد کرتی ہے۔ اسکریننگ اس کی وجہ نہیں بتا سکتی۔';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first اور $last';
  }

  @override
  String get assessListSeparator => '، ';

  @override
  String get assessBadgeCompleted => 'مکمل';

  @override
  String get assessBadgeIncomplete => 'نامکمل';

  @override
  String get assessBadgeReview => 'جائزے کا مشورہ';

  @override
  String get assessErrorOffline =>
      'آپ آف لائن ہیں یا سرور تک رسائی نہیں ہو پا رہی۔';

  @override
  String get assessErrorNoSession => 'یہ جانچ اب جاری نہیں ہے۔';

  @override
  String get assessToday => 'آج';

  @override
  String get assessYesterday => 'کل';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن پہلے',
      one: '1 دن پہلے',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ہفتے پہلے',
      one: '1 ہفتہ پہلے',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مہینے پہلے',
      one: '1 مہینہ پہلے',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سوال',
      one: '1 سوال',
    );
    return '$_temp0 · $minutes منٹ';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سوال',
      one: '1 سوال',
    );
    return '$_temp0 · تقریباً $minutes منٹ';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سوال',
      one: '1 سوال',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => 'جاری ہے';

  @override
  String get assessStatusNotStarted => 'شروع نہیں ہوئی';

  @override
  String get assessNotDiagnosisShort => 'اسکریننگ کا نتیجہ، تشخیص نہیں۔';

  @override
  String get assessOfflineTitle => 'آپ آف لائن ہیں';

  @override
  String get assessOfflineBody =>
      'آپ کے جوابات اس ڈیوائس پر محفوظ ہیں اور آن لائن ہوتے ہی سنک ہو جائیں گے۔';

  @override
  String get assessRetry => 'دوبارہ کوشش کریں';

  @override
  String assessAnsweredOf(int done, int total) {
    return '$total میں سے $done کے جواب دیے';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return '$total میں سے $done کے جواب دیے · آپ کے جوابات 7 دن تک محفوظ رہتے ہیں';
  }

  @override
  String get assessResume => 'جاری رکھیں';

  @override
  String assessResumeCheck(String check) {
    return '$check جاری رکھیں';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return 'تجویز: $check۔ $reason';
  }

  @override
  String get assessSuggestedNext => 'اگلی تجویز';

  @override
  String assessTitleWithMeta(String check, String meta) {
    return '$check · $meta';
  }

  @override
  String assessCatalogueRowSemantic(String check, String meta, String status) {
    return '$check، $meta، $status';
  }

  @override
  String get assessFocusedNote =>
      'توجہ، صدمے سے متعلق اور دیگر خصوصی اسکریننگز کسی ماہر سے پہلی بات چیت کے بعد کھلتی ہیں۔';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area: کچھ کہنے کے لیے کافی جوابات نہیں';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area: $band';
  }

  @override
  String get assessDomainNotEnough => 'کافی جوابات نہیں';

  @override
  String get assessScreeningResultEyebrow => 'اسکریننگ کا نتیجہ';

  @override
  String get assessReviewCardTitle => 'جلد کسی ماہر سے بات کریں';

  @override
  String get assessReviewCardBody =>
      'بکنگ کرتے وقت آپ یہ نتیجہ شیئر کر سکتے ہیں، تاکہ آپ کو شروع سے سب کچھ نہ بتانا پڑے۔';

  @override
  String get assessFindProfessional => 'ماہر تلاش کریں';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return 'اگر آپ اس وقت خود کو محفوظ محسوس نہیں کر رہے تو مقامی ایمرجنسی سروسز (112) یا $crisisLine سے رابطہ کریں۔';
  }

  @override
  String get assessGetHelpNow => 'ابھی مدد لیں';

  @override
  String get assessRemindToast => 'ہم آپ کو ایک بار، دو ہفتے بعد یاد دلائیں گے';

  @override
  String get assessStartAgainTitle => 'نئے سرے سے شروع کریں؟';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'آپ کے $count محفوظ جوابات مٹ جائیں گے۔ انہیں واپس نہیں لایا جا سکتا۔',
      one: 'آپ کا ایک محفوظ جواب مٹ جائے گا۔ اسے واپس نہیں لایا جا سکتا۔',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => 'میرے جوابات رہنے دیں';

  @override
  String assessSharedWith(String name) {
    return '$name کے ساتھ شیئر کیا گیا';
  }

  @override
  String get assessSharedBody =>
      'وہ یہ نتیجہ، اس کی تاریخ اور ورژن دیکھتے ہیں۔ آپ کے اصل جوابات نہیں۔';

  @override
  String get assessStop => 'روکیں';

  @override
  String get assessStopSharing => 'شیئر کرنا بند کریں';

  @override
  String get assessSharingStopped => 'شیئر کرنا بند ہو گیا';

  @override
  String get assessHowWorkedOut => 'یہ کیسے نکالا جاتا ہے';

  @override
  String get assessHowWorkedOutBody =>
      'ہر جواب کی ایک مقررہ قدر ہے۔ ہم آزمودہ اسکورنگ اصولوں سے انہیں جمع کرتے ہیں، AI سے کبھی نہیں، اور کُل کو تین میں سے ایک درجے میں رکھتے ہیں۔ ایک جیسے جوابات کا نتیجہ ہمیشہ ایک جیسا ہوتا ہے۔';

  @override
  String get assessHowCheck => 'جانچ';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check ($code)';
  }

  @override
  String get assessHowInstrumentVersion => 'پیمانے کا ورژن';

  @override
  String get assessHowScoringVersion => 'اسکورنگ کا ورژن';

  @override
  String get assessHowWordingVersion => 'الفاظ کا ورژن';

  @override
  String get assessHowYourTotal => 'آپ کا کُل';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score (ممکنہ $min سے $max)';
  }

  @override
  String get assessHowYourScore => 'آپ کا اسکور';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return 'اوسط $score (ممکنہ $min سے $max)';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent% (کل $score، $max میں سے)';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return '$max میں سے $score جانچ کے سوالات پورے ہوئے';
  }

  @override
  String get assessHowSource => 'ماخذ';

  @override
  String get assessHowSkipped => 'چھوڑے گئے';

  @override
  String get assessHowCompleted => 'مکمل';

  @override
  String get assessHowWorkedOutNote =>
      'صرف کُل اسکور کو کبھی تشخیص یا علاج کا فیصلہ کرنے کے لیے استعمال نہیں کیا جاتا۔ یہ صرف ایک مستند ماہر ہی تفصیلی بات چیت کے ساتھ کر سکتا ہے۔';

  @override
  String get assessShareTitle => 'شیئر یا ڈاؤن لوڈ کریں';

  @override
  String assessShareWith(String name) {
    return '$name کے ساتھ شیئر کریں';
  }

  @override
  String get assessYourProfessional => 'آپ کا ماہر';

  @override
  String get assessShareBeforeConsultation => 'آپ کی اگلی مشاورت سے پہلے';

  @override
  String assessShareAgreeSemantic(String name) {
    return 'میں یہ نتیجہ، اس کی تاریخ اور ورژن $name کے ساتھ شیئر کرنے پر رضامند ہوں';
  }

  @override
  String assessShareAgree(String name) {
    return 'میں یہ نتیجہ، اس کی تاریخ اور ورژن $name کے ساتھ شیئر کرنے پر رضامند ہوں۔ شیئر کرنا کسی بھی وقت بند کیا جا سکتا ہے۔';
  }

  @override
  String get assessShareResult => 'نتیجہ شیئر کریں';

  @override
  String assessShareAlready(String name) {
    return 'یہ نتیجہ $name کے ساتھ شیئر کیا گیا ہے۔';
  }

  @override
  String get assessDownloadSummary => 'خلاصہ ڈاؤن لوڈ کریں (PDF)';

  @override
  String get assessSummarySaved => 'خلاصہ آپ کے ڈاؤن لوڈز میں محفوظ ہو گیا';

  @override
  String get assessShareNote =>
      'آپ کے اصل جوابات کبھی شیئر نہیں ہوتے۔ خلاصے میں جانچ، تاریخ، ورژن اور درجہ، اسکریننگ نوٹ کے ساتھ شامل ہوتے ہیں۔';

  @override
  String get assessWhyTitle => 'ہم یہ کیوں پوچھتے ہیں';

  @override
  String assessWhyTopic(String topic) {
    return 'یہ سوال $topic کے بارے میں ہے۔';
  }

  @override
  String get assessWhyPrivacy =>
      'آپ کے جوابات صرف آپ تک رہتے ہیں جب تک آپ انہیں شیئر نہ کریں۔ آپ کسی بھی وقت رک سکتے ہیں۔';

  @override
  String get assessGotIt => 'سمجھ گیا';

  @override
  String get assessLockedTitle => 'یہ ابھی آپ کے لیے دستیاب نہیں ہے';

  @override
  String get assessLockedBody =>
      'خصوصی اسکریننگز کسی ماہر سے پہلی بات چیت کے بعد کھلتی ہیں، تاکہ کوئی آپ کے ساتھ نتیجے پر بات کر سکے۔';

  @override
  String get assessBackToAssessments => 'جانچوں پر واپس جائیں';

  @override
  String get assessNotFoundTitle => 'ہمیں یہ جانچ نہیں ملی';

  @override
  String get assessNotFoundBody =>
      'ہو سکتا ہے اس کا نام بدل دیا گیا ہو یا اسے ختم کر دیا گیا ہو۔ آپ کے محفوظ جوابات اور نتائج محفوظ ہیں۔';

  @override
  String get assessFirstResult => 'اس جانچ کا آپ کا پہلا نتیجہ۔';

  @override
  String assessLastTime(String date, String band) {
    return 'پچھلی بار، $date: $band۔';
  }

  @override
  String get assessHistoryLink => 'تاریخچہ';

  @override
  String get assessConsentScreening =>
      'مجھے معلوم ہے کہ یہ اسکریننگ ہے، تشخیص نہیں';

  @override
  String get assessConsentRequired => 'جاری رکھنے کے لیے ضروری';

  @override
  String get assessConsentProcess =>
      'میرا نتیجہ دکھانے کے لیے میرے جوابات پر کارروائی کریں';

  @override
  String assessConsentShare(String name) {
    return 'یہ نتیجہ $name کے ساتھ شیئر کریں';
  }

  @override
  String get assessConsentShareDetail => 'اختیاری · آپ کی اگلی مشاورت سے پہلے';

  @override
  String get assessScreeningEyebrow => 'اسکریننگ';

  @override
  String assessAboutMinutes(int minutes) {
    return 'تقریباً $minutes منٹ';
  }

  @override
  String get assessSkipAnyQuestion => 'کوئی بھی سوال چھوڑ سکتے ہیں';

  @override
  String get assessBoundaryNote =>
      'اسکریننگ کا نتیجہ تشخیص نہیں ہے۔ صرف ایک مستند ماہر ہی تشخیص کر سکتا ہے یا علاج تجویز کر سکتا ہے۔';

  @override
  String get assessExpectPrivate =>
      'صرف آپ کے لیے۔ جب تک آپ نتیجہ شیئر نہ کریں، کوئی آپ کے جوابات نہیں دیکھتا۔';

  @override
  String get assessExpectPause =>
      'کسی بھی وقت رک سکتے ہیں۔ جوابات کسی بھی ڈیوائس پر 7 دن تک محفوظ رہتے ہیں۔';

  @override
  String get assessExpectOnScreen =>
      'آپ کا نتیجہ اسکرین پر دکھائی دیتا ہے، کبھی نوٹیفکیشن میں نہیں۔';

  @override
  String get assessBeforeYouStart => 'شروع کرنے سے پہلے';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title۔ $detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return 'سوالات $code سے لیے گئے ہیں، لائسنس کے تحت استعمال ہوتے ہیں اور ہماری کلینیکل ٹیم نے ان کا جائزہ لیا ہے۔';
  }

  @override
  String get assessSourceOwn =>
      'سوالات Mettafy کی کلینیکل ٹیم نے آسان زبان میں لکھے ہیں۔';

  @override
  String get assessStartCheck => 'جانچ شروع کریں';

  @override
  String get assessTickToContinue =>
      'جاری رکھنے کے لیے پہلے دو خانوں پر نشان لگائیں۔';

  @override
  String get assessHistoryNote =>
      'نتائج کا موازنہ صرف اسی جانچ کے آپ کے اپنے پچھلے نتائج سے کیا جاتا ہے۔ آپ ان میں سے کوئی بھی حذف کر سکتے ہیں۔';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · ورژن $version';
  }

  @override
  String get assessDeleteTitle => 'یہ نتیجہ حذف کریں؟';

  @override
  String assessDeleteBody(String check, String date) {
    return '$date کی آپ کی $check آپ کے تاریخچے اور آپ کی شیئر کی گئی ہر چیز سے ہٹا دی جائے گی۔ اسے واپس نہیں لایا جا سکتا۔';
  }

  @override
  String get assessKeepIt => 'رہنے دیں';

  @override
  String get assessDelete => 'حذف کریں';

  @override
  String get assessResultDeleted => 'نتیجہ حذف ہو گیا';

  @override
  String get assessFilterAll => 'سب';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check، $date، $badge۔ حذف کرنے کے لیے دیر تک دبائیں۔';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return '$date کی $check حذف کریں';
  }

  @override
  String get assessNoResultsTitle => 'ابھی کوئی نتیجہ نہیں';

  @override
  String get assessNoResultsBody =>
      'آپ کی پہلی جانچ کے بعد نتائج یہاں دکھائی دیں گے تاکہ آپ دیکھ سکیں کہ وقت کے ساتھ چیزیں کیسے بدلتی ہیں۔';

  @override
  String get assessTakeWellbeingCheck => 'بہبود کی جانچ کریں';

  @override
  String assessNoResultYetBody(String check) {
    return 'آپ کی پہلی $check کے بعد آپ کا نتیجہ یہاں دکھائی دے گا تاکہ آپ دیکھ سکیں کہ وقت کے ساتھ چیزیں کیسے بدلتی ہیں۔';
  }

  @override
  String assessTakeCheck(String check) {
    return '$check کریں';
  }

  @override
  String get assessNewerInProgress => 'ایک نئی جانچ جاری ہے';

  @override
  String assessQuestionOf(int number, int total) {
    return 'سوال $number از $total';
  }

  @override
  String get assessPause => 'روکیں';

  @override
  String assessQuestionAbout(String topic) {
    return 'موضوع: $topic';
  }

  @override
  String get assessAnswerGroup => 'جواب';

  @override
  String get assessSkipQuestion => 'یہ سوال چھوڑیں';

  @override
  String get assessWhyAsked => 'مجھ سے یہ کیوں پوچھا جا رہا ہے؟';

  @override
  String get assessPreviousQuestion => 'پچھلا سوال';

  @override
  String get assessPauseTitle => 'یہیں رکیں؟';

  @override
  String get assessPauseNothingSaved =>
      'ابھی کچھ محفوظ نہیں ہوا۔ آپ جب چاہیں شروع کر سکتے ہیں۔';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'آپ کے $count جوابات 7 دن تک محفوظ ہیں۔ آپ کسی بھی ڈیوائس پر سوال $question سے دوبارہ شروع کر سکتے ہیں۔',
      one:
          'آپ کا ایک جواب 7 دن تک محفوظ ہے۔ آپ کسی بھی ڈیوائس پر سوال $question سے دوبارہ شروع کر سکتے ہیں۔',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => 'جاری رکھیں';

  @override
  String get assessLeave => 'چھوڑ دیں';

  @override
  String get assessSaveAndExit => 'محفوظ کر کے باہر جائیں';

  @override
  String get assessDiscardAnswers => 'میرے جوابات مٹا دیں';

  @override
  String get assessExpiredTitle => 'رازداری کے لیے سائن آؤٹ کر دیا گیا';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'آپ کچھ دیر سے دور تھے۔ آپ کے $count جوابات محفوظ ہیں، اور آپ سیدھے سوال $question پر واپس آئیں گے۔',
      one:
          'آپ کچھ دیر سے دور تھے۔ آپ کا ایک جواب محفوظ ہے، اور آپ سیدھے سوال $question پر واپس آئیں گے۔',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => 'دوبارہ لاگ اِن کریں';

  @override
  String get assessNotNow => 'ابھی نہیں';

  @override
  String get assessSafetyTitle => 'ہمیں بتانے کا شکریہ';

  @override
  String get assessSafetyBody =>
      'آپ کے ایک جواب سے پتا چلتا ہے کہ آپ کو یہاں نہ ہونے، یا خود کو نقصان پہنچانے کے خیالات آئے ہیں۔ یہ بہت بھاری بوجھ ہے، اور آپ کو اسے اکیلے نہیں اٹھانا۔ کسی سے بات کرنا مدد کر سکتا ہے، ابھی۔';

  @override
  String get assessSafetyTalkNow => 'ابھی کسی سے بات کریں';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return 'مفت اور راز دارانہ · $crisisLine';
  }

  @override
  String get assessSafetyBookPro => 'کسی ماہر سے وقت لیں';

  @override
  String get assessSafetyDanger =>
      'اگر آپ فوری خطرے میں ہیں تو مقامی ایمرجنسی سروسز (112) سے رابطہ کریں۔';

  @override
  String get assessSafetyPrivacy =>
      'آپ کا جواب اسی جانچ کے ساتھ رہتا ہے تاکہ آپ کا نتیجہ صحیح اگلا قدم تجویز کر سکے۔ جب تک آپ نہ چاہیں، یہ شیئر نہیں ہوتا۔';

  @override
  String get assessSafetyGetSupport => 'ابھی مدد حاصل کریں';

  @override
  String get assessSafetyContinue => 'جانچ جاری رکھیں';

  @override
  String get assessProcessingLabel => 'آپ کا نتیجہ نکالا جا رہا ہے';

  @override
  String get assessProcessingOfflineTitle => 'آپ کے جوابات محفوظ ہیں';

  @override
  String get assessProcessingTitle => 'آپ کے جوابات دیکھے جا رہے ہیں';

  @override
  String get assessProcessingOfflineBody =>
      'آپ آف لائن ہیں۔ آن لائن ہوتے ہی ہم آپ کا نتیجہ نکال لیں گے۔ یہ یہاں دکھائی دے گا، کبھی نوٹیفکیشن میں نہیں۔';

  @override
  String get assessProcessingBody =>
      'چند سیکنڈ۔ آپ کا نتیجہ یہاں دکھائی دے گا، کبھی نوٹیفکیشن میں نہیں۔';

  @override
  String get assessTryAgain => 'دوبارہ کوشش کریں';

  @override
  String get assessShowResult => 'نتیجہ دکھائیں';

  @override
  String get assessPreviewTitle => 'جانچ کی حالتوں کا پیش منظر';

  @override
  String get assessPreviewTypical => 'نتیجہ · معمول کا درجہ';

  @override
  String get assessPreviewMild => 'نتیجہ · کچھ زیادہ';

  @override
  String get assessPreviewElevated => 'نتیجہ · زیادہ';

  @override
  String get assessPreviewIncomplete => 'نتیجہ · نامکمل';

  @override
  String get assessPreviewReview => 'نتیجہ · ماہر کا جائزہ';

  @override
  String get assessPreviewSafety => 'سوال · حفاظتی جواب';

  @override
  String get assessPreviewSafetyDetail => 'معاون درمیانی اسکرین';

  @override
  String get assessPreviewExpired => 'سوال · سیشن ختم';

  @override
  String get assessPreviewProcessing => 'کارروائی جاری';

  @override
  String get assessPreviewLocked => 'خصوصی اسکریننگ · مقفل';

  @override
  String get assessPreviewLockedDetail => 'اجازت نہیں ملی';

  @override
  String get assessCentreIntro =>
      'مختصر اسکریننگز جو بتاتی ہیں کہ آج آپ کہاں ہیں۔ یہ کبھی تشخیص نہیں ہوتیں۔';

  @override
  String get assessByArea => 'پہلو کے لحاظ سے';

  @override
  String get assessTitle => 'جانچ';

  @override
  String get assessHistoryTitle => 'جانچ کا تاریخچہ';

  @override
  String assessSavedToast(int question) {
    return 'محفوظ ہو گیا۔ کسی بھی وقت سوال $question سے جاری رکھیں۔';
  }

  @override
  String get assessLeaveTitle => 'محفوظ کیے بغیر چھوڑ دیں؟';

  @override
  String get assessLeaveBody =>
      'اس جانچ کے آپ کے جوابات مٹ جائیں گے۔ انہیں واپس نہیں لایا جا سکتا۔';

  @override
  String get assessDiscardAndLeave => 'مٹا کر چھوڑ دیں';

  @override
  String assessSignedInToast(int question) {
    return 'سائن اِن ہو گیا۔ آپ سوال $question پر واپس آ گئے ہیں۔';
  }

  @override
  String get assessSeeMyResult => 'میرا نتیجہ دیکھیں';

  @override
  String get assessNext => 'اگلا';

  @override
  String get assessByAreaHeader => 'پہلو کے لحاظ سے';

  @override
  String get assessAssessments => 'جانچیں';

  @override
  String get assessLatestResults => 'تازہ ترین نتائج';

  @override
  String get assessSeeAll => 'سب دیکھیں';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check، $date، $badge';
  }

  @override
  String get assessBoundaryTitle => 'اسکریننگ، تشخیص نہیں';

  @override
  String get assessBoundaryScoring =>
      'نتائج مقررہ اور آزمودہ اسکورنگ اصولوں سے نکالے جاتے ہیں، AI سے کبھی نہیں، اور ان کا موازنہ صرف آپ کے اپنے پچھلے نتائج سے ہوتا ہے۔';

  @override
  String get assessFocusedScreenings => 'خصوصی اسکریننگز';

  @override
  String get assessAfterFirstConversation => 'پہلی بات چیت کے بعد';

  @override
  String get assessTakeItAgain => 'دوبارہ کریں';

  @override
  String get assessHistoryVersionsNote =>
      'اسکریننگ کا نتیجہ، تشخیص نہیں۔ ورژن بتاتے ہیں کہ کون سے منظور شدہ الفاظ اور اسکورنگ استعمال ہوئے۔';

  @override
  String get assessResultCrumb => 'نتیجہ';

  @override
  String assessResultEyebrow(String date) {
    return 'اسکریننگ کا نتیجہ · $date';
  }

  @override
  String get assessResultFooter =>
      'Mettafy بہبود میں مدد دیتا ہے۔ یہ تشخیص نہیں کرتا۔';

  @override
  String get assessMeansTitle => 'اس کا مطلب کیا ہے';

  @override
  String get assessMeans1 =>
      'یہ جانچ کرنے والے زیادہ تر لوگوں کے مقابلے میں آپ کے جوابات کہاں ہیں۔';

  @override
  String assessMeans2(String when) {
    return '$when میں حالات کیسے رہے۔';
  }

  @override
  String get assessMeans3 =>
      'یہ چننے کے لیے ایک نقطۂ آغاز کہ کیا مدد کر سکتا ہے۔';

  @override
  String get assessNotMeansTitle => 'اس کا مطلب کیا نہیں ہے';

  @override
  String get assessNotMeans1 =>
      'یہ تشخیص نہیں ہے۔ صرف ایک مستند ماہر ہی تشخیص کر سکتا ہے۔';

  @override
  String get assessNotMeans2 =>
      'یہ نہیں بتا سکتا کہ آپ ایسا کیوں محسوس کرتے ہیں۔';

  @override
  String get assessNotMeans3 =>
      'یہ مستقل نہیں ہے۔ نتائج اکثر بدل جاتے ہیں، اور آپ اسے دوبارہ کر سکتے ہیں۔';

  @override
  String get assessShareCardBody =>
      'تاکہ آپ کو شروع سے سب کچھ نہ بتانا پڑے۔ صرف آپ کی رضامندی سے، اور آپ کسی بھی وقت بند کر سکتے ہیں۔';

  @override
  String assessChangeBetter(String date) {
    return '$date کے مقابلے میں بہتر: یہ تبدیلی اہم ہونے کے لیے کافی بڑی ہے۔';
  }

  @override
  String assessChangeWorse(String date) {
    return '$date کے مقابلے میں مشکل: یہ تبدیلی اہم ہونے کے لیے کافی بڑی ہے۔';
  }

  @override
  String assessChangeSame(String date) {
    return '$date جیسا ہی۔ چھوٹے اتار چڑھاؤ معمول کی بات ہیں۔';
  }

  @override
  String assessRecheckOn(String date) {
    return 'دوبارہ جانچ کا اچھا وقت: $date۔';
  }

  @override
  String get assessSuggestStart =>
      'تجویز کیا گیا کیونکہ یہ دیکھنے کا سب سے تیز طریقہ ہے کہ کہاں سے شروع کریں۔';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return 'تجویز کیا گیا کیونکہ $date کی آپ کی فلاح و بہبود کی جانچ میں $area نمایاں رہا۔';
  }

  @override
  String assessSuggestRecheck(String date) {
    return 'تجویز کیا گیا کیونکہ $date کی جانچ کے بعد یہ دیکھنے کا وقت ہے کہ حالات کیسے بدلے ہیں۔';
  }

  @override
  String get assessInsDailyLifeTopic =>
      'ان مسائل نے کام، گھریلو زندگی یا دوسروں کے ساتھ نبھانے کو کتنا مشکل بنایا ہے';

  @override
  String get assessHowDailyLife => 'روزمرہ زندگی پر اثر';

  @override
  String get assessTrendTitle => 'وقت کے ساتھ آپ کے نتائج';

  @override
  String get assessTrendHigherBetter => 'زیادہ ہونا بہتر ہے۔';

  @override
  String get assessTrendHigherHarder => 'زیادہ کا مطلب ہے کہ وقت مشکل رہا ہے۔';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return '$from سے $to تک $count نتائج۔ تازہ ترین: $value۔';
  }

  @override
  String get assessScaleDifficultyNotAtAll => 'Not difficult at all';

  @override
  String get assessScaleDifficultySomewhat => 'Somewhat difficult';

  @override
  String get assessScaleDifficultyVery => 'Very difficult';

  @override
  String get assessScaleDifficultyExtremely => 'Extremely difficult';

  @override
  String get billPayOnWeb => 'فی الحال ویب پر ادائیگی کریں۔';

  @override
  String get billCheckoutLoadFailed =>
      'Razorpay کا چیک آؤٹ لوڈ نہیں ہو سکا۔ اپنا کنکشن دیکھیں اور دوبارہ کوشش کریں۔';

  @override
  String get billCrisisAlwaysFree => 'بحران میں مدد ہمیشہ مفت ہے۔';

  @override
  String get billFewerThan20 => '20 سے کم';

  @override
  String get billDemoPaymentLabel => 'ڈیمو ادائیگی — کوئی رقم نہیں کٹے گی';

  @override
  String billDemoBody(String amount) {
    return 'ادائیگیاں ڈیمو موڈ میں ہیں، اس لیے کچھ بھی چارج نہیں ہوگا۔ چنیں کہ $amount کی یہ ادائیگی کیسے مکمل ہو۔';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return 'ادائیگیاں ڈیمو موڈ میں ہیں، اس لیے کچھ بھی چارج نہیں ہوگا۔ چنیں کہ $description کے لیے $amount کی یہ ادائیگی کیسے مکمل ہو۔';
  }

  @override
  String get billDemoSucceeds => 'ادائیگی کامیاب';

  @override
  String get billDemoPending => 'ادائیگی کی تصدیق ابھی باقی ہے';

  @override
  String get billDemoFails => 'ادائیگی ناکام';

  @override
  String get billWelcomePro => 'Mettafy Pro میں خوش آمدید۔ شکریہ۔';

  @override
  String get billPendingTitle => 'ادائیگی کی تصدیق ہو رہی ہے';

  @override
  String get billPendingBody =>
      'اس میں ایک منٹ تک لگ سکتا ہے۔ ادائیگی کی تصدیق ہوتے ہی آپ کا پلان شروع ہو جائے گا۔ اگر آپ کے اکاؤنٹ سے رقم کٹ گئی ہے اور ایک گھنٹے میں کچھ نہیں بدلتا، تو وہ خود بخود واپس آ جائے گی۔';

  @override
  String get billLater => 'بعد میں';

  @override
  String get billCheckAgain => 'دوبارہ دیکھیں';

  @override
  String get billPaymentFailed =>
      'ادائیگی نہیں ہو سکی۔ آپ سے کوئی رقم نہیں لی گئی۔';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle => 'طویل مدتی جائزے Mettafy Pro کے ساتھ ملتے ہیں';

  @override
  String get billUpgradeBody =>
      '3 ماہ کا منظر اور سہ ماہی رپورٹ Mettafy Pro کے ساتھ ملتے ہیں۔ ہفتہ اور مہینہ مفت رہتے ہیں۔';

  @override
  String get billUpgradeBack => 'پچھلا مہینہ دکھائیں';

  @override
  String get billSeeMettafyPro => 'Mettafy Pro دیکھیں';

  @override
  String billSaveWithPro(String amount) {
    return 'Pro کے ساتھ $amount بچائیں';
  }

  @override
  String billPlanCardPro(int pct) {
    return 'ہر مشاورت پر $pct% چھوٹ';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return 'ہر مشاورت پر $pct% چھوٹ · $date تک ادا شدہ';
  }

  @override
  String get billGetMettafyPro => 'Mettafy Pro حاصل کریں';

  @override
  String billPlanCardFree(int pct) {
    return 'مشاورت پر $pct% چھوٹ اور 3 ماہ کے جائزے';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return 'مشاورت پر $pct% چھوٹ اور 3 ماہ کے جائزے · $price/ماہ سے';
  }

  @override
  String billConsultNote(int pct) {
    return 'Pro ممبران ہر مشاورت پر $pct% بچاتے ہیں۔';
  }

  @override
  String get billSeePro => 'Pro دیکھیں';

  @override
  String billSavingsNote(String amount) {
    return 'Pro کے ساتھ آپ اس سال اپنی مشاورتوں پر $amount بچا لیتے۔';
  }

  @override
  String get billOfferOptedOut =>
      'ہم آپ کو دوبارہ آفرز نہیں دکھائیں گے۔ Pro ہمیشہ ترتیبات ← سبسکرپشن میں موجود ہے۔';

  @override
  String billOfferTitle(int pct) {
    return 'ہر مشاورت پر $pct% بچائیں';
  }

  @override
  String billOfferBody(int pct) {
    return 'Mettafy Pro ہر بکنگ پر $pct% چھوٹ دیتا ہے اور 3 ماہ کے جائزے کھول دیتا ہے۔ آپ کے ماہر کو پھر بھی ان کی پوری فیس ملتی ہے۔';
  }

  @override
  String get billMonthly => 'ماہانہ';

  @override
  String get billAnnual => 'سالانہ';

  @override
  String billPriceMonth(String price) {
    return '$price ماہانہ';
  }

  @override
  String billPriceYear(String price) {
    return '$price سالانہ';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return '$price سالانہ · $monthly/ماہ';
  }

  @override
  String billSavePercent(int pct) {
    return '$pct% بچائیں';
  }

  @override
  String get billGetPro => 'Pro حاصل کریں';

  @override
  String get billNotNow => 'ابھی نہیں';

  @override
  String get billDontShowOffers => 'آفرز نہ دکھائیں';

  @override
  String get billCrisisFreeAnyPlan =>
      'بحران میں مدد ہمیشہ مفت ہے، کسی بھی پلان پر۔';

  @override
  String get billWhatProAdds => 'What Pro adds';

  @override
  String get billWhatProAddsSub =>
      'Everything on the free plan stays free. Pro adds deeper tools for the weeks you want to do more.';

  @override
  String get billBenefitAssessTitle => 'In-depth assessments';

  @override
  String get billBenefitAssessBody =>
      'The in-depth version of each guided check and the full picture, which adds short games and an optional speaking or video step, with a longer report you can compare over time.';

  @override
  String get billBenefitProgrammesTitle => 'Guided programmes';

  @override
  String get billBenefitProgrammesBody =>
      'Day-by-day programmes for sleep, a calmer mind and stress, a few minutes a day. Day 1 of each is free to try.';

  @override
  String get billBenefitLibraryTitle => 'The full practice library';

  @override
  String get billBenefitLibraryBody =>
      'Longer yoga flows, sleep stories and deeper meditations. Breathing, grounding and the shorter sessions stay free.';

  @override
  String billBenefitConsultTitle(int pct) {
    return '$pct% off consultations';
  }

  @override
  String get billBenefitConsultBody =>
      'On every session with a professional. Mettafy pays the difference from its own fee, so your professional still earns their full listed fee.';

  @override
  String get billBenefitInsightsTitle => 'Long-term insights';

  @override
  String get billBenefitInsightsBody =>
      'The 3-month view and quarterly report, so you can see what has changed over a season, not just a week.';

  @override
  String get billSheetAssessTitle =>
      'The in-depth version is part of Mettafy Pro';

  @override
  String get billSheetAssessBody =>
      'It adds more steps, such as short games, and a fuller report. The standard version stays free, and so do the mood and worry checks.';

  @override
  String get billSheetProgrammeTitle =>
      'The rest of this programme comes with Mettafy Pro';

  @override
  String get billSheetProgrammeBody =>
      'Day 1 is free so you can see whether it suits you. With Pro you carry on from where you are, at your own pace, and nothing you\'ve done is lost.';

  @override
  String get billSheetLibraryTitle => 'This session is part of Mettafy Pro';

  @override
  String get billSheetLibraryBody =>
      'Pro opens the longer yoga flows, sleep stories and deeper meditations. Breathing, grounding and the shorter sessions stay free.';

  @override
  String get billSheetAlsoInPro => 'Also in Pro';

  @override
  String billSheetFromPrice(String perMonth, String monthly) {
    return 'From $perMonth a month on the yearly plan, or $monthly month to month. Prepaid, no auto-renew.';
  }

  @override
  String get billSeeProPlans => 'See Pro plans';

  @override
  String get billAlwaysFreeNote =>
      'Crisis help, check-ins, breathing and grounding are always free.';

  @override
  String get billLockedDay => 'Comes with Pro';

  @override
  String get billProgrammeFreePreview =>
      'Day 1 is free. The rest of the programme comes with Mettafy Pro.';

  @override
  String get billContinueWithPro => 'Continue with Pro';

  @override
  String get billUnlockWithPro => 'Open with Pro';

  @override
  String get billInDepthPro => 'In depth is part of Pro';

  @override
  String get capQuestionToday => 'آج کا دن آپ کے لیے کیسا رہا؟';

  @override
  String get capQuestionLookingForward => 'کوئی ایک چیز جس کا آپ کو انتظار ہے؟';

  @override
  String get capVoiceCheckInTitle => 'آواز سے چیک اِن';

  @override
  String get capVideoConfirmTitle => 'ویڈیو بھی ریکارڈ کریں؟';

  @override
  String get capVideoConfirmBody =>
      'ویڈیو صرف اسی سیشن کے لیے استعمال ہوتی ہے اور اس سے کبھی جذبات کا تجزیہ نہیں کیا جاتا۔ پراسیس ہونے کے بعد اسے حذف کر دیا جاتا ہے، الّا یہ کہ آپ نے ریکارڈنگز رکھنے کا انتخاب کیا ہو۔ آپ کسی بھی وقت کیمرا بند کر سکتے ہیں۔';

  @override
  String get capVideoConfirmTurnOn => 'ویڈیو آن کریں';

  @override
  String get capNotNow => 'ابھی نہیں';

  @override
  String get capMicrophone => 'مائیکروفون';

  @override
  String get capMicrophoneHint => 'کچھ الفاظ بولیں';

  @override
  String get capMicGood => 'آپ کی آواز آ رہی ہے';

  @override
  String get capMicCheck => 'آواز بہت دھیمی ہے';

  @override
  String get capCamera => 'کیمرا';

  @override
  String get capCameraHint => 'اس چیک اِن کے لیے اختیاری';

  @override
  String get capCameraGood => 'کام کر رہا ہے';

  @override
  String get capCameraCheck => 'نہیں ملا';

  @override
  String get capQualityChecks => 'معیار کی جانچ';

  @override
  String get capCheckAgain => 'دوبارہ جانچیں';

  @override
  String get capQualityNote =>
      'پُرسکون کمرا اور یکساں روشنی مدد دیتی ہے۔ اس جانچ کے دوران کچھ ریکارڈ نہیں ہوتا، اور ان میں سے کوئی بھی چیز آپ کو آگے بڑھنے سے نہیں روکے گی۔';

  @override
  String get capStartWithVoice => 'آواز سے شروع کریں';

  @override
  String get capUseVideo => 'ویڈیو بھی استعمال کریں';

  @override
  String get capStepDeviceCheck => 'ڈیوائس کی جانچ';

  @override
  String get capDeviceCheckTitle => 'آئیے آپ کا مائیکروفون اور کیمرا جانچ لیں';

  @override
  String get capDiscardTitle => 'روک کر مٹا دیں؟';

  @override
  String get capDiscardBody =>
      'اس چیک اِن کی کوئی چیز محفوظ نہیں رکھی جائے گی۔ آپ جب چاہیں دوبارہ کوشش کر سکتے ہیں، یا سوالنامہ استعمال کر سکتے ہیں۔';

  @override
  String get capDiscardConfirm => 'روکیں اور مٹا دیں';

  @override
  String get capKeepRecording => 'ریکارڈنگ جاری رکھیں';

  @override
  String get capRecordingDiscarded => 'ریکارڈنگ مٹا دی گئی';

  @override
  String get capNoiseHint =>
      'تھوڑا شور ہے۔ جاری رکھیں، یا کسی پُرسکون جگہ چلے جائیں۔';

  @override
  String get capFramingHint =>
      'تھوڑا درمیان میں آ جائیں تاکہ آپ کا چہرہ خاکے کے اندر رہے۔';

  @override
  String get capCameraOff => 'کیمرا بند کر کے آواز سے جاری رکھیں';

  @override
  String get capStartAgain => 'دوبارہ شروع کریں';

  @override
  String get capFinishRecording => 'ریکارڈنگ ختم کریں';

  @override
  String get capFinishQuestion => 'یہ سوال ختم کریں';

  @override
  String get capResumeRecording => 'ریکارڈنگ دوبارہ شروع کریں';

  @override
  String get capPauseRecording => 'ریکارڈنگ روکیں';

  @override
  String capQuestionOf(int index, int total) {
    return 'سوال $index از $total';
  }

  @override
  String get capRecordingTime => 'ریکارڈنگ کا وقت';

  @override
  String get capCameraPreviewCaption =>
      'کیمرے کا پیش منظر۔ اپنا چہرہ خاکے کے اندر رکھیں';

  @override
  String get capTalkHint =>
      'تقریباً ایک منٹ بات کریں۔ کوئی جواب صحیح یا غلط نہیں۔';

  @override
  String get capProcessing => 'پراسیس ہو رہا ہے';

  @override
  String get capListeningBack => 'دوبارہ سن رہے ہیں';

  @override
  String get capProcessingKeep =>
      'تقریباً 20 سیکنڈ۔ آپ نے ریکارڈنگ رکھنے کا انتخاب کیا ہے، اس لیے یہ 7 دن تک رہے گی۔';

  @override
  String get capProcessingDelete =>
      'تقریباً 20 سیکنڈ۔ یہ مکمل ہوتے ہی آپ کی ریکارڈنگ حذف ہو جائے گی۔';

  @override
  String get capSaveFailed => 'ہم یہ چیک اِن محفوظ نہیں کر سکے';

  @override
  String get capSimulatedNote =>
      'اس ورژن میں ریکارڈنگ فرضی ہے: ابھی کوئی آواز یا ویڈیو آپ کی ڈیوائس سے باہر نہیں جاتی۔';

  @override
  String get capBackToAssessments => 'جانچ کی طرف واپس';

  @override
  String get capBadgeOptional => 'اختیاری';

  @override
  String get capBadgeExperimental => 'تجرباتی';

  @override
  String get capExplainLooksAtLead => 'یہ کیا دیکھتا ہے۔';

  @override
  String get capExplainLooksAtBody =>
      'آپ کی آواز کی رفتار، وقفے اور توانائی، جن کا موازنہ صرف آپ کی اپنی پچھلی ریکارڈنگز سے کیا جاتا ہے۔';

  @override
  String get capExplainNeverLead => 'یہ کبھی کیا نہیں کرتا۔';

  @override
  String get capExplainNeverBody =>
      'یہ آپ کے چہرے سے جذبات نہیں پڑھتا، اور کبھی کسی چیز کا امکان یا تشخیص نہیں بتاتا۔';

  @override
  String get capExplainRecordingLead => 'ریکارڈنگ کا کیا ہوتا ہے۔';

  @override
  String get capExplainRecordingBody =>
      'پراسیس ہوتے ہی اسے حذف کر دیا جاتا ہے، الّا یہ کہ آپ اسے رکھنے کا انتخاب کریں۔';

  @override
  String get capConsentVoice => 'اس چیک اِن کے لیے میری آواز ریکارڈ کریں';

  @override
  String get capConsentVoiceHint => 'جاری رکھنے کے لیے ضروری';

  @override
  String get capConsentVideo => 'ویڈیو بھی ریکارڈ کریں';

  @override
  String get capConsentVideoHint =>
      'اختیاری۔ صرف سیشن کے لیے استعمال ہوتی ہے، کبھی جذبات کا تجزیہ نہیں ہوتا۔';

  @override
  String get capConsentKeep => 'بعد میں ریکارڈنگ رکھیں';

  @override
  String get capConsentKeepOn =>
      'آن: 7 دن تک رکھی جائے گی، پھر حذف۔ آپ اسے کبھی بھی پہلے حذف کر سکتے ہیں۔';

  @override
  String get capConsentKeepOff => 'آف: پراسیس ہوتے ہی حذف';

  @override
  String capConsentShare(String name) {
    return 'خلاصہ $name کے ساتھ شیئر کریں';
  }

  @override
  String get capConsentShareGeneric => 'خلاصہ اپنے ماہر کے ساتھ شیئر کریں';

  @override
  String get capConsentShareOn => 'آن: وہ خلاصہ دیکھتے ہیں، ریکارڈنگ کبھی نہیں';

  @override
  String get capConsentShareOff => 'آف: صرف آپ اسے دیکھ سکتے ہیں';

  @override
  String capNotSaved(String error) {
    return 'محفوظ نہیں ہوا: $error';
  }

  @override
  String get capPrivacyNote =>
      'ریکارڈنگز خفیہ (encrypted) رکھی جاتی ہیں، کبھی اشتہارات کے لیے استعمال نہیں ہوتیں، اور جب تک آپ خود آن نہ کریں، کسی ماہر کے ساتھ شیئر نہیں کی جاتیں۔';

  @override
  String capStepTitle(int step, int total, String label) {
    return 'مرحلہ $step از $total · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return 'مرحلہ $step از $total';
  }

  @override
  String get capChecking => 'جانچ ہو رہی ہے…';

  @override
  String get capCameraPreview => 'کیمرے کا پیش منظر';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title: $status';
  }

  @override
  String get capLight => 'روشنی';

  @override
  String get capLightGood => 'چہرے پر یکساں روشنی';

  @override
  String get capLightFix =>
      'روشنی تھوڑی کم ہے۔ ہو سکے تو کھڑکی یا لیمپ کی طرف منہ کر لیں۔';

  @override
  String get capNoise => 'پس منظر کا شور';

  @override
  String get capNoiseGood => 'کافی خاموشی ہے';

  @override
  String get capNoiseFix =>
      'کچھ شور ہے۔ پُرسکون جگہ بہتر رہے گی، لیکن آپ جاری رکھ سکتے ہیں۔';

  @override
  String get capFraming => 'فریمنگ';

  @override
  String get capFramingGood => 'چہرہ خاکے کے اندر ہے';

  @override
  String get capFramingFix => 'تھوڑا درمیان میں آ جائیں۔';

  @override
  String capRecordingClock(String time) {
    return 'ریکارڈنگ · $time';
  }

  @override
  String capPausedClock(String time) {
    return 'رُکا ہوا · $time';
  }

  @override
  String get capDismiss => 'بند کریں';

  @override
  String get capLoadFailed => 'ہم یہ چیک اِن لوڈ نہیں کر سکے';

  @override
  String get capCheckConnection => 'اپنا کنکشن دیکھیں اور دوبارہ کوشش کریں۔';

  @override
  String get capEmptyTitle => 'ابھی کوئی چیک اِن نہیں';

  @override
  String get capEmptyBody =>
      'آواز سے چیک اِن اختیاری ہیں۔ جب آپ کوئی کریں گے تو اس کا خلاصہ یہاں نظر آئے گا۔';

  @override
  String get capEmptyAction => 'چیک اِن شروع کریں';

  @override
  String get capNoticedEyebrow => 'ہم نے کیا محسوس کیا';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label: $value۔ $explain';
  }

  @override
  String get capMeaningEyebrow => 'اس کا کیا مطلب ہو سکتا ہے';

  @override
  String get capCertaintyEyebrow => 'یہ کتنا یقینی ہے';

  @override
  String get capLimitsTitle => 'اس چیک اِن کی حدود';

  @override
  String get capLimitExperimental =>
      'تجرباتی ہے، اور طبی آلے کے طور پر اس کی تصدیق نہیں ہوئی۔';

  @override
  String get capLimitAffectedBy =>
      'پس منظر کے شور، زکام اور آپ کی بولی جانے والی زبان سے متاثر ہوتا ہے۔';

  @override
  String get capLimitNoScore =>
      'کبھی اسکور یا امکان کے طور پر نہیں دکھایا جاتا، اور کبھی اکیلے اس کی بنیاد پر کوئی نتیجہ تجویز نہیں کیا جاتا۔';

  @override
  String get capNotADiagnosis =>
      'یہ تشخیص نہیں ہے۔ صرف ایک مستند ماہر ہی تشخیص کر سکتا ہے یا علاج تجویز کر سکتا ہے۔';

  @override
  String get capTalkSemantics => 'اپنے AI ساتھی سے اس پر بات کریں';

  @override
  String get capAiCompanion => 'AI ساتھی';

  @override
  String get capTalkTitle => 'اس پر بات کریں';

  @override
  String get capTalkSubtitle => 'اپنے AI ساتھی کے ساتھ';

  @override
  String capRetentionNote(String note) {
    return '$note یہ خلاصہ تب تک رہے گا جب تک آپ اسے حذف نہ کریں۔';
  }

  @override
  String get capKeptTitle => 'ریکارڈنگ 7 دن کے لیے رکھی گئی';

  @override
  String get capKeptBodyAfter7Days =>
      'آپ نے اسے رکھنے کا انتخاب کیا۔ یہ 7 دن بعد خود بخود حذف ہو جائے گی۔';

  @override
  String capKeptBodyOn(String date) {
    return 'آپ نے اسے رکھنے کا انتخاب کیا۔ یہ $date کو خود بخود حذف ہو جائے گی۔';
  }

  @override
  String get capDeleteNow => 'ابھی حذف کریں';

  @override
  String get capDeleteRecordingTitle => 'ریکارڈنگ حذف کریں؟';

  @override
  String get capDeleteRecordingBody =>
      'خلاصہ رہے گا۔ آڈیو اور کوئی بھی ویڈیو فوراً ہٹا دی جائے گی۔';

  @override
  String get capDeleteRecordingConfirm => 'ریکارڈنگ حذف کریں';

  @override
  String get capRecordingDeleted => 'ریکارڈنگ حذف ہو گئی';

  @override
  String get capStopSharing => 'شیئر کرنا بند کریں';

  @override
  String get capShareWithPro => 'کسی ماہر کے ساتھ شیئر کریں';

  @override
  String get capSharingStopped => 'شیئرنگ بند ہو گئی';

  @override
  String get capSummaryShared =>
      'خلاصہ آپ کے ماہر کے ساتھ شیئر ہو گیا۔ ریکارڈنگ کبھی شیئر نہیں کی جاتی۔';

  @override
  String get capDeleteCheckIn => 'یہ چیک اِن حذف کریں';

  @override
  String get capDelete => 'حذف کریں';

  @override
  String get capDeleteCheckInTitle => 'یہ چیک اِن حذف کریں؟';

  @override
  String get capDeleteCheckInBody =>
      'خلاصہ آپ کے اکاؤنٹ سے فوراً اور ہمارے بیک اپ سے 30 دن کے اندر ہٹا دیا جائے گا۔ اسے واپس نہیں لایا جا سکتا۔';

  @override
  String get capDeletePermanently => 'ہمیشہ کے لیے حذف کریں';

  @override
  String get capKeepIt => 'رہنے دیں';

  @override
  String get capDeletedTitle => 'چیک اِن حذف ہو گیا';

  @override
  String get capDeletedBody =>
      'خلاصہ آپ کے اکاؤنٹ سے ہٹ گیا ہے، اور 30 دن کے اندر ہمارے بیک اپ سے بھی ہٹ جائے گا۔ باقی کچھ نہیں بدلتا: آپ کا معمول اور نتائج پہلے جیسے ہیں۔';

  @override
  String get capContinue => 'جاری رکھیں';

  @override
  String get capUseQuestionnaire => 'اس کے بجائے سوالنامہ استعمال کریں';

  @override
  String get capIntroTitle => 'آواز اور ویڈیو سے چیک اِن';

  @override
  String get capIntroBody =>
      'جوابات پر ٹیپ کرنے کے بجائے ایک منٹ بات کریں۔ کچھ لوگوں کو اپنا حال بول کر بتانا زیادہ آسان لگتا ہے۔';

  @override
  String get capStepConsent => 'رضامندی';

  @override
  String get capVoiceNeeded =>
      'اس چیک اِن کے لیے آواز کی ریکارڈنگ ضروری ہے۔ سوالنامہ بھی اتنا ہی اچھا کام کرتا ہے۔';

  @override
  String get capAgreeContinue => 'متفق ہوں، جاری رکھیں';

  @override
  String get capConsentTitle => 'کیا ریکارڈ ہو، یہ آپ طے کرتے ہیں';

  @override
  String get capConsentBody =>
      'صرف پہلا انتخاب ضروری ہے۔ ان میں سے کسی کو بھی بعد میں ترتیبات میں بدل سکتے ہیں۔';

  @override
  String get capHowItWorks => 'یہ کیسے کام کرتا ہے';

  @override
  String get capHowStep1 => 'جو ریکارڈ ہو، اس کے لیے رضامندی دیں';

  @override
  String get capHowStep2 => 'مائیکروفون اور کیمرے کی فوری جانچ';

  @override
  String get capHowStep3 =>
      'دو سوالوں کے جواب بول کر دیں، ہر ایک تقریباً ایک منٹ';

  @override
  String get capHowStep4 => 'مختصر خلاصہ پڑھیں، پھر اسے رکھیں یا حذف کریں';

  @override
  String get capAssessmentsLink => 'جانچ';

  @override
  String get capWhatNext => 'آگے کیا';

  @override
  String get careNoTimesSoon => 'جلد کوئی وقت دستیاب نہیں';

  @override
  String get careScopeCardPsychiatrist =>
      'جانچ، تشخیص اور دوا تجویز کر سکتے ہیں۔';

  @override
  String get careScopeCardClinical =>
      'جانچ اور سائیکوتھراپی۔ دوا تجویز نہیں کرتے۔';

  @override
  String get careScopeCardCounsellingPsych =>
      'زندگی کے دباؤ اور رشتوں کے لیے بات چیت پر مبنی تھراپی۔ دوا تجویز نہیں کرتے۔';

  @override
  String get careScopeCardCounsellor =>
      'سہارا دینے والی کاؤنسلنگ۔ نہ تشخیص کرتے ہیں نہ دوا تجویز کرتے ہیں۔';

  @override
  String get careExplainerPsychiatrist =>
      'ایک میڈیکل ڈاکٹر جو جانچ، تشخیص اور دوا تجویز کر سکتے ہیں، اور تھراپی بھی دے سکتے ہیں۔';

  @override
  String get careExplainerClinical =>
      'ایک ماہرِ نفسیات جو جانچ اور منظم نفسیاتی تھراپی، جیسے CBT، کی تربیت رکھتے ہیں۔ دوا تجویز نہیں کرتے۔';

  @override
  String get careExplainerCounsellingPsych =>
      'ایک ماہرِ نفسیات جو زندگی کے دباؤ، رشتوں، غم اور تبدیلیوں کے لیے بات چیت پر مبنی تھراپی دیتے ہیں۔ دوا تجویز نہیں کرتے، اور طبی جانچ کے لیے آگے ریفر کرتے ہیں۔';

  @override
  String get careExplainerCounsellor =>
      'بات کرنے کے لیے پُرسکون اور عملی جگہ دیتے ہیں۔ معالج نہیں ہیں: نہ تشخیص کرتے ہیں نہ دوا تجویز کرتے ہیں، اور طبی جانچ کی ضرورت ہو تو آگے ریفر کرتے ہیں۔';

  @override
  String get careCanDoPsychiatrist =>
      'جانچ، تشخیص اور دوا تجویز کرنا۔ تھراپی بھی دے سکتے ہیں۔';

  @override
  String get careCanDoClinical => 'جانچ اور منظم نفسیاتی تھراپی۔';

  @override
  String get careCanDoCounsellingPsych =>
      'زندگی کے دباؤ، رشتوں اور غم کے لیے بات چیت پر مبنی تھراپی۔';

  @override
  String get careCanDoCounsellor =>
      'آپ کی بات سننا، سہارا دینا اور معاملات سوچنے سمجھنے میں مدد کرنا۔';

  @override
  String get careCannotDoPsychiatrist =>
      'عموماً تھراپسٹ کے مقابلے میں کم اور مختصر فالو اپ ملاقاتیں ہوتی ہیں۔';

  @override
  String get careCannotDoClinical => 'دوا تجویز نہیں کرتے۔';

  @override
  String get careCannotDoCounsellingPsych =>
      'دوا تجویز نہیں کرتے۔ طبی جانچ کے لیے آگے ریفر کرتے ہیں۔';

  @override
  String get careCannotDoCounsellor =>
      'معالج نہیں ہیں۔ نہ تشخیص کرتے ہیں نہ دوا تجویز کرتے ہیں۔';

  @override
  String get careGoodWhenPsychiatrist =>
      'نیند، موڈ یا فکر روزمرہ زندگی پر اثر ڈال رہی ہو، یا آپ دوا کے بارے میں بات کرنا چاہتے ہوں۔';

  @override
  String get careGoodWhenClinical =>
      'آپ کئی سیشنز میں اپنے رجحانات سمجھنا اور نئی مہارتیں سیکھنا چاہتے ہوں۔';

  @override
  String get careGoodWhenCounsellingPsych =>
      'زندگی میں کچھ بوجھل لگ رہا ہو اور آپ بات کرنے کے لیے ایک منظم جگہ چاہتے ہوں۔';

  @override
  String get careGoodWhenCounsellor =>
      'آپ چاہتے ہوں کہ کوئی آپ کی بات سنے جب تک آپ سنبھل نہ جائیں۔';

  @override
  String get carePluralPsychiatrists => 'سائیکائٹرسٹ';

  @override
  String get carePluralClinical => 'کلینیکل سائیکولوجسٹ';

  @override
  String get carePluralCounsellingPsych => 'کاؤنسلنگ سائیکولوجسٹ';

  @override
  String get carePluralCounsellors => 'کاؤنسلر';

  @override
  String get careQualificationMdPsychiatry => 'MD (سائیکائٹری)';

  @override
  String get careVerifiedRecently => 'حال ہی میں';

  @override
  String careTimeRange(String start, String end) {
    return '$start سے $end';
  }

  @override
  String careDateTimeLong(String date, String time) {
    return '$date، $time';
  }

  @override
  String careDateTimeShort(String date, String time) {
    return '$date · $time';
  }

  @override
  String careDayTime(String day, String time) {
    return '$day $time';
  }

  @override
  String get careToday => 'آج';

  @override
  String get careTomorrow => 'کل';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن میں',
      one: '1 دن میں',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => '24 گھنٹے';

  @override
  String get careRefundPeriod => '5 سے 7 کاروباری دن';

  @override
  String get careWhenToday => 'آج';

  @override
  String get careWhenThisWeek => 'اس ہفتے';

  @override
  String get careWhenEvenings => 'شام';

  @override
  String get careWhenWeekends => 'ہفتے کا اختتام';

  @override
  String get careFeeAny => 'کوئی بھی فیس';

  @override
  String careFeeUpTo(String amount) {
    return '$amount تک';
  }

  @override
  String get careGenderWoman => 'خاتون';

  @override
  String get careGenderMan => 'مرد';

  @override
  String get careShareResultsLabel => 'میری اسکریننگ کے تازہ نتائج';

  @override
  String get careShareResultsDescription =>
      'مکمل جانچوں کے اسکور اور درجے۔ یہ اسکریننگ کے نتائج ہیں، تشخیص نہیں۔';

  @override
  String get careShareTrendsLabel => 'میرے چار ہفتوں کے رجحانات';

  @override
  String get careShareTrendsDescription =>
      'پچھلے 28 دنوں کا موڈ، نیند اور مشق۔';

  @override
  String get careShareAiSummaryLabel => 'AI ساتھی کا تیار کردہ خلاصہ';

  @override
  String get careShareAiSummaryDescription =>
      'ایک مختصر خلاصہ جو آپ پہلے پڑھ سکتے ہیں۔ بات چیت خود کبھی نہیں۔';

  @override
  String get careShareNothing => 'کچھ شیئر نہیں کیا گیا';

  @override
  String get careShareResultsShort => 'اسکریننگ کے تازہ نتائج';

  @override
  String get careShareTrendsShort => 'چار ہفتوں کے رجحانات';

  @override
  String get careShareAiSummaryShort => 'AI ساتھی کا خلاصہ';

  @override
  String get careListSeparator => '، ';

  @override
  String get careTabUpcoming => 'آنے والی';

  @override
  String get careTabPast => 'گزشتہ';

  @override
  String get careTabCancelled => 'منسوخ شدہ';

  @override
  String get careRatingHelpful => 'مفید';

  @override
  String get careRatingMixed => 'ملا جلا';

  @override
  String get careRatingNotHelpful => 'مفید نہیں';

  @override
  String careReviewWeekOf(String date) {
    return 'جائزہ · $date والا ہفتہ';
  }

  @override
  String get careYourProfessional => 'آپ کے ماہر';

  @override
  String get careProNotFoundTitle => 'ہمیں یہ ماہر نہیں مل سکے';

  @override
  String get careProNotFoundBody =>
      'ممکن ہے وہ اب نئی بکنگ نہ لے رہے ہوں۔ تلاش میں دکھائے گئے سب ماہرین تصدیق شدہ اور دستیاب ہیں۔';

  @override
  String get careFindAProfessional => 'ماہر تلاش کریں';

  @override
  String get careAppointmentsTitle => 'ملاقاتیں';

  @override
  String get careRemindersPrivacyNote =>
      'یاد دہانیاں آپ کی لاک اسکرین پر کبھی ماہر کا نام نہیں دکھاتیں۔';

  @override
  String get careAppointmentTitle => 'ملاقات';

  @override
  String get careAppointmentNotFoundTitle => 'ہمیں یہ ملاقات نہیں مل سکی';

  @override
  String get careAppointmentNotFoundBody =>
      'ممکن ہے اس کا وقت بدل دیا گیا ہو یا اسے ہٹا دیا گیا ہو۔';

  @override
  String get careAllAppointments => 'تمام ملاقاتیں';

  @override
  String get careBookingTitle => 'بکنگ';

  @override
  String get careBookingClosePending => 'بند کریں، بکنگ زیرِ التوا رہے گی';

  @override
  String get careBookingBackToReview => 'جائزے پر واپس';

  @override
  String get careViewAppointment => 'ملاقات دیکھیں';

  @override
  String get careBackToHome => 'ہوم پر واپس';

  @override
  String get careYourAppointments => 'آپ کی ملاقاتیں';

  @override
  String get careFilters => 'فلٹر';

  @override
  String careFiltersOn(int count) {
    return 'فلٹر، $count آن';
  }

  @override
  String get careNoMatches => 'کوئی نتیجہ نہیں';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تصدیق شدہ ماہرین',
      one: '1 تصدیق شدہ ماہر',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote =>
      'بکنگ سے پہلے Mettafy ہر ماہر کی رجسٹریشن کی جانچ کرتا ہے۔';

  @override
  String get careRemoveFromSaved => 'محفوظ فہرست سے ہٹائیں';

  @override
  String get careSaveProfile => 'پروفائل محفوظ کریں';

  @override
  String get careSavedToList => 'آپ کی فہرست میں محفوظ ہو گیا';

  @override
  String get careRemovedFromSaved => 'محفوظ فہرست سے ہٹا دیا گیا';

  @override
  String get careSeeAllAvailability => 'تمام دستیاب اوقات دیکھیں';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return 'آپ کا کیئر پلان، $name کا لکھا ہوا۔ $date کو اپ ڈیٹ ہوا';
  }

  @override
  String get careYourCarePlan => 'آپ کا کیئر پلان';

  @override
  String careWrittenByUpdated(String name, String date) {
    return '$name کا لکھا ہوا · $date کو اپ ڈیٹ ہوا';
  }

  @override
  String get careOfflineTitle => 'آپ آف لائن ہیں';

  @override
  String get careLoadFailedTitle => 'ہم اسے لوڈ نہیں کر سکے';

  @override
  String get careCheckConnection => 'اپنا کنکشن دیکھیں اور دوبارہ کوشش کریں۔';

  @override
  String get careAppointmentMissingTitle => 'ہمیں وہ ملاقات نہیں مل سکی';

  @override
  String get careAppointmentMissingBody =>
      'ممکن ہے وہ منسوخ ہو گئی ہو یا اس کا وقت بدل گیا ہو۔';

  @override
  String get careSearchHint => 'نام، زبان یا مسئلہ';

  @override
  String get careSearchLabel => 'نام، زبان یا مسئلے سے تلاش کریں';

  @override
  String get careTypeOfProfessional => 'ماہر کی قسم';

  @override
  String get careKindAll => 'سب';

  @override
  String get careClearFilters => 'فلٹر صاف کریں';

  @override
  String get careClear => 'صاف کریں';

  @override
  String get careCredentialsVerified => 'اسناد کی تصدیق شدہ';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name، $kind۔ $scope اگلا وقت: $next۔ $languages۔ $fee';
  }

  @override
  String careKindQualification(String kind, String qualification) {
    return '$kind · $qualification';
  }

  @override
  String careNextSlot(String time) {
    return 'اگلا: $time';
  }

  @override
  String get careKindGuideCardSemantics =>
      'طے نہیں کر پا رہے کس سے ملیں؟ ہر قسم کا ماہر کیا کر سکتا ہے اور کیا نہیں';

  @override
  String get careNotSureWhoToSee => 'طے نہیں کر پا رہے کس سے ملیں؟';

  @override
  String get careKindGuideCardBody =>
      'ہر قسم کا ماہر کیا کر سکتا ہے اور کیا نہیں';

  @override
  String get careKindGuideTitle => 'میرے لیے کون سا ماہر درست ہے؟';

  @override
  String get careKindGuideIntro =>
      'ان میں سے کوئی بھی ایک اچھا پہلا قدم ہے۔ اگر آپ کو یقین نہیں تو کاؤنسلر یا ماہرِ نفسیات فیصلہ کرنے میں مدد کر سکتے ہیں اور آگے ریفر کر سکتے ہیں۔';

  @override
  String get careClinician => 'معالج';

  @override
  String get careNotAClinician => 'معالج نہیں';

  @override
  String careSeeKind(String kinds) {
    return '$kinds دیکھیں';
  }

  @override
  String get careNeedHelpNowLead => 'ابھی مدد چاہیے؟ ';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return 'فوری مدد استعمال کریں، یا $crisisLine پر کال کریں۔ یہ مفت ہے اور ہمیشہ دستیاب ہے۔';
  }

  @override
  String get careFilterProfessional => 'ماہر';

  @override
  String get careFilterConsultationType => 'مشاورت کی قسم';

  @override
  String get careFilterLanguage => 'زبان';

  @override
  String get careFilterWhen => 'کب';

  @override
  String get careFilterFee => 'فی سیشن فیس';

  @override
  String get careFilterPreferToSee => 'مجھے ان سے ملنا بہتر لگے گا';

  @override
  String get careNoPreference => 'کوئی ترجیح نہیں';

  @override
  String get careClearAll => 'سب صاف کریں';

  @override
  String get careNoMatchesYet => 'ابھی کوئی نتیجہ نہیں';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ماہرین دکھائیں',
      one: '1 ماہر دکھائیں',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return '“$query” سے کچھ نہیں ملا۔ کوئی نام، زبان یا مسئلہ جیسے نیند آزمائیں۔';
  }

  @override
  String careNoResultsFilters(String filters) {
    return '$filters ایک ساتھ لگانے پر اس ہفتے کوئی نہیں ملا۔ کسی ایک فلٹر کو کھلا کرنے سے عموماً مدد ملتی ہے۔';
  }

  @override
  String get careNoResultsTitle => 'ان تمام فلٹرز پر کوئی پورا نہیں اترتا';

  @override
  String get careClearSearch => 'تلاش صاف کریں';

  @override
  String careRemoveFilter(String filter) {
    return '“$filter” ہٹائیں';
  }

  @override
  String get careClearAllFilters => 'تمام فلٹر صاف کریں';

  @override
  String careListAnd(String items, String last) {
    return '$items اور $last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جائزوں',
      one: '1 جائزے',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years سال',
      one: '1 سال',
    );
    return '$_temp0 سے $rating · $_temp1 کا تجربہ';
  }

  @override
  String careWhatKindDoes(String kind) {
    return '$kind کیا کرتے ہیں';
  }

  @override
  String get careCompareKinds => 'ماہرین کی اقسام کا موازنہ کریں';

  @override
  String get careCredentials => 'اسناد';

  @override
  String get careQualification => 'تعلیمی قابلیت';

  @override
  String get careRegistration => 'رجسٹریشن';

  @override
  String get careVerifiedByMettafy => 'Mettafy سے تصدیق شدہ';

  @override
  String get careExperience => 'تجربہ';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سال',
      one: '1 سال',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => 'زبانیں';

  @override
  String get careBasedIn => 'مقام';

  @override
  String careBasedInValue(String city) {
    return '$city · پورے انڈیا میں آن لائن ملتے ہیں';
  }

  @override
  String get careConsultations => 'مشاورتیں';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · $minutes منٹ';
  }

  @override
  String careFreeCancelBefore(String window) {
    return 'شروع ہونے سے $window پہلے تک منسوخ کرنا یا وقت بدلنا مفت ہے۔';
  }

  @override
  String get careAbout => 'تعارف';

  @override
  String get careNextAvailable => 'اگلا دستیاب وقت';

  @override
  String get careNoOpenTimesThreeWeeks =>
      'اگلے تین ہفتوں میں کوئی خالی وقت نہیں۔';

  @override
  String get careWhatPeopleSay => 'لوگ کیا کہتے ہیں';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جائزوں',
      one: '1 جائزے',
    );
    return '$_temp0 کی بنیاد پر 5 میں سے $rating ریٹنگ';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote =>
      'جائزے ان لوگوں کے ہیں جنہوں نے سیشن مکمل کیا۔ نام کبھی نہیں دکھائے جاتے۔';

  @override
  String careQuoted(String text) {
    return '“$text”';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return 'بکنگ · $total میں سے مرحلہ $step';
  }

  @override
  String careStepOf(int step, int total) {
    return '$total میں سے مرحلہ $step';
  }

  @override
  String get careMorning => 'صبح';

  @override
  String get careAfternoon => 'دوپہر';

  @override
  String get careEvening => 'شام';

  @override
  String get carePreviousWeek => 'پچھلا ہفتہ';

  @override
  String get careNextWeek => 'اگلا ہفتہ';

  @override
  String get careDotMeansOpen => 'نقطے کا مطلب ہے کہ اس دن خالی اوقات ہیں۔';

  @override
  String careSlotJustBooked(String time) {
    return '$time کا وقت ابھی ابھی کسی اور نے بُک کر لیا';
  }

  @override
  String get careSlotJustBookedBody =>
      'آپ سے کوئی رقم نہیں لی گئی۔ نیچے سے کوئی اور وقت چنیں۔';

  @override
  String get careDismiss => 'بند کریں';

  @override
  String get careThatDidntWork => 'یہ نہیں ہو سکا';

  @override
  String careNoTimesLeftOn(String weekday) {
    return '$weekday کو کوئی وقت باقی نہیں';
  }

  @override
  String get carePickDayWithDot => 'نقطے والا دن چنیں، یا اگلا ہفتہ دیکھیں۔';

  @override
  String get careTimesInIst =>
      'اوقات آپ کے ٹائم زون، انڈین اسٹینڈرڈ ٹائم میں دکھائے گئے ہیں۔';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time، بُک ہو چکا';
  }

  @override
  String get careShareBeforeSession => 'سیشن سے پہلے شیئر کریں';

  @override
  String careShareConsentNote(String name) {
    return 'آپ طے کرتے ہیں کہ $name کیا دیکھ سکیں، اور آپ کسی بھی وقت شیئر کرنا بند کر سکتے ہیں۔ Mettafy سے اس کے علاوہ کچھ شیئر نہیں ہوتا۔';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => 'مشاورت کی فیس';

  @override
  String get careProSaving => 'Pro بچت';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => 'ٹیکس اور چارجز';

  @override
  String get careIncluded => 'شامل ہیں';

  @override
  String get careYouPay => 'آپ ادا کریں گے';

  @override
  String get careProSavingNote =>
      'بچت کا خرچ Mettafy اٹھاتا ہے: آپ کے ماہر کو پوری فیس ملتی ہے۔';

  @override
  String get carePaymentPending => 'ادائیگی زیرِ التوا';

  @override
  String get careStatusCancelled => 'منسوخ';

  @override
  String get careStatusCompleted => 'مکمل';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · $minutes منٹ · $name';
  }

  @override
  String get careCheckPayment => 'ادائیگی چیک کریں';

  @override
  String get careJoinNow => 'ابھی شامل ہوں';

  @override
  String careJoinOpensBefore(int minutes) {
    return 'شامل ہونے کا آپشن $minutes منٹ پہلے کھلے گا';
  }

  @override
  String get careDetails => 'تفصیلات';

  @override
  String get careBookAgain => 'دوبارہ بُک کریں';

  @override
  String get careGiveFeedback => 'رائے دیں';

  @override
  String get careBookAnotherTime => 'کوئی اور وقت بُک کریں';

  @override
  String get careEmptyUpcomingTitle => 'ابھی کچھ بُک نہیں';

  @override
  String get careEmptyUpcomingBody =>
      'جب آپ مشاورت بُک کریں گے تو وہ یہاں نظر آئے گی، اور شروع ہونے سے پہلے یاد دہانی ملے گی۔';

  @override
  String get careEmptyPastTitle => 'کوئی گزشتہ مشاورت نہیں';

  @override
  String get careEmptyPastBody => 'آپ کے ہو چکے سیشن یہاں دکھائے جائیں گے۔';

  @override
  String get careEmptyCancelledTitle => 'کچھ منسوخ نہیں ہوا';

  @override
  String get careEmptyCancelledBody =>
      'منسوخ شدہ ملاقاتیں اور ان کے ریفنڈ یہاں نظر آتے ہیں۔';

  @override
  String get careChooseTimeToContinue => 'جاری رکھنے کے لیے وقت چنیں';

  @override
  String get careConfirmNewTime => 'نئے وقت کی تصدیق کریں';

  @override
  String carePayAndConfirm(String amount) {
    return '$amount ادا کریں اور تصدیق کریں';
  }

  @override
  String get careContinue => 'جاری رکھیں';

  @override
  String get carePayOnWeb => 'فی الحال ویب پر ادائیگی کریں۔';

  @override
  String get carePaymentsUnavailable =>
      'ادائیگیاں اس وقت دستیاب نہیں۔ کوئی رقم نہیں لی گئی۔';

  @override
  String careMoveAppointmentWith(String name) {
    return '$name کے ساتھ اپنی ملاقات کا وقت بدلیں';
  }

  @override
  String careChooseTimeWith(String name) {
    return '$name کے ساتھ وقت چنیں';
  }

  @override
  String careCurrently(String when) {
    return 'فی الحال $when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return 'شروع ہونے سے $window پہلے تک وقت بدلنا مفت ہے۔';
  }

  @override
  String careWhatShouldSee(String name) {
    return 'آپ $name کو کیا دکھانا چاہیں گے؟';
  }

  @override
  String careShareStepIntro(String name) {
    return '$name صرف وہی دیکھ سکیں گے جو آپ یہاں آن کریں، اور صرف اسی مشاورت کے لیے۔ شیئر کرنا اختیاری ہے؛ سیشن دونوں صورتوں میں ہو گا۔';
  }

  @override
  String get careNeverShared => 'کبھی شیئر نہیں ہوتا';

  @override
  String get careNeverSharedAi => 'AI ساتھی کے ساتھ آپ کی بات چیت';

  @override
  String get careNeverSharedJournal => 'ڈائری کے اندراجات اور وائس ریکارڈنگز';

  @override
  String get careNeverSharedOther => 'دوسری ملاقاتوں سے کچھ بھی';

  @override
  String get careNoteLabel => 'کسی بات پر گفتگو کرنا چاہیں گے؟ (اختیاری)';

  @override
  String get careNoteHint =>
      'مثلاً: ایک ڈیڈ لائن کے بعد سے نیند مشکل ہو گئی ہے';

  @override
  String get careNoteHelper =>
      'صرف آپ کے لیے۔ آپ کی ملاقات پر دکھایا جاتا ہے تاکہ آپ کو یاد رہے۔';

  @override
  String get careCheckNewTime => 'نیا وقت دیکھ لیں';

  @override
  String get careReviewAndPay => 'جائزہ لیں اور ادائیگی کریں';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · $minutes منٹ';
  }

  @override
  String careMovingFrom(String when) {
    return '$when سے منتقل';
  }

  @override
  String careSharingWith(String name) {
    return '$name کے ساتھ شیئرنگ';
  }

  @override
  String get careChange => 'بدلیں';

  @override
  String careProEndsBeforeSession(String date) {
    return 'آپ کا Pro پلان $date کو، اس سیشن سے پہلے ختم ہو جائے گا۔ رعایت اس لیے لاگو ہے کہ آپ ابھی ادائیگی کر رہے ہیں۔';
  }

  @override
  String get carePayWith => 'ادائیگی کا طریقہ';

  @override
  String get careRazorpayCheckout => 'Razorpay محفوظ چیک آؤٹ';

  @override
  String get carePayDemoNote =>
      'ادائیگیاں ڈیمو موڈ میں ہیں۔ آپ طے کرتے ہیں کہ ادائیگی کیسے ختم ہو؛ کوئی رقم نہیں لی جاتی۔';

  @override
  String get carePayWebOnlyNote =>
      'فی الحال ویب پر ادائیگی کریں۔ Razorpay چیک آؤٹ Mettafy کے براؤزر ورژن میں کھلتا ہے۔';

  @override
  String get carePayRazorpayNote =>
      'کارڈ، UPI، نیٹ بینکنگ یا والیٹ۔ ادائیگی کی تفصیلات آپ Razorpay پر درج کرتے ہیں، Mettafy میں کبھی نہیں۔';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return 'ادائیگی کے دوران آپ کا وقت $minutes منٹ کے لیے محفوظ رکھا گیا ہے۔';
  }

  @override
  String get careAddedToCalendar =>
      'آپ کے کیلنڈر میں شامل ہو گیا۔ ایونٹ کا عنوان صرف “ملاقات” ہے۔';

  @override
  String get careTryAnotherMethod => 'کوئی اور طریقہ آزمائیں';

  @override
  String get careTryAgain => 'دوبارہ کوشش کریں';

  @override
  String get carePaymentFailedTitle => 'ادائیگی نہیں ہو سکی';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return 'آپ سے کوئی رقم نہیں لی گئی۔ $name کے ساتھ آپ کا وقت مزید $minutes منٹ کے لیے محفوظ ہے۔';
  }

  @override
  String get carePaymentConfirmingTitle => 'ادائیگی کی تصدیق ہو رہی ہے';

  @override
  String get carePaymentConfirmingBody =>
      'اس میں ایک منٹ تک لگ سکتا ہے۔ براہِ کرم یہ اسکرین کھلی رکھیں؛ آپ کا وقت محفوظ رکھا جا رہا ہے۔';

  @override
  String get careCheckStatus => 'صورتحال دیکھیں';

  @override
  String get careNeedHelpWithPayment => 'ادائیگی میں مدد چاہیے؟';

  @override
  String get careHelpWithPayment => 'ادائیگی میں مدد';

  @override
  String get careHelpWithPaymentBody =>
      'اگر آپ کے اکاؤنٹ سے رقم کٹ گئی ہے لیکن ایک گھنٹے میں بکنگ کی تصدیق نہیں ہوتی تو رقم خود بخود واپس ہو جاتی ہے۔ آپ ترتیبات سے سپورٹ کو بھی لکھ سکتے ہیں، ادائیگی کے وقت کے ساتھ۔';

  @override
  String careMovedTo(String weekday, String time) {
    return '$weekday، $time پر منتقل ہو گئی';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when۔ $name کو بتا دیا گیا ہے۔ آپ نے جو کچھ شیئر کرنا چنا تھا وہ ویسا ہی رہے گا۔';
  }

  @override
  String get careAddToCalendar => 'کیلنڈر میں شامل کریں';

  @override
  String get careYouAreBooked => 'آپ کی بکنگ ہو گئی';

  @override
  String get careBookedBody =>
      'ہم نے تفصیلات آپ کی ای میل پر بھیج دی ہیں۔ ملاقات کے بارے میں کچھ بھی آپ کی لاک اسکرین پر نظر نہیں آئے گا۔';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · $minutes منٹ';
  }

  @override
  String careSharingSummary(String items) {
    return 'شیئرنگ: $items';
  }

  @override
  String get careStatusConfirmed => 'تصدیق شدہ';

  @override
  String get carePaymentHeldBody =>
      'آپ کا وقت محفوظ رکھا جا رہا ہے۔ اس میں ایک منٹ تک لگ سکتا ہے؛ تصدیق ہوتے ہی ہم آپ کو بتا دیں گے۔';

  @override
  String get carePaymentReceived => 'ادائیگی موصول ہو گئی۔ آپ کی بکنگ ہو گئی۔';

  @override
  String get carePaymentStillConfirming =>
      'ابھی تصدیق ہو رہی ہے۔ ہم آپ کو بتا دیں گے۔';

  @override
  String careRangeMode(String range, String mode) {
    return '$range · $mode';
  }

  @override
  String careKindLanguages(String kind, String languages) {
    return '$kind · $languages';
  }

  @override
  String get careJoinAfterPayment => 'ادائیگی کی تصدیق کے بعد شامل ہو سکیں گے';

  @override
  String get careJoinConsultation => 'مشاورت میں شامل ہوں';

  @override
  String careJoinOpensAt(String time) {
    return '$time پر شامل ہونے کا آپشن کھلے گا';
  }

  @override
  String get careTestCameraMic => 'کیمرا اور مائیکروفون چیک کریں';

  @override
  String get careBeforeYouJoin => 'شامل ہونے سے پہلے';

  @override
  String get careNoteWhatToTalkAbout =>
      'لکھ لیں کہ آپ کس بارے میں بات کرنا چاہتے ہیں';

  @override
  String careYourNoteValue(String note) {
    return 'آپ کا نوٹ: $note';
  }

  @override
  String get careHowToPrepare => 'تیاری کیسے کریں';

  @override
  String get careReschedule => 'وقت بدلیں';

  @override
  String get careCancel => 'منسوخ کریں';

  @override
  String get careCancelAppointment => 'ملاقات منسوخ کریں';

  @override
  String careFreeCancelUntil(String when) {
    return '$when تک منسوخ کرنا یا وقت بدلنا مفت ہے۔ اس کے بعد فیس واپس نہیں ہوتی۔';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return 'شروع ہونے میں $window سے کم وقت باقی ہے، اس لیے منسوخ کرنے پر فیس واپس نہیں ہو گی۔ آپ پھر بھی ایک بار وقت بدل سکتے ہیں۔';
  }

  @override
  String get careLockScreenNote =>
      'اس ملاقات کے بارے میں کچھ بھی آپ کی لاک اسکرین پر نظر نہیں آتا۔ یاد دہانیوں میں صرف “آپ کی ایک ملاقات ہے” لکھا ہوتا ہے۔';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · $minutes منٹ';
  }

  @override
  String get careHowWasIt => 'کیسا رہا؟';

  @override
  String get careThanksForFeedback => 'آپ کی رائے کا شکریہ';

  @override
  String get careBookFollowUp => 'فالو اپ بُک کریں';

  @override
  String get careWhatYouShared => 'آپ نے کیا شیئر کیا';

  @override
  String get careNothingIsShared => 'کچھ شیئر نہیں ہو رہا';

  @override
  String careStillShared(String items) {
    return 'ابھی شیئر ہو رہا ہے: $items';
  }

  @override
  String get careStop => 'روکیں';

  @override
  String careNoLongerSees(String name) {
    return '$name اب وہ نہیں دیکھ سکتے جو آپ نے شیئر کیا تھا۔';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return '$name کی طرف سے آپ کا کیئر پلان';
  }

  @override
  String get careCancelledTitle => 'آپ کی ملاقات منسوخ ہو گئی';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$when، $name کے ساتھ۔ آپ کا $amount کا ریفنڈ $period میں آپ کے اصل ادائیگی کے طریقے پر پہنچ جائے گا۔';
  }

  @override
  String get careTipQuietPlace =>
      'کوئی پُرسکون، نجی جگہ ڈھونڈیں اور ہو سکے تو ہیڈ فون استعمال کریں۔';

  @override
  String get careTipWifi =>
      'ممکن ہو تو Wi-Fi پر شامل ہوں۔ کمزور کنکشن پر صرف آڈیو اچھا چلتا ہے۔';

  @override
  String get careTipJotDown =>
      'دو تین باتیں لکھ لیں جن پر آپ سب سے زیادہ بات کرنا چاہتے ہیں۔';

  @override
  String get careTipMedicines =>
      'اگر ضروری ہو تو جو دوائیں آپ لیتے ہیں ان کی فہرست پاس رکھیں۔';

  @override
  String careNothingPreparedOk(String name) {
    return 'بغیر کسی تیاری کے آنا بھی بالکل ٹھیک ہے۔ $name بات چیت کو آگے بڑھائیں گے۔';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text۔ $action';
  }

  @override
  String careWhatCanSee(String name) {
    return '$name کیا دیکھ سکتے ہیں';
  }

  @override
  String careManageSharingBody(String name) {
    return 'جیسے ہی آپ کوئی چیز بند کریں گے، $name کی رسائی ختم ہو جائے گی۔ ان کے لکھے ہوئے طبی نوٹس ان کے ہیں؛ جو آپ شیئر کرتے ہیں وہ آپ کا رہتا ہے۔';
  }

  @override
  String get careDone => 'ہو گیا';

  @override
  String get careStopSharingEverything => 'سب کچھ شیئر کرنا بند کریں';

  @override
  String get careStarterSleep => 'آج کل نیند مشکل ہو گئی ہے';

  @override
  String get careStarterWorry => 'کام کے بعد فکر';

  @override
  String get careStarterMedication => 'دوا کے بارے میں سوالات';

  @override
  String get careStarterScreening => 'اسکریننگ کے نتیجے کا کیا مطلب ہے';

  @override
  String get careWhatToTalkAbout => 'آپ کس بارے میں بات کرنا چاہیں گے؟';

  @override
  String get careNotePrivate =>
      'یہ نوٹ صرف آپ کے لیے ہے۔ چاہیں تو سیشن میں اس کا ذکر کریں۔';

  @override
  String get careYourNote => 'آپ کا نوٹ';

  @override
  String get careNoteFewWords => 'چند الفاظ کافی ہیں';

  @override
  String get careSaveNote => 'نوٹ محفوظ کریں';

  @override
  String get careNoteSaved => 'نوٹ محفوظ ہو گیا';

  @override
  String get careCancelThisTitle => 'یہ ملاقات منسوخ کریں؟';

  @override
  String careCancelRefundBody(String amount) {
    return 'آپ مفت منسوخی کی مدت میں ہیں، اس لیے $amount آپ کے اصل ادائیگی کے طریقے پر واپس کر دیے جائیں گے۔';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return 'شروع ہونے میں $window سے کم وقت باقی ہے، اس لیے فیس واپس نہیں ہو گی۔ ایک بار وقت بدلنا اب بھی مفت ہے۔';
  }

  @override
  String get careKeepAppointment => 'ملاقات برقرار رکھیں';

  @override
  String get careRescheduleInstead => 'اس کے بجائے وقت بدلیں';

  @override
  String get careCancelFailed =>
      'ہم اسے منسوخ نہیں کر سکے۔ تھوڑی دیر میں دوبارہ کوشش کریں۔';

  @override
  String careCancelDone(String name) {
    return 'ملاقات منسوخ ہو گئی۔ $name کو بتا دیا گیا ہے۔';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return 'ہر مشاورت سے $minutes منٹ پہلے شامل ہونے کا آپشن کھلتا ہے۔ آپ طے کرتے ہیں کہ ہر ماہر کیا دیکھ سکے۔';
  }

  @override
  String get careCarePlan => 'کیئر پلان';

  @override
  String get careAppointmentNotFoundBodyWeb =>
      'ممکن ہے اس کا وقت بدل دیا گیا ہو یا اسے ہٹا دیا گیا ہو۔ آپ کی باقی ملاقاتیں نیچے ہیں۔';

  @override
  String get careBook => 'بُک کریں';

  @override
  String get careBackToProfile => 'پروفائل پر واپس';

  @override
  String get careBack => 'واپس';

  @override
  String get careYourBooking => 'آپ کی بکنگ';

  @override
  String get careSummaryWhen => 'کب';

  @override
  String get careNotChosenYet => 'ابھی نہیں چنا';

  @override
  String get careSummaryConsultation => 'مشاورت';

  @override
  String get careSummarySharing => 'شیئرنگ';

  @override
  String get careFindWebSubtitle =>
      'سائیکائٹرسٹ، ماہرینِ نفسیات اور کاؤنسلر، سب تصدیق شدہ۔ ہر پروفائل بتاتا ہے کہ وہ ماہر کیا کر سکتا ہے اور کیا نہیں۔';

  @override
  String careFiltersCount(int count) {
    return 'فلٹر · $count';
  }

  @override
  String carePreviewOf(String name) {
    return '$name کا پیش نظارہ';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · $minutes منٹ';
  }

  @override
  String get careViewFullProfile => 'مکمل پروفائل دیکھیں';

  @override
  String get careNoPlanTitle => 'ابھی کوئی کیئر پلان نہیں';

  @override
  String get careNoPlanBody =>
      'مشاورت کے بعد کوئی سائیکائٹرسٹ یا ماہرِ نفسیات یہاں آپ کے ساتھ پلان شیئر کر سکتے ہیں۔';

  @override
  String carePlanWebSubtitle(String name) {
    return '$name کا لکھا ہوا۔ صرف پڑھنے کے لیے: Mettafy اس پر عمل کرنے میں آپ کی مدد کرتا ہے، اور اسے کبھی نہیں بدلتا۔';
  }

  @override
  String get careWrittenByClinician => 'آپ کے معالج کا لکھا ہوا';

  @override
  String get careReadOnly => 'صرف پڑھنے کے لیے';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · $date کو اپ ڈیٹ ہوا';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return 'یہ پلان صرف $name بدل سکتے ہیں۔ Mettafy اور AI ساتھی کی طرف سے آپ کو اس کی یاد دلائی جا سکتی ہے، لیکن اس میں کبھی تبدیلی نہیں کی جاتی۔';
  }

  @override
  String get careThePlan => 'پلان';

  @override
  String careInAuthorsWords(String name) {
    return '$name کے الفاظ میں';
  }

  @override
  String get careGoalsFourWeeks => 'اگلے چار ہفتوں کے اہداف';

  @override
  String get careFollowUpTasks => 'فالو اپ کام';

  @override
  String careTasksDoneOf(int done, int total) {
    return 'آپ کے $total میں سے $done مکمل';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {
      'true': '، مکمل',
      'other': '',
    });
    return '$title، آپ کے لیے، $due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return 'آپ · $due';
  }

  @override
  String careOpenTask(String title) {
    return '$title کھولیں';
  }

  @override
  String careTaskTheirsSemantics(String title, String name, String due) {
    return '$title، $name کے لیے، $due';
  }

  @override
  String careTaskNameDue(String name, String due) {
    return '$name · $due';
  }

  @override
  String get careTickingNote =>
      'کام پر نشان لگانے سے آپ کی پیش رفت درج ہوتی ہے۔ اس سے پلان نہیں بدلتا۔';

  @override
  String get careNextReview => 'اگلا جائزہ';

  @override
  String careReviewNotBooked(String when) {
    return '$when · ابھی بُک نہیں ہوا';
  }

  @override
  String careBookedFor(String when) {
    return '$when کے لیے بُک';
  }

  @override
  String get careFindATime => 'وقت تلاش کریں';

  @override
  String get careBetweenSessions => 'سیشنز کے درمیان';

  @override
  String get careHelpNow => 'فوری مدد';

  @override
  String get careQuestionsAboutPlan =>
      'پلان کے بارے میں سوالات ہیں؟ انہیں اپنی اگلی مشاورت میں پوچھیں۔';

  @override
  String get careLeaveConsultationTitle => 'مشاورت چھوڑ دیں؟';

  @override
  String careLeaveConsultationBody(String time) {
    return 'آپ $time تک اپنی ملاقات سے دوبارہ شامل ہو سکتے ہیں۔';
  }

  @override
  String get careStay => 'رکیں';

  @override
  String get careLeave => 'چھوڑ دیں';

  @override
  String get careYourCameraPreview => 'آپ کے کیمرے کا پیش نظارہ';

  @override
  String get careCameraNotAvailable => 'کیمرا دستیاب نہیں';

  @override
  String get careStartingCamera => 'آپ کا کیمرا شروع ہو رہا ہے…';

  @override
  String get careCameraIsOff => 'کیمرا بند ہے';

  @override
  String get careCouldntConnect => 'ہم آپ کو جوڑ نہیں سکے';

  @override
  String get careCameraNotWorkingTitle => 'آپ کا کیمرا کام نہیں کر رہا';

  @override
  String careCameraNotWorkingBody(String name) {
    return 'جب تک آپ اسے ٹھیک کریں، آپ صرف آڈیو کے ساتھ شامل ہو سکتے ہیں۔ $name کو بتا دیا جائے گا کہ آپ آڈیو پر ہیں۔';
  }

  @override
  String get careCheckCameraMic => 'اپنا کیمرا اور مائیکروفون چیک کریں';

  @override
  String get careReadyToJoin => 'شامل ہونے کے لیے تیار ہیں؟';

  @override
  String get careDeviceCheckNote =>
      'کچھ ریکارڈ یا بھیجا نہیں جاتا۔ یہ صرف آپ کے آلات چیک کرتا ہے۔';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$when، $name کے ساتھ۔ سیشن کبھی ریکارڈ نہیں ہوتے۔';
  }

  @override
  String get careMicPickingUp => 'مائیکروفون آواز پکڑ رہا ہے';

  @override
  String get careMicIsOff => 'مائیکروفون بند ہے';

  @override
  String get careMuteMic => 'مائیکروفون میوٹ کریں';

  @override
  String get careUnmuteMic => 'مائیکروفون آن کریں';

  @override
  String get careTurnCameraOff => 'کیمرا بند کریں';

  @override
  String get careTurnCameraOn => 'کیمرا آن کریں';

  @override
  String get careJoinWithAudio => 'آڈیو کے ساتھ شامل ہوں';

  @override
  String get careTestCameraAgain => 'کیمرا دوبارہ چیک کریں';

  @override
  String get careEverythingWorks => 'سب ٹھیک کام کر رہا ہے';

  @override
  String get careMyCameraNotWorking => 'میرا کیمرا کام نہیں کر رہا';

  @override
  String get careClose => 'بند کریں';

  @override
  String get careDeviceCheck => 'آلات کی جانچ';

  @override
  String get careVideoConsultation => 'ویڈیو مشاورت';

  @override
  String get careNetGood => 'اچھا کنکشن';

  @override
  String get careNetWeak => 'کمزور کنکشن';

  @override
  String get careNetReconnecting => 'دوبارہ جڑ رہا ہے';

  @override
  String carePrivateSessionElapsed(String clock) {
    return 'نجی سیشن، $clock گزر چکے';
  }

  @override
  String get carePrivateSession => 'نجی سیشن';

  @override
  String carePrivateClock(String clock) {
    return 'نجی · $clock';
  }

  @override
  String get carePrivate => 'نجی';

  @override
  String careNetSemantics(String status) {
    return '$status۔ کنکشن کی تفصیلات';
  }

  @override
  String careVideoOf(String name) {
    return '$name کی ویڈیو';
  }

  @override
  String carePeerLeft(String name) {
    return '$name کال سے چلے گئے ہیں';
  }

  @override
  String carePeerTold(String name) {
    return '$name کو بتا دیا گیا ہے کہ آپ یہاں ہیں';
  }

  @override
  String get careConnecting => 'جڑ رہا ہے…';

  @override
  String carePeerMutedCamOff(String name) {
    return '$name میوٹ ہیں · کیمرا بند';
  }

  @override
  String get careCameraOff => 'کیمرا بند';

  @override
  String careStayHereRejoin(String name, String time) {
    return 'یہیں رہیں: $name $time تک دوبارہ شامل ہو سکتے ہیں۔';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return 'آپ ویٹنگ روم میں ہیں۔ $name آپ کو $time پر اندر بلائیں گے۔';
  }

  @override
  String get careYourCameraIsOff => 'آپ کا کیمرا بند ہے';

  @override
  String get careYou => 'آپ';

  @override
  String get careYouAreMuted => 'آپ میوٹ ہیں';

  @override
  String get careCloseChat => 'چیٹ بند کریں';

  @override
  String get careOpenChat => 'چیٹ کھولیں';

  @override
  String get careLeaveConsultation => 'مشاورت چھوڑیں';

  @override
  String get careLeaveWaitingRoom => 'ویٹنگ روم چھوڑیں';

  @override
  String get careSlowConnectionTitle => 'کنکشن سست ہے';

  @override
  String get careSlowConnectionBody =>
      'ویڈیو رک سکتی ہے۔ کمزور کنکشن پر صرف آڈیو اچھا چلتا ہے۔';

  @override
  String get careAudioOnly => 'صرف آڈیو';

  @override
  String get careOnAudio => 'آڈیو پر';

  @override
  String get careConnectionProblem => 'کنکشن کا مسئلہ';

  @override
  String careChatNotReady(String name) {
    return '$name کے شامل ہونے کے کچھ دیر بعد چیٹ جڑتی ہے۔ تھوڑی دیر میں دوبارہ کوشش کریں۔';
  }

  @override
  String get careConnection => 'کنکشن';

  @override
  String get careNetGoodBody =>
      'آپ کا کنکشن اچھا ہے۔ ویڈیو اور آڈیو صاف ہونی چاہیے۔';

  @override
  String get careNetWeakBody =>
      'آپ کا کنکشن سست ہے۔ ویڈیو رک سکتی ہے؛ صرف آڈیو پر جانے سے عموماً مدد ملتی ہے۔';

  @override
  String get careNetReconnectingBody =>
      'کنکشن ایک لمحے کے لیے ٹوٹ گیا تھا اور دوبارہ جڑ رہا ہے۔';

  @override
  String get careSwitchToAudio => 'صرف آڈیو پر جائیں';

  @override
  String get careTurnVideoOn => 'ویڈیو دوبارہ آن کریں';

  @override
  String get careReconnectingEllipsis => 'دوبارہ جڑ رہا ہے…';

  @override
  String get careReconnectingBody =>
      'آپ ابھی بھی سیشن میں ہیں۔ اس میں عموماً چند سیکنڈ لگتے ہیں؛ ضائع ہونے والا وقت شمار نہیں ہوتا۔';

  @override
  String get careLeaveInstead => 'اس کے بجائے چھوڑ دیں';

  @override
  String careFeedbackTitle(String name) {
    return '$name کے ساتھ آپ کا سیشن کیسا رہا؟';
  }

  @override
  String careFeedbackIntro(String name) {
    return 'آپ کا جواب Mettafy کو جاتا ہے، نام کے ساتھ $name کو نہیں۔';
  }

  @override
  String get careFeedbackRatingGroup => 'سیشن کیسا رہا';

  @override
  String get careFeedbackCommentLabel => 'کوئی بات جو آپ ہمیں بتانا چاہیں؟';

  @override
  String get careOptional => 'اختیاری';

  @override
  String careFollowUpSuggested(String name) {
    return '$name نے دو ہفتے میں فالو اپ کا مشورہ دیا ہے';
  }

  @override
  String get careCarePlanUnderAppointments => 'آپ کا کیئر پلان ملاقاتوں میں ہے';

  @override
  String get careConcernSemantics =>
      'کچھ ٹھیک نہیں لگا۔ کیئر ٹیم سے کہیں کہ مجھ سے رابطہ کرے';

  @override
  String get careConcernTitle => 'کچھ ٹھیک نہیں لگا';

  @override
  String careConcernBody(String name) {
    return 'Mettafy کی کیئر ٹیم آپ سے نجی طور پر رابطہ کرے گی۔ $name کو نہیں بتایا جاتا کہ یہ بات کس نے اٹھائی۔';
  }

  @override
  String get careSendFeedback => 'رائے بھیجیں';

  @override
  String get careThankYou => 'شکریہ';

  @override
  String get careFeedbackThanksConcern =>
      'ہمیں آپ کی رائے مل گئی ہے۔ کیئر ٹیم میں سے کوئی ایک کاروباری دن کے اندر آپ سے رابطہ کرے گا۔';

  @override
  String get careFeedbackThanks =>
      'آپ کی رائے Mettafy پر دیکھ بھال کو محفوظ اور مفید رکھنے میں مدد کرتی ہے۔';

  @override
  String get careViewCarePlan => 'کیئر پلان دیکھیں';

  @override
  String get careSkip => 'چھوڑیں';

  @override
  String get careSkipFeedback => 'رائے دینا چھوڑیں';

  @override
  String get commonLoading => 'لوڈ ہو رہا ہے';

  @override
  String get commonLoadFailedTitle => 'ہم اسے لوڈ نہیں کر سکے';

  @override
  String get commonLoadFailedBody => 'اپنا کنکشن دیکھیں اور دوبارہ کوشش کریں۔';

  @override
  String get commonRetry => 'دوبارہ کوشش کریں';

  @override
  String get commonClose => 'بند کریں';

  @override
  String get commonCancel => 'منسوخ کریں';

  @override
  String get commonConfirm => 'تصدیق کریں';

  @override
  String get commonCompanionTyping => 'جواب لکھا جا رہا ہے';

  @override
  String get commonScreenBeingBuilt => 'یہ اسکرین ابھی تیار ہو رہی ہے۔';

  @override
  String commonNumberCopied(String number) {
    return '$number کاپی ہو گیا۔ اپنے فون سے کال کریں۔';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return '$name · $number کاپی ہو گیا۔ اپنے فون سے کال کریں۔';
  }

  @override
  String get commonMoodPrompt => 'آپ اس وقت کیسا محسوس کر رہے ہیں؟';

  @override
  String get commonGetHelpNow => 'ابھی مدد لیں';

  @override
  String get shellNotFoundGoStart => 'شروع میں جائیں';

  @override
  String get shellNotFoundBackWorkspace => 'اپنے ورک اسپیس پر واپس جائیں';

  @override
  String get shellNotFoundBackAdmin => 'ایڈمن خلاصے پر واپس جائیں';

  @override
  String get shellNotFoundBackHome => 'ہوم پر واپس جائیں';

  @override
  String get shellNotFoundTitle => 'ہمیں یہ صفحہ نہیں ملا';

  @override
  String get shellNotFoundBody =>
      'لنک پرانا ہو سکتا ہے یا غلط لکھا گیا ہو۔ آپ کی محفوظ کی ہوئی کسی چیز پر اثر نہیں پڑا۔';

  @override
  String get shellOpenCompanion => 'AI ساتھی کھولیں';

  @override
  String get commonCategoryYoga => 'یوگا';

  @override
  String get commonCategoryYogaLong => 'یوگا اور ہلکی ورزش';

  @override
  String get commonCategoryMeditation => 'مراقبہ';

  @override
  String get commonCategoryBreathing => 'سانس';

  @override
  String get commonCategorySleep => 'نیند';

  @override
  String get commonCategorySleepLong => 'نیند میں مدد';

  @override
  String get commonCategoryStress => 'تناؤ';

  @override
  String get commonCategoryStressLong => 'تناؤ پر قابو';

  @override
  String get commonCategoryActivation => 'سرگرمی';

  @override
  String get commonCategoryActivationLong => 'رویّے کی سرگرمی';

  @override
  String get commonCategoryReflection => 'غور و فکر';

  @override
  String get commonCategoryReflectionLong => 'غور و فکر اور ڈائری لکھنا';

  @override
  String get commonCategoryLearning => 'سیکھنا';

  @override
  String get commonCategoryLearningLong => 'طرزِ زندگی کی معلومات';

  @override
  String get commonSlotMorning => 'صبح';

  @override
  String get commonSlotMidday => 'دوپہر';

  @override
  String get commonSlotAfternoon => 'سہ پہر';

  @override
  String get commonSlotEvening => 'شام';

  @override
  String get commonSlotBeforeSleep => 'سونے سے پہلے';

  @override
  String get commonFormatVideo => 'ویڈیو';

  @override
  String get commonFormatAudioTranscript => 'آڈیو مع تحریر';

  @override
  String get commonFormatGuided => 'رہنمائی کے ساتھ';

  @override
  String commonActivityMeta(int minutes, String format) {
    return '$minutes منٹ · $format';
  }

  @override
  String get commonProPsychiatrist => 'ماہرِ نفسیاتی امراض';

  @override
  String get commonProPsychiatristScope =>
      'جانچ، تشخیص اور دوا تجویز کر سکتے ہیں۔';

  @override
  String get commonProClinicalPsychologist => 'کلینیکل ماہرِ نفسیات';

  @override
  String get commonProClinicalPsychologistScope =>
      'جانچ اور نفسیاتی علاج کر سکتے ہیں۔';

  @override
  String get commonProCounsellingPsychologist => 'کاؤنسلنگ ماہرِ نفسیات';

  @override
  String get commonProCounsellingPsychologistScope =>
      'بات چیت کے ذریعے علاج اور منظم مدد۔';

  @override
  String get commonProCounsellor => 'کاؤنسلر';

  @override
  String get commonProCounsellorScope =>
      'روزمرہ مشکلات میں بات چیت کے ذریعے مدد۔';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => 'ویڈیو';

  @override
  String get commonModeAudio => 'آڈیو';

  @override
  String get commonModeInPerson => 'بالمشافہ';

  @override
  String get commonModeChat => 'چیٹ';

  @override
  String get commonMoodRough => 'بہت برا';

  @override
  String get commonMoodLow => 'اداس';

  @override
  String get commonMoodOkay => 'ٹھیک';

  @override
  String get commonMoodGood => 'اچھا';

  @override
  String get commonMoodGreat => 'بہت اچھا';

  @override
  String get commonBandTypical => 'عام حد میں';

  @override
  String get commonBandMild => 'کچھ علامات';

  @override
  String get commonBandElevated => 'غور سے دیکھنے کے قابل';

  @override
  String get shellNavHome => 'ہوم';

  @override
  String get shellNavExplore => 'دریافت کریں';

  @override
  String get shellNavAssess => 'جانچ';

  @override
  String get shellNavInsights => 'جائزے';

  @override
  String get shellNavProfile => 'پروفائل';

  @override
  String get shellNavMyWellness => 'میری بہبود';

  @override
  String get shellNavAssessments => 'جانچیں';

  @override
  String get shellNavAiCompanion => 'AI ساتھی';

  @override
  String get shellNavDailyRoutine => 'روزانہ کا معمول';

  @override
  String get shellNavYogaMeditation => 'یوگا اور مراقبہ';

  @override
  String get shellNavBreathing => 'سانس';

  @override
  String get shellNavSleepStress => 'نیند اور تناؤ';

  @override
  String get shellNavProgressInsights => 'پیش رفت اور جائزے';

  @override
  String get shellNavFindProfessional => 'ماہر تلاش کریں';

  @override
  String get shellNavAppointments => 'اپائنٹمنٹس';

  @override
  String get shellNavResources => 'وسائل';

  @override
  String get shellNavSettings => 'ترتیبات';

  @override
  String get shellNavOverview => 'خلاصہ';

  @override
  String get shellNavMyClients => 'میرے کلائنٹس';

  @override
  String get shellNavClientInsights => 'کلائنٹس کے جائزے';

  @override
  String get shellNavClinicalNotes => 'کلینیکل نوٹس';

  @override
  String get shellNavCarePlans => 'کیئر پلانز';

  @override
  String get shellNavMessages => 'پیغامات';

  @override
  String get shellNavAvailability => 'دستیابی';

  @override
  String get shellNavReports => 'رپورٹس';

  @override
  String get shellNavUsers => 'صارفین';

  @override
  String get shellNavProfessionals => 'ماہرین';

  @override
  String get shellNavClinicalContent => 'کلینیکل مواد';

  @override
  String get shellNavAssessmentInstruments => 'جانچ کے سوالنامے';

  @override
  String get shellNavWellnessLibrary => 'بہبود لائبریری';

  @override
  String get shellNavAiGovernance => 'AI نگرانی';

  @override
  String get shellNavSafetyEvents => 'حفاظتی واقعات';

  @override
  String get shellNavSubscriptions => 'سبسکرپشنز';

  @override
  String get shellNavPayments => 'ادائیگیاں';

  @override
  String get shellNavAnalytics => 'تجزیات';

  @override
  String get shellNavAuditLogs => 'آڈٹ لاگز';

  @override
  String get shellNavPrimary => 'بنیادی';

  @override
  String get shellNavMain => 'مرکزی';

  @override
  String get shellSearchHint => 'سیشنز، نتائج، لوگ تلاش کریں';

  @override
  String get shellSearchHintAdmin => 'لوگ، مواد، واقعات تلاش کریں';

  @override
  String get shellSearchHintPro => 'کلائنٹس، نوٹس، اپائنٹمنٹس تلاش کریں';

  @override
  String get shellSwitchTheme => 'تھیم بدلیں';

  @override
  String get shellNotifications => 'اطلاعات';

  @override
  String get shellYourProfile => 'آپ کا پروفائل';

  @override
  String get shellUrgentHelp => 'فوری مدد';

  @override
  String get shellRoleAdmin => 'ایڈمن';

  @override
  String get shellRoleProfessional => 'ماہر';

  @override
  String get commonSignOut => 'سائن آؤٹ';

  @override
  String get apiOffline => 'آپ آف لائن ہیں یا سرور تک رسائی نہیں ہو پا رہی۔';

  @override
  String get apiTimeout =>
      'اس میں معمول سے زیادہ وقت لگ رہا ہے۔ تھوڑی دیر میں دوبارہ کوشش کریں۔';

  @override
  String get apiForbidden => 'آپ کو اس تک رسائی حاصل نہیں ہے۔';

  @override
  String get apiNotFound => 'ہمیں یہ نہیں ملا۔';

  @override
  String get apiServerError =>
      'ہماری طرف سے کچھ گڑبڑ ہو گئی۔ تھوڑی دیر میں دوبارہ کوشش کریں۔';

  @override
  String get apiGenericError => 'کچھ غلط ہو گیا۔ دوبارہ کوشش کریں۔';

  @override
  String get flagCompanionPausedTitle => 'AI ساتھی عارضی طور پر بند ہے';

  @override
  String get flagCompanionPausedBody =>
      'ہم نے ساتھی کو تھوڑی دیر کے لیے روک دیا ہے۔ آپ کی بات چیت محفوظ ہے۔ سانس کی مشقیں، پریکٹسز اور چیک اِن سب اب بھی کام کر رہے ہیں۔';

  @override
  String get flagCapturePausedTitle => 'ویڈیو چیک اِن عارضی طور پر بند ہیں';

  @override
  String get flagCapturePausedBody =>
      'ہم نے ویڈیو چیک اِن تھوڑی دیر کے لیے روک دیے ہیں۔ آج لکھا ہوا چیک اِن بھی اتنا ہی اچھا ہے۔';

  @override
  String get flagVideoCallsPausedTitle => 'ویڈیو مشاورت عارضی طور پر بند ہے';

  @override
  String get flagVideoCallsPausedBody =>
      'ہم نے ویڈیو مشاورت تھوڑی دیر کے لیے روک دی ہے۔ آپ کی اپائنٹمنٹ پر اثر نہیں پڑا: آپ کے ماہر آپ سے ملنے کے طریقے کے بارے میں رابطہ کریں گے۔';

  @override
  String get flagBookingPausedTitle => 'نئی بکنگ عارضی طور پر بند ہے';

  @override
  String get flagBookingPausedBody =>
      'ہم نے نئی بکنگ تھوڑی دیر کے لیے روک دی ہے۔ آپ کی موجودہ اپائنٹمنٹس میں کوئی تبدیلی نہیں ہوئی۔';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\nاگر آپ کو ابھی مدد چاہیے تو مدد ہمیشہ دستیاب ہے۔';
  }

  @override
  String callChatWith(String name) {
    return '$name کے ساتھ چیٹ';
  }

  @override
  String get callChat => 'چیٹ';

  @override
  String get callCloseChat => 'چیٹ بند کریں';

  @override
  String callChatPrivacy(String name) {
    return 'یہ پیغامات صرف آپ اور $name دیکھ سکتے ہیں۔ یہ محفوظ نہیں کیے جاتے۔';
  }

  @override
  String get callChatEmpty =>
      'اگر کوئی بات کہنے سے زیادہ لکھنا آسان ہو تو یہاں لکھیں۔';

  @override
  String get callWriteMessage => 'پیغام لکھیں';

  @override
  String get callSendMessage => 'پیغام بھیجیں';

  @override
  String get callMicUnavailable =>
      'ہم آپ کے مائیکروفون تک نہیں پہنچ پا رہے۔ دیکھیں کہ براؤزر یا ایپ کو اس کی اجازت ہے، پھر دوبارہ کوشش کریں۔';

  @override
  String get callStartFailed =>
      'ہم اس ڈیوائس پر کال شروع نہیں کر سکے۔ براہِ کرم دوبارہ شامل ہونے کی کوشش کریں۔';

  @override
  String get callConnectionLost =>
      'کنکشن ٹوٹ گیا۔ نکل کر دوبارہ شامل ہوں، یا اپنا انٹرنیٹ دیکھیں۔';

  @override
  String get commonShowPassword => 'پاس ورڈ دکھائیں';

  @override
  String get commonHidePassword => 'پاس ورڈ چھپائیں';

  @override
  String get commonSearch => 'تلاش کریں';

  @override
  String get commonBack => 'واپس';

  @override
  String get commonBreadcrumb => 'راستے کی نشاندہی';

  @override
  String commonRemoveItem(String item) {
    return '$item ہٹائیں';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$duration میں سے $position';
  }

  @override
  String get commonAiCompanion => 'AI ساتھی';

  @override
  String commonStepOf(int current, int total) {
    return '$total میں سے مرحلہ $current';
  }

  @override
  String get compSourceReviewed =>
      'Mettafy کے لیے لکھی گئی عام بہبود کی معلومات · طبی مشورہ نہیں';

  @override
  String get compSourceFallback => 'ماخذ';

  @override
  String get compTopicDifficultDay => 'ایک مشکل دن';

  @override
  String get compTopicDifficultDayOpener => 'آج کام پر میرا دن مشکل گزرا۔';

  @override
  String get compTopicSleep => 'نیند میں دشواری';

  @override
  String get compTopicSleepOpener => 'مجھے سونے میں دشواری ہو رہی ہے۔';

  @override
  String get compTopicWorry => 'ایک فکر جو جاتی نہیں';

  @override
  String get compTopicWorryOpener => 'ایک فکر ہے جو ذہن سے جا نہیں رہی۔';

  @override
  String get compTopicLow => 'دل اداس ہے';

  @override
  String get compTopicLowOpener => 'میرا دل اداس ہے۔';

  @override
  String get compTopicGood => 'کچھ اچھا ہوا';

  @override
  String get compTopicGoodOpener => 'آج کچھ اچھا ہوا۔';

  @override
  String get compTopicUnsure => 'سمجھ نہیں آ رہا کہاں سے شروع کروں';

  @override
  String get compTopicUnsureOpener =>
      'مجھے سمجھ نہیں آ رہا کہ کہاں سے شروع کروں۔';

  @override
  String get compPromptCantSwitchOff => 'آج رات میرا ذہن پُرسکون نہیں ہو رہا';

  @override
  String get compPromptPlanTomorrow => 'کل کی منصوبہ بندی میں مدد کریں';

  @override
  String get compPromptFeelingLow => 'دل تھوڑا اداس ہے';

  @override
  String get compPromptTellMore => 'مزید بتائیں';

  @override
  String get compPromptGuideMe => 'قدم بہ قدم رہنمائی کریں';

  @override
  String get compPromptSomethingElse => 'کچھ اور';

  @override
  String get compReflect1 => 'آپ آج کے دن کو چند لفظوں میں کیسے بیان کریں گے؟';

  @override
  String get compReflect2 => 'آج کی کون سی ایک بات ابھی تک آپ کے ذہن میں ہے؟';

  @override
  String get compReflect3 =>
      'اگر کوئی دوست ایسا محسوس کرتا تو آپ اس سے کیا کہتے؟';

  @override
  String get compReflect4 => 'کون سی ایک چھوٹی سی چیز کل مددگار ہو سکتی ہے؟';

  @override
  String get compMoodTense => 'تناؤ میں';

  @override
  String get compMoodTired => 'تھکن';

  @override
  String get compMoodFlat => 'بے کیف';

  @override
  String get compMoodRestless => 'بے چین';

  @override
  String get compMoodHopeful => 'پُرامید';

  @override
  String get compMoodCalm => 'پُرسکون';

  @override
  String get compToday => 'آج';

  @override
  String get compYesterday => 'کل';

  @override
  String get compConversationFallback => 'بات چیت';

  @override
  String get compVoiceIdleTitle => 'جب آپ چاہیں، شروع کریں';

  @override
  String get compVoiceIdleCaption => 'جو آپ کہنا چاہتے ہیں وہ نیچے لکھیں۔';

  @override
  String get compVoiceMicUnavailable => 'بولنے کی سہولت ابھی دستیاب نہیں';

  @override
  String get compVoiceListeningTitle => 'سنا جا رہا ہے';

  @override
  String get compVoiceListeningCaption => 'سنا جا رہا ہے۔';

  @override
  String get compVoiceProcessingTitle => 'جواب سوچا جا رہا ہے';

  @override
  String get compVoiceProcessingCaption => 'ایک لمحہ۔';

  @override
  String get compVoiceMute => 'مائیکروفون بند کریں';

  @override
  String get compVoiceSpeakingTitle => 'جواب بولا جا رہا ہے';

  @override
  String get compVoiceSpeakingCaption =>
      'جواب یہاں کیپشن کی صورت میں نظر آتا ہے۔';

  @override
  String get compVoiceInterrupt => 'روک کر بولیں';

  @override
  String get compVoiceMutedTitle => 'آپ کا مائیکروفون بند ہے';

  @override
  String get compVoiceMutedCaption =>
      'آپ کی آواز ساتھی تک نہیں پہنچ رہی۔ آواز کھولنے کے لیے مائیکروفون پر ٹیپ کریں۔';

  @override
  String get compVoiceUnmute => 'مائیکروفون کھولیں';

  @override
  String get compVoiceErrorTitle => 'یہ ٹھیک سے سنائی نہیں دیا';

  @override
  String get compVoiceErrorCaption =>
      'آڈیو میں کوئی مسئلہ تھا۔ کچھ ضائع نہیں ہوا۔';

  @override
  String get compVoiceTryAgain => 'دوبارہ کوشش کریں';

  @override
  String get compVoiceDisconnectedTitle => 'کنکشن ٹوٹ گیا';

  @override
  String get compVoiceDisconnectedCaption =>
      'اب تک کی آپ کی بات چیت محفوظ ہے۔ آپ دوبارہ جڑ سکتے ہیں یا لکھ کر جاری رکھ سکتے ہیں۔';

  @override
  String get compVoiceReconnect => 'دوبارہ جڑیں';

  @override
  String get compVoiceModeIdle => 'منتظر';

  @override
  String get compVoiceModeListening => 'سنا جا رہا ہے';

  @override
  String get compVoiceModeProcessing => 'پروسیسنگ جاری ہے';

  @override
  String get compVoiceModeSpeaking => 'جواب بولا جا رہا ہے';

  @override
  String get compVoiceModeMuted => 'آواز بند';

  @override
  String get compVoiceModeError => 'خرابی';

  @override
  String get compVoiceModeDisconnected => 'منقطع';

  @override
  String get compVoiceTextOnlyNotice =>
      'بولنے کی سہولت ابھی شروع نہیں ہوئی۔ جو آپ کہنا چاہتے ہیں وہ نیچے لکھیں؛ جواب کیپشن کی صورت میں آئے گا۔';

  @override
  String get compVoiceGreeting =>
      'سلام۔ جب آپ تیار ہوں، بتائیں آپ کے ذہن میں کیا ہے۔';

  @override
  String get compVoiceNeedsConsent =>
      'ساتھی کو پہلے AI استعمال کرنے کے لیے آپ کی اجازت چاہیے۔ اجازت دینے کے لیے \"اس کے بجائے لکھیں\" پر ٹیپ کریں۔';

  @override
  String get compVoiceNothingLost =>
      'کچھ ضائع نہیں ہوا۔ تھوڑی دیر میں دوبارہ کوشش کریں۔';

  @override
  String get compSourceSheetTitle => 'ماخذ';

  @override
  String get compExplainsTitle => 'ساتھی کا کام سمجھانا ہے، تشخیص کرنا نہیں';

  @override
  String get compExplainsBody =>
      'جوابات منظور شدہ ذرائع سے لیے جاتے ہیں اور AI کے ذریعے لکھے جاتے ہیں۔ صرف ایک مستند ماہر ہی تشخیص کر سکتا ہے یا علاج تجویز کر سکتا ہے۔';

  @override
  String get compUrgentHelp => 'فوری مدد';

  @override
  String compUrgentBody(String crisisLine) {
    return 'اگر آپ خود کو غیر محفوظ محسوس کر رہے ہیں یا بحران میں ہیں تو انتظار کرنے کی ضرورت نہیں۔ مقامی ایمرجنسی سروسز سے رابطہ کریں، یا $crisisLine پر کال کریں۔ وہ دن رات جواب دیتے ہیں، مفت اور رازدارانہ۔';
  }

  @override
  String get compUrgentAiNote =>
      'ساتھی ایک AI ہے؛ اس کے ذریعے آپ تک مدد نہیں بھیجی جا سکتی۔';

  @override
  String get compOpenHelpNow => 'فوری مدد کھولیں';

  @override
  String get compTalkToProfessional => 'کسی ماہر سے بات کریں';

  @override
  String get compMenuTitle => 'بات چیت اور رازداری';

  @override
  String get compPrivateConversation => 'نجی بات چیت';

  @override
  String get compPrivateOn =>
      'آن: یہ بات چیت محفوظ نہیں ہوتی اور کوئی خلاصہ نہیں رکھا جاتا۔';

  @override
  String get compPrivateOff =>
      'آف: آپ کی تاریخ میں محفوظ، صرف آپ کو نظر آتی ہے۔';

  @override
  String get compConversationHistory => 'بات چیت کی تاریخ';

  @override
  String get compNewConversation => 'نئی بات چیت';

  @override
  String get compEndSummarise => 'ختم کریں اور خلاصہ بنائیں';

  @override
  String get compShownOnceDiscarded =>
      'ایک بار دکھایا جائے گا، پھر مٹا دیا جائے گا';

  @override
  String get compDeleteThisConversation => 'یہ بات چیت حذف کریں';

  @override
  String get compConversationDeleted => 'بات چیت حذف ہو گئی';

  @override
  String get compDeleteAllTitle => 'تمام بات چیت حذف کریں؟';

  @override
  String get compDeleteOneTitle => 'یہ بات چیت حذف کریں؟';

  @override
  String get compDeleteAllBody =>
      'ہر بات چیت اور خلاصہ فوراً آپ کے اکاؤنٹ سے ہٹا دیا جائے گا۔ اسے واپس نہیں لایا جا سکتا۔';

  @override
  String get compDeleteOneBody =>
      'پیغامات اور کوئی بھی خلاصہ فوراً آپ کے اکاؤنٹ سے ہٹا دیا جائے گا۔ اسے واپس نہیں لایا جا سکتا۔';

  @override
  String get compDeleteAll => 'سب حذف کریں';

  @override
  String get compDelete => 'حذف کریں';

  @override
  String get compStopSharing => 'خلاصہ شیئر کرنا بند کریں';

  @override
  String compShareWith(String name) {
    return 'خلاصہ $name کے ساتھ شیئر کریں';
  }

  @override
  String get compYourProfessional => 'اپنے ماہر';

  @override
  String get compSharedSubtitle =>
      'آپ کے ماہر یہ خلاصہ دیکھ سکتے ہیں، پیغامات نہیں۔';

  @override
  String get compShareSubtitle => 'صرف خلاصہ شیئر ہوتا ہے، پیغامات کبھی نہیں۔';

  @override
  String get compShareNeedsSummary =>
      'صرف محفوظ خلاصہ ہی شیئر کیا جا سکتا ہے۔ پہلے بات چیت ختم کر کے خلاصہ بنائیں۔';

  @override
  String get compSharingStopped => 'شیئر کرنا بند ہو گیا';

  @override
  String get compSummaryShared => 'خلاصہ شیئر ہو گیا';

  @override
  String get compDeleteConversation => 'بات چیت حذف کریں';

  @override
  String get compPreviewStateTitle => 'ساتھی کی حالت دیکھیں';

  @override
  String get compPrevIntro => 'تعارف';

  @override
  String get compPrevStreaming => 'جواب آ رہا ہے';

  @override
  String get compPrevStreamingDesc => 'ٹائپنگ کے نقطے، پھر الفاظ آتے ہیں';

  @override
  String get compPrevFailed => 'جواب ناکام';

  @override
  String get compPrevFailedDesc =>
      'آف لائن یا فراہم کنندہ کی خرابی، دوبارہ کوشش کے ساتھ';

  @override
  String get compPrevSafety => 'حفاظتی وقفہ';

  @override
  String get compPrevSafetyDesc =>
      'جب کسی پیغام سے حفاظت کی فکر پیدا ہو تو دکھایا جاتا ہے';

  @override
  String get compPrevNewDesc => 'تجویز کردہ سوالات کے ساتھ خالی چیٹ';

  @override
  String get compPrevPrivateDesc => 'تاریخ میں محفوظ نہیں';

  @override
  String get compPrevTopics => 'تجویز کردہ موضوعات';

  @override
  String get compPrevReflectDesc => '4 سوالات';

  @override
  String get compPrevSummaryDesc => 'خلاصہ، سرگرمی، ریفرل';

  @override
  String get compClose => 'بند کریں';

  @override
  String get compOrbIntroLabel => 'ساتھی کا گولا';

  @override
  String get compIntroTitle => 'اپنے ساتھی سے ملیں';

  @override
  String get compIntroBody =>
      'ایک AI جس کے ساتھ آپ کھل کر سوچ سکتے ہیں۔ اس کا کام ہے سننا، جو سنا اسے آپ کے سامنے دہرانا اور اگلے چھوٹے قدم تجویز کرنا۔';

  @override
  String get compDiscAiLead => 'یہ ایک AI ہے، معالج نہیں۔';

  @override
  String get compDiscAiBody =>
      'اس سے نہ تشخیص ہو سکتی ہے، نہ دوا تجویز کی جا سکتی ہے، اور نہ ہی آپ کے ماہر کا کیئر پلان بدلا جا سکتا ہے۔';

  @override
  String get compDiscPrivateLead => 'بات چیت صرف آپ کے لیے نجی ہے۔';

  @override
  String get compDiscPrivateBody =>
      'جب چاہیں ان میں سے کوئی بھی، یا سب حذف کر دیں۔';

  @override
  String get compDiscUrgentLead => 'اگر حالات فوری لگیں،';

  @override
  String get compDiscUrgentBody =>
      'تو آپ کو فوراً ایسے لوگوں تک پہنچنے کا راستہ دکھایا جائے گا جو مدد کر سکتے ہیں۔';

  @override
  String get compStartTalking => 'بات شروع کریں';

  @override
  String get compUseVoice => 'اس کے بجائے آواز استعمال کریں';

  @override
  String get compIntroConsent =>
      'شروع کرنے کا مطلب ہے کہ آپ AI کو اپنا لکھا یا کہا ہوا پروسیس کرنے کی اجازت دیتے ہیں۔ آپ اسے کسی بھی وقت رازداری میں بند کر سکتے ہیں۔';

  @override
  String get compStartConversation => 'بات چیت شروع کریں';

  @override
  String get compWhatsOnMind => 'آپ کے ذہن میں کیا ہے؟';

  @override
  String get compFollowGuide => 'یا کوئی رہنما مشق کریں';

  @override
  String get compGuidedReflection => 'رہنمائی کے ساتھ غور و فکر';

  @override
  String get compReflectMeta => '4 سوالات · 5 منٹ';

  @override
  String get compMoodCheckIn => 'موڈ چیک اِن';

  @override
  String get compOneMin => '1 منٹ';

  @override
  String get compMoodQuestion => 'آپ اس وقت کیسا محسوس کر رہے ہیں؟';

  @override
  String get compMoodWordsQuestion => 'کوئی الفاظ جو موزوں ہوں؟';

  @override
  String get compMoodNoteLabel => 'چاہیں تو نوٹ شامل کریں';

  @override
  String get compMoodNoteHint => 'اس کے پیچھے کیا ہے؟';

  @override
  String get compMoodNoteHelper => 'یہ صرف آپ دیکھ سکتے ہیں۔';

  @override
  String get compSaveCheckIn => 'چیک اِن محفوظ کریں';

  @override
  String compMoodMessage(String mood) {
    return 'موڈ چیک اِن: $mood۔';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return 'موڈ چیک اِن: $mood۔ موزوں الفاظ: $words۔';
  }

  @override
  String get compCheckInSaved => 'چیک اِن محفوظ ہو گیا';

  @override
  String compReflectProgress(int current, int total) {
    return 'رہنمائی کے ساتھ غور و فکر · $total میں سے $current';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return '$total میں سے سوال $current';
  }

  @override
  String get compFinish => 'ختم کریں';

  @override
  String get compCompanion => 'ساتھی';

  @override
  String get compReflectNote => 'ایک جملہ کافی ہے۔ کوئی جواب غلط نہیں۔';

  @override
  String get compReflectHint => 'جتنا چاہیں کم یا زیادہ لکھیں';

  @override
  String get compSayItInstead => 'اس کے بجائے بول کر بتائیں';

  @override
  String get compSkipThis => 'یہ چھوڑ دیں';

  @override
  String get compFinishReflection => 'غور و فکر ختم کریں';

  @override
  String get compNextPrompt => 'اگلا سوال';

  @override
  String get compSummaryPrivateBody =>
      'یہ خلاصہ ایک بار دکھایا جاتا ہے اور محفوظ نہیں ہوتا۔';

  @override
  String get compSummaryWriting =>
      'ایک مختصر خلاصہ لکھا جا رہا ہے۔ AI کا کام Mettafy کے اپنے سرور پر ہوتا ہے، اس لیے اس میں ایک منٹ تک لگ سکتا ہے۔';

  @override
  String get compSummaryErrorTitle => 'ہم خلاصہ نہیں لکھ سکے';

  @override
  String get compNothingToSummarise => 'ابھی خلاصے کے لیے کچھ نہیں';

  @override
  String get compNothingToSummariseBody =>
      'پہلے ساتھی سے تھوڑی بات کریں، پھر یہاں واپس آئیں۔';

  @override
  String get compBackToConversation => 'بات چیت پر واپس';

  @override
  String get compThisConversation => 'یہ بات چیت';

  @override
  String get compRecommendedNext => 'اگلا مشورہ';

  @override
  String compActivityLine(String title, int minutes) {
    return '$title · $minutes منٹ';
  }

  @override
  String compActivityLineReason(String title, int minutes, String reason) {
    return '$title · $minutes منٹ · $reason';
  }

  @override
  String compMinutes(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String compMinutesReason(int minutes, String reason) {
    return '$minutes منٹ · $reason';
  }

  @override
  String compActivitySuggested(int minutes) {
    return '$minutes منٹ · آپ کے ساتھی کی تجویز';
  }

  @override
  String get compTalkPersonTitle => 'کیا کسی انسان سے بات کرنا مددگار ہوگا؟';

  @override
  String get compTalkPersonBody =>
      'اگر یہ بات بار بار لوٹ آتی ہے تو کوئی ماہرِ نفسیات یا کاؤنسلر آپ کے ساتھ اس پر کام کر سکتا ہے۔ ساتھی سے اس کی کمی پوری نہیں ہو سکتی۔';

  @override
  String get compSeeProfessionals => 'ماہرین دیکھیں';

  @override
  String compSummaryLabelAi(String label) {
    return '$label۔ اس بات چیت سے AI نے لکھا۔';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label۔ AI دستیاب نہ ہونے کی وجہ سے ایک مقررہ سانچے سے لکھا گیا۔';
  }

  @override
  String compLabelSentence(String label) {
    return '$label۔';
  }

  @override
  String get compSummariesDisclaimer =>
      'خلاصے AI لکھتا ہے۔ یہ طبی جانچ نہیں ہیں۔';

  @override
  String get compSessionSummary => 'سیشن کا خلاصہ';

  @override
  String get compAutomaticSummary => 'خودکار خلاصہ';

  @override
  String get compAiSummary => 'AI خلاصہ';

  @override
  String get compSaveToInsights => 'جائزوں میں محفوظ کریں';

  @override
  String get compDone => 'ہو گیا';

  @override
  String get compSavedToInsights => 'جائزوں میں محفوظ ہو گیا';

  @override
  String compIdentitySemantics(String title) {
    return '$title۔ AI، معالج نہیں۔';
  }

  @override
  String get compOrbLabel => 'ساتھی کا گولا';

  @override
  String get compPrivateAiNotClinician => 'نجی · AI · معالج نہیں';

  @override
  String get compAiNotClinician => 'AI · معالج نہیں';

  @override
  String get compSources => 'ذرائع';

  @override
  String compSourceSemantics(String label) {
    return 'ماخذ: $label۔ تفصیلات کھولتا ہے';
  }

  @override
  String get compNeedHelpTitle => 'کیا آپ کو ابھی مدد چاہیے؟';

  @override
  String compNeedHelpBody(String crisisLine) {
    return 'اگر آپ خود کو غیر محفوظ محسوس کر رہے ہیں یا بحران میں ہیں تو مقامی ایمرجنسی سروسز یا $crisisLine سے رابطہ کریں۔ وہ دن رات جواب دیتے ہیں۔';
  }

  @override
  String get compSafetyQuestion => 'کیا آپ اس وقت محفوظ ہیں؟';

  @override
  String compSafetyBody(String crisisLine) {
    return 'آپ کو اس کا اکیلے سامنا نہیں کرنا۔ ایک تربیت یافتہ شخص ابھی آپ سے بات کر سکتا ہے، مفت اور رازدارانہ: $crisisLine۔';
  }

  @override
  String get compGetHelpNow => 'ابھی مدد لیں';

  @override
  String get compFindProfessional => 'ماہر تلاش کریں';

  @override
  String get compSafeForNow => 'میں فی الحال محفوظ ہوں';

  @override
  String get compPrivateNotSaved => 'نجی بات چیت · تاریخ میں محفوظ نہیں';

  @override
  String compPrivateToYou(String when) {
    return 'صرف آپ کے لیے · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day، $time';
  }

  @override
  String get compThinking => 'جواب سوچا جا رہا ہے';

  @override
  String get compAiRestingTitle => 'AI اس وقت آرام پر ہے';

  @override
  String get compAiRestingBody =>
      'یہ ایک مقررہ جواب تھا، AI کا نہیں۔ آپ کا پیغام محفوظ ہے۔ ایک دو منٹ میں دوبارہ کوشش کریں۔';

  @override
  String get compCouldNotReplyTitle => 'ساتھی سے جواب نہیں مل سکا';

  @override
  String get compCouldNotReplyBody =>
      'آپ کا پیغام محفوظ ہے۔ دوبارہ کوشش کریں، یا بعد میں آئیں۔';

  @override
  String get compRetry => 'دوبارہ کوشش کریں';

  @override
  String get compEmptyBody =>
      'لکھیں، یا آواز استعمال کریں۔ چاہیں تو نیچے سے کوئی نقطۂ آغاز چنیں۔';

  @override
  String get compSafetyFirst => 'حفاظت پہلے';

  @override
  String get compFixedReply => 'مقررہ جواب · AI دستیاب نہیں تھا';

  @override
  String get compYouSaid => 'آپ نے کہا';

  @override
  String get compCompanionSaid => 'ساتھی نے کہا';

  @override
  String get compConsentTitle => 'کیا AI کو اپنے پیغامات پڑھنے کی اجازت دیں؟';

  @override
  String get compConsentBody =>
      'ساتھی کو آپ کا لکھا ہوا AI سے پروسیس کرنے کے لیے آپ کی اجازت چاہیے۔ اس کی پروسیسنگ Mettafy کے اپنے سرور پر ہوتی ہے، اسے کبھی تشخیص کے لیے استعمال نہیں کیا جاتا، اور آپ اسے کسی بھی وقت رازداری میں بند کر سکتے ہیں۔';

  @override
  String get compSaving => 'محفوظ ہو رہا ہے…';

  @override
  String get compAllowContinue => 'اجازت دیں اور جاری رکھیں';

  @override
  String get compHelpNow => 'فوری مدد';

  @override
  String get compMessageField => 'اپنے ساتھی کو پیغام لکھیں';

  @override
  String get compSwitchToVoice => 'آواز پر جائیں';

  @override
  String get compShowWholeReply => 'پورا جواب دکھائیں';

  @override
  String get compSend => 'بھیجیں';

  @override
  String get compHistoryPrivacy =>
      'انہیں صرف آپ دیکھ سکتے ہیں۔ ماہرین کوئی بات چیت صرف تب دیکھتے ہیں جب آپ اس کا خلاصہ شیئر کرنا چنیں۔';

  @override
  String get compConvoActions => 'یہ بات چیت حذف یا شیئر کریں';

  @override
  String get compNoConversations => 'کوئی بات چیت نہیں';

  @override
  String get compNoConversationsBody =>
      'جو بات چیت آپ رکھیں گے وہ یہاں نظر آئے گی۔ نجی بات چیت کبھی محفوظ نہیں ہوتی۔';

  @override
  String get compAllDeleted => 'تمام بات چیت حذف ہو گئی';

  @override
  String get compDeleteAllConversations => 'تمام بات چیت حذف کریں';

  @override
  String get compNotSummarised => 'ابھی خلاصہ نہیں بنا';

  @override
  String get compNotSummarisedBody =>
      'مختصر خلاصہ شامل کرنے کے لیے بات چیت کھولیں اور \"ختم کریں اور خلاصہ بنائیں\" چنیں۔';

  @override
  String get compContinueConversation => 'بات چیت جاری رکھیں';

  @override
  String get compHistoryLoadError => 'ہم آپ کی بات چیت لوڈ نہیں کر سکے';

  @override
  String get compCheckConnection => 'اپنا کنکشن دیکھیں اور دوبارہ کوشش کریں۔';

  @override
  String get compConversations => 'بات چیت';

  @override
  String get compHistorySubtitle =>
      'آپ نے جن باتوں پر بات کی ان کے خلاصے۔ جب چاہیں ان میں سے کوئی بھی حذف کریں۔';

  @override
  String get compBackToChat => 'چیٹ پر واپس';

  @override
  String get compVoicePreviewTitle => 'آواز کا موڈ دیکھیں';

  @override
  String get compPreviewVoiceModes => 'آواز کے موڈ دیکھیں';

  @override
  String get compMinimiseVoice => 'آواز چھوٹی کریں';

  @override
  String get compVoiceSemantics => 'آواز۔ AI، معالج نہیں۔';

  @override
  String get compVoice => 'آواز';

  @override
  String get compCaptionsOn => 'کیپشن آن';

  @override
  String get compCaptionsOff => 'کیپشن آف';

  @override
  String compQuoteLive(String caption) {
    return '“$caption…”';
  }

  @override
  String compQuote(String caption) {
    return '“$caption”';
  }

  @override
  String compVoiceGetHelp(String crisisLine) {
    return 'ابھی مدد لیں · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => 'اس کے بجائے لکھیں';

  @override
  String get compEndVoice => 'آواز کی بات چیت ختم کریں';

  @override
  String get compTranscript => 'تحریری متن';

  @override
  String get compTranscriptNote =>
      'اس بات چیت کے ساتھ محفوظ۔ آڈیو نہیں رکھی جاتی۔';

  @override
  String get compYou => 'آپ';

  @override
  String get compTypeWhatYouWouldSay => 'جو آپ کہنا چاہتے ہیں وہ لکھیں';

  @override
  String get compBackToHome => 'ہوم پر واپس';

  @override
  String get compAiCompanion => 'AI ساتھی';

  @override
  String get compPreviewStates => 'ساتھی کی حالتیں دیکھیں';

  @override
  String get compAnAiNotClinician => 'ایک AI، معالج نہیں';

  @override
  String get compPanelBody =>
      'یہاں آپ کی بات سنی جاتی ہے اور اگلے چھوٹے قدم تجویز کیے جاتے ہیں۔ اس سے نہ تشخیص ہو سکتی ہے، نہ دوا تجویز کی جا سکتی ہے، اور نہ ہی آپ کا کیئر پلان بدلا جا سکتا ہے۔ جوابات اپنے ذرائع دکھاتے ہیں۔';

  @override
  String get compGuides => 'رہنما مشقیں';

  @override
  String get compSummaryOfConversation => 'اس بات چیت کا AI خلاصہ';

  @override
  String get compSuggestedForYou => 'آپ کے لیے تجویز کردہ';

  @override
  String get compPrivacy => 'رازداری';

  @override
  String get compPrivateShort =>
      'تاریخ میں محفوظ نہیں، کوئی خلاصہ نہیں رکھا جاتا۔';

  @override
  String get compWellbeingDisclaimer =>
      'Mettafy بہبود میں مدد کرتا ہے۔ یہ تشخیص نہیں کرتا۔';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => 'ہندوستانی زبانیں';

  @override
  String get languageGlobalGroup => 'دوسری زبانیں';

  @override
  String get languageCrisisTitle => 'بحران سے متعلق معلومات مقامی رہتی ہیں';

  @override
  String languageCrisisBody(String crisisLine) {
    return 'آپ کوئی بھی زبان چنیں، فوری مدد میں ہمیشہ $crisisLine اور ہندوستان کی ایمرجنسی سروسز دکھائی دیتی ہیں۔';
  }

  @override
  String get languageAiTitle => 'آپ کی زبان میں ساتھی سے بات چیت';

  @override
  String get languageAiNote =>
      'ساتھی کے جواب آپ کی چنی ہوئی زبان میں آتے ہیں۔ جب تک ہم اسے بہتر بنا رہے ہیں، کچھ جواب انگریزی کے مقابلے میں سادہ ہو سکتے ہیں۔';

  @override
  String get languageSaveFailed =>
      'اس ڈیوائس پر بدل دیا گیا۔ ہم اسے آپ کے اکاؤنٹ میں محفوظ نہیں کر سکے؛ اگلی بار دوبارہ کوشش ہوگی۔';

  @override
  String engageWelcomeDay(int day, int total) {
    return '$total میں سے دن $day';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return '$total میں سے $done مکمل';
  }

  @override
  String get engageMilestoneThanks => 'شکریہ';

  @override
  String get engageRecapSee => 'اپنے جائزے دیکھیں';

  @override
  String get engageProgrammes => 'پروگرام';

  @override
  String get engageProgrammesIntro =>
      'چند مقررہ دنوں تک، روزانہ چند منٹ۔ اپنی رفتار سے چلیں: جب تک آپ تیار نہ ہوں، ہر دن آپ کا انتظار کرتا ہے۔';

  @override
  String get engageProgrammesExploreBody =>
      'نیند، سکون اور تناؤ کے لیے رہنمائی والے دن۔';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return '$days دن · روزانہ $minutes منٹ';
  }

  @override
  String get engageWhyCheck =>
      'آپ کی حالیہ فلاح و بہبود کی جانچ کی بنیاد پر تجویز';

  @override
  String get engageWhyGoal => 'آپ کے چنے ہوئے مقصد سے مطابقت رکھتا ہے';

  @override
  String get engageDraft => 'مسودہ · طبی جائزہ جاری ہے';

  @override
  String get engageStart => 'پروگرام شروع کریں';

  @override
  String get engageContinue => 'جاری رکھیں';

  @override
  String engageProgress(int done, int total) {
    return '$total میں سے $done دن';
  }

  @override
  String engageDay(int n) {
    return 'دن $n';
  }

  @override
  String get engageDayOpens => 'پچھلے دن کے بعد کھلے گا';

  @override
  String get engageOpenPractice => 'مشق کھولیں';

  @override
  String get engageReflectOn => 'غور کرنے کے لیے';

  @override
  String engageMarkDone(int n) {
    return 'دن $n مکمل کریں';
  }

  @override
  String engageDayDone(int n) {
    return 'دن $n مکمل۔';
  }

  @override
  String get engageFinished => 'مکمل ہو گیا۔ جو مددگار لگا، اسے ساتھ رکھیں۔';

  @override
  String get engageStartAgain => 'دوبارہ شروع کریں';

  @override
  String get engageLeave => 'یہ پروگرام روکیں';

  @override
  String engageLeaveTitle(String title) {
    return '$title روکیں؟';
  }

  @override
  String get engageLeaveBody =>
      'اگر آپ اسے بعد میں دوبارہ شروع کریں تو یہ دن 1 سے شروع ہوگا۔';

  @override
  String get engageLeaveYes => 'روکیں';

  @override
  String engageSwitchTitle(String title) {
    return '$title شروع کریں؟';
  }

  @override
  String engageSwitchBody(String current) {
    return 'اس سے $current رک جائے گا۔ ایک وقت میں ایک پروگرام چیزوں کو ہلکا رکھتا ہے۔';
  }

  @override
  String get engageSwitchYes => 'یہ شروع کریں';

  @override
  String get engageTodayInProgramme => 'آپ کے پروگرام میں آج';

  @override
  String engageTry(String title) {
    return '$title آزمائیں';
  }

  @override
  String get engageNotNow => 'ابھی نہیں';

  @override
  String get engageNoProgrammes => 'ابھی کوئی پروگرام نہیں';

  @override
  String get engageNoProgrammesBody =>
      'جائزے کے بعد نئے پروگرام یہاں نظر آئیں گے۔';

  @override
  String homeGoodMorning(String name) {
    return 'صبح بخیر، $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'سلام، $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'شام بخیر، $name';
  }

  @override
  String homeWelcomeName(String name) {
    return 'خوش آمدید، $name';
  }

  @override
  String get homeGoodMorningPlain => 'صبح بخیر';

  @override
  String get homeGoodAfternoonPlain => 'سلام';

  @override
  String get homeGoodEveningPlain => 'شام بخیر';

  @override
  String get homeWelcomePlain => 'خوش آمدید';

  @override
  String get homeNotifications => 'اطلاعات';

  @override
  String get homeYourProfile => 'آپ کا پروفائل';

  @override
  String get homeWebSubtitleNew =>
      'چند چھوٹے قدم Mettafy کو آپ کا اپنا بنا دیتے ہیں۔ کسی بھی ترتیب سے اٹھائیں۔';

  @override
  String get homeWebSubtitle =>
      'آج ایک سرگرمی باقی ہے، اور جمعرات کی مشاورت پکی ہو گئی ہے۔';

  @override
  String get homeDailyCheckIn => 'روزانہ چیک اِن';

  @override
  String get homeContinueRoutine => 'معمول جاری رکھیں';

  @override
  String get homePreviewStates => 'ہوم کی حالتیں دیکھیں';

  @override
  String get homePreviewState => 'ہوم کی حالت دیکھیں';

  @override
  String get homeNotDiagnoseFooter =>
      'Mettafy بہبود میں مدد کرتا ہے۔ یہ تشخیص نہیں کرتا۔';

  @override
  String get homeSignInToContinue => 'جاری رکھنے کے لیے سائن اِن کریں';

  @override
  String get homeLeadNewUser => 'نیا صارف';

  @override
  String get homeLeadReturning => 'واپس آنے والا صارف';

  @override
  String get homeLeadIncomplete => 'نامکمل جانچ';

  @override
  String get homeLeadCompleted => 'مکمل جانچ';

  @override
  String get homeLeadAppointment => 'آنے والی اپائنٹمنٹ';

  @override
  String get homeLeadInactive => 'حال میں کوئی سرگرمی نہیں';

  @override
  String get homeLeadReview => 'ماہر سے جائزے کا مشورہ';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return 'اس ہفتے $total میں سے $count چیک اِن';
  }

  @override
  String get homeOverviewEyebrowWide => 'بہبود کا خلاصہ · اس ہفتے';

  @override
  String get homeThisWeek => 'اس ہفتے';

  @override
  String get homeHeroTitle => 'پُرسکون شامیں';

  @override
  String homeHeroBodyWide(int count, int days) {
    return 'آپ نے پچھلے $days دنوں میں سے $count دن چیک اِن کیا، اور دو ہفتے پہلے کے مقابلے میں اب آپ کو پُرسکون ہونے میں کم وقت لگ رہا ہے۔';
  }

  @override
  String homeHeroBody(int count, int days) {
    return 'آپ نے پچھلے $days دنوں میں سے $count دن چیک اِن کیا، اور اب آپ کو پُرسکون ہونے میں کم وقت لگ رہا ہے۔';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$total میں سے $count';
  }

  @override
  String get homeStatCheckIns => 'چیک اِن';

  @override
  String homeMinutes(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String get homeStatPractice => 'مشق';

  @override
  String get homeStatAverageSleep => 'اوسط نیند';

  @override
  String get homeSeeInsights => 'جائزے دیکھیں';

  @override
  String get homeFirstStepsTitle => 'اسے اپنا بنانے کے لیے تین چھوٹے قدم';

  @override
  String get homeFirstStepsBody =>
      'کسی بھی ترتیب سے کریں، یا بعد میں واپس آئیں۔';

  @override
  String get homeFirstStepAccount => 'اپنا اکاؤنٹ بنائیں';

  @override
  String get homeFirstStepCheck => 'بہبود کی جانچ کریں';

  @override
  String get homeFirstStepBreathing => 'سانس کی ایک مختصر مشق آزمائیں';

  @override
  String homeStepsDone(int done, int total) {
    return '$total میں سے $done قدم مکمل';
  }

  @override
  String get homeResumeCheckTitle => 'اپنی بہبود کی جانچ جاری رکھیں';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return '$total میں سے $answered کے جواب · تقریباً $minutes منٹ باقی';
  }

  @override
  String homeAnswered(int answered, int total) {
    return '$total میں سے $answered کے جواب';
  }

  @override
  String get homeResumeCheckSaved =>
      'اب تک کے آپ کے جواب آپ کے اکاؤنٹ میں محفوظ ہیں۔';

  @override
  String get homeResume => 'جاری رکھیں';

  @override
  String get homeResultReadyTitle => 'آپ کی بہبود کی جانچ تیار ہے';

  @override
  String get homeCompletedToday => 'آج مکمل ہوئی';

  @override
  String get homeResultReadyBody =>
      'زیادہ تر پہلو عام حد میں ہیں۔ نیند وہ پہلو ہے جس پر کچھ توجہ دینا اچھا ہوگا۔';

  @override
  String get homeScreeningNotDiagnosis =>
      'یہ ابتدائی جانچ کا نتیجہ ہے، تشخیص نہیں۔';

  @override
  String get homeViewResults => 'نتائج دیکھیں';

  @override
  String get homeNoCatchUpTitle => 'کچھ پورا کرنے کی ضرورت نہیں';

  @override
  String get homeNoCatchUpBody =>
      'کچھ وقت ہو گیا ہے، اور یہ بالکل ٹھیک ہے۔ کچھ ضائع نہیں ہوا۔ بس ایک منٹ سے شروع کریں۔';

  @override
  String get homeOneMinuteReset => 'ایک منٹ کا وقفہ';

  @override
  String get homeLighterPlan => 'ہلکا پلان';

  @override
  String get homeLighterPlanToast => 'آج صرف ایک مختصر سرگرمی ہے';

  @override
  String get homeReviewTitle => 'کسی ماہر کی رائے مددگار ہو سکتی ہے';

  @override
  String get homeReviewBody =>
      'آپ کی حالیہ جانچ سے لگتا ہے کہ کسی مستند ماہر سے بات کرنا فائدہ مند ہو سکتا ہے۔ یہ ایک مشورہ ہے، تشخیص نہیں۔';

  @override
  String get homeFindProfessional => 'ماہر تلاش کریں';

  @override
  String get homeNotNow => 'ابھی نہیں';

  @override
  String get homeToday => 'آج';

  @override
  String get homeTomorrow => 'کل';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days دن میں',
      one: '1 دن میں',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return 'اپائنٹمنٹ · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return 'ویڈیو مشاورت · $minutes منٹ';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · ویڈیو، $minutes منٹ';
  }

  @override
  String get homeDetails => 'تفصیلات';

  @override
  String get homeReschedule => 'وقت بدلیں';

  @override
  String get homeJoinOpens => 'شروع ہونے سے 10 منٹ پہلے شامل ہو سکتے ہیں۔';

  @override
  String get homeAppointmentsEyebrow => 'اپائنٹمنٹس';

  @override
  String get homeNothingBooked => 'کوئی بکنگ نہیں';

  @override
  String get homeNothingBookedBody =>
      'جب آپ کسی سے بات کرنا چاہیں، یہاں وقت تلاش کر سکتے ہیں۔';

  @override
  String get homeMoodQuestion => 'آپ اس وقت کیسا محسوس کر رہے ہیں؟';

  @override
  String get homeTapToCheckIn => 'چیک اِن کے لیے ٹیپ کریں';

  @override
  String homeCheckInSavedMood(String mood) {
    return 'چیک اِن محفوظ ہو گیا · $mood';
  }

  @override
  String get homeAddDetail => 'تفصیل شامل کریں';

  @override
  String get homeRoutineLoadError => 'آپ کا معمول لوڈ نہیں ہوا';

  @override
  String get homeDailyPlan => 'روزانہ سرگرمیوں کا پلان';

  @override
  String get homeTodaysRoutine => 'آج کا معمول';

  @override
  String homeDoneCount(int done, int total) {
    return '$total میں سے $done مکمل';
  }

  @override
  String get homeSeeAll => 'سب دیکھیں';

  @override
  String get homeNothingPlanned => 'آج کے لیے کچھ طے نہیں۔ آرام بھی اہم ہے۔';

  @override
  String homeRoutineMeta(String slot, int minutes) {
    return '$slot · $minutes منٹ';
  }

  @override
  String homeRoutineMetaWeb(String slot, int minutes, String category) {
    return '$slot · $minutes منٹ · $category';
  }

  @override
  String homeRoutineRowLabel(String title, String meta) {
    return '$title، $meta';
  }

  @override
  String homeRoutineSkipped(String meta) {
    return '$meta · چھوڑ دیا';
  }

  @override
  String get homeReplaceOrSkip => 'بدلیں یا چھوڑیں';

  @override
  String get homeNotTodayTitle => 'آج نہیں؟';

  @override
  String get homeSwapShorter => 'کسی مختصر سرگرمی سے بدلیں';

  @override
  String get homeSwappedToast => '3 منٹ کی گراؤنڈنگ مشق سے بدل دیا';

  @override
  String get homeSkipKeepWeek => 'آج کے لیے چھوڑیں';

  @override
  String get homeSkippedToast => 'چھوڑ دیا۔ یہ بالکل ٹھیک ہے۔';

  @override
  String get homeTalkItThrough => 'بات کر کے دیکھیں';

  @override
  String get homeTalkPrompt => 'کیا آپ اس بارے میں بات کرنا چاہیں گے؟';

  @override
  String get homeAiCompanion => 'AI ساتھی';

  @override
  String get homeHumanSupport => 'انسانی مدد';

  @override
  String get homeAiNotClinician => 'AI · معالج نہیں';

  @override
  String get homeCompanionPrompt =>
      'آپ کے ذہن میں جو بھی ہو، یہاں اپنے الفاظ میں اس پر بات کر سکتے ہیں۔';

  @override
  String get homeContinueConversation => 'بات چیت جاری رکھیں';

  @override
  String get homeTalkByVoice => 'آواز سے بات کریں';

  @override
  String get homeMoodWeekFew =>
      'اپنے ہفتے کی تصویر دیکھنے کے لیے کچھ اور دن چیک اِن کریں۔';

  @override
  String get homeMoodWeekSteady =>
      'جن دنوں آپ نے چیک اِن کیا، ان میں یکساں رہا۔';

  @override
  String homeMoodWeekRange(String low, String high) {
    return '$low کو سب سے کم، $high کو سب سے زیادہ۔';
  }

  @override
  String get homeMoodMonthFew =>
      'کچھ اور ہفتوں کے چیک اِن سے آپ کا رجحان نظر آئے گا۔';

  @override
  String get homeMoodMonthUp => 'پچھلے چند ہفتوں میں ہلکی سی بہتری۔';

  @override
  String get homeMoodMonthDown => 'چند ہفتے پہلے سے تھوڑا کم۔';

  @override
  String get homeMoodMonthSteady => 'پچھلے چند ہفتوں میں کافی یکساں۔';

  @override
  String get homeMoodThisWeek => 'اس ہفتے کا موڈ';

  @override
  String get homeMoodThisMonth => 'اس مہینے کا موڈ';

  @override
  String get homeRangeWeek => 'ہفتہ';

  @override
  String get homeRangeMonth => 'مہینہ';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title۔ $summary';
  }

  @override
  String get homeAssessmentSummary => 'جانچ کا خلاصہ';

  @override
  String get homeMoodCheckTypical => 'موڈ کی جانچ · عام حد';

  @override
  String get homeTodayScreening => 'آج · ابتدائی جانچ، تشخیص نہیں';

  @override
  String get homeResultTypicalLabel => 'نتیجہ حد کے عام حصے میں ہے';

  @override
  String get homeWellbeingCheck => 'بہبود کی جانچ';

  @override
  String get homeSleepThisWeek => 'اس ہفتے کی نیند';

  @override
  String get homeSleep => 'نیند';

  @override
  String get homeAverage => 'اوسط';

  @override
  String homeSleepChartLabel(String average) {
    return 'اس ہفتے ہر رات کی نیند، آپ کے چیک اِن سے۔ اوسط $average۔';
  }

  @override
  String homeSleepLongest(String day) {
    return '$day کو سب سے زیادہ، آپ کے چیک اِن کے جوابات سے۔';
  }

  @override
  String get homeSleepEmpty =>
      'اپنی راتیں یہاں دیکھنے کے لیے چیک اِن میں نیند کے سوال کا جواب دیں۔';

  @override
  String get homeSupportTitle => 'مدد، جب آپ چاہیں';

  @override
  String get homeSupportBody =>
      'ماہرینِ نفسیاتی امراض، ماہرینِ نفسیات اور کاؤنسلرز جن کے پاس اس ہفتے وقت ہے۔';

  @override
  String get homeNeedHelpNow => 'کیا آپ کو ابھی مدد چاہیے؟';

  @override
  String homeContactEmergency(String crisisLine) {
    return 'مقامی ایمرجنسی سروسز یا $crisisLine سے رابطہ کریں۔';
  }

  @override
  String get homeEyebrow => 'ہوم';

  @override
  String get homeCheckInSubtitle =>
      'ایک منٹ یہ محسوس کرنے کے لیے کہ آپ کیسے ہیں۔ صرف موڈ ضروری ہے؛ باقی سب اختیاری ہے۔';

  @override
  String get homeCancel => 'منسوخ کریں';

  @override
  String get homeSaveCheckIn => 'چیک اِن محفوظ کریں';

  @override
  String get homeScaleEnergyQuestion => 'آپ کی توانائی کیسی ہے؟';

  @override
  String get homeEnergyLow => 'کم';

  @override
  String get homeEnergySteady => 'معتدل';

  @override
  String get homeEnergyHigh => 'زیادہ';

  @override
  String get homeScaleSleepQuestion => 'کل رات آپ کی نیند کیسی رہی؟';

  @override
  String get homeSleepPoorly => 'خراب';

  @override
  String get homeSleepLightly => 'کچی';

  @override
  String get homeSleepOkay => 'ٹھیک';

  @override
  String get homeSleepWell => 'اچھی';

  @override
  String get homeScaleStressQuestion => 'آج آپ نے کتنا تناؤ محسوس کیا؟';

  @override
  String get homeStressVeryLittle => 'بہت کم';

  @override
  String get homeStressSome => 'کچھ';

  @override
  String get homeStressQuiteALot => 'کافی زیادہ';

  @override
  String get homeChooseOne => 'ایک چنیں';

  @override
  String get homeOptional => 'اختیاری';

  @override
  String get homeNoteLabel => 'کچھ یاد رکھنا چاہتے ہیں؟ (اختیاری)';

  @override
  String get homeNoteHint => 'آج کے بارے میں ایک لفظ یا چند سطریں';

  @override
  String get homeNoteHelper => 'یہ نوٹ صرف آپ دیکھ سکتے ہیں۔';

  @override
  String get homeCheckInPrivacy =>
      'چیک اِن وقت کے ساتھ آپ کو اپنے انداز سمجھنے میں مدد دیتے ہیں۔ یہ صرف آپ کے لیے نجی ہیں اور تشخیص نہیں ہیں۔ جو چاہیں چھوڑ دیں۔';

  @override
  String get homeSupportSheetTitle => 'آپ کو اس کا اکیلے سامنا نہیں کرنا';

  @override
  String get homeSupportSheetBody =>
      'آپ کا چیک اِن محفوظ ہو گیا ہے۔ آپ نے جو لکھا وہ واقعی بہت مشکل لگتا ہے۔ اگر آپ خود کو نقصان پہنچانے کے خیالات پر عمل کر سکتے ہیں، یا آپ اس وقت محفوظ نہیں ہیں، تو براہِ کرم ابھی کسی سے بات کریں۔';

  @override
  String get homeCall => 'کال کریں';

  @override
  String get homeMoreHelp => 'ابھی مدد لینے کے مزید طریقے';

  @override
  String get homeBackToHome => 'ہوم پر واپس';

  @override
  String get homeNotEmergency =>
      'Mettafy ایمرجنسی سروس نہیں ہے اور چیک اِن کی نگرانی نہیں کرتا۔';

  @override
  String get homeConnectionError => 'اپنا کنکشن دیکھیں اور دوبارہ کوشش کریں۔';

  @override
  String get homeMarkAllRead => 'سب کو پڑھا ہوا نشان زد کریں';

  @override
  String get homeNotificationSettings => 'اطلاعات کی ترتیبات';

  @override
  String get homeNotificationsNew => 'نئی';

  @override
  String get homeNotificationsEarlier => 'پہلے کی';

  @override
  String get homeAllCaughtUpSentence => 'آپ نے سب کچھ دیکھ لیا ہے۔';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آپ کے پچھلی بار دیکھنے کے بعد $count نئی۔',
      one: 'آپ کے پچھلی بار دیکھنے کے بعد 1 نئی۔',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title۔ $body۔ $when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return 'نہ پڑھی گئی۔ $title۔ $body۔ $when';
  }

  @override
  String get homeNotificationPrivacy =>
      'اطلاعات آپ کی لاک اسکرین پر کبھی نتائج، ماہرین کے نام یا بات چیت کا متن نہیں دکھاتیں۔';

  @override
  String get homeFilterAll => 'سب';

  @override
  String get homeFilterUnread => 'نہ پڑھی گئی';

  @override
  String homeFilterUnreadCount(int count) {
    return 'نہ پڑھی گئی · $count';
  }

  @override
  String get homeAllCaughtUp => 'آپ نے سب کچھ دیکھ لیا ہے';

  @override
  String get homeAllCaughtUpBody =>
      'نئی یاد دہانیاں اور اپڈیٹس یہاں نظر آئیں گی۔';

  @override
  String get homeNothingHereYet => 'یہاں ابھی کچھ نہیں';

  @override
  String get homeNothingHereYetBody =>
      'یاد دہانیاں، اپائنٹمنٹ کی اپڈیٹس اور آپ کا ہفتہ وار جائزہ یہاں نظر آئیں گے۔';

  @override
  String get homeShowAll => 'سب دکھائیں';

  @override
  String get homeNotificationsLoadError => 'ہم آپ کی اطلاعات لوڈ نہیں کر سکے';

  @override
  String get homeJustNow => 'ابھی ابھی';

  @override
  String homeMinutesAgo(int minutes) {
    return '$minutes منٹ پہلے';
  }

  @override
  String homeHoursAgo(int hours) {
    return '$hours گھنٹے پہلے';
  }

  @override
  String get homeYesterday => 'کل';

  @override
  String get homeSkyNoteWaiting =>
      'کل رات آپ نے اپنے لیے جو نوٹ لکھا تھا، وہ نیچے آپ کا انتظار کر رہا ہے۔';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes منٹ',
      one: '1 منٹ',
    );
    return 'اس ہفتے $_temp0 کی مشق۔ ہر لمحہ جُڑتا جاتا ہے۔';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن',
      one: '1 دن',
    );
    return 'اس ہفتے آپ نے $_temp0 چیک اِن کیا۔';
  }

  @override
  String get homeSkyFresh => 'آج ایک چھوٹا قدم ہی کافی ہے۔';

  @override
  String get homeSkyCaredToday => 'آج آپ اپنے لیے وقت نکال چکے ہیں۔';

  @override
  String get homeMoodReplyLow =>
      'بتانے کا شکریہ۔ آج کے دن کو ہلکا اور نرم رکھتے ہیں۔';

  @override
  String get homeMoodReplyOkay =>
      'چیک اِن کا شکریہ۔ یہ رہا آپ کے لیے کچھ پُرسکون سا۔';

  @override
  String get homeMoodReplyHigh =>
      'بہت خوب۔ آئیے اس احساس کو کچھ دیر اور قائم رکھیں۔';

  @override
  String get homeSupportStripTitle => 'کسی سے بات کرنی ہے؟';

  @override
  String get homeSupportStripBody =>
      'مفت اور رازدارانہ مدد کسی بھی وقت موجود ہے۔';

  @override
  String get homeSupportStripAction => 'مدد';

  @override
  String get homeMomentEyebrow => 'آج کا آپ کا لمحہ';

  @override
  String get homeMomentWhyLow =>
      'چھوٹا اور ٹھہرا ہوا، جب دل بوجھل ہو۔ اس میں کچھ بھی صحیح یا غلط نہیں۔';

  @override
  String get homeMomentWhyHigh =>
      'رُک کر محسوس کریں تو اچھے لمحے دیر تک رہتے ہیں۔';

  @override
  String get homeMomentDone =>
      'آج کا ہو گیا۔ اس سے زیادہ جو بھی ہو، وہ بونس ہے۔';

  @override
  String get homeMomentBegin => 'شروع کریں';

  @override
  String get homeMomentOtherIdeas => 'اور خیالات';

  @override
  String get homeMomentFewerIdeas => 'کم خیالات';

  @override
  String get homeMomentOrIfYouPrefer => 'یا، اگر آپ چاہیں';

  @override
  String get homeMomentAllDone =>
      'آج کا منصوبہ پورا ہو گیا۔ اس سے زیادہ جو بھی ہو، وہ بونس ہے۔';

  @override
  String get homeMomentExplore => 'مشقیں دیکھیں';

  @override
  String get homeSkyTitle => 'آپ کا آسمان';

  @override
  String get homeSkyStay => 'ستارے رہتے ہیں۔ ہمیشہ۔';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اب تک دیکھ بھال کے $count لمحے',
      one: 'اب تک دیکھ بھال کا 1 لمحہ',
      zero: 'آپ کا پہلا ستارہ بس ایک لمحہ دور ہے',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return 'ہر مشق اور چیک اِن سے ایک ستارہ جُڑتا ہے۔ $next ستارے ہونے پر ایک نیا جھرمٹ بنے گا۔';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ستارے',
      one: '1 ستارہ',
    );
    return '$_temp0، دیکھ بھال کے ہر لمحے کے لیے ایک';
  }

  @override
  String get homeFollowEyebrow => 'پچھلی بات کو آگے بڑھاتے ہوئے';

  @override
  String get homeFollowBetter => 'سوچا تھا اس سے بہتر رہا';

  @override
  String get homeFollowStill => 'ابھی بھی ذہن میں ہے';

  @override
  String get homeFollowTalk => 'اس پر بات کریں';

  @override
  String get homeFollowBetterReply =>
      'خوشی ہوئی کہ جتنا ڈر تھا، اس سے بہتر رہا۔ اگلی بار کے لیے یاد رکھنے کی بات ہے۔';

  @override
  String get homeFollowStillReply =>
      'کوئی بات نہیں۔ چند منٹ کے لیے اسے ایک طرف رکھ دینا مدد کر سکتا ہے، یا ہم اس پر بات کر سکتے ہیں۔';

  @override
  String get homePatternEyebrow => 'آپ کا پیٹرن بن رہا ہے';

  @override
  String get homePatternBadge =>
      'آپ کی سب سے زیادہ مدد کس چیز سے ہوتی ہے · جلد آ رہا ہے';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اور چیک اِن',
      one: 'ایک اور چیک اِن',
    );
    return '$_temp0 کے بعد آپ کا پہلا پیٹرن یہاں نظر آئے گا، جیسے کون سی مشق آپ کی شاموں کو بہتر بناتی ہے۔';
  }

  @override
  String get homePatternReadyTitle => 'آپ کا پہلا پیٹرن تیار ہے';

  @override
  String get homePatternReadyBody =>
      'اپنے ہی چیک اِن سے دیکھیں کہ آپ کے دن عام طور پر کن چیزوں سے بہتر ہوتے ہیں۔';

  @override
  String get homeThoughtEyebrow => 'آج کا خیال';

  @override
  String get homeThoughtAnother => 'ایک اور خیال';

  @override
  String get homeThought1Head => 'نام دیں، تو سنبھالنا آسان۔';

  @override
  String get homeThought1Body =>
      'کسی احساس کو لفظوں میں کہنے سے وہ کچھ چھوٹا لگ سکتا ہے۔';

  @override
  String get homeThought2Head => 'آرام بھی کام کا حصہ ہے۔';

  @override
  String get homeThought2Body =>
      'ابھی تھوڑا رُکنا ہی بعد میں چلتے رہنے کا طریقہ ہے۔';

  @override
  String get homeThought3Head => 'آپ کی سانس ہمیشہ آپ کے ساتھ ہے۔';

  @override
  String get homeThought3Body =>
      'آہستہ سانس چھوڑنے سے جسم پُرسکون ہونے لگتا ہے۔';

  @override
  String get homeThought4Head => 'چھوٹا بھی معنی رکھتا ہے۔';

  @override
  String get homeThought4Body => 'اپنے لیے دو منٹ کی نرمی بھی نرمی ہی ہے۔';

  @override
  String get homeThought5Head => 'احساسات مہمان ہیں۔';

  @override
  String get homeThought5Body =>
      'وہ آتے ہیں، کچھ دیر ٹھہرتے ہیں، اور پھر چلے جاتے ہیں۔';

  @override
  String get homeThought6Head => 'خود سے دوست کی طرح پیش آئیں۔';

  @override
  String get homeThought6Body =>
      'جس دوست کا دن آپ جیسا گزرا ہو، اس سے آپ کیا کہیں گے؟ وہی بات خود سے کہہ کر دیکھیں۔';

  @override
  String get homeThought7Head => 'ایک اچھی بات پر دھیان دیں۔';

  @override
  String get homeThought7Body =>
      'اس کا بڑا ہونا ضروری نہیں۔ ایک گرم کپ، ایک پیارا لفظ، تھوڑا سا آسمان۔';

  @override
  String get homeNoteEyebrowWrite => 'کل صبح کے لیے خود کو ایک نوٹ';

  @override
  String get homeNoteEyebrowRead => 'کل رات کا ایک نوٹ';

  @override
  String get homeNotePrompt => 'صبح کے لیے ایک پیاری سی سطر لکھ چھوڑیں';

  @override
  String get homeTomorrowNoteHint => 'آج آپ نے سب سنبھال لیا۔ آرام سے چلیں۔';

  @override
  String get homeNoteSave => 'کل کے لیے رکھیں';

  @override
  String get homeNoteSaved =>
      'محفوظ ہو گیا۔ جاگنے پر یہ آپ کا انتظار کر رہا ہوگا۔';

  @override
  String get homeNoteChange => 'نیا لکھیں';

  @override
  String homeNoteWritten(String time) {
    return 'آپ نے $time پر لکھا';
  }

  @override
  String get homeNoteNotSaved =>
      'آپ کا نوٹ محفوظ نہیں ہوا۔ براہِ کرم دوبارہ کوشش کریں۔';

  @override
  String get homeRhythmTitle => 'ہلکا سا چیک اِن کس وقت ہو؟';

  @override
  String get homeRhythmBody =>
      'صرف آپ کے چنے ہوئے وقت پر، دن میں دو بار سے زیادہ کبھی نہیں۔ آپ اسے کسی بھی وقت ترتیبات میں بدل سکتے ہیں۔';

  @override
  String get homeRhythmMornings => 'صبح';

  @override
  String get homeRhythmEvenings => 'شام';

  @override
  String get homeRhythmBoth => 'دونوں';

  @override
  String get homeRhythmNotNow => 'ابھی نہیں';

  @override
  String get homeRhythmSaved =>
      'ہو گیا۔ آپ اوقات کسی بھی وقت ترتیبات میں بدل سکتے ہیں۔';

  @override
  String get homeRhythmOff =>
      'کوئی چیک اِن نہیں۔ جب بھی آپ کھولیں، Mettafy یہیں ہے۔';

  @override
  String homeCompany(int count) {
    return 'پچھلے ایک گھنٹے میں $count لوگوں نے Mettafy کے ساتھ سکون کا ایک لمحہ گزارا';
  }

  @override
  String get homeWeekMoodDays => 'جن دنوں آپ نے چیک اِن کیا، ان کا موڈ';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day: $mood';
  }

  @override
  String get homeWeekNoCheckIn => 'کوئی چیک اِن نہیں';

  @override
  String homeTomorrowEyebrow(String day) {
    return 'کل · $day';
  }

  @override
  String get homeTomorrowWaits => 'جب بھی آپ تیار ہوں، یہ یہیں ہوگا۔';

  @override
  String get insRangeWeek => 'ہفتہ';

  @override
  String get insRangeMonth => 'مہینہ';

  @override
  String get insRangeQuarter => '3 مہینے';

  @override
  String get insRangeWeekPhrase => 'اس ہفتے';

  @override
  String get insRangeMonthPhrase => 'پچھلے چار ہفتوں';

  @override
  String get insRangeQuarterPhrase => 'پچھلے تین مہینوں';

  @override
  String insPeriod(String start, String end) {
    return '$start سے $end تک';
  }

  @override
  String get insMetricMood => 'موڈ';

  @override
  String get insMetricSleep => 'نیند';

  @override
  String get insMetricStress => 'تناؤ';

  @override
  String get insMetricEnergy => 'توانائی';

  @override
  String get insMetricPractice => 'مشق';

  @override
  String get insMetricCheckins => 'چیک اِن';

  @override
  String get insLegendMood => 'موڈ، آپ کی اپنی درجہ بندی';

  @override
  String get insLegendSleep => 'نیند، گھنٹے (اندازاً)';

  @override
  String get insLegendStress => 'تناؤ، آپ کی اپنی درجہ بندی';

  @override
  String get insLegendEnergy => 'توانائی، آپ کی اپنی درجہ بندی';

  @override
  String get insLegendPractice => 'مشق، منٹ';

  @override
  String get insLegendCheckins => 'چیک اِن';

  @override
  String insMinutes(int count) {
    return '$count منٹ';
  }

  @override
  String get insCheckedIn => 'چیک اِن کیا';

  @override
  String get insNoCheckIn => 'کوئی چیک اِن نہیں';

  @override
  String insDaysOfTotal(int count, int total) {
    return '$total میں سے $count دن';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$total میں سے $count';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return '$hours گھنٹے $minutes منٹ';
  }

  @override
  String get insYouAddedNote => 'آپ نے ایک نوٹ لکھا۔';

  @override
  String get insUsualForming => 'آپ کی معمول کی حد ابھی بن رہی ہے۔';

  @override
  String insUsualClose(String value) {
    return 'آپ کے معمول ($value) کے قریب۔';
  }

  @override
  String insUsualLower(String value) {
    return 'آپ کے معمول ($value) سے تھوڑا کم۔';
  }

  @override
  String insUsualHigher(String value) {
    return 'آپ کے معمول ($value) سے تھوڑا زیادہ۔';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric: $range میں کوئی اندراج نہیں۔';
  }

  @override
  String insChartSummary(
    String metric,
    String range,
    String low,
    String lowDay,
    String high,
    String highDay,
    String baseline,
  ) {
    return '$range میں $metric۔ سب سے کم $low ($lowDay)، سب سے زیادہ $high ($highDay)۔ $baseline';
  }

  @override
  String insChartEvent(String day, String note) {
    return '$day، $note';
  }

  @override
  String insChartWithMarkers(String summary, String markers) {
    return '$summary نشان زد: $markers';
  }

  @override
  String get insSeeTrend => 'رجحان دیکھیں';

  @override
  String get insFindProfessional => 'ماہر تلاش کریں';

  @override
  String get insSignInToContinue => 'جاری رکھنے کے لیے سائن اِن کریں';

  @override
  String get insStateReady => 'ڈیٹا کے ساتھ خلاصہ';

  @override
  String get insStateLoading => 'لوڈ ہو رہا ہے';

  @override
  String get insStateEmpty => 'خالی · ابھی کوئی چیک اِن نہیں';

  @override
  String get insStateInsufficient => 'بنیاد بن رہی ہے · 3 سے کم چیک اِن';

  @override
  String get insStateConsent => 'رجحانات کے لیے رضامندی درکار';

  @override
  String get insStateUpgrade => 'Mettafy Pro درکار · 3 مہینوں کا منظر';

  @override
  String get insStateError => 'خرابی';

  @override
  String get insSectionMoodStress => 'موڈ اور تناؤ';

  @override
  String get insSectionMoodStressDesc =>
      'اوسط، اور کتنے دن آپ نے نوٹ لکھا (نوٹ کبھی نہیں)';

  @override
  String get insSectionSleep => 'نیند';

  @override
  String get insSectionSleepDesc =>
      'اوسط گھنٹے، اور وہ راتیں جو آپ کے معمول سے کم رہیں';

  @override
  String get insSectionPractice => 'مشق اور معمول';

  @override
  String get insSectionPracticeDesc => 'سیشن اور منٹ';

  @override
  String get insSectionCheckins => 'چیک اِن کی باقاعدگی';

  @override
  String get insSectionCheckinsDesc => 'آپ نے کتنے دن چیک اِن کیا';

  @override
  String get insSectionNotes => 'آپ کے چیک اِن نوٹس';

  @override
  String get insSectionNotesDesc =>
      'شروع میں بند۔ جب تک آپ شامل نہ کریں، نوٹس نجی رہتے ہیں';

  @override
  String get insSectionScreenings => 'اسکریننگ کے نتائج';

  @override
  String get insSectionScreeningsDesc =>
      'صرف تازہ ترین نتائج۔ یہ اسکریننگ کا نتیجہ ہے، تشخیص نہیں';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary $metric سے موازنہ: $reading';
  }

  @override
  String get insLegendUsualRange => 'آپ کی معمول کی حد';

  @override
  String get insLegendNoted => 'جو آپ نے نوٹ کیا';

  @override
  String get insTableUsualForming => 'معمول ابھی بن رہا ہے';

  @override
  String get insTableNearUsual => 'معمول کے قریب';

  @override
  String get insTableAboveUsual => 'معمول سے زیادہ';

  @override
  String get insTableBelowUsual => 'معمول سے کم';

  @override
  String get insTableDay => 'دن';

  @override
  String get insTableDate => 'تاریخ';

  @override
  String get insTableCompared => 'معمول سے موازنہ';

  @override
  String get insTableNoEntry => 'کوئی اندراج نہیں';

  @override
  String get insTableNotEstimated => 'اندازہ نہیں لگایا گیا';

  @override
  String get insTimeRange => 'مدت';

  @override
  String get insCaptionWeek => 'یہ ہفتہ';

  @override
  String get insCaptionMonth => 'پچھلے 4 ہفتے';

  @override
  String get insCaptionQuarter => 'پچھلے 3 مہینے';

  @override
  String insOpenTrend(String metric) {
    return '$metric، تفصیلی رجحان کھولیں';
  }

  @override
  String insCheckinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count چیک اِن',
      one: '1 چیک اِن',
    );
    return '$_temp0';
  }

  @override
  String insTwoSentences(String first, String second) {
    return '$first $second';
  }

  @override
  String get insOutOfFive => 'از 5';

  @override
  String insUsualFormingProgress(String progress) {
    return 'معمول کی حد بن رہی ہے · $progress';
  }

  @override
  String get insHeatLess => 'کم';

  @override
  String get insHeatMoreMinutes => 'زیادہ منٹ';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return 'پچھلے $total دنوں میں سے $days دن مشق کی';
  }

  @override
  String get insCheckinConsistency => 'چیک اِن کی باقاعدگی';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return 'پچھلے $total دنوں میں سے $days دن چیک اِن کیا';
  }

  @override
  String get insMissedDaysNote =>
      'کچھ دن چھوٹ جانا بالکل ٹھیک ہے۔ رجحانات صرف موجود ڈیٹا استعمال کرتے ہیں اور خالی جگہوں کو کبھی اندازوں سے نہیں بھرتے۔';

  @override
  String get insPersonalGoals => 'ذاتی اہداف';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title: $caption';
  }

  @override
  String get insHowWorkedOut => 'یہ کیسے نکالا گیا';

  @override
  String get insHideHowWorkedOut => 'یہ کیسے نکالا گیا، چھپائیں';

  @override
  String get insFactUsed => 'کیا استعمال ہوا';

  @override
  String get insFactWhen => 'کب';

  @override
  String get insFactMayMean => 'اس کا مطلب کیا ہو سکتا ہے';

  @override
  String get insFactCannotTell => 'یہ کیا نہیں بتا سکتا';

  @override
  String get insNotNow => 'ابھی نہیں';

  @override
  String get insReviewPromptNote =>
      'یہ ایک مشورہ ہے، تشخیص نہیں۔ جب تک آپ نہ چاہیں، کچھ بھی شیئر نہیں ہوتا۔';

  @override
  String get insInsufficientTitle => 'رجحان کے لیے تقریباً کافی ہے';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count چیک اِن',
      one: 'ایک چیک اِن',
      zero: 'کوئی چیک اِن نہیں',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اور',
      one: 'ایک اور',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return 'اب تک $soFar۔ $more، اور ہم اندازے کے بغیر آپ کی پہلی لکیر بنا سکیں گے۔';
  }

  @override
  String get insCheckInNow => 'ابھی چیک اِن کریں';

  @override
  String get insInsufficientNote =>
      'ہم خالی جگہوں کو کبھی اندازوں سے نہیں بھرتے۔';

  @override
  String get insConsentTitle => 'رجحانات اور جائزے آن کریں';

  @override
  String get insConsentBody =>
      'جائزے آپ کے اپنے چیک اِن اور مشق کا آپ کے معمول سے موازنہ کرتے ہیں اور پیٹرن دکھاتے ہیں۔ کسی کے ساتھ کچھ بھی شیئر نہیں ہوتا۔';

  @override
  String get insConsentCta => 'جائزے آن کریں';

  @override
  String get insConsentNote =>
      'آپ رازداری کی ترتیبات میں اسے کسی بھی وقت بند کر سکتے ہیں۔';

  @override
  String get insErrorTitle => 'ہم آپ کے جائزے لوڈ نہیں کر سکے';

  @override
  String get insErrorBody =>
      'یہ ہماری طرف یا کنکشن کا مسئلہ ہے۔ آپ کا ڈیٹا محفوظ ہے۔';

  @override
  String get insTryAgain => 'دوبارہ کوشش کریں';

  @override
  String get insErrorNote =>
      'اب بھی کام نہیں کر رہا؟ جو چیک اِن آپ ابھی کریں گے، وہ ہمارے واپس آتے ہی شامل ہو جائیں گے۔';

  @override
  String get insEmptyTitle => 'آپ کے رجحانات یہاں سے شروع ہوتے ہیں';

  @override
  String get insEmptyBody =>
      'چند بار چیک اِن کریں، تو یہ صفحہ آپ کے اپنے پیٹرن سے بھر جائے گا: موڈ، نیند اور مشق۔';

  @override
  String get insEmptyCta => 'پہلا چیک اِن کریں';

  @override
  String get insEmptyNote => 'اس میں تقریباً دس سیکنڈ لگتے ہیں۔';

  @override
  String insCheckinsDone(int done, int total) {
    return '$total میں سے $done چیک اِن مکمل';
  }

  @override
  String get insLoading => 'آپ کے جائزے لوڈ ہو رہے ہیں';

  @override
  String get insStatePickerTitle => 'جائزوں کی حالت کا پیش منظر';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first اور $second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day: $note';
  }

  @override
  String get insCompareWith => 'موازنہ کریں';

  @override
  String get insUsualFormingTitle => 'آپ کی معمول کی حد ابھی بن رہی ہے';

  @override
  String insUsualFormingBody(String metric) {
    return 'ہم اسے $metric کی 14 دن کی درجہ بندی سے طے کرتے ہیں۔ تب تک لکیر صرف وہی دکھاتی ہے جو آپ نے درج کیا، اور ہم کوئی موازنہ نہیں کرتے۔';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return 'معمول کی حد: $progress';
  }

  @override
  String insDaysAWeek(String count) {
    return 'ہفتے میں $count دن';
  }

  @override
  String insPerWeek(String value) {
    return 'ہفتے میں $value';
  }

  @override
  String get insComparedWithUsual => 'آپ کے معمول سے موازنہ';

  @override
  String get insYourUsual => 'آپ کا معمول';

  @override
  String get insUsualExplained =>
      'آپ کا معمول اس ہفتے سے پہلے کے چار ہفتوں میں آپ کے اپنے اندراجات کا درمیانی درجہ ہے۔';

  @override
  String get insExplainShows => 'یہ کیا دکھاتا ہے';

  @override
  String get insExplainNotShow => 'یہ کیا نہیں دکھاتا';

  @override
  String get insExplainNext => 'آگے آپ کیا کر سکتے ہیں';

  @override
  String get insThingsNoted => 'جو باتیں آپ نے نوٹ کیں';

  @override
  String get insNothingNoted =>
      'اس مدت میں کچھ نوٹ نہیں کیا گیا۔ جن دنوں آپ چیک اِن میں نوٹ لکھتے ہیں، وہ یہاں اور چارٹ پر نشان زد ہوتے ہیں؛ نوٹ خود نجی رہتا ہے۔';

  @override
  String get insKeepItGoing => 'یوں ہی جاری رکھیں';

  @override
  String get insRelatedActivities => 'متعلقہ سرگرمیاں';

  @override
  String insActivityMeta(int minutes, String category) {
    return '$minutes منٹ · $category';
  }

  @override
  String get insShareView => 'یہ منظر کسی ماہر کے ساتھ شیئر کریں';

  @override
  String get insReportWeekly => 'ہفتہ وار رپورٹ';

  @override
  String get insReportMonthly => 'ماہانہ رپورٹ';

  @override
  String get insReportQuarterly => 'تین ماہ کا خلاصہ';

  @override
  String get insExportCopied =>
      'خلاصہ کاپی ہو گیا۔ اس ورژن میں PDF ایکسپورٹ ابھی تیار نہیں۔';

  @override
  String get insQuarterlyUpgradeTitle =>
      'سہ ماہی رپورٹ Mettafy Pro کے ساتھ ملتی ہے';

  @override
  String get insUseMonthlyReport => 'ماہانہ رپورٹ استعمال کریں';

  @override
  String get insReportLoadFailed => 'ہم آپ کی رپورٹ لوڈ نہیں کر سکے';

  @override
  String get insCheckConnection => 'اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get insReportLoading => 'آپ کی رپورٹ لوڈ ہو رہی ہے';

  @override
  String get insStatCheckins => 'چیک اِن';

  @override
  String get insStatPractice => 'مشق';

  @override
  String get insStatAvgSleep => 'اوسط نیند';

  @override
  String get insWentWell => 'کیا اچھا رہا';

  @override
  String get insWorthNoticing => 'قابلِ توجہ';

  @override
  String get insSuggestionNextWeek => 'اگلے ہفتے کے لیے مشورہ';

  @override
  String get insSuggestion => 'مشورہ';

  @override
  String get insUpdateRoutine => 'میرا معمول اپ ڈیٹ کریں';

  @override
  String get insTryIt => 'آزمائیں';

  @override
  String get insReportFootnote =>
      'آپ کے اپنے چیک اِن اور سرگرمی سے تیار کیا گیا۔ یہ طبی جانچ نہیں ہے۔ ہفتہ وار، ماہانہ اور تین ماہ کی رپورٹیں اسی انداز میں ہوتی ہیں۔';

  @override
  String get insShareWithPro => 'کسی ماہر کے ساتھ شیئر کریں';

  @override
  String get insShareIntro =>
      'چنیں کہ کیا شامل ہو۔ جب تک آپ نیچے رضامندی نہ دیں، کچھ نہیں بھیجا جاتا، اور آپ بعد میں رسائی واپس لے سکتے ہیں۔';

  @override
  String insSharedWith(String name) {
    return '$name کے ساتھ شیئر کیا گیا';
  }

  @override
  String get insSharedWithGeneric => 'آپ کے ماہر کے ساتھ شیئر کیا گیا';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'وہ $period کے لیے صرف وہی $count حصے دیکھ سکتے ہیں جو آپ نے چنے۔',
      one: 'وہ $period کے لیے صرف وہی 1 حصہ دیکھ سکتے ہیں جو آپ نے چنا۔',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => 'واپس لیں';

  @override
  String get insWithdrawn => 'رسائی واپس لے لی گئی۔ خلاصہ اب شیئر نہیں ہے۔';

  @override
  String get insWhatToInclude => 'کیا شامل کریں';

  @override
  String get insSendTo => 'کسے بھیجیں';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · آپ کی کیئر ٹیم';
  }

  @override
  String get insNobodyDownload => 'کسی کو نہیں، مجھے اسے ڈاؤن لوڈ کرنا ہے';

  @override
  String get insKeepCopy => 'اپنے لیے ایک کاپی رکھیں';

  @override
  String get insPreviewWhatTheySee => 'دیکھیں کہ انہیں کیا نظر آئے گا';

  @override
  String get insPreview => 'پیش منظر';

  @override
  String get insChooseOneSection => 'جاری رکھنے کے لیے کم از کم ایک حصہ چنیں۔';

  @override
  String get insShareSummary => 'خلاصہ شیئر کریں';

  @override
  String get insExportPdf => 'PDF ایکسپورٹ کریں';

  @override
  String insConsentAgree(String name) {
    return 'میں یہ خلاصہ $name کے ساتھ شیئر کرنے پر رضامند ہوں۔';
  }

  @override
  String get insConsentDetail =>
      'وہ صرف اوپر والے حصے دیکھیں گے۔ رازداری کی ترتیبات میں رسائی کسی بھی وقت واپس لی جا سکتی ہے۔';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => 'منتخب';

  @override
  String get insNotChecked => 'غیر منتخب';

  @override
  String get insPreviewNotes => 'اس مدت کے آپ کے چیک اِن نوٹس، مکمل طور پر۔';

  @override
  String get insPreviewScreenings =>
      'آپ کے تازہ ترین اسکریننگ نتائج۔ یہ اسکریننگ کا نتیجہ ہے، تشخیص نہیں۔';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return '$name کی رضامندی سے شیئر کیا گیا خود رپورٹ کردہ ڈیٹا۔ یہ طبی جانچ نہیں ہے۔';
  }

  @override
  String insNotIncluded(String sections) {
    return 'شامل نہیں: $sections۔';
  }

  @override
  String get insNotIncludedNothing => 'شامل نہیں: کچھ بھی نہیں چھوڑا گیا۔';

  @override
  String get insTitle => 'جائزے';

  @override
  String get insWhatWeNoticed => 'ہم نے کیا دیکھا';

  @override
  String get insOverviewFootnote =>
      'آپ کے اپنے چیک اِن اور سرگرمی سے تیار کیا گیا۔ یہ طبی جانچ نہیں ہے۔';

  @override
  String get insViewAsChart => 'چارٹ کی صورت میں دیکھیں';

  @override
  String get insViewAsTable => 'ٹیبل کی صورت میں دیکھیں';

  @override
  String get insDownloadPdf => 'PDF کے طور پر ڈاؤن لوڈ کریں';

  @override
  String get insWebSubtitle =>
      'آپ کے اپنے پیٹرن، آپ کے معمول کے مقابلے میں۔ آپ کے چیک اِن اور سرگرمی سے تیار کیے گئے۔';

  @override
  String get insPreviewStates => 'جائزوں کی حالتوں کا پیش منظر';

  @override
  String get insStatCheckinDays => 'چیک اِن کے دن';

  @override
  String get insStatAverageSleep => 'اوسط نیند';

  @override
  String get insStatAverageMood => 'اوسط موڈ، 5 میں سے';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source۔ $period۔';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period۔ اسے اپنے پاس رکھیں یا اپنی کیئر ٹیم میں کسی کے ساتھ شیئر کریں۔';
  }

  @override
  String get insDownloadPdfShort => 'PDF ڈاؤن لوڈ کریں';

  @override
  String get onbTagline => 'دن بہ دن، زیادہ سکون اور ٹھہراؤ';

  @override
  String get onbSplashOpening => 'Mettafy کھل رہا ہے';

  @override
  String onbStepOf(int step, int total) {
    return 'مرحلہ $step از $total';
  }

  @override
  String get onbBack => 'واپس';

  @override
  String get onbSkip => 'چھوڑیں';

  @override
  String get onbContinue => 'جاری رکھیں';

  @override
  String get onbOptional => 'اختیاری';

  @override
  String get onbDone => 'ہو گیا';

  @override
  String get onbWelcomeOrbLabel => 'Mettafy ساتھی';

  @override
  String get onbWelcomeBody =>
      'آپ کے ذہن کا ساتھی: چیک اِن کریں، مشق کریں، اور جب چاہیں کسی ماہر سے رابطہ کریں۔';

  @override
  String get onbCreateAccount => 'اپنا اکاؤنٹ بنائیں';

  @override
  String get onbHaveAccount => 'میرا اکاؤنٹ پہلے سے ہے';

  @override
  String get onbWelcomeAdultsNote =>
      '18 سال اور اس سے زیادہ عمر کے بالغ افراد کے لیے۔ Mettafy آپ کی بہبود میں مدد کرتا ہے، ماہرانہ علاج کی جگہ نہیں لیتا۔';

  @override
  String get onbProSignInLink => 'ماہرین کا سائن اِن';

  @override
  String get onbAdminSignInLink => 'ایڈمن سائن اِن';

  @override
  String get onbWelcomeStoryTitle =>
      'روزمرہ ذہنی بہبود کے لیے ایک سمجھدار ساتھی';

  @override
  String get onbWelcomeStoryBody =>
      'اسکریننگ، روزانہ مشق اور انسانی دیکھ بھال، ایک پُرسکون جگہ پر۔ اپنے فون، ٹیبلٹ یا کمپیوٹر پر استعمال کریں۔';

  @override
  String get onbStoryTitle => 'چند سوال، تاکہ یہ آپ کا اپنا لگے';

  @override
  String get onbStoryBody =>
      'تقریباً پانچ منٹ۔ جس سوال کا جواب نہ دینا چاہیں اسے چھوڑ دیں، اور بعد میں اپنے فون پر وہیں سے جاری رکھیں۔';

  @override
  String get onbStoryPointPrivate => 'آپ کے جوابات صرف آپ کے لیے ہیں';

  @override
  String get onbStoryPointScreening =>
      'اسکریننگ آپ کی مدد کرتی ہے۔ یہ کبھی تشخیص نہیں کرتی';

  @override
  String get onbStoryPointDevices =>
      'یہاں شروع کریں، کسی بھی ڈیوائس پر مکمل کریں';

  @override
  String get onbStoryPointTwoStep => 'ہر سائن اِن پر دو مرحلوں کی تصدیق';

  @override
  String get onbAccountEye => 'اکاؤنٹ';

  @override
  String get onbAccountTitle => 'اپنا اکاؤنٹ بنائیں';

  @override
  String get onbAccountBody =>
      'آپ اپنی ای میل سے سائن اِن کرتے ہیں اور اکاؤنٹ بحال کرتے ہیں۔ اسے کوئی اور نہیں دیکھتا۔';

  @override
  String get onbAccountCta => 'اکاؤنٹ بنائیں';

  @override
  String get onbAccountErrorTitle => 'ہم آپ کا اکاؤنٹ نہیں بنا سکے';

  @override
  String get onbFirstNameLabel => 'پہلا نام';

  @override
  String get onbFirstNameHint => 'ہم آپ کو کس نام سے پکاریں؟';

  @override
  String get onbEmailLabel => 'ای میل ایڈریس';

  @override
  String get onbEmailHint => 'you@example.com';

  @override
  String get onbPasswordLabel => 'پاس ورڈ';

  @override
  String get onbPasswordHint => 'پاس ورڈ چنیں';

  @override
  String get onbPasswordHelper =>
      'کم از کم 12 حروف۔ ایک چھوٹا سا جملہ اچھا رہتا ہے۔';

  @override
  String get onbNameError => 'ہمیں بتائیں کہ آپ کو کیا پکاریں';

  @override
  String get onbEmailRequired => 'اپنا ای میل ایڈریس درج کریں';

  @override
  String get onbEmailInvalid =>
      'ای میل ایڈریس چیک کریں۔ یہ you@example.com جیسا ہونا چاہیے';

  @override
  String get onbPasswordError =>
      'کم از کم 12 حروف استعمال کریں۔ ایک چھوٹا سا جملہ اچھا رہتا ہے۔';

  @override
  String get onbLoginEye => 'لاگ اِن';

  @override
  String get onbLoginTitle => 'خوش آمدید، دوبارہ';

  @override
  String get onbLoginBody => 'وہیں سے شروع کریں جہاں چھوڑا تھا۔';

  @override
  String get onbLoginCta => 'لاگ اِن کریں';

  @override
  String get onbLoginForgot => 'پاس ورڈ بھول گئے؟';

  @override
  String get onbSignInStoryBody =>
      'وہیں سے شروع کریں جہاں چھوڑا تھا: آپ کا معمول، آپ کے چیک اِن اور جو کچھ آپ نے محفوظ کیا ہے۔';

  @override
  String get onbSignInEmailInvalid => 'ای میل ایڈریس چیک کریں';

  @override
  String get onbPasswordRequired => 'اپنا پاس ورڈ درج کریں';

  @override
  String get onbRecoveryCodeError => 'پورا ریکوری کوڈ درج کریں';

  @override
  String get onbCodeError => 'اپنی authenticator ایپ سے 6 ہندسے درج کریں';

  @override
  String get onbForgotToast =>
      'اگر اس ای میل کا اکاؤنٹ ہے تو ری سیٹ لنک بھیجا جا رہا ہے۔';

  @override
  String get onbProStoryTitle =>
      'آپ کے کلائنٹس، صرف اتنا جتنا انہوں نے شیئر کرنا چاہا';

  @override
  String get onbProStoryBody =>
      'اپائنٹمنٹس، شیئر کی گئی اسکریننگز اور کیئر پلان دیکھنے کے لیے اپنے Mettafy ورک اسپیس میں سائن اِن کریں۔';

  @override
  String get onbProStoryPointClients =>
      'آپ کیا دیکھ سکتے ہیں، یہ کلائنٹس طے کرتے ہیں';

  @override
  String get onbProStoryPointRecorded => 'ہر رسائی ریکارڈ ہوتی ہے';

  @override
  String get onbAdminStoryTitle => 'Mettafy کو محفوظ طریقے سے چلائیں';

  @override
  String get onbAdminStoryBody =>
      'مواد، پیمانے، لوگ اور پالیسیاں۔ ایڈمن کبھی نوٹس یا گفتگو کا متن نہیں دیکھتے۔';

  @override
  String get onbAdminStoryPointRoles => 'کردار کے مطابق رسائی، سرور پر نافذ';

  @override
  String get onbAdminStoryPointAudit =>
      'ہر کارروائی آڈٹ لاگ میں ریکارڈ ہوتی ہے';

  @override
  String get onbProSignInEye => 'ماہرین کا ورک اسپیس';

  @override
  String get onbProSignInTitle => 'اپنے ورک اسپیس میں سائن اِن کریں';

  @override
  String get onbProSignInBody =>
      'اپنا تصدیق شدہ ورک اکاؤنٹ استعمال کریں۔ آپ کے کلائنٹس کی حفاظت کے لیے اس کے بعد ایک دوسرا مرحلہ آتا ہے۔';

  @override
  String get onbAdminSignInEye => 'انتظامیہ';

  @override
  String get onbAdminSignInTitle => 'ایڈمن کنسول میں سائن اِن کریں';

  @override
  String get onbAdminSignInBody =>
      'اپنا ایڈمنسٹریٹر اکاؤنٹ استعمال کریں۔ ہر سائن اِن پر اس کے بعد ایک دوسرا مرحلہ آتا ہے۔';

  @override
  String get onbSignInErrorTitle => 'یہ کام نہیں ہوا';

  @override
  String get onbWorkEmailLabel => 'ورک ای میل';

  @override
  String get onbSignInPasswordHint => 'آپ کا پاس ورڈ';

  @override
  String get onbNewToMettafy => 'Mettafy پر نئے ہیں؟';

  @override
  String get onbCreateAnAccount => 'اکاؤنٹ بنائیں';

  @override
  String get onbWorkspaceAccountsNote =>
      'ورک اسپیس اکاؤنٹس تصدیق کے بعد Mettafy بناتا ہے۔ اگر آپ کو رسائی چاہیے تو اپنے ادارے کے ایڈمنسٹریٹر سے کہیں۔';

  @override
  String get onbTwoStepTitle => 'دو مرحلوں کی تصدیق';

  @override
  String get onbVerifyAndSignIn => 'تصدیق کریں اور سائن اِن کریں';

  @override
  String get onbUseAuthenticator =>
      'اس کے بجائے میری authenticator ایپ استعمال کریں';

  @override
  String get onbUseRecoveryCode => 'اس کے بجائے ریکوری کوڈ استعمال کریں';

  @override
  String get onbSecondStepEye => 'دوسرا مرحلہ';

  @override
  String get onbRecoveryTitle => 'ریکوری کوڈ درج کریں';

  @override
  String get onbCodeTitle => 'اپنی ایپ سے کوڈ درج کریں';

  @override
  String get onbRecoveryBody =>
      'وہ ریکوری کوڈز میں سے کوئی ایک استعمال کریں جو آپ نے تصدیق سیٹ اپ کرتے وقت محفوظ کیے تھے۔ ہر کوڈ ایک بار چلتا ہے۔';

  @override
  String get onbCodeBody =>
      'اپنی authenticator ایپ کھولیں اور Mettafy کے لیے دکھایا گیا 6 ہندسوں کا کوڈ لکھیں۔';

  @override
  String get onbRecoveryCodeLabel => 'ریکوری کوڈ';

  @override
  String get onbCodeLabel => '6 ہندسوں کا کوڈ';

  @override
  String get onbAdminTwoStepNote =>
      'ایڈمن اکاؤنٹس ہمیشہ دو مرحلوں کی تصدیق استعمال کرتے ہیں۔ نئی ڈیوائس سے سائن اِن آڈٹ لاگ میں ریکارڈ ہوتا ہے۔';

  @override
  String get onbProTwoStepNote =>
      'ماہرین کے اکاؤنٹس ہمیشہ دو مرحلوں کی تصدیق استعمال کرتے ہیں، کیونکہ وہ دوسروں کی شیئر کی گئی معلومات کھولتے ہیں۔';

  @override
  String get onbAgeEye => 'اہلیت';

  @override
  String get onbAgeTitle => 'کیا آپ کی عمر 18 سال یا اس سے زیادہ ہے؟';

  @override
  String get onbAgeBody =>
      'Mettafy بالغ افراد کے لیے بنایا گیا ہے۔ ہم ایک بار پوچھتے ہیں اور صرف آپ کا جواب محفوظ رکھتے ہیں۔';

  @override
  String get onbAgeYes => 'جی ہاں، میری عمر 18 یا اس سے زیادہ ہے';

  @override
  String get onbAgeNo => 'نہیں، میری عمر 18 سے کم ہے';

  @override
  String get onbUnderageTitle => 'Mettafy بالغ افراد کے لیے بنایا گیا ہے';

  @override
  String get onbUnderageBody =>
      'بتانے کا شکریہ۔ Mettafy 18 سال اور اس سے زیادہ عمر کے لوگوں کے لیے بنایا گیا ہے، اس لیے ہم آپ کا اکاؤنٹ نہیں بنا سکتے۔ آپ کی درج کی گئی تفصیلات ہم نے محفوظ نہیں کیں۔';

  @override
  String get onbUnderageSupportTitle => 'بات کرنے کے لیے کوئی، کسی بھی وقت';

  @override
  String get onbUnderageSupportBody =>
      'اگر دل بوجھل ہو تو مفت اور رازدارانہ مدد ابھی دستیاب ہے۔';

  @override
  String get onbGetHelp => 'مدد لیں';

  @override
  String get onbUnderageBackToStart => 'شروع پر واپس جائیں';

  @override
  String get onbUnderageWrongAnswer => 'میں نے غلط جواب چنا';

  @override
  String get onbLanguageEye => 'زبان';

  @override
  String get onbLanguageTitle => 'کون سی زبان آپ کو سب سے زیادہ فطری لگتی ہے؟';

  @override
  String get onbLanguageBody => 'آپ اسے ترتیبات میں کسی بھی وقت بدل سکتے ہیں۔';

  @override
  String get onbAccessTitle => 'آسانی اور رسائی';

  @override
  String get onbAccessBody => 'انہیں ابھی یا کسی بھی وقت ترتیبات میں سیٹ کریں۔';

  @override
  String get onbAccessLargerText => 'بڑا متن';

  @override
  String get onbAccessLargerTextBody => 'پوری ایپ میں بڑے حروف';

  @override
  String get onbAccessReduceMotion => 'حرکت کم کریں';

  @override
  String get onbAccessReduceMotionBody =>
      'کم اینیمیشن کے ساتھ پُرسکون اسکرینیں';

  @override
  String get onbAccessCaptions => 'کیپشنز اور تحریری متن';

  @override
  String get onbAccessCaptionsBody =>
      'ہر آڈیو اور ویڈیو سیشن پر دکھائے جاتے ہیں';

  @override
  String get onbIntroEye => 'یہ کیسے کام کرتا ہے';

  @override
  String get onbIntroTitle => 'Mettafy آپ کے ساتھ مل کر کیا کر سکتا ہے';

  @override
  String get onbIntroBody => 'چار طرح کی مدد، ایک ساتھ یا ایک ایک کر کے۔';

  @override
  String get onbIntroUnderstandTitle => 'جانیں کہ آپ کہاں ہیں';

  @override
  String get onbIntroUnderstandBody =>
      'بہبود کی مختصر جانچیں جو آپ کو ایک تصویر دیتی ہیں، کبھی تشخیص نہیں۔';

  @override
  String get onbIntroPractiseTitle => 'روزانہ تھوڑی مشق کریں';

  @override
  String get onbIntroPractiseBody =>
      'یوگا، سانس کی مشقیں، مراقبہ اور نیند میں مدد، آپ کے دن کے حساب سے۔';

  @override
  String get onbIntroThinkTitle => 'کھل کر سوچیں';

  @override
  String get onbIntroThinkBody =>
      'ایک AI ساتھی، جس سے آپ کسی بھی وقت باتیں کر کے چیزیں سلجھا سکتے ہیں۔';

  @override
  String get onbIntroPersonTitle => 'کسی انسان سے رابطہ کریں';

  @override
  String get onbIntroPersonBody =>
      'جب آپ انسانی دیکھ بھال چاہیں تو ماہرینِ نفسیاتی امراض، ماہرینِ نفسیات اور کاؤنسلر۔';

  @override
  String get onbGoalsEye => 'آپ کے اہداف';

  @override
  String get onbGoalsTitle => 'آپ کس چیز میں اضافہ چاہیں گے؟';

  @override
  String get onbGoalsBody =>
      'جتنے مناسب لگیں، چنیں۔ اسی سے آپ کا پہلا معمول بنتا ہے۔';

  @override
  String get onbGoalSleep => 'بہتر نیند';

  @override
  String get onbGoalCalm => 'زیادہ سکون';

  @override
  String get onbGoalStress => 'تناؤ سے نمٹنا';

  @override
  String get onbGoalMood => 'موڈ بہتر کرنا';

  @override
  String get onbGoalFocus => 'بہتر توجہ';

  @override
  String get onbGoalHabit => 'روزانہ کی عادت بنانا';

  @override
  String get onbConcernsEye => 'اس وقت';

  @override
  String get onbConcernsTitle => 'کیا آج کل کوئی بات آپ کے دل پر بوجھ ہے؟';

  @override
  String get onbConcernsBody => 'اختیاری۔ جو لاگو ہو، چنیں۔';

  @override
  String get onbConcernsWhy =>
      'ہم کیوں پوچھتے ہیں: یہ جوابات صرف مشوروں کو آپ کے مطابق بناتے ہیں۔ یہ تشخیص نہیں ہیں اور جب تک آپ نہ چاہیں، کبھی شیئر نہیں ہوتے۔';

  @override
  String get onbConcernWindingDown => 'آرام کرنے میں مشکل';

  @override
  String get onbConcernWorry => 'فکر جو ذہن سے نہیں جاتی';

  @override
  String get onbConcernLowEnergy => 'کم توانائی یا اداس موڈ';

  @override
  String get onbConcernLonely => 'تنہائی محسوس ہونا';

  @override
  String get onbConcernPressure => 'کام یا پڑھائی کا دباؤ';

  @override
  String get onbDayEye => 'آپ کا دن';

  @override
  String get onbDayTitle => 'آپ کا عام دن کیسا ہوتا ہے؟';

  @override
  String get onbDayBody => 'تاکہ مشورے ایسے وقت آئیں جو آپ کے لیے مناسب ہو۔';

  @override
  String get onbDayDesk => 'زیادہ تر میز پر';

  @override
  String get onbDayOnFeet => 'دن کا زیادہ تر وقت کھڑے یا چلتے ہوئے';

  @override
  String get onbDayShifts => 'شفٹیں یا بے قاعدہ اوقات';

  @override
  String get onbDayCaring => 'گھر پر دوسروں کی دیکھ بھال';

  @override
  String get onbDayStudying => 'پڑھائی';

  @override
  String get onbSleepEye => 'نیند';

  @override
  String get onbSleepTitle => 'اس مہینے آپ کی نیند کیسی رہی؟';

  @override
  String get onbSleepBody => 'وہ چنیں جو آپ سے سب سے زیادہ ملتا ہو۔';

  @override
  String get onbSleepWhy =>
      'نیند کے جوابات سے ہم آپ کے سونے سے پہلے آرام کا وقت طے کرتے ہیں۔ آپ اسے چھوڑ کر بعد میں شامل کر سکتے ہیں۔';

  @override
  String get onbSleepEasily => 'مجھے آسانی سے نیند آ جاتی ہے';

  @override
  String get onbSleepSlow => 'مجھے نیند آنے میں کچھ وقت لگتا ہے';

  @override
  String get onbSleepWakeNight => 'رات کو میری آنکھ کھل جاتی ہے';

  @override
  String get onbSleepWakeEarly => 'میری آنکھ بہت جلدی کھل جاتی ہے';

  @override
  String get onbSleepVaries => 'یہ بہت بدلتی رہتی ہے';

  @override
  String get onbExperienceEye => 'تجربہ';

  @override
  String get onbExperienceTitle => 'کیا آپ نے یوگا یا مراقبہ کیا ہے؟';

  @override
  String get onbExperienceBody =>
      'کوئی درست سطح نہیں ہوتی۔ ہم وہیں سے شروع کریں گے جہاں آپ ہیں۔';

  @override
  String get onbExperienceNew => 'دونوں میرے لیے نئے ہیں';

  @override
  String get onbExperienceYoga => 'تھوڑا یوگا';

  @override
  String get onbExperienceMeditation => 'تھوڑا مراقبہ';

  @override
  String get onbExperienceRegular => 'باقاعدہ مشق میرا معمول ہے';

  @override
  String get onbExperienceChair => 'مجھے بیٹھ کر یا کرسی پر مشق پسند ہے';

  @override
  String get onbExperienceChairNote => 'ہم پہلے کرسی والے اختیارات پیش کریں گے';

  @override
  String get onbPrefsEye => 'پسند';

  @override
  String get onbPrefsTitle => 'آپ کو کیا کرنا اچھا لگے گا؟';

  @override
  String get onbPrefsBody =>
      'شروع کرنے کے لیے چند چنیں۔ آپ کا معمول انہی پر مبنی ہو گا۔';

  @override
  String get onbPrefBreathing => 'سانس کی مشقیں';

  @override
  String get onbPrefMeditation => 'رہنمائی والا مراقبہ';

  @override
  String get onbPrefYoga => 'ہلکا یوگا';

  @override
  String get onbPrefSleepAudio => 'نیند کے لیے آڈیو';

  @override
  String get onbPrefJournalling => 'ڈائری لکھنے کے اشارے';

  @override
  String get onbPrefWalks => 'مختصر چہل قدمی';

  @override
  String get onbCheckEye => 'بہبود کی جانچ';

  @override
  String get onbAssessTitle => 'شروع کرنے کے لیے ایک مختصر جانچ';

  @override
  String get onbAssessBody =>
      'سولہ سوال، تقریباً پانچ منٹ۔ اس سے آپ کو ایک ابتدائی تصویر ملتی ہے اور آپ کا پلان آپ کے مطابق بنتا ہے۔';

  @override
  String get onbAssessCta => 'جانچ شروع کریں';

  @override
  String get onbAssessLater => 'یہ بعد میں کریں';

  @override
  String get onbAssessScreeningTitle => 'اسکریننگ، تشخیص نہیں';

  @override
  String get onbAssessScreeningBody =>
      'تشخیص صرف ایک مستند ماہر ہی کر سکتا ہے۔';

  @override
  String get onbAssessPauseTitle => 'جب چاہیں رک جائیں';

  @override
  String get onbAssessPauseBody =>
      'آپ کے جوابات محفوظ رہتے ہیں اور آپ واپس آ سکتے ہیں۔';

  @override
  String get onbAssessPrivateTitle => 'صرف آپ کے لیے';

  @override
  String get onbAssessPrivateBody =>
      'جب تک آپ شیئر نہ کریں، آپ کے جوابات کوئی نہیں دیکھتا۔';

  @override
  String get onbConsentEye => 'رضامندی اور رازداری';

  @override
  String get onbConsentTitle => 'آپ کا ڈیٹا، آپ کا فیصلہ';

  @override
  String get onbConsentBody =>
      'جانچ کے کام کرنے کے لیے پہلی دو ضروری ہیں۔ باقی آپ کی مرضی پر ہیں۔';

  @override
  String get onbConsentCta => 'متفق ہوں اور جاری رکھیں';

  @override
  String get onbConsentWhy =>
      'آپ ان میں سے کسی کو بھی ترتیبات میں بدل سکتے ہیں اور جب چاہیں اپنا ڈیٹا حذف کر سکتے ہیں۔';

  @override
  String get onbConsentProcess =>
      'میرے نتائج دکھانے کے لیے میرے جوابات پر کارروائی کریں';

  @override
  String get onbConsentProcessNote => 'بہبود کی جانچ کے لیے ضروری';

  @override
  String get onbConsentPersonalise =>
      'مشوروں کو میرے مطابق بنانے کے لیے میرے جوابات استعمال کریں';

  @override
  String get onbConsentPersonaliseNote => 'ذاتی مشوروں کے لیے ضروری';

  @override
  String get onbConsentCompanion => 'AI ساتھی کو میرے نتائج کا حوالہ دینے دیں';

  @override
  String get onbConsentResearch =>
      'گمنام ڈیٹا سے Mettafy کو بہتر بنانے میں مدد کریں';

  @override
  String get onbConsentNeeded =>
      'بہبود کی جانچ کے لیے پہلی دو ضروری ہیں۔ آپ جانچ کے بغیر بھی آگے بڑھ سکتے ہیں۔';

  @override
  String get onbContinueWithoutCheck => 'جانچ کے بغیر جاری رکھیں';

  @override
  String get onbMediaConsentTitle => 'آواز اور ویڈیو چیک اِن';

  @override
  String get onbMediaConsentNote => 'اختیاری · الگ سے پوچھا جاتا ہے';

  @override
  String get onbMediaConsentBody =>
      'اس سے آپ بعد میں مختصر رہنمائی والی ریکارڈنگز آزما سکتے ہیں۔ جب تک آپ خود شروع نہ کریں، کچھ ریکارڈ نہیں ہوتا؛ ریکارڈنگ نہ ہونے سے کچھ نہیں رکتا، اور آپ اسے کسی بھی وقت ترتیبات میں واپس لے سکتے ہیں۔';

  @override
  String onbQuestionOf(int number, int total) {
    return 'سوال $number از $total';
  }

  @override
  String get onbNextQuestion => 'اگلا سوال';

  @override
  String get onbPauseCheck => 'روکیں اور بعد میں مکمل کریں';

  @override
  String get onbSkipQuestion => 'یہ سوال چھوڑیں';

  @override
  String get onbFinishCheck => 'جانچ مکمل کریں';

  @override
  String get onbCheckPausedToast =>
      'آپ کے جوابات محفوظ ہیں۔ جانچ کسی بھی وقت \"جانچ\" سے دوبارہ شروع کریں۔';

  @override
  String get onbAnalysingTitle => 'آپ کے جوابات کو یکجا کیا جا رہا ہے';

  @override
  String get onbAnalysingBody =>
      'اس میں چند سیکنڈ لگتے ہیں۔ کچھ بھی آپ کے اکاؤنٹ سے باہر نہیں جاتا۔';

  @override
  String get onbAnalysingCta => 'میری ابتدائی تصویر دیکھیں';

  @override
  String get onbAnalysingReadyLabel => 'آپ کی ابتدائی تصویر تیار ہے';

  @override
  String get onbAnalysingWorking => 'کام جاری ہے';

  @override
  String get onbAnalysingReady => 'تیار';

  @override
  String get onbProfileEye => 'آپ کا بہبود پروفائل';

  @override
  String get onbProfileTitle => 'آپ کی ابتدائی تصویر';

  @override
  String get onbProfileBody =>
      'آج آپ نے جو بتایا اس کی بنیاد پر۔ یہ اسکریننگ ہے، تشخیص نہیں۔';

  @override
  String get onbProfileUnavailable =>
      'ہم ابھی آپ کی جانچ کا اسکور نہیں نکال سکے۔ آپ اسے کسی بھی وقت \"جانچ\" سے کر سکتے ہیں۔';

  @override
  String get onbRecsEye => 'آپ کے لیے تجویز کردہ';

  @override
  String get onbRecsTitle => 'ہمارا مشورہ ہے کہ آپ یہاں سے شروع کریں';

  @override
  String get onbRecsBody =>
      'آپ کا روزانہ کا منصوبہ اُن باتوں سے شروع ہوتا ہے جو آپ نے ہمیں بتائیں۔ اس کا ہر مشورہ بتاتا ہے کہ وہ وہاں کیوں ہے۔';

  @override
  String get onbRecsGoalBody =>
      'آپ نے یہ چنا۔ آپ کا روزانہ کا منصوبہ اسے مدِنظر رکھتا ہے۔';

  @override
  String get onbRecsNoGoals =>
      'آپ نے کوئی ہدف نہیں چنا، اس لیے آپ کا منصوبہ ایک ہلکے امتزاج سے شروع ہوتا ہے۔ پھر بھی ہر مشورہ بتاتا ہے کہ وہ وہاں کیوں ہے۔';

  @override
  String get onbRoutineEye => 'آپ کا پہلا معمول';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'ایک دن جو $minutes منٹ میں سما جائے',
      one: 'ایک دن جو 1 منٹ میں سما جائے',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => 'فی الحال ایک ہلکا دن';

  @override
  String get onbRoutineBody =>
      'کسی بھی دن کچھ بھی بدلیں یا چھوڑیں۔ ہلکا پلان ہمیشہ بس ایک ٹیپ دور ہے۔';

  @override
  String onbRoutineSlotBody(int minutes) {
    return 'تقریباً $minutes منٹ';
  }

  @override
  String get onbRoutineCta => 'ٹھیک لگ رہا ہے';

  @override
  String get onbRoutineEdit => 'معمول میں ترمیم کریں';

  @override
  String get onbRoutineEmpty =>
      'ابھی کچھ طے نہیں۔ جب چاہیں \"میری بہبود\" سے کوئی ایک چھوٹی سی چیز شامل کریں۔';

  @override
  String get onbEditRoutineTitle => 'اپنے پہلے معمول میں ترمیم کریں';

  @override
  String get onbEditRoutineBody =>
      'جو مددگار ہو، رکھیں۔ آپ بعد میں کسی بھی دن کچھ بھی بدل یا چھوڑ سکتے ہیں۔';

  @override
  String get onbDoneEye => 'سب تیار ہے';

  @override
  String get onbDoneTitleShort => 'آپ تیار ہیں';

  @override
  String onbDoneTitle(String name) {
    return 'آپ تیار ہیں، $name';
  }

  @override
  String get onbDoneBody =>
      'آپ کا معمول آج سے شروع ہوتا ہے، اور جب بھی آپ بات کرنا چاہیں، ساتھی یہاں موجود ہے۔';

  @override
  String get onbGoHome => 'ہوم پر جائیں';

  @override
  String get onbChapterAccount => 'اکاؤنٹ';

  @override
  String get onbChapterAboutYou => 'آپ کے بارے میں';

  @override
  String get onbChapterCheck => 'جائزہ';

  @override
  String get onbChapterPlan => 'آپ کا منصوبہ';

  @override
  String get setupCardTitle => 'Mettafy کو اپنا بنائیں';

  @override
  String get setupCardBody =>
      'تین مختصر حصے، تاکہ تجاویز آپ کے مطابق ہوں۔ کسی بھی ترتیب میں، جب سہولت ہو مکمل کریں۔';

  @override
  String get setupAboutTime => 'تقریباً 2 منٹ';

  @override
  String get setupCheckTime => 'تقریباً 5 منٹ';

  @override
  String get setupRoutineTime => 'تقریباً 1 منٹ';

  @override
  String setupProgress(int done, int total) {
    return '$total میں سے $done مکمل';
  }

  @override
  String get setupNotNow => 'ابھی نہیں';

  @override
  String get setupDoneTitle => 'سب تیار ہے';

  @override
  String get setupDoneBody =>
      'Mettafy اب آپ کی بتائی ہوئی باتوں کے مطابق ہے۔ آپ سیٹنگز میں کبھی بھی تبدیل کر سکتے ہیں۔';

  @override
  String get setupGotIt => 'ٹھیک ہے';

  @override
  String get setupSaved =>
      'محفوظ ہو گیا۔ آپ کی تجاویز اب اسے استعمال کرتی ہیں۔';

  @override
  String get profSlotMorning => 'صبح';

  @override
  String get profSlotMorningDetail => 'ہلکی سی اسٹریچنگ اور ایک چیک اِن';

  @override
  String get profSlotMidday => 'دوپہر';

  @override
  String get profSlotMiddayDetail => 'سانس کی ایک مختصر مشق';

  @override
  String get profSlotEvening => 'شام';

  @override
  String get profSlotEveningDetail => 'آج کا دن کیسا رہا؟';

  @override
  String get profSlotWindDown => 'سونے سے پہلے';

  @override
  String get profSlotWindDownDetail => 'نیند کے لیے باڈی اسکین';

  @override
  String get profTopicAppointments => 'اپوائنٹمنٹ کی یاد دہانیاں';

  @override
  String get profTopicAppointmentsDetail => 'ایک دن پہلے اور 10 منٹ پہلے';

  @override
  String get profTopicResults => 'نتائج تیار ہیں';

  @override
  String get profTopicResultsDetail =>
      'جب کوئی جانچ یا رپورٹ پڑھنے کے لیے تیار ہو';

  @override
  String get profTopicInsights => 'ہفتہ وار جائزہ';

  @override
  String get profTopicInsightsDetail =>
      'اتوار کی شام، آپ کے ہفتے پر ایک مختصر نظر';

  @override
  String get profTopicCompanion => 'ساتھی کے چیک اِن';

  @override
  String get profTopicCompanionDetail =>
      'کبھی کبھار بات چیت دوبارہ شروع کرنے کی ہلکی سی یاد دہانی';

  @override
  String get profConsentAccountTitle => 'میرا اکاؤنٹ چلانا';

  @override
  String get profConsentAccountBody =>
      'میری پروفائل، چیک اِن اور نتائج محفوظ رکھیں تاکہ Mettafy میرے لیے کام کرے۔';

  @override
  String get profConsentPersonalisationTitle => 'تجاویز کو میرے مطابق بنانا';

  @override
  String get profConsentPersonalisationBody =>
      'میرے جوابات اور سرگرمی کو معمول، تجاویز اور رجحانات طے کرنے کے لیے استعمال کریں۔';

  @override
  String get profConsentClinicalTitle => 'میرے ماہر کے ساتھ شیئر کرنا';

  @override
  String profConsentClinicalBody(String pro) {
    return '$pro کو صرف بک کی گئی مشاورتوں کے لیے وہ نتائج اور خلاصے دیکھنے دیں جو میں چنوں۔';
  }

  @override
  String get profConsentAiTitle => 'AI پروسیسنگ';

  @override
  String get profConsentAiBody =>
      'AI ساتھی کو مجھے جواب دینے کے لیے میرے نتائج اور چیک اِن پڑھنے دیں۔ یہ معالج نہیں ہے۔';

  @override
  String get profConsentAudioTitle => 'آواز کی ریکارڈنگ';

  @override
  String get profConsentAudioBody =>
      'وائس چیک اِن کے لیے میری آواز ریکارڈ کریں۔ جب تک میں نہ چاہوں محفوظ نہیں رکھی جاتی، اور رکھنے پر 7 دن بعد حذف ہو جاتی ہے۔';

  @override
  String get profConsentVideoTitle => 'ویڈیو ریکارڈنگ';

  @override
  String get profConsentVideoBody =>
      'چیک اِن کے لیے ویڈیو ریکارڈ کریں۔ صرف اسی سیشن کے لیے استعمال ہوتی ہے، جذبات جانچنے کے لیے کبھی تجزیہ نہیں کی جاتی۔';

  @override
  String get profConsentRemindersTitle => 'یاد دہانیاں';

  @override
  String get profConsentRemindersBody =>
      'مجھے میرے معمول اور اپوائنٹمنٹس کی نرم یاد دہانیاں بھیجیں۔';

  @override
  String get profConsentImprovementTitle => 'Mettafy کو بہتر بنانے میں مدد';

  @override
  String get profConsentImprovementBody =>
      'تحقیق اور پروڈکٹ کو بہتر بنانے کے لیے شناخت ہٹایا ہوا، مجموعی ڈیٹا استعمال کریں۔ میرے طبی یا میڈیا ڈیٹا پر ماڈلز کی تربیت کے لیے کبھی استعمال نہیں ہوتا۔';

  @override
  String get profYourProfessional => 'آپ کا ماہر';

  @override
  String get profViaOnboarding => 'آغاز';

  @override
  String get profViaSettings => 'ترتیبات';

  @override
  String get profViaVoiceCheckIn => 'وائس چیک اِن';

  @override
  String get profViaBooking => 'بکنگ';

  @override
  String get profViaCompanion => 'ساتھی';

  @override
  String get profRetRecordings => 'آواز اور ویڈیو ریکارڈنگز';

  @override
  String get profRetRecordingsKept =>
      'جب تک آپ نہ چاہیں، محفوظ نہیں رکھی جاتیں';

  @override
  String get profRetRecordingsDetail =>
      'اگر آپ کوئی ریکارڈنگ رکھتے ہیں تو وہ 7 دن بعد حذف ہو جاتی ہے۔';

  @override
  String get profRetConversations => 'ساتھی کے ساتھ بات چیت';

  @override
  String get profRetConversationsKept => 'جب تک آپ انہیں حذف نہ کریں';

  @override
  String get profRetConversationsDetail => 'کسی بھی وقت ایک یا سب حذف کریں۔';

  @override
  String get profRetCheckIns => 'چیک اِن اور موڈ';

  @override
  String get profRetWhileOpen => 'جب تک آپ کا اکاؤنٹ کھلا ہے';

  @override
  String get profRetDeletedWithAccount =>
      'آپ کے اکاؤنٹ کے ساتھ حذف ہو جاتا ہے۔';

  @override
  String get profRetScreening => 'اسکریننگ کے نتائج';

  @override
  String get profRetClinicalNotes => 'طبی نوٹس';

  @override
  String get profRetClinicalNotesKept => 'جتنا قانون تقاضا کرے';

  @override
  String get profRetClinicalNotesDetail =>
      'آپ کا ماہر انہیں طبی ریکارڈ کے قواعد کے تحت لکھتا اور رکھتا ہے۔';

  @override
  String get profSeeYou => 'آپ';

  @override
  String get profSeeYouSees => 'آپ کے اکاؤنٹ میں سب کچھ۔';

  @override
  String get profSeePro => 'آپ کا ماہر';

  @override
  String get profSeeProSees =>
      'صرف وہ جو آپ بک کی گئی مشاورت کے لیے شیئر کریں۔ شیئر کرنا بند کرتے ہی رسائی ختم ہو جاتی ہے۔';

  @override
  String get profSeeProNever =>
      'ساتھی کے ساتھ آپ کی بات چیت، جب تک آپ کوئی خلاصہ شیئر نہ کریں۔';

  @override
  String get profSeeAi => 'AI ساتھی';

  @override
  String get profSeeAiSees =>
      'آپ کے نتائج اور چیک اِن، جب تک AI پروسیسنگ آن ہے۔';

  @override
  String get profSeeAiNever =>
      'طبی نوٹس۔ شیئر کیا گیا علاج کا منصوبہ اس کے ذریعے پڑھا جا سکتا ہے، لیکن کبھی بدلا نہیں جا سکتا۔';

  @override
  String get profSeeAdmins => 'Mettafy کے منتظمین';

  @override
  String get profSeeAdminsSees =>
      'نگرانی کے لیے اکاؤنٹ کی صورتحال اور حفاظتی واقعات۔';

  @override
  String get profSeeAdminsNever => 'کسی نوٹ، نتیجے یا بات چیت کا متن۔';

  @override
  String get profSeeOthers => 'آجر اور دوسرے';

  @override
  String get profSeeOthersSees => 'آپ کے بارے میں کچھ بھی نہیں۔';

  @override
  String get profSeeOthersNever => 'کسی فرد کا کوئی ڈیٹا، کبھی نہیں۔';

  @override
  String get profGrantNothing => 'فی الحال کچھ نہیں';

  @override
  String get profGrantCatScreening => 'اسکریننگ کے نتائج';

  @override
  String get profGrantCatTrends => 'رجحانات';

  @override
  String get profGrantCatAiSummaries => 'AI خلاصے';

  @override
  String get profGrantCatCheckIns => 'چیک اِن';

  @override
  String get profGoalSleep => 'بہتر نیند';

  @override
  String get profGoalCalm => 'زیادہ سکون';

  @override
  String get profGoalStress => 'تناؤ سے نمٹنا';

  @override
  String get profGoalMood => 'موڈ بہتر کرنا';

  @override
  String get profGoalFocus => 'بہتر توجہ';

  @override
  String get profGoalHabit => 'روزانہ کی عادت بنانا';

  @override
  String get profDeviceBrowser => 'یہ براؤزر';

  @override
  String get profDevicePhone => 'یہ فون';

  @override
  String get profDeviceIos => 'یہ iPhone یا iPad';

  @override
  String get profDeviceWindows => 'یہ Windows کمپیوٹر';

  @override
  String get profDeviceMac => 'یہ Mac';

  @override
  String get profDeviceOther => 'یہ ڈیوائس';

  @override
  String get profDeviceActiveNow => 'ابھی فعال';

  @override
  String get profTopicAll => 'سب';

  @override
  String get profTopicSleep => 'نیند';

  @override
  String get profTopicStress => 'تناؤ';

  @override
  String get profTopicMood => 'موڈ';

  @override
  String get profTopicCare => 'علاج تک رسائی';

  @override
  String get profTopicPrivacy => 'رازداری';

  @override
  String get profGuideSleepTitle =>
      'سونے سے پہلے پُرسکون ہونے میں وقت کیوں لگتا ہے';

  @override
  String get profGuideSleepSummary =>
      'سونے سے پہلے کے ایک گھنٹے میں کیا ہوتا ہے، اور اس میں مدد کے تین چھوٹے طریقے۔';

  @override
  String get profGuideSleepBody1 =>
      'آپ کا جسم لیٹنے سے کافی پہلے نیند کی تیاری شروع کر دیتا ہے۔ تیز روشنی والی اسکرینیں، کام کے پیغامات اور مصروف خیالات اس عمل کو دیر تک ٹال سکتے ہیں۔';

  @override
  String get profGuideSleepBody2 =>
      'سونے کی تیاری کا ایک مقررہ وقت رکھیں، اس کے بعد روشنی مدھم کر دیں، اور بستر پر لیٹ کر ایک مختصر باڈی اسکین کریں۔';

  @override
  String get profGuideSleepBody3 =>
      'اگر نیند کے مسائل کئی ہفتوں تک رہیں یا آپ کے دن متاثر کریں تو کسی ماہر سے بات کریں۔';

  @override
  String get profGuideStressTitle => 'تناؤ: یہ کیا ہے اور کیا مدد کرتا ہے';

  @override
  String get profGuideStressSummary =>
      'تناؤ ایک عام ردِعمل ہے۔ اسے جلد پہچاننے اور کم کرنے کا طریقہ یہ ہے۔';

  @override
  String get profGuideStressBody1 =>
      'تھوڑی دیر کا تناؤ ہمیں عمل کرنے میں مدد دیتا ہے۔ جب یہ مسلسل رہے تو نیند، موڈ اور توجہ متاثر ہو سکتے ہیں۔';

  @override
  String get profGuideStressBody2 =>
      'لمبی سانس باہر چھوڑتے ہوئے آہستہ سانس لینا، تھوڑی سی چہل قدمی، یا جو محسوس ہو رہا ہے اسے نام دینا چند منٹوں میں اسے کم کر سکتا ہے۔';

  @override
  String get profGuideLowTitle => 'اداس دن اور ان کا سامنا کیسے کریں';

  @override
  String get profGuideLowSummary =>
      'ان دنوں کے لیے چھوٹے قدم جب سب کچھ بوجھل لگے۔';

  @override
  String get profGuideLowBody1 =>
      'اداس دن میں چھوٹے ہدف رکھیں: ایک گلاس پانی، کسی دوست کو ایک پیغام، باہر پانچ منٹ۔';

  @override
  String get profGuideLowBody2 =>
      'اگر دو ہفتے یا اس سے زیادہ عرصے تک زیادہ تر دن موڈ اداس رہے تو کوئی ماہر مدد کر سکتا ہے۔';

  @override
  String get profGuideChooseTitle => 'ماہر کا انتخاب';

  @override
  String get profGuideChooseSummary =>
      'سائیکیاٹرسٹ، سائیکالوجسٹ یا کاؤنسلر؟ ہر ایک کیا کرتا ہے اور انتخاب کیسے کریں۔';

  @override
  String get profGuideChooseBody1 =>
      'سائیکیاٹرسٹ میڈیکل ڈاکٹر ہوتے ہیں جو تشخیص کر سکتے اور دوا لکھ سکتے ہیں۔ سائیکالوجسٹ اور کاؤنسلر بات چیت پر مبنی تھراپی کرتے ہیں۔';

  @override
  String get profGuideChooseBody2 =>
      'آپ زبان، دن کے وقت اور طریقے کے لحاظ سے فلٹر کر سکتے ہیں، اور کسی بھی وقت ماہر بدل سکتے ہیں۔';

  @override
  String get profGuideScreeningTitle => 'اسکریننگ کے نتیجے کا کیا مطلب ہے';

  @override
  String get profGuideScreeningSummary =>
      'اسکریننگ کا نتیجہ بات چیت کا نقطۂ آغاز ہے، تشخیص نہیں۔';

  @override
  String get profGuideScreeningBody1 =>
      'سوالنامے ان پہلوؤں کی نشاندہی کرتے ہیں جن پر توجہ دینی چاہیے۔ تشخیص صرف ایک مستند ماہر ہی کر سکتا ہے۔';

  @override
  String get profGuideScreeningBody2 =>
      'نتائج غیر جانبدار درجوں میں دکھائے جاتے ہیں اور آپ طے کرتے ہیں کہ انہیں کون دیکھے۔';

  @override
  String get profGuideDataTitle => 'آپ کا ڈیٹا، آپ کی مرضی';

  @override
  String get profGuideDataSummary =>
      'Mettafy کیا رکھتا ہے، کتنی دیر تک، اور اسے اپنے ساتھ کیسے لے جائیں۔';

  @override
  String get profGuideDataBody1 =>
      'آپ کے ڈیٹا کے ہر استعمال کی اپنی الگ رضامندی ہے، اور آپ کوئی بھی اختیاری رضامندی بند کر سکتے ہیں۔';

  @override
  String get profGuideDataBody2 =>
      'ترتیبات میں رازداری اور ڈیٹا کے تحت ایک کاپی ایکسپورٹ کریں یا حذف کرنے کی درخواست دیں۔';

  @override
  String get profFaqTherapyQ => 'کیا Mettafy تھراپی کا متبادل ہے؟';

  @override
  String get profFaqTherapyA =>
      'نہیں۔ Mettafy روزمرہ آپ کی بہبود میں ساتھ دیتا ہے اور مستند ماہرین تک پہنچنے میں مدد کرتا ہے۔ یہ تشخیص یا علاج نہیں کرتا۔';

  @override
  String get profFaqClinicianQ => 'کیا AI ساتھی معالج ہے؟';

  @override
  String get profFaqClinicianA =>
      'نہیں۔ ساتھی ایک AI ہے۔ اس سے آپ کو غور کرنے اور سرگرمیاں ڈھونڈنے میں مدد مل سکتی ہے، اور جب کسی انسان سے بات کرنا مفید ہو تو آپ کو لوگوں تک پہنچنے کا راستہ دکھایا جائے گا۔';

  @override
  String get profFaqWatchQ => 'کیا کوئی میری بات چیت دیکھتا ہے؟';

  @override
  String get profFaqWatchA =>
      'کوئی بھی آپ کی بات چیت کی براہِ راست نگرانی نہیں کرتا۔ Mettafy ایمرجنسی سروس نہیں ہے۔ اگر آپ کو فوری مدد چاہیے تو فوری مدد استعمال کریں۔';

  @override
  String get profFaqResultsQ => 'میرے نتائج کون دیکھ سکتا ہے؟';

  @override
  String get profFaqResultsA =>
      'صرف آپ، جب تک آپ انہیں بک کی گئی مشاورت کے لیے کسی ماہر کے ساتھ شیئر نہ کریں۔ آپ کسی بھی وقت شیئر کرنا بند کر سکتے ہیں۔';

  @override
  String get profFaqCrisisQ => 'کیا بحران میں مدد Pro کا حصہ ہے؟';

  @override
  String get profFaqCrisisA =>
      'نہیں۔ فوری مدد، بحران ہیلپ لائنز اور گراؤنڈنگ مشقیں سب کے لیے ہمیشہ مفت ہیں۔';

  @override
  String get profFaqDeleteQ => 'میں اپنا ڈیٹا کیسے حذف کروں؟';

  @override
  String get profFaqDeleteA =>
      'ترتیبات میں رازداری اور ڈیٹا پر جائیں۔ ریکارڈنگز، بات چیت اور نتائج ہر ایک کو ایک قدم میں حذف کیا جا سکتا ہے، یا آپ اپنا پورا اکاؤنٹ حذف کر سکتے ہیں۔';

  @override
  String get profProfileTitle => 'پروفائل';

  @override
  String get profSettingsTitle => 'ترتیبات';

  @override
  String get profDisclaimer =>
      'Mettafy بہبود میں ساتھ دیتا ہے۔ یہ تشخیص نہیں کرتا۔';

  @override
  String get profResourcesTitle => 'وسائل';

  @override
  String get profResourcesSubtitle =>
      'رہنما، جوابات اور وہ لوگ جنہیں فون کیا جا سکے۔';

  @override
  String get profGuidesHeader => 'رہنما';

  @override
  String get profCommonQuestions => 'عام سوالات';

  @override
  String profAccountCardLabel(String name) {
    return 'اکاؤنٹ، $name';
  }

  @override
  String get profGroupAccount => 'اکاؤنٹ';

  @override
  String get profPlanProSubtitle => 'Mettafy Pro۔ فوری مدد ہمیشہ مفت ہے';

  @override
  String get profPlanFreeSubtitle => 'مفت پلان۔ فوری مدد ہمیشہ مفت ہے';

  @override
  String get profGroupPrivacy => 'رازداری';

  @override
  String get profGroupPreferences => 'ترجیحات';

  @override
  String get profAppearance => 'ظاہری شکل';

  @override
  String get profGroupSupport => 'مدد';

  @override
  String get profHelpNow => 'فوری مدد';

  @override
  String get profHelpNowSubtitle => 'بحران ہیلپ لائنز اور گراؤنڈنگ۔ ہمیشہ مفت۔';

  @override
  String get profSecAccount => 'اکاؤنٹ';

  @override
  String get profSecAccountSub => 'نام، ای میل، سائن اِن اور ڈیوائسز';

  @override
  String get profSecAccountIntro =>
      'وہ تفصیلات جن سے آپ کی شناخت ہوتی ہے، اور سائن اِن شدہ ڈیوائسز۔';

  @override
  String get profSecNotifications => 'اطلاعات';

  @override
  String get profSecNotificationsSub => 'یاد دہانیاں، خاموش اوقات، سب روکیں';

  @override
  String get profSecNotificationsIntro =>
      'چنیں کہ Mettafy آپ کو کب یاد دلائے۔ اطلاعات لاک اسکرین پر کبھی نتائج، ماہرین کے نام یا بات چیت کا متن نہیں دکھاتیں۔';

  @override
  String get profSecPrivacy => 'رازداری اور ڈیٹا';

  @override
  String get profSecPrivacySub => 'رسائی، ایکسپورٹ، حذف اور مدتِ محفوظگی';

  @override
  String get profSecPrivacyIntro =>
      'آپ کا ڈیٹا آپ کی ملکیت ہے۔ دیکھیں کیا محفوظ ہے، اس کی کاپی لیں، یا ہم سے اسے حذف کرنے کو کہیں۔';

  @override
  String get profSecConsents => 'رضامندیاں';

  @override
  String get profSecConsentsSub =>
      'آپ نے کس چیز پر، کب اتفاق کیا، اور اسے کیسے بدلیں';

  @override
  String get profSecConsentsIntro =>
      'آپ کے ڈیٹا کے ہر استعمال کی اپنی الگ رضامندی ہے۔ اختیاری رضامندیاں کسی بھی وقت بند کی جا سکتی ہیں، اور ہر تبدیلی ریکارڈ ہوتی ہے۔';

  @override
  String get profSecAccessibility => 'رسائی پذیری';

  @override
  String get profSecAccessibilitySub => 'متن کا سائز، حرکت، کیپشنز، کنٹراسٹ';

  @override
  String get profSecAccessibilityIntro =>
      'Mettafy کو پڑھنے، سننے اور استعمال کرنے میں آسان بنائیں۔ آپ کی ڈیوائس کی ترتیبات کا بھی ہمیشہ خیال رکھا جاتا ہے۔';

  @override
  String get profSecSubscription => 'سبسکرپشن';

  @override
  String get profSecSubscriptionSub => 'آپ کا پلان۔ فوری مدد ہمیشہ مفت ہے';

  @override
  String get profSecSubscriptionIntro =>
      'وہ پلان چنیں جو آپ کے لیے مناسب ہو۔ حفاظتی مدد کبھی کسی پلان کا حصہ نہیں ہوتی۔';

  @override
  String get profSecLanguage => 'زبان';

  @override
  String get profSecLanguageSub => 'وہ زبان جس میں Mettafy بات کرتا ہے';

  @override
  String get profSecLanguageIntro =>
      'جو مواد ابھی ترجمہ نہیں ہوا وہ انگریزی میں دکھایا جاتا ہے۔';

  @override
  String get profSecAppearance => 'ظاہری شکل';

  @override
  String get profSecAppearanceSub => 'لائٹ، ڈارک یا ڈیوائس کے مطابق';

  @override
  String get profSecAppearanceIntro =>
      'ڈارک ایک مکمل تھیم ہے، صرف رنگوں کا الٹ نہیں۔';

  @override
  String get profSecHelp => 'مدد اور قانونی';

  @override
  String get profSecHelpSub => 'مدد، شرائط اور رازداری کا نوٹس';

  @override
  String get profSecHelpIntro =>
      'جوابات، بات کرنے کے لیے لوگ، اور وہ دستاویزات جن کے تحت Mettafy چلتا ہے۔';

  @override
  String get profSaveIdle => 'آپ کے اکاؤنٹ میں، ہر ڈیوائس پر محفوظ۔';

  @override
  String get profSaveSaving => 'محفوظ ہو رہا ہے…';

  @override
  String get profSaveSaved => 'آپ کے اکاؤنٹ میں محفوظ ہو گیا۔';

  @override
  String get profSaveFailed =>
      'ابھی آپ کے اکاؤنٹ میں محفوظ نہیں ہوا۔ یہ اس ڈیوائس پر لاگو ہے؛ آن لائن واپس آنے پر اسے دوبارہ بدلیں۔';

  @override
  String get profSearchGuides => 'رہنما تلاش کریں';

  @override
  String get profA11yTextSize => 'متن کا سائز';

  @override
  String profPercent(int percent) {
    return '$percent%';
  }

  @override
  String profPercentSpoken(int percent) {
    return '$percent فیصد';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent%۔ آپ کی ڈیوائس کا متن کا سائز اس کے اوپر شامل ہوتا ہے۔';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent% · طے شدہ۔ آپ کی ڈیوائس کا متن کا سائز اس کے اوپر شامل ہوتا ہے۔';
  }

  @override
  String get profA11yMotion => 'حرکت';

  @override
  String get profA11yReduceMotion => 'حرکت کم کریں';

  @override
  String get profA11yReduceMotionSystem =>
      'آپ کی ڈیوائس کی ترتیبات میں آن ہے، اس لیے Mettafy پہلے ہی ساکن رہتا ہے۔';

  @override
  String get profA11yReduceMotionBody =>
      'بار بار چلنے والی اینیمیشنز روک دیتا ہے اور سلائیڈز کی جگہ نرم فیڈ دکھاتا ہے۔';

  @override
  String get profA11yBreathCount => 'اسکرین پر سانسیں گنیں';

  @override
  String get profA11yBreathCountBody =>
      'سانس کے دائرے کے ساتھ گنتی بھی دکھائی دیتی ہے۔';

  @override
  String get profA11yHearing => 'سماعت';

  @override
  String get profA11yCaptions => 'کیپشنز پہلے سے آن';

  @override
  String get profA11yCaptionsBody =>
      'ہر ویڈیو سیشن اور مشاورت کی ریکارڈنگ کے لیے۔';

  @override
  String get profA11yTranscripts => 'ٹرانسکرپٹ دکھائیں';

  @override
  String get profA11yTranscriptsBody =>
      'ہر آڈیو سیشن کے نیچے پڑھنے کے قابل ٹرانسکرپٹ۔';

  @override
  String get profA11ySeeing => 'دیکھنا اور چھونا';

  @override
  String get profA11yContrast => 'زیادہ کنٹراسٹ';

  @override
  String get profA11yContrastBody =>
      'زیادہ نمایاں کنارے اور متن۔ صرف رنگ سے کبھی مطلب ظاہر نہیں کیا جاتا۔';

  @override
  String get profA11yHaptics => 'ہیپٹکس';

  @override
  String get profA11yHapticsBody =>
      'سانس کے اشاروں اور تصدیق کے لیے ہلکی تھرتھراہٹ۔';

  @override
  String get profA11yScreenReaders =>
      'Mettafy، TalkBack، VoiceOver اور کی بورڈ نیویگیشن کے ساتھ کام کرتا ہے۔ ہر کنٹرول کا ایک لیبل اور نظر آنے والا فوکس رِنگ ہے۔';

  @override
  String profA11yPreviewLabel(int percent) {
    return '$percent فیصد پر پیش نظارہ';
  }

  @override
  String get profA11yPreview => 'پیش نظارہ';

  @override
  String get profA11yPreviewTitle => 'زیادہ پُرسکون شامیں';

  @override
  String get profA11yPreviewBody =>
      'آپ نے پچھلے 7 میں سے 5 دن چیک اِن کیا، اور سونے سے پہلے پُرسکون ہونے میں آپ کو اب کم وقت لگ رہا ہے۔';

  @override
  String get profErrorGeneric => 'کچھ غلط ہو گیا۔ دوبارہ کوشش کریں۔';

  @override
  String get profYourDetails => 'آپ کی تفصیلات';

  @override
  String get profChangePassword => 'پاس ورڈ بدلیں';

  @override
  String get profTwoStepSetupTitle => 'دو مرحلہ تصدیق سیٹ اپ کریں';

  @override
  String get profNameRequired => 'ہمیں بتائیں کہ آپ کو کس نام سے پکاریں';

  @override
  String get profDetailsSaved => 'تفصیلات محفوظ ہو گئیں';

  @override
  String get profCallYouLabel => 'ہم آپ کو کس نام سے پکاریں؟';

  @override
  String get profFullName => 'پورا نام';

  @override
  String get profFullNameHelper =>
      'اس ماہر کو دکھایا جاتا ہے جس کے ساتھ آپ بکنگ کریں۔';

  @override
  String get profChangeEmailNote =>
      'اپنا ای میل بدلنے کے لیے سپورٹ سے رابطہ کریں۔';

  @override
  String get profSave => 'محفوظ کریں';

  @override
  String get profCurrentPasswordRequired => 'اپنا موجودہ پاس ورڈ درج کریں';

  @override
  String get profPasswordRule =>
      'کم از کم 12 حروف۔ ایک چھوٹا سا جملہ اچھا رہتا ہے۔';

  @override
  String get profPasswordsDiffer => 'دونوں نئے پاس ورڈ مختلف ہیں';

  @override
  String get profPasswordChanged => 'پاس ورڈ بدل گیا';

  @override
  String get profCurrentPassword => 'موجودہ پاس ورڈ';

  @override
  String get profNewPassword => 'نیا پاس ورڈ';

  @override
  String get profNewPasswordAgain => 'نیا پاس ورڈ دوبارہ';

  @override
  String get profCodeRequired => '6 ہندسوں کا کوڈ درج کریں';

  @override
  String get profTwoStepOn => 'دو مرحلہ تصدیق آن ہے';

  @override
  String get profTwoStepLoadError => 'ہم سیٹ اپ شروع نہیں کر سکے';

  @override
  String get profTwoStepStep1 =>
      '1. کسی authenticator ایپ میں (جیسے Google Authenticator یا Microsoft Authenticator) ایک اکاؤنٹ شامل کریں اور سیٹ اپ کی درج کرنے کا انتخاب کریں۔';

  @override
  String get profSetupKeyCaption => 'سیٹ اپ کی · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return 'سیٹ اپ کی $key';
  }

  @override
  String get profCopySetupKey => 'سیٹ اپ کی کاپی کریں';

  @override
  String get profKeyCopied => 'کی کاپی ہو گئی';

  @override
  String get profTwoStepTimeBased =>
      'اگر پوچھا جائے تو \"time based\" چنیں۔ یہ کی کسی کو نہ بتائیں۔';

  @override
  String get profTwoStepStep2 =>
      '2. ایپ میں دکھایا گیا 6 ہندسوں کا کوڈ درج کریں۔';

  @override
  String get profCode => 'کوڈ';

  @override
  String get profChecking => 'جانچ ہو رہی ہے…';

  @override
  String get profTurnOn => 'آن کریں';

  @override
  String get profConsentsLoadError => 'ہم آپ کی رضامندیاں لوڈ نہیں کر سکے';

  @override
  String get profCheckConnection => 'اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get profConsentsIntro =>
      'کوئی رضامندی بند کرنے سے وہ استعمال اب سے رک جاتا ہے۔ اس سے پہلے سے محفوظ ڈیٹا حذف نہیں ہوتا؛ یہ آپ رازداری اور ڈیٹا میں کر سکتے ہیں۔';

  @override
  String get profAuditTrail => 'تبدیلیوں کا ریکارڈ';

  @override
  String get profAuditTrailBody => 'آپ کا ہر انتخاب، تازہ ترین پہلے۔';

  @override
  String get profShowFewer => 'کم دکھائیں';

  @override
  String profShowAllChanges(int count) {
    return 'تمام $count تبدیلیاں دکھائیں';
  }

  @override
  String get profConsentOffPersonalisation =>
      'تجاویز اور معمول آپ کے مطابق ڈھلنا بند ہو جائیں گے، اور رجحانات اپ ڈیٹ نہیں ہوں گے۔ آپ کا معمول جیسا ہے ویسا ہی رہے گا۔';

  @override
  String profConsentOffClinical(String pro) {
    return '$pro اب آپ کی شیئر کی ہوئی کوئی چیز نہیں دیکھ سکے گا۔ آپ کی اپوائنٹمنٹ بک رہے گی۔';
  }

  @override
  String get profConsentOffAi =>
      'ساتھی کی طرف سے آپ کے نتائج اور چیک اِن پڑھنا بند ہو جائے گا۔ عمومی بات چیت پھر بھی جاری رہ سکتی ہے۔';

  @override
  String get profConsentOffAudio =>
      'وائس چیک اِن دستیاب نہیں ہوں گے۔ آپ ہمیشہ لکھ کر بتا سکتے ہیں۔';

  @override
  String get profConsentOffVideo =>
      'ویڈیو چیک اِن دستیاب نہیں ہوں گے۔ باقی کچھ نہیں بدلے گا۔';

  @override
  String get profConsentOffReminders =>
      'Mettafy آپ کو یاد دہانیاں بھیجنا بند کر دے گا۔ بکنگ کی تصدیق پھر بھی ای میل پر آئے گی۔';

  @override
  String get profConsentOffImprovement =>
      'آپ کا شناخت ہٹایا ہوا ڈیٹا اب تحقیق یا Mettafy کو بہتر بنانے کے لیے استعمال نہیں ہوگا۔';

  @override
  String profConsentTurnOffTitle(String consent) {
    return '$consent بند کریں؟';
  }

  @override
  String get profTurnOff => 'بند کریں';

  @override
  String get profKeepOn => 'آن رہنے دیں';

  @override
  String profConsentTurnedOnToast(String consent) {
    return '$consent آن ہو گئی۔ آپ کے تبدیلیوں کے ریکارڈ میں درج ہے۔';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return '$consent بند ہو گئی۔ آپ کے تبدیلیوں کے ریکارڈ میں درج ہے۔';
  }

  @override
  String get profRequired => 'لازمی';

  @override
  String get profStatusOn => 'آن';

  @override
  String get profStatusOff => 'بند';

  @override
  String profStatusOnSince(String stamp, String via) {
    return '$stamp سے آن · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return '$stamp سے بند · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return '$consent کی تاریخچہ چھپائیں';
  }

  @override
  String profShowHistoryOf(String consent) {
    return '$consent کی تاریخچہ دکھائیں';
  }

  @override
  String get profHistory => 'تاریخچہ';

  @override
  String get profConsentRequiredNote =>
      'جب تک آپ کا اکاؤنٹ ہے یہ ضروری ہے۔ اسے واپس لینے کے لیے رازداری اور ڈیٹا میں اپنا اکاؤنٹ حذف کریں۔';

  @override
  String get profTurnedOn => 'آن کی گئی';

  @override
  String get profTurnedOff => 'بند کی گئی';

  @override
  String profConsentTurnedOn(String consent) {
    return '$consent آن ہو گئی';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return '$consent بند ہو گئی';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => 'تمام یاد دہانیاں روکیں';

  @override
  String get profPauseAllOn =>
      'جب تک آپ دوبارہ آن نہ کریں، رکی رہیں گی۔ بکنگ کی تصدیق پھر بھی ای میل پر آئے گی۔';

  @override
  String get profPauseAllOff => 'ہر یاد دہانی سے وقفہ لیں۔ کچھ ضائع نہیں ہوگا۔';

  @override
  String get profRoutineReminders => 'معمول کی یاد دہانیاں';

  @override
  String get profRoutineRemindersBody =>
      'دن کے ہر حصے کے لیے ایک نرم یاد دہانی۔';

  @override
  String profSlotReminder(String slot) {
    return '$slot کی یاد دہانی';
  }

  @override
  String get profOtherNotifications => 'دیگر اطلاعات';

  @override
  String get profQuietHours => 'خاموش اوقات';

  @override
  String get profQuietHoursBody => 'ان اوقات کے درمیان کوئی یاد دہانی نہیں۔';

  @override
  String get profQuietFrom => 'سے';

  @override
  String get profQuietStart => 'خاموش اوقات کا آغاز';

  @override
  String get profQuietUntil => 'تک';

  @override
  String get profQuietEnd => 'خاموش اوقات کا اختتام';

  @override
  String get profLockScreenNote =>
      'اطلاعات لاک اسکرین پر کبھی نتائج، ماہرین کے نام یا بات چیت کا متن نہیں دکھاتیں۔';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return '$slot کی یاد دہانی کا وقت، $time۔ بدلیں';
  }

  @override
  String get profOwnDataTitle => 'آپ کا ڈیٹا آپ کی ملکیت ہے';

  @override
  String get profOwnDataBody =>
      'کوئی ماہر آپ کے نتائج صرف تب دیکھتا ہے جب آپ انہیں بک کی گئی مشاورت کے لیے شیئر کریں، اور شیئر کرنا بند کرتے ہی اس کی رسائی ختم ہو جاتی ہے۔';

  @override
  String get profRequestsLoadError =>
      'ہم آپ کی ڈیٹا کی درخواستیں لوڈ نہیں کر سکے';

  @override
  String get profYourData => 'آپ کا ڈیٹا';

  @override
  String get profSeeWhatWeHold => 'دیکھیں ہمارے پاس کیا ہے';

  @override
  String get profSeeWhatWeHoldSub => 'آپ کے اکاؤنٹ میں ڈیٹا کی ہر قسم';

  @override
  String get profManageConsents => 'رضامندیوں کا انتظام';

  @override
  String get profManageConsentsSub => 'اپنے ڈیٹا کا ہر استعمال آن یا بند کریں';

  @override
  String get profDeleteOneStep => 'ایک قدم میں حذف کریں';

  @override
  String get profDeleteOneStepBody =>
      'ان میں سے ہر ایک ابھی، اس ڈیوائس اور ہمارے سرورز سے حذف ہو جاتا ہے۔';

  @override
  String get profKeptRecordings => 'محفوظ ریکارڈنگز';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary۔ چیک اِن کے خلاصے باقی رہیں گے';
  }

  @override
  String get profEverySavedConversation => 'ہر محفوظ بات چیت';

  @override
  String get profEveryResult => 'ہر نتیجہ';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary۔ شیئر کی گئی کاپیاں بھی واپس لے لی جاتی ہیں';
  }

  @override
  String get profDeletionRequested => 'حذف کرنے کی درخواست دی گئی';

  @override
  String get profDeleteAccountData => 'میرا اکاؤنٹ اور ڈیٹا حذف کریں';

  @override
  String profCancelBefore(String date) {
    return '$date سے پہلے کسی بھی وقت منسوخ کریں';
  }

  @override
  String get profDeleteAccountDataSub =>
      'درخواست کے 30 دن بعد مکمل ہوتا ہے، جب تک آپ منسوخ نہ کریں';

  @override
  String get profDeleteConfirmTitle => 'اپنا اکاؤنٹ اور ڈیٹا حذف کریں؟';

  @override
  String get profDeleteConfirmBody =>
      'ہم آج سے 30 دن بعد آپ کا اکاؤنٹ حذف کر دیں گے۔ تب تک آپ سائن ان کر کے اسے منسوخ کر سکتے ہیں۔ اس کے بعد آپ کا ڈیٹا Mettafy سے محفوظ ذخیرے میں چلا جائے گا: اسی ای میل اور پاس ورڈ سے سائن ان کر کے اسے واپس لائیں، یا ہم سے کہیں کہ اسے ہمیشہ کے لیے مٹا دیں۔';

  @override
  String get profRequestDeletion => 'حذف کرنے کی درخواست دیں';

  @override
  String get profKeepMyAccount => 'میرا اکاؤنٹ رکھیں';

  @override
  String get profDeletionRequestedToast =>
      'حذف کرنے کی درخواست دی گئی۔ منسوخ کرنے کے لیے 30 دن کے اندر سائن اِن کریں۔';

  @override
  String get profWhatWeHold => 'ہمارے پاس کیا ہے';

  @override
  String get profLoadErrorThis => 'ہم اسے لوڈ نہیں کر سکے';

  @override
  String get profWhatWeHoldNote =>
      'مواد دیکھنے کے لیے ایک کاپی ایکسپورٹ کریں۔ یہاں کی کوئی چیز AI ماڈلز کی تربیت کے لیے استعمال نہیں ہوتی۔';

  @override
  String get profYourExport => 'آپ کا ایکسپورٹ';

  @override
  String profExportCopied(int kb) {
    return 'آپ کے ڈیٹا کی ایک کاپی (JSON، $kb KB) آپ کے کلپ بورڈ پر ہے۔ اسے محفوظ رکھنے کے لیے کسی فائل میں پیسٹ کریں۔';
  }

  @override
  String get profNotIncludedYet => 'ابھی شامل نہیں';

  @override
  String get profDone => 'ہو گیا';

  @override
  String get profExportCopy => 'ایک کاپی ایکسپورٹ کریں';

  @override
  String get profExportCopySub => 'آپ کے اکاؤنٹ کی ہر چیز پر مشتمل ایک فائل';

  @override
  String get profExportRequested => 'ایکسپورٹ کی درخواست دی گئی';

  @override
  String get profExportPreparing => 'آپ کا ایکسپورٹ تیار ہو رہا ہے';

  @override
  String profExportPreparingSub(String date) {
    return '$date کو درخواست دی گئی۔ تیار ہے یا نہیں، دیکھنے کے لیے ٹیپ کریں۔';
  }

  @override
  String get profCancel => 'منسوخ کریں';

  @override
  String get profCancelExport => 'ایکسپورٹ منسوخ کریں';

  @override
  String get profExportCancelled => 'ایکسپورٹ منسوخ ہو گیا';

  @override
  String get profExportReady => 'آپ کا ایکسپورٹ تیار ہے';

  @override
  String get profExportAvailable7 => '7 دن تک دستیاب';

  @override
  String profExportAvailableUntil(String date) {
    return '$date تک دستیاب';
  }

  @override
  String get profRemove => 'ہٹائیں';

  @override
  String get profRemoveExport => 'یہ ایکسپورٹ ہٹائیں';

  @override
  String get profExportRemoved => 'ایکسپورٹ ہٹا دیا گیا';

  @override
  String get profDownload => 'ڈاؤن لوڈ';

  @override
  String profDeleteWhatTitle(String what) {
    return '$what حذف کریں؟';
  }

  @override
  String get profDeleteWhatBody =>
      'اسے واپس نہیں لایا جا سکتا۔ باقی سب کچھ جیسا ہے ویسا ہی رہے گا۔';

  @override
  String get profDelete => 'حذف کریں';

  @override
  String profDeletedToast(String what) {
    return '$what حذف ہو گیا';
  }

  @override
  String get profDeleting => 'حذف ہو رہا ہے…';

  @override
  String profDeleteWhatLabel(String what) {
    return '$what حذف کریں';
  }

  @override
  String get profDeletionCancelled =>
      'حذف کرنا منسوخ ہو گیا۔ کچھ نہیں ہٹایا گیا۔';

  @override
  String profDeletionPendingTitle(String date) {
    return 'آپ کا اکاؤنٹ $date کو حذف ہو جائے گا';
  }

  @override
  String get profDeletionPendingBody =>
      'تب تک سب کچھ معمول کے مطابق چلے گا۔ اگر آپ کا ارادہ بدل جائے تو منسوخ کر دیں۔';

  @override
  String get profCancelDeletion => 'حذف کرنے کی درخواست منسوخ کریں';

  @override
  String get profRetentionTitle => 'ہم چیزیں کتنی دیر رکھتے ہیں';

  @override
  String get profWhoSeesTitle => 'کون کیا دیکھ سکتا ہے';

  @override
  String profSees(String what) {
    return 'دیکھتا ہے: $what';
  }

  @override
  String profNever(String what) {
    return 'کبھی نہیں: $what';
  }

  @override
  String get profNoGrants => 'اس وقت کوئی ماہر آپ کی کوئی چیز نہیں دیکھ سکتا۔';

  @override
  String get profGrantPaused =>
      'رکا ہوا ہے۔ رضامندیوں میں ماہرین کے ساتھ شیئرنگ بند ہے';

  @override
  String profGrantSees(String categories) {
    return '$categories دیکھتا ہے';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return '$categories دیکھتا ہے · $date تک';
  }

  @override
  String get profGrantsError =>
      'رسائی کس کے پاس ہے، یہ چیک نہیں ہو سکا۔ دوبارہ کوشش کریں';

  @override
  String get profFreePlan => 'مفت پلان';

  @override
  String profSince(String date) {
    return '$date سے';
  }

  @override
  String get profEditProfile => 'پروفائل میں ترمیم';

  @override
  String get profPrivacyButton => 'رازداری';

  @override
  String get profYourGoals => 'آپ کے اہداف';

  @override
  String get profEdit => 'ترمیم';

  @override
  String get profGoalsBody => 'یہ آپ کے معمول اور تجاویز کو شکل دیتے ہیں۔';

  @override
  String get profGoalsEmpty =>
      'کوئی ہدف نہیں چنا گیا۔ جب تک آپ کوئی ہدف نہ چنیں، تجاویز عمومی رہیں گی۔';

  @override
  String get profGoalsSheetTitle =>
      'آپ اپنی زندگی میں کس چیز کو بڑھانا چاہیں گے؟';

  @override
  String get profGoalsSheetBody =>
      'جتنے مناسب لگیں، چن لیں۔ اس سے آپ کا معمول طے ہوتا ہے۔';

  @override
  String get profYourCare => 'آپ کا علاج';

  @override
  String get profAppointments => 'اپوائنٹمنٹس';

  @override
  String get profNothingBooked => 'کوئی بکنگ نہیں';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day، $time، $name کے ساتھ';
  }

  @override
  String get profCarePlan => 'کیئر پلان';

  @override
  String get profCarePlanNone =>
      'مشاورت کے بعد آپ کا ماہر ایک منصوبہ شیئر کر سکتا ہے';

  @override
  String profSharedBy(String name) {
    return '$name نے شیئر کیا';
  }

  @override
  String get profFindProfessional => 'ماہر تلاش کریں';

  @override
  String get profFindProfessionalSub => 'سائیکیاٹرسٹ، سائیکالوجسٹ اور کاؤنسلر';

  @override
  String get profMore => 'مزید';

  @override
  String get profResourcesLinkSub => 'رہنما، سوالات اور بحران ہیلپ لائنز';

  @override
  String get profSettingsLinkSub => 'اکاؤنٹ، رازداری، اطلاعات، رسائی پذیری';

  @override
  String get profSignOut => 'سائن آؤٹ';

  @override
  String get profSignOutTitle => 'Mettafy سے سائن آؤٹ کریں؟';

  @override
  String get profSignOutBody =>
      'سب کچھ آپ کے اکاؤنٹ میں محفوظ رہتا ہے۔ فوری مدد سائن اِن کے بغیر بھی کام کرتی ہے۔';

  @override
  String get profNeedHelpNow => 'کیا آپ کو ابھی مدد چاہیے؟';

  @override
  String get profFreeOnEveryPlan => 'ہر پلان پر، ہمیشہ مفت۔';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return '$name کو کال کریں، $number';
  }

  @override
  String get profOpenHelpNow => 'فوری مدد کھولیں';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title۔ پڑھنے میں $minutes منٹ۔';
  }

  @override
  String profMinRead(int minutes) {
    return 'پڑھنے میں $minutes منٹ';
  }

  @override
  String get profNotMedicalAdvice => 'عمومی معلومات، طبی مشورہ نہیں۔';

  @override
  String get profClose => 'بند کریں';

  @override
  String get profNoGuidesTitle => 'اس سے ملتا جلتا کوئی رہنما نہیں ملا';

  @override
  String get profNoGuidesBody =>
      'کوئی اور لفظ یا موضوع آزمائیں۔ فوری مدد ہمیشہ ایک ٹیپ کی دوری پر ہے۔';

  @override
  String get profClearSearch => 'تلاش صاف کریں';

  @override
  String get profCancelProTitle => 'Mettafy Pro منسوخ کریں؟';

  @override
  String get profCancelProNoRenew => 'آپ کا پلان تجدید نہیں ہوگا۔';

  @override
  String profCancelProBody(String date) {
    return 'Pro $date تک چلتا رہے گا، پھر آپ کا اکاؤنٹ مفت پلان پر چلا جائے گا۔ کچھ حذف نہیں ہوگا، اور بحران میں مدد مفت رہے گی۔';
  }

  @override
  String get profKeepPro => 'Pro رکھیں';

  @override
  String get profCancelPro => 'Pro منسوخ کریں';

  @override
  String get profProCancelled => 'Pro منسوخ ہو گیا';

  @override
  String profProCancelledUntil(String date) {
    return 'Pro منسوخ ہو گیا۔ یہ $date تک چلتا رہے گا۔';
  }

  @override
  String get profCrisisFreeTitle => 'بحران میں مدد ہمیشہ مفت ہے';

  @override
  String get profCrisisFreeBody =>
      'فوری مدد، بحران ہیلپ لائنز اور گراؤنڈنگ مشقوں کے لیے کبھی سبسکرپشن کی ضرورت نہیں، کسی بھی پلان پر، سائن اِن ہوں یا نہ ہوں۔ چیک اِن، آپ کی اپوائنٹمنٹس اور اپنا ڈیٹا ایکسپورٹ یا حذف کرنا بھی کبھی Pro تک محدود نہیں۔';

  @override
  String profYearlySave(int percent) {
    return 'سالانہ · $percent% بچت';
  }

  @override
  String get profYearly => 'سالانہ';

  @override
  String get profMonthly => 'ماہانہ';

  @override
  String get profPlanFree => 'مفت';

  @override
  String get profPerAlways => 'ہمیشہ';

  @override
  String get profPerYear => 'سالانہ';

  @override
  String get profPerMonth => 'ماہانہ';

  @override
  String profAboutPerMonth(String amount) {
    return 'تقریباً $amount ماہانہ';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return 'ماہانہ کے مقابلے میں آپ $amount بچاتے ہیں';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return '12 × $monthly کے مقابلے میں آپ $amount بچاتے ہیں';
  }

  @override
  String get profPrepaidNote => 'پیشگی ادائیگی: یہ خود بخود تجدید نہیں ہوتا۔';

  @override
  String get profPaymentsUnavailable => 'ادائیگیاں اس وقت دستیاب نہیں ہیں۔';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months مہینے شامل کریں',
      one: '1 مہینہ شامل کریں',
    );
    return '$_temp0';
  }

  @override
  String get profGetProYearly => 'سالانہ Pro لیں';

  @override
  String get profGetProMonthly => 'ماہانہ Pro لیں';

  @override
  String get profConsultSeparate => 'مشاورتیں الگ ہیں';

  @override
  String profConsultSubPro(String percent) {
    return 'ہر بکنگ پر ادائیگی۔ Pro پر $percent% رعایت؛ ماہر کو پھر بھی اس کی پوری فیس ملتی ہے۔';
  }

  @override
  String profConsultSubFree(String percent) {
    return 'ہر بکنگ پر ادائیگی، کسی بھی پلان پر۔ Pro پر $percent% رعایت۔';
  }

  @override
  String profEndsRenewYearly(String date) {
    return '$date کو ختم · سالانہ تجدید کریں';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return '$date کو ختم · ماہانہ تجدید کریں';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return 'آپ کا پلان آپ کی مرضی کے مطابق $date کو ختم ہو جائے گا۔';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months مہینے',
      one: '1 مہینہ',
    );
    return 'تجدید کرنے سے $date سے $_temp0 شامل ہو جاتے ہیں اور مشاورتوں پر $percent% رعایت برقرار رہتی ہے۔ دونوں صورتوں میں آپ کی محفوظ کی ہوئی کوئی چیز ضائع نہیں ہوتی۔';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return 'سالانہ تجدید · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return 'ماہانہ تجدید · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return 'منسوخ۔ Pro $date تک چلتا رہے گا، پھر آپ کا اکاؤنٹ مفت پلان پر چلا جائے گا۔';
  }

  @override
  String profPaidUntilYearly(String date) {
    return '$date تک ادائیگی شدہ (سالانہ پلان)۔ یہ خود بخود تجدید نہیں ہوتا؛ جب چاہیں وقت بڑھا لیں۔';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return '$date تک ادائیگی شدہ (ماہانہ پلان)۔ یہ خود بخود تجدید نہیں ہوتا؛ جب چاہیں وقت بڑھا لیں۔';
  }

  @override
  String get profBillingHistory => 'ادائیگیوں کی تاریخچہ';

  @override
  String get profNoPayments =>
      'ابھی کوئی ادائیگی نہیں۔ Pro اور مشاورتوں کی رسیدیں یہاں نظر آئیں گی۔';

  @override
  String profReceipt(String id) {
    return 'رسید $id';
  }

  @override
  String get profDemoNoMoney => 'ڈیمو، کوئی رقم منتقل نہیں ہوئی';

  @override
  String get profStatusPaid => 'ادا شدہ';

  @override
  String get profStatusRefunded => 'رقم واپس';

  @override
  String get profStatusFailed => 'ناکام';

  @override
  String get profStatusPending => 'تصدیق ہو رہی ہے';

  @override
  String get profYourPlan => 'آپ کا پلان';

  @override
  String get profMoreSupport => 'مزید مدد';

  @override
  String get profProfileWebSubtitle =>
      'آپ کی تفصیلات، آپ کے اہداف اور آپ کے علاج سے متعلق سب کچھ۔';

  @override
  String get profResourcesWebSubtitle =>
      'معالجین کے جائزہ شدہ رہنما، عام سوالات کے جوابات، اور وہ لوگ جنہیں فون کیا جا سکے۔';

  @override
  String get profHelpNowAlwaysFree => 'فوری مدد، ہمیشہ مفت';

  @override
  String get profSettingsWebSubtitle =>
      'آپ کا اکاؤنٹ، آپ کی رازداری، اور Mettafy آپ کے لیے کیسے کام کرتا ہے۔';

  @override
  String get profDetailName => 'نام';

  @override
  String get profDetailEmail => 'ای میل';

  @override
  String get profDetailPhone => 'فون';

  @override
  String get profDetailAge => 'عمر';

  @override
  String get profNotAdded => 'شامل نہیں کیا گیا';

  @override
  String get profAgeConfirmed => 'بالغ، 18 سال یا زیادہ (تصدیق شدہ)';

  @override
  String get profAgeNotConfirmed => 'تصدیق نہیں ہوئی';

  @override
  String get profMemberSince => 'رکن کب سے';

  @override
  String get profSignInSecurity => 'سائن اِن اور سیکیورٹی';

  @override
  String get profTwoStep => 'دو مرحلہ تصدیق';

  @override
  String get profTwoStepOnBody =>
      'آن ہے۔ سائن اِن کرتے وقت ہم آپ کی authenticator ایپ سے ایک کوڈ مانگتے ہیں۔';

  @override
  String get profTwoStepOffBody =>
      'سائن اِن کرتے وقت authenticator ایپ سے ایک کوڈ مانگیں۔';

  @override
  String get profTwoStepOffToast =>
      'دو مرحلہ تصدیق بند کرنے کے لیے سپورٹ سے رابطہ کریں۔ یہ آپ کے اکاؤنٹ کو زیادہ محفوظ رکھتی ہے۔';

  @override
  String get profAppLock => 'غیر فعال رہنے پر لاک کریں';

  @override
  String get profAppLockBody =>
      '5 منٹ دور رہنے کے بعد فنگر پرنٹ یا PIN مانگیں۔';

  @override
  String get profBlurPreview => 'ایپ سوئچر میں چھپائیں';

  @override
  String get profBlurPreviewBody =>
      'ایپس کے درمیان سوئچ کرتے وقت Mettafy کو دھندلا کر دیں۔';

  @override
  String get profSignedInDevices => 'سائن اِن شدہ ڈیوائسز';

  @override
  String get profThisDevice => 'یہ ڈیوائس';

  @override
  String get profDeleteAccount => 'اکاؤنٹ حذف کریں';

  @override
  String get profDeleteAccountSub =>
      'اپنے اکاؤنٹ اور ڈیٹا کو حذف کرنے کی درخواست دیں';

  @override
  String get profThemeLight => 'لائٹ';

  @override
  String get profThemeLightBody => 'روشن سطحیں، دن کے وقت کے لیے';

  @override
  String get profThemeDark => 'ڈارک';

  @override
  String get profThemeDarkBody =>
      'درجہ وار گہری سطحیں، رات میں آنکھوں کے لیے آسان';

  @override
  String get profThemeMatchDevice => 'میری ڈیوائس کے مطابق';

  @override
  String get profThemeMatchDeviceBody =>
      'آپ کے فون یا کمپیوٹر کی ترتیب کی پیروی کرتا ہے';

  @override
  String get profThemeSystem => 'سسٹم';

  @override
  String profOpensHere(String what) {
    return '$what یہاں کھلے گا';
  }

  @override
  String get profGuidesAndQuestions => 'رہنما اور سوالات';

  @override
  String get profGuidesAndQuestionsSub => 'مضامین، جوابات اور بحران کے وسائل';

  @override
  String get profContactSupport => 'سپورٹ سے رابطہ کریں';

  @override
  String get profContactSupportSub =>
      'ہم عموماً ایک کاروباری دن کے اندر جواب دیتے ہیں';

  @override
  String get profReportProblem => 'مسئلے کی اطلاع دیں';

  @override
  String get profLegal => 'قانونی';

  @override
  String get profTerms => 'استعمال کی شرائط';

  @override
  String get profPrivacyNotice => 'رازداری کا نوٹس';

  @override
  String get profClinicalSafety => 'طبی حفاظت کا بیان';

  @override
  String get profLicences => 'اوپن سورس لائسنس';

  @override
  String profVersion(String version) {
    return 'ورژن $version';
  }

  @override
  String get safetyEmergencyServicesName => 'ایمرجنسی سروسز';

  @override
  String get safetyEmergencyServicesDetail =>
      'اگر آپ ابھی خطرے میں ہیں، یا خود کو نقصان پہنچانے کے خیالات پر عمل کر سکتے ہیں۔';

  @override
  String get safetyCrisisLineDetail =>
      'تربیت یافتہ کاؤنسلرز کی طرف سے مفت اور رازدارانہ مدد، جسے حکومتِ ہند چلاتی ہے۔ اپنی زبان میں بات کریں۔';

  @override
  String safetyCallNumber(String number) {
    return '$number پر کال کریں';
  }

  @override
  String get safetyTrustedMessage =>
      'میں ابھی ٹھیک نہیں ہوں اور مجھے کسی کا ساتھ چاہیے۔ کیا آپ مجھے کال کر سکتے ہیں یا میرے پاس آ سکتے ہیں؟';

  @override
  String get safetyCrisisTitle => 'آپ اکیلے نہیں ہیں';

  @override
  String get safetyCrisisIntro =>
      'اگر اس وقت سب کچھ بہت زیادہ لگ رہا ہے تو کسی انسان سے رابطہ کریں۔ آپ کو صحیح الفاظ کی ضرورت نہیں، اور سب کچھ سمجھانا بھی ضروری نہیں۔';

  @override
  String get safetyCrisisHeader => 'فوری مدد';

  @override
  String get safetyCrisisClose => 'فوری مدد بند کریں';

  @override
  String safetyNumberSemantics(String digits) {
    return 'نمبر $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action، $name';
  }

  @override
  String get safetyTrustedTitle =>
      'کسی ایسے شخص سے بات کریں جس پر آپ بھروسا کرتے ہیں';

  @override
  String get safetyTrustedBody =>
      'کوئی دوست، گھر کا کوئی فرد، پڑوسی یا ساتھ کام کرنے والا۔ ان سے کہیں کہ آپ کو کال کریں یا کچھ دیر آپ کے ساتھ رہیں۔';

  @override
  String get safetyTrustedEyebrow => 'آپ یہ بھیج سکتے ہیں';

  @override
  String safetyQuoted(String text) {
    return '“$text”';
  }

  @override
  String get safetyTrustedCopy => 'یہ پیغام کاپی کریں';

  @override
  String get safetyTrustedCopied =>
      'پیغام کاپی ہو گیا۔ اسے کسی بھی چیٹ میں پیسٹ کریں۔';

  @override
  String get safetyGroundTitle => 'ایک لمحے کے لیے خود کو سنبھالیں';

  @override
  String get safetyGroundBody =>
      'پانچ چیزیں جو آپ دیکھ سکتے ہیں، چار جو سن سکتے ہیں، تین جنہیں چھو سکتے ہیں۔ 3 منٹ، آنکھیں کھلی رکھ کر۔';

  @override
  String get safetyGroundSemantics =>
      'ایک لمحے کے لیے خود کو سنبھالیں۔ پانچ حواس، 3 منٹ۔';

  @override
  String get safetyNoteFree =>
      'فوری مدد ہر پلان پر سب کے لیے مفت ہے۔ اس کے لیے کبھی سبسکرپشن کی ضرورت نہیں۔';

  @override
  String get safetyNoteNotEmergency =>
      'Mettafy ایمرجنسی سروس نہیں ہے اور بات چیت کی نگرانی نہیں کرتا۔ ہندوستان سے باہر اپنے مقامی ایمرجنسی نمبر پر کال کریں۔';

  @override
  String get wellTagBeginner => 'ابتدائی';

  @override
  String get wellTagGentle => 'ہلکا پھلکا';

  @override
  String get wellTagChair => 'کرسی';

  @override
  String get wellTagRestorative => 'آرام بخش';

  @override
  String get wellTagMobility => 'لچک';

  @override
  String get wellTagMorning => 'صبح';

  @override
  String get wellTagEvening => 'شام';

  @override
  String get wellCatYoga => 'یوگا';

  @override
  String get wellCatMeditation => 'مراقبہ';

  @override
  String get wellCatBreathing => 'سانس';

  @override
  String wellStageOwnPace(String step) {
    return '$step۔ اپنی رفتار سے کریں۔';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return '$inhale سیکنڈ اندر · $exhale سیکنڈ باہر';
  }

  @override
  String get wellNeedsYoga => 'ایک میٹ یا مضبوط کرسی، اور بازو پھیلانے کی جگہ۔';

  @override
  String get wellNeedsMeditation =>
      'کوئی جگہ جہاں آپ آرام سے بیٹھ یا لیٹ سکیں۔ ہیڈفون مددگار ہیں۔';

  @override
  String get wellNeedsBreathing =>
      'کچھ نہیں۔ جیسے آرام ہو، بیٹھ جائیں یا کھڑے رہیں۔';

  @override
  String get wellNeedsReflection => 'لکھنے کے لیے کچھ، یا بس آپ کے خیالات۔';

  @override
  String get wellNeedsOther =>
      'کچھ خاص نہیں۔ اپنی جگہ اور توانائی کے مطابق ڈھال لیں۔';

  @override
  String get wellSafetyYoga =>
      'اتنا ہی حرکت کریں جتنا آرام دہ لگے۔ اگر کہیں درد ہو تو ہلکا کر دیں یا وہ آسن چھوڑ دیں۔';

  @override
  String get wellSafetyBreathing =>
      'سانس نرمی سے لیں اور کبھی نہ روکیں۔ اگر چکر آئے، سر ہلکا لگے یا بے چینی بڑھے تو رک جائیں اور معمول کے مطابق سانس لیں۔';

  @override
  String get wellSafetyMeditation =>
      'آپ آنکھیں کھلی رکھ سکتے ہیں، حرکت کر سکتے ہیں، یا کسی بھی وقت رک سکتے ہیں۔ اگر اندر کی طرف دھیان دینا بےآرام لگے تو آنکھیں کھلی رکھنے والا طریقہ آزمائیں۔';

  @override
  String get wellSafetySleep =>
      'اگر نیند کی مشکل کئی ہفتوں تک رہے یا آپ کے دن پر اثر ڈالے تو کسی ماہر سے بات کرنا بہتر ہے۔';

  @override
  String get wellSafetyOther =>
      'ہر چیز کو اتنا ہی رکھیں جتنا آج آپ کا جسم اور توانائی اجازت دیں۔';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf یہ مشق عمومی بہبود میں مدد دیتی ہے اور کوئی علاج نہیں ہے۔';
  }

  @override
  String get wellPracticeFallback => 'مشق';

  @override
  String get wellOfflineNotSaved =>
      'آپ آف لائن ہیں۔ یہ تبدیلی محفوظ نہیں ہوئی۔';

  @override
  String get wellDurationAny => 'کوئی بھی دورانیہ';

  @override
  String get wellDurationShort => '5 منٹ سے کم';

  @override
  String get wellDurationMedium => '5 سے 15 منٹ';

  @override
  String get wellDurationLong => '15 منٹ سے زیادہ';

  @override
  String get wellFormatAny => 'کوئی بھی فارمیٹ';

  @override
  String get wellFormatVideo => 'ویڈیو';

  @override
  String get wellFormatAudio => 'آڈیو';

  @override
  String get wellFormatGuided => 'رہنمائی کے ساتھ';

  @override
  String get wellFormatRead => 'پڑھنے کے لیے';

  @override
  String get wellFeedbackHelpful => 'مددگار';

  @override
  String get wellFeedbackNotHelpful => 'مددگار نہیں';

  @override
  String get wellFeedbackUncomfortable => 'بےآرام';

  @override
  String get wellFeedbackWorse => 'میری طبیعت مزید خراب ہوئی';

  @override
  String get wellSleepRestless => 'بےچین';

  @override
  String get wellSleepOkay => 'ٹھیک';

  @override
  String get wellSleepRested => 'تازہ دم';

  @override
  String get wellBreathingTitle => 'سانس';

  @override
  String get wellForSleep => 'نیند کے لیے';

  @override
  String get wellDayFeelsHeavy => 'جب دن بھاری لگے';

  @override
  String get wellDayFeelsHeavySub =>
      'تناؤ کے لیے مختصر طریقے، زیادہ تر آنکھیں کھلی رکھ کر۔';

  @override
  String get wellSleepStressTitle => 'نیند اور تناؤ';

  @override
  String get wellSleepSettings => 'نیند کی ترتیبات';

  @override
  String get wellBack => 'واپس';

  @override
  String get wellOtherWays => 'مشق کے دوسرے طریقے';

  @override
  String get wellPreferDifferent => 'کچھ اور چاہیے؟';

  @override
  String get wellNotToday => 'آج نہیں؟';

  @override
  String get wellStartSession => 'سیشن شروع کریں';

  @override
  String get wellExploreTitle => 'دریافت کریں';

  @override
  String get wellSavedSessions => 'محفوظ سیشن';

  @override
  String get wellSearchHint => 'یوگا، سانس، نیند تلاش کریں';

  @override
  String get wellSearching => 'تلاش ہو رہی ہے…';

  @override
  String get wellNoSessionsFound => 'کوئی سیشن نہیں ملا';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سیشن',
      one: '1 سیشن',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return '“$query” سے کچھ نہیں ملا';
  }

  @override
  String get wellNothingMatchesBody =>
      'کوئی چھوٹا لفظ آزمائیں، یا زمرے کے لحاظ سے لائبریری دیکھیں۔';

  @override
  String get wellOpenLibrary => 'لائبریری کھولیں';

  @override
  String get wellLoadPracticesFailed => 'ہم مشقیں لوڈ نہیں کر سکے';

  @override
  String wellNothingTagged(String tag) {
    return 'اس وقت “$tag” کے ساتھ کچھ نہیں';
  }

  @override
  String get wellNothingTaggedBody =>
      'کوئی اور ٹیگ آزمائیں، یا پوری لائبریری دیکھیں۔';

  @override
  String get wellBrowseLibrary => 'پوری لائبریری دیکھیں';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return 'آج کا معمول، $total میں سے $done مکمل';
  }

  @override
  String get wellTodaysRoutine => 'آج کا معمول';

  @override
  String wellDoneOf(int done, int total) {
    return '$total میں سے $done مکمل';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return '$total میں سے $done مکمل · تقریباً $minutes منٹ باقی';
  }

  @override
  String get wellLibraryTitle => 'یوگا اور مراقبہ';

  @override
  String get wellSearchLibrary => 'لائبریری میں تلاش کریں';

  @override
  String get wellFilters => 'فلٹر';

  @override
  String wellFiltersCount(int count) {
    return 'فلٹر · $count';
  }

  @override
  String get wellChairFriendly => 'کرسی پر ممکن';

  @override
  String get wellEyesOpen => 'آنکھیں کھلی';

  @override
  String get wellLoadLibraryFailed => 'ہم لائبریری لوڈ نہیں کر سکے';

  @override
  String get wellEditRoutine => 'معمول میں ترمیم';

  @override
  String get wellDone => 'ہو گیا';

  @override
  String get wellEditRoutineIntro =>
      'دن کے ہر حصے کے لیے جو مناسب لگے، چنیں۔ کوئی وقت خالی چھوڑنا بھی ٹھیک ہے۔';

  @override
  String get wellSaveRoutine => 'معمول محفوظ کریں';

  @override
  String get wellNothingPlanned => 'آج کچھ طے نہیں';

  @override
  String get wellNothingPlannedBody =>
      'فارغ دن بھی ٹھیک ہے۔ چاہیں تو کوئی چھوٹی سی چیز شامل کر لیں۔';

  @override
  String get wellPlanSomething => 'کچھ طے کریں';

  @override
  String get wellNotTodaySwapSkip => 'آج نہیں؟ بدلیں یا چھوڑ دیں';

  @override
  String get wellMyWellness => 'میری بہبود';

  @override
  String get wellBreathingSubtitle =>
      'مختصر، نرم رفتار جسے آپ کسی بھی وقت بدل سکتے ہیں۔ نہ کچھ روکنا ہے، نہ کچھ صحیح کرنا ہے۔';

  @override
  String get wellExercises => 'مشقیں';

  @override
  String get wellSleepStressSubtitle =>
      'سکون سے دن سمیٹنا، آپ کے ہفتے پر ایک نظر، اور بھاری لمحوں کے لیے مختصر طریقے۔';

  @override
  String get wellWindDownTime => 'سکون کا وقت';

  @override
  String get wellExploreWebSubtitle =>
      'آج کا آپ کا پلان، اور جب چاہیں دریافت کرنے کے لیے مشقیں۔';

  @override
  String get wellSaved => 'محفوظ';

  @override
  String get wellExploreByNeed => 'اپنی ضرورت کے مطابق دریافت کریں';

  @override
  String get wellSessions => 'سیشن';

  @override
  String get wellSeeAll => 'سب دیکھیں';

  @override
  String get wellTodaysPlan => 'آج کا پلان';

  @override
  String get wellOpenRoutine => 'معمول کھولیں';

  @override
  String get wellNothingPlannedShort => 'آج کچھ طے نہیں۔ فارغ دن بھی ٹھیک ہے۔';

  @override
  String get wellForThisEvening => 'آج شام کے لیے';

  @override
  String get wellGentleClose => 'دن کو سکون سے ختم کرنے کا ایک طریقہ۔';

  @override
  String get wellStart => 'شروع کریں';

  @override
  String wellStartNamed(String title) {
    return '$title شروع کریں';
  }

  @override
  String get wellDetails => 'تفصیلات';

  @override
  String wellDetailsFor(String title) {
    return '$title کی تفصیلات';
  }

  @override
  String get wellClear => 'صاف کریں';

  @override
  String get wellLibrary => 'لائبریری';

  @override
  String get wellLibrarySubtitle =>
      'عام طور پر ابتدائی لوگوں کے لیے آسان، اور ہر جگہ کرسی والے اور آنکھیں کھلی رکھنے والے انداز موجود۔';

  @override
  String get wellEditEachPart => 'دن کے ہر حصے میں ترمیم کریں';

  @override
  String get wellYourDay => 'آپ کا دن';

  @override
  String get wellDailyRoutine => 'روزانہ کا معمول';

  @override
  String get wellDailyRoutineSubtitle =>
      'آج کے لیے ایک مختصر پلان، آپ کے وقت اور توانائی کے مطابق۔ کچھ بھی بدلیں یا چھوڑ دیں۔';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String get wellYouWillNeed => 'آپ کو کیا چاہیے';

  @override
  String get wellThePoses => 'آسن';

  @override
  String get wellWhatHappens => 'کیا ہوتا ہے';

  @override
  String get wellComfortSafety => 'آرام اور حفاظت';

  @override
  String get wellRemoveFromSaved => 'محفوظ سے ہٹائیں';

  @override
  String get wellSaveForLater => 'بعد کے لیے محفوظ کریں';

  @override
  String get wellSavedForLater => 'بعد کے لیے محفوظ ہو گیا';

  @override
  String get wellRemovedFromSaved => 'محفوظ سے ہٹا دیا گیا';

  @override
  String get wellLoadPracticeFailed => 'ہم یہ مشق لوڈ نہیں کر سکے';

  @override
  String get wellPracticeUnavailable => 'یہ مشق دستیاب نہیں';

  @override
  String get wellPracticeUnavailableBody =>
      'ہو سکتا ہے جائزے کے بعد اسے اپ ڈیٹ کیا گیا ہو یا ہٹا دیا گیا ہو۔ لائبریری میں ملتے جلتے سیشن موجود ہیں۔';

  @override
  String get wellOneMinute => 'ایک منٹ';

  @override
  String get wellPauseAnywhere => 'ایک وقفہ جو آپ کہیں بھی لے سکتے ہیں';

  @override
  String get wellSixBreaths =>
      'چھ دھیمی سانسیں۔ آنکھیں کھلی یا بند، بیٹھ کر یا کھڑے ہو کر۔';

  @override
  String get wellStartOneMinuteReset => 'ایک منٹ کا وقفہ شروع کریں';

  @override
  String wellBreathCardSemantic(String title, String pattern, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes منٹ',
      one: '1 منٹ',
    );
    return '$title، $pattern، $_temp0';
  }

  @override
  String wellPatternMinutes(String pattern, int minutes) {
    return '$pattern · $minutes منٹ';
  }

  @override
  String get wellGentleByDesign => 'نرمی کو مدِنظر رکھ کر بنایا گیا';

  @override
  String get wellGentleByDesignBody =>
      'نہ سانس روکنا، نہ کوئی زور زبردستی۔ اگر چکر آئے، سر ہلکا لگے یا بے چینی بڑھے تو رک جائیں اور معمول کے مطابق سانس لیں۔';

  @override
  String get wellPreferNotBreath => 'سانس پر دھیان نہیں دینا چاہتے؟';

  @override
  String get wellPreferNotBreathBody =>
      'یہ عام بات ہے۔ حواس کے ذریعے خود کو سنبھالنے سے دھیان جسم سے باہر رہتا ہے۔';

  @override
  String get wellAll => 'سب';

  @override
  String get wellLength => 'دورانیہ';

  @override
  String get wellFormat => 'فارمیٹ';

  @override
  String get wellComfort => 'آرام';

  @override
  String get wellChairFriendlyDesc =>
      'ہر حرکت کا بیٹھ کر کرنے والا انداز موجود ہے۔';

  @override
  String get wellEyesOpenDesc =>
      'کہیں بھی آنکھیں بند کرنے یا اندر کی طرف دھیان دینے کو نہیں کہا جاتا۔';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سیشن دکھائیں',
      one: '1 سیشن دکھائیں',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => 'ان فلٹرز سے کچھ نہیں ملا';

  @override
  String get wellNoFilterMatchesBody =>
      'کم فلٹر یا کوئی اور لفظ آزمائیں۔ زیادہ تر سیشنز کے کرسی والے اور آنکھیں کھلی رکھنے والے انداز موجود ہیں۔';

  @override
  String get wellClearFilters => 'فلٹر صاف کریں';

  @override
  String get wellLoading => 'لوڈ ہو رہا ہے';

  @override
  String get wellOffline => 'آپ آف لائن ہیں';

  @override
  String get wellLoadFailed => 'ہم اسے لوڈ نہیں کر سکے';

  @override
  String get wellCheckConnection => 'اپنا کنکشن دیکھیں اور دوبارہ کوشش کریں۔';

  @override
  String get wellLoadRoutineFailed => 'ہم آج کا معمول لوڈ نہیں کر سکے';

  @override
  String get wellMetaAudioTranscript => 'آڈیو مع تحریر';

  @override
  String get wellMetaChairOption => 'کرسی کا انتخاب';

  @override
  String get wellMetaEyesOpen => 'آنکھیں کھلی';

  @override
  String get wellFormatReadShort => 'پڑھیں';

  @override
  String get wellBadgeChairOption => 'کرسی کا انتخاب';

  @override
  String get wellBadgeEyesOpen => 'آنکھیں کھلی';

  @override
  String get wellBadgeEyesOpenOption => 'آنکھیں کھلی رکھنے کا انتخاب';

  @override
  String get wellBadgeCaptions => 'کیپشن';

  @override
  String get wellBadgeTranscript => 'تحریر';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label۔ $caption';
  }

  @override
  String get wellTileYogaCaption => 'ہلکی حرکت، کرسی کے انتخاب';

  @override
  String get wellTileMeditationCaption => 'ہر جگہ آنکھیں کھلی رکھنے کا انتخاب';

  @override
  String get wellTileBreathingCaption => 'نرم رفتار، سانس روکنا نہیں';

  @override
  String get wellTileSleepCaption => 'دن سمیٹنا اور خود کو سنبھالنا';

  @override
  String wellSuggestedBecause(String reason) {
    return 'تجویز کی وجہ: $reason';
  }

  @override
  String get wellFootnote =>
      'بہبود کی مشقیں عمومی بہبود میں مدد دیتی ہیں۔ یہ کسی بیماری کا علاج نہیں کرتیں اور نہ ہی ماہرانہ نگہداشت کی جگہ لیتی ہیں۔';

  @override
  String get wellNothingSaved => 'ابھی کچھ محفوظ نہیں';

  @override
  String get wellNothingSavedBody =>
      'کسی بھی سیشن کو یہاں رکھنے کے لیے اس کے بُک مارک پر ٹیپ کریں۔';

  @override
  String get wellPause => 'روکیں';

  @override
  String get wellPlay => 'چلائیں';

  @override
  String wellTimeOf(String position, String total) {
    return '$total میں سے $position';
  }

  @override
  String get wellStopWhenever => 'جب ضرورت ہو، رک جائیں';

  @override
  String get wellUnsafeHelp =>
      'اگر آپ خود کو غیر محفوظ یا بہت پریشان محسوس کریں تو ابھی مدد لے سکتے ہیں۔ یہ ہمیشہ مفت ہے۔';

  @override
  String get wellStopSession => 'سیشن روکیں';

  @override
  String get wellGetHelpNow => 'ابھی مدد لیں';

  @override
  String get wellClose => 'بند کریں';

  @override
  String get wellOpenPracticeFailed => 'ہم یہ مشق کھول نہیں سکے';

  @override
  String get wellLoadingPractice => 'مشق لوڈ ہو رہی ہے';

  @override
  String get wellAllDoneToday => 'آج کے لیے سب مکمل';

  @override
  String wellMinLeftToday(int minutes) {
    return 'آج تقریباً $minutes منٹ باقی';
  }

  @override
  String get wellNothingElsePlanned => 'آج اور کچھ طے نہیں';

  @override
  String get wellMinimumDay => 'کم سے کم محنت والا دن';

  @override
  String get wellMinimumDayDesc =>
      'صرف ایک مختصر سرگرمی رہتی ہے۔ آپ کا ہفتہ برقرار رہتا ہے۔';

  @override
  String get wellMinimumDayOn => 'آج صرف ایک مختصر سرگرمی ہے';

  @override
  String get wellMinimumDayOff => 'آپ کا پورا پلان واپس آ گیا';

  @override
  String get wellMetaAudio => 'آڈیو';

  @override
  String wellMarkDone(String title) {
    return 'مکمل نشان زد کریں: $title';
  }

  @override
  String wellMarkNotDone(String title) {
    return 'نامکمل نشان زد کریں: $title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title، $meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title، $meta، آج کے لیے چھوڑ دیا';
  }

  @override
  String get wellSkippedTomorrowFresh => 'آج کے لیے چھوڑ دیا · کل نئی شروعات';

  @override
  String get wellUndo => 'واپس لیں';

  @override
  String wellUndoSkip(String title) {
    return 'چھوڑنا واپس لیں: $title';
  }

  @override
  String get wellReplaceOrSkip => 'بدلیں یا چھوڑ دیں';

  @override
  String get wellSwapAudioOnly => 'صرف آڈیو';

  @override
  String get wellSwapSimilar => 'ملتا جلتا سکون بخش اثر';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · $minutes منٹ۔ آج دل نہیں چاہ رہا؟';
  }

  @override
  String wellSwapFor(String title) {
    return '$title سے بدلیں';
  }

  @override
  String wellSwappedFor(String title) {
    return '$title سے بدل دیا';
  }

  @override
  String get wellSkipForToday => 'آج کے لیے چھوڑ دیں';

  @override
  String get wellSkipForTodayDesc =>
      'کوئی تسلسل نہیں ٹوٹے گا۔ کل نئی شروعات ہوگی۔';

  @override
  String get wellSkippedToast => 'آج کے لیے چھوڑ دیا۔ کچھ ضائع نہیں ہوا۔';

  @override
  String get wellEditWholeRoutine => 'پورے معمول میں ترمیم کریں';

  @override
  String wellChooseFor(String slot) {
    return '$slot کے لیے چنیں';
  }

  @override
  String get wellLoadOptionsFailed => 'ہم انتخابات لوڈ نہیں کر سکے';

  @override
  String get wellNothingSuitsSlot => 'اس وقت اس حصے کے لیے کچھ مناسب نہیں';

  @override
  String get wellLeavingFreeFine => 'اسے خالی چھوڑنا بھی ٹھیک ہے۔';

  @override
  String wellLeaveSlotFree(String slot) {
    return '$slot خالی چھوڑ دیں';
  }

  @override
  String get wellSlotIntentMorning =>
      'صبح · 3 سے 10 منٹ۔ کچھ حرکت کے ساتھ ایک آسان شروعات۔';

  @override
  String get wellSlotIntentMidday => 'دوپہر · 2 سے 5 منٹ۔ کام کے بیچ ایک وقفہ۔';

  @override
  String get wellSlotIntentAfternoon =>
      'سہ پہر · 5 سے 15 منٹ۔ کچھ فعال یا بامعنی۔';

  @override
  String get wellSlotIntentEvening =>
      'شام · 5 سے 15 منٹ۔ دن سے نرمی کے ساتھ نکلنا۔';

  @override
  String get wellSlotIntentBeforeSleep =>
      'سونے سے پہلے · 3 سے 10 منٹ۔ سونے کے مقررہ وقت میں مدد دیتا ہے۔';

  @override
  String wellAddSomethingFor(String slot) {
    return '$slot کے لیے کچھ شامل کریں';
  }

  @override
  String get wellFreeSlotFine => 'اختیاری۔ خالی وقت بھی ٹھیک ہے۔';

  @override
  String get wellChange => 'بدلیں';

  @override
  String wellChangeSlotActivity(String slot) {
    return '$slot کی سرگرمی بدلیں';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return '$slot سے ہٹائیں';
  }

  @override
  String wellSlotNowFree(String slot) {
    return '$slot اب خالی ہے';
  }

  @override
  String get wellLighterDay => 'ایک ہلکا دن';

  @override
  String get wellLighterDayBody =>
      'آج کا باقی پلان آرام کر رہا ہے، ضائع نہیں ہوا۔ جب چاہیں اسے بند کر دیں۔';

  @override
  String get wellTodayDone => 'آج کا کام مکمل';

  @override
  String get wellRestIsPlan => 'آرام بھی پلان کا حصہ ہے۔';

  @override
  String get wellHowPlanned => 'آج کا پلان کیسے بنا';

  @override
  String get wellHowPlannedGoals =>
      'آپ کے اہداف سے: پُرسکون شامیں اور روزمرہ کا کم تناؤ۔';

  @override
  String get wellHowPlannedTime =>
      'اس وقت کے مطابق جو آپ نے بتایا کہ ہفتے کے دنوں میں آپ کے پاس ہوتا ہے۔';

  @override
  String get wellHowPlannedRatings =>
      'جسے آپ نے مددگار کہا، اس کے مطابق، اور جو مددگار نہیں تھا وہ کم۔';

  @override
  String get wellHowPlannedNoStreak =>
      'چھوڑنا کبھی آپ کے خلاف نہیں گنا جاتا۔ کوئی تسلسل ٹوٹنے کا ڈر نہیں۔';

  @override
  String get wellTonight => 'آج رات';

  @override
  String get wellTonightWindDownOn => 'آج رات · سکون کا وقت آن';

  @override
  String get wellTakeItSlowly => 'آہستہ آہستہ کریں';

  @override
  String wellWindDownStartsAt(String time) {
    return 'سکون کا وقت $time پر شروع ہوتا ہے';
  }

  @override
  String get wellWindDownOnBody =>
      'روشنی مدھم، فون خاموش۔ جب تیار ہوں تو باڈی اسکین شروع کریں، یا بس آرام کریں۔';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return 'تقریباً $minutes منٹ، جو $time پر بتیاں بجھانے پر ختم ہوگا۔';
  }

  @override
  String get wellBeginBodyScan => 'باڈی اسکین شروع کریں';

  @override
  String get wellEndWindDown => 'سکون کا وقت ختم کریں';

  @override
  String get wellStartWindDownNow => 'ابھی سکون کا وقت شروع کریں';

  @override
  String get wellWindDownChecklist => 'سکون کے وقت کی فہرست';

  @override
  String get wellHowDidYouSleep => 'آپ کی نیند کیسی رہی؟';

  @override
  String get wellLastNight => 'پچھلی رات';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return '$hours گھنٹے $minutes منٹ';
  }

  @override
  String get wellLoadSleepWeekFailed => 'ہم آپ کے ہفتے کی نیند لوڈ نہیں کر سکے';

  @override
  String get wellRateFewNights =>
      'چند راتوں کی درجہ بندی کریں، آپ کا ہفتہ یہاں نظر آئے گا۔';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return 'اس ہفتے کی نیند، ہر رات $low سے $high کے درمیان';
  }

  @override
  String wellSleepAverage(String average) {
    return 'اس ہفتے کا اوسط $average، آپ کے اپنے چیک اِن سے۔';
  }

  @override
  String get wellSteadyBedtimeFallback => 'سونے کا مقررہ وقت کیوں مددگار ہے';

  @override
  String wellMinRead(int minutes) {
    return '$minutes منٹ کا مطالعہ';
  }

  @override
  String get wellPoorSleepTitle => 'اگر نیند خراب رہتی ہے';

  @override
  String get wellPoorSleepBody =>
      'جب نیند کی مشکل کئی ہفتوں تک رہے یا آپ کے دن پر اثر ڈالے، تو کوئی ماہر وجہ سمجھنے میں مدد کر سکتا ہے۔ یہ مشقیں معمول بنانے میں مدد دیتی ہیں؛ یہ بےخوابی کا علاج نہیں کرتیں۔';

  @override
  String get wellFindHelp => 'مدد تلاش کریں';

  @override
  String get wellWindDownReminder =>
      'بتیاں بجھانے سے 20 منٹ پہلے ایک نرم یاد دہانی۔ یہ خاموش رہتی ہے اور کبھی دہرائی نہیں جاتی۔';

  @override
  String wellStartAt(String time) {
    return '$time پر شروع';
  }

  @override
  String wellLightsOutAt(String time) {
    return '$time پر بتیاں بند';
  }

  @override
  String get wellBreatheIn => 'سانس اندر';

  @override
  String get wellBreatheOut => 'سانس باہر';

  @override
  String get wellBreatheRest => 'ٹھہریں';

  @override
  String get wellPaused => 'رُکا ہوا';

  @override
  String get wellSlower => 'آہستہ';

  @override
  String get wellFaster => 'تیز';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return 'آپ کی رفتار: $inhale سیکنڈ اندر، $exhale سیکنڈ باہر';
  }

  @override
  String get wellYourPace => 'آپ کی رفتار';

  @override
  String get wellResume => 'دوبارہ شروع کریں';

  @override
  String get wellFinish => 'ختم کریں';

  @override
  String get wellLightHeaded =>
      'سر ہلکا لگ رہا ہے؟ رک جائیں اور معمول کے مطابق سانس لیں۔';

  @override
  String get wellTryGrounding => 'اس کے بجائے خود کو سنبھالنے کی مشق آزمائیں';

  @override
  String get wellStopAndClose => 'روکیں اور بند کریں';

  @override
  String get wellSafetyInfo => 'حفاظتی معلومات';

  @override
  String get wellBreathStopInfo =>
      'سانس نرمی سے لیں اور کبھی نہ روکیں۔ اگر چکر آئے، سر ہلکا لگے، سانس پھولے، گھبراہٹ ہو یا پریشانی بڑھے تو رک جائیں اور معمول کے مطابق سانس لیں۔';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return 'جب گنتی “$inCue” پر چلے تو سانس اندر لیں، اور “$outCue” پر باہر۔ اگر آرام دہ ہو تو ناک سے۔';
  }

  @override
  String get wellBreathHow =>
      'بڑھنے پر سانس اندر، سکڑنے پر باہر۔ اگر آرام دہ ہو تو ناک سے سانس لیں۔';

  @override
  String get wellTranscript => 'تحریر';

  @override
  String get wellSleepTimer => 'نیند ٹائمر';

  @override
  String get wellSleepTimerOff => 'آف · آخر تک چلائیں';

  @override
  String wellPauseAfter(int minutes) {
    return '$minutes منٹ بعد روکیں';
  }

  @override
  String get wellCloseSession => 'سیشن بند کریں';

  @override
  String get wellCaptionsOn => 'کیپشن آن';

  @override
  String get wellCaptionsOff => 'کیپشن آف';

  @override
  String get wellClosePlayer => 'پلیئر بند کریں';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'نیند ٹائمر، $minutes منٹ',
      one: 'نیند ٹائمر، 1 منٹ',
    );
    return '$_temp0';
  }

  @override
  String wellPoseOf(int current, int total) {
    return 'آسن $current از $total';
  }

  @override
  String wellStageOf(int current, int total) {
    return 'مرحلہ $current از $total';
  }

  @override
  String wellSeated(String line) {
    return 'بیٹھ کر: $line';
  }

  @override
  String get wellBack10 => '10 سیکنڈ پیچھے';

  @override
  String get wellForward10 => '10 سیکنڈ آگے';

  @override
  String get wellStandingVersion => 'کھڑے ہو کر';

  @override
  String get wellChairVersion => 'کرسی پر';

  @override
  String get wellNextPose => 'اگلا آسن';

  @override
  String get wellBackgroundSound => 'پس منظر کی آواز';

  @override
  String get wellBackgroundSoundOn => 'پس منظر کی آواز آن';

  @override
  String get wellBackgroundSoundOff => 'پس منظر کی آواز آف';

  @override
  String wellPlaybackSpeed(String speed) {
    return 'چلانے کی رفتار $speed';
  }

  @override
  String get wellSafetyWhenStop => 'حفاظت: کب رکنا ہے';

  @override
  String get wellPainDizziness => 'درد، چکر یا پریشانی؟';

  @override
  String get wellStopAnyTime => 'کسی بھی وقت رک جائیں';

  @override
  String get wellHideTranscript => 'تحریر چھپائیں';

  @override
  String wellVideoSemantic(String title) {
    return '$title ویڈیو';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return '$title ویڈیو، کرسی والا انداز';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time، $title۔ $line';
  }

  @override
  String get wellRestWell => 'اچھی طرح آرام کریں';

  @override
  String get wellNicelyDone => 'بہت خوب';

  @override
  String get wellAnyPracticeCounts => 'ہر مشق شمار ہوتی ہے۔';

  @override
  String get wellEverythingToday => 'آج کے لیے بس اتنا ہی۔';

  @override
  String wellProgressToday(String done, String total) {
    return 'یہ آج کے $total میں سے $done ہیں۔';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'کوئی نہیں',
      '1': 'ایک',
      '2': 'دو',
      '3': 'تین',
      '4': 'چار',
      '5': 'پانچ',
      '6': 'چھ',
      '7': 'سات',
      '8': 'آٹھ',
      'other': '$n',
    });
    return '$_temp0';
  }

  @override
  String wellDoneBody(String title, int minutes, String progress) {
    return '$title · $minutes منٹ۔ $progress';
  }

  @override
  String wellDoneBodyQuiet(String title, int minutes, String progress) {
    return '$title · $minutes منٹ۔ $progress آج رات اور کچھ نہیں کرنا۔';
  }

  @override
  String get wellStoppingFine => 'رکنا ہمیشہ ٹھیک ہے';

  @override
  String wellPractisedFor(int minutes) {
    return 'آپ نے $minutes منٹ مشق کی۔ اگر آپ چاہیں تو یہ بھی شمار ہوتی ہے۔';
  }

  @override
  String get wellListeningIsPractice => 'اپنی ضرورت کو سننا بھی مشق کا حصہ ہے۔';

  @override
  String get wellCountItToday => 'آج کے لیے شمار کریں';

  @override
  String get wellBackToToday => 'آج کی طرف واپس';

  @override
  String get wellTalkWithCompanion => 'ساتھی سے اس بارے میں بات کریں';

  @override
  String get wellFeedbackPrompt =>
      'آپ کا جواب طے کرتا ہے کہ ہم آگے کیا تجویز کریں۔';

  @override
  String get wellFeedbackHelpfulReply =>
      'شکریہ۔ ہم اس جیسی اور چیزیں تجویز کریں گے۔';

  @override
  String get wellFeedbackNotHelpfulReply =>
      'بتانے کا شکریہ۔ ہم اسے کم تجویز کریں گے اور کچھ مختلف آزمائیں گے۔';

  @override
  String get wellFeedbackUncomfortableReply =>
      'ہمیں بتانے کا شکریہ۔ ہم اسے تجویز کرنا بند کر دیں گے۔ آپ کو کبھی بےآرامی برداشت کرتے ہوئے آگے بڑھنے کی ضرورت نہیں۔';

  @override
  String get wellGentlerOption => 'ایک نرم انتخاب';

  @override
  String get wellHowDidThatFeel => 'یہ کیسا لگا؟';

  @override
  String get wellFeedbackNotSaved =>
      'آپ کا جواب محفوظ نہیں ہوا۔ تھوڑی دیر میں دوبارہ کوشش کریں۔';

  @override
  String get wellWorseReply =>
      'ہمیں افسوس ہے کہ اس سے مشکل بڑھی۔ ہم اسے دوبارہ تجویز نہیں کریں گے۔ اگر یہ احساس برقرار رہے تو کسی سے بات کرنا مددگار ہو سکتا ہے۔';

  @override
  String get wellTalkItThrough => 'اس پر بات کریں';

  @override
  String get wellTalkItThroughSub => 'AI ساتھی · معالج نہیں';

  @override
  String get wellFindProfessional => 'کوئی ماہر تلاش کریں';

  @override
  String get wellFindProfessionalSub =>
      'کاؤنسلر اور ماہرینِ نفسیات جن کے پاس اس ہفتے وقت ہے';

  @override
  String get wellNeedHelpNow => 'ابھی مدد چاہیے؟';

  @override
  String get wellNeedHelpNowSub => 'مفت، فوری مدد، کسی بھی وقت';

  @override
  String get wellMettafyDisclaimer =>
      'Mettafy بہبود میں مدد دیتا ہے۔ یہ تشخیص یا علاج نہیں کرتا۔';

  @override
  String get wellFeelNow => 'اب آپ کیسا محسوس کر رہے ہیں؟';

  @override
  String wellFeelBefore(String mood) {
    return 'پہلے آپ نے بتایا تھا: $mood۔';
  }

  @override
  String wellFeelUp(String before, String after) {
    return '$before سے $after تک۔';
  }

  @override
  String get wellFeelUpBody => 'آج چند منٹوں نے فرق ڈالا۔ یہ آپ کا اپنا ہے۔';

  @override
  String get wellFeelSame =>
      'آپ کی کیفیت ٹھہری رہی۔ احساس جو بھی ہو، وقت نکالنا معنی رکھتا ہے۔';

  @override
  String get wellFeelLow =>
      'سچ بتانے کا شکریہ۔ کچھ دن بھاری ہوتے ہیں، اور یہ بوجھ آپ کو اکیلے نہیں اٹھانا۔';

  @override
  String get wellFeelThanks =>
      'شکریہ۔ اس سے Mettafy کو سمجھ آتا ہے کہ آپ کے لیے کیا کام کرتا ہے۔';

  @override
  String get wellNewStar => 'آپ کے آسمان میں ایک نیا ستارہ';
}
