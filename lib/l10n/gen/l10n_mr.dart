// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class L10nMr extends L10n {
  L10nMr([String locale = 'mr']) : super(locale);

  @override
  String get accountRestoreTitle => 'तुमचे खाते परत आणायचे?';

  @override
  String get accountRestoreBody =>
      'हे खाते हटवले होते. त्यातील सर्व काही सुरक्षित ठेवले आहे आणि तुम्ही जसे सोडले होते तसेच आता परत येऊ शकते.';

  @override
  String get accountRestoreAction => 'माझे खाते परत आणा';

  @override
  String get accountRestoreNotNow => 'आता नाही';

  @override
  String get accountRestoreDeclined =>
      'तुमचे खाते हटवलेलेच राहील. ते कायमचे मिटवण्यासाठी आमच्याशी संपर्क साधा.';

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
  String get assessScaleOftenNotAtAll => 'अजिबात नाही';

  @override
  String get assessScaleOftenRarely => 'क्वचित';

  @override
  String get assessScaleOftenSometimes => 'कधीकधी';

  @override
  String get assessScaleOftenOften => 'अनेकदा';

  @override
  String get assessScaleOftenMostOfTheTime => 'बहुतेक वेळा';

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
      'बहुतेक दिवसांचा सूर मूडवरून ठरतो. चांगल्या आणि कठीण क्षणांबद्दल एकत्र विचारल्याने, फक्त एकाबद्दल विचारण्यापेक्षा अधिक योग्य चित्र मिळते.';

  @override
  String get assessWbWhySleep =>
      'झोपेचा ऊर्जा, मूड आणि एकाग्रतेवर परिणाम होतो. तुमच्या उत्तरांमुळे आम्हाला झोपण्यापूर्वीच्या योग्य ॲक्टिव्हिटीज सुचवता येतात.';

  @override
  String get assessWbWhyStress =>
      'मनातून न जाणारा तणाव झोपेत आणि मूडमध्ये दिसून येतो. तो वाढत आहे का हे पाहण्यास यामुळे मदत होते.';

  @override
  String get assessWbWhyConnection =>
      'इतरांशी जोडलेले वाटणे हे स्वास्थ्याचे सर्वात मजबूत संरक्षण आहे.';

  @override
  String get assessInsWellbeingTitle => 'स्वास्थ्य तपासणी';

  @override
  String get assessStemTwoWeeks => 'गेल्या दोन आठवड्यांत';

  @override
  String get assessInsWellbeingSummary =>
      'रोजच्या चार बाबींवर एक व्यापक नजर: मूड, झोप, तणाव आणि इतरांशी नाते. कोणत्या बाबी चांगल्या चालल्या आहेत आणि कोणत्यांकडे थोडे लक्ष द्यायला हवे ते दाखवते, प्रत्येकासाठी सूचनांसह.';

  @override
  String get assessInsWellbeingConcern => 'एक किंवा अधिक बाबी';

  @override
  String get assessInsWellbeingWhy =>
      'ही तपासणी रोजच्या बाबींवर नजर टाकते, म्हणजे तुमचा प्लॅन सध्या तुमच्यासाठी सर्वात महत्त्वाच्या गोष्टींवर लक्ष केंद्रित करू शकेल.';

  @override
  String get assessWbQ1 => 'तुम्हाला किती वेळा आनंदी आणि उत्साही वाटले?';

  @override
  String get assessWbQ2 =>
      'तुम्हाला किती वेळा उदास, निरुत्साही किंवा खचल्यासारखे वाटले?';

  @override
  String get assessWbQ3 =>
      'तुम्हाला नेहमी आवडणाऱ्या गोष्टींचा किती वेळा आनंद घेता आला?';

  @override
  String get assessWbQ4 => 'येणाऱ्या दिवसांबद्दल तुम्हाला किती वेळा आशा वाटली?';

  @override
  String get assessWbQ5 => 'किती वेळा उठल्यावर तुम्हाला ताजेतवाने वाटले?';

  @override
  String get assessWbQ6 => 'किती वेळा झोप लागणे किंवा झोप टिकणे कठीण गेले?';

  @override
  String get assessWbQ7 =>
      'दिवसा तुम्हाला किती वेळा झोपाळलेले किंवा थकून गेल्यासारखे वाटले?';

  @override
  String get assessWbQ8 =>
      'तुम्ही किती वेळा झोपण्याची बऱ्यापैकी नियमित वेळ पाळली?';

  @override
  String get assessWbQ9 =>
      'तुम्हाला किती वेळा अस्वस्थ वाटले किंवा मन शांत करता आले नाही?';

  @override
  String get assessWbQ10 =>
      'दिवसाने तुमच्याकडून जे मागितले ते तुम्ही हाताळू शकता असे तुम्हाला किती वेळा वाटले?';

  @override
  String get assessWbQ11 =>
      'तुम्हाला किती वेळा चिडचिड झाली किंवा राग पटकन आला?';

  @override
  String get assessWbQ12 => 'तुम्हाला किती वेळा स्वतःचा असा वेळ मिळाला?';

  @override
  String get assessWbQ13 =>
      'आजूबाजूच्या लोकांशी तुम्हाला किती वेळा जवळीक वाटली?';

  @override
  String get assessWbQ14 => 'तुम्हाला किती वेळा एकटे किंवा वगळल्यासारखे वाटले?';

  @override
  String get assessWbQ15 =>
      'गरज असताना किती वेळा तुमच्याकडे बोलण्यासाठी कोणीतरी होते?';

  @override
  String get assessWbQ16 =>
      'किती वेळा तुम्हाला नेहमीपेक्षा जास्त एकटे राहावेसे वाटले?';

  @override
  String get assessInsPhq9Title => 'मूड तपासणी';

  @override
  String get assessInsPhq9Summary =>
      'उदास मूड, थकवा आणि रस कमी होणे यांमुळे तुम्हाला किती वेळा अडचण येत आहे ते पाहते. ती तुम्हाला स्पष्टीकरणासह एक मर्यादा, आणि पुढे काय करावे याच्या सूचना देते.';

  @override
  String get assessInsPhq9Concern => 'उदास मूड';

  @override
  String get assessInsPhq9Why =>
      'हे प्रश्न मोठ्या प्रमाणावर वापरल्या जाणाऱ्या मूड स्क्रीनिंगचा भाग आहेत. एकत्रितपणे ते दाखवतात की उदास मूडचा रोजच्या जीवनावर किती परिणाम होत आहे.';

  @override
  String get assessInsPhq9Topic1 => 'गोष्टी करण्यात रस किंवा आनंद';

  @override
  String get assessInsPhq9Topic2 => 'उदास किंवा निराश वाटणे';

  @override
  String get assessInsPhq9Topic3 => 'झोप: खूप कमी किंवा खूप जास्त';

  @override
  String get assessInsPhq9Topic4 => 'थकवा किंवा कमी ऊर्जा';

  @override
  String get assessInsPhq9Topic5 => 'भूक: खूप कमी किंवा खूप जास्त';

  @override
  String get assessInsPhq9Topic6 => 'तुम्हाला स्वतःबद्दल कसे वाटत आहे';

  @override
  String get assessInsPhq9Topic7 => 'रोजच्या गोष्टींवर लक्ष केंद्रित करणे';

  @override
  String get assessInsPhq9Topic8 =>
      'हालचाल किंवा बोलणे मंदावणे, किंवा अस्वस्थ वाटणे';

  @override
  String get assessInsPhq9Topic9 =>
      'आपण इथे नसलेलेच बरे असे विचार, किंवा स्वतःला इजा करण्याचे विचार';

  @override
  String get assessInsGad7Title => 'चिंता तपासणी';

  @override
  String get assessInsGad7Summary =>
      'काळजी, घबराट आणि अस्वस्थता यांमुळे तुम्हाला किती वेळा अडचण येत आहे ते पाहते. ती तुम्हाला स्पष्टीकरणासह एक मर्यादा, आणि पुढे काय करावे याच्या सूचना देते.';

  @override
  String get assessInsGad7Concern => 'काळजी आणि घबराट';

  @override
  String get assessInsGad7Why =>
      'हे प्रश्न मोठ्या प्रमाणावर वापरल्या जाणाऱ्या चिंता स्क्रीनिंगचा भाग आहेत. काळजीचा रोजच्या जीवनावर किती परिणाम होत आहे ते ते दाखवतात.';

  @override
  String get assessInsGad7Topic1 => 'घाबरल्यासारखे किंवा अस्वस्थ वाटणे';

  @override
  String get assessInsGad7Topic2 => 'काळजी थांबवता किंवा नियंत्रित करता येणे';

  @override
  String get assessInsGad7Topic3 => 'अनेक वेगवेगळ्या गोष्टींची काळजी करणे';

  @override
  String get assessInsGad7Topic4 => 'रिलॅक्स होण्यात अडचण';

  @override
  String get assessInsGad7Topic5 => 'इतके अस्वस्थ वाटणे की शांत बसणे कठीण जाते';

  @override
  String get assessInsGad7Topic6 => 'पटकन चिडणे किंवा चिडचिड होणे';

  @override
  String get assessInsGad7Topic7 => 'काहीतरी भयंकर घडेल असे वाटणे';

  @override
  String get assessInsPss10Title => 'तणाव तपासणी';

  @override
  String get assessStemLastMonth => 'गेल्या महिन्यात';

  @override
  String get assessInsPss10Summary =>
      'अलीकडे आयुष्य किती अनिश्चित, नियंत्रणाबाहेर आणि ओझ्यासारखे वाटले ते पाहते. ती जाणवलेला तणाव मोजते, आजार नाही.';

  @override
  String get assessInsPss10Concern => 'तणाव';

  @override
  String get assessInsPss10Why =>
      'आयुष्य तुम्हाला किती तणावपूर्ण वाटले हे हे प्रश्न मोजतात, जे किती गोष्टी घडत आहेत यापेक्षा वेगळे आहे.';

  @override
  String get assessInsPss10Topic1 => 'अनपेक्षित गोष्टीमुळे अस्वस्थ होणे';

  @override
  String get assessInsPss10Topic2 =>
      'महत्त्वाच्या गोष्टी नियंत्रित करता येत नाहीत असे वाटणे';

  @override
  String get assessInsPss10Topic3 => 'घाबरल्यासारखे आणि तणावग्रस्त वाटणे';

  @override
  String get assessInsPss10Topic4 =>
      'वैयक्तिक अडचणी हाताळण्याचा आत्मविश्वास वाटणे';

  @override
  String get assessInsPss10Topic5 => 'गोष्टी मनासारख्या होत आहेत असे वाटणे';

  @override
  String get assessInsPss10Topic6 => 'सगळे काही सांभाळता येत नाही असे वाटणे';

  @override
  String get assessInsPss10Topic7 => 'त्रासदायक गोष्टींवर नियंत्रण ठेवता येणे';

  @override
  String get assessInsPss10Topic8 => 'सगळे काही नियंत्रणात आहे असे वाटणे';

  @override
  String get assessInsPss10Topic9 => 'नियंत्रणाबाहेरच्या गोष्टींमुळे राग येणे';

  @override
  String get assessInsPss10Topic10 => 'अडचणी खूप साचत जाणे';

  @override
  String get assessInsIsiTitle => 'झोप तपासणी';

  @override
  String get assessInsIsiSummary =>
      'झोप लागणे, झोप टिकणे, लवकर जाग येणे आणि झोपेचा तुमच्या दिवसांवर होणारा परिणाम पाहते. ती तुम्हाला एक मर्यादा आणि चांगल्या रात्रींसाठी सूचना देते.';

  @override
  String get assessInsIsiConcern => 'झोपेच्या अडचणी';

  @override
  String get assessInsIsiWhy =>
      'हे प्रश्न मोठ्या प्रमाणावर वापरल्या जाणाऱ्या झोप स्क्रीनिंगचा भाग आहेत. झोपेचा तुमच्या दिवसांवर किती परिणाम होत आहे ते ते दाखवतात.';

  @override
  String get assessInsIsiTopic1 => 'झोप लागण्यात अडचण';

  @override
  String get assessInsIsiTopic2 => 'झोप टिकण्यात अडचण';

  @override
  String get assessInsIsiTopic3 => 'खूप लवकर जाग येणे';

  @override
  String get assessInsIsiTopic4 => 'सध्याच्या झोपेबद्दल समाधान';

  @override
  String get assessInsIsiTopic5 => 'झोपेच्या अडचणी इतरांना किती जाणवतात';

  @override
  String get assessInsIsiTopic6 => 'तुमच्या झोपेबद्दल काळजी किंवा त्रास';

  @override
  String get assessInsIsiTopic7 =>
      'झोपेचा तुमच्या रोजच्या कामकाजावर होणारा परिणाम';

  @override
  String get assessInsBrsTitle => 'लवचिकता तपासणी';

  @override
  String get assessStemInGeneral => 'स्वतःबद्दल सर्वसाधारणपणे विचार करता';

  @override
  String get assessInsBrsSummary =>
      'कठीण काळानंतर तुम्ही कसे पुन्हा उभे राहता ते पाहते. ती तुम्ही वाढवू शकता अशा एका ताकदीचे वर्णन करते, कमकुवतपणाचे नाही.';

  @override
  String get assessInsBrsConcern => 'कठीण काळातून सावरणे';

  @override
  String get assessInsBrsWhy =>
      'अडचणींमधून तुम्ही सहसा कसे सावरता हे कळल्यावर, आधीच जे उपयोगी ठरते त्यावर आधारित सराव सुचवण्यास आम्हाला मदत होते.';

  @override
  String get assessInsBrsTopic1 => 'कठीण काळानंतर लवकर सावरणे';

  @override
  String get assessInsBrsTopic2 => 'तणावपूर्ण प्रसंगांतून जाणे कठीण वाटणे';

  @override
  String get assessInsBrsTopic3 => 'तणावपूर्ण प्रसंगातून सावरणे';

  @override
  String get assessInsBrsTopic4 =>
      'काही वाईट घडल्यावर पुन्हा पूर्वपदावर येणे कठीण वाटणे';

  @override
  String get assessInsBrsTopic5 => 'कठीण काळातून बाहेर पडणे';

  @override
  String get assessInsBrsTopic6 => 'अडचणींतून सावरायला खूप वेळ लागणे';

  @override
  String get assessInsUcla3Title => 'एकटेपणा तपासणी';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary =>
      'इतरांशी जोडलेले वाटण्याबद्दल तीन छोटे प्रश्न. एकटेपणा सामान्य आहे आणि तो बदलू शकतो.';

  @override
  String get assessInsUcla3Concern => 'इतरांपासून तुटल्यासारखे वाटणे';

  @override
  String get assessInsUcla3Why =>
      'इतरांपासून तुटल्यासारखे वाटण्याचा झोप, मूड आणि तणावावर परिणाम होतो. त्याकडे लक्ष देणे गरजेचे आहे का हे पाहण्यासाठी तीन प्रश्न पुरेसे आहेत.';

  @override
  String get assessInsUcla3Topic1 => 'सोबतीचा अभाव';

  @override
  String get assessInsUcla3Topic2 => 'वगळल्यासारखे वाटणे';

  @override
  String get assessInsUcla3Topic3 => 'इतरांपासून एकाकी पडल्यासारखे वाटणे';

  @override
  String get assessInsWho5Title => 'स्वास्थ्य निर्देशांक';

  @override
  String get assessInsWho5ShortTitle => 'स्वास्थ्य निर्देशांक';

  @override
  String get assessInsWho5Summary =>
      'सकारात्मक स्वास्थ्याबद्दल पाच छोटे प्रश्न: मूड, शांतता, ऊर्जा, विश्रांती आणि रस. जास्त उत्तरे म्हणजे चांगले स्वास्थ्य.';

  @override
  String get assessInsWho5Concern => 'कमी स्वास्थ्य';

  @override
  String get assessInsWho5Why =>
      'हे सकारात्मक स्वास्थ्याचे एक छोटे, मोठ्या प्रमाणावर वापरले जाणारे मोजमाप आहे.';

  @override
  String get assessInsWho5Topic1 => 'आनंदी आणि उत्साही वाटणे';

  @override
  String get assessInsWho5Topic2 => 'शांत आणि निवांत वाटणे';

  @override
  String get assessInsWho5Topic3 => 'सक्रिय आणि जोमदार वाटणे';

  @override
  String get assessInsWho5Topic4 => 'ताजेतवाने होऊन उठणे';

  @override
  String get assessInsWho5Topic5 =>
      'तुम्हाला आवडणाऱ्या गोष्टींनी भरलेले रोजचे आयुष्य';

  @override
  String get assessInsAsrsTitle => 'लक्ष तपासणी';

  @override
  String get assessInsAsrsSummary =>
      'रोजच्या आयुष्यातील लक्ष आणि अस्वस्थता पाहते.';

  @override
  String get assessInsAsrsConcern => 'लक्ष';

  @override
  String get assessInsPcptsd5Title => 'आघाताशी संबंधित तपासणी';

  @override
  String get assessInsPcptsd5Summary =>
      'भूतकाळातील एखादा कठीण अनुभव अजूनही तुमच्यावर कसा परिणाम करत असेल ते पाहते.';

  @override
  String get assessInsPcptsd5Concern => 'एखादा कठीण अनुभव';

  @override
  String get assessInsMdqTitle => 'मूडमधील चढउतार तपासणी';

  @override
  String get assessInsMdqSummary =>
      'असामान्यपणे जास्त ऊर्जा किंवा मूडचे कालावधी पाहते.';

  @override
  String get assessInsMdqConcern => 'मूडमधील चढउतार';

  @override
  String get assessAreaWellbeing => 'स्वास्थ्य';

  @override
  String get assessAreaMood => 'मूड';

  @override
  String get assessAreaAnxiety => 'चिंता';

  @override
  String get assessAreaStress => 'तणाव';

  @override
  String get assessAreaSleep => 'झोप';

  @override
  String get assessAreaResilience => 'लवचिकता';

  @override
  String get assessAreaLoneliness => 'एकटेपणा';

  @override
  String get assessAreaFocused => 'सविस्तर';

  @override
  String get assessDomainMood => 'मूड';

  @override
  String get assessDomainSleep => 'झोप';

  @override
  String get assessDomainStress => 'तणाव';

  @override
  String get assessDomainConnection => 'नातेसंबंध';

  @override
  String get assessTimeframeTwoWeeks => 'गेले दोन आठवडे';

  @override
  String get assessTimeframeMonth => 'गेला महिना';

  @override
  String get assessTimeframeSixMonths => 'गेले सहा महिने';

  @override
  String get assessTimeframeGeneral => 'सर्वसाधारणपणे';

  @override
  String get assessTimeframeEver => 'कधीही';

  @override
  String get assessBandTypical => 'सामान्य';

  @override
  String get assessBandSomewhatElevated => 'थोडे जास्त';

  @override
  String get assessBandElevated => 'जास्त';

  @override
  String get assessBandTypicalLower => 'सामान्य';

  @override
  String get assessBandSomewhatElevatedLower => 'थोडे जास्त';

  @override
  String get assessBandElevatedLower => 'जास्त';

  @override
  String assessBandSentence(String band) {
    return 'तुमचा निकाल मर्यादेच्या \'$band\' भागात आहे';
  }

  @override
  String get assessWhenTwoWeeks => 'गेल्या दोन आठवड्यांत';

  @override
  String get assessWhenMonth => 'गेल्या महिन्यात';

  @override
  String get assessWhenGeneral => 'सर्वसाधारणपणे';

  @override
  String assessNotDiagnosisNote(String when) {
    return 'हा स्क्रीनिंगचा निकाल आहे, निदान नाही. तो $when परिस्थिती कशी होती याबद्दलची तुमची उत्तरे दर्शवतो आणि बदलू शकतो.';
  }

  @override
  String get assessStepTalkTitle => 'मोकळेपणाने बोला';

  @override
  String get assessStepTalkDetail => 'तुमच्या AI साथीसोबत, आत्ता';

  @override
  String get assessStepProTitle => 'तज्ज्ञांशी बोलण्याचा विचार करा';

  @override
  String get assessStepProDetail => 'या आठवड्यात कोणाकडे वेळ आहे ते पाहा';

  @override
  String get assessStepRemindTitle => 'दोन आठवड्यांनी पुन्हा तपासा';

  @override
  String get assessStepRemindDetail => 'आम्ही एकदाच, शांतपणे आठवण करून देऊ';

  @override
  String get assessStepGentlerTitle => 'या आठवड्यात अधिक सौम्य दिनक्रम';

  @override
  String get assessStepGentlerDetail =>
      'कमी ऊर्जेच्या दिवसांसाठी निवडलेली, छोटी सत्रे';

  @override
  String get assessStepRoutineTitle => 'तुमचा दिनक्रम सुरू ठेवा';

  @override
  String get assessStepRoutineReady => 'आजचा तुमचा प्लॅन तयार आहे';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return 'आज: $total पैकी $done पूर्ण';
  }

  @override
  String get assessIncompleteHeadline => 'ही तपासणी अजून पूर्ण झालेली नाही';

  @override
  String assessIncompleteBody(int answered, int total) {
    return 'तुम्ही $total पैकी $answered प्रश्नांची उत्तरे दिली आहेत. अर्धवट उत्तरांवरून आम्ही निकाल दाखवत नाही, कारण तो दिशाभूल करणारा ठरू शकतो.';
  }

  @override
  String get assessIncompleteNextLabel => 'तुमचे पर्याय';

  @override
  String assessResumeFromQuestion(int number) {
    return 'प्रश्न $number पासून पुढे सुरू करा';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सुमारे $count मिनिटे बाकी',
      one: 'सुमारे एक मिनिट बाकी',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => 'पुन्हा सुरुवात करा';

  @override
  String get assessStartAgainFresh => 'पहिल्या प्रश्नापासून सुरू करा';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'तुमची सेव्ह केलेली $count उत्तरे काढून टाकते',
      one: 'तुमचे सेव्ह केलेले एक उत्तर काढून टाकते',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline => 'तुमची उत्तरे सामान्य मर्यादेत आहेत';

  @override
  String get assessTypicalBody =>
      'ही तपासणी करणाऱ्या बहुतेक लोकांच्या तुलनेत, तुमची उत्तरे सध्या कोणत्याही विशिष्ट चिंतेकडे निर्देश करत नाहीत. परिस्थिती बदलल्यास, तुम्ही ती कधीही पुन्हा करू शकता.';

  @override
  String get assessNextKeepGoing => 'असेच सुरू ठेवा';

  @override
  String get assessMildHeadline => 'तुमची उत्तरे थोड्या जास्त मर्यादेत आहेत';

  @override
  String assessMildBody(String concern, String when) {
    return 'काही उत्तरांवरून असे दिसते की $when $concern यामुळे अधूनमधून अडचण येत होती. याकडे लक्ष ठेवणे योग्य ठरेल, आणि छोटे बदल अनेकदा मदत करतात. असे का होते हे स्क्रीनिंग सांगू शकत नाही.';
  }

  @override
  String get assessNextWhatYouCanDo => 'पुढे तुम्ही काय करू शकता';

  @override
  String get assessElevatedHeadline => 'तुमची उत्तरे जास्त मर्यादेत आहेत';

  @override
  String assessElevatedBody(String concern, String when) {
    return 'अनेक उत्तरांवरून असे दिसते की $when $concern यामुळे अडचण येत होती. याकडे लक्ष देणे योग्य आहे, आणि हे सामान्य आहे. असे का होते हे स्क्रीनिंग सांगू शकत नाही.';
  }

  @override
  String get assessReviewHeadline => 'तज्ज्ञांकडून आढावा घेण्याची शिफारस आहे';

  @override
  String get assessReviewBody =>
      'तुमच्या काही उत्तरांवरून असे दिसते की लवकरच एखाद्या पात्र तज्ज्ञांशी बोलणे उपयोगी ठरेल. हे निदान नाही. मदत करण्यासाठी प्रशिक्षित असलेल्या व्यक्तीशी नीट संवाद साधण्याची ही एक सूचना आहे.';

  @override
  String get assessNextMeantime => 'दरम्यान';

  @override
  String get assessStepBreathingResetTitle => 'तीन मिनिटांचा श्वासाने रीसेट';

  @override
  String get assessStepBreathingResetDetail => 'आत्तासाठी';

  @override
  String get assessStepSleepTitle => 'झोपेसाठी मदत';

  @override
  String get assessStepSleepDetail =>
      'झोपण्यापूर्वीचा ऑडिओ आणि सौम्य झोपेचे दिनक्रम';

  @override
  String get assessStepStressTitle => 'तणावासाठी श्वसन';

  @override
  String get assessStepStressDetail => 'मन शांत करायला मदत करणारे छोटे सराव';

  @override
  String get assessStepTakeMoodCheck => 'मूड तपासणी करा';

  @override
  String get assessStepTakeSleepCheck => 'झोप तपासणी करा';

  @override
  String get assessStepTakeStressCheck => 'तणाव तपासणी करा';

  @override
  String get assessStepTakeLonelinessCheck => 'एकटेपणा तपासणी करा';

  @override
  String assessStepTakeCheckWhy(String area) {
    return '$area ठळकपणे दिसल्यामुळे सुचवले';
  }

  @override
  String get assessAreasReviewBody =>
      'एकाच वेळी अनेक बाबी ठळकपणे दिसत आहेत. एखादे पात्र तज्ज्ञ याचा अर्थ समजून घ्यायला तुम्हाला मदत करू शकतात. हे निदान नाही. मदत करण्यासाठी प्रशिक्षित असलेल्या व्यक्तीशी नीट संवाद साधण्याची ही एक सूचना आहे.';

  @override
  String get assessAreasTypicalBody =>
      'मूड, झोप, तणाव आणि नातेसंबंध या सर्वांमध्ये, तुमची उत्तरे सध्या कोणत्याही विशिष्ट चिंतेकडे निर्देश करत नाहीत. परिस्थिती बदलल्यास, तुम्ही ती कधीही पुन्हा करू शकता.';

  @override
  String get assessAreasOneHeadline => 'बहुतेक बाबी सामान्य मर्यादेत आहेत';

  @override
  String assessAreasOneBody(String area) {
    return '$area ही बाब थोडे लक्ष देण्यासारखी म्हणून ठळकपणे दिसते. असे का हे स्क्रीनिंग सांगू शकत नाही, आणि अशा गोष्टी अनेकदा बदलतात.';
  }

  @override
  String get assessAreasSomeHeadline => 'काही बाबींकडे थोडे लक्ष द्यायला हवे';

  @override
  String assessAreasSomeBody(String areas) {
    return '$areas ठळकपणे दिसतात. हे सामान्य आहे, आणि एकातील छोटे बदल अनेकदा इतरांनाही मदत करतात. असे का हे स्क्रीनिंग सांगू शकत नाही.';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first आणि $last';
  }

  @override
  String get assessListSeparator => ', ';

  @override
  String get assessBadgeCompleted => 'पूर्ण';

  @override
  String get assessBadgeIncomplete => 'अपूर्ण';

  @override
  String get assessBadgeReview => 'आढावा सुचवलेला';

  @override
  String get assessErrorOffline =>
      'तुम्ही ऑफलाइन आहात किंवा सर्व्हरशी संपर्क होत नाही.';

  @override
  String get assessErrorNoSession => 'ही तपासणी आता सुरू नाही.';

  @override
  String get assessToday => 'आज';

  @override
  String get assessYesterday => 'काल';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिवसांपूर्वी',
      one: '1 दिवसापूर्वी',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आठवड्यांपूर्वी',
      one: '1 आठवड्यापूर्वी',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count महिन्यांपूर्वी',
      one: '1 महिन्यापूर्वी',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रश्न',
      one: '1 प्रश्न',
    );
    return '$_temp0 · $minutes मिनिटे';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रश्न',
      one: '1 प्रश्न',
    );
    return '$_temp0 · सुमारे $minutes मिनिटे';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रश्न',
      one: '1 प्रश्न',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => 'सुरू आहे';

  @override
  String get assessStatusNotStarted => 'सुरू केलेले नाही';

  @override
  String get assessNotDiagnosisShort => 'स्क्रीनिंगचा निकाल, निदान नाही.';

  @override
  String get assessOfflineTitle => 'तुम्ही ऑफलाइन आहात';

  @override
  String get assessOfflineBody =>
      'तुमची उत्तरे या डिव्हाइसवर सेव्ह आहेत आणि तुम्ही परत ऑनलाइन आल्यावर सिंक होतील.';

  @override
  String get assessRetry => 'पुन्हा प्रयत्न करा';

  @override
  String assessAnsweredOf(int done, int total) {
    return '$total पैकी $done उत्तरे दिली';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return '$total पैकी $done उत्तरे दिली · तुमची उत्तरे 7 दिवस सेव्ह राहतात';
  }

  @override
  String get assessResume => 'पुढे सुरू करा';

  @override
  String assessResumeCheck(String check) {
    return '$check पुढे सुरू करा';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return 'सुचवलेले: $check. $reason';
  }

  @override
  String get assessSuggestedNext => 'पुढे सुचवलेले';

  @override
  String assessTitleWithMeta(String check, String meta) {
    return '$check · $meta';
  }

  @override
  String assessCatalogueRowSemantic(String check, String meta, String status) {
    return '$check, $meta, $status';
  }

  @override
  String get assessFocusedNote =>
      'लक्ष, आघाताशी संबंधित आणि इतर सविस्तर स्क्रीनिंग्ज तज्ज्ञांशी पहिल्या संभाषणानंतर उघडतात.';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area: सांगण्यासाठी पुरेशी उत्तरे नाहीत';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area: $band';
  }

  @override
  String get assessDomainNotEnough => 'पुरेशी उत्तरे नाहीत';

  @override
  String get assessScreeningResultEyebrow => 'स्क्रीनिंग निकाल';

  @override
  String get assessReviewCardTitle => 'लवकरच तज्ज्ञांशी बोला';

  @override
  String get assessReviewCardBody =>
      'बुकिंग करताना तुम्ही हा निकाल शेअर करू शकता, म्हणजे तुम्हाला सुरुवातीपासून सगळे समजावून सांगावे लागणार नाही.';

  @override
  String get assessFindProfessional => 'तज्ज्ञ शोधा';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return 'तुम्हाला आत्ता असुरक्षित वाटत असेल, तर स्थानिक आपत्कालीन सेवांशी (112) किंवा $crisisLine शी संपर्क साधा.';
  }

  @override
  String get assessGetHelpNow => 'आत्ता मदत घ्या';

  @override
  String get assessRemindToast => 'आम्ही दोन आठवड्यांनी एकदा आठवण करून देऊ';

  @override
  String get assessStartAgainTitle => 'पुन्हा सुरुवात करायची?';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'तुमची सेव्ह केलेली $count उत्तरे काढून टाकली जातील. हे पूर्ववत करता येणार नाही.',
      one:
          'तुमचे सेव्ह केलेले एक उत्तर काढून टाकले जाईल. हे पूर्ववत करता येणार नाही.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => 'माझी उत्तरे ठेवा';

  @override
  String assessSharedWith(String name) {
    return '$name यांच्यासोबत शेअर केले';
  }

  @override
  String get assessSharedBody =>
      'त्यांना हा निकाल, त्याची तारीख आणि आवृत्ती दिसते. तुमची मूळ उत्तरे नाही.';

  @override
  String get assessStop => 'थांबवा';

  @override
  String get assessStopSharing => 'शेअर करणे थांबवा';

  @override
  String get assessSharingStopped => 'शेअर करणे थांबवले';

  @override
  String get assessHowWorkedOut => 'हे कसे काढले जाते';

  @override
  String get assessHowWorkedOutBody =>
      'प्रत्येक उत्तराचे एक ठरावीक मूल्य असते. आम्ही चाचणी केलेल्या गुणांकन नियमांनुसार ते बेरीज करतो, कधीही AI ने नाही, आणि एकूण गुण तीनपैकी एका मर्यादेत ठेवतो. सारखी उत्तरे नेहमी सारखाच निकाल देतात.';

  @override
  String get assessHowCheck => 'तपासणी';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check ($code)';
  }

  @override
  String get assessHowInstrumentVersion => 'साधनाची आवृत्ती';

  @override
  String get assessHowScoringVersion => 'गुणांकनाची आवृत्ती';

  @override
  String get assessHowWordingVersion => 'शब्दरचनेची आवृत्ती';

  @override
  String get assessHowYourTotal => 'तुमचे एकूण गुण';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score (शक्य $min ते $max)';
  }

  @override
  String get assessHowYourScore => 'तुमचा स्कोअर';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return 'सरासरी $score (शक्य $min ते $max)';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent% (एकूण $score, $max पैकी)';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return '$max पैकी $score तपासणी प्रश्न जुळले';
  }

  @override
  String get assessHowSource => 'स्रोत';

  @override
  String get assessHowSkipped => 'वगळलेले';

  @override
  String get assessHowCompleted => 'पूर्ण केले';

  @override
  String get assessHowWorkedOutNote =>
      'फक्त एकूण गुणांवरून कधीही निदान केले जात नाही किंवा उपचार ठरवले जात नाहीत. ते फक्त पात्र तज्ज्ञच, नीट संवाद साधून, करू शकतात.';

  @override
  String get assessShareTitle => 'शेअर किंवा डाउनलोड करा';

  @override
  String assessShareWith(String name) {
    return '$name यांच्यासोबत शेअर करा';
  }

  @override
  String get assessYourProfessional => 'तुमचे तज्ज्ञ';

  @override
  String get assessShareBeforeConsultation => 'तुमच्या पुढच्या सल्ल्यापूर्वी';

  @override
  String assessShareAgreeSemantic(String name) {
    return 'हा निकाल, त्याची तारीख आणि आवृत्ती $name यांच्यासोबत शेअर करण्यास माझी संमती आहे';
  }

  @override
  String assessShareAgree(String name) {
    return 'हा निकाल, त्याची तारीख आणि आवृत्ती $name यांच्यासोबत शेअर करण्यास माझी संमती आहे. मला कधीही शेअर करणे थांबवता येईल.';
  }

  @override
  String get assessShareResult => 'निकाल शेअर करा';

  @override
  String assessShareAlready(String name) {
    return 'हा निकाल $name यांच्यासोबत शेअर केलेला आहे.';
  }

  @override
  String get assessDownloadSummary => 'सारांश डाउनलोड करा (PDF)';

  @override
  String get assessSummarySaved => 'सारांश तुमच्या डाउनलोड्समध्ये सेव्ह झाला';

  @override
  String get assessShareNote =>
      'तुमची मूळ उत्तरे कधीही शेअर केली जात नाहीत. सारांशात तपासणी, तारीख, आवृत्ती आणि मर्यादा, स्क्रीनिंगच्या टिपेसह असते.';

  @override
  String get assessWhyTitle => 'आम्ही हे का विचारतो';

  @override
  String assessWhyTopic(String topic) {
    return 'हा प्रश्न या विषयाबद्दल आहे: $topic.';
  }

  @override
  String get assessWhyPrivacy =>
      'तुम्ही शेअर करायचे निवडल्याशिवाय तुमची उत्तरे फक्त तुमच्यासाठी खाजगी राहतात. तुम्ही कधीही थांबू शकता.';

  @override
  String get assessGotIt => 'समजले';

  @override
  String get assessLockedTitle => 'हे अजून तुमच्यासाठी उपलब्ध नाही';

  @override
  String get assessLockedBody =>
      'तज्ज्ञांशी पहिल्या संभाषणानंतर सविस्तर स्क्रीनिंग्ज उघडतात, जेणेकरून कोणीतरी तुमच्यासोबत निकाल समजावून सांगू शकेल.';

  @override
  String get assessBackToAssessments => 'मूल्यांकनांकडे परत';

  @override
  String get assessNotFoundTitle => 'आम्हाला ही तपासणी सापडली नाही';

  @override
  String get assessNotFoundBody =>
      'तिचे नाव बदलले असेल किंवा ती बंद केली असेल. तुमची सेव्ह केलेली उत्तरे आणि निकाल सुरक्षित आहेत.';

  @override
  String get assessFirstResult => 'या तपासणीचा तुमचा पहिला निकाल.';

  @override
  String assessLastTime(String date, String band) {
    return 'मागच्या वेळी, $date: $band.';
  }

  @override
  String get assessHistoryLink => 'इतिहास';

  @override
  String get assessConsentScreening =>
      'हे स्क्रीनिंग आहे, निदान नाही हे मला समजते';

  @override
  String get assessConsentRequired => 'पुढे जाण्यासाठी आवश्यक';

  @override
  String get assessConsentProcess =>
      'माझा निकाल दाखवण्यासाठी माझ्या उत्तरांवर प्रक्रिया करा';

  @override
  String assessConsentShare(String name) {
    return 'हा निकाल $name यांच्यासोबत शेअर करा';
  }

  @override
  String get assessConsentShareDetail =>
      'ऐच्छिक · तुमच्या पुढच्या सल्ल्यापूर्वी';

  @override
  String get assessScreeningEyebrow => 'स्क्रीनिंग';

  @override
  String assessAboutMinutes(int minutes) {
    return 'सुमारे $minutes मिनिटे';
  }

  @override
  String get assessSkipAnyQuestion => 'कोणताही प्रश्न वगळा';

  @override
  String get assessBoundaryNote =>
      'स्क्रीनिंगचा निकाल हे निदान नाही. फक्त पात्र तज्ज्ञच निदान करू शकतात किंवा उपचार सुचवू शकतात.';

  @override
  String get assessExpectPrivate =>
      'फक्त तुमच्यासाठी खाजगी. तुम्ही निकाल शेअर करायचे निवडल्याशिवाय तुमची उत्तरे कोणालाही दिसत नाहीत.';

  @override
  String get assessExpectPause =>
      'कधीही थांबा. उत्तरे 7 दिवस, कोणत्याही डिव्हाइसवर सेव्ह राहतात.';

  @override
  String get assessExpectOnScreen =>
      'तुमचा निकाल स्क्रीनवर दिसतो, कधीही सूचनेत नाही.';

  @override
  String get assessBeforeYouStart => 'सुरू करण्यापूर्वी';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title. $detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return 'प्रश्न $code मधून घेतले आहेत, परवान्याअंतर्गत वापरले आहेत आणि आमच्या क्लिनिकल टीमने तपासले आहेत.';
  }

  @override
  String get assessSourceOwn =>
      'प्रश्न Mettafy च्या क्लिनिकल टीमने सोप्या भाषेत लिहिले आहेत.';

  @override
  String get assessStartCheck => 'तपासणी सुरू करा';

  @override
  String get assessTickToContinue =>
      'पुढे जाण्यासाठी पहिल्या दोन चौकटींवर खूण करा.';

  @override
  String get assessHistoryNote =>
      'निकालांची तुलना फक्त याच तपासणीच्या तुमच्या स्वतःच्या आधीच्या निकालांशी केली जाते. तुम्ही त्यापैकी कोणताही हटवू शकता.';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · आवृत्ती $version';
  }

  @override
  String get assessDeleteTitle => 'हा निकाल हटवायचा?';

  @override
  String assessDeleteBody(String check, String date) {
    return '$date रोजीची तुमची $check तुमच्या इतिहासातून आणि तुम्ही शेअर केलेल्या सर्व ठिकाणांहून काढून टाकली जाईल. हे पूर्ववत करता येणार नाही.';
  }

  @override
  String get assessKeepIt => 'ठेवा';

  @override
  String get assessDelete => 'हटवा';

  @override
  String get assessResultDeleted => 'निकाल हटवला';

  @override
  String get assessFilterAll => 'सर्व';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge. हटवण्यासाठी दाबून ठेवा.';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return '$date रोजीची $check हटवा';
  }

  @override
  String get assessNoResultsTitle => 'अजून कोणतेही निकाल नाहीत';

  @override
  String get assessNoResultsBody =>
      'तुमच्या पहिल्या तपासणीनंतर निकाल इथे दिसतील, म्हणजे कालांतराने काय बदलते ते तुम्हाला पाहता येईल.';

  @override
  String get assessTakeWellbeingCheck => 'स्वास्थ्य तपासणी करा';

  @override
  String assessNoResultYetBody(String check) {
    return 'तुमच्या पहिल्या $check नंतर तुमचा निकाल इथे दिसेल, म्हणजे कालांतराने काय बदलते ते तुम्हाला पाहता येईल.';
  }

  @override
  String assessTakeCheck(String check) {
    return '$check करा';
  }

  @override
  String get assessNewerInProgress => 'एक नवीन तपासणी सुरू आहे';

  @override
  String assessQuestionOf(int number, int total) {
    return 'प्रश्न $number / $total';
  }

  @override
  String get assessPause => 'थांबवा';

  @override
  String assessQuestionAbout(String topic) {
    return 'विषय: $topic';
  }

  @override
  String get assessAnswerGroup => 'उत्तर';

  @override
  String get assessSkipQuestion => 'हा प्रश्न वगळा';

  @override
  String get assessWhyAsked => 'मला हे का विचारले जात आहे?';

  @override
  String get assessPreviousQuestion => 'मागचा प्रश्न';

  @override
  String get assessPauseTitle => 'इथे थांबायचे?';

  @override
  String get assessPauseNothingSaved =>
      'अजून काहीही सेव्ह झालेले नाही. तुम्हाला हवे तेव्हा सुरू करू शकता.';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'तुमची $count उत्तरे 7 दिवस सेव्ह राहतात. तुम्ही कोणत्याही डिव्हाइसवर प्रश्न $question पासून पुढे सुरू करू शकता.',
      one:
          'तुमचे एक उत्तर 7 दिवस सेव्ह राहते. तुम्ही कोणत्याही डिव्हाइसवर प्रश्न $question पासून पुढे सुरू करू शकता.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => 'पुढे चालू ठेवा';

  @override
  String get assessLeave => 'बाहेर पडा';

  @override
  String get assessSaveAndExit => 'सेव्ह करा आणि बाहेर पडा';

  @override
  String get assessDiscardAnswers => 'माझी उत्तरे रद्द करा';

  @override
  String get assessExpiredTitle => 'गोपनीयतेसाठी साइन आउट केले';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'तुम्ही काही वेळ दूर होता. तुमची $count उत्तरे सेव्ह आहेत, आणि तुम्ही थेट प्रश्न $question वर परत याल.',
      one:
          'तुम्ही काही वेळ दूर होता. तुमचे एक उत्तर सेव्ह आहे, आणि तुम्ही थेट प्रश्न $question वर परत याल.',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => 'पुन्हा लॉग इन करा';

  @override
  String get assessNotNow => 'आत्ता नको';

  @override
  String get assessSafetyTitle => 'आम्हाला सांगितल्याबद्दल धन्यवाद';

  @override
  String get assessSafetyBody =>
      'तुमच्या एका उत्तरावरून असे दिसते की तुमच्या मनात इथे नसण्याचे, किंवा स्वतःला इजा करण्याचे विचार आले आहेत. हे खूप मोठे ओझे आहे, आणि ते तुम्हाला एकट्याने वाहावे लागणार नाही. कोणाशी तरी बोलल्याने आत्ताच मदत होऊ शकते.';

  @override
  String get assessSafetyTalkNow => 'आत्ता कोणाशी तरी बोला';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return 'मोफत आणि गोपनीय · $crisisLine';
  }

  @override
  String get assessSafetyBookPro => 'तज्ज्ञांची वेळ बुक करा';

  @override
  String get assessSafetyDanger =>
      'तुम्ही तात्काळ धोक्यात असाल, तर स्थानिक आपत्कालीन सेवांशी (112) संपर्क साधा.';

  @override
  String get assessSafetyPrivacy =>
      'तुमचे उत्तर या तपासणीसोबतच राहते, जेणेकरून तुमचा निकाल योग्य पुढची पायरी सुचवू शकेल. तुम्ही निवडल्याशिवाय ते शेअर केले जात नाही.';

  @override
  String get assessSafetyGetSupport => 'आत्ता आधार मिळवा';

  @override
  String get assessSafetyContinue => 'तपासणी सुरू ठेवा';

  @override
  String get assessProcessingLabel => 'तुमचा निकाल काढत आहोत';

  @override
  String get assessProcessingOfflineTitle => 'तुमची उत्तरे सेव्ह आहेत';

  @override
  String get assessProcessingTitle => 'तुमची उत्तरे पाहत आहोत';

  @override
  String get assessProcessingOfflineBody =>
      'तुम्ही ऑफलाइन आहात. तुम्ही परत ऑनलाइन येताच आम्ही तुमचा निकाल काढू. तो इथे दिसेल, कधीही सूचनेत नाही.';

  @override
  String get assessProcessingBody =>
      'काही सेकंद. तुमचा निकाल इथे दिसतो, कधीही सूचनेत नाही.';

  @override
  String get assessTryAgain => 'पुन्हा करून पाहा';

  @override
  String get assessShowResult => 'निकाल दाखवा';

  @override
  String get assessPreviewTitle => 'मूल्यांकन स्थितींचे प्रिव्ह्यू';

  @override
  String get assessPreviewTypical => 'निकाल · सामान्य मर्यादा';

  @override
  String get assessPreviewMild => 'निकाल · थोडे जास्त';

  @override
  String get assessPreviewElevated => 'निकाल · जास्त';

  @override
  String get assessPreviewIncomplete => 'निकाल · अपूर्ण';

  @override
  String get assessPreviewReview => 'निकाल · तज्ज्ञांचा आढावा';

  @override
  String get assessPreviewSafety => 'प्रश्न · सुरक्षा प्रतिसाद';

  @override
  String get assessPreviewSafetyDetail => 'आधार देणारी मधली स्क्रीन';

  @override
  String get assessPreviewExpired => 'प्रश्न · सत्र संपले';

  @override
  String get assessPreviewProcessing => 'प्रक्रिया होत आहे';

  @override
  String get assessPreviewLocked => 'सविस्तर स्क्रीनिंग · लॉक';

  @override
  String get assessPreviewLockedDetail => 'परवानगी नाकारली';

  @override
  String get assessCentreIntro =>
      'छोटी स्क्रीनिंग्ज जी आज तुम्ही कुठे आहात ते दाखवतात. ती कधीही निदान नसतात.';

  @override
  String get assessByArea => 'बाबीनुसार';

  @override
  String get assessTitle => 'मूल्यांकन';

  @override
  String get assessHistoryTitle => 'मूल्यांकन इतिहास';

  @override
  String assessSavedToast(int question) {
    return 'सेव्ह झाले. कधीही प्रश्न $question पासून पुढे सुरू करा.';
  }

  @override
  String get assessLeaveTitle => 'सेव्ह न करता बाहेर पडायचे?';

  @override
  String get assessLeaveBody =>
      'या तपासणीची तुमची उत्तरे काढून टाकली जातील. हे पूर्ववत करता येणार नाही.';

  @override
  String get assessDiscardAndLeave => 'रद्द करा आणि बाहेर पडा';

  @override
  String assessSignedInToast(int question) {
    return 'साइन इन झाले. तुम्ही प्रश्न $question वर परत आला आहात.';
  }

  @override
  String get assessSeeMyResult => 'माझा निकाल पाहा';

  @override
  String get assessNext => 'पुढे';

  @override
  String get assessByAreaHeader => 'बाबीनुसार';

  @override
  String get assessAssessments => 'मूल्यांकने';

  @override
  String get assessLatestResults => 'नवीनतम निकाल';

  @override
  String get assessSeeAll => 'सर्व पाहा';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge';
  }

  @override
  String get assessBoundaryTitle => 'स्क्रीनिंग, निदान नाही';

  @override
  String get assessBoundaryScoring =>
      'निकाल ठरावीक, चाचणी केलेल्या गुणांकन नियमांनुसार काढले जातात, कधीही AI ने नाही, आणि त्यांची तुलना फक्त तुमच्या स्वतःच्या आधीच्या निकालांशी केली जाते.';

  @override
  String get assessFocusedScreenings => 'सविस्तर स्क्रीनिंग्ज';

  @override
  String get assessAfterFirstConversation => 'पहिल्या संभाषणानंतर';

  @override
  String get assessTakeItAgain => 'पुन्हा करा';

  @override
  String get assessHistoryVersionsNote =>
      'स्क्रीनिंगचा निकाल, निदान नाही. कोणती मान्यताप्राप्त शब्दरचना आणि गुणांकन वापरले ते आवृत्त्या दाखवतात.';

  @override
  String get assessResultCrumb => 'निकाल';

  @override
  String assessResultEyebrow(String date) {
    return 'स्क्रीनिंग निकाल · $date';
  }

  @override
  String get assessResultFooter =>
      'Mettafy स्वास्थ्याला आधार देते. ते निदान करत नाही.';

  @override
  String get assessMeansTitle => 'याचा अर्थ काय';

  @override
  String get assessMeans1 =>
      'ही तपासणी करणाऱ्या बहुतेक लोकांच्या तुलनेत तुमची उत्तरे कुठे आहेत.';

  @override
  String assessMeans2(String when) {
    return '$when परिस्थिती कशी होती.';
  }

  @override
  String get assessMeans3 => 'काय मदत करू शकेल हे निवडण्यासाठी एक सुरुवात.';

  @override
  String get assessNotMeansTitle => 'याचा अर्थ काय नाही';

  @override
  String get assessNotMeans1 =>
      'हे निदान नाही. फक्त पात्र तज्ज्ञच निदान करू शकतात.';

  @override
  String get assessNotMeans2 => 'तुम्हाला असे का वाटते हे ते सांगू शकत नाही.';

  @override
  String get assessNotMeans3 =>
      'हे कायमचे नाही. निकाल अनेकदा बदलतात, आणि तुम्ही ते पुन्हा करू शकता.';

  @override
  String get assessShareCardBody =>
      'म्हणजे तुम्हाला सुरुवातीपासून समजावून सांगावे लागणार नाही. फक्त तुमच्या संमतीने, आणि तुम्ही कधीही थांबवू शकता.';

  @override
  String assessChangeBetter(String date) {
    return '$date पेक्षा बरे: हा बदल महत्त्वाचा ठरण्याइतका मोठा आहे.';
  }

  @override
  String assessChangeWorse(String date) {
    return '$date पेक्षा कठीण: हा बदल महत्त्वाचा ठरण्याइतका मोठा आहे.';
  }

  @override
  String assessChangeSame(String date) {
    return '$date प्रमाणेच. लहान चढउतार सामान्य आहेत.';
  }

  @override
  String assessRecheckOn(String date) {
    return 'पुन्हा तपासण्याची चांगली वेळ: $date.';
  }

  @override
  String get assessSuggestStart =>
      'सुचवले कारण कुठून सुरुवात करायची हे पाहण्याचा हा सर्वात जलद मार्ग आहे.';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return 'सुचवले कारण $date च्या तुमच्या वेलबीइंग तपासणीत $area ठळकपणे दिसले.';
  }

  @override
  String assessSuggestRecheck(String date) {
    return 'सुचवले कारण $date च्या तपासणीनंतर गोष्टी कशा बदलल्या ते पाहण्याची वेळ आली आहे.';
  }

  @override
  String get assessInsDailyLifeTopic =>
      'या समस्यांमुळे काम, घरातील आयुष्य किंवा इतरांशी जुळवून घेणे किती कठीण झाले आहे';

  @override
  String get assessHowDailyLife => 'दैनंदिन जीवनावर परिणाम';

  @override
  String get assessTrendTitle => 'कालांतराने तुमचे निकाल';

  @override
  String get assessTrendHigherBetter => 'जास्त असणे चांगले.';

  @override
  String get assessTrendHigherHarder => 'जास्त म्हणजे काळ कठीण गेला आहे.';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return '$from ते $to पर्यंत $count निकाल. नवीनतम: $value.';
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
  String get billPayOnWeb => 'सध्या वेबवर पेमेंट करा.';

  @override
  String get billCheckoutLoadFailed =>
      'Razorpay चे चेकआउट लोड झाले नाही. तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get billCrisisAlwaysFree => 'संकटकालीन मदत नेहमी मोफत असते.';

  @override
  String get billFewerThan20 => '20 पेक्षा कमी';

  @override
  String get billDemoPaymentLabel => 'डेमो पेमेंट — पैसे कापले जात नाहीत';

  @override
  String billDemoBody(String amount) {
    return 'पेमेंट्स डेमो मोडमध्ये आहेत, त्यामुळे काहीही आकारले जात नाही. $amount चे हे पेमेंट कसे संपावे ते निवडा.';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return 'पेमेंट्स डेमो मोडमध्ये आहेत, त्यामुळे काहीही आकारले जात नाही. $description साठीचे $amount चे हे पेमेंट कसे संपावे ते निवडा.';
  }

  @override
  String get billDemoSucceeds => 'पेमेंट यशस्वी';

  @override
  String get billDemoPending => 'पेमेंटची पुष्टी अजून होत आहे';

  @override
  String get billDemoFails => 'पेमेंट अयशस्वी';

  @override
  String get billWelcomePro => 'Mettafy Pro मध्ये स्वागत आहे. धन्यवाद.';

  @override
  String get billPendingTitle => 'पेमेंटची पुष्टी होत आहे';

  @override
  String get billPendingBody =>
      'याला एक मिनिटापर्यंत वेळ लागू शकतो. पेमेंटची पुष्टी होताच तुमचा प्लॅन सुरू होईल. तुमच्या खात्यातून पैसे गेले आणि एका तासात काहीच बदलले नाही, तर ते आपोआप परत केले जातात.';

  @override
  String get billLater => 'नंतर';

  @override
  String get billCheckAgain => 'पुन्हा तपासा';

  @override
  String get billPaymentFailed =>
      'पेमेंट पूर्ण झाले नाही. तुमच्याकडून कोणतेही शुल्क घेतलेले नाही.';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle => 'दीर्घकालीन इनसाइट्स Mettafy Pro सोबत मिळतात';

  @override
  String get billUpgradeBody =>
      '3 महिन्यांचे दृश्य आणि तिमाही अहवाल Mettafy Pro सोबत मिळतात. आठवडा आणि महिना मोफतच राहतात.';

  @override
  String get billUpgradeBack => 'मागचा महिना दाखवा';

  @override
  String get billSeeMettafyPro => 'Mettafy Pro पाहा';

  @override
  String billSaveWithPro(String amount) {
    return 'Pro सोबत $amount वाचवा';
  }

  @override
  String billPlanCardPro(int pct) {
    return 'प्रत्येक सल्ल्यावर $pct% सूट';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return 'प्रत्येक सल्ल्यावर $pct% सूट · $date पर्यंत भरलेले';
  }

  @override
  String get billGetMettafyPro => 'Mettafy Pro घ्या';

  @override
  String billPlanCardFree(int pct) {
    return 'सल्ल्यांवर $pct% सूट आणि 3 महिन्यांच्या इनसाइट्स';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return 'सल्ल्यांवर $pct% सूट आणि 3 महिन्यांच्या इनसाइट्स · $price/महिना पासून';
  }

  @override
  String billConsultNote(int pct) {
    return 'Pro सदस्य प्रत्येक सल्ल्यावर $pct% वाचवतात.';
  }

  @override
  String get billSeePro => 'Pro पाहा';

  @override
  String billSavingsNote(String amount) {
    return 'Pro असते तर या वर्षी तुमच्या सल्ल्यांवर $amount वाचले असते.';
  }

  @override
  String get billOfferOptedOut =>
      'आम्ही पुन्हा ऑफर्स दाखवणार नाही. Pro नेहमी सेटिंग्ज → सबस्क्रिप्शन मध्ये आहे.';

  @override
  String billOfferTitle(int pct) {
    return 'प्रत्येक सल्ल्यावर $pct% वाचवा';
  }

  @override
  String billOfferBody(int pct) {
    return 'Mettafy Pro प्रत्येक बुकिंगवर $pct% सूट देते आणि 3 महिन्यांच्या इनसाइट्स अनलॉक करते. तुमच्या तज्ज्ञांना तरीही त्यांचे पूर्ण शुल्क मिळते.';
  }

  @override
  String get billMonthly => 'मासिक';

  @override
  String get billAnnual => 'वार्षिक';

  @override
  String billPriceMonth(String price) {
    return '$price दरमहा';
  }

  @override
  String billPriceYear(String price) {
    return '$price दरवर्षी';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return '$price दरवर्षी · $monthly/महिना';
  }

  @override
  String billSavePercent(int pct) {
    return '$pct% वाचवा';
  }

  @override
  String get billGetPro => 'Pro घ्या';

  @override
  String get billNotNow => 'आत्ता नको';

  @override
  String get billDontShowOffers => 'ऑफर्स दाखवू नका';

  @override
  String get billCrisisFreeAnyPlan =>
      'कोणत्याही प्लॅनवर संकटकालीन मदत नेहमी मोफत असते.';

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
  String get capQuestionToday => 'आजचा दिवस तुमच्यासाठी कसा होता?';

  @override
  String get capQuestionLookingForward =>
      'तुम्ही उत्सुकतेने वाट पाहत असलेली एक गोष्ट कोणती?';

  @override
  String get capVoiceCheckInTitle => 'व्हॉइस चेक-इन';

  @override
  String get capVideoConfirmTitle => 'व्हिडिओही रेकॉर्ड करायचा?';

  @override
  String get capVideoConfirmBody =>
      'व्हिडिओ फक्त या सत्रासाठी वापरला जातो आणि भावना ओळखण्यासाठी त्याचे कधीही विश्लेषण केले जात नाही. तुम्ही रेकॉर्डिंग्ज ठेवायचे निवडले नसल्यास, प्रक्रिया झाल्यावर तो हटवला जातो. तुम्ही कधीही कॅमेरा बंद करू शकता.';

  @override
  String get capVideoConfirmTurnOn => 'व्हिडिओ सुरू करा';

  @override
  String get capNotNow => 'आत्ता नको';

  @override
  String get capMicrophone => 'मायक्रोफोन';

  @override
  String get capMicrophoneHint => 'काही शब्द बोला';

  @override
  String get capMicGood => 'तुमचा आवाज ऐकू येत आहे';

  @override
  String get capMicCheck => 'आवाज खूप कमी';

  @override
  String get capCamera => 'कॅमेरा';

  @override
  String get capCameraHint => 'या चेक-इनसाठी ऐच्छिक';

  @override
  String get capCameraGood => 'काम करत आहे';

  @override
  String get capCameraCheck => 'सापडला नाही';

  @override
  String get capQualityChecks => 'गुणवत्ता तपासणी';

  @override
  String get capCheckAgain => 'पुन्हा तपासा';

  @override
  String get capQualityNote =>
      'शांत खोली आणि स्थिर प्रकाश मदत करतात. या तपासणीदरम्यान काहीही रेकॉर्ड होत नाही, आणि यापैकी कशामुळेही तुम्हाला पुढे जाण्यापासून थांबवले जाणार नाही.';

  @override
  String get capStartWithVoice => 'आवाजाने सुरुवात करा';

  @override
  String get capUseVideo => 'व्हिडिओही वापरा';

  @override
  String get capStepDeviceCheck => 'डिव्हाइस तपासणी';

  @override
  String get capDeviceCheckTitle => 'चला, तुमचा मायक्रोफोन आणि कॅमेरा तपासूया';

  @override
  String get capDiscardTitle => 'थांबवून रद्द करायचे?';

  @override
  String get capDiscardBody =>
      'या चेक-इनमधील काहीही ठेवले जात नाही. तुम्हाला हवे तेव्हा पुन्हा प्रयत्न करू शकता, किंवा प्रश्नावली वापरू शकता.';

  @override
  String get capDiscardConfirm => 'थांबवा आणि रद्द करा';

  @override
  String get capKeepRecording => 'रेकॉर्डिंग सुरू ठेवा';

  @override
  String get capRecordingDiscarded => 'रेकॉर्डिंग रद्द केले';

  @override
  String get capNoiseHint =>
      'थोडा गोंगाट आहे. सुरू ठेवा, किंवा जरा शांत जागी जा.';

  @override
  String get capFramingHint =>
      'थोडे मध्यभागी या म्हणजे तुमचा चेहरा आउटलाइनच्या आत येईल.';

  @override
  String get capCameraOff => 'कॅमेरा बंद करा आणि आवाजाने सुरू ठेवा';

  @override
  String get capStartAgain => 'पुन्हा सुरुवात करा';

  @override
  String get capFinishRecording => 'रेकॉर्डिंग पूर्ण करा';

  @override
  String get capFinishQuestion => 'हा प्रश्न पूर्ण करा';

  @override
  String get capResumeRecording => 'रेकॉर्डिंग पुन्हा सुरू करा';

  @override
  String get capPauseRecording => 'रेकॉर्डिंग थांबवा';

  @override
  String capQuestionOf(int index, int total) {
    return 'प्रश्न $index / $total';
  }

  @override
  String get capRecordingTime => 'रेकॉर्डिंगचा वेळ';

  @override
  String get capCameraPreviewCaption =>
      'कॅमेरा प्रिव्ह्यू. तुमचा चेहरा आउटलाइनच्या आत ठेवा';

  @override
  String get capTalkHint =>
      'सुमारे एक मिनिट बोला. कोणतेही उत्तर बरोबर किंवा चूक नसते.';

  @override
  String get capProcessing => 'प्रक्रिया होत आहे';

  @override
  String get capListeningBack => 'ऐकत आहोत';

  @override
  String get capProcessingKeep =>
      'सुमारे 20 सेकंद. तुम्ही रेकॉर्डिंग ठेवायचे निवडले, त्यामुळे ते 7 दिवस राहील.';

  @override
  String get capProcessingDelete =>
      'सुमारे 20 सेकंद. हे पूर्ण होताच तुमचे रेकॉर्डिंग हटवले जाते.';

  @override
  String get capSaveFailed => 'हे चेक-इन सेव्ह करता आले नाही';

  @override
  String get capSimulatedNote =>
      'या आवृत्तीत रेकॉर्डिंग फक्त नमुन्यादाखल आहे: अजून कोणताही आवाज किंवा व्हिडिओ तुमच्या डिव्हाइसबाहेर जात नाही.';

  @override
  String get capBackToAssessments => 'मूल्यांकनांकडे परत';

  @override
  String get capBadgeOptional => 'ऐच्छिक';

  @override
  String get capBadgeExperimental => 'प्रायोगिक';

  @override
  String get capExplainLooksAtLead => 'हे काय पाहते.';

  @override
  String get capExplainLooksAtBody =>
      'तुमच्या आवाजाचा वेग, थांबे आणि ऊर्जा, फक्त तुमच्याच आधीच्या रेकॉर्डिंग्जशी तुलना करून.';

  @override
  String get capExplainNeverLead => 'हे कधीही काय करत नाही.';

  @override
  String get capExplainNeverBody =>
      'हे तुमच्या चेहऱ्यावरून भावना वाचत नाही, आणि कधीही कोणत्याही गोष्टीची शक्यता किंवा निदान देत नाही.';

  @override
  String get capExplainRecordingLead => 'रेकॉर्डिंगचे काय होते.';

  @override
  String get capExplainRecordingBody =>
      'तुम्ही ठेवायचे निवडले नाही तर, प्रक्रिया होताच ते हटवले जाते.';

  @override
  String get capConsentVoice => 'या चेक-इनसाठी माझा आवाज रेकॉर्ड करा';

  @override
  String get capConsentVoiceHint => 'पुढे जाण्यासाठी आवश्यक';

  @override
  String get capConsentVideo => 'व्हिडिओही रेकॉर्ड करा';

  @override
  String get capConsentVideoHint =>
      'ऐच्छिक. फक्त सत्रासाठी वापरला जातो, भावना ओळखण्यासाठी कधीही विश्लेषण नाही.';

  @override
  String get capConsentKeep => 'नंतर रेकॉर्डिंग ठेवा';

  @override
  String get capConsentKeepOn =>
      'सुरू: 7 दिवस ठेवले जाते, मग हटवले जाते. त्याआधी कधीही हटवा.';

  @override
  String get capConsentKeepOff => 'बंद: प्रक्रिया होताच हटवले जाते';

  @override
  String capConsentShare(String name) {
    return 'सारांश $name यांच्यासोबत शेअर करा';
  }

  @override
  String get capConsentShareGeneric => 'सारांश तुमच्या तज्ज्ञांसोबत शेअर करा';

  @override
  String get capConsentShareOn =>
      'सुरू: त्यांना सारांश दिसतो, रेकॉर्डिंग कधीही नाही';

  @override
  String get capConsentShareOff => 'बंद: फक्त तुम्हीच पाहू शकता';

  @override
  String capNotSaved(String error) {
    return 'सेव्ह झाले नाही: $error';
  }

  @override
  String get capPrivacyNote =>
      'रेकॉर्डिंग्ज एन्क्रिप्टेड असतात, जाहिरातींसाठी कधीही वापरली जात नाहीत, आणि तुम्ही ते सुरू केल्याशिवाय कोणत्याही तज्ज्ञांसोबत कधीही शेअर केली जात नाहीत.';

  @override
  String capStepTitle(int step, int total, String label) {
    return 'पायरी $step / $total · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return '$total पैकी पायरी $step';
  }

  @override
  String get capChecking => 'तपासत आहोत…';

  @override
  String get capCameraPreview => 'कॅमेरा प्रिव्ह्यू';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title: $status';
  }

  @override
  String get capLight => 'प्रकाश';

  @override
  String get capLightGood => 'तुमच्या चेहऱ्यावर स्थिर प्रकाश';

  @override
  String get capLightFix =>
      'थोडा अंधुक. शक्य असल्यास खिडकी किंवा दिव्याकडे तोंड करा.';

  @override
  String get capNoise => 'आजूबाजूचा आवाज';

  @override
  String get capNoiseGood => 'पुरेसे शांत';

  @override
  String get capNoiseFix =>
      'थोडा आवाज आहे. शांत जागा मदत करेल, पण तुम्ही पुढे जाऊ शकता.';

  @override
  String get capFraming => 'फ्रेमिंग';

  @override
  String get capFramingGood => 'चेहरा आउटलाइनच्या आत';

  @override
  String get capFramingFix => 'थोडे मध्यभागी या.';

  @override
  String capRecordingClock(String time) {
    return 'रेकॉर्डिंग · $time';
  }

  @override
  String capPausedClock(String time) {
    return 'थांबवले · $time';
  }

  @override
  String get capDismiss => 'बंद करा';

  @override
  String get capLoadFailed => 'हे चेक-इन लोड करता आले नाही';

  @override
  String get capCheckConnection =>
      'तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get capEmptyTitle => 'अजून चेक-इन नाहीत';

  @override
  String get capEmptyBody =>
      'व्हॉइस चेक-इन ऐच्छिक आहेत. तुम्ही एखादे केल्यावर त्याचा सारांश इथे दिसेल.';

  @override
  String get capEmptyAction => 'चेक-इन सुरू करा';

  @override
  String get capNoticedEyebrow => 'आम्हाला काय दिसले';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label: $value. $explain';
  }

  @override
  String get capMeaningEyebrow => 'याचा काय अर्थ असू शकतो';

  @override
  String get capCertaintyEyebrow => 'हे किती खात्रीशीर आहे';

  @override
  String get capLimitsTitle => 'या चेक-इनच्या मर्यादा';

  @override
  String get capLimitExperimental =>
      'प्रायोगिक, आणि क्लिनिकल साधन म्हणून प्रमाणित नाही.';

  @override
  String get capLimitAffectedBy =>
      'आजूबाजूचा आवाज, सर्दी आणि तुम्ही बोलत असलेली भाषा यांचा परिणाम होतो.';

  @override
  String get capLimitNoScore =>
      'कधीही स्कोअर किंवा शक्यता म्हणून दाखवले जात नाही, आणि निकाल सुचवण्यासाठी कधीही एकट्याने वापरले जात नाही.';

  @override
  String get capNotADiagnosis =>
      'हे निदान नाही. फक्त पात्र तज्ज्ञच निदान करू शकतात किंवा उपचार सुचवू शकतात.';

  @override
  String get capTalkSemantics => 'तुमच्या AI साथीशी मोकळेपणाने बोला';

  @override
  String get capAiCompanion => 'AI साथी';

  @override
  String get capTalkTitle => 'मोकळेपणाने बोला';

  @override
  String get capTalkSubtitle => 'तुमच्या AI साथीसोबत';

  @override
  String capRetentionNote(String note) {
    return '$note तुम्ही हटवेपर्यंत हा सारांश राहतो.';
  }

  @override
  String get capKeptTitle => 'रेकॉर्डिंग 7 दिवसांसाठी ठेवले';

  @override
  String get capKeptBodyAfter7Days =>
      'तुम्ही ते ठेवायचे निवडले. 7 दिवसांनंतर ते आपोआप हटवले जाते.';

  @override
  String capKeptBodyOn(String date) {
    return 'तुम्ही ते ठेवायचे निवडले. ते $date रोजी आपोआप हटवले जाईल.';
  }

  @override
  String get capDeleteNow => 'आत्ता हटवा';

  @override
  String get capDeleteRecordingTitle => 'रेकॉर्डिंग हटवायचे?';

  @override
  String get capDeleteRecordingBody =>
      'सारांश राहतो. ऑडिओ आणि कोणताही व्हिडिओ लगेच काढून टाकला जातो.';

  @override
  String get capDeleteRecordingConfirm => 'रेकॉर्डिंग हटवा';

  @override
  String get capRecordingDeleted => 'रेकॉर्डिंग हटवले';

  @override
  String get capStopSharing => 'शेअर करणे थांबवा';

  @override
  String get capShareWithPro => 'तज्ज्ञांसोबत शेअर करा';

  @override
  String get capSharingStopped => 'शेअर करणे थांबवले';

  @override
  String get capSummaryShared =>
      'सारांश तुमच्या तज्ज्ञांसोबत शेअर केला. रेकॉर्डिंग कधीही शेअर केले जात नाही.';

  @override
  String get capDeleteCheckIn => 'हे चेक-इन हटवा';

  @override
  String get capDelete => 'हटवा';

  @override
  String get capDeleteCheckInTitle => 'हे चेक-इन हटवायचे?';

  @override
  String get capDeleteCheckInBody =>
      'सारांश तुमच्या खात्यातून लगेच आणि आमच्या बॅकअपमधून 30 दिवसांत काढून टाकला जातो. हे पूर्ववत करता येणार नाही.';

  @override
  String get capDeletePermanently => 'कायमचे हटवा';

  @override
  String get capKeepIt => 'ठेवा';

  @override
  String get capDeletedTitle => 'चेक-इन हटवले';

  @override
  String get capDeletedBody =>
      'सारांश तुमच्या खात्यातून गेला आहे, आणि आमच्या बॅकअपमधून 30 दिवसांत जाईल. बाकी काहीही बदलत नाही: तुमचा दिनक्रम आणि निकाल जसे होते तसेच आहेत.';

  @override
  String get capContinue => 'पुढे चला';

  @override
  String get capUseQuestionnaire => 'त्याऐवजी प्रश्नावली वापरा';

  @override
  String get capIntroTitle => 'व्हॉइस आणि व्हिडिओ चेक-इन';

  @override
  String get capIntroBody =>
      'उत्तरे टॅप करण्याऐवजी एक मिनिट बोला. काही लोकांना परिस्थिती बोलून सांगणे सोपे वाटते.';

  @override
  String get capStepConsent => 'संमती';

  @override
  String get capVoiceNeeded =>
      'या चेक-इनसाठी आवाजाचे रेकॉर्डिंग आवश्यक आहे. प्रश्नावलीही तितकीच उपयोगी आहे.';

  @override
  String get capAgreeContinue => 'मान्य करा आणि पुढे चला';

  @override
  String get capConsentTitle => 'काय रेकॉर्ड होते ते तुम्ही ठरवता';

  @override
  String get capConsentBody =>
      'फक्त पहिला पर्याय आवश्यक आहे. यापैकी कोणताही नंतर सेटिंग्जमध्ये बदला.';

  @override
  String get capHowItWorks => 'हे कसे चालते';

  @override
  String get capHowStep1 => 'काय रेकॉर्ड होते त्याला संमती द्या';

  @override
  String get capHowStep2 => 'मायक्रोफोन आणि कॅमेऱ्याची झटपट तपासणी';

  @override
  String get capHowStep3 =>
      'दोन प्रश्नांची मोठ्याने उत्तरे द्या, प्रत्येकी सुमारे एक मिनिट';

  @override
  String get capHowStep4 => 'छोटा सारांश वाचा, मग तो ठेवा किंवा हटवा';

  @override
  String get capAssessmentsLink => 'मूल्यांकने';

  @override
  String get capWhatNext => 'पुढे काय';

  @override
  String get careNoTimesSoon => 'लवकर वेळ उपलब्ध नाही';

  @override
  String get careScopeCardPsychiatrist =>
      'मूल्यांकन, निदान करू शकतात आणि औषधे लिहून देऊ शकतात.';

  @override
  String get careScopeCardClinical =>
      'मूल्यांकन आणि सायकोथेरपी. औषधे लिहून देत नाहीत.';

  @override
  String get careScopeCardCounsellingPsych =>
      'आयुष्यातील तणाव आणि नातेसंबंधांसाठी संवादातून थेरपी. औषधे लिहून देत नाहीत.';

  @override
  String get careScopeCardCounsellor =>
      'आधार देणारे समुपदेशन. निदान करत नाहीत किंवा औषधे लिहून देत नाहीत.';

  @override
  String get careExplainerPsychiatrist =>
      'वैद्यकीय डॉक्टर जे मूल्यांकन, निदान करू शकतात आणि औषधे लिहून देऊ शकतात, आणि थेरपीही देऊ शकतात.';

  @override
  String get careExplainerClinical =>
      'मूल्यांकन करण्यासाठी आणि CBT सारखी नियोजनबद्ध मानसोपचार थेरपी देण्यासाठी प्रशिक्षित सायकॉलॉजिस्ट. औषधे लिहून देत नाहीत.';

  @override
  String get careExplainerCounsellingPsych =>
      'आयुष्यातील तणाव, नातेसंबंध, दुःख आणि बदलांसाठी संवादातून थेरपी देणारे सायकॉलॉजिस्ट. औषधे लिहून देत नाहीत, आणि क्लिनिकल मूल्यांकनासाठी पुढे पाठवतात.';

  @override
  String get careExplainerCounsellor =>
      'बोलण्यासाठी शांत, व्यावहारिक जागा देतात. क्लिनिशियन नाहीत: निदान करत नाहीत किंवा औषधे लिहून देत नाहीत, आणि क्लिनिकल मूल्यांकनाची गरज असल्यास पुढे पाठवतात.';

  @override
  String get careCanDoPsychiatrist =>
      'मूल्यांकन, निदान आणि औषधे लिहून देणे. थेरपीही देऊ शकतात.';

  @override
  String get careCanDoClinical => 'मूल्यांकन आणि नियोजनबद्ध मानसोपचार थेरपी.';

  @override
  String get careCanDoCounsellingPsych =>
      'आयुष्यातील तणाव, नातेसंबंध आणि दुःखासाठी संवादातून थेरपी.';

  @override
  String get careCanDoCounsellor =>
      'ऐकणे, आधार देणे आणि गोष्टींचा विचार करायला मदत करणे.';

  @override
  String get careCannotDoPsychiatrist =>
      'सहसा थेरपिस्टपेक्षा कमी आणि छोटे फॉलो-अप देतात.';

  @override
  String get careCannotDoClinical => 'औषधे लिहून देत नाहीत.';

  @override
  String get careCannotDoCounsellingPsych =>
      'औषधे लिहून देत नाहीत. क्लिनिकल मूल्यांकनासाठी पुढे पाठवतात.';

  @override
  String get careCannotDoCounsellor =>
      'क्लिनिशियन नाहीत. निदान करत नाहीत किंवा औषधे लिहून देत नाहीत.';

  @override
  String get careGoodWhenPsychiatrist =>
      'झोप, मूड किंवा काळजीमुळे रोजच्या आयुष्यावर परिणाम होत असेल, किंवा तुम्हाला औषधांबद्दल बोलायचे असेल.';

  @override
  String get careGoodWhenClinical =>
      'तुम्हाला अनेक सत्रांमध्ये पॅटर्न समजून घ्यायचे आणि कौशल्ये शिकायची असतील.';

  @override
  String get careGoodWhenCounsellingPsych =>
      'आयुष्यातील एखादी गोष्ट जड वाटत असेल आणि तुम्हाला बोलण्यासाठी नियोजनबद्ध जागा हवी असेल.';

  @override
  String get careGoodWhenCounsellor =>
      'तुम्ही पुन्हा स्थिरावत असताना कोणीतरी ऐकावे असे तुम्हाला वाटत असेल.';

  @override
  String get carePluralPsychiatrists => 'मानसोपचारतज्ज्ञ';

  @override
  String get carePluralClinical => 'क्लिनिकल सायकॉलॉजिस्ट';

  @override
  String get carePluralCounsellingPsych => 'समुपदेशन सायकॉलॉजिस्ट';

  @override
  String get carePluralCounsellors => 'समुपदेशक';

  @override
  String get careQualificationMdPsychiatry => 'MD (मानसोपचार)';

  @override
  String get careVerifiedRecently => 'अलीकडे';

  @override
  String careTimeRange(String start, String end) {
    return '$start ते $end';
  }

  @override
  String careDateTimeLong(String date, String time) {
    return '$date, $time';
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
  String get careToday => 'आज';

  @override
  String get careTomorrow => 'उद्या';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिवसांत',
      one: '1 दिवसात',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => '24 तास';

  @override
  String get careRefundPeriod => '5 ते 7 कामकाजाचे दिवस';

  @override
  String get careWhenToday => 'आज';

  @override
  String get careWhenThisWeek => 'हा आठवडा';

  @override
  String get careWhenEvenings => 'संध्याकाळी';

  @override
  String get careWhenWeekends => 'वीकेंडला';

  @override
  String get careFeeAny => 'कोणतेही शुल्क';

  @override
  String careFeeUpTo(String amount) {
    return '$amount पर्यंत';
  }

  @override
  String get careGenderWoman => 'स्त्री';

  @override
  String get careGenderMan => 'पुरुष';

  @override
  String get careShareResultsLabel => 'माझे नवीनतम स्क्रीनिंग निकाल';

  @override
  String get careShareResultsDescription =>
      'पूर्ण झालेल्या तपासण्यांचे गुण आणि मर्यादा. स्क्रीनिंगचे निकाल, निदान नाही.';

  @override
  String get careShareTrendsLabel => 'माझे चार आठवड्यांचे ट्रेंड्स';

  @override
  String get careShareTrendsDescription =>
      'गेल्या 28 दिवसांतील मूड, झोप आणि सराव.';

  @override
  String get careShareAiSummaryLabel => 'AI साथीकडून एक सारांश';

  @override
  String get careShareAiSummaryDescription =>
      'तुम्ही आधी वाचू शकता असा छोटा सारांश. संभाषण स्वतः कधीही नाही.';

  @override
  String get careShareNothing => 'काहीही शेअर केलेले नाही';

  @override
  String get careShareResultsShort => 'नवीनतम स्क्रीनिंग निकाल';

  @override
  String get careShareTrendsShort => 'चार आठवड्यांचे ट्रेंड्स';

  @override
  String get careShareAiSummaryShort => 'AI साथीचा सारांश';

  @override
  String get careListSeparator => ', ';

  @override
  String get careTabUpcoming => 'आगामी';

  @override
  String get careTabPast => 'मागील';

  @override
  String get careTabCancelled => 'रद्द';

  @override
  String get careRatingHelpful => 'उपयोगी';

  @override
  String get careRatingMixed => 'संमिश्र';

  @override
  String get careRatingNotHelpful => 'उपयोगी नाही';

  @override
  String careReviewWeekOf(String date) {
    return 'आढावा · $date चा आठवडा';
  }

  @override
  String get careYourProfessional => 'तुमचे तज्ज्ञ';

  @override
  String get careProNotFoundTitle => 'आम्हाला हे तज्ज्ञ सापडले नाहीत';

  @override
  String get careProNotFoundBody =>
      'ते कदाचित आता नवीन बुकिंग घेत नसतील. शोधात दिसणारे सर्वजण पडताळलेले आणि उपलब्ध आहेत.';

  @override
  String get careFindAProfessional => 'तज्ज्ञ शोधा';

  @override
  String get careAppointmentsTitle => 'अपॉइंटमेंट्स';

  @override
  String get careRemindersPrivacyNote =>
      'रिमाइंडर्स तुमच्या लॉक स्क्रीनवर कधीही तज्ज्ञांचे नाव दाखवत नाहीत.';

  @override
  String get careAppointmentTitle => 'अपॉइंटमेंट';

  @override
  String get careAppointmentNotFoundTitle =>
      'आम्हाला ही अपॉइंटमेंट सापडली नाही';

  @override
  String get careAppointmentNotFoundBody =>
      'ती हलवली किंवा काढून टाकली गेली असेल.';

  @override
  String get careAllAppointments => 'सर्व अपॉइंटमेंट्स';

  @override
  String get careBookingTitle => 'बुकिंग';

  @override
  String get careBookingClosePending => 'बंद करा, बुकिंग प्रलंबित राहील';

  @override
  String get careBookingBackToReview => 'आढाव्याकडे परत';

  @override
  String get careViewAppointment => 'अपॉइंटमेंट पाहा';

  @override
  String get careBackToHome => 'होमवर परत';

  @override
  String get careYourAppointments => 'तुमच्या अपॉइंटमेंट्स';

  @override
  String get careFilters => 'फिल्टर्स';

  @override
  String careFiltersOn(int count) {
    return 'फिल्टर्स, $count सुरू';
  }

  @override
  String get careNoMatches => 'काहीही जुळत नाही';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पडताळलेले तज्ज्ञ',
      one: '1 पडताळलेले तज्ज्ञ',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote =>
      'प्रत्येक तज्ज्ञांचे नोंदणी तपशील बुकिंगसाठी उपलब्ध होण्यापूर्वी Mettafy तपासते.';

  @override
  String get careRemoveFromSaved => 'सेव्ह केलेल्यांतून काढा';

  @override
  String get careSaveProfile => 'प्रोफाइल सेव्ह करा';

  @override
  String get careSavedToList => 'तुमच्या यादीत सेव्ह केले';

  @override
  String get careRemovedFromSaved => 'सेव्ह केलेल्यांतून काढले';

  @override
  String get careSeeAllAvailability => 'सर्व उपलब्धता पाहा';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return 'तुमचा केअर प्लॅन, $name यांनी लिहिलेला. $date रोजी अपडेट केला';
  }

  @override
  String get careYourCarePlan => 'तुमचा केअर प्लॅन';

  @override
  String careWrittenByUpdated(String name, String date) {
    return '$name यांनी लिहिलेला · $date रोजी अपडेट';
  }

  @override
  String get careOfflineTitle => 'तुम्ही ऑफलाइन आहात';

  @override
  String get careLoadFailedTitle => 'हे लोड करता आले नाही';

  @override
  String get careCheckConnection =>
      'तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get careAppointmentMissingTitle => 'आम्हाला ती अपॉइंटमेंट सापडली नाही';

  @override
  String get careAppointmentMissingBody =>
      'ती रद्द झाली असेल किंवा हलवली गेली असेल.';

  @override
  String get careSearchHint => 'नाव, भाषा किंवा समस्या';

  @override
  String get careSearchLabel => 'नाव, भाषा किंवा समस्येनुसार शोधा';

  @override
  String get careTypeOfProfessional => 'तज्ज्ञांचा प्रकार';

  @override
  String get careKindAll => 'सर्व';

  @override
  String get careClearFilters => 'फिल्टर्स काढा';

  @override
  String get careClear => 'काढा';

  @override
  String get careCredentialsVerified => 'पात्रता पडताळलेली';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name, $kind. $scope पुढील वेळ: $next. $languages. $fee';
  }

  @override
  String careKindQualification(String kind, String qualification) {
    return '$kind · $qualification';
  }

  @override
  String careNextSlot(String time) {
    return 'पुढील: $time';
  }

  @override
  String get careKindGuideCardSemantics =>
      'कोणाकडे जावे याची खात्री नाही? प्रत्येक प्रकारचे तज्ज्ञ काय करू शकतात आणि काय नाही';

  @override
  String get careNotSureWhoToSee => 'कोणाकडे जावे याची खात्री नाही?';

  @override
  String get careKindGuideCardBody =>
      'प्रत्येक प्रकारचे तज्ज्ञ काय करू शकतात आणि काय नाही';

  @override
  String get careKindGuideTitle => 'माझ्यासाठी कोणते तज्ज्ञ योग्य आहेत?';

  @override
  String get careKindGuideIntro =>
      'यापैकी कोणीही पहिली चांगली पायरी आहे. तुम्हाला खात्री नसल्यास, समुपदेशक किंवा सायकॉलॉजिस्ट तुम्हाला ठरवायला मदत करू शकतात आणि पुढे पाठवू शकतात.';

  @override
  String get careClinician => 'क्लिनिशियन';

  @override
  String get careNotAClinician => 'क्लिनिशियन नाहीत';

  @override
  String careSeeKind(String kinds) {
    return '$kinds पाहा';
  }

  @override
  String get careNeedHelpNowLead => 'आत्ता मदत हवी आहे? ';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return '\'आत्ता मदत\' वापरा, किंवा $crisisLine वर कॉल करा. ते मोफत आणि नेहमी उपलब्ध आहे.';
  }

  @override
  String get careFilterProfessional => 'तज्ज्ञ';

  @override
  String get careFilterConsultationType => 'सल्ल्याचा प्रकार';

  @override
  String get careFilterLanguage => 'भाषा';

  @override
  String get careFilterWhen => 'केव्हा';

  @override
  String get careFilterFee => 'प्रति सत्र शुल्क';

  @override
  String get careFilterPreferToSee => 'मला यांच्याकडे जायला आवडेल';

  @override
  String get careNoPreference => 'काहीही पसंती नाही';

  @override
  String get careClearAll => 'सर्व काढा';

  @override
  String get careNoMatchesYet => 'अजून काहीही जुळत नाही';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तज्ज्ञ दाखवा',
      one: '1 तज्ज्ञ दाखवा',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return '“$query” शी काहीही जुळत नाही. नाव, भाषा किंवा झोपेसारखी एखादी समस्या वापरून पाहा.';
  }

  @override
  String careNoResultsFilters(String filters) {
    return '$filters एकत्र निवडल्यावर या आठवड्यात कोणीही सापडले नाही. एखादा फिल्टर सैल केल्याने सहसा मदत होते.';
  }

  @override
  String get careNoResultsTitle => 'या सर्व फिल्टर्सशी कोणीही जुळत नाही';

  @override
  String get careClearSearch => 'शोध काढा';

  @override
  String careRemoveFilter(String filter) {
    return '“$filter” काढा';
  }

  @override
  String get careClearAllFilters => 'सर्व फिल्टर्स काढा';

  @override
  String careListAnd(String items, String last) {
    return '$items आणि $last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पुनरावलोकनांतून',
      one: '1 पुनरावलोकनातून',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years वर्षांचा',
      one: '1 वर्षाचा',
    );
    return '$_temp0 $rating · $_temp1 अनुभव';
  }

  @override
  String careWhatKindDoes(String kind) {
    return '$kind काय करतात';
  }

  @override
  String get careCompareKinds => 'तज्ज्ञांच्या प्रकारांची तुलना करा';

  @override
  String get careCredentials => 'पात्रता';

  @override
  String get careQualification => 'शिक्षण';

  @override
  String get careRegistration => 'नोंदणी';

  @override
  String get careVerifiedByMettafy => 'Mettafy द्वारे पडताळलेले';

  @override
  String get careExperience => 'अनुभव';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वर्षे',
      one: '1 वर्ष',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => 'भाषा';

  @override
  String get careBasedIn => 'ठिकाण';

  @override
  String careBasedInValue(String city) {
    return '$city · संपूर्ण भारतातील लोकांना ऑनलाइन भेटतात';
  }

  @override
  String get careConsultations => 'सल्ला सत्रे';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · $minutes मिनिटे';
  }

  @override
  String careFreeCancelBefore(String window) {
    return 'सुरुवातीच्या $window आधीपर्यंत मोफत रद्द करा किंवा वेळ बदला.';
  }

  @override
  String get careAbout => 'माहिती';

  @override
  String get careNextAvailable => 'पुढील उपलब्ध';

  @override
  String get careNoOpenTimesThreeWeeks =>
      'पुढच्या तीन आठवड्यांत कोणतीही वेळ उपलब्ध नाही.';

  @override
  String get careWhatPeopleSay => 'लोक काय म्हणतात';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पुनरावलोकनांतून',
      one: '1 पुनरावलोकनातून',
    );
    return '$_temp0 5 पैकी $rating रेटिंग';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote =>
      'पुनरावलोकने सत्र पूर्ण केलेल्या लोकांकडून येतात. नावे कधीही दाखवली जात नाहीत.';

  @override
  String careQuoted(String text) {
    return '“$text”';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return 'बुकिंग · $total पैकी पायरी $step';
  }

  @override
  String careStepOf(int step, int total) {
    return '$total पैकी पायरी $step';
  }

  @override
  String get careMorning => 'सकाळ';

  @override
  String get careAfternoon => 'दुपार';

  @override
  String get careEvening => 'संध्याकाळ';

  @override
  String get carePreviousWeek => 'मागचा आठवडा';

  @override
  String get careNextWeek => 'पुढचा आठवडा';

  @override
  String get careDotMeansOpen => 'ठिपका म्हणजे त्या दिवशी वेळ उपलब्ध आहे.';

  @override
  String careSlotJustBooked(String time) {
    return '$time ही वेळ आत्ताच दुसऱ्या कोणी बुक केली';
  }

  @override
  String get careSlotJustBookedBody =>
      'तुमच्याकडून कोणतेही शुल्क घेतलेले नाही. खाली दुसरी वेळ निवडा.';

  @override
  String get careDismiss => 'बंद करा';

  @override
  String get careThatDidntWork => 'ते जमले नाही';

  @override
  String careNoTimesLeftOn(String weekday) {
    return '$weekday ला कोणतीही वेळ शिल्लक नाही';
  }

  @override
  String get carePickDayWithDot =>
      'ठिपका असलेला दिवस निवडा, किंवा पुढचा आठवडा पाहा.';

  @override
  String get careTimesInIst =>
      'वेळा तुमच्या टाइम झोनमध्ये, भारतीय प्रमाण वेळेनुसार (IST) दाखवल्या आहेत.';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time, बुक झाली';
  }

  @override
  String get careShareBeforeSession => 'सत्रापूर्वी शेअर करा';

  @override
  String careShareConsentNote(String name) {
    return '$name काय पाहू शकतात ते तुम्ही निवडता, आणि कधीही शेअर करणे थांबवू शकता. Mettafy मधील इतर काहीही शेअर केले जात नाही.';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => 'सल्ला शुल्क';

  @override
  String get careProSaving => 'Pro बचत';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => 'कर आणि शुल्क';

  @override
  String get careIncluded => 'समाविष्ट';

  @override
  String get careYouPay => 'तुम्ही भरता';

  @override
  String get careProSavingNote =>
      'बचतीचा खर्च Mettafy करते: तुमच्या तज्ज्ञांना तरीही त्यांचे पूर्ण शुल्क मिळते.';

  @override
  String get carePaymentPending => 'पेमेंट प्रलंबित';

  @override
  String get careStatusCancelled => 'रद्द';

  @override
  String get careStatusCompleted => 'पूर्ण';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · $minutes मिनिटे · $name';
  }

  @override
  String get careCheckPayment => 'पेमेंट तपासा';

  @override
  String get careJoinNow => 'आत्ता जॉइन करा';

  @override
  String careJoinOpensBefore(int minutes) {
    return '$minutes मिनिटे आधी जॉइन करता येते';
  }

  @override
  String get careDetails => 'तपशील';

  @override
  String get careBookAgain => 'पुन्हा बुक करा';

  @override
  String get careGiveFeedback => 'अभिप्राय द्या';

  @override
  String get careBookAnotherTime => 'दुसरी वेळ बुक करा';

  @override
  String get careEmptyUpcomingTitle => 'अजून काहीही बुक केलेले नाही';

  @override
  String get careEmptyUpcomingBody =>
      'तुम्ही सल्ला सत्र बुक केल्यावर ते इथे दिसते, सुरू होण्यापूर्वी रिमाइंडरसह.';

  @override
  String get careEmptyPastTitle => 'मागील सल्ला सत्रे नाहीत';

  @override
  String get careEmptyPastBody => 'तुम्ही घेतलेली सत्रे इथे दिसतील.';

  @override
  String get careEmptyCancelledTitle => 'काहीही रद्द केलेले नाही';

  @override
  String get careEmptyCancelledBody =>
      'रद्द केलेल्या अपॉइंटमेंट्स आणि त्यांचे परतावे इथे दिसतात.';

  @override
  String get careChooseTimeToContinue => 'पुढे जाण्यासाठी वेळ निवडा';

  @override
  String get careConfirmNewTime => 'नवीन वेळ निश्चित करा';

  @override
  String carePayAndConfirm(String amount) {
    return '$amount भरा आणि निश्चित करा';
  }

  @override
  String get careContinue => 'पुढे चला';

  @override
  String get carePayOnWeb => 'सध्या वेबवर पेमेंट करा.';

  @override
  String get carePaymentsUnavailable =>
      'पेमेंट्स सध्या उपलब्ध नाहीत. काहीही आकारले गेलेले नाही.';

  @override
  String careMoveAppointmentWith(String name) {
    return '$name यांच्यासोबतची तुमची अपॉइंटमेंट हलवा';
  }

  @override
  String careChooseTimeWith(String name) {
    return '$name यांच्यासोबत वेळ निवडा';
  }

  @override
  String careCurrently(String when) {
    return 'सध्या $when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return 'सुरुवातीच्या $window आधीपर्यंत वेळ बदलणे मोफत आहे.';
  }

  @override
  String careWhatShouldSee(String name) {
    return '$name यांनी काय पाहावे असे तुम्हाला वाटते?';
  }

  @override
  String careShareStepIntro(String name) {
    return 'तुम्ही इथे सुरू केलेलेच $name यांना दिसते, आणि फक्त या सल्ल्यासाठी. शेअर करणे ऐच्छिक आहे; सत्र दोन्ही प्रकारे होते.';
  }

  @override
  String get careNeverShared => 'कधीही शेअर केले जात नाही';

  @override
  String get careNeverSharedAi => 'AI साथीसोबतची तुमची संभाषणे';

  @override
  String get careNeverSharedJournal =>
      'जर्नलमधील नोंदी आणि आवाजाची रेकॉर्डिंग्ज';

  @override
  String get careNeverSharedOther => 'इतर अपॉइंटमेंट्समधील काहीही';

  @override
  String get careNoteLabel => 'कशाबद्दल बोलायला आवडेल? (ऐच्छिक)';

  @override
  String get careNoteHint =>
      'उदाहरणार्थ: एका डेडलाइनपासून झोप लागणे कठीण झाले आहे';

  @override
  String get careNoteHelper =>
      'फक्त तुमच्यासाठी खाजगी. तुमच्या लक्षात राहावे म्हणून तुमच्या अपॉइंटमेंटवर दाखवले जाते.';

  @override
  String get careCheckNewTime => 'नवीन वेळ तपासा';

  @override
  String get careReviewAndPay => 'आढावा घ्या आणि पेमेंट करा';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · $minutes मिनिटे';
  }

  @override
  String careMovingFrom(String when) {
    return '$when वरून हलवत आहे';
  }

  @override
  String careSharingWith(String name) {
    return '$name यांच्यासोबत शेअर करत आहे';
  }

  @override
  String get careChange => 'बदला';

  @override
  String careProEndsBeforeSession(String date) {
    return 'तुमचा Pro प्लॅन $date रोजी, या सत्रापूर्वी संपतो. तुम्ही आत्ता पेमेंट करत असल्यामुळे सूट लागू होते.';
  }

  @override
  String get carePayWith => 'याद्वारे पेमेंट करा';

  @override
  String get careRazorpayCheckout => 'Razorpay सुरक्षित चेकआउट';

  @override
  String get carePayDemoNote =>
      'पेमेंट्स डेमो मोडमध्ये आहेत. पेमेंट कसे संपावे ते तुम्ही निवडता; काहीही आकारले जात नाही.';

  @override
  String get carePayWebOnlyNote =>
      'सध्या वेबवर पेमेंट करा. Razorpay चेकआउट Mettafy च्या ब्राउझर आवृत्तीत उघडते.';

  @override
  String get carePayRazorpayNote =>
      'कार्ड, UPI, नेट बँकिंग किंवा वॉलेट. तुम्ही पेमेंटचे तपशील Razorpay वर भरता, Mettafy मध्ये कधीही नाही.';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return 'तुम्ही पेमेंट करत असताना तुमचा स्लॉट $minutes मिनिटांसाठी राखून ठेवला आहे.';
  }

  @override
  String get careAddedToCalendar =>
      'तुमच्या कॅलेंडरमध्ये जोडले. इव्हेंटचे नाव फक्त “अपॉइंटमेंट” आहे.';

  @override
  String get careTryAnotherMethod => 'दुसरी पद्धत वापरून पाहा';

  @override
  String get careTryAgain => 'पुन्हा करून पाहा';

  @override
  String get carePaymentFailedTitle => 'पेमेंट पूर्ण झाले नाही';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return 'तुमच्याकडून कोणतेही शुल्क घेतलेले नाही. $name यांच्यासोबतचा तुमचा स्लॉट आणखी $minutes मिनिटे राखून ठेवला आहे.';
  }

  @override
  String get carePaymentConfirmingTitle => 'पेमेंटची पुष्टी होत आहे';

  @override
  String get carePaymentConfirmingBody =>
      'याला एक मिनिटापर्यंत वेळ लागू शकतो. कृपया ही स्क्रीन उघडी ठेवा; तुमचा स्लॉट राखून ठेवला आहे.';

  @override
  String get careCheckStatus => 'स्थिती तपासा';

  @override
  String get careNeedHelpWithPayment => 'पेमेंटसाठी मदत हवी आहे?';

  @override
  String get careHelpWithPayment => 'पेमेंटसाठी मदत';

  @override
  String get careHelpWithPaymentBody =>
      'तुमच्या खात्यातून पैसे गेले पण एका तासात बुकिंग निश्चित झाले नाही, तर ते आपोआप परत केले जातात. तुम्ही पेमेंट केल्याच्या वेळेसह सेटिंग्जमधून सपोर्टला लिहू शकता.';

  @override
  String careMovedTo(String weekday, String time) {
    return '$weekday, $time वर हलवले';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when. $name यांना कळवले आहे. तुम्ही शेअर करायचे निवडलेले सर्व काही तसेच राहील.';
  }

  @override
  String get careAddToCalendar => 'कॅलेंडरमध्ये जोडा';

  @override
  String get careYouAreBooked => 'तुमचे बुकिंग झाले';

  @override
  String get careBookedBody =>
      'आम्ही तपशील तुमच्या ईमेलवर पाठवले आहेत. अपॉइंटमेंटबद्दल काहीही तुमच्या लॉक स्क्रीनवर दिसणार नाही.';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · $minutes मिनिटे';
  }

  @override
  String careSharingSummary(String items) {
    return 'शेअर करत आहे: $items';
  }

  @override
  String get careStatusConfirmed => 'निश्चित';

  @override
  String get carePaymentHeldBody =>
      'तुमचा स्लॉट राखून ठेवला आहे. याला एक मिनिटापर्यंत वेळ लागू शकतो; पुष्टी झाल्यावर आम्ही तुम्हाला कळवू.';

  @override
  String get carePaymentReceived => 'पेमेंट मिळाले. तुमचे बुकिंग झाले.';

  @override
  String get carePaymentStillConfirming =>
      'अजून पुष्टी होत आहे. आम्ही तुम्हाला कळवू.';

  @override
  String careRangeMode(String range, String mode) {
    return '$range · $mode';
  }

  @override
  String careKindLanguages(String kind, String languages) {
    return '$kind · $languages';
  }

  @override
  String get careJoinAfterPayment => 'पेमेंटची पुष्टी झाल्यावर जॉइन करता येईल';

  @override
  String get careJoinConsultation => 'सल्ला सत्रात जॉइन करा';

  @override
  String careJoinOpensAt(String time) {
    return '$time वाजता जॉइन करता येईल';
  }

  @override
  String get careTestCameraMic => 'कॅमेरा आणि मायक्रोफोन तपासा';

  @override
  String get careBeforeYouJoin => 'जॉइन करण्यापूर्वी';

  @override
  String get careNoteWhatToTalkAbout =>
      'तुम्हाला कशाबद्दल बोलायचे आहे ते नोंदवा';

  @override
  String careYourNoteValue(String note) {
    return 'तुमची नोंद: $note';
  }

  @override
  String get careHowToPrepare => 'तयारी कशी करावी';

  @override
  String get careReschedule => 'वेळ बदला';

  @override
  String get careCancel => 'रद्द करा';

  @override
  String get careCancelAppointment => 'अपॉइंटमेंट रद्द करा';

  @override
  String careFreeCancelUntil(String when) {
    return '$when पर्यंत मोफत रद्द करा किंवा वेळ बदला. त्यानंतर शुल्क परत केले जात नाही.';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return 'हे सुरुवातीच्या $window च्या आत आहे, त्यामुळे रद्द केल्यास शुल्क परत केले जात नाही. तुम्ही तरीही एकदा वेळ बदलू शकता.';
  }

  @override
  String get careLockScreenNote =>
      'या अपॉइंटमेंटबद्दल काहीही तुमच्या लॉक स्क्रीनवर दिसत नाही. रिमाइंडर्समध्ये फक्त “तुमची एक अपॉइंटमेंट आहे” असे असते.';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · $minutes मिनिटे';
  }

  @override
  String get careHowWasIt => 'कसे होते?';

  @override
  String get careThanksForFeedback => 'तुमच्या अभिप्रायाबद्दल धन्यवाद';

  @override
  String get careBookFollowUp => 'फॉलो-अप बुक करा';

  @override
  String get careWhatYouShared => 'तुम्ही काय शेअर केले';

  @override
  String get careNothingIsShared => 'काहीही शेअर केलेले नाही';

  @override
  String careStillShared(String items) {
    return 'अजूनही शेअर केलेले: $items';
  }

  @override
  String get careStop => 'थांबवा';

  @override
  String careNoLongerSees(String name) {
    return '$name यांना तुम्ही शेअर केलेले आता दिसू शकत नाही.';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return '$name यांच्याकडून तुमचा केअर प्लॅन';
  }

  @override
  String get careCancelledTitle => 'तुमची अपॉइंटमेंट रद्द झाली आहे';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$when, $name यांच्यासोबत. तुमचा $amount चा परतावा $period मध्ये तुमच्या मूळ पेमेंट पद्धतीवर पोहोचेल.';
  }

  @override
  String get careTipQuietPlace =>
      'एखादी शांत, खाजगी जागा शोधा आणि शक्य असल्यास हेडफोन्स वापरा.';

  @override
  String get careTipWifi =>
      'शक्य असल्यास Wi-Fi वर जॉइन करा. कमकुवत कनेक्शनवर फक्त ऑडिओ चालतो.';

  @override
  String get careTipJotDown =>
      'तुम्हाला सर्वात जास्त ज्याबद्दल बोलायचे आहे अशा दोन-तीन गोष्टी लिहून ठेवा.';

  @override
  String get careTipMedicines =>
      'लागू असल्यास, तुम्ही घेत असलेल्या औषधांची यादी जवळ ठेवा.';

  @override
  String careNothingPreparedOk(String name) {
    return 'काहीही तयारी न करता आलात तरी चालेल. $name संभाषणात मार्गदर्शन करतील.';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text. $action';
  }

  @override
  String careWhatCanSee(String name) {
    return '$name काय पाहू शकतात';
  }

  @override
  String careManageSharingBody(String name) {
    return 'तुम्ही एखादी गोष्ट बंद करताच $name यांचा ॲक्सेस जातो. त्यांनी लिहिलेल्या क्लिनिकल नोट्स त्यांच्या आहेत; तुम्ही शेअर केलेले तुमचेच राहते.';
  }

  @override
  String get careDone => 'झाले';

  @override
  String get careStopSharingEverything => 'सर्व शेअर करणे थांबवा';

  @override
  String get careStarterSleep => 'अलीकडे झोप लागणे कठीण झाले आहे';

  @override
  String get careStarterWorry => 'कामानंतरची काळजी';

  @override
  String get careStarterMedication => 'औषधांबद्दल प्रश्न';

  @override
  String get careStarterScreening => 'स्क्रीनिंग निकालाचा अर्थ काय';

  @override
  String get careWhatToTalkAbout => 'तुम्हाला कशाबद्दल बोलायला आवडेल?';

  @override
  String get careNotePrivate =>
      'ही नोंद फक्त तुमच्यासाठी खाजगी आहे. हवे असल्यास सत्रात तिचा विषय काढा.';

  @override
  String get careYourNote => 'तुमची नोंद';

  @override
  String get careNoteFewWords => 'काही शब्द पुरेसे आहेत';

  @override
  String get careSaveNote => 'नोंद सेव्ह करा';

  @override
  String get careNoteSaved => 'नोंद सेव्ह झाली';

  @override
  String get careCancelThisTitle => 'ही अपॉइंटमेंट रद्द करायची?';

  @override
  String careCancelRefundBody(String amount) {
    return 'तुम्ही मोफत रद्द करण्याच्या कालावधीत आहात, त्यामुळे $amount तुमच्या मूळ पेमेंट पद्धतीवर परत केले जातील.';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return 'हे सुरुवातीच्या $window पेक्षा कमी वेळ आधी आहे, त्यामुळे शुल्क परत केले जात नाही. एकदा वेळ बदलणे अजूनही मोफत आहे.';
  }

  @override
  String get careKeepAppointment => 'माझी अपॉइंटमेंट ठेवा';

  @override
  String get careRescheduleInstead => 'त्याऐवजी वेळ बदला';

  @override
  String get careCancelFailed =>
      'हे रद्द करता आले नाही. थोड्या वेळाने पुन्हा प्रयत्न करा.';

  @override
  String careCancelDone(String name) {
    return 'अपॉइंटमेंट रद्द झाली. $name यांना कळवले आहे.';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return 'प्रत्येक सल्ला सत्राच्या $minutes मिनिटे आधी जॉइन करता येते. प्रत्येक तज्ज्ञ काय पाहू शकतात ते तुम्ही ठरवता.';
  }

  @override
  String get careCarePlan => 'केअर प्लॅन';

  @override
  String get careAppointmentNotFoundBodyWeb =>
      'ती हलवली किंवा काढून टाकली गेली असेल. तुमच्या इतर अपॉइंटमेंट्स खाली आहेत.';

  @override
  String get careBook => 'बुक करा';

  @override
  String get careBackToProfile => 'प्रोफाइलकडे परत';

  @override
  String get careBack => 'मागे';

  @override
  String get careYourBooking => 'तुमचे बुकिंग';

  @override
  String get careSummaryWhen => 'केव्हा';

  @override
  String get careNotChosenYet => 'अजून निवडलेले नाही';

  @override
  String get careSummaryConsultation => 'सल्ला सत्र';

  @override
  String get careSummarySharing => 'शेअरिंग';

  @override
  String get careFindWebSubtitle =>
      'मानसोपचारतज्ज्ञ, सायकॉलॉजिस्ट आणि समुपदेशक, प्रत्येकजण पडताळलेले. प्रत्येक प्रोफाइल ते तज्ज्ञ काय करू शकतात आणि काय नाही ते सांगते.';

  @override
  String careFiltersCount(int count) {
    return 'फिल्टर्स · $count';
  }

  @override
  String carePreviewOf(String name) {
    return '$name यांचे प्रिव्ह्यू';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · $minutes मिनिटे';
  }

  @override
  String get careViewFullProfile => 'संपूर्ण प्रोफाइल पाहा';

  @override
  String get careNoPlanTitle => 'अजून केअर प्लॅन नाही';

  @override
  String get careNoPlanBody =>
      'सल्ला सत्रानंतर, मानसोपचारतज्ज्ञ किंवा सायकॉलॉजिस्ट इथे तुमच्यासोबत एक प्लॅन शेअर करू शकतात.';

  @override
  String carePlanWebSubtitle(String name) {
    return '$name यांनी लिहिलेला. फक्त वाचण्यासाठी: Mettafy तुम्हाला तो पाळायला मदत करते, आणि कधीही बदलत नाही.';
  }

  @override
  String get careWrittenByClinician => 'तुमच्या क्लिनिशियनने लिहिलेला';

  @override
  String get careReadOnly => 'फक्त वाचण्यासाठी';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · $date रोजी अपडेट';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return 'फक्त $name हा प्लॅन बदलू शकतात. Mettafy आणि AI साथी तुम्हाला त्याची आठवण करून देऊ शकतात, पण कधीही बदलत नाहीत.';
  }

  @override
  String get careThePlan => 'प्लॅन';

  @override
  String careInAuthorsWords(String name) {
    return '$name यांच्या शब्दांत';
  }

  @override
  String get careGoalsFourWeeks => 'पुढच्या चार आठवड्यांची उद्दिष्टे';

  @override
  String get careFollowUpTasks => 'फॉलो-अप कामे';

  @override
  String careTasksDoneOf(int done, int total) {
    return 'तुमच्या $total पैकी $done पूर्ण';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {
      'true': ', पूर्ण',
      'other': '',
    });
    return '$title, तुमच्यासाठी, $due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return 'तुम्ही · $due';
  }

  @override
  String careOpenTask(String title) {
    return '$title उघडा';
  }

  @override
  String careTaskTheirsSemantics(String title, String name, String due) {
    return '$title, $name यांच्यासाठी, $due';
  }

  @override
  String careTaskNameDue(String name, String due) {
    return '$name · $due';
  }

  @override
  String get careTickingNote =>
      'काम पूर्ण म्हणून खूण केल्याने तुमची प्रगती नोंदवली जाते. त्याने प्लॅन बदलत नाही.';

  @override
  String get careNextReview => 'पुढचा आढावा';

  @override
  String careReviewNotBooked(String when) {
    return '$when · अजून बुक केलेले नाही';
  }

  @override
  String careBookedFor(String when) {
    return '$when साठी बुक केले';
  }

  @override
  String get careFindATime => 'वेळ शोधा';

  @override
  String get careBetweenSessions => 'सत्रांच्या दरम्यान';

  @override
  String get careHelpNow => 'आत्ता मदत';

  @override
  String get careQuestionsAboutPlan =>
      'प्लॅनबद्दल प्रश्न आहेत? ते तुमच्या पुढच्या सल्ला सत्रात विचारा.';

  @override
  String get careLeaveConsultationTitle => 'सल्ला सत्रातून बाहेर पडायचे?';

  @override
  String careLeaveConsultationBody(String time) {
    return 'तुम्ही $time पर्यंत तुमच्या अपॉइंटमेंटमधून पुन्हा जॉइन करू शकता.';
  }

  @override
  String get careStay => 'थांबा';

  @override
  String get careLeave => 'बाहेर पडा';

  @override
  String get careYourCameraPreview => 'तुमच्या कॅमेऱ्याचे प्रिव्ह्यू';

  @override
  String get careCameraNotAvailable => 'कॅमेरा उपलब्ध नाही';

  @override
  String get careStartingCamera => 'तुमचा कॅमेरा सुरू होत आहे…';

  @override
  String get careCameraIsOff => 'कॅमेरा बंद आहे';

  @override
  String get careCouldntConnect => 'तुम्हाला कनेक्ट करता आले नाही';

  @override
  String get careCameraNotWorkingTitle => 'तुमचा कॅमेरा काम करत नाही';

  @override
  String careCameraNotWorkingBody(String name) {
    return 'तो दुरुस्त होईपर्यंत तुम्ही फक्त ऑडिओने जॉइन करू शकता. तुम्ही ऑडिओवर आहात हे $name यांना कळवले जाईल.';
  }

  @override
  String get careCheckCameraMic => 'तुमचा कॅमेरा आणि मायक्रोफोन तपासा';

  @override
  String get careReadyToJoin => 'जॉइन करायला तयार?';

  @override
  String get careDeviceCheckNote =>
      'काहीही रेकॉर्ड केले किंवा पाठवले जात नाही. हे फक्त तुमची डिव्हाइसेस तपासते.';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$when, $name यांच्यासोबत. सत्रे कधीही रेकॉर्ड केली जात नाहीत.';
  }

  @override
  String get careMicPickingUp => 'मायक्रोफोनला आवाज येत आहे';

  @override
  String get careMicIsOff => 'मायक्रोफोन बंद आहे';

  @override
  String get careMuteMic => 'मायक्रोफोन म्यूट करा';

  @override
  String get careUnmuteMic => 'मायक्रोफोन अनम्यूट करा';

  @override
  String get careTurnCameraOff => 'कॅमेरा बंद करा';

  @override
  String get careTurnCameraOn => 'कॅमेरा सुरू करा';

  @override
  String get careJoinWithAudio => 'ऑडिओने जॉइन करा';

  @override
  String get careTestCameraAgain => 'कॅमेरा पुन्हा तपासा';

  @override
  String get careEverythingWorks => 'सर्व काही चालत आहे';

  @override
  String get careMyCameraNotWorking => 'माझा कॅमेरा काम करत नाही';

  @override
  String get careClose => 'बंद करा';

  @override
  String get careDeviceCheck => 'डिव्हाइस तपासणी';

  @override
  String get careVideoConsultation => 'व्हिडिओ सल्ला';

  @override
  String get careNetGood => 'चांगले कनेक्शन';

  @override
  String get careNetWeak => 'कमकुवत कनेक्शन';

  @override
  String get careNetReconnecting => 'पुन्हा कनेक्ट होत आहे';

  @override
  String carePrivateSessionElapsed(String clock) {
    return 'खाजगी सत्र, $clock झाले';
  }

  @override
  String get carePrivateSession => 'खाजगी सत्र';

  @override
  String carePrivateClock(String clock) {
    return 'खाजगी · $clock';
  }

  @override
  String get carePrivate => 'खाजगी';

  @override
  String careNetSemantics(String status) {
    return '$status. कनेक्शनचा तपशील';
  }

  @override
  String careVideoOf(String name) {
    return '$name यांचा व्हिडिओ';
  }

  @override
  String carePeerLeft(String name) {
    return '$name कॉलमधून बाहेर पडले आहेत';
  }

  @override
  String carePeerTold(String name) {
    return 'तुम्ही इथे आहात हे $name यांना कळवले आहे';
  }

  @override
  String get careConnecting => 'कनेक्ट होत आहे…';

  @override
  String carePeerMutedCamOff(String name) {
    return '$name म्यूट आहेत · कॅमेरा बंद';
  }

  @override
  String get careCameraOff => 'कॅमेरा बंद';

  @override
  String careStayHereRejoin(String name, String time) {
    return 'इथेच थांबा: $name $time पर्यंत पुन्हा जॉइन करू शकतात.';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return 'तुम्ही वेटिंग रूममध्ये आहात. $name तुम्हाला $time वाजता आत घेतील.';
  }

  @override
  String get careYourCameraIsOff => 'तुमचा कॅमेरा बंद आहे';

  @override
  String get careYou => 'तुम्ही';

  @override
  String get careYouAreMuted => 'तुम्ही म्यूट आहात';

  @override
  String get careCloseChat => 'चॅट बंद करा';

  @override
  String get careOpenChat => 'चॅट उघडा';

  @override
  String get careLeaveConsultation => 'सल्ला सत्रातून बाहेर पडा';

  @override
  String get careLeaveWaitingRoom => 'वेटिंग रूममधून बाहेर पडा';

  @override
  String get careSlowConnectionTitle => 'कनेक्शन धीमे आहे';

  @override
  String get careSlowConnectionBody =>
      'व्हिडिओ थांबू शकतो. कमकुवत कनेक्शनवर फक्त ऑडिओ चांगला चालतो.';

  @override
  String get careAudioOnly => 'फक्त ऑडिओ';

  @override
  String get careOnAudio => 'ऑडिओवर';

  @override
  String get careConnectionProblem => 'कनेक्शनमध्ये अडचण';

  @override
  String careChatNotReady(String name) {
    return '$name जॉइन झाल्यावर थोड्याच वेळात चॅट कनेक्ट होते. थोड्या वेळाने पुन्हा प्रयत्न करा.';
  }

  @override
  String get careConnection => 'कनेक्शन';

  @override
  String get careNetGoodBody =>
      'तुमचे कनेक्शन चांगले आहे. व्हिडिओ आणि ऑडिओ स्पष्ट असायला हवेत.';

  @override
  String get careNetWeakBody =>
      'तुमचे कनेक्शन धीमे आहे. व्हिडिओ थांबू शकतो; फक्त ऑडिओवर गेल्याने सहसा मदत होते.';

  @override
  String get careNetReconnectingBody =>
      'क्षणभर कनेक्शन तुटले आणि आम्ही पुन्हा कनेक्ट करत आहोत.';

  @override
  String get careSwitchToAudio => 'फक्त ऑडिओवर जा';

  @override
  String get careTurnVideoOn => 'व्हिडिओ पुन्हा सुरू करा';

  @override
  String get careReconnectingEllipsis => 'पुन्हा कनेक्ट होत आहे…';

  @override
  String get careReconnectingBody =>
      'तुम्ही अजूनही सत्रात आहात. याला सहसा काही सेकंद लागतात; गेलेला वेळ मोजला जात नाही.';

  @override
  String get careLeaveInstead => 'त्याऐवजी बाहेर पडा';

  @override
  String careFeedbackTitle(String name) {
    return '$name यांच्यासोबतचे तुमचे सत्र कसे होते?';
  }

  @override
  String careFeedbackIntro(String name) {
    return 'तुमचे उत्तर Mettafy कडे जाते, $name यांच्याकडे नावासह नाही.';
  }

  @override
  String get careFeedbackRatingGroup => 'सत्र कसे होते';

  @override
  String get careFeedbackCommentLabel => 'आम्हाला काही सांगायचे आहे का?';

  @override
  String get careOptional => 'ऐच्छिक';

  @override
  String careFollowUpSuggested(String name) {
    return '$name यांनी दोन आठवड्यांनी फॉलो-अप सुचवला आहे';
  }

  @override
  String get careCarePlanUnderAppointments =>
      'तुमचा केअर प्लॅन अपॉइंटमेंट्समध्ये आहे';

  @override
  String get careConcernSemantics =>
      'काहीतरी चुकीचे वाटले. केअर टीमने माझ्याशी संपर्क साधावा';

  @override
  String get careConcernTitle => 'काहीतरी चुकीचे वाटले';

  @override
  String careConcernBody(String name) {
    return 'Mettafy ची केअर टीम तुमच्याशी खाजगीपणे संपर्क साधेल. हे कोणी सांगितले ते $name यांना कळवले जात नाही.';
  }

  @override
  String get careSendFeedback => 'अभिप्राय पाठवा';

  @override
  String get careThankYou => 'धन्यवाद';

  @override
  String get careFeedbackThanksConcern =>
      'तुमचा अभिप्राय आम्हाला मिळाला. केअर टीममधील कोणीतरी एका कामकाजाच्या दिवसात तुमच्याशी संपर्क साधेल.';

  @override
  String get careFeedbackThanks =>
      'तुमच्या अभिप्रायामुळे Mettafy वरील काळजी सुरक्षित आणि उपयोगी राहण्यास मदत होते.';

  @override
  String get careViewCarePlan => 'केअर प्लॅन पाहा';

  @override
  String get careSkip => 'वगळा';

  @override
  String get careSkipFeedback => 'अभिप्राय वगळा';

  @override
  String get commonLoading => 'लोड होत आहे';

  @override
  String get commonLoadFailedTitle => 'हे लोड करता आले नाही';

  @override
  String get commonLoadFailedBody =>
      'तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get commonRetry => 'पुन्हा प्रयत्न करा';

  @override
  String get commonClose => 'बंद करा';

  @override
  String get commonCancel => 'रद्द करा';

  @override
  String get commonConfirm => 'पुष्टी करा';

  @override
  String get commonCompanionTyping => 'साथी टाइप करत आहे';

  @override
  String get commonScreenBeingBuilt => 'ही स्क्रीन तयार होत आहे.';

  @override
  String commonNumberCopied(String number) {
    return '$number कॉपी झाला. तुमच्या फोनवरून कॉल करा.';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return '$name · $number कॉपी झाला. तुमच्या फोनवरून कॉल करा.';
  }

  @override
  String get commonMoodPrompt => 'आत्ता तुम्हाला कसे वाटत आहे?';

  @override
  String get commonGetHelpNow => 'आत्ता मदत घ्या';

  @override
  String get shellNotFoundGoStart => 'सुरुवातीला जा';

  @override
  String get shellNotFoundBackWorkspace => 'तुमच्या वर्कस्पेसवर परत';

  @override
  String get shellNotFoundBackAdmin => 'ॲडमिन आढाव्यावर परत';

  @override
  String get shellNotFoundBackHome => 'होमवर परत';

  @override
  String get shellNotFoundTitle => 'आम्हाला ते पेज सापडले नाही';

  @override
  String get shellNotFoundBody =>
      'लिंक जुनी असू शकते किंवा चुकीची टाइप झाली असेल. तुम्ही सेव्ह केलेल्या कशावरही परिणाम झालेला नाही.';

  @override
  String get shellOpenCompanion => 'AI साथी उघडा';

  @override
  String get commonCategoryYoga => 'योग';

  @override
  String get commonCategoryYogaLong => 'योग आणि सौम्य हालचाल';

  @override
  String get commonCategoryMeditation => 'ध्यान';

  @override
  String get commonCategoryBreathing => 'श्वसन';

  @override
  String get commonCategorySleep => 'झोप';

  @override
  String get commonCategorySleepLong => 'झोपेसाठी मदत';

  @override
  String get commonCategoryStress => 'तणाव';

  @override
  String get commonCategoryStressLong => 'तणाव नियंत्रण';

  @override
  String get commonCategoryActivation => 'सक्रियता';

  @override
  String get commonCategoryActivationLong => 'वर्तणूक सक्रियता';

  @override
  String get commonCategoryReflection => 'चिंतन';

  @override
  String get commonCategoryReflectionLong => 'चिंतन आणि जर्नलिंग';

  @override
  String get commonCategoryLearning => 'शिकणे';

  @override
  String get commonCategoryLearningLong => 'जीवनशैली शिक्षण';

  @override
  String get commonSlotMorning => 'सकाळ';

  @override
  String get commonSlotMidday => 'मध्यान्ह';

  @override
  String get commonSlotAfternoon => 'दुपार';

  @override
  String get commonSlotEvening => 'संध्याकाळ';

  @override
  String get commonSlotBeforeSleep => 'झोपण्यापूर्वी';

  @override
  String get commonFormatVideo => 'व्हिडिओ';

  @override
  String get commonFormatAudioTranscript => 'ट्रान्सक्रिप्टसह ऑडिओ';

  @override
  String get commonFormatGuided => 'मार्गदर्शित';

  @override
  String commonActivityMeta(int minutes, String format) {
    return '$minutes मिनिटे · $format';
  }

  @override
  String get commonProPsychiatrist => 'मानसोपचारतज्ज्ञ';

  @override
  String get commonProPsychiatristScope =>
      'मूल्यांकन, निदान करू शकतात आणि औषधे लिहून देऊ शकतात.';

  @override
  String get commonProClinicalPsychologist => 'क्लिनिकल सायकॉलॉजिस्ट';

  @override
  String get commonProClinicalPsychologistScope =>
      'मूल्यांकन करू शकतात आणि मानसोपचार (थेरपी) देऊ शकतात.';

  @override
  String get commonProCounsellingPsychologist => 'समुपदेशन सायकॉलॉजिस्ट';

  @override
  String get commonProCounsellingPsychologistScope =>
      'संवादातून थेरपी आणि नियोजनबद्ध आधार.';

  @override
  String get commonProCounsellor => 'समुपदेशक';

  @override
  String get commonProCounsellorScope => 'रोजच्या अडचणींसाठी संवादातून आधार.';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => 'व्हिडिओ';

  @override
  String get commonModeAudio => 'ऑडिओ';

  @override
  String get commonModeInPerson => 'प्रत्यक्ष भेट';

  @override
  String get commonModeChat => 'चॅट';

  @override
  String get commonMoodRough => 'खूप वाईट';

  @override
  String get commonMoodLow => 'उदास';

  @override
  String get commonMoodOkay => 'ठीक';

  @override
  String get commonMoodGood => 'छान';

  @override
  String get commonMoodGreat => 'खूप छान';

  @override
  String get commonBandTypical => 'सामान्य मर्यादा';

  @override
  String get commonBandMild => 'काही लक्षणे';

  @override
  String get commonBandElevated => 'जवळून पाहण्यासारखे';

  @override
  String get shellNavHome => 'होम';

  @override
  String get shellNavExplore => 'एक्सप्लोर';

  @override
  String get shellNavAssess => 'मूल्यांकन';

  @override
  String get shellNavInsights => 'इनसाइट्स';

  @override
  String get shellNavProfile => 'प्रोफाइल';

  @override
  String get shellNavMyWellness => 'माझे स्वास्थ्य';

  @override
  String get shellNavAssessments => 'मूल्यांकने';

  @override
  String get shellNavAiCompanion => 'AI साथी';

  @override
  String get shellNavDailyRoutine => 'दैनंदिन दिनक्रम';

  @override
  String get shellNavYogaMeditation => 'योग आणि ध्यान';

  @override
  String get shellNavBreathing => 'श्वसन';

  @override
  String get shellNavSleepStress => 'झोप आणि तणाव';

  @override
  String get shellNavProgressInsights => 'प्रगती आणि इनसाइट्स';

  @override
  String get shellNavFindProfessional => 'तज्ज्ञ शोधा';

  @override
  String get shellNavAppointments => 'अपॉइंटमेंट्स';

  @override
  String get shellNavResources => 'संसाधने';

  @override
  String get shellNavSettings => 'सेटिंग्ज';

  @override
  String get shellNavOverview => 'आढावा';

  @override
  String get shellNavMyClients => 'माझे क्लायंट्स';

  @override
  String get shellNavClientInsights => 'क्लायंट इनसाइट्स';

  @override
  String get shellNavClinicalNotes => 'क्लिनिकल नोट्स';

  @override
  String get shellNavCarePlans => 'केअर प्लॅन्स';

  @override
  String get shellNavMessages => 'मेसेजेस';

  @override
  String get shellNavAvailability => 'उपलब्धता';

  @override
  String get shellNavReports => 'अहवाल';

  @override
  String get shellNavUsers => 'युजर्स';

  @override
  String get shellNavProfessionals => 'तज्ज्ञ';

  @override
  String get shellNavClinicalContent => 'क्लिनिकल कंटेंट';

  @override
  String get shellNavAssessmentInstruments => 'मूल्यांकन साधने';

  @override
  String get shellNavWellnessLibrary => 'स्वास्थ्य लायब्ररी';

  @override
  String get shellNavAiGovernance => 'AI नियंत्रण';

  @override
  String get shellNavSafetyEvents => 'सुरक्षा घटना';

  @override
  String get shellNavSubscriptions => 'सबस्क्रिप्शन्स';

  @override
  String get shellNavPayments => 'पेमेंट्स';

  @override
  String get shellNavAnalytics => 'ॲनालिटिक्स';

  @override
  String get shellNavAuditLogs => 'ऑडिट लॉग्स';

  @override
  String get shellNavPrimary => 'मुख्य';

  @override
  String get shellNavMain => 'मुख्य मेनू';

  @override
  String get shellSearchHint => 'सत्रे, निकाल, व्यक्ती शोधा';

  @override
  String get shellSearchHintAdmin => 'व्यक्ती, कंटेंट, घटना शोधा';

  @override
  String get shellSearchHintPro => 'क्लायंट्स, नोट्स, अपॉइंटमेंट्स शोधा';

  @override
  String get shellSwitchTheme => 'थीम बदला';

  @override
  String get shellNotifications => 'सूचना';

  @override
  String get shellYourProfile => 'तुमचे प्रोफाइल';

  @override
  String get shellUrgentHelp => 'तातडीची मदत';

  @override
  String get shellRoleAdmin => 'ॲडमिन';

  @override
  String get shellRoleProfessional => 'तज्ज्ञ';

  @override
  String get commonSignOut => 'साइन आउट';

  @override
  String get apiOffline =>
      'तुम्ही ऑफलाइन आहात किंवा सर्व्हरशी संपर्क होत नाही.';

  @override
  String get apiTimeout =>
      'याला नेहमीपेक्षा जास्त वेळ लागत आहे. थोड्या वेळाने पुन्हा प्रयत्न करा.';

  @override
  String get apiForbidden => 'तुम्हाला याचा ॲक्सेस नाही.';

  @override
  String get apiNotFound => 'आम्हाला ते सापडले नाही.';

  @override
  String get apiServerError =>
      'आमच्याकडून काहीतरी चूक झाली. थोड्या वेळाने पुन्हा प्रयत्न करा.';

  @override
  String get apiGenericError => 'काहीतरी चूक झाली. पुन्हा प्रयत्न करा.';

  @override
  String get flagCompanionPausedTitle => 'AI साथीला विराम दिला आहे';

  @override
  String get flagCompanionPausedBody =>
      'आम्ही साथीला थोड्या वेळासाठी विराम दिला आहे. तुमची संभाषणे सुरक्षित आहेत. श्वसन, सराव आणि चेक-इन सर्व अजूनही चालू आहेत.';

  @override
  String get flagCapturePausedTitle => 'व्हिडिओ चेक-इन थांबवले आहेत';

  @override
  String get flagCapturePausedBody =>
      'आम्ही व्हिडिओ चेक-इन थोड्या वेळासाठी थांबवले आहेत. आज लेखी चेक-इनही तितकेच उपयोगी आहे.';

  @override
  String get flagVideoCallsPausedTitle => 'व्हिडिओ सल्ला थांबवला आहे';

  @override
  String get flagVideoCallsPausedBody =>
      'आम्ही व्हिडिओ सल्ला थोड्या वेळासाठी थांबवला आहे. तुमच्या अपॉइंटमेंटवर परिणाम होणार नाही: भेट कशी घ्यायची याबद्दल तुमचे तज्ज्ञ तुमच्याशी संपर्क साधतील.';

  @override
  String get flagBookingPausedTitle => 'नवीन बुकिंग थांबवले आहे';

  @override
  String get flagBookingPausedBody =>
      'आम्ही नवीन बुकिंग थोड्या वेळासाठी थांबवले आहे. तुमच्या आधीच्या अपॉइंटमेंट्स जशाच्या तशा आहेत.';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\nतुम्हाला आत्ता मदत हवी असल्यास, आधार नेहमी उपलब्ध आहे.';
  }

  @override
  String callChatWith(String name) {
    return '$name यांच्याशी चॅट';
  }

  @override
  String get callChat => 'चॅट';

  @override
  String get callCloseChat => 'चॅट बंद करा';

  @override
  String callChatPrivacy(String name) {
    return 'हे मेसेजेस फक्त तुम्ही आणि $name पाहू शकता. ते सेव्ह केले जात नाहीत.';
  }

  @override
  String get callChatEmpty =>
      'एखादी गोष्ट बोलण्यापेक्षा लिहिणे सोपे वाटत असेल तर इथे टाइप करा.';

  @override
  String get callWriteMessage => 'मेसेज लिहा';

  @override
  String get callSendMessage => 'मेसेज पाठवा';

  @override
  String get callMicUnavailable =>
      'तुमच्या मायक्रोफोनपर्यंत पोहोचता येत नाही. ब्राउझर किंवा ॲपला तो वापरण्याची परवानगी आहे का ते तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get callStartFailed =>
      'या डिव्हाइसवर कॉल सुरू करता आला नाही. कृपया पुन्हा जॉइन करून पाहा.';

  @override
  String get callConnectionLost =>
      'कनेक्शन तुटले. बाहेर पडा आणि पुन्हा जॉइन करा, किंवा तुमचे इंटरनेट तपासा.';

  @override
  String get commonShowPassword => 'पासवर्ड दाखवा';

  @override
  String get commonHidePassword => 'पासवर्ड लपवा';

  @override
  String get commonSearch => 'शोधा';

  @override
  String get commonBack => 'मागे';

  @override
  String get commonBreadcrumb => 'ब्रेडक्रंब';

  @override
  String commonRemoveItem(String item) {
    return '$item काढा';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$duration पैकी $position';
  }

  @override
  String get commonAiCompanion => 'AI साथी';

  @override
  String commonStepOf(int current, int total) {
    return '$total पैकी पायरी $current';
  }

  @override
  String get compSourceReviewed =>
      'Mettafy साठी लिहिलेली सामान्य स्वास्थ्य माहिती · वैद्यकीय सल्ला नाही';

  @override
  String get compSourceFallback => 'स्रोत';

  @override
  String get compTopicDifficultDay => 'एक कठीण दिवस';

  @override
  String get compTopicDifficultDayOpener => 'आज कामावर माझा दिवस कठीण गेला.';

  @override
  String get compTopicSleep => 'झोप न लागणे';

  @override
  String get compTopicSleepOpener => 'मला झोप लागायला त्रास होत आहे.';

  @override
  String get compTopicWorry => 'मनातून न जाणारी काळजी';

  @override
  String get compTopicWorryOpener => 'एक काळजी आहे जी मनातून जात नाहीये.';

  @override
  String get compTopicLow => 'उदास वाटणे';

  @override
  String get compTopicLowOpener => 'मला उदास वाटत आहे.';

  @override
  String get compTopicGood => 'काहीतरी चांगले घडले';

  @override
  String get compTopicGoodOpener => 'आज काहीतरी चांगले घडले.';

  @override
  String get compTopicUnsure => 'कुठून सुरुवात करावी कळत नाही';

  @override
  String get compTopicUnsureOpener => 'कुठून सुरुवात करावी ते मला कळत नाहीये.';

  @override
  String get compPromptCantSwitchOff => 'आज रात्री माझे मन शांत होत नाहीये';

  @override
  String get compPromptPlanTomorrow => 'उद्याचे नियोजन करायला मदत करा';

  @override
  String get compPromptFeelingLow => 'मला जरा उदास वाटत आहे';

  @override
  String get compPromptTellMore => 'अजून सांगा';

  @override
  String get compPromptGuideMe => 'मला टप्प्याटप्प्याने मार्गदर्शन करा';

  @override
  String get compPromptSomethingElse => 'दुसरे काहीतरी';

  @override
  String get compReflect1 => 'आजचा दिवस काही शब्दांत कसा वर्णन कराल?';

  @override
  String get compReflect2 => 'आजची अशी कोणती एक गोष्ट आहे जी अजूनही मनात आहे?';

  @override
  String get compReflect3 =>
      'असे वाटणाऱ्या मित्राला किंवा मैत्रिणीला तुम्ही काय सांगाल?';

  @override
  String get compReflect4 => 'उद्या मदत करू शकेल अशी एक छोटी गोष्ट कोणती?';

  @override
  String get compMoodTense => 'ताणलेले';

  @override
  String get compMoodTired => 'थकलेले';

  @override
  String get compMoodFlat => 'निरुत्साही';

  @override
  String get compMoodRestless => 'अस्वस्थ';

  @override
  String get compMoodHopeful => 'आशावादी';

  @override
  String get compMoodCalm => 'शांत';

  @override
  String get compToday => 'आज';

  @override
  String get compYesterday => 'काल';

  @override
  String get compConversationFallback => 'संभाषण';

  @override
  String get compVoiceIdleTitle => 'तुम्ही तयार असाल तेव्हा';

  @override
  String get compVoiceIdleCaption => 'तुम्ही जे बोलाल ते खाली टाइप करा.';

  @override
  String get compVoiceMicUnavailable => 'स्पीच अजून उपलब्ध नाही';

  @override
  String get compVoiceListeningTitle => 'ऐकत आहे';

  @override
  String get compVoiceListeningCaption => 'ऐकत आहे.';

  @override
  String get compVoiceProcessingTitle => 'विचार करत आहे';

  @override
  String get compVoiceProcessingCaption => 'एक क्षण.';

  @override
  String get compVoiceMute => 'मायक्रोफोन म्यूट करा';

  @override
  String get compVoiceSpeakingTitle => 'बोलत आहे';

  @override
  String get compVoiceSpeakingCaption =>
      'उत्तर इथे कॅप्शन्सच्या स्वरूपात दिसते.';

  @override
  String get compVoiceInterrupt => 'मध्येच थांबवून बोला';

  @override
  String get compVoiceMutedTitle => 'तुम्ही म्यूट आहात';

  @override
  String get compVoiceMutedCaption =>
      'साथीला तुमचा आवाज ऐकू येत नाही. अनम्यूट करण्यासाठी मायक्रोफोनवर टॅप करा.';

  @override
  String get compVoiceUnmute => 'मायक्रोफोन अनम्यूट करा';

  @override
  String get compVoiceErrorTitle => 'मला ते नीट ऐकू आले नाही';

  @override
  String get compVoiceErrorCaption =>
      'ऑडिओमध्ये अडचण आली. काहीही हरवलेले नाही.';

  @override
  String get compVoiceTryAgain => 'पुन्हा करून पाहा';

  @override
  String get compVoiceDisconnectedTitle => 'कनेक्शन तुटले';

  @override
  String get compVoiceDisconnectedCaption =>
      'आतापर्यंतचे तुमचे संभाषण सेव्ह आहे. तुम्ही पुन्हा कनेक्ट करू शकता किंवा टाइप करून पुढे चालू ठेवू शकता.';

  @override
  String get compVoiceReconnect => 'पुन्हा कनेक्ट करा';

  @override
  String get compVoiceModeIdle => 'निष्क्रिय';

  @override
  String get compVoiceModeListening => 'ऐकत आहे';

  @override
  String get compVoiceModeProcessing => 'प्रक्रिया होत आहे';

  @override
  String get compVoiceModeSpeaking => 'बोलत आहे';

  @override
  String get compVoiceModeMuted => 'म्यूट';

  @override
  String get compVoiceModeError => 'त्रुटी';

  @override
  String get compVoiceModeDisconnected => 'डिस्कनेक्ट झाले';

  @override
  String get compVoiceTextOnlyNotice =>
      'स्पीच अजून सुरू केलेले नाही. तुम्ही जे बोलाल ते खाली टाइप करा; उत्तर कॅप्शन्सच्या स्वरूपात दिसेल.';

  @override
  String get compVoiceGreeting =>
      'नमस्कार. तुम्ही तयार असाल तेव्हा तुमच्या मनात काय आहे ते मला सांगा.';

  @override
  String get compVoiceNeedsConsent =>
      'साथीला आधी AI वापरण्यासाठी तुमची परवानगी हवी आहे. परवानगी देण्यासाठी \'त्याऐवजी टाइप करा\' वर टॅप करा.';

  @override
  String get compVoiceNothingLost =>
      'काहीही हरवलेले नाही. थोड्या वेळाने पुन्हा प्रयत्न करा.';

  @override
  String get compSourceSheetTitle => 'स्रोत';

  @override
  String get compExplainsTitle =>
      'साथीचे काम समजावून सांगणे आहे, निदान करणे नाही';

  @override
  String get compExplainsBody =>
      'उत्तरे मान्यताप्राप्त स्रोतांवरून घेतली जातात आणि AI ने लिहिलेली असतात. फक्त पात्र तज्ज्ञच निदान करू शकतात किंवा उपचार सुचवू शकतात.';

  @override
  String get compUrgentHelp => 'तातडीची मदत';

  @override
  String compUrgentBody(String crisisLine) {
    return 'तुम्हाला असुरक्षित वाटत असेल किंवा तुम्ही संकटात असाल, तर थांबण्याची गरज नाही. स्थानिक आपत्कालीन सेवांशी संपर्क साधा, किंवा $crisisLine वर कॉल करा. ते दिवस-रात्र, मोफत आणि गोपनीयपणे उत्तर देतात.';
  }

  @override
  String get compUrgentAiNote =>
      'साथी म्हणजे एक AI आहे; त्याद्वारे तुमच्यापर्यंत मदत पाठवता येत नाही.';

  @override
  String get compOpenHelpNow => '\'आत्ता मदत\' उघडा';

  @override
  String get compTalkToProfessional => 'तज्ज्ञांशी बोला';

  @override
  String get compMenuTitle => 'संभाषणे आणि गोपनीयता';

  @override
  String get compPrivateConversation => 'खाजगी संभाषण';

  @override
  String get compPrivateOn =>
      'सुरू: हे संभाषण सेव्ह होत नाही आणि कोणताही सारांश ठेवला जात नाही.';

  @override
  String get compPrivateOff =>
      'बंद: तुमच्या इतिहासात सेव्ह होते, फक्त तुम्हालाच दिसते.';

  @override
  String get compConversationHistory => 'संभाषणांचा इतिहास';

  @override
  String get compNewConversation => 'नवीन संभाषण';

  @override
  String get compEndSummarise => 'संपवा आणि सारांश करा';

  @override
  String get compShownOnceDiscarded => 'एकदा दाखवले जाते, मग काढून टाकले जाते';

  @override
  String get compDeleteThisConversation => 'हे संभाषण हटवा';

  @override
  String get compConversationDeleted => 'संभाषण हटवले';

  @override
  String get compDeleteAllTitle => 'सर्व संभाषणे हटवायची?';

  @override
  String get compDeleteOneTitle => 'हे संभाषण हटवायचे?';

  @override
  String get compDeleteAllBody =>
      'प्रत्येक संभाषण आणि सारांश तुमच्या खात्यातून लगेच काढून टाकला जातो. हे पूर्ववत करता येणार नाही.';

  @override
  String get compDeleteOneBody =>
      'मेसेजेस आणि कोणताही सारांश तुमच्या खात्यातून लगेच काढून टाकला जातो. हे पूर्ववत करता येणार नाही.';

  @override
  String get compDeleteAll => 'सर्व हटवा';

  @override
  String get compDelete => 'हटवा';

  @override
  String get compStopSharing => 'सारांश शेअर करणे थांबवा';

  @override
  String compShareWith(String name) {
    return 'सारांश $name सोबत शेअर करा';
  }

  @override
  String get compYourProfessional => 'तुमचे तज्ज्ञ';

  @override
  String get compSharedSubtitle =>
      'तुमच्या तज्ज्ञांना हा सारांश दिसू शकतो, मेसेजेस नाही.';

  @override
  String get compShareSubtitle =>
      'फक्त सारांश शेअर केला जातो, मेसेजेस कधीही नाही.';

  @override
  String get compShareNeedsSummary =>
      'फक्त सेव्ह केलेला सारांश शेअर करता येतो. आधी संभाषण संपवा आणि सारांश करा.';

  @override
  String get compSharingStopped => 'शेअर करणे थांबवले';

  @override
  String get compSummaryShared => 'सारांश शेअर केला';

  @override
  String get compDeleteConversation => 'संभाषण हटवा';

  @override
  String get compPreviewStateTitle => 'साथी स्थितीचे प्रिव्ह्यू';

  @override
  String get compPrevIntro => 'ओळख';

  @override
  String get compPrevStreaming => 'येणारे उत्तर';

  @override
  String get compPrevStreamingDesc => 'टायपिंगचे ठिपके, मग शब्द येतात';

  @override
  String get compPrevFailed => 'उत्तर अयशस्वी';

  @override
  String get compPrevFailedDesc =>
      'ऑफलाइन किंवा प्रोव्हायडर त्रुटी, पुन्हा प्रयत्नाच्या पर्यायासह';

  @override
  String get compPrevSafety => 'सुरक्षा सूचना';

  @override
  String get compPrevSafetyDesc =>
      'एखाद्या मेसेजमुळे सुरक्षेची चिंता निर्माण झाल्यास दाखवले जाते';

  @override
  String get compPrevNewDesc => 'सुचवलेल्या प्रॉम्प्ट्ससह रिकामे चॅट';

  @override
  String get compPrevPrivateDesc => 'इतिहासात सेव्ह होत नाही';

  @override
  String get compPrevTopics => 'सुचवलेले विषय';

  @override
  String get compPrevReflectDesc => '4 प्रॉम्प्ट्स';

  @override
  String get compPrevSummaryDesc => 'सारांश, ॲक्टिव्हिटी, रेफरल';

  @override
  String get compClose => 'बंद करा';

  @override
  String get compOrbIntroLabel => 'साथीचा ऑर्ब';

  @override
  String get compIntroTitle => 'तुमच्या साथीला भेटा';

  @override
  String get compIntroBody =>
      'एक AI ज्याच्यासोबत तुम्ही मोठ्याने विचार करू शकता. ऐकून घेणे, जे ऐकले ते तुम्हाला परत सांगणे आणि पुढच्या छोट्या पायऱ्या सुचवणे, हे त्याचे काम आहे.';

  @override
  String get compDiscAiLead => 'हे एक AI आहे, डॉक्टर/क्लिनिशियन नाही.';

  @override
  String get compDiscAiBody =>
      'याद्वारे निदान करता येत नाही, औषधे लिहून देता येत नाहीत किंवा तुमच्या तज्ज्ञांनी दिलेला केअर प्लॅन बदलता येत नाही.';

  @override
  String get compDiscPrivateLead => 'संभाषणे फक्त तुमच्यासाठी खाजगी आहेत.';

  @override
  String get compDiscPrivateBody =>
      'तुम्हाला वाटेल तेव्हा त्यापैकी कोणतेही, किंवा सर्व, हटवा.';

  @override
  String get compDiscUrgentLead => 'परिस्थिती तातडीची वाटल्यास,';

  @override
  String get compDiscUrgentBody =>
      'तुम्हाला लगेच मदत करू शकणाऱ्या लोकांपर्यंत पोहोचण्याचा मार्ग दाखवला जाईल.';

  @override
  String get compStartTalking => 'बोलायला सुरुवात करा';

  @override
  String get compUseVoice => 'त्याऐवजी आवाज वापरा';

  @override
  String get compIntroConsent =>
      'सुरुवात केल्यावर तुम्ही जे लिहिता किंवा बोलता त्यावर AI ला प्रक्रिया करण्याची परवानगी देता. तुम्ही गोपनीयता मध्ये हे कधीही बंद करू शकता.';

  @override
  String get compStartConversation => 'संभाषण सुरू करा';

  @override
  String get compWhatsOnMind => 'तुमच्या मनात काय आहे?';

  @override
  String get compFollowGuide => 'किंवा मार्गदर्शक वापरा';

  @override
  String get compGuidedReflection => 'मार्गदर्शित चिंतन';

  @override
  String get compReflectMeta => '4 प्रॉम्प्ट्स · 5 मिनिटे';

  @override
  String get compMoodCheckIn => 'मूड चेक-इन';

  @override
  String get compOneMin => '1 मिनिट';

  @override
  String get compMoodQuestion => 'आत्ता तुम्हाला कसे वाटत आहे?';

  @override
  String get compMoodWordsQuestion => 'जुळणारे काही शब्द?';

  @override
  String get compMoodNoteLabel => 'हवे असल्यास नोंद जोडा';

  @override
  String get compMoodNoteHint => 'यामागे काय आहे?';

  @override
  String get compMoodNoteHelper => 'हे फक्त तुम्हीच पाहू शकता.';

  @override
  String get compSaveCheckIn => 'चेक-इन सेव्ह करा';

  @override
  String compMoodMessage(String mood) {
    return 'मूड चेक-इन: $mood.';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return 'मूड चेक-इन: $mood. जुळणारे शब्द: $words.';
  }

  @override
  String get compCheckInSaved => 'चेक-इन सेव्ह झाले';

  @override
  String compReflectProgress(int current, int total) {
    return 'मार्गदर्शित चिंतन · $total पैकी $current';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return '$total पैकी प्रॉम्प्ट $current';
  }

  @override
  String get compFinish => 'पूर्ण करा';

  @override
  String get compCompanion => 'साथी';

  @override
  String get compReflectNote =>
      'एक वाक्यही पुरेसे आहे. कोणतेही उत्तर बरोबर किंवा चूक नसते.';

  @override
  String get compReflectHint => 'तुम्हाला हवे तितके कमी किंवा जास्त लिहा';

  @override
  String get compSayItInstead => 'त्याऐवजी बोलून सांगा';

  @override
  String get compSkipThis => 'हे वगळा';

  @override
  String get compFinishReflection => 'चिंतन पूर्ण करा';

  @override
  String get compNextPrompt => 'पुढचा प्रॉम्प्ट';

  @override
  String get compSummaryPrivateBody =>
      'हा सारांश एकदाच दाखवला जातो आणि सेव्ह होत नाही.';

  @override
  String get compSummaryWriting =>
      'छोटा सारांश लिहित आहोत. AI हे Mettafy च्या स्वतःच्या सर्व्हरवर चालते, त्यामुळे याला एक मिनिटापर्यंत वेळ लागू शकतो.';

  @override
  String get compSummaryErrorTitle => 'सारांश लिहिता आला नाही';

  @override
  String get compNothingToSummarise => 'सारांश करण्यासारखे अजून काहीही नाही';

  @override
  String get compNothingToSummariseBody =>
      'आधी साथीशी थोडे बोला, मग इथे परत या.';

  @override
  String get compBackToConversation => 'संभाषणाकडे परत';

  @override
  String get compThisConversation => 'हे संभाषण';

  @override
  String get compRecommendedNext => 'पुढे सुचवलेले';

  @override
  String compActivityLine(String title, int minutes) {
    return '$title · $minutes मिनिटे';
  }

  @override
  String compActivityLineReason(String title, int minutes, String reason) {
    return '$title · $minutes मिनिटे · $reason';
  }

  @override
  String compMinutes(int minutes) {
    return '$minutes मिनिटे';
  }

  @override
  String compMinutesReason(int minutes, String reason) {
    return '$minutes मिनिटे · $reason';
  }

  @override
  String compActivitySuggested(int minutes) {
    return '$minutes मिनिटे · तुमच्या साथीने सुचवलेले';
  }

  @override
  String get compTalkPersonTitle => 'एखाद्या व्यक्तीशी बोलल्याने मदत होईल का?';

  @override
  String get compTalkPersonBody =>
      'हे पुन्हा पुन्हा होत असेल, तर एखादे सायकॉलॉजिस्ट किंवा समुपदेशक तुमच्यासोबत त्यावर काम करू शकतात. साथी त्याची जागा घेऊ शकत नाही.';

  @override
  String get compSeeProfessionals => 'तज्ज्ञ पाहा';

  @override
  String compSummaryLabelAi(String label) {
    return '$label. या संभाषणावरून AI ने लिहिलेले.';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label. AI उपलब्ध नसल्यामुळे ठरावीक साच्यावरून लिहिलेले.';
  }

  @override
  String compLabelSentence(String label) {
    return '$label.';
  }

  @override
  String get compSummariesDisclaimer =>
      'सारांश AI ने लिहिलेले असतात. ते क्लिनिकल मूल्यांकन नाहीत.';

  @override
  String get compSessionSummary => 'सत्राचा सारांश';

  @override
  String get compAutomaticSummary => 'स्वयंचलित सारांश';

  @override
  String get compAiSummary => 'AI सारांश';

  @override
  String get compSaveToInsights => 'इनसाइट्समध्ये सेव्ह करा';

  @override
  String get compDone => 'झाले';

  @override
  String get compSavedToInsights => 'इनसाइट्समध्ये सेव्ह केले';

  @override
  String compIdentitySemantics(String title) {
    return '$title. AI, डॉक्टर/क्लिनिशियन नाही.';
  }

  @override
  String get compOrbLabel => 'साथीचा ऑर्ब';

  @override
  String get compPrivateAiNotClinician => 'खाजगी · AI · डॉक्टर/क्लिनिशियन नाही';

  @override
  String get compAiNotClinician => 'AI · डॉक्टर/क्लिनिशियन नाही';

  @override
  String get compSources => 'स्रोत';

  @override
  String compSourceSemantics(String label) {
    return 'स्रोत: $label. तपशील उघडतो';
  }

  @override
  String get compNeedHelpTitle => 'आत्ता मदत हवी आहे का?';

  @override
  String compNeedHelpBody(String crisisLine) {
    return 'तुम्हाला असुरक्षित वाटत असेल किंवा तुम्ही संकटात असाल, तर स्थानिक आपत्कालीन सेवांशी किंवा $crisisLine शी संपर्क साधा. ते दिवस-रात्र उत्तर देतात.';
  }

  @override
  String get compSafetyQuestion => 'तुम्ही आत्ता सुरक्षित आहात का?';

  @override
  String compSafetyBody(String crisisLine) {
    return 'तुम्हाला हे एकट्याने हाताळावे लागणार नाही. एक प्रशिक्षित व्यक्ती आत्ता तुमच्याशी मोफत आणि गोपनीयपणे बोलू शकते: $crisisLine.';
  }

  @override
  String get compGetHelpNow => 'आत्ता मदत घ्या';

  @override
  String get compFindProfessional => 'तज्ज्ञ शोधा';

  @override
  String get compSafeForNow => 'मी सध्या सुरक्षित आहे';

  @override
  String get compPrivateNotSaved => 'खाजगी संभाषण · इतिहासात सेव्ह होत नाही';

  @override
  String compPrivateToYou(String when) {
    return 'फक्त तुमच्यासाठी खाजगी · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String get compThinking => 'साथी विचार करत आहे';

  @override
  String get compAiRestingTitle => 'AI सध्या विश्रांती घेत आहे';

  @override
  String get compAiRestingBody =>
      'ते AI चे नव्हे, ठरावीक उत्तर होते. तुमचा मेसेज सेव्ह झाला आहे. एक-दोन मिनिटांनी पुन्हा प्रयत्न करा.';

  @override
  String get compCouldNotReplyTitle => 'साथीकडून उत्तर मिळू शकले नाही';

  @override
  String get compCouldNotReplyBody =>
      'तुमचा मेसेज सेव्ह झाला आहे. पुन्हा प्रयत्न करा, किंवा नंतर परत या.';

  @override
  String get compRetry => 'पुन्हा प्रयत्न करा';

  @override
  String get compEmptyBody =>
      'टाइप करा, किंवा आवाज वापरा. मदत होत असल्यास खालीलपैकी एखाद्या विषयाने सुरुवात करा.';

  @override
  String get compSafetyFirst => 'सुरक्षा आधी';

  @override
  String get compFixedReply => 'ठरावीक उत्तर · AI उपलब्ध नव्हते';

  @override
  String get compYouSaid => 'तुम्ही म्हणालात';

  @override
  String get compCompanionSaid => 'साथीने सांगितले';

  @override
  String get compConsentTitle =>
      'AI ला तुमचे मेसेजेस वाचण्याची परवानगी द्यायची?';

  @override
  String get compConsentBody =>
      'तुम्ही जे लिहिता त्यावर AI द्वारे प्रक्रिया करण्यासाठी साथीला तुमची परवानगी हवी आहे. ते Mettafy च्या स्वतःच्या सर्व्हरवर चालते, कधीही निदानासाठी वापरले जात नाही, आणि तुम्ही गोपनीयता मध्ये ते कधीही बंद करू शकता.';

  @override
  String get compSaving => 'सेव्ह होत आहे…';

  @override
  String get compAllowContinue => 'परवानगी द्या आणि पुढे चला';

  @override
  String get compHelpNow => 'आत्ता मदत';

  @override
  String get compMessageField => 'तुमच्या साथीला मेसेज करा';

  @override
  String get compSwitchToVoice => 'आवाजावर जा';

  @override
  String get compShowWholeReply => 'संपूर्ण उत्तर दाखवा';

  @override
  String get compSend => 'पाठवा';

  @override
  String get compHistoryPrivacy =>
      'हे फक्त तुम्हीच पाहू शकता. तुम्ही सारांश शेअर करायचे निवडले तरच तज्ज्ञांना ते संभाषण दिसते.';

  @override
  String get compConvoActions => 'हे संभाषण हटवा किंवा शेअर करा';

  @override
  String get compNoConversations => 'कोणतीही संभाषणे नाहीत';

  @override
  String get compNoConversationsBody =>
      'तुम्ही ठेवलेली संभाषणे इथे दिसतात. खाजगी संभाषणे कधीही सेव्ह होत नाहीत.';

  @override
  String get compAllDeleted => 'सर्व संभाषणे हटवली';

  @override
  String get compDeleteAllConversations => 'सर्व संभाषणे हटवा';

  @override
  String get compNotSummarised => 'अजून सारांश केलेला नाही';

  @override
  String get compNotSummarisedBody =>
      'छोटा सारांश जोडण्यासाठी संभाषण उघडा आणि \'संपवा आणि सारांश करा\' निवडा.';

  @override
  String get compContinueConversation => 'संभाषण सुरू ठेवा';

  @override
  String get compHistoryLoadError => 'तुमची संभाषणे लोड करता आली नाहीत';

  @override
  String get compCheckConnection =>
      'तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get compConversations => 'संभाषणे';

  @override
  String get compHistorySubtitle =>
      'तुम्ही कशाबद्दल बोललात त्याचे सारांश. तुम्हाला वाटेल तेव्हा त्यापैकी कोणतेही हटवा.';

  @override
  String get compBackToChat => 'चॅटकडे परत';

  @override
  String get compVoicePreviewTitle => 'व्हॉइस मोडचे प्रिव्ह्यू';

  @override
  String get compPreviewVoiceModes => 'व्हॉइस मोड्सचे प्रिव्ह्यू';

  @override
  String get compMinimiseVoice => 'व्हॉइस लहान करा';

  @override
  String get compVoiceSemantics => 'आवाज. AI, डॉक्टर/क्लिनिशियन नाही.';

  @override
  String get compVoice => 'आवाज';

  @override
  String get compCaptionsOn => 'कॅप्शन्स सुरू';

  @override
  String get compCaptionsOff => 'कॅप्शन्स बंद';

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
    return 'आत्ता मदत घ्या · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => 'त्याऐवजी टाइप करा';

  @override
  String get compEndVoice => 'आवाजातील संभाषण संपवा';

  @override
  String get compTranscript => 'ट्रान्सक्रिप्ट';

  @override
  String get compTranscriptNote => 'या संभाषणासोबत सेव्ह. ऑडिओ ठेवला जात नाही.';

  @override
  String get compYou => 'तुम्ही';

  @override
  String get compTypeWhatYouWouldSay => 'तुम्ही जे बोलाल ते टाइप करा';

  @override
  String get compBackToHome => 'होमवर परत';

  @override
  String get compAiCompanion => 'AI साथी';

  @override
  String get compPreviewStates => 'साथी स्थितींचे प्रिव्ह्यू';

  @override
  String get compAnAiNotClinician => 'एक AI, डॉक्टर/क्लिनिशियन नाही';

  @override
  String get compPanelBody =>
      'इथे तुमचे म्हणणे ऐकून घेतले जाते आणि पुढच्या छोट्या पायऱ्या सुचवल्या जातात. याद्वारे निदान करता येत नाही, औषधे लिहून देता येत नाहीत किंवा तुमचा केअर प्लॅन बदलता येत नाही. उत्तरांसोबत त्यांचे स्रोत दिसतात.';

  @override
  String get compGuides => 'मार्गदर्शक';

  @override
  String get compSummaryOfConversation => 'या संभाषणाचा AI सारांश';

  @override
  String get compSuggestedForYou => 'तुमच्यासाठी सुचवलेले';

  @override
  String get compPrivacy => 'गोपनीयता';

  @override
  String get compPrivateShort =>
      'इतिहासात सेव्ह होत नाही, सारांश ठेवला जात नाही.';

  @override
  String get compWellbeingDisclaimer =>
      'Mettafy स्वास्थ्यासाठी आधार देते. ते निदान करत नाही.';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => 'भारतीय भाषा';

  @override
  String get languageGlobalGroup => 'इतर भाषा';

  @override
  String get languageCrisisTitle => 'संकटकालीन माहिती स्थानिकच राहते';

  @override
  String languageCrisisBody(String crisisLine) {
    return 'तुम्ही कोणतीही भाषा निवडली तरी \'आत्ता मदत\' मध्ये $crisisLine आणि भारतातील आपत्कालीन सेवा नेहमी दिसतात.';
  }

  @override
  String get languageAiTitle => 'तुमच्या भाषेत साथीशी संवाद';

  @override
  String get languageAiNote =>
      'साथीची उत्तरे तुम्ही निवडलेल्या भाषेत येतात. आम्ही सुधारणा करत असताना काही उत्तरे इंग्रजीपेक्षा सोपी असू शकतात.';

  @override
  String get languageSaveFailed =>
      'या डिव्हाइसवर बदलले. तुमच्या खात्यात सेव्ह करता आले नाही; पुढच्या वेळी पुन्हा प्रयत्न होईल.';

  @override
  String engageWelcomeDay(int day, int total) {
    return '$total पैकी दिवस $day';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return '$total पैकी $done पूर्ण';
  }

  @override
  String get engageMilestoneThanks => 'धन्यवाद';

  @override
  String get engageRecapSee => 'तुमचे इनसाइट्स पाहा';

  @override
  String get engageProgrammes => 'कार्यक्रम';

  @override
  String get engageProgrammesIntro =>
      'ठरावीक दिवसांसाठी रोज काही मिनिटे. तुमच्या गतीने चला: तुम्ही तयार होईपर्यंत प्रत्येक दिवस तुमची वाट पाहतो.';

  @override
  String get engageProgrammesExploreBody =>
      'झोप, शांतता आणि ताणासाठी मार्गदर्शित दिवस.';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return '$days दिवस · रोज $minutes मिनिटे';
  }

  @override
  String get engageWhyCheck => 'तुमच्या अलीकडच्या वेलबीइंग तपासणीवरून सुचवलेले';

  @override
  String get engageWhyGoal => 'तुम्ही निवडलेल्या ध्येयाशी जुळते';

  @override
  String get engageDraft => 'मसुदा · क्लिनिकल पुनरावलोकन सुरू';

  @override
  String get engageStart => 'कार्यक्रम सुरू करा';

  @override
  String get engageContinue => 'सुरू ठेवा';

  @override
  String engageProgress(int done, int total) {
    return '$total पैकी $done दिवस';
  }

  @override
  String engageDay(int n) {
    return 'दिवस $n';
  }

  @override
  String get engageDayOpens => 'आधीच्या दिवसानंतर उघडेल';

  @override
  String get engageOpenPractice => 'सराव उघडा';

  @override
  String get engageReflectOn => 'विचार करण्यासाठी';

  @override
  String engageMarkDone(int n) {
    return 'दिवस $n पूर्ण करा';
  }

  @override
  String engageDayDone(int n) {
    return 'दिवस $n पूर्ण.';
  }

  @override
  String get engageFinished => 'पूर्ण झाले. जे उपयोगी पडले ते सोबत ठेवा.';

  @override
  String get engageStartAgain => 'पुन्हा सुरू करा';

  @override
  String get engageLeave => 'हा कार्यक्रम थांबवा';

  @override
  String engageLeaveTitle(String title) {
    return '$title थांबवायचा?';
  }

  @override
  String get engageLeaveBody =>
      'नंतर पुन्हा सुरू केल्यास तो दिवस 1 पासून सुरू होईल.';

  @override
  String get engageLeaveYes => 'थांबवा';

  @override
  String engageSwitchTitle(String title) {
    return '$title सुरू करायचा?';
  }

  @override
  String engageSwitchBody(String current) {
    return 'यामुळे $current थांबेल. एका वेळी एकच कार्यक्रम ठेवल्याने सगळे हलके राहते.';
  }

  @override
  String get engageSwitchYes => 'हा सुरू करा';

  @override
  String get engageTodayInProgramme => 'तुमच्या कार्यक्रमात आज';

  @override
  String engageTry(String title) {
    return '$title करून पाहा';
  }

  @override
  String get engageNotNow => 'आत्ता नको';

  @override
  String get engageNoProgrammes => 'अजून कोणतेही कार्यक्रम नाहीत';

  @override
  String get engageNoProgrammesBody =>
      'पुनरावलोकन झाल्यावर नवीन कार्यक्रम इथे दिसतील.';

  @override
  String homeGoodMorning(String name) {
    return 'सुप्रभात, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'नमस्कार, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'शुभ संध्या, $name';
  }

  @override
  String homeWelcomeName(String name) {
    return 'स्वागत आहे, $name';
  }

  @override
  String get homeGoodMorningPlain => 'सुप्रभात';

  @override
  String get homeGoodAfternoonPlain => 'नमस्कार';

  @override
  String get homeGoodEveningPlain => 'शुभ संध्या';

  @override
  String get homeWelcomePlain => 'स्वागत आहे';

  @override
  String get homeNotifications => 'सूचना';

  @override
  String get homeYourProfile => 'तुमचे प्रोफाइल';

  @override
  String get homeWebSubtitleNew =>
      'छोट्या छोट्या पायऱ्यांनी Mettafy तुमचे होईल. कोणत्याही क्रमाने करा.';

  @override
  String get homeWebSubtitle =>
      'आज एक ॲक्टिव्हिटी बाकी आहे, आणि गुरुवारचा सल्ला निश्चित झाला आहे.';

  @override
  String get homeDailyCheckIn => 'दैनंदिन चेक-इन';

  @override
  String get homeContinueRoutine => 'दिनक्रम सुरू ठेवा';

  @override
  String get homePreviewStates => 'होम स्थितींचे प्रिव्ह्यू';

  @override
  String get homePreviewState => 'होम स्थितीचे प्रिव्ह्यू';

  @override
  String get homeNotDiagnoseFooter =>
      'Mettafy स्वास्थ्यासाठी आधार देते. ते निदान करत नाही.';

  @override
  String get homeSignInToContinue => 'पुढे जाण्यासाठी साइन इन करा';

  @override
  String get homeLeadNewUser => 'नवीन युजर';

  @override
  String get homeLeadReturning => 'परत आलेला युजर';

  @override
  String get homeLeadIncomplete => 'अपूर्ण मूल्यांकन';

  @override
  String get homeLeadCompleted => 'पूर्ण मूल्यांकन';

  @override
  String get homeLeadAppointment => 'आगामी अपॉइंटमेंट';

  @override
  String get homeLeadInactive => 'अलीकडे कोणतीही ॲक्टिव्हिटी नाही';

  @override
  String get homeLeadReview => 'तज्ज्ञांचा आढावा सुचवलेला';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return 'या आठवड्यात $total पैकी $count चेक-इन';
  }

  @override
  String get homeOverviewEyebrowWide => 'स्वास्थ्य आढावा · हा आठवडा';

  @override
  String get homeThisWeek => 'हा आठवडा';

  @override
  String get homeHeroTitle => 'अधिक स्थिर संध्याकाळ';

  @override
  String homeHeroBodyWide(int count, int days) {
    return 'मागच्या $days दिवसांपैकी $count दिवस तुम्ही चेक-इन केले, आणि दिवसाअखेरीस शांत व्हायला आता पंधरवड्यापूर्वीपेक्षा कमी वेळ लागत आहे.';
  }

  @override
  String homeHeroBody(int count, int days) {
    return 'मागच्या $days दिवसांपैकी $count दिवस तुम्ही चेक-इन केले, आणि दिवसाअखेरीस शांत व्हायला आता कमी वेळ लागत आहे.';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$total पैकी $count';
  }

  @override
  String get homeStatCheckIns => 'चेक-इन';

  @override
  String homeMinutes(int minutes) {
    return '$minutes मिनिटे';
  }

  @override
  String get homeStatPractice => 'सराव';

  @override
  String get homeStatAverageSleep => 'सरासरी झोप';

  @override
  String get homeSeeInsights => 'इनसाइट्स पाहा';

  @override
  String get homeFirstStepsTitle => 'हे तुमचे करण्यासाठी तीन छोट्या पायऱ्या';

  @override
  String get homeFirstStepsBody => 'कोणत्याही क्रमाने करा, किंवा नंतर परत या.';

  @override
  String get homeFirstStepAccount => 'तुमचे खाते तयार करा';

  @override
  String get homeFirstStepCheck => 'स्वास्थ्य तपासणी करा';

  @override
  String get homeFirstStepBreathing => 'श्वासाने रीसेट करून पाहा';

  @override
  String homeStepsDone(int done, int total) {
    return '$total पैकी $done पायऱ्या पूर्ण';
  }

  @override
  String get homeResumeCheckTitle => 'तुमची स्वास्थ्य तपासणी पुढे सुरू करा';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return '$total पैकी $answered उत्तरे दिली · सुमारे $minutes मिनिटे बाकी';
  }

  @override
  String homeAnswered(int answered, int total) {
    return '$total पैकी $answered उत्तरे दिली';
  }

  @override
  String get homeResumeCheckSaved =>
      'आतापर्यंतची तुमची उत्तरे तुमच्या खात्यात सेव्ह आहेत.';

  @override
  String get homeResume => 'पुढे सुरू करा';

  @override
  String get homeResultReadyTitle => 'तुमची स्वास्थ्य तपासणी तयार आहे';

  @override
  String get homeCompletedToday => 'आज पूर्ण केले';

  @override
  String get homeResultReadyBody =>
      'बहुतेक बाबी सामान्य मर्यादेत आहेत. झोप ही अशी एक बाब आहे जिच्याकडे थोडे लक्ष देणे योग्य ठरेल.';

  @override
  String get homeScreeningNotDiagnosis => 'स्क्रीनिंगचा निकाल, निदान नाही.';

  @override
  String get homeViewResults => 'निकाल पाहा';

  @override
  String get homeNoCatchUpTitle => 'काहीही भरून काढायची गरज नाही';

  @override
  String get homeNoCatchUpBody =>
      'थोडा काळ गेला आहे, आणि ते ठीक आहे. काहीही हरवलेले नाही. फक्त एका मिनिटाने सुरुवात करा.';

  @override
  String get homeOneMinuteReset => 'एक मिनिटाचा रीसेट';

  @override
  String get homeLighterPlan => 'हलका प्लॅन';

  @override
  String get homeLighterPlanToast => 'आज फक्त एक छोटी ॲक्टिव्हिटी आहे';

  @override
  String get homeReviewTitle => 'तज्ज्ञांचे मत उपयोगी ठरू शकते';

  @override
  String get homeReviewBody =>
      'तुमच्या अलीकडच्या स्क्रीनिंगवरून असे दिसते की एखाद्या पात्र तज्ज्ञांशी बोलणे उपयोगी ठरू शकते. ही एक सूचना आहे, निदान नाही.';

  @override
  String get homeFindProfessional => 'तज्ज्ञ शोधा';

  @override
  String get homeNotNow => 'आत्ता नको';

  @override
  String get homeToday => 'आज';

  @override
  String get homeTomorrow => 'उद्या';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिवसांत',
      one: '1 दिवसात',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return 'अपॉइंटमेंट · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return 'व्हिडिओ सल्ला · $minutes मिनिटे';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · व्हिडिओ, $minutes मिनिटे';
  }

  @override
  String get homeDetails => 'तपशील';

  @override
  String get homeReschedule => 'वेळ बदला';

  @override
  String get homeJoinOpens => 'सुरुवातीच्या 10 मिनिटे आधी जॉइन करता येईल.';

  @override
  String get homeAppointmentsEyebrow => 'अपॉइंटमेंट्स';

  @override
  String get homeNothingBooked => 'काहीही बुक केलेले नाही';

  @override
  String get homeNothingBookedBody =>
      'तुम्हाला कोणाशी बोलायचे असेल तेव्हा इथे वेळ शोधू शकता.';

  @override
  String get homeMoodQuestion => 'आत्ता तुम्हाला कसे वाटत आहे?';

  @override
  String get homeTapToCheckIn => 'चेक-इनसाठी टॅप करा';

  @override
  String homeCheckInSavedMood(String mood) {
    return 'चेक-इन सेव्ह झाले · $mood';
  }

  @override
  String get homeAddDetail => 'तपशील जोडा';

  @override
  String get homeRoutineLoadError => 'तुमचा दिनक्रम लोड झाला नाही';

  @override
  String get homeDailyPlan => 'दैनंदिन ॲक्टिव्हिटी प्लॅन';

  @override
  String get homeTodaysRoutine => 'आजचा दिनक्रम';

  @override
  String homeDoneCount(int done, int total) {
    return '$total पैकी $done पूर्ण';
  }

  @override
  String get homeSeeAll => 'सर्व पाहा';

  @override
  String get homeNothingPlanned =>
      'आज काहीही नियोजित नाही. विश्रांतीही महत्त्वाची आहे.';

  @override
  String homeRoutineMeta(String slot, int minutes) {
    return '$slot · $minutes मिनिटे';
  }

  @override
  String homeRoutineMetaWeb(String slot, int minutes, String category) {
    return '$slot · $minutes मिनिटे · $category';
  }

  @override
  String homeRoutineRowLabel(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String homeRoutineSkipped(String meta) {
    return '$meta · वगळले';
  }

  @override
  String get homeReplaceOrSkip => 'बदला किंवा वगळा';

  @override
  String get homeNotTodayTitle => 'आज नको?';

  @override
  String get homeSwapShorter => 'त्याऐवजी काहीतरी छोटे घ्या';

  @override
  String get homeSwappedToast => '3 मिनिटांच्या ग्राउंडिंगने बदलले';

  @override
  String get homeSkipKeepWeek => 'आजसाठी वगळा';

  @override
  String get homeSkippedToast => 'वगळले. हे अगदी ठीक आहे.';

  @override
  String get homeTalkItThrough => 'मोकळेपणाने बोला';

  @override
  String get homeTalkPrompt => 'याबद्दल बोलायचं आहे का?';

  @override
  String get homeAiCompanion => 'AI साथी';

  @override
  String get homeHumanSupport => 'व्यक्तीकडून आधार';

  @override
  String get homeAiNotClinician => 'AI · डॉक्टर/क्लिनिशियन नाही';

  @override
  String get homeCompanionPrompt =>
      'मनात जे काही असेल, त्याबद्दल इथे तुमच्या शब्दांत बोलू शकता.';

  @override
  String get homeContinueConversation => 'संभाषण सुरू ठेवा';

  @override
  String get homeTalkByVoice => 'आवाजाने बोला';

  @override
  String get homeMoodWeekFew =>
      'तुमचा आठवडा कसा दिसतो ते पाहण्यासाठी आणखी काही दिवस चेक-इन करा.';

  @override
  String get homeMoodWeekSteady => 'तुम्ही चेक-इन केलेल्या दिवसांत स्थिर.';

  @override
  String homeMoodWeekRange(String low, String high) {
    return '$low ला सर्वात कमी, $high ला सर्वात जास्त.';
  }

  @override
  String get homeMoodMonthFew =>
      'आणखी काही आठवड्यांच्या चेक-इननंतर तुमचा कल दिसेल.';

  @override
  String get homeMoodMonthUp => 'गेल्या काही आठवड्यांत हळूहळू सुधारणा.';

  @override
  String get homeMoodMonthDown => 'काही आठवड्यांपूर्वीपेक्षा थोडे कमी.';

  @override
  String get homeMoodMonthSteady => 'गेल्या काही आठवड्यांत बऱ्यापैकी स्थिर.';

  @override
  String get homeMoodThisWeek => 'या आठवड्याचा मूड';

  @override
  String get homeMoodThisMonth => 'या महिन्याचा मूड';

  @override
  String get homeRangeWeek => 'आठवडा';

  @override
  String get homeRangeMonth => 'महिना';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title. $summary';
  }

  @override
  String get homeAssessmentSummary => 'मूल्यांकन सारांश';

  @override
  String get homeMoodCheckTypical => 'मूड तपासणी · सामान्य मर्यादा';

  @override
  String get homeTodayScreening => 'आज · स्क्रीनिंग, निदान नाही';

  @override
  String get homeResultTypicalLabel => 'निकाल मर्यादेच्या सामान्य भागात आहे';

  @override
  String get homeWellbeingCheck => 'स्वास्थ्य तपासणी';

  @override
  String get homeSleepThisWeek => 'या आठवड्यातील झोप';

  @override
  String get homeSleep => 'झोप';

  @override
  String get homeAverage => 'सरासरी';

  @override
  String homeSleepChartLabel(String average) {
    return 'तुमच्या चेक-इनमधून, या आठवड्यातील प्रत्येक रात्रीची झोप. सरासरी $average.';
  }

  @override
  String homeSleepLongest(String day) {
    return 'तुमच्या चेक-इन उत्तरांनुसार, $day ला सर्वात जास्त.';
  }

  @override
  String get homeSleepEmpty =>
      'तुमच्या रात्री इथे पाहण्यासाठी चेक-इनमधील झोपेच्या प्रश्नाचे उत्तर द्या.';

  @override
  String get homeSupportTitle => 'तुम्हाला हवा तेव्हा आधार';

  @override
  String get homeSupportBody =>
      'या आठवड्यात वेळ असलेले मानसोपचारतज्ज्ञ, सायकॉलॉजिस्ट आणि समुपदेशक.';

  @override
  String get homeNeedHelpNow => 'आत्ता मदत हवी आहे का?';

  @override
  String homeContactEmergency(String crisisLine) {
    return 'स्थानिक आपत्कालीन सेवांशी किंवा $crisisLine शी संपर्क साधा.';
  }

  @override
  String get homeEyebrow => 'होम';

  @override
  String get homeCheckInSubtitle =>
      'तुम्हाला कसे वाटते याकडे लक्ष देण्यासाठी एक मिनिट. फक्त मूड आवश्यक आहे; बाकी सर्व ऐच्छिक आहे.';

  @override
  String get homeCancel => 'रद्द करा';

  @override
  String get homeSaveCheckIn => 'चेक-इन सेव्ह करा';

  @override
  String get homeScaleEnergyQuestion => 'तुमची ऊर्जा कशी आहे?';

  @override
  String get homeEnergyLow => 'कमी';

  @override
  String get homeEnergySteady => 'स्थिर';

  @override
  String get homeEnergyHigh => 'जास्त';

  @override
  String get homeScaleSleepQuestion => 'काल रात्री झोप कशी लागली?';

  @override
  String get homeSleepPoorly => 'वाईट';

  @override
  String get homeSleepLightly => 'हलकी';

  @override
  String get homeSleepOkay => 'ठीक';

  @override
  String get homeSleepWell => 'चांगली';

  @override
  String get homeScaleStressQuestion => 'आज तुम्हाला किती तणाव जाणवला?';

  @override
  String get homeStressVeryLittle => 'खूप कमी';

  @override
  String get homeStressSome => 'थोडा';

  @override
  String get homeStressQuiteALot => 'बराच';

  @override
  String get homeChooseOne => 'एक निवडा';

  @override
  String get homeOptional => 'ऐच्छिक';

  @override
  String get homeNoteLabel => 'काही लक्षात ठेवायचे आहे का? (ऐच्छिक)';

  @override
  String get homeNoteHint => 'आजच्या दिवसाबद्दल एक शब्द किंवा काही ओळी';

  @override
  String get homeNoteHelper => 'ही नोंद फक्त तुम्हीच पाहू शकता.';

  @override
  String get homeCheckInPrivacy =>
      'चेक-इनमुळे कालांतराने पॅटर्न लक्षात येतात. ते फक्त तुमच्यासाठी खाजगी आहेत आणि निदान नाहीत. तुम्हाला हवे ते वगळा.';

  @override
  String get homeSupportSheetTitle =>
      'तुम्हाला याचा सामना एकट्याने करावा लागणार नाही';

  @override
  String get homeSupportSheetBody =>
      'तुमचे चेक-इन सेव्ह झाले आहे. तुम्ही जे लिहिले ते खरोखर खूप कठीण वाटते. स्वतःला इजा करण्याच्या विचारांवर तुम्ही कृती करू शकाल असे वाटत असेल, किंवा तुम्ही आत्ता सुरक्षित नसाल, तर कृपया आत्ताच कोणाशी तरी बोला.';

  @override
  String get homeCall => 'कॉल करा';

  @override
  String get homeMoreHelp => 'आत्ता मदत मिळवण्याचे आणखी मार्ग';

  @override
  String get homeBackToHome => 'होमवर परत';

  @override
  String get homeNotEmergency =>
      'Mettafy ही आपत्कालीन सेवा नाही आणि ते चेक-इनवर लक्ष ठेवत नाही.';

  @override
  String get homeConnectionError =>
      'तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get homeMarkAllRead => 'सर्व वाचले म्हणून खूण करा';

  @override
  String get homeNotificationSettings => 'सूचना सेटिंग्ज';

  @override
  String get homeNotificationsNew => 'नवीन';

  @override
  String get homeNotificationsEarlier => 'आधीच्या';

  @override
  String get homeAllCaughtUpSentence => 'तुम्ही सर्व पाहिले आहे.';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'तुम्ही मागच्या वेळी पाहिल्यापासून $count नवीन.',
      one: 'तुम्ही मागच्या वेळी पाहिल्यापासून 1 नवीन.',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title. $body. $when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return 'न वाचलेली. $title. $body. $when';
  }

  @override
  String get homeNotificationPrivacy =>
      'सूचना तुमच्या लॉक स्क्रीनवर कधीही निकाल, तज्ज्ञांची नावे किंवा संभाषणातील मजकूर दाखवत नाहीत.';

  @override
  String get homeFilterAll => 'सर्व';

  @override
  String get homeFilterUnread => 'न वाचलेल्या';

  @override
  String homeFilterUnreadCount(int count) {
    return 'न वाचलेल्या · $count';
  }

  @override
  String get homeAllCaughtUp => 'तुम्ही सर्व पाहिले आहे';

  @override
  String get homeAllCaughtUpBody => 'नवीन रिमाइंडर्स आणि अपडेट्स इथे दिसतील.';

  @override
  String get homeNothingHereYet => 'इथे अजून काहीही नाही';

  @override
  String get homeNothingHereYetBody =>
      'रिमाइंडर्स, अपॉइंटमेंट अपडेट्स आणि तुमचा साप्ताहिक आढावा इथे दिसतील.';

  @override
  String get homeShowAll => 'सर्व दाखवा';

  @override
  String get homeNotificationsLoadError => 'तुमच्या सूचना लोड करता आल्या नाहीत';

  @override
  String get homeJustNow => 'आत्ताच';

  @override
  String homeMinutesAgo(int minutes) {
    return '$minutes मिनिटांपूर्वी';
  }

  @override
  String homeHoursAgo(int hours) {
    return '$hours तासांपूर्वी';
  }

  @override
  String get homeYesterday => 'काल';

  @override
  String get homeSkyNoteWaiting =>
      'काल रात्री तुम्ही स्वतःसाठी लिहिलेली नोट खाली तुमची वाट पाहत आहे.';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनिटे',
      one: '1 मिनिट',
    );
    return 'या आठवड्यात $_temp0 सराव. प्रत्येक क्षण भर घालतो.';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिवस',
      one: '1 दिवस',
    );
    return 'या आठवड्यात तुम्ही $_temp0 चेक-इन केले.';
  }

  @override
  String get homeSkyFresh => 'आज एक छोटं पाऊलही पुरेसं आहे.';

  @override
  String get homeSkyCaredToday => 'आज तुम्ही स्वतःसाठी वेळ काढला आहे.';

  @override
  String get homeMoodReplyLow =>
      'सांगितल्याबद्दल धन्यवाद. आजचा दिवस हलका आणि प्रेमळ ठेवूया.';

  @override
  String get homeMoodReplyOkay =>
      'चेक-इन केल्याबद्दल धन्यवाद. हे घ्या, तुमच्यासाठी काहीतरी शांत आणि स्थिर.';

  @override
  String get homeMoodReplyHigh => 'छान. ही भावना थोडी जास्त टिकवूया.';

  @override
  String get homeSupportStripTitle => 'कोणाशी बोलायचंय?';

  @override
  String get homeSupportStripBody => 'मोफत, गोपनीय आधार कधीही उपलब्ध आहे.';

  @override
  String get homeSupportStripAction => 'आधार';

  @override
  String get homeMomentEyebrow => 'आजचा तुमचा क्षण';

  @override
  String get homeMomentWhyLow =>
      'छोटं आणि स्थिर, मन जड वाटत असताना. यात बरोबर-चूक असं काही नाही.';

  @override
  String get homeMomentWhyHigh =>
      'थांबून लक्ष दिलं की चांगले क्षण जास्त वेळ टिकतात.';

  @override
  String get homeMomentDone =>
      'आजचं झालं. यापेक्षा जास्त काही केलं तर तो बोनस.';

  @override
  String get homeMomentBegin => 'सुरू करा';

  @override
  String get homeMomentOtherIdeas => 'इतर कल्पना';

  @override
  String get homeMomentFewerIdeas => 'कमी कल्पना';

  @override
  String get homeMomentOrIfYouPrefer => 'किंवा, तुम्हाला आवडत असेल तर';

  @override
  String get homeMomentAllDone =>
      'आजची योजना पूर्ण झाली. यापेक्षा जास्त काही केलं तर तो बोनस.';

  @override
  String get homeMomentExplore => 'सराव पाहा';

  @override
  String get homeSkyTitle => 'तुमचं आकाश';

  @override
  String get homeSkyStay => 'तारे कायम राहतात. नेहमी.';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आतापर्यंत काळजीचे $count क्षण',
      one: 'आतापर्यंत काळजीचा 1 क्षण',
      zero: 'तुमचा पहिला तारा फक्त एका क्षणावर आहे',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return 'प्रत्येक सराव आणि चेक-इनने एक तारा जोडला जातो. $next तारे झाले की नवीन तारकासमूह तयार होईल.';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तारे',
      one: '1 तारा',
    );
    return '$_temp0, काळजीच्या प्रत्येक क्षणासाठी एक';
  }

  @override
  String get homeFollowEyebrow => 'मागच्या बोलण्याचा धागा पुढे नेत';

  @override
  String get homeFollowBetter => 'वाटलं होतं त्यापेक्षा बरं झालं';

  @override
  String get homeFollowStill => 'अजूनही मनात आहे';

  @override
  String get homeFollowTalk => 'यावर बोलूया';

  @override
  String get homeFollowBetterReply =>
      'जितकी भीती होती त्यापेक्षा बरं झालं, हे ऐकून छान वाटलं. पुढच्या वेळी लक्षात ठेवण्यासारखं.';

  @override
  String get homeFollowStillReply =>
      'ठीक आहे. काही मिनिटं हे बाजूला ठेवल्याने मदत होऊ शकते, किंवा आपण यावर बोलू शकतो.';

  @override
  String get homePatternEyebrow => 'तुमचा पॅटर्न आकार घेत आहे';

  @override
  String get homePatternBadge => 'तुम्हाला सर्वात जास्त कशाने मदत होते · लवकरच';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चेक-इन',
      one: 'एक चेक-इन',
    );
    return 'आणखी $_temp0 आणि तुमचा पहिला पॅटर्न इथे दिसेल, जसं की कोणता सराव तुमच्या संध्याकाळी उजळवतो.';
  }

  @override
  String get homePatternReadyTitle => 'तुमचा पहिला पॅटर्न तयार आहे';

  @override
  String get homePatternReadyBody =>
      'तुमच्याच चेक-इनमधून पाहा, तुमचे दिवस सहसा कशाने चांगले जातात.';

  @override
  String get homeThoughtEyebrow => 'आजचा विचार';

  @override
  String get homeThoughtAnother => 'आणखी एक विचार';

  @override
  String get homeThought1Head => 'नाव दिलं की सांभाळणं सोपं.';

  @override
  String get homeThought1Body =>
      'भावना शब्दांत मांडली की ती थोडी लहान वाटू शकते.';

  @override
  String get homeThought2Head => 'विश्रांती हाही कामाचाच भाग आहे.';

  @override
  String get homeThought2Body => 'आता थोडं थांबलं, तरच पुढे चालत राहता येतं.';

  @override
  String get homeThought3Head => 'तुमचा श्वास नेहमी तुमच्यासोबत असतो.';

  @override
  String get homeThought3Body =>
      'हळू श्वास सोडल्याने शरीर शांत व्हायला मदत होते.';

  @override
  String get homeThought4Head => 'लहानही महत्त्वाचं.';

  @override
  String get homeThought4Body => 'स्वतःसाठी दोन मिनिटांची काळजीही काळजीच असते.';

  @override
  String get homeThought5Head => 'भावना पाहुण्यांसारख्या असतात.';

  @override
  String get homeThought5Body => 'त्या येतात, थोडा वेळ थांबतात आणि पुढे जातात.';

  @override
  String get homeThought6Head => 'स्वतःचे मित्र व्हा.';

  @override
  String get homeThought6Body =>
      'तुमच्यासारखा दिवस गेलेल्या मित्राला तुम्ही काय सांगाल? तेच स्वतःला सांगून पाहा.';

  @override
  String get homeThought7Head => 'एक चांगली गोष्ट लक्षात घ्या.';

  @override
  String get homeThought7Body =>
      'ती मोठी असायला हवी असं नाही. गरम चहाचा कप, एक प्रेमळ शब्द, थोडंसं आकाश.';

  @override
  String get homeNoteEyebrowWrite => 'उद्याच्या तुमच्यासाठी एक नोट';

  @override
  String get homeNoteEyebrowRead => 'काल रात्रीची एक नोट';

  @override
  String get homeNotePrompt => 'सकाळसाठी एक प्रेमळ ओळ लिहून ठेवा';

  @override
  String get homeTomorrowNoteHint => 'आजचा दिवस तुम्ही निभावलात. सावकाश जा.';

  @override
  String get homeNoteSave => 'उद्यासाठी ठेवा';

  @override
  String get homeNoteSaved =>
      'सेव्ह झाली. तुम्ही उठाल तेव्हा ती तुमची वाट पाहत असेल.';

  @override
  String get homeNoteChange => 'नवीन लिहा';

  @override
  String homeNoteWritten(String time) {
    return 'तुम्ही $time वाजता लिहिली';
  }

  @override
  String get homeNoteNotSaved =>
      'तुमची नोट सेव्ह झाली नाही. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get homeRhythmTitle => 'हलकंसं चेक-इन कधी हवं?';

  @override
  String get homeRhythmBody =>
      'फक्त तुम्ही निवडलेल्या वेळी, दिवसातून दोनदापेक्षा जास्त कधीच नाही. सेटिंग्जमध्ये कधीही बदलू शकता.';

  @override
  String get homeRhythmMornings => 'सकाळी';

  @override
  String get homeRhythmEvenings => 'संध्याकाळी';

  @override
  String get homeRhythmBoth => 'दोन्ही';

  @override
  String get homeRhythmNotNow => 'आता नको';

  @override
  String get homeRhythmSaved => 'झालं. सेटिंग्जमध्ये वेळा कधीही बदलू शकता.';

  @override
  String get homeRhythmOff =>
      'चेक-इन नाही. तुम्ही उघडाल तेव्हा Mettafy इथेच आहे.';

  @override
  String homeCompany(int count) {
    return 'गेल्या तासाभरात $count जणांनी Mettafy सोबत शांततेचा एक क्षण घेतला';
  }

  @override
  String get homeWeekMoodDays => 'तुम्ही चेक-इन केलेल्या दिवसांचा मूड';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day: $mood';
  }

  @override
  String get homeWeekNoCheckIn => 'चेक-इन नाही';

  @override
  String homeTomorrowEyebrow(String day) {
    return 'उद्या · $day';
  }

  @override
  String get homeTomorrowWaits => 'तुम्ही तयार असाल तेव्हा हे इथेच असेल.';

  @override
  String get insRangeWeek => 'आठवडा';

  @override
  String get insRangeMonth => 'महिना';

  @override
  String get insRangeQuarter => '3 महिने';

  @override
  String get insRangeWeekPhrase => 'या आठवड्यात';

  @override
  String get insRangeMonthPhrase => 'गेल्या चार आठवड्यांत';

  @override
  String get insRangeQuarterPhrase => 'गेल्या तीन महिन्यांत';

  @override
  String insPeriod(String start, String end) {
    return '$start ते $end';
  }

  @override
  String get insMetricMood => 'मूड';

  @override
  String get insMetricSleep => 'झोप';

  @override
  String get insMetricStress => 'तणाव';

  @override
  String get insMetricEnergy => 'ऊर्जा';

  @override
  String get insMetricPractice => 'सराव';

  @override
  String get insMetricCheckins => 'चेक-इन';

  @override
  String get insLegendMood => 'मूड, स्वतः दिलेले रेटिंग';

  @override
  String get insLegendSleep => 'झोप, तास (अंदाजे)';

  @override
  String get insLegendStress => 'तणाव, स्वतः दिलेले रेटिंग';

  @override
  String get insLegendEnergy => 'ऊर्जा, स्वतः दिलेले रेटिंग';

  @override
  String get insLegendPractice => 'सराव, मिनिटे';

  @override
  String get insLegendCheckins => 'चेक-इन';

  @override
  String insMinutes(int count) {
    return '$count मिनिटे';
  }

  @override
  String get insCheckedIn => 'चेक-इन केले';

  @override
  String get insNoCheckIn => 'चेक-इन नाही';

  @override
  String insDaysOfTotal(int count, int total) {
    return '$total पैकी $count दिवस';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$total पैकी $count';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return '$hours ता $minutes मि';
  }

  @override
  String get insYouAddedNote => 'तुम्ही नोंद जोडली.';

  @override
  String get insUsualForming => 'तुमची नेहमीची मर्यादा अजून ठरत आहे.';

  @override
  String insUsualClose(String value) {
    return 'तुमच्या नेहमीच्या जवळ ($value).';
  }

  @override
  String insUsualLower(String value) {
    return 'तुमच्या नेहमीपेक्षा थोडे कमी ($value).';
  }

  @override
  String insUsualHigher(String value) {
    return 'तुमच्या नेहमीपेक्षा थोडे जास्त ($value).';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric: $range कोणत्याही नोंदी नाहीत.';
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
    return '$metric, $range. सर्वात कमी $low ($lowDay), सर्वात जास्त $high ($highDay). $baseline';
  }

  @override
  String insChartEvent(String day, String note) {
    return '$day, $note';
  }

  @override
  String insChartWithMarkers(String summary, String markers) {
    return '$summary खूण केलेले: $markers';
  }

  @override
  String get insSeeTrend => 'कल पाहा';

  @override
  String get insFindProfessional => 'तज्ज्ञ शोधा';

  @override
  String get insSignInToContinue => 'पुढे जाण्यासाठी साइन इन करा';

  @override
  String get insStateReady => 'डेटासह आढावा';

  @override
  String get insStateLoading => 'लोड होत आहे';

  @override
  String get insStateEmpty => 'रिकामे · अजून चेक-इन नाहीत';

  @override
  String get insStateInsufficient =>
      'आधाररेषा तयार होत आहे · 3 पेक्षा कमी चेक-इन';

  @override
  String get insStateConsent => 'ट्रेंड्ससाठी संमती आवश्यक';

  @override
  String get insStateUpgrade => 'Mettafy Pro आवश्यक · 3 महिन्यांचे दृश्य';

  @override
  String get insStateError => 'त्रुटी';

  @override
  String get insSectionMoodStress => 'मूड आणि तणाव';

  @override
  String get insSectionMoodStressDesc =>
      'सरासरी आणि तुम्ही किती दिवस नोंद जोडली (नोंद स्वतः कधीही नाही)';

  @override
  String get insSectionSleep => 'झोप';

  @override
  String get insSectionSleepDesc =>
      'सरासरी तास आणि नेहमीपेक्षा कमी झोपेच्या रात्री';

  @override
  String get insSectionPractice => 'सराव आणि दिनक्रम';

  @override
  String get insSectionPracticeDesc => 'सत्रे आणि मिनिटे';

  @override
  String get insSectionCheckins => 'चेक-इनमधील सातत्य';

  @override
  String get insSectionCheckinsDesc => 'तुम्ही किती दिवस चेक-इन केले';

  @override
  String get insSectionNotes => 'तुमच्या चेक-इन नोंदी';

  @override
  String get insSectionNotesDesc =>
      'डिफॉल्टने बंद. तुम्ही समाविष्ट केल्याशिवाय नोंदी खाजगी राहतात';

  @override
  String get insSectionScreenings => 'स्क्रीनिंग निकाल';

  @override
  String get insSectionScreeningsDesc =>
      'फक्त नवीनतम निकाल. स्क्रीनिंगचा निकाल, निदान नाही';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary $metric शी तुलना: $reading';
  }

  @override
  String get insLegendUsualRange => 'तुमची नेहमीची मर्यादा';

  @override
  String get insLegendNoted => 'तुम्ही नोंदवलेले काहीतरी';

  @override
  String get insTableUsualForming => 'नेहमीचे अजून ठरत आहे';

  @override
  String get insTableNearUsual => 'नेहमीच्या जवळ';

  @override
  String get insTableAboveUsual => 'नेहमीपेक्षा जास्त';

  @override
  String get insTableBelowUsual => 'नेहमीपेक्षा कमी';

  @override
  String get insTableDay => 'दिवस';

  @override
  String get insTableDate => 'तारीख';

  @override
  String get insTableCompared => 'नेहमीच्या तुलनेत';

  @override
  String get insTableNoEntry => 'नोंद नाही';

  @override
  String get insTableNotEstimated => 'अंदाज लावलेला नाही';

  @override
  String get insTimeRange => 'कालावधी';

  @override
  String get insCaptionWeek => 'हा आठवडा';

  @override
  String get insCaptionMonth => 'गेले 4 आठवडे';

  @override
  String get insCaptionQuarter => 'गेले 3 महिने';

  @override
  String insOpenTrend(String metric) {
    return '$metric, सविस्तर कल उघडा';
  }

  @override
  String insCheckinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चेक-इन',
      one: '1 चेक-इन',
    );
    return '$_temp0';
  }

  @override
  String insTwoSentences(String first, String second) {
    return '$first $second';
  }

  @override
  String get insOutOfFive => '/ 5';

  @override
  String insUsualFormingProgress(String progress) {
    return 'नेहमीची मर्यादा ठरत आहे · $progress';
  }

  @override
  String get insHeatLess => 'कमी';

  @override
  String get insHeatMoreMinutes => 'जास्त मिनिटे';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return 'गेल्या $total दिवसांपैकी $days दिवस सराव';
  }

  @override
  String get insCheckinConsistency => 'चेक-इनमधील सातत्य';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return 'गेल्या $total दिवसांपैकी $days दिवस चेक-इन केले';
  }

  @override
  String get insMissedDaysNote =>
      'काही दिवस चुकले तरी चालेल. ट्रेंड्स जे उपलब्ध आहे तेच वापरतात आणि रिकाम्या जागा कधीही अंदाजाने भरत नाहीत.';

  @override
  String get insPersonalGoals => 'वैयक्तिक उद्दिष्टे';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title: $caption';
  }

  @override
  String get insHowWorkedOut => 'हे कसे काढले';

  @override
  String get insHideHowWorkedOut => 'हे कसे काढले ते लपवा';

  @override
  String get insFactUsed => 'काय वापरले';

  @override
  String get insFactWhen => 'केव्हा';

  @override
  String get insFactMayMean => 'याचा काय अर्थ असू शकतो';

  @override
  String get insFactCannotTell => 'यावरून काय कळू शकत नाही';

  @override
  String get insNotNow => 'आत्ता नको';

  @override
  String get insReviewPromptNote =>
      'ही एक सूचना आहे, निदान नाही. तुम्ही निवडल्याशिवाय काहीही शेअर केले जात नाही.';

  @override
  String get insInsufficientTitle => 'कल दाखवण्यासाठी जवळजवळ पुरेसे';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चेक-इन',
      two: 'दोन चेक-इन',
      one: 'एक चेक-इन',
      zero: 'कोणतेही चेक-इन नाही',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आणखी $count',
      one: 'आणखी एक',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return 'आतापर्यंत $soFar. $more झाले की आम्ही अंदाज न लावता तुमची पहिली रेषा काढू शकतो.';
  }

  @override
  String get insCheckInNow => 'आत्ता चेक-इन करा';

  @override
  String get insInsufficientNote =>
      'आम्ही रिकाम्या जागा कधीही अंदाजाने भरत नाही.';

  @override
  String get insConsentTitle => 'ट्रेंड्स आणि इनसाइट्स सुरू करा';

  @override
  String get insConsentBody =>
      'इनसाइट्स तुमचे स्वतःचे चेक-इन आणि सराव तुमच्या नेहमीच्या पातळीशी तुलना करतात आणि पॅटर्न दाखवतात. काहीही कोणाशीही शेअर केले जात नाही.';

  @override
  String get insConsentCta => 'इनसाइट्स सुरू करा';

  @override
  String get insConsentNote =>
      'तुम्ही हे गोपनीयता सेटिंग्जमध्ये कधीही बंद करू शकता.';

  @override
  String get insErrorTitle => 'तुमच्या इनसाइट्स लोड करता आल्या नाहीत';

  @override
  String get insErrorBody =>
      'ही आमच्याकडील किंवा कनेक्शनमधील अडचण आहे. तुमचा डेटा सुरक्षित आहे.';

  @override
  String get insTryAgain => 'पुन्हा करून पाहा';

  @override
  String get insErrorNote =>
      'अजूनही चालत नाही? तुम्ही आता केलेले चेक-इन आम्ही परत आल्यावर जोडले जातील.';

  @override
  String get insEmptyTitle => 'तुमचे ट्रेंड्स इथून सुरू होतात';

  @override
  String get insEmptyBody =>
      'काही वेळा चेक-इन करा आणि हे पेज तुमच्या स्वतःच्या पॅटर्नने भरेल: मूड, झोप आणि सराव.';

  @override
  String get insEmptyCta => 'पहिले चेक-इन करा';

  @override
  String get insEmptyNote => 'याला सुमारे दहा सेकंद लागतात.';

  @override
  String insCheckinsDone(int done, int total) {
    return '$total पैकी $done चेक-इन पूर्ण';
  }

  @override
  String get insLoading => 'तुमच्या इनसाइट्स लोड होत आहेत';

  @override
  String get insStatePickerTitle => 'इनसाइट्स स्थितीचे प्रिव्ह्यू';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first आणि $second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day: $note';
  }

  @override
  String get insCompareWith => 'याच्याशी तुलना करा';

  @override
  String get insUsualFormingTitle => 'तुमची नेहमीची मर्यादा अजून ठरत आहे';

  @override
  String insUsualFormingBody(String metric) {
    return 'आम्ही ती $metric च्या 14 दिवसांच्या रेटिंग्जवरून ठरवतो. तोपर्यंत रेषा फक्त तुम्ही भरलेले दाखवते, आणि आम्ही कोणतीही तुलना करत नाही.';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return 'नेहमीची मर्यादा: $progress';
  }

  @override
  String insDaysAWeek(String count) {
    return 'आठवड्यातून $count दिवस';
  }

  @override
  String insPerWeek(String value) {
    return 'आठवड्याला $value';
  }

  @override
  String get insComparedWithUsual => 'तुमच्या नेहमीच्या तुलनेत';

  @override
  String get insYourUsual => 'तुमचे नेहमीचे';

  @override
  String get insUsualExplained =>
      'या आठवड्यापूर्वीच्या चार आठवड्यांतील तुमच्या स्वतःच्या नोंदींचा मधला बिंदू म्हणजे तुमचे नेहमीचे.';

  @override
  String get insExplainShows => 'हे काय दाखवते';

  @override
  String get insExplainNotShow => 'हे काय दाखवत नाही';

  @override
  String get insExplainNext => 'पुढे तुम्ही काय करू शकता';

  @override
  String get insThingsNoted => 'तुम्ही नोंदवलेल्या गोष्टी';

  @override
  String get insNothingNoted =>
      'या कालावधीत काहीही नोंदवलेले नाही. ज्या दिवशी तुम्ही चेक-इनमध्ये नोंद जोडता ते दिवस इथे आणि चार्टवर खूण केलेले दिसतात; नोंद स्वतः खाजगी राहते.';

  @override
  String get insKeepItGoing => 'असेच सुरू ठेवा';

  @override
  String get insRelatedActivities => 'संबंधित ॲक्टिव्हिटीज';

  @override
  String insActivityMeta(int minutes, String category) {
    return '$minutes मिनिटे · $category';
  }

  @override
  String get insShareView => 'हे दृश्य तज्ज्ञांसोबत शेअर करा';

  @override
  String get insReportWeekly => 'साप्ताहिक अहवाल';

  @override
  String get insReportMonthly => 'मासिक अहवाल';

  @override
  String get insReportQuarterly => 'तीन महिन्यांचा सारांश';

  @override
  String get insExportCopied =>
      'सारांश कॉपी झाला. PDF एक्सपोर्ट या आवृत्तीत अजून तयार नाही.';

  @override
  String get insQuarterlyUpgradeTitle => 'तिमाही अहवाल Mettafy Pro सोबत मिळतो';

  @override
  String get insUseMonthlyReport => 'मासिक अहवाल वापरा';

  @override
  String get insReportLoadFailed => 'तुमचा अहवाल लोड करता आला नाही';

  @override
  String get insCheckConnection =>
      'तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get insReportLoading => 'तुमचा अहवाल लोड होत आहे';

  @override
  String get insStatCheckins => 'चेक-इन';

  @override
  String get insStatPractice => 'सराव';

  @override
  String get insStatAvgSleep => 'सरासरी झोप';

  @override
  String get insWentWell => 'काय चांगले झाले';

  @override
  String get insWorthNoticing => 'लक्षात घेण्यासारखे';

  @override
  String get insSuggestionNextWeek => 'पुढच्या आठवड्यासाठी सूचना';

  @override
  String get insSuggestion => 'सूचना';

  @override
  String get insUpdateRoutine => 'माझा दिनक्रम अपडेट करा';

  @override
  String get insTryIt => 'करून पाहा';

  @override
  String get insReportFootnote =>
      'तुमच्या स्वतःच्या चेक-इन आणि ॲक्टिव्हिटीवरून तयार केलेले. क्लिनिकल मूल्यांकन नाही. साप्ताहिक, मासिक आणि तीन महिन्यांचे अहवाल याच स्वरूपात असतात.';

  @override
  String get insShareWithPro => 'तज्ज्ञांसोबत शेअर करा';

  @override
  String get insShareIntro =>
      'काय समाविष्ट करायचे ते निवडा. तुम्ही खाली संमती देईपर्यंत काहीही पाठवले जात नाही, आणि तुम्ही नंतर ॲक्सेस मागे घेऊ शकता.';

  @override
  String insSharedWith(String name) {
    return '$name यांच्यासोबत शेअर केले';
  }

  @override
  String get insSharedWithGeneric => 'तुमच्या तज्ज्ञांसोबत शेअर केले';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'त्यांना $period साठी तुम्ही निवडलेले फक्त $count विभाग दिसतात.',
      one: 'त्यांना $period साठी तुम्ही निवडलेला फक्त 1 विभाग दिसतो.',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => 'मागे घ्या';

  @override
  String get insWithdrawn => 'ॲक्सेस मागे घेतला. सारांश आता शेअर केलेला नाही.';

  @override
  String get insWhatToInclude => 'काय समाविष्ट करायचे';

  @override
  String get insSendTo => 'कोणाला पाठवायचे';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · तुमची केअर टीम';
  }

  @override
  String get insNobodyDownload => 'कोणालाही नाही, मी डाउनलोड करेन';

  @override
  String get insKeepCopy => 'स्वतःसाठी एक प्रत ठेवा';

  @override
  String get insPreviewWhatTheySee => 'त्यांना काय दिसेल ते पाहा';

  @override
  String get insPreview => 'प्रिव्ह्यू';

  @override
  String get insChooseOneSection => 'पुढे जाण्यासाठी किमान एक विभाग निवडा.';

  @override
  String get insShareSummary => 'सारांश शेअर करा';

  @override
  String get insExportPdf => 'PDF एक्सपोर्ट करा';

  @override
  String insConsentAgree(String name) {
    return 'हा सारांश $name यांच्यासोबत शेअर करण्यास माझी संमती आहे.';
  }

  @override
  String get insConsentDetail =>
      'त्यांना फक्त वरील विभाग दिसतील. मला गोपनीयता सेटिंग्जमध्ये कधीही ॲक्सेस मागे घेता येईल.';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => 'निवडलेले';

  @override
  String get insNotChecked => 'निवडलेले नाही';

  @override
  String get insPreviewNotes =>
      'या कालावधीतील तुमच्या चेक-इन नोंदी, पूर्ण स्वरूपात.';

  @override
  String get insPreviewScreenings =>
      'तुमचे नवीनतम स्क्रीनिंग निकाल. स्क्रीनिंगचा निकाल, निदान नाही.';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return '$name यांनी संमतीने शेअर केलेला, स्वतः नोंदवलेला डेटा. क्लिनिकल मूल्यांकन नाही.';
  }

  @override
  String insNotIncluded(String sections) {
    return 'समाविष्ट नाही: $sections.';
  }

  @override
  String get insNotIncludedNothing => 'समाविष्ट नाही: काहीही वगळलेले नाही.';

  @override
  String get insTitle => 'इनसाइट्स';

  @override
  String get insWhatWeNoticed => 'आम्हाला काय दिसले';

  @override
  String get insOverviewFootnote =>
      'तुमच्या स्वतःच्या चेक-इन आणि ॲक्टिव्हिटीवरून तयार केलेले. क्लिनिकल मूल्यांकन नाही.';

  @override
  String get insViewAsChart => 'चार्ट म्हणून पाहा';

  @override
  String get insViewAsTable => 'टेबल म्हणून पाहा';

  @override
  String get insDownloadPdf => 'PDF म्हणून डाउनलोड करा';

  @override
  String get insWebSubtitle =>
      'तुमचे स्वतःचे पॅटर्न, तुमच्या नेहमीच्या तुलनेत. तुमच्या चेक-इन आणि ॲक्टिव्हिटीवरून तयार केलेले.';

  @override
  String get insPreviewStates => 'इनसाइट्स स्थितींचे प्रिव्ह्यू';

  @override
  String get insStatCheckinDays => 'चेक-इनचे दिवस';

  @override
  String get insStatAverageSleep => 'सरासरी झोप';

  @override
  String get insStatAverageMood => 'सरासरी मूड, 5 पैकी';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source. $period.';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period. स्वतःसाठी ठेवा किंवा तुमच्या केअर टीममधील कोणासोबत शेअर करा.';
  }

  @override
  String get insDownloadPdfShort => 'PDF डाउनलोड करा';

  @override
  String get onbTagline => 'दिवसेंदिवस अधिक स्थिर वाटू द्या';

  @override
  String get onbSplashOpening => 'Mettafy उघडत आहे';

  @override
  String onbStepOf(int step, int total) {
    return '$total पैकी पायरी $step';
  }

  @override
  String get onbBack => 'मागे';

  @override
  String get onbSkip => 'वगळा';

  @override
  String get onbContinue => 'पुढे चला';

  @override
  String get onbOptional => 'ऐच्छिक';

  @override
  String get onbDone => 'झाले';

  @override
  String get onbWelcomeOrbLabel => 'Mettafy साथी';

  @override
  String get onbWelcomeBody =>
      'तुमच्या मनासाठी एक साथी: चेक-इन करा, सराव करा, आणि हवे तेव्हा तज्ज्ञांपर्यंत पोहोचा.';

  @override
  String get onbCreateAccount => 'तुमचे खाते तयार करा';

  @override
  String get onbHaveAccount => 'माझे आधीच खाते आहे';

  @override
  String get onbWelcomeAdultsNote =>
      '18 वर्षे आणि त्यावरील प्रौढांसाठी. Mettafy तुमच्या स्वास्थ्याला आधार देते आणि तज्ज्ञांच्या उपचारांची जागा घेत नाही.';

  @override
  String get onbProSignInLink => 'तज्ज्ञ साइन-इन';

  @override
  String get onbAdminSignInLink => 'ॲडमिन साइन-इन';

  @override
  String get onbWelcomeStoryTitle =>
      'रोजच्या मानसिक स्वास्थ्यासाठी एक हुशार साथी';

  @override
  String get onbWelcomeStoryBody =>
      'स्क्रीनिंग, रोजचा सराव आणि व्यक्तीकडून काळजी, एकाच शांत ठिकाणी. तुमच्या फोन, टॅबलेट किंवा कॉम्प्युटरवर वापरा.';

  @override
  String get onbStoryTitle => 'काही प्रश्न, म्हणजे हे तुमचे वाटेल';

  @override
  String get onbStoryBody =>
      'सुमारे पाच मिनिटे. ज्याचे उत्तर द्यायचे नसेल ते वगळा, आणि नंतर तुमच्या फोनवर पुढे सुरू करा.';

  @override
  String get onbStoryPointPrivate => 'तुमची उत्तरे फक्त तुमच्यासाठी खाजगी आहेत';

  @override
  String get onbStoryPointScreening =>
      'स्क्रीनिंग तुम्हाला आधार देते. ते कधीही निदान करत नाही';

  @override
  String get onbStoryPointDevices =>
      'इथे सुरू करा, कोणत्याही डिव्हाइसवर पूर्ण करा';

  @override
  String get onbStoryPointTwoStep =>
      'प्रत्येक साइन-इनवर दोन-टप्प्यांची पडताळणी';

  @override
  String get onbAccountEye => 'खाते';

  @override
  String get onbAccountTitle => 'तुमचे खाते तयार करा';

  @override
  String get onbAccountBody =>
      'तुमच्या ईमेलने तुम्ही साइन इन करता आणि खाते परत मिळवता. ते इतर कोणालाही दिसत नाही.';

  @override
  String get onbAccountCta => 'खाते तयार करा';

  @override
  String get onbAccountErrorTitle => 'तुमचे खाते तयार करता आले नाही';

  @override
  String get onbFirstNameLabel => 'पहिले नाव';

  @override
  String get onbFirstNameHint => 'आम्ही तुम्हाला काय म्हणावे?';

  @override
  String get onbEmailLabel => 'ईमेल पत्ता';

  @override
  String get onbEmailHint => 'you@example.com';

  @override
  String get onbPasswordLabel => 'पासवर्ड';

  @override
  String get onbPasswordHint => 'पासवर्ड निवडा';

  @override
  String get onbPasswordHelper =>
      'किमान 12 अक्षरे. एखादा छोटा वाक्प्रचार चांगला चालतो.';

  @override
  String get onbNameError => 'आम्ही तुम्हाला काय म्हणावे ते सांगा';

  @override
  String get onbEmailRequired => 'तुमचा ईमेल पत्ता टाका';

  @override
  String get onbEmailInvalid =>
      'ईमेल पत्ता तपासा. तो you@example.com सारखा दिसायला हवा';

  @override
  String get onbPasswordError =>
      'किमान 12 अक्षरे वापरा. एखादा छोटा वाक्प्रचार चांगला चालतो.';

  @override
  String get onbLoginEye => 'लॉग इन';

  @override
  String get onbLoginTitle => 'पुन्हा स्वागत आहे';

  @override
  String get onbLoginBody => 'जिथे थांबला होता तिथून पुढे सुरू करा.';

  @override
  String get onbLoginCta => 'लॉग इन करा';

  @override
  String get onbLoginForgot => 'पासवर्ड विसरलात?';

  @override
  String get onbSignInStoryBody =>
      'जिथे थांबला होता तिथून पुढे सुरू करा: तुमचा दिनक्रम, तुमचे चेक-इन आणि तुम्ही सेव्ह केलेले सर्व काही.';

  @override
  String get onbSignInEmailInvalid => 'ईमेल पत्ता तपासा';

  @override
  String get onbPasswordRequired => 'तुमचा पासवर्ड टाका';

  @override
  String get onbRecoveryCodeError => 'पूर्ण रिकव्हरी कोड टाका';

  @override
  String get onbCodeError => 'तुमच्या ऑथेंटिकेटर ॲपमधील 6 अंक टाका';

  @override
  String get onbForgotToast =>
      'त्या ईमेलचे खाते असल्यास, रीसेट लिंक पाठवली जात आहे.';

  @override
  String get onbProStoryTitle =>
      'तुमचे क्लायंट्स, त्यांनी शेअर करायचे निवडलेल्या माहितीसह';

  @override
  String get onbProStoryBody =>
      'अपॉइंटमेंट्स, शेअर केलेली स्क्रीनिंग्ज आणि केअर प्लॅन्स पाहण्यासाठी तुमच्या Mettafy वर्कस्पेसमध्ये साइन इन करा.';

  @override
  String get onbProStoryPointClients =>
      'तुम्ही काय पाहू शकता ते क्लायंट्स ठरवतात';

  @override
  String get onbProStoryPointRecorded => 'प्रत्येक ॲक्सेसची नोंद होते';

  @override
  String get onbAdminStoryTitle => 'Mettafy सुरक्षितपणे चालवा';

  @override
  String get onbAdminStoryBody =>
      'कंटेंट, साधने, व्यक्ती आणि धोरणे. ॲडमिन्सना नोंदी किंवा संभाषणांचा मजकूर कधीही दिसत नाही.';

  @override
  String get onbAdminStoryPointRoles => 'भूमिकेनुसार ॲक्सेस, सर्व्हरवर लागू';

  @override
  String get onbAdminStoryPointAudit =>
      'प्रत्येक कृतीची ऑडिट लॉगमध्ये नोंद होते';

  @override
  String get onbProSignInEye => 'तज्ज्ञ वर्कस्पेस';

  @override
  String get onbProSignInTitle => 'तुमच्या वर्कस्पेसमध्ये साइन इन करा';

  @override
  String get onbProSignInBody =>
      'तुमचे पडताळलेले कामाचे खाते वापरा. तुमच्या क्लायंट्सच्या सुरक्षेसाठी पुढे दुसरी पायरी असते.';

  @override
  String get onbAdminSignInEye => 'प्रशासन';

  @override
  String get onbAdminSignInTitle => 'ॲडमिन कन्सोलमध्ये साइन इन करा';

  @override
  String get onbAdminSignInBody =>
      'तुमचे ॲडमिनिस्ट्रेटर खाते वापरा. प्रत्येक साइन-इनवर पुढे दुसरी पायरी असते.';

  @override
  String get onbSignInErrorTitle => 'ते जमले नाही';

  @override
  String get onbWorkEmailLabel => 'कामाचा ईमेल';

  @override
  String get onbSignInPasswordHint => 'तुमचा पासवर्ड';

  @override
  String get onbNewToMettafy => 'Mettafy वर नवीन आहात?';

  @override
  String get onbCreateAnAccount => 'खाते तयार करा';

  @override
  String get onbWorkspaceAccountsNote =>
      'वर्कस्पेस खाती पडताळणीनंतर Mettafy तयार करते. तुम्हाला ॲक्सेस हवा असल्यास, तुमच्या संस्थेच्या ॲडमिनिस्ट्रेटरना विचारा.';

  @override
  String get onbTwoStepTitle => 'दोन-टप्प्यांची पडताळणी';

  @override
  String get onbVerifyAndSignIn => 'पडताळा आणि साइन इन करा';

  @override
  String get onbUseAuthenticator => 'त्याऐवजी माझे ऑथेंटिकेटर ॲप वापरा';

  @override
  String get onbUseRecoveryCode => 'त्याऐवजी रिकव्हरी कोड वापरा';

  @override
  String get onbSecondStepEye => 'दुसरी पायरी';

  @override
  String get onbRecoveryTitle => 'रिकव्हरी कोड टाका';

  @override
  String get onbCodeTitle => 'तुमच्या ॲपमधील कोड टाका';

  @override
  String get onbRecoveryBody =>
      'पडताळणी सेट करताना तुम्ही सेव्ह केलेल्या रिकव्हरी कोडपैकी एक वापरा. प्रत्येक कोड एकदाच चालतो.';

  @override
  String get onbCodeBody =>
      'तुमचे ऑथेंटिकेटर ॲप उघडा आणि Mettafy साठी दाखवलेला 6-अंकी कोड टाइप करा.';

  @override
  String get onbRecoveryCodeLabel => 'रिकव्हरी कोड';

  @override
  String get onbCodeLabel => '6-अंकी कोड';

  @override
  String get onbAdminTwoStepNote =>
      'ॲडमिन खाती नेहमी दोन-टप्प्यांची पडताळणी वापरतात. नवीन डिव्हाइसवरून साइन इन केल्यास ऑडिट लॉगमध्ये नोंद होते.';

  @override
  String get onbProTwoStepNote =>
      'तज्ज्ञांची खाती नेहमी दोन-टप्प्यांची पडताळणी वापरतात, कारण ती इतरांनी शेअर केलेली माहिती उघडतात.';

  @override
  String get onbAgeEye => 'पात्रता';

  @override
  String get onbAgeTitle => 'तुमचे वय 18 किंवा त्याहून जास्त आहे का?';

  @override
  String get onbAgeBody =>
      'Mettafy प्रौढांसाठी तयार केले आहे. आम्ही एकदाच विचारतो आणि फक्त तुमचे उत्तर ठेवतो.';

  @override
  String get onbAgeYes => 'हो, माझे वय 18 किंवा जास्त आहे';

  @override
  String get onbAgeNo => 'नाही, माझे वय 18 पेक्षा कमी आहे';

  @override
  String get onbUnderageTitle => 'Mettafy प्रौढांसाठी बनवले आहे';

  @override
  String get onbUnderageBody =>
      'आम्हाला सांगितल्याबद्दल धन्यवाद. Mettafy 18 वर्षे आणि त्यावरील लोकांसाठी तयार केले आहे, त्यामुळे आम्ही तुमच्यासाठी खाते तयार करू शकत नाही. तुम्ही भरलेले तपशील आम्ही ठेवलेले नाहीत.';

  @override
  String get onbUnderageSupportTitle => 'बोलण्यासाठी कोणीतरी, कधीही';

  @override
  String get onbUnderageSupportBody =>
      'मन जड वाटत असेल, तर मोफत आणि गोपनीय आधार आत्ता उपलब्ध आहे.';

  @override
  String get onbGetHelp => 'मदत घ्या';

  @override
  String get onbUnderageBackToStart => 'सुरुवातीला परत';

  @override
  String get onbUnderageWrongAnswer => 'मी चुकीचे उत्तर निवडले';

  @override
  String get onbLanguageEye => 'भाषा';

  @override
  String get onbLanguageTitle => 'कोणती भाषा तुम्हाला सर्वात सहज वाटते?';

  @override
  String get onbLanguageBody => 'तुम्ही हे सेटिंग्जमध्ये कधीही बदलू शकता.';

  @override
  String get onbAccessTitle => 'सोय आणि ॲक्सेसिबिलिटी';

  @override
  String get onbAccessBody => 'हे आत्ता सेट करा किंवा कधीही सेटिंग्जमध्ये.';

  @override
  String get onbAccessLargerText => 'मोठा मजकूर';

  @override
  String get onbAccessLargerTextBody => 'संपूर्ण ॲपमध्ये मोठी अक्षरे';

  @override
  String get onbAccessReduceMotion => 'हालचाल कमी करा';

  @override
  String get onbAccessReduceMotionBody => 'कमी ॲनिमेशन्ससह शांत स्क्रीन्स';

  @override
  String get onbAccessCaptions => 'कॅप्शन्स आणि ट्रान्सक्रिप्ट्स';

  @override
  String get onbAccessCaptionsBody =>
      'प्रत्येक ऑडिओ आणि व्हिडिओ सत्रावर दाखवले जातात';

  @override
  String get onbIntroEye => 'हे कसे चालते';

  @override
  String get onbIntroTitle => 'Mettafy तुमच्यासोबत काय करू शकते';

  @override
  String get onbIntroBody =>
      'चार प्रकारचा आधार, एकत्र किंवा एका वेळी एक वापरा.';

  @override
  String get onbIntroUnderstandTitle => 'तुम्ही कुठे आहात ते समजून घ्या';

  @override
  String get onbIntroUnderstandBody =>
      'छोट्या स्वास्थ्य तपासण्या ज्या तुम्हाला एक चित्र देतात, कधीही निदान नाही.';

  @override
  String get onbIntroPractiseTitle => 'रोज थोडा सराव करा';

  @override
  String get onbIntroPractiseBody =>
      'तुमच्या दिवसाला साजेसे योग, श्वसन, ध्यान आणि झोपेसाठी मदत.';

  @override
  String get onbIntroThinkTitle => 'मोठ्याने विचार करा';

  @override
  String get onbIntroThinkBody =>
      'कोणत्याही वेळी मोकळेपणाने बोलण्यासाठी एक AI साथी.';

  @override
  String get onbIntroPersonTitle => 'व्यक्तीपर्यंत पोहोचा';

  @override
  String get onbIntroPersonBody =>
      'तुम्हाला व्यक्तीकडून काळजी हवी असेल तेव्हा मानसोपचारतज्ज्ञ, सायकॉलॉजिस्ट आणि समुपदेशक.';

  @override
  String get onbGoalsEye => 'तुमची उद्दिष्टे';

  @override
  String get onbGoalsTitle => 'तुम्हाला कशात वाढ हवी आहे?';

  @override
  String get onbGoalsBody =>
      'जितकी लागू होतात तितकी निवडा. यावरून तुमचा पहिला दिनक्रम ठरतो.';

  @override
  String get onbGoalSleep => 'चांगली झोप';

  @override
  String get onbGoalCalm => 'अधिक शांत वाटणे';

  @override
  String get onbGoalStress => 'तणाव हाताळणे';

  @override
  String get onbGoalMood => 'मूड सुधारणे';

  @override
  String get onbGoalFocus => 'चांगले लक्ष केंद्रित करणे';

  @override
  String get onbGoalHabit => 'रोजची सवय लावणे';

  @override
  String get onbConcernsEye => 'सध्या';

  @override
  String get onbConcernsTitle =>
      'अलीकडे काही गोष्ट तुमच्या मनावर भार टाकत आहे का?';

  @override
  String get onbConcernsBody => 'ऐच्छिक. लागू असलेले निवडा.';

  @override
  String get onbConcernsWhy =>
      'आम्ही का विचारतो: ही उत्तरे फक्त सूचना तुमच्यानुसार करण्यासाठी वापरली जातात. ती निदान नाहीत आणि तुम्ही निवडल्याशिवाय कधीही शेअर केली जात नाहीत.';

  @override
  String get onbConcernWindingDown => 'मन शांत होण्यात अडचण';

  @override
  String get onbConcernWorry => 'मनातून न जाणारी काळजी';

  @override
  String get onbConcernLowEnergy => 'कमी ऊर्जा किंवा उदास मूड';

  @override
  String get onbConcernLonely => 'एकटेपणा जाणवणे';

  @override
  String get onbConcernPressure => 'कामाचा किंवा अभ्यासाचा दबाव';

  @override
  String get onbDayEye => 'तुमचा दिवस';

  @override
  String get onbDayTitle => 'तुमचा नेहमीचा दिवस कसा असतो?';

  @override
  String get onbDayBody => 'म्हणजे सूचना तुमच्या सोयीच्या वेळी येतील.';

  @override
  String get onbDayDesk => 'बहुतेक डेस्कवर';

  @override
  String get onbDayOnFeet => 'दिवसभर बहुतेक उभे/फिरतीवर';

  @override
  String get onbDayShifts => 'शिफ्ट्स किंवा अनियमित वेळा';

  @override
  String get onbDayCaring => 'घरी इतरांची काळजी घेणे';

  @override
  String get onbDayStudying => 'अभ्यास';

  @override
  String get onbSleepEye => 'झोप';

  @override
  String get onbSleepTitle => 'या महिन्यात तुमची झोप कशी होती?';

  @override
  String get onbSleepBody => 'तुमच्याशी सर्वात जास्त जुळणारे एक निवडा.';

  @override
  String get onbSleepWhy =>
      'झोपेच्या उत्तरांमुळे आम्हाला तुमच्या झोपण्यापूर्वीच्या विश्रांतीची वेळ ठरवता येते. तुम्ही हे वगळून नंतर जोडू शकता.';

  @override
  String get onbSleepEasily => 'मला सहज झोप लागते';

  @override
  String get onbSleepSlow => 'मला झोप लागायला वेळ लागतो';

  @override
  String get onbSleepWakeNight => 'मला रात्री जाग येते';

  @override
  String get onbSleepWakeEarly => 'मला खूप लवकर जाग येते';

  @override
  String get onbSleepVaries => 'हे खूप बदलते';

  @override
  String get onbExperienceEye => 'अनुभव';

  @override
  String get onbExperienceTitle => 'तुम्ही योग किंवा ध्यान करून पाहिले आहे का?';

  @override
  String get onbExperienceBody =>
      'कोणतीही पातळी बरोबर किंवा चूक नाही. तुम्ही जिथे आहात तिथून आम्ही सुरुवात करू.';

  @override
  String get onbExperienceNew => 'दोन्ही नवीन आहेत';

  @override
  String get onbExperienceYoga => 'थोडा योग';

  @override
  String get onbExperienceMeditation => 'थोडे ध्यान';

  @override
  String get onbExperienceRegular => 'माझा नियमित सराव असतो';

  @override
  String get onbExperienceChair => 'मला बसून किंवा खुर्चीवरचा सराव आवडतो';

  @override
  String get onbExperienceChairNote => 'आम्ही आधी खुर्चीवरचे पर्याय देऊ';

  @override
  String get onbPrefsEye => 'आवडी';

  @override
  String get onbPrefsTitle => 'तुम्हाला काय करायला आवडेल?';

  @override
  String get onbPrefsBody =>
      'सुरुवातीला काही निवडा. तुमचा दिनक्रम यावर आधारित असेल.';

  @override
  String get onbPrefBreathing => 'श्वसनाचे व्यायाम';

  @override
  String get onbPrefMeditation => 'मार्गदर्शित ध्यान';

  @override
  String get onbPrefYoga => 'सौम्य योग';

  @override
  String get onbPrefSleepAudio => 'झोपेसाठी ऑडिओ';

  @override
  String get onbPrefJournalling => 'जर्नलिंग प्रॉम्प्ट्स';

  @override
  String get onbPrefWalks => 'छोटे फेरफटके';

  @override
  String get onbCheckEye => 'स्वास्थ्य तपासणी';

  @override
  String get onbAssessTitle => 'सुरुवात करण्यासाठी एक छोटी तपासणी';

  @override
  String get onbAssessBody =>
      'सोळा प्रश्न, सुमारे पाच मिनिटे. यातून तुम्हाला पहिले चित्र मिळते आणि तुमचा प्लॅन तुमच्यानुसार होतो.';

  @override
  String get onbAssessCta => 'तपासणी सुरू करा';

  @override
  String get onbAssessLater => 'हे नंतर करा';

  @override
  String get onbAssessScreeningTitle => 'स्क्रीनिंग, निदान नाही';

  @override
  String get onbAssessScreeningBody => 'फक्त पात्र तज्ज्ञच निदान करू शकतात.';

  @override
  String get onbAssessPauseTitle => 'हवे तेव्हा थांबा';

  @override
  String get onbAssessPauseBody =>
      'तुमची उत्तरे सेव्ह होतात आणि तुम्ही परत येऊ शकता.';

  @override
  String get onbAssessPrivateTitle => 'फक्त तुमच्यासाठी खाजगी';

  @override
  String get onbAssessPrivateBody =>
      'तुम्ही शेअर केल्याशिवाय तुमची उत्तरे कोणालाही दिसत नाहीत.';

  @override
  String get onbConsentEye => 'संमती आणि गोपनीयता';

  @override
  String get onbConsentTitle => 'तुमचा डेटा, तुमचे निर्णय';

  @override
  String get onbConsentBody =>
      'तपासणी चालण्यासाठी पहिले दोन आवश्यक आहेत. बाकी तुमच्यावर अवलंबून आहे.';

  @override
  String get onbConsentCta => 'मान्य करा आणि पुढे चला';

  @override
  String get onbConsentWhy =>
      'यापैकी कोणतेही तुम्ही सेटिंग्जमध्ये बदलू शकता आणि हवे तेव्हा तुमचा डेटा हटवू शकता.';

  @override
  String get onbConsentProcess =>
      'माझे निकाल दाखवण्यासाठी माझ्या उत्तरांवर प्रक्रिया करा';

  @override
  String get onbConsentProcessNote => 'स्वास्थ्य तपासणीसाठी आवश्यक';

  @override
  String get onbConsentPersonalise =>
      'सूचना माझ्यानुसार करण्यासाठी माझी उत्तरे वापरा';

  @override
  String get onbConsentPersonaliseNote => 'वैयक्तिकरणासाठी आवश्यक';

  @override
  String get onbConsentCompanion =>
      'AI साथीला माझ्या निकालांचा संदर्भ घेऊ द्या';

  @override
  String get onbConsentResearch =>
      'अनामिक डेटाद्वारे Mettafy सुधारण्यास मदत करा';

  @override
  String get onbConsentNeeded =>
      'स्वास्थ्य तपासणीसाठी पहिले दोन आवश्यक आहेत. तुम्ही तपासणीशिवायही पुढे जाऊ शकता.';

  @override
  String get onbContinueWithoutCheck => 'तपासणीशिवाय पुढे चला';

  @override
  String get onbMediaConsentTitle => 'व्हॉइस आणि व्हिडिओ चेक-इन';

  @override
  String get onbMediaConsentNote => 'ऐच्छिक · स्वतंत्रपणे विचारले जाते';

  @override
  String get onbMediaConsentBody =>
      'यामुळे तुम्हाला नंतर छोटी मार्गदर्शित रेकॉर्डिंग्ज करून पाहता येतात. तुम्ही सुरू करेपर्यंत काहीही रेकॉर्ड होत नाही, रेकॉर्डिंग नसल्यामुळे काहीही अडत नाही, आणि तुम्ही ही संमती सेटिंग्जमध्ये कधीही मागे घेऊ शकता.';

  @override
  String onbQuestionOf(int number, int total) {
    return 'प्रश्न $number / $total';
  }

  @override
  String get onbNextQuestion => 'पुढचा प्रश्न';

  @override
  String get onbPauseCheck => 'थांबवा आणि नंतर पूर्ण करा';

  @override
  String get onbSkipQuestion => 'हा प्रश्न वगळा';

  @override
  String get onbFinishCheck => 'तपासणी पूर्ण करा';

  @override
  String get onbCheckPausedToast =>
      'तुमची उत्तरे सेव्ह आहेत. \'मूल्यांकन\' मधून कधीही तपासणी पुढे सुरू करा.';

  @override
  String get onbAnalysingTitle => 'तुमची उत्तरे एकत्र करत आहोत';

  @override
  String get onbAnalysingBody =>
      'याला काही सेकंद लागतात. काहीही तुमच्या खात्याबाहेर जात नाही.';

  @override
  String get onbAnalysingCta => 'माझे सुरुवातीचे चित्र पाहा';

  @override
  String get onbAnalysingReadyLabel => 'तुमचे सुरुवातीचे चित्र तयार आहे';

  @override
  String get onbAnalysingWorking => 'काम सुरू आहे';

  @override
  String get onbAnalysingReady => 'तयार';

  @override
  String get onbProfileEye => 'तुमचे स्वास्थ्य प्रोफाइल';

  @override
  String get onbProfileTitle => 'तुमचे सुरुवातीचे चित्र';

  @override
  String get onbProfileBody =>
      'तुम्ही आज आम्हाला जे सांगितले त्यावर आधारित. हे स्क्रीनिंग आहे, निदान नाही.';

  @override
  String get onbProfileUnavailable =>
      'आत्ता तुमच्या तपासणीचा स्कोअर काढता आला नाही. \'मूल्यांकन\' मधून तुम्ही ती कधीही करू शकता.';

  @override
  String get onbRecsEye => 'तुमच्यासाठी सुचवलेले';

  @override
  String get onbRecsTitle => 'आम्ही सुचवतो तिथून सुरुवात करा';

  @override
  String get onbRecsBody =>
      'तुम्ही आम्हाला जे सांगितले त्यावरून तुमची रोजची योजना सुरू होते. त्यातील प्रत्येक सूचना ती तिथे का आहे ते सांगते.';

  @override
  String get onbRecsGoalBody =>
      'तुम्ही हे निवडले. तुमची रोजची योजना हे लक्षात घेते.';

  @override
  String get onbRecsNoGoals =>
      'तुम्ही कोणतेही ध्येय निवडले नाही, म्हणून तुमची योजना सौम्य मिश्रणाने सुरू होते. तरीही प्रत्येक सूचना ती तिथे का आहे ते सांगते.';

  @override
  String get onbRoutineEye => 'तुमचा पहिला दिनक्रम';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनिटांत बसणारा दिवस',
      one: '1 मिनिटात बसणारा दिवस',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => 'सध्या एक हलका दिवस';

  @override
  String get onbRoutineBody =>
      'कोणत्याही दिवशी काहीही बदला किंवा वगळा. हलका प्लॅन नेहमी एका टॅपवर आहे.';

  @override
  String onbRoutineSlotBody(int minutes) {
    return 'सुमारे $minutes मिनिटे';
  }

  @override
  String get onbRoutineCta => 'छान दिसते';

  @override
  String get onbRoutineEdit => 'दिनक्रम संपादित करा';

  @override
  String get onbRoutineEmpty =>
      'अजून काहीही नियोजित नाही. \'माझे स्वास्थ्य\' मधून हवे तेव्हा एखादी छोटी गोष्ट जोडा.';

  @override
  String get onbEditRoutineTitle => 'तुमचा पहिला दिनक्रम संपादित करा';

  @override
  String get onbEditRoutineBody =>
      'जे मदत करते ते ठेवा. नंतर कोणत्याही दिवशी काहीही बदलू किंवा वगळू शकता.';

  @override
  String get onbDoneEye => 'सर्व तयार';

  @override
  String get onbDoneTitleShort => 'तुम्ही तयार आहात';

  @override
  String onbDoneTitle(String name) {
    return 'तुम्ही तयार आहात, $name';
  }

  @override
  String get onbDoneBody =>
      'तुमचा दिनक्रम आजपासून सुरू होतो, आणि तुम्हाला बोलायचे असेल तेव्हा साथी इथे आहे.';

  @override
  String get onbGoHome => 'होमवर जा';

  @override
  String get onbChapterAccount => 'खाते';

  @override
  String get onbChapterAboutYou => 'तुमच्याबद्दल';

  @override
  String get onbChapterCheck => 'तपासणी';

  @override
  String get onbChapterPlan => 'तुमची योजना';

  @override
  String get setupCardTitle => 'Mettafy ला आपलेसे करा';

  @override
  String get setupCardBody =>
      'तीन छोटे भाग, जेणेकरून सूचना तुमच्यासाठी योग्य असतील. कोणत्याही क्रमाने, सोयीनुसार करा.';

  @override
  String get setupAboutTime => 'सुमारे 2 मिनिटे';

  @override
  String get setupCheckTime => 'सुमारे 5 मिनिटे';

  @override
  String get setupRoutineTime => 'सुमारे 1 मिनिट';

  @override
  String setupProgress(int done, int total) {
    return '$total पैकी $done पूर्ण';
  }

  @override
  String get setupNotNow => 'आता नाही';

  @override
  String get setupDoneTitle => 'सर्व तयार आहे';

  @override
  String get setupDoneBody =>
      'Mettafy आता तुम्ही सांगितल्याप्रमाणे आहे. सेटिंग्जमध्ये कधीही बदलू शकता.';

  @override
  String get setupGotIt => 'ठीक आहे';

  @override
  String get setupSaved => 'जतन केले. तुमच्या सूचना आता हे वापरतात.';

  @override
  String get profSlotMorning => 'सकाळ';

  @override
  String get profSlotMorningDetail => 'सौम्य स्ट्रेच आणि चेक-इन';

  @override
  String get profSlotMidday => 'मध्यान्ह';

  @override
  String get profSlotMiddayDetail => 'श्वासाने छोटा रीसेट';

  @override
  String get profSlotEvening => 'संध्याकाळ';

  @override
  String get profSlotEveningDetail => 'आजचा दिवस कसा होता?';

  @override
  String get profSlotWindDown => 'विश्रांती';

  @override
  String get profSlotWindDownDetail => 'झोपेसाठी बॉडी स्कॅन';

  @override
  String get profTopicAppointments => 'अपॉइंटमेंट रिमाइंडर्स';

  @override
  String get profTopicAppointmentsDetail => 'आदल्या दिवशी आणि 10 मिनिटे आधी';

  @override
  String get profTopicResults => 'निकाल तयार';

  @override
  String get profTopicResultsDetail =>
      'एखादी तपासणी किंवा अहवाल वाचण्यासाठी तयार झाल्यावर';

  @override
  String get profTopicInsights => 'साप्ताहिक आढावा';

  @override
  String get profTopicInsightsDetail =>
      'रविवारी संध्याकाळी, तुमच्या आठवड्यावर एक छोटी नजर';

  @override
  String get profTopicCompanion => 'साथीचे चेक-इन';

  @override
  String get profTopicCompanionDetail =>
      'संभाषण पुढे सुरू करण्यासाठी अधूनमधून आठवण';

  @override
  String get profConsentAccountTitle => 'माझे खाते चालवा';

  @override
  String get profConsentAccountBody =>
      'Mettafy माझ्यासाठी काम करावे म्हणून माझे प्रोफाइल, चेक-इन आणि निकाल साठवा.';

  @override
  String get profConsentPersonalisationTitle => 'सूचना माझ्यानुसार करा';

  @override
  String get profConsentPersonalisationBody =>
      'दिनक्रम, सूचना आणि ट्रेंड्स ठरवण्यासाठी माझी उत्तरे आणि ॲक्टिव्हिटी वापरा.';

  @override
  String get profConsentClinicalTitle => 'माझ्या तज्ज्ञांसोबत शेअर करा';

  @override
  String profConsentClinicalBody(String pro) {
    return 'मी निवडलेले निकाल आणि सारांश $pro यांना पाहू द्या, फक्त बुक केलेल्या सल्ला सत्रांसाठी.';
  }

  @override
  String get profConsentAiTitle => 'AI प्रक्रिया';

  @override
  String get profConsentAiBody =>
      'मला उत्तर देण्यासाठी AI साथीला माझे निकाल आणि चेक-इन वाचू द्या. AI साथी क्लिनिशियन नाही.';

  @override
  String get profConsentAudioTitle => 'आवाजाचे रेकॉर्डिंग';

  @override
  String get profConsentAudioBody =>
      'व्हॉइस चेक-इनसाठी माझा आवाज रेकॉर्ड करा. मी निवडल्याशिवाय ठेवले जात नाही, आणि ठेवल्यास 7 दिवसांनंतर हटवले जाते.';

  @override
  String get profConsentVideoTitle => 'व्हिडिओ रेकॉर्डिंग';

  @override
  String get profConsentVideoBody =>
      'चेक-इनसाठी व्हिडिओ रेकॉर्ड करा. फक्त त्या सत्रासाठी वापरला जातो, भावना ओळखण्यासाठी कधीही विश्लेषण नाही.';

  @override
  String get profConsentRemindersTitle => 'रिमाइंडर्स';

  @override
  String get profConsentRemindersBody =>
      'माझ्या दिनक्रमासाठी आणि अपॉइंटमेंट्ससाठी मला सौम्य रिमाइंडर्स पाठवा.';

  @override
  String get profConsentImprovementTitle => 'Mettafy सुधारण्यास मदत करा';

  @override
  String get profConsentImprovementBody =>
      'संशोधनासाठी आणि प्रॉडक्ट सुधारण्यासाठी ओळख काढून टाकलेला, एकत्रित डेटा वापरा. माझ्या क्लिनिकल किंवा मीडिया डेटावर मॉडेल्सना प्रशिक्षण देण्यासाठी कधीही वापरला जात नाही.';

  @override
  String get profYourProfessional => 'तुमचे तज्ज्ञ';

  @override
  String get profViaOnboarding => 'सुरुवातीचे सेटअप';

  @override
  String get profViaSettings => 'सेटिंग्ज';

  @override
  String get profViaVoiceCheckIn => 'व्हॉइस चेक-इन';

  @override
  String get profViaBooking => 'बुकिंग';

  @override
  String get profViaCompanion => 'साथी';

  @override
  String get profRetRecordings => 'आवाज आणि व्हिडिओ रेकॉर्डिंग्ज';

  @override
  String get profRetRecordingsKept => 'तुम्ही निवडल्याशिवाय ठेवले जात नाही';

  @override
  String get profRetRecordingsDetail =>
      'तुम्ही रेकॉर्डिंग ठेवल्यास, ते 7 दिवसांनंतर हटवले जाते.';

  @override
  String get profRetConversations => 'साथीसोबतची संभाषणे';

  @override
  String get profRetConversationsKept => 'तुम्ही हटवेपर्यंत';

  @override
  String get profRetConversationsDetail => 'कधीही एक किंवा सर्व हटवा.';

  @override
  String get profRetCheckIns => 'चेक-इन आणि मूड';

  @override
  String get profRetWhileOpen => 'तुमचे खाते सुरू असेपर्यंत';

  @override
  String get profRetDeletedWithAccount => 'तुमच्या खात्यासोबत हटवले जाते.';

  @override
  String get profRetScreening => 'स्क्रीनिंग निकाल';

  @override
  String get profRetClinicalNotes => 'क्लिनिकल नोट्स';

  @override
  String get profRetClinicalNotesKept => 'कायद्याने आवश्यक तितका काळ';

  @override
  String get profRetClinicalNotesDetail =>
      'वैद्यकीय नोंदींच्या नियमांनुसार तुमच्या तज्ज्ञांनी लिहिलेल्या आणि त्यांच्याकडे ठेवलेल्या.';

  @override
  String get profSeeYou => 'तुम्ही';

  @override
  String get profSeeYouSees => 'तुमच्या खात्यातील सर्व काही.';

  @override
  String get profSeePro => 'तुमचे तज्ज्ञ';

  @override
  String get profSeeProSees =>
      'बुक केलेल्या सल्ला सत्रासाठी तुम्ही शेअर केलेलेच. तुम्ही शेअर करणे थांबवल्यावर ॲक्सेस संपतो.';

  @override
  String get profSeeProNever =>
      'साथीसोबतची तुमची संभाषणे, तुम्ही सारांश शेअर केल्याशिवाय.';

  @override
  String get profSeeAi => 'AI साथी';

  @override
  String get profSeeAiSees =>
      'AI प्रक्रिया सुरू असताना, तुमचे निकाल आणि चेक-इन.';

  @override
  String get profSeeAiNever =>
      'क्लिनिकल नोट्स. शेअर केलेला केअर प्लॅन त्याला वाचता येतो, पण कधीही बदलता येत नाही.';

  @override
  String get profSeeAdmins => 'Mettafy ॲडमिनिस्ट्रेटर्स';

  @override
  String get profSeeAdminsSees =>
      'प्रशासनासाठी, खात्याची स्थिती आणि सुरक्षा घटना.';

  @override
  String get profSeeAdminsNever =>
      'कोणत्याही नोंद, निकाल किंवा संभाषणाचा मजकूर.';

  @override
  String get profSeeOthers => 'नियोक्ते आणि इतर';

  @override
  String get profSeeOthersSees => 'तुमच्याबद्दल काहीही नाही.';

  @override
  String get profSeeOthersNever => 'कोणताही वैयक्तिक डेटा, कधीही.';

  @override
  String get profGrantNothing => 'सध्या काहीही नाही';

  @override
  String get profGrantCatScreening => 'स्क्रीनिंग निकाल';

  @override
  String get profGrantCatTrends => 'ट्रेंड्स';

  @override
  String get profGrantCatAiSummaries => 'AI सारांश';

  @override
  String get profGrantCatCheckIns => 'चेक-इन';

  @override
  String get profGoalSleep => 'चांगली झोप';

  @override
  String get profGoalCalm => 'अधिक शांत वाटणे';

  @override
  String get profGoalStress => 'तणाव हाताळणे';

  @override
  String get profGoalMood => 'मूड सुधारणे';

  @override
  String get profGoalFocus => 'चांगले लक्ष केंद्रित करणे';

  @override
  String get profGoalHabit => 'रोजची सवय लावणे';

  @override
  String get profDeviceBrowser => 'हा ब्राउझर';

  @override
  String get profDevicePhone => 'हा फोन';

  @override
  String get profDeviceIos => 'हा iPhone किंवा iPad';

  @override
  String get profDeviceWindows => 'हा Windows कॉम्प्युटर';

  @override
  String get profDeviceMac => 'हा Mac';

  @override
  String get profDeviceOther => 'हे डिव्हाइस';

  @override
  String get profDeviceActiveNow => 'आत्ता सक्रिय';

  @override
  String get profTopicAll => 'सर्व';

  @override
  String get profTopicSleep => 'झोप';

  @override
  String get profTopicStress => 'तणाव';

  @override
  String get profTopicMood => 'मूड';

  @override
  String get profTopicCare => 'मदत मिळवणे';

  @override
  String get profTopicPrivacy => 'गोपनीयता';

  @override
  String get profGuideSleepTitle => 'मन शांत व्हायला वेळ का लागतो';

  @override
  String get profGuideSleepSummary =>
      'झोपण्यापूर्वीच्या तासात काय होते, आणि त्याला मदत करण्याचे तीन छोटे मार्ग.';

  @override
  String get profGuideSleepBody1 =>
      'तुम्ही झोपायला जाण्याच्या खूप आधीपासून तुमचे शरीर झोपेची तयारी सुरू करते. प्रखर स्क्रीन्स, कामाचे मेसेजेस आणि धावपळीचे विचार ही प्रक्रिया पुढे ढकलू शकतात.';

  @override
  String get profGuideSleepBody2 =>
      'विश्रांतीची एक ठरावीक वेळ ठेवा, त्यानंतर दिवे मंद करा, आणि अंथरुणात गेल्यावर छोटा बॉडी स्कॅन करा.';

  @override
  String get profGuideSleepBody3 =>
      'झोपेच्या अडचणी अनेक आठवडे टिकल्यास किंवा तुमच्या दिवसांवर परिणाम करत असल्यास, तज्ज्ञांशी बोला.';

  @override
  String get profGuideStressTitle => 'तणाव: तो काय आहे आणि काय मदत करते';

  @override
  String get profGuideStressSummary =>
      'तणाव ही सामान्य प्रतिक्रिया आहे. तो लवकर कसा ओळखायचा आणि कमी कसा करायचा ते इथे आहे.';

  @override
  String get profGuideStressBody1 =>
      'थोड्या काळाचा तणाव आपल्याला कृती करायला मदत करतो. तो सतत सुरू राहिला, तर झोप, मूड आणि लक्ष यांवर परिणाम होऊ शकतो.';

  @override
  String get profGuideStressBody2 =>
      'जास्त वेळ श्वास सोडत संथ श्वसन, छोटा फेरफटका किंवा तुम्हाला काय वाटते त्याला नाव देणे, यांमुळे तो काही मिनिटांत कमी होऊ शकतो.';

  @override
  String get profGuideLowTitle => 'उदास दिवस आणि त्यांना कसे सामोरे जावे';

  @override
  String get profGuideLowSummary =>
      'सगळे जड वाटते अशा दिवसांसाठी छोट्या पायऱ्या.';

  @override
  String get profGuideLowBody1 =>
      'उदास दिवशी, छोटे ध्येय ठेवा: एक ग्लास पाणी, मित्राला एक मेसेज, बाहेर पाच मिनिटे.';

  @override
  String get profGuideLowBody2 =>
      'दोन आठवडे किंवा त्याहून जास्त काळ बहुतेक दिवस उदास मूड राहिल्यास, तज्ज्ञ मदत करू शकतात.';

  @override
  String get profGuideChooseTitle => 'तज्ज्ञ निवडणे';

  @override
  String get profGuideChooseSummary =>
      'मानसोपचारतज्ज्ञ, सायकॉलॉजिस्ट की समुपदेशक? प्रत्येकजण काय करतात आणि कसे निवडावे.';

  @override
  String get profGuideChooseBody1 =>
      'मानसोपचारतज्ज्ञ हे वैद्यकीय डॉक्टर असतात जे निदान करू शकतात आणि औषधे लिहून देऊ शकतात. सायकॉलॉजिस्ट आणि समुपदेशक संवादातून थेरपी देतात.';

  @override
  String get profGuideChooseBody2 =>
      'तुम्ही भाषा, दिवसाची वेळ आणि पद्धतीनुसार फिल्टर करू शकता, आणि कधीही तज्ज्ञ बदलू शकता.';

  @override
  String get profGuideScreeningTitle => 'स्क्रीनिंग निकालाचा अर्थ काय';

  @override
  String get profGuideScreeningSummary =>
      'स्क्रीनिंगचा निकाल हा संभाषणाची सुरुवात आहे, निदान नाही.';

  @override
  String get profGuideScreeningBody1 =>
      'प्रश्नावल्या लक्ष देण्यासारख्या बाबी दाखवतात. फक्त पात्र तज्ज्ञच निदान करू शकतात.';

  @override
  String get profGuideScreeningBody2 =>
      'निकाल तटस्थ मर्यादांमध्ये दाखवले जातात आणि ते कोणी पाहायचे ते तुम्ही ठरवता.';

  @override
  String get profGuideDataTitle => 'तुमचा डेटा, तुमची निवड';

  @override
  String get profGuideDataSummary =>
      'Mettafy काय ठेवते, किती काळ, आणि ते तुमच्यासोबत कसे घेऊन जायचे.';

  @override
  String get profGuideDataBody1 =>
      'तुमच्या डेटाच्या प्रत्येक वापरासाठी स्वतंत्र संमती असते, आणि तुम्ही कोणतीही ऐच्छिक संमती बंद करू शकता.';

  @override
  String get profGuideDataBody2 =>
      'सेटिंग्ज, गोपनीयता आणि डेटा मध्ये प्रत एक्सपोर्ट करा किंवा हटवण्याची विनंती करा.';

  @override
  String get profFaqTherapyQ => 'Mettafy थेरपीची जागा घेते का?';

  @override
  String get profFaqTherapyA =>
      'नाही. Mettafy तुमच्या रोजच्या स्वास्थ्याला आधार देते आणि तुम्हाला पात्र तज्ज्ञांपर्यंत पोहोचायला मदत करते. ते निदान किंवा उपचार करत नाही.';

  @override
  String get profFaqClinicianQ => 'AI साथी क्लिनिशियन आहे का?';

  @override
  String get profFaqClinicianA =>
      'नाही. साथी म्हणजे एक AI आहे. त्याच्या मदतीने तुम्ही विचार करू शकता आणि ॲक्टिव्हिटीज शोधू शकता, आणि एखाद्या व्यक्तीशी बोलणे उपयोगी ठरेल तेव्हा तुम्हाला लोकांपर्यंत पोहोचण्याचा मार्ग दाखवला जाईल.';

  @override
  String get profFaqWatchQ => 'माझ्या संभाषणांवर कोणी लक्ष ठेवते का?';

  @override
  String get profFaqWatchA =>
      'तुमच्या संभाषणांवर कोणीही थेट लक्ष ठेवत नाही. Mettafy ही आपत्कालीन सेवा नाही. तुम्हाला तातडीची मदत हवी असल्यास, \'आत्ता मदत\' वापरा.';

  @override
  String get profFaqResultsQ => 'माझे निकाल कोण पाहू शकते?';

  @override
  String get profFaqResultsA =>
      'फक्त तुम्ही, जोपर्यंत तुम्ही बुक केलेल्या सल्ला सत्रासाठी ते तज्ज्ञांसोबत शेअर करायचे निवडत नाही. तुम्ही कधीही शेअर करणे थांबवू शकता.';

  @override
  String get profFaqCrisisQ => 'संकटकालीन मदत Pro चा भाग आहे का?';

  @override
  String get profFaqCrisisA =>
      'नाही. \'आत्ता मदत\', क्रायसिस लाइन्स आणि ग्राउंडिंग व्यायाम प्रत्येकासाठी नेहमी मोफत आहेत.';

  @override
  String get profFaqDeleteQ => 'मी माझा डेटा कसा हटवू?';

  @override
  String get profFaqDeleteA =>
      'सेटिंग्ज, गोपनीयता आणि डेटा मध्ये जा. रेकॉर्डिंग्ज, संभाषणे आणि निकाल प्रत्येकी एका पायरीत हटवता येतात, किंवा तुम्ही तुमचे संपूर्ण खाते हटवू शकता.';

  @override
  String get profProfileTitle => 'प्रोफाइल';

  @override
  String get profSettingsTitle => 'सेटिंग्ज';

  @override
  String get profDisclaimer =>
      'Mettafy स्वास्थ्याला आधार देते. ते निदान करत नाही.';

  @override
  String get profResourcesTitle => 'संसाधने';

  @override
  String get profResourcesSubtitle =>
      'मार्गदर्शक, उत्तरे आणि कॉल करण्यासाठी लोक.';

  @override
  String get profGuidesHeader => 'मार्गदर्शक';

  @override
  String get profCommonQuestions => 'नेहमीचे प्रश्न';

  @override
  String profAccountCardLabel(String name) {
    return 'खाते, $name';
  }

  @override
  String get profGroupAccount => 'खाते';

  @override
  String get profPlanProSubtitle => 'Mettafy Pro. \'आत्ता मदत\' नेहमी मोफत';

  @override
  String get profPlanFreeSubtitle => 'मोफत प्लॅन. \'आत्ता मदत\' नेहमी मोफत';

  @override
  String get profGroupPrivacy => 'गोपनीयता';

  @override
  String get profGroupPreferences => 'प्राधान्ये';

  @override
  String get profAppearance => 'दिसणे';

  @override
  String get profGroupSupport => 'सपोर्ट';

  @override
  String get profHelpNow => 'आत्ता मदत';

  @override
  String get profHelpNowSubtitle =>
      'क्रायसिस लाइन्स आणि ग्राउंडिंग. नेहमी मोफत.';

  @override
  String get profSecAccount => 'खाते';

  @override
  String get profSecAccountSub => 'नाव, ईमेल, साइन-इन आणि डिव्हाइसेस';

  @override
  String get profSecAccountIntro =>
      'तुमची ओळख पटवणारे तपशील, आणि साइन इन असलेली डिव्हाइसेस.';

  @override
  String get profSecNotifications => 'सूचना';

  @override
  String get profSecNotificationsSub => 'रिमाइंडर्स, शांत वेळ, सर्व थांबवा';

  @override
  String get profSecNotificationsIntro =>
      'Mettafy ने तुम्हाला केव्हा आठवण करून द्यावी ते निवडा. सूचना लॉक स्क्रीनवर कधीही निकाल, तज्ज्ञांची नावे किंवा संभाषणातील मजकूर दाखवत नाहीत.';

  @override
  String get profSecPrivacy => 'गोपनीयता आणि डेटा';

  @override
  String get profSecPrivacySub => 'ॲक्सेस, एक्सपोर्ट, हटवणे आणि साठवणूक';

  @override
  String get profSecPrivacyIntro =>
      'तुमचा डेटा तुमच्या मालकीचा आहे. काय ठेवले आहे ते पाहा, त्याची प्रत घ्या, किंवा ते हटवायला सांगा.';

  @override
  String get profSecConsents => 'संमती';

  @override
  String get profSecConsentsSub =>
      'तुम्ही कशाला, केव्हा संमती दिली, आणि ती कशी बदलायची';

  @override
  String get profSecConsentsIntro =>
      'तुमच्या डेटाच्या प्रत्येक वापरासाठी स्वतंत्र संमती असते. ऐच्छिक संमती कधीही बंद करता येतात, आणि प्रत्येक बदलाची नोंद होते.';

  @override
  String get profSecAccessibility => 'ॲक्सेसिबिलिटी';

  @override
  String get profSecAccessibilitySub =>
      'मजकुराचा आकार, हालचाल, कॅप्शन्स, कॉन्ट्रास्ट';

  @override
  String get profSecAccessibilityIntro =>
      'Mettafy वाचायला, ऐकायला आणि वापरायला सोपे करा. तुमच्या डिव्हाइसची सेटिंग्जही नेहमी पाळली जातात.';

  @override
  String get profSecSubscription => 'सबस्क्रिप्शन';

  @override
  String get profSecSubscriptionSub => 'तुमचा प्लॅन. \'आत्ता मदत\' नेहमी मोफत';

  @override
  String get profSecSubscriptionIntro =>
      'तुम्हाला साजेसा प्लॅन निवडा. सुरक्षेसाठीचा आधार कधीही कोणत्याही प्लॅनचा भाग नसतो.';

  @override
  String get profSecLanguage => 'भाषा';

  @override
  String get profSecLanguageSub => 'Mettafy ज्या भाषेत बोलते';

  @override
  String get profSecLanguageIntro =>
      'अजून भाषांतर न झालेला मजकूर इंग्रजीत दाखवला जातो.';

  @override
  String get profSecAppearance => 'दिसणे';

  @override
  String get profSecAppearanceSub =>
      'लाइट, डार्क किंवा तुमच्या डिव्हाइसप्रमाणे';

  @override
  String get profSecAppearanceIntro =>
      'डार्क ही पूर्ण थीम आहे, फक्त रंग उलटे केलेले नाहीत.';

  @override
  String get profSecHelp => 'मदत आणि कायदेशीर';

  @override
  String get profSecHelpSub => 'सपोर्ट, अटी आणि गोपनीयता सूचना';

  @override
  String get profSecHelpIntro =>
      'उत्तरे, बोलण्यासाठी लोक, आणि Mettafy चे नियमन करणारे दस्तऐवज.';

  @override
  String get profSaveIdle => 'तुमच्या खात्यात, प्रत्येक डिव्हाइसवर सेव्ह.';

  @override
  String get profSaveSaving => 'सेव्ह होत आहे…';

  @override
  String get profSaveSaved => 'तुमच्या खात्यात सेव्ह झाले.';

  @override
  String get profSaveFailed =>
      'अजून तुमच्या खात्यात सेव्ह झाले नाही. या डिव्हाइसवर ते लागू आहे; तुम्ही परत ऑनलाइन आल्यावर पुन्हा बदला.';

  @override
  String get profSearchGuides => 'मार्गदर्शक शोधा';

  @override
  String get profA11yTextSize => 'मजकुराचा आकार';

  @override
  String profPercent(int percent) {
    return '$percent%';
  }

  @override
  String profPercentSpoken(int percent) {
    return '$percent टक्के';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent%. तुमच्या डिव्हाइसचा मजकूर आकार यात जोडला जातो.';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent% · डिफॉल्ट. तुमच्या डिव्हाइसचा मजकूर आकार यात जोडला जातो.';
  }

  @override
  String get profA11yMotion => 'हालचाल';

  @override
  String get profA11yReduceMotion => 'हालचाल कमी करा';

  @override
  String get profA11yReduceMotionSystem =>
      'तुमच्या डिव्हाइस सेटिंग्जमध्ये सुरू आहे, त्यामुळे Mettafy आधीच स्थिर राहते.';

  @override
  String get profA11yReduceMotionBody =>
      'सतत चालणारी ॲनिमेशन्स थांबवते आणि स्लाइड्सऐवजी सौम्य फेड वापरते.';

  @override
  String get profA11yBreathCount => 'स्क्रीनवर श्वास मोजा';

  @override
  String get profA11yBreathCountBody => 'श्वसन वर्तुळासोबत दिसणारी मोजणी.';

  @override
  String get profA11yHearing => 'ऐकणे';

  @override
  String get profA11yCaptions => 'कॅप्शन्स डिफॉल्टने सुरू';

  @override
  String get profA11yCaptionsBody =>
      'प्रत्येक व्हिडिओ सत्र आणि सल्ला सत्राच्या रेकॉर्डिंगसाठी.';

  @override
  String get profA11yTranscripts => 'ट्रान्सक्रिप्ट्स दाखवा';

  @override
  String get profA11yTranscriptsBody =>
      'प्रत्येक ऑडिओ सत्राखाली वाचता येईल असे ट्रान्सक्रिप्ट.';

  @override
  String get profA11ySeeing => 'पाहणे आणि स्पर्श';

  @override
  String get profA11yContrast => 'हाय कॉन्ट्रास्ट';

  @override
  String get profA11yContrastBody =>
      'अधिक ठळक कडा आणि मजकूर. फक्त रंगावरून कधीही अर्थ सांगितला जात नाही.';

  @override
  String get profA11yHaptics => 'हॅप्टिक्स';

  @override
  String get profA11yHapticsBody =>
      'श्वसनाच्या सूचनांसाठी आणि पुष्टीसाठी सौम्य व्हायब्रेशन.';

  @override
  String get profA11yScreenReaders =>
      'Mettafy TalkBack, VoiceOver आणि कीबोर्ड नेव्हिगेशनसोबत चालते. प्रत्येक कंट्रोलला लेबल आणि दिसणारी फोकस रिंग आहे.';

  @override
  String profA11yPreviewLabel(int percent) {
    return '$percent टक्क्यांवर प्रिव्ह्यू';
  }

  @override
  String get profA11yPreview => 'प्रिव्ह्यू';

  @override
  String get profA11yPreviewTitle => 'अधिक स्थिर संध्याकाळ';

  @override
  String get profA11yPreviewBody =>
      'मागच्या 7 दिवसांपैकी 5 दिवस तुम्ही चेक-इन केले, आणि दिवसाअखेरीस शांत व्हायला आता कमी वेळ लागत आहे.';

  @override
  String get profErrorGeneric => 'काहीतरी चूक झाली. पुन्हा प्रयत्न करा.';

  @override
  String get profYourDetails => 'तुमचे तपशील';

  @override
  String get profChangePassword => 'पासवर्ड बदला';

  @override
  String get profTwoStepSetupTitle => 'दोन-टप्प्यांची पडताळणी सेट करा';

  @override
  String get profNameRequired => 'आम्ही तुम्हाला काय म्हणावे ते सांगा';

  @override
  String get profDetailsSaved => 'तपशील सेव्ह झाले';

  @override
  String get profCallYouLabel => 'आम्ही तुम्हाला काय म्हणावे?';

  @override
  String get profFullName => 'पूर्ण नाव';

  @override
  String get profFullNameHelper =>
      'तुम्ही बुक करत असलेल्या तज्ज्ञांना दाखवले जाते.';

  @override
  String get profChangeEmailNote =>
      'तुमचा ईमेल बदलण्यासाठी, सपोर्टशी संपर्क साधा.';

  @override
  String get profSave => 'सेव्ह करा';

  @override
  String get profCurrentPasswordRequired => 'तुमचा सध्याचा पासवर्ड टाका';

  @override
  String get profPasswordRule =>
      'किमान 12 अक्षरे. एखादा छोटा वाक्प्रचार चांगला चालतो.';

  @override
  String get profPasswordsDiffer => 'दोन्ही नवीन पासवर्ड वेगवेगळे आहेत';

  @override
  String get profPasswordChanged => 'पासवर्ड बदलला';

  @override
  String get profCurrentPassword => 'सध्याचा पासवर्ड';

  @override
  String get profNewPassword => 'नवीन पासवर्ड';

  @override
  String get profNewPasswordAgain => 'नवीन पासवर्ड पुन्हा';

  @override
  String get profCodeRequired => '6-अंकी कोड टाका';

  @override
  String get profTwoStepOn => 'दोन-टप्प्यांची पडताळणी सुरू आहे';

  @override
  String get profTwoStepLoadError => 'सेटअप सुरू करता आला नाही';

  @override
  String get profTwoStepStep1 =>
      '1. ऑथेंटिकेटर ॲपमध्ये (उदा. Google Authenticator किंवा Microsoft Authenticator), खाते जोडा आणि सेटअप की टाकण्याचा पर्याय निवडा.';

  @override
  String get profSetupKeyCaption => 'सेटअप की · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return 'सेटअप की $key';
  }

  @override
  String get profCopySetupKey => 'सेटअप की कॉपी करा';

  @override
  String get profKeyCopied => 'की कॉपी झाली';

  @override
  String get profTwoStepTimeBased =>
      'विचारल्यास \"time based\" निवडा. ही की खाजगी ठेवा.';

  @override
  String get profTwoStepStep2 => '2. ॲप दाखवत असलेला 6-अंकी कोड टाका.';

  @override
  String get profCode => 'कोड';

  @override
  String get profChecking => 'तपासत आहोत…';

  @override
  String get profTurnOn => 'सुरू करा';

  @override
  String get profConsentsLoadError => 'तुमच्या संमती लोड करता आल्या नाहीत';

  @override
  String get profCheckConnection =>
      'तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get profConsentsIntro =>
      'संमती बंद केल्यावर तो वापर आतापासून थांबतो. आधीच साठवलेले हटवले जात नाही; ते तुम्ही गोपनीयता आणि डेटा मध्ये करू शकता.';

  @override
  String get profAuditTrail => 'ऑडिट नोंद';

  @override
  String get profAuditTrailBody => 'तुम्ही केलेली प्रत्येक निवड, नवीनतम आधी.';

  @override
  String get profShowFewer => 'कमी दाखवा';

  @override
  String profShowAllChanges(int count) {
    return 'सर्व $count बदल दाखवा';
  }

  @override
  String get profConsentOffPersonalisation =>
      'सूचना आणि दिनक्रम तुमच्यानुसार बदलणे थांबेल, आणि ट्रेंड्स अपडेट होणे थांबेल. तुमचा दिनक्रम आहे तसाच राहील.';

  @override
  String profConsentOffClinical(String pro) {
    return 'तुम्ही शेअर केलेले काहीही $pro यांना आता दिसणार नाही. तुमची अपॉइंटमेंट बुक राहील.';
  }

  @override
  String get profConsentOffAi =>
      'साथी तुमचे निकाल आणि चेक-इन वाचणे थांबवेल. तरीही साथीशी सर्वसाधारण विषयांवर बोलता येईल.';

  @override
  String get profConsentOffAudio =>
      'व्हॉइस चेक-इन उपलब्ध नसतील. तुम्ही नेहमी टाइप करू शकता.';

  @override
  String get profConsentOffVideo =>
      'व्हिडिओ चेक-इन उपलब्ध नसतील. बाकी काहीही बदलत नाही.';

  @override
  String get profConsentOffReminders =>
      'Mettafy तुम्हाला रिमाइंडर्स पाठवणे थांबवेल. बुकिंगच्या पुष्टी अजूनही ईमेलने येतील.';

  @override
  String get profConsentOffImprovement =>
      'ओळख काढून टाकलेला तुमचा डेटा आता संशोधनासाठी किंवा Mettafy सुधारण्यासाठी वापरला जाणार नाही.';

  @override
  String profConsentTurnOffTitle(String consent) {
    return '$consent बंद करायचे?';
  }

  @override
  String get profTurnOff => 'बंद करा';

  @override
  String get profKeepOn => 'सुरू ठेवा';

  @override
  String profConsentTurnedOnToast(String consent) {
    return '$consent सुरू केले. तुमच्या ऑडिट नोंदीत नोंदवले.';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return '$consent बंद केले. तुमच्या ऑडिट नोंदीत नोंदवले.';
  }

  @override
  String get profRequired => 'आवश्यक';

  @override
  String get profStatusOn => 'सुरू';

  @override
  String get profStatusOff => 'बंद';

  @override
  String profStatusOnSince(String stamp, String via) {
    return '$stamp पासून सुरू · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return '$stamp पासून बंद · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return '$consent चा इतिहास लपवा';
  }

  @override
  String profShowHistoryOf(String consent) {
    return '$consent चा इतिहास दाखवा';
  }

  @override
  String get profHistory => 'इतिहास';

  @override
  String get profConsentRequiredNote =>
      'तुमचे खाते असेपर्यंत आवश्यक. ती मागे घेण्यासाठी, गोपनीयता आणि डेटा मध्ये तुमचे खाते हटवा.';

  @override
  String get profTurnedOn => 'सुरू केले';

  @override
  String get profTurnedOff => 'बंद केले';

  @override
  String profConsentTurnedOn(String consent) {
    return '$consent सुरू केले';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return '$consent बंद केले';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => 'सर्व रिमाइंडर्स थांबवा';

  @override
  String get profPauseAllOn =>
      'तुम्ही पुन्हा सुरू करेपर्यंत थांबवले. बुकिंगच्या पुष्टी अजूनही ईमेलने येतात.';

  @override
  String get profPauseAllOff =>
      'प्रत्येक आठवणीपासून थोडी सुटी घ्या. काहीही हरवत नाही.';

  @override
  String get profRoutineReminders => 'दिनक्रम रिमाइंडर्स';

  @override
  String get profRoutineRemindersBody =>
      'दिवसाच्या प्रत्येक भागासाठी एक सौम्य आठवण.';

  @override
  String profSlotReminder(String slot) {
    return '$slot रिमाइंडर';
  }

  @override
  String get profOtherNotifications => 'इतर सूचना';

  @override
  String get profQuietHours => 'शांत वेळ';

  @override
  String get profQuietHoursBody => 'या वेळांदरम्यान कोणतेही रिमाइंडर्स नाहीत.';

  @override
  String get profQuietFrom => 'पासून';

  @override
  String get profQuietStart => 'शांत वेळ सुरू';

  @override
  String get profQuietUntil => 'पर्यंत';

  @override
  String get profQuietEnd => 'शांत वेळ संपते';

  @override
  String get profLockScreenNote =>
      'सूचना लॉक स्क्रीनवर कधीही निकाल, तज्ज्ञांची नावे किंवा संभाषणातील मजकूर दाखवत नाहीत.';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return '$slot रिमाइंडरची वेळ, $time. बदला';
  }

  @override
  String get profOwnDataTitle => 'तुमचा डेटा तुमच्या मालकीचा आहे';

  @override
  String get profOwnDataBody =>
      'बुक केलेल्या सल्ला सत्रासाठी तुम्ही शेअर केल्यावरच तज्ज्ञांना तुमचे निकाल दिसतात, आणि तुम्ही शेअर करणे थांबवल्यावर त्यांचा ॲक्सेस जातो.';

  @override
  String get profRequestsLoadError =>
      'तुमच्या डेटा विनंत्या लोड करता आल्या नाहीत';

  @override
  String get profYourData => 'तुमचा डेटा';

  @override
  String get profSeeWhatWeHold => 'आमच्याकडे काय आहे ते पाहा';

  @override
  String get profSeeWhatWeHoldSub => 'तुमच्या खात्यातील प्रत्येक प्रकारचा डेटा';

  @override
  String get profManageConsents => 'संमती व्यवस्थापित करा';

  @override
  String get profManageConsentsSub =>
      'तुमच्या डेटाचा प्रत्येक वापर सुरू किंवा बंद करा';

  @override
  String get profDeleteOneStep => 'एका पायरीत हटवा';

  @override
  String get profDeleteOneStepBody =>
      'यापैकी प्रत्येक लगेच, या डिव्हाइसवरून आणि आमच्या सर्व्हर्सवरून हटवले जाते.';

  @override
  String get profKeptRecordings => 'ठेवलेली रेकॉर्डिंग्ज';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary. चेक-इनचे सारांश राहतात';
  }

  @override
  String get profEverySavedConversation => 'प्रत्येक सेव्ह केलेले संभाषण';

  @override
  String get profEveryResult => 'प्रत्येक निकाल';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary. शेअर केलेल्या प्रतीही मागे घेतल्या जातात';
  }

  @override
  String get profDeletionRequested => 'हटवण्याची विनंती केली';

  @override
  String get profDeleteAccountData => 'माझे खाते आणि डेटा हटवा';

  @override
  String profCancelBefore(String date) {
    return '$date पूर्वी कधीही रद्द करा';
  }

  @override
  String get profDeleteAccountDataSub =>
      'तुम्ही विनंती केल्यानंतर 30 दिवसांनी पूर्ण होते, तुम्ही रद्द न केल्यास';

  @override
  String get profDeleteConfirmTitle => 'तुमचे खाते आणि डेटा हटवायचा?';

  @override
  String get profDeleteConfirmBody =>
      'आजपासून 30 दिवसांनी आम्ही तुमचे खाते हटवू. तोपर्यंत तुम्ही साइन इन करून ते रद्द करू शकता. त्यानंतर तुमचा डेटा Mettafy मधून सुरक्षित संग्रहात जाईल: त्याच ईमेल आणि पासवर्डने साइन इन करून तो परत आणा, किंवा तो कायमचा मिटवण्यास आम्हाला सांगा.';

  @override
  String get profRequestDeletion => 'हटवण्याची विनंती करा';

  @override
  String get profKeepMyAccount => 'माझे खाते ठेवा';

  @override
  String get profDeletionRequestedToast =>
      'हटवण्याची विनंती केली. रद्द करण्यासाठी 30 दिवसांत साइन इन करा.';

  @override
  String get profWhatWeHold => 'आमच्याकडे काय आहे';

  @override
  String get profLoadErrorThis => 'हे लोड करता आले नाही';

  @override
  String get profWhatWeHoldNote =>
      'मजकूर पाहण्यासाठी प्रत एक्सपोर्ट करा. यातील काहीही AI मॉडेल्सना प्रशिक्षण देण्यासाठी वापरले जात नाही.';

  @override
  String get profYourExport => 'तुमचा एक्सपोर्ट';

  @override
  String profExportCopied(int kb) {
    return 'तुमच्या डेटाची प्रत (JSON, $kb KB) तुमच्या क्लिपबोर्डवर आहे. ती ठेवण्यासाठी एखाद्या फाइलमध्ये पेस्ट करा.';
  }

  @override
  String get profNotIncludedYet => 'अजून समाविष्ट नाही';

  @override
  String get profDone => 'झाले';

  @override
  String get profExportCopy => 'प्रत एक्सपोर्ट करा';

  @override
  String get profExportCopySub => 'तुमच्या खात्यातील सर्व काही असलेली फाइल';

  @override
  String get profExportRequested => 'एक्सपोर्टची विनंती केली';

  @override
  String get profExportPreparing => 'तुमचा एक्सपोर्ट तयार होत आहे';

  @override
  String profExportPreparingSub(String date) {
    return '$date रोजी विनंती केली. तयार आहे का ते तपासण्यासाठी टॅप करा.';
  }

  @override
  String get profCancel => 'रद्द करा';

  @override
  String get profCancelExport => 'एक्सपोर्ट रद्द करा';

  @override
  String get profExportCancelled => 'एक्सपोर्ट रद्द केला';

  @override
  String get profExportReady => 'तुमचा एक्सपोर्ट तयार आहे';

  @override
  String get profExportAvailable7 => '7 दिवसांसाठी उपलब्ध';

  @override
  String profExportAvailableUntil(String date) {
    return '$date पर्यंत उपलब्ध';
  }

  @override
  String get profRemove => 'काढा';

  @override
  String get profRemoveExport => 'हा एक्सपोर्ट काढा';

  @override
  String get profExportRemoved => 'एक्सपोर्ट काढला';

  @override
  String get profDownload => 'डाउनलोड करा';

  @override
  String profDeleteWhatTitle(String what) {
    return '$what हटवायचे?';
  }

  @override
  String get profDeleteWhatBody =>
      'हे पूर्ववत करता येणार नाही. बाकी सर्व काही आहे तसेच राहील.';

  @override
  String get profDelete => 'हटवा';

  @override
  String profDeletedToast(String what) {
    return '$what हटवले';
  }

  @override
  String get profDeleting => 'हटवत आहोत…';

  @override
  String profDeleteWhatLabel(String what) {
    return '$what हटवा';
  }

  @override
  String get profDeletionCancelled =>
      'हटवणे रद्द केले. काहीही काढून टाकले नाही.';

  @override
  String profDeletionPendingTitle(String date) {
    return 'तुमचे खाते $date रोजी हटवले जाईल';
  }

  @override
  String get profDeletionPendingBody =>
      'तोपर्यंत सर्व काही नेहमीप्रमाणे चालते. तुमचा विचार बदलल्यास रद्द करा.';

  @override
  String get profCancelDeletion => 'हटवण्याची विनंती रद्द करा';

  @override
  String get profRetentionTitle => 'आम्ही गोष्टी किती काळ ठेवतो';

  @override
  String get profWhoSeesTitle => 'कोण काय पाहू शकते';

  @override
  String profSees(String what) {
    return 'पाहतात: $what';
  }

  @override
  String profNever(String what) {
    return 'कधीही नाही: $what';
  }

  @override
  String get profNoGrants =>
      'सध्या कोणतेही तज्ज्ञ तुमचे काहीही पाहू शकत नाहीत.';

  @override
  String get profGrantPaused =>
      'थांबवले. संमती मध्ये तज्ज्ञांसोबत शेअर करणे बंद आहे';

  @override
  String profGrantSees(String categories) {
    return '$categories पाहतात';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return '$categories पाहतात · $date पर्यंत';
  }

  @override
  String get profGrantsError =>
      'कोणाकडे ॲक्सेस आहे ते तपासता आले नाही. पुन्हा प्रयत्न करा';

  @override
  String get profFreePlan => 'मोफत प्लॅन';

  @override
  String profSince(String date) {
    return '$date पासून';
  }

  @override
  String get profEditProfile => 'प्रोफाइल संपादित करा';

  @override
  String get profPrivacyButton => 'गोपनीयता';

  @override
  String get profYourGoals => 'तुमची उद्दिष्टे';

  @override
  String get profEdit => 'संपादित करा';

  @override
  String get profGoalsBody => 'यांवरून तुमचा दिनक्रम आणि सूचना ठरतात.';

  @override
  String get profGoalsEmpty =>
      'कोणतेही उद्दिष्ट निवडलेले नाही. तुम्ही एखादे निवडेपर्यंत सूचना सर्वसाधारण राहतात.';

  @override
  String get profGoalsSheetTitle => 'तुम्हाला कशात वाढ हवी आहे?';

  @override
  String get profGoalsSheetBody =>
      'जितकी लागू होतात तितकी निवडा. यावरून तुमचा दिनक्रम ठरतो.';

  @override
  String get profYourCare => 'तुमची काळजी';

  @override
  String get profAppointments => 'अपॉइंटमेंट्स';

  @override
  String get profNothingBooked => 'काहीही बुक केलेले नाही';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day, $time, $name यांच्यासोबत';
  }

  @override
  String get profCarePlan => 'केअर प्लॅन';

  @override
  String get profCarePlanNone =>
      'सल्ला सत्रानंतर तुमचे तज्ज्ञ एक प्लॅन शेअर करू शकतात';

  @override
  String profSharedBy(String name) {
    return '$name यांनी शेअर केले';
  }

  @override
  String get profFindProfessional => 'तज्ज्ञ शोधा';

  @override
  String get profFindProfessionalSub =>
      'मानसोपचारतज्ज्ञ, सायकॉलॉजिस्ट आणि समुपदेशक';

  @override
  String get profMore => 'आणखी';

  @override
  String get profResourcesLinkSub => 'मार्गदर्शक, प्रश्न आणि क्रायसिस लाइन्स';

  @override
  String get profSettingsLinkSub => 'खाते, गोपनीयता, सूचना, ॲक्सेसिबिलिटी';

  @override
  String get profSignOut => 'साइन आउट';

  @override
  String get profSignOutTitle => 'Mettafy मधून साइन आउट करायचे?';

  @override
  String get profSignOutBody =>
      'सर्व काही तुमच्या खात्यात सेव्ह राहते. \'आत्ता मदत\' साइन इन न करताही चालते.';

  @override
  String get profNeedHelpNow => 'आत्ता मदत हवी आहे का?';

  @override
  String get profFreeOnEveryPlan => 'प्रत्येक प्लॅनवर, नेहमी मोफत.';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return '$name ला कॉल करा, $number';
  }

  @override
  String get profOpenHelpNow => '\'आत्ता मदत\' उघडा';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title. $minutes मिनिटांचे वाचन.';
  }

  @override
  String profMinRead(int minutes) {
    return '$minutes मिनिटांचे वाचन';
  }

  @override
  String get profNotMedicalAdvice => 'सर्वसाधारण माहिती, वैद्यकीय सल्ला नाही.';

  @override
  String get profClose => 'बंद करा';

  @override
  String get profNoGuidesTitle => 'याशी कोणतेही मार्गदर्शक जुळत नाहीत';

  @override
  String get profNoGuidesBody =>
      'वेगळा शब्द किंवा विषय वापरून पाहा. \'आत्ता मदत\' नेहमी एका टॅपवर आहे.';

  @override
  String get profClearSearch => 'शोध काढा';

  @override
  String get profCancelProTitle => 'Mettafy Pro रद्द करायचे?';

  @override
  String get profCancelProNoRenew => 'तुमचा प्लॅन रिन्यू होणार नाही.';

  @override
  String profCancelProBody(String date) {
    return 'Pro $date पर्यंत सुरू राहील, त्यानंतर तुमचे खाते मोफत प्लॅनवर जाईल. काहीही हटवले जात नाही, आणि संकटकालीन मदत मोफतच राहते.';
  }

  @override
  String get profKeepPro => 'Pro ठेवा';

  @override
  String get profCancelPro => 'Pro रद्द करा';

  @override
  String get profProCancelled => 'Pro रद्द केले';

  @override
  String profProCancelledUntil(String date) {
    return 'Pro रद्द केले. ते $date पर्यंत सुरू राहील.';
  }

  @override
  String get profCrisisFreeTitle => 'संकटकालीन मदत नेहमी मोफत असते';

  @override
  String get profCrisisFreeBody =>
      '\'आत्ता मदत\', क्रायसिस लाइन्स आणि ग्राउंडिंग व्यायामांसाठी कधीही सबस्क्रिप्शनची गरज नसते, कोणत्याही प्लॅनवर, साइन इन केलेले असो वा नसो. चेक-इन, तुमच्या अपॉइंटमेंट्स आणि तुमचा डेटा एक्सपोर्ट करणे किंवा हटवणेही कधीही Pro मागे बंद नसते.';

  @override
  String profYearlySave(int percent) {
    return 'वार्षिक · $percent% वाचवा';
  }

  @override
  String get profYearly => 'वार्षिक';

  @override
  String get profMonthly => 'मासिक';

  @override
  String get profPlanFree => 'मोफत';

  @override
  String get profPerAlways => 'नेहमी';

  @override
  String get profPerYear => 'दरवर्षी';

  @override
  String get profPerMonth => 'दरमहा';

  @override
  String profAboutPerMonth(String amount) {
    return 'दरमहा सुमारे $amount';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return 'मासिकच्या तुलनेत तुम्ही $amount वाचवता';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return '12 × $monthly च्या तुलनेत तुम्ही $amount वाचवता';
  }

  @override
  String get profPrepaidNote => 'प्रीपेड: हे आपोआप रिन्यू होत नाही.';

  @override
  String get profPaymentsUnavailable => 'पेमेंट्स सध्या उपलब्ध नाहीत.';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months महिने जोडा',
      one: '1 महिना जोडा',
    );
    return '$_temp0';
  }

  @override
  String get profGetProYearly => 'वार्षिक Pro घ्या';

  @override
  String get profGetProMonthly => 'मासिक Pro घ्या';

  @override
  String get profConsultSeparate => 'सल्ला सत्रे वेगळी आहेत';

  @override
  String profConsultSubPro(String percent) {
    return 'प्रत्येक बुकिंगसाठी वेगळे पेमेंट. Pro मुळे $percent% सूट मिळते; तज्ज्ञांना तरीही त्यांचे पूर्ण शुल्क मिळते.';
  }

  @override
  String profConsultSubFree(String percent) {
    return 'कोणत्याही प्लॅनवर, प्रत्येक बुकिंगसाठी वेगळे पेमेंट. Pro मुळे $percent% सूट मिळते.';
  }

  @override
  String profEndsRenewYearly(String date) {
    return '$date रोजी संपतो · वार्षिक रिन्यू करा';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return '$date रोजी संपतो · मासिक रिन्यू करा';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return 'तुम्ही निवडल्याप्रमाणे तुमचा प्लॅन $date रोजी संपतो.';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months महिने',
      one: '1 महिना',
    );
    return 'रिन्यू केल्यावर $date पासून $_temp0 जोडले जातात आणि सल्ला सत्रांवर $percent% सूट कायम राहते. कोणत्याही प्रकारे तुम्ही सेव्ह केलेले काहीही हरवत नाही.';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return 'वार्षिक रिन्यू करा · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return 'मासिक रिन्यू करा · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return 'रद्द केले. Pro $date पर्यंत सुरू राहील, त्यानंतर तुमचे खाते मोफत प्लॅनवर जाईल.';
  }

  @override
  String profPaidUntilYearly(String date) {
    return '$date पर्यंत भरलेले (वार्षिक प्लॅन). हे आपोआप रिन्यू होत नाही; हवे तेव्हा वेळ जोडा.';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return '$date पर्यंत भरलेले (मासिक प्लॅन). हे आपोआप रिन्यू होत नाही; हवे तेव्हा वेळ जोडा.';
  }

  @override
  String get profBillingHistory => 'बिलिंग इतिहास';

  @override
  String get profNoPayments =>
      'अजून कोणतेही पेमेंट नाही. Pro आणि सल्ला सत्रांच्या पावत्या इथे दिसतात.';

  @override
  String profReceipt(String id) {
    return 'पावती $id';
  }

  @override
  String get profDemoNoMoney => 'डेमो, पैसे गेलेले नाहीत';

  @override
  String get profStatusPaid => 'भरलेले';

  @override
  String get profStatusRefunded => 'परत केलेले';

  @override
  String get profStatusFailed => 'अयशस्वी';

  @override
  String get profStatusPending => 'पुष्टी होत आहे';

  @override
  String get profYourPlan => 'तुमचा प्लॅन';

  @override
  String get profMoreSupport => 'आणखी आधार';

  @override
  String get profProfileWebSubtitle =>
      'तुमचे तपशील, तुमची उद्दिष्टे आणि तुमच्या काळजीशी संबंधित सर्व काही.';

  @override
  String get profResourcesWebSubtitle =>
      'क्लिनिशियन्सनी तपासलेले मार्गदर्शक, नेहमीच्या प्रश्नांची उत्तरे, आणि कॉल करण्यासाठी लोक.';

  @override
  String get profHelpNowAlwaysFree => '\'आत्ता मदत\', नेहमी मोफत';

  @override
  String get profSettingsWebSubtitle =>
      'तुमचे खाते, तुमची गोपनीयता, आणि Mettafy तुमच्यासाठी कसे काम करते.';

  @override
  String get profDetailName => 'नाव';

  @override
  String get profDetailEmail => 'ईमेल';

  @override
  String get profDetailPhone => 'फोन';

  @override
  String get profDetailAge => 'वय';

  @override
  String get profNotAdded => 'जोडलेले नाही';

  @override
  String get profAgeConfirmed =>
      'प्रौढ, 18 किंवा त्याहून जास्त (पुष्टी केलेले)';

  @override
  String get profAgeNotConfirmed => 'पुष्टी केलेले नाही';

  @override
  String get profMemberSince => 'सदस्य असल्यापासून';

  @override
  String get profSignInSecurity => 'साइन-इन आणि सुरक्षा';

  @override
  String get profTwoStep => 'दोन-टप्प्यांची पडताळणी';

  @override
  String get profTwoStepOnBody =>
      'सुरू. तुम्ही साइन इन करताना आम्ही तुमच्या ऑथेंटिकेटर ॲपमधील कोड विचारतो.';

  @override
  String get profTwoStepOffBody =>
      'साइन इन करताना ऑथेंटिकेटर ॲपमधील कोड विचारा.';

  @override
  String get profTwoStepOffToast =>
      'दोन-टप्प्यांची पडताळणी बंद करण्यासाठी, सपोर्टशी संपर्क साधा. यामुळे तुमचे खाते अधिक सुरक्षित राहते.';

  @override
  String get profAppLock => 'निष्क्रियतेनंतर लॉक करा';

  @override
  String get profAppLockBody =>
      '5 मिनिटे दूर राहिल्यानंतर तुमचे फिंगरप्रिंट किंवा PIN विचारा.';

  @override
  String get profBlurPreview => 'ॲप स्विचरमध्ये लपवा';

  @override
  String get profBlurPreviewBody => 'ॲप्स बदलताना Mettafy धूसर करा.';

  @override
  String get profSignedInDevices => 'साइन इन असलेली डिव्हाइसेस';

  @override
  String get profThisDevice => 'हे डिव्हाइस';

  @override
  String get profDeleteAccount => 'खाते हटवा';

  @override
  String get profDeleteAccountSub => 'तुमचे खाते आणि डेटा हटवण्याची विनंती करा';

  @override
  String get profThemeLight => 'लाइट';

  @override
  String get profThemeLightBody => 'उजळ पृष्ठभाग, दिवसासाठी';

  @override
  String get profThemeDark => 'डार्क';

  @override
  String get profThemeDarkBody =>
      'टप्प्याटप्प्याचे गडद पृष्ठभाग, रात्री डोळ्यांना सोपे';

  @override
  String get profThemeMatchDevice => 'माझ्या डिव्हाइसप्रमाणे';

  @override
  String get profThemeMatchDeviceBody =>
      'तुमच्या फोन किंवा कॉम्प्युटरच्या सेटिंगनुसार';

  @override
  String get profThemeSystem => 'सिस्टम';

  @override
  String profOpensHere(String what) {
    return '$what इथे उघडते';
  }

  @override
  String get profGuidesAndQuestions => 'मार्गदर्शक आणि प्रश्न';

  @override
  String get profGuidesAndQuestionsSub => 'लेख, उत्तरे आणि संकटकालीन संसाधने';

  @override
  String get profContactSupport => 'सपोर्टशी संपर्क साधा';

  @override
  String get profContactSupportSub =>
      'आम्ही सहसा एका कामकाजाच्या दिवसात उत्तर देतो';

  @override
  String get profReportProblem => 'समस्या कळवा';

  @override
  String get profLegal => 'कायदेशीर';

  @override
  String get profTerms => 'वापराच्या अटी';

  @override
  String get profPrivacyNotice => 'गोपनीयता सूचना';

  @override
  String get profClinicalSafety => 'क्लिनिकल सुरक्षा निवेदन';

  @override
  String get profLicences => 'ओपन-सोर्स परवाने';

  @override
  String profVersion(String version) {
    return 'आवृत्ती $version';
  }

  @override
  String get safetyEmergencyServicesName => 'आपत्कालीन सेवा';

  @override
  String get safetyEmergencyServicesDetail =>
      'तुम्ही आत्ता धोक्यात असाल, किंवा स्वतःला इजा करण्याच्या विचारांवर कृती करू शकाल असे वाटत असेल तर.';

  @override
  String get safetyCrisisLineDetail =>
      'प्रशिक्षित समुपदेशकांकडून मोफत, गोपनीय आधार, भारत सरकारद्वारे चालवली जाणारी सेवा. तुमच्या स्वतःच्या भाषेत बोला.';

  @override
  String safetyCallNumber(String number) {
    return '$number वर कॉल करा';
  }

  @override
  String get safetyTrustedMessage =>
      'मला आत्ता ठीक वाटत नाहीये आणि कोणीतरी सोबत असावे असे वाटते. तू मला फोन करू शकशील का किंवा येऊ शकशील का?';

  @override
  String get safetyCrisisTitle => 'तुम्ही एकटे नाही आहात';

  @override
  String get safetyCrisisIntro =>
      'आत्ता सगळे खूप जास्त वाटत असेल, तर एखाद्या व्यक्तीशी संपर्क साधा. तुम्हाला योग्य शब्दांची गरज नाही, आणि सगळे काही समजावून सांगावे लागणार नाही.';

  @override
  String get safetyCrisisHeader => 'आत्ता मदत';

  @override
  String get safetyCrisisClose => 'आत्ता मदत बंद करा';

  @override
  String safetyNumberSemantics(String digits) {
    return 'नंबर $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action, $name';
  }

  @override
  String get safetyTrustedTitle => 'तुमचा विश्वास असलेल्या व्यक्तीशी बोला';

  @override
  String get safetyTrustedBody =>
      'मित्र-मैत्रीण, कुटुंबातील कोणी, शेजारी किंवा सहकारी. त्यांना तुम्हाला फोन करायला किंवा काही वेळ तुमच्यासोबत राहायला सांगा.';

  @override
  String get safetyTrustedEyebrow => 'तुम्ही हे पाठवू शकता';

  @override
  String safetyQuoted(String text) {
    return '“$text”';
  }

  @override
  String get safetyTrustedCopy => 'हा मेसेज कॉपी करा';

  @override
  String get safetyTrustedCopied =>
      'मेसेज कॉपी झाला. कोणत्याही चॅटमध्ये पेस्ट करा.';

  @override
  String get safetyGroundTitle => 'क्षणभर स्वतःला स्थिर करा';

  @override
  String get safetyGroundBody =>
      'तुम्हाला दिसणाऱ्या पाच गोष्टी, ऐकू येणाऱ्या चार, स्पर्श करता येणाऱ्या तीन. 3 मिनिटे, डोळे उघडे ठेवून.';

  @override
  String get safetyGroundSemantics =>
      'क्षणभर स्वतःला स्थिर करा. पंचेंद्रिये, 3 मिनिटे.';

  @override
  String get safetyNoteFree =>
      '\'आत्ता मदत\' प्रत्येकासाठी, प्रत्येक प्लॅनवर मोफत आहे. त्यासाठी कधीही सबस्क्रिप्शनची गरज नसते.';

  @override
  String get safetyNoteNotEmergency =>
      'Mettafy ही आपत्कालीन सेवा नाही आणि ते संभाषणांवर लक्ष ठेवत नाही. भारताबाहेर असल्यास, तुमच्या स्थानिक आपत्कालीन नंबरवर कॉल करा.';

  @override
  String get wellTagBeginner => 'नवशिक्यांसाठी';

  @override
  String get wellTagGentle => 'सौम्य';

  @override
  String get wellTagChair => 'खुर्चीवर';

  @override
  String get wellTagRestorative => 'पुनर्संचयित';

  @override
  String get wellTagMobility => 'लवचिकता';

  @override
  String get wellTagMorning => 'सकाळ';

  @override
  String get wellTagEvening => 'संध्याकाळ';

  @override
  String get wellCatYoga => 'योग';

  @override
  String get wellCatMeditation => 'ध्यान';

  @override
  String get wellCatBreathing => 'श्वसन';

  @override
  String wellStageOwnPace(String step) {
    return '$step. तुमच्या स्वतःच्या गतीने करा.';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return '$inhale से. आत · $exhale से. बाहेर';
  }

  @override
  String get wellNeedsYoga =>
      'एक मॅट किंवा मजबूत खुर्ची, आणि हात पसरता येतील इतकी जागा.';

  @override
  String get wellNeedsMeditation =>
      'आरामात बसता किंवा झोपता येईल अशी जागा. हेडफोन्स उपयोगी ठरतात.';

  @override
  String get wellNeedsBreathing =>
      'काहीही नाही. सोयीचे वाटेल तसे बसा किंवा उभे राहा.';

  @override
  String get wellNeedsReflection =>
      'लिहिण्यासाठी काहीतरी, किंवा फक्त तुमचे विचार.';

  @override
  String get wellNeedsOther =>
      'विशेष काहीही नाही. तुमच्या जागेनुसार आणि ऊर्जेनुसार बदल करा.';

  @override
  String get wellSafetyYoga =>
      'आरामदायक वाटेल इतकीच हालचाल करा. काही दुखत असल्यास, हलके करा किंवा ते आसन वगळा.';

  @override
  String get wellSafetyBreathing =>
      'श्वास सौम्य ठेवा आणि कधीही रोखून धरू नका. चक्कर, डोके हलके किंवा जास्त चिंता वाटल्यास, थांबा आणि नेहमीसारखा श्वास घ्या.';

  @override
  String get wellSafetyMeditation =>
      'तुम्ही डोळे उघडे ठेवू शकता, हालचाल करू शकता, किंवा कधीही थांबू शकता. आत लक्ष केंद्रित करणे अस्वस्थ वाटल्यास, डोळे उघडे ठेवण्याचा पर्याय वापरून पाहा.';

  @override
  String get wellSafetySleep =>
      'झोपेची अडचण आठवडेभर टिकल्यास किंवा तुमच्या दिवसांवर परिणाम करत असल्यास, तज्ज्ञांशी बोलणे योग्य ठरेल.';

  @override
  String get wellSafetyOther =>
      'आज तुमचे शरीर आणि ऊर्जा जितके परवानगी देतात त्यानुसार सर्व काही बदला.';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf हा सराव सर्वसाधारण स्वास्थ्याला आधार देतो आणि तो उपचार नाही.';
  }

  @override
  String get wellPracticeFallback => 'सराव';

  @override
  String get wellOfflineNotSaved =>
      'तुम्ही ऑफलाइन आहात. तो बदल सेव्ह झाला नाही.';

  @override
  String get wellDurationAny => 'कितीही वेळ';

  @override
  String get wellDurationShort => '5 मिनिटांपेक्षा कमी';

  @override
  String get wellDurationMedium => '5 ते 15 मिनिटे';

  @override
  String get wellDurationLong => '15 मिनिटांपेक्षा जास्त';

  @override
  String get wellFormatAny => 'कोणतेही स्वरूप';

  @override
  String get wellFormatVideo => 'व्हिडिओ';

  @override
  String get wellFormatAudio => 'ऑडिओ';

  @override
  String get wellFormatGuided => 'मार्गदर्शित';

  @override
  String get wellFormatRead => 'वाचण्यासाठी';

  @override
  String get wellFeedbackHelpful => 'उपयोगी';

  @override
  String get wellFeedbackNotHelpful => 'उपयोगी नाही';

  @override
  String get wellFeedbackUncomfortable => 'अस्वस्थ करणारे';

  @override
  String get wellFeedbackWorse => 'यामुळे मला आणखी वाईट वाटले';

  @override
  String get wellSleepRestless => 'अस्वस्थ';

  @override
  String get wellSleepOkay => 'ठीक';

  @override
  String get wellSleepRested => 'ताजेतवाने';

  @override
  String get wellBreathingTitle => 'श्वसन';

  @override
  String get wellForSleep => 'झोपेसाठी';

  @override
  String get wellDayFeelsHeavy => 'दिवस जड वाटतो तेव्हा';

  @override
  String get wellDayFeelsHeavySub =>
      'तणावासाठी छोटी साधने, बहुतेक डोळे उघडे ठेवून.';

  @override
  String get wellSleepStressTitle => 'झोप आणि तणाव';

  @override
  String get wellSleepSettings => 'झोपेची सेटिंग्ज';

  @override
  String get wellBack => 'मागे';

  @override
  String get wellOtherWays => 'सरावाचे इतर मार्ग';

  @override
  String get wellPreferDifferent => 'काहीतरी वेगळे हवे आहे?';

  @override
  String get wellNotToday => 'आज नको?';

  @override
  String get wellStartSession => 'सत्र सुरू करा';

  @override
  String get wellExploreTitle => 'एक्सप्लोर';

  @override
  String get wellSavedSessions => 'सेव्ह केलेली सत्रे';

  @override
  String get wellSearchHint => 'योग, श्वसन, झोप शोधा';

  @override
  String get wellSearching => 'शोधत आहोत…';

  @override
  String get wellNoSessionsFound => 'कोणतीही सत्रे सापडली नाहीत';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सत्रे',
      one: '1 सत्र',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return '“$query” शी काहीही जुळत नाही';
  }

  @override
  String get wellNothingMatchesBody =>
      'छोटा शब्द वापरून पाहा, किंवा श्रेणीनुसार लायब्ररी पाहा.';

  @override
  String get wellOpenLibrary => 'लायब्ररी उघडा';

  @override
  String get wellLoadPracticesFailed => 'सराव लोड करता आले नाहीत';

  @override
  String wellNothingTagged(String tag) {
    return 'सध्या “$tag” टॅग असलेले काहीही नाही';
  }

  @override
  String get wellNothingTaggedBody =>
      'दुसरा टॅग वापरून पाहा, किंवा संपूर्ण लायब्ररी पाहा.';

  @override
  String get wellBrowseLibrary => 'संपूर्ण लायब्ररी पाहा';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return 'आजचा दिनक्रम, $total पैकी $done पूर्ण';
  }

  @override
  String get wellTodaysRoutine => 'आजचा दिनक्रम';

  @override
  String wellDoneOf(int done, int total) {
    return '$total पैकी $done पूर्ण';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return '$total पैकी $done पूर्ण · सुमारे $minutes मिनिटे बाकी';
  }

  @override
  String get wellLibraryTitle => 'योग आणि ध्यान';

  @override
  String get wellSearchLibrary => 'लायब्ररीत शोधा';

  @override
  String get wellFilters => 'फिल्टर्स';

  @override
  String wellFiltersCount(int count) {
    return 'फिल्टर्स · $count';
  }

  @override
  String get wellChairFriendly => 'खुर्चीवर करता येणारे';

  @override
  String get wellEyesOpen => 'डोळे उघडे ठेवून';

  @override
  String get wellLoadLibraryFailed => 'लायब्ररी लोड करता आली नाही';

  @override
  String get wellEditRoutine => 'दिनक्रम संपादित करा';

  @override
  String get wellDone => 'झाले';

  @override
  String get wellEditRoutineIntro =>
      'दिवसाच्या प्रत्येक भागासाठी जे जमेल ते निवडा. एखादी वेळ रिकामी ठेवली तरी चालेल.';

  @override
  String get wellSaveRoutine => 'दिनक्रम सेव्ह करा';

  @override
  String get wellNothingPlanned => 'आज काहीही नियोजित नाही';

  @override
  String get wellNothingPlannedBody =>
      'मोकळा दिवसही चालेल. हवे असल्यास काहीतरी छोटे जोडा.';

  @override
  String get wellPlanSomething => 'काहीतरी नियोजन करा';

  @override
  String get wellNotTodaySwapSkip => 'आज नको? बदला किंवा वगळा';

  @override
  String get wellMyWellness => 'माझे स्वास्थ्य';

  @override
  String get wellBreathingSubtitle =>
      'छोटी, सौम्य लय जी तुम्ही कधीही बदलू शकता. काहीही रोखून धरायचे नाही, काहीही अचूक करायचे नाही.';

  @override
  String get wellExercises => 'व्यायाम';

  @override
  String get wellSleepStressSubtitle =>
      'झोपण्यापूर्वी स्थिर विश्रांती, तुमच्या आठवड्यावर एक नजर, आणि जड क्षणांसाठी छोटी साधने.';

  @override
  String get wellWindDownTime => 'विश्रांतीची वेळ';

  @override
  String get wellExploreWebSubtitle =>
      'आजचा तुमचा प्लॅन, आणि हवे तेव्हा एक्सप्लोर करण्यासाठी सराव.';

  @override
  String get wellSaved => 'सेव्ह केलेले';

  @override
  String get wellExploreByNeed => 'तुमच्या गरजेनुसार एक्सप्लोर करा';

  @override
  String get wellSessions => 'सत्रे';

  @override
  String get wellSeeAll => 'सर्व पाहा';

  @override
  String get wellTodaysPlan => 'आजचा प्लॅन';

  @override
  String get wellOpenRoutine => 'दिनक्रम उघडा';

  @override
  String get wellNothingPlannedShort =>
      'आज काहीही नियोजित नाही. मोकळा दिवसही चालेल.';

  @override
  String get wellForThisEvening => 'आजच्या संध्याकाळसाठी';

  @override
  String get wellGentleClose => 'दिवसाचा सौम्य शेवट करण्याचा एक मार्ग.';

  @override
  String get wellStart => 'सुरू करा';

  @override
  String wellStartNamed(String title) {
    return '$title सुरू करा';
  }

  @override
  String get wellDetails => 'तपशील';

  @override
  String wellDetailsFor(String title) {
    return '$title चा तपशील';
  }

  @override
  String get wellClear => 'काढा';

  @override
  String get wellLibrary => 'लायब्ररी';

  @override
  String get wellLibrarySubtitle =>
      'डिफॉल्टने नवशिक्यांसाठी सोपे, सर्वत्र खुर्चीवरचे आणि डोळे उघडे ठेवून करण्याचे पर्याय.';

  @override
  String get wellEditEachPart => 'दिवसाचा प्रत्येक भाग संपादित करा';

  @override
  String get wellYourDay => 'तुमचा दिवस';

  @override
  String get wellDailyRoutine => 'दैनंदिन दिनक्रम';

  @override
  String get wellDailyRoutineSubtitle =>
      'आजसाठी एक छोटा प्लॅन, तुमचा वेळ आणि ऊर्जा लक्षात घेऊन तयार केलेला. काहीही बदला किंवा वगळा.';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return '$minutes मिनिटे';
  }

  @override
  String get wellYouWillNeed => 'तुम्हाला लागेल';

  @override
  String get wellThePoses => 'आसने';

  @override
  String get wellWhatHappens => 'काय होते';

  @override
  String get wellComfortSafety => 'सोय आणि सुरक्षा';

  @override
  String get wellRemoveFromSaved => 'सेव्ह केलेल्यांतून काढा';

  @override
  String get wellSaveForLater => 'नंतरसाठी सेव्ह करा';

  @override
  String get wellSavedForLater => 'नंतरसाठी सेव्ह केले';

  @override
  String get wellRemovedFromSaved => 'सेव्ह केलेल्यांतून काढले';

  @override
  String get wellLoadPracticeFailed => 'हा सराव लोड करता आला नाही';

  @override
  String get wellPracticeUnavailable => 'हा सराव उपलब्ध नाही';

  @override
  String get wellPracticeUnavailableBody =>
      'आढाव्यानंतर तो अपडेट केला किंवा काढून घेतला गेला असेल. लायब्ररीत अशीच सत्रे आहेत.';

  @override
  String get wellOneMinute => 'एक मिनिट';

  @override
  String get wellPauseAnywhere => 'कुठेही घेता येईल असा विराम';

  @override
  String get wellSixBreaths =>
      'सहा संथ श्वास. डोळे उघडे किंवा बंद, बसून किंवा उभे राहून.';

  @override
  String get wellStartOneMinuteReset => 'एक मिनिटाचा रीसेट सुरू करा';

  @override
  String wellBreathCardSemantic(String title, String pattern, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनिटे',
      one: '1 मिनिट',
    );
    return '$title, $pattern, $_temp0';
  }

  @override
  String wellPatternMinutes(String pattern, int minutes) {
    return '$pattern · $minutes मिनिटे';
  }

  @override
  String get wellGentleByDesign => 'सौम्य असण्यासाठीच बनवलेले';

  @override
  String get wellGentleByDesignBody =>
      'श्वास रोखून धरणे नाही आणि काहीही जोरात नाही. चक्कर, डोके हलके किंवा जास्त चिंता वाटल्यास, थांबा आणि नेहमीसारखा श्वास घ्या.';

  @override
  String get wellPreferNotBreath => 'श्वासावर लक्ष केंद्रित करायचे नाही?';

  @override
  String get wellPreferNotBreathBody =>
      'हे सामान्य आहे. इंद्रियांद्वारे ग्राउंडिंग केल्याने लक्ष शरीराबाहेर राहते.';

  @override
  String get wellAll => 'सर्व';

  @override
  String get wellLength => 'कालावधी';

  @override
  String get wellFormat => 'स्वरूप';

  @override
  String get wellComfort => 'सोय';

  @override
  String get wellChairFriendlyDesc =>
      'प्रत्येक हालचालीचा बसून करण्याचा पर्याय आहे.';

  @override
  String get wellEyesOpenDesc =>
      'कुठेही डोळे बंद करायला किंवा आत लक्ष वळवायला सांगितले जात नाही.';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सत्रे दाखवा',
      one: '1 सत्र दाखवा',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => 'त्या फिल्टर्सशी काहीही जुळत नाही';

  @override
  String get wellNoFilterMatchesBody =>
      'कमी फिल्टर्स किंवा वेगळा शब्द वापरून पाहा. बहुतेक सत्रांसाठी खुर्चीवरचे आणि डोळे उघडे ठेवून करण्याचे पर्याय आहेत.';

  @override
  String get wellClearFilters => 'फिल्टर्स काढा';

  @override
  String get wellLoading => 'लोड होत आहे';

  @override
  String get wellOffline => 'तुम्ही ऑफलाइन आहात';

  @override
  String get wellLoadFailed => 'हे लोड करता आले नाही';

  @override
  String get wellCheckConnection =>
      'तुमचे कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get wellLoadRoutineFailed => 'आजचा दिनक्रम लोड करता आला नाही';

  @override
  String get wellMetaAudioTranscript => 'ट्रान्सक्रिप्टसह ऑडिओ';

  @override
  String get wellMetaChairOption => 'खुर्चीचा पर्याय';

  @override
  String get wellMetaEyesOpen => 'डोळे उघडे';

  @override
  String get wellFormatReadShort => 'वाचा';

  @override
  String get wellBadgeChairOption => 'खुर्चीचा पर्याय';

  @override
  String get wellBadgeEyesOpen => 'डोळे उघडे';

  @override
  String get wellBadgeEyesOpenOption => 'डोळे उघडे ठेवण्याचा पर्याय';

  @override
  String get wellBadgeCaptions => 'कॅप्शन्स';

  @override
  String get wellBadgeTranscript => 'ट्रान्सक्रिप्ट';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label. $caption';
  }

  @override
  String get wellTileYogaCaption => 'सौम्य हालचाल, खुर्चीचे पर्याय';

  @override
  String get wellTileMeditationCaption => 'सर्वत्र डोळे उघडे ठेवण्याचे पर्याय';

  @override
  String get wellTileBreathingCaption => 'सौम्य लय, श्वास रोखणे नाही';

  @override
  String get wellTileSleepCaption => 'विश्रांती आणि ग्राउंडिंग';

  @override
  String wellSuggestedBecause(String reason) {
    return 'सुचवण्याचे कारण: $reason';
  }

  @override
  String get wellFootnote =>
      'स्वास्थ्य सराव सर्वसाधारण स्वास्थ्याला आधार देतात. ते कोणत्याही आजारावर उपचार करत नाहीत किंवा तज्ज्ञांच्या उपचारांची जागा घेत नाहीत.';

  @override
  String get wellNothingSaved => 'अजून काहीही सेव्ह केलेले नाही';

  @override
  String get wellNothingSavedBody =>
      'कोणतेही सत्र इथे ठेवण्यासाठी त्यावरील बुकमार्कवर टॅप करा.';

  @override
  String get wellPause => 'थांबवा';

  @override
  String get wellPlay => 'प्ले करा';

  @override
  String wellTimeOf(String position, String total) {
    return '$total पैकी $position';
  }

  @override
  String get wellStopWhenever => 'तुम्हाला गरज वाटेल तेव्हा थांबा';

  @override
  String get wellUnsafeHelp =>
      'तुम्हाला असुरक्षित वाटत असेल किंवा भारावून गेल्यासारखे वाटत असेल, तर तुम्ही आत्ता मदत घेऊ शकता. ती नेहमी मोफत असते.';

  @override
  String get wellStopSession => 'सत्र थांबवा';

  @override
  String get wellGetHelpNow => 'आत्ता मदत घ्या';

  @override
  String get wellClose => 'बंद करा';

  @override
  String get wellOpenPracticeFailed => 'हा सराव उघडता आला नाही';

  @override
  String get wellLoadingPractice => 'सराव लोड होत आहे';

  @override
  String get wellAllDoneToday => 'आजसाठी सर्व पूर्ण';

  @override
  String wellMinLeftToday(int minutes) {
    return 'आज सुमारे $minutes मिनिटे बाकी';
  }

  @override
  String get wellNothingElsePlanned => 'आज आणखी काहीही नियोजित नाही';

  @override
  String get wellMinimumDay => 'किमान प्रयत्नाचा दिवस';

  @override
  String get wellMinimumDayDesc =>
      'एक छोटी ॲक्टिव्हिटी ठेवतो. तुमचा आठवडा अबाधित राहतो.';

  @override
  String get wellMinimumDayOn => 'आज फक्त एक छोटी ॲक्टिव्हिटी आहे';

  @override
  String get wellMinimumDayOff => 'तुमचा पूर्ण प्लॅन परत आला आहे';

  @override
  String get wellMetaAudio => 'ऑडिओ';

  @override
  String wellMarkDone(String title) {
    return 'पूर्ण म्हणून खूण करा: $title';
  }

  @override
  String wellMarkNotDone(String title) {
    return 'अपूर्ण म्हणून खूण करा: $title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title, $meta, आजसाठी वगळले';
  }

  @override
  String get wellSkippedTomorrowFresh => 'आजसाठी वगळले · उद्या नवी सुरुवात';

  @override
  String get wellUndo => 'पूर्ववत करा';

  @override
  String wellUndoSkip(String title) {
    return 'वगळणे पूर्ववत करा: $title';
  }

  @override
  String get wellReplaceOrSkip => 'बदला किंवा वगळा';

  @override
  String get wellSwapAudioOnly => 'फक्त ऑडिओ';

  @override
  String get wellSwapSimilar => 'असाच शांत करणारा परिणाम';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · $minutes मिनिटे. आज मन होत नाहीये?';
  }

  @override
  String wellSwapFor(String title) {
    return '$title ने बदला';
  }

  @override
  String wellSwappedFor(String title) {
    return '$title ने बदलले';
  }

  @override
  String get wellSkipForToday => 'आजसाठी वगळा';

  @override
  String get wellSkipForTodayDesc =>
      'तुटण्यासारखी कोणतीही मालिका नाही. उद्या नवी सुरुवात.';

  @override
  String get wellSkippedToast => 'आजसाठी वगळले. काहीही हरवलेले नाही.';

  @override
  String get wellEditWholeRoutine => 'संपूर्ण दिनक्रम संपादित करा';

  @override
  String wellChooseFor(String slot) {
    return '$slot साठी निवडा';
  }

  @override
  String get wellLoadOptionsFailed => 'पर्याय लोड करता आले नाहीत';

  @override
  String get wellNothingSuitsSlot => 'सध्या या वेळेसाठी काहीही योग्य नाही';

  @override
  String get wellLeavingFreeFine => 'रिकामे ठेवले तरी चालेल.';

  @override
  String wellLeaveSlotFree(String slot) {
    return '$slot रिकामी ठेवा';
  }

  @override
  String get wellSlotIntentMorning =>
      'सकाळ · 3 ते 10 मिनिटे. थोड्या हालचालीसह सहज जमणारी सुरुवात.';

  @override
  String get wellSlotIntentMidday =>
      'मध्यान्ह · 2 ते 5 मिनिटे. कामाच्या मध्ये बसणारा विराम.';

  @override
  String get wellSlotIntentAfternoon =>
      'दुपार · 5 ते 15 मिनिटे. काहीतरी सक्रिय किंवा अर्थपूर्ण.';

  @override
  String get wellSlotIntentEvening =>
      'संध्याकाळ · 5 ते 15 मिनिटे. दिवसातून बाहेर पडण्याचा सौम्य बदल.';

  @override
  String get wellSlotIntentBeforeSleep =>
      'झोपण्यापूर्वी · 3 ते 10 मिनिटे. झोपेची स्थिर वेळ राखण्यास मदत.';

  @override
  String wellAddSomethingFor(String slot) {
    return '$slot साठी काहीतरी जोडा';
  }

  @override
  String get wellFreeSlotFine => 'ऐच्छिक. रिकामी वेळ चालेल.';

  @override
  String get wellChange => 'बदला';

  @override
  String wellChangeSlotActivity(String slot) {
    return '$slot ची ॲक्टिव्हिटी बदला';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return '$slot मधून काढा';
  }

  @override
  String wellSlotNowFree(String slot) {
    return '$slot आता रिकामी आहे';
  }

  @override
  String get wellLighterDay => 'एक हलका दिवस';

  @override
  String get wellLighterDayBody =>
      'आजच्या प्लॅनचा उरलेला भाग विश्रांती घेत आहे, हरवलेला नाही. हवे तेव्हा हे बंद करा.';

  @override
  String get wellTodayDone => 'आजचे सगळे झाले';

  @override
  String get wellRestIsPlan => 'विश्रांती हादेखील प्लॅनचाच भाग आहे.';

  @override
  String get wellHowPlanned => 'आजचे नियोजन कसे केले';

  @override
  String get wellHowPlannedGoals =>
      'तुमच्या उद्दिष्टांवरून: अधिक स्थिर संध्याकाळ आणि रोजचा कमी तणाव.';

  @override
  String get wellHowPlannedTime =>
      'आठवड्याच्या दिवसांत तुमच्याकडे असल्याचे तुम्ही सांगितलेल्या वेळेनुसार.';

  @override
  String get wellHowPlannedRatings =>
      'तुम्ही उपयोगी म्हणून रेट केलेल्यांवर आधारित, आणि जे उपयोगी नव्हते ते कमी.';

  @override
  String get wellHowPlannedNoStreak =>
      'वगळल्याने तुमच्या विरोधात काहीही मोजले जात नाही. तुटण्यासारखी कोणतीही मालिका नाही.';

  @override
  String get wellTonight => 'आज रात्री';

  @override
  String get wellTonightWindDownOn => 'आज रात्री · विश्रांती सुरू';

  @override
  String get wellTakeItSlowly => 'सावकाश करा';

  @override
  String wellWindDownStartsAt(String time) {
    return 'विश्रांती $time वाजता सुरू होते';
  }

  @override
  String get wellWindDownOnBody =>
      'दिवे मंद, फोन शांत. तुम्ही तयार असाल तेव्हा बॉडी स्कॅन सुरू करा, किंवा फक्त विश्रांती घ्या.';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return 'सुमारे $minutes मिनिटे, $time वाजता दिवे बंद करून शेवट.';
  }

  @override
  String get wellBeginBodyScan => 'बॉडी स्कॅन सुरू करा';

  @override
  String get wellEndWindDown => 'विश्रांती संपवा';

  @override
  String get wellStartWindDownNow => 'आत्ता विश्रांती सुरू करा';

  @override
  String get wellWindDownChecklist => 'विश्रांतीची चेकलिस्ट';

  @override
  String get wellHowDidYouSleep => 'झोप कशी लागली?';

  @override
  String get wellLastNight => 'काल रात्री';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return '$hours ता $minutes मि';
  }

  @override
  String get wellLoadSleepWeekFailed =>
      'तुमच्या आठवड्याची झोप लोड करता आली नाही';

  @override
  String get wellRateFewNights =>
      'काही रात्रींना रेटिंग द्या आणि तुमचा आठवडा इथे दिसेल.';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return 'या आठवड्यातील झोप, रात्री $low ते $high दरम्यान';
  }

  @override
  String wellSleepAverage(String average) {
    return 'तुमच्या स्वतःच्या चेक-इनवरून, या आठवड्याची सरासरी $average.';
  }

  @override
  String get wellSteadyBedtimeFallback => 'झोपण्याची स्थिर वेळ का मदत करते';

  @override
  String wellMinRead(int minutes) {
    return '$minutes मिनिटांचे वाचन';
  }

  @override
  String get wellPoorSleepTitle => 'झोप सतत खराब होत असल्यास';

  @override
  String get wellPoorSleepBody =>
      'झोपेची अडचण आठवडेभर टिकल्यास किंवा तुमच्या दिवसांवर परिणाम करत असल्यास, तज्ज्ञ त्यामागचे कारण शोधायला मदत करू शकतात. हे सराव दिनक्रमाला आधार देतात; ते निद्रानाशावर उपचार करत नाहीत.';

  @override
  String get wellFindHelp => 'मदत शोधा';

  @override
  String get wellWindDownReminder =>
      'दिवे बंद करण्यापूर्वी 20 मिनिटे एक सौम्य रिमाइंडर. तो शांत असतो आणि कधीही पुन्हा वाजत नाही.';

  @override
  String wellStartAt(String time) {
    return '$time वाजता सुरू';
  }

  @override
  String wellLightsOutAt(String time) {
    return '$time वाजता दिवे बंद';
  }

  @override
  String get wellBreatheIn => 'श्वास घ्या';

  @override
  String get wellBreatheOut => 'श्वास सोडा';

  @override
  String get wellBreatheRest => 'विसावा';

  @override
  String get wellPaused => 'थांबवले';

  @override
  String get wellSlower => 'हळू';

  @override
  String get wellFaster => 'जलद';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return 'तुमची लय: $inhale सेकंद आत, $exhale सेकंद बाहेर';
  }

  @override
  String get wellYourPace => 'तुमची लय';

  @override
  String get wellResume => 'पुन्हा सुरू करा';

  @override
  String get wellFinish => 'पूर्ण करा';

  @override
  String get wellLightHeaded =>
      'डोके हलके वाटत आहे? थांबा आणि नेहमीसारखा श्वास घ्या.';

  @override
  String get wellTryGrounding => 'त्याऐवजी ग्राउंडिंग करून पाहा';

  @override
  String get wellStopAndClose => 'थांबवा आणि बंद करा';

  @override
  String get wellSafetyInfo => 'सुरक्षा माहिती';

  @override
  String get wellBreathStopInfo =>
      'श्वास सौम्य ठेवा आणि कधीही रोखून धरू नका. चक्कर, डोके हलके, दम लागणे, घबराट किंवा जास्त त्रास वाटल्यास, थांबा आणि नेहमीसारखा श्वास घ्या.';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return '“$inCue” वर मोजणी चालू असताना श्वास घ्या, आणि “$outCue” वर सोडा. सोयीचे वाटल्यास नाकाने.';
  }

  @override
  String get wellBreathHow =>
      'वर्तुळ मोठे होताना श्वास घ्या, लहान होताना सोडा. सोयीचे वाटल्यास नाकाने श्वास घ्या.';

  @override
  String get wellTranscript => 'ट्रान्सक्रिप्ट';

  @override
  String get wellSleepTimer => 'स्लीप टायमर';

  @override
  String get wellSleepTimerOff => 'बंद · शेवटपर्यंत प्ले करा';

  @override
  String wellPauseAfter(int minutes) {
    return '$minutes मिनिटांनंतर थांबवा';
  }

  @override
  String get wellCloseSession => 'सत्र बंद करा';

  @override
  String get wellCaptionsOn => 'कॅप्शन्स सुरू';

  @override
  String get wellCaptionsOff => 'कॅप्शन्स बंद';

  @override
  String get wellClosePlayer => 'प्लेअर बंद करा';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'स्लीप टायमर, $minutes मिनिटे',
      one: 'स्लीप टायमर, 1 मिनिट',
    );
    return '$_temp0';
  }

  @override
  String wellPoseOf(int current, int total) {
    return 'आसन $current / $total';
  }

  @override
  String wellStageOf(int current, int total) {
    return 'टप्पा $current / $total';
  }

  @override
  String wellSeated(String line) {
    return 'बसून: $line';
  }

  @override
  String get wellBack10 => '10 सेकंद मागे';

  @override
  String get wellForward10 => '10 सेकंद पुढे';

  @override
  String get wellStandingVersion => 'उभे राहून करण्याचा प्रकार';

  @override
  String get wellChairVersion => 'खुर्चीवरचा प्रकार';

  @override
  String get wellNextPose => 'पुढचे आसन';

  @override
  String get wellBackgroundSound => 'पार्श्वसंगीत';

  @override
  String get wellBackgroundSoundOn => 'पार्श्वसंगीत सुरू';

  @override
  String get wellBackgroundSoundOff => 'पार्श्वसंगीत बंद';

  @override
  String wellPlaybackSpeed(String speed) {
    return 'प्लेबॅक वेग $speed';
  }

  @override
  String get wellSafetyWhenStop => 'सुरक्षा: केव्हा थांबावे';

  @override
  String get wellPainDizziness => 'दुखणे, चक्कर किंवा त्रास?';

  @override
  String get wellStopAnyTime => 'कधीही थांबा';

  @override
  String get wellHideTranscript => 'ट्रान्सक्रिप्ट लपवा';

  @override
  String wellVideoSemantic(String title) {
    return '$title व्हिडिओ';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return '$title व्हिडिओ, खुर्चीवरचा प्रकार';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time, $title. $line';
  }

  @override
  String get wellRestWell => 'छान विश्रांती घ्या';

  @override
  String get wellNicelyDone => 'छान केलेत';

  @override
  String get wellAnyPracticeCounts => 'कोणताही सराव महत्त्वाचा आहे.';

  @override
  String get wellEverythingToday => 'आजसाठी एवढेच.';

  @override
  String wellProgressToday(String done, String total) {
    return 'आजसाठी $total पैकी $done झाले.';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'शून्य',
      '1': 'एक',
      '2': 'दोन',
      '3': 'तीन',
      '4': 'चार',
      '5': 'पाच',
      '6': 'सहा',
      '7': 'सात',
      '8': 'आठ',
      'other': '$n',
    });
    return '$_temp0';
  }

  @override
  String wellDoneBody(String title, int minutes, String progress) {
    return '$title · $minutes मिनिटे. $progress';
  }

  @override
  String wellDoneBodyQuiet(String title, int minutes, String progress) {
    return '$title · $minutes मिनिटे. $progress आज रात्री आणखी काहीही करायचे नाही.';
  }

  @override
  String get wellStoppingFine => 'थांबणे नेहमीच ठीक आहे';

  @override
  String wellPractisedFor(int minutes) {
    return 'तुम्ही $minutes मिनिटे सराव केलात. तुम्हाला हवे असल्यास, तेही मोजले जाते.';
  }

  @override
  String get wellListeningIsPractice =>
      'तुम्हाला काय हवे आहे ते ऐकणे हादेखील सरावाचाच भाग आहे.';

  @override
  String get wellCountItToday => 'आजसाठी मोजा';

  @override
  String get wellBackToToday => 'आजकडे परत';

  @override
  String get wellTalkWithCompanion => 'साथीशी याबद्दल बोला';

  @override
  String get wellFeedbackPrompt =>
      'तुमच्या उत्तरावरून आम्ही पुढे काय सुचवायचे ते ठरते.';

  @override
  String get wellFeedbackHelpfulReply => 'धन्यवाद. आम्ही असे आणखी सुचवू.';

  @override
  String get wellFeedbackNotHelpfulReply =>
      'सांगितल्याबद्दल धन्यवाद. आम्ही हे कमी वेळा सुचवू आणि काहीतरी वेगळे करून पाहू.';

  @override
  String get wellFeedbackUncomfortableReply =>
      'आम्हाला सांगितल्याबद्दल धन्यवाद. आम्ही हे सुचवणे थांबवू. अस्वस्थता सहन करत पुढे जाण्याची तुम्हाला कधीही गरज नाही.';

  @override
  String get wellGentlerOption => 'अधिक सौम्य पर्याय';

  @override
  String get wellHowDidThatFeel => 'ते कसे वाटले?';

  @override
  String get wellFeedbackNotSaved =>
      'तुमचे उत्तर सेव्ह झाले नाही. थोड्या वेळाने पुन्हा प्रयत्न करा.';

  @override
  String get wellWorseReply =>
      'यामुळे गोष्टी कठीण झाल्या याबद्दल आम्हाला वाईट वाटते. आम्ही हे पुन्हा सुचवणार नाही. ही भावना टिकून राहिल्यास, कोणाशी तरी बोलल्याने मदत होऊ शकते.';

  @override
  String get wellTalkItThrough => 'मोकळेपणाने बोला';

  @override
  String get wellTalkItThroughSub => 'AI साथी · डॉक्टर/क्लिनिशियन नाही';

  @override
  String get wellFindProfessional => 'तज्ज्ञ शोधा';

  @override
  String get wellFindProfessionalSub =>
      'या आठवड्यात वेळ असलेले समुपदेशक आणि सायकॉलॉजिस्ट';

  @override
  String get wellNeedHelpNow => 'आत्ता मदत हवी आहे का?';

  @override
  String get wellNeedHelpNowSub => 'मोफत, तात्काळ आधार, कधीही';

  @override
  String get wellMettafyDisclaimer =>
      'Mettafy स्वास्थ्याला आधार देते. ते निदान किंवा उपचार करत नाही.';

  @override
  String get wellFeelNow => 'आता कसं वाटतंय?';

  @override
  String wellFeelBefore(String mood) {
    return 'आधी तुम्ही सांगितलं होतं: $mood.';
  }

  @override
  String wellFeelUp(String before, String after) {
    return '$before पासून $after पर्यंत.';
  }

  @override
  String get wellFeelUpBody =>
      'आज काही मिनिटांनी फरक पडला. हे तुमचं स्वतःचं आहे.';

  @override
  String get wellFeelSame =>
      'तुम्ही स्थिर राहिलात. भावना कोणतीही असो, वेळ काढणं महत्त्वाचं आहे.';

  @override
  String get wellFeelLow =>
      'प्रामाणिकपणे सांगितल्याबद्दल धन्यवाद. काही दिवस जड असतात, आणि ते ओझं तुम्हाला एकट्याने उचलायचं नाही.';

  @override
  String get wellFeelThanks =>
      'धन्यवाद. त्यामुळे तुमच्यासाठी काय उपयोगी पडतं ते Mettafy ला समजतं.';

  @override
  String get wellNewStar => 'तुमच्या आकाशात एक नवा तारा';
}
