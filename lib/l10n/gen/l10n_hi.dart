// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class L10nHi extends L10n {
  L10nHi([String locale = 'hi']) : super(locale);

  @override
  String get accountRestoreTitle => 'अपना खाता वापस लाएँ?';

  @override
  String get accountRestoreBody =>
      'यह खाता हटाया गया था। इसमें सब कुछ सुरक्षित रखा है और अभी वैसे ही वापस आ सकता है जैसा आपने छोड़ा था।';

  @override
  String get accountRestoreAction => 'मेरा खाता वापस लाएँ';

  @override
  String get accountRestoreNotNow => 'अभी नहीं';

  @override
  String get accountRestoreDeclined =>
      'आपका खाता हटा हुआ ही रहेगा। इसे हमेशा के लिए मिटवाने के लिए हमसे संपर्क करें।';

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
  String get assessScaleOftenNotAtAll => 'बिल्कुल नहीं';

  @override
  String get assessScaleOftenRarely => 'कभी-कभार';

  @override
  String get assessScaleOftenSometimes => 'कभी-कभी';

  @override
  String get assessScaleOftenOften => 'अक्सर';

  @override
  String get assessScaleOftenMostOfTheTime => 'ज़्यादातर समय';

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
      'ज़्यादातर दिनों का माहौल मूड से तय होता है। अच्छे और मुश्किल, दोनों पलों के बारे में साथ पूछने से किसी एक के मुकाबले ज़्यादा सही तस्वीर मिलती है।';

  @override
  String get assessWbWhySleep =>
      'नींद का असर ऊर्जा, मूड और ध्यान पर पड़ता है। आपके जवाबों से हमें सोने से पहले की सही गतिविधियाँ सुझाने में मदद मिलती है।';

  @override
  String get assessWbWhyStress =>
      'जो तनाव कम नहीं होता, वह अक्सर नींद और मूड में दिखता है। इससे हमें पता चलता है कि कहीं यह बढ़ तो नहीं रहा।';

  @override
  String get assessWbWhyConnection =>
      'दूसरों से जुड़ाव महसूस करना मन की सेहत को बचाने वाली सबसे मज़बूत चीज़ों में से एक है।';

  @override
  String get assessInsWellbeingTitle => 'सेहत की जाँच';

  @override
  String get assessStemTwoWeeks => 'पिछले दो हफ़्तों में';

  @override
  String get assessInsWellbeingSummary =>
      'रोज़ के चार पहलुओं पर एक व्यापक नज़र: मूड, नींद, तनाव और जुड़ाव। यह दिखाती है कि कौन-से पहलू अच्छे चल रहे हैं और किन पर थोड़ा ध्यान देना अच्छा रहेगा, हर एक के लिए सुझावों के साथ।';

  @override
  String get assessInsWellbeingConcern => 'एक या ज़्यादा पहलुओं';

  @override
  String get assessInsWellbeingWhy =>
      'यह जाँच रोज़ के अलग-अलग पहलुओं को देखती है, ताकि आपका प्लान उस पर ध्यान दे सके जो अभी आपके लिए सबसे ज़्यादा मायने रखता है।';

  @override
  String get assessWbQ1 =>
      'आपने कितनी बार खुद को खुश और अच्छे मन में महसूस किया?';

  @override
  String get assessWbQ2 => 'आपने कितनी बार उदास, बेरंग या मायूस महसूस किया?';

  @override
  String get assessWbQ3 =>
      'आपने कितनी बार उन चीज़ों का आनंद लिया जो आपको आमतौर पर करना पसंद है?';

  @override
  String get assessWbQ4 =>
      'आपने कितनी बार आने वाले दिनों को लेकर उम्मीद महसूस की?';

  @override
  String get assessWbQ5 => 'कितनी बार आप तरोताज़ा महसूस करते हुए जागे?';

  @override
  String get assessWbQ6 => 'कितनी बार नींद आना या सोते रहना मुश्किल रहा?';

  @override
  String get assessWbQ7 => 'आपने कितनी बार दिन में नींद या थकावट महसूस की?';

  @override
  String get assessWbQ8 => 'कितनी बार आपके सोने का समय लगभग तय रहा?';

  @override
  String get assessWbQ9 =>
      'आपने कितनी बार बेचैनी महसूस की या मन को शांत नहीं कर पाए?';

  @override
  String get assessWbQ10 =>
      'आपने कितनी बार महसूस किया कि दिन की माँगों को आप संभाल सकते हैं?';

  @override
  String get assessWbQ11 =>
      'आपने कितनी बार चिड़चिड़ापन या जल्दी गुस्सा महसूस किया?';

  @override
  String get assessWbQ12 => 'कितनी बार आपके पास ऐसा समय रहा जो आपका अपना लगा?';

  @override
  String get assessWbQ13 =>
      'आपने कितनी बार अपने आसपास के लोगों से नज़दीकी महसूस की?';

  @override
  String get assessWbQ14 =>
      'आपने कितनी बार अकेलापन महसूस किया या खुद को अलग-थलग पाया?';

  @override
  String get assessWbQ15 =>
      'ज़रूरत पड़ने पर कितनी बार आपके पास बात करने के लिए कोई था?';

  @override
  String get assessWbQ16 =>
      'कितनी बार आपका मन सामान्य से ज़्यादा अकेले रहने का हुआ?';

  @override
  String get assessInsPhq9Title => 'मूड जाँच';

  @override
  String get assessInsPhq9Summary =>
      'यह देखती है कि उदास मन, थकान और रुचि में कमी कितनी बार आपके रोज़ के जीवन में रुकावट बने। यह आपको एक दायरा देती है, समझाने के साथ, और आगे क्या करें, इसके सुझाव भी।';

  @override
  String get assessInsPhq9Concern => 'उदास मन';

  @override
  String get assessInsPhq9Why =>
      'ये सवाल मूड की एक बहुत इस्तेमाल होने वाली स्क्रीनिंग का हिस्सा हैं। साथ मिलकर ये दिखाते हैं कि उदास मन ने रोज़ के जीवन पर कितना असर डाला है।';

  @override
  String get assessInsPhq9Topic1 => 'चीज़ें करने में रुचि या आनंद';

  @override
  String get assessInsPhq9Topic2 => 'उदास या नाउम्मीद महसूस करना';

  @override
  String get assessInsPhq9Topic3 => 'नींद: बहुत कम या बहुत ज़्यादा';

  @override
  String get assessInsPhq9Topic4 => 'थकान या कम ऊर्जा';

  @override
  String get assessInsPhq9Topic5 => 'भूख: बहुत कम या बहुत ज़्यादा';

  @override
  String get assessInsPhq9Topic6 => 'आप अपने बारे में कैसा महसूस करते रहे हैं';

  @override
  String get assessInsPhq9Topic7 => 'रोज़ की चीज़ों पर ध्यान लगाना';

  @override
  String get assessInsPhq9Topic8 =>
      'धीरे चलना-फिरना या बोलना, या बेचैनी महसूस करना';

  @override
  String get assessInsPhq9Topic9 =>
      'यह विचार कि आपका इस दुनिया में न होना बेहतर होता, या खुद को चोट पहुँचाने के विचार';

  @override
  String get assessInsGad7Title => 'चिंता जाँच';

  @override
  String get assessInsGad7Summary =>
      'यह देखती है कि चिंता, घबराहट और बेचैनी कितनी बार आपके रोज़ के जीवन में रुकावट बनीं। यह आपको एक दायरा देती है, समझाने के साथ, और आगे क्या करें, इसके सुझाव भी।';

  @override
  String get assessInsGad7Concern => 'चिंता और घबराहट';

  @override
  String get assessInsGad7Why =>
      'ये सवाल चिंता की एक बहुत इस्तेमाल होने वाली स्क्रीनिंग का हिस्सा हैं। ये दिखाते हैं कि चिंता ने रोज़ के जीवन पर कितना असर डाला है।';

  @override
  String get assessInsGad7Topic1 => 'घबराहट या बेचैनी महसूस करना';

  @override
  String get assessInsGad7Topic2 => 'चिंता को रोक या काबू कर पाना';

  @override
  String get assessInsGad7Topic3 => 'कई अलग-अलग बातों की चिंता करना';

  @override
  String get assessInsGad7Topic4 => 'आराम करने में मुश्किल';

  @override
  String get assessInsGad7Topic5 => 'इतनी बेचैनी कि टिककर बैठना मुश्किल हो';

  @override
  String get assessInsGad7Topic6 => 'जल्दी चिढ़ जाना या चिड़चिड़ापन';

  @override
  String get assessInsGad7Topic7 => 'ऐसा लगना कि कुछ बहुत बुरा हो सकता है';

  @override
  String get assessInsPss10Title => 'तनाव जाँच';

  @override
  String get assessStemLastMonth => 'पिछले एक महीने में';

  @override
  String get assessInsPss10Summary =>
      'यह देखती है कि हाल में ज़िंदगी कितनी अनिश्चित, बेकाबू और बोझिल लगी है। यह महसूस किए गए तनाव को मापती है, किसी बीमारी को नहीं।';

  @override
  String get assessInsPss10Concern => 'तनाव';

  @override
  String get assessInsPss10Why =>
      'ये सवाल मापते हैं कि आपको ज़िंदगी कितनी तनाव भरी लगी है, जो इस बात से अलग है कि कितना कुछ चल रहा है।';

  @override
  String get assessInsPss10Topic1 => 'किसी अचानक हुई बात से परेशान होना';

  @override
  String get assessInsPss10Topic2 => 'ज़रूरी चीज़ों पर काबू न रख पाने का एहसास';

  @override
  String get assessInsPss10Topic3 => 'घबराहट और तनाव महसूस करना';

  @override
  String get assessInsPss10Topic4 =>
      'निजी समस्याएँ संभालने में भरोसा महसूस करना';

  @override
  String get assessInsPss10Topic5 =>
      'यह महसूस करना कि चीज़ें आपके हिसाब से चल रही हैं';

  @override
  String get assessInsPss10Topic6 =>
      'यह महसूस करना कि आप सब कुछ नहीं संभाल पा रहे';

  @override
  String get assessInsPss10Topic7 => 'झुंझलाहट पर काबू रख पाना';

  @override
  String get assessInsPss10Topic8 =>
      'यह महसूस करना कि सब कुछ आपके नियंत्रण में है';

  @override
  String get assessInsPss10Topic9 => 'अपने बस के बाहर की बातों पर गुस्सा आना';

  @override
  String get assessInsPss10Topic10 => 'मुश्किलों का ढेर बहुत ऊँचा हो जाना';

  @override
  String get assessInsIsiTitle => 'नींद जाँच';

  @override
  String get assessInsIsiSummary =>
      'यह नींद आने, सोते रहने, जल्दी जाग जाने और नींद का आपके दिनों पर असर देखती है। यह आपको एक दायरा और बेहतर रातों के लिए सुझाव देती है।';

  @override
  String get assessInsIsiConcern => 'नींद की परेशानियों';

  @override
  String get assessInsIsiWhy =>
      'ये सवाल नींद की एक बहुत इस्तेमाल होने वाली स्क्रीनिंग का हिस्सा हैं। ये दिखाते हैं कि नींद ने आपके दिनों पर कितना असर डाला है।';

  @override
  String get assessInsIsiTopic1 => 'नींद आने में मुश्किल';

  @override
  String get assessInsIsiTopic2 => 'सोते रहने में मुश्किल';

  @override
  String get assessInsIsiTopic3 => 'बहुत जल्दी जाग जाना';

  @override
  String get assessInsIsiTopic4 => 'अपनी अभी की नींद से संतुष्टि';

  @override
  String get assessInsIsiTopic5 =>
      'नींद की परेशानियाँ दूसरों को कितनी दिखती हैं';

  @override
  String get assessInsIsiTopic6 => 'अपनी नींद को लेकर चिंता या परेशानी';

  @override
  String get assessInsIsiTopic7 =>
      'नींद आपके रोज़ के कामकाज पर कैसे असर डालती है';

  @override
  String get assessInsBrsTitle => 'लचीलापन जाँच';

  @override
  String get assessStemInGeneral => 'आम तौर पर अपने बारे में सोचते हुए';

  @override
  String get assessInsBrsSummary =>
      'यह देखती है कि मुश्किल समय के बाद आप आमतौर पर कैसे संभलते हैं। यह एक ऐसी ताकत के बारे में बताती है जिसे आप बढ़ा सकते हैं, कोई कमज़ोरी नहीं।';

  @override
  String get assessInsBrsConcern => 'मुश्किल समय से उबरने में दिक्कत';

  @override
  String get assessInsBrsWhy =>
      'आप आमतौर पर झटकों से कैसे उबरते हैं, यह जानने से हमें ऐसे अभ्यास सुझाने में मदद मिलती है जो पहले से काम कर रही चीज़ों को आगे बढ़ाएँ।';

  @override
  String get assessInsBrsTopic1 => 'मुश्किल समय के बाद जल्दी संभल जाना';

  @override
  String get assessInsBrsTopic2 =>
      'तनाव भरी घटनाओं से गुज़रने में मुश्किल होना';

  @override
  String get assessInsBrsTopic3 => 'किसी तनाव भरी घटना से उबरना';

  @override
  String get assessInsBrsTopic4 =>
      'कुछ बुरा होने पर फिर से संभलना मुश्किल लगना';

  @override
  String get assessInsBrsTopic5 => 'मुश्किल समय से निकल आना';

  @override
  String get assessInsBrsTopic6 => 'झटकों से उबरने में लंबा समय लगना';

  @override
  String get assessInsUcla3Title => 'अकेलापन जाँच';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary =>
      'दूसरों से जुड़ाव महसूस करने के बारे में तीन छोटे सवाल। अकेलापन आम है और यह बदल सकता है।';

  @override
  String get assessInsUcla3Concern => 'दूसरों से कटा हुआ महसूस करने';

  @override
  String get assessInsUcla3Why =>
      'दूसरों से कटा हुआ महसूस करने का असर नींद, मूड और तनाव पर पड़ता है। यह देखने के लिए तीन सवाल काफ़ी हैं कि इस पर ध्यान देना ज़रूरी है या नहीं।';

  @override
  String get assessInsUcla3Topic1 => 'साथ की कमी';

  @override
  String get assessInsUcla3Topic2 => 'अलग-थलग छूट जाने का एहसास';

  @override
  String get assessInsUcla3Topic3 => 'दूसरों से कटा हुआ महसूस करना';

  @override
  String get assessInsWho5Title => 'सेहत इंडेक्स';

  @override
  String get assessInsWho5ShortTitle => 'सेहत इंडेक्स';

  @override
  String get assessInsWho5Summary =>
      'सकारात्मक मन की सेहत के बारे में पाँच छोटे सवाल: मूड, शांति, ऊर्जा, आराम और रुचि। ज़्यादा ऊँचे जवाबों का मतलब है बेहतर सेहत।';

  @override
  String get assessInsWho5Concern => 'मन की कमज़ोर सेहत';

  @override
  String get assessInsWho5Why =>
      'यह सकारात्मक मन की सेहत का एक छोटा, बहुत इस्तेमाल होने वाला पैमाना है।';

  @override
  String get assessInsWho5Topic1 => 'खुश और अच्छे मन में महसूस करना';

  @override
  String get assessInsWho5Topic2 => 'शांत और आराम में महसूस करना';

  @override
  String get assessInsWho5Topic3 => 'सक्रिय और ऊर्जा से भरा महसूस करना';

  @override
  String get assessInsWho5Topic4 => 'तरोताज़ा और आराम महसूस करते हुए जागना';

  @override
  String get assessInsWho5Topic5 =>
      'रोज़ का जीवन ऐसी चीज़ों से भरा होना जिनमें आपकी रुचि है';

  @override
  String get assessInsAsrsTitle => 'ध्यान जाँच';

  @override
  String get assessInsAsrsSummary =>
      'रोज़ के जीवन में ध्यान और बेचैनी को देखती है।';

  @override
  String get assessInsAsrsConcern => 'ध्यान से जुड़ी दिक्कत';

  @override
  String get assessInsPcptsd5Title => 'आघात से जुड़ी जाँच';

  @override
  String get assessInsPcptsd5Summary =>
      'यह देखती है कि कोई पुराना मुश्किल अनुभव शायद अब भी आप पर कैसे असर डाल रहा है।';

  @override
  String get assessInsPcptsd5Concern => 'किसी मुश्किल अनुभव';

  @override
  String get assessInsMdqTitle => 'मूड के उतार-चढ़ाव की जाँच';

  @override
  String get assessInsMdqSummary =>
      'असामान्य रूप से बहुत ज़्यादा ऊर्जा या मूड वाले दौर को देखती है।';

  @override
  String get assessInsMdqConcern => 'मूड के उतार-चढ़ाव';

  @override
  String get assessAreaWellbeing => 'सेहत';

  @override
  String get assessAreaMood => 'मूड';

  @override
  String get assessAreaAnxiety => 'चिंता';

  @override
  String get assessAreaStress => 'तनाव';

  @override
  String get assessAreaSleep => 'नींद';

  @override
  String get assessAreaResilience => 'लचीलापन';

  @override
  String get assessAreaLoneliness => 'अकेलापन';

  @override
  String get assessAreaFocused => 'विशेष';

  @override
  String get assessDomainMood => 'मूड';

  @override
  String get assessDomainSleep => 'नींद';

  @override
  String get assessDomainStress => 'तनाव';

  @override
  String get assessDomainConnection => 'जुड़ाव';

  @override
  String get assessTimeframeTwoWeeks => 'पिछले दो हफ़्ते';

  @override
  String get assessTimeframeMonth => 'पिछला महीना';

  @override
  String get assessTimeframeSixMonths => 'पिछले छह महीने';

  @override
  String get assessTimeframeGeneral => 'आम तौर पर';

  @override
  String get assessTimeframeEver => 'कभी भी';

  @override
  String get assessBandTypical => 'सामान्य';

  @override
  String get assessBandSomewhatElevated => 'थोड़ा बढ़ा हुआ';

  @override
  String get assessBandElevated => 'बढ़ा हुआ';

  @override
  String get assessBandTypicalLower => 'सामान्य';

  @override
  String get assessBandSomewhatElevatedLower => 'थोड़ा बढ़ा हुआ';

  @override
  String get assessBandElevatedLower => 'बढ़ा हुआ';

  @override
  String assessBandSentence(String band) {
    return 'आपका नतीजा दायरे के $band हिस्से में है';
  }

  @override
  String get assessWhenTwoWeeks => 'पिछले दो हफ़्तों';

  @override
  String get assessWhenMonth => 'पिछले महीने';

  @override
  String get assessWhenGeneral => 'आम हालात';

  @override
  String assessNotDiagnosisNote(String when) {
    return 'यह स्क्रीनिंग का नतीजा है, निदान नहीं। यह $when के बारे में आपके जवाबों को दिखाता है और बदल सकता है।';
  }

  @override
  String get assessStepTalkTitle => 'बात करके देखें';

  @override
  String get assessStepTalkDetail => 'अपने AI साथी के साथ, अभी';

  @override
  String get assessStepProTitle =>
      'किसी विशेषज्ञ से बात करने के बारे में सोचें';

  @override
  String get assessStepProDetail => 'देखें इस हफ़्ते किसके पास समय है';

  @override
  String get assessStepRemindTitle => 'दो हफ़्ते बाद फिर जाँचें';

  @override
  String get assessStepRemindDetail => 'हम आपको एक बार, चुपचाप याद दिलाएँगे';

  @override
  String get assessStepGentlerTitle => 'इस हफ़्ते एक हल्की दिनचर्या';

  @override
  String get assessStepGentlerDetail =>
      'छोटे सेशन, कम ऊर्जा वाले दिनों के लिए चुने गए';

  @override
  String get assessStepRoutineTitle => 'अपनी दिनचर्या जारी रखें';

  @override
  String get assessStepRoutineReady => 'आज के लिए आपका प्लान तैयार है';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return 'आज: $total में से $done पूरे';
  }

  @override
  String get assessIncompleteHeadline => 'यह जाँच अभी पूरी नहीं हुई है';

  @override
  String assessIncompleteBody(int answered, int total) {
    return 'आपने $total में से $answered सवालों के जवाब दिए हैं। हम अधूरे जवाबों से नतीजा नहीं दिखाते, क्योंकि वह गुमराह कर सकता है।';
  }

  @override
  String get assessIncompleteNextLabel => 'आपके विकल्प';

  @override
  String assessResumeFromQuestion(int number) {
    return 'सवाल $number से जारी रखें';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'लगभग $count मिनट बाकी',
      one: 'लगभग एक मिनट बाकी',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => 'फिर से शुरू करें';

  @override
  String get assessStartAgainFresh => 'पहले सवाल से शुरू करें';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपके सेव किए $count जवाब हट जाएँगे',
      one: 'आपका सेव किया एक जवाब हट जाएगा',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline => 'आपके जवाब सामान्य दायरे में हैं';

  @override
  String get assessTypicalBody =>
      'यह जाँच करने वाले ज़्यादातर लोगों की तुलना में, आपके जवाब अभी किसी खास चिंता की ओर इशारा नहीं करते। अगर चीज़ें बदलें, तो आप इसे कभी भी फिर से कर सकते हैं।';

  @override
  String get assessNextKeepGoing => 'इसे जारी रखें';

  @override
  String get assessMildHeadline => 'आपके जवाब थोड़े बढ़े हुए दायरे में हैं';

  @override
  String assessMildBody(String concern, String when) {
    return 'कुछ जवाबों से लगता है कि $when में कभी-कभी $concern की वजह से रोज़ के जीवन में रुकावट आई है। इस पर नज़र रखना अच्छा है, और छोटे बदलाव अक्सर मदद करते हैं। स्क्रीनिंग इसकी वजह नहीं बता सकती।';
  }

  @override
  String get assessNextWhatYouCanDo => 'आप आगे क्या कर सकते हैं';

  @override
  String get assessElevatedHeadline => 'आपके जवाब बढ़े हुए दायरे में हैं';

  @override
  String assessElevatedBody(String concern, String when) {
    return 'कई जवाबों से लगता है कि $when में $concern की वजह से रोज़ के जीवन में रुकावट आई है। इस पर ध्यान देना ज़रूरी है, और ऐसा होना आम है। स्क्रीनिंग इसकी वजह नहीं बता सकती।';
  }

  @override
  String get assessReviewHeadline => 'विशेषज्ञ से समीक्षा की सलाह दी जाती है';

  @override
  String get assessReviewBody =>
      'आपके कुछ जवाबों से लगता है कि जल्द ही किसी योग्य विशेषज्ञ से बात करना मददगार होगा। यह निदान नहीं है। यह मदद के लिए प्रशिक्षित किसी व्यक्ति से ठीक से बात करने का एक संकेत है।';

  @override
  String get assessNextMeantime => 'तब तक';

  @override
  String get assessStepBreathingResetTitle => 'तीन मिनट का साँस का रीसेट';

  @override
  String get assessStepBreathingResetDetail => 'अभी के लिए';

  @override
  String get assessStepSleepTitle => 'नींद में मदद';

  @override
  String get assessStepSleepDetail =>
      'सोने से पहले का ऑडियो और नींद की हल्की दिनचर्या';

  @override
  String get assessStepStressTitle => 'तनाव के लिए साँस';

  @override
  String get assessStepStressDetail =>
      'छोटे अभ्यास जो मन को शांत करने में मदद करते हैं';

  @override
  String get assessStepTakeMoodCheck => 'मूड जाँच करें';

  @override
  String get assessStepTakeSleepCheck => 'नींद जाँच करें';

  @override
  String get assessStepTakeStressCheck => 'तनाव जाँच करें';

  @override
  String get assessStepTakeLonelinessCheck => 'अकेलापन जाँच करें';

  @override
  String assessStepTakeCheckWhy(String area) {
    return 'सुझाया गया क्योंकि $area पर ध्यान गया';
  }

  @override
  String get assessAreasReviewBody =>
      'एक साथ कई पहलुओं पर ध्यान जाता है। कोई योग्य विशेषज्ञ इसे समझने में आपकी मदद कर सकते हैं। यह निदान नहीं है। यह मदद के लिए प्रशिक्षित किसी व्यक्ति से ठीक से बात करने का एक संकेत है।';

  @override
  String get assessAreasTypicalBody =>
      'मूड, नींद, तनाव और जुड़ाव, किसी में भी आपके जवाब अभी किसी खास चिंता की ओर इशारा नहीं करते। अगर चीज़ें बदलें, तो आप इसे कभी भी फिर से कर सकते हैं।';

  @override
  String get assessAreasOneHeadline => 'ज़्यादातर पहलू सामान्य दायरे में हैं';

  @override
  String assessAreasOneBody(String area) {
    return '$area ऐसा पहलू है जिस पर थोड़ा ध्यान देना अच्छा रहेगा। स्क्रीनिंग इसकी वजह नहीं बता सकती, और ऐसी चीज़ें अक्सर बदल जाती हैं।';
  }

  @override
  String get assessAreasSomeHeadline =>
      'कुछ पहलुओं पर थोड़ा ध्यान देना अच्छा रहेगा';

  @override
  String assessAreasSomeBody(String areas) {
    return '$areas पर ध्यान जाता है। ऐसा होना आम है, और किसी एक में छोटे बदलाव से अक्सर बाकी में भी मदद मिलती है। स्क्रीनिंग इसकी वजह नहीं बता सकती।';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first और $last';
  }

  @override
  String get assessListSeparator => ', ';

  @override
  String get assessBadgeCompleted => 'पूरा हुआ';

  @override
  String get assessBadgeIncomplete => 'अधूरा';

  @override
  String get assessBadgeReview => 'समीक्षा की सलाह';

  @override
  String get assessErrorOffline =>
      'आप ऑफ़लाइन हैं या सर्वर तक पहुँच नहीं हो पा रही।';

  @override
  String get assessErrorNoSession => 'यह जाँच अब जारी नहीं है।';

  @override
  String get assessToday => 'आज';

  @override
  String get assessYesterday => 'कल';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन पहले',
      one: '1 दिन पहले',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count हफ़्ते पहले',
      one: '1 हफ़्ता पहले',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count महीने पहले',
      one: '1 महीना पहले',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सवाल',
      one: '1 सवाल',
    );
    return '$_temp0 · $minutes मिनट';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सवाल',
      one: '1 सवाल',
    );
    return '$_temp0 · लगभग $minutes मिनट';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सवाल',
      one: '1 सवाल',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => 'जारी है';

  @override
  String get assessStatusNotStarted => 'शुरू नहीं हुई';

  @override
  String get assessNotDiagnosisShort =>
      'यह स्क्रीनिंग का नतीजा है, निदान नहीं।';

  @override
  String get assessOfflineTitle => 'आप ऑफ़लाइन हैं';

  @override
  String get assessOfflineBody =>
      'आपके जवाब इस डिवाइस पर सेव हैं और ऑनलाइन लौटने पर सिंक हो जाएँगे।';

  @override
  String get assessRetry => 'फिर से कोशिश करें';

  @override
  String assessAnsweredOf(int done, int total) {
    return '$total में से $done के जवाब दिए';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return '$total में से $done के जवाब दिए · आपके जवाब 7 दिन तक सेव रहेंगे';
  }

  @override
  String get assessResume => 'जारी रखें';

  @override
  String assessResumeCheck(String check) {
    return '$check जारी रखें';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return 'सुझाव: $check। $reason';
  }

  @override
  String get assessSuggestedNext => 'आगे के लिए सुझाव';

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
      'ध्यान, आघात से जुड़ी और दूसरी विशेष स्क्रीनिंग किसी विशेषज्ञ से पहली बातचीत के बाद खुलती हैं।';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area: कुछ कहने के लिए काफ़ी जवाब नहीं';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area: $band';
  }

  @override
  String get assessDomainNotEnough => 'काफ़ी जवाब नहीं';

  @override
  String get assessScreeningResultEyebrow => 'स्क्रीनिंग का नतीजा';

  @override
  String get assessReviewCardTitle => 'जल्द ही किसी विशेषज्ञ से बात करें';

  @override
  String get assessReviewCardBody =>
      'बुक करते समय आप यह नतीजा साझा कर सकते हैं, ताकि आपको शुरू से सब समझाना न पड़े।';

  @override
  String get assessFindProfessional => 'विशेषज्ञ खोजें';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return 'अगर आप अभी असुरक्षित महसूस कर रहे हैं, तो स्थानीय आपातकालीन सेवाओं (112) या $crisisLine से संपर्क करें।';
  }

  @override
  String get assessGetHelpNow => 'अभी मदद पाएँ';

  @override
  String get assessRemindToast => 'हम आपको दो हफ़्ते बाद एक बार याद दिलाएँगे';

  @override
  String get assessStartAgainTitle => 'फिर से शुरू करें?';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'आपके सेव किए $count जवाब हटा दिए जाएँगे। इन्हें वापस नहीं लाया जा सकता।',
      one: 'आपका सेव किया एक जवाब हटा दिया जाएगा। इसे वापस नहीं लाया जा सकता।',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => 'मेरे जवाब रखें';

  @override
  String assessSharedWith(String name) {
    return '$name के साथ साझा किया';
  }

  @override
  String get assessSharedBody =>
      'वे यह नतीजा, इसकी तारीख और वर्शन देखते हैं। आपके असली जवाब नहीं।';

  @override
  String get assessStop => 'रोकें';

  @override
  String get assessStopSharing => 'साझा करना बंद करें';

  @override
  String get assessSharingStopped => 'साझा करना बंद किया गया';

  @override
  String get assessHowWorkedOut => 'यह कैसे निकाला जाता है';

  @override
  String get assessHowWorkedOutBody =>
      'हर जवाब का एक तय मान होता है। हम परखे हुए स्कोरिंग नियमों से उन्हें जोड़ते हैं, कभी AI से नहीं, और कुल को तीन में से एक दायरे में रखते हैं। एक जैसे जवाबों से हमेशा एक जैसा नतीजा आता है।';

  @override
  String get assessHowCheck => 'जाँच';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check ($code)';
  }

  @override
  String get assessHowInstrumentVersion => 'प्रश्नावली का वर्शन';

  @override
  String get assessHowScoringVersion => 'स्कोरिंग का वर्शन';

  @override
  String get assessHowWordingVersion => 'शब्दों का वर्शन';

  @override
  String get assessHowYourTotal => 'आपका कुल';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score (संभव $min से $max)';
  }

  @override
  String get assessHowYourScore => 'आपका स्कोर';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return 'औसत $score (संभव $min से $max)';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent% (कुल $score, $max में से)';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return '$max में से $score जाँच प्रश्न पूरे हुए';
  }

  @override
  String get assessHowSource => 'स्रोत';

  @override
  String get assessHowSkipped => 'छोड़े गए';

  @override
  String get assessHowCompleted => 'पूरा हुआ';

  @override
  String get assessHowWorkedOutNote =>
      'सिर्फ़ कुल स्कोर से कभी निदान या इलाज तय नहीं किया जाता। यह सिर्फ़ एक योग्य विशेषज्ञ ही ठीक से बातचीत करके कर सकते हैं।';

  @override
  String get assessShareTitle => 'साझा करें या डाउनलोड करें';

  @override
  String assessShareWith(String name) {
    return '$name के साथ साझा करें';
  }

  @override
  String get assessYourProfessional => 'आपके विशेषज्ञ';

  @override
  String get assessShareBeforeConsultation => 'अपने अगले कंसल्टेशन से पहले';

  @override
  String assessShareAgreeSemantic(String name) {
    return 'मैं यह नतीजा, इसकी तारीख और वर्शन $name के साथ साझा करने के लिए सहमत हूँ';
  }

  @override
  String assessShareAgree(String name) {
    return 'मैं यह नतीजा, इसकी तारीख और वर्शन $name के साथ साझा करने के लिए सहमत हूँ। साझा करना कभी भी बंद किया जा सकता है।';
  }

  @override
  String get assessShareResult => 'नतीजा साझा करें';

  @override
  String assessShareAlready(String name) {
    return 'यह नतीजा $name के साथ साझा है।';
  }

  @override
  String get assessDownloadSummary => 'सारांश डाउनलोड करें (PDF)';

  @override
  String get assessSummarySaved => 'सारांश आपके डाउनलोड में सेव हुआ';

  @override
  String get assessShareNote =>
      'आपके असली जवाब कभी साझा नहीं होते। सारांश में जाँच, तारीख, वर्शन और दायरा होता है, स्क्रीनिंग नोट के साथ।';

  @override
  String get assessWhyTitle => 'हम यह क्यों पूछते हैं';

  @override
  String assessWhyTopic(String topic) {
    return 'यह सवाल $topic के बारे में है।';
  }

  @override
  String get assessWhyPrivacy =>
      'जब तक आप साझा करना न चुनें, आपके जवाब सिर्फ़ आपके लिए निजी हैं। आप कभी भी रुक सकते हैं।';

  @override
  String get assessGotIt => 'समझ गए';

  @override
  String get assessLockedTitle => 'यह अभी आपके लिए उपलब्ध नहीं है';

  @override
  String get assessLockedBody =>
      'विशेष स्क्रीनिंग किसी विशेषज्ञ से पहली बातचीत के बाद खुलती हैं, ताकि कोई आपके साथ नतीजे को समझ सके।';

  @override
  String get assessBackToAssessments => 'आकलन पर लौटें';

  @override
  String get assessNotFoundTitle => 'हमें यह जाँच नहीं मिली';

  @override
  String get assessNotFoundBody =>
      'हो सकता है इसका नाम बदला गया हो या इसे हटा दिया गया हो। आपके सेव किए जवाब और नतीजे सुरक्षित हैं।';

  @override
  String get assessFirstResult => 'इस जाँच का आपका पहला नतीजा।';

  @override
  String assessLastTime(String date, String band) {
    return 'पिछली बार, $date: $band।';
  }

  @override
  String get assessHistoryLink => 'इतिहास';

  @override
  String get assessConsentScreening =>
      'मुझे पता है कि यह स्क्रीनिंग है, निदान नहीं';

  @override
  String get assessConsentRequired => 'आगे बढ़ने के लिए ज़रूरी';

  @override
  String get assessConsentProcess =>
      'मेरा नतीजा दिखाने के लिए मेरे जवाब प्रोसेस करें';

  @override
  String assessConsentShare(String name) {
    return 'यह नतीजा $name के साथ साझा करें';
  }

  @override
  String get assessConsentShareDetail =>
      'वैकल्पिक · अपने अगले कंसल्टेशन से पहले';

  @override
  String get assessScreeningEyebrow => 'स्क्रीनिंग';

  @override
  String assessAboutMinutes(int minutes) {
    return 'लगभग $minutes मिनट';
  }

  @override
  String get assessSkipAnyQuestion => 'कोई भी सवाल छोड़ें';

  @override
  String get assessBoundaryNote =>
      'स्क्रीनिंग का नतीजा निदान नहीं है। सिर्फ़ एक योग्य विशेषज्ञ ही निदान कर सकते हैं या इलाज की सलाह दे सकते हैं।';

  @override
  String get assessExpectPrivate =>
      'सिर्फ़ आपके लिए निजी। जब तक आप कोई नतीजा साझा करना न चुनें, आपके जवाब कोई नहीं देखता।';

  @override
  String get assessExpectPause =>
      'कभी भी रुकें। जवाब 7 दिन तक, किसी भी डिवाइस पर सेव रहते हैं।';

  @override
  String get assessExpectOnScreen =>
      'आपका नतीजा स्क्रीन पर दिखता है, कभी सूचना में नहीं।';

  @override
  String get assessBeforeYouStart => 'शुरू करने से पहले';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title। $detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return 'सवाल $code से लिए गए हैं, लाइसेंस के तहत इस्तेमाल किए गए हैं और हमारी क्लिनिकल टीम ने इनकी समीक्षा की है।';
  }

  @override
  String get assessSourceOwn =>
      'सवाल Mettafy की क्लिनिकल टीम ने सरल भाषा में लिखे हैं।';

  @override
  String get assessStartCheck => 'जाँच शुरू करें';

  @override
  String get assessTickToContinue =>
      'आगे बढ़ने के लिए पहले दो बॉक्स पर टिक करें।';

  @override
  String get assessHistoryNote =>
      'नतीजों की तुलना सिर्फ़ उसी जाँच के आपके अपने पिछले नतीजों से होती है। आप इनमें से कोई भी मिटा सकते हैं।';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · वर्शन $version';
  }

  @override
  String get assessDeleteTitle => 'यह नतीजा मिटाएँ?';

  @override
  String assessDeleteBody(String check, String date) {
    return '$date का $check नतीजा आपके इतिहास से और आपने जो कुछ भी साझा किया है, उससे हटा दिया जाएगा। इसे वापस नहीं लाया जा सकता।';
  }

  @override
  String get assessKeepIt => 'रहने दें';

  @override
  String get assessDelete => 'मिटाएँ';

  @override
  String get assessResultDeleted => 'नतीजा मिटा दिया गया';

  @override
  String get assessFilterAll => 'सभी';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge। मिटाने के लिए देर तक दबाएँ।';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return '$date का $check मिटाएँ';
  }

  @override
  String get assessNoResultsTitle => 'अभी कोई नतीजा नहीं';

  @override
  String get assessNoResultsBody =>
      'आपकी पहली जाँच के बाद नतीजे यहाँ दिखेंगे, ताकि आप देख सकें कि समय के साथ चीज़ें कैसे बदलती हैं।';

  @override
  String get assessTakeWellbeingCheck => 'सेहत की जाँच करें';

  @override
  String assessNoResultYetBody(String check) {
    return 'पहली बार $check करने के बाद आपका नतीजा यहाँ दिखेगा, ताकि आप देख सकें कि समय के साथ चीज़ें कैसे बदलती हैं।';
  }

  @override
  String assessTakeCheck(String check) {
    return '$check करें';
  }

  @override
  String get assessNewerInProgress => 'एक नई जाँच जारी है';

  @override
  String assessQuestionOf(int number, int total) {
    return 'सवाल $number / $total';
  }

  @override
  String get assessPause => 'रोकें';

  @override
  String assessQuestionAbout(String topic) {
    return 'विषय: $topic';
  }

  @override
  String get assessAnswerGroup => 'जवाब';

  @override
  String get assessSkipQuestion => 'यह सवाल छोड़ें';

  @override
  String get assessWhyAsked => 'मुझसे यह क्यों पूछा जा रहा है?';

  @override
  String get assessPreviousQuestion => 'पिछला सवाल';

  @override
  String get assessPauseTitle => 'यहाँ रुकें?';

  @override
  String get assessPauseNothingSaved =>
      'अभी कुछ सेव नहीं हुआ है। आप जब चाहें शुरू कर सकते हैं।';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'आपके $count जवाब 7 दिन तक सेव हैं। आप किसी भी डिवाइस पर सवाल $question से जारी रख सकते हैं।',
      one:
          'आपका एक जवाब 7 दिन तक सेव है। आप किसी भी डिवाइस पर सवाल $question से जारी रख सकते हैं।',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => 'जारी रखें';

  @override
  String get assessLeave => 'बाहर निकलें';

  @override
  String get assessSaveAndExit => 'सेव करें और बाहर निकलें';

  @override
  String get assessDiscardAnswers => 'मेरे जवाब मिटाएँ';

  @override
  String get assessExpiredTitle => 'निजता के लिए साइन आउट कर दिया गया';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'आप कुछ देर से दूर थे। आपके $count जवाब सेव हैं, और आप सीधे सवाल $question पर लौटेंगे।',
      one:
          'आप कुछ देर से दूर थे। आपका एक जवाब सेव है, और आप सीधे सवाल $question पर लौटेंगे।',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => 'फिर से लॉग इन करें';

  @override
  String get assessNotNow => 'अभी नहीं';

  @override
  String get assessSafetyTitle => 'हमें बताने के लिए धन्यवाद';

  @override
  String get assessSafetyBody =>
      'आपके एक जवाब में बताया गया है कि आपके मन में इस दुनिया में न रहने के, या खुद को चोट पहुँचाने के विचार आए हैं। यह बहुत भारी बोझ है, और आपको इसे अकेले नहीं उठाना है। किसी से बात करना अभी मदद कर सकता है।';

  @override
  String get assessSafetyTalkNow => 'अभी किसी से बात करें';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return 'मुफ़्त और गोपनीय · $crisisLine';
  }

  @override
  String get assessSafetyBookPro => 'विशेषज्ञ बुक करें';

  @override
  String get assessSafetyDanger =>
      'अगर आप तुरंत खतरे में हैं, तो स्थानीय आपातकालीन सेवाओं (112) से संपर्क करें।';

  @override
  String get assessSafetyPrivacy =>
      'आपका जवाब इसी जाँच के साथ रहता है, ताकि आपका नतीजा सही अगला कदम सुझा सके। जब तक आप न चाहें, इसे साझा नहीं किया जाता।';

  @override
  String get assessSafetyGetSupport => 'अभी सहायता पाएँ';

  @override
  String get assessSafetyContinue => 'जाँच जारी रखें';

  @override
  String get assessProcessingLabel => 'आपका नतीजा निकाला जा रहा है';

  @override
  String get assessProcessingOfflineTitle => 'आपके जवाब सेव हैं';

  @override
  String get assessProcessingTitle => 'आपके जवाब देखे जा रहे हैं';

  @override
  String get assessProcessingOfflineBody =>
      'आप ऑफ़लाइन हैं। आपके ऑनलाइन लौटते ही हम आपका नतीजा निकालेंगे। यह यहीं दिखेगा, कभी सूचना में नहीं।';

  @override
  String get assessProcessingBody =>
      'कुछ सेकंड। आपका नतीजा यहीं दिखेगा, कभी सूचना में नहीं।';

  @override
  String get assessTryAgain => 'फिर से कोशिश करें';

  @override
  String get assessShowResult => 'नतीजा दिखाएँ';

  @override
  String get assessPreviewTitle => 'आकलन की स्थितियों का प्रीव्यू';

  @override
  String get assessPreviewTypical => 'नतीजा · सामान्य दायरा';

  @override
  String get assessPreviewMild => 'नतीजा · थोड़ा बढ़ा हुआ';

  @override
  String get assessPreviewElevated => 'नतीजा · बढ़ा हुआ';

  @override
  String get assessPreviewIncomplete => 'नतीजा · अधूरा';

  @override
  String get assessPreviewReview => 'नतीजा · विशेषज्ञ समीक्षा';

  @override
  String get assessPreviewSafety => 'सवाल · सुरक्षा प्रतिक्रिया';

  @override
  String get assessPreviewSafetyDetail => 'सहारा देने वाली बीच की स्क्रीन';

  @override
  String get assessPreviewExpired => 'सवाल · सेशन खत्म';

  @override
  String get assessPreviewProcessing => 'प्रोसेस हो रहा है';

  @override
  String get assessPreviewLocked => 'विशेष स्क्रीनिंग · लॉक';

  @override
  String get assessPreviewLockedDetail => 'अनुमति नहीं';

  @override
  String get assessCentreIntro =>
      'छोटी स्क्रीनिंग जो दिखाती हैं कि आज आप कहाँ हैं। ये कभी निदान नहीं होतीं।';

  @override
  String get assessByArea => 'पहलू के हिसाब से';

  @override
  String get assessTitle => 'आकलन';

  @override
  String get assessHistoryTitle => 'आकलन का इतिहास';

  @override
  String assessSavedToast(int question) {
    return 'सेव हो गया। कभी भी सवाल $question से जारी रखें।';
  }

  @override
  String get assessLeaveTitle => 'सेव किए बिना निकलें?';

  @override
  String get assessLeaveBody =>
      'इस जाँच के आपके जवाब हटा दिए जाएँगे। इसे वापस नहीं लाया जा सकता।';

  @override
  String get assessDiscardAndLeave => 'मिटाएँ और निकलें';

  @override
  String assessSignedInToast(int question) {
    return 'साइन इन हो गया। आप वापस सवाल $question पर हैं।';
  }

  @override
  String get assessSeeMyResult => 'मेरा नतीजा देखें';

  @override
  String get assessNext => 'आगे';

  @override
  String get assessByAreaHeader => 'पहलू के हिसाब से';

  @override
  String get assessAssessments => 'आकलन';

  @override
  String get assessLatestResults => 'ताज़ा नतीजे';

  @override
  String get assessSeeAll => 'सभी देखें';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge';
  }

  @override
  String get assessBoundaryTitle => 'स्क्रीनिंग, निदान नहीं';

  @override
  String get assessBoundaryScoring =>
      'नतीजे तय और परखे हुए स्कोरिंग नियमों से निकाले जाते हैं, कभी AI से नहीं, और इनकी तुलना सिर्फ़ आपके अपने पिछले नतीजों से होती है।';

  @override
  String get assessFocusedScreenings => 'विशेष स्क्रीनिंग';

  @override
  String get assessAfterFirstConversation => 'पहली बातचीत के बाद';

  @override
  String get assessTakeItAgain => 'फिर से करें';

  @override
  String get assessHistoryVersionsNote =>
      'स्क्रीनिंग का नतीजा, निदान नहीं। वर्शन बताते हैं कि मंज़ूर किए गए कौन-से शब्द और स्कोरिंग इस्तेमाल हुए।';

  @override
  String get assessResultCrumb => 'नतीजा';

  @override
  String assessResultEyebrow(String date) {
    return 'स्क्रीनिंग का नतीजा · $date';
  }

  @override
  String get assessResultFooter =>
      'Mettafy मन की सेहत में साथ देता है। यह निदान नहीं करता।';

  @override
  String get assessMeansTitle => 'इसका मतलब क्या है';

  @override
  String get assessMeans1 =>
      'यह जाँच करने वाले ज़्यादातर लोगों की तुलना में आपके जवाब कहाँ हैं।';

  @override
  String assessMeans2(String when) {
    return '$when में चीज़ें कैसी रही हैं।';
  }

  @override
  String get assessMeans3 => 'यह चुनने की एक शुरुआत कि क्या मदद कर सकता है।';

  @override
  String get assessNotMeansTitle => 'इसका मतलब क्या नहीं है';

  @override
  String get assessNotMeans1 =>
      'यह निदान नहीं है। सिर्फ़ एक योग्य विशेषज्ञ ही निदान कर सकते हैं।';

  @override
  String get assessNotMeans2 =>
      'यह नहीं बता सकता कि आप ऐसा क्यों महसूस करते हैं।';

  @override
  String get assessNotMeans3 =>
      'यह स्थायी नहीं है। नतीजे अक्सर बदलते हैं, और आप इसे फिर से कर सकते हैं।';

  @override
  String get assessShareCardBody =>
      'ताकि आपको शुरू से सब समझाना न पड़े। सिर्फ़ आपकी सहमति से, और आप कभी भी रोक सकते हैं।';

  @override
  String assessChangeBetter(String date) {
    return '$date की तुलना में बेहतर: यह बदलाव मायने रखने जितना बड़ा है।';
  }

  @override
  String assessChangeWorse(String date) {
    return '$date की तुलना में कठिन: यह बदलाव मायने रखने जितना बड़ा है।';
  }

  @override
  String assessChangeSame(String date) {
    return '$date जैसा ही। छोटे उतार-चढ़ाव सामान्य हैं।';
  }

  @override
  String assessRecheckOn(String date) {
    return 'दोबारा जाँचने का अच्छा समय: $date।';
  }

  @override
  String get assessSuggestStart =>
      'सुझाया गया क्योंकि यह शुरुआत समझने का सबसे तेज़ तरीका है।';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return 'सुझाया गया क्योंकि $date की आपकी वेलबीइंग जाँच में $area उभरकर आया।';
  }

  @override
  String assessSuggestRecheck(String date) {
    return 'सुझाया गया क्योंकि $date की आपकी जाँच के बाद अब यह देखने का समय है कि चीज़ें कैसे बदली हैं।';
  }

  @override
  String get assessInsDailyLifeTopic =>
      'इन समस्याओं ने काम, घर के जीवन या दूसरों के साथ तालमेल को कितना कठिन बनाया है';

  @override
  String get assessHowDailyLife => 'दैनिक जीवन पर असर';

  @override
  String get assessTrendTitle => 'समय के साथ आपके परिणाम';

  @override
  String get assessTrendHigherBetter => 'ऊँचा होना बेहतर है।';

  @override
  String get assessTrendHigherHarder =>
      'ऊँचा होने का मतलब है कि समय कठिन रहा है।';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return '$from से $to तक $count परिणाम। नवीनतम: $value।';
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
  String get billPayOnWeb => 'फ़िलहाल वेब पर भुगतान करें।';

  @override
  String get billCheckoutLoadFailed =>
      'Razorpay का चेकआउट लोड नहीं हो पाया। अपना कनेक्शन देखें और फिर से कोशिश करें।';

  @override
  String get billCrisisAlwaysFree => 'संकट में मदद हमेशा मुफ़्त है।';

  @override
  String get billFewerThan20 => '20 से कम';

  @override
  String get billDemoPaymentLabel => 'डेमो भुगतान — कोई पैसा नहीं कटेगा';

  @override
  String billDemoBody(String amount) {
    return 'भुगतान डेमो मोड में हैं, इसलिए कुछ भी चार्ज नहीं होगा। चुनें कि $amount का यह भुगतान कैसे खत्म हो।';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return 'भुगतान डेमो मोड में हैं, इसलिए कुछ भी चार्ज नहीं होगा। चुनें कि $description के लिए $amount का यह भुगतान कैसे खत्म हो।';
  }

  @override
  String get billDemoSucceeds => 'भुगतान सफल';

  @override
  String get billDemoPending => 'भुगतान की पुष्टि अभी बाकी है';

  @override
  String get billDemoFails => 'भुगतान विफल';

  @override
  String get billWelcomePro => 'Mettafy Pro में आपका स्वागत है। धन्यवाद।';

  @override
  String get billPendingTitle => 'भुगतान की पुष्टि हो रही है';

  @override
  String get billPendingBody =>
      'इसमें एक मिनट तक लग सकता है। भुगतान की पुष्टि होते ही आपका प्लान शुरू हो जाएगा। अगर आपके खाते से पैसा कट गया है और एक घंटे में कुछ नहीं बदलता, तो वह अपने आप वापस आ जाएगा।';

  @override
  String get billLater => 'बाद में';

  @override
  String get billCheckAgain => 'फिर से जाँचें';

  @override
  String get billPaymentFailed =>
      'भुगतान नहीं हो पाया। आपसे कोई पैसा नहीं कटा है।';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle =>
      'लंबे समय की इनसाइट्स Mettafy Pro के साथ मिलती हैं';

  @override
  String get billUpgradeBody =>
      '3 महीने का व्यू और तिमाही रिपोर्ट Mettafy Pro के साथ मिलते हैं। हफ़्ता और महीना मुफ़्त रहते हैं।';

  @override
  String get billUpgradeBack => 'पिछला महीना दिखाएँ';

  @override
  String get billSeeMettafyPro => 'Mettafy Pro देखें';

  @override
  String billSaveWithPro(String amount) {
    return 'Pro के साथ $amount बचाएँ';
  }

  @override
  String billPlanCardPro(int pct) {
    return 'हर कंसल्टेशन पर $pct% छूट';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return 'हर कंसल्टेशन पर $pct% छूट · $date तक भुगतान हो चुका';
  }

  @override
  String get billGetMettafyPro => 'Mettafy Pro लें';

  @override
  String billPlanCardFree(int pct) {
    return 'कंसल्टेशन पर $pct% छूट और 3 महीने की इनसाइट्स';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return 'कंसल्टेशन पर $pct% छूट और 3 महीने की इनसाइट्स · $price/महीने से';
  }

  @override
  String billConsultNote(int pct) {
    return 'Pro सदस्य हर कंसल्टेशन पर $pct% बचाते हैं।';
  }

  @override
  String get billSeePro => 'Pro देखें';

  @override
  String billSavingsNote(String amount) {
    return 'Pro के साथ आप इस साल अपने कंसल्टेशन पर $amount बचा सकते थे।';
  }

  @override
  String get billOfferOptedOut =>
      'हम ऑफ़र फिर नहीं दिखाएँगे। Pro हमेशा सेटिंग्स → सब्सक्रिप्शन में मिलेगा।';

  @override
  String billOfferTitle(int pct) {
    return 'हर कंसल्टेशन पर $pct% बचाएँ';
  }

  @override
  String billOfferBody(int pct) {
    return 'Mettafy Pro हर बुकिंग पर $pct% छूट देता है और 3 महीने की इनसाइट्स खोलता है। आपके विशेषज्ञ को फिर भी उनकी पूरी फ़ीस मिलती है।';
  }

  @override
  String get billMonthly => 'मासिक';

  @override
  String get billAnnual => 'सालाना';

  @override
  String billPriceMonth(String price) {
    return '$price प्रति महीना';
  }

  @override
  String billPriceYear(String price) {
    return '$price प्रति साल';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return '$price प्रति साल · $monthly/महीना';
  }

  @override
  String billSavePercent(int pct) {
    return '$pct% बचाएँ';
  }

  @override
  String get billGetPro => 'Pro लें';

  @override
  String get billNotNow => 'अभी नहीं';

  @override
  String get billDontShowOffers => 'ऑफ़र न दिखाएँ';

  @override
  String get billCrisisFreeAnyPlan =>
      'संकट में मदद हमेशा मुफ़्त है, किसी भी प्लान पर।';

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
  String get capQuestionToday => 'आपका आज का दिन कैसा रहा?';

  @override
  String get capQuestionLookingForward =>
      'ऐसी कौन-सी एक चीज़ है जिसका आपको इंतज़ार है?';

  @override
  String get capVoiceCheckInTitle => 'आवाज़ से चेक-इन';

  @override
  String get capVideoConfirmTitle => 'वीडियो भी रिकॉर्ड करें?';

  @override
  String get capVideoConfirmBody =>
      'वीडियो सिर्फ़ इसी सेशन के लिए इस्तेमाल होता है और भावनाओं को पढ़ने के लिए कभी उसका विश्लेषण नहीं किया जाता। प्रोसेस होने के बाद इसे मिटा दिया जाता है, जब तक कि आपने रिकॉर्डिंग रखने का विकल्प न चुना हो। आप किसी भी समय कैमरा बंद कर सकते हैं।';

  @override
  String get capVideoConfirmTurnOn => 'वीडियो चालू करें';

  @override
  String get capNotNow => 'अभी नहीं';

  @override
  String get capMicrophone => 'माइक्रोफ़ोन';

  @override
  String get capMicrophoneHint => 'कुछ शब्द बोलें';

  @override
  String get capMicGood => 'आपकी आवाज़ आ रही है';

  @override
  String get capMicCheck => 'बहुत धीमी';

  @override
  String get capCamera => 'कैमरा';

  @override
  String get capCameraHint => 'इस चेक-इन के लिए वैकल्पिक';

  @override
  String get capCameraGood => 'काम कर रहा है';

  @override
  String get capCameraCheck => 'नहीं मिला';

  @override
  String get capQualityChecks => 'क्वालिटी जाँच';

  @override
  String get capCheckAgain => 'फिर से जाँचें';

  @override
  String get capQualityNote =>
      'शांत कमरा और एक जैसी रोशनी मदद करती है। इस जाँच के दौरान कुछ भी रिकॉर्ड नहीं होता, और इनमें से कोई भी चीज़ आपको आगे बढ़ने से नहीं रोकेगी।';

  @override
  String get capStartWithVoice => 'आवाज़ से शुरू करें';

  @override
  String get capUseVideo => 'वीडियो भी इस्तेमाल करें';

  @override
  String get capStepDeviceCheck => 'डिवाइस जाँच';

  @override
  String get capDeviceCheckTitle => 'चलिए आपका माइक्रोफ़ोन और कैमरा जाँच लें';

  @override
  String get capDiscardTitle => 'रोकें और मिटाएँ?';

  @override
  String get capDiscardBody =>
      'इस चेक-इन का कुछ भी नहीं रखा जाएगा। आप जब चाहें फिर कोशिश कर सकते हैं, या प्रश्नावली इस्तेमाल कर सकते हैं।';

  @override
  String get capDiscardConfirm => 'रोकें और मिटाएँ';

  @override
  String get capKeepRecording => 'रिकॉर्डिंग जारी रखें';

  @override
  String get capRecordingDiscarded => 'रिकॉर्डिंग मिटा दी गई';

  @override
  String get capNoiseHint =>
      'थोड़ा शोर है। जारी रखें, या किसी शांत जगह पर चले जाएँ।';

  @override
  String get capFramingHint =>
      'थोड़ा बीच में आएँ ताकि आपका चेहरा आउटलाइन के अंदर रहे।';

  @override
  String get capCameraOff => 'कैमरा बंद करें और आवाज़ से जारी रखें';

  @override
  String get capStartAgain => 'फिर से शुरू करें';

  @override
  String get capFinishRecording => 'रिकॉर्डिंग खत्म करें';

  @override
  String get capFinishQuestion => 'यह सवाल खत्म करें';

  @override
  String get capResumeRecording => 'रिकॉर्डिंग फिर शुरू करें';

  @override
  String get capPauseRecording => 'रिकॉर्डिंग रोकें';

  @override
  String capQuestionOf(int index, int total) {
    return 'सवाल $index / $total';
  }

  @override
  String get capRecordingTime => 'रिकॉर्डिंग का समय';

  @override
  String get capCameraPreviewCaption =>
      'कैमरा प्रीव्यू। अपना चेहरा आउटलाइन के अंदर रखें';

  @override
  String get capTalkHint =>
      'लगभग एक मिनट बात करें। कोई जवाब सही या गलत नहीं है।';

  @override
  String get capProcessing => 'प्रोसेस हो रहा है';

  @override
  String get capListeningBack => 'सुना जा रहा है';

  @override
  String get capProcessingKeep =>
      'लगभग 20 सेकंड। आपने रिकॉर्डिंग रखने का विकल्प चुना है, इसलिए यह 7 दिन तक रहेगी।';

  @override
  String get capProcessingDelete =>
      'लगभग 20 सेकंड। यह पूरा होते ही आपकी रिकॉर्डिंग मिटा दी जाएगी।';

  @override
  String get capSaveFailed => 'हम यह चेक-इन सेव नहीं कर पाए';

  @override
  String get capSimulatedNote =>
      'इस वर्शन में रिकॉर्डिंग सिम्युलेटेड है: अभी कोई आवाज़ या वीडियो आपके डिवाइस से बाहर नहीं जाता।';

  @override
  String get capBackToAssessments => 'आकलन पर लौटें';

  @override
  String get capBadgeOptional => 'वैकल्पिक';

  @override
  String get capBadgeExperimental => 'प्रयोग के तौर पर';

  @override
  String get capExplainLooksAtLead => 'यह किन चीज़ों को देखता है।';

  @override
  String get capExplainLooksAtBody =>
      'आपकी आवाज़ की रफ़्तार, ठहराव और ऊर्जा, जिनकी तुलना सिर्फ़ आपकी अपनी पिछली रिकॉर्डिंग से होती है।';

  @override
  String get capExplainNeverLead => 'यह क्या कभी नहीं करता।';

  @override
  String get capExplainNeverBody =>
      'यह आपके चेहरे से भावनाएँ नहीं पढ़ता, और कभी किसी भी चीज़ की संभावना या निदान नहीं बताता।';

  @override
  String get capExplainRecordingLead => 'रिकॉर्डिंग का क्या होता है।';

  @override
  String get capExplainRecordingBody =>
      'प्रोसेस होते ही इसे मिटा दिया जाता है, जब तक कि आप इसे रखना न चुनें।';

  @override
  String get capConsentVoice => 'इस चेक-इन के लिए मेरी आवाज़ रिकॉर्ड करें';

  @override
  String get capConsentVoiceHint => 'आगे बढ़ने के लिए ज़रूरी';

  @override
  String get capConsentVideo => 'वीडियो भी रिकॉर्ड करें';

  @override
  String get capConsentVideoHint =>
      'वैकल्पिक। सिर्फ़ इसी सेशन के लिए, भावनाओं के विश्लेषण के लिए कभी नहीं।';

  @override
  String get capConsentKeep => 'बाद में रिकॉर्डिंग रखें';

  @override
  String get capConsentKeepOn =>
      'चालू: 7 दिन तक रखी जाएगी, फिर मिटा दी जाएगी। चाहें तो कभी भी पहले मिटा दें।';

  @override
  String get capConsentKeepOff => 'बंद: प्रोसेस होते ही मिटा दी जाएगी';

  @override
  String capConsentShare(String name) {
    return 'सारांश $name के साथ साझा करें';
  }

  @override
  String get capConsentShareGeneric => 'सारांश अपने विशेषज्ञ के साथ साझा करें';

  @override
  String get capConsentShareOn =>
      'चालू: वे सारांश देखते हैं, रिकॉर्डिंग कभी नहीं';

  @override
  String get capConsentShareOff => 'बंद: सिर्फ़ आप इसे देख सकते हैं';

  @override
  String capNotSaved(String error) {
    return 'सेव नहीं हुआ: $error';
  }

  @override
  String get capPrivacyNote =>
      'रिकॉर्डिंग एन्क्रिप्ट की जाती हैं, कभी विज्ञापन के लिए इस्तेमाल नहीं होतीं, और जब तक आप चालू न करें, किसी विशेषज्ञ के साथ कभी साझा नहीं की जातीं।';

  @override
  String capStepTitle(int step, int total, String label) {
    return 'चरण $step / $total · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return 'चरण $step / $total';
  }

  @override
  String get capChecking => 'जाँच हो रही है…';

  @override
  String get capCameraPreview => 'कैमरा प्रीव्यू';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title: $status';
  }

  @override
  String get capLight => 'रोशनी';

  @override
  String get capLightGood => 'चेहरे पर एक जैसी रोशनी';

  @override
  String get capLightFix =>
      'थोड़ा अंधेरा है। हो सके तो खिड़की या लैंप की ओर मुँह करें।';

  @override
  String get capNoise => 'आसपास का शोर';

  @override
  String get capNoiseGood => 'काफ़ी शांत';

  @override
  String get capNoiseFix =>
      'कुछ शोर है। शांत जगह मदद करेगी, पर आप जारी रख सकते हैं।';

  @override
  String get capFraming => 'फ़्रेमिंग';

  @override
  String get capFramingGood => 'चेहरा आउटलाइन के अंदर है';

  @override
  String get capFramingFix => 'थोड़ा बीच में आएँ।';

  @override
  String capRecordingClock(String time) {
    return 'रिकॉर्डिंग · $time';
  }

  @override
  String capPausedClock(String time) {
    return 'रुका हुआ · $time';
  }

  @override
  String get capDismiss => 'हटाएँ';

  @override
  String get capLoadFailed => 'हम यह चेक-इन लोड नहीं कर पाए';

  @override
  String get capCheckConnection => 'अपना कनेक्शन देखें और फिर से कोशिश करें।';

  @override
  String get capEmptyTitle => 'अभी तक कोई चेक-इन नहीं';

  @override
  String get capEmptyBody =>
      'आवाज़ से चेक-इन वैकल्पिक हैं। जब आप एक करेंगे, उसका सारांश यहाँ दिखेगा।';

  @override
  String get capEmptyAction => 'चेक-इन शुरू करें';

  @override
  String get capNoticedEyebrow => 'हमने क्या देखा';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label: $value. $explain';
  }

  @override
  String get capMeaningEyebrow => 'इसका क्या मतलब हो सकता है';

  @override
  String get capCertaintyEyebrow => 'यह कितना पक्का है';

  @override
  String get capLimitsTitle => 'इस चेक-इन की सीमाएँ';

  @override
  String get capLimitExperimental =>
      'प्रयोग के तौर पर है, और क्लिनिकल टूल के रूप में प्रमाणित नहीं है।';

  @override
  String get capLimitAffectedBy =>
      'आसपास के शोर, सर्दी-ज़ुकाम और आपकी बोली जाने वाली भाषा से असर पड़ता है।';

  @override
  String get capLimitNoScore =>
      'कभी स्कोर या संभावना के रूप में नहीं दिखाया जाता, और कभी अकेले इसके आधार पर कोई नतीजा नहीं सुझाया जाता।';

  @override
  String get capNotADiagnosis =>
      'यह निदान नहीं है। सिर्फ़ एक योग्य विशेषज्ञ ही निदान कर सकते हैं या इलाज की सलाह दे सकते हैं।';

  @override
  String get capTalkSemantics => 'अपने AI साथी से इस बारे में बात करें';

  @override
  String get capAiCompanion => 'AI साथी';

  @override
  String get capTalkTitle => 'बात करके देखें';

  @override
  String get capTalkSubtitle => 'अपने AI साथी के साथ';

  @override
  String capRetentionNote(String note) {
    return '$note यह सारांश तब तक रहेगा जब तक आप इसे मिटा न दें।';
  }

  @override
  String get capKeptTitle => 'रिकॉर्डिंग 7 दिन के लिए रखी गई';

  @override
  String get capKeptBodyAfter7Days =>
      'आपने इसे रखना चुना। 7 दिन बाद यह अपने आप मिट जाएगी।';

  @override
  String capKeptBodyOn(String date) {
    return 'आपने इसे रखना चुना। यह $date को अपने आप मिट जाएगी।';
  }

  @override
  String get capDeleteNow => 'अभी मिटाएँ';

  @override
  String get capDeleteRecordingTitle => 'रिकॉर्डिंग मिटाएँ?';

  @override
  String get capDeleteRecordingBody =>
      'सारांश बना रहेगा। ऑडियो और कोई भी वीडियो तुरंत हटा दिए जाएँगे।';

  @override
  String get capDeleteRecordingConfirm => 'रिकॉर्डिंग मिटाएँ';

  @override
  String get capRecordingDeleted => 'रिकॉर्डिंग मिटा दी गई';

  @override
  String get capStopSharing => 'साझा करना बंद करें';

  @override
  String get capShareWithPro => 'विशेषज्ञ के साथ साझा करें';

  @override
  String get capSharingStopped => 'साझा करना बंद किया गया';

  @override
  String get capSummaryShared =>
      'सारांश आपके विशेषज्ञ के साथ साझा किया गया। रिकॉर्डिंग कभी साझा नहीं की जाती।';

  @override
  String get capDeleteCheckIn => 'यह चेक-इन मिटाएँ';

  @override
  String get capDelete => 'मिटाएँ';

  @override
  String get capDeleteCheckInTitle => 'यह चेक-इन मिटाएँ?';

  @override
  String get capDeleteCheckInBody =>
      'सारांश आपके अकाउंट से तुरंत और हमारे बैकअप से 30 दिनों के अंदर हटा दिया जाएगा। इसे वापस नहीं लाया जा सकता।';

  @override
  String get capDeletePermanently => 'हमेशा के लिए मिटाएँ';

  @override
  String get capKeepIt => 'रहने दें';

  @override
  String get capDeletedTitle => 'चेक-इन मिटा दिया गया';

  @override
  String get capDeletedBody =>
      'सारांश आपके अकाउंट से हट गया है, और 30 दिनों के अंदर हमारे बैकअप से भी हट जाएगा। बाकी कुछ नहीं बदलता: आपकी दिनचर्या और नतीजे पहले जैसे हैं।';

  @override
  String get capContinue => 'जारी रखें';

  @override
  String get capUseQuestionnaire => 'इसके बजाय प्रश्नावली इस्तेमाल करें';

  @override
  String get capIntroTitle => 'आवाज़ और वीडियो से चेक-इन';

  @override
  String get capIntroBody =>
      'जवाबों पर टैप करने के बजाय एक मिनट बात करें। कुछ लोगों को अपना हाल बोलकर बताना आसान लगता है।';

  @override
  String get capStepConsent => 'सहमति';

  @override
  String get capVoiceNeeded =>
      'इस चेक-इन के लिए आवाज़ की रिकॉर्डिंग ज़रूरी है। प्रश्नावली भी उतनी ही अच्छी तरह काम करती है।';

  @override
  String get capAgreeContinue => 'सहमत हूँ, जारी रखें';

  @override
  String get capConsentTitle => 'क्या रिकॉर्ड होगा, यह आप तय करते हैं';

  @override
  String get capConsentBody =>
      'सिर्फ़ पहला विकल्प ज़रूरी है। इनमें से किसी को भी बाद में सेटिंग्स में बदल सकते हैं।';

  @override
  String get capHowItWorks => 'यह कैसे काम करता है';

  @override
  String get capHowStep1 => 'क्या रिकॉर्ड होगा, इसके लिए सहमति दें';

  @override
  String get capHowStep2 => 'माइक्रोफ़ोन और कैमरे की छोटी-सी जाँच';

  @override
  String get capHowStep3 => 'दो सवालों के जवाब बोलकर दें, हर एक लगभग एक मिनट';

  @override
  String get capHowStep4 => 'एक छोटा सारांश पढ़ें, फिर उसे रखें या मिटा दें';

  @override
  String get capAssessmentsLink => 'आकलन';

  @override
  String get capWhatNext => 'आगे क्या';

  @override
  String get careNoTimesSoon => 'जल्द कोई समय नहीं';

  @override
  String get careScopeCardPsychiatrist =>
      'जाँच, निदान कर सकते हैं और दवा लिख सकते हैं।';

  @override
  String get careScopeCardClinical => 'जाँच और साइकोथेरेपी। दवा नहीं लिखते।';

  @override
  String get careScopeCardCounsellingPsych =>
      'जीवन के तनाव और रिश्तों के लिए बातचीत से थेरेपी। दवा नहीं लिखते।';

  @override
  String get careScopeCardCounsellor =>
      'सहारा देने वाली काउंसलिंग। निदान नहीं करते, दवा नहीं लिखते।';

  @override
  String get careExplainerPsychiatrist =>
      'एक मेडिकल डॉक्टर जो जाँच, निदान कर सकते हैं और दवा लिख सकते हैं, और थेरेपी भी दे सकते हैं।';

  @override
  String get careExplainerClinical =>
      'एक साइकोलॉजिस्ट जो जाँच करने और CBT जैसी व्यवस्थित मनोवैज्ञानिक थेरेपी देने के लिए प्रशिक्षित हैं। दवा नहीं लिखते।';

  @override
  String get careExplainerCounsellingPsych =>
      'एक साइकोलॉजिस्ट जो जीवन के तनाव, रिश्तों, दुख और बदलावों के लिए बातचीत से थेरेपी देते हैं। दवा नहीं लिखते, और क्लिनिकल जाँच के लिए आगे भेजते हैं।';

  @override
  String get careExplainerCounsellor =>
      'बात करने के लिए एक शांत, व्यावहारिक जगह देते हैं। क्लिनिशियन नहीं हैं: निदान नहीं करते, दवा नहीं लिखते, और क्लिनिकल जाँच की ज़रूरत हो तो आगे भेजते हैं।';

  @override
  String get careCanDoPsychiatrist =>
      'जाँच, निदान और दवा लिखना। थेरेपी भी दे सकते हैं।';

  @override
  String get careCanDoClinical => 'जाँच और व्यवस्थित मनोवैज्ञानिक थेरेपी।';

  @override
  String get careCanDoCounsellingPsych =>
      'जीवन के तनाव, रिश्तों और दुख के लिए बातचीत से थेरेपी।';

  @override
  String get careCanDoCounsellor =>
      'सुनना, सहारा देना और चीज़ों को सोचने-समझने में मदद करना।';

  @override
  String get careCannotDoPsychiatrist =>
      'आमतौर पर थेरेपिस्ट की तुलना में कम और छोटे फ़ॉलो-अप देते हैं।';

  @override
  String get careCannotDoClinical => 'दवा नहीं लिखते।';

  @override
  String get careCannotDoCounsellingPsych =>
      'दवा नहीं लिखते। क्लिनिकल जाँच के लिए आगे भेजते हैं।';

  @override
  String get careCannotDoCounsellor =>
      'क्लिनिशियन नहीं हैं। निदान नहीं करते, दवा नहीं लिखते।';

  @override
  String get careGoodWhenPsychiatrist =>
      'नींद, मूड या चिंता रोज़ के जीवन पर असर डाल रही है, या आप दवा के बारे में बात करना चाहते हैं।';

  @override
  String get careGoodWhenClinical =>
      'आप कई सेशन में पैटर्न समझना और कौशल सीखना चाहते हैं।';

  @override
  String get careGoodWhenCounsellingPsych =>
      'ज़िंदगी में कुछ भारी लग रहा है और आप बात करने के लिए एक व्यवस्थित जगह चाहते हैं।';

  @override
  String get careGoodWhenCounsellor =>
      'आप चाहते हैं कि कोई आपकी बात सुने, जब तक आप खुद को संभालते हैं।';

  @override
  String get carePluralPsychiatrists => 'मनोचिकित्सक';

  @override
  String get carePluralClinical => 'क्लिनिकल साइकोलॉजिस्ट';

  @override
  String get carePluralCounsellingPsych => 'काउंसलिंग साइकोलॉजिस्ट';

  @override
  String get carePluralCounsellors => 'काउंसलर';

  @override
  String get careQualificationMdPsychiatry => 'MD (मनोचिकित्सा)';

  @override
  String get careVerifiedRecently => 'हाल ही में';

  @override
  String careTimeRange(String start, String end) {
    return '$start से $end';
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
  String get careTomorrow => 'कल';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन में',
      one: '1 दिन में',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => '24 घंटे';

  @override
  String get careRefundPeriod => '5 से 7 कामकाजी दिनों';

  @override
  String get careWhenToday => 'आज';

  @override
  String get careWhenThisWeek => 'इस हफ़्ते';

  @override
  String get careWhenEvenings => 'शाम';

  @override
  String get careWhenWeekends => 'वीकेंड';

  @override
  String get careFeeAny => 'कोई भी फ़ीस';

  @override
  String careFeeUpTo(String amount) {
    return '$amount तक';
  }

  @override
  String get careGenderWoman => 'महिला';

  @override
  String get careGenderMan => 'पुरुष';

  @override
  String get careShareResultsLabel => 'मेरी स्क्रीनिंग के ताज़ा नतीजे';

  @override
  String get careShareResultsDescription =>
      'पूरी हुई जाँचों के स्कोर और दायरे। स्क्रीनिंग के नतीजे, निदान नहीं।';

  @override
  String get careShareTrendsLabel => 'मेरे चार हफ़्तों के ट्रेंड';

  @override
  String get careShareTrendsDescription =>
      'पिछले 28 दिनों का मूड, नींद और अभ्यास।';

  @override
  String get careShareAiSummaryLabel => 'AI साथी का एक सारांश';

  @override
  String get careShareAiSummaryDescription =>
      'एक छोटा सारांश जिसे आप पहले पढ़ सकते हैं। बातचीत खुद कभी नहीं।';

  @override
  String get careShareNothing => 'कुछ साझा नहीं';

  @override
  String get careShareResultsShort => 'स्क्रीनिंग के ताज़ा नतीजे';

  @override
  String get careShareTrendsShort => 'चार हफ़्तों के ट्रेंड';

  @override
  String get careShareAiSummaryShort => 'AI साथी का सारांश';

  @override
  String get careListSeparator => ', ';

  @override
  String get careTabUpcoming => 'आने वाले';

  @override
  String get careTabPast => 'पिछले';

  @override
  String get careTabCancelled => 'रद्द';

  @override
  String get careRatingHelpful => 'मददगार';

  @override
  String get careRatingMixed => 'मिला-जुला';

  @override
  String get careRatingNotHelpful => 'मददगार नहीं';

  @override
  String careReviewWeekOf(String date) {
    return 'समीक्षा · $date वाला हफ़्ता';
  }

  @override
  String get careYourProfessional => 'आपके विशेषज्ञ';

  @override
  String get careProNotFoundTitle => 'हमें ये विशेषज्ञ नहीं मिले';

  @override
  String get careProNotFoundBody =>
      'हो सकता है वे अब नई बुकिंग न ले रहे हों। खोज में दिखने वाले सभी लोग सत्यापित और उपलब्ध हैं।';

  @override
  String get careFindAProfessional => 'विशेषज्ञ खोजें';

  @override
  String get careAppointmentsTitle => 'अपॉइंटमेंट';

  @override
  String get careRemindersPrivacyNote =>
      'रिमाइंडर आपकी लॉक स्क्रीन पर कभी विशेषज्ञ का नाम नहीं दिखाते।';

  @override
  String get careAppointmentTitle => 'अपॉइंटमेंट';

  @override
  String get careAppointmentNotFoundTitle => 'हमें यह अपॉइंटमेंट नहीं मिला';

  @override
  String get careAppointmentNotFoundBody =>
      'हो सकता है इसका समय बदला गया हो या इसे हटा दिया गया हो।';

  @override
  String get careAllAppointments => 'सभी अपॉइंटमेंट';

  @override
  String get careBookingTitle => 'बुकिंग';

  @override
  String get careBookingClosePending => 'बंद करें, बुकिंग लंबित रहेगी';

  @override
  String get careBookingBackToReview => 'समीक्षा पर लौटें';

  @override
  String get careViewAppointment => 'अपॉइंटमेंट देखें';

  @override
  String get careBackToHome => 'होम पर लौटें';

  @override
  String get careYourAppointments => 'आपके अपॉइंटमेंट';

  @override
  String get careFilters => 'फ़िल्टर';

  @override
  String careFiltersOn(int count) {
    return 'फ़िल्टर, $count चालू';
  }

  @override
  String get careNoMatches => 'कोई मेल नहीं';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सत्यापित विशेषज्ञ',
      one: '1 सत्यापित विशेषज्ञ',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote =>
      'बुक किए जा सकने से पहले हर विशेषज्ञ का रजिस्ट्रेशन Mettafy जाँचता है।';

  @override
  String get careRemoveFromSaved => 'सेव से हटाएँ';

  @override
  String get careSaveProfile => 'प्रोफ़ाइल सेव करें';

  @override
  String get careSavedToList => 'आपकी सूची में सेव हुआ';

  @override
  String get careRemovedFromSaved => 'सेव से हटाया गया';

  @override
  String get careSeeAllAvailability => 'सारी उपलब्धता देखें';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return 'आपका केयर प्लान, $name द्वारा लिखा गया। $date को अपडेट हुआ';
  }

  @override
  String get careYourCarePlan => 'आपका केयर प्लान';

  @override
  String careWrittenByUpdated(String name, String date) {
    return '$name द्वारा लिखा गया · $date को अपडेट हुआ';
  }

  @override
  String get careOfflineTitle => 'आप ऑफ़लाइन हैं';

  @override
  String get careLoadFailedTitle => 'हम इसे लोड नहीं कर पाए';

  @override
  String get careCheckConnection => 'अपना कनेक्शन देखें और फिर से कोशिश करें।';

  @override
  String get careAppointmentMissingTitle => 'हमें वह अपॉइंटमेंट नहीं मिला';

  @override
  String get careAppointmentMissingBody =>
      'हो सकता है यह रद्द हो गया हो या इसका समय बदला गया हो।';

  @override
  String get careSearchHint => 'नाम, भाषा या परेशानी';

  @override
  String get careSearchLabel => 'नाम, भाषा या परेशानी से खोजें';

  @override
  String get careTypeOfProfessional => 'विशेषज्ञ का प्रकार';

  @override
  String get careKindAll => 'सभी';

  @override
  String get careClearFilters => 'फ़िल्टर हटाएँ';

  @override
  String get careClear => 'हटाएँ';

  @override
  String get careCredentialsVerified => 'योग्यता सत्यापित';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name, $kind. $scope अगला समय: $next. $languages. $fee';
  }

  @override
  String careKindQualification(String kind, String qualification) {
    return '$kind · $qualification';
  }

  @override
  String careNextSlot(String time) {
    return 'अगला: $time';
  }

  @override
  String get careKindGuideCardSemantics =>
      'पक्का नहीं कि किससे मिलें? हर तरह के विशेषज्ञ क्या कर सकते हैं और क्या नहीं';

  @override
  String get careNotSureWhoToSee => 'पक्का नहीं कि किससे मिलें?';

  @override
  String get careKindGuideCardBody =>
      'हर तरह के विशेषज्ञ क्या कर सकते हैं और क्या नहीं';

  @override
  String get careKindGuideTitle => 'मेरे लिए कौन-सा विशेषज्ञ सही है?';

  @override
  String get careKindGuideIntro =>
      'इनमें से कोई भी एक अच्छा पहला कदम है। अगर आप पक्का नहीं हैं, तो कोई काउंसलर या साइकोलॉजिस्ट तय करने में मदद कर सकते हैं और आपको आगे भेज सकते हैं।';

  @override
  String get careClinician => 'क्लिनिशियन';

  @override
  String get careNotAClinician => 'क्लिनिशियन नहीं';

  @override
  String careSeeKind(String kinds) {
    return '$kinds देखें';
  }

  @override
  String get careNeedHelpNowLead => 'अभी मदद चाहिए? ';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return 'तुरंत मदद इस्तेमाल करें, या $crisisLine पर कॉल करें। यह मुफ़्त है और हमेशा उपलब्ध है।';
  }

  @override
  String get careFilterProfessional => 'विशेषज्ञ';

  @override
  String get careFilterConsultationType => 'कंसल्टेशन का प्रकार';

  @override
  String get careFilterLanguage => 'भाषा';

  @override
  String get careFilterWhen => 'कब';

  @override
  String get careFilterFee => 'प्रति सेशन फ़ीस';

  @override
  String get careFilterPreferToSee => 'मुझे इनसे मिलना बेहतर लगेगा';

  @override
  String get careNoPreference => 'कोई पसंद नहीं';

  @override
  String get careClearAll => 'सब हटाएँ';

  @override
  String get careNoMatchesYet => 'अभी कोई मेल नहीं';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count विशेषज्ञ दिखाएँ',
      one: '1 विशेषज्ञ दिखाएँ',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return '“$query” से कुछ नहीं मिला। कोई नाम, भाषा या नींद जैसी कोई परेशानी आज़माएँ।';
  }

  @override
  String careNoResultsFilters(String filters) {
    return '$filters, ये सब एक साथ चुनने पर इस हफ़्ते कोई नहीं मिला। एक फ़िल्टर ढीला करने से अक्सर मदद मिलती है।';
  }

  @override
  String get careNoResultsTitle => 'इन सभी फ़िल्टर से कोई मेल नहीं खाता';

  @override
  String get careClearSearch => 'खोज हटाएँ';

  @override
  String careRemoveFilter(String filter) {
    return '“$filter” हटाएँ';
  }

  @override
  String get careClearAllFilters => 'सभी फ़िल्टर हटाएँ';

  @override
  String careListAnd(String items, String last) {
    return '$items और $last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count समीक्षाओं',
      one: '1 समीक्षा',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years साल',
      one: '1 साल',
    );
    return '$_temp0 से $rating · $_temp1 का अनुभव';
  }

  @override
  String careWhatKindDoes(String kind) {
    return '$kind क्या करते हैं';
  }

  @override
  String get careCompareKinds => 'विशेषज्ञों के प्रकारों की तुलना करें';

  @override
  String get careCredentials => 'योग्यता';

  @override
  String get careQualification => 'डिग्री';

  @override
  String get careRegistration => 'रजिस्ट्रेशन';

  @override
  String get careVerifiedByMettafy => 'Mettafy द्वारा सत्यापित';

  @override
  String get careExperience => 'अनुभव';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count साल',
      one: '1 साल',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => 'भाषाएँ';

  @override
  String get careBasedIn => 'स्थान';

  @override
  String careBasedInValue(String city) {
    return '$city · पूरे भारत में लोगों से ऑनलाइन मिलते हैं';
  }

  @override
  String get careConsultations => 'कंसल्टेशन';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · $minutes मिनट';
  }

  @override
  String careFreeCancelBefore(String window) {
    return 'शुरू होने से $window पहले तक रद्द करना या समय बदलना मुफ़्त है।';
  }

  @override
  String get careAbout => 'परिचय';

  @override
  String get careNextAvailable => 'अगला उपलब्ध समय';

  @override
  String get careNoOpenTimesThreeWeeks =>
      'अगले तीन हफ़्तों में कोई खाली समय नहीं।';

  @override
  String get careWhatPeopleSay => 'लोग क्या कहते हैं';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count समीक्षाओं',
      one: '1 समीक्षा',
    );
    return '$_temp0 से 5 में से $rating रेटिंग';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote =>
      'समीक्षाएँ उन लोगों की हैं जिन्होंने सेशन पूरा किया। नाम कभी नहीं दिखाए जाते।';

  @override
  String careQuoted(String text) {
    return '“$text”';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return 'बुकिंग · चरण $step / $total';
  }

  @override
  String careStepOf(int step, int total) {
    return 'चरण $step / $total';
  }

  @override
  String get careMorning => 'सुबह';

  @override
  String get careAfternoon => 'दोपहर';

  @override
  String get careEvening => 'शाम';

  @override
  String get carePreviousWeek => 'पिछला हफ़्ता';

  @override
  String get careNextWeek => 'अगला हफ़्ता';

  @override
  String get careDotMeansOpen => 'बिंदु का मतलब है कि उस दिन खाली समय हैं।';

  @override
  String careSlotJustBooked(String time) {
    return '$time अभी-अभी किसी और ने बुक कर लिया';
  }

  @override
  String get careSlotJustBookedBody =>
      'आपसे कोई पैसा नहीं कटा है। नीचे कोई दूसरा समय चुनें।';

  @override
  String get careDismiss => 'हटाएँ';

  @override
  String get careThatDidntWork => 'यह काम नहीं किया';

  @override
  String careNoTimesLeftOn(String weekday) {
    return '$weekday को कोई समय नहीं बचा';
  }

  @override
  String get carePickDayWithDot =>
      'बिंदु वाला कोई दिन चुनें, या अगला हफ़्ता देखें।';

  @override
  String get careTimesInIst =>
      'समय आपके टाइम ज़ोन, भारतीय मानक समय (IST) में दिखाए गए हैं।';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time, बुक हो चुका';
  }

  @override
  String get careShareBeforeSession => 'सेशन से पहले साझा करें';

  @override
  String careShareConsentNote(String name) {
    return '$name क्या देख सकते हैं, यह आप चुनते हैं, और आप कभी भी साझा करना बंद कर सकते हैं। Mettafy से और कुछ साझा नहीं होता।';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => 'कंसल्टेशन फ़ीस';

  @override
  String get careProSaving => 'Pro बचत';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => 'टैक्स और शुल्क';

  @override
  String get careIncluded => 'शामिल';

  @override
  String get careYouPay => 'आप भुगतान करेंगे';

  @override
  String get careProSavingNote =>
      'बचत का खर्च Mettafy उठाता है: आपके विशेषज्ञ को फिर भी उनकी पूरी फ़ीस मिलती है।';

  @override
  String get carePaymentPending => 'भुगतान लंबित';

  @override
  String get careStatusCancelled => 'रद्द';

  @override
  String get careStatusCompleted => 'पूरा हुआ';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · $minutes मिनट · $name';
  }

  @override
  String get careCheckPayment => 'भुगतान जाँचें';

  @override
  String get careJoinNow => 'अभी जुड़ें';

  @override
  String careJoinOpensBefore(int minutes) {
    return '$minutes मिनट पहले जुड़ सकेंगे';
  }

  @override
  String get careDetails => 'विवरण';

  @override
  String get careBookAgain => 'फिर से बुक करें';

  @override
  String get careGiveFeedback => 'फ़ीडबैक दें';

  @override
  String get careBookAnotherTime => 'दूसरा समय बुक करें';

  @override
  String get careEmptyUpcomingTitle => 'अभी कुछ बुक नहीं है';

  @override
  String get careEmptyUpcomingBody =>
      'जब आप कंसल्टेशन बुक करेंगे, वह यहाँ दिखेगा, शुरू होने से पहले रिमाइंडर के साथ।';

  @override
  String get careEmptyPastTitle => 'कोई पिछला कंसल्टेशन नहीं';

  @override
  String get careEmptyPastBody => 'आपके हो चुके सेशन यहाँ दिखेंगे।';

  @override
  String get careEmptyCancelledTitle => 'कुछ रद्द नहीं हुआ';

  @override
  String get careEmptyCancelledBody =>
      'रद्द किए गए अपॉइंटमेंट और उनके रिफ़ंड यहाँ दिखते हैं।';

  @override
  String get careChooseTimeToContinue => 'आगे बढ़ने के लिए समय चुनें';

  @override
  String get careConfirmNewTime => 'नया समय पक्का करें';

  @override
  String carePayAndConfirm(String amount) {
    return '$amount का भुगतान करें और पक्का करें';
  }

  @override
  String get careContinue => 'जारी रखें';

  @override
  String get carePayOnWeb => 'फ़िलहाल वेब पर भुगतान करें।';

  @override
  String get carePaymentsUnavailable =>
      'भुगतान अभी उपलब्ध नहीं हैं। कुछ भी चार्ज नहीं हुआ है।';

  @override
  String careMoveAppointmentWith(String name) {
    return '$name के साथ अपना अपॉइंटमेंट बदलें';
  }

  @override
  String careChooseTimeWith(String name) {
    return '$name के साथ समय चुनें';
  }

  @override
  String careCurrently(String when) {
    return 'अभी: $when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return 'शुरू होने से $window पहले तक समय बदलना मुफ़्त है।';
  }

  @override
  String careWhatShouldSee(String name) {
    return 'आप $name को क्या दिखाना चाहेंगे?';
  }

  @override
  String careShareStepIntro(String name) {
    return '$name सिर्फ़ वही देखते हैं जो आप यहाँ चालू करते हैं, और सिर्फ़ इस कंसल्टेशन के लिए। साझा करना वैकल्पिक है; सेशन दोनों तरह से होता है।';
  }

  @override
  String get careNeverShared => 'कभी साझा नहीं होता';

  @override
  String get careNeverSharedAi => 'AI साथी के साथ आपकी बातचीत';

  @override
  String get careNeverSharedJournal => 'डायरी की एंट्री और आवाज़ की रिकॉर्डिंग';

  @override
  String get careNeverSharedOther => 'दूसरे अपॉइंटमेंट की कोई भी चीज़';

  @override
  String get careNoteLabel =>
      'कुछ जिसके बारे में आप बात करना चाहें? (वैकल्पिक)';

  @override
  String get careNoteHint =>
      'जैसे: एक डेडलाइन के बाद से नींद और मुश्किल हो गई है';

  @override
  String get careNoteHelper =>
      'सिर्फ़ आपके लिए निजी। आपके अपॉइंटमेंट पर दिखता है ताकि आपको याद रहे।';

  @override
  String get careCheckNewTime => 'नया समय जाँचें';

  @override
  String get careReviewAndPay => 'समीक्षा करें और भुगतान करें';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · $minutes मिनट';
  }

  @override
  String careMovingFrom(String when) {
    return '$when से बदल रहे हैं';
  }

  @override
  String careSharingWith(String name) {
    return '$name के साथ साझा कर रहे हैं';
  }

  @override
  String get careChange => 'बदलें';

  @override
  String careProEndsBeforeSession(String date) {
    return 'आपका Pro प्लान $date को, इस सेशन से पहले खत्म हो रहा है। छूट इसलिए लागू है क्योंकि आप अभी भुगतान कर रहे हैं।';
  }

  @override
  String get carePayWith => 'भुगतान का तरीका';

  @override
  String get careRazorpayCheckout => 'Razorpay सुरक्षित चेकआउट';

  @override
  String get carePayDemoNote =>
      'भुगतान डेमो मोड में हैं। भुगतान कैसे खत्म हो, यह आप चुनते हैं; कुछ भी चार्ज नहीं होता।';

  @override
  String get carePayWebOnlyNote =>
      'फ़िलहाल वेब पर भुगतान करें। Razorpay चेकआउट Mettafy के ब्राउज़र वर्शन में खुलता है।';

  @override
  String get carePayRazorpayNote =>
      'कार्ड, UPI, नेट बैंकिंग या वॉलेट। आप भुगतान की जानकारी Razorpay पर डालते हैं, Mettafy में कभी नहीं।';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return 'भुगतान के दौरान आपका स्लॉट $minutes मिनट के लिए रोका गया है।';
  }

  @override
  String get careAddedToCalendar =>
      'आपके कैलेंडर में जोड़ दिया गया। इवेंट का नाम सिर्फ़ “अपॉइंटमेंट” है।';

  @override
  String get careTryAnotherMethod => 'दूसरा तरीका आज़माएँ';

  @override
  String get careTryAgain => 'फिर से कोशिश करें';

  @override
  String get carePaymentFailedTitle => 'भुगतान नहीं हो पाया';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return 'आपसे कोई पैसा नहीं कटा है। $name के साथ आपका स्लॉट $minutes मिनट और रोका गया है।';
  }

  @override
  String get carePaymentConfirmingTitle => 'भुगतान की पुष्टि हो रही है';

  @override
  String get carePaymentConfirmingBody =>
      'इसमें एक मिनट तक लग सकता है। कृपया यह स्क्रीन खुली रखें; आपका स्लॉट रोका गया है।';

  @override
  String get careCheckStatus => 'स्थिति देखें';

  @override
  String get careNeedHelpWithPayment => 'भुगतान में मदद चाहिए?';

  @override
  String get careHelpWithPayment => 'भुगतान में मदद';

  @override
  String get careHelpWithPaymentBody =>
      'अगर आपके खाते से पैसा कट गया है लेकिन एक घंटे में बुकिंग पक्की नहीं होती, तो पैसा अपने आप वापस हो जाता है। आप सेटिंग्स से, भुगतान के समय के साथ, सहायता टीम को भी लिख सकते हैं।';

  @override
  String careMovedTo(String weekday, String time) {
    return '$weekday, $time पर बदला गया';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when। $name को बता दिया गया है। आपने जो कुछ भी साझा करना चुना था, वह वैसा ही रहेगा।';
  }

  @override
  String get careAddToCalendar => 'कैलेंडर में जोड़ें';

  @override
  String get careYouAreBooked => 'आपकी बुकिंग हो गई';

  @override
  String get careBookedBody =>
      'हमने विवरण आपके ईमेल पर भेज दिए हैं। अपॉइंटमेंट के बारे में कुछ भी आपकी लॉक स्क्रीन पर नहीं दिखेगा।';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · $minutes मिनट';
  }

  @override
  String careSharingSummary(String items) {
    return 'साझा: $items';
  }

  @override
  String get careStatusConfirmed => 'पक्का';

  @override
  String get carePaymentHeldBody =>
      'आपका स्लॉट रोका गया है। इसमें एक मिनट तक लग सकता है; पक्का होने पर हम आपको बताएँगे।';

  @override
  String get carePaymentReceived => 'भुगतान मिल गया। आपकी बुकिंग हो गई।';

  @override
  String get carePaymentStillConfirming =>
      'पुष्टि अभी जारी है। हम आपको बताएँगे।';

  @override
  String careRangeMode(String range, String mode) {
    return '$range · $mode';
  }

  @override
  String careKindLanguages(String kind, String languages) {
    return '$kind · $languages';
  }

  @override
  String get careJoinAfterPayment => 'भुगतान पक्का होने के बाद जुड़ सकेंगे';

  @override
  String get careJoinConsultation => 'कंसल्टेशन से जुड़ें';

  @override
  String careJoinOpensAt(String time) {
    return '$time से जुड़ सकेंगे';
  }

  @override
  String get careTestCameraMic => 'कैमरा और माइक्रोफ़ोन जाँचें';

  @override
  String get careBeforeYouJoin => 'जुड़ने से पहले';

  @override
  String get careNoteWhatToTalkAbout =>
      'जिस बारे में बात करना चाहते हैं, लिख लें';

  @override
  String careYourNoteValue(String note) {
    return 'आपका नोट: $note';
  }

  @override
  String get careHowToPrepare => 'तैयारी कैसे करें';

  @override
  String get careReschedule => 'समय बदलें';

  @override
  String get careCancel => 'रद्द करें';

  @override
  String get careCancelAppointment => 'अपॉइंटमेंट रद्द करें';

  @override
  String careFreeCancelUntil(String when) {
    return '$when तक रद्द करना या समय बदलना मुफ़्त है। उसके बाद फ़ीस वापस नहीं होती।';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return 'शुरू होने में $window से कम बचे हैं, इसलिए रद्द करने पर फ़ीस वापस नहीं होगी। आप फिर भी एक बार समय बदल सकते हैं।';
  }

  @override
  String get careLockScreenNote =>
      'इस अपॉइंटमेंट के बारे में कुछ भी आपकी लॉक स्क्रीन पर नहीं दिखता। रिमाइंडर में सिर्फ़ “आपका एक अपॉइंटमेंट है” लिखा होता है।';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · $minutes मिनट';
  }

  @override
  String get careHowWasIt => 'कैसा रहा?';

  @override
  String get careThanksForFeedback => 'आपके फ़ीडबैक के लिए धन्यवाद';

  @override
  String get careBookFollowUp => 'फ़ॉलो-अप बुक करें';

  @override
  String get careWhatYouShared => 'आपने क्या साझा किया';

  @override
  String get careNothingIsShared => 'कुछ भी साझा नहीं है';

  @override
  String careStillShared(String items) {
    return 'अब भी साझा: $items';
  }

  @override
  String get careStop => 'रोकें';

  @override
  String careNoLongerSees(String name) {
    return '$name अब आपकी साझा की गई चीज़ें नहीं देख सकते।';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return '$name की ओर से आपका केयर प्लान';
  }

  @override
  String get careCancelledTitle => 'आपका अपॉइंटमेंट रद्द हो गया है';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$when, $name के साथ। आपका $amount का रिफ़ंड $period में आपके मूल भुगतान तरीके में पहुँच जाएगा।';
  }

  @override
  String get careTipQuietPlace =>
      'कोई शांत, निजी जगह ढूँढें और हो सके तो हेडफ़ोन इस्तेमाल करें।';

  @override
  String get careTipWifi =>
      'हो सके तो Wi-Fi पर जुड़ें। कमज़ोर कनेक्शन पर सिर्फ़ ऑडियो ठीक चलता है।';

  @override
  String get careTipJotDown =>
      'दो-तीन बातें लिख लें जिनके बारे में आप सबसे ज़्यादा बात करना चाहते हैं।';

  @override
  String get careTipMedicines =>
      'अगर ज़रूरी हो, तो आप जो दवाएँ लेते हैं उनकी सूची साथ रखें।';

  @override
  String careNothingPreparedOk(String name) {
    return 'बिना किसी तैयारी के आना भी ठीक है। $name बातचीत को आगे बढ़ाएँगे।';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text. $action';
  }

  @override
  String careWhatCanSee(String name) {
    return '$name क्या देख सकते हैं';
  }

  @override
  String careManageSharingBody(String name) {
    return 'जैसे ही आप कोई चीज़ बंद करते हैं, $name की पहुँच खत्म हो जाती है। वे जो क्लिनिकल नोट्स लिखते हैं, वे उनके हैं; आप जो साझा करते हैं, वह आपका रहता है।';
  }

  @override
  String get careDone => 'हो गया';

  @override
  String get careStopSharingEverything => 'सब कुछ साझा करना बंद करें';

  @override
  String get careStarterSleep => 'हाल में नींद ज़्यादा मुश्किल रही है';

  @override
  String get careStarterWorry => 'काम के बाद की चिंता';

  @override
  String get careStarterMedication => 'दवा के बारे में सवाल';

  @override
  String get careStarterScreening => 'स्क्रीनिंग के नतीजे का मतलब';

  @override
  String get careWhatToTalkAbout => 'आप किस बारे में बात करना चाहेंगे?';

  @override
  String get careNotePrivate =>
      'यह नोट सिर्फ़ आपके लिए निजी है। चाहें तो सेशन में इसका ज़िक्र करें।';

  @override
  String get careYourNote => 'आपका नोट';

  @override
  String get careNoteFewWords => 'कुछ शब्द काफ़ी हैं';

  @override
  String get careSaveNote => 'नोट सेव करें';

  @override
  String get careNoteSaved => 'नोट सेव हुआ';

  @override
  String get careCancelThisTitle => 'यह अपॉइंटमेंट रद्द करें?';

  @override
  String careCancelRefundBody(String amount) {
    return 'आप मुफ़्त रद्द करने की अवधि में हैं, इसलिए $amount आपके मूल भुगतान तरीके में वापस कर दिए जाएँगे।';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return 'शुरू होने में $window से कम बचे हैं, इसलिए फ़ीस वापस नहीं होगी। एक बार समय बदलना अब भी मुफ़्त है।';
  }

  @override
  String get careKeepAppointment => 'मेरा अपॉइंटमेंट रहने दें';

  @override
  String get careRescheduleInstead => 'इसके बजाय समय बदलें';

  @override
  String get careCancelFailed =>
      'हम इसे रद्द नहीं कर पाए। थोड़ी देर में फिर कोशिश करें।';

  @override
  String careCancelDone(String name) {
    return 'अपॉइंटमेंट रद्द हो गया। $name को बता दिया गया है।';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return 'हर कंसल्टेशन से $minutes मिनट पहले जुड़ सकते हैं। हर विशेषज्ञ क्या देख सकते हैं, यह आप तय करते हैं।';
  }

  @override
  String get careCarePlan => 'केयर प्लान';

  @override
  String get careAppointmentNotFoundBodyWeb =>
      'हो सकता है इसका समय बदला गया हो या इसे हटा दिया गया हो। आपके बाकी अपॉइंटमेंट नीचे हैं।';

  @override
  String get careBook => 'बुक करें';

  @override
  String get careBackToProfile => 'प्रोफ़ाइल पर लौटें';

  @override
  String get careBack => 'वापस';

  @override
  String get careYourBooking => 'आपकी बुकिंग';

  @override
  String get careSummaryWhen => 'कब';

  @override
  String get careNotChosenYet => 'अभी नहीं चुना';

  @override
  String get careSummaryConsultation => 'कंसल्टेशन';

  @override
  String get careSummarySharing => 'साझा करना';

  @override
  String get careFindWebSubtitle =>
      'मनोचिकित्सक, साइकोलॉजिस्ट और काउंसलर, हर एक सत्यापित। हर प्रोफ़ाइल बताती है कि वे विशेषज्ञ क्या कर सकते हैं और क्या नहीं।';

  @override
  String careFiltersCount(int count) {
    return 'फ़िल्टर · $count';
  }

  @override
  String carePreviewOf(String name) {
    return '$name का प्रीव्यू';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · $minutes मिनट';
  }

  @override
  String get careViewFullProfile => 'पूरी प्रोफ़ाइल देखें';

  @override
  String get careNoPlanTitle => 'अभी कोई केयर प्लान नहीं';

  @override
  String get careNoPlanBody =>
      'कंसल्टेशन के बाद, कोई मनोचिकित्सक या साइकोलॉजिस्ट यहाँ आपके साथ एक प्लान साझा कर सकते हैं।';

  @override
  String carePlanWebSubtitle(String name) {
    return '$name द्वारा लिखा गया। सिर्फ़ पढ़ने के लिए: Mettafy इसे निभाने में आपकी मदद करता है, और इसे कभी नहीं बदलता।';
  }

  @override
  String get careWrittenByClinician => 'आपके क्लिनिशियन द्वारा लिखा गया';

  @override
  String get careReadOnly => 'सिर्फ़ पढ़ने के लिए';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · $date को अपडेट हुआ';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return 'सिर्फ़ $name यह प्लान बदल सकते हैं। Mettafy और AI साथी की ओर से आपको इसकी याद दिलाई जा सकती है, लेकिन इसमें कभी बदलाव नहीं किया जाता।';
  }

  @override
  String get careThePlan => 'प्लान';

  @override
  String careInAuthorsWords(String name) {
    return '$name के शब्दों में';
  }

  @override
  String get careGoalsFourWeeks => 'अगले चार हफ़्तों के लक्ष्य';

  @override
  String get careFollowUpTasks => 'फ़ॉलो-अप काम';

  @override
  String careTasksDoneOf(int done, int total) {
    return 'आपके $total में से $done पूरे';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {
      'true': ', पूरा',
      'other': '',
    });
    return '$title, आपके लिए, $due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return 'आप · $due';
  }

  @override
  String careOpenTask(String title) {
    return '$title खोलें';
  }

  @override
  String careTaskTheirsSemantics(String title, String name, String due) {
    return '$title, $name के लिए, $due';
  }

  @override
  String careTaskNameDue(String name, String due) {
    return '$name · $due';
  }

  @override
  String get careTickingNote =>
      'किसी काम पर टिक करने से आपकी प्रगति दर्ज होती है। इससे प्लान नहीं बदलता।';

  @override
  String get careNextReview => 'अगली समीक्षा';

  @override
  String careReviewNotBooked(String when) {
    return '$when · अभी बुक नहीं';
  }

  @override
  String careBookedFor(String when) {
    return '$when के लिए बुक';
  }

  @override
  String get careFindATime => 'समय ढूँढें';

  @override
  String get careBetweenSessions => 'सेशन के बीच';

  @override
  String get careHelpNow => 'तुरंत मदद';

  @override
  String get careQuestionsAboutPlan =>
      'प्लान के बारे में सवाल हैं? उन्हें अपने अगले कंसल्टेशन में पूछें।';

  @override
  String get careLeaveConsultationTitle => 'कंसल्टेशन छोड़ें?';

  @override
  String careLeaveConsultationBody(String time) {
    return 'आप $time तक अपने अपॉइंटमेंट से फिर से जुड़ सकते हैं।';
  }

  @override
  String get careStay => 'रुकें';

  @override
  String get careLeave => 'छोड़ें';

  @override
  String get careYourCameraPreview => 'आपके कैमरे का प्रीव्यू';

  @override
  String get careCameraNotAvailable => 'कैमरा उपलब्ध नहीं';

  @override
  String get careStartingCamera => 'आपका कैमरा शुरू हो रहा है…';

  @override
  String get careCameraIsOff => 'कैमरा बंद है';

  @override
  String get careCouldntConnect => 'हम आपको जोड़ नहीं पाए';

  @override
  String get careCameraNotWorkingTitle => 'आपका कैमरा काम नहीं कर रहा';

  @override
  String careCameraNotWorkingBody(String name) {
    return 'जब तक आप इसे ठीक करते हैं, आप सिर्फ़ ऑडियो से जुड़ सकते हैं। $name को बताया जाएगा कि आप ऑडियो पर हैं।';
  }

  @override
  String get careCheckCameraMic => 'अपना कैमरा और माइक्रोफ़ोन जाँचें';

  @override
  String get careReadyToJoin => 'जुड़ने के लिए तैयार?';

  @override
  String get careDeviceCheckNote =>
      'कुछ भी रिकॉर्ड या भेजा नहीं जाता। यह सिर्फ़ आपके डिवाइस जाँचता है।';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$when, $name के साथ। सेशन कभी रिकॉर्ड नहीं होते।';
  }

  @override
  String get careMicPickingUp => 'माइक्रोफ़ोन आवाज़ पकड़ रहा है';

  @override
  String get careMicIsOff => 'माइक्रोफ़ोन बंद है';

  @override
  String get careMuteMic => 'माइक्रोफ़ोन म्यूट करें';

  @override
  String get careUnmuteMic => 'माइक्रोफ़ोन अनम्यूट करें';

  @override
  String get careTurnCameraOff => 'कैमरा बंद करें';

  @override
  String get careTurnCameraOn => 'कैमरा चालू करें';

  @override
  String get careJoinWithAudio => 'ऑडियो से जुड़ें';

  @override
  String get careTestCameraAgain => 'कैमरा फिर से जाँचें';

  @override
  String get careEverythingWorks => 'सब कुछ काम कर रहा है';

  @override
  String get careMyCameraNotWorking => 'मेरा कैमरा काम नहीं कर रहा';

  @override
  String get careClose => 'बंद करें';

  @override
  String get careDeviceCheck => 'डिवाइस जाँच';

  @override
  String get careVideoConsultation => 'वीडियो कंसल्टेशन';

  @override
  String get careNetGood => 'अच्छा कनेक्शन';

  @override
  String get careNetWeak => 'कमज़ोर कनेक्शन';

  @override
  String get careNetReconnecting => 'फिर से जुड़ रहे हैं';

  @override
  String carePrivateSessionElapsed(String clock) {
    return 'निजी सेशन, $clock बीत चुके';
  }

  @override
  String get carePrivateSession => 'निजी सेशन';

  @override
  String carePrivateClock(String clock) {
    return 'निजी · $clock';
  }

  @override
  String get carePrivate => 'निजी';

  @override
  String careNetSemantics(String status) {
    return '$status। कनेक्शन का विवरण';
  }

  @override
  String careVideoOf(String name) {
    return '$name का वीडियो';
  }

  @override
  String carePeerLeft(String name) {
    return '$name कॉल से चले गए हैं';
  }

  @override
  String carePeerTold(String name) {
    return '$name को बता दिया गया है कि आप यहाँ हैं';
  }

  @override
  String get careConnecting => 'जोड़ रहे हैं…';

  @override
  String carePeerMutedCamOff(String name) {
    return '$name म्यूट हैं · कैमरा बंद';
  }

  @override
  String get careCameraOff => 'कैमरा बंद';

  @override
  String careStayHereRejoin(String name, String time) {
    return 'यहीं रुकें: $name $time तक फिर से जुड़ सकते हैं।';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return 'आप वेटिंग रूम में हैं। $name आपको $time पर अंदर बुलाएँगे।';
  }

  @override
  String get careYourCameraIsOff => 'आपका कैमरा बंद है';

  @override
  String get careYou => 'आप';

  @override
  String get careYouAreMuted => 'आप म्यूट हैं';

  @override
  String get careCloseChat => 'चैट बंद करें';

  @override
  String get careOpenChat => 'चैट खोलें';

  @override
  String get careLeaveConsultation => 'कंसल्टेशन छोड़ें';

  @override
  String get careLeaveWaitingRoom => 'वेटिंग रूम छोड़ें';

  @override
  String get careSlowConnectionTitle => 'कनेक्शन धीमा है';

  @override
  String get careSlowConnectionBody =>
      'वीडियो रुक सकता है। कमज़ोर कनेक्शन पर सिर्फ़ ऑडियो अच्छा चलता है।';

  @override
  String get careAudioOnly => 'सिर्फ़ ऑडियो';

  @override
  String get careOnAudio => 'ऑडियो पर';

  @override
  String get careConnectionProblem => 'कनेक्शन में समस्या';

  @override
  String careChatNotReady(String name) {
    return '$name के जुड़ने के कुछ पल बाद चैट जुड़ती है। थोड़ी देर में फिर कोशिश करें।';
  }

  @override
  String get careConnection => 'कनेक्शन';

  @override
  String get careNetGoodBody =>
      'आपका कनेक्शन अच्छा है। वीडियो और ऑडियो साफ़ होने चाहिए।';

  @override
  String get careNetWeakBody =>
      'आपका कनेक्शन धीमा है। वीडियो रुक सकता है; सिर्फ़ ऑडियो पर जाने से आमतौर पर मदद मिलती है।';

  @override
  String get careNetReconnectingBody =>
      'कनेक्शन एक पल के लिए टूट गया था और हम फिर से जोड़ रहे हैं।';

  @override
  String get careSwitchToAudio => 'सिर्फ़ ऑडियो पर जाएँ';

  @override
  String get careTurnVideoOn => 'वीडियो फिर से चालू करें';

  @override
  String get careReconnectingEllipsis => 'फिर से जुड़ रहे हैं…';

  @override
  String get careReconnectingBody =>
      'आप अब भी सेशन में हैं। इसमें आमतौर पर कुछ सेकंड लगते हैं; इसमें गया समय गिना नहीं जाता।';

  @override
  String get careLeaveInstead => 'इसके बजाय छोड़ें';

  @override
  String careFeedbackTitle(String name) {
    return '$name के साथ आपका सेशन कैसा रहा?';
  }

  @override
  String careFeedbackIntro(String name) {
    return 'आपका जवाब Mettafy को जाता है, $name को आपके नाम के साथ नहीं।';
  }

  @override
  String get careFeedbackRatingGroup => 'सेशन कैसा रहा';

  @override
  String get careFeedbackCommentLabel => 'कुछ जो आप हमें बताना चाहें?';

  @override
  String get careOptional => 'वैकल्पिक';

  @override
  String careFollowUpSuggested(String name) {
    return '$name ने दो हफ़्ते बाद फ़ॉलो-अप का सुझाव दिया है';
  }

  @override
  String get careCarePlanUnderAppointments =>
      'आपका केयर प्लान अपॉइंटमेंट में है';

  @override
  String get careConcernSemantics =>
      'कुछ ठीक नहीं लगा। केयर टीम से कहें कि मुझसे संपर्क करे';

  @override
  String get careConcernTitle => 'कुछ ठीक नहीं लगा';

  @override
  String careConcernBody(String name) {
    return 'Mettafy की केयर टीम आपसे निजी तौर पर संपर्क करेगी। $name को नहीं बताया जाता कि यह बात किसने उठाई।';
  }

  @override
  String get careSendFeedback => 'फ़ीडबैक भेजें';

  @override
  String get careThankYou => 'धन्यवाद';

  @override
  String get careFeedbackThanksConcern =>
      'हमें आपका फ़ीडबैक मिल गया है। केयर टीम से कोई एक कामकाजी दिन के अंदर आपसे संपर्क करेगा।';

  @override
  String get careFeedbackThanks =>
      'आपका फ़ीडबैक Mettafy पर देखभाल को सुरक्षित और उपयोगी बनाए रखने में मदद करता है।';

  @override
  String get careViewCarePlan => 'केयर प्लान देखें';

  @override
  String get careSkip => 'छोड़ें';

  @override
  String get careSkipFeedback => 'फ़ीडबैक छोड़ें';

  @override
  String get commonLoading => 'लोड हो रहा है';

  @override
  String get commonLoadFailedTitle => 'हम इसे लोड नहीं कर पाए';

  @override
  String get commonLoadFailedBody => 'अपना कनेक्शन देखें और फिर से कोशिश करें।';

  @override
  String get commonRetry => 'फिर से कोशिश करें';

  @override
  String get commonClose => 'बंद करें';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonConfirm => 'पुष्टि करें';

  @override
  String get commonCompanionTyping => 'जवाब लिखा जा रहा है';

  @override
  String get commonScreenBeingBuilt => 'यह स्क्रीन अभी बन रही है।';

  @override
  String commonNumberCopied(String number) {
    return '$number कॉपी हो गया। अपने फ़ोन से कॉल करें।';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return '$name · $number कॉपी हो गया। अपने फ़ोन से कॉल करें।';
  }

  @override
  String get commonMoodPrompt => 'अभी आप कैसा महसूस कर रहे हैं?';

  @override
  String get commonGetHelpNow => 'अभी मदद पाएँ';

  @override
  String get shellNotFoundGoStart => 'शुरुआत पर जाएँ';

  @override
  String get shellNotFoundBackWorkspace => 'अपने वर्कस्पेस पर लौटें';

  @override
  String get shellNotFoundBackAdmin => 'एडमिन ओवरव्यू पर लौटें';

  @override
  String get shellNotFoundBackHome => 'होम पर लौटें';

  @override
  String get shellNotFoundTitle => 'हमें वह पेज नहीं मिला';

  @override
  String get shellNotFoundBody =>
      'लिंक पुराना या गलत टाइप हो सकता है। आपकी सेव की हुई किसी चीज़ पर असर नहीं पड़ा है।';

  @override
  String get shellOpenCompanion => 'AI साथी खोलें';

  @override
  String get commonCategoryYoga => 'योग';

  @override
  String get commonCategoryYogaLong => 'योग और हल्की कसरत';

  @override
  String get commonCategoryMeditation => 'ध्यान';

  @override
  String get commonCategoryBreathing => 'साँस';

  @override
  String get commonCategorySleep => 'नींद';

  @override
  String get commonCategorySleepLong => 'नींद में मदद';

  @override
  String get commonCategoryStress => 'तनाव';

  @override
  String get commonCategoryStressLong => 'तनाव संभालना';

  @override
  String get commonCategoryActivation => 'सक्रियता';

  @override
  String get commonCategoryActivationLong => 'व्यवहार से सक्रियता';

  @override
  String get commonCategoryReflection => 'चिंतन';

  @override
  String get commonCategoryReflectionLong => 'चिंतन और डायरी लेखन';

  @override
  String get commonCategoryLearning => 'सीखना';

  @override
  String get commonCategoryLearningLong => 'जीवनशैली की जानकारी';

  @override
  String get commonSlotMorning => 'सुबह';

  @override
  String get commonSlotMidday => 'दोपहर';

  @override
  String get commonSlotAfternoon => 'दोपहर बाद';

  @override
  String get commonSlotEvening => 'शाम';

  @override
  String get commonSlotBeforeSleep => 'सोने से पहले';

  @override
  String get commonFormatVideo => 'वीडियो';

  @override
  String get commonFormatAudioTranscript => 'ऑडियो, लिखित पाठ के साथ';

  @override
  String get commonFormatGuided => 'गाइडेड';

  @override
  String commonActivityMeta(int minutes, String format) {
    return '$minutes मिनट · $format';
  }

  @override
  String get commonProPsychiatrist => 'मनोचिकित्सक';

  @override
  String get commonProPsychiatristScope =>
      'जाँच, निदान कर सकते हैं और दवा लिख सकते हैं।';

  @override
  String get commonProClinicalPsychologist => 'क्लिनिकल साइकोलॉजिस्ट';

  @override
  String get commonProClinicalPsychologistScope =>
      'जाँच कर सकते हैं और मनोवैज्ञानिक थेरेपी देते हैं।';

  @override
  String get commonProCounsellingPsychologist => 'काउंसलिंग साइकोलॉजिस्ट';

  @override
  String get commonProCounsellingPsychologistScope =>
      'बातचीत से थेरेपी और व्यवस्थित सहयोग।';

  @override
  String get commonProCounsellor => 'काउंसलर';

  @override
  String get commonProCounsellorScope =>
      'रोज़मर्रा की मुश्किलों में बातचीत से सहयोग।';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => 'वीडियो';

  @override
  String get commonModeAudio => 'ऑडियो';

  @override
  String get commonModeInPerson => 'आमने-सामने';

  @override
  String get commonModeChat => 'चैट';

  @override
  String get commonMoodRough => 'बहुत मुश्किल';

  @override
  String get commonMoodLow => 'उदास';

  @override
  String get commonMoodOkay => 'ठीक-ठाक';

  @override
  String get commonMoodGood => 'अच्छा';

  @override
  String get commonMoodGreat => 'बहुत अच्छा';

  @override
  String get commonBandTypical => 'सामान्य दायरा';

  @override
  String get commonBandMild => 'कुछ संकेत';

  @override
  String get commonBandElevated => 'ध्यान देने लायक';

  @override
  String get shellNavHome => 'होम';

  @override
  String get shellNavExplore => 'खोजें';

  @override
  String get shellNavAssess => 'आकलन';

  @override
  String get shellNavInsights => 'इनसाइट्स';

  @override
  String get shellNavProfile => 'प्रोफ़ाइल';

  @override
  String get shellNavMyWellness => 'मेरी सेहत';

  @override
  String get shellNavAssessments => 'आकलन';

  @override
  String get shellNavAiCompanion => 'AI साथी';

  @override
  String get shellNavDailyRoutine => 'रोज़ की दिनचर्या';

  @override
  String get shellNavYogaMeditation => 'योग और ध्यान';

  @override
  String get shellNavBreathing => 'साँस';

  @override
  String get shellNavSleepStress => 'नींद और तनाव';

  @override
  String get shellNavProgressInsights => 'प्रगति और इनसाइट्स';

  @override
  String get shellNavFindProfessional => 'विशेषज्ञ खोजें';

  @override
  String get shellNavAppointments => 'अपॉइंटमेंट';

  @override
  String get shellNavResources => 'संसाधन';

  @override
  String get shellNavSettings => 'सेटिंग्स';

  @override
  String get shellNavOverview => 'ओवरव्यू';

  @override
  String get shellNavMyClients => 'मेरे क्लाइंट';

  @override
  String get shellNavClientInsights => 'क्लाइंट इनसाइट्स';

  @override
  String get shellNavClinicalNotes => 'क्लिनिकल नोट्स';

  @override
  String get shellNavCarePlans => 'केयर प्लान';

  @override
  String get shellNavMessages => 'संदेश';

  @override
  String get shellNavAvailability => 'उपलब्धता';

  @override
  String get shellNavReports => 'रिपोर्ट';

  @override
  String get shellNavUsers => 'यूज़र';

  @override
  String get shellNavProfessionals => 'विशेषज्ञ';

  @override
  String get shellNavClinicalContent => 'क्लिनिकल सामग्री';

  @override
  String get shellNavAssessmentInstruments => 'आकलन प्रश्नावलियाँ';

  @override
  String get shellNavWellnessLibrary => 'वेलनेस लाइब्रेरी';

  @override
  String get shellNavAiGovernance => 'AI गवर्नेंस';

  @override
  String get shellNavSafetyEvents => 'सुरक्षा घटनाएँ';

  @override
  String get shellNavSubscriptions => 'सब्सक्रिप्शन';

  @override
  String get shellNavPayments => 'भुगतान';

  @override
  String get shellNavAnalytics => 'एनालिटिक्स';

  @override
  String get shellNavAuditLogs => 'ऑडिट लॉग';

  @override
  String get shellNavPrimary => 'मुख्य';

  @override
  String get shellNavMain => 'मुख्य मेन्यू';

  @override
  String get shellSearchHint => 'सेशन, नतीजे, लोग खोजें';

  @override
  String get shellSearchHintAdmin => 'लोग, सामग्री, घटनाएँ खोजें';

  @override
  String get shellSearchHintPro => 'क्लाइंट, नोट्स, अपॉइंटमेंट खोजें';

  @override
  String get shellSwitchTheme => 'थीम बदलें';

  @override
  String get shellNotifications => 'सूचनाएँ';

  @override
  String get shellYourProfile => 'आपकी प्रोफ़ाइल';

  @override
  String get shellUrgentHelp => 'तुरंत मदद';

  @override
  String get shellRoleAdmin => 'एडमिन';

  @override
  String get shellRoleProfessional => 'विशेषज्ञ';

  @override
  String get commonSignOut => 'साइन आउट';

  @override
  String get apiOffline => 'आप ऑफ़लाइन हैं या सर्वर तक पहुँच नहीं हो पा रही।';

  @override
  String get apiTimeout =>
      'इसमें सामान्य से ज़्यादा समय लग रहा है। थोड़ी देर में फिर कोशिश करें।';

  @override
  String get apiForbidden => 'आपको इसकी अनुमति नहीं है।';

  @override
  String get apiNotFound => 'हमें वह नहीं मिला।';

  @override
  String get apiServerError =>
      'हमारी तरफ़ से कुछ गड़बड़ हो गई। थोड़ी देर में फिर कोशिश करें।';

  @override
  String get apiGenericError => 'कुछ गड़बड़ हो गई। फिर से कोशिश करें।';

  @override
  String get flagCompanionPausedTitle => 'AI साथी को रोका गया है';

  @override
  String get flagCompanionPausedBody =>
      'हमने साथी को थोड़ी देर के लिए रोका है। आपकी बातचीत सुरक्षित है। साँस के अभ्यास, प्रैक्टिस और चेक-इन सब अब भी काम कर रहे हैं।';

  @override
  String get flagCapturePausedTitle => 'वीडियो चेक-इन रोके गए हैं';

  @override
  String get flagCapturePausedBody =>
      'हमने वीडियो चेक-इन थोड़ी देर के लिए रोके हैं। आज लिखकर किया गया चेक-इन भी उतना ही अच्छा काम करेगा।';

  @override
  String get flagVideoCallsPausedTitle => 'वीडियो कंसल्टेशन रोके गए हैं';

  @override
  String get flagVideoCallsPausedBody =>
      'हमने वीडियो कंसल्टेशन थोड़ी देर के लिए रोके हैं। आपके अपॉइंटमेंट पर असर नहीं पड़ा है: आपके विशेषज्ञ आपसे मिलने के तरीके के बारे में संपर्क करेंगे।';

  @override
  String get flagBookingPausedTitle => 'नई बुकिंग रोकी गई है';

  @override
  String get flagBookingPausedBody =>
      'हमने नई बुकिंग थोड़ी देर के लिए रोकी है। आपके मौजूदा अपॉइंटमेंट में कोई बदलाव नहीं है।';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\nअगर आपको अभी मदद चाहिए, तो सहायता हमेशा उपलब्ध है।';
  }

  @override
  String callChatWith(String name) {
    return '$name से चैट करें';
  }

  @override
  String get callChat => 'चैट';

  @override
  String get callCloseChat => 'चैट बंद करें';

  @override
  String callChatPrivacy(String name) {
    return 'ये संदेश सिर्फ़ आप और $name देख सकते हैं। ये सेव नहीं होते।';
  }

  @override
  String get callChatEmpty =>
      'अगर कुछ कहने से ज़्यादा लिखना आसान लगे, तो यहाँ लिखें।';

  @override
  String get callWriteMessage => 'संदेश लिखें';

  @override
  String get callSendMessage => 'संदेश भेजें';

  @override
  String get callMicUnavailable =>
      'हम आपके माइक्रोफ़ोन तक नहीं पहुँच पा रहे। देखें कि ब्राउज़र या ऐप को इसकी अनुमति है, फिर से कोशिश करें।';

  @override
  String get callStartFailed =>
      'हम इस डिवाइस पर कॉल शुरू नहीं कर पाए। कृपया फिर से जुड़ने की कोशिश करें।';

  @override
  String get callConnectionLost =>
      'कनेक्शन टूट गया। बाहर निकलकर फिर से जुड़ें, या अपना इंटरनेट देखें।';

  @override
  String get commonShowPassword => 'पासवर्ड दिखाएँ';

  @override
  String get commonHidePassword => 'पासवर्ड छिपाएँ';

  @override
  String get commonSearch => 'खोजें';

  @override
  String get commonBack => 'वापस';

  @override
  String get commonBreadcrumb => 'पेज का रास्ता';

  @override
  String commonRemoveItem(String item) {
    return '$item हटाएँ';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$duration में से $position';
  }

  @override
  String get commonAiCompanion => 'AI साथी';

  @override
  String commonStepOf(int current, int total) {
    return 'चरण $current / $total';
  }

  @override
  String get compSourceReviewed =>
      'Mettafy के लिए लिखी गई सामान्य सेहत की जानकारी · चिकित्सा सलाह नहीं';

  @override
  String get compSourceFallback => 'स्रोत';

  @override
  String get compTopicDifficultDay => 'एक मुश्किल दिन';

  @override
  String get compTopicDifficultDayOpener =>
      'आज काम पर मेरा दिन बहुत मुश्किल रहा।';

  @override
  String get compTopicSleep => 'नींद में परेशानी';

  @override
  String get compTopicSleepOpener => 'मुझे सोने में परेशानी हो रही है।';

  @override
  String get compTopicWorry => 'एक चिंता जो जाती नहीं';

  @override
  String get compTopicWorryOpener => 'एक चिंता है जो मन से जा ही नहीं रही।';

  @override
  String get compTopicLow => 'मन उदास है';

  @override
  String get compTopicLowOpener => 'मेरा मन उदास है।';

  @override
  String get compTopicGood => 'कुछ अच्छा हुआ';

  @override
  String get compTopicGoodOpener => 'आज कुछ अच्छा हुआ।';

  @override
  String get compTopicUnsure => 'समझ नहीं आ रहा कहाँ से शुरू करूँ';

  @override
  String get compTopicUnsureOpener =>
      'मुझे समझ नहीं आ रहा कि कहाँ से शुरू करूँ।';

  @override
  String get compPromptCantSwitchOff => 'आज रात मेरा दिमाग शांत नहीं हो रहा';

  @override
  String get compPromptPlanTomorrow => 'कल की योजना बनाने में मदद करें';

  @override
  String get compPromptFeelingLow => 'मेरा मन थोड़ा उदास है';

  @override
  String get compPromptTellMore => 'और बताइए';

  @override
  String get compPromptGuideMe => 'मुझे कदम-दर-कदम बताइए';

  @override
  String get compPromptSomethingElse => 'कुछ और';

  @override
  String get compReflect1 => 'आज के दिन को आप कुछ शब्दों में कैसे बताएँगे?';

  @override
  String get compReflect2 =>
      'आज की ऐसी कौन-सी एक बात है जो अब भी आपके मन में है?';

  @override
  String get compReflect3 =>
      'अगर कोई दोस्त ऐसा महसूस करता, तो आप उससे क्या कहते?';

  @override
  String get compReflect4 => 'ऐसी कौन-सी एक छोटी चीज़ है जो कल मदद कर सकती है?';

  @override
  String get compMoodTense => 'तनाव में';

  @override
  String get compMoodTired => 'थकान';

  @override
  String get compMoodFlat => 'बेरंग';

  @override
  String get compMoodRestless => 'बेचैन';

  @override
  String get compMoodHopeful => 'उम्मीद से भरपूर';

  @override
  String get compMoodCalm => 'शांत';

  @override
  String get compToday => 'आज';

  @override
  String get compYesterday => 'कल';

  @override
  String get compConversationFallback => 'बातचीत';

  @override
  String get compVoiceIdleTitle => 'जब आप तैयार हों';

  @override
  String get compVoiceIdleCaption => 'आप जो कहना चाहते हैं, नीचे टाइप करें।';

  @override
  String get compVoiceMicUnavailable => 'बोलने की सुविधा अभी उपलब्ध नहीं है';

  @override
  String get compVoiceListeningTitle => 'सुना जा रहा है';

  @override
  String get compVoiceListeningCaption => 'सुना जा रहा है।';

  @override
  String get compVoiceProcessingTitle => 'जवाब सोचा जा रहा है';

  @override
  String get compVoiceProcessingCaption => 'एक पल।';

  @override
  String get compVoiceMute => 'माइक्रोफ़ोन म्यूट करें';

  @override
  String get compVoiceSpeakingTitle => 'जवाब बोला जा रहा है';

  @override
  String get compVoiceSpeakingCaption =>
      'जवाब यहाँ कैप्शन के रूप में दिखता है।';

  @override
  String get compVoiceInterrupt => 'बीच में रोककर बोलें';

  @override
  String get compVoiceMutedTitle => 'आप म्यूट हैं';

  @override
  String get compVoiceMutedCaption =>
      'साथी तक आपकी आवाज़ नहीं पहुँच रही। अनम्यूट करने के लिए माइक्रोफ़ोन पर टैप करें।';

  @override
  String get compVoiceUnmute => 'माइक्रोफ़ोन अनम्यूट करें';

  @override
  String get compVoiceErrorTitle => 'यह ठीक से सुनाई नहीं दिया';

  @override
  String get compVoiceErrorCaption =>
      'ऑडियो में कोई समस्या आई। कुछ भी खोया नहीं।';

  @override
  String get compVoiceTryAgain => 'फिर से कोशिश करें';

  @override
  String get compVoiceDisconnectedTitle => 'कनेक्शन टूट गया';

  @override
  String get compVoiceDisconnectedCaption =>
      'अब तक की आपकी बातचीत सेव है। आप फिर से जुड़ सकते हैं या टाइप करके जारी रख सकते हैं।';

  @override
  String get compVoiceReconnect => 'फिर से जुड़ें';

  @override
  String get compVoiceModeIdle => 'निष्क्रिय';

  @override
  String get compVoiceModeListening => 'सुना जा रहा है';

  @override
  String get compVoiceModeProcessing => 'प्रोसेस हो रहा है';

  @override
  String get compVoiceModeSpeaking => 'जवाब बोला जा रहा है';

  @override
  String get compVoiceModeMuted => 'म्यूट';

  @override
  String get compVoiceModeError => 'एरर';

  @override
  String get compVoiceModeDisconnected => 'कनेक्शन टूटा';

  @override
  String get compVoiceTextOnlyNotice =>
      'बोलने की सुविधा अभी चालू नहीं है। आप जो कहना चाहते हैं, नीचे टाइप करें; जवाब कैप्शन के रूप में दिखेगा।';

  @override
  String get compVoiceGreeting =>
      'नमस्ते। जब भी आप तैयार हों, बताइए कि आपके मन में क्या है।';

  @override
  String get compVoiceNeedsConsent =>
      'साथी को पहले AI इस्तेमाल करने के लिए आपकी अनुमति चाहिए। अनुमति देने के लिए “इसके बजाय टाइप करें” पर टैप करें।';

  @override
  String get compVoiceNothingLost =>
      'कुछ भी खोया नहीं। थोड़ी देर में फिर कोशिश करें।';

  @override
  String get compSourceSheetTitle => 'स्रोत';

  @override
  String get compExplainsTitle => 'साथी का काम समझाना है, निदान करना नहीं';

  @override
  String get compExplainsBody =>
      'जवाब मंज़ूर किए गए स्रोतों से लिए जाते हैं और AI द्वारा लिखे जाते हैं। सिर्फ़ एक योग्य विशेषज्ञ ही निदान कर सकते हैं या इलाज की सलाह दे सकते हैं।';

  @override
  String get compUrgentHelp => 'तुरंत मदद';

  @override
  String compUrgentBody(String crisisLine) {
    return 'अगर आप असुरक्षित महसूस कर रहे हैं या संकट में हैं, तो आपको इंतज़ार करने की ज़रूरत नहीं है। स्थानीय आपातकालीन सेवाओं से संपर्क करें, या $crisisLine पर कॉल करें। वे दिन-रात जवाब देते हैं, मुफ़्त और गोपनीय।';
  }

  @override
  String get compUrgentAiNote =>
      'साथी एक AI है; इसके ज़रिए आप तक मदद नहीं भेजी जा सकती।';

  @override
  String get compOpenHelpNow => 'तुरंत मदद खोलें';

  @override
  String get compTalkToProfessional => 'विशेषज्ञ से बात करें';

  @override
  String get compMenuTitle => 'बातचीत और प्राइवेसी';

  @override
  String get compPrivateConversation => 'निजी बातचीत';

  @override
  String get compPrivateOn =>
      'चालू: यह बातचीत सेव नहीं होती और कोई सारांश नहीं रखा जाता।';

  @override
  String get compPrivateOff =>
      'बंद: आपके इतिहास में सेव होती है, सिर्फ़ आपको दिखती है।';

  @override
  String get compConversationHistory => 'बातचीत का इतिहास';

  @override
  String get compNewConversation => 'नई बातचीत';

  @override
  String get compEndSummarise => 'खत्म करें और सारांश बनाएँ';

  @override
  String get compShownOnceDiscarded => 'एक बार दिखाकर हटा दिया जाता है';

  @override
  String get compDeleteThisConversation => 'यह बातचीत मिटाएँ';

  @override
  String get compConversationDeleted => 'बातचीत मिटा दी गई';

  @override
  String get compDeleteAllTitle => 'सारी बातचीत मिटाएँ?';

  @override
  String get compDeleteOneTitle => 'यह बातचीत मिटाएँ?';

  @override
  String get compDeleteAllBody =>
      'हर बातचीत और सारांश आपके अकाउंट से तुरंत हटा दिया जाएगा। इसे वापस नहीं लाया जा सकता।';

  @override
  String get compDeleteOneBody =>
      'संदेश और कोई भी सारांश आपके अकाउंट से तुरंत हटा दिए जाएँगे। इसे वापस नहीं लाया जा सकता।';

  @override
  String get compDeleteAll => 'सब मिटाएँ';

  @override
  String get compDelete => 'मिटाएँ';

  @override
  String get compStopSharing => 'सारांश साझा करना बंद करें';

  @override
  String compShareWith(String name) {
    return 'सारांश $name के साथ साझा करें';
  }

  @override
  String get compYourProfessional => 'आपके विशेषज्ञ';

  @override
  String get compSharedSubtitle =>
      'आपके विशेषज्ञ यह सारांश देख सकते हैं, संदेश नहीं।';

  @override
  String get compShareSubtitle => 'सिर्फ़ सारांश साझा होता है, संदेश कभी नहीं।';

  @override
  String get compShareNeedsSummary =>
      'सिर्फ़ सेव किया गया सारांश ही साझा हो सकता है। पहले बातचीत खत्म करके सारांश बनाएँ।';

  @override
  String get compSharingStopped => 'साझा करना बंद किया गया';

  @override
  String get compSummaryShared => 'सारांश साझा किया गया';

  @override
  String get compDeleteConversation => 'बातचीत मिटाएँ';

  @override
  String get compPreviewStateTitle => 'साथी की स्थिति का प्रीव्यू';

  @override
  String get compPrevIntro => 'परिचय';

  @override
  String get compPrevStreaming => 'जवाब आ रहा है';

  @override
  String get compPrevStreamingDesc => 'टाइपिंग के बिंदु, फिर शब्द आते हैं';

  @override
  String get compPrevFailed => 'जवाब नहीं आया';

  @override
  String get compPrevFailedDesc =>
      'ऑफ़लाइन या प्रोवाइडर की गड़बड़ी, फिर से कोशिश के साथ';

  @override
  String get compPrevSafety => 'सुरक्षा स्क्रीन';

  @override
  String get compPrevSafetyDesc =>
      'जब किसी संदेश से सुरक्षा की चिंता उठे, तब दिखती है';

  @override
  String get compPrevNewDesc => 'सुझाए गए प्रॉम्प्ट के साथ खाली चैट';

  @override
  String get compPrevPrivateDesc => 'इतिहास में सेव नहीं होती';

  @override
  String get compPrevTopics => 'सुझाए गए विषय';

  @override
  String get compPrevReflectDesc => '4 प्रॉम्प्ट';

  @override
  String get compPrevSummaryDesc => 'सारांश, गतिविधि, रेफ़रल';

  @override
  String get compClose => 'बंद करें';

  @override
  String get compOrbIntroLabel => 'साथी का गोला';

  @override
  String get compIntroTitle => 'अपने साथी से मिलिए';

  @override
  String get compIntroBody =>
      'एक AI, जिसके साथ आप खुलकर सोच सकते हैं। इसका काम है सुनना, जो सुना उसे आपके सामने दोहराना और छोटे-छोटे अगले कदम सुझाना।';

  @override
  String get compDiscAiLead => 'यह एक AI है, डॉक्टर या थेरेपिस्ट नहीं।';

  @override
  String get compDiscAiBody =>
      'इससे न निदान हो सकता है, न दवा लिखी जा सकती है, और न ही आपके विशेषज्ञ का केयर प्लान बदला जा सकता है।';

  @override
  String get compDiscPrivateLead => 'बातचीत सिर्फ़ आपके लिए निजी है।';

  @override
  String get compDiscPrivateBody =>
      'जब चाहें, इनमें से कोई भी या सभी मिटा दें।';

  @override
  String get compDiscUrgentLead => 'अगर हालात ज़रूरी लगें,';

  @override
  String get compDiscUrgentBody =>
      'तो आपको तुरंत ऐसे लोगों तक पहुँचने का रास्ता दिखाया जाएगा जो मदद कर सकते हैं।';

  @override
  String get compStartTalking => 'बात शुरू करें';

  @override
  String get compUseVoice => 'इसके बजाय आवाज़ इस्तेमाल करें';

  @override
  String get compIntroConsent =>
      'शुरू करने का मतलब है कि आप AI को अपनी लिखी या कही बातें प्रोसेस करने की अनुमति देते हैं। आप इसे कभी भी प्राइवेसी में बंद कर सकते हैं।';

  @override
  String get compStartConversation => 'बातचीत शुरू करें';

  @override
  String get compWhatsOnMind => 'आपके मन में क्या है?';

  @override
  String get compFollowGuide => 'या कोई गाइड अपनाएँ';

  @override
  String get compGuidedReflection => 'गाइडेड चिंतन';

  @override
  String get compReflectMeta => '4 प्रॉम्प्ट · 5 मिनट';

  @override
  String get compMoodCheckIn => 'मूड चेक-इन';

  @override
  String get compOneMin => '1 मिनट';

  @override
  String get compMoodQuestion => 'अभी आप कैसा महसूस कर रहे हैं?';

  @override
  String get compMoodWordsQuestion => 'कोई शब्द जो मेल खाते हों?';

  @override
  String get compMoodNoteLabel => 'चाहें तो एक नोट जोड़ें';

  @override
  String get compMoodNoteHint => 'इसके पीछे क्या है?';

  @override
  String get compMoodNoteHelper => 'इसे सिर्फ़ आप देख सकते हैं।';

  @override
  String get compSaveCheckIn => 'चेक-इन सेव करें';

  @override
  String compMoodMessage(String mood) {
    return 'मूड चेक-इन: $mood।';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return 'मूड चेक-इन: $mood। मेल खाते शब्द: $words।';
  }

  @override
  String get compCheckInSaved => 'चेक-इन सेव हुआ';

  @override
  String compReflectProgress(int current, int total) {
    return 'गाइडेड चिंतन · $current / $total';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return 'प्रॉम्प्ट $current / $total';
  }

  @override
  String get compFinish => 'पूरा करें';

  @override
  String get compCompanion => 'साथी';

  @override
  String get compReflectNote =>
      'एक वाक्य काफ़ी है। कोई जवाब सही या गलत नहीं है।';

  @override
  String get compReflectHint => 'जितना चाहें, उतना कम या ज़्यादा लिखें';

  @override
  String get compSayItInstead => 'इसके बजाय बोलकर बताएँ';

  @override
  String get compSkipThis => 'इसे छोड़ें';

  @override
  String get compFinishReflection => 'चिंतन पूरा करें';

  @override
  String get compNextPrompt => 'अगला प्रॉम्प्ट';

  @override
  String get compSummaryPrivateBody =>
      'यह सारांश एक बार दिखाया जाता है और सेव नहीं होता।';

  @override
  String get compSummaryWriting =>
      'एक छोटा सारांश लिखा जा रहा है। AI का काम Mettafy के अपने सर्वर पर होता है, इसलिए इसमें एक मिनट तक लग सकता है।';

  @override
  String get compSummaryErrorTitle => 'हम सारांश नहीं लिख पाए';

  @override
  String get compNothingToSummarise => 'अभी सारांश के लिए कुछ नहीं है';

  @override
  String get compNothingToSummariseBody =>
      'पहले साथी से थोड़ी बात करें, फिर यहाँ लौटें।';

  @override
  String get compBackToConversation => 'बातचीत पर लौटें';

  @override
  String get compThisConversation => 'यह बातचीत';

  @override
  String get compRecommendedNext => 'आगे के लिए सुझाव';

  @override
  String compActivityLine(String title, int minutes) {
    return '$title · $minutes मिनट';
  }

  @override
  String compActivityLineReason(String title, int minutes, String reason) {
    return '$title · $minutes मिनट · $reason';
  }

  @override
  String compMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String compMinutesReason(int minutes, String reason) {
    return '$minutes मिनट · $reason';
  }

  @override
  String compActivitySuggested(int minutes) {
    return '$minutes मिनट · आपके साथी का सुझाव';
  }

  @override
  String get compTalkPersonTitle => 'क्या किसी इंसान से बात करना मदद करेगा?';

  @override
  String get compTalkPersonBody =>
      'अगर यह बार-बार लौटकर आता है, तो कोई साइकोलॉजिस्ट या काउंसलर आपके साथ इस पर काम कर सकते हैं। साथी से उसकी कमी पूरी नहीं हो सकती।';

  @override
  String get compSeeProfessionals => 'विशेषज्ञ देखें';

  @override
  String compSummaryLabelAi(String label) {
    return '$label। इस बातचीत से AI द्वारा लिखा गया।';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label। AI उपलब्ध न होने के कारण तय टेम्पलेट से लिखा गया।';
  }

  @override
  String compLabelSentence(String label) {
    return '$label।';
  }

  @override
  String get compSummariesDisclaimer =>
      'सारांश AI द्वारा लिखे जाते हैं। ये क्लिनिकल आकलन नहीं हैं।';

  @override
  String get compSessionSummary => 'सेशन का सारांश';

  @override
  String get compAutomaticSummary => 'स्वचालित सारांश';

  @override
  String get compAiSummary => 'AI सारांश';

  @override
  String get compSaveToInsights => 'इनसाइट्स में सेव करें';

  @override
  String get compDone => 'हो गया';

  @override
  String get compSavedToInsights => 'इनसाइट्स में सेव हुआ';

  @override
  String compIdentitySemantics(String title) {
    return '$title। AI, डॉक्टर या थेरेपिस्ट नहीं।';
  }

  @override
  String get compOrbLabel => 'साथी का गोला';

  @override
  String get compPrivateAiNotClinician =>
      'निजी · AI · डॉक्टर या थेरेपिस्ट नहीं';

  @override
  String get compAiNotClinician => 'AI · डॉक्टर या थेरेपिस्ट नहीं';

  @override
  String get compSources => 'स्रोत';

  @override
  String compSourceSemantics(String label) {
    return 'स्रोत: $label। विवरण खोलता है';
  }

  @override
  String get compNeedHelpTitle => 'अभी मदद चाहिए?';

  @override
  String compNeedHelpBody(String crisisLine) {
    return 'अगर आप असुरक्षित महसूस कर रहे हैं या संकट में हैं, तो स्थानीय आपातकालीन सेवाओं या $crisisLine से संपर्क करें। वे दिन-रात जवाब देते हैं।';
  }

  @override
  String get compSafetyQuestion => 'क्या आप अभी सुरक्षित हैं?';

  @override
  String compSafetyBody(String crisisLine) {
    return 'आपको इसे अकेले नहीं संभालना है। एक प्रशिक्षित व्यक्ति अभी आपसे बात कर सकता है, मुफ़्त और गोपनीय: $crisisLine।';
  }

  @override
  String get compGetHelpNow => 'अभी मदद पाएँ';

  @override
  String get compFindProfessional => 'विशेषज्ञ खोजें';

  @override
  String get compSafeForNow => 'मैं अभी सुरक्षित हूँ';

  @override
  String get compPrivateNotSaved => 'निजी बातचीत · इतिहास में सेव नहीं';

  @override
  String compPrivateToYou(String when) {
    return 'सिर्फ़ आपके लिए · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String get compThinking => 'जवाब सोचा जा रहा है';

  @override
  String get compAiRestingTitle => 'AI अभी आराम पर है';

  @override
  String get compAiRestingBody =>
      'यह एक तय जवाब था, AI का नहीं। आपका संदेश सेव है। एक-दो मिनट में फिर कोशिश करें।';

  @override
  String get compCouldNotReplyTitle => 'साथी से जवाब नहीं मिल पाया';

  @override
  String get compCouldNotReplyBody =>
      'आपका संदेश सेव है। फिर से कोशिश करें, या बाद में लौटें।';

  @override
  String get compRetry => 'फिर से कोशिश करें';

  @override
  String get compEmptyBody =>
      'टाइप करें, या आवाज़ इस्तेमाल करें। मदद मिले तो नीचे से कोई शुरुआत चुनें।';

  @override
  String get compSafetyFirst => 'सुरक्षा पहले';

  @override
  String get compFixedReply => 'तय जवाब · AI उपलब्ध नहीं था';

  @override
  String get compYouSaid => 'आपने कहा';

  @override
  String get compCompanionSaid => 'साथी ने कहा';

  @override
  String get compConsentTitle => 'AI को आपके संदेश पढ़ने दें?';

  @override
  String get compConsentBody =>
      'आप जो लिखते हैं, उसे AI से प्रोसेस करने के लिए साथी को आपकी अनुमति चाहिए। यह प्रोसेसिंग Mettafy के अपने सर्वर पर होती है, इसे कभी निदान के लिए इस्तेमाल नहीं किया जाता, और आप इसे कभी भी प्राइवेसी में बंद कर सकते हैं।';

  @override
  String get compSaving => 'सेव हो रहा है…';

  @override
  String get compAllowContinue => 'अनुमति दें और जारी रखें';

  @override
  String get compHelpNow => 'तुरंत मदद';

  @override
  String get compMessageField => 'अपने साथी को संदेश लिखें';

  @override
  String get compSwitchToVoice => 'आवाज़ पर जाएँ';

  @override
  String get compShowWholeReply => 'पूरा जवाब दिखाएँ';

  @override
  String get compSend => 'भेजें';

  @override
  String get compHistoryPrivacy =>
      'इन्हें सिर्फ़ आप देख सकते हैं। विशेषज्ञ कोई बातचीत तभी देखते हैं जब आप उसका सारांश साझा करना चुनें।';

  @override
  String get compConvoActions => 'यह बातचीत मिटाएँ या साझा करें';

  @override
  String get compNoConversations => 'कोई बातचीत नहीं';

  @override
  String get compNoConversationsBody =>
      'आप जो बातचीत रखते हैं, वे यहाँ दिखती हैं। निजी बातचीत कभी सेव नहीं होती।';

  @override
  String get compAllDeleted => 'सारी बातचीत मिटा दी गई';

  @override
  String get compDeleteAllConversations => 'सारी बातचीत मिटाएँ';

  @override
  String get compNotSummarised => 'अभी सारांश नहीं बना';

  @override
  String get compNotSummarisedBody =>
      'छोटा सारांश जोड़ने के लिए बातचीत खोलें और “खत्म करें और सारांश बनाएँ” चुनें।';

  @override
  String get compContinueConversation => 'बातचीत जारी रखें';

  @override
  String get compHistoryLoadError => 'हम आपकी बातचीत लोड नहीं कर पाए';

  @override
  String get compCheckConnection => 'अपना कनेक्शन देखें और फिर से कोशिश करें।';

  @override
  String get compConversations => 'बातचीत';

  @override
  String get compHistorySubtitle =>
      'आपने जिन बातों पर चर्चा की, उनके सारांश। जब चाहें, इनमें से कोई भी मिटा दें।';

  @override
  String get compBackToChat => 'चैट पर लौटें';

  @override
  String get compVoicePreviewTitle => 'वॉइस मोड का प्रीव्यू';

  @override
  String get compPreviewVoiceModes => 'वॉइस मोड का प्रीव्यू';

  @override
  String get compMinimiseVoice => 'वॉइस छोटा करें';

  @override
  String get compVoiceSemantics => 'आवाज़। AI, डॉक्टर या थेरेपिस्ट नहीं।';

  @override
  String get compVoice => 'आवाज़';

  @override
  String get compCaptionsOn => 'कैप्शन चालू';

  @override
  String get compCaptionsOff => 'कैप्शन बंद';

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
    return 'अभी मदद पाएँ · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => 'इसके बजाय टाइप करें';

  @override
  String get compEndVoice => 'आवाज़ वाली बातचीत खत्म करें';

  @override
  String get compTranscript => 'लिखित पाठ';

  @override
  String get compTranscriptNote =>
      'इस बातचीत के साथ सेव है। ऑडियो नहीं रखा जाता।';

  @override
  String get compYou => 'आप';

  @override
  String get compTypeWhatYouWouldSay => 'आप जो कहना चाहते हैं, टाइप करें';

  @override
  String get compBackToHome => 'होम पर लौटें';

  @override
  String get compAiCompanion => 'AI साथी';

  @override
  String get compPreviewStates => 'साथी की स्थितियों का प्रीव्यू';

  @override
  String get compAnAiNotClinician => 'एक AI, डॉक्टर या थेरेपिस्ट नहीं';

  @override
  String get compPanelBody =>
      'यहाँ आपकी बात सुनी जाती है और छोटे-छोटे अगले कदम सुझाए जाते हैं। इससे न निदान हो सकता है, न दवा लिखी जा सकती है, और न ही आपका केयर प्लान बदला जा सकता है। जवाबों के साथ उनके स्रोत दिखते हैं।';

  @override
  String get compGuides => 'गाइड';

  @override
  String get compSummaryOfConversation => 'इस बातचीत का AI सारांश';

  @override
  String get compSuggestedForYou => 'आपके लिए सुझाव';

  @override
  String get compPrivacy => 'प्राइवेसी';

  @override
  String get compPrivateShort =>
      'इतिहास में सेव नहीं, कोई सारांश नहीं रखा जाता।';

  @override
  String get compWellbeingDisclaimer =>
      'Mettafy मन की सेहत में साथ देता है। यह निदान नहीं करता।';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => 'भारतीय भाषाएँ';

  @override
  String get languageGlobalGroup => 'अन्य भाषाएँ';

  @override
  String get languageCrisisTitle => 'संकट की जानकारी स्थानीय रहती है';

  @override
  String languageCrisisBody(String crisisLine) {
    return 'आप कोई भी भाषा चुनें, तुरंत मदद में हमेशा $crisisLine और भारत की आपातकालीन सेवाएँ दिखती हैं।';
  }

  @override
  String get languageAiTitle => 'आपकी भाषा में साथी से बातचीत';

  @override
  String get languageAiNote =>
      'साथी के जवाब आपकी चुनी हुई भाषा में आते हैं। जब तक हम इसे बेहतर बना रहे हैं, कुछ जवाब अंग्रेज़ी से थोड़े सरल हो सकते हैं।';

  @override
  String get languageSaveFailed =>
      'इस डिवाइस पर बदल दिया गया है। हम इसे आपके अकाउंट में सेव नहीं कर पाए; अगली बार फिर कोशिश होगी।';

  @override
  String engageWelcomeDay(int day, int total) {
    return '$total में से दिन $day';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return '$total में से $done पूरे';
  }

  @override
  String get engageMilestoneThanks => 'धन्यवाद';

  @override
  String get engageRecapSee => 'अपनी इनसाइट्स देखें';

  @override
  String get engageProgrammes => 'कार्यक्रम';

  @override
  String get engageProgrammesIntro =>
      'तय दिनों तक, रोज़ बस कुछ मिनट। अपनी रफ़्तार से चलें: हर दिन तब तक आपका इंतज़ार करता है, जब तक आप तैयार न हों।';

  @override
  String get engageProgrammesExploreBody =>
      'नींद, सुकून और तनाव के लिए गाइड किए गए दिन।';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return '$days दिन · रोज़ $minutes मिनट';
  }

  @override
  String get engageWhyCheck =>
      'आपकी हाल की वेलबीइंग जाँच के आधार पर सुझाया गया';

  @override
  String get engageWhyGoal => 'आपके चुने हुए लक्ष्य से मेल खाता है';

  @override
  String get engageDraft => 'ड्राफ़्ट · क्लिनिकल समीक्षा जारी';

  @override
  String get engageStart => 'कार्यक्रम शुरू करें';

  @override
  String get engageContinue => 'जारी रखें';

  @override
  String engageProgress(int done, int total) {
    return '$total में से $done दिन';
  }

  @override
  String engageDay(int n) {
    return 'दिन $n';
  }

  @override
  String get engageDayOpens => 'पिछले दिन के बाद खुलेगा';

  @override
  String get engageOpenPractice => 'अभ्यास खोलें';

  @override
  String get engageReflectOn => 'सोचने के लिए';

  @override
  String engageMarkDone(int n) {
    return 'दिन $n पूरा करें';
  }

  @override
  String engageDayDone(int n) {
    return 'दिन $n पूरा हुआ।';
  }

  @override
  String get engageFinished => 'पूरा हुआ। जो मददगार लगा, उसे साथ रखें।';

  @override
  String get engageStartAgain => 'फिर से शुरू करें';

  @override
  String get engageLeave => 'यह कार्यक्रम रोकें';

  @override
  String engageLeaveTitle(String title) {
    return '$title रोकें?';
  }

  @override
  String get engageLeaveBody =>
      'बाद में फिर शुरू करने पर यह दिन 1 से शुरू होगा।';

  @override
  String get engageLeaveYes => 'रोकें';

  @override
  String engageSwitchTitle(String title) {
    return '$title शुरू करें?';
  }

  @override
  String engageSwitchBody(String current) {
    return 'इससे $current रुक जाएगा। एक समय में एक कार्यक्रम रखने से सब हल्का रहता है।';
  }

  @override
  String get engageSwitchYes => 'यह शुरू करें';

  @override
  String get engageTodayInProgramme => 'आपके कार्यक्रम में आज';

  @override
  String engageTry(String title) {
    return '$title आज़माएँ';
  }

  @override
  String get engageNotNow => 'अभी नहीं';

  @override
  String get engageNoProgrammes => 'अभी कोई कार्यक्रम नहीं';

  @override
  String get engageNoProgrammesBody =>
      'समीक्षा के बाद नए कार्यक्रम यहाँ दिखेंगे।';

  @override
  String homeGoodMorning(String name) {
    return 'सुप्रभात, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'नमस्ते, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'शुभ संध्या, $name';
  }

  @override
  String homeWelcomeName(String name) {
    return 'स्वागत है, $name';
  }

  @override
  String get homeGoodMorningPlain => 'सुप्रभात';

  @override
  String get homeGoodAfternoonPlain => 'नमस्ते';

  @override
  String get homeGoodEveningPlain => 'शुभ संध्या';

  @override
  String get homeWelcomePlain => 'स्वागत है';

  @override
  String get homeNotifications => 'सूचनाएँ';

  @override
  String get homeYourProfile => 'आपकी प्रोफ़ाइल';

  @override
  String get homeWebSubtitleNew =>
      'छोटे-छोटे कदम Mettafy को आपका बना देंगे। किसी भी क्रम में करें।';

  @override
  String get homeWebSubtitle =>
      'आज एक गतिविधि बाकी है, और गुरुवार का कंसल्टेशन पक्का है।';

  @override
  String get homeDailyCheckIn => 'रोज़ का चेक-इन';

  @override
  String get homeContinueRoutine => 'दिनचर्या जारी रखें';

  @override
  String get homePreviewStates => 'होम की स्थितियों का प्रीव्यू';

  @override
  String get homePreviewState => 'होम की स्थिति का प्रीव्यू';

  @override
  String get homeNotDiagnoseFooter =>
      'Mettafy मन की सेहत में साथ देता है। यह निदान नहीं करता।';

  @override
  String get homeSignInToContinue => 'जारी रखने के लिए साइन इन करें';

  @override
  String get homeLeadNewUser => 'नया यूज़र';

  @override
  String get homeLeadReturning => 'लौटकर आया यूज़र';

  @override
  String get homeLeadIncomplete => 'अधूरा आकलन';

  @override
  String get homeLeadCompleted => 'पूरा आकलन';

  @override
  String get homeLeadAppointment => 'आने वाला अपॉइंटमेंट';

  @override
  String get homeLeadInactive => 'हाल में कोई गतिविधि नहीं';

  @override
  String get homeLeadReview => 'विशेषज्ञ की राय की सलाह';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return 'इस हफ़्ते $total में से $count चेक-इन';
  }

  @override
  String get homeOverviewEyebrowWide => 'सेहत का ओवरव्यू · इस हफ़्ते';

  @override
  String get homeThisWeek => 'इस हफ़्ते';

  @override
  String get homeHeroTitle => 'शामें ज़्यादा सुकून भरी';

  @override
  String homeHeroBodyWide(int count, int days) {
    return 'आपने पिछले $days दिनों में से $count दिन चेक-इन किया, और दो हफ़्ते पहले की तुलना में अब आपको शांत होने में कम समय लग रहा है।';
  }

  @override
  String homeHeroBody(int count, int days) {
    return 'आपने पिछले $days दिनों में से $count दिन चेक-इन किया, और अब आपको शांत होने में कम समय लग रहा है।';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$total में से $count';
  }

  @override
  String get homeStatCheckIns => 'चेक-इन';

  @override
  String homeMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get homeStatPractice => 'अभ्यास';

  @override
  String get homeStatAverageSleep => 'औसत नींद';

  @override
  String get homeSeeInsights => 'इनसाइट्स देखें';

  @override
  String get homeFirstStepsTitle => 'इसे अपना बनाने के लिए तीन छोटे कदम';

  @override
  String get homeFirstStepsBody => 'किसी भी क्रम में करें, या बाद में लौटें।';

  @override
  String get homeFirstStepAccount => 'अपना अकाउंट बनाएँ';

  @override
  String get homeFirstStepCheck => 'सेहत की जाँच करें';

  @override
  String get homeFirstStepBreathing => 'साँस का रीसेट आज़माएँ';

  @override
  String homeStepsDone(int done, int total) {
    return '$total में से $done कदम पूरे';
  }

  @override
  String get homeResumeCheckTitle => 'अपनी सेहत की जाँच जारी रखें';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return '$total में से $answered के जवाब · लगभग $minutes मिनट बाकी';
  }

  @override
  String homeAnswered(int answered, int total) {
    return '$total में से $answered के जवाब';
  }

  @override
  String get homeResumeCheckSaved =>
      'अब तक के आपके जवाब आपके अकाउंट में सेव हैं।';

  @override
  String get homeResume => 'जारी रखें';

  @override
  String get homeResultReadyTitle => 'आपकी सेहत की जाँच तैयार है';

  @override
  String get homeCompletedToday => 'आज पूरा हुआ';

  @override
  String get homeResultReadyBody =>
      'ज़्यादातर पहलू सामान्य दायरे में हैं। नींद ऐसा पहलू है जिस पर थोड़ा ध्यान देना अच्छा रहेगा।';

  @override
  String get homeScreeningNotDiagnosis =>
      'यह स्क्रीनिंग का नतीजा है, निदान नहीं।';

  @override
  String get homeViewResults => 'नतीजे देखें';

  @override
  String get homeNoCatchUpTitle => 'कुछ भी पूरा करने की जल्दी नहीं';

  @override
  String get homeNoCatchUpBody =>
      'कुछ समय हो गया है, और यह ठीक है। कुछ भी खोया नहीं। बस एक मिनट से शुरू करें।';

  @override
  String get homeOneMinuteReset => 'एक मिनट का रीसेट';

  @override
  String get homeLighterPlan => 'हल्का प्लान';

  @override
  String get homeLighterPlanToast => 'आज के लिए बस एक छोटी गतिविधि रखी गई है';

  @override
  String get homeReviewTitle => 'किसी विशेषज्ञ की राय मदद कर सकती है';

  @override
  String get homeReviewBody =>
      'आपकी हाल की स्क्रीनिंग बताती है कि किसी योग्य विशेषज्ञ से बात करना अच्छा रहेगा। यह एक सुझाव है, निदान नहीं।';

  @override
  String get homeFindProfessional => 'विशेषज्ञ खोजें';

  @override
  String get homeNotNow => 'अभी नहीं';

  @override
  String get homeToday => 'आज';

  @override
  String get homeTomorrow => 'कल';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन में',
      one: '1 दिन में',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return 'अपॉइंटमेंट · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return 'वीडियो कंसल्टेशन · $minutes मिनट';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · वीडियो, $minutes मिनट';
  }

  @override
  String get homeDetails => 'विवरण';

  @override
  String get homeReschedule => 'समय बदलें';

  @override
  String get homeJoinOpens => 'शुरू होने से 10 मिनट पहले जुड़ सकेंगे।';

  @override
  String get homeAppointmentsEyebrow => 'अपॉइंटमेंट';

  @override
  String get homeNothingBooked => 'कुछ बुक नहीं है';

  @override
  String get homeNothingBookedBody =>
      'जब आप किसी से बात करना चाहें, यहाँ समय ढूँढ सकते हैं।';

  @override
  String get homeMoodQuestion => 'अभी आप कैसा महसूस कर रहे हैं?';

  @override
  String get homeTapToCheckIn => 'चेक-इन के लिए टैप करें';

  @override
  String homeCheckInSavedMood(String mood) {
    return 'चेक-इन सेव हुआ · $mood';
  }

  @override
  String get homeAddDetail => 'और लिखें';

  @override
  String get homeRoutineLoadError => 'आपकी दिनचर्या लोड नहीं हुई';

  @override
  String get homeDailyPlan => 'रोज़ की गतिविधियों का प्लान';

  @override
  String get homeTodaysRoutine => 'आज की दिनचर्या';

  @override
  String homeDoneCount(int done, int total) {
    return '$total में से $done पूरे';
  }

  @override
  String get homeSeeAll => 'सभी देखें';

  @override
  String get homeNothingPlanned =>
      'आज के लिए कुछ तय नहीं है। आराम भी मायने रखता है।';

  @override
  String homeRoutineMeta(String slot, int minutes) {
    return '$slot · $minutes मिनट';
  }

  @override
  String homeRoutineMetaWeb(String slot, int minutes, String category) {
    return '$slot · $minutes मिनट · $category';
  }

  @override
  String homeRoutineRowLabel(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String homeRoutineSkipped(String meta) {
    return '$meta · छोड़ा गया';
  }

  @override
  String get homeReplaceOrSkip => 'बदलें या छोड़ें';

  @override
  String get homeNotTodayTitle => 'आज नहीं?';

  @override
  String get homeSwapShorter => 'कुछ छोटा चुनें';

  @override
  String get homeSwappedToast => '3 मिनट की ग्राउंडिंग से बदला गया';

  @override
  String get homeSkipKeepWeek => 'आज के लिए छोड़ें';

  @override
  String get homeSkippedToast => 'छोड़ दिया। यह बिल्कुल ठीक है।';

  @override
  String get homeTalkItThrough => 'बात करके देखें';

  @override
  String get homeTalkPrompt => 'क्या आप इस बारे में बात करना चाहेंगे?';

  @override
  String get homeAiCompanion => 'AI साथी';

  @override
  String get homeHumanSupport => 'इंसानी सहयोग';

  @override
  String get homeAiNotClinician => 'AI · डॉक्टर या थेरेपिस्ट नहीं';

  @override
  String get homeCompanionPrompt =>
      'आपके मन में जो भी हो, यहाँ अपने शब्दों में उस पर बात कर सकते हैं।';

  @override
  String get homeContinueConversation => 'बातचीत जारी रखें';

  @override
  String get homeTalkByVoice => 'आवाज़ से बात करें';

  @override
  String get homeMoodWeekFew =>
      'अपने हफ़्ते की तस्वीर देखने के लिए कुछ और दिन चेक-इन करें।';

  @override
  String get homeMoodWeekSteady => 'चेक-इन वाले दिनों में एक जैसा रहा।';

  @override
  String homeMoodWeekRange(String low, String high) {
    return '$low को सबसे कम, $high को सबसे ज़्यादा।';
  }

  @override
  String get homeMoodMonthFew =>
      'कुछ और हफ़्तों के चेक-इन से आपका ट्रेंड दिखेगा।';

  @override
  String get homeMoodMonthUp => 'पिछले कुछ हफ़्तों में धीरे-धीरे बेहतर।';

  @override
  String get homeMoodMonthDown => 'कुछ हफ़्ते पहले से थोड़ा कम।';

  @override
  String get homeMoodMonthSteady =>
      'पिछले कुछ हफ़्तों में काफ़ी हद तक एक जैसा।';

  @override
  String get homeMoodThisWeek => 'इस हफ़्ते का मूड';

  @override
  String get homeMoodThisMonth => 'इस महीने का मूड';

  @override
  String get homeRangeWeek => 'हफ़्ता';

  @override
  String get homeRangeMonth => 'महीना';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title. $summary';
  }

  @override
  String get homeAssessmentSummary => 'आकलन का सारांश';

  @override
  String get homeMoodCheckTypical => 'मूड जाँच · सामान्य दायरा';

  @override
  String get homeTodayScreening => 'आज · स्क्रीनिंग, निदान नहीं';

  @override
  String get homeResultTypicalLabel => 'नतीजा दायरे के सामान्य हिस्से में है';

  @override
  String get homeWellbeingCheck => 'सेहत की जाँच';

  @override
  String get homeSleepThisWeek => 'इस हफ़्ते की नींद';

  @override
  String get homeSleep => 'नींद';

  @override
  String get homeAverage => 'औसत';

  @override
  String homeSleepChartLabel(String average) {
    return 'इस हफ़्ते हर रात की नींद, आपके चेक-इन से। औसत $average।';
  }

  @override
  String homeSleepLongest(String day) {
    return '$day को सबसे ज़्यादा, आपके चेक-इन के जवाबों से।';
  }

  @override
  String get homeSleepEmpty =>
      'अपनी रातें यहाँ देखने के लिए चेक-इन में नींद वाले सवाल का जवाब दें।';

  @override
  String get homeSupportTitle => 'सहयोग, जब आप चाहें';

  @override
  String get homeSupportBody =>
      'इस हफ़्ते समय वाले मनोचिकित्सक, साइकोलॉजिस्ट और काउंसलर।';

  @override
  String get homeNeedHelpNow => 'अभी मदद चाहिए?';

  @override
  String homeContactEmergency(String crisisLine) {
    return 'स्थानीय आपातकालीन सेवाओं या $crisisLine से संपर्क करें।';
  }

  @override
  String get homeEyebrow => 'होम';

  @override
  String get homeCheckInSubtitle =>
      'एक मिनट, यह देखने के लिए कि आप कैसे हैं। सिर्फ़ मूड ज़रूरी है; बाकी सब वैकल्पिक है।';

  @override
  String get homeCancel => 'रद्द करें';

  @override
  String get homeSaveCheckIn => 'चेक-इन सेव करें';

  @override
  String get homeScaleEnergyQuestion => 'आपकी ऊर्जा कैसी है?';

  @override
  String get homeEnergyLow => 'कम';

  @override
  String get homeEnergySteady => 'ठीक';

  @override
  String get homeEnergyHigh => 'ज़्यादा';

  @override
  String get homeScaleSleepQuestion => 'कल रात आपकी नींद कैसी रही?';

  @override
  String get homeSleepPoorly => 'खराब';

  @override
  String get homeSleepLightly => 'कच्ची';

  @override
  String get homeSleepOkay => 'ठीक-ठाक';

  @override
  String get homeSleepWell => 'अच्छी';

  @override
  String get homeScaleStressQuestion => 'आज आपने कितना तनाव महसूस किया?';

  @override
  String get homeStressVeryLittle => 'बहुत कम';

  @override
  String get homeStressSome => 'थोड़ा';

  @override
  String get homeStressQuiteALot => 'काफ़ी ज़्यादा';

  @override
  String get homeChooseOne => 'एक चुनें';

  @override
  String get homeOptional => 'वैकल्पिक';

  @override
  String get homeNoteLabel => 'कुछ जो आप याद रखना चाहें? (वैकल्पिक)';

  @override
  String get homeNoteHint => 'आज के बारे में एक शब्द या कुछ पंक्तियाँ';

  @override
  String get homeNoteHelper => 'यह नोट सिर्फ़ आप देख सकते हैं।';

  @override
  String get homeCheckInPrivacy =>
      'चेक-इन से आप समय के साथ पैटर्न पहचान पाते हैं। ये सिर्फ़ आपके लिए निजी हैं और निदान नहीं हैं। जो चाहें छोड़ दें।';

  @override
  String get homeSupportSheetTitle => 'आपको इसका सामना अकेले नहीं करना है';

  @override
  String get homeSupportSheetBody =>
      'आपका चेक-इन सेव हो गया है। आपने जो लिखा, वह सच में बहुत मुश्किल लगता है। अगर आप खुद को नुकसान पहुँचाने के विचारों पर अमल कर सकते हैं, या आप अभी सुरक्षित नहीं हैं, तो कृपया अभी किसी से बात करें।';

  @override
  String get homeCall => 'कॉल करें';

  @override
  String get homeMoreHelp => 'अभी मदद पाने के और तरीके';

  @override
  String get homeBackToHome => 'होम पर लौटें';

  @override
  String get homeNotEmergency =>
      'Mettafy कोई आपातकालीन सेवा नहीं है और चेक-इन की निगरानी नहीं करता।';

  @override
  String get homeConnectionError => 'अपना कनेक्शन देखें और फिर से कोशिश करें।';

  @override
  String get homeMarkAllRead => 'सभी को पढ़ा हुआ मानें';

  @override
  String get homeNotificationSettings => 'सूचना सेटिंग्स';

  @override
  String get homeNotificationsNew => 'नई';

  @override
  String get homeNotificationsEarlier => 'पहले की';

  @override
  String get homeAllCaughtUpSentence => 'आपने सब देख लिया है।';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पिछली बार देखने के बाद $count नई।',
      one: 'पिछली बार देखने के बाद 1 नई।',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title. $body. $when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return 'बिना पढ़ी। $title. $body. $when';
  }

  @override
  String get homeNotificationPrivacy =>
      'सूचनाएँ आपकी लॉक स्क्रीन पर कभी नतीजे, विशेषज्ञों के नाम या बातचीत का टेक्स्ट नहीं दिखातीं।';

  @override
  String get homeFilterAll => 'सभी';

  @override
  String get homeFilterUnread => 'बिना पढ़ी';

  @override
  String homeFilterUnreadCount(int count) {
    return 'बिना पढ़ी · $count';
  }

  @override
  String get homeAllCaughtUp => 'आपने सब देख लिया है';

  @override
  String get homeAllCaughtUpBody => 'नए रिमाइंडर और अपडेट यहाँ दिखेंगे।';

  @override
  String get homeNothingHereYet => 'अभी यहाँ कुछ नहीं है';

  @override
  String get homeNothingHereYetBody =>
      'रिमाइंडर, अपॉइंटमेंट के अपडेट और आपकी साप्ताहिक समीक्षा यहाँ दिखेंगे।';

  @override
  String get homeShowAll => 'सभी दिखाएँ';

  @override
  String get homeNotificationsLoadError => 'हम आपकी सूचनाएँ लोड नहीं कर पाए';

  @override
  String get homeJustNow => 'अभी-अभी';

  @override
  String homeMinutesAgo(int minutes) {
    return '$minutes मिनट पहले';
  }

  @override
  String homeHoursAgo(int hours) {
    return '$hours घंटे पहले';
  }

  @override
  String get homeYesterday => 'कल';

  @override
  String get homeSkyNoteWaiting =>
      'कल रात आपने खुद के लिए जो नोट लिखा था, वह नीचे आपका इंतज़ार कर रहा है।';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट',
      one: '1 मिनट',
    );
    return 'इस हफ़्ते $_temp0 का अभ्यास। हर पल जुड़ता जाता है।';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '1 दिन',
    );
    return 'इस हफ़्ते आपने $_temp0 चेक-इन किया।';
  }

  @override
  String get homeSkyFresh => 'आज एक छोटा कदम ही काफ़ी है।';

  @override
  String get homeSkyCaredToday => 'आज आपने अपने लिए समय निकाल लिया है।';

  @override
  String get homeMoodReplyLow =>
      'बताने के लिए शुक्रिया। आज के दिन को हल्का और सहज रखते हैं।';

  @override
  String get homeMoodReplyOkay =>
      'चेक-इन के लिए शुक्रिया। यह रहा आपके लिए कुछ सुकून भरा।';

  @override
  String get homeMoodReplyHigh =>
      'बहुत बढ़िया। आइए इस एहसास को थोड़ा और टिकाएँ।';

  @override
  String get homeSupportStripTitle => 'किसी से बात करनी है?';

  @override
  String get homeSupportStripBody => 'मुफ़्त और गोपनीय सहयोग कभी भी उपलब्ध है।';

  @override
  String get homeSupportStripAction => 'सहयोग';

  @override
  String get homeMomentEyebrow => 'आज का आपका पल';

  @override
  String get homeMomentWhyLow =>
      'छोटा और सहज, जब मन भारी लगे। इसमें कुछ भी सही या गलत नहीं।';

  @override
  String get homeMomentWhyHigh =>
      'अच्छे पल तब ज़्यादा देर टिकते हैं, जब आप रुककर उन्हें महसूस करते हैं।';

  @override
  String get homeMomentDone =>
      'आज का हो गया। इससे ज़्यादा जो भी हो, वह बोनस है।';

  @override
  String get homeMomentBegin => 'शुरू करें';

  @override
  String get homeMomentOtherIdeas => 'और सुझाव';

  @override
  String get homeMomentFewerIdeas => 'कम सुझाव';

  @override
  String get homeMomentOrIfYouPrefer => 'या, अगर आप चाहें';

  @override
  String get homeMomentAllDone =>
      'आज की योजना पूरी हो गई। इससे ज़्यादा जो भी हो, वह बोनस है।';

  @override
  String get homeMomentExplore => 'अभ्यास देखें';

  @override
  String get homeSkyTitle => 'आपका आसमान';

  @override
  String get homeSkyStay => 'सितारे हमेशा रहते हैं।';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अब तक देखभाल के $count पल',
      one: 'अब तक देखभाल का 1 पल',
      zero: 'आपका पहला सितारा बस एक पल दूर है',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return 'हर अभ्यास और चेक-इन से एक सितारा जुड़ता है। $next सितारे होने पर एक नया तारामंडल बनेगा।';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सितारे',
      one: '1 सितारा',
    );
    return '$_temp0, देखभाल के हर पल के लिए एक';
  }

  @override
  String get homeFollowEyebrow => 'पिछली बात को आगे बढ़ाते हुए';

  @override
  String get homeFollowBetter => 'सोचा था उससे बेहतर रहा';

  @override
  String get homeFollowStill => 'अब भी मन में है';

  @override
  String get homeFollowTalk => 'इस पर बात करें';

  @override
  String get homeFollowBetterReply =>
      'अच्छा लगा कि जितना डर था, उससे बेहतर रहा। अगली बार के लिए यह याद रखने लायक है।';

  @override
  String get homeFollowStillReply =>
      'कोई बात नहीं। कुछ मिनट के लिए इसे अलग रख देना मदद कर सकता है, या हम इस पर बात कर सकते हैं।';

  @override
  String get homePatternEyebrow => 'आपका पैटर्न बन रहा है';

  @override
  String get homePatternBadge =>
      'आपकी सबसे ज़्यादा मदद किससे होती है · जल्द आ रहा है';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और चेक-इन',
      one: 'एक और चेक-इन',
    );
    return '$_temp0 के बाद आपका पहला पैटर्न यहाँ दिखेगा, जैसे कौन-सा अभ्यास आपकी शामें बेहतर बनाता है।';
  }

  @override
  String get homePatternReadyTitle => 'आपका पहला पैटर्न तैयार है';

  @override
  String get homePatternReadyBody =>
      'आपके अपने चेक-इन से देखें कि आपके दिन अक्सर किन चीज़ों से बेहतर होते हैं।';

  @override
  String get homeThoughtEyebrow => 'आज का विचार';

  @override
  String get homeThoughtAnother => 'एक और विचार';

  @override
  String get homeThought1Head => 'नाम दें, तो संभालना आसान।';

  @override
  String get homeThought1Body =>
      'किसी भावना को शब्दों में कहने से वह थोड़ी छोटी लग सकती है।';

  @override
  String get homeThought2Head => 'आराम भी काम का हिस्सा है।';

  @override
  String get homeThought2Body =>
      'अभी थोड़ा रुकना ही आगे चलते रहने का तरीका है।';

  @override
  String get homeThought3Head => 'आपकी साँस हमेशा आपके साथ है।';

  @override
  String get homeThought3Body =>
      'धीरे-धीरे साँस छोड़ने से शरीर शांत होने लगता है।';

  @override
  String get homeThought4Head => 'छोटा भी मायने रखता है।';

  @override
  String get homeThought4Body => 'अपने साथ दो मिनट की नरमी भी नरमी ही है।';

  @override
  String get homeThought5Head => 'भावनाएँ मेहमान हैं।';

  @override
  String get homeThought5Body =>
      'वे आती हैं, कुछ देर रुकती हैं, और फिर चली जाती हैं।';

  @override
  String get homeThought6Head => 'खुद से दोस्त की तरह पेश आएँ।';

  @override
  String get homeThought6Body =>
      'जिस दोस्त का दिन आपके जैसा रहा हो, उससे आप क्या कहेंगे? वही बात खुद से कहकर देखें।';

  @override
  String get homeThought7Head => 'एक अच्छी बात पर ध्यान दें।';

  @override
  String get homeThought7Body =>
      'बड़ी होना ज़रूरी नहीं। एक गरम कप, एक प्यारी बात, थोड़ा-सा आसमान।';

  @override
  String get homeNoteEyebrowWrite => 'कल सुबह के लिए खुद को एक नोट';

  @override
  String get homeNoteEyebrowRead => 'कल रात का एक नोट';

  @override
  String get homeNotePrompt => 'सुबह के लिए एक प्यारी-सी पंक्ति लिख छोड़ें';

  @override
  String get homeTomorrowNoteHint => 'आज आपने सब संभाल लिया। आराम से चलें।';

  @override
  String get homeNoteSave => 'कल के लिए रखें';

  @override
  String get homeNoteSaved => 'सेव हो गया। जागने पर यह आपका इंतज़ार करेगा।';

  @override
  String get homeNoteChange => 'नया लिखें';

  @override
  String homeNoteWritten(String time) {
    return 'आपने $time पर लिखा';
  }

  @override
  String get homeNoteNotSaved =>
      'आपका नोट सेव नहीं हुआ। कृपया फिर से कोशिश करें।';

  @override
  String get homeRhythmTitle => 'हल्का-सा चेक-इन किस समय हो?';

  @override
  String get homeRhythmBody =>
      'सिर्फ़ आपके चुने हुए समय पर, दिन में दो बार से ज़्यादा कभी नहीं। आप इसे कभी भी सेटिंग्स में बदल सकते हैं।';

  @override
  String get homeRhythmMornings => 'सुबह';

  @override
  String get homeRhythmEvenings => 'शाम';

  @override
  String get homeRhythmBoth => 'दोनों';

  @override
  String get homeRhythmNotNow => 'अभी नहीं';

  @override
  String get homeRhythmSaved =>
      'हो गया। आप समय कभी भी सेटिंग्स में बदल सकते हैं।';

  @override
  String get homeRhythmOff =>
      'कोई चेक-इन नहीं। जब भी आप खोलें, Mettafy यहीं है।';

  @override
  String homeCompany(int count) {
    return 'पिछले एक घंटे में $count लोगों ने Mettafy के साथ सुकून का एक पल बिताया';
  }

  @override
  String get homeWeekMoodDays => 'जिन दिनों आपने चेक-इन किया, उनका मूड';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day: $mood';
  }

  @override
  String get homeWeekNoCheckIn => 'कोई चेक-इन नहीं';

  @override
  String homeTomorrowEyebrow(String day) {
    return 'कल · $day';
  }

  @override
  String get homeTomorrowWaits => 'यह यहीं रहेगा, जब भी आप तैयार हों।';

  @override
  String get insRangeWeek => 'हफ़्ता';

  @override
  String get insRangeMonth => 'महीना';

  @override
  String get insRangeQuarter => '3 महीने';

  @override
  String get insRangeWeekPhrase => 'इस हफ़्ते';

  @override
  String get insRangeMonthPhrase => 'पिछले चार हफ़्तों';

  @override
  String get insRangeQuarterPhrase => 'पिछले तीन महीनों';

  @override
  String insPeriod(String start, String end) {
    return '$start से $end';
  }

  @override
  String get insMetricMood => 'मूड';

  @override
  String get insMetricSleep => 'नींद';

  @override
  String get insMetricStress => 'तनाव';

  @override
  String get insMetricEnergy => 'ऊर्जा';

  @override
  String get insMetricPractice => 'अभ्यास';

  @override
  String get insMetricCheckins => 'चेक-इन';

  @override
  String get insLegendMood => 'मूड, खुद की रेटिंग';

  @override
  String get insLegendSleep => 'नींद, घंटे (अनुमानित)';

  @override
  String get insLegendStress => 'तनाव, खुद की रेटिंग';

  @override
  String get insLegendEnergy => 'ऊर्जा, खुद की रेटिंग';

  @override
  String get insLegendPractice => 'अभ्यास, मिनट';

  @override
  String get insLegendCheckins => 'चेक-इन';

  @override
  String insMinutes(int count) {
    return '$count मिनट';
  }

  @override
  String get insCheckedIn => 'चेक-इन किया';

  @override
  String get insNoCheckIn => 'चेक-इन नहीं';

  @override
  String insDaysOfTotal(int count, int total) {
    return '$total में से $count दिन';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$total में से $count';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return '$hours घं $minutes मि';
  }

  @override
  String get insYouAddedNote => 'आपने एक नोट जोड़ा।';

  @override
  String get insUsualForming => 'आपका सामान्य दायरा अभी बन रहा है।';

  @override
  String insUsualClose(String value) {
    return 'आपके सामान्य ($value) के करीब।';
  }

  @override
  String insUsualLower(String value) {
    return 'आपके सामान्य ($value) से थोड़ा कम।';
  }

  @override
  String insUsualHigher(String value) {
    return 'आपके सामान्य ($value) से थोड़ा ज़्यादा।';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric: $range में कोई एंट्री नहीं।';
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
    return '$range में $metric। सबसे कम $low, $lowDay को; सबसे ज़्यादा $high, $highDay को। $baseline';
  }

  @override
  String insChartEvent(String day, String note) {
    return '$day, $note';
  }

  @override
  String insChartWithMarkers(String summary, String markers) {
    return '$summary चिह्नित दिन: $markers';
  }

  @override
  String get insSeeTrend => 'ट्रेंड देखें';

  @override
  String get insFindProfessional => 'विशेषज्ञ खोजें';

  @override
  String get insSignInToContinue => 'जारी रखने के लिए साइन इन करें';

  @override
  String get insStateReady => 'डेटा के साथ ओवरव्यू';

  @override
  String get insStateLoading => 'लोड हो रहा है';

  @override
  String get insStateEmpty => 'खाली · अभी कोई चेक-इन नहीं';

  @override
  String get insStateInsufficient => 'आधार बन रहा है · 3 से कम चेक-इन';

  @override
  String get insStateConsent => 'ट्रेंड के लिए सहमति चाहिए';

  @override
  String get insStateUpgrade => 'Mettafy Pro चाहिए · 3 महीने का व्यू';

  @override
  String get insStateError => 'एरर';

  @override
  String get insSectionMoodStress => 'मूड और तनाव';

  @override
  String get insSectionMoodStressDesc =>
      'औसत और कितने दिन आपने नोट जोड़ा (नोट खुद कभी नहीं)';

  @override
  String get insSectionSleep => 'नींद';

  @override
  String get insSectionSleepDesc => 'औसत घंटे और आपके सामान्य से कम वाली रातें';

  @override
  String get insSectionPractice => 'अभ्यास और दिनचर्या';

  @override
  String get insSectionPracticeDesc => 'सेशन और मिनट';

  @override
  String get insSectionCheckins => 'चेक-इन की नियमितता';

  @override
  String get insSectionCheckinsDesc => 'आपने कितने दिन चेक-इन किया';

  @override
  String get insSectionNotes => 'आपके चेक-इन नोट्स';

  @override
  String get insSectionNotesDesc =>
      'शुरू में बंद। जब तक आप शामिल न करें, नोट्स निजी रहते हैं';

  @override
  String get insSectionScreenings => 'स्क्रीनिंग के नतीजे';

  @override
  String get insSectionScreeningsDesc =>
      'सिर्फ़ ताज़ा नतीजे। स्क्रीनिंग का नतीजा, निदान नहीं';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary $metric से तुलना: $reading';
  }

  @override
  String get insLegendUsualRange => 'आपका सामान्य दायरा';

  @override
  String get insLegendNoted => 'आपने जो नोट किया';

  @override
  String get insTableUsualForming => 'सामान्य अभी बन रहा है';

  @override
  String get insTableNearUsual => 'सामान्य के करीब';

  @override
  String get insTableAboveUsual => 'सामान्य से ऊपर';

  @override
  String get insTableBelowUsual => 'सामान्य से नीचे';

  @override
  String get insTableDay => 'दिन';

  @override
  String get insTableDate => 'तारीख';

  @override
  String get insTableCompared => 'सामान्य से तुलना';

  @override
  String get insTableNoEntry => 'कोई एंट्री नहीं';

  @override
  String get insTableNotEstimated => 'अनुमान नहीं लगाया';

  @override
  String get insTimeRange => 'समय अवधि';

  @override
  String get insCaptionWeek => 'इस हफ़्ते';

  @override
  String get insCaptionMonth => 'पिछले 4 हफ़्ते';

  @override
  String get insCaptionQuarter => 'पिछले 3 महीने';

  @override
  String insOpenTrend(String metric) {
    return '$metric, विस्तृत ट्रेंड खोलें';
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
    return 'सामान्य दायरा बन रहा है · $progress';
  }

  @override
  String get insHeatLess => 'कम';

  @override
  String get insHeatMoreMinutes => 'ज़्यादा मिनट';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return 'पिछले $total दिनों में से $days दिन अभ्यास';
  }

  @override
  String get insCheckinConsistency => 'चेक-इन की नियमितता';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return 'पिछले $total दिनों में से $days दिन चेक-इन किया';
  }

  @override
  String get insMissedDaysNote =>
      'कुछ दिन छूट जाना ठीक है। ट्रेंड सिर्फ़ मौजूद डेटा इस्तेमाल करते हैं और खाली जगहों को कभी अनुमान से नहीं भरते।';

  @override
  String get insPersonalGoals => 'निजी लक्ष्य';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title: $caption';
  }

  @override
  String get insHowWorkedOut => 'यह कैसे निकाला गया';

  @override
  String get insHideHowWorkedOut => 'यह कैसे निकाला गया, छिपाएँ';

  @override
  String get insFactUsed => 'किस डेटा से';

  @override
  String get insFactWhen => 'कब';

  @override
  String get insFactMayMean => 'इसका क्या मतलब हो सकता है';

  @override
  String get insFactCannotTell => 'यह आपको क्या नहीं बता सकता';

  @override
  String get insNotNow => 'अभी नहीं';

  @override
  String get insReviewPromptNote =>
      'यह एक सुझाव है, निदान नहीं। जब तक आप न चाहें, कुछ भी साझा नहीं होता।';

  @override
  String get insInsufficientTitle => 'ट्रेंड के लिए लगभग काफ़ी';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चेक-इन',
      two: 'दो चेक-इन',
      one: 'एक चेक-इन',
      zero: 'कोई चेक-इन नहीं',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और',
      one: 'एक और',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return 'अब तक $soFar। $more हो जाएँ तो हम बिना अंदाज़ा लगाए आपकी पहली रेखा बना सकते हैं।';
  }

  @override
  String get insCheckInNow => 'अभी चेक-इन करें';

  @override
  String get insInsufficientNote => 'हम खाली जगहों को कभी अनुमान से नहीं भरते।';

  @override
  String get insConsentTitle => 'ट्रेंड और इनसाइट्स चालू करें';

  @override
  String get insConsentBody =>
      'इनसाइट्स आपके अपने चेक-इन और अभ्यास की तुलना आपके सामान्य से करती हैं, और पैटर्न बताती हैं। किसी के साथ कुछ भी साझा नहीं होता।';

  @override
  String get insConsentCta => 'इनसाइट्स चालू करें';

  @override
  String get insConsentNote =>
      'आप इसे कभी भी प्राइवेसी सेटिंग्स में बंद कर सकते हैं।';

  @override
  String get insErrorTitle => 'हम आपकी इनसाइट्स लोड नहीं कर पाए';

  @override
  String get insErrorBody =>
      'यह हमारी तरफ़ की या कनेक्शन की समस्या है। आपका डेटा सुरक्षित है।';

  @override
  String get insTryAgain => 'फिर से कोशिश करें';

  @override
  String get insErrorNote =>
      'अब भी काम नहीं कर रहा? अभी किए गए चेक-इन हमारे वापस आते ही जुड़ जाएँगे।';

  @override
  String get insEmptyTitle => 'आपके ट्रेंड यहाँ से शुरू होते हैं';

  @override
  String get insEmptyBody =>
      'कुछ बार चेक-इन करें और यह पेज आपके अपने पैटर्न से भर जाएगा: मूड, नींद और अभ्यास।';

  @override
  String get insEmptyCta => 'पहला चेक-इन करें';

  @override
  String get insEmptyNote => 'इसमें लगभग दस सेकंड लगते हैं।';

  @override
  String insCheckinsDone(int done, int total) {
    return '$total में से $done चेक-इन पूरे';
  }

  @override
  String get insLoading => 'आपकी इनसाइट्स लोड हो रही हैं';

  @override
  String get insStatePickerTitle => 'इनसाइट्स की स्थिति का प्रीव्यू';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first और $second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day: $note';
  }

  @override
  String get insCompareWith => 'इससे तुलना करें';

  @override
  String get insUsualFormingTitle => 'आपका सामान्य दायरा अभी बन रहा है';

  @override
  String insUsualFormingBody(String metric) {
    return 'हम इसे $metric की 14 दिनों की रेटिंग से तय करते हैं। तब तक रेखा सिर्फ़ वही दिखाती है जो आपने दर्ज किया, और हम कोई तुलना नहीं करते।';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return 'सामान्य दायरा: $progress';
  }

  @override
  String insDaysAWeek(String count) {
    return 'हफ़्ते में $count दिन';
  }

  @override
  String insPerWeek(String value) {
    return 'हफ़्ते में $value';
  }

  @override
  String get insComparedWithUsual => 'आपके सामान्य से तुलना';

  @override
  String get insYourUsual => 'आपका सामान्य';

  @override
  String get insUsualExplained =>
      'आपका सामान्य, इस हफ़्ते से पहले के चार हफ़्तों में आपकी अपनी एंट्री का बीच का मान है।';

  @override
  String get insExplainShows => 'यह क्या दिखाता है';

  @override
  String get insExplainNotShow => 'यह क्या नहीं दिखाता';

  @override
  String get insExplainNext => 'आप आगे क्या कर सकते हैं';

  @override
  String get insThingsNoted => 'आपने जो नोट किया';

  @override
  String get insNothingNoted =>
      'इस अवधि में कुछ नोट नहीं किया। जिन दिनों आप चेक-इन में नोट जोड़ते हैं, वे यहाँ और चार्ट पर चिह्नित होते हैं; नोट खुद निजी रहता है।';

  @override
  String get insKeepItGoing => 'इसे जारी रखें';

  @override
  String get insRelatedActivities => 'मिलती-जुलती गतिविधियाँ';

  @override
  String insActivityMeta(int minutes, String category) {
    return '$minutes मिनट · $category';
  }

  @override
  String get insShareView => 'यह व्यू किसी विशेषज्ञ के साथ साझा करें';

  @override
  String get insReportWeekly => 'साप्ताहिक रिपोर्ट';

  @override
  String get insReportMonthly => 'मासिक रिपोर्ट';

  @override
  String get insReportQuarterly => 'तीन महीने का सारांश';

  @override
  String get insExportCopied =>
      'सारांश कॉपी हो गया। इस वर्शन में PDF एक्सपोर्ट अभी तैयार नहीं है।';

  @override
  String get insQuarterlyUpgradeTitle =>
      'तिमाही रिपोर्ट Mettafy Pro के साथ मिलती है';

  @override
  String get insUseMonthlyReport => 'मासिक रिपोर्ट इस्तेमाल करें';

  @override
  String get insReportLoadFailed => 'हम आपकी रिपोर्ट लोड नहीं कर पाए';

  @override
  String get insCheckConnection => 'अपना कनेक्शन देखें और फिर से कोशिश करें।';

  @override
  String get insReportLoading => 'आपकी रिपोर्ट लोड हो रही है';

  @override
  String get insStatCheckins => 'चेक-इन';

  @override
  String get insStatPractice => 'अभ्यास';

  @override
  String get insStatAvgSleep => 'औसत नींद';

  @override
  String get insWentWell => 'क्या अच्छा रहा';

  @override
  String get insWorthNoticing => 'ध्यान देने लायक';

  @override
  String get insSuggestionNextWeek => 'अगले हफ़्ते के लिए सुझाव';

  @override
  String get insSuggestion => 'सुझाव';

  @override
  String get insUpdateRoutine => 'मेरी दिनचर्या अपडेट करें';

  @override
  String get insTryIt => 'आज़माएँ';

  @override
  String get insReportFootnote =>
      'आपके अपने चेक-इन और गतिविधि से बना। यह क्लिनिकल आकलन नहीं है। साप्ताहिक, मासिक और तीन महीने की रिपोर्ट एक ही ढाँचे में होती हैं।';

  @override
  String get insShareWithPro => 'विशेषज्ञ के साथ साझा करें';

  @override
  String get insShareIntro =>
      'चुनें कि इसमें क्या जाए। जब तक आप नीचे सहमति न दें, कुछ नहीं भेजा जाता, और आप बाद में पहुँच वापस ले सकते हैं।';

  @override
  String insSharedWith(String name) {
    return '$name के साथ साझा किया';
  }

  @override
  String get insSharedWithGeneric => 'आपके विशेषज्ञ के साथ साझा किया';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'वे सिर्फ़ आपके चुने हुए $count हिस्से देखते हैं, $period के लिए।',
      one: 'वे सिर्फ़ आपका चुना हुआ 1 हिस्सा देखते हैं, $period के लिए।',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => 'वापस लें';

  @override
  String get insWithdrawn => 'पहुँच वापस ले ली गई। सारांश अब साझा नहीं है।';

  @override
  String get insWhatToInclude => 'क्या शामिल करें';

  @override
  String get insSendTo => 'किसे भेजें';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · आपकी केयर टीम';
  }

  @override
  String get insNobodyDownload => 'किसी को नहीं, मुझे इसे डाउनलोड करना है';

  @override
  String get insKeepCopy => 'अपने लिए एक कॉपी रखें';

  @override
  String get insPreviewWhatTheySee => 'देखें कि उन्हें क्या दिखेगा';

  @override
  String get insPreview => 'प्रीव्यू';

  @override
  String get insChooseOneSection =>
      'आगे बढ़ने के लिए कम से कम एक हिस्सा चुनें।';

  @override
  String get insShareSummary => 'सारांश साझा करें';

  @override
  String get insExportPdf => 'PDF एक्सपोर्ट करें';

  @override
  String insConsentAgree(String name) {
    return 'मैं यह सारांश $name के साथ साझा करने के लिए सहमत हूँ।';
  }

  @override
  String get insConsentDetail =>
      'वे सिर्फ़ ऊपर दिए हिस्से देखेंगे। प्राइवेसी सेटिंग्स में पहुँच कभी भी वापस ली जा सकती है।';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => 'चुना गया';

  @override
  String get insNotChecked => 'नहीं चुना गया';

  @override
  String get insPreviewNotes => 'इस अवधि के आपके चेक-इन नोट्स, पूरे दिखाए गए।';

  @override
  String get insPreviewScreenings =>
      'आपकी स्क्रीनिंग के ताज़ा नतीजे। स्क्रीनिंग का नतीजा, निदान नहीं।';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return '$name द्वारा सहमति से साझा किया गया, खुद दर्ज किया गया डेटा। यह क्लिनिकल आकलन नहीं है।';
  }

  @override
  String insNotIncluded(String sections) {
    return 'शामिल नहीं: $sections।';
  }

  @override
  String get insNotIncludedNothing => 'शामिल नहीं: कुछ भी नहीं छोड़ा गया।';

  @override
  String get insTitle => 'इनसाइट्स';

  @override
  String get insWhatWeNoticed => 'हमने क्या देखा';

  @override
  String get insOverviewFootnote =>
      'आपके अपने चेक-इन और गतिविधि से बना। यह क्लिनिकल आकलन नहीं है।';

  @override
  String get insViewAsChart => 'चार्ट के रूप में देखें';

  @override
  String get insViewAsTable => 'टेबल के रूप में देखें';

  @override
  String get insDownloadPdf => 'PDF के रूप में डाउनलोड करें';

  @override
  String get insWebSubtitle =>
      'आपके अपने पैटर्न, आपके सामान्य से तुलना में। आपके चेक-इन और गतिविधि से बने।';

  @override
  String get insPreviewStates => 'इनसाइट्स की स्थितियों का प्रीव्यू';

  @override
  String get insStatCheckinDays => 'चेक-इन वाले दिन';

  @override
  String get insStatAverageSleep => 'औसत नींद';

  @override
  String get insStatAverageMood => 'औसत मूड, 5 में से';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source। $period।';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period। इसे अपने पास रखें या अपनी केयर टीम में किसी के साथ साझा करें।';
  }

  @override
  String get insDownloadPdfShort => 'PDF डाउनलोड करें';

  @override
  String get onbTagline => 'हर दिन, थोड़ा और सुकून';

  @override
  String get onbSplashOpening => 'Mettafy खुल रहा है';

  @override
  String onbStepOf(int step, int total) {
    return 'चरण $step / $total';
  }

  @override
  String get onbBack => 'वापस';

  @override
  String get onbSkip => 'छोड़ें';

  @override
  String get onbContinue => 'जारी रखें';

  @override
  String get onbOptional => 'वैकल्पिक';

  @override
  String get onbDone => 'हो गया';

  @override
  String get onbWelcomeOrbLabel => 'Mettafy साथी';

  @override
  String get onbWelcomeBody =>
      'आपके मन का साथी: चेक-इन करें, अभ्यास करें, और जब चाहें किसी विशेषज्ञ तक पहुँचें।';

  @override
  String get onbCreateAccount => 'अपना अकाउंट बनाएँ';

  @override
  String get onbHaveAccount => 'मेरा अकाउंट पहले से है';

  @override
  String get onbWelcomeAdultsNote =>
      '18 साल और उससे ज़्यादा उम्र के वयस्कों के लिए। Mettafy आपकी मन की सेहत में साथ देता है और विशेषज्ञ की देखभाल की जगह नहीं लेता।';

  @override
  String get onbProSignInLink => 'विशेषज्ञ साइन-इन';

  @override
  String get onbAdminSignInLink => 'एडमिन साइन-इन';

  @override
  String get onbWelcomeStoryTitle => 'रोज़ की मन की सेहत के लिए एक समझदार साथी';

  @override
  String get onbWelcomeStoryBody =>
      'स्क्रीनिंग, रोज़ का अभ्यास और इंसानी देखभाल, एक शांत जगह पर। इसे अपने फ़ोन, टैबलेट या कंप्यूटर पर इस्तेमाल करें।';

  @override
  String get onbStoryTitle => 'कुछ सवाल, ताकि यह आपका अपना लगे';

  @override
  String get onbStoryBody =>
      'लगभग पाँच मिनट। जिसका जवाब न देना चाहें, उसे छोड़ दें, और बाद में अपने फ़ोन पर पूरा करें।';

  @override
  String get onbStoryPointPrivate => 'आपके जवाब सिर्फ़ आपके लिए निजी हैं';

  @override
  String get onbStoryPointScreening =>
      'स्क्रीनिंग आपका साथ देती है। यह कभी निदान नहीं करती';

  @override
  String get onbStoryPointDevices =>
      'यहाँ शुरू करें, किसी भी डिवाइस पर पूरा करें';

  @override
  String get onbStoryPointTwoStep => 'हर साइन-इन पर दो-चरणीय सत्यापन';

  @override
  String get onbAccountEye => 'अकाउंट';

  @override
  String get onbAccountTitle => 'अपना अकाउंट बनाएँ';

  @override
  String get onbAccountBody =>
      'आपके ईमेल से ही आप साइन इन करते हैं और अकाउंट वापस पाते हैं। इसे कोई और नहीं देखता।';

  @override
  String get onbAccountCta => 'अकाउंट बनाएँ';

  @override
  String get onbAccountErrorTitle => 'हम आपका अकाउंट नहीं बना पाए';

  @override
  String get onbFirstNameLabel => 'पहला नाम';

  @override
  String get onbFirstNameHint => 'हम आपको किस नाम से बुलाएँ?';

  @override
  String get onbEmailLabel => 'ईमेल पता';

  @override
  String get onbEmailHint => 'you@example.com';

  @override
  String get onbPasswordLabel => 'पासवर्ड';

  @override
  String get onbPasswordHint => 'पासवर्ड चुनें';

  @override
  String get onbPasswordHelper =>
      'कम से कम 12 अक्षर। एक छोटा वाक्यांश अच्छा रहता है।';

  @override
  String get onbNameError => 'हमें बताएँ कि आपको किस नाम से बुलाएँ';

  @override
  String get onbEmailRequired => 'अपना ईमेल पता डालें';

  @override
  String get onbEmailInvalid =>
      'ईमेल पता जाँचें। यह you@example.com जैसा होना चाहिए';

  @override
  String get onbPasswordError =>
      'कम से कम 12 अक्षर इस्तेमाल करें। एक छोटा वाक्यांश अच्छा रहता है।';

  @override
  String get onbLoginEye => 'लॉग इन';

  @override
  String get onbLoginTitle => 'फिर से स्वागत है';

  @override
  String get onbLoginBody => 'जहाँ छोड़ा था, वहीं से शुरू करें।';

  @override
  String get onbLoginCta => 'लॉग इन करें';

  @override
  String get onbLoginForgot => 'पासवर्ड भूल गए?';

  @override
  String get onbSignInStoryBody =>
      'जहाँ छोड़ा था, वहीं से शुरू करें: आपकी दिनचर्या, आपके चेक-इन और जो कुछ भी आपने सेव किया है।';

  @override
  String get onbSignInEmailInvalid => 'ईमेल पता जाँचें';

  @override
  String get onbPasswordRequired => 'अपना पासवर्ड डालें';

  @override
  String get onbRecoveryCodeError => 'पूरा रिकवरी कोड डालें';

  @override
  String get onbCodeError => 'अपने ऑथेंटिकेटर ऐप से 6 अंक डालें';

  @override
  String get onbForgotToast =>
      'अगर उस ईमेल का अकाउंट है, तो रीसेट लिंक भेजा जा रहा है।';

  @override
  String get onbProStoryTitle =>
      'आपके क्लाइंट, सिर्फ़ उतनी जानकारी के साथ जितनी उन्होंने साझा करना चुना';

  @override
  String get onbProStoryBody =>
      'अपॉइंटमेंट, साझा की गई स्क्रीनिंग और केयर प्लान देखने के लिए अपने Mettafy वर्कस्पेस में साइन इन करें।';

  @override
  String get onbProStoryPointClients =>
      'आप क्या देख सकते हैं, यह क्लाइंट तय करते हैं';

  @override
  String get onbProStoryPointRecorded => 'हर पहुँच दर्ज की जाती है';

  @override
  String get onbAdminStoryTitle => 'Mettafy को सुरक्षित तरीके से चलाएँ';

  @override
  String get onbAdminStoryBody =>
      'सामग्री, प्रश्नावलियाँ, लोग और नीतियाँ। एडमिन कभी नोट या बातचीत का टेक्स्ट नहीं देखते।';

  @override
  String get onbAdminStoryPointRoles =>
      'भूमिका के आधार पर पहुँच, सर्वर पर लागू';

  @override
  String get onbAdminStoryPointAudit => 'हर कार्रवाई ऑडिट लॉग में दर्ज होती है';

  @override
  String get onbProSignInEye => 'विशेषज्ञ वर्कस्पेस';

  @override
  String get onbProSignInTitle => 'अपने वर्कस्पेस में साइन इन करें';

  @override
  String get onbProSignInBody =>
      'अपना सत्यापित वर्क अकाउंट इस्तेमाल करें। आपके क्लाइंट की सुरक्षा के लिए इसके बाद एक दूसरा चरण होगा।';

  @override
  String get onbAdminSignInEye => 'प्रशासन';

  @override
  String get onbAdminSignInTitle => 'एडमिन कंसोल में साइन इन करें';

  @override
  String get onbAdminSignInBody =>
      'अपना एडमिनिस्ट्रेटर अकाउंट इस्तेमाल करें। हर साइन-इन पर इसके बाद एक दूसरा चरण होगा।';

  @override
  String get onbSignInErrorTitle => 'यह काम नहीं किया';

  @override
  String get onbWorkEmailLabel => 'वर्क ईमेल';

  @override
  String get onbSignInPasswordHint => 'आपका पासवर्ड';

  @override
  String get onbNewToMettafy => 'Mettafy पर नए हैं?';

  @override
  String get onbCreateAnAccount => 'अकाउंट बनाएँ';

  @override
  String get onbWorkspaceAccountsNote =>
      'वर्कस्पेस अकाउंट सत्यापन के बाद Mettafy बनाता है। अगर आपको पहुँच चाहिए, तो अपने संगठन के एडमिनिस्ट्रेटर से पूछें।';

  @override
  String get onbTwoStepTitle => 'दो-चरणीय सत्यापन';

  @override
  String get onbVerifyAndSignIn => 'सत्यापित करें और साइन इन करें';

  @override
  String get onbUseAuthenticator =>
      'इसके बजाय मेरा ऑथेंटिकेटर ऐप इस्तेमाल करें';

  @override
  String get onbUseRecoveryCode => 'इसके बजाय रिकवरी कोड इस्तेमाल करें';

  @override
  String get onbSecondStepEye => 'दूसरा चरण';

  @override
  String get onbRecoveryTitle => 'रिकवरी कोड डालें';

  @override
  String get onbCodeTitle => 'अपने ऐप का कोड डालें';

  @override
  String get onbRecoveryBody =>
      'सत्यापन सेट करते समय सेव किए गए रिकवरी कोड में से एक इस्तेमाल करें। हर कोड एक ही बार काम करता है।';

  @override
  String get onbCodeBody =>
      'अपना ऑथेंटिकेटर ऐप खोलें और Mettafy के लिए दिखाया गया 6 अंकों का कोड टाइप करें।';

  @override
  String get onbRecoveryCodeLabel => 'रिकवरी कोड';

  @override
  String get onbCodeLabel => '6 अंकों का कोड';

  @override
  String get onbAdminTwoStepNote =>
      'एडमिन अकाउंट हमेशा दो-चरणीय सत्यापन इस्तेमाल करते हैं। नए डिवाइस से साइन इन करना ऑडिट लॉग में दर्ज होता है।';

  @override
  String get onbProTwoStepNote =>
      'विशेषज्ञ अकाउंट हमेशा दो-चरणीय सत्यापन इस्तेमाल करते हैं, क्योंकि उनसे दूसरे लोगों की साझा की गई जानकारी खुलती है।';

  @override
  String get onbAgeEye => 'पात्रता';

  @override
  String get onbAgeTitle => 'क्या आपकी उम्र 18 साल या उससे ज़्यादा है?';

  @override
  String get onbAgeBody =>
      'Mettafy वयस्कों के लिए बनाया गया है। हम एक बार पूछते हैं और सिर्फ़ आपका जवाब रखते हैं।';

  @override
  String get onbAgeYes => 'हाँ, मेरी उम्र 18 या उससे ज़्यादा है';

  @override
  String get onbAgeNo => 'नहीं, मेरी उम्र 18 से कम है';

  @override
  String get onbUnderageTitle => 'Mettafy वयस्कों के लिए बना है';

  @override
  String get onbUnderageBody =>
      'बताने के लिए धन्यवाद। Mettafy 18 साल और उससे ज़्यादा उम्र के लोगों के लिए बनाया गया है, इसलिए हम आपका अकाउंट नहीं बना सकते। आपने जो जानकारी डाली थी, वह हमने नहीं रखी है।';

  @override
  String get onbUnderageSupportTitle => 'बात करने के लिए कोई, कभी भी';

  @override
  String get onbUnderageSupportBody =>
      'अगर मन भारी लग रहा है, तो मुफ़्त और गोपनीय सहायता अभी उपलब्ध है।';

  @override
  String get onbGetHelp => 'मदद पाएँ';

  @override
  String get onbUnderageBackToStart => 'शुरुआत पर लौटें';

  @override
  String get onbUnderageWrongAnswer => 'मैंने गलत जवाब चुना';

  @override
  String get onbLanguageEye => 'भाषा';

  @override
  String get onbLanguageTitle => 'कौन-सी भाषा आपको सबसे सहज लगती है?';

  @override
  String get onbLanguageBody => 'आप इसे कभी भी सेटिंग्स में बदल सकते हैं।';

  @override
  String get onbAccessTitle => 'आराम और सुलभता';

  @override
  String get onbAccessBody => 'इन्हें अभी या कभी भी सेटिंग्स में सेट करें।';

  @override
  String get onbAccessLargerText => 'बड़ा टेक्स्ट';

  @override
  String get onbAccessLargerTextBody => 'पूरे ऐप में बड़े अक्षर';

  @override
  String get onbAccessReduceMotion => 'कम एनिमेशन';

  @override
  String get onbAccessReduceMotionBody => 'कम एनिमेशन वाली शांत स्क्रीन';

  @override
  String get onbAccessCaptions => 'कैप्शन और लिखित पाठ';

  @override
  String get onbAccessCaptionsBody => 'हर ऑडियो और वीडियो सेशन पर दिखते हैं';

  @override
  String get onbIntroEye => 'यह कैसे काम करता है';

  @override
  String get onbIntroTitle => 'Mettafy आपके साथ क्या कर सकता है';

  @override
  String get onbIntroBody => 'चार तरह का सहयोग, एक साथ या एक-एक करके।';

  @override
  String get onbIntroUnderstandTitle => 'समझें कि आप कहाँ हैं';

  @override
  String get onbIntroUnderstandBody =>
      'सेहत की छोटी जाँचें जो आपको एक तस्वीर देती हैं, कभी निदान नहीं।';

  @override
  String get onbIntroPractiseTitle => 'हर दिन थोड़ा अभ्यास करें';

  @override
  String get onbIntroPractiseBody =>
      'योग, साँस, ध्यान और नींद में मदद, आपके दिन के हिसाब से।';

  @override
  String get onbIntroThinkTitle => 'खुलकर सोचें';

  @override
  String get onbIntroThinkBody => 'किसी भी समय बात करने के लिए एक AI साथी।';

  @override
  String get onbIntroPersonTitle => 'किसी इंसान तक पहुँचें';

  @override
  String get onbIntroPersonBody =>
      'जब आपको इंसानी देखभाल चाहिए, तब मनोचिकित्सक, साइकोलॉजिस्ट और काउंसलर।';

  @override
  String get onbGoalsEye => 'आपके लक्ष्य';

  @override
  String get onbGoalsTitle => 'आप किस चीज़ में बढ़ोतरी चाहेंगे?';

  @override
  String get onbGoalsBody =>
      'जितने मेल खाते हों, चुनें। इससे आपकी पहली दिनचर्या बनती है।';

  @override
  String get onbGoalSleep => 'बेहतर नींद';

  @override
  String get onbGoalCalm => 'ज़्यादा शांति';

  @override
  String get onbGoalStress => 'तनाव संभालना';

  @override
  String get onbGoalMood => 'मूड बेहतर करना';

  @override
  String get onbGoalFocus => 'बेहतर ध्यान';

  @override
  String get onbGoalHabit => 'रोज़ की आदत बनाना';

  @override
  String get onbConcernsEye => 'अभी';

  @override
  String get onbConcernsTitle => 'क्या हाल में कोई बात आपको परेशान कर रही है?';

  @override
  String get onbConcernsBody => 'वैकल्पिक। जो लागू हो, चुनें।';

  @override
  String get onbConcernsWhy =>
      'हम क्यों पूछते हैं: ये जवाब सिर्फ़ सुझावों को आपके हिसाब से बनाते हैं। ये निदान नहीं हैं और जब तक आप न चाहें, कभी साझा नहीं होते।';

  @override
  String get onbConcernWindingDown => 'शांत होने में परेशानी';

  @override
  String get onbConcernWorry => 'ऐसी चिंता जो मन से नहीं जाती';

  @override
  String get onbConcernLowEnergy => 'कम ऊर्जा या उदास मन';

  @override
  String get onbConcernLonely => 'अकेलापन महसूस होना';

  @override
  String get onbConcernPressure => 'काम या पढ़ाई का दबाव';

  @override
  String get onbDayEye => 'आपका दिन';

  @override
  String get onbDayTitle => 'आपका आम दिन कैसा होता है?';

  @override
  String get onbDayBody => 'ताकि सुझाव ऐसे समय आएँ जो आपके लिए ठीक हो।';

  @override
  String get onbDayDesk => 'ज़्यादातर डेस्क पर';

  @override
  String get onbDayOnFeet => 'दिन भर ज़्यादातर खड़े या चलते-फिरते';

  @override
  String get onbDayShifts => 'शिफ़्ट या अनियमित घंटे';

  @override
  String get onbDayCaring => 'घर पर दूसरों की देखभाल';

  @override
  String get onbDayStudying => 'पढ़ाई';

  @override
  String get onbSleepEye => 'नींद';

  @override
  String get onbSleepTitle => 'इस महीने आपकी नींद कैसी रही है?';

  @override
  String get onbSleepBody => 'वह चुनें जो आपसे सबसे ज़्यादा मिलता हो।';

  @override
  String get onbSleepWhy =>
      'नींद के जवाबों से हम आपके सोने की तैयारी का समय तय करते हैं। आप इसे छोड़कर बाद में जोड़ सकते हैं।';

  @override
  String get onbSleepEasily => 'मुझे आसानी से नींद आ जाती है';

  @override
  String get onbSleepSlow => 'मुझे नींद आने में समय लगता है';

  @override
  String get onbSleepWakeNight => 'रात में मेरी नींद खुल जाती है';

  @override
  String get onbSleepWakeEarly => 'मेरी नींद बहुत जल्दी खुल जाती है';

  @override
  String get onbSleepVaries => 'यह बहुत बदलती रहती है';

  @override
  String get onbExperienceEye => 'अनुभव';

  @override
  String get onbExperienceTitle => 'क्या आपने योग या ध्यान किया है?';

  @override
  String get onbExperienceBody =>
      'कोई सही स्तर नहीं होता। आप जहाँ हैं, हम वहीं से शुरू करेंगे।';

  @override
  String get onbExperienceNew => 'दोनों पहली बार';

  @override
  String get onbExperienceYoga => 'थोड़ा योग';

  @override
  String get onbExperienceMeditation => 'थोड़ा ध्यान';

  @override
  String get onbExperienceRegular => 'मेरा नियमित अभ्यास है';

  @override
  String get onbExperienceChair => 'मुझे बैठकर या कुर्सी पर अभ्यास पसंद है';

  @override
  String get onbExperienceChairNote => 'हम पहले कुर्सी वाले विकल्प देंगे';

  @override
  String get onbPrefsEye => 'पसंद';

  @override
  String get onbPrefsTitle => 'आपको क्या करना अच्छा लगेगा?';

  @override
  String get onbPrefsBody =>
      'शुरू करने के लिए कुछ चुनें। आपकी दिनचर्या इन्हीं पर आधारित होगी।';

  @override
  String get onbPrefBreathing => 'साँस के अभ्यास';

  @override
  String get onbPrefMeditation => 'गाइडेड ध्यान';

  @override
  String get onbPrefYoga => 'हल्का योग';

  @override
  String get onbPrefSleepAudio => 'नींद के लिए ऑडियो';

  @override
  String get onbPrefJournalling => 'डायरी लिखने के प्रॉम्प्ट';

  @override
  String get onbPrefWalks => 'छोटी सैर';

  @override
  String get onbCheckEye => 'सेहत की जाँच';

  @override
  String get onbAssessTitle => 'शुरुआत के लिए एक छोटी जाँच';

  @override
  String get onbAssessBody =>
      'सोलह सवाल, लगभग पाँच मिनट। इससे आपको एक पहली तस्वीर मिलती है और आपका प्लान आपके हिसाब से बनता है।';

  @override
  String get onbAssessCta => 'जाँच शुरू करें';

  @override
  String get onbAssessLater => 'बाद में करें';

  @override
  String get onbAssessScreeningTitle => 'स्क्रीनिंग, निदान नहीं';

  @override
  String get onbAssessScreeningBody =>
      'सिर्फ़ एक योग्य विशेषज्ञ ही निदान कर सकते हैं।';

  @override
  String get onbAssessPauseTitle => 'जब चाहें रुकें';

  @override
  String get onbAssessPauseBody =>
      'आपके जवाब सेव रहते हैं और आप वापस आ सकते हैं।';

  @override
  String get onbAssessPrivateTitle => 'सिर्फ़ आपके लिए निजी';

  @override
  String get onbAssessPrivateBody =>
      'जब तक आप साझा न करें, आपके जवाब कोई नहीं देखता।';

  @override
  String get onbConsentEye => 'सहमति और प्राइवेसी';

  @override
  String get onbConsentTitle => 'आपका डेटा, आपकी मर्ज़ी';

  @override
  String get onbConsentBody =>
      'जाँच के काम करने के लिए पहले दो ज़रूरी हैं। बाकी आपकी मर्ज़ी है।';

  @override
  String get onbConsentCta => 'सहमत हूँ, जारी रखें';

  @override
  String get onbConsentWhy =>
      'आप इनमें से किसी को भी सेटिंग्स में बदल सकते हैं और जब चाहें अपना डेटा मिटा सकते हैं।';

  @override
  String get onbConsentProcess =>
      'मेरे नतीजे दिखाने के लिए मेरे जवाब प्रोसेस करें';

  @override
  String get onbConsentProcessNote => 'सेहत की जाँच के लिए ज़रूरी';

  @override
  String get onbConsentPersonalise =>
      'सुझावों को मेरे हिसाब से बनाने के लिए मेरे जवाब इस्तेमाल करें';

  @override
  String get onbConsentPersonaliseNote => 'पर्सनलाइज़ेशन के लिए ज़रूरी';

  @override
  String get onbConsentCompanion => 'AI साथी को मेरे नतीजों का ज़िक्र करने दें';

  @override
  String get onbConsentResearch =>
      'गुमनाम डेटा से Mettafy को बेहतर बनाने में मदद करें';

  @override
  String get onbConsentNeeded =>
      'सेहत की जाँच के लिए पहले दो ज़रूरी हैं। आप जाँच के बिना भी आगे बढ़ सकते हैं।';

  @override
  String get onbContinueWithoutCheck => 'जाँच के बिना जारी रखें';

  @override
  String get onbMediaConsentTitle => 'आवाज़ और वीडियो से चेक-इन';

  @override
  String get onbMediaConsentNote => 'वैकल्पिक · अलग से पूछा जाता है';

  @override
  String get onbMediaConsentBody =>
      'इससे आप बाद में छोटी गाइडेड रिकॉर्डिंग आज़मा सकते हैं। जब तक आप शुरू न करें, कुछ रिकॉर्ड नहीं होता, रिकॉर्डिंग न होने से कुछ भी नहीं रुकता, और आप इसे कभी भी सेटिंग्स में वापस ले सकते हैं।';

  @override
  String onbQuestionOf(int number, int total) {
    return 'सवाल $number / $total';
  }

  @override
  String get onbNextQuestion => 'अगला सवाल';

  @override
  String get onbPauseCheck => 'रोकें और बाद में पूरा करें';

  @override
  String get onbSkipQuestion => 'यह सवाल छोड़ें';

  @override
  String get onbFinishCheck => 'जाँच पूरी करें';

  @override
  String get onbCheckPausedToast =>
      'आपके जवाब सेव हैं। आकलन से कभी भी जाँच जारी रखें।';

  @override
  String get onbAnalysingTitle => 'आपके जवाबों को एक साथ रखा जा रहा है';

  @override
  String get onbAnalysingBody =>
      'इसमें कुछ सेकंड लगते हैं। कुछ भी आपके अकाउंट से बाहर नहीं जाता।';

  @override
  String get onbAnalysingCta => 'मेरी शुरुआती तस्वीर देखें';

  @override
  String get onbAnalysingReadyLabel => 'आपकी शुरुआती तस्वीर तैयार है';

  @override
  String get onbAnalysingWorking => 'काम चल रहा है';

  @override
  String get onbAnalysingReady => 'तैयार';

  @override
  String get onbProfileEye => 'आपकी सेहत की प्रोफ़ाइल';

  @override
  String get onbProfileTitle => 'आपकी शुरुआती तस्वीर';

  @override
  String get onbProfileBody =>
      'आज आपने जो बताया, उसके आधार पर। यह स्क्रीनिंग है, निदान नहीं।';

  @override
  String get onbProfileUnavailable =>
      'हम अभी आपकी जाँच का स्कोर नहीं निकाल पाए। आप आकलन से इसे कभी भी कर सकते हैं।';

  @override
  String get onbRecsEye => 'आपके लिए सुझाव';

  @override
  String get onbRecsTitle => 'हमारे सुझाव से, यहाँ से शुरू करें';

  @override
  String get onbRecsBody =>
      'आपकी रोज़ की योजना उन बातों से शुरू होती है जो आपने हमें बताईं। उसका हर सुझाव बताता है कि वह वहाँ क्यों है।';

  @override
  String get onbRecsGoalBody =>
      'आपने यह चुना। आपकी रोज़ की योजना इसे ध्यान में रखती है।';

  @override
  String get onbRecsNoGoals =>
      'आपने कोई लक्ष्य नहीं चुना, इसलिए आपकी योजना हल्के-फुल्के मेल से शुरू होती है। हर सुझाव फिर भी बताता है कि वह वहाँ क्यों है।';

  @override
  String get onbRoutineEye => 'आपकी पहली दिनचर्या';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट में पूरा होने वाला दिन',
      one: '1 मिनट में पूरा होने वाला दिन',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => 'फ़िलहाल, एक हल्का दिन';

  @override
  String get onbRoutineBody =>
      'किसी भी दिन, कुछ भी बदलें या छोड़ें। हल्का प्लान हमेशा बस एक टैप दूर है।';

  @override
  String onbRoutineSlotBody(int minutes) {
    return 'लगभग $minutes मिनट';
  }

  @override
  String get onbRoutineCta => 'ठीक है';

  @override
  String get onbRoutineEdit => 'दिनचर्या बदलें';

  @override
  String get onbRoutineEmpty =>
      'अभी कुछ तय नहीं है। जब चाहें, मेरी सेहत से कोई एक छोटी चीज़ जोड़ें।';

  @override
  String get onbEditRoutineTitle => 'अपनी पहली दिनचर्या बदलें';

  @override
  String get onbEditRoutineBody =>
      'जो मदद करे, उसे रखें। आप बाद में किसी भी दिन कुछ भी बदल या छोड़ सकते हैं।';

  @override
  String get onbDoneEye => 'सब तैयार';

  @override
  String get onbDoneTitleShort => 'आप तैयार हैं';

  @override
  String onbDoneTitle(String name) {
    return 'आप तैयार हैं, $name';
  }

  @override
  String get onbDoneBody =>
      'आपकी दिनचर्या आज से शुरू होती है, और जब भी आप बात करना चाहें, साथी यहाँ है।';

  @override
  String get onbGoHome => 'होम पर जाएँ';

  @override
  String get onbChapterAccount => 'खाता';

  @override
  String get onbChapterAboutYou => 'आपके बारे में';

  @override
  String get onbChapterCheck => 'जाँच';

  @override
  String get onbChapterPlan => 'आपकी योजना';

  @override
  String get setupCardTitle => 'Mettafy को अपना बनाएँ';

  @override
  String get setupCardBody =>
      'तीन छोटे हिस्से, ताकि सुझाव आपके हिसाब से हों। किसी भी क्रम में, जब चाहें पूरा करें।';

  @override
  String get setupAboutTime => 'लगभग 2 मिनट';

  @override
  String get setupCheckTime => 'लगभग 5 मिनट';

  @override
  String get setupRoutineTime => 'लगभग 1 मिनट';

  @override
  String setupProgress(int done, int total) {
    return '$total में से $done पूरे';
  }

  @override
  String get setupNotNow => 'अभी नहीं';

  @override
  String get setupDoneTitle => 'सब तैयार है';

  @override
  String get setupDoneBody =>
      'Mettafy अब आपकी बताई बातों के अनुसार है। आप इसे कभी भी सेटिंग्स में बदल सकते हैं।';

  @override
  String get setupGotIt => 'ठीक है';

  @override
  String get setupSaved => 'सहेजा गया। आपके सुझाव अब इसका उपयोग करते हैं।';

  @override
  String get profSlotMorning => 'सुबह';

  @override
  String get profSlotMorningDetail => 'हल्की स्ट्रेचिंग और एक चेक-इन';

  @override
  String get profSlotMidday => 'दोपहर';

  @override
  String get profSlotMiddayDetail => 'साँस का एक छोटा रीसेट';

  @override
  String get profSlotEvening => 'शाम';

  @override
  String get profSlotEveningDetail => 'आज का दिन कैसा रहा?';

  @override
  String get profSlotWindDown => 'सोने की तैयारी';

  @override
  String get profSlotWindDownDetail => 'नींद के लिए बॉडी स्कैन';

  @override
  String get profTopicAppointments => 'अपॉइंटमेंट रिमाइंडर';

  @override
  String get profTopicAppointmentsDetail => 'एक दिन पहले और 10 मिनट पहले';

  @override
  String get profTopicResults => 'नतीजे तैयार';

  @override
  String get profTopicResultsDetail =>
      'जब कोई जाँच या रिपोर्ट पढ़ने के लिए तैयार हो';

  @override
  String get profTopicInsights => 'साप्ताहिक समीक्षा';

  @override
  String get profTopicInsightsDetail =>
      'रविवार शाम, आपके हफ़्ते पर एक छोटी नज़र';

  @override
  String get profTopicCompanion => 'साथी के चेक-इन';

  @override
  String get profTopicCompanionDetail =>
      'कभी-कभार बातचीत आगे बढ़ाने की हल्की याद';

  @override
  String get profConsentAccountTitle => 'मेरा अकाउंट चलाना';

  @override
  String get profConsentAccountBody =>
      'मेरी प्रोफ़ाइल, चेक-इन और नतीजे सेव करें ताकि Mettafy मेरे लिए काम करे।';

  @override
  String get profConsentPersonalisationTitle =>
      'सुझावों को मेरे हिसाब से बनाना';

  @override
  String get profConsentPersonalisationBody =>
      'दिनचर्या, सुझाव और ट्रेंड बनाने के लिए मेरे जवाब और गतिविधि इस्तेमाल करें।';

  @override
  String get profConsentClinicalTitle => 'मेरे विशेषज्ञ के साथ साझा करना';

  @override
  String profConsentClinicalBody(String pro) {
    return '$pro को मेरे चुने हुए नतीजे और सारांश देखने दें, सिर्फ़ बुक किए गए कंसल्टेशन के लिए।';
  }

  @override
  String get profConsentAiTitle => 'AI प्रोसेसिंग';

  @override
  String get profConsentAiBody =>
      'मुझे जवाब देने के लिए AI साथी को मेरे नतीजे और चेक-इन पढ़ने दें। यह डॉक्टर या थेरेपिस्ट नहीं है।';

  @override
  String get profConsentAudioTitle => 'आवाज़ की रिकॉर्डिंग';

  @override
  String get profConsentAudioBody =>
      'आवाज़ वाले चेक-इन के लिए मेरी आवाज़ रिकॉर्ड करें। जब तक मैं न चुनूँ, रखी नहीं जाती, और चुनने पर 7 दिन बाद मिटा दी जाती है।';

  @override
  String get profConsentVideoTitle => 'वीडियो रिकॉर्डिंग';

  @override
  String get profConsentVideoBody =>
      'चेक-इन के लिए वीडियो रिकॉर्ड करें। सिर्फ़ उसी सेशन के लिए इस्तेमाल होता है, भावनाओं के विश्लेषण के लिए कभी नहीं।';

  @override
  String get profConsentRemindersTitle => 'रिमाइंडर';

  @override
  String get profConsentRemindersBody =>
      'मेरी दिनचर्या और अपॉइंटमेंट के लिए मुझे हल्के रिमाइंडर भेजें।';

  @override
  String get profConsentImprovementTitle => 'Mettafy को बेहतर बनाने में मदद';

  @override
  String get profConsentImprovementBody =>
      'रिसर्च और प्रोडक्ट को बेहतर बनाने के लिए पहचान हटाए गए, समेकित डेटा का इस्तेमाल करें। मेरे क्लिनिकल या मीडिया डेटा पर मॉडल ट्रेन करने के लिए कभी इस्तेमाल नहीं होता।';

  @override
  String get profYourProfessional => 'आपके विशेषज्ञ';

  @override
  String get profViaOnboarding => 'शुरुआती सेटअप';

  @override
  String get profViaSettings => 'सेटिंग्स';

  @override
  String get profViaVoiceCheckIn => 'आवाज़ से चेक-इन';

  @override
  String get profViaBooking => 'बुकिंग';

  @override
  String get profViaCompanion => 'साथी';

  @override
  String get profRetRecordings => 'आवाज़ और वीडियो की रिकॉर्डिंग';

  @override
  String get profRetRecordingsKept => 'जब तक आप न चुनें, रखी नहीं जातीं';

  @override
  String get profRetRecordingsDetail =>
      'अगर आप कोई रिकॉर्डिंग रखते हैं, तो वह 7 दिन बाद मिटा दी जाती है।';

  @override
  String get profRetConversations => 'साथी के साथ बातचीत';

  @override
  String get profRetConversationsKept => 'जब तक आप उन्हें मिटा न दें';

  @override
  String get profRetConversationsDetail => 'कभी भी एक या सभी मिटा दें।';

  @override
  String get profRetCheckIns => 'चेक-इन और मूड';

  @override
  String get profRetWhileOpen => 'जब तक आपका अकाउंट खुला है';

  @override
  String get profRetDeletedWithAccount =>
      'आपके अकाउंट के साथ मिटा दिए जाते हैं।';

  @override
  String get profRetScreening => 'स्क्रीनिंग के नतीजे';

  @override
  String get profRetClinicalNotes => 'क्लिनिकल नोट्स';

  @override
  String get profRetClinicalNotesKept => 'जितना कानून कहता है';

  @override
  String get profRetClinicalNotesDetail =>
      'मेडिकल रिकॉर्ड के नियमों के तहत आपके विशेषज्ञ लिखते और रखते हैं।';

  @override
  String get profSeeYou => 'आप';

  @override
  String get profSeeYouSees => 'आपके अकाउंट की हर चीज़।';

  @override
  String get profSeePro => 'आपके विशेषज्ञ';

  @override
  String get profSeeProSees =>
      'सिर्फ़ वह जो आप किसी बुक किए गए कंसल्टेशन के लिए साझा करते हैं। साझा करना बंद करते ही पहुँच खत्म हो जाती है।';

  @override
  String get profSeeProNever =>
      'साथी के साथ आपकी बातचीत, जब तक आप कोई सारांश साझा न करें।';

  @override
  String get profSeeAi => 'AI साथी';

  @override
  String get profSeeAiSees =>
      'आपके नतीजे और चेक-इन, जब तक AI प्रोसेसिंग चालू है।';

  @override
  String get profSeeAiNever =>
      'क्लिनिकल नोट्स। साझा किया गया केयर प्लान इसके द्वारा पढ़ा जा सकता है, लेकिन कभी बदला नहीं जा सकता।';

  @override
  String get profSeeAdmins => 'Mettafy के एडमिनिस्ट्रेटर';

  @override
  String get profSeeAdminsSees =>
      'अकाउंट की स्थिति और सुरक्षा घटनाएँ, निगरानी और संचालन के लिए।';

  @override
  String get profSeeAdminsNever =>
      'किसी भी नोट, नतीजे या बातचीत का असली टेक्स्ट।';

  @override
  String get profSeeOthers => 'नियोक्ता और दूसरे लोग';

  @override
  String get profSeeOthersSees => 'आपके बारे में कुछ भी नहीं।';

  @override
  String get profSeeOthersNever => 'कोई भी व्यक्तिगत डेटा, कभी नहीं।';

  @override
  String get profGrantNothing => 'अभी कुछ नहीं';

  @override
  String get profGrantCatScreening => 'स्क्रीनिंग के नतीजे';

  @override
  String get profGrantCatTrends => 'ट्रेंड';

  @override
  String get profGrantCatAiSummaries => 'AI सारांश';

  @override
  String get profGrantCatCheckIns => 'चेक-इन';

  @override
  String get profGoalSleep => 'बेहतर नींद';

  @override
  String get profGoalCalm => 'ज़्यादा शांति';

  @override
  String get profGoalStress => 'तनाव संभालना';

  @override
  String get profGoalMood => 'मूड बेहतर करना';

  @override
  String get profGoalFocus => 'बेहतर ध्यान';

  @override
  String get profGoalHabit => 'रोज़ की आदत बनाना';

  @override
  String get profDeviceBrowser => 'यह ब्राउज़र';

  @override
  String get profDevicePhone => 'यह फ़ोन';

  @override
  String get profDeviceIos => 'यह iPhone या iPad';

  @override
  String get profDeviceWindows => 'यह Windows कंप्यूटर';

  @override
  String get profDeviceMac => 'यह Mac';

  @override
  String get profDeviceOther => 'यह डिवाइस';

  @override
  String get profDeviceActiveNow => 'अभी सक्रिय';

  @override
  String get profTopicAll => 'सभी';

  @override
  String get profTopicSleep => 'नींद';

  @override
  String get profTopicStress => 'तनाव';

  @override
  String get profTopicMood => 'मूड';

  @override
  String get profTopicCare => 'देखभाल पाना';

  @override
  String get profTopicPrivacy => 'प्राइवेसी';

  @override
  String get profGuideSleepTitle =>
      'सोने से पहले शांत होने में समय क्यों लगता है';

  @override
  String get profGuideSleepSummary =>
      'सोने से पहले के घंटे में क्या होता है, और इसमें मदद के तीन छोटे तरीके।';

  @override
  String get profGuideSleepBody1 =>
      'आपके लेटने से काफ़ी पहले ही आपका शरीर नींद की तैयारी शुरू कर देता है। तेज़ रोशनी वाली स्क्रीन, काम के संदेश और भागते विचार इस प्रक्रिया को देर तक खींच सकते हैं।';

  @override
  String get profGuideSleepBody2 =>
      'सोने की तैयारी का एक तय समय रखें, उसके बाद रोशनी धीमी करें, और बिस्तर पर लेटकर एक छोटा बॉडी स्कैन करें।';

  @override
  String get profGuideSleepBody3 =>
      'अगर नींद की परेशानी कई हफ़्तों तक रहे या आपके दिनों पर असर डाले, तो किसी विशेषज्ञ से बात करें।';

  @override
  String get profGuideStressTitle => 'तनाव: यह क्या है और क्या मदद करता है';

  @override
  String get profGuideStressSummary =>
      'तनाव एक सामान्य प्रतिक्रिया है। इसे जल्दी पहचानने और कम करने का तरीका यहाँ है।';

  @override
  String get profGuideStressBody1 =>
      'थोड़ी देर का तनाव हमें काम करने में मदद करता है। जब यह लगातार बना रहे, तो नींद, मूड और ध्यान पर असर पड़ सकता है।';

  @override
  String get profGuideStressBody2 =>
      'धीमी साँस, जिसमें साँस छोड़ना लंबा हो, थोड़ी सैर, या जो महसूस कर रहे हैं उसे नाम देना, कुछ ही मिनटों में इसे कम कर सकता है।';

  @override
  String get profGuideLowTitle => 'उदास दिन और उनका सामना कैसे करें';

  @override
  String get profGuideLowSummary =>
      'उन दिनों के लिए छोटे कदम जब सब कुछ भारी लगे।';

  @override
  String get profGuideLowBody1 =>
      'उदास दिन पर छोटा लक्ष्य रखें: एक गिलास पानी, किसी दोस्त को एक संदेश, पाँच मिनट बाहर।';

  @override
  String get profGuideLowBody2 =>
      'अगर दो हफ़्ते या उससे ज़्यादा समय तक ज़्यादातर दिन मन उदास रहे, तो कोई विशेषज्ञ मदद कर सकते हैं।';

  @override
  String get profGuideChooseTitle => 'विशेषज्ञ कैसे चुनें';

  @override
  String get profGuideChooseSummary =>
      'मनोचिकित्सक, साइकोलॉजिस्ट या काउंसलर? हर एक क्या करते हैं और कैसे चुनें।';

  @override
  String get profGuideChooseBody1 =>
      'मनोचिकित्सक मेडिकल डॉक्टर होते हैं जो निदान कर सकते हैं और दवा लिख सकते हैं। साइकोलॉजिस्ट और काउंसलर बातचीत से थेरेपी देते हैं।';

  @override
  String get profGuideChooseBody2 =>
      'आप भाषा, दिन के समय और तरीके के हिसाब से फ़िल्टर कर सकते हैं, और कभी भी विशेषज्ञ बदल सकते हैं।';

  @override
  String get profGuideScreeningTitle => 'स्क्रीनिंग के नतीजे का मतलब क्या है';

  @override
  String get profGuideScreeningSummary =>
      'स्क्रीनिंग का नतीजा बातचीत की एक शुरुआत है, निदान नहीं।';

  @override
  String get profGuideScreeningBody1 =>
      'प्रश्नावलियाँ उन पहलुओं की ओर इशारा करती हैं जिन पर ध्यान देना चाहिए। सिर्फ़ एक योग्य विशेषज्ञ ही निदान कर सकते हैं।';

  @override
  String get profGuideScreeningBody2 =>
      'नतीजे तटस्थ दायरों में दिखाए जाते हैं और उन्हें कौन देखे, यह आप तय करते हैं।';

  @override
  String get profGuideDataTitle => 'आपका डेटा, आपकी मर्ज़ी';

  @override
  String get profGuideDataSummary =>
      'Mettafy क्या रखता है, कितने समय तक, और उसे अपने साथ कैसे ले जाएँ।';

  @override
  String get profGuideDataBody1 =>
      'आपके डेटा के हर इस्तेमाल के लिए अलग सहमति होती है, और आप कोई भी वैकल्पिक सहमति बंद कर सकते हैं।';

  @override
  String get profGuideDataBody2 =>
      'सेटिंग्स में प्राइवेसी और डेटा से एक कॉपी एक्सपोर्ट करें या डेटा मिटाने का अनुरोध करें।';

  @override
  String get profFaqTherapyQ => 'क्या Mettafy थेरेपी की जगह ले सकता है?';

  @override
  String get profFaqTherapyA =>
      'नहीं। Mettafy रोज़-रोज़ आपकी मन की सेहत में साथ देता है और योग्य विशेषज्ञों तक पहुँचने में आपकी मदद करता है। यह निदान या इलाज नहीं करता।';

  @override
  String get profFaqClinicianQ => 'क्या AI साथी डॉक्टर या थेरेपिस्ट है?';

  @override
  String get profFaqClinicianA =>
      'नहीं। साथी एक AI है। इससे आपको सोचने-समझने और गतिविधियाँ ढूँढने में मदद मिल सकती है, और जब किसी इंसान से बात करना मददगार हो, तो आपको लोगों तक पहुँचने का रास्ता दिखाया जाएगा।';

  @override
  String get profFaqWatchQ => 'क्या कोई मेरी बातचीत पर नज़र रखता है?';

  @override
  String get profFaqWatchA =>
      'कोई भी आपकी बातचीत की रियल टाइम में निगरानी नहीं करता। Mettafy कोई आपातकालीन सेवा नहीं है। अगर आपको तुरंत मदद चाहिए, तो तुरंत मदद इस्तेमाल करें।';

  @override
  String get profFaqResultsQ => 'मेरे नतीजे कौन देख सकता है?';

  @override
  String get profFaqResultsA =>
      'सिर्फ़ आप, जब तक आप उन्हें किसी बुक किए गए कंसल्टेशन के लिए किसी विशेषज्ञ के साथ साझा करना न चुनें। आप कभी भी साझा करना बंद कर सकते हैं।';

  @override
  String get profFaqCrisisQ => 'क्या संकट में सहायता Pro का हिस्सा है?';

  @override
  String get profFaqCrisisA =>
      'नहीं। तुरंत मदद, संकट हेल्पलाइन और ग्राउंडिंग अभ्यास सबके लिए हमेशा मुफ़्त हैं।';

  @override
  String get profFaqDeleteQ => 'मैं अपना डेटा कैसे मिटाऊँ?';

  @override
  String get profFaqDeleteA =>
      'सेटिंग्स में प्राइवेसी और डेटा पर जाएँ। रिकॉर्डिंग, बातचीत और नतीजे, हर एक को एक कदम में मिटाया जा सकता है, या आप अपना पूरा अकाउंट मिटा सकते हैं।';

  @override
  String get profProfileTitle => 'प्रोफ़ाइल';

  @override
  String get profSettingsTitle => 'सेटिंग्स';

  @override
  String get profDisclaimer =>
      'Mettafy मन की सेहत में साथ देता है। यह निदान नहीं करता।';

  @override
  String get profResourcesTitle => 'संसाधन';

  @override
  String get profResourcesSubtitle =>
      'गाइड, जवाब और लोग जिन्हें कॉल कर सकते हैं।';

  @override
  String get profGuidesHeader => 'गाइड';

  @override
  String get profCommonQuestions => 'आम सवाल';

  @override
  String profAccountCardLabel(String name) {
    return 'अकाउंट, $name';
  }

  @override
  String get profGroupAccount => 'अकाउंट';

  @override
  String get profPlanProSubtitle => 'Mettafy Pro। तुरंत मदद हमेशा मुफ़्त है';

  @override
  String get profPlanFreeSubtitle => 'मुफ़्त प्लान। तुरंत मदद हमेशा मुफ़्त है';

  @override
  String get profGroupPrivacy => 'प्राइवेसी';

  @override
  String get profGroupPreferences => 'पसंद';

  @override
  String get profAppearance => 'रूप-रंग';

  @override
  String get profGroupSupport => 'सहायता';

  @override
  String get profHelpNow => 'तुरंत मदद';

  @override
  String get profHelpNowSubtitle =>
      'संकट हेल्पलाइन और ग्राउंडिंग। हमेशा मुफ़्त।';

  @override
  String get profSecAccount => 'अकाउंट';

  @override
  String get profSecAccountSub => 'नाम, ईमेल, साइन-इन और डिवाइस';

  @override
  String get profSecAccountIntro =>
      'आपकी पहचान बताने वाली जानकारी, और साइन इन किए हुए डिवाइस।';

  @override
  String get profSecNotifications => 'सूचनाएँ';

  @override
  String get profSecNotificationsSub => 'रिमाइंडर, शांत समय, सब रोकें';

  @override
  String get profSecNotificationsIntro =>
      'चुनें कि Mettafy आपको कब याद दिला सकता है। सूचनाएँ लॉक स्क्रीन पर कभी नतीजे, विशेषज्ञों के नाम या बातचीत का टेक्स्ट नहीं दिखातीं।';

  @override
  String get profSecPrivacy => 'प्राइवेसी और डेटा';

  @override
  String get profSecPrivacySub =>
      'पहुँच, एक्सपोर्ट, मिटाना और डेटा रखने की अवधि';

  @override
  String get profSecPrivacyIntro =>
      'आपका डेटा आपका है। देखें क्या रखा गया है, एक कॉपी लें, या हमसे उसे मिटाने को कहें।';

  @override
  String get profSecConsents => 'सहमतियाँ';

  @override
  String get profSecConsentsSub =>
      'आपने किस बात पर, कब सहमति दी, और उसे कैसे बदलें';

  @override
  String get profSecConsentsIntro =>
      'आपके डेटा के हर इस्तेमाल के लिए अलग सहमति होती है। वैकल्पिक सहमतियाँ कभी भी बंद की जा सकती हैं, और हर बदलाव दर्ज होता है।';

  @override
  String get profSecAccessibility => 'सुलभता';

  @override
  String get profSecAccessibilitySub =>
      'टेक्स्ट का आकार, एनिमेशन, कैप्शन, कंट्रास्ट';

  @override
  String get profSecAccessibilityIntro =>
      'Mettafy को पढ़ना, सुनना और इस्तेमाल करना आसान बनाएँ। आपके डिवाइस की सेटिंग्स का भी हमेशा ध्यान रखा जाता है।';

  @override
  String get profSecSubscription => 'सब्सक्रिप्शन';

  @override
  String get profSecSubscriptionSub => 'आपका प्लान। तुरंत मदद हमेशा मुफ़्त है';

  @override
  String get profSecSubscriptionIntro =>
      'जो प्लान आपके लिए ठीक हो, चुनें। सुरक्षा सहायता कभी किसी प्लान का हिस्सा नहीं होती।';

  @override
  String get profSecLanguage => 'भाषा';

  @override
  String get profSecLanguageSub => 'वह भाषा जिसमें Mettafy बात करता है';

  @override
  String get profSecLanguageIntro =>
      'जो सामग्री अभी अनुवादित नहीं है, वह अंग्रेज़ी में दिखाई जाती है।';

  @override
  String get profSecAppearance => 'रूप-रंग';

  @override
  String get profSecAppearanceSub => 'लाइट, डार्क या आपके डिवाइस जैसा';

  @override
  String get profSecAppearanceIntro =>
      'डार्क एक पूरी थीम है, सिर्फ़ उल्टे रंग नहीं।';

  @override
  String get profSecHelp => 'मदद और कानूनी';

  @override
  String get profSecHelpSub => 'सहायता, शर्तें और प्राइवेसी नोटिस';

  @override
  String get profSecHelpIntro =>
      'जवाब, बात करने के लिए लोग, और Mettafy पर लागू होने वाले दस्तावेज़।';

  @override
  String get profSaveIdle => 'आपके अकाउंट में, हर डिवाइस पर सेव है।';

  @override
  String get profSaveSaving => 'सेव हो रहा है…';

  @override
  String get profSaveSaved => 'आपके अकाउंट में सेव हुआ।';

  @override
  String get profSaveFailed =>
      'अभी आपके अकाउंट में सेव नहीं हुआ। यह इस डिवाइस पर लागू है; ऑनलाइन लौटने पर इसे फिर से बदलें।';

  @override
  String get profSearchGuides => 'गाइड खोजें';

  @override
  String get profA11yTextSize => 'टेक्स्ट का आकार';

  @override
  String profPercent(int percent) {
    return '$percent%';
  }

  @override
  String profPercentSpoken(int percent) {
    return '$percent प्रतिशत';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent%। आपके डिवाइस का टेक्स्ट आकार इसके ऊपर जुड़ता है।';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent% · डिफ़ॉल्ट। आपके डिवाइस का टेक्स्ट आकार इसके ऊपर जुड़ता है।';
  }

  @override
  String get profA11yMotion => 'एनिमेशन';

  @override
  String get profA11yReduceMotion => 'कम एनिमेशन';

  @override
  String get profA11yReduceMotionSystem =>
      'आपके डिवाइस की सेटिंग्स में चालू है, इसलिए Mettafy पहले से स्थिर रहता है।';

  @override
  String get profA11yReduceMotionBody =>
      'बार-बार चलने वाले एनिमेशन रोकता है और स्लाइड की जगह हल्का फ़ेड दिखाता है।';

  @override
  String get profA11yBreathCount => 'स्क्रीन पर साँसें गिनें';

  @override
  String get profA11yBreathCountBody =>
      'साँस वाले गोले के साथ दिखने वाली गिनती।';

  @override
  String get profA11yHearing => 'सुनना';

  @override
  String get profA11yCaptions => 'कैप्शन शुरू से चालू';

  @override
  String get profA11yCaptionsBody =>
      'हर वीडियो सेशन और कंसल्टेशन रिकॉर्डिंग के लिए।';

  @override
  String get profA11yTranscripts => 'लिखित पाठ दिखाएँ';

  @override
  String get profA11yTranscriptsBody =>
      'हर ऑडियो सेशन के नीचे पढ़ने लायक लिखित पाठ।';

  @override
  String get profA11ySeeing => 'देखना और छूना';

  @override
  String get profA11yContrast => 'हाई कंट्रास्ट';

  @override
  String get profA11yContrastBody =>
      'ज़्यादा गहरी किनारियाँ और टेक्स्ट। सिर्फ़ रंग से कभी कोई मतलब नहीं बताया जाता।';

  @override
  String get profA11yHaptics => 'हैप्टिक्स';

  @override
  String get profA11yHapticsBody =>
      'साँस के संकेतों और पुष्टि के लिए हल्का कंपन।';

  @override
  String get profA11yScreenReaders =>
      'Mettafy, TalkBack, VoiceOver और कीबोर्ड नेविगेशन के साथ काम करता है। हर कंट्रोल का एक लेबल और दिखने वाला फ़ोकस घेरा है।';

  @override
  String profA11yPreviewLabel(int percent) {
    return '$percent प्रतिशत पर प्रीव्यू';
  }

  @override
  String get profA11yPreview => 'प्रीव्यू';

  @override
  String get profA11yPreviewTitle => 'शामें ज़्यादा सुकून भरी';

  @override
  String get profA11yPreviewBody =>
      'आपने पिछले 7 दिनों में से 5 दिन चेक-इन किया, और अब आपको शांत होने में कम समय लग रहा है।';

  @override
  String get profErrorGeneric => 'कुछ गड़बड़ हो गई। फिर से कोशिश करें।';

  @override
  String get profYourDetails => 'आपकी जानकारी';

  @override
  String get profChangePassword => 'पासवर्ड बदलें';

  @override
  String get profTwoStepSetupTitle => 'दो-चरणीय सत्यापन सेट करें';

  @override
  String get profNameRequired => 'हमें बताएँ कि आपको किस नाम से बुलाएँ';

  @override
  String get profDetailsSaved => 'जानकारी सेव हुई';

  @override
  String get profCallYouLabel => 'हम आपको किस नाम से बुलाएँ?';

  @override
  String get profFullName => 'पूरा नाम';

  @override
  String get profFullNameHelper =>
      'जिस विशेषज्ञ के साथ आप बुक करते हैं, उन्हें दिखता है।';

  @override
  String get profChangeEmailNote =>
      'अपना ईमेल बदलने के लिए सहायता टीम से संपर्क करें।';

  @override
  String get profSave => 'सेव करें';

  @override
  String get profCurrentPasswordRequired => 'अपना मौजूदा पासवर्ड डालें';

  @override
  String get profPasswordRule =>
      'कम से कम 12 अक्षर। एक छोटा वाक्यांश अच्छा रहता है।';

  @override
  String get profPasswordsDiffer => 'दोनों नए पासवर्ड अलग-अलग हैं';

  @override
  String get profPasswordChanged => 'पासवर्ड बदल गया';

  @override
  String get profCurrentPassword => 'मौजूदा पासवर्ड';

  @override
  String get profNewPassword => 'नया पासवर्ड';

  @override
  String get profNewPasswordAgain => 'नया पासवर्ड फिर से';

  @override
  String get profCodeRequired => '6 अंकों का कोड डालें';

  @override
  String get profTwoStepOn => 'दो-चरणीय सत्यापन चालू है';

  @override
  String get profTwoStepLoadError => 'हम सेटअप शुरू नहीं कर पाए';

  @override
  String get profTwoStepStep1 =>
      '1. किसी ऑथेंटिकेटर ऐप (जैसे Google Authenticator या Microsoft Authenticator) में एक अकाउंट जोड़ें और सेटअप की डालने का विकल्प चुनें।';

  @override
  String get profSetupKeyCaption => 'सेटअप की · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return 'सेटअप की $key';
  }

  @override
  String get profCopySetupKey => 'सेटअप की कॉपी करें';

  @override
  String get profKeyCopied => 'की कॉपी हो गई';

  @override
  String get profTwoStepTimeBased =>
      'पूछे जाने पर \"time based\" चुनें। यह की निजी रखें।';

  @override
  String get profTwoStepStep2 => '2. ऐप में दिखाया गया 6 अंकों का कोड डालें।';

  @override
  String get profCode => 'कोड';

  @override
  String get profChecking => 'जाँच हो रही है…';

  @override
  String get profTurnOn => 'चालू करें';

  @override
  String get profConsentsLoadError => 'हम आपकी सहमतियाँ लोड नहीं कर पाए';

  @override
  String get profCheckConnection => 'अपना कनेक्शन देखें और फिर से कोशिश करें।';

  @override
  String get profConsentsIntro =>
      'कोई सहमति बंद करने से वह इस्तेमाल अभी से रुक जाता है। इससे पहले से सेव चीज़ें नहीं मिटतीं; वह आप प्राइवेसी और डेटा में कर सकते हैं।';

  @override
  String get profAuditTrail => 'ऑडिट ट्रेल';

  @override
  String get profAuditTrailBody => 'आपके किए हर फ़ैसले, सबसे नए पहले।';

  @override
  String get profShowFewer => 'कम दिखाएँ';

  @override
  String profShowAllChanges(int count) {
    return 'सभी $count बदलाव दिखाएँ';
  }

  @override
  String get profConsentOffPersonalisation =>
      'सुझाव और दिनचर्या आपके हिसाब से बदलना बंद कर देंगे, और ट्रेंड अपडेट होना बंद हो जाएँगे। आपकी दिनचर्या जैसी है वैसी रहेगी।';

  @override
  String profConsentOffClinical(String pro) {
    return '$pro अब आपकी साझा की गई कोई चीज़ नहीं देख पाएँगे। आपका अपॉइंटमेंट बुक रहेगा।';
  }

  @override
  String get profConsentOffAi =>
      'साथी की ओर से आपके नतीजे और चेक-इन पढ़ना बंद हो जाएगा। सामान्य बातचीत फिर भी जारी रह सकती है।';

  @override
  String get profConsentOffAudio =>
      'आवाज़ वाले चेक-इन उपलब्ध नहीं होंगे। आप हमेशा टाइप कर सकते हैं।';

  @override
  String get profConsentOffVideo =>
      'वीडियो चेक-इन उपलब्ध नहीं होंगे। बाकी कुछ नहीं बदलता।';

  @override
  String get profConsentOffReminders =>
      'Mettafy आपको रिमाइंडर भेजना बंद कर देगा। बुकिंग की पुष्टि फिर भी ईमेल पर आएगी।';

  @override
  String get profConsentOffImprovement =>
      'आपका पहचान हटाया गया डेटा अब रिसर्च या Mettafy को बेहतर बनाने के लिए इस्तेमाल नहीं होगा।';

  @override
  String profConsentTurnOffTitle(String consent) {
    return '$consent बंद करें?';
  }

  @override
  String get profTurnOff => 'बंद करें';

  @override
  String get profKeepOn => 'चालू रखें';

  @override
  String profConsentTurnedOnToast(String consent) {
    return '$consent चालू किया गया। आपके ऑडिट ट्रेल में दर्ज हुआ।';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return '$consent बंद किया गया। आपके ऑडिट ट्रेल में दर्ज हुआ।';
  }

  @override
  String get profRequired => 'ज़रूरी';

  @override
  String get profStatusOn => 'चालू';

  @override
  String get profStatusOff => 'बंद';

  @override
  String profStatusOnSince(String stamp, String via) {
    return '$stamp से चालू · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return '$stamp से बंद · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return '$consent का इतिहास छिपाएँ';
  }

  @override
  String profShowHistoryOf(String consent) {
    return '$consent का इतिहास दिखाएँ';
  }

  @override
  String get profHistory => 'इतिहास';

  @override
  String get profConsentRequiredNote =>
      'अकाउंट रहने तक ज़रूरी है। इसे वापस लेने के लिए, प्राइवेसी और डेटा में अपना अकाउंट मिटाएँ।';

  @override
  String get profTurnedOn => 'चालू किया';

  @override
  String get profTurnedOff => 'बंद किया';

  @override
  String profConsentTurnedOn(String consent) {
    return '$consent चालू किया गया';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return '$consent बंद किया गया';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => 'सभी रिमाइंडर रोकें';

  @override
  String get profPauseAllOn =>
      'जब तक आप इन्हें फिर से चालू न करें, रुके रहेंगे। बुकिंग की पुष्टि फिर भी ईमेल पर आएगी।';

  @override
  String get profPauseAllOff =>
      'हर याद दिलाने से ब्रेक लें। कुछ भी खोया नहीं जाएगा।';

  @override
  String get profRoutineReminders => 'दिनचर्या के रिमाइंडर';

  @override
  String get profRoutineRemindersBody =>
      'दिन के हर हिस्से के लिए एक हल्की याद।';

  @override
  String profSlotReminder(String slot) {
    return '$slot का रिमाइंडर';
  }

  @override
  String get profOtherNotifications => 'दूसरी सूचनाएँ';

  @override
  String get profQuietHours => 'शांत समय';

  @override
  String get profQuietHoursBody => 'इन समयों के बीच कोई रिमाइंडर नहीं।';

  @override
  String get profQuietFrom => 'से';

  @override
  String get profQuietStart => 'शांत समय की शुरुआत';

  @override
  String get profQuietUntil => 'तक';

  @override
  String get profQuietEnd => 'शांत समय का अंत';

  @override
  String get profLockScreenNote =>
      'सूचनाएँ लॉक स्क्रीन पर कभी नतीजे, विशेषज्ञों के नाम या बातचीत का टेक्स्ट नहीं दिखातीं।';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return '$slot रिमाइंडर का समय, $time। बदलें';
  }

  @override
  String get profOwnDataTitle => 'आपका डेटा आपका है';

  @override
  String get profOwnDataBody =>
      'कोई विशेषज्ञ आपके नतीजे तभी देखते हैं जब आप उन्हें किसी बुक किए गए कंसल्टेशन के लिए साझा करते हैं, और साझा करना बंद करते ही उनकी पहुँच खत्म हो जाती है।';

  @override
  String get profRequestsLoadError => 'हम आपके डेटा अनुरोध लोड नहीं कर पाए';

  @override
  String get profYourData => 'आपका डेटा';

  @override
  String get profSeeWhatWeHold => 'देखें हम क्या रखते हैं';

  @override
  String get profSeeWhatWeHoldSub => 'आपके अकाउंट में हर तरह का डेटा';

  @override
  String get profManageConsents => 'सहमतियाँ संभालें';

  @override
  String get profManageConsentsSub =>
      'अपने डेटा का हर इस्तेमाल चालू या बंद करें';

  @override
  String get profDeleteOneStep => 'एक कदम में मिटाएँ';

  @override
  String get profDeleteOneStepBody =>
      'इनमें से हर एक अभी, इस डिवाइस और हमारे सर्वर से मिट जाता है।';

  @override
  String get profKeptRecordings => 'रखी गई रिकॉर्डिंग';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary। चेक-इन के सारांश बने रहेंगे';
  }

  @override
  String get profEverySavedConversation => 'हर सेव की गई बातचीत';

  @override
  String get profEveryResult => 'हर नतीजा';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary। साझा की गई कॉपी भी वापस ले ली जाती हैं';
  }

  @override
  String get profDeletionRequested => 'मिटाने का अनुरोध किया गया';

  @override
  String get profDeleteAccountData => 'मेरा अकाउंट और डेटा मिटाएँ';

  @override
  String profCancelBefore(String date) {
    return '$date से पहले कभी भी रद्द करें';
  }

  @override
  String get profDeleteAccountDataSub =>
      'अनुरोध के 30 दिन बाद पूरा होता है, जब तक आप रद्द न करें';

  @override
  String get profDeleteConfirmTitle => 'अपना अकाउंट और डेटा मिटाएँ?';

  @override
  String get profDeleteConfirmBody =>
      'हम आज से 30 दिन बाद आपका खाता हटा देंगे। तब तक आप साइन इन करके इसे रद्द कर सकते हैं। उसके बाद आपका डेटा Mettafy से हटकर सुरक्षित भंडार में चला जाएगा: उसी ईमेल और पासवर्ड से साइन इन करके उसे वापस लाएँ, या हमसे उसे हमेशा के लिए मिटाने को कहें।';

  @override
  String get profRequestDeletion => 'मिटाने का अनुरोध करें';

  @override
  String get profKeepMyAccount => 'मेरा अकाउंट रहने दें';

  @override
  String get profDeletionRequestedToast =>
      'मिटाने का अनुरोध किया गया। रद्द करने के लिए 30 दिनों के अंदर साइन इन करें।';

  @override
  String get profWhatWeHold => 'हम क्या रखते हैं';

  @override
  String get profLoadErrorThis => 'हम इसे लोड नहीं कर पाए';

  @override
  String get profWhatWeHoldNote =>
      'इसमें क्या है, यह देखने के लिए एक कॉपी एक्सपोर्ट करें। यहाँ की कोई भी चीज़ AI मॉडल ट्रेन करने के लिए इस्तेमाल नहीं होती।';

  @override
  String get profYourExport => 'आपका एक्सपोर्ट';

  @override
  String profExportCopied(int kb) {
    return 'आपके डेटा की एक कॉपी (JSON, $kb KB) आपके क्लिपबोर्ड पर है। इसे रखने के लिए किसी फ़ाइल में पेस्ट करें।';
  }

  @override
  String get profNotIncludedYet => 'अभी शामिल नहीं';

  @override
  String get profDone => 'हो गया';

  @override
  String get profExportCopy => 'एक कॉपी एक्सपोर्ट करें';

  @override
  String get profExportCopySub => 'आपके अकाउंट की हर चीज़ वाली एक फ़ाइल';

  @override
  String get profExportRequested => 'एक्सपोर्ट का अनुरोध किया गया';

  @override
  String get profExportPreparing => 'आपका एक्सपोर्ट तैयार हो रहा है';

  @override
  String profExportPreparingSub(String date) {
    return '$date को अनुरोध किया। तैयार है या नहीं, देखने के लिए टैप करें।';
  }

  @override
  String get profCancel => 'रद्द करें';

  @override
  String get profCancelExport => 'एक्सपोर्ट रद्द करें';

  @override
  String get profExportCancelled => 'एक्सपोर्ट रद्द किया गया';

  @override
  String get profExportReady => 'आपका एक्सपोर्ट तैयार है';

  @override
  String get profExportAvailable7 => '7 दिन तक उपलब्ध';

  @override
  String profExportAvailableUntil(String date) {
    return '$date तक उपलब्ध';
  }

  @override
  String get profRemove => 'हटाएँ';

  @override
  String get profRemoveExport => 'यह एक्सपोर्ट हटाएँ';

  @override
  String get profExportRemoved => 'एक्सपोर्ट हटाया गया';

  @override
  String get profDownload => 'डाउनलोड करें';

  @override
  String profDeleteWhatTitle(String what) {
    return '$what मिटाएँ?';
  }

  @override
  String get profDeleteWhatBody =>
      'इसे वापस नहीं लाया जा सकता। बाकी सब जैसा है वैसा रहेगा।';

  @override
  String get profDelete => 'मिटाएँ';

  @override
  String profDeletedToast(String what) {
    return '$what मिटा दिया गया';
  }

  @override
  String get profDeleting => 'मिटाया जा रहा है…';

  @override
  String profDeleteWhatLabel(String what) {
    return '$what मिटाएँ';
  }

  @override
  String get profDeletionCancelled =>
      'मिटाना रद्द किया गया। कुछ भी हटाया नहीं गया।';

  @override
  String profDeletionPendingTitle(String date) {
    return 'आपका अकाउंट $date को मिटा दिया जाएगा';
  }

  @override
  String get profDeletionPendingBody =>
      'तब तक सब कुछ हमेशा की तरह काम करेगा। अगर आपका मन बदले, तो रद्द कर दें।';

  @override
  String get profCancelDeletion => 'मिटाने का अनुरोध रद्द करें';

  @override
  String get profRetentionTitle => 'हम चीज़ें कितने समय तक रखते हैं';

  @override
  String get profWhoSeesTitle => 'कौन क्या देख सकता है';

  @override
  String profSees(String what) {
    return 'देखते हैं: $what';
  }

  @override
  String profNever(String what) {
    return 'कभी नहीं: $what';
  }

  @override
  String get profNoGrants => 'अभी कोई भी विशेषज्ञ आपकी कोई चीज़ नहीं देख सकते।';

  @override
  String get profGrantPaused =>
      'रुका हुआ। सहमतियों में विशेषज्ञों के साथ साझा करना बंद है';

  @override
  String profGrantSees(String categories) {
    return '$categories देखते हैं';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return '$categories देखते हैं · $date तक';
  }

  @override
  String get profGrantsError =>
      'पहुँच किसके पास है, यह जाँच नहीं पाए। फिर से कोशिश करें';

  @override
  String get profFreePlan => 'मुफ़्त प्लान';

  @override
  String profSince(String date) {
    return '$date से';
  }

  @override
  String get profEditProfile => 'प्रोफ़ाइल बदलें';

  @override
  String get profPrivacyButton => 'प्राइवेसी';

  @override
  String get profYourGoals => 'आपके लक्ष्य';

  @override
  String get profEdit => 'बदलें';

  @override
  String get profGoalsBody => 'इन्हीं से आपकी दिनचर्या और सुझाव बनते हैं।';

  @override
  String get profGoalsEmpty =>
      'कोई लक्ष्य नहीं चुना। जब तक आप एक न चुनें, सुझाव सामान्य रहेंगे।';

  @override
  String get profGoalsSheetTitle => 'आप किस चीज़ में बढ़ोतरी चाहेंगे?';

  @override
  String get profGoalsSheetBody =>
      'जितने मेल खाते हों, चुनें। इससे आपकी दिनचर्या बनती है।';

  @override
  String get profYourCare => 'आपकी देखभाल';

  @override
  String get profAppointments => 'अपॉइंटमेंट';

  @override
  String get profNothingBooked => 'कुछ बुक नहीं है';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day, $time, $name के साथ';
  }

  @override
  String get profCarePlan => 'केयर प्लान';

  @override
  String get profCarePlanNone =>
      'कंसल्टेशन के बाद आपके विशेषज्ञ एक प्लान साझा कर सकते हैं';

  @override
  String profSharedBy(String name) {
    return '$name ने साझा किया';
  }

  @override
  String get profFindProfessional => 'विशेषज्ञ खोजें';

  @override
  String get profFindProfessionalSub => 'मनोचिकित्सक, साइकोलॉजिस्ट और काउंसलर';

  @override
  String get profMore => 'और';

  @override
  String get profResourcesLinkSub => 'गाइड, सवाल और संकट हेल्पलाइन';

  @override
  String get profSettingsLinkSub => 'अकाउंट, प्राइवेसी, सूचनाएँ, सुलभता';

  @override
  String get profSignOut => 'साइन आउट';

  @override
  String get profSignOutTitle => 'Mettafy से साइन आउट करें?';

  @override
  String get profSignOutBody =>
      'सब कुछ आपके अकाउंट में सेव रहता है। तुरंत मदद बिना साइन इन किए भी काम करती है।';

  @override
  String get profNeedHelpNow => 'अभी मदद चाहिए?';

  @override
  String get profFreeOnEveryPlan => 'हर प्लान पर, हमेशा मुफ़्त।';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return '$name पर कॉल करें, $number';
  }

  @override
  String get profOpenHelpNow => 'तुरंत मदद खोलें';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title। $minutes मिनट में पढ़ें।';
  }

  @override
  String profMinRead(int minutes) {
    return '$minutes मिनट में पढ़ें';
  }

  @override
  String get profNotMedicalAdvice => 'सामान्य जानकारी, चिकित्सा सलाह नहीं।';

  @override
  String get profClose => 'बंद करें';

  @override
  String get profNoGuidesTitle => 'इससे मेल खाती कोई गाइड नहीं';

  @override
  String get profNoGuidesBody =>
      'कोई दूसरा शब्द या विषय आज़माएँ। तुरंत मदद हमेशा बस एक टैप दूर है।';

  @override
  String get profClearSearch => 'खोज हटाएँ';

  @override
  String get profCancelProTitle => 'Mettafy Pro रद्द करें?';

  @override
  String get profCancelProNoRenew => 'आपका प्लान रिन्यू नहीं होगा।';

  @override
  String profCancelProBody(String date) {
    return 'Pro $date तक चालू रहेगा, फिर आपका अकाउंट मुफ़्त प्लान पर आ जाएगा। कुछ भी मिटाया नहीं जाता, और संकट में मदद मुफ़्त रहती है।';
  }

  @override
  String get profKeepPro => 'Pro रखें';

  @override
  String get profCancelPro => 'Pro रद्द करें';

  @override
  String get profProCancelled => 'Pro रद्द किया गया';

  @override
  String profProCancelledUntil(String date) {
    return 'Pro रद्द किया गया। यह $date तक चालू रहेगा।';
  }

  @override
  String get profCrisisFreeTitle => 'संकट में मदद हमेशा मुफ़्त है';

  @override
  String get profCrisisFreeBody =>
      'तुरंत मदद, संकट हेल्पलाइन और ग्राउंडिंग अभ्यास के लिए कभी सब्सक्रिप्शन की ज़रूरत नहीं होती, किसी भी प्लान पर, साइन इन हों या नहीं। चेक-इन, आपके अपॉइंटमेंट और अपना डेटा एक्सपोर्ट करना या मिटाना भी कभी Pro के पीछे बंद नहीं होते।';

  @override
  String profYearlySave(int percent) {
    return 'सालाना · $percent% बचाएँ';
  }

  @override
  String get profYearly => 'सालाना';

  @override
  String get profMonthly => 'मासिक';

  @override
  String get profPlanFree => 'मुफ़्त';

  @override
  String get profPerAlways => 'हमेशा';

  @override
  String get profPerYear => 'प्रति साल';

  @override
  String get profPerMonth => 'प्रति महीना';

  @override
  String profAboutPerMonth(String amount) {
    return 'लगभग $amount प्रति महीना';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return 'मासिक की तुलना में आप $amount बचाते हैं';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return '12 × $monthly की तुलना में आप $amount बचाते हैं';
  }

  @override
  String get profPrepaidNote => 'प्रीपेड: यह अपने आप रिन्यू नहीं होता।';

  @override
  String get profPaymentsUnavailable => 'भुगतान अभी उपलब्ध नहीं हैं।';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months महीने जोड़ें',
      one: '1 महीना जोड़ें',
    );
    return '$_temp0';
  }

  @override
  String get profGetProYearly => 'Pro सालाना लें';

  @override
  String get profGetProMonthly => 'Pro मासिक लें';

  @override
  String get profConsultSeparate => 'कंसल्टेशन अलग से हैं';

  @override
  String profConsultSubPro(String percent) {
    return 'हर बुकिंग पर भुगतान। Pro से $percent% छूट मिलती है; विशेषज्ञ को फिर भी उनकी पूरी फ़ीस मिलती है।';
  }

  @override
  String profConsultSubFree(String percent) {
    return 'हर बुकिंग पर भुगतान, किसी भी प्लान पर। Pro से $percent% छूट मिलती है।';
  }

  @override
  String profEndsRenewYearly(String date) {
    return '$date को खत्म · सालाना रिन्यू करें';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return '$date को खत्म · मासिक रिन्यू करें';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return 'आपके चुनाव के अनुसार, आपका प्लान $date को खत्म होगा।';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months महीने',
      one: '1 महीना',
    );
    return 'रिन्यू करने से $date से $_temp0 जुड़ जाते हैं और कंसल्टेशन पर $percent% छूट बनी रहती है। दोनों ही तरह से आपकी सेव की हुई कोई चीज़ नहीं खोती।';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return 'सालाना रिन्यू करें · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return 'मासिक रिन्यू करें · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return 'रद्द किया गया। Pro $date तक चालू रहेगा, फिर आपका अकाउंट मुफ़्त प्लान पर आ जाएगा।';
  }

  @override
  String profPaidUntilYearly(String date) {
    return '$date तक भुगतान हो चुका (सालाना प्लान)। यह अपने आप रिन्यू नहीं होता; जब चाहें समय जोड़ें।';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return '$date तक भुगतान हो चुका (मासिक प्लान)। यह अपने आप रिन्यू नहीं होता; जब चाहें समय जोड़ें।';
  }

  @override
  String get profBillingHistory => 'बिलिंग का इतिहास';

  @override
  String get profNoPayments =>
      'अभी कोई भुगतान नहीं। Pro और कंसल्टेशन की रसीदें यहाँ दिखेंगी।';

  @override
  String profReceipt(String id) {
    return 'रसीद $id';
  }

  @override
  String get profDemoNoMoney => 'डेमो, कोई पैसा नहीं कटा';

  @override
  String get profStatusPaid => 'भुगतान हुआ';

  @override
  String get profStatusRefunded => 'रिफ़ंड हुआ';

  @override
  String get profStatusFailed => 'विफल';

  @override
  String get profStatusPending => 'पुष्टि हो रही है';

  @override
  String get profYourPlan => 'आपका प्लान';

  @override
  String get profMoreSupport => 'और सहायता';

  @override
  String get profProfileWebSubtitle =>
      'आपकी जानकारी, आपके लक्ष्य और आपकी देखभाल से जुड़ी हर चीज़।';

  @override
  String get profResourcesWebSubtitle =>
      'क्लिनिशियन द्वारा समीक्षित गाइड, आम सवालों के जवाब, और लोग जिन्हें कॉल कर सकते हैं।';

  @override
  String get profHelpNowAlwaysFree => 'तुरंत मदद, हमेशा मुफ़्त';

  @override
  String get profSettingsWebSubtitle =>
      'आपका अकाउंट, आपकी प्राइवेसी, और Mettafy आपके लिए कैसे काम करता है।';

  @override
  String get profDetailName => 'नाम';

  @override
  String get profDetailEmail => 'ईमेल';

  @override
  String get profDetailPhone => 'फ़ोन';

  @override
  String get profDetailAge => 'उम्र';

  @override
  String get profNotAdded => 'नहीं जोड़ा';

  @override
  String get profAgeConfirmed => 'वयस्क, 18 या उससे ज़्यादा (पुष्टि हुई)';

  @override
  String get profAgeNotConfirmed => 'पुष्टि नहीं हुई';

  @override
  String get profMemberSince => 'सदस्य कब से';

  @override
  String get profSignInSecurity => 'साइन-इन और सुरक्षा';

  @override
  String get profTwoStep => 'दो-चरणीय सत्यापन';

  @override
  String get profTwoStepOnBody =>
      'चालू। साइन इन करते समय हम आपके ऑथेंटिकेटर ऐप से एक कोड माँगते हैं।';

  @override
  String get profTwoStepOffBody =>
      'साइन इन करते समय ऑथेंटिकेटर ऐप से एक कोड माँगें।';

  @override
  String get profTwoStepOffToast =>
      'दो-चरणीय सत्यापन बंद करने के लिए सहायता टीम से संपर्क करें। इससे आपका अकाउंट ज़्यादा सुरक्षित रहता है।';

  @override
  String get profAppLock => 'निष्क्रिय रहने पर लॉक करें';

  @override
  String get profAppLockBody =>
      '5 मिनट दूर रहने के बाद आपका फ़िंगरप्रिंट या PIN माँगें।';

  @override
  String get profBlurPreview => 'ऐप स्विचर में छिपाएँ';

  @override
  String get profBlurPreviewBody => 'ऐप बदलते समय Mettafy को धुँधला करें।';

  @override
  String get profSignedInDevices => 'साइन इन किए डिवाइस';

  @override
  String get profThisDevice => 'यह डिवाइस';

  @override
  String get profDeleteAccount => 'अकाउंट मिटाएँ';

  @override
  String get profDeleteAccountSub =>
      'अपना अकाउंट और डेटा मिटाने का अनुरोध करें';

  @override
  String get profThemeLight => 'लाइट';

  @override
  String get profThemeLightBody => 'चमकीली सतहें, दिन के लिए';

  @override
  String get profThemeDark => 'डार्क';

  @override
  String get profThemeDarkBody => 'गहरी सतहें, रात में आँखों के लिए आसान';

  @override
  String get profThemeMatchDevice => 'मेरे डिवाइस जैसा';

  @override
  String get profThemeMatchDeviceBody =>
      'आपके फ़ोन या कंप्यूटर की सेटिंग के हिसाब से';

  @override
  String get profThemeSystem => 'सिस्टम';

  @override
  String profOpensHere(String what) {
    return '$what यहाँ खुलता है';
  }

  @override
  String get profGuidesAndQuestions => 'गाइड और सवाल';

  @override
  String get profGuidesAndQuestionsSub => 'लेख, जवाब और संकट के समय के संसाधन';

  @override
  String get profContactSupport => 'सहायता से संपर्क करें';

  @override
  String get profContactSupportSub =>
      'हम आमतौर पर एक कामकाजी दिन में जवाब देते हैं';

  @override
  String get profReportProblem => 'समस्या बताएँ';

  @override
  String get profLegal => 'कानूनी';

  @override
  String get profTerms => 'इस्तेमाल की शर्तें';

  @override
  String get profPrivacyNotice => 'प्राइवेसी नोटिस';

  @override
  String get profClinicalSafety => 'क्लिनिकल सुरक्षा विवरण';

  @override
  String get profLicences => 'ओपन-सोर्स लाइसेंस';

  @override
  String profVersion(String version) {
    return 'वर्शन $version';
  }

  @override
  String get safetyEmergencyServicesName => 'आपातकालीन सेवाएँ';

  @override
  String get safetyEmergencyServicesDetail =>
      'अगर आप अभी खतरे में हैं, या खुद को नुकसान पहुँचाने के विचारों पर अमल कर सकते हैं।';

  @override
  String get safetyCrisisLineDetail =>
      'प्रशिक्षित काउंसलरों से मुफ़्त और गोपनीय सहायता, भारत सरकार द्वारा चलाई जाती है। अपनी भाषा में बात करें।';

  @override
  String safetyCallNumber(String number) {
    return '$number पर कॉल करें';
  }

  @override
  String get safetyTrustedMessage =>
      'मैं अभी ठीक नहीं हूँ और मुझे किसी का साथ चाहिए। क्या आप मुझे कॉल कर सकते हैं या मेरे पास आ सकते हैं?';

  @override
  String get safetyCrisisTitle => 'आप अकेले नहीं हैं';

  @override
  String get safetyCrisisIntro =>
      'अगर अभी सब कुछ बहुत ज़्यादा लग रहा है, तो किसी इंसान से संपर्क करें। आपको सही शब्दों की ज़रूरत नहीं है, और आपको सब कुछ समझाना भी नहीं है।';

  @override
  String get safetyCrisisHeader => 'तुरंत मदद';

  @override
  String get safetyCrisisClose => 'तुरंत मदद बंद करें';

  @override
  String safetyNumberSemantics(String digits) {
    return 'नंबर $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action, $name';
  }

  @override
  String get safetyTrustedTitle => 'किसी भरोसेमंद व्यक्ति से बात करें';

  @override
  String get safetyTrustedBody =>
      'कोई दोस्त, परिवार का सदस्य, पड़ोसी या साथ काम करने वाला। उनसे कहें कि वे आपको कॉल करें या कुछ देर आपके साथ रहें।';

  @override
  String get safetyTrustedEyebrow => 'आप यह भेज सकते हैं';

  @override
  String safetyQuoted(String text) {
    return '“$text”';
  }

  @override
  String get safetyTrustedCopy => 'यह संदेश कॉपी करें';

  @override
  String get safetyTrustedCopied =>
      'संदेश कॉपी हो गया। इसे किसी भी चैट में पेस्ट करें।';

  @override
  String get safetyGroundTitle => 'एक पल के लिए खुद को स्थिर करें';

  @override
  String get safetyGroundBody =>
      'पाँच चीज़ें जो आप देख सकते हैं, चार जो सुन सकते हैं, तीन जिन्हें छू सकते हैं। 3 मिनट, आँखें खुली रखें।';

  @override
  String get safetyGroundSemantics =>
      'एक पल के लिए खुद को स्थिर करें। पाँच इंद्रियाँ, 3 मिनट।';

  @override
  String get safetyNoteFree =>
      'तुरंत मदद हर किसी के लिए, हर प्लान पर मुफ़्त है। इसके लिए कभी सब्सक्रिप्शन की ज़रूरत नहीं होती।';

  @override
  String get safetyNoteNotEmergency =>
      'Mettafy कोई आपातकालीन सेवा नहीं है और बातचीत की निगरानी नहीं करता। भारत के बाहर, अपने स्थानीय आपातकालीन नंबर पर कॉल करें।';

  @override
  String get wellTagBeginner => 'शुरुआती';

  @override
  String get wellTagGentle => 'हल्का';

  @override
  String get wellTagChair => 'कुर्सी';

  @override
  String get wellTagRestorative => 'आरामदायक';

  @override
  String get wellTagMobility => 'लचीलापन';

  @override
  String get wellTagMorning => 'सुबह';

  @override
  String get wellTagEvening => 'शाम';

  @override
  String get wellCatYoga => 'योग';

  @override
  String get wellCatMeditation => 'ध्यान';

  @override
  String get wellCatBreathing => 'साँस';

  @override
  String wellStageOwnPace(String step) {
    return '$step. अपनी रफ़्तार से करें।';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return '$inhale से. अंदर · $exhale से. बाहर';
  }

  @override
  String get wellNeedsYoga =>
      'एक मैट या मज़बूत कुर्सी, और बाँहें फैलाने भर की जगह।';

  @override
  String get wellNeedsMeditation =>
      'कोई जगह जहाँ आप आराम से बैठ या लेट सकें। हेडफ़ोन मदद करते हैं।';

  @override
  String get wellNeedsBreathing =>
      'कुछ नहीं। जैसे आराम लगे, बैठें या खड़े रहें।';

  @override
  String get wellNeedsReflection => 'लिखने के लिए कुछ, या बस आपके विचार।';

  @override
  String get wellNeedsOther =>
      'कुछ खास नहीं। इसे अपनी जगह और ऊर्जा के हिसाब से ढाल लें।';

  @override
  String get wellSafetyYoga =>
      'उतना ही हिलें-डुलें जितना आरामदायक लगे। अगर कहीं दर्द हो, तो ढीला छोड़ दें या वह आसन छोड़ दें।';

  @override
  String get wellSafetyBreathing =>
      'साँस को हल्का रखें और कभी न रोकें। अगर चक्कर, सिर हल्का लगे या घबराहट बढ़े, तो रुकें और सामान्य रूप से साँस लें।';

  @override
  String get wellSafetyMeditation =>
      'आप आँखें खुली रख सकते हैं, हिल-डुल सकते हैं, या कभी भी रुक सकते हैं। अगर अपने भीतर ध्यान लगाना असहज लगे, तो आँखें खुली रखने वाला विकल्प आज़माएँ।';

  @override
  String get wellSafetySleep =>
      'अगर नींद की परेशानी हफ़्तों तक रहे या आपके दिनों पर असर डाले, तो किसी विशेषज्ञ से बात करना अच्छा रहेगा।';

  @override
  String get wellSafetyOther =>
      'सब कुछ उतना ही करें जितना आज आपका शरीर और ऊर्जा इजाज़त दें।';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf यह अभ्यास सामान्य मन की सेहत में साथ देता है, यह इलाज नहीं है।';
  }

  @override
  String get wellPracticeFallback => 'अभ्यास';

  @override
  String get wellOfflineNotSaved => 'आप ऑफ़लाइन हैं। वह बदलाव सेव नहीं हुआ।';

  @override
  String get wellDurationAny => 'कोई भी अवधि';

  @override
  String get wellDurationShort => '5 मिनट से कम';

  @override
  String get wellDurationMedium => '5 से 15 मिनट';

  @override
  String get wellDurationLong => '15 मिनट से ज़्यादा';

  @override
  String get wellFormatAny => 'कोई भी फ़ॉर्मैट';

  @override
  String get wellFormatVideo => 'वीडियो';

  @override
  String get wellFormatAudio => 'ऑडियो';

  @override
  String get wellFormatGuided => 'गाइडेड';

  @override
  String get wellFormatRead => 'पढ़ने के लिए';

  @override
  String get wellFeedbackHelpful => 'मददगार';

  @override
  String get wellFeedbackNotHelpful => 'मददगार नहीं';

  @override
  String get wellFeedbackUncomfortable => 'असहज';

  @override
  String get wellFeedbackWorse => 'इससे मुझे और बुरा लगा';

  @override
  String get wellSleepRestless => 'बेचैन';

  @override
  String get wellSleepOkay => 'ठीक-ठाक';

  @override
  String get wellSleepRested => 'तरोताज़ा';

  @override
  String get wellBreathingTitle => 'साँस';

  @override
  String get wellForSleep => 'नींद के लिए';

  @override
  String get wellDayFeelsHeavy => 'जब दिन भारी लगे';

  @override
  String get wellDayFeelsHeavySub =>
      'तनाव के छोटे उपाय, ज़्यादातर आँखें खुली रखकर।';

  @override
  String get wellSleepStressTitle => 'नींद और तनाव';

  @override
  String get wellSleepSettings => 'नींद की सेटिंग्स';

  @override
  String get wellBack => 'वापस';

  @override
  String get wellOtherWays => 'अभ्यास के दूसरे तरीके';

  @override
  String get wellPreferDifferent => 'कुछ अलग चाहिए?';

  @override
  String get wellNotToday => 'आज नहीं?';

  @override
  String get wellStartSession => 'सेशन शुरू करें';

  @override
  String get wellExploreTitle => 'खोजें';

  @override
  String get wellSavedSessions => 'सेव किए गए सेशन';

  @override
  String get wellSearchHint => 'योग, साँस, नींद खोजें';

  @override
  String get wellSearching => 'खोज रहे हैं…';

  @override
  String get wellNoSessionsFound => 'कोई सेशन नहीं मिला';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेशन',
      one: '1 सेशन',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return '“$query” से कुछ नहीं मिला';
  }

  @override
  String get wellNothingMatchesBody =>
      'कोई छोटा शब्द आज़माएँ, या श्रेणी के हिसाब से लाइब्रेरी देखें।';

  @override
  String get wellOpenLibrary => 'लाइब्रेरी खोलें';

  @override
  String get wellLoadPracticesFailed => 'हम अभ्यास लोड नहीं कर पाए';

  @override
  String wellNothingTagged(String tag) {
    return 'अभी “$tag” टैग वाला कुछ नहीं है';
  }

  @override
  String get wellNothingTaggedBody =>
      'कोई दूसरा टैग आज़माएँ, या पूरी लाइब्रेरी देखें।';

  @override
  String get wellBrowseLibrary => 'पूरी लाइब्रेरी देखें';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return 'आज की दिनचर्या, $total में से $done पूरे';
  }

  @override
  String get wellTodaysRoutine => 'आज की दिनचर्या';

  @override
  String wellDoneOf(int done, int total) {
    return '$total में से $done पूरे';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return '$total में से $done पूरे · लगभग $minutes मिनट बाकी';
  }

  @override
  String get wellLibraryTitle => 'योग और ध्यान';

  @override
  String get wellSearchLibrary => 'लाइब्रेरी में खोजें';

  @override
  String get wellFilters => 'फ़िल्टर';

  @override
  String wellFiltersCount(int count) {
    return 'फ़िल्टर · $count';
  }

  @override
  String get wellChairFriendly => 'कुर्सी पर संभव';

  @override
  String get wellEyesOpen => 'आँखें खुली';

  @override
  String get wellLoadLibraryFailed => 'हम लाइब्रेरी लोड नहीं कर पाए';

  @override
  String get wellEditRoutine => 'दिनचर्या बदलें';

  @override
  String get wellDone => 'हो गया';

  @override
  String get wellEditRoutineIntro =>
      'दिन के हर हिस्से के लिए जो ठीक लगे, चुनें। कोई स्लॉट खाली छोड़ना भी ठीक है।';

  @override
  String get wellSaveRoutine => 'दिनचर्या सेव करें';

  @override
  String get wellNothingPlanned => 'आज कुछ तय नहीं है';

  @override
  String get wellNothingPlannedBody =>
      'खाली दिन भी ठीक है। चाहें तो कुछ छोटा जोड़ लें।';

  @override
  String get wellPlanSomething => 'कुछ तय करें';

  @override
  String get wellNotTodaySwapSkip => 'आज नहीं? बदलें या छोड़ें';

  @override
  String get wellMyWellness => 'मेरी सेहत';

  @override
  String get wellBreathingSubtitle =>
      'छोटी, हल्की लय जिसे आप कभी भी बदल सकते हैं। न कुछ रोकना है, न कुछ सही करना है।';

  @override
  String get wellExercises => 'अभ्यास';

  @override
  String get wellSleepStressSubtitle =>
      'सोने से पहले की एक स्थिर तैयारी, आपके हफ़्ते पर एक नज़र, और भारी पलों के लिए छोटे उपाय।';

  @override
  String get wellWindDownTime => 'सोने की तैयारी का समय';

  @override
  String get wellExploreWebSubtitle =>
      'आज के लिए आपका प्लान, और जब चाहें तब देखने के लिए अभ्यास।';

  @override
  String get wellSaved => 'सेव किए गए';

  @override
  String get wellExploreByNeed => 'अपनी ज़रूरत के हिसाब से खोजें';

  @override
  String get wellSessions => 'सेशन';

  @override
  String get wellSeeAll => 'सभी देखें';

  @override
  String get wellTodaysPlan => 'आज का प्लान';

  @override
  String get wellOpenRoutine => 'दिनचर्या खोलें';

  @override
  String get wellNothingPlannedShort =>
      'आज कुछ तय नहीं है। खाली दिन भी ठीक है।';

  @override
  String get wellForThisEvening => 'आज शाम के लिए';

  @override
  String get wellGentleClose => 'दिन को सुकून से खत्म करने का एक तरीका।';

  @override
  String get wellStart => 'शुरू करें';

  @override
  String wellStartNamed(String title) {
    return '$title शुरू करें';
  }

  @override
  String get wellDetails => 'विवरण';

  @override
  String wellDetailsFor(String title) {
    return '$title का विवरण';
  }

  @override
  String get wellClear => 'हटाएँ';

  @override
  String get wellLibrary => 'लाइब्रेरी';

  @override
  String get wellLibrarySubtitle =>
      'शुरुआत करने वालों के लिए आसान, और हर जगह कुर्सी पर और आँखें खुली रखकर करने वाले विकल्प।';

  @override
  String get wellEditEachPart => 'दिन का हर हिस्सा बदलें';

  @override
  String get wellYourDay => 'आपका दिन';

  @override
  String get wellDailyRoutine => 'रोज़ की दिनचर्या';

  @override
  String get wellDailyRoutineSubtitle =>
      'आज के लिए एक छोटा प्लान, आपके समय और ऊर्जा के हिसाब से। कुछ भी बदलें या छोड़ें।';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get wellYouWillNeed => 'आपको चाहिए';

  @override
  String get wellThePoses => 'आसन';

  @override
  String get wellWhatHappens => 'क्या होता है';

  @override
  String get wellComfortSafety => 'आराम और सुरक्षा';

  @override
  String get wellRemoveFromSaved => 'सेव से हटाएँ';

  @override
  String get wellSaveForLater => 'बाद के लिए सेव करें';

  @override
  String get wellSavedForLater => 'बाद के लिए सेव हुआ';

  @override
  String get wellRemovedFromSaved => 'सेव से हटाया गया';

  @override
  String get wellLoadPracticeFailed => 'हम यह अभ्यास लोड नहीं कर पाए';

  @override
  String get wellPracticeUnavailable => 'यह अभ्यास उपलब्ध नहीं है';

  @override
  String get wellPracticeUnavailableBody =>
      'समीक्षा के बाद इसे अपडेट किया गया हो या हटा दिया गया हो। लाइब्रेरी में मिलते-जुलते सेशन हैं।';

  @override
  String get wellOneMinute => 'एक मिनट';

  @override
  String get wellPauseAnywhere => 'एक ठहराव जो आप कहीं भी ले सकते हैं';

  @override
  String get wellSixBreaths =>
      'छह धीमी साँसें। आँखें खुली या बंद, बैठकर या खड़े होकर।';

  @override
  String get wellStartOneMinuteReset => 'एक मिनट का रीसेट शुरू करें';

  @override
  String wellBreathCardSemantic(String title, String pattern, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट',
      one: '1 मिनट',
    );
    return '$title, $pattern, $_temp0';
  }

  @override
  String wellPatternMinutes(String pattern, int minutes) {
    return '$pattern · $minutes मिनट';
  }

  @override
  String get wellGentleByDesign => 'सोच-समझकर हल्का बनाया गया';

  @override
  String get wellGentleByDesignBody =>
      'साँस रोकना नहीं और कुछ भी ज़ोर लगाकर नहीं। अगर चक्कर, सिर हल्का लगे या घबराहट बढ़े, तो रुकें और सामान्य रूप से साँस लें।';

  @override
  String get wellPreferNotBreath => 'साँस पर ध्यान नहीं लगाना चाहते?';

  @override
  String get wellPreferNotBreathBody =>
      'ऐसा अक्सर होता है। इंद्रियों के ज़रिए ग्राउंडिंग से ध्यान शरीर के बाहर रहता है।';

  @override
  String get wellAll => 'सभी';

  @override
  String get wellLength => 'अवधि';

  @override
  String get wellFormat => 'फ़ॉर्मैट';

  @override
  String get wellComfort => 'आराम';

  @override
  String get wellChairFriendlyDesc => 'हर गतिविधि का बैठकर करने वाला रूप है।';

  @override
  String get wellEyesOpenDesc =>
      'कुछ भी आपसे आँखें बंद करने या भीतर ध्यान लगाने को नहीं कहता।';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेशन दिखाएँ',
      one: '1 सेशन दिखाएँ',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => 'इन फ़िल्टर से कुछ नहीं मिला';

  @override
  String get wellNoFilterMatchesBody =>
      'कम फ़िल्टर या कोई दूसरा शब्द आज़माएँ। ज़्यादातर सेशन के कुर्सी वाले और आँखें खुली रखने वाले रूप मौजूद हैं।';

  @override
  String get wellClearFilters => 'फ़िल्टर हटाएँ';

  @override
  String get wellLoading => 'लोड हो रहा है';

  @override
  String get wellOffline => 'आप ऑफ़लाइन हैं';

  @override
  String get wellLoadFailed => 'हम इसे लोड नहीं कर पाए';

  @override
  String get wellCheckConnection => 'अपना कनेक्शन देखें और फिर से कोशिश करें।';

  @override
  String get wellLoadRoutineFailed => 'हम आज की दिनचर्या लोड नहीं कर पाए';

  @override
  String get wellMetaAudioTranscript => 'ऑडियो, लिखित पाठ के साथ';

  @override
  String get wellMetaChairOption => 'कुर्सी विकल्प';

  @override
  String get wellMetaEyesOpen => 'आँखें खुली';

  @override
  String get wellFormatReadShort => 'पढ़ें';

  @override
  String get wellBadgeChairOption => 'कुर्सी विकल्प';

  @override
  String get wellBadgeEyesOpen => 'आँखें खुली';

  @override
  String get wellBadgeEyesOpenOption => 'आँखें खुली रखने का विकल्प';

  @override
  String get wellBadgeCaptions => 'कैप्शन';

  @override
  String get wellBadgeTranscript => 'लिखित पाठ';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label. $caption';
  }

  @override
  String get wellTileYogaCaption => 'हल्की गतिविधि, कुर्सी विकल्प';

  @override
  String get wellTileMeditationCaption => 'हर जगह आँखें खुली रखने के विकल्प';

  @override
  String get wellTileBreathingCaption => 'हल्की लय, साँस रोकना नहीं';

  @override
  String get wellTileSleepCaption => 'सोने की तैयारी और ग्राउंडिंग';

  @override
  String wellSuggestedBecause(String reason) {
    return 'सुझाव का कारण: $reason';
  }

  @override
  String get wellFootnote =>
      'वेलनेस अभ्यास सामान्य मन की सेहत में साथ देते हैं। ये किसी बीमारी का इलाज नहीं करते और न ही विशेषज्ञ की देखभाल की जगह लेते हैं।';

  @override
  String get wellNothingSaved => 'अभी तक कुछ सेव नहीं किया';

  @override
  String get wellNothingSavedBody =>
      'किसी भी सेशन को यहाँ रखने के लिए उस पर बुकमार्क दबाएँ।';

  @override
  String get wellPause => 'रोकें';

  @override
  String get wellPlay => 'चलाएँ';

  @override
  String wellTimeOf(String position, String total) {
    return '$total में से $position';
  }

  @override
  String get wellStopWhenever => 'जब ज़रूरत हो, रुक जाएँ';

  @override
  String get wellUnsafeHelp =>
      'अगर आप असुरक्षित महसूस कर रहे हैं या सब कुछ बहुत ज़्यादा लग रहा है, तो आप अभी मदद पा सकते हैं। यह हमेशा मुफ़्त है।';

  @override
  String get wellStopSession => 'सेशन रोकें';

  @override
  String get wellGetHelpNow => 'अभी मदद पाएँ';

  @override
  String get wellClose => 'बंद करें';

  @override
  String get wellOpenPracticeFailed => 'हम यह अभ्यास नहीं खोल पाए';

  @override
  String get wellLoadingPractice => 'अभ्यास लोड हो रहा है';

  @override
  String get wellAllDoneToday => 'आज के लिए सब पूरा';

  @override
  String wellMinLeftToday(int minutes) {
    return 'आज लगभग $minutes मिनट बाकी';
  }

  @override
  String get wellNothingElsePlanned => 'आज और कुछ तय नहीं है';

  @override
  String get wellMinimumDay => 'कम मेहनत वाला दिन';

  @override
  String get wellMinimumDayDesc =>
      'बस एक छोटी गतिविधि रहती है। आपका हफ़्ता बना रहता है।';

  @override
  String get wellMinimumDayOn => 'आज के लिए बस एक छोटी गतिविधि रखी गई है';

  @override
  String get wellMinimumDayOff => 'आपका पूरा प्लान वापस आ गया है';

  @override
  String get wellMetaAudio => 'ऑडियो';

  @override
  String wellMarkDone(String title) {
    return 'पूरा हुआ मानें: $title';
  }

  @override
  String wellMarkNotDone(String title) {
    return 'अधूरा मानें: $title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title, $meta, आज के लिए छोड़ा गया';
  }

  @override
  String get wellSkippedTomorrowFresh => 'आज के लिए छोड़ा गया · कल नई शुरुआत';

  @override
  String get wellUndo => 'वापस लें';

  @override
  String wellUndoSkip(String title) {
    return 'छोड़ना वापस लें: $title';
  }

  @override
  String get wellReplaceOrSkip => 'बदलें या छोड़ें';

  @override
  String get wellSwapAudioOnly => 'सिर्फ़ ऑडियो';

  @override
  String get wellSwapSimilar => 'मिलता-जुलता सुकून देने वाला असर';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · $minutes मिनट। आज मन नहीं है?';
  }

  @override
  String wellSwapFor(String title) {
    return '$title से बदलें';
  }

  @override
  String wellSwappedFor(String title) {
    return '$title से बदला गया';
  }

  @override
  String get wellSkipForToday => 'आज के लिए छोड़ें';

  @override
  String get wellSkipForTodayDesc =>
      'कोई स्ट्रीक टूटने का डर नहीं। कल नई शुरुआत।';

  @override
  String get wellSkippedToast => 'आज के लिए छोड़ा गया। कुछ भी खोया नहीं।';

  @override
  String get wellEditWholeRoutine => 'पूरी दिनचर्या बदलें';

  @override
  String wellChooseFor(String slot) {
    return '$slot के लिए चुनें';
  }

  @override
  String get wellLoadOptionsFailed => 'हम विकल्प लोड नहीं कर पाए';

  @override
  String get wellNothingSuitsSlot => 'अभी इस स्लॉट के लिए कुछ ठीक नहीं है';

  @override
  String get wellLeavingFreeFine => 'इसे खाली छोड़ना भी ठीक है।';

  @override
  String wellLeaveSlotFree(String slot) {
    return '$slot खाली छोड़ें';
  }

  @override
  String get wellSlotIntentMorning =>
      'सुबह · 3 से 10 मिनट। थोड़ी हलचल के साथ एक आसान शुरुआत।';

  @override
  String get wellSlotIntentMidday =>
      'दोपहर · 2 से 5 मिनट। काम के बीच फ़िट होने वाला एक ठहराव।';

  @override
  String get wellSlotIntentAfternoon =>
      'दोपहर बाद · 5 से 15 मिनट। कुछ सक्रिय या सार्थक।';

  @override
  String get wellSlotIntentEvening =>
      'शाम · 5 से 15 मिनट। दिन से धीरे-धीरे बाहर निकलना।';

  @override
  String get wellSlotIntentBeforeSleep =>
      'सोने से पहले · 3 से 10 मिनट। सोने का एक तय समय बनाने में मदद।';

  @override
  String wellAddSomethingFor(String slot) {
    return '$slot के लिए कुछ जोड़ें';
  }

  @override
  String get wellFreeSlotFine => 'वैकल्पिक। खाली स्लॉट भी ठीक है।';

  @override
  String get wellChange => 'बदलें';

  @override
  String wellChangeSlotActivity(String slot) {
    return '$slot की गतिविधि बदलें';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return '$slot से हटाएँ';
  }

  @override
  String wellSlotNowFree(String slot) {
    return '$slot अब खाली है';
  }

  @override
  String get wellLighterDay => 'एक हल्का दिन';

  @override
  String get wellLighterDayBody =>
      'आज के प्लान का बाकी हिस्सा आराम कर रहा है, खोया नहीं है। जब चाहें इसे बंद कर दें।';

  @override
  String get wellTodayDone => 'आज का सब पूरा';

  @override
  String get wellRestIsPlan => 'आराम भी प्लान का हिस्सा है।';

  @override
  String get wellHowPlanned => 'आज का प्लान कैसे बना';

  @override
  String get wellHowPlannedGoals =>
      'आपके लक्ष्यों से: सुकून भरी शामें और रोज़ का कम तनाव।';

  @override
  String get wellHowPlannedTime =>
      'हफ़्ते के दिनों में आपने जितना समय बताया, उसके हिसाब से।';

  @override
  String get wellHowPlannedRatings =>
      'आपने जिसे मददगार बताया उसके आधार पर, और जो नहीं था वह कम।';

  @override
  String get wellHowPlannedNoStreak =>
      'छोड़ना कभी आपके खिलाफ़ नहीं गिना जाता। कोई स्ट्रीक नहीं जो टूटे।';

  @override
  String get wellTonight => 'आज रात';

  @override
  String get wellTonightWindDownOn => 'आज रात · सोने की तैयारी चालू';

  @override
  String get wellTakeItSlowly => 'आराम से करें';

  @override
  String wellWindDownStartsAt(String time) {
    return 'सोने की तैयारी $time पर शुरू होती है';
  }

  @override
  String get wellWindDownOnBody =>
      'रोशनी धीमी, फ़ोन शांत। जब तैयार हों, बॉडी स्कैन शुरू करें, या बस आराम करें।';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return 'लगभग $minutes मिनट, $time पर बत्ती बुझाने के साथ खत्म।';
  }

  @override
  String get wellBeginBodyScan => 'बॉडी स्कैन शुरू करें';

  @override
  String get wellEndWindDown => 'सोने की तैयारी खत्म करें';

  @override
  String get wellStartWindDownNow => 'सोने की तैयारी अभी शुरू करें';

  @override
  String get wellWindDownChecklist => 'सोने की तैयारी की चेकलिस्ट';

  @override
  String get wellHowDidYouSleep => 'आपकी नींद कैसी रही?';

  @override
  String get wellLastNight => 'कल रात';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return '$hours घं $minutes मि';
  }

  @override
  String get wellLoadSleepWeekFailed =>
      'हम आपके हफ़्ते की नींद लोड नहीं कर पाए';

  @override
  String get wellRateFewNights =>
      'कुछ रातों को रेट करें, आपका हफ़्ता यहाँ दिखेगा।';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return 'इस हफ़्ते की नींद, हर रात $low से $high के बीच';
  }

  @override
  String wellSleepAverage(String average) {
    return 'इस हफ़्ते का औसत $average, आपके अपने चेक-इन से।';
  }

  @override
  String get wellSteadyBedtimeFallback => 'सोने का तय समय क्यों मदद करता है';

  @override
  String wellMinRead(int minutes) {
    return '$minutes मिनट में पढ़ें';
  }

  @override
  String get wellPoorSleepTitle => 'अगर खराब नींद बनी रहे';

  @override
  String get wellPoorSleepBody =>
      'जब नींद की परेशानी हफ़्तों तक रहे या आपके दिनों पर असर डाले, तो कोई विशेषज्ञ इसकी वजह समझने में मदद कर सकते हैं। ये अभ्यास दिनचर्या में साथ देते हैं; ये अनिद्रा का इलाज नहीं करते।';

  @override
  String get wellFindHelp => 'मदद खोजें';

  @override
  String get wellWindDownReminder =>
      'बत्ती बुझाने से 20 मिनट पहले एक हल्का रिमाइंडर। यह शांत रहता है और कभी दोहराया नहीं जाता।';

  @override
  String wellStartAt(String time) {
    return '$time पर शुरू';
  }

  @override
  String wellLightsOutAt(String time) {
    return '$time पर बत्ती बंद';
  }

  @override
  String get wellBreatheIn => 'साँस अंदर';

  @override
  String get wellBreatheOut => 'साँस बाहर';

  @override
  String get wellBreatheRest => 'आराम';

  @override
  String get wellPaused => 'रुका हुआ';

  @override
  String get wellSlower => 'धीमा';

  @override
  String get wellFaster => 'तेज़';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return 'आपकी लय: $inhale सेकंड अंदर, $exhale सेकंड बाहर';
  }

  @override
  String get wellYourPace => 'आपकी लय';

  @override
  String get wellResume => 'जारी रखें';

  @override
  String get wellFinish => 'पूरा करें';

  @override
  String get wellLightHeaded =>
      'सिर हल्का लग रहा है? रुकें और सामान्य रूप से साँस लें।';

  @override
  String get wellTryGrounding => 'इसके बजाय ग्राउंडिंग आज़माएँ';

  @override
  String get wellStopAndClose => 'रोकें और बंद करें';

  @override
  String get wellSafetyInfo => 'सुरक्षा की जानकारी';

  @override
  String get wellBreathStopInfo =>
      'साँस को हल्का रखें और कभी न रोकें। अगर चक्कर आए, सिर हल्का लगे, साँस फूले, घबराहट हो या परेशानी बढ़े, तो रुकें और सामान्य रूप से साँस लें।';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return 'जब गिनती “$inCue” पर चले तब साँस अंदर लें, और “$outCue” पर बाहर छोड़ें। आराम लगे तो नाक से।';
  }

  @override
  String get wellBreathHow =>
      'जैसे-जैसे यह बड़ा हो, साँस अंदर लें; जैसे-जैसे छोटा हो, बाहर छोड़ें। आराम लगे तो नाक से साँस लें।';

  @override
  String get wellTranscript => 'लिखित पाठ';

  @override
  String get wellSleepTimer => 'स्लीप टाइमर';

  @override
  String get wellSleepTimerOff => 'बंद · अंत तक चलाएँ';

  @override
  String wellPauseAfter(int minutes) {
    return '$minutes मिनट बाद रोकें';
  }

  @override
  String get wellCloseSession => 'सेशन बंद करें';

  @override
  String get wellCaptionsOn => 'कैप्शन चालू';

  @override
  String get wellCaptionsOff => 'कैप्शन बंद';

  @override
  String get wellClosePlayer => 'प्लेयर बंद करें';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'स्लीप टाइमर, $minutes मिनट',
      one: 'स्लीप टाइमर, 1 मिनट',
    );
    return '$_temp0';
  }

  @override
  String wellPoseOf(int current, int total) {
    return 'आसन $current / $total';
  }

  @override
  String wellStageOf(int current, int total) {
    return 'चरण $current / $total';
  }

  @override
  String wellSeated(String line) {
    return 'बैठकर: $line';
  }

  @override
  String get wellBack10 => '10 सेकंड पीछे';

  @override
  String get wellForward10 => '10 सेकंड आगे';

  @override
  String get wellStandingVersion => 'खड़े होकर';

  @override
  String get wellChairVersion => 'कुर्सी पर';

  @override
  String get wellNextPose => 'अगला आसन';

  @override
  String get wellBackgroundSound => 'बैकग्राउंड साउंड';

  @override
  String get wellBackgroundSoundOn => 'बैकग्राउंड साउंड चालू';

  @override
  String get wellBackgroundSoundOff => 'बैकग्राउंड साउंड बंद';

  @override
  String wellPlaybackSpeed(String speed) {
    return 'चलाने की रफ़्तार $speed';
  }

  @override
  String get wellSafetyWhenStop => 'सुरक्षा: कब रुकें';

  @override
  String get wellPainDizziness => 'दर्द, चक्कर या बेचैनी?';

  @override
  String get wellStopAnyTime => 'कभी भी रुकें';

  @override
  String get wellHideTranscript => 'लिखित पाठ छिपाएँ';

  @override
  String wellVideoSemantic(String title) {
    return '$title वीडियो';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return '$title वीडियो, कुर्सी वाला रूप';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time, $title. $line';
  }

  @override
  String get wellRestWell => 'अच्छे से आराम करें';

  @override
  String get wellNicelyDone => 'बहुत बढ़िया';

  @override
  String get wellAnyPracticeCounts => 'हर अभ्यास मायने रखता है।';

  @override
  String get wellEverythingToday => 'आज के लिए बस इतना ही।';

  @override
  String wellProgressToday(String done, String total) {
    return 'आज के लिए $total में से $done।';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'शून्य',
      '1': 'एक',
      '2': 'दो',
      '3': 'तीन',
      '4': 'चार',
      '5': 'पाँच',
      '6': 'छह',
      '7': 'सात',
      '8': 'आठ',
      'other': '$n',
    });
    return '$_temp0';
  }

  @override
  String wellDoneBody(String title, int minutes, String progress) {
    return '$title · $minutes मिनट। $progress';
  }

  @override
  String wellDoneBodyQuiet(String title, int minutes, String progress) {
    return '$title · $minutes मिनट। $progress आज रात और कुछ नहीं करना है।';
  }

  @override
  String get wellStoppingFine => 'रुकना हमेशा ठीक है';

  @override
  String wellPractisedFor(int minutes) {
    return 'आपने $minutes मिनट अभ्यास किया। अगर आप चाहें, तो यह भी गिना जाता है।';
  }

  @override
  String get wellListeningIsPractice =>
      'अपनी ज़रूरत को सुनना भी अभ्यास का हिस्सा है।';

  @override
  String get wellCountItToday => 'इसे आज के लिए गिनें';

  @override
  String get wellBackToToday => 'आज पर लौटें';

  @override
  String get wellTalkWithCompanion => 'इस बारे में साथी से बात करें';

  @override
  String get wellFeedbackPrompt =>
      'आपका जवाब तय करता है कि हम आगे क्या सुझाएँ।';

  @override
  String get wellFeedbackHelpfulReply => 'धन्यवाद। हम ऐसे और सुझाव देंगे।';

  @override
  String get wellFeedbackNotHelpfulReply =>
      'बताने के लिए धन्यवाद। हम इसे कम सुझाएँगे और कुछ अलग आज़माएँगे।';

  @override
  String get wellFeedbackUncomfortableReply =>
      'हमें बताने के लिए धन्यवाद। हम इसे सुझाना बंद कर देंगे। आपको कभी भी असहजता सहते हुए आगे बढ़ने की ज़रूरत नहीं है।';

  @override
  String get wellGentlerOption => 'एक हल्का विकल्प';

  @override
  String get wellHowDidThatFeel => 'यह कैसा लगा?';

  @override
  String get wellFeedbackNotSaved =>
      'आपका जवाब सेव नहीं हुआ। थोड़ी देर में फिर कोशिश करें।';

  @override
  String get wellWorseReply =>
      'हमें खेद है कि इससे चीज़ें और मुश्किल हुईं। हम इसे फिर नहीं सुझाएँगे। अगर यह एहसास बना रहे, तो किसी से बात करना मदद कर सकता है।';

  @override
  String get wellTalkItThrough => 'बात करके देखें';

  @override
  String get wellTalkItThroughSub => 'AI साथी · डॉक्टर या थेरेपिस्ट नहीं';

  @override
  String get wellFindProfessional => 'विशेषज्ञ खोजें';

  @override
  String get wellFindProfessionalSub =>
      'इस हफ़्ते समय वाले काउंसलर और साइकोलॉजिस्ट';

  @override
  String get wellNeedHelpNow => 'अभी मदद चाहिए?';

  @override
  String get wellNeedHelpNowSub => 'मुफ़्त, तुरंत सहायता, कभी भी';

  @override
  String get wellMettafyDisclaimer =>
      'Mettafy मन की सेहत में साथ देता है। यह निदान या इलाज नहीं करता।';

  @override
  String get wellFeelNow => 'अब आप कैसा महसूस कर रहे हैं?';

  @override
  String wellFeelBefore(String mood) {
    return 'पहले आपने बताया था: $mood।';
  }

  @override
  String wellFeelUp(String before, String after) {
    return '$before से $after तक।';
  }

  @override
  String get wellFeelUpBody =>
      'कुछ मिनटों ने आज फ़र्क डाला। यह आपकी अपनी कमाई है।';

  @override
  String get wellFeelSame =>
      'आप स्थिर रहे। समय निकालना मायने रखता है, एहसास जो भी हो।';

  @override
  String get wellFeelLow =>
      'सच बताने के लिए शुक्रिया। कुछ दिन भारी होते हैं, और यह बोझ आपको अकेले नहीं उठाना है।';

  @override
  String get wellFeelThanks =>
      'शुक्रिया। इससे Mettafy को समझ आता है कि आपके लिए क्या काम करता है।';

  @override
  String get wellNewStar => 'आपके आसमान में एक नया सितारा';
}
