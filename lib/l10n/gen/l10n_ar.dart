// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class L10nAr extends L10n {
  L10nAr([String locale = 'ar']) : super(locale);

  @override
  String get accountRestoreTitle => 'هل تريد استعادة حسابك؟';

  @override
  String get accountRestoreBody =>
      'تم حذف هذا الحساب. كل ما فيه محفوظ بأمان ويمكن أن يعود الآن كما تركته.';

  @override
  String get accountRestoreAction => 'استعادة حسابي';

  @override
  String get accountRestoreNotNow => 'ليس الآن';

  @override
  String get accountRestoreDeclined =>
      'سيبقى حسابك محذوفًا. لمسحه نهائيًا، تواصل معنا.';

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
  String get assessScaleOftenNotAtAll => 'أبدًا';

  @override
  String get assessScaleOftenRarely => 'نادرًا';

  @override
  String get assessScaleOftenSometimes => 'أحيانًا';

  @override
  String get assessScaleOftenOften => 'كثيرًا';

  @override
  String get assessScaleOftenMostOfTheTime => 'معظم الوقت';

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
      'المزاج يحدد طابع معظم الأيام. السؤال عن اللحظات الجيدة والأصعب معًا يعطي صورة أكثر إنصافًا من أي منهما وحده.';

  @override
  String get assessWbWhySleep =>
      'النوم يؤثر في الطاقة والمزاج والتركيز. إجاباتك تساعدنا على اقتراح أنشطة الاسترخاء المناسبة.';

  @override
  String get assessWbWhyStress =>
      'التوتر الذي لا يهدأ يظهر عادةً في النوم والمزاج. هذا يساعدنا على معرفة ما إذا كان يتراكم.';

  @override
  String get assessWbWhyConnection =>
      'الشعور بالتواصل مع الآخرين من أقوى ما يحمي العافية.';

  @override
  String get assessInsWellbeingTitle => 'فحص العافية';

  @override
  String get assessStemTwoWeeks => 'خلال الأسبوعين الماضيين';

  @override
  String get assessInsWellbeingSummary =>
      'نظرة شاملة على أربعة جوانب يومية: المزاج والنوم والتوتر والتواصل. يُظهر الجوانب التي تسير على ما يرام وتلك التي قد تستحق بعض الاهتمام، مع اقتراحات لكل منها.';

  @override
  String get assessInsWellbeingConcern => 'جانبًا أو أكثر';

  @override
  String get assessInsWellbeingWhy =>
      'يشمل هذا الفحص جوانب يومية متعددة حتى تركّز خطتك على ما يهمك أكثر الآن.';

  @override
  String get assessWbQ1 => 'كم مرة شعرت بالبهجة والمعنويات الجيدة؟';

  @override
  String get assessWbQ2 => 'كم مرة شعرت بالضيق أو الفتور أو الإحباط؟';

  @override
  String get assessWbQ3 => 'كم مرة استمتعت بالأشياء المحببة إليك عادةً؟';

  @override
  String get assessWbQ4 => 'كم مرة شعرت بالأمل تجاه الأيام القادمة؟';

  @override
  String get assessWbQ5 => 'كم مرة شعرت بالراحة عند الاستيقاظ؟';

  @override
  String get assessWbQ6 => 'كم مرة كان من الصعب النوم أو الاستمرار في النوم؟';

  @override
  String get assessWbQ7 => 'كم مرة شعرت بالنعاس أو الإنهاك خلال النهار؟';

  @override
  String get assessWbQ8 => 'كم مرة حافظت على موعد نوم منتظم إلى حد ما؟';

  @override
  String get assessWbQ9 =>
      'كم مرة شعرت بالتوتر أو بعدم القدرة على إيقاف تفكيرك؟';

  @override
  String get assessWbQ10 =>
      'كم مرة شعرت بالقدرة على التعامل مع ما يتطلبه يومك؟';

  @override
  String get assessWbQ11 => 'كم مرة شعرت بسرعة الانفعال أو نفاد الصبر؟';

  @override
  String get assessWbQ12 => 'كم مرة كان لديك وقت شعرت أنه ملكك؟';

  @override
  String get assessWbQ13 => 'كم مرة شعرت بالقرب من الناس من حولك؟';

  @override
  String get assessWbQ14 => 'كم مرة شعرت بالوحدة أو بالاستبعاد؟';

  @override
  String get assessWbQ15 => 'كم مرة وجدت شخصًا للتحدث إليه عند الحاجة؟';

  @override
  String get assessWbQ16 => 'كم مرة رغبت في الانعزال أكثر من المعتاد؟';

  @override
  String get assessInsPhq9Title => 'فحص المزاج';

  @override
  String get assessInsPhq9Summary =>
      'ينظر في مدى تكرار تأثير انخفاض المزاج والتعب وفقدان الاهتمام على حياتك. يعطيك نطاقًا مع شرح، واقتراحات لما يمكن فعله بعد ذلك.';

  @override
  String get assessInsPhq9Concern => 'انخفاض المزاج';

  @override
  String get assessInsPhq9Why =>
      'هذه الأسئلة جزء من فحص أولي للمزاج واسع الاستخدام. وهي معًا تُظهر مدى تأثير انخفاض المزاج على الحياة اليومية.';

  @override
  String get assessInsPhq9Topic1 => 'الاهتمام بفعل الأشياء أو الاستمتاع بها';

  @override
  String get assessInsPhq9Topic2 => 'الشعور بالإحباط أو فقدان الأمل';

  @override
  String get assessInsPhq9Topic3 => 'النوم: قليل جدًا أو كثير جدًا';

  @override
  String get assessInsPhq9Topic4 => 'التعب أو قلة الطاقة';

  @override
  String get assessInsPhq9Topic5 => 'الشهية: قليلة جدًا أو كثيرة جدًا';

  @override
  String get assessInsPhq9Topic6 => 'نظرتك إلى نفسك مؤخرًا';

  @override
  String get assessInsPhq9Topic7 => 'التركيز في الأمور اليومية';

  @override
  String get assessInsPhq9Topic8 =>
      'البطء في الحركة أو الكلام، أو الشعور بالتململ';

  @override
  String get assessInsPhq9Topic9 =>
      'أفكار بأن عدم الوجود سيكون أفضل، أو بإيذاء نفسك';

  @override
  String get assessInsGad7Title => 'فحص القلق';

  @override
  String get assessInsGad7Summary =>
      'ينظر في مدى تكرار تأثير القلق والعصبية والتوتر على حياتك. يعطيك نطاقًا مع شرح، واقتراحات لما يمكن فعله بعد ذلك.';

  @override
  String get assessInsGad7Concern => 'القلق والعصبية';

  @override
  String get assessInsGad7Why =>
      'هذه الأسئلة جزء من فحص أولي للقلق واسع الاستخدام. وهي تُظهر مدى تأثير القلق على الحياة اليومية.';

  @override
  String get assessInsGad7Topic1 => 'الشعور بالعصبية أو التوتر';

  @override
  String get assessInsGad7Topic2 => 'القدرة على إيقاف القلق أو التحكم فيه';

  @override
  String get assessInsGad7Topic3 => 'القلق بشأن أشياء كثيرة مختلفة';

  @override
  String get assessInsGad7Topic4 => 'صعوبة الاسترخاء';

  @override
  String get assessInsGad7Topic5 => 'تململ يصعب معه الجلوس بهدوء';

  @override
  String get assessInsGad7Topic6 => 'سرعة الانزعاج أو الانفعال';

  @override
  String get assessInsGad7Topic7 => 'الشعور بأن شيئًا فظيعًا قد يحدث';

  @override
  String get assessInsPss10Title => 'فحص التوتر';

  @override
  String get assessStemLastMonth => 'خلال الشهر الماضي';

  @override
  String get assessInsPss10Summary =>
      'ينظر في مدى شعورك مؤخرًا بأن الحياة غير متوقعة وخارجة عن السيطرة ومثقلة. يقيس التوتر المُدرَك، وليس مرضًا.';

  @override
  String get assessInsPss10Concern => 'التوتر';

  @override
  String get assessInsPss10Why =>
      'تقيس هذه الأسئلة مدى شعورك بضغط الحياة، وهو أمر يختلف عن حجم ما يجري فيها.';

  @override
  String get assessInsPss10Topic1 => 'الانزعاج بسبب أمر غير متوقع';

  @override
  String get assessInsPss10Topic2 => 'الشعور بالعجز عن التحكم في الأمور المهمة';

  @override
  String get assessInsPss10Topic3 => 'الشعور بالعصبية والتوتر';

  @override
  String get assessInsPss10Topic4 => 'الثقة في التعامل مع المشكلات الشخصية';

  @override
  String get assessInsPss10Topic5 => 'الشعور بأن الأمور تسير وفق رغبتك';

  @override
  String get assessInsPss10Topic6 => 'الشعور بالعجز عن مواجهة كل شيء';

  @override
  String get assessInsPss10Topic7 => 'القدرة على التحكم في المضايقات';

  @override
  String get assessInsPss10Topic8 => 'الشعور بالسيطرة على الأمور';

  @override
  String get assessInsPss10Topic9 => 'الغضب من أمور خارجة عن سيطرتك';

  @override
  String get assessInsPss10Topic10 => 'تراكم الصعوبات بشكل كبير';

  @override
  String get assessInsIsiTitle => 'فحص النوم';

  @override
  String get assessInsIsiSummary =>
      'ينظر في صعوبة النوم، والاستمرار في النوم، والاستيقاظ المبكر، وتأثير النوم على أيامك. يعطيك نطاقًا واقتراحات لليالٍ أفضل.';

  @override
  String get assessInsIsiConcern => 'صعوبات النوم';

  @override
  String get assessInsIsiWhy =>
      'هذه الأسئلة جزء من فحص أولي للنوم واسع الاستخدام. وهي تُظهر مدى تأثير النوم على أيامك.';

  @override
  String get assessInsIsiTopic1 => 'صعوبة الدخول في النوم';

  @override
  String get assessInsIsiTopic2 => 'صعوبة الاستمرار في النوم';

  @override
  String get assessInsIsiTopic3 => 'الاستيقاظ مبكرًا جدًا';

  @override
  String get assessInsIsiTopic4 => 'الرضا عن نومك الحالي';

  @override
  String get assessInsIsiTopic5 => 'مدى ملاحظة الآخرين لمشكلات النوم';

  @override
  String get assessInsIsiTopic6 => 'القلق أو الضيق بشأن نومك';

  @override
  String get assessInsIsiTopic7 => 'تأثير النوم على أدائك اليومي';

  @override
  String get assessInsBrsTitle => 'فحص المرونة النفسية';

  @override
  String get assessStemInGeneral => 'بالتفكير في نفسك بشكل عام';

  @override
  String get assessInsBrsSummary =>
      'ينظر في قدرتك المعتادة على التعافي بعد الأوقات الصعبة. يصف نقطة قوة يمكنك بناؤها، وليس نقطة ضعف.';

  @override
  String get assessInsBrsConcern => 'التعافي بعد الأوقات الصعبة';

  @override
  String get assessInsBrsWhy =>
      'معرفة طريقتك المعتادة في التعافي من النكسات تساعدنا على اقتراح تمارين تبني على ما ينجح بالفعل.';

  @override
  String get assessInsBrsTopic1 => 'التعافي سريعًا بعد الأوقات الصعبة';

  @override
  String get assessInsBrsTopic2 => 'صعوبة اجتياز الأحداث المجهدة';

  @override
  String get assessInsBrsTopic3 => 'التعافي من حدث مجهد';

  @override
  String get assessInsBrsTopic4 => 'صعوبة استعادة التوازن عند حدوث أمر سيئ';

  @override
  String get assessInsBrsTopic5 => 'تجاوز الأوقات العصيبة';

  @override
  String get assessInsBrsTopic6 => 'استغراق وقت طويل لتجاوز النكسات';

  @override
  String get assessInsUcla3Title => 'فحص الشعور بالوحدة';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary =>
      'ثلاثة أسئلة قصيرة عن الشعور بالتواصل مع الآخرين. الشعور بالوحدة شائع ويمكن أن يتغير.';

  @override
  String get assessInsUcla3Concern => 'الشعور بالانفصال عن الآخرين';

  @override
  String get assessInsUcla3Why =>
      'الشعور بالانفصال عن الآخرين يؤثر في النوم والمزاج والتوتر. ثلاثة أسئلة تكفي لمعرفة ما إذا كان يستحق الاهتمام.';

  @override
  String get assessInsUcla3Topic1 => 'افتقاد الرفقة';

  @override
  String get assessInsUcla3Topic2 => 'الشعور بالاستبعاد';

  @override
  String get assessInsUcla3Topic3 => 'الشعور بالعزلة عن الآخرين';

  @override
  String get assessInsWho5Title => 'مؤشر العافية';

  @override
  String get assessInsWho5ShortTitle => 'مؤشر العافية';

  @override
  String get assessInsWho5Summary =>
      'خمسة أسئلة قصيرة عن العافية الإيجابية: المزاج والهدوء والطاقة والراحة والاهتمام. الإجابات الأعلى تعني عافية أفضل.';

  @override
  String get assessInsWho5Concern => 'انخفاض العافية';

  @override
  String get assessInsWho5Why =>
      'هذا مقياس موجز وواسع الاستخدام للعافية الإيجابية.';

  @override
  String get assessInsWho5Topic1 => 'الشعور بالبهجة والمعنويات الجيدة';

  @override
  String get assessInsWho5Topic2 => 'الشعور بالهدوء والاسترخاء';

  @override
  String get assessInsWho5Topic3 => 'الشعور بالنشاط والحيوية';

  @override
  String get assessInsWho5Topic4 => 'الاستيقاظ بانتعاش وراحة';

  @override
  String get assessInsWho5Topic5 => 'حياة يومية مليئة بأشياء تثير اهتمامك';

  @override
  String get assessInsAsrsTitle => 'فحص الانتباه';

  @override
  String get assessInsAsrsSummary =>
      'ينظر في الانتباه والتململ في الحياة اليومية.';

  @override
  String get assessInsAsrsConcern => 'الانتباه';

  @override
  String get assessInsPcptsd5Title => 'فحص متعلق بالصدمات';

  @override
  String get assessInsPcptsd5Summary =>
      'ينظر في كيف قد تظل تجربة صعبة سابقة تؤثر فيك.';

  @override
  String get assessInsPcptsd5Concern => 'تجربة صعبة';

  @override
  String get assessInsMdqTitle => 'فحص تقلبات المزاج';

  @override
  String get assessInsMdqSummary =>
      'ينظر في فترات من الطاقة أو المزاج المرتفع على نحو غير معتاد.';

  @override
  String get assessInsMdqConcern => 'تقلبات المزاج';

  @override
  String get assessAreaWellbeing => 'العافية';

  @override
  String get assessAreaMood => 'المزاج';

  @override
  String get assessAreaAnxiety => 'القلق';

  @override
  String get assessAreaStress => 'التوتر';

  @override
  String get assessAreaSleep => 'النوم';

  @override
  String get assessAreaResilience => 'المرونة النفسية';

  @override
  String get assessAreaLoneliness => 'الوحدة';

  @override
  String get assessAreaFocused => 'متخصصة';

  @override
  String get assessDomainMood => 'المزاج';

  @override
  String get assessDomainSleep => 'النوم';

  @override
  String get assessDomainStress => 'التوتر';

  @override
  String get assessDomainConnection => 'التواصل';

  @override
  String get assessTimeframeTwoWeeks => 'الأسبوعان الماضيان';

  @override
  String get assessTimeframeMonth => 'الشهر الماضي';

  @override
  String get assessTimeframeSixMonths => 'الأشهر الستة الماضية';

  @override
  String get assessTimeframeGeneral => 'بشكل عام';

  @override
  String get assessTimeframeEver => 'في أي وقت';

  @override
  String get assessBandTypical => 'معتاد';

  @override
  String get assessBandSomewhatElevated => 'مرتفع نوعًا ما';

  @override
  String get assessBandElevated => 'مرتفع';

  @override
  String get assessBandTypicalLower => 'معتاد';

  @override
  String get assessBandSomewhatElevatedLower => 'مرتفع نوعًا ما';

  @override
  String get assessBandElevatedLower => 'مرتفع';

  @override
  String assessBandSentence(String band) {
    return 'نتيجتك ضمن الجزء $band من النطاق';
  }

  @override
  String get assessWhenTwoWeeks => 'الأسبوعين الماضيين';

  @override
  String get assessWhenMonth => 'الشهر الماضي';

  @override
  String get assessWhenGeneral => 'حال الأمور بشكل عام';

  @override
  String assessNotDiagnosisNote(String when) {
    return 'هذه نتيجة فحص أولي، وليست تشخيصًا. تعكس إجاباتك عن $when ويمكن أن تتغير.';
  }

  @override
  String get assessStepTalkTitle => 'التحدث عن الأمر';

  @override
  String get assessStepTalkDetail => 'مع رفيق AI، الآن';

  @override
  String get assessStepProTitle => 'التفكير في التحدث إلى مختص';

  @override
  String get assessStepProDetail => 'معرفة من لديه وقت هذا الأسبوع';

  @override
  String get assessStepRemindTitle => 'الفحص مجددًا بعد أسبوعين';

  @override
  String get assessStepRemindDetail => 'سنذكّرك مرة واحدة، بهدوء';

  @override
  String get assessStepGentlerTitle => 'روتين ألطف هذا الأسبوع';

  @override
  String get assessStepGentlerDetail =>
      'جلسات أقصر، مختارة لأيام الطاقة المنخفضة';

  @override
  String get assessStepRoutineTitle => 'مواصلة روتينك';

  @override
  String get assessStepRoutineReady => 'خطتك لليوم جاهزة';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return 'اليوم: اكتمل $done من $total';
  }

  @override
  String get assessIncompleteHeadline => 'هذا الفحص لم يكتمل بعد';

  @override
  String assessIncompleteBody(int answered, int total) {
    return 'أجبت عن $answered من $total أسئلة. لا نعرض نتيجة من إجابات جزئية، لأنها قد تكون مضللة.';
  }

  @override
  String get assessIncompleteNextLabel => 'خياراتك';

  @override
  String assessResumeFromQuestion(int number) {
    return 'المتابعة من السؤال $number';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count دقيقة تقريبًا',
      many: 'بقيت $count دقيقة تقريبًا',
      few: 'بقيت $count دقائق تقريبًا',
      two: 'بقيت دقيقتان تقريبًا',
      one: 'بقيت دقيقة واحدة تقريبًا',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => 'البدء من جديد';

  @override
  String get assessStartAgainFresh => 'البدء من السؤال الأول';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يمسح إجاباتك المحفوظة الـ$count',
      many: 'يمسح إجاباتك المحفوظة الـ$count',
      few: 'يمسح إجاباتك المحفوظة الـ$count',
      two: 'يمسح إجابتيك المحفوظتين',
      one: 'يمسح إجابتك الوحيدة المحفوظة',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline => 'إجاباتك ضمن النطاق المعتاد';

  @override
  String get assessTypicalBody =>
      'مقارنةً بمعظم من يجرون هذا الفحص، لا تشير إجاباتك إلى أمر مقلق بعينه حاليًا. إذا تغيرت الأمور، يمكنك إعادته في أي وقت.';

  @override
  String get assessNextKeepGoing => 'الاستمرار على هذا المنوال';

  @override
  String get assessMildHeadline => 'إجاباتك ضمن نطاق مرتفع نوعًا ما';

  @override
  String assessMildBody(String concern, String when) {
    return 'تشير بعض الإجابات إلى أن $concern كان يعيقك أحيانًا خلال $when. يستحق ذلك المتابعة، والتغييرات الصغيرة تساعد غالبًا. لا يمكن للفحص الأولي معرفة السبب.';
  }

  @override
  String get assessNextWhatYouCanDo => 'ما يمكنك فعله بعد ذلك';

  @override
  String get assessElevatedHeadline => 'إجاباتك ضمن نطاق مرتفع';

  @override
  String assessElevatedBody(String concern, String when) {
    return 'تشير عدة إجابات إلى أن $concern كان يعيقك خلال $when. يستحق ذلك الانتباه، وهو أمر شائع. لا يمكن للفحص الأولي معرفة السبب.';
  }

  @override
  String get assessReviewHeadline => 'يُنصح بمراجعة مختص';

  @override
  String get assessReviewBody =>
      'تشير بعض إجاباتك إلى أنه سيكون من المفيد التحدث قريبًا مع مختص مؤهل. هذا ليس تشخيصًا. إنه دعوة لإجراء حديث حقيقي مع شخص مدرَّب على المساعدة.';

  @override
  String get assessNextMeantime => 'في الأثناء';

  @override
  String get assessStepBreathingResetTitle => 'إعادة ضبط التنفس لثلاث دقائق';

  @override
  String get assessStepBreathingResetDetail => 'للّحظة الحالية';

  @override
  String get assessStepSleepTitle => 'دعم النوم';

  @override
  String get assessStepSleepDetail => 'صوتيات للاسترخاء وروتين نوم لطيف';

  @override
  String get assessStepStressTitle => 'التنفس لتخفيف التوتر';

  @override
  String get assessStepStressDetail =>
      'تمارين قصيرة تساعدك على الانفصال عن الضغوط';

  @override
  String get assessStepTakeMoodCheck => 'إجراء فحص المزاج';

  @override
  String get assessStepTakeSleepCheck => 'إجراء فحص النوم';

  @override
  String get assessStepTakeStressCheck => 'إجراء فحص التوتر';

  @override
  String get assessStepTakeLonelinessCheck => 'إجراء فحص الشعور بالوحدة';

  @override
  String assessStepTakeCheckWhy(String area) {
    return 'مقترح لأن $area برز';
  }

  @override
  String get assessAreasReviewBody =>
      'تبرز عدة جوانب في آن واحد. يمكن لمختص مؤهل مساعدتك على فهم ذلك. هذا ليس تشخيصًا. إنه دعوة لإجراء حديث حقيقي مع شخص مدرَّب على المساعدة.';

  @override
  String get assessAreasTypicalBody =>
      'عبر المزاج والنوم والتوتر والتواصل، لا تشير إجاباتك إلى أمر مقلق بعينه حاليًا. إذا تغيرت الأمور، يمكنك إعادته في أي وقت.';

  @override
  String get assessAreasOneHeadline => 'معظم الجوانب ضمن النطاق المعتاد';

  @override
  String assessAreasOneBody(String area) {
    return '$area هو الجانب الذي يستحق بعض الاهتمام. لا يمكن للفحص الأولي معرفة السبب، وأمور كهذه تتغير غالبًا.';
  }

  @override
  String get assessAreasSomeHeadline =>
      'بعض الجوانب قد تحتاج إلى قليل من الاهتمام';

  @override
  String assessAreasSomeBody(String areas) {
    return 'تبرز جوانب $areas. هذا شائع، والتغييرات الصغيرة في أحدها تساعد الأخرى غالبًا. لا يمكن للفحص الأولي معرفة السبب.';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first و$last';
  }

  @override
  String get assessListSeparator => '، ';

  @override
  String get assessBadgeCompleted => 'مكتمل';

  @override
  String get assessBadgeIncomplete => 'غير مكتمل';

  @override
  String get assessBadgeReview => 'يُقترح مراجعة مختص';

  @override
  String get assessErrorOffline =>
      'أنت غير متصل بالإنترنت أو يتعذّر الوصول إلى الخادم.';

  @override
  String get assessErrorNoSession => 'هذا الفحص لم يعد قيد التقدم.';

  @override
  String get assessToday => 'اليوم';

  @override
  String get assessYesterday => 'أمس';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count يوم',
      many: 'قبل $count يومًا',
      few: 'قبل $count أيام',
      two: 'قبل يومين',
      one: 'قبل يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count أسبوع',
      many: 'قبل $count أسبوعًا',
      few: 'قبل $count أسابيع',
      two: 'قبل أسبوعين',
      one: 'قبل أسبوع واحد',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count شهر',
      many: 'قبل $count شهرًا',
      few: 'قبل $count أشهر',
      two: 'قبل شهرين',
      one: 'قبل شهر واحد',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سؤال',
      many: '$count سؤالًا',
      few: '$count أسئلة',
      two: 'سؤالان',
      one: 'سؤال واحد',
    );
    return '$_temp0 · $minutes دقيقة';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سؤال',
      many: '$count سؤالًا',
      few: '$count أسئلة',
      two: 'سؤالان',
      one: 'سؤال واحد',
    );
    return '$_temp0 · نحو $minutes دقيقة';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سؤال',
      many: '$count سؤالًا',
      few: '$count أسئلة',
      two: 'سؤالان',
      one: 'سؤال واحد',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => 'قيد التقدم';

  @override
  String get assessStatusNotStarted => 'لم يبدأ';

  @override
  String get assessNotDiagnosisShort => 'نتيجة فحص أولي، وليست تشخيصًا.';

  @override
  String get assessOfflineTitle => 'أنت غير متصل';

  @override
  String get assessOfflineBody =>
      'إجاباتك محفوظة على هذا الجهاز وستتم مزامنتها عند عودة الاتصال.';

  @override
  String get assessRetry => 'إعادة المحاولة';

  @override
  String assessAnsweredOf(int done, int total) {
    return 'تمت الإجابة عن $done من $total';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return 'تمت الإجابة عن $done من $total · إجاباتك محفوظة لمدة 7 أيام';
  }

  @override
  String get assessResume => 'استئناف';

  @override
  String assessResumeCheck(String check) {
    return 'استئناف $check';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return 'مقترح: $check. $reason';
  }

  @override
  String get assessSuggestedNext => 'المقترح التالي';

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
      'تُفتح فحوصات الانتباه والفحوصات المتعلقة بالصدمات وغيرها من الفحوصات المتخصصة بعد أول محادثة مع مختص.';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area: لا تكفي الإجابات للحكم';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area: $band';
  }

  @override
  String get assessDomainNotEnough => 'إجابات غير كافية';

  @override
  String get assessScreeningResultEyebrow => 'نتيجة الفحص الأولي';

  @override
  String get assessReviewCardTitle => 'التحدث إلى مختص قريبًا';

  @override
  String get assessReviewCardBody =>
      'يمكنك مشاركة هذه النتيجة عند الحجز، فلا حاجة إلى الشرح من البداية.';

  @override
  String get assessFindProfessional => 'البحث عن مختص';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return 'إذا شعرت بعدم الأمان الآن، فيُرجى التواصل مع خدمات الطوارئ المحلية (112) أو $crisisLine.';
  }

  @override
  String get assessGetHelpNow => 'الحصول على مساعدة الآن';

  @override
  String get assessRemindToast => 'سنذكّرك مرة واحدة، بعد أسبوعين';

  @override
  String get assessStartAgainTitle => 'البدء من جديد؟';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ستُمسح إجاباتك المحفوظة الـ$count. لا يمكن التراجع عن ذلك.',
      many: 'ستُمسح إجاباتك المحفوظة الـ$count. لا يمكن التراجع عن ذلك.',
      few: 'ستُمسح إجاباتك المحفوظة الـ$count. لا يمكن التراجع عن ذلك.',
      two: 'ستُمسح إجابتاك المحفوظتان. لا يمكن التراجع عن ذلك.',
      one: 'ستُمسح إجابتك الوحيدة المحفوظة. لا يمكن التراجع عن ذلك.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => 'الاحتفاظ بإجاباتي';

  @override
  String assessSharedWith(String name) {
    return 'تمت المشاركة مع $name';
  }

  @override
  String get assessSharedBody =>
      'يرى هذه النتيجة وتاريخها وإصدارها. وليس إجاباتك التفصيلية.';

  @override
  String get assessStop => 'إيقاف';

  @override
  String get assessStopSharing => 'إيقاف المشاركة';

  @override
  String get assessSharingStopped => 'تم إيقاف المشاركة';

  @override
  String get assessHowWorkedOut => 'كيف تُحسب النتيجة';

  @override
  String get assessHowWorkedOutBody =>
      'لكل إجابة قيمة ثابتة. نجمعها باستخدام قواعد تقييم مُختبرة، وليس AI أبدًا، ونضع المجموع في أحد ثلاثة نطاقات. الإجابات نفسها تعطي دائمًا النتيجة نفسها.';

  @override
  String get assessHowCheck => 'الفحص';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check ($code)';
  }

  @override
  String get assessHowInstrumentVersion => 'إصدار الأداة';

  @override
  String get assessHowScoringVersion => 'إصدار التقييم';

  @override
  String get assessHowWordingVersion => 'إصدار الصياغة';

  @override
  String get assessHowYourTotal => 'مجموعك';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score (من $min إلى $max)';
  }

  @override
  String get assessHowYourScore => 'نتيجتك';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return 'المتوسط $score (من $min إلى $max)';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent% (المجموع $score من $max)';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return 'تحقق $score من $max من أسئلة الفحص';
  }

  @override
  String get assessHowSource => 'المصدر';

  @override
  String get assessHowSkipped => 'تم تخطيه';

  @override
  String get assessHowCompleted => 'تاريخ الإكمال';

  @override
  String get assessHowWorkedOutNote =>
      'لا يُستخدم المجموع وحده أبدًا للتشخيص أو لتحديد العلاج. هذا لا يكون إلا من مختص مؤهل، عبر حديث حقيقي.';

  @override
  String get assessShareTitle => 'المشاركة أو التنزيل';

  @override
  String assessShareWith(String name) {
    return 'المشاركة مع $name';
  }

  @override
  String get assessYourProfessional => 'المختص الخاص بك';

  @override
  String get assessShareBeforeConsultation => 'قبل استشارتك القادمة';

  @override
  String assessShareAgreeSemantic(String name) {
    return 'أوافق على مشاركة هذه النتيجة وتاريخها وإصدارها مع $name';
  }

  @override
  String assessShareAgree(String name) {
    return 'أوافق على مشاركة هذه النتيجة وتاريخها وإصدارها مع $name. يمكنني إيقاف المشاركة في أي وقت.';
  }

  @override
  String get assessShareResult => 'مشاركة النتيجة';

  @override
  String assessShareAlready(String name) {
    return 'هذه النتيجة مشاركة مع $name.';
  }

  @override
  String get assessDownloadSummary => 'تنزيل ملخص (PDF)';

  @override
  String get assessSummarySaved => 'تم حفظ الملخص في التنزيلات';

  @override
  String get assessShareNote =>
      'إجاباتك التفصيلية لا تُشارك أبدًا. يتضمن الملخص الفحص والتاريخ والإصدار والنطاق، مع ملاحظة الفحص الأولي.';

  @override
  String get assessWhyTitle => 'لماذا نسأل هذا';

  @override
  String assessWhyTopic(String topic) {
    return 'هذا السؤال عن $topic.';
  }

  @override
  String get assessWhyPrivacy =>
      'إجاباتك خاصة بك ما لم تختر مشاركتها. يمكنك التوقف مؤقتًا في أي وقت.';

  @override
  String get assessGotIt => 'فهمت';

  @override
  String get assessLockedTitle => 'هذا غير متاح لك بعد';

  @override
  String get assessLockedBody =>
      'تُفتح الفحوصات المتخصصة بعد أول محادثة مع مختص، حتى يتمكن أحدهم من مراجعة النتيجة معك.';

  @override
  String get assessBackToAssessments => 'العودة إلى التقييمات';

  @override
  String get assessNotFoundTitle => 'لم نعثر على هذا الفحص';

  @override
  String get assessNotFoundBody =>
      'ربما أُعيدت تسميته أو أُوقف. إجاباتك ونتائجك المحفوظة في أمان.';

  @override
  String get assessFirstResult => 'أول نتيجة لك في هذا الفحص.';

  @override
  String assessLastTime(String date, String band) {
    return 'المرة السابقة، $date: $band.';
  }

  @override
  String get assessHistoryLink => 'السجل';

  @override
  String get assessConsentScreening => 'أفهم أن هذا فحص أولي، وليس تشخيصًا';

  @override
  String get assessConsentRequired => 'ضروري للمتابعة';

  @override
  String get assessConsentProcess => 'معالجة إجاباتي لعرض نتيجتي';

  @override
  String assessConsentShare(String name) {
    return 'مشاركة هذه النتيجة مع $name';
  }

  @override
  String get assessConsentShareDetail => 'اختياري · قبل استشارتك القادمة';

  @override
  String get assessScreeningEyebrow => 'فحص أولي';

  @override
  String assessAboutMinutes(int minutes) {
    return 'نحو $minutes دقيقة';
  }

  @override
  String get assessSkipAnyQuestion => 'إمكانية تخطي أي سؤال';

  @override
  String get assessBoundaryNote =>
      'نتيجة الفحص الأولي ليست تشخيصًا. التشخيص أو التوصية بالعلاج لا يكون إلا من مختص مؤهل.';

  @override
  String get assessExpectPrivate =>
      'خاص بك. لا يرى أحد إجاباتك إلا إذا اخترت مشاركة نتيجة.';

  @override
  String get assessExpectPause =>
      'إمكانية التوقف في أي وقت. تُحفظ الإجابات لمدة 7 أيام، على أي جهاز.';

  @override
  String get assessExpectOnScreen =>
      'تظهر نتيجتك على الشاشة، وليس في إشعار أبدًا.';

  @override
  String get assessBeforeYouStart => 'قبل البدء';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title. $detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return 'الأسئلة مأخوذة من $code، وتُستخدم بموجب ترخيص وراجعها فريقنا السريري.';
  }

  @override
  String get assessSourceOwn =>
      'كتب الفريق السريري في Mettafy الأسئلة بلغة بسيطة.';

  @override
  String get assessStartCheck => 'بدء الفحص';

  @override
  String get assessTickToContinue => 'يُرجى تحديد المربعين الأولين للمتابعة.';

  @override
  String get assessHistoryNote =>
      'تُقارن النتائج فقط بنتائجك السابقة في الفحص نفسه. يمكنك حذف أي منها.';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · الإصدار $version';
  }

  @override
  String get assessDeleteTitle => 'حذف هذه النتيجة؟';

  @override
  String assessDeleteBody(String check, String date) {
    return 'ستُزال نتيجة $check بتاريخ $date من سجلك ومن أي شيء شاركته. لا يمكن التراجع عن ذلك.';
  }

  @override
  String get assessKeepIt => 'الاحتفاظ بها';

  @override
  String get assessDelete => 'حذف';

  @override
  String get assessResultDeleted => 'تم حذف النتيجة';

  @override
  String get assessFilterAll => 'الكل';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check، $date، $badge. الضغط مطولًا للحذف.';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return 'حذف $check بتاريخ $date';
  }

  @override
  String get assessNoResultsTitle => 'لا توجد نتائج بعد';

  @override
  String get assessNoResultsBody =>
      'بعد أول فحص، تظهر النتائج هنا لمتابعة كيف تتغير الأمور مع الوقت.';

  @override
  String get assessTakeWellbeingCheck => 'إجراء فحص العافية';

  @override
  String assessNoResultYetBody(String check) {
    return 'بعد أول $check، تظهر نتيجتك هنا لمتابعة كيف تتغير الأمور مع الوقت.';
  }

  @override
  String assessTakeCheck(String check) {
    return 'إجراء $check';
  }

  @override
  String get assessNewerInProgress => 'هناك فحص أحدث قيد التقدم';

  @override
  String assessQuestionOf(int number, int total) {
    return 'السؤال $number من $total';
  }

  @override
  String get assessPause => 'إيقاف مؤقت';

  @override
  String assessQuestionAbout(String topic) {
    return 'حول: $topic';
  }

  @override
  String get assessAnswerGroup => 'الإجابة';

  @override
  String get assessSkipQuestion => 'تخطي هذا السؤال';

  @override
  String get assessWhyAsked => 'لماذا يُطرح عليّ هذا السؤال؟';

  @override
  String get assessPreviousQuestion => 'السؤال السابق';

  @override
  String get assessPauseTitle => 'التوقف هنا؟';

  @override
  String get assessPauseNothingSaved =>
      'لم يُحفظ شيء بعد. يمكنك البدء متى شئت.';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'إجاباتك الـ$count محفوظة لمدة 7 أيام. يمكنك المتابعة من السؤال $question على أي جهاز.',
      many:
          'إجاباتك الـ$count محفوظة لمدة 7 أيام. يمكنك المتابعة من السؤال $question على أي جهاز.',
      few:
          'إجاباتك الـ$count محفوظة لمدة 7 أيام. يمكنك المتابعة من السؤال $question على أي جهاز.',
      two:
          'إجابتاك محفوظتان لمدة 7 أيام. يمكنك المتابعة من السؤال $question على أي جهاز.',
      one:
          'إجابتك الوحيدة محفوظة لمدة 7 أيام. يمكنك المتابعة من السؤال $question على أي جهاز.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => 'المواصلة';

  @override
  String get assessLeave => 'المغادرة';

  @override
  String get assessSaveAndExit => 'الحفظ والخروج';

  @override
  String get assessDiscardAnswers => 'تجاهل إجاباتي';

  @override
  String get assessExpiredTitle => 'تم تسجيل خروجك حفاظًا على الخصوصية';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'غبت لفترة. إجاباتك الـ$count محفوظة، والعودة ستكون مباشرة إلى السؤال $question.',
      many:
          'غبت لفترة. إجاباتك الـ$count محفوظة، والعودة ستكون مباشرة إلى السؤال $question.',
      few:
          'غبت لفترة. إجاباتك الـ$count محفوظة، والعودة ستكون مباشرة إلى السؤال $question.',
      two:
          'غبت لفترة. إجابتاك محفوظتان، والعودة ستكون مباشرة إلى السؤال $question.',
      one:
          'غبت لفترة. إجابتك الوحيدة محفوظة، والعودة ستكون مباشرة إلى السؤال $question.',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => 'تسجيل الدخول مجددًا';

  @override
  String get assessNotNow => 'ليس الآن';

  @override
  String get assessSafetyTitle => 'شكرًا لإخبارنا';

  @override
  String get assessSafetyBody =>
      'تشير إحدى إجاباتك إلى أنه راودتك أفكار عن عدم الوجود، أو عن إيذاء نفسك. هذا حمل ثقيل، ولا يلزمك حمله وحدك. التحدث إلى شخص ما يمكن أن يساعد، الآن.';

  @override
  String get assessSafetyTalkNow => 'التحدث إلى شخص الآن';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return 'مجاني وسري · $crisisLine';
  }

  @override
  String get assessSafetyBookPro => 'حجز موعد مع مختص';

  @override
  String get assessSafetyDanger =>
      'إذا كنت في خطر مباشر، فيُرجى التواصل مع خدمات الطوارئ المحلية (112).';

  @override
  String get assessSafetyPrivacy =>
      'تبقى إجابتك مع هذا الفحص حتى تقترح نتيجتك الخطوة التالية المناسبة. ولا تُشارك إلا إذا اخترت ذلك.';

  @override
  String get assessSafetyGetSupport => 'الحصول على الدعم الآن';

  @override
  String get assessSafetyContinue => 'متابعة الفحص';

  @override
  String get assessProcessingLabel => 'نحسب نتيجتك';

  @override
  String get assessProcessingOfflineTitle => 'إجاباتك محفوظة';

  @override
  String get assessProcessingTitle => 'نراجع إجاباتك';

  @override
  String get assessProcessingOfflineBody =>
      'أنت غير متصل. سنحسب نتيجتك فور عودة الاتصال. وستظهر هنا، وليس في إشعار أبدًا.';

  @override
  String get assessProcessingBody =>
      'بضع ثوانٍ. تظهر نتيجتك هنا، وليس في إشعار أبدًا.';

  @override
  String get assessTryAgain => 'المحاولة مجددًا';

  @override
  String get assessShowResult => 'عرض النتيجة';

  @override
  String get assessPreviewTitle => 'معاينة حالات التقييم';

  @override
  String get assessPreviewTypical => 'النتيجة · النطاق المعتاد';

  @override
  String get assessPreviewMild => 'النتيجة · مرتفع نوعًا ما';

  @override
  String get assessPreviewElevated => 'النتيجة · مرتفع';

  @override
  String get assessPreviewIncomplete => 'النتيجة · غير مكتمل';

  @override
  String get assessPreviewReview => 'النتيجة · مراجعة مختص';

  @override
  String get assessPreviewSafety => 'السؤال · استجابة السلامة';

  @override
  String get assessPreviewSafetyDetail => 'شاشة داعمة';

  @override
  String get assessPreviewExpired => 'السؤال · انتهت الجلسة';

  @override
  String get assessPreviewProcessing => 'جارٍ المعالجة';

  @override
  String get assessPreviewLocked => 'فحص متخصص · مقفل';

  @override
  String get assessPreviewLockedDetail => 'تم رفض الإذن';

  @override
  String get assessCentreIntro =>
      'فحوصات أولية قصيرة تُظهر وضعك اليوم. وهي ليست تشخيصًا أبدًا.';

  @override
  String get assessByArea => 'حسب الجانب';

  @override
  String get assessTitle => 'التقييم';

  @override
  String get assessHistoryTitle => 'سجل التقييمات';

  @override
  String assessSavedToast(int question) {
    return 'تم الحفظ. يمكنك المتابعة من السؤال $question في أي وقت.';
  }

  @override
  String get assessLeaveTitle => 'المغادرة دون حفظ؟';

  @override
  String get assessLeaveBody =>
      'ستُمسح إجاباتك في هذا الفحص. لا يمكن التراجع عن ذلك.';

  @override
  String get assessDiscardAndLeave => 'التجاهل والمغادرة';

  @override
  String assessSignedInToast(int question) {
    return 'تم تسجيل الدخول. عدت إلى السؤال $question.';
  }

  @override
  String get assessSeeMyResult => 'عرض نتيجتي';

  @override
  String get assessNext => 'التالي';

  @override
  String get assessByAreaHeader => 'حسب الجانب';

  @override
  String get assessAssessments => 'التقييمات';

  @override
  String get assessLatestResults => 'أحدث النتائج';

  @override
  String get assessSeeAll => 'عرض الكل';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check، $date، $badge';
  }

  @override
  String get assessBoundaryTitle => 'فحص أولي، وليس تشخيصًا';

  @override
  String get assessBoundaryScoring =>
      'تُحسب النتائج بقواعد تقييم ثابتة ومُختبرة، وليس بواسطة AI أبدًا، وتُقارن فقط بنتائجك السابقة.';

  @override
  String get assessFocusedScreenings => 'الفحوصات المتخصصة';

  @override
  String get assessAfterFirstConversation => 'بعد أول محادثة';

  @override
  String get assessTakeItAgain => 'إعادة الفحص';

  @override
  String get assessHistoryVersionsNote =>
      'نتيجة فحص أولي، وليست تشخيصًا. تُظهر الإصدارات الصياغة والتقييم المعتمدين اللذين استُخدما.';

  @override
  String get assessResultCrumb => 'النتيجة';

  @override
  String assessResultEyebrow(String date) {
    return 'نتيجة الفحص الأولي · $date';
  }

  @override
  String get assessResultFooter => 'Mettafy يدعم العافية. ولا يقدّم تشخيصًا.';

  @override
  String get assessMeansTitle => 'ما تعنيه';

  @override
  String get assessMeans1 => 'موقع إجاباتك مقارنةً بمعظم من يجرون هذا الفحص.';

  @override
  String assessMeans2(String when) {
    return 'كيف كانت الأمور خلال $when.';
  }

  @override
  String get assessMeans3 => 'نقطة بداية لاختيار ما قد يساعد.';

  @override
  String get assessNotMeansTitle => 'ما لا تعنيه';

  @override
  String get assessNotMeans1 =>
      'ليست تشخيصًا. التشخيص لا يكون إلا من مختص مؤهل.';

  @override
  String get assessNotMeans2 => 'لا يمكنها أن تخبرك بسبب شعورك بهذه الطريقة.';

  @override
  String get assessNotMeans3 =>
      'ليست ثابتة. النتائج تتغير غالبًا، ويمكنك إعادة الفحص.';

  @override
  String get assessShareCardBody =>
      'حتى لا تكون هناك حاجة إلى الشرح من البداية. فقط بموافقتك، ويمكنك الإيقاف في أي وقت.';

  @override
  String assessChangeBetter(String date) {
    return 'أفضل مما كان في $date: تغيّر كبير بما يكفي ليكون مهمًا.';
  }

  @override
  String assessChangeWorse(String date) {
    return 'أصعب مما كان في $date: تغيّر كبير بما يكفي ليكون مهمًا.';
  }

  @override
  String assessChangeSame(String date) {
    return 'تقريبًا كما كان في $date. التقلبات الصغيرة أمر طبيعي.';
  }

  @override
  String assessRecheckOn(String date) {
    return 'وقت مناسب للفحص مرة أخرى: $date.';
  }

  @override
  String get assessSuggestStart => 'مقترح لأنه أسرع طريقة لمعرفة من أين تبدأ.';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return 'مقترح لأن $area برز في فحص الرفاهية الذي أجريته في $date.';
  }

  @override
  String assessSuggestRecheck(String date) {
    return 'مقترح لأنه حان الوقت لرؤية كيف تغيّرت الأمور منذ فحصك في $date.';
  }

  @override
  String get assessInsDailyLifeTopic =>
      'مدى صعوبة هذه المشكلات على العمل أو الحياة المنزلية أو التعامل مع الآخرين';

  @override
  String get assessHowDailyLife => 'الأثر على الحياة اليومية';

  @override
  String get assessTrendTitle => 'نتائجك مع مرور الوقت';

  @override
  String get assessTrendHigherBetter => 'الأعلى أفضل.';

  @override
  String get assessTrendHigherHarder => 'الأعلى يعني أن الأمور كانت أصعب.';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return '$count نتائج من $from إلى $to. الأحدث: $value.';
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
  String get billPayOnWeb => 'الدفع عبر الويب حاليًا.';

  @override
  String get billCheckoutLoadFailed =>
      'تعذّر تحميل صفحة الدفع من Razorpay. يُرجى التحقق من الاتصال والمحاولة مجددًا.';

  @override
  String get billCrisisAlwaysFree => 'مساعدة الأزمات مجانية دائمًا.';

  @override
  String get billFewerThan20 => 'أقل من 20';

  @override
  String get billDemoPaymentLabel => 'دفع تجريبي — لا تُحوَّل أي أموال';

  @override
  String billDemoBody(String amount) {
    return 'المدفوعات في الوضع التجريبي، لذا لن يُخصم أي مبلغ. يُرجى اختيار طريقة انتهاء عملية الدفع هذه بقيمة $amount.';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return 'المدفوعات في الوضع التجريبي، لذا لن يُخصم أي مبلغ. يُرجى اختيار طريقة انتهاء عملية الدفع هذه بقيمة $amount مقابل $description.';
  }

  @override
  String get billDemoSucceeds => 'نجاح الدفع';

  @override
  String get billDemoPending => 'الدفع قيد التأكيد';

  @override
  String get billDemoFails => 'فشل الدفع';

  @override
  String get billWelcomePro => 'مرحبًا بك في Mettafy Pro. شكرًا لك.';

  @override
  String get billPendingTitle => 'جارٍ تأكيد الدفع';

  @override
  String get billPendingBody =>
      'قد يستغرق ذلك حتى دقيقة. تبدأ خطتك فور تأكيد الدفع. إذا خُصم المبلغ من حسابك ولم يتغير شيء خلال ساعة، فسيُعاد إليك تلقائيًا.';

  @override
  String get billLater => 'لاحقًا';

  @override
  String get billCheckAgain => 'التحقق مجددًا';

  @override
  String get billPaymentFailed => 'لم تتم عملية الدفع. لم يُخصم منك أي مبلغ.';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle => 'الرؤى طويلة المدى متاحة مع Mettafy Pro';

  @override
  String get billUpgradeBody =>
      'عرض الأشهر الثلاثة والتقرير الربع سنوي متاحان مع Mettafy Pro. يبقى عرض الأسبوع والشهر مجانيًا.';

  @override
  String get billUpgradeBack => 'عرض الشهر الماضي';

  @override
  String get billSeeMettafyPro => 'استكشاف Mettafy Pro';

  @override
  String billSaveWithPro(String amount) {
    return 'توفير $amount مع Pro';
  }

  @override
  String billPlanCardPro(int pct) {
    return 'خصم $pct% على كل استشارة';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return 'خصم $pct% على كل استشارة · مدفوع حتى $date';
  }

  @override
  String get billGetMettafyPro => 'الاشتراك في Mettafy Pro';

  @override
  String billPlanCardFree(int pct) {
    return 'خصم $pct% على الاستشارات ورؤى الأشهر الثلاثة';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return 'خصم $pct% على الاستشارات ورؤى الأشهر الثلاثة · بدءًا من $price شهريًا';
  }

  @override
  String billConsultNote(int pct) {
    return 'يوفّر أعضاء Pro نسبة $pct% على كل استشارة.';
  }

  @override
  String get billSeePro => 'استكشاف Pro';

  @override
  String billSavingsNote(String amount) {
    return 'مع Pro كان بإمكانك توفير $amount على استشاراتك هذا العام.';
  }

  @override
  String get billOfferOptedOut =>
      'لن نعرض العروض مجددًا. يبقى Pro متاحًا دائمًا في الإعدادات ← الاشتراك.';

  @override
  String billOfferTitle(int pct) {
    return 'توفير $pct% على كل استشارة';
  }

  @override
  String billOfferBody(int pct) {
    return 'يمنحك Mettafy Pro خصم $pct% على كل حجز ويفتح رؤى الأشهر الثلاثة. ويحصل المختص على أجره كاملًا.';
  }

  @override
  String get billMonthly => 'شهري';

  @override
  String get billAnnual => 'سنوي';

  @override
  String billPriceMonth(String price) {
    return '$price شهريًا';
  }

  @override
  String billPriceYear(String price) {
    return '$price سنويًا';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return '$price سنويًا · $monthly شهريًا';
  }

  @override
  String billSavePercent(int pct) {
    return 'توفير $pct%';
  }

  @override
  String get billGetPro => 'الاشتراك في Pro';

  @override
  String get billNotNow => 'ليس الآن';

  @override
  String get billDontShowOffers => 'عدم عرض العروض';

  @override
  String get billCrisisFreeAnyPlan =>
      'مساعدة الأزمات مجانية دائمًا، في أي خطة.';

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
  String get capQuestionToday => 'كيف كان يومك اليوم؟';

  @override
  String get capQuestionLookingForward =>
      'ما الشيء الذي يجعلك متشوقًا لما هو قادم؟';

  @override
  String get capVoiceCheckInTitle => 'تسجيل الحالة بالصوت';

  @override
  String get capVideoConfirmTitle => 'تسجيل الفيديو أيضًا؟';

  @override
  String get capVideoConfirmBody =>
      'يُستخدم الفيديو لهذه الجلسة فقط ولا يُحلَّل أبدًا لقراءة المشاعر. ويُحذف بمجرد معالجته ما لم تكن قد اخترت الاحتفاظ بالتسجيلات. يمكنك إيقاف الكاميرا في أي لحظة.';

  @override
  String get capVideoConfirmTurnOn => 'تشغيل الفيديو';

  @override
  String get capNotNow => 'ليس الآن';

  @override
  String get capMicrophone => 'الميكروفون';

  @override
  String get capMicrophoneHint => 'قول بضع كلمات';

  @override
  String get capMicGood => 'نسمعك جيدًا';

  @override
  String get capMicCheck => 'الصوت منخفض جدًا';

  @override
  String get capCamera => 'الكاميرا';

  @override
  String get capCameraHint => 'اختيارية لهذا التسجيل';

  @override
  String get capCameraGood => 'تعمل';

  @override
  String get capCameraCheck => 'غير موجودة';

  @override
  String get capQualityChecks => 'فحوصات الجودة';

  @override
  String get capCheckAgain => 'التحقق مجددًا';

  @override
  String get capQualityNote =>
      'الغرفة الهادئة والإضاءة الثابتة تساعدان. لا يُسجَّل شيء أثناء هذا الفحص، ولا يمنع أيٌّ منها المتابعة.';

  @override
  String get capStartWithVoice => 'البدء بالصوت';

  @override
  String get capUseVideo => 'استخدام الفيديو أيضًا';

  @override
  String get capStepDeviceCheck => 'فحص الجهاز';

  @override
  String get capDeviceCheckTitle => 'لنتحقق من الميكروفون والكاميرا';

  @override
  String get capDiscardTitle => 'الإيقاف والتجاهل؟';

  @override
  String get capDiscardBody =>
      'لن يُحتفظ بأي شيء من هذا التسجيل. يمكنك المحاولة مجددًا متى شئت، أو استخدام استبيان.';

  @override
  String get capDiscardConfirm => 'الإيقاف والتجاهل';

  @override
  String get capKeepRecording => 'مواصلة التسجيل';

  @override
  String get capRecordingDiscarded => 'تم تجاهل التسجيل';

  @override
  String get capNoiseHint =>
      'هناك بعض الضوضاء. يمكنك المتابعة، أو الانتقال إلى مكان أهدأ.';

  @override
  String get capFramingHint =>
      'يُرجى التحرك قليلًا نحو المنتصف ليكون وجهك داخل الإطار.';

  @override
  String get capCameraOff => 'إيقاف الكاميرا والمتابعة بالصوت';

  @override
  String get capStartAgain => 'البدء من جديد';

  @override
  String get capFinishRecording => 'إنهاء التسجيل';

  @override
  String get capFinishQuestion => 'إنهاء هذا السؤال';

  @override
  String get capResumeRecording => 'استئناف التسجيل';

  @override
  String get capPauseRecording => 'إيقاف التسجيل مؤقتًا';

  @override
  String capQuestionOf(int index, int total) {
    return 'السؤال $index من $total';
  }

  @override
  String get capRecordingTime => 'وقت التسجيل';

  @override
  String get capCameraPreviewCaption =>
      'معاينة الكاميرا. يُرجى إبقاء وجهك داخل الإطار';

  @override
  String get capTalkHint =>
      'التحدث لمدة دقيقة تقريبًا يكفي. لا توجد إجابة صحيحة.';

  @override
  String get capProcessing => 'جارٍ المعالجة';

  @override
  String get capListeningBack => 'نستمع إلى التسجيل';

  @override
  String get capProcessingKeep =>
      'نحو 20 ثانية. اخترت الاحتفاظ بالتسجيل، لذا سيبقى لمدة 7 أيام.';

  @override
  String get capProcessingDelete =>
      'نحو 20 ثانية. سيُحذف تسجيلك فور انتهاء ذلك.';

  @override
  String get capSaveFailed => 'تعذّر حفظ هذا التسجيل';

  @override
  String get capSimulatedNote =>
      'التسجيل محاكاة في هذا الإصدار: لا يغادر جهازك أي صوت أو فيديو حتى الآن.';

  @override
  String get capBackToAssessments => 'العودة إلى التقييمات';

  @override
  String get capBadgeOptional => 'اختياري';

  @override
  String get capBadgeExperimental => 'تجريبي';

  @override
  String get capExplainLooksAtLead => 'ما الذي يحلّله.';

  @override
  String get capExplainLooksAtBody =>
      'سرعة صوتك ووقفاته وطاقته، مقارنةً بتسجيلاتك السابقة فقط.';

  @override
  String get capExplainNeverLead => 'ما لا يفعله أبدًا.';

  @override
  String get capExplainNeverBody =>
      'لا يقرأ المشاعر من وجهك، ولا يقدّم أبدًا احتمالًا أو تشخيصًا لأي شيء.';

  @override
  String get capExplainRecordingLead => 'ماذا يحدث للتسجيل.';

  @override
  String get capExplainRecordingBody =>
      'يُحذف بمجرد معالجته، ما لم يتم اختيار الاحتفاظ به.';

  @override
  String get capConsentVoice => 'تسجيل صوتي لتسجيل الحالة هذا';

  @override
  String get capConsentVoiceHint => 'ضروري للمتابعة';

  @override
  String get capConsentVideo => 'تسجيل الفيديو أيضًا';

  @override
  String get capConsentVideoHint =>
      'اختياري. يُستخدم للجلسة فقط، ولا يُحلَّل أبدًا لقراءة المشاعر.';

  @override
  String get capConsentKeep => 'الاحتفاظ بالتسجيل بعد ذلك';

  @override
  String get capConsentKeepOn =>
      'مفعّل: يُحتفظ به 7 أيام ثم يُحذف. يمكنك حذفه قبل ذلك في أي وقت.';

  @override
  String get capConsentKeepOff => 'متوقف: يُحذف بمجرد معالجته';

  @override
  String capConsentShare(String name) {
    return 'مشاركة الملخص مع $name';
  }

  @override
  String get capConsentShareGeneric => 'مشاركة الملخص مع المختص الخاص بك';

  @override
  String get capConsentShareOn => 'مفعّل: يرى الملخص، ولا يرى التسجيل أبدًا';

  @override
  String get capConsentShareOff => 'متوقف: لا أحد غيرك يراه';

  @override
  String capNotSaved(String error) {
    return 'لم يُحفظ: $error';
  }

  @override
  String get capPrivacyNote =>
      'التسجيلات مشفّرة، ولا تُستخدم أبدًا للإعلانات، ولا تُشارك أبدًا مع مختص إلا إذا فعّلت ذلك.';

  @override
  String capStepTitle(int step, int total, String label) {
    return 'الخطوة $step من $total · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get capChecking => 'جارٍ التحقق…';

  @override
  String get capCameraPreview => 'معاينة الكاميرا';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title: $status';
  }

  @override
  String get capLight => 'الإضاءة';

  @override
  String get capLightGood => 'إضاءة ثابتة على وجهك';

  @override
  String get capLightFix =>
      'الإضاءة خافتة قليلًا. يساعد التوجّه نحو نافذة أو مصباح إن أمكن.';

  @override
  String get capNoise => 'ضوضاء الخلفية';

  @override
  String get capNoiseGood => 'هادئ بما يكفي';

  @override
  String get capNoiseFix =>
      'هناك بعض الضوضاء. المكان الأهدأ يساعد، لكن يمكنك المتابعة.';

  @override
  String get capFraming => 'الإطار';

  @override
  String get capFramingGood => 'الوجه داخل الإطار';

  @override
  String get capFramingFix => 'يُرجى التحرك قليلًا نحو المنتصف.';

  @override
  String capRecordingClock(String time) {
    return 'تسجيل · $time';
  }

  @override
  String capPausedClock(String time) {
    return 'متوقف مؤقتًا · $time';
  }

  @override
  String get capDismiss => 'إغلاق';

  @override
  String get capLoadFailed => 'تعذّر تحميل هذا التسجيل';

  @override
  String get capCheckConnection => 'يُرجى التحقق من الاتصال والمحاولة مجددًا.';

  @override
  String get capEmptyTitle => 'لا تسجيلات للحالة بعد';

  @override
  String get capEmptyBody =>
      'تسجيل الحالة بالصوت اختياري. عند إجراء تسجيل، يظهر ملخصه هنا.';

  @override
  String get capEmptyAction => 'بدء تسجيل الحالة';

  @override
  String get capNoticedEyebrow => 'ما لاحظناه';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label: $value. $explain';
  }

  @override
  String get capMeaningEyebrow => 'ما قد يعنيه ذلك';

  @override
  String get capCertaintyEyebrow => 'مدى الدقة';

  @override
  String get capLimitsTitle => 'حدود هذا التسجيل';

  @override
  String get capLimitExperimental => 'تجريبي، ولم يُعتمد كأداة سريرية.';

  @override
  String get capLimitAffectedBy =>
      'يتأثر بضوضاء الخلفية، والزكام، ولغة الحديث.';

  @override
  String get capLimitNoScore =>
      'لا يُعرض أبدًا كدرجة أو احتمال، ولا يُستخدم وحده أبدًا لاقتراح نتيجة.';

  @override
  String get capNotADiagnosis =>
      'هذا ليس تشخيصًا. التشخيص أو التوصية بالعلاج لا يكون إلا من مختص مؤهل.';

  @override
  String get capTalkSemantics => 'التحدث عن الأمر مع رفيق AI';

  @override
  String get capAiCompanion => 'رفيق AI';

  @override
  String get capTalkTitle => 'التحدث عن الأمر';

  @override
  String get capTalkSubtitle => 'مع رفيق AI';

  @override
  String capRetentionNote(String note) {
    return '$note يبقى هذا الملخص حتى حذفه.';
  }

  @override
  String get capKeptTitle => 'يُحتفظ بالتسجيل لمدة 7 أيام';

  @override
  String get capKeptBodyAfter7Days =>
      'اخترت الاحتفاظ به. يُحذف تلقائيًا بعد 7 أيام.';

  @override
  String capKeptBodyOn(String date) {
    return 'اخترت الاحتفاظ به. يُحذف تلقائيًا في $date.';
  }

  @override
  String get capDeleteNow => 'الحذف الآن';

  @override
  String get capDeleteRecordingTitle => 'حذف التسجيل؟';

  @override
  String get capDeleteRecordingBody =>
      'يبقى الملخص. ويُزال الصوت وأي فيديو فورًا.';

  @override
  String get capDeleteRecordingConfirm => 'حذف التسجيل';

  @override
  String get capRecordingDeleted => 'تم حذف التسجيل';

  @override
  String get capStopSharing => 'إيقاف المشاركة';

  @override
  String get capShareWithPro => 'المشاركة مع مختص';

  @override
  String get capSharingStopped => 'تم إيقاف المشاركة';

  @override
  String get capSummaryShared =>
      'تمت مشاركة الملخص مع المختص الخاص بك. التسجيل لا يُشارك أبدًا.';

  @override
  String get capDeleteCheckIn => 'حذف هذا التسجيل';

  @override
  String get capDelete => 'حذف';

  @override
  String get capDeleteCheckInTitle => 'حذف هذا التسجيل؟';

  @override
  String get capDeleteCheckInBody =>
      'يُزال الملخص من حسابك فورًا ومن نسخنا الاحتياطية خلال 30 يومًا. لا يمكن التراجع عن ذلك.';

  @override
  String get capDeletePermanently => 'الحذف نهائيًا';

  @override
  String get capKeepIt => 'الاحتفاظ به';

  @override
  String get capDeletedTitle => 'تم حذف التسجيل';

  @override
  String get capDeletedBody =>
      'اختفى الملخص من حسابك، وسيُزال من نسخنا الاحتياطية خلال 30 يومًا. لا شيء آخر يتغير: روتينك ونتائجك كما هي.';

  @override
  String get capContinue => 'متابعة';

  @override
  String get capUseQuestionnaire => 'استخدام استبيان بدلًا من ذلك';

  @override
  String get capIntroTitle => 'تسجيل الحالة بالصوت والفيديو';

  @override
  String get capIntroBody =>
      'التحدث لمدة دقيقة بدلًا من لمس الإجابات. يجد بعض الناس أن قول حالهم أسهل.';

  @override
  String get capStepConsent => 'الموافقة';

  @override
  String get capVoiceNeeded =>
      'التسجيل الصوتي ضروري لهذا النوع من التسجيل. والاستبيان يفي بالغرض تمامًا.';

  @override
  String get capAgreeContinue => 'الموافقة والمتابعة';

  @override
  String get capConsentTitle => 'القرار لك فيما يُسجَّل';

  @override
  String get capConsentBody =>
      'الخيار الأول وحده ضروري. يمكنك تغيير أي منها لاحقًا من الإعدادات.';

  @override
  String get capHowItWorks => 'كيف يعمل';

  @override
  String get capHowStep1 => 'الموافقة على ما يُسجَّل';

  @override
  String get capHowStep2 => 'فحص سريع للميكروفون والكاميرا';

  @override
  String get capHowStep3 => 'الإجابة عن سؤالين بصوت عالٍ، نحو دقيقة لكل منهما';

  @override
  String get capHowStep4 => 'قراءة ملخص قصير، ثم الاحتفاظ به أو حذفه';

  @override
  String get capAssessmentsLink => 'التقييمات';

  @override
  String get capWhatNext => 'ما التالي';

  @override
  String get careNoTimesSoon => 'لا أوقات قريبة';

  @override
  String get careScopeCardPsychiatrist =>
      'يمكنه التقييم والتشخيص ووصف الأدوية.';

  @override
  String get careScopeCardClinical => 'تقييم وعلاج نفسي. لا يصف الأدوية.';

  @override
  String get careScopeCardCounsellingPsych =>
      'علاج بالحوار لضغوط الحياة والعلاقات. لا يصف الأدوية.';

  @override
  String get careScopeCardCounsellor => 'إرشاد داعم. لا يشخّص ولا يصف الأدوية.';

  @override
  String get careExplainerPsychiatrist =>
      'طبيب يمكنه التقييم والتشخيص ووصف الأدوية، وقد يقدّم العلاج النفسي أيضًا.';

  @override
  String get careExplainerClinical =>
      'أخصائي نفسي مدرَّب على التقييم وتقديم علاج نفسي منظَّم، مثل العلاج المعرفي السلوكي (CBT). لا يصف الأدوية.';

  @override
  String get careExplainerCounsellingPsych =>
      'أخصائي نفسي يقدّم العلاج بالحوار لضغوط الحياة والعلاقات والحزن والتحولات. لا يصف الأدوية، ويحيل إلى غيره للتقييم السريري.';

  @override
  String get careExplainerCounsellor =>
      'يوفّر مساحة هادئة وعملية للحديث. ليس مختصًا سريريًا: لا يشخّص ولا يصف الأدوية، ويحيل إلى غيره عند الحاجة إلى تقييم سريري.';

  @override
  String get careCanDoPsychiatrist =>
      'التقييم والتشخيص ووصف الأدوية. وقد يقدّم العلاج النفسي أيضًا.';

  @override
  String get careCanDoClinical => 'التقييم وتقديم علاج نفسي منظَّم.';

  @override
  String get careCanDoCounsellingPsych =>
      'علاج بالحوار لضغوط الحياة والعلاقات والحزن.';

  @override
  String get careCanDoCounsellor =>
      'الإصغاء والدعم والمساعدة في التفكير في الأمور.';

  @override
  String get careCannotDoPsychiatrist =>
      'عادةً ما تكون جلسات المتابعة أقل وأقصر مقارنةً بالمعالج النفسي.';

  @override
  String get careCannotDoClinical => 'لا يصف الأدوية.';

  @override
  String get careCannotDoCounsellingPsych =>
      'لا يصف الأدوية. ويحيل إلى غيره للتقييم السريري.';

  @override
  String get careCannotDoCounsellor =>
      'ليس مختصًا سريريًا. لا يشخّص ولا يصف الأدوية.';

  @override
  String get careGoodWhenPsychiatrist =>
      'عندما يؤثر النوم أو المزاج أو القلق في الحياة اليومية، أو عند الرغبة في الحديث عن الأدوية.';

  @override
  String get careGoodWhenClinical =>
      'عند الرغبة في فهم الأنماط وتعلّم مهارات عبر عدة جلسات.';

  @override
  String get careGoodWhenCounsellingPsych =>
      'عندما يبدو أمر ما في الحياة ثقيلًا وتكون هناك حاجة إلى مساحة منظَّمة للحديث.';

  @override
  String get careGoodWhenCounsellor =>
      'عند الحاجة إلى من يصغي إلى حين استعادة التوازن.';

  @override
  String get carePluralPsychiatrists => 'أطباء نفسيون';

  @override
  String get carePluralClinical => 'أخصائيون نفسيون إكلينيكيون';

  @override
  String get carePluralCounsellingPsych => 'أخصائيو إرشاد نفسي';

  @override
  String get carePluralCounsellors => 'مرشدون نفسيون';

  @override
  String get careQualificationMdPsychiatry => 'MD (الطب النفسي)';

  @override
  String get careVerifiedRecently => 'مؤخرًا';

  @override
  String careTimeRange(String start, String end) {
    return 'من $start إلى $end';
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
  String get careToday => 'اليوم';

  @override
  String get careTomorrow => 'غدًا';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'خلال $count يوم',
      many: 'خلال $count يومًا',
      few: 'خلال $count أيام',
      two: 'خلال يومين',
      one: 'خلال يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => '24 ساعة';

  @override
  String get careRefundPeriod => 'من 5 إلى 7 أيام عمل';

  @override
  String get careWhenToday => 'اليوم';

  @override
  String get careWhenThisWeek => 'هذا الأسبوع';

  @override
  String get careWhenEvenings => 'المساء';

  @override
  String get careWhenWeekends => 'عطلة نهاية الأسبوع';

  @override
  String get careFeeAny => 'أي رسوم';

  @override
  String careFeeUpTo(String amount) {
    return 'حتى $amount';
  }

  @override
  String get careGenderWoman => 'امرأة';

  @override
  String get careGenderMan => 'رجل';

  @override
  String get careShareResultsLabel => 'أحدث نتائج فحوصاتي';

  @override
  String get careShareResultsDescription =>
      'الدرجات والنطاقات من الفحوصات المكتملة. نتائج فحص أولي، وليست تشخيصًا.';

  @override
  String get careShareTrendsLabel => 'اتجاهاتي خلال أربعة أسابيع';

  @override
  String get careShareTrendsDescription =>
      'المزاج والنوم والتمرين خلال آخر 28 يومًا.';

  @override
  String get careShareAiSummaryLabel => 'ملخص من رفيق AI';

  @override
  String get careShareAiSummaryDescription =>
      'ملخص قصير يمكنك قراءته أولًا. وليس المحادثة نفسها أبدًا.';

  @override
  String get careShareNothing => 'لا شيء مشارك';

  @override
  String get careShareResultsShort => 'أحدث نتائج الفحوصات';

  @override
  String get careShareTrendsShort => 'اتجاهات أربعة أسابيع';

  @override
  String get careShareAiSummaryShort => 'ملخص رفيق AI';

  @override
  String get careListSeparator => '، ';

  @override
  String get careTabUpcoming => 'القادمة';

  @override
  String get careTabPast => 'السابقة';

  @override
  String get careTabCancelled => 'الملغاة';

  @override
  String get careRatingHelpful => 'مفيدة';

  @override
  String get careRatingMixed => 'متفاوتة';

  @override
  String get careRatingNotHelpful => 'غير مفيدة';

  @override
  String careReviewWeekOf(String date) {
    return 'مراجعة · أسبوع $date';
  }

  @override
  String get careYourProfessional => 'المختص الخاص بك';

  @override
  String get careProNotFoundTitle => 'لم نعثر على هذا المختص';

  @override
  String get careProNotFoundBody =>
      'ربما لم يعد يقبل حجوزات جديدة. كل من يظهر في البحث موثَّق ومتاح.';

  @override
  String get careFindAProfessional => 'البحث عن مختص';

  @override
  String get careAppointmentsTitle => 'المواعيد';

  @override
  String get careRemindersPrivacyNote =>
      'لا تعرض التذكيرات أبدًا اسم المختص على شاشة القفل.';

  @override
  String get careAppointmentTitle => 'الموعد';

  @override
  String get careAppointmentNotFoundTitle => 'لم نعثر على هذا الموعد';

  @override
  String get careAppointmentNotFoundBody => 'ربما نُقل أو أُزيل.';

  @override
  String get careAllAppointments => 'كل المواعيد';

  @override
  String get careBookingTitle => 'الحجز';

  @override
  String get careBookingClosePending => 'إغلاق، ويبقى الحجز معلّقًا';

  @override
  String get careBookingBackToReview => 'العودة إلى المراجعة';

  @override
  String get careViewAppointment => 'عرض الموعد';

  @override
  String get careBackToHome => 'العودة إلى الرئيسية';

  @override
  String get careYourAppointments => 'مواعيدك';

  @override
  String get careFilters => 'الفلاتر';

  @override
  String careFiltersOn(int count) {
    return 'الفلاتر، $count مفعّلة';
  }

  @override
  String get careNoMatches => 'لا نتائج';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مختص موثَّق',
      many: '$count مختصًا موثَّقًا',
      few: '$count مختصين موثَّقين',
      two: 'مختصان موثَّقان',
      one: 'مختص موثَّق واحد',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote =>
      'يتحقق Mettafy من تسجيل كل مختص قبل إتاحة الحجز معه.';

  @override
  String get careRemoveFromSaved => 'إزالة من المحفوظات';

  @override
  String get careSaveProfile => 'حفظ الملف';

  @override
  String get careSavedToList => 'تم الحفظ في قائمتك';

  @override
  String get careRemovedFromSaved => 'تمت الإزالة من المحفوظات';

  @override
  String get careSeeAllAvailability => 'عرض كل الأوقات المتاحة';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return 'خطة رعايتك، كتبها $name. تم التحديث في $date';
  }

  @override
  String get careYourCarePlan => 'خطة رعايتك';

  @override
  String careWrittenByUpdated(String name, String date) {
    return 'كتبها $name · تم التحديث في $date';
  }

  @override
  String get careOfflineTitle => 'أنت غير متصل';

  @override
  String get careLoadFailedTitle => 'تعذّر تحميل هذا';

  @override
  String get careCheckConnection => 'يُرجى التحقق من الاتصال والمحاولة مجددًا.';

  @override
  String get careAppointmentMissingTitle => 'لم نعثر على هذا الموعد';

  @override
  String get careAppointmentMissingBody => 'ربما أُلغي أو نُقل.';

  @override
  String get careSearchHint => 'الاسم أو اللغة أو المشكلة';

  @override
  String get careSearchLabel => 'البحث بالاسم أو اللغة أو المشكلة';

  @override
  String get careTypeOfProfessional => 'نوع المختص';

  @override
  String get careKindAll => 'الكل';

  @override
  String get careClearFilters => 'مسح الفلاتر';

  @override
  String get careClear => 'مسح';

  @override
  String get careCredentialsVerified => 'المؤهلات موثَّقة';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name، $kind. $scope التالي: $next. $languages. $fee';
  }

  @override
  String careKindQualification(String kind, String qualification) {
    return '$kind · $qualification';
  }

  @override
  String careNextSlot(String time) {
    return 'التالي: $time';
  }

  @override
  String get careKindGuideCardSemantics =>
      'لا تعرف أي مختص يناسبك؟ ما يمكن لكل نوع من المختصين فعله وما لا يمكنه';

  @override
  String get careNotSureWhoToSee => 'أي مختص يناسبني؟';

  @override
  String get careKindGuideCardBody =>
      'ما يمكن لكل نوع من المختصين فعله وما لا يمكنه';

  @override
  String get careKindGuideTitle => 'أي مختص يناسبني؟';

  @override
  String get careKindGuideIntro =>
      'أي منهم خطوة أولى جيدة. عند عدم التأكد، يمكن لمرشد أو أخصائي نفسي المساعدة في اتخاذ القرار والإحالة إلى غيره.';

  @override
  String get careClinician => 'مختص سريري';

  @override
  String get careNotAClinician => 'ليس مختصًا سريريًا';

  @override
  String careSeeKind(String kinds) {
    return 'عرض $kinds';
  }

  @override
  String get careNeedHelpNowLead => 'بحاجة إلى مساعدة الآن؟ ';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return 'يمكنك استخدام «مساعدة فورية»، أو الاتصال بـ $crisisLine. الخدمة مجانية ومتاحة دائمًا.';
  }

  @override
  String get careFilterProfessional => 'المختص';

  @override
  String get careFilterConsultationType => 'نوع الاستشارة';

  @override
  String get careFilterLanguage => 'اللغة';

  @override
  String get careFilterWhen => 'الوقت';

  @override
  String get careFilterFee => 'رسوم الجلسة';

  @override
  String get careFilterPreferToSee => 'أفضّل أن يكون المختص';

  @override
  String get careNoPreference => 'لا تفضيل';

  @override
  String get careClearAll => 'مسح الكل';

  @override
  String get careNoMatchesYet => 'لا نتائج بعد';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض $count مختص',
      many: 'عرض $count مختصًا',
      few: 'عرض $count مختصين',
      two: 'عرض مختصَّين',
      one: 'عرض مختص واحد',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return 'لا نتائج تطابق «$query». يمكنك تجربة اسم أو لغة أو مشكلة مثل النوم.';
  }

  @override
  String careNoResultsFilters(String filters) {
    return 'لم تُظهر الفلاتر $filters معًا أي أحد هذا الأسبوع. توسيع فلتر واحد يساعد عادةً.';
  }

  @override
  String get careNoResultsTitle => 'لا أحد يطابق كل هذه الفلاتر';

  @override
  String get careClearSearch => 'مسح البحث';

  @override
  String careRemoveFilter(String filter) {
    return 'إزالة «$filter»';
  }

  @override
  String get careClearAllFilters => 'مسح كل الفلاتر';

  @override
  String careListAnd(String items, String last) {
    return '$items و$last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تقييم',
      many: '$count تقييمًا',
      few: '$count تقييمات',
      two: 'تقييمين',
      one: 'تقييم واحد',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years سنة',
      many: '$years سنة',
      few: '$years سنوات',
      two: 'سنتان',
      one: 'سنة واحدة',
    );
    return '$rating من $_temp0 · $_temp1 من الممارسة';
  }

  @override
  String careWhatKindDoes(String kind) {
    return 'ما الذي يقوم به $kind';
  }

  @override
  String get careCompareKinds => 'مقارنة أنواع المختصين';

  @override
  String get careCredentials => 'المؤهلات';

  @override
  String get careQualification => 'المؤهل';

  @override
  String get careRegistration => 'التسجيل';

  @override
  String get careVerifiedByMettafy => 'موثَّق من Mettafy';

  @override
  String get careExperience => 'الخبرة';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سنة',
      many: '$count سنة',
      few: '$count سنوات',
      two: 'سنتان',
      one: 'سنة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => 'اللغات';

  @override
  String get careBasedIn => 'المقر';

  @override
  String careBasedInValue(String city) {
    return '$city · يستقبل أشخاصًا من كل أنحاء الهند عبر الإنترنت';
  }

  @override
  String get careConsultations => 'الاستشارات';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · $minutes دقيقة';
  }

  @override
  String careFreeCancelBefore(String window) {
    return 'الإلغاء أو تغيير الموعد مجاني حتى $window قبل البدء.';
  }

  @override
  String get careAbout => 'نبذة';

  @override
  String get careNextAvailable => 'أقرب موعد متاح';

  @override
  String get careNoOpenTimesThreeWeeks =>
      'لا أوقات متاحة خلال الأسابيع الثلاثة القادمة.';

  @override
  String get careWhatPeopleSay => 'ما يقوله الناس';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تقييم',
      many: '$count تقييمًا',
      few: '$count تقييمات',
      two: 'تقييمين',
      one: 'تقييم واحد',
    );
    return 'التقييم $rating من 5 بناءً على $_temp0';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote =>
      'التقييمات من أشخاص أكملوا جلسة. لا تُعرض الأسماء أبدًا.';

  @override
  String careQuoted(String text) {
    return '«$text»';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return 'الحجز · الخطوة $step من $total';
  }

  @override
  String careStepOf(int step, int total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get careMorning => 'الصباح';

  @override
  String get careAfternoon => 'بعد الظهر';

  @override
  String get careEvening => 'المساء';

  @override
  String get carePreviousWeek => 'الأسبوع السابق';

  @override
  String get careNextWeek => 'الأسبوع التالي';

  @override
  String get careDotMeansOpen => 'النقطة تعني وجود أوقات متاحة في ذلك اليوم.';

  @override
  String careSlotJustBooked(String time) {
    return 'حجز شخص آخر الموعد $time للتو';
  }

  @override
  String get careSlotJustBookedBody =>
      'لم يُخصم منك أي مبلغ. يمكنك اختيار وقت آخر أدناه.';

  @override
  String get careDismiss => 'إغلاق';

  @override
  String get careThatDidntWork => 'لم ينجح ذلك';

  @override
  String careNoTimesLeftOn(String weekday) {
    return 'لم تتبقَّ أوقات يوم $weekday';
  }

  @override
  String get carePickDayWithDot =>
      'يمكنك اختيار يوم عليه نقطة، أو تجربة الأسبوع التالي.';

  @override
  String get careTimesInIst =>
      'الأوقات معروضة بمنطقتك الزمنية، توقيت الهند الرسمي.';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time، محجوز';
  }

  @override
  String get careShareBeforeSession => 'المشاركة قبل الجلسة';

  @override
  String careShareConsentNote(String name) {
    return 'القرار لك فيما يمكن لـ $name رؤيته، ويمكنك إيقاف المشاركة في أي وقت. لا يُشارك أي شيء آخر من Mettafy.';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => 'رسوم الاستشارة';

  @override
  String get careProSaving => 'توفير Pro';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => 'الضرائب والرسوم';

  @override
  String get careIncluded => 'مشمولة';

  @override
  String get careYouPay => 'المبلغ المستحق';

  @override
  String get careProSavingNote =>
      'يتحمّل Mettafy قيمة التوفير: ويحصل المختص على أجره كاملًا.';

  @override
  String get carePaymentPending => 'الدفع معلّق';

  @override
  String get careStatusCancelled => 'ملغى';

  @override
  String get careStatusCompleted => 'مكتمل';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · $minutes دقيقة · $name';
  }

  @override
  String get careCheckPayment => 'التحقق من الدفع';

  @override
  String get careJoinNow => 'الانضمام الآن';

  @override
  String careJoinOpensBefore(int minutes) {
    return 'يتاح الانضمام قبل $minutes دقيقة';
  }

  @override
  String get careDetails => 'التفاصيل';

  @override
  String get careBookAgain => 'الحجز مجددًا';

  @override
  String get careGiveFeedback => 'تقديم ملاحظات';

  @override
  String get careBookAnotherTime => 'حجز وقت آخر';

  @override
  String get careEmptyUpcomingTitle => 'لا حجوزات بعد';

  @override
  String get careEmptyUpcomingBody =>
      'عند حجز استشارة تظهر هنا، مع تذكير قبل بدئها.';

  @override
  String get careEmptyPastTitle => 'لا استشارات سابقة';

  @override
  String get careEmptyPastBody => 'ستظهر هنا الجلسات السابقة.';

  @override
  String get careEmptyCancelledTitle => 'لا شيء ملغى';

  @override
  String get careEmptyCancelledBody =>
      'تظهر هنا المواعيد الملغاة ومبالغها المستردة.';

  @override
  String get careChooseTimeToContinue => 'يُرجى اختيار وقت للمتابعة';

  @override
  String get careConfirmNewTime => 'تأكيد الوقت الجديد';

  @override
  String carePayAndConfirm(String amount) {
    return 'دفع $amount والتأكيد';
  }

  @override
  String get careContinue => 'متابعة';

  @override
  String get carePayOnWeb => 'الدفع عبر الويب حاليًا.';

  @override
  String get carePaymentsUnavailable =>
      'المدفوعات غير متاحة الآن. لم يُخصم أي مبلغ.';

  @override
  String careMoveAppointmentWith(String name) {
    return 'نقل موعدك مع $name';
  }

  @override
  String careChooseTimeWith(String name) {
    return 'اختيار وقت مع $name';
  }

  @override
  String careCurrently(String when) {
    return 'حاليًا $when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return 'نقل الموعد مجاني حتى $window قبل البدء.';
  }

  @override
  String careWhatShouldSee(String name) {
    return 'ما الذي يمكن أن يراه $name؟';
  }

  @override
  String careShareStepIntro(String name) {
    return 'لا يرى $name إلا ما يتم تفعيله هنا، ولهذه الاستشارة فقط. المشاركة اختيارية، والجلسة تتم في الحالتين.';
  }

  @override
  String get careNeverShared => 'لا يُشارك أبدًا';

  @override
  String get careNeverSharedAi => 'محادثاتك مع رفيق AI';

  @override
  String get careNeverSharedJournal => 'مدخلات اليوميات والتسجيلات الصوتية';

  @override
  String get careNeverSharedOther => 'أي شيء من مواعيد أخرى';

  @override
  String get careNoteLabel => 'هل من موضوع للحديث عنه؟ (اختياري)';

  @override
  String get careNoteHint => 'مثال: أصبح النوم أصعب منذ موعد تسليم';

  @override
  String get careNoteHelper => 'خاص بك. يظهر في موعدك للتذكير.';

  @override
  String get careCheckNewTime => 'مراجعة الوقت الجديد';

  @override
  String get careReviewAndPay => 'المراجعة والدفع';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · $minutes دقيقة';
  }

  @override
  String careMovingFrom(String when) {
    return 'النقل من $when';
  }

  @override
  String careSharingWith(String name) {
    return 'المشاركة مع $name';
  }

  @override
  String get careChange => 'تغيير';

  @override
  String careProEndsBeforeSession(String date) {
    return 'تنتهي خطة Pro في $date، قبل هذه الجلسة. ينطبق الخصم لأن الدفع يتم الآن.';
  }

  @override
  String get carePayWith => 'الدفع عبر';

  @override
  String get careRazorpayCheckout => 'دفع آمن عبر Razorpay';

  @override
  String get carePayDemoNote =>
      'المدفوعات في الوضع التجريبي. القرار لك في كيفية انتهاء الدفع، ولن يُخصم أي مبلغ.';

  @override
  String get carePayWebOnlyNote =>
      'الدفع عبر الويب حاليًا. تُفتح صفحة الدفع من Razorpay في نسخة المتصفح من Mettafy.';

  @override
  String get carePayRazorpayNote =>
      'بطاقة، أو UPI، أو خدمات مصرفية عبر الإنترنت، أو محفظة. تُدخل بيانات الدفع في Razorpay، وليس في Mettafy أبدًا.';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return 'موعدك محجوز لمدة $minutes دقيقة أثناء الدفع.';
  }

  @override
  String get careAddedToCalendar =>
      'تمت الإضافة إلى تقويمك. عنوان الحدث «موعد» فقط.';

  @override
  String get careTryAnotherMethod => 'تجربة طريقة أخرى';

  @override
  String get careTryAgain => 'المحاولة مجددًا';

  @override
  String get carePaymentFailedTitle => 'لم تتم عملية الدفع';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return 'لم يُخصم منك أي مبلغ. موعدك مع $name محجوز لمدة $minutes دقيقة إضافية.';
  }

  @override
  String get carePaymentConfirmingTitle => 'جارٍ تأكيد الدفع';

  @override
  String get carePaymentConfirmingBody =>
      'قد يستغرق ذلك حتى دقيقة. يُرجى إبقاء هذه الشاشة مفتوحة؛ موعدك محجوز لك.';

  @override
  String get careCheckStatus => 'التحقق من الحالة';

  @override
  String get careNeedHelpWithPayment => 'مساعدة في الدفع؟';

  @override
  String get careHelpWithPayment => 'المساعدة في الدفع';

  @override
  String get careHelpWithPaymentBody =>
      'إذا خُصم المبلغ من حسابك ولم يتأكد الحجز خلال ساعة، فسيُستردّ تلقائيًا. يمكنك أيضًا مراسلة الدعم من الإعدادات، مع ذكر وقت الدفع.';

  @override
  String careMovedTo(String weekday, String time) {
    return 'تم النقل إلى $weekday، $time';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when. تم إبلاغ $name. كل ما اخترت مشاركته يبقى كما هو.';
  }

  @override
  String get careAddToCalendar => 'إضافة إلى التقويم';

  @override
  String get careYouAreBooked => 'تم الحجز';

  @override
  String get careBookedBody =>
      'أرسلنا التفاصيل إلى بريدك الإلكتروني. لن يظهر أي شيء عن الموعد على شاشة القفل.';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · $minutes دقيقة';
  }

  @override
  String careSharingSummary(String items) {
    return 'المشاركة: $items';
  }

  @override
  String get careStatusConfirmed => 'مؤكد';

  @override
  String get carePaymentHeldBody =>
      'موعدك محجوز. قد يستغرق ذلك حتى دقيقة، وسنخبرك عند التأكيد.';

  @override
  String get carePaymentReceived => 'تم استلام الدفعة. تم الحجز.';

  @override
  String get carePaymentStillConfirming => 'لا يزال قيد التأكيد. سنخبرك.';

  @override
  String careRangeMode(String range, String mode) {
    return '$range · $mode';
  }

  @override
  String careKindLanguages(String kind, String languages) {
    return '$kind · $languages';
  }

  @override
  String get careJoinAfterPayment => 'يتاح الانضمام بعد تأكيد الدفع';

  @override
  String get careJoinConsultation => 'الانضمام إلى الاستشارة';

  @override
  String careJoinOpensAt(String time) {
    return 'يتاح الانضمام في $time';
  }

  @override
  String get careTestCameraMic => 'اختبار الكاميرا والميكروفون';

  @override
  String get careBeforeYouJoin => 'قبل الانضمام';

  @override
  String get careNoteWhatToTalkAbout => 'تدوين مواضيع الحديث';

  @override
  String careYourNoteValue(String note) {
    return 'ملاحظتك: $note';
  }

  @override
  String get careHowToPrepare => 'كيفية الاستعداد';

  @override
  String get careReschedule => 'تغيير الموعد';

  @override
  String get careCancel => 'إلغاء';

  @override
  String get careCancelAppointment => 'إلغاء الموعد';

  @override
  String careFreeCancelUntil(String when) {
    return 'الإلغاء أو تغيير الموعد مجاني حتى $when. بعد ذلك لا تُسترد الرسوم.';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return 'الوقت الآن ضمن $window قبل البدء، لذا لا تُسترد الرسوم عند الإلغاء. لكن يمكنك تغيير الموعد مرة واحدة.';
  }

  @override
  String get careLockScreenNote =>
      'لا يظهر أي شيء عن هذا الموعد على شاشة القفل. التذكيرات تقول فقط «لديك موعد».';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · $minutes دقيقة';
  }

  @override
  String get careHowWasIt => 'كيف كانت؟';

  @override
  String get careThanksForFeedback => 'شكرًا على ملاحظاتك';

  @override
  String get careBookFollowUp => 'حجز موعد متابعة';

  @override
  String get careWhatYouShared => 'ما شاركته';

  @override
  String get careNothingIsShared => 'لا شيء مشارك';

  @override
  String careStillShared(String items) {
    return 'لا يزال مشاركًا: $items';
  }

  @override
  String get careStop => 'إيقاف';

  @override
  String careNoLongerSees(String name) {
    return 'لم يعد بإمكان $name رؤية ما شاركته.';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return 'خطة رعايتك من $name';
  }

  @override
  String get careCancelledTitle => 'تم إلغاء موعدك';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$when مع $name. سيصل المبلغ المسترد $amount إلى وسيلة الدفع الأصلية خلال $period.';
  }

  @override
  String get careTipQuietPlace => 'مكان هادئ وخاص، وسماعات رأس إن أمكن.';

  @override
  String get careTipWifi =>
      'الانضمام عبر Wi-Fi إن أمكن. الصوت فقط يعمل مع الاتصال الضعيف.';

  @override
  String get careTipJotDown => 'تدوين أهم شيئين أو ثلاثة للحديث عنها.';

  @override
  String get careTipMedicines => 'قائمة بأي أدوية حالية، إن كان ذلك مهمًا.';

  @override
  String careNothingPreparedOk(String name) {
    return 'لا بأس بالحضور دون أي تحضير. سيوجّه $name الحديث.';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text. $action';
  }

  @override
  String careWhatCanSee(String name) {
    return 'ما يمكن لـ $name رؤيته';
  }

  @override
  String careManageSharingBody(String name) {
    return 'يفقد $name الوصول بمجرد إيقاف أي عنصر. الملاحظات السريرية التي يكتبها ملكه، وما تتم مشاركته يبقى ملكك.';
  }

  @override
  String get careDone => 'تم';

  @override
  String get careStopSharingEverything => 'إيقاف مشاركة كل شيء';

  @override
  String get careStarterSleep => 'أصبح النوم أصعب مؤخرًا';

  @override
  String get careStarterWorry => 'القلق بعد العمل';

  @override
  String get careStarterMedication => 'أسئلة عن الأدوية';

  @override
  String get careStarterScreening => 'معنى نتيجة الفحص الأولي';

  @override
  String get careWhatToTalkAbout => 'ما الذي يدور في ذهنك للحديث عنه؟';

  @override
  String get careNotePrivate =>
      'هذه الملاحظة خاصة بك. يمكنك طرحها في الجلسة إن أردت.';

  @override
  String get careYourNote => 'ملاحظتك';

  @override
  String get careNoteFewWords => 'بضع كلمات تكفي';

  @override
  String get careSaveNote => 'حفظ الملاحظة';

  @override
  String get careNoteSaved => 'تم حفظ الملاحظة';

  @override
  String get careCancelThisTitle => 'إلغاء هذا الموعد؟';

  @override
  String careCancelRefundBody(String amount) {
    return 'أنت ضمن فترة الإلغاء المجاني، لذا سيُسترد $amount إلى وسيلة الدفع الأصلية.';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return 'بقي أقل من $window على البدء، لذا لا تُسترد الرسوم. لكن تغيير الموعد مرة واحدة لا يزال مجانيًا.';
  }

  @override
  String get careKeepAppointment => 'الإبقاء على موعدي';

  @override
  String get careRescheduleInstead => 'تغيير الموعد بدلًا من ذلك';

  @override
  String get careCancelFailed =>
      'تعذّر الإلغاء. يُرجى المحاولة مجددًا بعد قليل.';

  @override
  String careCancelDone(String name) {
    return 'تم إلغاء الموعد. تم إبلاغ $name.';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return 'يتاح الانضمام قبل كل استشارة بـ $minutes دقيقة. القرار لك فيما يمكن لكل مختص رؤيته.';
  }

  @override
  String get careCarePlan => 'خطة الرعاية';

  @override
  String get careAppointmentNotFoundBodyWeb =>
      'ربما نُقل أو أُزيل. مواعيدك الأخرى أدناه.';

  @override
  String get careBook => 'الحجز';

  @override
  String get careBackToProfile => 'العودة إلى الملف';

  @override
  String get careBack => 'رجوع';

  @override
  String get careYourBooking => 'حجزك';

  @override
  String get careSummaryWhen => 'الموعد';

  @override
  String get careNotChosenYet => 'لم يُختر بعد';

  @override
  String get careSummaryConsultation => 'الاستشارة';

  @override
  String get careSummarySharing => 'المشاركة';

  @override
  String get careFindWebSubtitle =>
      'أطباء نفسيون وأخصائيون نفسيون ومرشدون، جميعهم موثَّقون. كل ملف يوضح ما يمكن للمختص فعله وما لا يمكنه.';

  @override
  String careFiltersCount(int count) {
    return 'الفلاتر · $count';
  }

  @override
  String carePreviewOf(String name) {
    return 'معاينة $name';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · $minutes دقيقة';
  }

  @override
  String get careViewFullProfile => 'عرض الملف كاملًا';

  @override
  String get careNoPlanTitle => 'لا خطة رعاية بعد';

  @override
  String get careNoPlanBody =>
      'بعد الاستشارة، قد يشاركك طبيب نفسي أو أخصائي نفسي خطة هنا.';

  @override
  String carePlanWebSubtitle(String name) {
    return 'كتبها $name. للقراءة فقط: يساعدك Mettafy على الالتزام بها، ولا يغيّرها أبدًا.';
  }

  @override
  String get careWrittenByClinician => 'كتبها المختص السريري';

  @override
  String get careReadOnly => 'للقراءة فقط';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · تم التحديث في $date';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return 'لا يمكن تغيير هذه الخطة إلا من $name. يمكن لـ Mettafy ورفيق AI التذكير بها، دون تغييرها أبدًا.';
  }

  @override
  String get careThePlan => 'الخطة';

  @override
  String careInAuthorsWords(String name) {
    return 'بكلمات $name';
  }

  @override
  String get careGoalsFourWeeks => 'أهداف الأسابيع الأربعة القادمة';

  @override
  String get careFollowUpTasks => 'مهام المتابعة';

  @override
  String careTasksDoneOf(int done, int total) {
    return 'اكتمل $done من $total من مهامك';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {
      'true': '، مكتملة',
      'other': '',
    });
    return '$title، لك، $due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return 'أنت · $due';
  }

  @override
  String careOpenTask(String title) {
    return 'فتح $title';
  }

  @override
  String careTaskTheirsSemantics(String title, String name, String due) {
    return '$title، لـ $name، $due';
  }

  @override
  String careTaskNameDue(String name, String due) {
    return '$name · $due';
  }

  @override
  String get careTickingNote => 'تحديد المهمة يتتبّع تقدمك. ولا يغيّر الخطة.';

  @override
  String get careNextReview => 'المراجعة التالية';

  @override
  String careReviewNotBooked(String when) {
    return '$when · لم يُحجز بعد';
  }

  @override
  String careBookedFor(String when) {
    return 'محجوز في $when';
  }

  @override
  String get careFindATime => 'البحث عن وقت';

  @override
  String get careBetweenSessions => 'بين الجلسات';

  @override
  String get careHelpNow => 'مساعدة فورية';

  @override
  String get careQuestionsAboutPlan =>
      'أسئلة عن الخطة؟ يمكنك طرحها في استشارتك القادمة.';

  @override
  String get careLeaveConsultationTitle => 'مغادرة الاستشارة؟';

  @override
  String careLeaveConsultationBody(String time) {
    return 'يمكنك العودة من صفحة موعدك حتى $time.';
  }

  @override
  String get careStay => 'البقاء';

  @override
  String get careLeave => 'المغادرة';

  @override
  String get careYourCameraPreview => 'معاينة كاميرتك';

  @override
  String get careCameraNotAvailable => 'الكاميرا غير متاحة';

  @override
  String get careStartingCamera => 'جارٍ تشغيل الكاميرا…';

  @override
  String get careCameraIsOff => 'الكاميرا متوقفة';

  @override
  String get careCouldntConnect => 'تعذّر توصيلك';

  @override
  String get careCameraNotWorkingTitle => 'الكاميرا لا تعمل';

  @override
  String careCameraNotWorkingBody(String name) {
    return 'يمكنك الانضمام بالصوت فقط ريثما تُحل المشكلة. سيتم إبلاغ $name بأنك متصل بالصوت فقط.';
  }

  @override
  String get careCheckCameraMic => 'التحقق من الكاميرا والميكروفون';

  @override
  String get careReadyToJoin => 'الانضمام الآن؟';

  @override
  String get careDeviceCheckNote =>
      'لا يُسجَّل شيء ولا يُرسل. هذا مجرد فحص لأجهزتك.';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$when مع $name. الجلسات لا تُسجَّل أبدًا.';
  }

  @override
  String get careMicPickingUp => 'الميكروفون يلتقط الصوت';

  @override
  String get careMicIsOff => 'الميكروفون متوقف';

  @override
  String get careMuteMic => 'كتم الميكروفون';

  @override
  String get careUnmuteMic => 'إلغاء كتم الميكروفون';

  @override
  String get careTurnCameraOff => 'إيقاف الكاميرا';

  @override
  String get careTurnCameraOn => 'تشغيل الكاميرا';

  @override
  String get careJoinWithAudio => 'الانضمام بالصوت';

  @override
  String get careTestCameraAgain => 'اختبار الكاميرا مجددًا';

  @override
  String get careEverythingWorks => 'كل شيء يعمل';

  @override
  String get careMyCameraNotWorking => 'الكاميرا لا تعمل';

  @override
  String get careClose => 'إغلاق';

  @override
  String get careDeviceCheck => 'فحص الجهاز';

  @override
  String get careVideoConsultation => 'استشارة بالفيديو';

  @override
  String get careNetGood => 'اتصال جيد';

  @override
  String get careNetWeak => 'اتصال ضعيف';

  @override
  String get careNetReconnecting => 'جارٍ إعادة الاتصال';

  @override
  String carePrivateSessionElapsed(String clock) {
    return 'جلسة خاصة، مضى $clock';
  }

  @override
  String get carePrivateSession => 'جلسة خاصة';

  @override
  String carePrivateClock(String clock) {
    return 'خاصة · $clock';
  }

  @override
  String get carePrivate => 'خاصة';

  @override
  String careNetSemantics(String status) {
    return '$status. تفاصيل الاتصال';
  }

  @override
  String careVideoOf(String name) {
    return 'فيديو $name';
  }

  @override
  String carePeerLeft(String name) {
    return 'غادر $name المكالمة';
  }

  @override
  String carePeerTold(String name) {
    return 'تم إبلاغ $name بوجودك هنا';
  }

  @override
  String get careConnecting => 'جارٍ الاتصال…';

  @override
  String carePeerMutedCamOff(String name) {
    return '$name مكتوم الصوت · الكاميرا متوقفة';
  }

  @override
  String get careCameraOff => 'الكاميرا متوقفة';

  @override
  String careStayHereRejoin(String name, String time) {
    return 'يمكنك البقاء هنا: يمكن لـ $name العودة حتى $time.';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return 'أنت في غرفة الانتظار. سيُدخلك $name في $time.';
  }

  @override
  String get careYourCameraIsOff => 'كاميرتك متوقفة';

  @override
  String get careYou => 'أنت';

  @override
  String get careYouAreMuted => 'الميكروفون مكتوم';

  @override
  String get careCloseChat => 'إغلاق المحادثة';

  @override
  String get careOpenChat => 'فتح المحادثة';

  @override
  String get careLeaveConsultation => 'مغادرة الاستشارة';

  @override
  String get careLeaveWaitingRoom => 'مغادرة غرفة الانتظار';

  @override
  String get careSlowConnectionTitle => 'الاتصال بطيء';

  @override
  String get careSlowConnectionBody =>
      'قد يتوقف الفيديو مؤقتًا. الصوت فقط يعمل جيدًا مع الاتصال الضعيف.';

  @override
  String get careAudioOnly => 'صوت فقط';

  @override
  String get careOnAudio => 'بالصوت';

  @override
  String get careConnectionProblem => 'مشكلة في الاتصال';

  @override
  String careChatNotReady(String name) {
    return 'تتصل المحادثة بعد لحظات من انضمام $name. يُرجى المحاولة مجددًا بعد قليل.';
  }

  @override
  String get careConnection => 'الاتصال';

  @override
  String get careNetGoodBody =>
      'اتصالك جيد. يُفترض أن يكون الفيديو والصوت واضحين.';

  @override
  String get careNetWeakBody =>
      'اتصالك بطيء. قد يتوقف الفيديو مؤقتًا، والتبديل إلى الصوت فقط يساعد عادةً.';

  @override
  String get careNetReconnectingBody => 'انقطع الاتصال للحظة ونعمل على إعادته.';

  @override
  String get careSwitchToAudio => 'التبديل إلى الصوت فقط';

  @override
  String get careTurnVideoOn => 'إعادة تشغيل الفيديو';

  @override
  String get careReconnectingEllipsis => 'جارٍ إعادة الاتصال…';

  @override
  String get careReconnectingBody =>
      'الجلسة مستمرة. يستغرق هذا عادةً بضع ثوانٍ، والوقت الضائع لا يُحتسب.';

  @override
  String get careLeaveInstead => 'المغادرة بدلًا من ذلك';

  @override
  String careFeedbackTitle(String name) {
    return 'كيف كانت جلستك مع $name؟';
  }

  @override
  String careFeedbackIntro(String name) {
    return 'تصل إجابتك إلى Mettafy، وليس إلى $name باسمك.';
  }

  @override
  String get careFeedbackRatingGroup => 'كيف كانت الجلسة';

  @override
  String get careFeedbackCommentLabel => 'هل من شيء يهمنا معرفته؟';

  @override
  String get careOptional => 'اختياري';

  @override
  String careFollowUpSuggested(String name) {
    return 'اقترح $name موعد متابعة بعد أسبوعين';
  }

  @override
  String get careCarePlanUnderAppointments =>
      'خطة رعايتك موجودة ضمن «المواعيد»';

  @override
  String get careConcernSemantics =>
      'شيء ما لم يكن على ما يرام. أطلب من فريق الرعاية التواصل معي';

  @override
  String get careConcernTitle => 'شيء ما لم يكن على ما يرام';

  @override
  String careConcernBody(String name) {
    return 'سيتواصل معك فريق الرعاية في Mettafy بشكل خاص. لن يُبلَّغ $name بهوية من أثار الأمر.';
  }

  @override
  String get careSendFeedback => 'إرسال الملاحظات';

  @override
  String get careThankYou => 'شكرًا لك';

  @override
  String get careFeedbackThanksConcern =>
      'وصلتنا ملاحظاتك. سيتواصل معك أحد أعضاء فريق الرعاية خلال يوم عمل واحد.';

  @override
  String get careFeedbackThanks =>
      'ملاحظاتك تساعد على إبقاء الرعاية في Mettafy آمنة ومفيدة.';

  @override
  String get careViewCarePlan => 'عرض خطة الرعاية';

  @override
  String get careSkip => 'تخطٍّ';

  @override
  String get careSkipFeedback => 'تخطي الملاحظات';

  @override
  String get commonLoading => 'جارٍ التحميل';

  @override
  String get commonLoadFailedTitle => 'تعذّر تحميل هذا المحتوى';

  @override
  String get commonLoadFailedBody =>
      'يُرجى التحقق من الاتصال والمحاولة مجددًا.';

  @override
  String get commonRetry => 'إعادة المحاولة';

  @override
  String get commonClose => 'إغلاق';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonConfirm => 'تأكيد';

  @override
  String get commonCompanionTyping => 'جارٍ الكتابة';

  @override
  String get commonScreenBeingBuilt => 'هذه الشاشة قيد الإنشاء.';

  @override
  String commonNumberCopied(String number) {
    return 'تم نسخ $number. يمكنك الاتصال به من هاتفك.';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return 'تم نسخ $name · $number. يمكنك الاتصال به من هاتفك.';
  }

  @override
  String get commonMoodPrompt => 'كيف حالك الآن؟';

  @override
  String get commonGetHelpNow => 'الحصول على مساعدة الآن';

  @override
  String get shellNotFoundGoStart => 'الذهاب إلى البداية';

  @override
  String get shellNotFoundBackWorkspace => 'العودة إلى مساحة العمل';

  @override
  String get shellNotFoundBackAdmin => 'العودة إلى نظرة الإدارة العامة';

  @override
  String get shellNotFoundBackHome => 'العودة إلى الرئيسية';

  @override
  String get shellNotFoundTitle => 'لم نعثر على هذه الصفحة';

  @override
  String get shellNotFoundBody =>
      'ربما يكون الرابط قديمًا أو مكتوبًا بشكل خاطئ. لم يتأثر أي شيء حفظته.';

  @override
  String get shellOpenCompanion => 'فتح رفيق AI';

  @override
  String get commonCategoryYoga => 'اليوغا';

  @override
  String get commonCategoryYogaLong => 'اليوغا والحركة اللطيفة';

  @override
  String get commonCategoryMeditation => 'التأمل';

  @override
  String get commonCategoryBreathing => 'التنفس';

  @override
  String get commonCategorySleep => 'النوم';

  @override
  String get commonCategorySleepLong => 'دعم النوم';

  @override
  String get commonCategoryStress => 'التوتر';

  @override
  String get commonCategoryStressLong => 'تنظيم التوتر';

  @override
  String get commonCategoryActivation => 'التنشيط';

  @override
  String get commonCategoryActivationLong => 'التنشيط السلوكي';

  @override
  String get commonCategoryReflection => 'التأمل الذاتي';

  @override
  String get commonCategoryReflectionLong => 'التأمل الذاتي والتدوين';

  @override
  String get commonCategoryLearning => 'التعلّم';

  @override
  String get commonCategoryLearningLong => 'التثقيف حول نمط الحياة';

  @override
  String get commonSlotMorning => 'الصباح';

  @override
  String get commonSlotMidday => 'الظهيرة';

  @override
  String get commonSlotAfternoon => 'بعد الظهر';

  @override
  String get commonSlotEvening => 'المساء';

  @override
  String get commonSlotBeforeSleep => 'قبل النوم';

  @override
  String get commonFormatVideo => 'فيديو';

  @override
  String get commonFormatAudioTranscript => 'صوت مع نص مكتوب';

  @override
  String get commonFormatGuided => 'موجَّه';

  @override
  String commonActivityMeta(int minutes, String format) {
    return '$minutes دقيقة · $format';
  }

  @override
  String get commonProPsychiatrist => 'طبيب نفسي';

  @override
  String get commonProPsychiatristScope =>
      'يمكنه التقييم والتشخيص ووصف الأدوية.';

  @override
  String get commonProClinicalPsychologist => 'أخصائي نفسي إكلينيكي';

  @override
  String get commonProClinicalPsychologistScope =>
      'يمكنه التقييم وتقديم العلاج النفسي.';

  @override
  String get commonProCounsellingPsychologist => 'أخصائي إرشاد نفسي';

  @override
  String get commonProCounsellingPsychologistScope =>
      'علاج بالحوار ودعم منظَّم.';

  @override
  String get commonProCounsellor => 'مرشد نفسي';

  @override
  String get commonProCounsellorScope => 'دعم بالحوار للصعوبات اليومية.';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => 'فيديو';

  @override
  String get commonModeAudio => 'صوت';

  @override
  String get commonModeInPerson => 'حضوريًا';

  @override
  String get commonModeChat => 'محادثة';

  @override
  String get commonMoodRough => 'صعب';

  @override
  String get commonMoodLow => 'منخفض';

  @override
  String get commonMoodOkay => 'لا بأس';

  @override
  String get commonMoodGood => 'جيد';

  @override
  String get commonMoodGreat => 'ممتاز';

  @override
  String get commonBandTypical => 'النطاق المعتاد';

  @override
  String get commonBandMild => 'بعض المؤشرات';

  @override
  String get commonBandElevated => 'يستحق نظرة أقرب';

  @override
  String get shellNavHome => 'الرئيسية';

  @override
  String get shellNavExplore => 'استكشاف';

  @override
  String get shellNavAssess => 'التقييم';

  @override
  String get shellNavInsights => 'الرؤى';

  @override
  String get shellNavProfile => 'الملف الشخصي';

  @override
  String get shellNavMyWellness => 'عافيتي';

  @override
  String get shellNavAssessments => 'التقييمات';

  @override
  String get shellNavAiCompanion => 'رفيق AI';

  @override
  String get shellNavDailyRoutine => 'الروتين اليومي';

  @override
  String get shellNavYogaMeditation => 'اليوغا والتأمل';

  @override
  String get shellNavBreathing => 'التنفس';

  @override
  String get shellNavSleepStress => 'النوم والتوتر';

  @override
  String get shellNavProgressInsights => 'التقدم والرؤى';

  @override
  String get shellNavFindProfessional => 'البحث عن مختص';

  @override
  String get shellNavAppointments => 'المواعيد';

  @override
  String get shellNavResources => 'الموارد';

  @override
  String get shellNavSettings => 'الإعدادات';

  @override
  String get shellNavOverview => 'نظرة عامة';

  @override
  String get shellNavMyClients => 'عملائي';

  @override
  String get shellNavClientInsights => 'رؤى العملاء';

  @override
  String get shellNavClinicalNotes => 'الملاحظات السريرية';

  @override
  String get shellNavCarePlans => 'خطط الرعاية';

  @override
  String get shellNavMessages => 'الرسائل';

  @override
  String get shellNavAvailability => 'أوقات التوفر';

  @override
  String get shellNavReports => 'التقارير';

  @override
  String get shellNavUsers => 'المستخدمون';

  @override
  String get shellNavProfessionals => 'المختصون';

  @override
  String get shellNavClinicalContent => 'المحتوى السريري';

  @override
  String get shellNavAssessmentInstruments => 'أدوات التقييم';

  @override
  String get shellNavWellnessLibrary => 'مكتبة العافية';

  @override
  String get shellNavAiGovernance => 'حوكمة AI';

  @override
  String get shellNavSafetyEvents => 'أحداث السلامة';

  @override
  String get shellNavSubscriptions => 'الاشتراكات';

  @override
  String get shellNavPayments => 'المدفوعات';

  @override
  String get shellNavAnalytics => 'التحليلات';

  @override
  String get shellNavAuditLogs => 'سجلات التدقيق';

  @override
  String get shellNavPrimary => 'التنقل الأساسي';

  @override
  String get shellNavMain => 'التنقل الرئيسي';

  @override
  String get shellSearchHint => 'البحث في الجلسات والنتائج والأشخاص';

  @override
  String get shellSearchHintAdmin => 'البحث في الأشخاص والمحتوى والأحداث';

  @override
  String get shellSearchHintPro => 'البحث في العملاء والملاحظات والمواعيد';

  @override
  String get shellSwitchTheme => 'تبديل المظهر';

  @override
  String get shellNotifications => 'الإشعارات';

  @override
  String get shellYourProfile => 'ملفك الشخصي';

  @override
  String get shellUrgentHelp => 'مساعدة عاجلة';

  @override
  String get shellRoleAdmin => 'مشرف';

  @override
  String get shellRoleProfessional => 'مختص';

  @override
  String get commonSignOut => 'تسجيل الخروج';

  @override
  String get apiOffline =>
      'أنت غير متصل بالإنترنت أو يتعذّر الوصول إلى الخادم.';

  @override
  String get apiTimeout =>
      'يستغرق هذا وقتًا أطول من المعتاد. يُرجى المحاولة مجددًا بعد قليل.';

  @override
  String get apiForbidden => 'ليست لديك صلاحية الوصول إلى هذا.';

  @override
  String get apiNotFound => 'لم نعثر على ذلك.';

  @override
  String get apiServerError =>
      'حدث خطأ من جهتنا. يُرجى المحاولة مجددًا بعد قليل.';

  @override
  String get apiGenericError => 'حدث خطأ ما. يُرجى المحاولة مجددًا.';

  @override
  String get flagCompanionPausedTitle => 'تم إيقاف رفيق AI مؤقتًا';

  @override
  String get flagCompanionPausedBody =>
      'أوقفنا الرفيق مؤقتًا لفترة قصيرة. محادثاتك في أمان. التنفس والتمارين وتسجيلات الحالة كلها لا تزال تعمل.';

  @override
  String get flagCapturePausedTitle => 'تسجيل الحالة بالفيديو متوقف مؤقتًا';

  @override
  String get flagCapturePausedBody =>
      'أوقفنا تسجيل الحالة بالفيديو مؤقتًا لفترة قصيرة. تسجيل الحالة كتابةً يفي بالغرض تمامًا اليوم.';

  @override
  String get flagVideoCallsPausedTitle => 'الاستشارات بالفيديو متوقفة مؤقتًا';

  @override
  String get flagVideoCallsPausedBody =>
      'أوقفنا الاستشارات بالفيديو مؤقتًا لفترة قصيرة. موعدك لم يتأثر: سيتواصل معك المختص بشأن طريقة اللقاء.';

  @override
  String get flagBookingPausedTitle => 'الحجوزات الجديدة متوقفة مؤقتًا';

  @override
  String get flagBookingPausedBody =>
      'أوقفنا الحجوزات الجديدة مؤقتًا لفترة قصيرة. مواعيدك الحالية لم تتغير.';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\nإذا كنت بحاجة إلى المساعدة الآن، فالدعم متاح دائمًا.';
  }

  @override
  String callChatWith(String name) {
    return 'محادثة مع $name';
  }

  @override
  String get callChat => 'المحادثة';

  @override
  String get callCloseChat => 'إغلاق المحادثة';

  @override
  String callChatPrivacy(String name) {
    return 'لا يرى هذه الرسائل سواك و$name. ولا يتم حفظها.';
  }

  @override
  String get callChatEmpty =>
      'يمكنك الكتابة هنا إذا كانت الكتابة أسهل من الكلام.';

  @override
  String get callWriteMessage => 'كتابة رسالة';

  @override
  String get callSendMessage => 'إرسال الرسالة';

  @override
  String get callMicUnavailable =>
      'يتعذّر الوصول إلى الميكروفون. يُرجى التأكد من السماح للمتصفح أو التطبيق باستخدامه، ثم المحاولة مجددًا.';

  @override
  String get callStartFailed =>
      'تعذّر بدء المكالمة على هذا الجهاز. يُرجى محاولة الانضمام مجددًا.';

  @override
  String get callConnectionLost =>
      'انقطع الاتصال. يمكنك المغادرة والانضمام مجددًا، أو التحقق من اتصالك بالإنترنت.';

  @override
  String get commonShowPassword => 'إظهار كلمة المرور';

  @override
  String get commonHidePassword => 'إخفاء كلمة المرور';

  @override
  String get commonSearch => 'بحث';

  @override
  String get commonBack => 'رجوع';

  @override
  String get commonBreadcrumb => 'مسار التنقل';

  @override
  String commonRemoveItem(String item) {
    return 'إزالة $item';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$position من $duration';
  }

  @override
  String get commonAiCompanion => 'رفيق AI';

  @override
  String commonStepOf(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String get compSourceReviewed =>
      'معلومات عامة عن العافية كُتبت لـ Mettafy · ليست نصيحة طبية';

  @override
  String get compSourceFallback => 'المصدر';

  @override
  String get compTopicDifficultDay => 'يوم صعب';

  @override
  String get compTopicDifficultDayOpener => 'مررت بيوم صعب في العمل.';

  @override
  String get compTopicSleep => 'صعوبة في النوم';

  @override
  String get compTopicSleepOpener => 'أعاني صعوبة في النوم.';

  @override
  String get compTopicWorry => 'قلق لا يفارقني';

  @override
  String get compTopicWorryOpener => 'هناك قلق لا يفارقني.';

  @override
  String get compTopicLow => 'مزاج منخفض';

  @override
  String get compTopicLowOpener => 'أشعر بانخفاض في المزاج.';

  @override
  String get compTopicGood => 'حدث شيء جميل';

  @override
  String get compTopicGoodOpener => 'حدث شيء جميل اليوم.';

  @override
  String get compTopicUnsure => 'لا أعرف من أين أبدأ';

  @override
  String get compTopicUnsureOpener => 'لا أعرف من أين أبدأ.';

  @override
  String get compPromptCantSwitchOff => 'لا أستطيع إيقاف تفكيري الليلة';

  @override
  String get compPromptPlanTomorrow => 'ساعدني في التخطيط للغد';

  @override
  String get compPromptFeelingLow => 'أشعر ببعض الضيق';

  @override
  String get compPromptTellMore => 'أخبرني المزيد';

  @override
  String get compPromptGuideMe => 'أرشدني خطوة بخطوة';

  @override
  String get compPromptSomethingElse => 'شيء آخر';

  @override
  String get compReflect1 => 'كيف يمكن وصف يومك ببضع كلمات؟';

  @override
  String get compReflect2 =>
      'ما الشيء الواحد من اليوم الذي لا يزال عالقًا معك؟';

  @override
  String get compReflect3 =>
      'لو شعر صديق لك بهذا، فما الكلام الذي يستحق أن يسمعه منك؟';

  @override
  String get compReflect4 => 'ما الشيء الصغير الذي قد يساعد غدًا؟';

  @override
  String get compMoodTense => 'توتر';

  @override
  String get compMoodTired => 'تعب';

  @override
  String get compMoodFlat => 'فتور';

  @override
  String get compMoodRestless => 'تململ';

  @override
  String get compMoodHopeful => 'أمل';

  @override
  String get compMoodCalm => 'هدوء';

  @override
  String get compToday => 'اليوم';

  @override
  String get compYesterday => 'أمس';

  @override
  String get compConversationFallback => 'محادثة';

  @override
  String get compVoiceIdleTitle => 'نبدأ متى شئت';

  @override
  String get compVoiceIdleCaption => 'يمكنك كتابة كلامك في الأسفل.';

  @override
  String get compVoiceMicUnavailable => 'الكلام غير متاح بعد';

  @override
  String get compVoiceListeningTitle => 'استماع';

  @override
  String get compVoiceListeningCaption => 'جارٍ الاستماع.';

  @override
  String get compVoiceProcessingTitle => 'تفكير';

  @override
  String get compVoiceProcessingCaption => 'لحظة واحدة.';

  @override
  String get compVoiceMute => 'كتم الميكروفون';

  @override
  String get compVoiceSpeakingTitle => 'تحدّث';

  @override
  String get compVoiceSpeakingCaption => 'يظهر الرد هنا كترجمة نصية.';

  @override
  String get compVoiceInterrupt => 'المقاطعة والتحدث';

  @override
  String get compVoiceMutedTitle => 'الميكروفون مكتوم';

  @override
  String get compVoiceMutedCaption =>
      'صوتك لا يصل إلى الرفيق. يمكن إلغاء الكتم بلمس الميكروفون.';

  @override
  String get compVoiceUnmute => 'إلغاء كتم الميكروفون';

  @override
  String get compVoiceErrorTitle => 'لم ألتقط ذلك';

  @override
  String get compVoiceErrorCaption => 'حدثت مشكلة في الصوت. لم يضع شيء.';

  @override
  String get compVoiceTryAgain => 'المحاولة مجددًا';

  @override
  String get compVoiceDisconnectedTitle => 'انقطع الاتصال';

  @override
  String get compVoiceDisconnectedCaption =>
      'محادثتك حتى الآن محفوظة. يمكنك إعادة الاتصال أو المتابعة كتابةً.';

  @override
  String get compVoiceReconnect => 'إعادة الاتصال';

  @override
  String get compVoiceModeIdle => 'انتظار';

  @override
  String get compVoiceModeListening => 'استماع';

  @override
  String get compVoiceModeProcessing => 'معالجة';

  @override
  String get compVoiceModeSpeaking => 'تحدّث';

  @override
  String get compVoiceModeMuted => 'مكتوم';

  @override
  String get compVoiceModeError => 'خطأ';

  @override
  String get compVoiceModeDisconnected => 'انقطع الاتصال';

  @override
  String get compVoiceTextOnlyNotice =>
      'الكلام غير مفعّل بعد. يمكنك كتابة كلامك في الأسفل، ويظهر الرد كترجمة نصية.';

  @override
  String get compVoiceGreeting =>
      'مرحبًا. يمكنك إخباري بما يدور في ذهنك متى شئت.';

  @override
  String get compVoiceNeedsConsent =>
      'يلزم إذنك أولًا لاستخدام AI. يمكن السماح بذلك عبر «الكتابة بدلًا من ذلك».';

  @override
  String get compVoiceNothingLost =>
      'لم يضع شيء. يُرجى المحاولة مجددًا بعد قليل.';

  @override
  String get compSourceSheetTitle => 'المصدر';

  @override
  String get compExplainsTitle => 'الرفيق للشرح، لا للتشخيص';

  @override
  String get compExplainsBody =>
      'الإجابات مستمدة من مصادر معتمدة ومكتوبة بواسطة AI. التشخيص أو التوصية بالعلاج لا يكون إلا من مختص مؤهل.';

  @override
  String get compUrgentHelp => 'مساعدة عاجلة';

  @override
  String compUrgentBody(String crisisLine) {
    return 'إذا شعرت بعدم الأمان أو كنت في أزمة، فلا داعي للانتظار. يُرجى التواصل مع خدمات الطوارئ المحلية، أو الاتصال بـ $crisisLine. يردّون ليلًا ونهارًا، مجانًا وبسرية.';
  }

  @override
  String get compUrgentAiNote =>
      'الرفيق AI، ولا يمكن من خلاله إرسال المساعدة إليك.';

  @override
  String get compOpenHelpNow => 'فتح «مساعدة فورية»';

  @override
  String get compTalkToProfessional => 'التحدث إلى مختص';

  @override
  String get compMenuTitle => 'المحادثات والخصوصية';

  @override
  String get compPrivateConversation => 'محادثة خاصة';

  @override
  String get compPrivateOn =>
      'مفعّلة: لا تُحفظ هذه المحادثة ولا يُحتفظ بأي ملخص.';

  @override
  String get compPrivateOff => 'متوقفة: تُحفظ في سجلك، ولا يراها أحد غيرك.';

  @override
  String get compConversationHistory => 'سجل المحادثات';

  @override
  String get compNewConversation => 'محادثة جديدة';

  @override
  String get compEndSummarise => 'الإنهاء والتلخيص';

  @override
  String get compShownOnceDiscarded => 'يُعرض مرة واحدة ثم يُحذف';

  @override
  String get compDeleteThisConversation => 'حذف هذه المحادثة';

  @override
  String get compConversationDeleted => 'تم حذف المحادثة';

  @override
  String get compDeleteAllTitle => 'حذف كل المحادثات؟';

  @override
  String get compDeleteOneTitle => 'حذف هذه المحادثة؟';

  @override
  String get compDeleteAllBody =>
      'تُزال كل المحادثات والملخصات من حسابك فورًا. لا يمكن التراجع عن ذلك.';

  @override
  String get compDeleteOneBody =>
      'تُزال الرسائل وأي ملخص من حسابك فورًا. لا يمكن التراجع عن ذلك.';

  @override
  String get compDeleteAll => 'حذف الكل';

  @override
  String get compDelete => 'حذف';

  @override
  String get compStopSharing => 'إيقاف مشاركة الملخص';

  @override
  String compShareWith(String name) {
    return 'مشاركة الملخص مع $name';
  }

  @override
  String get compYourProfessional => 'المختص الخاص بك';

  @override
  String get compSharedSubtitle => 'يمكن للمختص رؤية هذا الملخص، وليس الرسائل.';

  @override
  String get compShareSubtitle => 'يُشارك الملخص فقط، وليس الرسائل أبدًا.';

  @override
  String get compShareNeedsSummary =>
      'لا يمكن مشاركة إلا ملخص محفوظ. يُرجى إنهاء المحادثة وتلخيصها أولًا.';

  @override
  String get compSharingStopped => 'تم إيقاف المشاركة';

  @override
  String get compSummaryShared => 'تمت مشاركة الملخص';

  @override
  String get compDeleteConversation => 'حذف المحادثة';

  @override
  String get compPreviewStateTitle => 'معاينة حالة الرفيق';

  @override
  String get compPrevIntro => 'مقدمة';

  @override
  String get compPrevStreaming => 'رد يتدفق';

  @override
  String get compPrevStreamingDesc => 'نقاط الكتابة، ثم تصل الكلمات';

  @override
  String get compPrevFailed => 'فشل الرد';

  @override
  String get compPrevFailedDesc =>
      'عدم اتصال أو خطأ من المزوّد، مع إعادة المحاولة';

  @override
  String get compPrevSafety => 'شاشة السلامة';

  @override
  String get compPrevSafetyDesc => 'تظهر عندما تثير رسالة قلقًا يتعلق بالسلامة';

  @override
  String get compPrevNewDesc => 'محادثة فارغة مع اقتراحات للبدء';

  @override
  String get compPrevPrivateDesc => 'لا تُحفظ في السجل';

  @override
  String get compPrevTopics => 'مواضيع مقترحة';

  @override
  String get compPrevReflectDesc => '4 أسئلة';

  @override
  String get compPrevSummaryDesc => 'ملخص، ونشاط، وإحالة';

  @override
  String get compClose => 'إغلاق';

  @override
  String get compOrbIntroLabel => 'كرة الرفيق';

  @override
  String get compIntroTitle => 'تعرّف على رفيقك';

  @override
  String get compIntroBody =>
      'مساحة للتفكير بصوت عالٍ مع AI: استماع، وعكسٌ لما يُقال، واقتراح خطوات تالية صغيرة.';

  @override
  String get compDiscAiLead => 'AI، لا مختص سريري.';

  @override
  String get compDiscAiBody =>
      'لا تشخيص، ولا وصف أدوية، ولا تغيير لخطة رعاية وضعها المختص الخاص بك.';

  @override
  String get compDiscPrivateLead => 'المحادثات خاصة بك.';

  @override
  String get compDiscPrivateBody => 'يمكنك حذف أي منها، أو كلها، متى شئت.';

  @override
  String get compDiscUrgentLead => 'إذا بدت الأمور عاجلة،';

  @override
  String get compDiscUrgentBody =>
      'فسيتم إرشادك إلى أشخاص يمكنهم المساعدة فورًا.';

  @override
  String get compStartTalking => 'بدء الحديث';

  @override
  String get compUseVoice => 'استخدام الصوت بدلًا من ذلك';

  @override
  String get compIntroConsent =>
      'البدء يعني سماحك لـ AI بمعالجة كتاباتك وكلامك. يمكنك إيقاف ذلك من «الخصوصية» في أي وقت.';

  @override
  String get compStartConversation => 'بدء محادثة';

  @override
  String get compWhatsOnMind => 'ما الذي يدور في ذهنك؟';

  @override
  String get compFollowGuide => 'أو اتباع دليل';

  @override
  String get compGuidedReflection => 'تأمل ذاتي موجَّه';

  @override
  String get compReflectMeta => '4 أسئلة · 5 دقائق';

  @override
  String get compMoodCheckIn => 'تسجيل المزاج';

  @override
  String get compOneMin => 'دقيقة واحدة';

  @override
  String get compMoodQuestion => 'كيف هو شعورك الآن؟';

  @override
  String get compMoodWordsQuestion => 'هل من كلمات تعبّر عن ذلك؟';

  @override
  String get compMoodNoteLabel => 'إضافة ملاحظة، إن أردت';

  @override
  String get compMoodNoteHint => 'ما السبب وراء ذلك؟';

  @override
  String get compMoodNoteHelper => 'لا أحد غيرك يرى هذا.';

  @override
  String get compSaveCheckIn => 'حفظ تسجيل الحالة';

  @override
  String compMoodMessage(String mood) {
    return 'تسجيل المزاج: $mood.';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return 'تسجيل المزاج: $mood. كلمات تعبّر عنه: $words.';
  }

  @override
  String get compCheckInSaved => 'تم حفظ تسجيل الحالة';

  @override
  String compReflectProgress(int current, int total) {
    return 'تأمل ذاتي موجَّه · $current من $total';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return 'السؤال $current من $total';
  }

  @override
  String get compFinish => 'إنهاء';

  @override
  String get compCompanion => 'الرفيق';

  @override
  String get compReflectNote => 'جملة واحدة تكفي. لا توجد إجابة صحيحة.';

  @override
  String get compReflectHint => 'بالقدر الذي يناسبك، كثيرًا أو قليلًا';

  @override
  String get compSayItInstead => 'قوله بالصوت بدلًا من ذلك';

  @override
  String get compSkipThis => 'تخطي هذا السؤال';

  @override
  String get compFinishReflection => 'إنهاء التأمل الذاتي';

  @override
  String get compNextPrompt => 'السؤال التالي';

  @override
  String get compSummaryPrivateBody => 'يُعرض هذا الملخص مرة واحدة ولا يُحفظ.';

  @override
  String get compSummaryWriting =>
      'نكتب ملخصًا قصيرًا. يعمل AI على خادم Mettafy الخاص، لذا قد يستغرق ذلك حتى دقيقة.';

  @override
  String get compSummaryErrorTitle => 'تعذّرت كتابة الملخص';

  @override
  String get compNothingToSummarise => 'لا شيء لتلخيصه بعد';

  @override
  String get compNothingToSummariseBody =>
      'يمكنك قول القليل للرفيق أولًا، ثم العودة إلى هنا.';

  @override
  String get compBackToConversation => 'العودة إلى المحادثة';

  @override
  String get compThisConversation => 'هذه المحادثة';

  @override
  String get compRecommendedNext => 'المقترح التالي';

  @override
  String compActivityLine(String title, int minutes) {
    return '$title · $minutes دقيقة';
  }

  @override
  String compActivityLineReason(String title, int minutes, String reason) {
    return '$title · $minutes دقيقة · $reason';
  }

  @override
  String compMinutes(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String compMinutesReason(int minutes, String reason) {
    return '$minutes دقيقة · $reason';
  }

  @override
  String compActivitySuggested(int minutes) {
    return '$minutes دقيقة · باقتراح من رفيقك';
  }

  @override
  String get compTalkPersonTitle => 'هل قد يساعد التحدث إلى إنسان؟';

  @override
  String get compTalkPersonBody =>
      'إذا ظل هذا يتكرر، فيمكن لأخصائي نفسي أو مرشد العمل عليه معك. ولا يمكن الاستعاضة عن ذلك بالرفيق.';

  @override
  String get compSeeProfessionals => 'عرض المختصين';

  @override
  String compSummaryLabelAi(String label) {
    return '$label. مكتوب بواسطة AI استنادًا إلى هذه المحادثة.';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label. كُتب من قالب ثابت لعدم توفر AI.';
  }

  @override
  String compLabelSentence(String label) {
    return '$label.';
  }

  @override
  String get compSummariesDisclaimer =>
      'الملخصات مكتوبة بواسطة AI. وهي ليست تقييمًا سريريًا.';

  @override
  String get compSessionSummary => 'ملخص الجلسة';

  @override
  String get compAutomaticSummary => 'ملخص تلقائي';

  @override
  String get compAiSummary => 'ملخص AI';

  @override
  String get compSaveToInsights => 'الحفظ في الرؤى';

  @override
  String get compDone => 'تم';

  @override
  String get compSavedToInsights => 'تم الحفظ في الرؤى';

  @override
  String compIdentitySemantics(String title) {
    return '$title. AI، لا مختص سريري.';
  }

  @override
  String get compOrbLabel => 'كرة الرفيق';

  @override
  String get compPrivateAiNotClinician => 'خاص · AI · لا مختص سريري';

  @override
  String get compAiNotClinician => 'AI · لا مختص سريري';

  @override
  String get compSources => 'المصادر';

  @override
  String compSourceSemantics(String label) {
    return 'المصدر: $label. يفتح التفاصيل';
  }

  @override
  String get compNeedHelpTitle => 'بحاجة إلى مساعدة الآن؟';

  @override
  String compNeedHelpBody(String crisisLine) {
    return 'إذا شعرت بعدم الأمان أو كنت في أزمة، فيُرجى التواصل مع خدمات الطوارئ المحلية أو $crisisLine. يردّون ليلًا ونهارًا.';
  }

  @override
  String get compSafetyQuestion => 'هل أنت في أمان الآن؟';

  @override
  String compSafetyBody(String crisisLine) {
    return 'لا يلزمك التعامل مع هذا وحدك. يمكن لشخص مدرَّب التحدث معك الآن، مجانًا وبسرية: $crisisLine.';
  }

  @override
  String get compGetHelpNow => 'الحصول على مساعدة الآن';

  @override
  String get compFindProfessional => 'البحث عن مختص';

  @override
  String get compSafeForNow => 'أنا في أمان حاليًا';

  @override
  String get compPrivateNotSaved => 'محادثة خاصة · لا تُحفظ في السجل';

  @override
  String compPrivateToYou(String when) {
    return 'خاص بك · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day، $time';
  }

  @override
  String get compThinking => 'جارٍ التفكير';

  @override
  String get compAiRestingTitle => 'AI في استراحة الآن';

  @override
  String get compAiRestingBody =>
      'كان ذلك ردًا ثابتًا، وليس من AI. رسالتك محفوظة. يُرجى المحاولة مجددًا بعد دقيقة أو دقيقتين.';

  @override
  String get compCouldNotReplyTitle => 'تعذّر على الرفيق الرد';

  @override
  String get compCouldNotReplyBody =>
      'رسالتك محفوظة. يُرجى المحاولة مجددًا، أو العودة لاحقًا.';

  @override
  String get compRetry => 'إعادة المحاولة';

  @override
  String get compEmptyBody =>
      'يمكنك الكتابة أو استخدام الصوت. واختيار نقطة بداية من الأسفل إن كان ذلك يساعد.';

  @override
  String get compSafetyFirst => 'السلامة أولًا';

  @override
  String get compFixedReply => 'رد ثابت · لعدم توفر AI';

  @override
  String get compYouSaid => 'قلت';

  @override
  String get compCompanionSaid => 'ردّ الرفيق';

  @override
  String get compConsentTitle => 'السماح لـ AI بقراءة رسائلك؟';

  @override
  String get compConsentBody =>
      'يلزم إذنك لمعالجة كتاباتك في الرفيق باستخدام AI. تتم المعالجة على خادم Mettafy الخاص، ولا تُستخدم أبدًا للتشخيص، ويمكنك إيقافها من «الخصوصية» في أي وقت.';

  @override
  String get compSaving => 'جارٍ الحفظ…';

  @override
  String get compAllowContinue => 'السماح والمتابعة';

  @override
  String get compHelpNow => 'مساعدة فورية';

  @override
  String get compMessageField => 'رسالة إلى رفيقك';

  @override
  String get compSwitchToVoice => 'التبديل إلى الصوت';

  @override
  String get compShowWholeReply => 'عرض الرد كاملًا';

  @override
  String get compSend => 'إرسال';

  @override
  String get compHistoryPrivacy =>
      'لا أحد غيرك يرى هذه المحادثات. لا يرى المختصون محادثة إلا إذا اخترت مشاركة ملخصها.';

  @override
  String get compConvoActions => 'حذف هذه المحادثة أو مشاركتها';

  @override
  String get compNoConversations => 'لا محادثات';

  @override
  String get compNoConversationsBody =>
      'تظهر هنا المحادثات المحفوظة. المحادثات الخاصة لا تُحفظ أبدًا.';

  @override
  String get compAllDeleted => 'تم حذف كل المحادثات';

  @override
  String get compDeleteAllConversations => 'حذف كل المحادثات';

  @override
  String get compNotSummarised => 'لم تُلخَّص بعد';

  @override
  String get compNotSummarisedBody =>
      'لإضافة ملخص قصير، يمكنك فتح المحادثة واختيار «الإنهاء والتلخيص».';

  @override
  String get compContinueConversation => 'متابعة المحادثة';

  @override
  String get compHistoryLoadError => 'تعذّر تحميل محادثاتك';

  @override
  String get compCheckConnection => 'يُرجى التحقق من الاتصال والمحاولة مجددًا.';

  @override
  String get compConversations => 'المحادثات';

  @override
  String get compHistorySubtitle =>
      'ملخصات لما تحدثت عنه. يمكنك حذف أي منها متى شئت.';

  @override
  String get compBackToChat => 'العودة إلى المحادثة';

  @override
  String get compVoicePreviewTitle => 'معاينة وضع الصوت';

  @override
  String get compPreviewVoiceModes => 'معاينة أوضاع الصوت';

  @override
  String get compMinimiseVoice => 'تصغير الصوت';

  @override
  String get compVoiceSemantics => 'الصوت. AI، لا مختص سريري.';

  @override
  String get compVoice => 'الصوت';

  @override
  String get compCaptionsOn => 'الترجمة النصية مفعّلة';

  @override
  String get compCaptionsOff => 'الترجمة النصية متوقفة';

  @override
  String compQuoteLive(String caption) {
    return '«$caption…»';
  }

  @override
  String compQuote(String caption) {
    return '«$caption»';
  }

  @override
  String compVoiceGetHelp(String crisisLine) {
    return 'الحصول على مساعدة الآن · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => 'الكتابة بدلًا من ذلك';

  @override
  String get compEndVoice => 'إنهاء المحادثة الصوتية';

  @override
  String get compTranscript => 'النص المكتوب';

  @override
  String get compTranscriptNote => 'محفوظ مع هذه المحادثة. لا يُحتفظ بالصوت.';

  @override
  String get compYou => 'أنت';

  @override
  String get compTypeWhatYouWouldSay => 'كتابة كلامك';

  @override
  String get compBackToHome => 'العودة إلى الرئيسية';

  @override
  String get compAiCompanion => 'رفيق AI';

  @override
  String get compPreviewStates => 'معاينة حالات الرفيق';

  @override
  String get compAnAiNotClinician => 'AI، لا مختص سريري';

  @override
  String get compPanelBody =>
      'استماع واقتراح خطوات تالية صغيرة. لا تشخيص، ولا وصف أدوية، ولا تغيير لخطة رعايتك. تعرض الإجابات مصادرها.';

  @override
  String get compGuides => 'الأدلة';

  @override
  String get compSummaryOfConversation => 'ملخص AI لهذه المحادثة';

  @override
  String get compSuggestedForYou => 'مقترح لك';

  @override
  String get compPrivacy => 'الخصوصية';

  @override
  String get compPrivateShort => 'لا تُحفظ في السجل، ولا يُحتفظ بملخص.';

  @override
  String get compWellbeingDisclaimer =>
      'Mettafy يدعم العافية. ولا يقدّم تشخيصًا.';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => 'اللغات الهندية';

  @override
  String get languageGlobalGroup => 'لغات أخرى';

  @override
  String get languageCrisisTitle => 'معلومات الأزمات تبقى محلية';

  @override
  String languageCrisisBody(String crisisLine) {
    return 'تعرض «مساعدة فورية» دائمًا $crisisLine وخدمات الطوارئ في الهند، أيًّا كانت اللغة المختارة.';
  }

  @override
  String get languageAiTitle => 'الرفيق بلغتك';

  @override
  String get languageAiNote =>
      'ردود الرفيق باللغة المختارة. قد تكون بعض الإجابات أبسط مما هي بالإنجليزية بينما نعمل على التحسين.';

  @override
  String get languageSaveFailed =>
      'تم التغيير على هذا الجهاز. لم نتمكن من حفظه في حسابك، وسنحاول مجددًا في المرة القادمة.';

  @override
  String engageWelcomeDay(int day, int total) {
    return 'اليوم $day من $total';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return 'اكتمل $done من $total';
  }

  @override
  String get engageMilestoneThanks => 'شكرًا لك';

  @override
  String get engageRecapSee => 'عرض رؤاك';

  @override
  String get engageProgrammes => 'البرامج';

  @override
  String get engageProgrammesIntro =>
      'بضع دقائق يوميًا لعدد محدد من الأيام. تقدّم بالسرعة التي تناسبك: كل يوم ينتظرك حتى تكون مستعدًا.';

  @override
  String get engageProgrammesExploreBody =>
      'أيام موجَّهة للنوم والهدوء والتعامل مع التوتر.';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return 'الأيام: $days · $minutes دقيقة يوميًا';
  }

  @override
  String get engageWhyCheck => 'مقترح بناءً على فحص الرفاهية الأخير';

  @override
  String get engageWhyGoal => 'يناسب هدفًا اخترته';

  @override
  String get engageDraft => 'مسودة · قيد المراجعة السريرية';

  @override
  String get engageStart => 'ابدأ البرنامج';

  @override
  String get engageContinue => 'متابعة';

  @override
  String engageProgress(int done, int total) {
    return 'الأيام: $done من $total';
  }

  @override
  String engageDay(int n) {
    return 'اليوم $n';
  }

  @override
  String get engageDayOpens => 'يُفتح بعد اليوم السابق';

  @override
  String get engageOpenPractice => 'افتح التمرين';

  @override
  String get engageReflectOn => 'للتأمل';

  @override
  String engageMarkDone(int n) {
    return 'تحديد اليوم $n كمكتمل';
  }

  @override
  String engageDayDone(int n) {
    return 'اكتمل اليوم $n.';
  }

  @override
  String get engageFinished => 'انتهى البرنامج. احتفظ بما أفادك.';

  @override
  String get engageStartAgain => 'ابدأ من جديد';

  @override
  String get engageLeave => 'إيقاف هذا البرنامج';

  @override
  String engageLeaveTitle(String title) {
    return 'إيقاف $title؟';
  }

  @override
  String get engageLeaveBody => 'إذا بدأته مجددًا لاحقًا، فسيبدأ من اليوم 1.';

  @override
  String get engageLeaveYes => 'إيقاف';

  @override
  String engageSwitchTitle(String title) {
    return 'بدء $title؟';
  }

  @override
  String engageSwitchBody(String current) {
    return 'سيؤدي هذا إلى إيقاف $current. برنامج واحد في كل مرة يُبقي الأمر خفيفًا.';
  }

  @override
  String get engageSwitchYes => 'ابدأ هذا';

  @override
  String get engageTodayInProgramme => 'اليوم في برنامجك';

  @override
  String engageTry(String title) {
    return 'جرّب $title';
  }

  @override
  String get engageNotNow => 'ليس الآن';

  @override
  String get engageNoProgrammes => 'لا توجد برامج بعد';

  @override
  String get engageNoProgrammesBody =>
      'ستظهر البرامج الجديدة هنا بعد مراجعتها.';

  @override
  String homeGoodMorning(String name) {
    return 'صباح الخير، $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'مساء الخير، $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'مساء الخير، $name';
  }

  @override
  String homeWelcomeName(String name) {
    return 'أهلًا بك، $name';
  }

  @override
  String get homeGoodMorningPlain => 'صباح الخير';

  @override
  String get homeGoodAfternoonPlain => 'مساء الخير';

  @override
  String get homeGoodEveningPlain => 'مساء الخير';

  @override
  String get homeWelcomePlain => 'أهلًا بك';

  @override
  String get homeNotifications => 'الإشعارات';

  @override
  String get homeYourProfile => 'ملفك الشخصي';

  @override
  String get homeWebSubtitleNew =>
      'خطوات صغيرة تجعل Mettafy خاصًا بك. والترتيب كما يناسبك.';

  @override
  String get homeWebSubtitle => 'بقي نشاط واحد اليوم، واستشارة الخميس مؤكدة.';

  @override
  String get homeDailyCheckIn => 'تسجيل الحالة اليومي';

  @override
  String get homeContinueRoutine => 'متابعة الروتين';

  @override
  String get homePreviewStates => 'معاينة حالات الرئيسية';

  @override
  String get homePreviewState => 'معاينة حالة الرئيسية';

  @override
  String get homeNotDiagnoseFooter =>
      'Mettafy يدعم العافية. ولا يقدّم تشخيصًا.';

  @override
  String get homeSignInToContinue => 'تسجيل الدخول للمتابعة';

  @override
  String get homeLeadNewUser => 'مستخدم جديد';

  @override
  String get homeLeadReturning => 'مستخدم عائد';

  @override
  String get homeLeadIncomplete => 'تقييم غير مكتمل';

  @override
  String get homeLeadCompleted => 'تقييم مكتمل';

  @override
  String get homeLeadAppointment => 'موعد قادم';

  @override
  String get homeLeadInactive => 'لا نشاط حديث';

  @override
  String get homeLeadReview => 'يُنصح بمراجعة مختص';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return '$count من $total تسجيلات للحالة هذا الأسبوع';
  }

  @override
  String get homeOverviewEyebrowWide => 'نظرة على العافية · هذا الأسبوع';

  @override
  String get homeThisWeek => 'هذا الأسبوع';

  @override
  String get homeHeroTitle => 'أمسيات أكثر هدوءًا';

  @override
  String homeHeroBodyWide(int count, int days) {
    return 'سجّلت حالتك في $count من آخر $days أيام، والاسترخاء صار يأخذ منك وقتًا أقل مما كان قبل أسبوعين.';
  }

  @override
  String homeHeroBody(int count, int days) {
    return 'سجّلت حالتك في $count من آخر $days أيام، والاسترخاء صار يأخذ منك وقتًا أقل.';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$count من $total';
  }

  @override
  String get homeStatCheckIns => 'تسجيلات الحالة';

  @override
  String homeMinutes(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get homeStatPractice => 'التمرين';

  @override
  String get homeStatAverageSleep => 'متوسط النوم';

  @override
  String get homeSeeInsights => 'عرض الرؤى';

  @override
  String get homeFirstStepsTitle => 'ثلاث خطوات صغيرة ليصبح هذا خاصًا بك';

  @override
  String get homeFirstStepsBody => 'بأي ترتيب، أو يمكنك العودة لاحقًا.';

  @override
  String get homeFirstStepAccount => 'إنشاء حسابك';

  @override
  String get homeFirstStepCheck => 'إجراء فحص العافية';

  @override
  String get homeFirstStepBreathing => 'تجربة إعادة ضبط التنفس';

  @override
  String homeStepsDone(int done, int total) {
    return 'اكتملت $done من $total خطوات';
  }

  @override
  String get homeResumeCheckTitle => 'استكمال فحص العافية';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return 'تمت الإجابة عن $answered من $total · بقي نحو $minutes دقيقة';
  }

  @override
  String homeAnswered(int answered, int total) {
    return 'تمت الإجابة عن $answered من $total';
  }

  @override
  String get homeResumeCheckSaved => 'إجاباتك حتى الآن محفوظة في حسابك.';

  @override
  String get homeResume => 'استئناف';

  @override
  String get homeResultReadyTitle => 'نتيجة فحص العافية جاهزة';

  @override
  String get homeCompletedToday => 'اكتمل اليوم';

  @override
  String get homeResultReadyBody =>
      'معظم الجوانب ضمن النطاق المعتاد. النوم هو الجانب الذي يستحق بعض الاهتمام.';

  @override
  String get homeScreeningNotDiagnosis => 'نتيجة فحص أولي، وليست تشخيصًا.';

  @override
  String get homeViewResults => 'عرض النتائج';

  @override
  String get homeNoCatchUpTitle => 'لا داعي للّحاق بما فات';

  @override
  String get homeNoCatchUpBody =>
      'مرّ بعض الوقت، ولا بأس في ذلك. لم يضع شيء. البداية بدقيقة واحدة فقط.';

  @override
  String get homeOneMinuteReset => 'استراحة دقيقة واحدة';

  @override
  String get homeLighterPlan => 'خطة أخف';

  @override
  String get homeLighterPlanToast => 'اقتصر اليوم على نشاط قصير واحد';

  @override
  String get homeReviewTitle => 'قد يفيدك رأي مختص';

  @override
  String get homeReviewBody =>
      'يشير فحصك الأخير إلى أنه قد يكون من المفيد التحدث مع مختص مؤهل. هذا اقتراح، وليس تشخيصًا.';

  @override
  String get homeFindProfessional => 'البحث عن مختص';

  @override
  String get homeNotNow => 'ليس الآن';

  @override
  String get homeToday => 'اليوم';

  @override
  String get homeTomorrow => 'غدًا';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'خلال $days يوم',
      many: 'خلال $days يومًا',
      few: 'خلال $days أيام',
      two: 'خلال يومين',
      one: 'خلال يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return 'موعد · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return 'استشارة بالفيديو · $minutes دقيقة';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · فيديو، $minutes دقيقة';
  }

  @override
  String get homeDetails => 'التفاصيل';

  @override
  String get homeReschedule => 'تغيير الموعد';

  @override
  String get homeJoinOpens => 'يتاح الانضمام قبل البدء بـ 10 دقائق.';

  @override
  String get homeAppointmentsEyebrow => 'المواعيد';

  @override
  String get homeNothingBooked => 'لا حجوزات';

  @override
  String get homeNothingBookedBody =>
      'متى أردت التحدث مع أحد، يمكنك إيجاد وقت مناسب هنا.';

  @override
  String get homeMoodQuestion => 'كيف حالك الآن؟';

  @override
  String get homeTapToCheckIn => 'لمسة لتسجيل حالتك';

  @override
  String homeCheckInSavedMood(String mood) {
    return 'تم حفظ تسجيل الحالة · $mood';
  }

  @override
  String get homeAddDetail => 'إضافة تفاصيل';

  @override
  String get homeRoutineLoadError => 'لم يتم تحميل روتينك';

  @override
  String get homeDailyPlan => 'خطة الأنشطة اليومية';

  @override
  String get homeTodaysRoutine => 'روتين اليوم';

  @override
  String homeDoneCount(int done, int total) {
    return 'اكتمل $done من $total';
  }

  @override
  String get homeSeeAll => 'عرض الكل';

  @override
  String get homeNothingPlanned =>
      'لا شيء مخطط له اليوم. الراحة لها قيمتها أيضًا.';

  @override
  String homeRoutineMeta(String slot, int minutes) {
    return '$slot · $minutes دقيقة';
  }

  @override
  String homeRoutineMetaWeb(String slot, int minutes, String category) {
    return '$slot · $minutes دقيقة · $category';
  }

  @override
  String homeRoutineRowLabel(String title, String meta) {
    return '$title، $meta';
  }

  @override
  String homeRoutineSkipped(String meta) {
    return '$meta · تم التخطي';
  }

  @override
  String get homeReplaceOrSkip => 'استبدال أو تخطٍّ';

  @override
  String get homeNotTodayTitle => 'ليس اليوم؟';

  @override
  String get homeSwapShorter => 'استبداله بشيء أقصر';

  @override
  String get homeSwappedToast => 'تم الاستبدال بتمرين تهدئة لمدة 3 دقائق';

  @override
  String get homeSkipKeepWeek => 'التخطي لهذا اليوم';

  @override
  String get homeSkippedToast => 'تم التخطي. لا بأس في ذلك إطلاقًا.';

  @override
  String get homeTalkItThrough => 'التحدث عن الأمر';

  @override
  String get homeTalkPrompt => 'هل نتحدث عن الأمر؟';

  @override
  String get homeAiCompanion => 'رفيق AI';

  @override
  String get homeHumanSupport => 'دعم بشري';

  @override
  String get homeAiNotClinician => 'AI · لا مختص سريري';

  @override
  String get homeCompanionPrompt =>
      'أيًّا كان ما يشغل بالك، يمكنك التحدث عنه هنا بكلماتك الخاصة.';

  @override
  String get homeContinueConversation => 'متابعة المحادثة';

  @override
  String get homeTalkByVoice => 'التحدث بالصوت';

  @override
  String get homeMoodWeekFew =>
      'تسجيل حالتك في بضعة أيام أخرى سيُظهر شكل أسبوعك.';

  @override
  String get homeMoodWeekSteady => 'ثابت عبر الأيام التي سجّلت فيها حالتك.';

  @override
  String homeMoodWeekRange(String low, String high) {
    return 'الأدنى يوم $low، والأعلى يوم $high.';
  }

  @override
  String get homeMoodMonthFew =>
      'بضعة أسابيع أخرى من تسجيل الحالة ستُظهر اتجاهك.';

  @override
  String get homeMoodMonthUp =>
      'ميل لطيف نحو الأعلى خلال الأسابيع القليلة الماضية.';

  @override
  String get homeMoodMonthDown => 'أقل قليلًا مما كان قبل بضعة أسابيع.';

  @override
  String get homeMoodMonthSteady =>
      'ثابت إلى حد ما خلال الأسابيع القليلة الماضية.';

  @override
  String get homeMoodThisWeek => 'المزاج هذا الأسبوع';

  @override
  String get homeMoodThisMonth => 'المزاج هذا الشهر';

  @override
  String get homeRangeWeek => 'أسبوع';

  @override
  String get homeRangeMonth => 'شهر';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title. $summary';
  }

  @override
  String get homeAssessmentSummary => 'ملخص التقييم';

  @override
  String get homeMoodCheckTypical => 'فحص المزاج · النطاق المعتاد';

  @override
  String get homeTodayScreening => 'اليوم · فحص أولي، وليس تشخيصًا';

  @override
  String get homeResultTypicalLabel => 'النتيجة ضمن الجزء المعتاد من النطاق';

  @override
  String get homeWellbeingCheck => 'فحص العافية';

  @override
  String get homeSleepThisWeek => 'النوم هذا الأسبوع';

  @override
  String get homeSleep => 'النوم';

  @override
  String get homeAverage => 'في المتوسط';

  @override
  String homeSleepChartLabel(String average) {
    return 'النوم كل ليلة هذا الأسبوع، من تسجيلات حالتك. المتوسط $average.';
  }

  @override
  String homeSleepLongest(String day) {
    return 'الأطول يوم $day، بحسب إجاباتك في تسجيل الحالة.';
  }

  @override
  String get homeSleepEmpty =>
      'عند الإجابة عن سؤال النوم في تسجيل الحالة، تظهر لياليك هنا.';

  @override
  String get homeSupportTitle => 'الدعم، متى أردته';

  @override
  String get homeSupportBody =>
      'أطباء نفسيون وأخصائيون نفسيون ومرشدون لديهم وقت متاح هذا الأسبوع.';

  @override
  String get homeNeedHelpNow => 'بحاجة إلى مساعدة الآن؟';

  @override
  String homeContactEmergency(String crisisLine) {
    return 'يُرجى التواصل مع خدمات الطوارئ المحلية أو $crisisLine.';
  }

  @override
  String get homeEyebrow => 'الرئيسية';

  @override
  String get homeCheckInSubtitle =>
      'دقيقة لملاحظة حالك. المزاج وحده مطلوب، وكل ما عداه اختياري.';

  @override
  String get homeCancel => 'إلغاء';

  @override
  String get homeSaveCheckIn => 'حفظ تسجيل الحالة';

  @override
  String get homeScaleEnergyQuestion => 'كيف طاقتك؟';

  @override
  String get homeEnergyLow => 'منخفضة';

  @override
  String get homeEnergySteady => 'مستقرة';

  @override
  String get homeEnergyHigh => 'مرتفعة';

  @override
  String get homeScaleSleepQuestion => 'كيف كان نومك الليلة الماضية؟';

  @override
  String get homeSleepPoorly => 'سيئ';

  @override
  String get homeSleepLightly => 'خفيف';

  @override
  String get homeSleepOkay => 'لا بأس';

  @override
  String get homeSleepWell => 'جيد';

  @override
  String get homeScaleStressQuestion => 'ما مقدار التوتر الذي شعرت به اليوم؟';

  @override
  String get homeStressVeryLittle => 'قليل جدًا';

  @override
  String get homeStressSome => 'بعض الشيء';

  @override
  String get homeStressQuiteALot => 'كثير';

  @override
  String get homeChooseOne => 'اختيار واحد';

  @override
  String get homeOptional => 'اختياري';

  @override
  String get homeNoteLabel => 'هل من شيء يستحق التذكّر؟ (اختياري)';

  @override
  String get homeNoteHint => 'كلمة أو بضعة أسطر عن اليوم';

  @override
  String get homeNoteHelper => 'لا أحد غيرك يرى هذه الملاحظة.';

  @override
  String get homeCheckInPrivacy =>
      'يساعدك تسجيل الحالة على ملاحظة الأنماط مع الوقت. هو خاص بك وليس تشخيصًا. يمكنك تخطي أي شيء.';

  @override
  String get homeSupportSheetTitle => 'لا يلزمك مواجهة هذا وحدك';

  @override
  String get homeSupportSheetBody =>
      'تم حفظ تسجيل حالتك. ما كتبته يبدو صعبًا حقًا. إذا كانت أفكار إيذاء نفسك قد تدفعك إلى التصرف بناءً عليها، أو إذا كان وضعك غير آمن الآن، فيُرجى التحدث إلى أحد الآن.';

  @override
  String get homeCall => 'اتصال';

  @override
  String get homeMoreHelp => 'طرق أخرى للحصول على المساعدة الآن';

  @override
  String get homeBackToHome => 'العودة إلى الرئيسية';

  @override
  String get homeNotEmergency =>
      'Mettafy ليس خدمة طوارئ ولا يراقب تسجيلات الحالة.';

  @override
  String get homeConnectionError => 'يُرجى التحقق من الاتصال والمحاولة مجددًا.';

  @override
  String get homeMarkAllRead => 'تحديد الكل كمقروء';

  @override
  String get homeNotificationSettings => 'إعدادات الإشعارات';

  @override
  String get homeNotificationsNew => 'جديدة';

  @override
  String get homeNotificationsEarlier => 'سابقة';

  @override
  String get homeAllCaughtUpSentence => 'لا جديد لديك.';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إشعار جديد منذ آخر مرة نظرت فيها.',
      many: '$count إشعارًا جديدًا منذ آخر مرة نظرت فيها.',
      few: '$count إشعارات جديدة منذ آخر مرة نظرت فيها.',
      two: 'إشعاران جديدان منذ آخر مرة نظرت فيها.',
      one: 'إشعار جديد واحد منذ آخر مرة نظرت فيها.',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title. $body. $when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return 'غير مقروء. $title. $body. $when';
  }

  @override
  String get homeNotificationPrivacy =>
      'لا تعرض الإشعارات أبدًا النتائج أو أسماء المختصين أو نص المحادثات على شاشة القفل.';

  @override
  String get homeFilterAll => 'الكل';

  @override
  String get homeFilterUnread => 'غير مقروءة';

  @override
  String homeFilterUnreadCount(int count) {
    return 'غير مقروءة · $count';
  }

  @override
  String get homeAllCaughtUp => 'لا جديد لديك';

  @override
  String get homeAllCaughtUpBody => 'ستظهر التذكيرات والتحديثات الجديدة هنا.';

  @override
  String get homeNothingHereYet => 'لا شيء هنا بعد';

  @override
  String get homeNothingHereYetBody =>
      'ستظهر هنا التذكيرات وتحديثات المواعيد ومراجعتك الأسبوعية.';

  @override
  String get homeShowAll => 'عرض الكل';

  @override
  String get homeNotificationsLoadError => 'تعذّر تحميل إشعاراتك';

  @override
  String get homeJustNow => 'الآن';

  @override
  String homeMinutesAgo(int minutes) {
    return 'قبل $minutes دقيقة';
  }

  @override
  String homeHoursAgo(int hours) {
    return 'قبل $hours س';
  }

  @override
  String get homeYesterday => 'أمس';

  @override
  String get homeSkyNoteWaiting =>
      'ملاحظة كتبتها لنفسك ليلة أمس تنتظرك في الأسفل.';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقيقة',
      many: '$minutes دقيقة',
      few: '$minutes دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
    );
    return '$_temp0 من التمرين هذا الأسبوع. كل لحظة تُضاف.';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومين',
      one: 'يوم واحد',
    );
    return 'سجّلت حالتك هذا الأسبوع في $_temp0.';
  }

  @override
  String get homeSkyFresh => 'خطوة صغيرة واحدة تكفي اليوم.';

  @override
  String get homeSkyCaredToday => 'لقد خصّصت وقتًا لنفسك اليوم.';

  @override
  String get homeMoodReplyLow => 'شكرًا لإخباري. لنجعل اليوم بسيطًا ولطيفًا.';

  @override
  String get homeMoodReplyOkay =>
      'شكرًا على تسجيل حالتك. إليك شيئًا يمنحك بعض الثبات.';

  @override
  String get homeMoodReplyHigh => 'جميل. لنساعد هذا الشعور على أن يدوم.';

  @override
  String get homeSupportStripTitle => 'هل تودّ التحدث إلى أحد؟';

  @override
  String get homeSupportStripBody => 'الدعم المجاني والسري متاح في أي وقت.';

  @override
  String get homeSupportStripAction => 'الدعم';

  @override
  String get homeMomentEyebrow => 'لحظتك لهذا اليوم';

  @override
  String get homeMomentWhyLow =>
      'شيء صغير وهادئ، حين تبدو الأمور ثقيلة. لا يوجد صواب أو خطأ.';

  @override
  String get homeMomentWhyHigh =>
      'اللحظات الجميلة تدوم أكثر حين تتوقف لتلاحظها.';

  @override
  String get homeMomentDone => 'تمّ لليوم. وأي شيء إضافي هو مكسب.';

  @override
  String get homeMomentBegin => 'ابدأ';

  @override
  String get homeMomentOtherIdeas => 'أفكار أخرى';

  @override
  String get homeMomentFewerIdeas => 'أفكار أقل';

  @override
  String get homeMomentOrIfYouPrefer => 'أو، إن كنت تفضّل';

  @override
  String get homeMomentAllDone => 'اكتملت خطة اليوم. وأي شيء إضافي هو مكسب.';

  @override
  String get homeMomentExplore => 'استكشف التمارين';

  @override
  String get homeSkyTitle => 'سماؤك';

  @override
  String get homeSkyStay => 'النجوم تبقى. دائمًا.';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لحظة رعاية حتى الآن',
      many: '$count لحظة رعاية حتى الآن',
      few: '$count لحظات رعاية حتى الآن',
      two: 'لحظتا رعاية حتى الآن',
      one: 'لحظة رعاية واحدة حتى الآن',
      zero: 'نجمتك الأولى على بُعد لحظة واحدة',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return 'كل تمرين وكل تسجيل حالة يضيف نجمة. ستتشكّل كوكبة جديدة عندما يصل عدد النجوم إلى $next.';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نجمة',
      many: '$count نجمة',
      few: '$count نجوم',
      two: 'نجمتان',
      one: 'نجمة واحدة',
    );
    return '$_temp0، واحدة لكل لحظة رعاية';
  }

  @override
  String get homeFollowEyebrow => 'نكمل من حيث توقفنا';

  @override
  String get homeFollowBetter => 'أفضل مما توقعت';

  @override
  String get homeFollowStill => 'ما زال يشغل بالي';

  @override
  String get homeFollowTalk => 'لنتحدث عنه';

  @override
  String get homeFollowBetterReply =>
      'من الجميل أن الأمر كان أفضل مما خشيت. يستحق أن تتذكره في المرة القادمة.';

  @override
  String get homeFollowStillReply =>
      'لا بأس. وضعه جانبًا لبضع دقائق قد يساعد، أو يمكننا أن نتحدث عنه.';

  @override
  String get homePatternEyebrow => 'نمطك يتشكّل';

  @override
  String get homePatternBadge => 'ما يساعدك أكثر · قريبًا';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تسجيل آخر',
      many: '$count تسجيلًا آخر',
      few: '$count تسجيلات أخرى',
      two: 'تسجيلان آخران',
      one: 'تسجيل حالة واحد آخر',
    );
    return '$_temp0 وسيظهر نمطك الأول هنا، مثل أي تمرين يُحسّن أمسياتك.';
  }

  @override
  String get homePatternReadyTitle => 'نمطك الأول جاهز';

  @override
  String get homePatternReadyBody =>
      'اكتشف ما يُحسّن أيامك عادةً، من تسجيلات حالتك أنت.';

  @override
  String get homeThoughtEyebrow => 'فكرة اليوم';

  @override
  String get homeThoughtAnother => 'فكرة أخرى';

  @override
  String get homeThought1Head => 'سمِّه لتهدّئه.';

  @override
  String get homeThought1Body =>
      'التعبير عن الشعور بالكلمات قد يجعله يبدو أصغر قليلًا.';

  @override
  String get homeThought2Head => 'الراحة جزء من الطريق.';

  @override
  String get homeThought2Body => 'التوقف قليلًا الآن هو ما يجعلك تواصل لاحقًا.';

  @override
  String get homeThought3Head => 'أنفاسك معك دائمًا.';

  @override
  String get homeThought3Body => 'الزفير البطيء يساعد جسمك على الهدوء.';

  @override
  String get homeThought4Head => 'القليل له قيمة.';

  @override
  String get homeThought4Body => 'دقيقتان من اللطف تبقيان لطفًا.';

  @override
  String get homeThought5Head => 'المشاعر ضيوف.';

  @override
  String get homeThought5Body => 'تأتي، وتبقى قليلًا، ثم تمضي.';

  @override
  String get homeThought6Head => 'كن صديقًا لنفسك.';

  @override
  String get homeThought6Body =>
      'ماذا كنت ستقول لصديق مرّ بيوم مثل يومك؟ جرّب أن تقوله لنفسك.';

  @override
  String get homeThought7Head => 'لاحظ شيئًا جميلًا واحدًا.';

  @override
  String get homeThought7Body =>
      'لا يلزم أن يكون كبيرًا. كوب دافئ، كلمة طيبة، قطعة من السماء.';

  @override
  String get homeNoteEyebrowWrite => 'ملاحظة لنفسك في الغد';

  @override
  String get homeNoteEyebrowRead => 'ملاحظة من ليلة أمس';

  @override
  String get homeNotePrompt => 'اترك سطرًا لطيفًا للصباح';

  @override
  String get homeTomorrowNoteHint => 'تجاوزت اليوم. على مهلك.';

  @override
  String get homeNoteSave => 'احتفظ بها للغد';

  @override
  String get homeNoteSaved => 'تم الحفظ. ستكون بانتظارك حين تستيقظ.';

  @override
  String get homeNoteChange => 'اكتب ملاحظة جديدة';

  @override
  String homeNoteWritten(String time) {
    return 'كتبتها في $time';
  }

  @override
  String get homeNoteNotSaved => 'لم تُحفظ ملاحظتك. يُرجى المحاولة مرة أخرى.';

  @override
  String get homeRhythmTitle => 'متى تودّ تسجيل حالة لطيفًا؟';

  @override
  String get homeRhythmBody =>
      'فقط في الأوقات التي تختارها، ولا أكثر من مرتين في اليوم أبدًا. يمكنك تغيير ذلك في أي وقت من الإعدادات.';

  @override
  String get homeRhythmMornings => 'الصباح';

  @override
  String get homeRhythmEvenings => 'المساء';

  @override
  String get homeRhythmBoth => 'كلاهما';

  @override
  String get homeRhythmNotNow => 'ليس الآن';

  @override
  String get homeRhythmSaved =>
      'تم. يمكنك تغيير الأوقات في أي وقت من الإعدادات.';

  @override
  String get homeRhythmOff => 'بلا تذكيرات. Mettafy هنا متى فتحته.';

  @override
  String homeCompany(int count) {
    return '$count شخصًا أخذوا لحظة هدوء مع Mettafy خلال الساعة الماضية';
  }

  @override
  String get homeWeekMoodDays => 'المزاج في الأيام التي سجّلت فيها حالتك';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day: $mood';
  }

  @override
  String get homeWeekNoCheckIn => 'بلا تسجيل';

  @override
  String homeTomorrowEyebrow(String day) {
    return 'غدًا · $day';
  }

  @override
  String get homeTomorrowWaits => 'سيكون هنا متى كنت مستعدًا.';

  @override
  String get insRangeWeek => 'أسبوع';

  @override
  String get insRangeMonth => 'شهر';

  @override
  String get insRangeQuarter => '3 أشهر';

  @override
  String get insRangeWeekPhrase => 'هذا الأسبوع';

  @override
  String get insRangeMonthPhrase => 'الأسابيع الأربعة الماضية';

  @override
  String get insRangeQuarterPhrase => 'الأشهر الثلاثة الماضية';

  @override
  String insPeriod(String start, String end) {
    return 'من $start إلى $end';
  }

  @override
  String get insMetricMood => 'المزاج';

  @override
  String get insMetricSleep => 'النوم';

  @override
  String get insMetricStress => 'التوتر';

  @override
  String get insMetricEnergy => 'الطاقة';

  @override
  String get insMetricPractice => 'التمرين';

  @override
  String get insMetricCheckins => 'تسجيلات الحالة';

  @override
  String get insLegendMood => 'المزاج، بتقييمك الذاتي';

  @override
  String get insLegendSleep => 'النوم، بالساعات (تقديري)';

  @override
  String get insLegendStress => 'التوتر، بتقييمك الذاتي';

  @override
  String get insLegendEnergy => 'الطاقة، بتقييمك الذاتي';

  @override
  String get insLegendPractice => 'التمرين، بالدقائق';

  @override
  String get insLegendCheckins => 'تسجيلات الحالة';

  @override
  String insMinutes(int count) {
    return '$count دقيقة';
  }

  @override
  String get insCheckedIn => 'تم التسجيل';

  @override
  String get insNoCheckIn => 'لا تسجيل';

  @override
  String insDaysOfTotal(int count, int total) {
    return '$count من $total أيام';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$count من $total';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return '$hours س $minutes د';
  }

  @override
  String get insYouAddedNote => 'أضفت ملاحظة.';

  @override
  String get insUsualForming => 'نطاقك المعتاد لا يزال يتشكّل.';

  @override
  String insUsualClose(String value) {
    return 'قريب من معدلك المعتاد ($value).';
  }

  @override
  String insUsualLower(String value) {
    return 'أقل قليلًا من معدلك المعتاد ($value).';
  }

  @override
  String insUsualHigher(String value) {
    return 'أعلى قليلًا من معدلك المعتاد ($value).';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric: لا إدخالات في $range.';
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
    return '$metric خلال $range. الأدنى $low يوم $lowDay، والأعلى $high يوم $highDay. $baseline';
  }

  @override
  String insChartEvent(String day, String note) {
    return '$day، $note';
  }

  @override
  String insChartWithMarkers(String summary, String markers) {
    return '$summary أيام مميَّزة: $markers';
  }

  @override
  String get insSeeTrend => 'عرض الاتجاه';

  @override
  String get insFindProfessional => 'البحث عن مختص';

  @override
  String get insSignInToContinue => 'تسجيل الدخول للمتابعة';

  @override
  String get insStateReady => 'نظرة عامة مع بيانات';

  @override
  String get insStateLoading => 'جارٍ التحميل';

  @override
  String get insStateEmpty => 'فارغ · لا تسجيلات للحالة بعد';

  @override
  String get insStateInsufficient => 'بناء خط الأساس · أقل من 3 تسجيلات';

  @override
  String get insStateConsent => 'مطلوب الموافقة على الاتجاهات';

  @override
  String get insStateUpgrade => 'يتطلب Mettafy Pro · عرض 3 أشهر';

  @override
  String get insStateError => 'خطأ';

  @override
  String get insSectionMoodStress => 'المزاج والتوتر';

  @override
  String get insSectionMoodStressDesc =>
      'المتوسطات وعدد الأيام التي أضفت فيها ملاحظة (دون نص الملاحظة أبدًا)';

  @override
  String get insSectionSleep => 'النوم';

  @override
  String get insSectionSleepDesc =>
      'متوسط الساعات والليالي التي كانت أقل من معدلك المعتاد';

  @override
  String get insSectionPractice => 'التمرين والروتين';

  @override
  String get insSectionPracticeDesc => 'الجلسات والدقائق';

  @override
  String get insSectionCheckins => 'انتظام تسجيل الحالة';

  @override
  String get insSectionCheckinsDesc => 'عدد الأيام التي سجّلت فيها حالتك';

  @override
  String get insSectionNotes => 'ملاحظات تسجيل حالتك';

  @override
  String get insSectionNotesDesc =>
      'متوقف افتراضيًا. تبقى الملاحظات خاصة ما لم يتم تضمينها';

  @override
  String get insSectionScreenings => 'نتائج الفحوصات';

  @override
  String get insSectionScreeningsDesc =>
      'أحدث النتائج فقط. نتيجة فحص أولي، وليست تشخيصًا';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary مقارنةً بـ $metric: $reading';
  }

  @override
  String get insLegendUsualRange => 'نطاقك المعتاد';

  @override
  String get insLegendNoted => 'شيء دوّنته';

  @override
  String get insTableUsualForming => 'المعتاد لا يزال يتشكّل';

  @override
  String get insTableNearUsual => 'قريب من المعتاد';

  @override
  String get insTableAboveUsual => 'أعلى من المعتاد';

  @override
  String get insTableBelowUsual => 'أقل من المعتاد';

  @override
  String get insTableDay => 'اليوم';

  @override
  String get insTableDate => 'التاريخ';

  @override
  String get insTableCompared => 'مقارنةً بالمعتاد';

  @override
  String get insTableNoEntry => 'لا إدخال';

  @override
  String get insTableNotEstimated => 'غير مقدَّر';

  @override
  String get insTimeRange => 'النطاق الزمني';

  @override
  String get insCaptionWeek => 'هذا الأسبوع';

  @override
  String get insCaptionMonth => 'آخر 4 أسابيع';

  @override
  String get insCaptionQuarter => 'آخر 3 أشهر';

  @override
  String insOpenTrend(String metric) {
    return '$metric، فتح الاتجاه المفصّل';
  }

  @override
  String insCheckinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تسجيل للحالة',
      many: '$count تسجيلًا للحالة',
      few: '$count تسجيلات للحالة',
      two: 'تسجيلان للحالة',
      one: 'تسجيل واحد للحالة',
    );
    return '$_temp0';
  }

  @override
  String insTwoSentences(String first, String second) {
    return '$first $second';
  }

  @override
  String get insOutOfFive => 'من 5';

  @override
  String insUsualFormingProgress(String progress) {
    return 'النطاق المعتاد قيد التشكّل · $progress';
  }

  @override
  String get insHeatLess => 'أقل';

  @override
  String get insHeatMoreMinutes => 'دقائق أكثر';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return 'تمرين في $days من آخر $total يومًا';
  }

  @override
  String get insCheckinConsistency => 'انتظام تسجيل الحالة';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return 'تسجيل الحالة في $days من آخر $total يومًا';
  }

  @override
  String get insMissedDaysNote =>
      'لا بأس بالأيام الفائتة. تعتمد الاتجاهات على ما هو موجود ولا تملأ الفجوات بالتقديرات أبدًا.';

  @override
  String get insPersonalGoals => 'الأهداف الشخصية';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title: $caption';
  }

  @override
  String get insHowWorkedOut => 'كيف حُسب هذا';

  @override
  String get insHideHowWorkedOut => 'إخفاء طريقة الحساب';

  @override
  String get insFactUsed => 'ما استُخدم';

  @override
  String get insFactWhen => 'متى';

  @override
  String get insFactMayMean => 'ما قد يعنيه';

  @override
  String get insFactCannotTell => 'ما لا يمكنه إخبارك به';

  @override
  String get insNotNow => 'ليس الآن';

  @override
  String get insReviewPromptNote =>
      'اقتراح، وليس تشخيصًا. لا يُشارك شيء إلا إذا اخترت ذلك.';

  @override
  String get insInsufficientTitle => 'اقتربنا من رسم اتجاه';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تسجيل للحالة',
      many: '$count تسجيلًا للحالة',
      few: '$count تسجيلات للحالة',
      two: 'تسجيلان للحالة',
      one: 'تسجيل واحد للحالة',
      zero: 'لا تسجيلات للحالة',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تسجيل آخر',
      many: '$count تسجيلًا آخر',
      few: '$count تسجيلات أخرى',
      two: 'تسجيلان آخران',
      one: 'تسجيل واحد آخر',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return '$soFar حتى الآن. $more ونستطيع رسم خطك الأول دون تخمين.';
  }

  @override
  String get insCheckInNow => 'تسجيل الحالة الآن';

  @override
  String get insInsufficientNote => 'لا نملأ الفجوات بالتقديرات أبدًا.';

  @override
  String get insConsentTitle => 'تفعيل الاتجاهات والرؤى';

  @override
  String get insConsentBody =>
      'تقارن الرؤى تسجيلات حالتك وتمارينك بمعدلك المعتاد، وتشير إلى الأنماط. لا يُشارك شيء مع أي أحد.';

  @override
  String get insConsentCta => 'تفعيل الرؤى';

  @override
  String get insConsentNote => 'يمكنك إيقاف ذلك في أي وقت من إعدادات الخصوصية.';

  @override
  String get insErrorTitle => 'تعذّر تحميل رؤاك';

  @override
  String get insErrorBody => 'المشكلة من جهتنا أو في الاتصال. بياناتك في أمان.';

  @override
  String get insTryAgain => 'المحاولة مجددًا';

  @override
  String get insErrorNote =>
      'لا يزال لا يعمل؟ ستُضاف تسجيلات الحالة الجديدة فور عودتنا.';

  @override
  String get insEmptyTitle => 'اتجاهاتك تبدأ من هنا';

  @override
  String get insEmptyBody =>
      'بعد بضع تسجيلات للحالة، تمتلئ هذه الصفحة بأنماطك الخاصة: المزاج والنوم والتمرين.';

  @override
  String get insEmptyCta => 'أول تسجيل للحالة';

  @override
  String get insEmptyNote => 'يستغرق نحو عشر ثوانٍ.';

  @override
  String insCheckinsDone(int done, int total) {
    return 'اكتمل $done من $total تسجيلات';
  }

  @override
  String get insLoading => 'جارٍ تحميل رؤاك';

  @override
  String get insStatePickerTitle => 'معاينة حالة الرؤى';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first و$second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day: $note';
  }

  @override
  String get insCompareWith => 'مقارنة بـ';

  @override
  String get insUsualFormingTitle => 'نطاقك المعتاد لا يزال يتشكّل';

  @override
  String insUsualFormingBody(String metric) {
    return 'نحدده من تقييمات $metric على مدى 14 يومًا. حتى ذلك الحين يعرض الخط ما أدخلته فقط، ولا نجري أي مقارنات.';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return 'النطاق المعتاد: $progress';
  }

  @override
  String insDaysAWeek(String count) {
    return '$count يوم في الأسبوع';
  }

  @override
  String insPerWeek(String value) {
    return '$value في الأسبوع';
  }

  @override
  String get insComparedWithUsual => 'مقارنةً بمعدلك المعتاد';

  @override
  String get insYourUsual => 'معدلك المعتاد';

  @override
  String get insUsualExplained =>
      'معدلك المعتاد هو القيمة الوسطى لإدخالاتك خلال الأسابيع الأربعة السابقة لهذا الأسبوع.';

  @override
  String get insExplainShows => 'ما يُظهره هذا';

  @override
  String get insExplainNotShow => 'ما لا يُظهره';

  @override
  String get insExplainNext => 'ما يمكن فعله بعد ذلك';

  @override
  String get insThingsNoted => 'أشياء دوّنتها';

  @override
  String get insNothingNoted =>
      'لا ملاحظات في هذه الفترة. الأيام التي تضاف فيها ملاحظة إلى تسجيل الحالة تُميَّز هنا وعلى الرسم البياني، ويبقى نص الملاحظة خاصًا.';

  @override
  String get insKeepItGoing => 'الاستمرار على هذا المنوال';

  @override
  String get insRelatedActivities => 'أنشطة ذات صلة';

  @override
  String insActivityMeta(int minutes, String category) {
    return '$minutes دقيقة · $category';
  }

  @override
  String get insShareView => 'مشاركة هذا العرض مع مختص';

  @override
  String get insReportWeekly => 'التقرير الأسبوعي';

  @override
  String get insReportMonthly => 'التقرير الشهري';

  @override
  String get insReportQuarterly => 'ملخص الأشهر الثلاثة';

  @override
  String get insExportCopied =>
      'تم نسخ الملخص. تصدير PDF غير جاهز في هذا الإصدار بعد.';

  @override
  String get insQuarterlyUpgradeTitle =>
      'التقرير الربع سنوي متاح مع Mettafy Pro';

  @override
  String get insUseMonthlyReport => 'استخدام التقرير الشهري';

  @override
  String get insReportLoadFailed => 'تعذّر تحميل تقريرك';

  @override
  String get insCheckConnection => 'يُرجى التحقق من الاتصال والمحاولة مجددًا.';

  @override
  String get insReportLoading => 'جارٍ تحميل تقريرك';

  @override
  String get insStatCheckins => 'تسجيلات الحالة';

  @override
  String get insStatPractice => 'التمرين';

  @override
  String get insStatAvgSleep => 'متوسط النوم';

  @override
  String get insWentWell => 'ما سار بشكل جيد';

  @override
  String get insWorthNoticing => 'يستحق الانتباه';

  @override
  String get insSuggestionNextWeek => 'اقتراح للأسبوع القادم';

  @override
  String get insSuggestion => 'اقتراح';

  @override
  String get insUpdateRoutine => 'تحديث روتيني';

  @override
  String get insTryIt => 'التجربة';

  @override
  String get insReportFootnote =>
      'مبني على تسجيلات حالتك ونشاطك. ليس تقييمًا سريريًا. التقارير الأسبوعية والشهرية وتقارير الأشهر الثلاثة بالتنسيق نفسه.';

  @override
  String get insShareWithPro => 'المشاركة مع مختص';

  @override
  String get insShareIntro =>
      'القرار لك فيما يُضمَّن. لا يُرسل شيء قبل الموافقة أدناه، ويمكنك سحب الوصول لاحقًا.';

  @override
  String insSharedWith(String name) {
    return 'تمت المشاركة مع $name';
  }

  @override
  String get insSharedWithGeneric => 'تمت المشاركة مع المختص الخاص بك';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لن يرى سوى $count قسم اخترتها، للفترة $period.',
      many: 'لن يرى سوى $count قسمًا اخترتها، للفترة $period.',
      few: 'لن يرى سوى $count أقسام اخترتها، للفترة $period.',
      two: 'لن يرى سوى القسمين اللذين اخترتهما، للفترة $period.',
      one: 'لن يرى سوى القسم الواحد الذي اخترته، للفترة $period.',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => 'سحب الوصول';

  @override
  String get insWithdrawn => 'تم سحب الوصول. لم يعد الملخص مشاركًا.';

  @override
  String get insWhatToInclude => 'ما يُضمَّن';

  @override
  String get insSendTo => 'الإرسال إلى';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · فريق رعايتك';
  }

  @override
  String get insNobodyDownload => 'لا أحد، سأنزّله بنفسي';

  @override
  String get insKeepCopy => 'الاحتفاظ بنسخة شخصية';

  @override
  String get insPreviewWhatTheySee => 'معاينة ما سيراه';

  @override
  String get insPreview => 'معاينة';

  @override
  String get insChooseOneSection => 'يُرجى اختيار قسم واحد على الأقل للمتابعة.';

  @override
  String get insShareSummary => 'مشاركة الملخص';

  @override
  String get insExportPdf => 'تصدير PDF';

  @override
  String insConsentAgree(String name) {
    return 'أوافق على مشاركة هذا الملخص مع $name.';
  }

  @override
  String get insConsentDetail =>
      'لن يرى سوى الأقسام أعلاه. يمكنني سحب الوصول في أي وقت من إعدادات الخصوصية.';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => 'محدد';

  @override
  String get insNotChecked => 'غير محدد';

  @override
  String get insPreviewNotes =>
      'ملاحظات تسجيل حالتك من هذه الفترة، معروضة كاملة.';

  @override
  String get insPreviewScreenings =>
      'أحدث نتائج فحوصاتك. نتيجة فحص أولي، وليست تشخيصًا.';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return 'بيانات ذاتية مشاركة من $name بالموافقة. ليست تقييمًا سريريًا.';
  }

  @override
  String insNotIncluded(String sections) {
    return 'غير مضمَّن: $sections.';
  }

  @override
  String get insNotIncludedNothing => 'غير مضمَّن: لم يُستبعد شيء.';

  @override
  String get insTitle => 'الرؤى';

  @override
  String get insWhatWeNoticed => 'ما لاحظناه';

  @override
  String get insOverviewFootnote =>
      'مبني على تسجيلات حالتك ونشاطك. ليس تقييمًا سريريًا.';

  @override
  String get insViewAsChart => 'العرض كرسم بياني';

  @override
  String get insViewAsTable => 'العرض كجدول';

  @override
  String get insDownloadPdf => 'التنزيل بصيغة PDF';

  @override
  String get insWebSubtitle =>
      'أنماطك الخاصة، مقارنةً بمعدلك المعتاد. مبنية على تسجيلات حالتك ونشاطك.';

  @override
  String get insPreviewStates => 'معاينة حالات الرؤى';

  @override
  String get insStatCheckinDays => 'أيام تسجيل الحالة';

  @override
  String get insStatAverageSleep => 'متوسط النوم';

  @override
  String get insStatAverageMood => 'متوسط المزاج، من 5';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source. $period.';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period. يمكنك الاحتفاظ به لنفسك أو مشاركته مع أحد أعضاء فريق رعايتك.';
  }

  @override
  String get insDownloadPdfShort => 'تنزيل PDF';

  @override
  String get onbTagline => 'مزيد من الثبات، يومًا بعد يوم';

  @override
  String get onbSplashOpening => 'جارٍ فتح Mettafy';

  @override
  String onbStepOf(int step, int total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get onbBack => 'رجوع';

  @override
  String get onbSkip => 'تخطٍّ';

  @override
  String get onbContinue => 'متابعة';

  @override
  String get onbOptional => 'اختياري';

  @override
  String get onbDone => 'تم';

  @override
  String get onbWelcomeOrbLabel => 'رفيق Mettafy';

  @override
  String get onbWelcomeBody =>
      'رفيق لعقلك: تسجيل الحالة، والتمرين، والتواصل مع مختص متى أردت.';

  @override
  String get onbCreateAccount => 'إنشاء حسابك';

  @override
  String get onbHaveAccount => 'لديّ حساب بالفعل';

  @override
  String get onbWelcomeAdultsNote =>
      'للبالغين من عمر 18 عامًا فما فوق. يدعم Mettafy عافيتك ولا يحل محل الرعاية المتخصصة.';

  @override
  String get onbProSignInLink => 'دخول المختصين';

  @override
  String get onbAdminSignInLink => 'دخول المشرفين';

  @override
  String get onbWelcomeStoryTitle => 'رفيق ذكي للعافية النفسية اليومية';

  @override
  String get onbWelcomeStoryBody =>
      'فحص أولي وتمارين يومية ورعاية بشرية، في مكان واحد هادئ. على هاتفك أو جهازك اللوحي أو حاسوبك.';

  @override
  String get onbStoryTitle => 'بضعة أسئلة ليصبح التطبيق خاصًا بك';

  @override
  String get onbStoryBody =>
      'نحو خمس دقائق. يمكنك تخطي ما لا يناسبك من أسئلة، والإكمال لاحقًا على هاتفك.';

  @override
  String get onbStoryPointPrivate => 'إجاباتك خاصة بك';

  @override
  String get onbStoryPointScreening => 'الفحص الأولي يدعمك، ولا يشخّص أبدًا';

  @override
  String get onbStoryPointDevices => 'البداية هنا، والإكمال على أي جهاز';

  @override
  String get onbStoryPointTwoStep => 'تحقق بخطوتين عند كل تسجيل دخول';

  @override
  String get onbAccountEye => 'الحساب';

  @override
  String get onbAccountTitle => 'إنشاء حسابك';

  @override
  String get onbAccountBody =>
      'بريدك الإلكتروني هو وسيلة تسجيل الدخول واستعادة حسابك. لا يراه أحد غيرك.';

  @override
  String get onbAccountCta => 'إنشاء الحساب';

  @override
  String get onbAccountErrorTitle => 'تعذّر إنشاء حسابك';

  @override
  String get onbFirstNameLabel => 'الاسم الأول';

  @override
  String get onbFirstNameHint => 'بماذا نناديك؟';

  @override
  String get onbEmailLabel => 'البريد الإلكتروني';

  @override
  String get onbEmailHint => 'you@example.com';

  @override
  String get onbPasswordLabel => 'كلمة المرور';

  @override
  String get onbPasswordHint => 'اختيار كلمة مرور';

  @override
  String get onbPasswordHelper => '12 حرفًا على الأقل. عبارة قصيرة تفي بالغرض.';

  @override
  String get onbNameError => 'يُرجى إخبارنا بماذا نناديك';

  @override
  String get onbEmailRequired => 'يُرجى إدخال بريدك الإلكتروني';

  @override
  String get onbEmailInvalid =>
      'يُرجى التحقق من البريد الإلكتروني. يجب أن يكون بصيغة you@example.com';

  @override
  String get onbPasswordError =>
      'يُرجى استخدام 12 حرفًا على الأقل. عبارة قصيرة تفي بالغرض.';

  @override
  String get onbLoginEye => 'تسجيل الدخول';

  @override
  String get onbLoginTitle => 'أهلًا بعودتك';

  @override
  String get onbLoginBody => 'المتابعة من حيث توقفت.';

  @override
  String get onbLoginCta => 'تسجيل الدخول';

  @override
  String get onbLoginForgot => 'نسيت كلمة المرور؟';

  @override
  String get onbSignInStoryBody =>
      'المتابعة من حيث توقفت: روتينك، وتسجيلات حالتك، وكل ما حفظته.';

  @override
  String get onbSignInEmailInvalid => 'يُرجى التحقق من البريد الإلكتروني';

  @override
  String get onbPasswordRequired => 'يُرجى إدخال كلمة المرور';

  @override
  String get onbRecoveryCodeError => 'يُرجى إدخال رمز الاسترداد كاملًا';

  @override
  String get onbCodeError => 'يُرجى إدخال الأرقام الستة من تطبيق المصادقة';

  @override
  String get onbForgotToast =>
      'إذا كان هذا البريد مرتبطًا بحساب، فرابط إعادة التعيين في طريقه إليك.';

  @override
  String get onbProStoryTitle => 'عملاؤك، مع ما اختاروا مشاركته فقط';

  @override
  String get onbProStoryBody =>
      'تسجيل الدخول إلى مساحة عملك في Mettafy لعرض المواعيد والفحوصات المشتركة وخطط الرعاية.';

  @override
  String get onbProStoryPointClients => 'العملاء يقررون ما يمكنك رؤيته';

  @override
  String get onbProStoryPointRecorded => 'كل وصول يُسجَّل';

  @override
  String get onbAdminStoryTitle => 'إدارة Mettafy بأمان';

  @override
  String get onbAdminStoryBody =>
      'المحتوى والأدوات والأشخاص والسياسات. لا يرى المشرفون أبدًا نص الملاحظات أو المحادثات.';

  @override
  String get onbAdminStoryPointRoles =>
      'وصول قائم على الأدوار، مطبَّق على الخادم';

  @override
  String get onbAdminStoryPointAudit => 'كل إجراء يُسجَّل في سجل التدقيق';

  @override
  String get onbProSignInEye => 'مساحة عمل المختصين';

  @override
  String get onbProSignInTitle => 'تسجيل الدخول إلى مساحة عملك';

  @override
  String get onbProSignInBody =>
      'يُرجى استخدام حساب العمل الموثَّق. تليه خطوة ثانية لحماية عملائك.';

  @override
  String get onbAdminSignInEye => 'الإدارة';

  @override
  String get onbAdminSignInTitle => 'تسجيل الدخول إلى لوحة الإدارة';

  @override
  String get onbAdminSignInBody =>
      'يُرجى استخدام حساب المشرف. تليه خطوة ثانية عند كل تسجيل دخول.';

  @override
  String get onbSignInErrorTitle => 'لم ينجح ذلك';

  @override
  String get onbWorkEmailLabel => 'بريد العمل';

  @override
  String get onbSignInPasswordHint => 'كلمة المرور';

  @override
  String get onbNewToMettafy => 'هل Mettafy جديد عليك؟';

  @override
  String get onbCreateAnAccount => 'إنشاء حساب';

  @override
  String get onbWorkspaceAccountsNote =>
      'يُنشئ Mettafy حسابات مساحة العمل بعد التحقق. إذا كنت بحاجة إلى الوصول، فيُرجى طلب ذلك من مسؤول مؤسستك.';

  @override
  String get onbTwoStepTitle => 'التحقق بخطوتين';

  @override
  String get onbVerifyAndSignIn => 'التحقق وتسجيل الدخول';

  @override
  String get onbUseAuthenticator => 'استخدام تطبيق المصادقة بدلًا من ذلك';

  @override
  String get onbUseRecoveryCode => 'استخدام رمز استرداد بدلًا من ذلك';

  @override
  String get onbSecondStepEye => 'الخطوة الثانية';

  @override
  String get onbRecoveryTitle => 'إدخال رمز استرداد';

  @override
  String get onbCodeTitle => 'إدخال الرمز من التطبيق';

  @override
  String get onbRecoveryBody =>
      'يمكنك استخدام أحد رموز الاسترداد التي حفظتها عند إعداد التحقق. كل رمز يعمل مرة واحدة.';

  @override
  String get onbCodeBody =>
      'يُرجى فتح تطبيق المصادقة وإدخال الرمز المكوّن من 6 أرقام الظاهر لـ Mettafy.';

  @override
  String get onbRecoveryCodeLabel => 'رمز الاسترداد';

  @override
  String get onbCodeLabel => 'رمز من 6 أرقام';

  @override
  String get onbAdminTwoStepNote =>
      'تستخدم حسابات المشرفين التحقق بخطوتين دائمًا. يُسجَّل تسجيل الدخول من جهاز جديد في سجل التدقيق.';

  @override
  String get onbProTwoStepNote =>
      'تستخدم حسابات المختصين التحقق بخطوتين دائمًا، لأنها تفتح معلومات شاركها أشخاص آخرون.';

  @override
  String get onbAgeEye => 'الأهلية';

  @override
  String get onbAgeTitle => 'هل عمرك 18 عامًا أو أكثر؟';

  @override
  String get onbAgeBody =>
      'صُمّم Mettafy للبالغين. نسأل مرة واحدة ولا نحتفظ إلا بإجابتك.';

  @override
  String get onbAgeYes => 'نعم، عمري 18 عامًا أو أكثر';

  @override
  String get onbAgeNo => 'لا، عمري أقل من 18 عامًا';

  @override
  String get onbUnderageTitle => 'Mettafy مصمَّم للبالغين';

  @override
  String get onbUnderageBody =>
      'شكرًا لإخبارنا. صُمّم Mettafy للأشخاص من عمر 18 عامًا فما فوق، لذا لا يمكننا إنشاء حساب لك. لم نحتفظ بالبيانات التي أدخلتها.';

  @override
  String get onbUnderageSupportTitle => 'شخص للتحدث إليه، في أي وقت';

  @override
  String get onbUnderageSupportBody =>
      'إذا كانت الأمور ثقيلة عليك، فهناك دعم مجاني وسري متاح الآن.';

  @override
  String get onbGetHelp => 'الحصول على المساعدة';

  @override
  String get onbUnderageBackToStart => 'العودة إلى البداية';

  @override
  String get onbUnderageWrongAnswer => 'اخترت الإجابة الخطأ';

  @override
  String get onbLanguageEye => 'اللغة';

  @override
  String get onbLanguageTitle => 'ما اللغة الأقرب إليك؟';

  @override
  String get onbLanguageBody => 'يمكنك تغيير ذلك في أي وقت من الإعدادات.';

  @override
  String get onbAccessTitle => 'الراحة وسهولة الوصول';

  @override
  String get onbAccessBody => 'يمكن ضبطها الآن أو في أي وقت من الإعدادات.';

  @override
  String get onbAccessLargerText => 'نص أكبر';

  @override
  String get onbAccessLargerTextBody => 'خط أكبر في كل أنحاء التطبيق';

  @override
  String get onbAccessReduceMotion => 'تقليل الحركة';

  @override
  String get onbAccessReduceMotionBody => 'شاشات أهدأ برسوم متحركة أقل';

  @override
  String get onbAccessCaptions => 'الترجمة والنصوص المكتوبة';

  @override
  String get onbAccessCaptionsBody => 'تظهر في كل جلسة صوتية ومرئية';

  @override
  String get onbIntroEye => 'كيف يعمل';

  @override
  String get onbIntroTitle => 'ما الذي يمكن أن يقدّمه Mettafy معك';

  @override
  String get onbIntroBody => 'أربعة أنواع من الدعم، معًا أو كلٌّ على حدة.';

  @override
  String get onbIntroUnderstandTitle => 'فهم وضعك الحالي';

  @override
  String get onbIntroUnderstandBody =>
      'فحوصات عافية قصيرة تمنحك صورة، ولا تقدّم تشخيصًا أبدًا.';

  @override
  String get onbIntroPractiseTitle => 'التمرّن قليلًا كل يوم';

  @override
  String get onbIntroPractiseBody =>
      'يوغا وتنفس وتأمل ودعم للنوم بما يناسب يومك.';

  @override
  String get onbIntroThinkTitle => 'التفكير بصوت عالٍ';

  @override
  String get onbIntroThinkBody => 'رفيق AI للتحدث عن الأمور في أي ساعة.';

  @override
  String get onbIntroPersonTitle => 'التواصل مع إنسان';

  @override
  String get onbIntroPersonBody =>
      'أطباء نفسيون وأخصائيون نفسيون ومرشدون عند الحاجة إلى رعاية بشرية.';

  @override
  String get onbGoalsEye => 'أهدافك';

  @override
  String get onbGoalsTitle => 'ما الذي يهمك أن يزيد في حياتك؟';

  @override
  String get onbGoalsBody =>
      'يمكنك اختيار كل ما يناسبك. هذا يشكّل روتينك الأول.';

  @override
  String get onbGoalSleep => 'نوم أفضل';

  @override
  String get onbGoalCalm => 'هدوء أكبر';

  @override
  String get onbGoalStress => 'التعامل مع التوتر';

  @override
  String get onbGoalMood => 'تحسين المزاج';

  @override
  String get onbGoalFocus => 'تركيز أفضل';

  @override
  String get onbGoalHabit => 'بناء عادة يومية';

  @override
  String get onbConcernsEye => 'حاليًا';

  @override
  String get onbConcernsTitle => 'هل هناك ما يثقل عليك مؤخرًا؟';

  @override
  String get onbConcernsBody => 'اختياري. يمكنك اختيار ما ينطبق.';

  @override
  String get onbConcernsWhy =>
      'لماذا نسأل: هذه الإجابات تخصّص الاقتراحات فقط. ليست تشخيصًا ولا تُشارك أبدًا إلا إذا اخترت ذلك.';

  @override
  String get onbConcernWindingDown => 'صعوبة في الاسترخاء';

  @override
  String get onbConcernWorry => 'قلق يصعب إيقافه';

  @override
  String get onbConcernLowEnergy => 'طاقة أو مزاج منخفض';

  @override
  String get onbConcernLonely => 'الشعور بالوحدة';

  @override
  String get onbConcernPressure => 'ضغط العمل أو الدراسة';

  @override
  String get onbDayEye => 'يومك';

  @override
  String get onbDayTitle => 'كيف يبدو يومك المعتاد؟';

  @override
  String get onbDayBody => 'حتى تصلك الاقتراحات في الأوقات المناسبة لك.';

  @override
  String get onbDayDesk => 'على المكتب غالبًا';

  @override
  String get onbDayOnFeet => 'على قدميّ معظم اليوم';

  @override
  String get onbDayShifts => 'نوبات أو ساعات غير منتظمة';

  @override
  String get onbDayCaring => 'رعاية آخرين في المنزل';

  @override
  String get onbDayStudying => 'الدراسة';

  @override
  String get onbSleepEye => 'النوم';

  @override
  String get onbSleepTitle => 'كيف كان نومك هذا الشهر؟';

  @override
  String get onbSleepBody => 'يمكنك اختيار الأقرب إلى حالك.';

  @override
  String get onbSleepWhy =>
      'إجابات النوم تساعدنا على توقيت فترة الاسترخاء. يمكنك تخطي هذا وإضافته لاحقًا.';

  @override
  String get onbSleepEasily => 'أغفو بسهولة';

  @override
  String get onbSleepSlow => 'يستغرق مني النوم بعض الوقت';

  @override
  String get onbSleepWakeNight => 'أستيقظ أثناء الليل';

  @override
  String get onbSleepWakeEarly => 'أستيقظ مبكرًا جدًا';

  @override
  String get onbSleepVaries => 'يتغير كثيرًا';

  @override
  String get onbExperienceEye => 'الخبرة';

  @override
  String get onbExperienceTitle => 'هل جرّبت اليوغا أو التأمل؟';

  @override
  String get onbExperienceBody => 'لا يوجد مستوى صحيح. سنبدأ معك من حيث أنت.';

  @override
  String get onbExperienceNew => 'لم أجرّب أيًّا منهما';

  @override
  String get onbExperienceYoga => 'بعض اليوغا';

  @override
  String get onbExperienceMeditation => 'بعض التأمل';

  @override
  String get onbExperienceRegular => 'أمارس بانتظام';

  @override
  String get onbExperienceChair => 'أفضّل التمارين جلوسًا أو على كرسي';

  @override
  String get onbExperienceChairNote => 'سنقدّم خيارات الكرسي أولًا';

  @override
  String get onbPrefsEye => 'التفضيلات';

  @override
  String get onbPrefsTitle => 'ما الأنشطة الممتعة بالنسبة إليك؟';

  @override
  String get onbPrefsBody => 'اختيار بعضها للبداية. سيعتمد روتينك عليها.';

  @override
  String get onbPrefBreathing => 'تمارين التنفس';

  @override
  String get onbPrefMeditation => 'تأمل موجَّه';

  @override
  String get onbPrefYoga => 'يوغا لطيفة';

  @override
  String get onbPrefSleepAudio => 'صوتيات للنوم';

  @override
  String get onbPrefJournalling => 'أفكار للتدوين';

  @override
  String get onbPrefWalks => 'مشي قصير';

  @override
  String get onbCheckEye => 'فحص العافية';

  @override
  String get onbAssessTitle => 'فحص قصير كنقطة بداية';

  @override
  String get onbAssessBody =>
      'ستة عشر سؤالًا، نحو خمس دقائق. يمنحك صورة أولى ويخصّص خطتك.';

  @override
  String get onbAssessCta => 'بدء الفحص';

  @override
  String get onbAssessLater => 'لاحقًا';

  @override
  String get onbAssessScreeningTitle => 'فحص أولي، وليس تشخيصًا';

  @override
  String get onbAssessScreeningBody => 'التشخيص لا يكون إلا من مختص مؤهل.';

  @override
  String get onbAssessPauseTitle => 'التوقف متى احتجت';

  @override
  String get onbAssessPauseBody => 'إجاباتك محفوظة ويمكنك العودة إليها.';

  @override
  String get onbAssessPrivateTitle => 'خاص بك';

  @override
  String get onbAssessPrivateBody => 'لا يرى أحد إجاباتك إلا إذا شاركتها.';

  @override
  String get onbConsentEye => 'الموافقة والخصوصية';

  @override
  String get onbConsentTitle => 'بياناتك، واختياراتك';

  @override
  String get onbConsentBody =>
      'الموافقتان الأوليان ضروريتان لعمل الفحص. والباقي متروك لك.';

  @override
  String get onbConsentCta => 'الموافقة والمتابعة';

  @override
  String get onbConsentWhy =>
      'يمكنك تغيير أي منها في الإعدادات وحذف بياناتك متى شئت.';

  @override
  String get onbConsentProcess => 'معالجة إجاباتي لعرض نتائجي';

  @override
  String get onbConsentProcessNote => 'ضروري لفحص العافية';

  @override
  String get onbConsentPersonalise => 'استخدام إجاباتي لتخصيص الاقتراحات';

  @override
  String get onbConsentPersonaliseNote => 'ضروري للتخصيص';

  @override
  String get onbConsentCompanion => 'السماح لرفيق AI بالرجوع إلى نتائجي';

  @override
  String get onbConsentResearch =>
      'المساعدة في تحسين Mettafy ببيانات مجهولة الهوية';

  @override
  String get onbConsentNeeded =>
      'يحتاج فحص العافية إلى الموافقتين الأوليين. ويمكنك المتابعة دون الفحص.';

  @override
  String get onbContinueWithoutCheck => 'المتابعة دون الفحص';

  @override
  String get onbMediaConsentTitle => 'تسجيل الحالة بالصوت والفيديو';

  @override
  String get onbMediaConsentNote => 'اختياري · يُطلب بشكل منفصل';

  @override
  String get onbMediaConsentBody =>
      'يتيح لك تجربة تسجيلات قصيرة موجَّهة لاحقًا. لا يُسجَّل شيء حتى بدء أحدها، وغياب التسجيل لا يعطّل أي شيء، ويمكنك سحب هذه الموافقة في أي وقت من الإعدادات.';

  @override
  String onbQuestionOf(int number, int total) {
    return 'السؤال $number من $total';
  }

  @override
  String get onbNextQuestion => 'السؤال التالي';

  @override
  String get onbPauseCheck => 'التوقف والإكمال لاحقًا';

  @override
  String get onbSkipQuestion => 'تخطي هذا السؤال';

  @override
  String get onbFinishCheck => 'إنهاء الفحص';

  @override
  String get onbCheckPausedToast =>
      'إجاباتك محفوظة. يمكنك استكمال الفحص في أي وقت من «التقييم».';

  @override
  String get onbAnalysingTitle => 'نجمع إجاباتك معًا';

  @override
  String get onbAnalysingBody => 'يستغرق ذلك بضع ثوانٍ. لا شيء يغادر حسابك.';

  @override
  String get onbAnalysingCta => 'عرض صورتي الأولى';

  @override
  String get onbAnalysingReadyLabel => 'صورتك الأولى جاهزة';

  @override
  String get onbAnalysingWorking => 'جارٍ العمل';

  @override
  String get onbAnalysingReady => 'جاهزة';

  @override
  String get onbProfileEye => 'ملف عافيتك';

  @override
  String get onbProfileTitle => 'صورتك الأولى';

  @override
  String get onbProfileBody =>
      'بناءً على ما أخبرتنا به اليوم. هذا فحص أولي، وليس تشخيصًا.';

  @override
  String get onbProfileUnavailable =>
      'تعذّر احتساب نتيجة فحصك الآن. يمكنك إجراؤه في أي وقت من «التقييم».';

  @override
  String get onbRecsEye => 'مقترح لك';

  @override
  String get onbRecsTitle => 'من أين نقترح البداية';

  @override
  String get onbRecsBody =>
      'تبدأ خطتك اليومية مما أخبرتنا به. كل اقتراح فيها يوضح سبب وجوده.';

  @override
  String get onbRecsGoalBody => 'أنت اخترت هذا. خطتك اليومية تأخذه في الحسبان.';

  @override
  String get onbRecsNoGoals =>
      'لم تختر أي هدف، لذلك تبدأ خطتك بمزيج لطيف. ومع ذلك يوضح كل اقتراح سبب وجوده.';

  @override
  String get onbRoutineEye => 'روتينك الأول';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'يوم في $minutes دقيقة',
      many: 'يوم في $minutes دقيقة',
      few: 'يوم في $minutes دقائق',
      two: 'يوم في دقيقتين',
      one: 'يوم في دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => 'يوم أخف، في الوقت الحالي';

  @override
  String get onbRoutineBody =>
      'يمكنك استبدال أي شيء أو تخطيه، في أي يوم. الخطة الأخف دائمًا على بُعد لمسة واحدة.';

  @override
  String onbRoutineSlotBody(int minutes) {
    return 'نحو $minutes دقيقة';
  }

  @override
  String get onbRoutineCta => 'يبدو جيدًا';

  @override
  String get onbRoutineEdit => 'تعديل الروتين';

  @override
  String get onbRoutineEmpty =>
      'لا شيء مخطط بعد. يمكنك إضافة شيء صغير متى شئت من «عافيتي».';

  @override
  String get onbEditRoutineTitle => 'تعديل روتينك الأول';

  @override
  String get onbEditRoutineBody =>
      'يمكنك الإبقاء على ما يفيدك، واستبدال أي شيء أو تخطيه لاحقًا، في أي يوم.';

  @override
  String get onbDoneEye => 'كل شيء جاهز';

  @override
  String get onbDoneTitleShort => 'كل شيء جاهز لك';

  @override
  String onbDoneTitle(String name) {
    return 'كل شيء جاهز لك، $name';
  }

  @override
  String get onbDoneBody => 'يبدأ روتينك اليوم، والرفيق هنا متى أردت التحدث.';

  @override
  String get onbGoHome => 'الذهاب إلى الرئيسية';

  @override
  String get onbChapterAccount => 'الحساب';

  @override
  String get onbChapterAboutYou => 'عنك';

  @override
  String get onbChapterCheck => 'التقييم';

  @override
  String get onbChapterPlan => 'خطتك';

  @override
  String get setupCardTitle => 'اجعل Mettafy خاصًا بك';

  @override
  String get setupCardBody =>
      'ثلاثة أجزاء قصيرة لتناسبك الاقتراحات. بأي ترتيب، ومتى ما ناسبك.';

  @override
  String get setupAboutTime => 'حوالي دقيقتين';

  @override
  String get setupCheckTime => 'حوالي 5 دقائق';

  @override
  String get setupRoutineTime => 'حوالي دقيقة واحدة';

  @override
  String setupProgress(int done, int total) {
    return 'اكتمل $done من $total';
  }

  @override
  String get setupNotNow => 'ليس الآن';

  @override
  String get setupDoneTitle => 'كل شيء جاهز';

  @override
  String get setupDoneBody =>
      'أصبح Mettafy الآن مناسبًا لما أخبرته به. يمكنك تغيير أي شيء من الإعدادات.';

  @override
  String get setupGotIt => 'حسنًا';

  @override
  String get setupSaved => 'تم الحفظ. اقتراحاتك تستخدم هذا الآن.';

  @override
  String get profSlotMorning => 'الصباح';

  @override
  String get profSlotMorningDetail => 'تمدد لطيف وتسجيل للحالة';

  @override
  String get profSlotMidday => 'الظهيرة';

  @override
  String get profSlotMiddayDetail => 'إعادة ضبط قصيرة للتنفس';

  @override
  String get profSlotEvening => 'المساء';

  @override
  String get profSlotEveningDetail => 'كيف كان اليوم؟';

  @override
  String get profSlotWindDown => 'الاسترخاء';

  @override
  String get profSlotWindDownDetail => 'مسح الجسم للنوم';

  @override
  String get profTopicAppointments => 'تذكيرات المواعيد';

  @override
  String get profTopicAppointmentsDetail => 'في اليوم السابق وقبل 10 دقائق';

  @override
  String get profTopicResults => 'النتائج جاهزة';

  @override
  String get profTopicResultsDetail => 'عندما يصبح فحص أو تقرير جاهزًا للقراءة';

  @override
  String get profTopicInsights => 'المراجعة الأسبوعية';

  @override
  String get profTopicInsightsDetail => 'مساء الأحد، نظرة قصيرة على أسبوعك';

  @override
  String get profTopicCompanion => 'تذكيرات الرفيق';

  @override
  String get profTopicCompanionDetail => 'تذكير عرضي لاستكمال محادثة';

  @override
  String get profConsentAccountTitle => 'تشغيل حسابي';

  @override
  String get profConsentAccountBody =>
      'تخزين ملفي وتسجيلات حالتي ونتائجي ليعمل Mettafy من أجلي.';

  @override
  String get profConsentPersonalisationTitle => 'تخصيص الاقتراحات';

  @override
  String get profConsentPersonalisationBody =>
      'استخدام إجاباتي ونشاطي لتشكيل الروتين والاقتراحات والاتجاهات.';

  @override
  String get profConsentClinicalTitle => 'المشاركة مع المختص الخاص بي';

  @override
  String profConsentClinicalBody(String pro) {
    return 'السماح لـ $pro برؤية النتائج والملخصات التي أختارها، للاستشارات المحجوزة فقط.';
  }

  @override
  String get profConsentAiTitle => 'المعالجة بواسطة AI';

  @override
  String get profConsentAiBody =>
      'السماح لرفيق AI بقراءة نتائجي وتسجيلات حالتي للرد عليّ، علمًا بأن الرد من AI لا من مختص سريري.';

  @override
  String get profConsentAudioTitle => 'التسجيل الصوتي';

  @override
  String get profConsentAudioBody =>
      'تسجيل صوتي لتسجيلات الحالة الصوتية. لا يُحتفظ به إلا إذا اخترت ذلك، ثم يُحذف بعد 7 أيام.';

  @override
  String get profConsentVideoTitle => 'تسجيل الفيديو';

  @override
  String get profConsentVideoBody =>
      'تسجيل فيديو لتسجيل الحالة. يُستخدم لتلك الجلسة فقط، ولا يُحلَّل أبدًا لقراءة المشاعر.';

  @override
  String get profConsentRemindersTitle => 'التذكيرات';

  @override
  String get profConsentRemindersBody =>
      'إرسال تذكيرات لطيفة لي بروتيني ومواعيدي.';

  @override
  String get profConsentImprovementTitle => 'المساعدة في تحسين Mettafy';

  @override
  String get profConsentImprovementBody =>
      'استخدام بيانات مجمّعة ومجهولة الهوية للبحث ولتحسين المنتج. ولا تُستخدم أبدًا لتدريب النماذج على بياناتي السريرية أو الوسائط الخاصة بي.';

  @override
  String get profYourProfessional => 'المختص الخاص بك';

  @override
  String get profViaOnboarding => 'بدء الاستخدام';

  @override
  String get profViaSettings => 'الإعدادات';

  @override
  String get profViaVoiceCheckIn => 'تسجيل الحالة بالصوت';

  @override
  String get profViaBooking => 'الحجز';

  @override
  String get profViaCompanion => 'الرفيق';

  @override
  String get profRetRecordings => 'التسجيلات الصوتية والمرئية';

  @override
  String get profRetRecordingsKept => 'لا يُحتفظ بها إلا إذا اخترت ذلك';

  @override
  String get profRetRecordingsDetail =>
      'عند الاحتفاظ بتسجيل، يُحذف بعد 7 أيام.';

  @override
  String get profRetConversations => 'محادثات الرفيق';

  @override
  String get profRetConversationsKept => 'حتى حذفها';

  @override
  String get profRetConversationsDetail => 'يمكنك حذف واحدة أو كلها في أي وقت.';

  @override
  String get profRetCheckIns => 'تسجيلات الحالة والمزاج';

  @override
  String get profRetWhileOpen => 'طالما حسابك مفتوح';

  @override
  String get profRetDeletedWithAccount => 'تُحذف مع حسابك.';

  @override
  String get profRetScreening => 'نتائج الفحوصات';

  @override
  String get profRetClinicalNotes => 'الملاحظات السريرية';

  @override
  String get profRetClinicalNotesKept => 'حسب ما يقتضيه القانون';

  @override
  String get profRetClinicalNotesDetail =>
      'يكتبها المختص الخاص بك ويحتفظ بها وفق قواعد السجلات الطبية.';

  @override
  String get profSeeYou => 'أنت';

  @override
  String get profSeeYouSees => 'كل شيء في حسابك.';

  @override
  String get profSeePro => 'المختص الخاص بك';

  @override
  String get profSeeProSees =>
      'فقط ما تتم مشاركته لاستشارة محجوزة. ينتهي الوصول عند إيقاف المشاركة.';

  @override
  String get profSeeProNever => 'محادثاتك مع الرفيق، ما لم تتم مشاركة ملخص.';

  @override
  String get profSeeAi => 'رفيق AI';

  @override
  String get profSeeAiSees =>
      'نتائجك وتسجيلات حالتك، طالما المعالجة بواسطة AI مفعّلة.';

  @override
  String get profSeeAiNever =>
      'الملاحظات السريرية. يمكنه قراءة خطة رعاية مشاركة لكنه لا يغيّرها أبدًا.';

  @override
  String get profSeeAdmins => 'مشرفو Mettafy';

  @override
  String get profSeeAdminsSees => 'حالة الحساب وأحداث السلامة، لأغراض الحوكمة.';

  @override
  String get profSeeAdminsNever => 'نص أي ملاحظة أو نتيجة أو محادثة.';

  @override
  String get profSeeOthers => 'أصحاب العمل وغيرهم';

  @override
  String get profSeeOthersSees => 'لا شيء عنك.';

  @override
  String get profSeeOthersNever => 'أي بيانات فردية، أبدًا.';

  @override
  String get profGrantNothing => 'لا شيء حاليًا';

  @override
  String get profGrantCatScreening => 'نتائج الفحوصات';

  @override
  String get profGrantCatTrends => 'الاتجاهات';

  @override
  String get profGrantCatAiSummaries => 'ملخصات AI';

  @override
  String get profGrantCatCheckIns => 'تسجيلات الحالة';

  @override
  String get profGoalSleep => 'نوم أفضل';

  @override
  String get profGoalCalm => 'هدوء أكبر';

  @override
  String get profGoalStress => 'التعامل مع التوتر';

  @override
  String get profGoalMood => 'تحسين المزاج';

  @override
  String get profGoalFocus => 'تركيز أفضل';

  @override
  String get profGoalHabit => 'بناء عادة يومية';

  @override
  String get profDeviceBrowser => 'هذا المتصفح';

  @override
  String get profDevicePhone => 'هذا الهاتف';

  @override
  String get profDeviceIos => 'هذا الـ iPhone أو iPad';

  @override
  String get profDeviceWindows => 'حاسوب Windows هذا';

  @override
  String get profDeviceMac => 'جهاز Mac هذا';

  @override
  String get profDeviceOther => 'هذا الجهاز';

  @override
  String get profDeviceActiveNow => 'نشط الآن';

  @override
  String get profTopicAll => 'الكل';

  @override
  String get profTopicSleep => 'النوم';

  @override
  String get profTopicStress => 'التوتر';

  @override
  String get profTopicMood => 'المزاج';

  @override
  String get profTopicCare => 'الحصول على الرعاية';

  @override
  String get profTopicPrivacy => 'الخصوصية';

  @override
  String get profGuideSleepTitle => 'لماذا يستغرق الاسترخاء وقتًا';

  @override
  String get profGuideSleepSummary =>
      'ما يحدث في الساعة التي تسبق النوم، وثلاث طرق صغيرة للمساعدة.';

  @override
  String get profGuideSleepBody1 =>
      'يبدأ جسمك الاستعداد للنوم قبل وقت طويل من الاستلقاء. الشاشات الساطعة ورسائل العمل والأفكار المزدحمة قد تؤخر ذلك.';

  @override
  String get profGuideSleepBody2 =>
      'يساعد تحديد موعد ثابت للاسترخاء، وخفض الأضواء بعده، ومسح قصير للجسم عند الاستلقاء في السرير.';

  @override
  String get profGuideSleepBody3 =>
      'إذا استمرت مشكلات النوم لعدة أسابيع أو أثّرت في أيامك، فمن المفيد التحدث إلى مختص.';

  @override
  String get profGuideStressTitle => 'التوتر: ما هو وما الذي يساعد';

  @override
  String get profGuideStressSummary =>
      'التوتر استجابة طبيعية. إليك كيفية ملاحظته مبكرًا وتخفيفه.';

  @override
  String get profGuideStressBody1 =>
      'نوبات التوتر القصيرة تساعدنا على التصرف. لكن عندما يبقى مستمرًا، قد يتأثر النوم والمزاج والتركيز.';

  @override
  String get profGuideStressBody2 =>
      'التنفس البطيء مع زفير أطول، أو مشي قصير، أو تسمية المشاعر، يمكن أن يخففه في دقائق.';

  @override
  String get profGuideLowTitle => 'الأيام الصعبة وكيفية التعامل معها';

  @override
  String get profGuideLowSummary =>
      'خطوات صغيرة للأيام التي يبدو فيها كل شيء ثقيلًا.';

  @override
  String get profGuideLowBody1 =>
      'في اليوم الصعب، الهدف الصغير يكفي: كوب ماء، رسالة لصديق، خمس دقائق في الخارج.';

  @override
  String get profGuideLowBody2 =>
      'إذا استمر انخفاض المزاج معظم الأيام لأسبوعين أو أكثر، فيمكن لمختص المساعدة.';

  @override
  String get profGuideChooseTitle => 'اختيار مختص';

  @override
  String get profGuideChooseSummary =>
      'طبيب نفسي أم أخصائي نفسي أم مرشد؟ ما يفعله كل منهم وكيفية الاختيار.';

  @override
  String get profGuideChooseBody1 =>
      'الأطباء النفسيون أطباء يمكنهم التشخيص ووصف الأدوية. والأخصائيون النفسيون والمرشدون يقدّمون العلاج بالحوار.';

  @override
  String get profGuideChooseBody2 =>
      'يمكنك التصفية حسب اللغة ووقت اليوم ونوع الاستشارة، وتغيير المختص في أي وقت.';

  @override
  String get profGuideScreeningTitle => 'ما تعنيه نتيجة الفحص الأولي';

  @override
  String get profGuideScreeningSummary =>
      'نتيجة الفحص الأولي نقطة بداية لحديث، وليست تشخيصًا.';

  @override
  String get profGuideScreeningBody1 =>
      'تشير الاستبيانات إلى جوانب تستحق الاهتمام. والتشخيص لا يكون إلا من مختص مؤهل.';

  @override
  String get profGuideScreeningBody2 =>
      'تُعرض النتائج ضمن نطاقات محايدة، والقرار لك فيمن يراها.';

  @override
  String get profGuideDataTitle => 'بياناتك، واختيارك';

  @override
  String get profGuideDataSummary =>
      'ما يحتفظ به Mettafy، ولأي مدة، وكيفية أخذه معك.';

  @override
  String get profGuideDataBody1 =>
      'لكل استخدام لبياناتك موافقة خاصة به، ويمكنك إيقاف أي موافقة اختيارية.';

  @override
  String get profGuideDataBody2 =>
      'يمكنك تصدير نسخة أو طلب الحذف من الإعدادات، الخصوصية والبيانات.';

  @override
  String get profFaqTherapyQ => 'هل Mettafy بديل عن العلاج النفسي؟';

  @override
  String get profFaqTherapyA =>
      'لا. يدعم Mettafy عافيتك يومًا بيوم ويساعدك على الوصول إلى مختصين مؤهلين. ولا يشخّص ولا يعالج.';

  @override
  String get profFaqClinicianQ => 'هل رفيق AI مختص سريري؟';

  @override
  String get profFaqClinicianA =>
      'لا. الرفيق AI، للمساعدة على التأمل الذاتي وإيجاد الأنشطة، وللإرشاد إلى أشخاص عندما يكون ذلك مفيدًا.';

  @override
  String get profFaqWatchQ => 'هل يراقب أحد محادثاتي؟';

  @override
  String get profFaqWatchA =>
      'لا أحد يراقب محادثاتك في الوقت الفعلي. Mettafy ليس خدمة طوارئ. عند الحاجة إلى مساعدة عاجلة، يمكنك استخدام «مساعدة فورية».';

  @override
  String get profFaqResultsQ => 'من يمكنه رؤية نتائجي؟';

  @override
  String get profFaqResultsA =>
      'أنت فقط، ما لم تختر مشاركتها مع مختص لاستشارة محجوزة. يمكنك إيقاف المشاركة في أي وقت.';

  @override
  String get profFaqCrisisQ => 'هل دعم الأزمات جزء من Pro؟';

  @override
  String get profFaqCrisisA =>
      'لا. «مساعدة فورية» وخطوط الأزمات وتمارين التهدئة مجانية للجميع، دائمًا.';

  @override
  String get profFaqDeleteQ => 'كيف أحذف بياناتي؟';

  @override
  String get profFaqDeleteA =>
      'من الإعدادات، الخصوصية والبيانات. يمكن حذف التسجيلات والمحادثات والنتائج كلٌّ منها بخطوة واحدة، أو حذف حسابك بالكامل.';

  @override
  String get profProfileTitle => 'الملف الشخصي';

  @override
  String get profSettingsTitle => 'الإعدادات';

  @override
  String get profDisclaimer => 'Mettafy يدعم العافية. ولا يقدّم تشخيصًا.';

  @override
  String get profResourcesTitle => 'الموارد';

  @override
  String get profResourcesSubtitle => 'أدلة وإجابات وأشخاص للاتصال بهم.';

  @override
  String get profGuidesHeader => 'الأدلة';

  @override
  String get profCommonQuestions => 'أسئلة شائعة';

  @override
  String profAccountCardLabel(String name) {
    return 'الحساب، $name';
  }

  @override
  String get profGroupAccount => 'الحساب';

  @override
  String get profPlanProSubtitle =>
      'Mettafy Pro. المساعدة الفورية مجانية دائمًا';

  @override
  String get profPlanFreeSubtitle =>
      'الخطة المجانية. المساعدة الفورية مجانية دائمًا';

  @override
  String get profGroupPrivacy => 'الخصوصية';

  @override
  String get profGroupPreferences => 'التفضيلات';

  @override
  String get profAppearance => 'المظهر';

  @override
  String get profGroupSupport => 'الدعم';

  @override
  String get profHelpNow => 'مساعدة فورية';

  @override
  String get profHelpNowSubtitle => 'خطوط الأزمات والتهدئة. مجانية دائمًا.';

  @override
  String get profSecAccount => 'الحساب';

  @override
  String get profSecAccountSub =>
      'الاسم والبريد الإلكتروني وتسجيل الدخول والأجهزة';

  @override
  String get profSecAccountIntro =>
      'البيانات التي تعرّف بك، والأجهزة المسجّل الدخول عليها.';

  @override
  String get profSecNotifications => 'الإشعارات';

  @override
  String get profSecNotificationsSub =>
      'التذكيرات، وساعات الهدوء، وإيقاف الكل مؤقتًا';

  @override
  String get profSecNotificationsIntro =>
      'القرار لك في الأوقات التي يذكّرك فيها Mettafy. لا تعرض الإشعارات أبدًا النتائج أو أسماء المختصين أو نص المحادثات على شاشة القفل.';

  @override
  String get profSecPrivacy => 'الخصوصية والبيانات';

  @override
  String get profSecPrivacySub => 'الوصول والتصدير والحذف ومدة الاحتفاظ';

  @override
  String get profSecPrivacyIntro =>
      'بياناتك ملكك. يمكنك رؤية ما نحتفظ به، أو أخذ نسخة، أو طلب حذفه.';

  @override
  String get profSecConsents => 'الموافقات';

  @override
  String get profSecConsentsSub => 'ما وافقت عليه، ومتى، وكيفية تغييره';

  @override
  String get profSecConsentsIntro =>
      'لكل استخدام لبياناتك موافقة خاصة به. يمكن إيقاف الموافقات الاختيارية في أي وقت، ويُسجَّل كل تغيير.';

  @override
  String get profSecAccessibility => 'سهولة الوصول';

  @override
  String get profSecAccessibilitySub =>
      'حجم النص، والحركة، والترجمة النصية، والتباين';

  @override
  String get profSecAccessibilityIntro =>
      'لجعل Mettafy أسهل في القراءة والسماع والاستخدام. وتُحترم إعدادات جهازك دائمًا أيضًا.';

  @override
  String get profSecSubscription => 'الاشتراك';

  @override
  String get profSecSubscriptionSub => 'خطتك. المساعدة الفورية مجانية دائمًا';

  @override
  String get profSecSubscriptionIntro =>
      'يمكنك اختيار الخطة التي تناسبك. دعم السلامة ليس جزءًا من أي خطة أبدًا.';

  @override
  String get profSecLanguage => 'اللغة';

  @override
  String get profSecLanguageSub => 'اللغة التي يتحدث بها Mettafy';

  @override
  String get profSecLanguageIntro =>
      'يُعرض المحتوى غير المترجم بعد بالإنجليزية.';

  @override
  String get profSecAppearance => 'المظهر';

  @override
  String get profSecAppearanceSub => 'فاتح، أو داكن، أو مطابق لجهازك';

  @override
  String get profSecAppearanceIntro =>
      'المظهر الداكن تصميم كامل، وليس مجرد عكس للألوان.';

  @override
  String get profSecHelp => 'المساعدة والشؤون القانونية';

  @override
  String get profSecHelpSub => 'الدعم والشروط وإشعار الخصوصية';

  @override
  String get profSecHelpIntro =>
      'إجابات، وأشخاص للتحدث إليهم، والوثائق التي تحكم Mettafy.';

  @override
  String get profSaveIdle => 'محفوظ في حسابك، على كل جهاز.';

  @override
  String get profSaveSaving => 'جارٍ الحفظ…';

  @override
  String get profSaveSaved => 'تم الحفظ في حسابك.';

  @override
  String get profSaveFailed =>
      'لم يُحفظ في حسابك بعد. لا يزال مطبقًا على هذا الجهاز؛ يمكنك تغييره مجددًا عند عودة الاتصال.';

  @override
  String get profSearchGuides => 'البحث في الأدلة';

  @override
  String get profA11yTextSize => 'حجم النص';

  @override
  String profPercent(int percent) {
    return '$percent%';
  }

  @override
  String profPercentSpoken(int percent) {
    return '$percent بالمئة';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent%. يُضاف حجم النص في جهازك فوق ذلك.';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent% · الافتراضي. يُضاف حجم النص في جهازك فوق ذلك.';
  }

  @override
  String get profA11yMotion => 'الحركة';

  @override
  String get profA11yReduceMotion => 'تقليل الحركة';

  @override
  String get profA11yReduceMotionSystem =>
      'مفعّل في إعدادات جهازك، لذا يُبقي Mettafy الشاشة ثابتة بالفعل.';

  @override
  String get profA11yReduceMotionBody =>
      'يوقف الرسوم المتحركة المتكررة ويستبدل الانزلاق بتلاشٍ لطيف.';

  @override
  String get profA11yBreathCount => 'عدّ الأنفاس على الشاشة';

  @override
  String get profA11yBreathCountBody => 'عدّ مرئي بجانب دائرة التنفس.';

  @override
  String get profA11yHearing => 'السمع';

  @override
  String get profA11yCaptions => 'الترجمة النصية مفعّلة افتراضيًا';

  @override
  String get profA11yCaptionsBody => 'لكل جلسة فيديو وتسجيل استشارة.';

  @override
  String get profA11yTranscripts => 'عرض النصوص المكتوبة';

  @override
  String get profA11yTranscriptsBody =>
      'نص مكتوب قابل للقراءة تحت كل جلسة صوتية.';

  @override
  String get profA11ySeeing => 'الرؤية واللمس';

  @override
  String get profA11yContrast => 'تباين عالٍ';

  @override
  String get profA11yContrastBody =>
      'حدود ونصوص أوضح. اللون وحده لا يحمل المعنى أبدًا.';

  @override
  String get profA11yHaptics => 'الاهتزاز';

  @override
  String get profA11yHapticsBody => 'اهتزاز لطيف لإشارات التنفس والتأكيدات.';

  @override
  String get profA11yScreenReaders =>
      'يعمل Mettafy مع TalkBack وVoiceOver والتنقل بلوحة المفاتيح. لكل عنصر تحكم تسمية وإطار تركيز مرئي.';

  @override
  String profA11yPreviewLabel(int percent) {
    return 'معاينة بنسبة $percent بالمئة';
  }

  @override
  String get profA11yPreview => 'معاينة';

  @override
  String get profA11yPreviewTitle => 'أمسيات أكثر هدوءًا';

  @override
  String get profA11yPreviewBody =>
      'سجّلت حالتك في 5 من آخر 7 أيام، والاسترخاء صار يأخذ منك وقتًا أقل.';

  @override
  String get profErrorGeneric => 'حدث خطأ ما. يُرجى المحاولة مجددًا.';

  @override
  String get profYourDetails => 'بياناتك';

  @override
  String get profChangePassword => 'تغيير كلمة المرور';

  @override
  String get profTwoStepSetupTitle => 'إعداد التحقق بخطوتين';

  @override
  String get profNameRequired => 'يُرجى إخبارنا بماذا نناديك';

  @override
  String get profDetailsSaved => 'تم حفظ البيانات';

  @override
  String get profCallYouLabel => 'بماذا نناديك؟';

  @override
  String get profFullName => 'الاسم الكامل';

  @override
  String get profFullNameHelper => 'يظهر للمختص الذي يتم الحجز معه.';

  @override
  String get profChangeEmailNote =>
      'لتغيير بريدك الإلكتروني، يُرجى التواصل مع الدعم.';

  @override
  String get profSave => 'حفظ';

  @override
  String get profCurrentPasswordRequired => 'يُرجى إدخال كلمة المرور الحالية';

  @override
  String get profPasswordRule => '12 حرفًا على الأقل. عبارة قصيرة تفي بالغرض.';

  @override
  String get profPasswordsDiffer => 'كلمتا المرور الجديدتان مختلفتان';

  @override
  String get profPasswordChanged => 'تم تغيير كلمة المرور';

  @override
  String get profCurrentPassword => 'كلمة المرور الحالية';

  @override
  String get profNewPassword => 'كلمة المرور الجديدة';

  @override
  String get profNewPasswordAgain => 'تأكيد كلمة المرور الجديدة';

  @override
  String get profCodeRequired => 'يُرجى إدخال الرمز المكوّن من 6 أرقام';

  @override
  String get profTwoStepOn => 'التحقق بخطوتين مفعّل';

  @override
  String get profTwoStepLoadError => 'تعذّر بدء الإعداد';

  @override
  String get profTwoStepStep1 =>
      '1. في تطبيق مصادقة (مثل Google Authenticator أو Microsoft Authenticator)، يمكن إضافة حساب واختيار إدخال مفتاح الإعداد.';

  @override
  String get profSetupKeyCaption => 'مفتاح الإعداد · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return 'مفتاح الإعداد $key';
  }

  @override
  String get profCopySetupKey => 'نسخ مفتاح الإعداد';

  @override
  String get profKeyCopied => 'تم نسخ المفتاح';

  @override
  String get profTwoStepTimeBased =>
      'عند السؤال، يُرجى اختيار «time based» (حسب الوقت). يُرجى إبقاء هذا المفتاح سريًا.';

  @override
  String get profTwoStepStep2 =>
      '2. إدخال الرمز المكوّن من 6 أرقام الذي يعرضه التطبيق.';

  @override
  String get profCode => 'الرمز';

  @override
  String get profChecking => 'جارٍ التحقق…';

  @override
  String get profTurnOn => 'تفعيل';

  @override
  String get profConsentsLoadError => 'تعذّر تحميل موافقاتك';

  @override
  String get profCheckConnection => 'يُرجى التحقق من الاتصال والمحاولة مجددًا.';

  @override
  String get profConsentsIntro =>
      'إيقاف الموافقة يوقف ذلك الاستخدام من الآن فصاعدًا. ولا يحذف ما هو مخزن بالفعل؛ يمكن ذلك من «الخصوصية والبيانات».';

  @override
  String get profAuditTrail => 'سجل التدقيق';

  @override
  String get profAuditTrailBody => 'كل اختيار قمت به، الأحدث أولًا.';

  @override
  String get profShowFewer => 'عرض أقل';

  @override
  String profShowAllChanges(int count) {
    return 'عرض كل التغييرات ($count)';
  }

  @override
  String get profConsentOffPersonalisation =>
      'ستتوقف الاقتراحات والروتين عن التكيّف معك، وتتوقف الاتجاهات عن التحديث. يبقى روتينك كما هو.';

  @override
  String profConsentOffClinical(String pro) {
    return 'لن يرى $pro بعد الآن أي شيء شاركته. يبقى موعدك محجوزًا.';
  }

  @override
  String get profConsentOffAi =>
      'ستتوقف قراءة الرفيق لنتائجك وتسجيلات حالتك. ويبقى الحديث معك بشكل عام ممكنًا.';

  @override
  String get profConsentOffAudio =>
      'لن يكون تسجيل الحالة بالصوت متاحًا. يمكنك الكتابة دائمًا بدلًا من ذلك.';

  @override
  String get profConsentOffVideo =>
      'لن يكون تسجيل الحالة بالفيديو متاحًا. لا شيء آخر يتغير.';

  @override
  String get profConsentOffReminders =>
      'سيتوقف Mettafy عن إرسال التذكيرات إليك. تبقى تأكيدات الحجز تصل عبر البريد الإلكتروني.';

  @override
  String get profConsentOffImprovement =>
      'لن تُستخدم بياناتك مجهولة الهوية بعد الآن للبحث أو لتحسين Mettafy.';

  @override
  String profConsentTurnOffTitle(String consent) {
    return 'إيقاف $consent؟';
  }

  @override
  String get profTurnOff => 'إيقاف';

  @override
  String get profKeepOn => 'الإبقاء مفعّلًا';

  @override
  String profConsentTurnedOnToast(String consent) {
    return 'تم تفعيل $consent. سُجّل ذلك في سجل التدقيق.';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return 'تم إيقاف $consent. سُجّل ذلك في سجل التدقيق.';
  }

  @override
  String get profRequired => 'مطلوب';

  @override
  String get profStatusOn => 'مفعّل';

  @override
  String get profStatusOff => 'متوقف';

  @override
  String profStatusOnSince(String stamp, String via) {
    return 'مفعّل منذ $stamp · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return 'متوقف منذ $stamp · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return 'إخفاء سجل $consent';
  }

  @override
  String profShowHistoryOf(String consent) {
    return 'عرض سجل $consent';
  }

  @override
  String get profHistory => 'السجل';

  @override
  String get profConsentRequiredNote =>
      'ضرورية طالما لديك حساب. لسحبها، يمكنك حذف حسابك من «الخصوصية والبيانات».';

  @override
  String get profTurnedOn => 'تم التفعيل';

  @override
  String get profTurnedOff => 'تم الإيقاف';

  @override
  String profConsentTurnedOn(String consent) {
    return 'تم تفعيل $consent';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return 'تم إيقاف $consent';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => 'إيقاف كل التذكيرات مؤقتًا';

  @override
  String get profPauseAllOn =>
      'متوقفة مؤقتًا حتى إعادة تفعيلها. تبقى تأكيدات الحجز تصل عبر البريد الإلكتروني.';

  @override
  String get profPauseAllOff => 'استراحة من كل التذكيرات. لا يضيع شيء.';

  @override
  String get profRoutineReminders => 'تذكيرات الروتين';

  @override
  String get profRoutineRemindersBody => 'تذكير لطيف واحد لكل جزء من يومك.';

  @override
  String profSlotReminder(String slot) {
    return 'تذكير $slot';
  }

  @override
  String get profOtherNotifications => 'إشعارات أخرى';

  @override
  String get profQuietHours => 'ساعات الهدوء';

  @override
  String get profQuietHoursBody => 'لا تذكيرات بين هذين الوقتين.';

  @override
  String get profQuietFrom => 'من';

  @override
  String get profQuietStart => 'بداية ساعات الهدوء';

  @override
  String get profQuietUntil => 'حتى';

  @override
  String get profQuietEnd => 'نهاية ساعات الهدوء';

  @override
  String get profLockScreenNote =>
      'لا تعرض الإشعارات أبدًا النتائج أو أسماء المختصين أو نص المحادثات على شاشة القفل.';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return 'وقت تذكير $slot، $time. تغيير';
  }

  @override
  String get profOwnDataTitle => 'بياناتك ملكك';

  @override
  String get profOwnDataBody =>
      'لا يرى المختص نتائجك إلا بعد مشاركتها لاستشارة محجوزة، ويفقد الوصول عند إيقاف المشاركة.';

  @override
  String get profRequestsLoadError => 'تعذّر تحميل طلبات بياناتك';

  @override
  String get profYourData => 'بياناتك';

  @override
  String get profSeeWhatWeHold => 'عرض ما نحتفظ به';

  @override
  String get profSeeWhatWeHoldSub => 'كل نوع من البيانات في حسابك';

  @override
  String get profManageConsents => 'إدارة الموافقات';

  @override
  String get profManageConsentsSub => 'تفعيل أو إيقاف كل استخدام لبياناتك';

  @override
  String get profDeleteOneStep => 'الحذف بخطوة واحدة';

  @override
  String get profDeleteOneStepBody =>
      'كل من هذه يُحذف فورًا، من هذا الجهاز ومن خوادمنا.';

  @override
  String get profKeptRecordings => 'التسجيلات المحفوظة';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary. تبقى ملخصات تسجيل الحالة';
  }

  @override
  String get profEverySavedConversation => 'كل محادثة محفوظة';

  @override
  String get profEveryResult => 'كل نتيجة';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary. تُسحب النسخ المشاركة أيضًا';
  }

  @override
  String get profDeletionRequested => 'تم طلب الحذف';

  @override
  String get profDeleteAccountData => 'حذف حسابي وبياناتي';

  @override
  String profCancelBefore(String date) {
    return 'يمكن الإلغاء في أي وقت قبل $date';
  }

  @override
  String get profDeleteAccountDataSub =>
      'يكتمل بعد 30 يومًا من الطلب، ما لم يُلغَ';

  @override
  String get profDeleteConfirmTitle => 'حذف حسابك وبياناتك؟';

  @override
  String get profDeleteConfirmBody =>
      'سنحذف حسابك بعد 30 يومًا من اليوم. حتى ذلك الحين يمكنك تسجيل الدخول وإلغاء الطلب. بعد ذلك تنتقل بياناتك من Mettafy إلى تخزين آمن: سجّل الدخول بالبريد الإلكتروني وكلمة المرور نفسيهما لاستعادتها، أو اطلب منا مسحها نهائيًا.';

  @override
  String get profRequestDeletion => 'طلب الحذف';

  @override
  String get profKeepMyAccount => 'الإبقاء على حسابي';

  @override
  String get profDeletionRequestedToast =>
      'تم طلب الحذف. للإلغاء، يمكنك تسجيل الدخول خلال 30 يومًا.';

  @override
  String get profWhatWeHold => 'ما نحتفظ به';

  @override
  String get profLoadErrorThis => 'تعذّر تحميل هذا';

  @override
  String get profWhatWeHoldNote =>
      'لرؤية المحتوى، يمكنك تصدير نسخة. لا شيء هنا يُستخدم لتدريب نماذج AI.';

  @override
  String get profYourExport => 'ملف التصدير';

  @override
  String profExportCopied(int kb) {
    return 'نسخة من بياناتك (JSON، $kb كيلوبايت) في الحافظة. يمكنك لصقها في ملف للاحتفاظ بها.';
  }

  @override
  String get profNotIncludedYet => 'غير مضمَّن بعد';

  @override
  String get profDone => 'تم';

  @override
  String get profExportCopy => 'تصدير نسخة';

  @override
  String get profExportCopySub => 'ملف يحتوي كل ما في حسابك';

  @override
  String get profExportRequested => 'تم طلب التصدير';

  @override
  String get profExportPreparing => 'جارٍ تجهيز ملف التصدير';

  @override
  String profExportPreparingSub(String date) {
    return 'طُلب في $date. لمسة للتحقق من جاهزيته.';
  }

  @override
  String get profCancel => 'إلغاء';

  @override
  String get profCancelExport => 'إلغاء التصدير';

  @override
  String get profExportCancelled => 'تم إلغاء التصدير';

  @override
  String get profExportReady => 'ملف التصدير جاهز';

  @override
  String get profExportAvailable7 => 'متاح لمدة 7 أيام';

  @override
  String profExportAvailableUntil(String date) {
    return 'متاح حتى $date';
  }

  @override
  String get profRemove => 'إزالة';

  @override
  String get profRemoveExport => 'إزالة ملف التصدير هذا';

  @override
  String get profExportRemoved => 'تمت إزالة ملف التصدير';

  @override
  String get profDownload => 'تنزيل';

  @override
  String profDeleteWhatTitle(String what) {
    return 'حذف $what؟';
  }

  @override
  String get profDeleteWhatBody =>
      'لا يمكن التراجع عن ذلك. يبقى كل شيء آخر كما هو.';

  @override
  String get profDelete => 'حذف';

  @override
  String profDeletedToast(String what) {
    return 'تم حذف $what';
  }

  @override
  String get profDeleting => 'جارٍ الحذف…';

  @override
  String profDeleteWhatLabel(String what) {
    return 'حذف $what';
  }

  @override
  String get profDeletionCancelled => 'تم إلغاء الحذف. لم يُزل أي شيء.';

  @override
  String profDeletionPendingTitle(String date) {
    return 'سيُحذف حسابك في $date';
  }

  @override
  String get profDeletionPendingBody =>
      'حتى ذلك الحين يعمل كل شيء كالمعتاد. يمكنك الإلغاء إذا غيّرت رأيك.';

  @override
  String get profCancelDeletion => 'إلغاء طلب الحذف';

  @override
  String get profRetentionTitle => 'مدة احتفاظنا بالبيانات';

  @override
  String get profWhoSeesTitle => 'من يمكنه رؤية ماذا';

  @override
  String profSees(String what) {
    return 'يرى: $what';
  }

  @override
  String profNever(String what) {
    return 'لا يرى أبدًا: $what';
  }

  @override
  String get profNoGrants => 'حاليًا لا يمكن لأي مختص رؤية أي شيء من بياناتك.';

  @override
  String get profGrantPaused =>
      'متوقف مؤقتًا. المشاركة مع المختصين متوقفة في «الموافقات»';

  @override
  String profGrantSees(String categories) {
    return 'يرى $categories';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return 'يرى $categories · حتى $date';
  }

  @override
  String get profGrantsError =>
      'تعذّر التحقق ممن لديه صلاحية الوصول. إعادة المحاولة';

  @override
  String get profFreePlan => 'الخطة المجانية';

  @override
  String profSince(String date) {
    return 'منذ $date';
  }

  @override
  String get profEditProfile => 'تعديل الملف الشخصي';

  @override
  String get profPrivacyButton => 'الخصوصية';

  @override
  String get profYourGoals => 'أهدافك';

  @override
  String get profEdit => 'تعديل';

  @override
  String get profGoalsBody => 'تشكّل هذه روتينك واقتراحاتك.';

  @override
  String get profGoalsEmpty =>
      'لم تُختر أهداف. تبقى الاقتراحات عامة حتى اختيار هدف.';

  @override
  String get profGoalsSheetTitle => 'ما الذي يهمك أن يزيد في حياتك؟';

  @override
  String get profGoalsSheetBody =>
      'يمكنك اختيار كل ما يناسبك. هذا يشكّل روتينك.';

  @override
  String get profYourCare => 'رعايتك';

  @override
  String get profAppointments => 'المواعيد';

  @override
  String get profNothingBooked => 'لا حجوزات';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day، $time مع $name';
  }

  @override
  String get profCarePlan => 'خطة الرعاية';

  @override
  String get profCarePlanNone =>
      'يمكن للمختص الخاص بك مشاركة خطة بعد الاستشارة';

  @override
  String profSharedBy(String name) {
    return 'شاركها $name';
  }

  @override
  String get profFindProfessional => 'البحث عن مختص';

  @override
  String get profFindProfessionalSub => 'أطباء نفسيون وأخصائيون نفسيون ومرشدون';

  @override
  String get profMore => 'المزيد';

  @override
  String get profResourcesLinkSub => 'أدلة وأسئلة وخطوط أزمات';

  @override
  String get profSettingsLinkSub => 'الحساب والخصوصية والإشعارات وسهولة الوصول';

  @override
  String get profSignOut => 'تسجيل الخروج';

  @override
  String get profSignOutTitle => 'تسجيل الخروج من Mettafy؟';

  @override
  String get profSignOutBody =>
      'يبقى كل شيء محفوظًا في حسابك. «مساعدة فورية» تعمل دون تسجيل الدخول.';

  @override
  String get profNeedHelpNow => 'بحاجة إلى مساعدة الآن؟';

  @override
  String get profFreeOnEveryPlan => 'مجانية في كل الخطط، دائمًا.';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return 'الاتصال بـ $name، $number';
  }

  @override
  String get profOpenHelpNow => 'فتح «مساعدة فورية»';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title. قراءة $minutes دقيقة.';
  }

  @override
  String profMinRead(int minutes) {
    return 'قراءة $minutes دقيقة';
  }

  @override
  String get profNotMedicalAdvice => 'معلومات عامة، وليست نصيحة طبية.';

  @override
  String get profClose => 'إغلاق';

  @override
  String get profNoGuidesTitle => 'لا أدلة تطابق ذلك';

  @override
  String get profNoGuidesBody =>
      'يمكنك تجربة كلمة أو موضوع مختلف. «مساعدة فورية» دائمًا على بُعد لمسة واحدة.';

  @override
  String get profClearSearch => 'مسح البحث';

  @override
  String get profCancelProTitle => 'إلغاء Mettafy Pro؟';

  @override
  String get profCancelProNoRenew => 'لن تتجدد خطتك.';

  @override
  String profCancelProBody(String date) {
    return 'يبقى Pro مفعّلًا حتى $date، ثم ينتقل حسابك إلى الخطة المجانية. لا يُحذف أي شيء، وتبقى مساعدة الأزمات مجانية.';
  }

  @override
  String get profKeepPro => 'الإبقاء على Pro';

  @override
  String get profCancelPro => 'إلغاء Pro';

  @override
  String get profProCancelled => 'تم إلغاء Pro';

  @override
  String profProCancelledUntil(String date) {
    return 'تم إلغاء Pro. يبقى مفعّلًا حتى $date.';
  }

  @override
  String get profCrisisFreeTitle => 'مساعدة الأزمات مجانية دائمًا';

  @override
  String get profCrisisFreeBody =>
      '«مساعدة فورية» وخطوط الأزمات وتمارين التهدئة لا تحتاج أبدًا إلى اشتراك، في أي خطة، مع تسجيل الدخول أو دونه. كما أن تسجيل الحالة ومواعيدك وتصدير بياناتك أو حذفها ليست أبدًا حكرًا على Pro.';

  @override
  String profYearlySave(int percent) {
    return 'سنوي · توفير $percent%';
  }

  @override
  String get profYearly => 'سنوي';

  @override
  String get profMonthly => 'شهري';

  @override
  String get profPlanFree => 'مجانية';

  @override
  String get profPerAlways => 'دائمًا';

  @override
  String get profPerYear => 'سنويًا';

  @override
  String get profPerMonth => 'شهريًا';

  @override
  String profAboutPerMonth(String amount) {
    return 'نحو $amount شهريًا';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return 'توفير $amount مقارنةً بالخطة الشهرية';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return 'توفير $amount مقارنةً بـ 12 × $monthly';
  }

  @override
  String get profPrepaidNote => 'مدفوعة مسبقًا: لا تتجدد تلقائيًا.';

  @override
  String get profPaymentsUnavailable => 'المدفوعات غير متاحة الآن.';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'إضافة $months شهر',
      many: 'إضافة $months شهرًا',
      few: 'إضافة $months أشهر',
      two: 'إضافة شهرين',
      one: 'إضافة شهر واحد',
    );
    return '$_temp0';
  }

  @override
  String get profGetProYearly => 'الاشتراك في Pro سنويًا';

  @override
  String get profGetProMonthly => 'الاشتراك في Pro شهريًا';

  @override
  String get profConsultSeparate => 'الاستشارات منفصلة';

  @override
  String profConsultSubPro(String percent) {
    return 'تُدفع لكل حجز. يمنحك Pro خصم $percent%، ويحصل المختص على أجره كاملًا.';
  }

  @override
  String profConsultSubFree(String percent) {
    return 'تُدفع لكل حجز، في أي خطة. يمنحك Pro خصم $percent%.';
  }

  @override
  String profEndsRenewYearly(String date) {
    return 'تنتهي في $date · التجديد سنويًا';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return 'تنتهي في $date · التجديد شهريًا';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return 'تنتهي خطتك في $date، كما اخترت.';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months شهر',
      many: '$months شهرًا',
      few: '$months أشهر',
      two: 'شهرين',
      one: 'شهرًا واحدًا',
    );
    return 'التجديد يضيف $_temp0 بدءًا من $date ويُبقي خصم $percent% على الاستشارات. ولا يضيع شيء مما حفظته في كل الأحوال.';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return 'التجديد سنويًا · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return 'التجديد شهريًا · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return 'ملغاة. يبقى Pro مفعّلًا حتى $date، ثم ينتقل حسابك إلى الخطة المجانية.';
  }

  @override
  String profPaidUntilYearly(String date) {
    return 'مدفوعة حتى $date (خطة سنوية). لا تتجدد تلقائيًا؛ يمكنك إضافة وقت متى شئت.';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return 'مدفوعة حتى $date (خطة شهرية). لا تتجدد تلقائيًا؛ يمكنك إضافة وقت متى شئت.';
  }

  @override
  String get profBillingHistory => 'سجل الفواتير';

  @override
  String get profNoPayments =>
      'لا مدفوعات بعد. تظهر هنا إيصالات Pro والاستشارات.';

  @override
  String profReceipt(String id) {
    return 'الإيصال $id';
  }

  @override
  String get profDemoNoMoney => 'تجريبي، لم تُحوَّل أي أموال';

  @override
  String get profStatusPaid => 'مدفوع';

  @override
  String get profStatusRefunded => 'مسترد';

  @override
  String get profStatusFailed => 'فشل';

  @override
  String get profStatusPending => 'قيد التأكيد';

  @override
  String get profYourPlan => 'خطتك';

  @override
  String get profMoreSupport => 'مزيد من الدعم';

  @override
  String get profProfileWebSubtitle => 'بياناتك وأهدافك وكل ما يتعلق برعايتك.';

  @override
  String get profResourcesWebSubtitle =>
      'أدلة راجعها مختصون سريريون، وإجابات عن أسئلة شائعة، وأشخاص للاتصال بهم.';

  @override
  String get profHelpNowAlwaysFree => 'مساعدة فورية، مجانية دائمًا';

  @override
  String get profSettingsWebSubtitle =>
      'حسابك وخصوصيتك وطريقة عمل Mettafy من أجلك.';

  @override
  String get profDetailName => 'الاسم';

  @override
  String get profDetailEmail => 'البريد الإلكتروني';

  @override
  String get profDetailPhone => 'الهاتف';

  @override
  String get profDetailAge => 'العمر';

  @override
  String get profNotAdded => 'غير مضاف';

  @override
  String get profAgeConfirmed => 'بالغ، 18 عامًا أو أكثر (مؤكد)';

  @override
  String get profAgeNotConfirmed => 'غير مؤكد';

  @override
  String get profMemberSince => 'عضو منذ';

  @override
  String get profSignInSecurity => 'تسجيل الدخول والأمان';

  @override
  String get profTwoStep => 'التحقق بخطوتين';

  @override
  String get profTwoStepOnBody =>
      'مفعّل. نطلب رمزًا من تطبيق المصادقة عند تسجيل الدخول.';

  @override
  String get profTwoStepOffBody => 'طلب رمز من تطبيق مصادقة عند تسجيل الدخول.';

  @override
  String get profTwoStepOffToast =>
      'لإيقاف التحقق بخطوتين، يُرجى التواصل مع الدعم. فهو يُبقي حسابك أكثر أمانًا.';

  @override
  String get profAppLock => 'القفل بعد عدم النشاط';

  @override
  String get profAppLockBody => 'طلب البصمة أو رمز PIN بعد 5 دقائق من الغياب.';

  @override
  String get profBlurPreview => 'الإخفاء في مبدّل التطبيقات';

  @override
  String get profBlurPreviewBody => 'تمويه Mettafy عند التنقل بين التطبيقات.';

  @override
  String get profSignedInDevices => 'الأجهزة المسجّل الدخول عليها';

  @override
  String get profThisDevice => 'هذا الجهاز';

  @override
  String get profDeleteAccount => 'حذف الحساب';

  @override
  String get profDeleteAccountSub => 'طلب حذف حسابك وبياناتك';

  @override
  String get profThemeLight => 'فاتح';

  @override
  String get profThemeLightBody => 'أسطح ساطعة، للنهار';

  @override
  String get profThemeDark => 'داكن';

  @override
  String get profThemeDarkBody => 'أسطح داكنة متدرجة، أريح في الليل';

  @override
  String get profThemeMatchDevice => 'مطابقة جهازي';

  @override
  String get profThemeMatchDeviceBody => 'يتبع إعداد هاتفك أو حاسوبك';

  @override
  String get profThemeSystem => 'النظام';

  @override
  String profOpensHere(String what) {
    return 'يُفتح $what هنا';
  }

  @override
  String get profGuidesAndQuestions => 'أدلة وأسئلة';

  @override
  String get profGuidesAndQuestionsSub => 'مقالات وإجابات وموارد للأزمات';

  @override
  String get profContactSupport => 'التواصل مع الدعم';

  @override
  String get profContactSupportSub => 'نرد عادةً خلال يوم عمل واحد';

  @override
  String get profReportProblem => 'الإبلاغ عن مشكلة';

  @override
  String get profLegal => 'الشؤون القانونية';

  @override
  String get profTerms => 'شروط الاستخدام';

  @override
  String get profPrivacyNotice => 'إشعار الخصوصية';

  @override
  String get profClinicalSafety => 'بيان السلامة السريرية';

  @override
  String get profLicences => 'تراخيص المصادر المفتوحة';

  @override
  String profVersion(String version) {
    return 'الإصدار $version';
  }

  @override
  String get safetyEmergencyServicesName => 'خدمات الطوارئ';

  @override
  String get safetyEmergencyServicesDetail =>
      'إذا كنت في خطر الآن، أو إذا كانت أفكار إيذاء نفسك قد تدفعك إلى التصرف بناءً عليها.';

  @override
  String get safetyCrisisLineDetail =>
      'دعم مجاني وسري من مرشدين مدرَّبين، تديره حكومة الهند. يمكنك التحدث بلغتك.';

  @override
  String safetyCallNumber(String number) {
    return 'الاتصال بالرقم $number';
  }

  @override
  String get safetyTrustedMessage =>
      'لست بخير الآن وأحتاج إلى من يكون معي. هل يمكنك الاتصال بي أو المجيء إليّ؟';

  @override
  String get safetyCrisisTitle => 'لست وحدك';

  @override
  String get safetyCrisisIntro =>
      'إذا شعرت أن الأمور أكثر مما تحتمل الآن، فيُرجى التواصل مع شخص ما. لا حاجة إلى الكلمات المناسبة، ولا يلزمك شرح كل شيء.';

  @override
  String get safetyCrisisHeader => 'مساعدة فورية';

  @override
  String get safetyCrisisClose => 'إغلاق المساعدة الفورية';

  @override
  String safetyNumberSemantics(String digits) {
    return 'الرقم $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action، $name';
  }

  @override
  String get safetyTrustedTitle => 'التحدث إلى شخص موثوق';

  @override
  String get safetyTrustedBody =>
      'صديق، أو أحد أفراد العائلة، أو جار، أو زميل. يمكنك الطلب منه أن يتصل بك أو أن يبقى معك لبعض الوقت.';

  @override
  String get safetyTrustedEyebrow => 'رسالة يمكنك إرسالها';

  @override
  String safetyQuoted(String text) {
    return '«$text»';
  }

  @override
  String get safetyTrustedCopy => 'نسخ هذه الرسالة';

  @override
  String get safetyTrustedCopied => 'تم نسخ الرسالة. يمكنك لصقها في أي محادثة.';

  @override
  String get safetyGroundTitle => 'تمرين تهدئة لحظة واحدة';

  @override
  String get safetyGroundBody =>
      'خمسة أشياء يمكنك رؤيتها، وأربعة يمكنك سماعها، وثلاثة يمكنك لمسها. 3 دقائق، والعينان مفتوحتان.';

  @override
  String get safetyGroundSemantics =>
      'تمرين تهدئة لحظة واحدة. الحواس الخمس، 3 دقائق.';

  @override
  String get safetyNoteFree =>
      'المساعدة الفورية مجانية للجميع، في كل الخطط. ولا تحتاج أبدًا إلى اشتراك.';

  @override
  String get safetyNoteNotEmergency =>
      'Mettafy ليس خدمة طوارئ ولا يراقب المحادثات. خارج الهند، يُرجى الاتصال برقم الطوارئ المحلي.';

  @override
  String get wellTagBeginner => 'للمبتدئين';

  @override
  String get wellTagGentle => 'لطيف';

  @override
  String get wellTagChair => 'على الكرسي';

  @override
  String get wellTagRestorative => 'استشفائي';

  @override
  String get wellTagMobility => 'مرونة الحركة';

  @override
  String get wellTagMorning => 'صباحي';

  @override
  String get wellTagEvening => 'مسائي';

  @override
  String get wellCatYoga => 'اليوغا';

  @override
  String get wellCatMeditation => 'التأمل';

  @override
  String get wellCatBreathing => 'التنفس';

  @override
  String wellStageOwnPace(String step) {
    return '$step. بالسرعة المناسبة لك.';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return 'شهيق $inhale ث · زفير $exhale ث';
  }

  @override
  String get wellNeedsYoga => 'سجادة أو كرسي ثابت، ومساحة كافية لمد ذراعيك.';

  @override
  String get wellNeedsMeditation =>
      'مكان يمكنك الجلوس أو الاستلقاء فيه براحة. سماعات الرأس تساعد.';

  @override
  String get wellNeedsBreathing => 'لا شيء. الجلوس أو الوقوف بأي وضعية مريحة.';

  @override
  String get wellNeedsReflection => 'شيء للكتابة عليه، أو أفكارك فقط.';

  @override
  String get wellNeedsOther => 'لا شيء خاص. يمكن تكييفه مع مساحتك وطاقتك.';

  @override
  String get wellSafetyYoga =>
      'الحركة ضمن مدى مريح. إذا آلمك شيء، فيُرجى تخفيف الحركة أو تخطي تلك الوضعية.';

  @override
  String get wellSafetyBreathing =>
      'يبقى التنفس لطيفًا دون حبسه أبدًا. إذا شعرت بالدوار أو خفة الرأس أو بقلق أكبر، فيُرجى التوقف والتنفس بشكل طبيعي.';

  @override
  String get wellSafetyMeditation =>
      'يمكنك إبقاء عينيك مفتوحتين، أو التحرك، أو التوقف في أي لحظة. إذا كان التركيز على الداخل غير مريح، فيمكنك تجربة خيار بعينين مفتوحتين.';

  @override
  String get wellSafetySleep =>
      'إذا استمرت صعوبة النوم لأسابيع أو أثّرت في أيامك، فمن المفيد التحدث إلى مختص.';

  @override
  String get wellSafetyOther =>
      'كل شيء قابل للتكييف بما يسمح به جسمك وطاقتك اليوم.';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf يدعم هذا التمرين العافية العامة وليس علاجًا.';
  }

  @override
  String get wellPracticeFallback => 'تمرين';

  @override
  String get wellOfflineNotSaved => 'أنت غير متصل. لم يُحفظ هذا التغيير.';

  @override
  String get wellDurationAny => 'أي مدة';

  @override
  String get wellDurationShort => 'أقل من 5 دقائق';

  @override
  String get wellDurationMedium => 'من 5 إلى 15 دقيقة';

  @override
  String get wellDurationLong => 'أكثر من 15 دقيقة';

  @override
  String get wellFormatAny => 'أي شكل';

  @override
  String get wellFormatVideo => 'فيديو';

  @override
  String get wellFormatAudio => 'صوت';

  @override
  String get wellFormatGuided => 'موجَّه';

  @override
  String get wellFormatRead => 'للقراءة';

  @override
  String get wellFeedbackHelpful => 'مفيد';

  @override
  String get wellFeedbackNotHelpful => 'غير مفيد';

  @override
  String get wellFeedbackUncomfortable => 'غير مريح';

  @override
  String get wellFeedbackWorse => 'جعلني أشعر بسوء أكبر';

  @override
  String get wellSleepRestless => 'مضطرب';

  @override
  String get wellSleepOkay => 'لا بأس';

  @override
  String get wellSleepRested => 'مريح';

  @override
  String get wellBreathingTitle => 'التنفس';

  @override
  String get wellForSleep => 'للنوم';

  @override
  String get wellDayFeelsHeavy => 'حين يبدو اليوم ثقيلًا';

  @override
  String get wellDayFeelsHeavySub =>
      'أدوات قصيرة للتوتر، معظمها بعينين مفتوحتين.';

  @override
  String get wellSleepStressTitle => 'النوم والتوتر';

  @override
  String get wellSleepSettings => 'إعدادات النوم';

  @override
  String get wellBack => 'رجوع';

  @override
  String get wellOtherWays => 'طرق أخرى للتمرين';

  @override
  String get wellPreferDifferent => 'تفضيل شيء مختلف؟';

  @override
  String get wellNotToday => 'ليس اليوم؟';

  @override
  String get wellStartSession => 'بدء الجلسة';

  @override
  String get wellExploreTitle => 'استكشاف';

  @override
  String get wellSavedSessions => 'الجلسات المحفوظة';

  @override
  String get wellSearchHint => 'البحث في اليوغا والتنفس والنوم';

  @override
  String get wellSearching => 'جارٍ البحث…';

  @override
  String get wellNoSessionsFound => 'لم يُعثر على جلسات';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جلسة',
      many: '$count جلسة',
      few: '$count جلسات',
      two: 'جلستان',
      one: 'جلسة واحدة',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return 'لا نتائج تطابق «$query»';
  }

  @override
  String get wellNothingMatchesBody =>
      'يمكنك تجربة كلمة أقصر، أو تصفح المكتبة حسب الفئة.';

  @override
  String get wellOpenLibrary => 'فتح المكتبة';

  @override
  String get wellLoadPracticesFailed => 'تعذّر تحميل التمارين';

  @override
  String wellNothingTagged(String tag) {
    return 'لا شيء بوسم «$tag» حاليًا';
  }

  @override
  String get wellNothingTaggedBody =>
      'يمكنك تجربة وسم آخر، أو تصفح المكتبة كاملة.';

  @override
  String get wellBrowseLibrary => 'تصفح المكتبة كاملة';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return 'روتين اليوم، اكتمل $done من $total';
  }

  @override
  String get wellTodaysRoutine => 'روتين اليوم';

  @override
  String wellDoneOf(int done, int total) {
    return 'اكتمل $done من $total';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return 'اكتمل $done من $total · بقي نحو $minutes دقيقة';
  }

  @override
  String get wellLibraryTitle => 'اليوغا والتأمل';

  @override
  String get wellSearchLibrary => 'البحث في المكتبة';

  @override
  String get wellFilters => 'الفلاتر';

  @override
  String wellFiltersCount(int count) {
    return 'الفلاتر · $count';
  }

  @override
  String get wellChairFriendly => 'مناسب للكرسي';

  @override
  String get wellEyesOpen => 'بعينين مفتوحتين';

  @override
  String get wellLoadLibraryFailed => 'تعذّر تحميل المكتبة';

  @override
  String get wellEditRoutine => 'تعديل الروتين';

  @override
  String get wellDone => 'تم';

  @override
  String get wellEditRoutineIntro =>
      'يمكنك اختيار ما يناسب كل جزء من اليوم. لا بأس بترك فترة فارغة.';

  @override
  String get wellSaveRoutine => 'حفظ الروتين';

  @override
  String get wellNothingPlanned => 'لا شيء مخطط له اليوم';

  @override
  String get wellNothingPlannedBody =>
      'لا بأس بيوم حر. يمكنك إضافة شيء صغير إن أردت.';

  @override
  String get wellPlanSomething => 'التخطيط لشيء ما';

  @override
  String get wellNotTodaySwapSkip => 'ليس اليوم؟ استبدال أو تخطٍّ';

  @override
  String get wellMyWellness => 'عافيتي';

  @override
  String get wellBreathingSubtitle =>
      'إيقاع قصير ولطيف يمكنك تغييره في أي وقت. لا حبس للنفس، ولا شيء يجب إتقانه.';

  @override
  String get wellExercises => 'التمارين';

  @override
  String get wellSleepStressSubtitle =>
      'استرخاء هادئ، ونظرة على أسبوعك، وأدوات قصيرة للحظات الأثقل.';

  @override
  String get wellWindDownTime => 'وقت الاسترخاء';

  @override
  String get wellExploreWebSubtitle =>
      'خطتك لليوم، وتمارين لاستكشافها متى أردت.';

  @override
  String get wellSaved => 'المحفوظة';

  @override
  String get wellExploreByNeed => 'الاستكشاف حسب احتياجك';

  @override
  String get wellSessions => 'الجلسات';

  @override
  String get wellSeeAll => 'عرض الكل';

  @override
  String get wellTodaysPlan => 'خطة اليوم';

  @override
  String get wellOpenRoutine => 'فتح الروتين';

  @override
  String get wellNothingPlannedShort => 'لا شيء مخطط له اليوم. لا بأس بيوم حر.';

  @override
  String get wellForThisEvening => 'لهذا المساء';

  @override
  String get wellGentleClose => 'طريقة لطيفة لختام اليوم.';

  @override
  String get wellStart => 'بدء';

  @override
  String wellStartNamed(String title) {
    return 'بدء $title';
  }

  @override
  String get wellDetails => 'التفاصيل';

  @override
  String wellDetailsFor(String title) {
    return 'تفاصيل $title';
  }

  @override
  String get wellClear => 'مسح';

  @override
  String get wellLibrary => 'المكتبة';

  @override
  String get wellLibrarySubtitle =>
      'مناسبة للمبتدئين افتراضيًا، مع نسخ على الكرسي وبعينين مفتوحتين في كل مكان.';

  @override
  String get wellEditEachPart => 'تعديل كل جزء من اليوم';

  @override
  String get wellYourDay => 'يومك';

  @override
  String get wellDailyRoutine => 'الروتين اليومي';

  @override
  String get wellDailyRoutineSubtitle =>
      'خطة قصيرة لليوم، مبنية حول وقتك وطاقتك. يمكنك استبدال أي شيء أو تخطيه.';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get wellYouWillNeed => 'المستلزمات';

  @override
  String get wellThePoses => 'الوضعيات';

  @override
  String get wellWhatHappens => 'ما يحدث';

  @override
  String get wellComfortSafety => 'الراحة والسلامة';

  @override
  String get wellRemoveFromSaved => 'إزالة من المحفوظات';

  @override
  String get wellSaveForLater => 'الحفظ لوقت لاحق';

  @override
  String get wellSavedForLater => 'تم الحفظ لوقت لاحق';

  @override
  String get wellRemovedFromSaved => 'تمت الإزالة من المحفوظات';

  @override
  String get wellLoadPracticeFailed => 'تعذّر تحميل هذا التمرين';

  @override
  String get wellPracticeUnavailable => 'هذا التمرين غير متاح';

  @override
  String get wellPracticeUnavailableBody =>
      'ربما حُدّث أو سُحب بعد المراجعة. في المكتبة جلسات مشابهة.';

  @override
  String get wellOneMinute => 'دقيقة واحدة';

  @override
  String get wellPauseAnywhere => 'وقفة يمكن أخذها في أي مكان';

  @override
  String get wellSixBreaths =>
      'ستة أنفاس بطيئة. بعينين مفتوحتين أو مغمضتين، جلوسًا أو وقوفًا.';

  @override
  String get wellStartOneMinuteReset => 'بدء استراحة الدقيقة الواحدة';

  @override
  String wellBreathCardSemantic(String title, String pattern, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقيقة',
      many: '$minutes دقيقة',
      few: '$minutes دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
    );
    return '$title، $pattern، $_temp0';
  }

  @override
  String wellPatternMinutes(String pattern, int minutes) {
    return '$pattern · $minutes دقيقة';
  }

  @override
  String get wellGentleByDesign => 'لطيف بطبيعته';

  @override
  String get wellGentleByDesignBody =>
      'لا حبس للنفس ولا شيء عنيف. إذا شعرت بالدوار أو خفة الرأس أو بقلق أكبر، فيُرجى التوقف والتنفس بشكل طبيعي.';

  @override
  String get wellPreferNotBreath => 'تفضيل عدم التركيز على التنفس؟';

  @override
  String get wellPreferNotBreathBody =>
      'هذا شائع. التهدئة عبر الحواس تُبقي الانتباه خارج الجسم.';

  @override
  String get wellAll => 'الكل';

  @override
  String get wellLength => 'المدة';

  @override
  String get wellFormat => 'الشكل';

  @override
  String get wellComfort => 'الراحة';

  @override
  String get wellChairFriendlyDesc => 'لكل حركة نسخة جلوسًا.';

  @override
  String get wellEyesOpenDesc =>
      'لا شيء يطلب منك إغماض عينيك أو الانكفاء على الداخل.';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض $count جلسة',
      many: 'عرض $count جلسة',
      few: 'عرض $count جلسات',
      two: 'عرض جلستين',
      one: 'عرض جلسة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => 'لا شيء يطابق هذه الفلاتر';

  @override
  String get wellNoFilterMatchesBody =>
      'يمكنك تجربة فلاتر أقل أو كلمة مختلفة. توجد نسخ على الكرسي وبعينين مفتوحتين لمعظم الجلسات.';

  @override
  String get wellClearFilters => 'مسح الفلاتر';

  @override
  String get wellLoading => 'جارٍ التحميل';

  @override
  String get wellOffline => 'أنت غير متصل';

  @override
  String get wellLoadFailed => 'تعذّر تحميل هذا';

  @override
  String get wellCheckConnection => 'يُرجى التحقق من الاتصال والمحاولة مجددًا.';

  @override
  String get wellLoadRoutineFailed => 'تعذّر تحميل روتين اليوم';

  @override
  String get wellMetaAudioTranscript => 'صوت مع نص مكتوب';

  @override
  String get wellMetaChairOption => 'خيار الكرسي';

  @override
  String get wellMetaEyesOpen => 'بعينين مفتوحتين';

  @override
  String get wellFormatReadShort => 'قراءة';

  @override
  String get wellBadgeChairOption => 'خيار الكرسي';

  @override
  String get wellBadgeEyesOpen => 'بعينين مفتوحتين';

  @override
  String get wellBadgeEyesOpenOption => 'خيار بعينين مفتوحتين';

  @override
  String get wellBadgeCaptions => 'ترجمة نصية';

  @override
  String get wellBadgeTranscript => 'نص مكتوب';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label. $caption';
  }

  @override
  String get wellTileYogaCaption => 'حركة لطيفة، وخيارات الكرسي';

  @override
  String get wellTileMeditationCaption => 'خيارات بعينين مفتوحتين في كل مكان';

  @override
  String get wellTileBreathingCaption => 'إيقاع لطيف، دون حبس للنفس';

  @override
  String get wellTileSleepCaption => 'الاسترخاء والتهدئة';

  @override
  String wellSuggestedBecause(String reason) {
    return 'مقترح بسبب: $reason';
  }

  @override
  String get wellFootnote =>
      'تمارين العافية تدعم العافية العامة. ولا تعالج أي حالة ولا تحل محل الرعاية المتخصصة.';

  @override
  String get wellNothingSaved => 'لا شيء محفوظ بعد';

  @override
  String get wellNothingSavedBody =>
      'بلمسة على علامة الحفظ في أي جلسة، تبقى هنا.';

  @override
  String get wellPause => 'إيقاف مؤقت';

  @override
  String get wellPlay => 'تشغيل';

  @override
  String wellTimeOf(String position, String total) {
    return '$position من $total';
  }

  @override
  String get wellStopWhenever => 'يمكنك التوقف متى احتجت';

  @override
  String get wellUnsafeHelp =>
      'إذا شعرت بعدم الأمان أو بالإرهاق الشديد، يمكنك الحصول على المساعدة الآن. وهي مجانية دائمًا.';

  @override
  String get wellStopSession => 'إيقاف الجلسة';

  @override
  String get wellGetHelpNow => 'الحصول على مساعدة الآن';

  @override
  String get wellClose => 'إغلاق';

  @override
  String get wellOpenPracticeFailed => 'تعذّر فتح هذا التمرين';

  @override
  String get wellLoadingPractice => 'جارٍ تحميل التمرين';

  @override
  String get wellAllDoneToday => 'اكتمل كل شيء لليوم';

  @override
  String wellMinLeftToday(int minutes) {
    return 'بقي نحو $minutes دقيقة اليوم';
  }

  @override
  String get wellNothingElsePlanned => 'لا شيء آخر مخطط له اليوم';

  @override
  String get wellMinimumDay => 'يوم بأقل جهد';

  @override
  String get wellMinimumDayDesc =>
      'يُبقي نشاطًا قصيرًا واحدًا. ويبقى أسبوعك كما هو.';

  @override
  String get wellMinimumDayOn => 'اقتصر اليوم على نشاط قصير واحد';

  @override
  String get wellMinimumDayOff => 'عادت خطتك الكاملة';

  @override
  String get wellMetaAudio => 'صوت';

  @override
  String wellMarkDone(String title) {
    return 'تحديد كمكتمل: $title';
  }

  @override
  String wellMarkNotDone(String title) {
    return 'تحديد كغير مكتمل: $title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title، $meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title، $meta، تم تخطيه لليوم';
  }

  @override
  String get wellSkippedTomorrowFresh => 'تم التخطي لليوم · الغد بداية جديدة';

  @override
  String get wellUndo => 'تراجع';

  @override
  String wellUndoSkip(String title) {
    return 'التراجع عن التخطي: $title';
  }

  @override
  String get wellReplaceOrSkip => 'استبدال أو تخطٍّ';

  @override
  String get wellSwapAudioOnly => 'صوت فقط';

  @override
  String get wellSwapSimilar => 'تأثير مهدئ مشابه';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · $minutes دقيقة. ليس مناسبًا اليوم؟';
  }

  @override
  String wellSwapFor(String title) {
    return 'استبداله بـ $title';
  }

  @override
  String wellSwappedFor(String title) {
    return 'تم الاستبدال بـ $title';
  }

  @override
  String get wellSkipForToday => 'التخطي لليوم';

  @override
  String get wellSkipForTodayDesc => 'لا سلسلة لتنقطع. الغد بداية جديدة.';

  @override
  String get wellSkippedToast => 'تم التخطي لليوم. لم يضع شيء.';

  @override
  String get wellEditWholeRoutine => 'تعديل الروتين بالكامل';

  @override
  String wellChooseFor(String slot) {
    return 'اختيار نشاط لفترة $slot';
  }

  @override
  String get wellLoadOptionsFailed => 'تعذّر تحميل الخيارات';

  @override
  String get wellNothingSuitsSlot => 'لا شيء يناسب هذه الفترة حاليًا';

  @override
  String get wellLeavingFreeFine => 'لا بأس بتركها فارغة.';

  @override
  String wellLeaveSlotFree(String slot) {
    return 'ترك فترة $slot فارغة';
  }

  @override
  String get wellSlotIntentMorning =>
      'الصباح · من 3 إلى 10 دقائق. بداية سهلة مع بعض الحركة.';

  @override
  String get wellSlotIntentMidday =>
      'الظهيرة · من 2 إلى 5 دقائق. وقفة تتناسب مع العمل.';

  @override
  String get wellSlotIntentAfternoon =>
      'بعد الظهر · من 5 إلى 15 دقيقة. شيء نشط أو ذو معنى.';

  @override
  String get wellSlotIntentEvening =>
      'المساء · من 5 إلى 15 دقيقة. انتقال لطيف للخروج من أجواء اليوم.';

  @override
  String get wellSlotIntentBeforeSleep =>
      'قبل النوم · من 3 إلى 10 دقائق. يدعم موعد نوم ثابتًا.';

  @override
  String wellAddSomethingFor(String slot) {
    return 'إضافة شيء لفترة $slot';
  }

  @override
  String get wellFreeSlotFine => 'اختياري. لا بأس بفترة فارغة.';

  @override
  String get wellChange => 'تغيير';

  @override
  String wellChangeSlotActivity(String slot) {
    return 'تغيير نشاط فترة $slot';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return 'إزالة من فترة $slot';
  }

  @override
  String wellSlotNowFree(String slot) {
    return 'فترة $slot فارغة الآن';
  }

  @override
  String get wellLighterDay => 'يوم أخف';

  @override
  String get wellLighterDayBody =>
      'بقية خطة اليوم في استراحة، ولم تضع. يمكنك إيقاف ذلك متى شئت.';

  @override
  String get wellTodayDone => 'انتهى اليوم';

  @override
  String get wellRestIsPlan => 'الراحة جزء من الخطة أيضًا.';

  @override
  String get wellHowPlanned => 'كيف خُطط لليوم';

  @override
  String get wellHowPlannedGoals => 'من أهدافك: أمسيات أهدأ وتوتر يومي أقل.';

  @override
  String get wellHowPlannedTime =>
      'بحسب الوقت الذي ذكرت أنه متاح لك في أيام الأسبوع.';

  @override
  String get wellHowPlannedRatings =>
      'مبني على ما قيّمته مفيدًا، وأقل مما لم يكن كذلك.';

  @override
  String get wellHowPlannedNoStreak =>
      'التخطي لا يُحسب ضدك أبدًا. لا توجد سلسلة لتنقطع.';

  @override
  String get wellTonight => 'الليلة';

  @override
  String get wellTonightWindDownOn => 'الليلة · الاسترخاء مفعّل';

  @override
  String get wellTakeItSlowly => 'على مهل';

  @override
  String wellWindDownStartsAt(String time) {
    return 'يبدأ الاسترخاء في $time';
  }

  @override
  String get wellWindDownOnBody =>
      'أضواء خافتة، وهاتف صامت. يمكنك بدء مسح الجسم متى شئت، أو الاكتفاء بالراحة.';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return 'نحو $minutes دقيقة، تنتهي بإطفاء الأنوار في $time.';
  }

  @override
  String get wellBeginBodyScan => 'بدء مسح الجسم';

  @override
  String get wellEndWindDown => 'إنهاء الاسترخاء';

  @override
  String get wellStartWindDownNow => 'بدء الاسترخاء الآن';

  @override
  String get wellWindDownChecklist => 'قائمة الاسترخاء';

  @override
  String get wellHowDidYouSleep => 'كيف كان نومك؟';

  @override
  String get wellLastNight => 'الليلة الماضية';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return '$hours س $minutes د';
  }

  @override
  String get wellLoadSleepWeekFailed => 'تعذّر تحميل أسبوع نومك';

  @override
  String get wellRateFewNights => 'بعد تقييم بضع ليالٍ، يظهر أسبوعك هنا.';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return 'النوم هذا الأسبوع، بين $low و$high في الليلة';
  }

  @override
  String wellSleepAverage(String average) {
    return 'المتوسط هذا الأسبوع $average، من تسجيلات حالتك.';
  }

  @override
  String get wellSteadyBedtimeFallback => 'لماذا يساعد موعد النوم الثابت';

  @override
  String wellMinRead(int minutes) {
    return 'قراءة $minutes دقيقة';
  }

  @override
  String get wellPoorSleepTitle => 'إذا استمر النوم السيئ';

  @override
  String get wellPoorSleepBody =>
      'حين تستمر صعوبة النوم لأسابيع أو تؤثر في أيامك، يمكن لمختص المساعدة في معرفة السبب. هذه التمارين تدعم الروتين، ولا تعالج الأرق.';

  @override
  String get wellFindHelp => 'البحث عن مساعدة';

  @override
  String get wellWindDownReminder =>
      'تذكير لطيف قبل إطفاء الأنوار بـ 20 دقيقة. يبقى هادئًا ولا يتكرر أبدًا.';

  @override
  String wellStartAt(String time) {
    return 'البدء في $time';
  }

  @override
  String wellLightsOutAt(String time) {
    return 'إطفاء الأنوار في $time';
  }

  @override
  String get wellBreatheIn => 'شهيق';

  @override
  String get wellBreatheOut => 'زفير';

  @override
  String get wellBreatheRest => 'راحة';

  @override
  String get wellPaused => 'متوقف مؤقتًا';

  @override
  String get wellSlower => 'أبطأ';

  @override
  String get wellFaster => 'أسرع';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return 'إيقاعك: $inhale ثوانٍ شهيق، $exhale ثوانٍ زفير';
  }

  @override
  String get wellYourPace => 'إيقاعك';

  @override
  String get wellResume => 'استئناف';

  @override
  String get wellFinish => 'إنهاء';

  @override
  String get wellLightHeaded =>
      'خفة في الرأس؟ يُرجى التوقف والتنفس بشكل طبيعي.';

  @override
  String get wellTryGrounding => 'تجربة التهدئة بدلًا من ذلك';

  @override
  String get wellStopAndClose => 'الإيقاف والإغلاق';

  @override
  String get wellSafetyInfo => 'معلومات السلامة';

  @override
  String get wellBreathStopInfo =>
      'يبقى التنفس لطيفًا دون حبسه أبدًا. إذا شعرت بالدوار أو خفة الرأس أو ضيق التنفس أو الهلع أو بضيق أكبر، فيُرجى التوقف والتنفس بشكل طبيعي.';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return 'الشهيق أثناء العدّ على «$inCue»، والزفير على «$outCue». عبر الأنف إن كان ذلك مريحًا.';
  }

  @override
  String get wellBreathHow =>
      'شهيق مع اتساع الدائرة، وزفير مع انكماشها. التنفس عبر الأنف إن كان ذلك مريحًا.';

  @override
  String get wellTranscript => 'النص المكتوب';

  @override
  String get wellSleepTimer => 'مؤقت النوم';

  @override
  String get wellSleepTimerOff => 'متوقف · التشغيل حتى النهاية';

  @override
  String wellPauseAfter(int minutes) {
    return 'إيقاف مؤقت بعد $minutes دقيقة';
  }

  @override
  String get wellCloseSession => 'إغلاق الجلسة';

  @override
  String get wellCaptionsOn => 'الترجمة النصية مفعّلة';

  @override
  String get wellCaptionsOff => 'الترجمة النصية متوقفة';

  @override
  String get wellClosePlayer => 'إغلاق المشغّل';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'مؤقت النوم، $minutes دقيقة',
      many: 'مؤقت النوم، $minutes دقيقة',
      few: 'مؤقت النوم، $minutes دقائق',
      two: 'مؤقت النوم، دقيقتان',
      one: 'مؤقت النوم، دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String wellPoseOf(int current, int total) {
    return 'الوضعية $current من $total';
  }

  @override
  String wellStageOf(int current, int total) {
    return 'المرحلة $current من $total';
  }

  @override
  String wellSeated(String line) {
    return 'جلوسًا: $line';
  }

  @override
  String get wellBack10 => 'رجوع 10 ثوانٍ';

  @override
  String get wellForward10 => 'تقديم 10 ثوانٍ';

  @override
  String get wellStandingVersion => 'النسخة وقوفًا';

  @override
  String get wellChairVersion => 'النسخة على الكرسي';

  @override
  String get wellNextPose => 'الوضعية التالية';

  @override
  String get wellBackgroundSound => 'صوت الخلفية';

  @override
  String get wellBackgroundSoundOn => 'صوت الخلفية مفعّل';

  @override
  String get wellBackgroundSoundOff => 'صوت الخلفية متوقف';

  @override
  String wellPlaybackSpeed(String speed) {
    return 'سرعة التشغيل $speed';
  }

  @override
  String get wellSafetyWhenStop => 'السلامة: متى يجب التوقف';

  @override
  String get wellPainDizziness => 'ألم أو دوار أو ضيق؟';

  @override
  String get wellStopAnyTime => 'يمكنك التوقف في أي وقت';

  @override
  String get wellHideTranscript => 'إخفاء النص المكتوب';

  @override
  String wellVideoSemantic(String title) {
    return 'فيديو $title';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return 'فيديو $title، النسخة على الكرسي';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time، $title. $line';
  }

  @override
  String get wellRestWell => 'نومًا هانئًا';

  @override
  String get wellNicelyDone => 'عمل رائع';

  @override
  String get wellAnyPracticeCounts => 'أي تمرين له قيمته.';

  @override
  String get wellEverythingToday => 'هذا كل شيء لليوم.';

  @override
  String wellProgressToday(String done, String total) {
    return 'هذا $done من $total لليوم.';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'لا شيء',
      '1': 'واحد',
      '2': 'اثنان',
      '3': 'ثلاثة',
      '4': 'أربعة',
      '5': 'خمسة',
      '6': 'ستة',
      '7': 'سبعة',
      '8': 'ثمانية',
      'other': '$n',
    });
    return '$_temp0';
  }

  @override
  String wellDoneBody(String title, int minutes, String progress) {
    return '$title · $minutes دقيقة. $progress';
  }

  @override
  String wellDoneBodyQuiet(String title, int minutes, String progress) {
    return '$title · $minutes دقيقة. $progress لا شيء آخر لفعله الليلة.';
  }

  @override
  String get wellStoppingFine => 'التوقف مقبول دائمًا';

  @override
  String wellPractisedFor(int minutes) {
    return 'مدة تمرينك $minutes دقيقة. وهذا يُحسب، إن أردت.';
  }

  @override
  String get wellListeningIsPractice => 'الإصغاء إلى احتياجاتك جزء من التمرين.';

  @override
  String get wellCountItToday => 'احتسابه لليوم';

  @override
  String get wellBackToToday => 'العودة إلى اليوم';

  @override
  String get wellTalkWithCompanion => 'التحدث عن ذلك مع الرفيق';

  @override
  String get wellFeedbackPrompt => 'إجابتك تشكّل ما نقترحه لاحقًا.';

  @override
  String get wellFeedbackHelpfulReply =>
      'شكرًا لك. سنقترح المزيد من هذا النوع.';

  @override
  String get wellFeedbackNotHelpfulReply =>
      'شكرًا لإخبارنا. سنقترحه بشكل أقل ونجرب شيئًا مختلفًا.';

  @override
  String get wellFeedbackUncomfortableReply =>
      'شكرًا لإخبارنا. سنتوقف عن اقتراح هذا التمرين. لا داعي أبدًا لتحمّل الانزعاج.';

  @override
  String get wellGentlerOption => 'خيار ألطف';

  @override
  String get wellHowDidThatFeel => 'كيف كان الشعور؟';

  @override
  String get wellFeedbackNotSaved =>
      'لم تُحفظ إجابتك. يُرجى المحاولة مجددًا بعد قليل.';

  @override
  String get wellWorseReply =>
      'نأسف لأنه جعل الأمور أصعب. لن نقترحه مجددًا. إذا بقي هذا الشعور معك، فالتحدث إلى شخص ما يمكن أن يساعد.';

  @override
  String get wellTalkItThrough => 'التحدث عن الأمر';

  @override
  String get wellTalkItThroughSub => 'رفيق AI · لا مختص سريري';

  @override
  String get wellFindProfessional => 'البحث عن مختص';

  @override
  String get wellFindProfessionalSub =>
      'مرشدون وأخصائيون نفسيون لديهم وقت متاح هذا الأسبوع';

  @override
  String get wellNeedHelpNow => 'بحاجة إلى مساعدة الآن؟';

  @override
  String get wellNeedHelpNowSub => 'دعم مجاني وفوري، في أي وقت';

  @override
  String get wellMettafyDisclaimer =>
      'Mettafy يدعم العافية. ولا يشخّص ولا يعالج.';

  @override
  String get wellFeelNow => 'كيف تشعر الآن؟';

  @override
  String wellFeelBefore(String mood) {
    return 'قبل قليل قلت: $mood.';
  }

  @override
  String wellFeelUp(String before, String after) {
    return 'من $before إلى $after.';
  }

  @override
  String get wellFeelUpBody => 'بضع دقائق صنعت فرقًا اليوم. وهذا لك.';

  @override
  String get wellFeelSame =>
      'بقي مزاجك ثابتًا. تخصيص هذا الوقت له قيمة، أيًّا كان الشعور.';

  @override
  String get wellFeelLow =>
      'شكرًا لصدقك. بعض الأيام ثقيلة، ولا داعي لأن تحملها وحدك.';

  @override
  String get wellFeelThanks => 'شكرًا. هذا يساعد Mettafy على معرفة ما يناسبك.';

  @override
  String get wellNewStar => 'نجمة جديدة في سمائك';
}
