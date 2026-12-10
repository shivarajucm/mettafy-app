// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class L10nTe extends L10n {
  L10nTe([String locale = 'te']) : super(locale);

  @override
  String get accountRestoreTitle => 'మీ ఖాతాను పునరుద్ధరించాలా?';

  @override
  String get accountRestoreBody =>
      'ఈ ఖాతా తొలగించబడింది. ఇందులోని ప్రతిదీ సురక్షితంగా ఉంచబడింది, మీరు వదిలిన విధంగానే ఇప్పుడు తిరిగి రావచ్చు.';

  @override
  String get accountRestoreAction => 'నా ఖాతాను పునరుద్ధరించండి';

  @override
  String get accountRestoreNotNow => 'ఇప్పుడు కాదు';

  @override
  String get accountRestoreDeclined =>
      'మీ ఖాతా తొలగించబడిన స్థితిలోనే ఉంటుంది. దాన్ని శాశ్వతంగా తొలగించడానికి మమ్మల్ని సంప్రదించండి.';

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
  String get assessScaleOftenNotAtAll => 'అస్సలు లేదు';

  @override
  String get assessScaleOftenRarely => 'అరుదుగా';

  @override
  String get assessScaleOftenSometimes => 'కొన్నిసార్లు';

  @override
  String get assessScaleOftenOften => 'తరచుగా';

  @override
  String get assessScaleOftenMostOfTheTime => 'ఎక్కువ సమయం';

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
      'చాలా రోజులు ఎలా గడుస్తాయో మూడ్ నిర్ణయిస్తుంది. మంచి క్షణాలు, కష్టమైన క్షణాలు రెండింటి గురించీ కలిపి అడగడం వల్ల, ఏ ఒక్కటి అడిగినా కంటే సరైన చిత్రం దొరుకుతుంది.';

  @override
  String get assessWbWhySleep =>
      'నిద్ర మీ శక్తి, మూడ్, ఏకాగ్రతపై ప్రభావం చూపుతుంది. మీకు సరిపోయే విశ్రాంతి కార్యకలాపాలను సూచించడానికి మీ సమాధానాలు మాకు సహాయపడతాయి.';

  @override
  String get assessWbWhyStress =>
      'తగ్గని ఒత్తిడి సాధారణంగా నిద్రలో, మూడ్‌లో కనిపిస్తుంది. అది పెరుగుతోందో లేదో చూడటానికి ఇది మాకు సహాయపడుతుంది.';

  @override
  String get assessWbWhyConnection =>
      'ఇతరులతో అనుబంధం ఉందని అనిపించడం మానసిక శ్రేయస్సును కాపాడే బలమైన అంశాల్లో ఒకటి.';

  @override
  String get assessInsWellbeingTitle => 'శ్రేయస్సు చెక్';

  @override
  String get assessStemTwoWeeks => 'గత రెండు వారాలలో';

  @override
  String get assessInsWellbeingSummary =>
      'రోజువారీ జీవితంలోని నాలుగు అంశాలను విస్తృతంగా చూస్తుంది: మూడ్, నిద్ర, ఒత్తిడి, అనుబంధం. ఏ అంశాలు బాగున్నాయో, వేటిపై కొంత శ్రద్ధ అవసరమో చూపించి, ప్రతిదానికీ సూచనలు ఇస్తుంది.';

  @override
  String get assessInsWellbeingConcern => 'ఒకటి లేదా అంతకంటే ఎక్కువ అంశాలు';

  @override
  String get assessInsWellbeingWhy =>
      'ఈ చెక్ రోజువారీ అంశాలన్నింటినీ చూస్తుంది, కాబట్టి మీ ప్లాన్ ఇప్పుడు మీకు అత్యంత ముఖ్యమైన వాటిపై దృష్టి పెట్టగలదు.';

  @override
  String get assessWbQ1 => 'మీరు ఎంత తరచుగా ఉల్లాసంగా, మంచి మూడ్‌లో ఉన్నారు?';

  @override
  String get assessWbQ2 =>
      'మీరు ఎంత తరచుగా దిగులుగా, నిరుత్సాహంగా లేదా డల్‌గా అనిపించారు?';

  @override
  String get assessWbQ3 =>
      'మీకు సాధారణంగా ఇష్టమైన పనులను ఎంత తరచుగా ఆనందించారు?';

  @override
  String get assessWbQ4 =>
      'రాబోయే రోజుల గురించి ఎంత తరచుగా ఆశాజనకంగా అనిపించింది?';

  @override
  String get assessWbQ5 =>
      'ఎంత తరచుగా విశ్రాంతిగా, సేదతీరినట్లుగా నిద్రలేచారు?';

  @override
  String get assessWbQ6 =>
      'నిద్ర పట్టడం లేదా నిద్రలో ఉండటం ఎంత తరచుగా కష్టమైంది?';

  @override
  String get assessWbQ7 =>
      'పగటిపూట ఎంత తరచుగా నిద్రమత్తుగా లేదా అలసిపోయినట్లు అనిపించింది?';

  @override
  String get assessWbQ8 => 'ఎంత తరచుగా దాదాపు ఒకే సమయానికి నిద్రపోయారు?';

  @override
  String get assessWbQ9 =>
      'ఎంత తరచుగా ఆందోళనగా లేదా మనసు ప్రశాంతపడనట్లు అనిపించింది?';

  @override
  String get assessWbQ10 =>
      'ఆ రోజు మీ నుండి కోరిన వాటిని ఎంత తరచుగా చక్కబెట్టగలనని అనిపించింది?';

  @override
  String get assessWbQ11 =>
      'ఎంత తరచుగా చిరాకుగా లేదా త్వరగా కోపం వచ్చేలా అనిపించింది?';

  @override
  String get assessWbQ12 => 'మీ కోసమే అనిపించే సమయం ఎంత తరచుగా దొరికింది?';

  @override
  String get assessWbQ13 =>
      'మీ చుట్టూ ఉన్నవారికి ఎంత తరచుగా దగ్గరగా అనిపించింది?';

  @override
  String get assessWbQ14 =>
      'ఎంత తరచుగా ఒంటరిగా లేదా దూరం పెట్టబడినట్లు అనిపించింది?';

  @override
  String get assessWbQ15 =>
      'అవసరమైనప్పుడు మాట్లాడటానికి ఎవరైనా ఎంత తరచుగా ఉన్నారు?';

  @override
  String get assessWbQ16 =>
      'మామూలు కంటే ఎక్కువగా ఎవరితోనూ కలవకుండా ఉండాలని ఎంత తరచుగా అనిపించింది?';

  @override
  String get assessInsPhq9Title => 'మూడ్ చెక్';

  @override
  String get assessInsPhq9Summary =>
      'దిగులుగా ఉండటం, అలసట, ఆసక్తి తగ్గడం మీకు ఎంత తరచుగా అడ్డుగా నిలిచాయో చూస్తుంది. వివరణతో పాటు ఒక పరిధిని, తర్వాత ఏం చేయవచ్చో సూచనలను ఇస్తుంది.';

  @override
  String get assessInsPhq9Concern => 'దిగులుగా ఉండటం';

  @override
  String get assessInsPhq9Why =>
      'ఈ ప్రశ్నలు విస్తృతంగా ఉపయోగించే మూడ్ స్క్రీనింగ్‌లో భాగం. దిగులు మీ రోజువారీ జీవితంపై ఎంత ప్రభావం చూపుతోందో ఇవి కలిసి చూపిస్తాయి.';

  @override
  String get assessInsPhq9Topic1 => 'పనులు చేయడంలో ఆసక్తి లేదా ఆనందం';

  @override
  String get assessInsPhq9Topic2 => 'దిగులుగా లేదా ఆశ లేనట్లు అనిపించడం';

  @override
  String get assessInsPhq9Topic3 => 'నిద్ర: చాలా తక్కువ లేదా చాలా ఎక్కువ';

  @override
  String get assessInsPhq9Topic4 => 'అలసట లేదా శక్తి తక్కువగా ఉండటం';

  @override
  String get assessInsPhq9Topic5 => 'ఆకలి: చాలా తక్కువ లేదా చాలా ఎక్కువ';

  @override
  String get assessInsPhq9Topic6 => 'మీ గురించి మీకు ఎలా అనిపిస్తోంది';

  @override
  String get assessInsPhq9Topic7 => 'రోజువారీ విషయాలపై ఏకాగ్రత';

  @override
  String get assessInsPhq9Topic8 =>
      'మరింత నెమ్మదిగా కదలడం లేదా మాట్లాడటం, లేదా అశాంతిగా అనిపించడం';

  @override
  String get assessInsPhq9Topic9 =>
      'ఇక్కడ లేకపోతేనే మేలు అనే ఆలోచనలు, లేదా మిమ్మల్ని మీరు హాని చేసుకోవాలనే ఆలోచనలు';

  @override
  String get assessInsGad7Title => 'ఆందోళన చెక్';

  @override
  String get assessInsGad7Summary =>
      'దిగులు, భయం, ఆందోళనగా ఉండటం మీకు ఎంత తరచుగా అడ్డుగా నిలిచాయో చూస్తుంది. వివరణతో పాటు ఒక పరిధిని, తర్వాత ఏం చేయవచ్చో సూచనలను ఇస్తుంది.';

  @override
  String get assessInsGad7Concern => 'దిగులు, భయం';

  @override
  String get assessInsGad7Why =>
      'ఈ ప్రశ్నలు విస్తృతంగా ఉపయోగించే ఆందోళన స్క్రీనింగ్‌లో భాగం. దిగులు మీ రోజువారీ జీవితంపై ఎంత ప్రభావం చూపుతోందో ఇవి చూపిస్తాయి.';

  @override
  String get assessInsGad7Topic1 => 'భయంగా లేదా ఆందోళనగా అనిపించడం';

  @override
  String get assessInsGad7Topic2 =>
      'దిగులు పడటాన్ని ఆపగలగడం లేదా నియంత్రించగలగడం';

  @override
  String get assessInsGad7Topic3 => 'రకరకాల విషయాల గురించి దిగులు పడటం';

  @override
  String get assessInsGad7Topic4 => 'విశ్రాంతి తీసుకోవడంలో ఇబ్బంది';

  @override
  String get assessInsGad7Topic5 => 'కుదురుగా కూర్చోలేనంత అశాంతిగా అనిపించడం';

  @override
  String get assessInsGad7Topic6 => 'సులభంగా విసుగు లేదా చిరాకు రావడం';

  @override
  String get assessInsGad7Topic7 => 'ఏదో భయంకరమైనది జరగబోతోందని అనిపించడం';

  @override
  String get assessInsPss10Title => 'ఒత్తిడి చెక్';

  @override
  String get assessStemLastMonth => 'గత నెలలో';

  @override
  String get assessInsPss10Summary =>
      'ఈ మధ్య జీవితం ఎంత అనూహ్యంగా, అదుపులో లేనట్లుగా, భారంగా అనిపించిందో చూస్తుంది. ఇది మీరు అనుభవిస్తున్న ఒత్తిడిని కొలుస్తుంది, ఏ అనారోగ్యాన్నీ కాదు.';

  @override
  String get assessInsPss10Concern => 'ఒత్తిడి';

  @override
  String get assessInsPss10Why =>
      'ఈ ప్రశ్నలు జీవితం మీకు ఎంత ఒత్తిడిగా అనిపించిందో కొలుస్తాయి. ఇది మీ జీవితంలో ఎంత జరుగుతోందో అనే దానికి భిన్నం.';

  @override
  String get assessInsPss10Topic1 => 'అనుకోని దాని వల్ల కలత చెందడం';

  @override
  String get assessInsPss10Topic2 =>
      'ముఖ్యమైన విషయాలను నియంత్రించలేనట్లు అనిపించడం';

  @override
  String get assessInsPss10Topic3 => 'భయంగా, ఒత్తిడిగా అనిపించడం';

  @override
  String get assessInsPss10Topic4 =>
      'వ్యక్తిగత సమస్యలను ఎదుర్కోగలనని ధైర్యంగా అనిపించడం';

  @override
  String get assessInsPss10Topic5 =>
      'విషయాలు మీకు అనుకూలంగా జరుగుతున్నట్లు అనిపించడం';

  @override
  String get assessInsPss10Topic6 => 'అన్నింటినీ తట్టుకోలేనట్లు అనిపించడం';

  @override
  String get assessInsPss10Topic7 => 'చిరాకులను నియంత్రించగలగడం';

  @override
  String get assessInsPss10Topic8 => 'అన్నీ మీ అదుపులో ఉన్నట్లు అనిపించడం';

  @override
  String get assessInsPss10Topic9 => 'మీ అదుపులో లేని విషయాల వల్ల కోపం రావడం';

  @override
  String get assessInsPss10Topic10 => 'సమస్యలు భరించలేనంతగా పేరుకుపోవడం';

  @override
  String get assessInsIsiTitle => 'నిద్ర చెక్';

  @override
  String get assessInsIsiSummary =>
      'నిద్ర పట్టడం, నిద్రలో ఉండటం, త్వరగా మెలకువ రావడం, నిద్ర మీ రోజులపై ఎలా ప్రభావం చూపుతుందో చూస్తుంది. ఒక పరిధిని, మంచి రాత్రుల కోసం సూచనలను ఇస్తుంది.';

  @override
  String get assessInsIsiConcern => 'నిద్ర సమస్యలు';

  @override
  String get assessInsIsiWhy =>
      'ఈ ప్రశ్నలు విస్తృతంగా ఉపయోగించే నిద్ర స్క్రీనింగ్‌లో భాగం. నిద్ర మీ రోజులపై ఎంత ప్రభావం చూపుతోందో ఇవి చూపిస్తాయి.';

  @override
  String get assessInsIsiTopic1 => 'నిద్ర పట్టడంలో ఇబ్బంది';

  @override
  String get assessInsIsiTopic2 => 'నిద్రలో ఉండటంలో ఇబ్బంది';

  @override
  String get assessInsIsiTopic3 => 'చాలా త్వరగా మెలకువ రావడం';

  @override
  String get assessInsIsiTopic4 => 'ప్రస్తుత నిద్రతో సంతృప్తి';

  @override
  String get assessInsIsiTopic5 => 'నిద్ర సమస్యలు ఇతరులకు ఎంతగా కనిపిస్తాయి';

  @override
  String get assessInsIsiTopic6 => 'మీ నిద్ర గురించి దిగులు లేదా బాధ';

  @override
  String get assessInsIsiTopic7 =>
      'నిద్ర మీ రోజువారీ పనులపై ఎలా ప్రభావం చూపుతుంది';

  @override
  String get assessInsBrsTitle => 'తిరిగి కోలుకునే శక్తి చెక్';

  @override
  String get assessStemInGeneral => 'సాధారణంగా మీ గురించి ఆలోచిస్తే';

  @override
  String get assessInsBrsSummary =>
      'కష్ట సమయాల తర్వాత మీరు సాధారణంగా ఎలా తిరిగి కోలుకుంటారో చూస్తుంది. ఇది బలహీనతను కాదు, మీరు పెంచుకోగల ఒక బలాన్ని వివరిస్తుంది.';

  @override
  String get assessInsBrsConcern => 'కష్ట సమయాల నుండి తిరిగి కోలుకోవడం';

  @override
  String get assessInsBrsWhy =>
      'ఎదురుదెబ్బల నుండి మీరు సాధారణంగా ఎలా కోలుకుంటారో తెలిస్తే, ఇప్పటికే పని చేస్తున్న వాటిపై ఆధారపడే అభ్యాసాలను సూచించగలం.';

  @override
  String get assessInsBrsTopic1 => 'కష్ట సమయాల తర్వాత త్వరగా కోలుకోవడం';

  @override
  String get assessInsBrsTopic2 =>
      'ఒత్తిడితో కూడిన సంఘటనలను దాటడం కష్టంగా ఉండటం';

  @override
  String get assessInsBrsTopic3 => 'ఒత్తిడితో కూడిన సంఘటన నుండి కోలుకోవడం';

  @override
  String get assessInsBrsTopic4 =>
      'ఏదైనా చెడు జరిగినప్పుడు మళ్లీ మామూలు స్థితికి రావడం కష్టంగా ఉండటం';

  @override
  String get assessInsBrsTopic5 => 'కష్ట సమయాలను దాటి రావడం';

  @override
  String get assessInsBrsTopic6 =>
      'ఎదురుదెబ్బల నుండి కోలుకోవడానికి చాలా సమయం పట్టడం';

  @override
  String get assessInsUcla3Title => 'ఒంటరితనం చెక్';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary =>
      'ఇతరులతో అనుబంధం గురించి మూడు చిన్న ప్రశ్నలు. ఒంటరితనం చాలా సాధారణం, అది మారవచ్చు కూడా.';

  @override
  String get assessInsUcla3Concern => 'అనుబంధం లేనట్లు అనిపించడం';

  @override
  String get assessInsUcla3Why =>
      'అనుబంధం లేనట్లు అనిపించడం నిద్ర, మూడ్, ఒత్తిడిపై ప్రభావం చూపుతుంది. దీనిపై శ్రద్ధ అవసరమో కాదో తెలుసుకోవడానికి మూడు ప్రశ్నలు చాలు.';

  @override
  String get assessInsUcla3Topic1 => 'తోడు లేకపోవడం';

  @override
  String get assessInsUcla3Topic2 => 'దూరం పెట్టబడినట్లు అనిపించడం';

  @override
  String get assessInsUcla3Topic3 => 'ఇతరుల నుండి వేరుపడినట్లు అనిపించడం';

  @override
  String get assessInsWho5Title => 'శ్రేయస్సు సూచిక';

  @override
  String get assessInsWho5ShortTitle => 'శ్రేయస్సు సూచిక';

  @override
  String get assessInsWho5Summary =>
      'సానుకూల శ్రేయస్సు గురించి ఐదు చిన్న ప్రశ్నలు: మూడ్, ప్రశాంతత, శక్తి, విశ్రాంతి, ఆసక్తి. సమాధానాలు ఎక్కువగా ఉంటే శ్రేయస్సు మెరుగ్గా ఉన్నట్లు.';

  @override
  String get assessInsWho5Concern => 'శ్రేయస్సు తక్కువగా ఉండటం';

  @override
  String get assessInsWho5Why =>
      'ఇది సానుకూల శ్రేయస్సును కొలిచే, విస్తృతంగా ఉపయోగించే ఒక చిన్న కొలమానం.';

  @override
  String get assessInsWho5Topic1 => 'ఉల్లాసంగా, మంచి మూడ్‌లో ఉండటం';

  @override
  String get assessInsWho5Topic2 => 'ప్రశాంతంగా, రిలాక్స్‌గా అనిపించడం';

  @override
  String get assessInsWho5Topic3 => 'చురుకుగా, ఉత్సాహంగా అనిపించడం';

  @override
  String get assessInsWho5Topic4 => 'తాజాగా, విశ్రాంతిగా నిద్రలేవడం';

  @override
  String get assessInsWho5Topic5 =>
      'మీకు ఆసక్తి కలిగించే విషయాలతో నిండిన రోజువారీ జీవితం';

  @override
  String get assessInsAsrsTitle => 'ఏకాగ్రత చెక్';

  @override
  String get assessInsAsrsSummary =>
      'రోజువారీ జీవితంలో ఏకాగ్రత, అశాంతిని చూస్తుంది.';

  @override
  String get assessInsAsrsConcern => 'ఏకాగ్రత';

  @override
  String get assessInsPcptsd5Title => 'బాధాకర అనుభవానికి సంబంధించిన చెక్';

  @override
  String get assessInsPcptsd5Summary =>
      'గతంలో జరిగిన కష్టమైన అనుభవం ఇప్పటికీ మీపై ఎలా ప్రభావం చూపుతుండవచ్చో చూస్తుంది.';

  @override
  String get assessInsPcptsd5Concern => 'ఒక కష్టమైన అనుభవం';

  @override
  String get assessInsMdqTitle => 'మూడ్ మార్పుల చెక్';

  @override
  String get assessInsMdqSummary =>
      'అసాధారణంగా ఎక్కువ శక్తి లేదా మూడ్ ఉన్న కాలాలను చూస్తుంది.';

  @override
  String get assessInsMdqConcern => 'మూడ్ మార్పులు';

  @override
  String get assessAreaWellbeing => 'శ్రేయస్సు';

  @override
  String get assessAreaMood => 'మూడ్';

  @override
  String get assessAreaAnxiety => 'ఆందోళన';

  @override
  String get assessAreaStress => 'ఒత్తిడి';

  @override
  String get assessAreaSleep => 'నిద్ర';

  @override
  String get assessAreaResilience => 'కోలుకునే శక్తి';

  @override
  String get assessAreaLoneliness => 'ఒంటరితనం';

  @override
  String get assessAreaFocused => 'ప్రత్యేక';

  @override
  String get assessDomainMood => 'మూడ్';

  @override
  String get assessDomainSleep => 'నిద్ర';

  @override
  String get assessDomainStress => 'ఒత్తిడి';

  @override
  String get assessDomainConnection => 'అనుబంధం';

  @override
  String get assessTimeframeTwoWeeks => 'గత రెండు వారాలు';

  @override
  String get assessTimeframeMonth => 'గత నెల';

  @override
  String get assessTimeframeSixMonths => 'గత ఆరు నెలలు';

  @override
  String get assessTimeframeGeneral => 'సాధారణంగా';

  @override
  String get assessTimeframeEver => 'ఎప్పుడైనా';

  @override
  String get assessBandTypical => 'సాధారణం';

  @override
  String get assessBandSomewhatElevated => 'కొంచెం ఎక్కువ';

  @override
  String get assessBandElevated => 'ఎక్కువ';

  @override
  String get assessBandTypicalLower => 'సాధారణం';

  @override
  String get assessBandSomewhatElevatedLower => 'కొంచెం ఎక్కువ';

  @override
  String get assessBandElevatedLower => 'ఎక్కువ';

  @override
  String assessBandSentence(String band) {
    return 'మీ ఫలితం పరిధిలోని $band భాగంలో ఉంది';
  }

  @override
  String get assessWhenTwoWeeks => 'గత రెండు వారాల';

  @override
  String get assessWhenMonth => 'గత నెల';

  @override
  String get assessWhenGeneral => 'సాధారణ సమయాల';

  @override
  String assessNotDiagnosisNote(String when) {
    return 'ఇది స్క్రీనింగ్ ఫలితం, నిర్ధారణ (డయాగ్నోసిస్) కాదు. ఇది $whenలో మీ పరిస్థితి గురించి మీరు ఇచ్చిన సమాధానాలను చూపిస్తుంది, ఇది మారవచ్చు.';
  }

  @override
  String get assessStepTalkTitle => 'దీని గురించి మాట్లాడండి';

  @override
  String get assessStepTalkDetail => 'మీ AI తోడుతో, ఇప్పుడే';

  @override
  String get assessStepProTitle => 'నిపుణులతో మాట్లాడటం గురించి ఆలోచించండి';

  @override
  String get assessStepProDetail => 'ఈ వారం ఎవరికి సమయం ఉందో చూడండి';

  @override
  String get assessStepRemindTitle => 'రెండు వారాల్లో మళ్లీ చెక్ చేయండి';

  @override
  String get assessStepRemindDetail =>
      'మేము ఒక్కసారి, నెమ్మదిగా గుర్తు చేస్తాం';

  @override
  String get assessStepGentlerTitle => 'ఈ వారం సున్నితమైన దినచర్య';

  @override
  String get assessStepGentlerDetail =>
      'తక్కువ శక్తి ఉన్న రోజుల కోసం ఎంచుకున్న చిన్న సెషన్‌లు';

  @override
  String get assessStepRoutineTitle => 'మీ దినచర్యను కొనసాగించండి';

  @override
  String get assessStepRoutineReady => 'ఈ రోజు మీ ప్లాన్ సిద్ధంగా ఉంది';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return 'ఈ రోజు: $totalలో $done పూర్తయ్యాయి';
  }

  @override
  String get assessIncompleteHeadline => 'ఈ చెక్ ఇంకా పూర్తి కాలేదు';

  @override
  String assessIncompleteBody(int answered, int total) {
    return 'మీరు $total ప్రశ్నల్లో $answeredకి సమాధానం ఇచ్చారు. అసంపూర్తి సమాధానాల నుండి మేము ఫలితం చూపించం, ఎందుకంటే అది తప్పుదారి పట్టించవచ్చు.';
  }

  @override
  String get assessIncompleteNextLabel => 'మీ ఎంపికలు';

  @override
  String assessResumeFromQuestion(int number) {
    return '$numberవ ప్రశ్న నుండి కొనసాగించండి';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'సుమారు $count నిమిషాలు మిగిలి ఉన్నాయి',
      one: 'సుమారు ఒక నిమిషం మిగిలి ఉంది',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => 'మళ్లీ ప్రారంభించండి';

  @override
  String get assessStartAgainFresh => 'మొదటి ప్రశ్న నుండి ప్రారంభించండి';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'సేవ్ చేసిన మీ $count సమాధానాలు తొలగిపోతాయి',
      one: 'సేవ్ చేసిన మీ ఒక్క సమాధానం తొలగిపోతుంది',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline => 'మీ సమాధానాలు సాధారణ పరిధిలో ఉన్నాయి';

  @override
  String get assessTypicalBody =>
      'ఈ చెక్ చేసే చాలా మందితో పోలిస్తే, మీ సమాధానాలు ప్రస్తుతం ప్రత్యేకమైన సమస్య ఏదీ సూచించడం లేదు. పరిస్థితులు మారితే, ఎప్పుడైనా మళ్లీ చేయవచ్చు.';

  @override
  String get assessNextKeepGoing => 'ఇలాగే కొనసాగించండి';

  @override
  String get assessMildHeadline => 'మీ సమాధానాలు కొంచెం ఎక్కువ పరిధిలో ఉన్నాయి';

  @override
  String assessMildBody(String concern, String when) {
    return 'కొన్ని సమాధానాలను బట్టి, $whenలో అప్పుడప్పుడు $concern అనేది మీకు అడ్డుగా నిలిచినట్లు అనిపిస్తోంది. దీనిపై ఓ కన్నేసి ఉంచడం మంచిది, చిన్న మార్పులు తరచుగా సహాయపడతాయి. ఎందుకు అనేది స్క్రీనింగ్ చెప్పలేదు.';
  }

  @override
  String get assessNextWhatYouCanDo => 'తర్వాత మీరు ఏం చేయవచ్చు';

  @override
  String get assessElevatedHeadline => 'మీ సమాధానాలు ఎక్కువ పరిధిలో ఉన్నాయి';

  @override
  String assessElevatedBody(String concern, String when) {
    return 'చాలా సమాధానాలను బట్టి, $whenలో $concern అనేది మీకు అడ్డుగా నిలిచినట్లు అనిపిస్తోంది. దీనిపై శ్రద్ధ పెట్టడం మంచిది, ఇది చాలా మందికి జరిగేదే. ఎందుకు అనేది స్క్రీనింగ్ చెప్పలేదు.';
  }

  @override
  String get assessReviewHeadline => 'నిపుణుల సమీక్ష సిఫార్సు చేయబడింది';

  @override
  String get assessReviewBody =>
      'అర్హత ఉన్న నిపుణులతో త్వరలో మాట్లాడటం సహాయపడుతుందని మీ కొన్ని సమాధానాలు సూచిస్తున్నాయి. ఇది నిర్ధారణ (డయాగ్నోసిస్) కాదు. సహాయం చేయడంలో శిక్షణ పొందిన వారితో సరిగ్గా మాట్లాడమని ఇది ఒక సూచన మాత్రమే.';

  @override
  String get assessNextMeantime => 'ఈలోగా';

  @override
  String get assessStepBreathingResetTitle => 'మూడు నిమిషాల శ్వాస రీసెట్';

  @override
  String get assessStepBreathingResetDetail => 'ఇప్పటి కోసం';

  @override
  String get assessStepSleepTitle => 'నిద్రకు సహాయం';

  @override
  String get assessStepSleepDetail =>
      'విశ్రాంతి ఆడియో, సున్నితమైన నిద్ర దినచర్యలు';

  @override
  String get assessStepStressTitle => 'ఒత్తిడి కోసం శ్వాస';

  @override
  String get assessStepStressDetail =>
      'మనసు ప్రశాంతపడటానికి సహాయపడే చిన్న అభ్యాసాలు';

  @override
  String get assessStepTakeMoodCheck => 'మూడ్ చెక్ చేయండి';

  @override
  String get assessStepTakeSleepCheck => 'నిద్ర చెక్ చేయండి';

  @override
  String get assessStepTakeStressCheck => 'ఒత్తిడి చెక్ చేయండి';

  @override
  String get assessStepTakeLonelinessCheck => 'ఒంటరితనం చెక్ చేయండి';

  @override
  String assessStepTakeCheckWhy(String area) {
    return '$area ప్రత్యేకంగా కనిపించినందున సూచించబడింది';
  }

  @override
  String get assessAreasReviewBody =>
      'ఒకేసారి చాలా అంశాలు ప్రత్యేకంగా కనిపిస్తున్నాయి. వీటిని అర్థం చేసుకోవడంలో అర్హత ఉన్న నిపుణులు మీకు సహాయపడగలరు. ఇది నిర్ధారణ (డయాగ్నోసిస్) కాదు. సహాయం చేయడంలో శిక్షణ పొందిన వారితో సరిగ్గా మాట్లాడమని ఇది ఒక సూచన మాత్రమే.';

  @override
  String get assessAreasTypicalBody =>
      'మూడ్, నిద్ర, ఒత్తిడి, అనుబంధం — వీటన్నింటిలో మీ సమాధానాలు ప్రస్తుతం ప్రత్యేకమైన సమస్య ఏదీ సూచించడం లేదు. పరిస్థితులు మారితే, ఎప్పుడైనా మళ్లీ చేయవచ్చు.';

  @override
  String get assessAreasOneHeadline => 'చాలా అంశాలు సాధారణ పరిధిలో ఉన్నాయి';

  @override
  String assessAreasOneBody(String area) {
    return 'కొంత శ్రద్ధ అవసరమైన అంశంగా $area ప్రత్యేకంగా కనిపిస్తోంది. ఎందుకు అనేది స్క్రీనింగ్ చెప్పలేదు, ఇలాంటివి తరచుగా మారుతుంటాయి.';
  }

  @override
  String get assessAreasSomeHeadline =>
      'కొన్ని అంశాలపై కొంత శ్రద్ధ అవసరం కావచ్చు';

  @override
  String assessAreasSomeBody(String areas) {
    return '$areas ప్రత్యేకంగా కనిపిస్తున్నాయి. ఇది సాధారణమే, ఒకదానిలో చిన్న మార్పులు తరచుగా మిగతావాటికీ సహాయపడతాయి. ఎందుకు అనేది స్క్రీనింగ్ చెప్పలేదు.';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first, $last';
  }

  @override
  String get assessListSeparator => ', ';

  @override
  String get assessBadgeCompleted => 'పూర్తయింది';

  @override
  String get assessBadgeIncomplete => 'అసంపూర్తి';

  @override
  String get assessBadgeReview => 'సమీక్ష సూచించబడింది';

  @override
  String get assessErrorOffline =>
      'మీరు ఆఫ్‌లైన్‌లో ఉన్నారు లేదా సర్వర్ అందుబాటులో లేదు.';

  @override
  String get assessErrorNoSession => 'ఈ చెక్ ఇప్పుడు కొనసాగడం లేదు.';

  @override
  String get assessToday => 'ఈ రోజు';

  @override
  String get assessYesterday => 'నిన్న';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రోజుల క్రితం',
      one: '$count రోజు క్రితం',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count వారాల క్రితం',
      one: '$count వారం క్రితం',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count నెలల క్రితం',
      one: '$count నెల క్రితం',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ప్రశ్నలు',
      one: '$count ప్రశ్న',
    );
    return '$_temp0 · $minutes నిమి';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ప్రశ్నలు',
      one: '$count ప్రశ్న',
    );
    return '$_temp0 · సుమారు $minutes నిమి';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ప్రశ్నలు',
      one: '$count ప్రశ్న',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => 'కొనసాగుతోంది';

  @override
  String get assessStatusNotStarted => 'ప్రారంభించలేదు';

  @override
  String get assessNotDiagnosisShort => 'స్క్రీనింగ్ ఫలితం, నిర్ధారణ కాదు.';

  @override
  String get assessOfflineTitle => 'మీరు ఆఫ్‌లైన్‌లో ఉన్నారు';

  @override
  String get assessOfflineBody =>
      'మీ సమాధానాలు ఈ డివైస్‌లో సేవ్ అయ్యాయి, మీరు మళ్లీ ఆన్‌లైన్‌కు వచ్చినప్పుడు సింక్ అవుతాయి.';

  @override
  String get assessRetry => 'మళ్లీ ప్రయత్నించండి';

  @override
  String assessAnsweredOf(int done, int total) {
    return '$totalలో $done సమాధానమిచ్చారు';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return '$totalలో $done సమాధానమిచ్చారు · మీ సమాధానాలు 7 రోజులు సేవ్ అయి ఉంటాయి';
  }

  @override
  String get assessResume => 'కొనసాగించండి';

  @override
  String assessResumeCheck(String check) {
    return '$check కొనసాగించండి';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return 'సూచించబడింది: $check. $reason';
  }

  @override
  String get assessSuggestedNext => 'తర్వాత సూచించబడింది';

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
      'ఏకాగ్రత, బాధాకర అనుభవానికి సంబంధించినవి, ఇతర ప్రత్యేక స్క్రీనింగ్‌లు నిపుణులతో మొదటి సంభాషణ తర్వాత అందుబాటులోకి వస్తాయి.';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area: చెప్పడానికి తగినన్ని సమాధానాలు లేవు';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area: $band';
  }

  @override
  String get assessDomainNotEnough => 'తగినన్ని సమాధానాలు లేవు';

  @override
  String get assessScreeningResultEyebrow => 'స్క్రీనింగ్ ఫలితం';

  @override
  String get assessReviewCardTitle => 'త్వరలో నిపుణులతో మాట్లాడండి';

  @override
  String get assessReviewCardBody =>
      'బుక్ చేసేటప్పుడు మీరు ఈ ఫలితాన్ని పంచుకోవచ్చు, అప్పుడు మొదటి నుండి వివరించాల్సిన అవసరం ఉండదు.';

  @override
  String get assessFindProfessional => 'నిపుణులను కనుగొనండి';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return 'మీకు ఇప్పుడు సురక్షితంగా అనిపించకపోతే, స్థానిక అత్యవసర సేవలను (112) లేదా $crisisLineని సంప్రదించండి.';
  }

  @override
  String get assessGetHelpNow => 'ఇప్పుడే సహాయం పొందండి';

  @override
  String get assessRemindToast => 'రెండు వారాల్లో ఒక్కసారి గుర్తు చేస్తాం';

  @override
  String get assessStartAgainTitle => 'మళ్లీ ప్రారంభించాలా?';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'సేవ్ చేసిన మీ $count సమాధానాలు తొలగిపోతాయి. దీన్ని రద్దు చేయలేరు.',
      one: 'సేవ్ చేసిన మీ ఒక్క సమాధానం తొలగిపోతుంది. దీన్ని రద్దు చేయలేరు.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => 'నా సమాధానాలు ఉంచండి';

  @override
  String assessSharedWith(String name) {
    return '$nameతో పంచుకోబడింది';
  }

  @override
  String get assessSharedBody =>
      'వారు ఈ ఫలితాన్ని, దాని తేదీని, వెర్షన్‌ను చూస్తారు. మీ అసలు సమాధానాలను కాదు.';

  @override
  String get assessStop => 'ఆపండి';

  @override
  String get assessStopSharing => 'పంచుకోవడం ఆపండి';

  @override
  String get assessSharingStopped => 'పంచుకోవడం ఆపబడింది';

  @override
  String get assessHowWorkedOut => 'ఇది ఎలా లెక్కించబడుతుంది';

  @override
  String get assessHowWorkedOutBody =>
      'ప్రతి సమాధానానికి ఒక స్థిరమైన విలువ ఉంటుంది. పరీక్షించిన స్కోరింగ్ నియమాలతో వాటిని కూడుతాం, AI తో ఎప్పుడూ కాదు, మొత్తాన్ని మూడు పరిధుల్లో ఒకదానిలో ఉంచుతాం. ఒకే సమాధానాలు ఎప్పుడూ ఒకే ఫలితాన్ని ఇస్తాయి.';

  @override
  String get assessHowCheck => 'చెక్';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check ($code)';
  }

  @override
  String get assessHowInstrumentVersion => 'సాధనం వెర్షన్';

  @override
  String get assessHowScoringVersion => 'స్కోరింగ్ వెర్షన్';

  @override
  String get assessHowWordingVersion => 'పదజాలం వెర్షన్';

  @override
  String get assessHowYourTotal => 'మీ మొత్తం';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score ($min నుండి $max వరకు సాధ్యం)';
  }

  @override
  String get assessHowYourScore => 'మీ స్కోరు';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return 'సగటు $score (సాధ్యం $min నుండి $max)';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent% (మొత్తం $score, $maxలో)';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return '$maxలో $score స్క్రీనింగ్ ప్రశ్నలు సరిపోయాయి';
  }

  @override
  String get assessHowSource => 'మూలం';

  @override
  String get assessHowSkipped => 'వదిలేసినవి';

  @override
  String get assessHowCompleted => 'పూర్తయింది';

  @override
  String get assessHowWorkedOutNote =>
      'కేవలం మొత్తాన్ని మాత్రమే చూసి నిర్ధారణ చేయడం గానీ చికిత్స నిర్ణయించడం గానీ ఎప్పుడూ జరగదు. అర్హత ఉన్న నిపుణులు మాత్రమే, సరైన సంభాషణ తర్వాత, అది చేయగలరు.';

  @override
  String get assessShareTitle => 'పంచుకోండి లేదా డౌన్‌లోడ్ చేయండి';

  @override
  String assessShareWith(String name) {
    return '$nameతో పంచుకోండి';
  }

  @override
  String get assessYourProfessional => 'మీ నిపుణులు';

  @override
  String get assessShareBeforeConsultation => 'మీ తదుపరి కన్సల్టేషన్‌కు ముందు';

  @override
  String assessShareAgreeSemantic(String name) {
    return 'ఈ ఫలితాన్ని, దాని తేదీని, వెర్షన్‌ను $nameతో పంచుకోవడానికి నేను అంగీకరిస్తున్నాను';
  }

  @override
  String assessShareAgree(String name) {
    return 'ఈ ఫలితాన్ని, దాని తేదీని, వెర్షన్‌ను $nameతో పంచుకోవడానికి నేను అంగీకరిస్తున్నాను. ఎప్పుడైనా పంచుకోవడం ఆపగలను.';
  }

  @override
  String get assessShareResult => 'ఫలితం పంచుకోండి';

  @override
  String assessShareAlready(String name) {
    return 'ఈ ఫలితం $nameతో పంచుకోబడింది.';
  }

  @override
  String get assessDownloadSummary => 'సారాంశాన్ని డౌన్‌లోడ్ చేయండి (PDF)';

  @override
  String get assessSummarySaved => 'సారాంశం మీ డౌన్‌లోడ్‌లలో సేవ్ అయింది';

  @override
  String get assessShareNote =>
      'మీ అసలు సమాధానాలు ఎప్పుడూ పంచుకోబడవు. సారాంశంలో చెక్, తేదీ, వెర్షన్, పరిధి, స్క్రీనింగ్ గమనిక ఉంటాయి.';

  @override
  String get assessWhyTitle => 'మేము ఇది ఎందుకు అడుగుతాం';

  @override
  String assessWhyTopic(String topic) {
    return 'ఈ ప్రశ్న $topic గురించి.';
  }

  @override
  String get assessWhyPrivacy =>
      'మీరు పంచుకోవాలని ఎంచుకుంటే తప్ప, మీ సమాధానాలు మీకు మాత్రమే పరిమితం. మీరు ఎప్పుడైనా ఆపవచ్చు.';

  @override
  String get assessGotIt => 'అర్థమైంది';

  @override
  String get assessLockedTitle => 'ఇది ఇంకా మీకు అందుబాటులో లేదు';

  @override
  String get assessLockedBody =>
      'ప్రత్యేక స్క్రీనింగ్‌లు నిపుణులతో మొదటి సంభాషణ తర్వాత అందుబాటులోకి వస్తాయి, అప్పుడు ఎవరైనా ఫలితాన్ని మీతో కలిసి చూడగలరు.';

  @override
  String get assessBackToAssessments => 'అసెస్‌మెంట్‌లకు తిరిగి వెళ్లండి';

  @override
  String get assessNotFoundTitle => 'ఈ చెక్ కనిపించలేదు';

  @override
  String get assessNotFoundBody =>
      'దీని పేరు మారి ఉండవచ్చు లేదా తీసివేయబడి ఉండవచ్చు. సేవ్ చేసిన మీ సమాధానాలు, ఫలితాలు సురక్షితంగా ఉన్నాయి.';

  @override
  String get assessFirstResult => 'ఈ చెక్‌లో మీ మొదటి ఫలితం.';

  @override
  String assessLastTime(String date, String band) {
    return 'గతసారి, $date: $band.';
  }

  @override
  String get assessHistoryLink => 'చరిత్ర';

  @override
  String get assessConsentScreening =>
      'ఇది స్క్రీనింగ్ మాత్రమే, నిర్ధారణ కాదని నాకు అర్థమైంది';

  @override
  String get assessConsentRequired => 'కొనసాగడానికి అవసరం';

  @override
  String get assessConsentProcess =>
      'నా ఫలితం చూపించడానికి నా సమాధానాలను ప్రాసెస్ చేయండి';

  @override
  String assessConsentShare(String name) {
    return 'ఈ ఫలితాన్ని $nameతో పంచుకోండి';
  }

  @override
  String get assessConsentShareDetail =>
      'ఐచ్ఛికం · మీ తదుపరి కన్సల్టేషన్‌కు ముందు';

  @override
  String get assessScreeningEyebrow => 'స్క్రీనింగ్';

  @override
  String assessAboutMinutes(int minutes) {
    return 'సుమారు $minutes నిమి';
  }

  @override
  String get assessSkipAnyQuestion => 'ఏ ప్రశ్ననైనా వదిలేయవచ్చు';

  @override
  String get assessBoundaryNote =>
      'స్క్రీనింగ్ ఫలితం నిర్ధారణ (డయాగ్నోసిస్) కాదు. అర్హత ఉన్న నిపుణులు మాత్రమే నిర్ధారణ చేయగలరు లేదా చికిత్సను సిఫార్సు చేయగలరు.';

  @override
  String get assessExpectPrivate =>
      'మీకు మాత్రమే పరిమితం. మీరు ఫలితాన్ని పంచుకోవాలని ఎంచుకుంటే తప్ప, మీ సమాధానాలను ఎవరూ చూడరు.';

  @override
  String get assessExpectPause =>
      'ఎప్పుడైనా ఆపవచ్చు. సమాధానాలు 7 రోజులు, ఏ డివైస్‌లోనైనా సేవ్ అయి ఉంటాయి.';

  @override
  String get assessExpectOnScreen =>
      'మీ ఫలితం స్క్రీన్‌పై కనిపిస్తుంది, నోటిఫికేషన్‌లో ఎప్పుడూ కాదు.';

  @override
  String get assessBeforeYouStart => 'మీరు ప్రారంభించే ముందు';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title. $detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return 'ప్రశ్నలు $code నుండి తీసుకోబడ్డాయి, లైసెన్స్ కింద ఉపయోగించబడుతున్నాయి, మా క్లినికల్ బృందం సమీక్షించింది.';
  }

  @override
  String get assessSourceOwn =>
      'ప్రశ్నలను Mettafy క్లినికల్ బృందం సరళమైన భాషలో రాసింది.';

  @override
  String get assessStartCheck => 'చెక్ ప్రారంభించండి';

  @override
  String get assessTickToContinue =>
      'కొనసాగడానికి మొదటి రెండు బాక్సులను టిక్ చేయండి.';

  @override
  String get assessHistoryNote =>
      'ఫలితాలను అదే చెక్‌లో మీ సొంత పాత ఫలితాలతో మాత్రమే పోలుస్తాం. వాటిలో దేనినైనా మీరు తొలగించవచ్చు.';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · వెర్షన్ $version';
  }

  @override
  String get assessDeleteTitle => 'ఈ ఫలితాన్ని తొలగించాలా?';

  @override
  String assessDeleteBody(String check, String date) {
    return '$date నాటి మీ $check మీ చరిత్ర నుండి, మీరు పంచుకున్న వాటన్నింటి నుండి తీసివేయబడుతుంది. దీన్ని రద్దు చేయలేరు.';
  }

  @override
  String get assessKeepIt => 'ఉంచండి';

  @override
  String get assessDelete => 'తొలగించండి';

  @override
  String get assessResultDeleted => 'ఫలితం తొలగించబడింది';

  @override
  String get assessFilterAll => 'అన్నీ';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge. తొలగించడానికి నొక్కి పట్టుకోండి.';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return '$date నాటి $check తొలగించండి';
  }

  @override
  String get assessNoResultsTitle => 'ఇంకా ఫలితాలు లేవు';

  @override
  String get assessNoResultsBody =>
      'మీ మొదటి చెక్ తర్వాత, ఫలితాలు ఇక్కడ కనిపిస్తాయి, కాలక్రమేణా విషయాలు ఎలా మారుతున్నాయో మీరు చూడవచ్చు.';

  @override
  String get assessTakeWellbeingCheck => 'శ్రేయస్సు చెక్ చేయండి';

  @override
  String assessNoResultYetBody(String check) {
    return 'మీ మొదటి $check తర్వాత, మీ ఫలితం ఇక్కడ కనిపిస్తుంది, కాలక్రమేణా విషయాలు ఎలా మారుతున్నాయో మీరు చూడవచ్చు.';
  }

  @override
  String assessTakeCheck(String check) {
    return '$check చేయండి';
  }

  @override
  String get assessNewerInProgress => 'కొత్త చెక్ ఒకటి కొనసాగుతోంది';

  @override
  String assessQuestionOf(int number, int total) {
    return '$totalలో $numberవ ప్రశ్న';
  }

  @override
  String get assessPause => 'ఆపండి';

  @override
  String assessQuestionAbout(String topic) {
    return 'దీని గురించి: $topic';
  }

  @override
  String get assessAnswerGroup => 'సమాధానం';

  @override
  String get assessSkipQuestion => 'ఈ ప్రశ్నను వదిలేయండి';

  @override
  String get assessWhyAsked => 'ఇది నన్ను ఎందుకు అడుగుతున్నారు?';

  @override
  String get assessPreviousQuestion => 'మునుపటి ప్రశ్న';

  @override
  String get assessPauseTitle => 'ఇక్కడ ఆపాలా?';

  @override
  String get assessPauseNothingSaved =>
      'ఇంకా ఏదీ సేవ్ కాలేదు. మీకు నచ్చినప్పుడు ప్రారంభించవచ్చు.';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'మీ $count సమాధానాలు 7 రోజులు సేవ్ అయి ఉంటాయి. ఏ డివైస్‌లోనైనా $questionవ ప్రశ్న నుండి కొనసాగించవచ్చు.',
      one:
          'మీ ఒక్క సమాధానం 7 రోజులు సేవ్ అయి ఉంటుంది. ఏ డివైస్‌లోనైనా $questionవ ప్రశ్న నుండి కొనసాగించవచ్చు.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => 'కొనసాగించండి';

  @override
  String get assessLeave => 'బయటకు వెళ్లండి';

  @override
  String get assessSaveAndExit => 'సేవ్ చేసి బయటకు వెళ్లండి';

  @override
  String get assessDiscardAnswers => 'నా సమాధానాలు తీసివేయండి';

  @override
  String get assessExpiredTitle => 'గోప్యత కోసం సైన్ అవుట్ చేశాం';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'మీరు కొంత సేపు దూరంగా ఉన్నారు. మీ $count సమాధానాలు సేవ్ అయ్యాయి, మీరు నేరుగా $questionవ ప్రశ్నకు తిరిగి వస్తారు.',
      one:
          'మీరు కొంత సేపు దూరంగా ఉన్నారు. మీ ఒక్క సమాధానం సేవ్ అయింది, మీరు నేరుగా $questionవ ప్రశ్నకు తిరిగి వస్తారు.',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => 'మళ్లీ లాగిన్ చేయండి';

  @override
  String get assessNotNow => 'ఇప్పుడు కాదు';

  @override
  String get assessSafetyTitle => 'మాతో చెప్పినందుకు ధన్యవాదాలు';

  @override
  String get assessSafetyBody =>
      'మీకు ఇక్కడ లేకుండా పోవాలనే ఆలోచనలు లేదా మిమ్మల్ని మీరు హాని చేసుకోవాలనే ఆలోచనలు వచ్చాయని మీ సమాధానాల్లో ఒకటి చెబుతోంది. అది మోయడానికి చాలా భారం, దాన్ని మీరు ఒంటరిగా మోయాల్సిన అవసరం లేదు. ఎవరితోనైనా మాట్లాడటం సహాయపడుతుంది, ఇప్పుడే.';

  @override
  String get assessSafetyTalkNow => 'ఇప్పుడే ఎవరితోనైనా మాట్లాడండి';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return 'ఉచితం, గోప్యం · $crisisLine';
  }

  @override
  String get assessSafetyBookPro => 'నిపుణులను బుక్ చేయండి';

  @override
  String get assessSafetyDanger =>
      'మీరు తక్షణ ప్రమాదంలో ఉంటే, స్థానిక అత్యవసర సేవలను (112) సంప్రదించండి.';

  @override
  String get assessSafetyPrivacy =>
      'మీ ఫలితం సరైన తదుపరి అడుగును సూచించగలిగేలా మీ సమాధానం ఈ చెక్‌తోనే ఉంటుంది. మీరు ఎంచుకుంటే తప్ప ఇది పంచుకోబడదు.';

  @override
  String get assessSafetyGetSupport => 'ఇప్పుడే సహాయం పొందండి';

  @override
  String get assessSafetyContinue => 'చెక్ కొనసాగించండి';

  @override
  String get assessProcessingLabel => 'మీ ఫలితాన్ని లెక్కిస్తున్నాం';

  @override
  String get assessProcessingOfflineTitle => 'మీ సమాధానాలు సేవ్ అయ్యాయి';

  @override
  String get assessProcessingTitle => 'మీ సమాధానాలను చూస్తున్నాం';

  @override
  String get assessProcessingOfflineBody =>
      'మీరు ఆఫ్‌లైన్‌లో ఉన్నారు. మీరు మళ్లీ ఆన్‌లైన్‌కు రాగానే మీ ఫలితాన్ని లెక్కిస్తాం. అది ఇక్కడ కనిపిస్తుంది, నోటిఫికేషన్‌లో ఎప్పుడూ కాదు.';

  @override
  String get assessProcessingBody =>
      'కొన్ని సెకన్లు. మీ ఫలితం ఇక్కడ కనిపిస్తుంది, నోటిఫికేషన్‌లో ఎప్పుడూ కాదు.';

  @override
  String get assessTryAgain => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get assessShowResult => 'ఫలితం చూపించండి';

  @override
  String get assessPreviewTitle => 'అసెస్‌మెంట్ స్థితుల ప్రివ్యూ';

  @override
  String get assessPreviewTypical => 'ఫలితం · సాధారణ పరిధి';

  @override
  String get assessPreviewMild => 'ఫలితం · కొంచెం ఎక్కువ';

  @override
  String get assessPreviewElevated => 'ఫలితం · ఎక్కువ';

  @override
  String get assessPreviewIncomplete => 'ఫలితం · అసంపూర్తి';

  @override
  String get assessPreviewReview => 'ఫలితం · నిపుణుల సమీక్ష';

  @override
  String get assessPreviewSafety => 'ప్రశ్న · భద్రతా స్పందన';

  @override
  String get assessPreviewSafetyDetail => 'సహాయక మధ్యంతర స్క్రీన్';

  @override
  String get assessPreviewExpired => 'ప్రశ్న · సెషన్ గడువు ముగిసింది';

  @override
  String get assessPreviewProcessing => 'ప్రాసెస్ అవుతోంది';

  @override
  String get assessPreviewLocked => 'ప్రత్యేక స్క్రీనింగ్ · లాక్ చేయబడింది';

  @override
  String get assessPreviewLockedDetail => 'అనుమతి లేదు';

  @override
  String get assessCentreIntro =>
      'ఈ రోజు మీరు ఎక్కడ ఉన్నారో చూపించే చిన్న స్క్రీనింగ్‌లు. ఇవి ఎప్పుడూ నిర్ధారణ కాదు.';

  @override
  String get assessByArea => 'అంశాల వారీగా';

  @override
  String get assessTitle => 'అసెస్';

  @override
  String get assessHistoryTitle => 'అసెస్‌మెంట్ చరిత్ర';

  @override
  String assessSavedToast(int question) {
    return 'సేవ్ అయింది. ఎప్పుడైనా $questionవ ప్రశ్న నుండి కొనసాగించండి.';
  }

  @override
  String get assessLeaveTitle => 'సేవ్ చేయకుండా బయటకు వెళ్లాలా?';

  @override
  String get assessLeaveBody =>
      'ఈ చెక్‌కు మీ సమాధానాలు తొలగిపోతాయి. దీన్ని రద్దు చేయలేరు.';

  @override
  String get assessDiscardAndLeave => 'తీసివేసి బయటకు వెళ్లండి';

  @override
  String assessSignedInToast(int question) {
    return 'సైన్ ఇన్ అయ్యారు. మీరు తిరిగి $questionవ ప్రశ్న వద్ద ఉన్నారు.';
  }

  @override
  String get assessSeeMyResult => 'నా ఫలితం చూడండి';

  @override
  String get assessNext => 'తర్వాత';

  @override
  String get assessByAreaHeader => 'అంశాల వారీగా';

  @override
  String get assessAssessments => 'అసెస్‌మెంట్‌లు';

  @override
  String get assessLatestResults => 'తాజా ఫలితాలు';

  @override
  String get assessSeeAll => 'అన్నీ చూడండి';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge';
  }

  @override
  String get assessBoundaryTitle => 'స్క్రీనింగ్, నిర్ధారణ కాదు';

  @override
  String get assessBoundaryScoring =>
      'ఫలితాలు స్థిరమైన, పరీక్షించిన స్కోరింగ్ నియమాలతో లెక్కించబడతాయి, AI తో ఎప్పుడూ కాదు, మీ సొంత పాత ఫలితాలతో మాత్రమే పోల్చబడతాయి.';

  @override
  String get assessFocusedScreenings => 'ప్రత్యేక స్క్రీనింగ్‌లు';

  @override
  String get assessAfterFirstConversation => 'మొదటి సంభాషణ తర్వాత';

  @override
  String get assessTakeItAgain => 'మళ్లీ చేయండి';

  @override
  String get assessHistoryVersionsNote =>
      'స్క్రీనింగ్ ఫలితం, నిర్ధారణ కాదు. ఏ ఆమోదిత పదజాలం, స్కోరింగ్ ఉపయోగించబడ్డాయో వెర్షన్‌లు చూపిస్తాయి.';

  @override
  String get assessResultCrumb => 'ఫలితం';

  @override
  String assessResultEyebrow(String date) {
    return 'స్క్రీనింగ్ ఫలితం · $date';
  }

  @override
  String get assessResultFooter =>
      'Mettafy మానసిక శ్రేయస్సుకు తోడ్పడుతుంది. ఇది నిర్ధారణ చేయదు.';

  @override
  String get assessMeansTitle => 'దీని అర్థం ఏమిటి';

  @override
  String get assessMeans1 =>
      'ఈ చెక్ చేసే చాలా మందితో పోలిస్తే మీ సమాధానాలు ఎక్కడ ఉన్నాయి.';

  @override
  String assessMeans2(String when) {
    return '$whenలో విషయాలు ఎలా ఉన్నాయి.';
  }

  @override
  String get assessMeans3 =>
      'ఏది సహాయపడవచ్చో ఎంచుకోవడానికి ఒక ప్రారంభ బిందువు.';

  @override
  String get assessNotMeansTitle => 'దీని అర్థం ఏమి కాదు';

  @override
  String get assessNotMeans1 =>
      'ఇది నిర్ధారణ కాదు. అర్హత ఉన్న నిపుణులు మాత్రమే నిర్ధారణ చేయగలరు.';

  @override
  String get assessNotMeans2 => 'మీకు ఇలా ఎందుకు అనిపిస్తోందో ఇది చెప్పలేదు.';

  @override
  String get assessNotMeans3 =>
      'ఇది శాశ్వతం కాదు. ఫలితాలు తరచుగా మారుతుంటాయి, మీరు మళ్లీ చేయవచ్చు.';

  @override
  String get assessShareCardBody =>
      'అప్పుడు మీరు మొదటి నుండి వివరించాల్సిన అవసరం ఉండదు. మీ సమ్మతితో మాత్రమే, మీరు ఎప్పుడైనా ఆపవచ్చు.';

  @override
  String assessChangeBetter(String date) {
    return '$date తో పోలిస్తే మెరుగ్గా ఉంది: ఈ మార్పు ముఖ్యమైనంత పెద్దది.';
  }

  @override
  String assessChangeWorse(String date) {
    return '$date తో పోలిస్తే కష్టంగా ఉంది: ఈ మార్పు ముఖ్యమైనంత పెద్దది.';
  }

  @override
  String assessChangeSame(String date) {
    return '$date నాటిలాగే ఉంది. చిన్న హెచ్చుతగ్గులు సహజం.';
  }

  @override
  String assessRecheckOn(String date) {
    return 'మళ్లీ పరీక్షించుకోవడానికి మంచి సమయం: $date.';
  }

  @override
  String get assessSuggestStart =>
      'ఎక్కడ మొదలుపెట్టాలో చూడడానికి ఇది వేగవంతమైన మార్గం కాబట్టి సూచించాం.';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return '$date నాటి మీ శ్రేయస్సు పరీక్షలో $area ప్రత్యేకంగా కనిపించింది కాబట్టి సూచించాం.';
  }

  @override
  String assessSuggestRecheck(String date) {
    return '$date నాటి మీ పరీక్ష తర్వాత పరిస్థితులు ఎలా మారాయో చూడాల్సిన సమయం వచ్చింది కాబట్టి సూచించాం.';
  }

  @override
  String get assessInsDailyLifeTopic =>
      'ఈ సమస్యలు పని, ఇంటి జీవితం లేదా ఇతరులతో కలిసిమెలిసి ఉండటాన్ని ఎంత కష్టం చేశాయి';

  @override
  String get assessHowDailyLife => 'రోజువారీ జీవితంపై ప్రభావం';

  @override
  String get assessTrendTitle => 'కాలక్రమంలో మీ ఫలితాలు';

  @override
  String get assessTrendHigherBetter => 'ఎక్కువగా ఉంటే మంచిది.';

  @override
  String get assessTrendHigherHarder =>
      'ఎక్కువ అంటే పరిస్థితులు కష్టంగా ఉన్నాయని అర్థం.';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return '$from నుండి $to వరకు $count ఫలితాలు. తాజాది: $value.';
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
  String get billPayOnWeb => 'ప్రస్తుతానికి వెబ్‌లో చెల్లించండి.';

  @override
  String get billCheckoutLoadFailed =>
      'Razorpay చెక్అవుట్ లోడ్ కాలేదు. మీ కనెక్షన్ చూసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get billCrisisAlwaysFree => 'సంక్షోభ సహాయం ఎప్పుడూ ఉచితం.';

  @override
  String get billFewerThan20 => '20 కంటే తక్కువ';

  @override
  String get billDemoPaymentLabel => 'డెమో చెల్లింపు — డబ్బు కట్ కాదు';

  @override
  String billDemoBody(String amount) {
    return 'చెల్లింపులు డెమో మోడ్‌లో ఉన్నాయి, కాబట్టి ఏమీ వసూలు చేయబడదు. $amount ఈ చెల్లింపు ఎలా ముగియాలో ఎంచుకోండి.';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return 'చెల్లింపులు డెమో మోడ్‌లో ఉన్నాయి, కాబట్టి ఏమీ వసూలు చేయబడదు. $description కోసం $amount ఈ చెల్లింపు ఎలా ముగియాలో ఎంచుకోండి.';
  }

  @override
  String get billDemoSucceeds => 'చెల్లింపు విజయవంతం';

  @override
  String get billDemoPending => 'చెల్లింపు ఇంకా నిర్ధారణ అవుతోంది';

  @override
  String get billDemoFails => 'చెల్లింపు విఫలం';

  @override
  String get billWelcomePro => 'Mettafy Proకు స్వాగతం. ధన్యవాదాలు.';

  @override
  String get billPendingTitle => 'చెల్లింపు నిర్ధారణ అవుతోంది';

  @override
  String get billPendingBody =>
      'దీనికి ఒక నిమిషం వరకు పట్టవచ్చు. చెల్లింపు నిర్ధారణ కాగానే మీ ప్లాన్ మొదలవుతుంది. మీ ఖాతా నుండి డబ్బు కట్ అయి, గంటలోపు ఏమీ మారకపోతే, అది ఆటోమేటిక్‌గా తిరిగి వస్తుంది.';

  @override
  String get billLater => 'తర్వాత';

  @override
  String get billCheckAgain => 'మళ్లీ చూడండి';

  @override
  String get billPaymentFailed =>
      'చెల్లింపు పూర్తి కాలేదు. మీ నుండి ఏమీ వసూలు చేయలేదు.';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle => 'దీర్ఘకాలిక ఇన్‌సైట్స్ Mettafy Proతో వస్తాయి';

  @override
  String get billUpgradeBody =>
      '3 నెలల వ్యూ, త్రైమాసిక రిపోర్ట్ Mettafy Proతో వస్తాయి. వారం, నెల వ్యూలు ఉచితంగానే ఉంటాయి.';

  @override
  String get billUpgradeBack => 'గత నెల చూపించు';

  @override
  String get billSeeMettafyPro => 'Mettafy Pro చూడండి';

  @override
  String billSaveWithPro(String amount) {
    return 'Proతో $amount ఆదా చేయండి';
  }

  @override
  String billPlanCardPro(int pct) {
    return 'ప్రతి కన్సల్టేషన్‌పై $pct% తగ్గింపు';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return 'ప్రతి కన్సల్టేషన్‌పై $pct% తగ్గింపు · $date వరకు చెల్లించారు';
  }

  @override
  String get billGetMettafyPro => 'Mettafy Pro పొందండి';

  @override
  String billPlanCardFree(int pct) {
    return 'కన్సల్టేషన్లపై $pct% తగ్గింపు, 3 నెలల ఇన్‌సైట్స్';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return 'కన్సల్టేషన్లపై $pct% తగ్గింపు, 3 నెలల ఇన్‌సైట్స్ · నెలకు $price నుండి';
  }

  @override
  String billConsultNote(int pct) {
    return 'Pro సభ్యులు ప్రతి కన్సల్టేషన్‌పై $pct% ఆదా చేస్తారు.';
  }

  @override
  String get billSeePro => 'Pro చూడండి';

  @override
  String billSavingsNote(String amount) {
    return 'Pro ఉంటే, ఈ సంవత్సరం మీ కన్సల్టేషన్లపై $amount ఆదా అయ్యేది.';
  }

  @override
  String get billOfferOptedOut =>
      'ఇకపై ఆఫర్లు చూపించం. Pro ఎప్పుడూ సెట్టింగ్‌లు → సబ్‌స్క్రిప్షన్‌లో ఉంటుంది.';

  @override
  String billOfferTitle(int pct) {
    return 'ప్రతి కన్సల్టేషన్‌పై $pct% ఆదా చేయండి';
  }

  @override
  String billOfferBody(int pct) {
    return 'Mettafy Pro ప్రతి బుకింగ్‌పై $pct% తగ్గిస్తుంది, 3 నెలల ఇన్‌సైట్స్ అందిస్తుంది. మీ నిపుణులకు వారి పూర్తి ఫీజు అందుతుంది.';
  }

  @override
  String get billMonthly => 'నెలవారీ';

  @override
  String get billAnnual => 'వార్షిక';

  @override
  String billPriceMonth(String price) {
    return 'నెలకు $price';
  }

  @override
  String billPriceYear(String price) {
    return 'సంవత్సరానికి $price';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return 'సంవత్సరానికి $price · నెలకు $monthly';
  }

  @override
  String billSavePercent(int pct) {
    return '$pct% ఆదా';
  }

  @override
  String get billGetPro => 'Pro పొందండి';

  @override
  String get billNotNow => 'ఇప్పుడు కాదు';

  @override
  String get billDontShowOffers => 'ఆఫర్లు చూపించవద్దు';

  @override
  String get billCrisisFreeAnyPlan =>
      'ఏ ప్లాన్‌లో అయినా, సంక్షోభ సహాయం ఎప్పుడూ ఉచితం.';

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
  String get capQuestionToday => 'ఈ రోజు మీకు ఎలా గడిచింది?';

  @override
  String get capQuestionLookingForward => 'మీరు ఎదురుచూస్తున్న ఒక విషయం ఏమిటి?';

  @override
  String get capVoiceCheckInTitle => 'వాయిస్ చెక్-ఇన్';

  @override
  String get capVideoConfirmTitle => 'వీడియో కూడా రికార్డ్ చేయాలా?';

  @override
  String get capVideoConfirmBody =>
      'వీడియోను ఈ సెషన్ కోసం మాత్రమే ఉపయోగిస్తాం, భావోద్వేగాల కోసం ఎప్పుడూ విశ్లేషించం. మీరు రికార్డింగ్‌లను ఉంచుకోవాలని ఎంచుకుంటే తప్ప, ప్రాసెస్ అయిన వెంటనే ఇది తొలగించబడుతుంది. మీరు ఎప్పుడైనా కెమెరాను ఆఫ్ చేయవచ్చు.';

  @override
  String get capVideoConfirmTurnOn => 'వీడియో ఆన్ చేయండి';

  @override
  String get capNotNow => 'ఇప్పుడు కాదు';

  @override
  String get capMicrophone => 'మైక్రోఫోన్';

  @override
  String get capMicrophoneHint => 'కొన్ని మాటలు చెప్పండి';

  @override
  String get capMicGood => 'మీ మాట వినిపిస్తోంది';

  @override
  String get capMicCheck => 'చాలా తక్కువగా ఉంది';

  @override
  String get capCamera => 'కెమెరా';

  @override
  String get capCameraHint => 'ఈ చెక్-ఇన్‌కు ఐచ్ఛికం';

  @override
  String get capCameraGood => 'పని చేస్తోంది';

  @override
  String get capCameraCheck => 'కనిపించలేదు';

  @override
  String get capQualityChecks => 'నాణ్యత తనిఖీలు';

  @override
  String get capCheckAgain => 'మళ్లీ తనిఖీ చేయండి';

  @override
  String get capQualityNote =>
      'నిశ్శబ్దమైన గది, స్థిరమైన వెలుతురు ఉంటే మంచిది. ఈ తనిఖీలో ఏదీ రికార్డ్ కాదు, వీటిలో ఏదీ మిమ్మల్ని ముందుకు వెళ్లకుండా ఆపదు.';

  @override
  String get capStartWithVoice => 'వాయిస్‌తో ప్రారంభించండి';

  @override
  String get capUseVideo => 'వీడియో కూడా ఉపయోగించండి';

  @override
  String get capStepDeviceCheck => 'డివైస్ తనిఖీ';

  @override
  String get capDeviceCheckTitle => 'మీ మైక్రోఫోన్, కెమెరాను తనిఖీ చేద్దాం';

  @override
  String get capDiscardTitle => 'ఆపి తీసివేయాలా?';

  @override
  String get capDiscardBody =>
      'ఈ చెక్-ఇన్‌లోని ఏదీ ఉంచబడదు. మీకు నచ్చినప్పుడు మళ్లీ ప్రయత్నించవచ్చు, లేదా ప్రశ్నావళిని ఉపయోగించవచ్చు.';

  @override
  String get capDiscardConfirm => 'ఆపి తీసివేయండి';

  @override
  String get capKeepRecording => 'రికార్డింగ్ కొనసాగించండి';

  @override
  String get capRecordingDiscarded => 'రికార్డింగ్ తీసివేయబడింది';

  @override
  String get capNoiseHint =>
      'కొంచెం శబ్దం ఉంది. కొనసాగించండి, లేదా నిశ్శబ్దమైన చోటికి వెళ్లండి.';

  @override
  String get capFramingHint =>
      'మీ ముఖం అవుట్‌లైన్ లోపల ఉండేలా కొంచెం మధ్యకు జరగండి.';

  @override
  String get capCameraOff => 'కెమెరా ఆఫ్ చేసి వాయిస్‌తో కొనసాగండి';

  @override
  String get capStartAgain => 'మళ్లీ ప్రారంభించండి';

  @override
  String get capFinishRecording => 'రికార్డింగ్ ముగించండి';

  @override
  String get capFinishQuestion => 'ఈ ప్రశ్న ముగించండి';

  @override
  String get capResumeRecording => 'రికార్డింగ్ కొనసాగించండి';

  @override
  String get capPauseRecording => 'రికార్డింగ్ పాజ్ చేయండి';

  @override
  String capQuestionOf(int index, int total) {
    return '$totalలో $indexవ ప్రశ్న';
  }

  @override
  String get capRecordingTime => 'రికార్డింగ్ సమయం';

  @override
  String get capCameraPreviewCaption =>
      'కెమెరా ప్రివ్యూ. మీ ముఖాన్ని అవుట్‌లైన్ లోపల ఉంచండి';

  @override
  String get capTalkHint =>
      'సుమారు ఒక నిమిషం మాట్లాడండి. సరైన సమాధానం అంటూ ఏదీ లేదు.';

  @override
  String get capProcessing => 'ప్రాసెస్ అవుతోంది';

  @override
  String get capListeningBack => 'తిరిగి వింటున్నాం';

  @override
  String get capProcessingKeep =>
      'సుమారు 20 సెకన్లు. మీరు రికార్డింగ్‌ను ఉంచుకోవాలని ఎంచుకున్నారు, కాబట్టి అది 7 రోజులు ఉంటుంది.';

  @override
  String get capProcessingDelete =>
      'సుమారు 20 సెకన్లు. ఇది పూర్తయిన వెంటనే మీ రికార్డింగ్ తొలగించబడుతుంది.';

  @override
  String get capSaveFailed => 'ఈ చెక్-ఇన్‌ను సేవ్ చేయలేకపోయాం';

  @override
  String get capSimulatedNote =>
      'ఈ వెర్షన్‌లో రికార్డింగ్ అనుకరణ మాత్రమే: ఇంకా ఏ శబ్దం గానీ వీడియో గానీ మీ డివైస్ నుండి బయటకు వెళ్లదు.';

  @override
  String get capBackToAssessments => 'అసెస్‌మెంట్‌లకు తిరిగి వెళ్లండి';

  @override
  String get capBadgeOptional => 'ఐచ్ఛికం';

  @override
  String get capBadgeExperimental => 'ప్రయోగాత్మకం';

  @override
  String get capExplainLooksAtLead => 'ఇది దేనిని చూస్తుంది.';

  @override
  String get capExplainLooksAtBody =>
      'మీ గొంతులోని వేగం, విరామాలు, ఉత్సాహం — వీటిని మీ సొంత పాత రికార్డింగ్‌లతో మాత్రమే పోలుస్తుంది.';

  @override
  String get capExplainNeverLead => 'ఇది ఎప్పుడూ చేయనిది.';

  @override
  String get capExplainNeverBody =>
      'ఇది మీ ముఖం నుండి భావోద్వేగాలను చదవదు, దేనికీ సంభావ్యతను గానీ నిర్ధారణను గానీ ఎప్పుడూ ఇవ్వదు.';

  @override
  String get capExplainRecordingLead => 'రికార్డింగ్‌కు ఏమవుతుంది.';

  @override
  String get capExplainRecordingBody =>
      'మీరు ఉంచుకోవాలని ఎంచుకుంటే తప్ప, ప్రాసెస్ అయిన వెంటనే అది తొలగించబడుతుంది.';

  @override
  String get capConsentVoice => 'ఈ చెక్-ఇన్ కోసం నా గొంతును రికార్డ్ చేయండి';

  @override
  String get capConsentVoiceHint => 'కొనసాగడానికి అవసరం';

  @override
  String get capConsentVideo => 'వీడియో కూడా రికార్డ్ చేయండి';

  @override
  String get capConsentVideoHint =>
      'ఐచ్ఛికం. సెషన్ కోసం మాత్రమే ఉపయోగిస్తాం, భావోద్వేగాల కోసం ఎప్పుడూ విశ్లేషించం.';

  @override
  String get capConsentKeep => 'తర్వాత కూడా రికార్డింగ్‌ను ఉంచండి';

  @override
  String get capConsentKeepOn =>
      'ఆన్: 7 రోజులు ఉంచి, తర్వాత తొలగిస్తాం. ఎప్పుడైనా ముందే తొలగించవచ్చు.';

  @override
  String get capConsentKeepOff => 'ఆఫ్: ప్రాసెస్ అయిన వెంటనే తొలగిస్తాం';

  @override
  String capConsentShare(String name) {
    return 'సారాంశాన్ని $nameతో పంచుకోండి';
  }

  @override
  String get capConsentShareGeneric => 'సారాంశాన్ని మీ నిపుణులతో పంచుకోండి';

  @override
  String get capConsentShareOn =>
      'ఆన్: వారు సారాంశాన్ని చూస్తారు, రికార్డింగ్‌ను ఎప్పుడూ చూడరు';

  @override
  String get capConsentShareOff => 'ఆఫ్: మీరు మాత్రమే చూడగలరు';

  @override
  String capNotSaved(String error) {
    return 'సేవ్ కాలేదు: $error';
  }

  @override
  String get capPrivacyNote =>
      'రికార్డింగ్‌లు ఎన్‌క్రిప్ట్ చేయబడతాయి, ప్రకటనల కోసం ఎప్పుడూ ఉపయోగించబడవు, మీరు ఆన్ చేస్తే తప్ప ఏ నిపుణులతోనూ పంచుకోబడవు.';

  @override
  String capStepTitle(int step, int total, String label) {
    return '$totalలో $stepవ దశ · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return '$totalలో $stepవ దశ';
  }

  @override
  String get capChecking => 'తనిఖీ చేస్తోంది…';

  @override
  String get capCameraPreview => 'కెమెరా ప్రివ్యూ';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title: $status';
  }

  @override
  String get capLight => 'వెలుతురు';

  @override
  String get capLightGood => 'మీ ముఖంపై స్థిరమైన వెలుతురు';

  @override
  String get capLightFix =>
      'కొంచెం మసకగా ఉంది. వీలైతే కిటికీ లేదా దీపం వైపు తిరగండి.';

  @override
  String get capNoise => 'చుట్టూ ఉన్న శబ్దం';

  @override
  String get capNoiseGood => 'తగినంత నిశ్శబ్దం';

  @override
  String get capNoiseFix =>
      'కొంత శబ్దం ఉంది. నిశ్శబ్దమైన చోటు మంచిది, కానీ మీరు కొనసాగవచ్చు.';

  @override
  String get capFraming => 'ఫ్రేమింగ్';

  @override
  String get capFramingGood => 'ముఖం అవుట్‌లైన్ లోపల ఉంది';

  @override
  String get capFramingFix => 'కొంచెం మధ్యకు జరగండి.';

  @override
  String capRecordingClock(String time) {
    return 'రికార్డ్ అవుతోంది · $time';
  }

  @override
  String capPausedClock(String time) {
    return 'పాజ్ చేయబడింది · $time';
  }

  @override
  String get capDismiss => 'మూసివేయండి';

  @override
  String get capLoadFailed => 'ఈ చెక్-ఇన్‌ను లోడ్ చేయలేకపోయాం';

  @override
  String get capCheckConnection =>
      'మీ కనెక్షన్‌ను తనిఖీ చేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get capEmptyTitle => 'ఇంకా చెక్-ఇన్‌లు లేవు';

  @override
  String get capEmptyBody =>
      'వాయిస్ చెక్-ఇన్‌లు ఐచ్ఛికం. మీరు ఒకటి చేసినప్పుడు, దాని సారాంశం ఇక్కడ కనిపిస్తుంది.';

  @override
  String get capEmptyAction => 'చెక్-ఇన్ ప్రారంభించండి';

  @override
  String get capNoticedEyebrow => 'మేము గమనించినవి';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label: $value. $explain';
  }

  @override
  String get capMeaningEyebrow => 'దాని అర్థం ఏమై ఉండవచ్చు';

  @override
  String get capCertaintyEyebrow => 'ఇది ఎంత ఖచ్చితమైనది';

  @override
  String get capLimitsTitle => 'ఈ చెక్-ఇన్ పరిమితులు';

  @override
  String get capLimitExperimental =>
      'ప్రయోగాత్మకం, క్లినికల్ సాధనంగా ధృవీకరించబడలేదు.';

  @override
  String get capLimitAffectedBy =>
      'చుట్టూ ఉన్న శబ్దం, జలుబు, మీరు మాట్లాడే భాష దీనిపై ప్రభావం చూపుతాయి.';

  @override
  String get capLimitNoScore =>
      'ఎప్పుడూ స్కోర్‌గా గానీ సంభావ్యతగా గానీ చూపబడదు, ఫలితాన్ని సూచించడానికి దీన్ని ఒక్కటే ఎప్పుడూ ఉపయోగించం.';

  @override
  String get capNotADiagnosis =>
      'ఇది నిర్ధారణ (డయాగ్నోసిస్) కాదు. అర్హత ఉన్న నిపుణులు మాత్రమే నిర్ధారణ చేయగలరు లేదా చికిత్సను సిఫార్సు చేయగలరు.';

  @override
  String get capTalkSemantics => 'మీ AI తోడుతో దీని గురించి మాట్లాడండి';

  @override
  String get capAiCompanion => 'AI తోడు';

  @override
  String get capTalkTitle => 'దీని గురించి మాట్లాడండి';

  @override
  String get capTalkSubtitle => 'మీ AI తోడుతో';

  @override
  String capRetentionNote(String note) {
    return '$note మీరు తొలగించే వరకు ఈ సారాంశం ఉంటుంది.';
  }

  @override
  String get capKeptTitle => 'రికార్డింగ్ 7 రోజులు ఉంచబడుతుంది';

  @override
  String get capKeptBodyAfter7Days =>
      'మీరు దీన్ని ఉంచుకోవాలని ఎంచుకున్నారు. 7 రోజుల తర్వాత ఇది ఆటోమేటిక్‌గా తొలగించబడుతుంది.';

  @override
  String capKeptBodyOn(String date) {
    return 'మీరు దీన్ని ఉంచుకోవాలని ఎంచుకున్నారు. $dateన ఇది ఆటోమేటిక్‌గా తొలగించబడుతుంది.';
  }

  @override
  String get capDeleteNow => 'ఇప్పుడే తొలగించండి';

  @override
  String get capDeleteRecordingTitle => 'రికార్డింగ్‌ను తొలగించాలా?';

  @override
  String get capDeleteRecordingBody =>
      'సారాంశం అలాగే ఉంటుంది. ఆడియో, ఏదైనా వీడియో వెంటనే తీసివేయబడతాయి.';

  @override
  String get capDeleteRecordingConfirm => 'రికార్డింగ్ తొలగించండి';

  @override
  String get capRecordingDeleted => 'రికార్డింగ్ తొలగించబడింది';

  @override
  String get capStopSharing => 'పంచుకోవడం ఆపండి';

  @override
  String get capShareWithPro => 'నిపుణులతో పంచుకోండి';

  @override
  String get capSharingStopped => 'పంచుకోవడం ఆపబడింది';

  @override
  String get capSummaryShared =>
      'సారాంశం మీ నిపుణులతో పంచుకోబడింది. రికార్డింగ్ ఎప్పుడూ పంచుకోబడదు.';

  @override
  String get capDeleteCheckIn => 'ఈ చెక్-ఇన్‌ను తొలగించండి';

  @override
  String get capDelete => 'తొలగించండి';

  @override
  String get capDeleteCheckInTitle => 'ఈ చెక్-ఇన్‌ను తొలగించాలా?';

  @override
  String get capDeleteCheckInBody =>
      'సారాంశం మీ ఖాతా నుండి వెంటనే, మా బ్యాకప్‌ల నుండి 30 రోజుల్లో తీసివేయబడుతుంది. దీన్ని రద్దు చేయలేరు.';

  @override
  String get capDeletePermanently => 'శాశ్వతంగా తొలగించండి';

  @override
  String get capKeepIt => 'ఉంచండి';

  @override
  String get capDeletedTitle => 'చెక్-ఇన్ తొలగించబడింది';

  @override
  String get capDeletedBody =>
      'సారాంశం మీ ఖాతా నుండి తీసివేయబడింది, 30 రోజుల్లో మా బ్యాకప్‌ల నుండి కూడా పోతుంది. ఇంకేమీ మారదు: మీ దినచర్య, ఫలితాలు అలాగే ఉన్నాయి.';

  @override
  String get capContinue => 'కొనసాగించండి';

  @override
  String get capUseQuestionnaire => 'బదులుగా ప్రశ్నావళిని ఉపయోగించండి';

  @override
  String get capIntroTitle => 'వాయిస్, వీడియో చెక్-ఇన్';

  @override
  String get capIntroBody =>
      'సమాధానాలను ట్యాప్ చేయడానికి బదులు ఒక నిమిషం మాట్లాడండి. కొందరికి విషయాలు ఎలా ఉన్నాయో చెప్పడమే సులువుగా అనిపిస్తుంది.';

  @override
  String get capStepConsent => 'సమ్మతి';

  @override
  String get capVoiceNeeded =>
      'ఈ చెక్-ఇన్‌కు వాయిస్ రికార్డింగ్ అవసరం. ప్రశ్నావళి కూడా అంతే బాగా పని చేస్తుంది.';

  @override
  String get capAgreeContinue => 'అంగీకరించి కొనసాగండి';

  @override
  String get capConsentTitle => 'ఏం రికార్డ్ చేయాలో మీరే నిర్ణయిస్తారు';

  @override
  String get capConsentBody =>
      'మొదటి ఎంపిక మాత్రమే అవసరం. వీటిలో దేనినైనా తర్వాత సెట్టింగ్స్‌లో మార్చుకోవచ్చు.';

  @override
  String get capHowItWorks => 'ఇది ఎలా పని చేస్తుంది';

  @override
  String get capHowStep1 => 'ఏం రికార్డ్ చేయాలో దానికి సమ్మతి ఇవ్వండి';

  @override
  String get capHowStep2 => 'మైక్రోఫోన్, కెమెరా త్వరిత తనిఖీ';

  @override
  String get capHowStep3 =>
      'రెండు ప్రశ్నలకు గట్టిగా సమాధానం చెప్పండి, ఒక్కొక్కటి సుమారు ఒక నిమిషం';

  @override
  String get capHowStep4 =>
      'చిన్న సారాంశం చదివి, దాన్ని ఉంచండి లేదా తొలగించండి';

  @override
  String get capAssessmentsLink => 'అసెస్‌మెంట్‌లు';

  @override
  String get capWhatNext => 'తర్వాత ఏమిటి';

  @override
  String get careNoTimesSoon => 'త్వరలో సమయాలు లేవు';

  @override
  String get careScopeCardPsychiatrist =>
      'అంచనా వేయగలరు, నిర్ధారించగలరు, మందులు రాయగలరు.';

  @override
  String get careScopeCardClinical => 'అంచనా, సైకోథెరపీ. మందులు రాయరు.';

  @override
  String get careScopeCardCounsellingPsych =>
      'జీవిత ఒత్తిడి, సంబంధాల కోసం టాకింగ్ థెరపీ. మందులు రాయరు.';

  @override
  String get careScopeCardCounsellor =>
      'మద్దతుగా కౌన్సెలింగ్. నిర్ధారణ చేయరు, మందులు రాయరు.';

  @override
  String get careExplainerPsychiatrist =>
      'అంచనా వేయగల, నిర్ధారించగల, మందులు రాయగల వైద్యులు. థెరపీ కూడా ఇవ్వవచ్చు.';

  @override
  String get careExplainerClinical =>
      'అంచనా వేయడంలో, CBT లాంటి క్రమబద్ధమైన సైకలాజికల్ థెరపీ ఇవ్వడంలో శిక్షణ పొందిన సైకాలజిస్ట్. మందులు రాయరు.';

  @override
  String get careExplainerCounsellingPsych =>
      'జీవిత ఒత్తిడి, సంబంధాలు, దుఃఖం, జీవితంలో మార్పుల కోసం టాకింగ్ థెరపీ ఇచ్చే సైకాలజిస్ట్. మందులు రాయరు; క్లినికల్ అంచనా అవసరమైతే వేరే నిపుణుల దగ్గరకు పంపుతారు.';

  @override
  String get careExplainerCounsellor =>
      'ప్రశాంతంగా, ఆచరణాత్మకంగా మాట్లాడుకునే అవకాశం ఇస్తారు. క్లినీషియన్ కాదు: నిర్ధారణ చేయరు, మందులు రాయరు; క్లినికల్ అంచనా అవసరమైతే వేరే నిపుణుల దగ్గరకు పంపుతారు.';

  @override
  String get careCanDoPsychiatrist =>
      'అంచనా వేయడం, నిర్ధారించడం, మందులు రాయడం. థెరపీ కూడా ఇవ్వవచ్చు.';

  @override
  String get careCanDoClinical =>
      'అంచనా వేయడం, క్రమబద్ధమైన సైకలాజికల్ థెరపీ ఇవ్వడం.';

  @override
  String get careCanDoCounsellingPsych =>
      'జీవిత ఒత్తిడి, సంబంధాలు, దుఃఖం కోసం టాకింగ్ థెరపీ.';

  @override
  String get careCanDoCounsellor =>
      'మీ మాట వినడం, మద్దతు ఇవ్వడం, విషయాలను ఆలోచించుకోవడంలో సహాయం చేయడం.';

  @override
  String get careCannotDoPsychiatrist =>
      'సాధారణంగా థెరపిస్ట్ కంటే తక్కువ, చిన్న ఫాలో-అప్‌లు ఉంటాయి.';

  @override
  String get careCannotDoClinical => 'మందులు రాయరు.';

  @override
  String get careCannotDoCounsellingPsych =>
      'మందులు రాయరు. క్లినికల్ అంచనా కోసం వేరే నిపుణుల దగ్గరకు పంపుతారు.';

  @override
  String get careCannotDoCounsellor =>
      'క్లినీషియన్ కాదు. నిర్ధారణ చేయరు, మందులు రాయరు.';

  @override
  String get careGoodWhenPsychiatrist =>
      'నిద్ర, మూడ్ లేదా ఆందోళన రోజువారీ జీవితాన్ని ప్రభావితం చేస్తున్నప్పుడు, లేదా మందుల గురించి మాట్లాడాలనుకున్నప్పుడు.';

  @override
  String get careGoodWhenClinical =>
      'కొన్ని సెషన్లలో మీ ప్యాటర్న్‌లను అర్థం చేసుకుని, నైపుణ్యాలు నేర్చుకోవాలనుకున్నప్పుడు.';

  @override
  String get careGoodWhenCounsellingPsych =>
      'జీవితంలో ఏదో బరువుగా అనిపిస్తూ, క్రమబద్ధంగా మాట్లాడుకునే అవకాశం కావాలనుకున్నప్పుడు.';

  @override
  String get careGoodWhenCounsellor =>
      'మీరు నిలదొక్కుకునే వరకు ఎవరైనా మీ మాట వినాలని అనుకున్నప్పుడు.';

  @override
  String get carePluralPsychiatrists => 'సైకియాట్రిస్ట్‌లు';

  @override
  String get carePluralClinical => 'క్లినికల్ సైకాలజిస్ట్‌లు';

  @override
  String get carePluralCounsellingPsych => 'కౌన్సెలింగ్ సైకాలజిస్ట్‌లు';

  @override
  String get carePluralCounsellors => 'కౌన్సెలర్లు';

  @override
  String get careQualificationMdPsychiatry => 'MD (సైకియాట్రీ)';

  @override
  String get careVerifiedRecently => 'ఇటీవల';

  @override
  String careTimeRange(String start, String end) {
    return '$start నుండి $end';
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
  String get careToday => 'ఈరోజు';

  @override
  String get careTomorrow => 'రేపు';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రోజుల్లో',
      one: '$count రోజులో',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => '24 గంటలు';

  @override
  String get careRefundPeriod => '5 నుండి 7 పని దినాలు';

  @override
  String get careWhenToday => 'ఈరోజు';

  @override
  String get careWhenThisWeek => 'ఈ వారం';

  @override
  String get careWhenEvenings => 'సాయంత్రాలు';

  @override
  String get careWhenWeekends => 'వారాంతాలు';

  @override
  String get careFeeAny => 'ఏ ఫీజు అయినా';

  @override
  String careFeeUpTo(String amount) {
    return '$amount వరకు';
  }

  @override
  String get careGenderWoman => 'మహిళ';

  @override
  String get careGenderMan => 'పురుషుడు';

  @override
  String get careShareResultsLabel => 'నా తాజా స్క్రీనింగ్ ఫలితాలు';

  @override
  String get careShareResultsDescription =>
      'పూర్తి చేసిన చెక్‌ల స్కోర్‌లు, బ్యాండ్‌లు. ఇవి స్క్రీనింగ్ ఫలితాలు, నిర్ధారణ కాదు.';

  @override
  String get careShareTrendsLabel => 'నా నాలుగు వారాల ట్రెండ్‌లు';

  @override
  String get careShareTrendsDescription => 'గత 28 రోజుల మూడ్, నిద్ర, అభ్యాసం.';

  @override
  String get careShareAiSummaryLabel => 'AI తోడు నుండి ఒక సారాంశం';

  @override
  String get careShareAiSummaryDescription =>
      'మీరు ముందుగా చదవగలిగే చిన్న సారాంశం. సంభాషణ మాత్రం ఎప్పుడూ షేర్ కాదు.';

  @override
  String get careShareNothing => 'ఏదీ షేర్ చేయలేదు';

  @override
  String get careShareResultsShort => 'తాజా స్క్రీనింగ్ ఫలితాలు';

  @override
  String get careShareTrendsShort => 'నాలుగు వారాల ట్రెండ్‌లు';

  @override
  String get careShareAiSummaryShort => 'AI తోడు సారాంశం';

  @override
  String get careListSeparator => ', ';

  @override
  String get careTabUpcoming => 'రాబోయేవి';

  @override
  String get careTabPast => 'గతంలోవి';

  @override
  String get careTabCancelled => 'రద్దయినవి';

  @override
  String get careRatingHelpful => 'ఉపయోగపడింది';

  @override
  String get careRatingMixed => 'పర్వాలేదు';

  @override
  String get careRatingNotHelpful => 'ఉపయోగపడలేదు';

  @override
  String careReviewWeekOf(String date) {
    return 'రివ్యూ · $date వారం';
  }

  @override
  String get careYourProfessional => 'మీ నిపుణులు';

  @override
  String get careProNotFoundTitle => 'ఈ నిపుణులను కనుగొనలేకపోయాం';

  @override
  String get careProNotFoundBody =>
      'వారు ఇప్పుడు కొత్త బుకింగ్‌లు తీసుకోకపోవచ్చు. సెర్చ్‌లో కనిపించే అందరూ వెరిఫై అయినవారు, అందుబాటులో ఉన్నవారు.';

  @override
  String get careFindAProfessional => 'నిపుణులను కనుగొనండి';

  @override
  String get careAppointmentsTitle => 'అపాయింట్‌మెంట్‌లు';

  @override
  String get careRemindersPrivacyNote =>
      'రిమైండర్‌లు మీ లాక్ స్క్రీన్‌పై నిపుణుల పేరును ఎప్పుడూ చూపించవు.';

  @override
  String get careAppointmentTitle => 'అపాయింట్‌మెంట్';

  @override
  String get careAppointmentNotFoundTitle =>
      'ఈ అపాయింట్‌మెంట్‌ను కనుగొనలేకపోయాం';

  @override
  String get careAppointmentNotFoundBody =>
      'దాన్ని మార్చి ఉండవచ్చు లేదా తీసివేసి ఉండవచ్చు.';

  @override
  String get careAllAppointments => 'అన్ని అపాయింట్‌మెంట్‌లు';

  @override
  String get careBookingTitle => 'బుకింగ్';

  @override
  String get careBookingClosePending =>
      'మూసివేయండి, బుకింగ్ పెండింగ్‌లో ఉంటుంది';

  @override
  String get careBookingBackToReview => 'రివ్యూకి తిరిగి వెళ్లండి';

  @override
  String get careViewAppointment => 'అపాయింట్‌మెంట్ చూడండి';

  @override
  String get careBackToHome => 'హోమ్‌కి తిరిగి వెళ్లండి';

  @override
  String get careYourAppointments => 'మీ అపాయింట్‌మెంట్‌లు';

  @override
  String get careFilters => 'ఫిల్టర్‌లు';

  @override
  String careFiltersOn(int count) {
    return 'ఫిల్టర్‌లు, $count ఆన్‌లో ఉన్నాయి';
  }

  @override
  String get careNoMatches => 'ఏవీ సరిపోలలేదు';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count వెరిఫైడ్ నిపుణులు',
      one: '$count వెరిఫైడ్ నిపుణులు',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote =>
      'ప్రతి నిపుణుల రిజిస్ట్రేషన్‌ను బుక్ చేసుకునే ముందే Mettafy తనిఖీ చేస్తుంది.';

  @override
  String get careRemoveFromSaved => 'సేవ్ చేసినవాటి నుండి తీసివేయండి';

  @override
  String get careSaveProfile => 'ప్రొఫైల్ సేవ్ చేయండి';

  @override
  String get careSavedToList => 'మీ లిస్ట్‌లో సేవ్ అయింది';

  @override
  String get careRemovedFromSaved => 'సేవ్ చేసినవాటి నుండి తీసివేశాం';

  @override
  String get careSeeAllAvailability => 'అన్ని అందుబాటు సమయాలు చూడండి';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return '$name రాసిన మీ కేర్ ప్లాన్. $dateన అప్‌డేట్ అయింది';
  }

  @override
  String get careYourCarePlan => 'మీ కేర్ ప్లాన్';

  @override
  String careWrittenByUpdated(String name, String date) {
    return 'రాసినవారు $name · $dateన అప్‌డేట్ అయింది';
  }

  @override
  String get careOfflineTitle => 'మీరు ఆఫ్‌లైన్‌లో ఉన్నారు';

  @override
  String get careLoadFailedTitle => 'దీన్ని లోడ్ చేయలేకపోయాం';

  @override
  String get careCheckConnection =>
      'మీ కనెక్షన్ చెక్ చేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get careAppointmentMissingTitle =>
      'ఆ అపాయింట్‌మెంట్‌ను కనుగొనలేకపోయాం';

  @override
  String get careAppointmentMissingBody =>
      'దాన్ని రద్దు చేసి ఉండవచ్చు లేదా మార్చి ఉండవచ్చు.';

  @override
  String get careSearchHint => 'పేరు, భాష లేదా సమస్య';

  @override
  String get careSearchLabel => 'పేరు, భాష లేదా సమస్యతో వెతకండి';

  @override
  String get careTypeOfProfessional => 'నిపుణుల రకం';

  @override
  String get careKindAll => 'అందరూ';

  @override
  String get careClearFilters => 'ఫిల్టర్‌లు తీసివేయండి';

  @override
  String get careClear => 'తీసివేయండి';

  @override
  String get careCredentialsVerified => 'అర్హతలు వెరిఫై అయ్యాయి';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name, $kind. $scope తదుపరి: $next. $languages. $fee';
  }

  @override
  String careKindQualification(String kind, String qualification) {
    return '$kind · $qualification';
  }

  @override
  String careNextSlot(String time) {
    return 'తదుపరి: $time';
  }

  @override
  String get careKindGuideCardSemantics =>
      'ఎవరిని కలవాలో తెలియడం లేదా? ఒక్కో రకం నిపుణులు ఏం చేయగలరు, ఏం చేయలేరు';

  @override
  String get careNotSureWhoToSee => 'ఎవరిని కలవాలో తెలియడం లేదా?';

  @override
  String get careKindGuideCardBody =>
      'ఒక్కో రకం నిపుణులు ఏం చేయగలరు, ఏం చేయలేరు';

  @override
  String get careKindGuideTitle => 'నాకు ఏ నిపుణులు సరైనవారు?';

  @override
  String get careKindGuideIntro =>
      'వీరిలో ఎవరినైనా కలవడం మంచి మొదటి అడుగే. మీకు ఖచ్చితంగా తెలియకపోతే, కౌన్సెలర్ లేదా సైకాలజిస్ట్ నిర్ణయించుకోవడంలో సహాయం చేసి, అవసరమైతే వేరే నిపుణుల దగ్గరకు పంపుతారు.';

  @override
  String get careClinician => 'క్లినీషియన్';

  @override
  String get careNotAClinician => 'క్లినీషియన్ కాదు';

  @override
  String careSeeKind(String kinds) {
    return '$kindsను చూడండి';
  }

  @override
  String get careNeedHelpNowLead => 'ఇప్పుడే సహాయం కావాలా? ';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return 'ఇప్పుడే సహాయం ఉపయోగించండి, లేదా $crisisLineకి కాల్ చేయండి. ఇది ఉచితం, ఎప్పుడైనా అందుబాటులో ఉంటుంది.';
  }

  @override
  String get careFilterProfessional => 'నిపుణులు';

  @override
  String get careFilterConsultationType => 'కన్సల్టేషన్ రకం';

  @override
  String get careFilterLanguage => 'భాష';

  @override
  String get careFilterWhen => 'ఎప్పుడు';

  @override
  String get careFilterFee => 'ఒక్కో సెషన్ ఫీజు';

  @override
  String get careFilterPreferToSee => 'నేను కలవాలనుకుంటున్నది';

  @override
  String get careNoPreference => 'ప్రాధాన్యత లేదు';

  @override
  String get careClearAll => 'అన్నీ తీసివేయండి';

  @override
  String get careNoMatchesYet => 'ఇంకా ఏవీ సరిపోలలేదు';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count మంది నిపుణులను చూపించండి',
      one: '$count నిపుణులను చూపించండి',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return '“$query”కి ఏదీ సరిపోలలేదు. పేరు, భాష లేదా నిద్ర లాంటి సమస్యతో ప్రయత్నించండి.';
  }

  @override
  String careNoResultsFilters(String filters) {
    return '$filters అన్నీ కలిపి ఈ వారం ఎవరూ దొరకలేదు. ఒక ఫిల్టర్‌ను కాస్త సడలిస్తే సాధారణంగా సహాయపడుతుంది.';
  }

  @override
  String get careNoResultsTitle => 'ఈ ఫిల్టర్‌లన్నింటికీ సరిపోయేవారు ఎవరూ లేరు';

  @override
  String get careClearSearch => 'సెర్చ్ తీసివేయండి';

  @override
  String careRemoveFilter(String filter) {
    return '“$filter” తీసివేయండి';
  }

  @override
  String get careClearAllFilters => 'అన్ని ఫిల్టర్‌లు తీసివేయండి';

  @override
  String careListAnd(String items, String last) {
    return '$items, $last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రివ్యూలు',
      one: '$count రివ్యూ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years సంవత్సరాల',
      one: '$years సంవత్సరం',
    );
    return '$rating · $_temp0 · $_temp1 అనుభవం';
  }

  @override
  String careWhatKindDoes(String kind) {
    return '$kind ఏం చేస్తారు';
  }

  @override
  String get careCompareKinds => 'నిపుణుల రకాలను పోల్చండి';

  @override
  String get careCredentials => 'అర్హతలు';

  @override
  String get careQualification => 'విద్యార్హత';

  @override
  String get careRegistration => 'రిజిస్ట్రేషన్';

  @override
  String get careVerifiedByMettafy => 'Mettafy వెరిఫై చేసింది';

  @override
  String get careExperience => 'అనుభవం';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సంవత్సరాలు',
      one: '$count సంవత్సరం',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => 'భాషలు';

  @override
  String get careBasedIn => 'ఉండే ప్రాంతం';

  @override
  String careBasedInValue(String city) {
    return '$city · భారతదేశం అంతటా ఆన్‌లైన్‌లో కలుస్తారు';
  }

  @override
  String get careConsultations => 'కన్సల్టేషన్‌లు';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · $minutes నిమి';
  }

  @override
  String careFreeCancelBefore(String window) {
    return 'ప్రారంభానికి $window ముందు వరకు ఉచితంగా రద్దు చేయవచ్చు లేదా సమయం మార్చుకోవచ్చు.';
  }

  @override
  String get careAbout => 'గురించి';

  @override
  String get careNextAvailable => 'తదుపరి అందుబాటు';

  @override
  String get careNoOpenTimesThreeWeeks =>
      'రాబోయే మూడు వారాల్లో ఖాళీ సమయాలు లేవు.';

  @override
  String get careWhatPeopleSay => 'ఇతరులు ఏమంటున్నారు';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రివ్యూల',
      one: '$count రివ్యూ',
    );
    return '$_temp0 ఆధారంగా 5కి $rating రేటింగ్';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote =>
      'సెషన్ పూర్తి చేసినవారి నుండే రివ్యూలు వస్తాయి. పేర్లు ఎప్పుడూ చూపించం.';

  @override
  String careQuoted(String text) {
    return '“$text”';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return 'బుకింగ్ · $totalలో $stepవ దశ';
  }

  @override
  String careStepOf(int step, int total) {
    return '$totalలో $stepవ దశ';
  }

  @override
  String get careMorning => 'ఉదయం';

  @override
  String get careAfternoon => 'మధ్యాహ్నం';

  @override
  String get careEvening => 'సాయంత్రం';

  @override
  String get carePreviousWeek => 'గత వారం';

  @override
  String get careNextWeek => 'వచ్చే వారం';

  @override
  String get careDotMeansOpen =>
      'చుక్క ఉంటే ఆ రోజు ఖాళీ సమయాలు ఉన్నాయని అర్థం.';

  @override
  String careSlotJustBooked(String time) {
    return '$timeను ఇప్పుడే వేరొకరు బుక్ చేశారు';
  }

  @override
  String get careSlotJustBookedBody =>
      'మీ నుండి డబ్బు తీసుకోలేదు. కింద వేరే సమయం ఎంచుకోండి.';

  @override
  String get careDismiss => 'మూసివేయండి';

  @override
  String get careThatDidntWork => 'అది పని చేయలేదు';

  @override
  String careNoTimesLeftOn(String weekday) {
    return '$weekdayన సమయాలు మిగల్లేదు';
  }

  @override
  String get carePickDayWithDot =>
      'చుక్క ఉన్న రోజును ఎంచుకోండి, లేదా వచ్చే వారం చూడండి.';

  @override
  String get careTimesInIst =>
      'సమయాలు మీ టైమ్ జోన్ అయిన ఇండియన్ స్టాండర్డ్ టైమ్‌లో చూపిస్తున్నాం.';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time, బుక్ అయింది';
  }

  @override
  String get careShareBeforeSession => 'సెషన్‌కు ముందు షేర్ చేయండి';

  @override
  String careShareConsentNote(String name) {
    return '$name ఏం చూడవచ్చో మీరే ఎంచుకుంటారు, ఎప్పుడైనా షేర్ చేయడం ఆపవచ్చు. Mettafy నుండి ఇంకేదీ షేర్ కాదు.';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => 'కన్సల్టేషన్ ఫీజు';

  @override
  String get careProSaving => 'Pro ఆదా';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => 'పన్నులు, ఛార్జీలు';

  @override
  String get careIncluded => 'కలిపే ఉంది';

  @override
  String get careYouPay => 'మీరు చెల్లించేది';

  @override
  String get careProSavingNote =>
      'ఈ ఆదాను Mettafy భరిస్తుంది: మీ నిపుణులకు వారి పూర్తి ఫీజు అందుతుంది.';

  @override
  String get carePaymentPending => 'పేమెంట్ పెండింగ్‌లో ఉంది';

  @override
  String get careStatusCancelled => 'రద్దయింది';

  @override
  String get careStatusCompleted => 'పూర్తయింది';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · $minutes నిమి · $name';
  }

  @override
  String get careCheckPayment => 'పేమెంట్ చెక్ చేయండి';

  @override
  String get careJoinNow => 'ఇప్పుడే చేరండి';

  @override
  String careJoinOpensBefore(int minutes) {
    return '$minutes నిమి ముందు చేరే అవకాశం తెరుచుకుంటుంది';
  }

  @override
  String get careDetails => 'వివరాలు';

  @override
  String get careBookAgain => 'మళ్లీ బుక్ చేయండి';

  @override
  String get careGiveFeedback => 'ఫీడ్‌బ్యాక్ ఇవ్వండి';

  @override
  String get careBookAnotherTime => 'వేరే సమయం బుక్ చేయండి';

  @override
  String get careEmptyUpcomingTitle => 'ఇంకా ఏదీ బుక్ చేయలేదు';

  @override
  String get careEmptyUpcomingBody =>
      'మీరు కన్సల్టేషన్ బుక్ చేసినప్పుడు అది ఇక్కడ కనిపిస్తుంది, మొదలయ్యే ముందు రిమైండర్ కూడా వస్తుంది.';

  @override
  String get careEmptyPastTitle => 'గత కన్సల్టేషన్‌లు లేవు';

  @override
  String get careEmptyPastBody => 'మీరు తీసుకున్న సెషన్లు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get careEmptyCancelledTitle => 'ఏదీ రద్దు కాలేదు';

  @override
  String get careEmptyCancelledBody =>
      'రద్దయిన అపాయింట్‌మెంట్‌లు, వాటి రీఫండ్‌లు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get careChooseTimeToContinue => 'కొనసాగడానికి సమయం ఎంచుకోండి';

  @override
  String get careConfirmNewTime => 'కొత్త సమయాన్ని కన్ఫర్మ్ చేయండి';

  @override
  String carePayAndConfirm(String amount) {
    return '$amount చెల్లించి కన్ఫర్మ్ చేయండి';
  }

  @override
  String get careContinue => 'కొనసాగించండి';

  @override
  String get carePayOnWeb => 'ప్రస్తుతానికి వెబ్‌లో చెల్లించండి.';

  @override
  String get carePaymentsUnavailable =>
      'ప్రస్తుతం పేమెంట్‌లు అందుబాటులో లేవు. మీ నుండి ఏమీ తీసుకోలేదు.';

  @override
  String careMoveAppointmentWith(String name) {
    return '$nameతో మీ అపాయింట్‌మెంట్ సమయం మార్చండి';
  }

  @override
  String careChooseTimeWith(String name) {
    return '$nameతో సమయం ఎంచుకోండి';
  }

  @override
  String careCurrently(String when) {
    return 'ప్రస్తుతం $when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return 'ప్రారంభానికి $window ముందు వరకు సమయం మార్చుకోవడం ఉచితం.';
  }

  @override
  String careWhatShouldSee(String name) {
    return '$name ఏం చూడాలని మీరు అనుకుంటున్నారు?';
  }

  @override
  String careShareStepIntro(String name) {
    return 'మీరు ఇక్కడ ఆన్ చేసినవి మాత్రమే, ఈ కన్సల్టేషన్ కోసం మాత్రమే $name చూస్తారు. షేర్ చేయడం మీ ఇష్టం; ఏ విధంగానైనా సెషన్ జరుగుతుంది.';
  }

  @override
  String get careNeverShared => 'ఎప్పుడూ షేర్ కానివి';

  @override
  String get careNeverSharedAi => 'AI తోడుతో మీ సంభాషణలు';

  @override
  String get careNeverSharedJournal => 'జర్నల్ ఎంట్రీలు, వాయిస్ రికార్డింగ్‌లు';

  @override
  String get careNeverSharedOther =>
      'ఇతర అపాయింట్‌మెంట్‌లకు సంబంధించినవి ఏవైనా';

  @override
  String get careNoteLabel =>
      'ఏదైనా విషయం గురించి మాట్లాడాలనుకుంటున్నారా? (ఐచ్ఛికం)';

  @override
  String get careNoteHint =>
      'ఉదాహరణకు: ఒక డెడ్‌లైన్ తర్వాత నుండి నిద్ర కష్టంగా ఉంది';

  @override
  String get careNoteHelper =>
      'ఇది మీకు మాత్రమే. మీకు గుర్తుండేలా మీ అపాయింట్‌మెంట్‌లో చూపిస్తాం.';

  @override
  String get careCheckNewTime => 'కొత్త సమయం చెక్ చేయండి';

  @override
  String get careReviewAndPay => 'రివ్యూ చేసి చెల్లించండి';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · $minutes నిమి';
  }

  @override
  String careMovingFrom(String when) {
    return '$when నుండి మారుస్తున్నాం';
  }

  @override
  String careSharingWith(String name) {
    return '$nameతో షేర్ చేస్తున్నారు';
  }

  @override
  String get careChange => 'మార్చండి';

  @override
  String careProEndsBeforeSession(String date) {
    return 'మీ Pro ప్లాన్ ఈ సెషన్ కంటే ముందే, $dateన ముగుస్తుంది. మీరు ఇప్పుడే చెల్లిస్తున్నందువల్ల డిస్కౌంట్ వర్తిస్తుంది.';
  }

  @override
  String get carePayWith => 'దీనితో చెల్లించండి';

  @override
  String get careRazorpayCheckout => 'Razorpay సురక్షిత చెక్అవుట్';

  @override
  String get carePayDemoNote =>
      'పేమెంట్‌లు డెమో మోడ్‌లో ఉన్నాయి. పేమెంట్ ఎలా ముగియాలో మీరే ఎంచుకుంటారు; ఏమీ వసూలు చేయం.';

  @override
  String get carePayWebOnlyNote =>
      'ప్రస్తుతానికి వెబ్‌లో చెల్లించండి. Razorpay చెక్అవుట్ Mettafy బ్రౌజర్ వెర్షన్‌లో తెరుచుకుంటుంది.';

  @override
  String get carePayRazorpayNote =>
      'కార్డ్, UPI, నెట్ బ్యాంకింగ్ లేదా వాలెట్. పేమెంట్ వివరాలను మీరు Razorpayలోనే ఎంటర్ చేస్తారు, Mettafyలో ఎప్పుడూ కాదు.';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return 'మీరు చెల్లించే వరకు మీ స్లాట్ $minutes నిమిషాలు రిజర్వ్‌లో ఉంటుంది.';
  }

  @override
  String get careAddedToCalendar =>
      'మీ క్యాలెండర్‌కి జోడించాం. ఈవెంట్ పేరు కేవలం “అపాయింట్‌మెంట్” అని ఉంటుంది.';

  @override
  String get careTryAnotherMethod => 'వేరే పద్ధతి ప్రయత్నించండి';

  @override
  String get careTryAgain => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get carePaymentFailedTitle => 'పేమెంట్ జరగలేదు';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return 'మీ నుండి డబ్బు తీసుకోలేదు. $nameతో మీ స్లాట్ ఇంకా $minutes నిమిషాలు రిజర్వ్‌లో ఉంటుంది.';
  }

  @override
  String get carePaymentConfirmingTitle => 'పేమెంట్ కన్ఫర్మ్ అవుతోంది';

  @override
  String get carePaymentConfirmingBody =>
      'దీనికి ఒక నిమిషం వరకు పట్టవచ్చు. దయచేసి ఈ స్క్రీన్‌ను తెరిచే ఉంచండి; మీ స్లాట్ రిజర్వ్‌లో ఉంది.';

  @override
  String get careCheckStatus => 'స్టేటస్ చెక్ చేయండి';

  @override
  String get careNeedHelpWithPayment => 'పేమెంట్‌లో సహాయం కావాలా?';

  @override
  String get careHelpWithPayment => 'పేమెంట్‌లో సహాయం';

  @override
  String get careHelpWithPaymentBody =>
      'మీ ఖాతా నుండి డబ్బు కట్ అయినా, గంటలోపు బుకింగ్ కన్ఫర్మ్ కాకపోతే, అది ఆటోమేటిక్‌గా రీఫండ్ అవుతుంది. మీరు చెల్లించిన సమయంతో సెట్టింగ్స్ నుండి సపోర్ట్‌కి కూడా రాయవచ్చు.';

  @override
  String careMovedTo(String weekday, String time) {
    return '$weekday, $timeకి మార్చాం';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when. $nameకి తెలియజేశాం. మీరు షేర్ చేయడానికి ఎంచుకున్నవన్నీ అలాగే ఉంటాయి.';
  }

  @override
  String get careAddToCalendar => 'క్యాలెండర్‌కి జోడించండి';

  @override
  String get careYouAreBooked => 'మీ బుకింగ్ అయింది';

  @override
  String get careBookedBody =>
      'వివరాలను మీ ఈమెయిల్‌కి పంపాం. అపాయింట్‌మెంట్ గురించి ఏదీ మీ లాక్ స్క్రీన్‌పై కనిపించదు.';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · $minutes నిమి';
  }

  @override
  String careSharingSummary(String items) {
    return 'షేర్ చేస్తున్నవి: $items';
  }

  @override
  String get careStatusConfirmed => 'కన్ఫర్మ్ అయింది';

  @override
  String get carePaymentHeldBody =>
      'మీ స్లాట్ రిజర్వ్‌లో ఉంది. దీనికి ఒక నిమిషం వరకు పట్టవచ్చు; కన్ఫర్మ్ అయిన వెంటనే మీకు తెలియజేస్తాం.';

  @override
  String get carePaymentReceived => 'పేమెంట్ అందింది. మీ బుకింగ్ అయింది.';

  @override
  String get carePaymentStillConfirming =>
      'ఇంకా కన్ఫర్మ్ అవుతోంది. మీకు తెలియజేస్తాం.';

  @override
  String careRangeMode(String range, String mode) {
    return '$range · $mode';
  }

  @override
  String careKindLanguages(String kind, String languages) {
    return '$kind · $languages';
  }

  @override
  String get careJoinAfterPayment =>
      'పేమెంట్ కన్ఫర్మ్ అయ్యాక చేరే అవకాశం తెరుచుకుంటుంది';

  @override
  String get careJoinConsultation => 'కన్సల్టేషన్‌లో చేరండి';

  @override
  String careJoinOpensAt(String time) {
    return '$timeకి చేరే అవకాశం తెరుచుకుంటుంది';
  }

  @override
  String get careTestCameraMic => 'కెమెరా, మైక్రోఫోన్ టెస్ట్ చేయండి';

  @override
  String get careBeforeYouJoin => 'చేరే ముందు';

  @override
  String get careNoteWhatToTalkAbout =>
      'మీరు ఏం మాట్లాడాలనుకుంటున్నారో నోట్ రాసుకోండి';

  @override
  String careYourNoteValue(String note) {
    return 'మీ నోట్: $note';
  }

  @override
  String get careHowToPrepare => 'ఎలా సిద్ధం కావాలి';

  @override
  String get careReschedule => 'సమయం మార్చండి';

  @override
  String get careCancel => 'రద్దు చేయండి';

  @override
  String get careCancelAppointment => 'అపాయింట్‌మెంట్ రద్దు చేయండి';

  @override
  String careFreeCancelUntil(String when) {
    return '$when వరకు ఉచితంగా రద్దు చేయవచ్చు లేదా సమయం మార్చుకోవచ్చు. ఆ తర్వాత ఫీజు రీఫండ్ కాదు.';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return 'ప్రారంభానికి $window లోపు ఉంది, కాబట్టి ఇప్పుడు రద్దు చేస్తే ఫీజు రీఫండ్ కాదు. ఒకసారి సమయం మార్చుకోవచ్చు.';
  }

  @override
  String get careLockScreenNote =>
      'ఈ అపాయింట్‌మెంట్ గురించి ఏదీ మీ లాక్ స్క్రీన్‌పై కనిపించదు. రిమైండర్‌లలో కేవలం “మీకు ఒక అపాయింట్‌మెంట్ ఉంది” అని మాత్రమే ఉంటుంది.';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · $minutes నిమి';
  }

  @override
  String get careHowWasIt => 'ఎలా జరిగింది?';

  @override
  String get careThanksForFeedback => 'మీ ఫీడ్‌బ్యాక్‌కి ధన్యవాదాలు';

  @override
  String get careBookFollowUp => 'ఫాలో-అప్ బుక్ చేయండి';

  @override
  String get careWhatYouShared => 'మీరు షేర్ చేసినవి';

  @override
  String get careNothingIsShared => 'ఏదీ షేర్ కావడం లేదు';

  @override
  String careStillShared(String items) {
    return 'ఇంకా షేర్ అవుతున్నవి: $items';
  }

  @override
  String get careStop => 'ఆపండి';

  @override
  String careNoLongerSees(String name) {
    return 'మీరు షేర్ చేసినవి ఇక $name చూడలేరు.';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return '$name ఇచ్చిన మీ కేర్ ప్లాన్';
  }

  @override
  String get careCancelledTitle => 'మీ అపాయింట్‌మెంట్ రద్దయింది';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$nameతో $when. మీ $amount రీఫండ్ $periodలో మీరు చెల్లించిన పద్ధతికే తిరిగి వస్తుంది.';
  }

  @override
  String get careTipQuietPlace =>
      'ప్రశాంతమైన, ప్రైవేట్ ప్రదేశం ఎంచుకోండి; వీలైతే హెడ్‌ఫోన్స్ వాడండి.';

  @override
  String get careTipWifi =>
      'వీలైతే Wi-Fiలో చేరండి. కనెక్షన్ బలహీనంగా ఉన్నా ఆడియో మాత్రమే బాగా పనిచేస్తుంది.';

  @override
  String get careTipJotDown =>
      'మీరు ఎక్కువగా మాట్లాడాలనుకునే రెండు మూడు విషయాలు రాసుకోండి.';

  @override
  String get careTipMedicines =>
      'అవసరమైతే, మీరు వాడే మందుల లిస్ట్ దగ్గర ఉంచుకోండి.';

  @override
  String careNothingPreparedOk(String name) {
    return 'ఏమీ సిద్ధం చేసుకోకుండా వచ్చినా పర్వాలేదు. $name సంభాషణను నడిపిస్తారు.';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text. $action';
  }

  @override
  String careWhatCanSee(String name) {
    return '$name ఏం చూడగలరు';
  }

  @override
  String careManageSharingBody(String name) {
    return 'మీరు ఏదైనా ఆఫ్ చేసిన వెంటనే $nameకి దాని యాక్సెస్ పోతుంది. వారు రాసే క్లినికల్ నోట్స్ వారివి; మీరు షేర్ చేసేవి మీవే.';
  }

  @override
  String get careDone => 'పూర్తయింది';

  @override
  String get careStopSharingEverything => 'అన్నీ షేర్ చేయడం ఆపండి';

  @override
  String get careStarterSleep => 'ఈమధ్య నిద్ర కష్టంగా ఉంది';

  @override
  String get careStarterWorry => 'పని తర్వాత ఆందోళన';

  @override
  String get careStarterMedication => 'మందుల గురించి ప్రశ్నలు';

  @override
  String get careStarterScreening => 'స్క్రీనింగ్ ఫలితం అర్థం ఏమిటి';

  @override
  String get careWhatToTalkAbout => 'మీరు ఏం మాట్లాడాలనుకుంటున్నారు?';

  @override
  String get careNotePrivate =>
      'ఈ నోట్ మీకు మాత్రమే. కావాలంటే సెషన్‌లో ప్రస్తావించండి.';

  @override
  String get careYourNote => 'మీ నోట్';

  @override
  String get careNoteFewWords => 'కొన్ని మాటలు చాలు';

  @override
  String get careSaveNote => 'నోట్ సేవ్ చేయండి';

  @override
  String get careNoteSaved => 'నోట్ సేవ్ అయింది';

  @override
  String get careCancelThisTitle => 'ఈ అపాయింట్‌మెంట్ రద్దు చేయాలా?';

  @override
  String careCancelRefundBody(String amount) {
    return 'మీరు ఉచిత రద్దు గడువులోనే ఉన్నారు, కాబట్టి $amount మీరు చెల్లించిన పద్ధతికే రీఫండ్ అవుతుంది.';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return 'ప్రారంభానికి $window కంటే తక్కువ సమయం ఉంది, కాబట్టి ఫీజు రీఫండ్ కాదు. ఒకసారి సమయం మార్చుకోవడం ఇప్పటికీ ఉచితం.';
  }

  @override
  String get careKeepAppointment => 'నా అపాయింట్‌మెంట్ ఉంచండి';

  @override
  String get careRescheduleInstead => 'బదులుగా సమయం మార్చండి';

  @override
  String get careCancelFailed =>
      'దీన్ని రద్దు చేయలేకపోయాం. కాసేపట్లో మళ్లీ ప్రయత్నించండి.';

  @override
  String careCancelDone(String name) {
    return 'అపాయింట్‌మెంట్ రద్దయింది. $nameకి తెలియజేశాం.';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return 'ప్రతి కన్సల్టేషన్‌కు $minutes నిమిషాల ముందు చేరే అవకాశం తెరుచుకుంటుంది. ఒక్కో నిపుణులు ఏం చూడవచ్చో మీరే నిర్ణయిస్తారు.';
  }

  @override
  String get careCarePlan => 'కేర్ ప్లాన్';

  @override
  String get careAppointmentNotFoundBodyWeb =>
      'దాన్ని మార్చి ఉండవచ్చు లేదా తీసివేసి ఉండవచ్చు. మీ ఇతర అపాయింట్‌మెంట్‌లు కింద ఉన్నాయి.';

  @override
  String get careBook => 'బుక్';

  @override
  String get careBackToProfile => 'ప్రొఫైల్‌కి తిరిగి వెళ్లండి';

  @override
  String get careBack => 'వెనక్కి';

  @override
  String get careYourBooking => 'మీ బుకింగ్';

  @override
  String get careSummaryWhen => 'ఎప్పుడు';

  @override
  String get careNotChosenYet => 'ఇంకా ఎంచుకోలేదు';

  @override
  String get careSummaryConsultation => 'కన్సల్టేషన్';

  @override
  String get careSummarySharing => 'షేరింగ్';

  @override
  String get careFindWebSubtitle =>
      'సైకియాట్రిస్ట్‌లు, సైకాలజిస్ట్‌లు, కౌన్సెలర్లు—అందరూ వెరిఫై అయినవారే. ప్రతి ప్రొఫైల్‌లో ఆ నిపుణులు ఏం చేయగలరో, ఏం చేయలేరో ఉంటుంది.';

  @override
  String careFiltersCount(int count) {
    return 'ఫిల్టర్‌లు · $count';
  }

  @override
  String carePreviewOf(String name) {
    return '$name ప్రివ్యూ';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · $minutes నిమి';
  }

  @override
  String get careViewFullProfile => 'పూర్తి ప్రొఫైల్ చూడండి';

  @override
  String get careNoPlanTitle => 'ఇంకా కేర్ ప్లాన్ లేదు';

  @override
  String get careNoPlanBody =>
      'కన్సల్టేషన్ తర్వాత, సైకియాట్రిస్ట్ లేదా సైకాలజిస్ట్ ఇక్కడ మీతో ఒక ప్లాన్ షేర్ చేయవచ్చు.';

  @override
  String carePlanWebSubtitle(String name) {
    return 'రాసినవారు $name. చదవడానికి మాత్రమే: దాన్ని పాటించడంలో Mettafy సహాయపడుతుంది, ఎప్పుడూ మార్చదు.';
  }

  @override
  String get careWrittenByClinician => 'మీ క్లినీషియన్ రాసినది';

  @override
  String get careReadOnly => 'చదవడానికి మాత్రమే';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · $dateన అప్‌డేట్ అయింది';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return 'ఈ ప్లాన్‌ను $name మాత్రమే మార్చగలరు. Mettafy, AI తోడు మీకు గుర్తు చేయగలవు, కానీ ఎప్పుడూ మార్చవు.';
  }

  @override
  String get careThePlan => 'ప్లాన్';

  @override
  String careInAuthorsWords(String name) {
    return '$name మాటల్లో';
  }

  @override
  String get careGoalsFourWeeks => 'రాబోయే నాలుగు వారాల లక్ష్యాలు';

  @override
  String get careFollowUpTasks => 'ఫాలో-అప్ పనులు';

  @override
  String careTasksDoneOf(int done, int total) {
    return 'మీ $totalలో $done పూర్తయ్యాయి';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {
      'true': ', పూర్తయింది',
      'other': '',
    });
    return '$title, మీ కోసం, $due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return 'మీరు · $due';
  }

  @override
  String careOpenTask(String title) {
    return '$title తెరవండి';
  }

  @override
  String careTaskTheirsSemantics(String title, String name, String due) {
    return '$title, $name కోసం, $due';
  }

  @override
  String careTaskNameDue(String name, String due) {
    return '$name · $due';
  }

  @override
  String get careTickingNote =>
      'పనిని టిక్ చేస్తే మీ ప్రోగ్రెస్ ట్రాక్ అవుతుంది. ప్లాన్ మారదు.';

  @override
  String get careNextReview => 'తదుపరి రివ్యూ';

  @override
  String careReviewNotBooked(String when) {
    return '$when · ఇంకా బుక్ చేయలేదు';
  }

  @override
  String careBookedFor(String when) {
    return '$whenకి బుక్ అయింది';
  }

  @override
  String get careFindATime => 'సమయం వెతకండి';

  @override
  String get careBetweenSessions => 'సెషన్ల మధ్యలో';

  @override
  String get careHelpNow => 'ఇప్పుడే సహాయం';

  @override
  String get careQuestionsAboutPlan =>
      'ప్లాన్ గురించి ప్రశ్నలు ఉన్నాయా? మీ తదుపరి కన్సల్టేషన్‌లో అడగండి.';

  @override
  String get careLeaveConsultationTitle => 'కన్సల్టేషన్ నుండి బయటకు వెళ్లాలా?';

  @override
  String careLeaveConsultationBody(String time) {
    return '$time వరకు మీ అపాయింట్‌మెంట్ నుండి మళ్లీ చేరవచ్చు.';
  }

  @override
  String get careStay => 'ఉండండి';

  @override
  String get careLeave => 'బయటకు వెళ్లండి';

  @override
  String get careYourCameraPreview => 'మీ కెమెరా ప్రివ్యూ';

  @override
  String get careCameraNotAvailable => 'కెమెరా అందుబాటులో లేదు';

  @override
  String get careStartingCamera => 'మీ కెమెరా ఆన్ అవుతోంది…';

  @override
  String get careCameraIsOff => 'కెమెరా ఆఫ్‌లో ఉంది';

  @override
  String get careCouldntConnect => 'మిమ్మల్ని కనెక్ట్ చేయలేకపోయాం';

  @override
  String get careCameraNotWorkingTitle => 'మీ కెమెరా పని చేయడం లేదు';

  @override
  String careCameraNotWorkingBody(String name) {
    return 'దాన్ని సరిచేసుకునే వరకు ఆడియోతో మాత్రమే చేరవచ్చు. మీరు ఆడియోలో ఉన్నారని $nameకి తెలియజేస్తాం.';
  }

  @override
  String get careCheckCameraMic => 'మీ కెమెరా, మైక్రోఫోన్ చెక్ చేయండి';

  @override
  String get careReadyToJoin => 'చేరడానికి సిద్ధమేనా?';

  @override
  String get careDeviceCheckNote =>
      'ఏదీ రికార్డ్ కాదు, ఎక్కడికీ పంపించం. ఇది మీ డివైజ్‌లను మాత్రమే చెక్ చేస్తుంది.';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$nameతో $when. సెషన్లు ఎప్పుడూ రికార్డ్ కావు.';
  }

  @override
  String get careMicPickingUp => 'మైక్రోఫోన్ శబ్దాన్ని గ్రహిస్తోంది';

  @override
  String get careMicIsOff => 'మైక్రోఫోన్ ఆఫ్‌లో ఉంది';

  @override
  String get careMuteMic => 'మైక్రోఫోన్ మ్యూట్ చేయండి';

  @override
  String get careUnmuteMic => 'మైక్రోఫోన్ అన్‌మ్యూట్ చేయండి';

  @override
  String get careTurnCameraOff => 'కెమెరా ఆఫ్ చేయండి';

  @override
  String get careTurnCameraOn => 'కెమెరా ఆన్ చేయండి';

  @override
  String get careJoinWithAudio => 'ఆడియోతో చేరండి';

  @override
  String get careTestCameraAgain => 'కెమెరాను మళ్లీ టెస్ట్ చేయండి';

  @override
  String get careEverythingWorks => 'అన్నీ పనిచేస్తున్నాయి';

  @override
  String get careMyCameraNotWorking => 'నా కెమెరా పని చేయడం లేదు';

  @override
  String get careClose => 'మూసివేయండి';

  @override
  String get careDeviceCheck => 'డివైజ్ చెక్';

  @override
  String get careVideoConsultation => 'వీడియో కన్సల్టేషన్';

  @override
  String get careNetGood => 'కనెక్షన్ బాగుంది';

  @override
  String get careNetWeak => 'కనెక్షన్ బలహీనంగా ఉంది';

  @override
  String get careNetReconnecting => 'మళ్లీ కనెక్ట్ అవుతోంది';

  @override
  String carePrivateSessionElapsed(String clock) {
    return 'ప్రైవేట్ సెషన్, $clock గడిచింది';
  }

  @override
  String get carePrivateSession => 'ప్రైవేట్ సెషన్';

  @override
  String carePrivateClock(String clock) {
    return 'ప్రైవేట్ · $clock';
  }

  @override
  String get carePrivate => 'ప్రైవేట్';

  @override
  String careNetSemantics(String status) {
    return '$status. కనెక్షన్ వివరాలు';
  }

  @override
  String careVideoOf(String name) {
    return '$name వీడియో';
  }

  @override
  String carePeerLeft(String name) {
    return '$name కాల్ నుండి వెళ్లిపోయారు';
  }

  @override
  String carePeerTold(String name) {
    return 'మీరు ఇక్కడ ఉన్నారని $nameకి తెలియజేశాం';
  }

  @override
  String get careConnecting => 'కనెక్ట్ అవుతోంది…';

  @override
  String carePeerMutedCamOff(String name) {
    return '$name మ్యూట్‌లో ఉన్నారు · కెమెరా ఆఫ్';
  }

  @override
  String get careCameraOff => 'కెమెరా ఆఫ్';

  @override
  String careStayHereRejoin(String name, String time) {
    return 'ఇక్కడే ఉండండి: $time వరకు $name మళ్లీ చేరవచ్చు.';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return 'మీరు వెయిటింగ్ రూమ్‌లో ఉన్నారు. $timeకి $name మిమ్మల్ని లోపలికి అనుమతిస్తారు.';
  }

  @override
  String get careYourCameraIsOff => 'మీ కెమెరా ఆఫ్‌లో ఉంది';

  @override
  String get careYou => 'మీరు';

  @override
  String get careYouAreMuted => 'మీరు మ్యూట్‌లో ఉన్నారు';

  @override
  String get careCloseChat => 'చాట్ మూసివేయండి';

  @override
  String get careOpenChat => 'చాట్ తెరవండి';

  @override
  String get careLeaveConsultation => 'కన్సల్టేషన్ నుండి బయటకు వెళ్లండి';

  @override
  String get careLeaveWaitingRoom => 'వెయిటింగ్ రూమ్ నుండి బయటకు వెళ్లండి';

  @override
  String get careSlowConnectionTitle => 'కనెక్షన్ నెమ్మదిగా ఉంది';

  @override
  String get careSlowConnectionBody =>
      'వీడియో ఆగిపోవచ్చు. బలహీనమైన కనెక్షన్‌లో ఆడియో మాత్రమే బాగా పనిచేస్తుంది.';

  @override
  String get careAudioOnly => 'ఆడియో మాత్రమే';

  @override
  String get careOnAudio => 'ఆడియోలో';

  @override
  String get careConnectionProblem => 'కనెక్షన్ సమస్య';

  @override
  String careChatNotReady(String name) {
    return '$name చేరిన కాసేపటికి చాట్ కనెక్ట్ అవుతుంది. కొద్దిసేపట్లో మళ్లీ ప్రయత్నించండి.';
  }

  @override
  String get careConnection => 'కనెక్షన్';

  @override
  String get careNetGoodBody =>
      'మీ కనెక్షన్ బాగుంది. వీడియో, ఆడియో స్పష్టంగా ఉండాలి.';

  @override
  String get careNetWeakBody =>
      'మీ కనెక్షన్ నెమ్మదిగా ఉంది. వీడియో ఆగిపోవచ్చు; ఆడియో మాత్రమేకి మారితే సాధారణంగా సహాయపడుతుంది.';

  @override
  String get careNetReconnectingBody =>
      'కాసేపు కనెక్షన్ పోయింది, మళ్లీ కనెక్ట్ చేస్తున్నాం.';

  @override
  String get careSwitchToAudio => 'ఆడియో మాత్రమేకి మారండి';

  @override
  String get careTurnVideoOn => 'వీడియో మళ్లీ ఆన్ చేయండి';

  @override
  String get careReconnectingEllipsis => 'మళ్లీ కనెక్ట్ అవుతోంది…';

  @override
  String get careReconnectingBody =>
      'మీరు ఇంకా సెషన్‌లోనే ఉన్నారు. దీనికి సాధారణంగా కొన్ని సెకన్లు పడుతుంది; పోయిన సమయాన్ని లెక్కలోకి తీసుకోం.';

  @override
  String get careLeaveInstead => 'బదులుగా బయటకు వెళ్లండి';

  @override
  String careFeedbackTitle(String name) {
    return '$nameతో మీ సెషన్ ఎలా జరిగింది?';
  }

  @override
  String careFeedbackIntro(String name) {
    return 'మీ సమాధానం Mettafyకి వెళ్తుంది, పేరుతో $nameకి కాదు.';
  }

  @override
  String get careFeedbackRatingGroup => 'సెషన్ ఎలా జరిగింది';

  @override
  String get careFeedbackCommentLabel => 'మాకు ఇంకేమైనా చెప్పాలనుకుంటున్నారా?';

  @override
  String get careOptional => 'ఐచ్ఛికం';

  @override
  String careFollowUpSuggested(String name) {
    return 'రెండు వారాల్లో ఫాలో-అప్ చేయమని $name సూచించారు';
  }

  @override
  String get careCarePlanUnderAppointments =>
      'మీ కేర్ ప్లాన్ అపాయింట్‌మెంట్‌లలో ఉంది';

  @override
  String get careConcernSemantics =>
      'ఏదో సరిగా లేదనిపించింది. కేర్ టీమ్ నన్ను సంప్రదించమని అడగండి';

  @override
  String get careConcernTitle => 'ఏదో సరిగా లేదనిపించింది';

  @override
  String careConcernBody(String name) {
    return 'Mettafy కేర్ టీమ్ మిమ్మల్ని ప్రైవేట్‌గా సంప్రదిస్తుంది. ఎవరు చెప్పారో $nameకి తెలియజేయం.';
  }

  @override
  String get careSendFeedback => 'ఫీడ్‌బ్యాక్ పంపండి';

  @override
  String get careThankYou => 'ధన్యవాదాలు';

  @override
  String get careFeedbackThanksConcern =>
      'మీ ఫీడ్‌బ్యాక్ అందింది. ఒక పని దినంలోపు కేర్ టీమ్ నుండి ఎవరైనా మిమ్మల్ని సంప్రదిస్తారు.';

  @override
  String get careFeedbackThanks =>
      'మీ ఫీడ్‌బ్యాక్ Mettafyలో కేర్‌ను సురక్షితంగా, ఉపయోగకరంగా ఉంచడంలో సహాయపడుతుంది.';

  @override
  String get careViewCarePlan => 'కేర్ ప్లాన్ చూడండి';

  @override
  String get careSkip => 'స్కిప్ చేయండి';

  @override
  String get careSkipFeedback => 'ఫీడ్‌బ్యాక్ స్కిప్ చేయండి';

  @override
  String get commonLoading => 'లోడ్ అవుతోంది';

  @override
  String get commonLoadFailedTitle => 'దీన్ని లోడ్ చేయలేకపోయాం';

  @override
  String get commonLoadFailedBody => 'మీ కనెక్షన్ చూసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get commonRetry => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get commonClose => 'మూసివేయండి';

  @override
  String get commonCancel => 'రద్దు చేయండి';

  @override
  String get commonConfirm => 'నిర్ధారించండి';

  @override
  String get commonCompanionTyping => 'తోడు టైప్ చేస్తోంది';

  @override
  String get commonScreenBeingBuilt => 'ఈ స్క్రీన్ ఇంకా తయారవుతోంది.';

  @override
  String commonNumberCopied(String number) {
    return '$number కాపీ అయింది. మీ ఫోన్ నుండి కాల్ చేయండి.';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return '$name · $number కాపీ అయింది. మీ ఫోన్ నుండి కాల్ చేయండి.';
  }

  @override
  String get commonMoodPrompt => 'ఇప్పుడు మీరు ఎలా ఉన్నారు?';

  @override
  String get commonGetHelpNow => 'ఇప్పుడే సహాయం పొందండి';

  @override
  String get shellNotFoundGoStart => 'మొదటికి వెళ్లండి';

  @override
  String get shellNotFoundBackWorkspace => 'మీ వర్క్‌స్పేస్‌కు తిరిగి వెళ్లండి';

  @override
  String get shellNotFoundBackAdmin => 'అడ్మిన్ ఓవర్‌వ్యూకు తిరిగి వెళ్లండి';

  @override
  String get shellNotFoundBackHome => 'హోమ్‌కు తిరిగి వెళ్లండి';

  @override
  String get shellNotFoundTitle => 'ఆ పేజీ దొరకలేదు';

  @override
  String get shellNotFoundBody =>
      'లింక్ పాతది కావచ్చు లేదా తప్పుగా టైప్ అయి ఉండవచ్చు. మీరు సేవ్ చేసినవేవీ ప్రభావితం కావు.';

  @override
  String get shellOpenCompanion => 'AI తోడును తెరవండి';

  @override
  String get commonCategoryYoga => 'యోగా';

  @override
  String get commonCategoryYogaLong => 'యోగా, సున్నితమైన కదలికలు';

  @override
  String get commonCategoryMeditation => 'ధ్యానం';

  @override
  String get commonCategoryBreathing => 'శ్వాస';

  @override
  String get commonCategorySleep => 'నిద్ర';

  @override
  String get commonCategorySleepLong => 'నిద్రకు సహాయం';

  @override
  String get commonCategoryStress => 'ఒత్తిడి';

  @override
  String get commonCategoryStressLong => 'ఒత్తిడి నియంత్రణ';

  @override
  String get commonCategoryActivation => 'యాక్టివేషన్';

  @override
  String get commonCategoryActivationLong => 'బిహేవియరల్ యాక్టివేషన్';

  @override
  String get commonCategoryReflection => 'ఆలోచన';

  @override
  String get commonCategoryReflectionLong => 'ఆలోచన, జర్నలింగ్';

  @override
  String get commonCategoryLearning => 'నేర్చుకోవడం';

  @override
  String get commonCategoryLearningLong => 'జీవనశైలి అవగాహన';

  @override
  String get commonSlotMorning => 'ఉదయం';

  @override
  String get commonSlotMidday => 'మధ్యాహ్నం';

  @override
  String get commonSlotAfternoon => 'మధ్యాహ్నం తర్వాత';

  @override
  String get commonSlotEvening => 'సాయంత్రం';

  @override
  String get commonSlotBeforeSleep => 'నిద్రకు ముందు';

  @override
  String get commonFormatVideo => 'వీడియో';

  @override
  String get commonFormatAudioTranscript => 'ట్రాన్స్‌క్రిప్ట్‌తో ఆడియో';

  @override
  String get commonFormatGuided => 'గైడెడ్';

  @override
  String commonActivityMeta(int minutes, String format) {
    return '$minutes నిమి · $format';
  }

  @override
  String get commonProPsychiatrist => 'సైకియాట్రిస్ట్';

  @override
  String get commonProPsychiatristScope =>
      'అంచనా వేయగలరు, నిర్ధారించగలరు, మందులు రాయగలరు.';

  @override
  String get commonProClinicalPsychologist => 'క్లినికల్ సైకాలజిస్ట్';

  @override
  String get commonProClinicalPsychologistScope =>
      'అంచనా వేసి, సైకలాజికల్ థెరపీ అందించగలరు.';

  @override
  String get commonProCounsellingPsychologist => 'కౌన్సెలింగ్ సైకాలజిస్ట్';

  @override
  String get commonProCounsellingPsychologistScope =>
      'మాటల ద్వారా థెరపీ, క్రమబద్ధమైన సహాయం.';

  @override
  String get commonProCounsellor => 'కౌన్సెలర్';

  @override
  String get commonProCounsellorScope =>
      'రోజువారీ ఇబ్బందులకు మాటల ద్వారా సహాయం.';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => 'వీడియో';

  @override
  String get commonModeAudio => 'ఆడియో';

  @override
  String get commonModeInPerson => 'నేరుగా కలిసి';

  @override
  String get commonModeChat => 'చాట్';

  @override
  String get commonMoodRough => 'కష్టంగా';

  @override
  String get commonMoodLow => 'నిరుత్సాహంగా';

  @override
  String get commonMoodOkay => 'పర్వాలేదు';

  @override
  String get commonMoodGood => 'బాగుంది';

  @override
  String get commonMoodGreat => 'చాలా బాగుంది';

  @override
  String get commonBandTypical => 'సాధారణ పరిధి';

  @override
  String get commonBandMild => 'కొన్ని సంకేతాలు';

  @override
  String get commonBandElevated => 'ఇంకాస్త పరిశీలించదగినది';

  @override
  String get shellNavHome => 'హోమ్';

  @override
  String get shellNavExplore => 'అన్వేషించండి';

  @override
  String get shellNavAssess => 'అసెస్';

  @override
  String get shellNavInsights => 'ఇన్‌సైట్స్';

  @override
  String get shellNavProfile => 'ప్రొఫైల్';

  @override
  String get shellNavMyWellness => 'నా శ్రేయస్సు';

  @override
  String get shellNavAssessments => 'అసెస్‌మెంట్లు';

  @override
  String get shellNavAiCompanion => 'AI తోడు';

  @override
  String get shellNavDailyRoutine => 'దినచర్య';

  @override
  String get shellNavYogaMeditation => 'యోగా & ధ్యానం';

  @override
  String get shellNavBreathing => 'శ్వాస';

  @override
  String get shellNavSleepStress => 'నిద్ర & ఒత్తిడి';

  @override
  String get shellNavProgressInsights => 'పురోగతి & ఇన్‌సైట్స్';

  @override
  String get shellNavFindProfessional => 'నిపుణులను కనుగొనండి';

  @override
  String get shellNavAppointments => 'అపాయింట్‌మెంట్లు';

  @override
  String get shellNavResources => 'వనరులు';

  @override
  String get shellNavSettings => 'సెట్టింగ్‌లు';

  @override
  String get shellNavOverview => 'ఓవర్‌వ్యూ';

  @override
  String get shellNavMyClients => 'నా క్లయింట్లు';

  @override
  String get shellNavClientInsights => 'క్లయింట్ ఇన్‌సైట్స్';

  @override
  String get shellNavClinicalNotes => 'క్లినికల్ నోట్స్';

  @override
  String get shellNavCarePlans => 'కేర్ ప్లాన్లు';

  @override
  String get shellNavMessages => 'సందేశాలు';

  @override
  String get shellNavAvailability => 'అందుబాటు';

  @override
  String get shellNavReports => 'రిపోర్ట్‌లు';

  @override
  String get shellNavUsers => 'యూజర్లు';

  @override
  String get shellNavProfessionals => 'నిపుణులు';

  @override
  String get shellNavClinicalContent => 'క్లినికల్ కంటెంట్';

  @override
  String get shellNavAssessmentInstruments => 'అసెస్‌మెంట్ సాధనాలు';

  @override
  String get shellNavWellnessLibrary => 'శ్రేయస్సు లైబ్రరీ';

  @override
  String get shellNavAiGovernance => 'AI పర్యవేక్షణ';

  @override
  String get shellNavSafetyEvents => 'భద్రతా ఘటనలు';

  @override
  String get shellNavSubscriptions => 'సబ్‌స్క్రిప్షన్లు';

  @override
  String get shellNavPayments => 'చెల్లింపులు';

  @override
  String get shellNavAnalytics => 'అనలిటిక్స్';

  @override
  String get shellNavAuditLogs => 'ఆడిట్ లాగ్‌లు';

  @override
  String get shellNavPrimary => 'ప్రధాన';

  @override
  String get shellNavMain => 'ముఖ్య మెనూ';

  @override
  String get shellSearchHint => 'సెషన్లు, ఫలితాలు, వ్యక్తులను వెతకండి';

  @override
  String get shellSearchHintAdmin => 'వ్యక్తులు, కంటెంట్, ఘటనలను వెతకండి';

  @override
  String get shellSearchHintPro =>
      'క్లయింట్లు, నోట్స్, అపాయింట్‌మెంట్లను వెతకండి';

  @override
  String get shellSwitchTheme => 'థీమ్ మార్చండి';

  @override
  String get shellNotifications => 'నోటిఫికేషన్లు';

  @override
  String get shellYourProfile => 'మీ ప్రొఫైల్';

  @override
  String get shellUrgentHelp => 'అత్యవసర సహాయం';

  @override
  String get shellRoleAdmin => 'అడ్మిన్';

  @override
  String get shellRoleProfessional => 'నిపుణులు';

  @override
  String get commonSignOut => 'సైన్ అవుట్';

  @override
  String get apiOffline =>
      'మీరు ఆఫ్‌లైన్‌లో ఉన్నారు లేదా సర్వర్ అందుబాటులో లేదు.';

  @override
  String get apiTimeout =>
      'దీనికి సాధారణం కంటే ఎక్కువ సమయం పడుతోంది. కాసేపట్లో మళ్లీ ప్రయత్నించండి.';

  @override
  String get apiForbidden => 'దీన్ని చూసే అనుమతి మీకు లేదు.';

  @override
  String get apiNotFound => 'అది దొరకలేదు.';

  @override
  String get apiServerError =>
      'మా వైపు ఏదో పొరపాటు జరిగింది. కాసేపట్లో మళ్లీ ప్రయత్నించండి.';

  @override
  String get apiGenericError => 'ఏదో పొరపాటు జరిగింది. మళ్లీ ప్రయత్నించండి.';

  @override
  String get flagCompanionPausedTitle => 'AI తోడు తాత్కాలికంగా ఆగింది';

  @override
  String get flagCompanionPausedBody =>
      'కొద్దిసేపు తోడును ఆపి ఉంచాం. మీ సంభాషణలు సురక్షితంగా ఉన్నాయి. శ్వాస, అభ్యాసాలు, చెక్-ఇన్‌లు అన్నీ ఎప్పటిలానే పనిచేస్తాయి.';

  @override
  String get flagCapturePausedTitle => 'వీడియో చెక్-ఇన్‌లు తాత్కాలికంగా ఆగాయి';

  @override
  String get flagCapturePausedBody =>
      'కొద్దిసేపు వీడియో చెక్-ఇన్‌లను ఆపి ఉంచాం. ఈరోజు రాతపూర్వక చెక్-ఇన్ కూడా అంతే బాగా పనిచేస్తుంది.';

  @override
  String get flagVideoCallsPausedTitle =>
      'వీడియో కన్సల్టేషన్లు తాత్కాలికంగా ఆగాయి';

  @override
  String get flagVideoCallsPausedBody =>
      'కొద్దిసేపు వీడియో కన్సల్టేషన్లను ఆపి ఉంచాం. మీ అపాయింట్‌మెంట్‌పై ప్రభావం లేదు: ఎలా కలవాలో మీ నిపుణులు మీకు తెలియజేస్తారు.';

  @override
  String get flagBookingPausedTitle => 'కొత్త బుకింగ్‌లు తాత్కాలికంగా ఆగాయి';

  @override
  String get flagBookingPausedBody =>
      'కొద్దిసేపు కొత్త బుకింగ్‌లను ఆపి ఉంచాం. మీ ప్రస్తుత అపాయింట్‌మెంట్లు మారవు.';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\nమీకు ఇప్పుడే సహాయం కావాలంటే, సహాయం ఎప్పుడూ అందుబాటులో ఉంటుంది.';
  }

  @override
  String callChatWith(String name) {
    return '$nameతో చాట్ చేయండి';
  }

  @override
  String get callChat => 'చాట్';

  @override
  String get callCloseChat => 'చాట్ మూసివేయండి';

  @override
  String callChatPrivacy(String name) {
    return 'ఈ సందేశాలు మీకు, $nameకి మాత్రమే కనిపిస్తాయి. ఇవి సేవ్ కావు.';
  }

  @override
  String get callChatEmpty =>
      'చెప్పడం కంటే రాయడం సులువుగా అనిపిస్తే, ఇక్కడ టైప్ చేయండి.';

  @override
  String get callWriteMessage => 'సందేశం రాయండి';

  @override
  String get callSendMessage => 'సందేశం పంపండి';

  @override
  String get callMicUnavailable =>
      'మీ మైక్రోఫోన్‌ను యాక్సెస్ చేయలేకపోతున్నాం. బ్రౌజర్ లేదా యాప్‌కు అనుమతి ఉందో లేదో చూసి, మళ్లీ ప్రయత్నించండి.';

  @override
  String get callStartFailed =>
      'ఈ పరికరంలో కాల్ ప్రారంభించలేకపోయాం. దయచేసి మళ్లీ జాయిన్ అవ్వండి.';

  @override
  String get callConnectionLost =>
      'కనెక్షన్ పోయింది. బయటకు వచ్చి మళ్లీ జాయిన్ అవ్వండి, లేదా మీ ఇంటర్నెట్ చూడండి.';

  @override
  String get commonShowPassword => 'పాస్‌వర్డ్ చూపించు';

  @override
  String get commonHidePassword => 'పాస్‌వర్డ్ దాచు';

  @override
  String get commonSearch => 'వెతకండి';

  @override
  String get commonBack => 'వెనుకకు';

  @override
  String get commonBreadcrumb => 'బ్రెడ్‌క్రంబ్';

  @override
  String commonRemoveItem(String item) {
    return '$item తొలగించండి';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$durationలో $position';
  }

  @override
  String get commonAiCompanion => 'AI తోడు';

  @override
  String commonStepOf(int current, int total) {
    return '$totalలో దశ $current';
  }

  @override
  String get compSourceReviewed =>
      'Mettafy కోసం రాసిన సాధారణ శ్రేయస్సు సమాచారం · వైద్య సలహా కాదు';

  @override
  String get compSourceFallback => 'మూలం';

  @override
  String get compTopicDifficultDay => 'కష్టమైన రోజు';

  @override
  String get compTopicDifficultDayOpener =>
      'ఈరోజు ఆఫీసులో నాకు చాలా కష్టంగా గడిచింది.';

  @override
  String get compTopicSleep => 'నిద్ర పట్టడం లేదు';

  @override
  String get compTopicSleepOpener => 'నాకు నిద్ర సరిగా పట్టడం లేదు.';

  @override
  String get compTopicWorry => 'వదలని ఒక ఆందోళన';

  @override
  String get compTopicWorryOpener => 'ఒక ఆందోళన నన్ను వదలడం లేదు.';

  @override
  String get compTopicLow => 'మనసు బాగోలేదు';

  @override
  String get compTopicLowOpener => 'నా మనసు బాగోలేదు.';

  @override
  String get compTopicGood => 'ఏదో మంచి జరిగింది';

  @override
  String get compTopicGoodOpener => 'ఈరోజు ఏదో మంచి జరిగింది.';

  @override
  String get compTopicUnsure => 'ఎక్కడ మొదలుపెట్టాలో తెలియడం లేదు';

  @override
  String get compTopicUnsureOpener => 'ఎక్కడ మొదలుపెట్టాలో నాకు తెలియడం లేదు.';

  @override
  String get compPromptCantSwitchOff => 'ఈ రాత్రి మనసు ప్రశాంతంగా లేదు';

  @override
  String get compPromptPlanTomorrow => 'రేపటిని ప్లాన్ చేయడంలో సాయం చేయండి';

  @override
  String get compPromptFeelingLow => 'నా మనసు కొంచెం బాగోలేదు';

  @override
  String get compPromptTellMore => 'ఇంకా చెప్పండి';

  @override
  String get compPromptGuideMe => 'దశలవారీగా నడిపించండి';

  @override
  String get compPromptSomethingElse => 'ఇంకేదైనా';

  @override
  String get compReflect1 => 'ఈరోజును కొన్ని మాటల్లో ఎలా చెబుతారు?';

  @override
  String get compReflect2 => 'ఈరోజు జరిగిన వాటిలో ఇంకా మీ మనసులో ఉన్నది ఏమిటి?';

  @override
  String get compReflect3 =>
      'ఇలాగే అనిపిస్తున్న స్నేహితుడికి మీరు ఏమి చెబుతారు?';

  @override
  String get compReflect4 => 'రేపు సాయపడగల ఒక చిన్న విషయం ఏమిటి?';

  @override
  String get compMoodTense => 'టెన్షన్‌గా';

  @override
  String get compMoodTired => 'అలసటగా';

  @override
  String get compMoodFlat => 'నిస్సారంగా';

  @override
  String get compMoodRestless => 'అశాంతిగా';

  @override
  String get compMoodHopeful => 'ఆశగా';

  @override
  String get compMoodCalm => 'ప్రశాంతంగా';

  @override
  String get compToday => 'ఈరోజు';

  @override
  String get compYesterday => 'నిన్న';

  @override
  String get compConversationFallback => 'సంభాషణ';

  @override
  String get compVoiceIdleTitle => 'మీరు సిద్ధమైనప్పుడు మొదలుపెట్టండి';

  @override
  String get compVoiceIdleCaption => 'మీరు చెప్పాలనుకున్నది కింద టైప్ చేయండి.';

  @override
  String get compVoiceMicUnavailable => 'మాట్లాడే సౌకర్యం ఇంకా అందుబాటులో లేదు';

  @override
  String get compVoiceListeningTitle => 'వింటోంది';

  @override
  String get compVoiceListeningCaption => 'వింటోంది.';

  @override
  String get compVoiceProcessingTitle => 'ఆలోచిస్తోంది';

  @override
  String get compVoiceProcessingCaption => 'ఒక్క క్షణం.';

  @override
  String get compVoiceMute => 'మైక్రోఫోన్ మ్యూట్ చేయండి';

  @override
  String get compVoiceSpeakingTitle => 'మాట్లాడుతోంది';

  @override
  String get compVoiceSpeakingCaption =>
      'సమాధానం ఇక్కడ క్యాప్షన్‌లుగా కనిపిస్తుంది.';

  @override
  String get compVoiceInterrupt => 'ఆపి మాట్లాడండి';

  @override
  String get compVoiceMutedTitle => 'మీరు మ్యూట్‌లో ఉన్నారు';

  @override
  String get compVoiceMutedCaption =>
      'తోడుకు మీ మాట వినిపించడం లేదు. అన్‌మ్యూట్ చేయడానికి మైక్రోఫోన్‌ను ట్యాప్ చేయండి.';

  @override
  String get compVoiceUnmute => 'మైక్రోఫోన్ అన్‌మ్యూట్ చేయండి';

  @override
  String get compVoiceErrorTitle => 'నాకు సరిగా వినిపించలేదు';

  @override
  String get compVoiceErrorCaption => 'ఆడియోలో సమస్య వచ్చింది. ఏదీ పోలేదు.';

  @override
  String get compVoiceTryAgain => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get compVoiceDisconnectedTitle => 'కనెక్షన్ పోయింది';

  @override
  String get compVoiceDisconnectedCaption =>
      'ఇప్పటివరకు జరిగిన సంభాషణ సేవ్ అయింది. మళ్లీ కనెక్ట్ అవ్వవచ్చు, లేదా టైప్ చేస్తూ కొనసాగించవచ్చు.';

  @override
  String get compVoiceReconnect => 'మళ్లీ కనెక్ట్ చేయండి';

  @override
  String get compVoiceModeIdle => 'నిష్క్రియ';

  @override
  String get compVoiceModeListening => 'వింటోంది';

  @override
  String get compVoiceModeProcessing => 'ప్రాసెస్ చేస్తోంది';

  @override
  String get compVoiceModeSpeaking => 'మాట్లాడుతోంది';

  @override
  String get compVoiceModeMuted => 'మ్యూట్';

  @override
  String get compVoiceModeError => 'లోపం';

  @override
  String get compVoiceModeDisconnected => 'డిస్‌కనెక్ట్ అయింది';

  @override
  String get compVoiceTextOnlyNotice =>
      'మాట్లాడే సౌకర్యం ఇంకా ఆన్ కాలేదు. మీరు చెప్పాలనుకున్నది కింద టైప్ చేయండి; సమాధానం క్యాప్షన్‌లుగా కనిపిస్తుంది.';

  @override
  String get compVoiceGreeting =>
      'నమస్తే. మీరు సిద్ధమైనప్పుడు మీ మనసులో ఉన్నది చెప్పండి.';

  @override
  String get compVoiceNeedsConsent =>
      'ముందుగా AI ఉపయోగించడానికి తోడుకు మీ అనుమతి కావాలి. అనుమతించడానికి ‘టైప్ చేయండి’ నొక్కండి.';

  @override
  String get compVoiceNothingLost =>
      'ఏదీ పోలేదు. కాసేపటి తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String get compSourceSheetTitle => 'మూలం';

  @override
  String get compExplainsTitle => 'తోడు వివరిస్తుంది, నిర్ధారణ చేయదు';

  @override
  String get compExplainsBody =>
      'సమాధానాలు ఆమోదించిన మూలాల నుంచి తీసుకుని AI రాస్తుంది. అర్హత ఉన్న నిపుణులు మాత్రమే నిర్ధారణ చేయగలరు లేదా చికిత్స సూచించగలరు.';

  @override
  String get compUrgentHelp => 'అత్యవసర సహాయం';

  @override
  String compUrgentBody(String crisisLine) {
    return 'మీకు సురక్షితంగా లేదనిపిస్తే లేదా సంక్షోభంలో ఉంటే, వేచి ఉండాల్సిన అవసరం లేదు. స్థానిక అత్యవసర సేవలను సంప్రదించండి, లేదా $crisisLineకి కాల్ చేయండి. వారు పగలూ రాత్రీ, ఉచితంగా, గోప్యంగా సమాధానమిస్తారు.';
  }

  @override
  String get compUrgentAiNote => 'తోడు ఒక AI, మీకు సహాయాన్ని పంపలేదు.';

  @override
  String get compOpenHelpNow => 'ఇప్పుడే సహాయం తెరవండి';

  @override
  String get compTalkToProfessional => 'నిపుణులతో మాట్లాడండి';

  @override
  String get compMenuTitle => 'సంభాషణలు, గోప్యత';

  @override
  String get compPrivateConversation => 'ప్రైవేట్ సంభాషణ';

  @override
  String get compPrivateOn => 'ఆన్: ఈ సంభాషణ సేవ్ కాదు, సారాంశం కూడా ఉంచబడదు.';

  @override
  String get compPrivateOff =>
      'ఆఫ్: మీ హిస్టరీలో సేవ్ అవుతుంది, మీకు మాత్రమే కనిపిస్తుంది.';

  @override
  String get compConversationHistory => 'సంభాషణల హిస్టరీ';

  @override
  String get compNewConversation => 'కొత్త సంభాషణ';

  @override
  String get compEndSummarise => 'ముగించి సారాంశం చేయండి';

  @override
  String get compShownOnceDiscarded => 'ఒకసారి చూపించి, తర్వాత తొలగించబడుతుంది';

  @override
  String get compDeleteThisConversation => 'ఈ సంభాషణను తొలగించండి';

  @override
  String get compConversationDeleted => 'సంభాషణ తొలగించబడింది';

  @override
  String get compDeleteAllTitle => 'అన్ని సంభాషణలను తొలగించాలా?';

  @override
  String get compDeleteOneTitle => 'ఈ సంభాషణను తొలగించాలా?';

  @override
  String get compDeleteAllBody =>
      'ప్రతి సంభాషణ, సారాంశం మీ ఖాతా నుంచి వెంటనే తొలగించబడతాయి. దీన్ని తిరిగి పొందలేరు.';

  @override
  String get compDeleteOneBody =>
      'మెసేజ్‌లు, ఏదైనా సారాంశం మీ ఖాతా నుంచి వెంటనే తొలగించబడతాయి. దీన్ని తిరిగి పొందలేరు.';

  @override
  String get compDeleteAll => 'అన్నీ తొలగించండి';

  @override
  String get compDelete => 'తొలగించండి';

  @override
  String get compStopSharing => 'సారాంశం షేర్ చేయడం ఆపండి';

  @override
  String compShareWith(String name) {
    return 'సారాంశాన్ని $nameతో షేర్ చేయండి';
  }

  @override
  String get compYourProfessional => 'మీ నిపుణులు';

  @override
  String get compSharedSubtitle =>
      'మీ నిపుణులు ఈ సారాంశాన్ని చూడగలరు, మెసేజ్‌లను కాదు.';

  @override
  String get compShareSubtitle =>
      'సారాంశం మాత్రమే షేర్ అవుతుంది, మెసేజ్‌లు ఎప్పటికీ కాదు.';

  @override
  String get compShareNeedsSummary =>
      'సేవ్ చేసిన సారాంశాన్ని మాత్రమే షేర్ చేయగలరు. ముందుగా సంభాషణను ముగించి సారాంశం చేయండి.';

  @override
  String get compSharingStopped => 'షేర్ చేయడం ఆపబడింది';

  @override
  String get compSummaryShared => 'సారాంశం షేర్ చేయబడింది';

  @override
  String get compDeleteConversation => 'సంభాషణను తొలగించండి';

  @override
  String get compPreviewStateTitle => 'తోడు స్థితిని ప్రివ్యూ చేయండి';

  @override
  String get compPrevIntro => 'పరిచయం';

  @override
  String get compPrevStreaming => 'వస్తున్న సమాధానం';

  @override
  String get compPrevStreamingDesc => 'టైపింగ్ చుక్కలు, తర్వాత మాటలు వస్తాయి';

  @override
  String get compPrevFailed => 'సమాధానం విఫలమైంది';

  @override
  String get compPrevFailedDesc =>
      'ఆఫ్‌లైన్ లేదా ప్రొవైడర్ లోపం, మళ్లీ ప్రయత్నించే ఎంపికతో';

  @override
  String get compPrevSafety => 'భద్రతా సూచన';

  @override
  String get compPrevSafetyDesc =>
      'ఏదైనా మెసేజ్ భద్రతా ఆందోళన కలిగిస్తే చూపబడుతుంది';

  @override
  String get compPrevNewDesc => 'సూచించిన ప్రాంప్ట్‌లతో ఖాళీ చాట్';

  @override
  String get compPrevPrivateDesc => 'హిస్టరీలో సేవ్ కాదు';

  @override
  String get compPrevTopics => 'సూచించిన అంశాలు';

  @override
  String get compPrevReflectDesc => '4 ప్రశ్నలు';

  @override
  String get compPrevSummaryDesc => 'సారాంశం, యాక్టివిటీ, రిఫరల్';

  @override
  String get compClose => 'మూసివేయండి';

  @override
  String get compOrbIntroLabel => 'తోడు ఆర్బ్';

  @override
  String get compIntroTitle => 'మీ తోడును పరిచయం చేసుకోండి';

  @override
  String get compIntroBody =>
      'మీ ఆలోచనలను బయటకు చెప్పుకోగల ఒక AI. ఇది వింటుంది, విన్నదాన్ని మీకు తిరిగి చెబుతుంది, చిన్న తదుపరి అడుగులు సూచిస్తుంది.';

  @override
  String get compDiscAiLead => 'ఇది ఒక AI, క్లినీషియన్ కాదు.';

  @override
  String get compDiscAiBody =>
      'ఇది నిర్ధారణ చేయలేదు, మందులు రాయలేదు, మీ నిపుణులు ఇచ్చిన కేర్ ప్లాన్‌ను మార్చలేదు.';

  @override
  String get compDiscPrivateLead => 'సంభాషణలు మీకు మాత్రమే పరిమితం.';

  @override
  String get compDiscPrivateBody =>
      'వాటిలో ఏదైనా, లేదా అన్నింటినీ, మీకు నచ్చినప్పుడు తొలగించవచ్చు.';

  @override
  String get compDiscUrgentLead => 'పరిస్థితి అత్యవసరంగా అనిపిస్తే,';

  @override
  String get compDiscUrgentBody =>
      'వెంటనే సహాయం చేయగల వ్యక్తుల వద్దకు ఇది మిమ్మల్ని పంపుతుంది.';

  @override
  String get compStartTalking => 'మాట్లాడటం మొదలుపెట్టండి';

  @override
  String get compUseVoice => 'బదులుగా వాయిస్ ఉపయోగించండి';

  @override
  String get compIntroConsent =>
      'మొదలుపెడితే, మీరు రాసేది లేదా చెప్పేది AI ప్రాసెస్ చేయడానికి అనుమతిస్తున్నారని అర్థం. ఎప్పుడైనా గోప్యత సెట్టింగ్‌లో దీన్ని ఆఫ్ చేయవచ్చు.';

  @override
  String get compStartConversation => 'సంభాషణ మొదలుపెట్టండి';

  @override
  String get compWhatsOnMind => 'మీ మనసులో ఏముంది?';

  @override
  String get compFollowGuide => 'లేదా ఒక గైడ్‌ను అనుసరించండి';

  @override
  String get compGuidedReflection => 'గైడెడ్ రిఫ్లెక్షన్';

  @override
  String get compReflectMeta => '4 ప్రశ్నలు · 5 నిమి';

  @override
  String get compMoodCheckIn => 'మూడ్ చెక్-ఇన్';

  @override
  String get compOneMin => '1 నిమి';

  @override
  String get compMoodQuestion => 'ఇప్పుడు మీకు ఎలా అనిపిస్తోంది?';

  @override
  String get compMoodWordsQuestion => 'సరిపోయే మాటలు ఏవైనా ఉన్నాయా?';

  @override
  String get compMoodNoteLabel => 'మీకు ఇష్టమైతే, ఒక నోట్ జోడించండి';

  @override
  String get compMoodNoteHint => 'దీని వెనుక కారణం ఏమిటి?';

  @override
  String get compMoodNoteHelper => 'ఇది మీకు మాత్రమే కనిపిస్తుంది.';

  @override
  String get compSaveCheckIn => 'చెక్-ఇన్ సేవ్ చేయండి';

  @override
  String compMoodMessage(String mood) {
    return 'మూడ్ చెక్-ఇన్: $mood.';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return 'మూడ్ చెక్-ఇన్: $mood. సరిపోయే మాటలు: $words.';
  }

  @override
  String get compCheckInSaved => 'చెక్-ఇన్ సేవ్ అయింది';

  @override
  String compReflectProgress(int current, int total) {
    return 'గైడెడ్ రిఫ్లెక్షన్ · $totalలో $current';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return 'ప్రశ్న $totalలో $current';
  }

  @override
  String get compFinish => 'ముగించండి';

  @override
  String get compCompanion => 'తోడు';

  @override
  String get compReflectNote => 'ఒక్క వాక్యం చాలు. సరైన సమాధానం అంటూ ఏదీ లేదు.';

  @override
  String get compReflectHint => 'మీకు నచ్చినంత ఎక్కువగా లేదా తక్కువగా రాయండి';

  @override
  String get compSayItInstead => 'బదులుగా చెప్పండి';

  @override
  String get compSkipThis => 'దీన్ని దాటవేయండి';

  @override
  String get compFinishReflection => 'రిఫ్లెక్షన్ ముగించండి';

  @override
  String get compNextPrompt => 'తదుపరి ప్రశ్న';

  @override
  String get compSummaryPrivateBody =>
      'ఈ సారాంశం ఒకసారి మాత్రమే చూపబడుతుంది, సేవ్ కాదు.';

  @override
  String get compSummaryWriting =>
      'చిన్న సారాంశం రాస్తోంది. AI Mettafy సొంత సర్వర్‌లో నడుస్తుంది, కాబట్టి దీనికి ఒక నిమిషం వరకు పట్టవచ్చు.';

  @override
  String get compSummaryErrorTitle => 'సారాంశం రాయలేకపోయాం';

  @override
  String get compNothingToSummarise => 'సారాంశం చేయడానికి ఇంకా ఏమీ లేదు';

  @override
  String get compNothingToSummariseBody =>
      'ముందుగా తోడుతో కొంచెం మాట్లాడి, తర్వాత ఇక్కడికి రండి.';

  @override
  String get compBackToConversation => 'సంభాషణకు తిరిగి వెళ్లండి';

  @override
  String get compThisConversation => 'ఈ సంభాషణ';

  @override
  String get compRecommendedNext => 'తర్వాత చేయదగినది';

  @override
  String compActivityLine(String title, int minutes) {
    return '$title · $minutes నిమి';
  }

  @override
  String compActivityLineReason(String title, int minutes, String reason) {
    return '$title · $minutes నిమి · $reason';
  }

  @override
  String compMinutes(int minutes) {
    return '$minutes నిమి';
  }

  @override
  String compMinutesReason(int minutes, String reason) {
    return '$minutes నిమి · $reason';
  }

  @override
  String compActivitySuggested(int minutes) {
    return '$minutes నిమి · మీ తోడు సూచించింది';
  }

  @override
  String get compTalkPersonTitle => 'ఒక వ్యక్తితో మాట్లాడితే సాయపడుతుందా?';

  @override
  String get compTalkPersonBody =>
      'ఇది మళ్లీ మళ్లీ వస్తుంటే, సైకాలజిస్ట్ లేదా కౌన్సెలర్ మీతో కలిసి దీనిపై పనిచేయగలరు. తోడు దాని స్థానాన్ని భర్తీ చేయలేదు.';

  @override
  String get compSeeProfessionals => 'నిపుణులను చూడండి';

  @override
  String compSummaryLabelAi(String label) {
    return '$label. ఈ సంభాషణ ఆధారంగా AI రాసింది.';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label. AI అందుబాటులో లేనందున ఒక స్థిర టెంప్లేట్ నుంచి రాయబడింది.';
  }

  @override
  String compLabelSentence(String label) {
    return '$label.';
  }

  @override
  String get compSummariesDisclaimer =>
      'సారాంశాలను AI రాస్తుంది. అవి క్లినికల్ అసెస్‌మెంట్ కాదు.';

  @override
  String get compSessionSummary => 'సెషన్ సారాంశం';

  @override
  String get compAutomaticSummary => 'ఆటోమేటిక్ సారాంశం';

  @override
  String get compAiSummary => 'AI సారాంశం';

  @override
  String get compSaveToInsights => 'ఇన్‌సైట్స్‌లో సేవ్ చేయండి';

  @override
  String get compDone => 'పూర్తయింది';

  @override
  String get compSavedToInsights => 'ఇన్‌సైట్స్‌లో సేవ్ అయింది';

  @override
  String compIdentitySemantics(String title) {
    return '$title. AI, క్లినీషియన్ కాదు.';
  }

  @override
  String get compOrbLabel => 'తోడు ఆర్బ్';

  @override
  String get compPrivateAiNotClinician => 'ప్రైవేట్ · AI · క్లినీషియన్ కాదు';

  @override
  String get compAiNotClinician => 'AI · క్లినీషియన్ కాదు';

  @override
  String get compSources => 'మూలాలు';

  @override
  String compSourceSemantics(String label) {
    return 'మూలం: $label. వివరాలు తెరుచుకుంటాయి';
  }

  @override
  String get compNeedHelpTitle => 'ఇప్పుడే సహాయం కావాలా?';

  @override
  String compNeedHelpBody(String crisisLine) {
    return 'మీకు సురక్షితంగా లేదనిపిస్తే లేదా సంక్షోభంలో ఉంటే, స్థానిక అత్యవసర సేవలను లేదా $crisisLineను సంప్రదించండి. వారు పగలూ రాత్రీ సమాధానమిస్తారు.';
  }

  @override
  String get compSafetyQuestion => 'మీరు ఇప్పుడు సురక్షితంగా ఉన్నారా?';

  @override
  String compSafetyBody(String crisisLine) {
    return 'దీన్ని మీరు ఒంటరిగా ఎదుర్కోవాల్సిన అవసరం లేదు. శిక్షణ పొందిన వ్యక్తి ఇప్పుడే మీతో ఉచితంగా, గోప్యంగా మాట్లాడగలరు: $crisisLine.';
  }

  @override
  String get compGetHelpNow => 'ఇప్పుడే సహాయం పొందండి';

  @override
  String get compFindProfessional => 'నిపుణులను కనుగొనండి';

  @override
  String get compSafeForNow => 'ప్రస్తుతానికి నేను సురక్షితంగా ఉన్నాను';

  @override
  String get compPrivateNotSaved => 'ప్రైవేట్ సంభాషణ · హిస్టరీలో సేవ్ కాదు';

  @override
  String compPrivateToYou(String when) {
    return 'మీకు మాత్రమే · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String get compThinking => 'తోడు ఆలోచిస్తోంది';

  @override
  String get compAiRestingTitle => 'AI ప్రస్తుతం విశ్రాంతిలో ఉంది';

  @override
  String get compAiRestingBody =>
      'అది AI కాదు, ఒక స్థిర సమాధానం. మీ మెసేజ్ సేవ్ అయింది. ఒకటి రెండు నిమిషాల్లో మళ్లీ ప్రయత్నించండి.';

  @override
  String get compCouldNotReplyTitle => 'తోడు సమాధానం ఇవ్వలేకపోయింది';

  @override
  String get compCouldNotReplyBody =>
      'మీ మెసేజ్ సేవ్ అయింది. మళ్లీ ప్రయత్నించండి, లేదా తర్వాత రండి.';

  @override
  String get compRetry => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get compEmptyBody =>
      'టైప్ చేయండి, లేదా వాయిస్ ఉపయోగించండి. సాయపడితే, కింద ఒక మొదలుపెట్టే అంశాన్ని ఎంచుకోండి.';

  @override
  String get compSafetyFirst => 'భద్రతే ముందు';

  @override
  String get compFixedReply => 'స్థిర సమాధానం · AI అందుబాటులో లేదు';

  @override
  String get compYouSaid => 'మీరు అన్నారు';

  @override
  String get compCompanionSaid => 'తోడు అంది';

  @override
  String get compConsentTitle => 'మీ మెసేజ్‌లను చదవడానికి AIని అనుమతించాలా?';

  @override
  String get compConsentBody =>
      'మీరు రాసేదాన్ని AIతో ప్రాసెస్ చేయడానికి తోడుకు మీ అనుమతి కావాలి. ఇది Mettafy సొంత సర్వర్‌లో నడుస్తుంది, నిర్ధారణకు ఎప్పుడూ ఉపయోగించబడదు, ఎప్పుడైనా గోప్యత సెట్టింగ్‌లో దీన్ని ఆఫ్ చేయవచ్చు.';

  @override
  String get compSaving => 'సేవ్ చేస్తోంది…';

  @override
  String get compAllowContinue => 'అనుమతించి కొనసాగండి';

  @override
  String get compHelpNow => 'ఇప్పుడే సహాయం';

  @override
  String get compMessageField => 'మీ తోడుకు మెసేజ్ చేయండి';

  @override
  String get compSwitchToVoice => 'వాయిస్‌కు మారండి';

  @override
  String get compShowWholeReply => 'పూర్తి సమాధానం చూపించండి';

  @override
  String get compSend => 'పంపండి';

  @override
  String get compHistoryPrivacy =>
      'ఇవి మీకు మాత్రమే కనిపిస్తాయి. మీరు ఒక సంభాషణ సారాంశాన్ని షేర్ చేస్తేనే నిపుణులు దాన్ని చూడగలరు.';

  @override
  String get compConvoActions => 'ఈ సంభాషణను తొలగించండి లేదా షేర్ చేయండి';

  @override
  String get compNoConversations => 'సంభాషణలు లేవు';

  @override
  String get compNoConversationsBody =>
      'మీరు ఉంచుకునే సంభాషణలు ఇక్కడ కనిపిస్తాయి. ప్రైవేట్ సంభాషణలు ఎప్పుడూ సేవ్ కావు.';

  @override
  String get compAllDeleted => 'అన్ని సంభాషణలు తొలగించబడ్డాయి';

  @override
  String get compDeleteAllConversations => 'అన్ని సంభాషణలను తొలగించండి';

  @override
  String get compNotSummarised => 'ఇంకా సారాంశం చేయలేదు';

  @override
  String get compNotSummarisedBody =>
      'చిన్న సారాంశం జోడించడానికి, సంభాషణను తెరిచి ‘ముగించి సారాంశం చేయండి’ ఎంచుకోండి.';

  @override
  String get compContinueConversation => 'సంభాషణ కొనసాగించండి';

  @override
  String get compHistoryLoadError => 'మీ సంభాషణలను లోడ్ చేయలేకపోయాం';

  @override
  String get compCheckConnection =>
      'మీ కనెక్షన్ చెక్ చేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get compConversations => 'సంభాషణలు';

  @override
  String get compHistorySubtitle =>
      'మీరు మాట్లాడిన విషయాల సారాంశాలు. వాటిలో దేన్నైనా మీకు నచ్చినప్పుడు తొలగించవచ్చు.';

  @override
  String get compBackToChat => 'చాట్‌కు తిరిగి వెళ్లండి';

  @override
  String get compVoicePreviewTitle => 'వాయిస్ మోడ్ ప్రివ్యూ';

  @override
  String get compPreviewVoiceModes => 'వాయిస్ మోడ్‌లను ప్రివ్యూ చేయండి';

  @override
  String get compMinimiseVoice => 'వాయిస్‌ను చిన్నదిగా చేయండి';

  @override
  String get compVoiceSemantics => 'వాయిస్. AI, క్లినీషియన్ కాదు.';

  @override
  String get compVoice => 'వాయిస్';

  @override
  String get compCaptionsOn => 'క్యాప్షన్‌లు ఆన్';

  @override
  String get compCaptionsOff => 'క్యాప్షన్‌లు ఆఫ్';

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
    return 'ఇప్పుడే సహాయం పొందండి · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => 'టైప్ చేయండి';

  @override
  String get compEndVoice => 'వాయిస్ సంభాషణ ముగించండి';

  @override
  String get compTranscript => 'ట్రాన్స్‌క్రిప్ట్';

  @override
  String get compTranscriptNote =>
      'ఈ సంభాషణతో పాటు సేవ్ అయింది. ఆడియో ఉంచబడదు.';

  @override
  String get compYou => 'మీరు';

  @override
  String get compTypeWhatYouWouldSay => 'మీరు చెప్పాలనుకున్నది టైప్ చేయండి';

  @override
  String get compBackToHome => 'హోమ్‌కు తిరిగి వెళ్లండి';

  @override
  String get compAiCompanion => 'AI తోడు';

  @override
  String get compPreviewStates => 'తోడు స్థితులను ప్రివ్యూ చేయండి';

  @override
  String get compAnAiNotClinician => 'ఒక AI, క్లినీషియన్ కాదు';

  @override
  String get compPanelBody =>
      'ఇది వింటుంది, చిన్న తదుపరి అడుగులు సూచిస్తుంది. ఇది నిర్ధారణ చేయలేదు, మందులు రాయలేదు, మీ కేర్ ప్లాన్‌ను మార్చలేదు. సమాధానాలు వాటి మూలాలను చూపిస్తాయి.';

  @override
  String get compGuides => 'గైడ్‌లు';

  @override
  String get compSummaryOfConversation => 'ఈ సంభాషణ AI సారాంశం';

  @override
  String get compSuggestedForYou => 'మీ కోసం సూచనలు';

  @override
  String get compPrivacy => 'గోప్యత';

  @override
  String get compPrivateShort => 'హిస్టరీలో సేవ్ కాదు, సారాంశం ఉంచబడదు.';

  @override
  String get compWellbeingDisclaimer =>
      'Mettafy మానసిక శ్రేయస్సుకు తోడ్పడుతుంది. ఇది నిర్ధారణ చేయదు.';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => 'భారతీయ భాషలు';

  @override
  String get languageGlobalGroup => 'ఇతర భాషలు';

  @override
  String get languageCrisisTitle => 'సంక్షోభ సమాచారం మారదు';

  @override
  String languageCrisisBody(String crisisLine) {
    return 'మీరు ఏ భాష ఎంచుకున్నా, ఇప్పుడే సహాయం విభాగంలో $crisisLine, భారతదేశ అత్యవసర సేవలు ఎప్పుడూ కనిపిస్తాయి.';
  }

  @override
  String get languageAiTitle => 'తోడు మీ భాషలో మాట్లాడుతుంది';

  @override
  String get languageAiNote =>
      'మీరు ఎంచుకున్న భాషలోనే తోడు జవాబిస్తుంది. మేము దీన్ని మెరుగుపరుస్తున్నందున, కొన్ని జవాబులు ఇంగ్లీష్ కంటే సరళంగా ఉండవచ్చు.';

  @override
  String get languageSaveFailed =>
      'ఈ పరికరంలో మార్చబడింది. మీ ఖాతాలో సేవ్ చేయలేకపోయాం; తదుపరిసారి మళ్లీ ప్రయత్నిస్తాం.';

  @override
  String engageWelcomeDay(int day, int total) {
    return '$totalలో రోజు $day';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return '$totalలో $done పూర్తయ్యాయి';
  }

  @override
  String get engageMilestoneThanks => 'ధన్యవాదాలు';

  @override
  String get engageRecapSee => 'మీ ఇన్‌సైట్స్ చూడండి';

  @override
  String get engageProgrammes => 'ప్రోగ్రామ్‌లు';

  @override
  String get engageProgrammesIntro =>
      'కొన్ని నిర్ణీత రోజుల పాటు, రోజుకు కొన్ని నిమిషాలు. మీ వేగంలో సాగండి: మీరు సిద్ధమయ్యే వరకు ప్రతి రోజు మీ కోసం ఎదురుచూస్తుంది.';

  @override
  String get engageProgrammesExploreBody =>
      'నిద్ర, ప్రశాంతత, ఒత్తిడి కోసం గైడెడ్ రోజులు.';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return '$days రోజులు · రోజుకు $minutes నిమి';
  }

  @override
  String get engageWhyCheck => 'మీ ఇటీవలి శ్రేయస్సు పరీక్ష ఆధారంగా సూచించినది';

  @override
  String get engageWhyGoal => 'మీరు ఎంచుకున్న లక్ష్యానికి సరిపోతుంది';

  @override
  String get engageDraft => 'డ్రాఫ్ట్ · క్లినికల్ సమీక్షలో ఉంది';

  @override
  String get engageStart => 'ప్రోగ్రామ్ మొదలుపెట్టండి';

  @override
  String get engageContinue => 'కొనసాగించండి';

  @override
  String engageProgress(int done, int total) {
    return '$total రోజుల్లో $done';
  }

  @override
  String engageDay(int n) {
    return 'రోజు $n';
  }

  @override
  String get engageDayOpens => 'ముందు రోజు తర్వాత తెరుచుకుంటుంది';

  @override
  String get engageOpenPractice => 'అభ్యాసం తెరవండి';

  @override
  String get engageReflectOn => 'ఆలోచించడానికి';

  @override
  String engageMarkDone(int n) {
    return 'రోజు $n పూర్తయినట్లు గుర్తించండి';
  }

  @override
  String engageDayDone(int n) {
    return 'రోజు $n పూర్తయింది.';
  }

  @override
  String get engageFinished => 'పూర్తయింది. ఉపయోగపడినదాన్ని మీతో ఉంచుకోండి.';

  @override
  String get engageStartAgain => 'మళ్లీ మొదలుపెట్టండి';

  @override
  String get engageLeave => 'ఈ ప్రోగ్రామ్ ఆపండి';

  @override
  String engageLeaveTitle(String title) {
    return '$title ఆపాలా?';
  }

  @override
  String get engageLeaveBody =>
      'తర్వాత మళ్లీ మొదలుపెడితే, ఇది రోజు 1 నుంచి మొదలవుతుంది.';

  @override
  String get engageLeaveYes => 'ఆపండి';

  @override
  String engageSwitchTitle(String title) {
    return '$title మొదలుపెట్టాలా?';
  }

  @override
  String engageSwitchBody(String current) {
    return 'దీనితో $current ఆగిపోతుంది. ఒకసారి ఒక ప్రోగ్రామ్ మాత్రమే ఉంటే తేలికగా ఉంటుంది.';
  }

  @override
  String get engageSwitchYes => 'దీన్ని మొదలుపెట్టండి';

  @override
  String get engageTodayInProgramme => 'మీ ప్రోగ్రామ్‌లో ఈ రోజు';

  @override
  String engageTry(String title) {
    return '$title ప్రయత్నించండి';
  }

  @override
  String get engageNotNow => 'ఇప్పుడు కాదు';

  @override
  String get engageNoProgrammes => 'ఇంకా ప్రోగ్రామ్‌లు లేవు';

  @override
  String get engageNoProgrammesBody =>
      'సమీక్ష పూర్తయ్యాక కొత్త ప్రోగ్రామ్‌లు ఇక్కడ కనిపిస్తాయి.';

  @override
  String homeGoodMorning(String name) {
    return 'శుభోదయం, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'నమస్కారం, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'శుభ సాయంత్రం, $name';
  }

  @override
  String homeWelcomeName(String name) {
    return 'స్వాగతం, $name';
  }

  @override
  String get homeGoodMorningPlain => 'శుభోదయం';

  @override
  String get homeGoodAfternoonPlain => 'నమస్కారం';

  @override
  String get homeGoodEveningPlain => 'శుభ సాయంత్రం';

  @override
  String get homeWelcomePlain => 'స్వాగతం';

  @override
  String get homeNotifications => 'నోటిఫికేషన్లు';

  @override
  String get homeYourProfile => 'మీ ప్రొఫైల్';

  @override
  String get homeWebSubtitleNew =>
      'కొన్ని చిన్న అడుగులతో Mettafy మీదవుతుంది. ఏ క్రమంలోనైనా చేయండి.';

  @override
  String get homeWebSubtitle =>
      'ఈ రోజు ఇంకా ఒక యాక్టివిటీ మిగిలి ఉంది, గురువారం కన్సల్టేషన్ ఖరారైంది.';

  @override
  String get homeDailyCheckIn => 'రోజువారీ చెక్-ఇన్';

  @override
  String get homeContinueRoutine => 'దినచర్య కొనసాగించండి';

  @override
  String get homePreviewStates => 'హోమ్ స్థితులను ప్రివ్యూ చేయండి';

  @override
  String get homePreviewState => 'హోమ్ స్థితి ప్రివ్యూ';

  @override
  String get homeNotDiagnoseFooter =>
      'Mettafy శ్రేయస్సుకు తోడ్పడుతుంది. ఇది రోగనిర్ధారణ చేయదు.';

  @override
  String get homeSignInToContinue => 'కొనసాగడానికి సైన్ ఇన్ చేయండి';

  @override
  String get homeLeadNewUser => 'కొత్త యూజర్';

  @override
  String get homeLeadReturning => 'తిరిగి వచ్చిన యూజర్';

  @override
  String get homeLeadIncomplete => 'అసంపూర్ణ అసెస్‌మెంట్';

  @override
  String get homeLeadCompleted => 'పూర్తైన అసెస్‌మెంట్';

  @override
  String get homeLeadAppointment => 'రాబోయే అపాయింట్‌మెంట్';

  @override
  String get homeLeadInactive => 'ఇటీవల యాక్టివిటీ లేదు';

  @override
  String get homeLeadReview => 'నిపుణుల సమీక్ష సిఫార్సు';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return 'ఈ వారం $totalలో $count చెక్-ఇన్‌లు';
  }

  @override
  String get homeOverviewEyebrowWide => 'శ్రేయస్సు అవలోకనం · ఈ వారం';

  @override
  String get homeThisWeek => 'ఈ వారం';

  @override
  String get homeHeroTitle => 'మరింత స్థిరమైన సాయంత్రాలు';

  @override
  String homeHeroBodyWide(int count, int days) {
    return 'గత $days రోజుల్లో $count రోజులు మీరు చెక్-ఇన్ చేశారు, విశ్రాంతి తీసుకోవడానికి రెండు వారాల క్రితం కంటే తక్కువ సమయం పడుతోంది.';
  }

  @override
  String homeHeroBody(int count, int days) {
    return 'గత $days రోజుల్లో $count రోజులు మీరు చెక్-ఇన్ చేశారు, విశ్రాంతి తీసుకోవడానికి తక్కువ సమయం పడుతోంది.';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$totalలో $count';
  }

  @override
  String get homeStatCheckIns => 'చెక్-ఇన్‌లు';

  @override
  String homeMinutes(int minutes) {
    return '$minutes నిమి';
  }

  @override
  String get homeStatPractice => 'అభ్యాసం';

  @override
  String get homeStatAverageSleep => 'సగటు నిద్ర';

  @override
  String get homeSeeInsights => 'ఇన్‌సైట్స్ చూడండి';

  @override
  String get homeFirstStepsTitle =>
      'ఇది మీదిగా చేసుకోవడానికి మూడు చిన్న అడుగులు';

  @override
  String get homeFirstStepsBody =>
      'ఏ క్రమంలోనైనా చేయండి, లేదా తర్వాత తిరిగి రండి.';

  @override
  String get homeFirstStepAccount => 'మీ ఖాతాను సృష్టించండి';

  @override
  String get homeFirstStepCheck => 'శ్రేయస్సు చెక్ చేయండి';

  @override
  String get homeFirstStepBreathing => 'శ్వాస రీసెట్ ప్రయత్నించండి';

  @override
  String homeStepsDone(int done, int total) {
    return '$totalలో $done అడుగులు పూర్తయ్యాయి';
  }

  @override
  String get homeResumeCheckTitle => 'మీ శ్రేయస్సు చెక్‌ను కొనసాగించండి';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return '$totalలో $answeredకి జవాబిచ్చారు · సుమారు $minutes నిమి మిగిలి ఉంది';
  }

  @override
  String homeAnswered(int answered, int total) {
    return '$totalలో $answeredకి జవాబిచ్చారు';
  }

  @override
  String get homeResumeCheckSaved =>
      'ఇప్పటివరకు మీ జవాబులు మీ ఖాతాలో సేవ్ అయ్యాయి.';

  @override
  String get homeResume => 'కొనసాగించండి';

  @override
  String get homeResultReadyTitle => 'మీ శ్రేయస్సు చెక్ ఫలితం సిద్ధంగా ఉంది';

  @override
  String get homeCompletedToday => 'ఈ రోజు పూర్తయింది';

  @override
  String get homeResultReadyBody =>
      'చాలా విషయాలు సాధారణ పరిధిలోనే ఉన్నాయి. కొంత శ్రద్ధ పెట్టాల్సినది నిద్ర అని కనిపిస్తోంది.';

  @override
  String get homeScreeningNotDiagnosis =>
      'ఇది స్క్రీనింగ్ ఫలితం, రోగనిర్ధారణ కాదు.';

  @override
  String get homeViewResults => 'ఫలితాలు చూడండి';

  @override
  String get homeNoCatchUpTitle =>
      'వెనుకబడినదాన్ని పూర్తి చేయాల్సిన అవసరం లేదు';

  @override
  String get homeNoCatchUpBody =>
      'కొంత కాలం అయింది, అది పర్వాలేదు. ఏదీ పోలేదు. ఒక్క నిమిషంతో మొదలుపెట్టండి.';

  @override
  String get homeOneMinuteReset => 'ఒక నిమిషం రీసెట్';

  @override
  String get homeLighterPlan => 'తేలికైన ప్లాన్';

  @override
  String get homeLighterPlanToast => 'ఈ రోజుకు ఒక చిన్న యాక్టివిటీ మాత్రమే';

  @override
  String get homeReviewTitle => 'నిపుణుల అభిప్రాయం సహాయపడవచ్చు';

  @override
  String get homeReviewBody =>
      'మీ ఇటీవలి స్క్రీనింగ్ ప్రకారం, అర్హత ఉన్న నిపుణులతో విషయాలు మాట్లాడటం మంచిది కావచ్చు. ఇది ఒక సూచన మాత్రమే, రోగనిర్ధారణ కాదు.';

  @override
  String get homeFindProfessional => 'నిపుణులను కనుగొనండి';

  @override
  String get homeNotNow => 'ఇప్పుడు కాదు';

  @override
  String get homeToday => 'ఈ రోజు';

  @override
  String get homeTomorrow => 'రేపు';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days రోజుల్లో',
      one: '1 రోజులో',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return 'అపాయింట్‌మెంట్ · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return 'వీడియో కన్సల్టేషన్ · $minutes నిమి';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · వీడియో, $minutes నిమి';
  }

  @override
  String get homeDetails => 'వివరాలు';

  @override
  String get homeReschedule => 'సమయం మార్చండి';

  @override
  String get homeJoinOpens => 'మొదలయ్యే 10 నిమిషాల ముందు జాయిన్ అవ్వవచ్చు.';

  @override
  String get homeAppointmentsEyebrow => 'అపాయింట్‌మెంట్‌లు';

  @override
  String get homeNothingBooked => 'ఏదీ బుక్ చేయలేదు';

  @override
  String get homeNothingBookedBody =>
      'ఎవరితోనైనా మాట్లాడాలనుకున్నప్పుడు, ఇక్కడ సమయం కనుగొనవచ్చు.';

  @override
  String get homeMoodQuestion => 'ఇప్పుడు మీరు ఎలా ఉన్నారు?';

  @override
  String get homeTapToCheckIn => 'చెక్-ఇన్ చేయడానికి ట్యాప్ చేయండి';

  @override
  String homeCheckInSavedMood(String mood) {
    return 'చెక్-ఇన్ సేవ్ అయింది · $mood';
  }

  @override
  String get homeAddDetail => 'వివరాలు జోడించండి';

  @override
  String get homeRoutineLoadError => 'మీ దినచర్య లోడ్ కాలేదు';

  @override
  String get homeDailyPlan => 'రోజువారీ యాక్టివిటీ ప్లాన్';

  @override
  String get homeTodaysRoutine => 'ఈ రోజు దినచర్య';

  @override
  String homeDoneCount(int done, int total) {
    return '$totalలో $done పూర్తయ్యాయి';
  }

  @override
  String get homeSeeAll => 'అన్నీ చూడండి';

  @override
  String get homeNothingPlanned =>
      'ఈ రోజుకు ఏదీ ప్లాన్ చేయలేదు. విశ్రాంతి కూడా ముఖ్యమే.';

  @override
  String homeRoutineMeta(String slot, int minutes) {
    return '$slot · $minutes నిమి';
  }

  @override
  String homeRoutineMetaWeb(String slot, int minutes, String category) {
    return '$slot · $minutes నిమి · $category';
  }

  @override
  String homeRoutineRowLabel(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String homeRoutineSkipped(String meta) {
    return '$meta · దాటవేశారు';
  }

  @override
  String get homeReplaceOrSkip => 'మార్చండి లేదా దాటవేయండి';

  @override
  String get homeNotTodayTitle => 'ఈ రోజు కాదా?';

  @override
  String get homeSwapShorter => 'ఇంకా చిన్నదానితో మార్చండి';

  @override
  String get homeSwappedToast => '3 నిమిషాల గ్రౌండింగ్‌తో మార్చాం';

  @override
  String get homeSkipKeepWeek => 'ఈ రోజుకు దాటవేయండి';

  @override
  String get homeSkippedToast => 'దాటవేశాం. ఇది పూర్తిగా ఫర్వాలేదు.';

  @override
  String get homeTalkItThrough => 'మాట్లాడి చూడండి';

  @override
  String get homeTalkPrompt => 'దీని గురించి మాట్లాడాలనుకుంటున్నారా?';

  @override
  String get homeAiCompanion => 'AI తోడు';

  @override
  String get homeHumanSupport => 'మనుషుల సహాయం';

  @override
  String get homeAiNotClinician => 'AI · క్లినీషియన్ కాదు';

  @override
  String get homeCompanionPrompt =>
      'మీ మనసులో ఏమున్నా, ఇక్కడ మీ మాటల్లోనే దాని గురించి మాట్లాడవచ్చు.';

  @override
  String get homeContinueConversation => 'సంభాషణ కొనసాగించండి';

  @override
  String get homeTalkByVoice => 'వాయిస్‌తో మాట్లాడండి';

  @override
  String get homeMoodWeekFew =>
      'మీ వారం రూపం చూడటానికి ఇంకొన్ని రోజులు చెక్-ఇన్ చేయండి.';

  @override
  String get homeMoodWeekSteady =>
      'మీరు చెక్-ఇన్ చేసిన రోజుల్లో స్థిరంగా ఉంది.';

  @override
  String homeMoodWeekRange(String low, String high) {
    return '$low అత్యల్పం, $high అత్యధికం.';
  }

  @override
  String get homeMoodMonthFew =>
      'ఇంకొన్ని వారాల చెక్-ఇన్‌లతో మీ ట్రెండ్ కనిపిస్తుంది.';

  @override
  String get homeMoodMonthUp => 'గత కొన్ని వారాలుగా నెమ్మదిగా పెరుగుతోంది.';

  @override
  String get homeMoodMonthDown =>
      'కొన్ని వారాల క్రితం కంటే కొంచెం తక్కువగా ఉంది.';

  @override
  String get homeMoodMonthSteady => 'గత కొన్ని వారాలుగా దాదాపు స్థిరంగా ఉంది.';

  @override
  String get homeMoodThisWeek => 'ఈ వారం మూడ్';

  @override
  String get homeMoodThisMonth => 'ఈ నెల మూడ్';

  @override
  String get homeRangeWeek => 'వారం';

  @override
  String get homeRangeMonth => 'నెల';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title. $summary';
  }

  @override
  String get homeAssessmentSummary => 'అసెస్‌మెంట్ సారాంశం';

  @override
  String get homeMoodCheckTypical => 'మూడ్ చెక్ · సాధారణ పరిధి';

  @override
  String get homeTodayScreening => 'ఈ రోజు · స్క్రీనింగ్, రోగనిర్ధారణ కాదు';

  @override
  String get homeResultTypicalLabel => 'ఫలితం పరిధిలోని సాధారణ భాగంలో ఉంది';

  @override
  String get homeWellbeingCheck => 'శ్రేయస్సు చెక్';

  @override
  String get homeSleepThisWeek => 'ఈ వారం నిద్ర';

  @override
  String get homeSleep => 'నిద్ర';

  @override
  String get homeAverage => 'సగటు';

  @override
  String homeSleepChartLabel(String average) {
    return 'మీ చెక్-ఇన్‌ల ఆధారంగా ఈ వారం ప్రతి రాత్రి నిద్ర. సగటు $average.';
  }

  @override
  String homeSleepLongest(String day) {
    return 'మీ చెక్-ఇన్ జవాబుల ప్రకారం, $day అత్యధికం.';
  }

  @override
  String get homeSleepEmpty =>
      'మీ రాత్రులను ఇక్కడ చూడటానికి చెక్-ఇన్‌లో నిద్ర ప్రశ్నకు జవాబు ఇవ్వండి.';

  @override
  String get homeSupportTitle => 'మీకు కావాలనుకున్నప్పుడు సహాయం';

  @override
  String get homeSupportBody =>
      'ఈ వారం సమయం ఉన్న సైకియాట్రిస్టులు, సైకాలజిస్టులు, కౌన్సెలర్లు.';

  @override
  String get homeNeedHelpNow => 'ఇప్పుడే సహాయం కావాలా?';

  @override
  String homeContactEmergency(String crisisLine) {
    return 'స్థానిక అత్యవసర సేవలను లేదా $crisisLineను సంప్రదించండి.';
  }

  @override
  String get homeEyebrow => 'హోమ్';

  @override
  String get homeCheckInSubtitle =>
      'మీరు ఎలా ఉన్నారో గమనించడానికి ఒక నిమిషం. మూడ్ ఒక్కటే అవసరం; మిగిలినవన్నీ ఐచ్ఛికం.';

  @override
  String get homeCancel => 'రద్దు చేయండి';

  @override
  String get homeSaveCheckIn => 'చెక్-ఇన్ సేవ్ చేయండి';

  @override
  String get homeScaleEnergyQuestion => 'మీ శక్తి ఎలా ఉంది?';

  @override
  String get homeEnergyLow => 'తక్కువ';

  @override
  String get homeEnergySteady => 'స్థిరంగా';

  @override
  String get homeEnergyHigh => 'ఎక్కువ';

  @override
  String get homeScaleSleepQuestion => 'నిన్న రాత్రి ఎలా నిద్రపోయారు?';

  @override
  String get homeSleepPoorly => 'సరిగా లేదు';

  @override
  String get homeSleepLightly => 'తేలికగా';

  @override
  String get homeSleepOkay => 'పర్వాలేదు';

  @override
  String get homeSleepWell => 'బాగా';

  @override
  String get homeScaleStressQuestion => 'ఈ రోజు ఎంత ఒత్తిడి అనిపించింది?';

  @override
  String get homeStressVeryLittle => 'చాలా తక్కువ';

  @override
  String get homeStressSome => 'కొంత';

  @override
  String get homeStressQuiteALot => 'చాలా ఎక్కువ';

  @override
  String get homeChooseOne => 'ఒకటి ఎంచుకోండి';

  @override
  String get homeOptional => 'ఐచ్ఛికం';

  @override
  String get homeNoteLabel => 'ఏదైనా గుర్తుంచుకోవాలనుకుంటున్నారా? (ఐచ్ఛికం)';

  @override
  String get homeNoteHint => 'ఈ రోజు గురించి ఒక మాట లేదా కొన్ని వాక్యాలు';

  @override
  String get homeNoteHelper => 'ఈ నోట్‌ను మీరు మాత్రమే చూడగలరు.';

  @override
  String get homeCheckInPrivacy =>
      'కాలక్రమేణా ప్యాటర్న్‌లను గమనించడానికి చెక్-ఇన్‌లు సహాయపడతాయి. అవి మీకు మాత్రమే, రోగనిర్ధారణ కాదు. మీకు నచ్చినది ఏదైనా దాటవేయండి.';

  @override
  String get homeSupportSheetTitle =>
      'మీరు దీన్ని ఒంటరిగా ఎదుర్కోవాల్సిన అవసరం లేదు';

  @override
  String get homeSupportSheetBody =>
      'మీ చెక్-ఇన్ సేవ్ అయింది. మీరు రాసింది చాలా కష్టంగా అనిపిస్తోంది. మీకు మీరే హాని చేసుకోవాలనే ఆలోచనలపై మీరు చర్య తీసుకోవచ్చని అనిపిస్తే, లేదా ఇప్పుడు మీరు సురక్షితంగా లేకపోతే, దయచేసి ఇప్పుడే ఎవరితోనైనా మాట్లాడండి.';

  @override
  String get homeCall => 'కాల్ చేయండి';

  @override
  String get homeMoreHelp => 'ఇప్పుడే సహాయం పొందడానికి మరిన్ని మార్గాలు';

  @override
  String get homeBackToHome => 'హోమ్‌కు వెనుకకు';

  @override
  String get homeNotEmergency =>
      'Mettafy అత్యవసర సేవ కాదు, చెక్-ఇన్‌లను పర్యవేక్షించదు.';

  @override
  String get homeConnectionError =>
      'మీ కనెక్షన్ చెక్ చేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get homeMarkAllRead => 'అన్నీ చదివినట్లుగా గుర్తించండి';

  @override
  String get homeNotificationSettings => 'నోటిఫికేషన్ సెట్టింగ్స్';

  @override
  String get homeNotificationsNew => 'కొత్తవి';

  @override
  String get homeNotificationsEarlier => 'ఇంతకుముందువి';

  @override
  String get homeAllCaughtUpSentence => 'మీరు అన్నీ చూసేశారు.';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'మీరు చివరిసారి చూసినప్పటి నుంచి $count కొత్తవి.',
      one: 'మీరు చివరిసారి చూసినప్పటి నుంచి 1 కొత్తది.',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title. $body. $when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return 'చదవనిది. $title. $body. $when';
  }

  @override
  String get homeNotificationPrivacy =>
      'నోటిఫికేషన్లు మీ లాక్ స్క్రీన్‌పై ఫలితాలు, నిపుణుల పేర్లు లేదా సంభాషణ పాఠ్యాన్ని ఎప్పుడూ చూపవు.';

  @override
  String get homeFilterAll => 'అన్నీ';

  @override
  String get homeFilterUnread => 'చదవనివి';

  @override
  String homeFilterUnreadCount(int count) {
    return 'చదవనివి · $count';
  }

  @override
  String get homeAllCaughtUp => 'మీరు అన్నీ చూసేశారు';

  @override
  String get homeAllCaughtUpBody =>
      'కొత్త రిమైండర్లు, అప్‌డేట్‌లు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get homeNothingHereYet => 'ఇక్కడ ఇంకా ఏమీ లేదు';

  @override
  String get homeNothingHereYetBody =>
      'రిమైండర్లు, అపాయింట్‌మెంట్ అప్‌డేట్‌లు, మీ వారపు సమీక్ష ఇక్కడ కనిపిస్తాయి.';

  @override
  String get homeShowAll => 'అన్నీ చూపించండి';

  @override
  String get homeNotificationsLoadError => 'మీ నోటిఫికేషన్లను లోడ్ చేయలేకపోయాం';

  @override
  String get homeJustNow => 'ఇప్పుడే';

  @override
  String homeMinutesAgo(int minutes) {
    return '$minutes నిమి క్రితం';
  }

  @override
  String homeHoursAgo(int hours) {
    return '$hours గం క్రితం';
  }

  @override
  String get homeYesterday => 'నిన్న';

  @override
  String get homeSkyNoteWaiting =>
      'నిన్న రాత్రి మీరు మీ కోసం రాసుకున్న నోట్ కింద మీ కోసం ఎదురుచూస్తోంది.';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes నిమిషాలు',
      one: '1 నిమిషం',
    );
    return 'ఈ వారం $_temp0 అభ్యాసం. ప్రతి క్షణం కలిసి వస్తుంది.';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రోజులు',
      one: '1 రోజు',
    );
    return 'ఈ వారం మీరు $_temp0 చెక్-ఇన్ చేశారు.';
  }

  @override
  String get homeSkyFresh => 'ఈ రోజు ఒక చిన్న అడుగు చాలు.';

  @override
  String get homeSkyCaredToday => 'ఈ రోజు మీరు మీ కోసం సమయం కేటాయించుకున్నారు.';

  @override
  String get homeMoodReplyLow =>
      'చెప్పినందుకు ధన్యవాదాలు. ఈ రోజును చిన్నగా, సున్నితంగా ఉంచుకుందాం.';

  @override
  String get homeMoodReplyOkay =>
      'చెక్-ఇన్ చేసినందుకు ధన్యవాదాలు. మీ కోసం నిలకడగా ఉంచే ఒకటి ఇదిగో.';

  @override
  String get homeMoodReplyHigh =>
      'చాలా బాగుంది. ఆ భావన ఇంకాస్త నిలిచేలా చూద్దాం.';

  @override
  String get homeSupportStripTitle => 'ఎవరితోనైనా మాట్లాడాలనుకుంటున్నారా?';

  @override
  String get homeSupportStripBody =>
      'ఉచిత, గోప్యమైన సహాయం ఎప్పుడైనా అందుబాటులో ఉంది.';

  @override
  String get homeSupportStripAction => 'సహాయం';

  @override
  String get homeMomentEyebrow => 'ఈ రోజు మీ క్షణం';

  @override
  String get homeMomentWhyLow =>
      'మనసు బరువుగా ఉన్నప్పుడు, చిన్నగా, నిలకడగా. ఇందులో తప్పొప్పులు ఏమీ లేవు.';

  @override
  String get homeMomentWhyHigh =>
      'ఆగి గమనిస్తే మంచి క్షణాలు ఎక్కువ సేపు నిలుస్తాయి.';

  @override
  String get homeMomentDone =>
      'ఈ రోజుకి అయిపోయింది. ఇంకా ఏమైనా చేస్తే అది బోనస్.';

  @override
  String get homeMomentBegin => 'మొదలుపెట్టండి';

  @override
  String get homeMomentOtherIdeas => 'మరిన్ని ఆలోచనలు';

  @override
  String get homeMomentFewerIdeas => 'తక్కువ ఆలోచనలు';

  @override
  String get homeMomentOrIfYouPrefer => 'లేదా, మీకు నచ్చితే';

  @override
  String get homeMomentAllDone =>
      'ఈ రోజు ప్లాన్ పూర్తయింది. ఇంకా ఏమైనా చేస్తే అది బోనస్.';

  @override
  String get homeMomentExplore => 'అభ్యాసాలు చూడండి';

  @override
  String get homeSkyTitle => 'మీ ఆకాశం';

  @override
  String get homeSkyStay => 'నక్షత్రాలు ఉంటాయి. ఎప్పటికీ.';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ఇప్పటివరకు శ్రద్ధ చూపిన $count క్షణాలు',
      one: 'ఇప్పటివరకు శ్రద్ధ చూపిన 1 క్షణం',
      zero: 'మీ మొదటి నక్షత్రం ఒక్క క్షణం దూరంలో ఉంది',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return 'ప్రతి అభ్యాసం, చెక్-ఇన్ ఒక నక్షత్రాన్ని జోడిస్తుంది. $next నక్షత్రాలు అయినప్పుడు కొత్త నక్షత్రరాశి ఏర్పడుతుంది.';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count నక్షత్రాలు',
      one: '1 నక్షత్రం',
    );
    return '$_temp0, శ్రద్ధ చూపిన ప్రతి క్షణానికి ఒకటి';
  }

  @override
  String get homeFollowEyebrow => 'క్రితం మాటల్ని కొనసాగిస్తూ';

  @override
  String get homeFollowBetter => 'అనుకున్నదానికంటే బాగా జరిగింది';

  @override
  String get homeFollowStill => 'ఇంకా మనసులో ఉంది';

  @override
  String get homeFollowTalk => 'దీని గురించి మాట్లాడదాం';

  @override
  String get homeFollowBetterReply =>
      'భయపడినదానికంటే బాగా జరిగినందుకు సంతోషం. వచ్చేసారి గుర్తుంచుకోదగ్గ విషయం.';

  @override
  String get homeFollowStillReply =>
      'పర్వాలేదు. కొన్ని నిమిషాలు దాన్ని పక్కన పెట్టడం సహాయపడవచ్చు, లేదా మనం దాని గురించి మాట్లాడుకోవచ్చు.';

  @override
  String get homePatternEyebrow => 'మీ ప్యాటర్న్ రూపుదిద్దుకుంటోంది';

  @override
  String get homePatternBadge => 'మీకు ఎక్కువగా ఏది సహాయపడుతుంది · త్వరలో';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count చెక్-ఇన్‌లు',
      one: 'ఒక్క చెక్-ఇన్',
    );
    return 'ఇంకా $_temp0 తర్వాత మీ మొదటి ప్యాటర్న్ ఇక్కడ కనిపిస్తుంది, ఉదాహరణకు ఏ అభ్యాసం మీ సాయంత్రాలను మెరుగుపరుస్తుందో.';
  }

  @override
  String get homePatternReadyTitle => 'మీ మొదటి ప్యాటర్న్ సిద్ధంగా ఉంది';

  @override
  String get homePatternReadyBody =>
      'మీ సొంత చెక్-ఇన్‌ల నుంచి, మీ రోజులను సాధారణంగా ఏవి మెరుగుపరుస్తాయో చూడండి.';

  @override
  String get homeThoughtEyebrow => 'ఈ రోజు ఆలోచన';

  @override
  String get homeThoughtAnother => 'మరో ఆలోచన';

  @override
  String get homeThought1Head => 'పేరు పెడితే, అదుపు సులువు.';

  @override
  String get homeThought1Body =>
      'ఒక భావనను మాటల్లో పెడితే అది కాస్త చిన్నదిగా అనిపించవచ్చు.';

  @override
  String get homeThought2Head => 'విశ్రాంతి కూడా పనిలో భాగమే.';

  @override
  String get homeThought2Body =>
      'ఇప్పుడు కాస్త ఆగితేనే తర్వాత ముందుకు సాగగలరు.';

  @override
  String get homeThought3Head => 'మీ శ్వాస ఎప్పుడూ మీతోనే ఉంటుంది.';

  @override
  String get homeThought3Body =>
      'నెమ్మదిగా శ్వాస వదిలితే శరీరం స్థిమితపడుతుంది.';

  @override
  String get homeThought4Head => 'చిన్నదీ లెక్కలోకి వస్తుంది.';

  @override
  String get homeThought4Body => 'మీ పట్ల రెండు నిమిషాల ప్రేమ కూడా ప్రేమే.';

  @override
  String get homeThought5Head => 'భావనలు అతిథుల్లాంటివి.';

  @override
  String get homeThought5Body =>
      'అవి వస్తాయి, కాసేపు ఉంటాయి, తర్వాత వెళ్లిపోతాయి.';

  @override
  String get homeThought6Head => 'మీకు మీరే స్నేహితులుగా ఉండండి.';

  @override
  String get homeThought6Body =>
      'మీలాంటి రోజు గడిపిన స్నేహితుడికి మీరు ఏం చెబుతారు? అదే మీకు మీరు చెప్పుకుని చూడండి.';

  @override
  String get homeThought7Head => 'ఒక మంచి విషయాన్ని గమనించండి.';

  @override
  String get homeThought7Body =>
      'అది పెద్దది కానక్కర్లేదు. ఒక వేడి కప్పు, ఒక మంచి మాట, కాస్త ఆకాశం.';

  @override
  String get homeNoteEyebrowWrite => 'రేపటి మీ కోసం ఒక నోట్';

  @override
  String get homeNoteEyebrowRead => 'నిన్న రాత్రి నుంచి ఒక నోట్';

  @override
  String get homeNotePrompt => 'ఉదయం కోసం ఒక మంచి మాట రాసి ఉంచండి';

  @override
  String get homeTomorrowNoteHint =>
      'ఈ రోజును మీరు చక్కగా దాటారు. నెమ్మదిగా సాగండి.';

  @override
  String get homeNoteSave => 'రేపటి కోసం ఉంచండి';

  @override
  String get homeNoteSaved =>
      'సేవ్ అయింది. మీరు నిద్రలేచేసరికి ఇది మీ కోసం ఎదురుచూస్తుంది.';

  @override
  String get homeNoteChange => 'కొత్తది రాయండి';

  @override
  String homeNoteWritten(String time) {
    return 'మీరు $timeకి రాసింది';
  }

  @override
  String get homeNoteNotSaved =>
      'మీ నోట్ సేవ్ కాలేదు. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get homeRhythmTitle => 'సున్నితమైన చెక్-ఇన్ ఎప్పుడు కావాలి?';

  @override
  String get homeRhythmBody =>
      'మీరు ఎంచుకున్న సమయాల్లో మాత్రమే, రోజుకు రెండుసార్లకు మించి ఎప్పుడూ కాదు. సెట్టింగ్‌లలో ఎప్పుడైనా మార్చుకోవచ్చు.';

  @override
  String get homeRhythmMornings => 'ఉదయాలు';

  @override
  String get homeRhythmEvenings => 'సాయంత్రాలు';

  @override
  String get homeRhythmBoth => 'రెండూ';

  @override
  String get homeRhythmNotNow => 'ఇప్పుడు కాదు';

  @override
  String get homeRhythmSaved =>
      'అయిపోయింది. సెట్టింగ్‌లలో సమయాలను ఎప్పుడైనా మార్చుకోవచ్చు.';

  @override
  String get homeRhythmOff =>
      'చెక్-ఇన్‌లు లేవు. మీరు ఎప్పుడు తెరిచినా Mettafy ఇక్కడే ఉంటుంది.';

  @override
  String homeCompany(int count) {
    return 'గత గంటలో $count మంది Mettafyతో ఒక ప్రశాంత క్షణం గడిపారు';
  }

  @override
  String get homeWeekMoodDays => 'మీరు చెక్-ఇన్ చేసిన రోజుల్లో మూడ్';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day: $mood';
  }

  @override
  String get homeWeekNoCheckIn => 'చెక్-ఇన్ లేదు';

  @override
  String homeTomorrowEyebrow(String day) {
    return 'రేపు · $day';
  }

  @override
  String get homeTomorrowWaits =>
      'మీరు సిద్ధంగా ఉన్నప్పుడు ఇది ఇక్కడే ఉంటుంది.';

  @override
  String get insRangeWeek => 'వారం';

  @override
  String get insRangeMonth => 'నెల';

  @override
  String get insRangeQuarter => '3 నెలలు';

  @override
  String get insRangeWeekPhrase => 'ఈ వారం';

  @override
  String get insRangeMonthPhrase => 'గత నాలుగు వారాలు';

  @override
  String get insRangeQuarterPhrase => 'గత మూడు నెలలు';

  @override
  String insPeriod(String start, String end) {
    return '$start నుంచి $end వరకు';
  }

  @override
  String get insMetricMood => 'మూడ్';

  @override
  String get insMetricSleep => 'నిద్ర';

  @override
  String get insMetricStress => 'ఒత్తిడి';

  @override
  String get insMetricEnergy => 'శక్తి';

  @override
  String get insMetricPractice => 'అభ్యాసం';

  @override
  String get insMetricCheckins => 'చెక్-ఇన్‌లు';

  @override
  String get insLegendMood => 'మూడ్, మీరు ఇచ్చిన రేటింగ్';

  @override
  String get insLegendSleep => 'నిద్ర, గంటలు (అంచనా)';

  @override
  String get insLegendStress => 'ఒత్తిడి, మీరు ఇచ్చిన రేటింగ్';

  @override
  String get insLegendEnergy => 'శక్తి, మీరు ఇచ్చిన రేటింగ్';

  @override
  String get insLegendPractice => 'అభ్యాసం, నిమిషాలు';

  @override
  String get insLegendCheckins => 'చెక్-ఇన్‌లు';

  @override
  String insMinutes(int count) {
    return '$count నిమి.';
  }

  @override
  String get insCheckedIn => 'చెక్-ఇన్ చేశారు';

  @override
  String get insNoCheckIn => 'చెక్-ఇన్ లేదు';

  @override
  String insDaysOfTotal(int count, int total) {
    return '$totalలో $count రోజులు';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$totalలో $count';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return '$hours గం. $minutes నిమి.';
  }

  @override
  String get insYouAddedNote => 'మీరు ఒక నోట్ జోడించారు.';

  @override
  String get insUsualForming => 'మీ సాధారణ పరిధి ఇంకా తయారవుతోంది.';

  @override
  String insUsualClose(String value) {
    return 'మీ సాధారణ స్థాయికి దగ్గరగా ఉంది ($value).';
  }

  @override
  String insUsualLower(String value) {
    return 'మీ సాధారణ స్థాయి కంటే కొంచెం తక్కువ ($value).';
  }

  @override
  String insUsualHigher(String value) {
    return 'మీ సాధారణ స్థాయి కంటే కొంచెం ఎక్కువ ($value).';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric: $range ఎంట్రీలు ఏవీ లేవు.';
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
    return '$range $metric. అతి తక్కువ $low ($lowDay), అతి ఎక్కువ $high ($highDay). $baseline';
  }

  @override
  String insChartEvent(String day, String note) {
    return '$day, $note';
  }

  @override
  String insChartWithMarkers(String summary, String markers) {
    return '$summary గుర్తించిన రోజులు: $markers';
  }

  @override
  String get insSeeTrend => 'ట్రెండ్ చూడండి';

  @override
  String get insFindProfessional => 'నిపుణులను కనుగొనండి';

  @override
  String get insSignInToContinue => 'కొనసాగడానికి సైన్ ఇన్ చేయండి';

  @override
  String get insStateReady => 'డేటాతో ఓవర్‌వ్యూ';

  @override
  String get insStateLoading => 'లోడ్ అవుతోంది';

  @override
  String get insStateEmpty => 'ఖాళీ · ఇంకా చెక్-ఇన్‌లు లేవు';

  @override
  String get insStateInsufficient =>
      'బేస్‌లైన్ తయారవుతోంది · 3 కంటే తక్కువ చెక్-ఇన్‌లు';

  @override
  String get insStateConsent => 'ట్రెండ్‌లకు సమ్మతి అవసరం';

  @override
  String get insStateUpgrade => 'Mettafy Pro అవసరం · 3 నెలల వ్యూ';

  @override
  String get insStateError => 'లోపం';

  @override
  String get insSectionMoodStress => 'మూడ్ మరియు ఒత్తిడి';

  @override
  String get insSectionMoodStressDesc =>
      'సగటులు, మీరు ఎన్ని రోజులు నోట్ జోడించారో (నోట్ మాత్రం ఎప్పుడూ కాదు)';

  @override
  String get insSectionSleep => 'నిద్ర';

  @override
  String get insSectionSleepDesc =>
      'సగటు గంటలు, మీ సాధారణం కంటే తక్కువ నిద్రపోయిన రాత్రులు';

  @override
  String get insSectionPractice => 'అభ్యాసం మరియు దినచర్య';

  @override
  String get insSectionPracticeDesc => 'సెషన్‌లు మరియు నిమిషాలు';

  @override
  String get insSectionCheckins => 'చెక్-ఇన్ క్రమం';

  @override
  String get insSectionCheckinsDesc => 'మీరు ఎన్ని రోజులు చెక్-ఇన్ చేశారు';

  @override
  String get insSectionNotes => 'మీ చెక్-ఇన్ నోట్స్';

  @override
  String get insSectionNotesDesc =>
      'డిఫాల్ట్‌గా ఆఫ్. మీరు చేర్చితే తప్ప నోట్స్ ప్రైవేట్‌గానే ఉంటాయి';

  @override
  String get insSectionScreenings => 'స్క్రీనింగ్ ఫలితాలు';

  @override
  String get insSectionScreeningsDesc =>
      'తాజా ఫలితాలు మాత్రమే. ఇది స్క్రీనింగ్ ఫలితం, రోగనిర్ధారణ కాదు';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary $metricతో పోలిస్తే: $reading';
  }

  @override
  String get insLegendUsualRange => 'మీ సాధారణ పరిధి';

  @override
  String get insLegendNoted => 'మీరు గుర్తించినది';

  @override
  String get insTableUsualForming => 'సాధారణ పరిధి ఇంకా తయారవుతోంది';

  @override
  String get insTableNearUsual => 'మీ సాధారణానికి దగ్గరగా';

  @override
  String get insTableAboveUsual => 'మీ సాధారణం కంటే ఎక్కువ';

  @override
  String get insTableBelowUsual => 'మీ సాధారణం కంటే తక్కువ';

  @override
  String get insTableDay => 'రోజు';

  @override
  String get insTableDate => 'తేదీ';

  @override
  String get insTableCompared => 'సాధారణంతో పోలిక';

  @override
  String get insTableNoEntry => 'ఎంట్రీ లేదు';

  @override
  String get insTableNotEstimated => 'అంచనా వేయలేదు';

  @override
  String get insTimeRange => 'కాల వ్యవధి';

  @override
  String get insCaptionWeek => 'ఈ వారం';

  @override
  String get insCaptionMonth => 'గత 4 వారాలు';

  @override
  String get insCaptionQuarter => 'గత 3 నెలలు';

  @override
  String insOpenTrend(String metric) {
    return '$metric, వివరమైన ట్రెండ్ తెరవండి';
  }

  @override
  String insCheckinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count చెక్-ఇన్‌లు',
      one: '1 చెక్-ఇన్',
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
    return 'సాధారణ పరిధి తయారవుతోంది · $progress';
  }

  @override
  String get insHeatLess => 'తక్కువ';

  @override
  String get insHeatMoreMinutes => 'ఎక్కువ నిమిషాలు';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return 'గత $total రోజుల్లో $days రోజులు అభ్యాసం';
  }

  @override
  String get insCheckinConsistency => 'చెక్-ఇన్ క్రమం';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return 'గత $total రోజుల్లో $days రోజులు చెక్-ఇన్ చేశారు';
  }

  @override
  String get insMissedDaysNote =>
      'కొన్ని రోజులు మిస్ అయినా పర్వాలేదు. ట్రెండ్‌లు ఉన్న డేటానే వాడతాయి, ఖాళీలను అంచనాలతో ఎప్పుడూ నింపవు.';

  @override
  String get insPersonalGoals => 'వ్యక్తిగత లక్ష్యాలు';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title: $caption';
  }

  @override
  String get insHowWorkedOut => 'ఇది ఎలా లెక్కించాం';

  @override
  String get insHideHowWorkedOut => 'ఇది ఎలా లెక్కించామో దాచండి';

  @override
  String get insFactUsed => 'ఏ డేటా వాడింది';

  @override
  String get insFactWhen => 'ఎప్పుడు';

  @override
  String get insFactMayMean => 'దీని అర్థం ఏమై ఉండవచ్చు';

  @override
  String get insFactCannotTell => 'ఇది ఏం చెప్పలేదు';

  @override
  String get insNotNow => 'ఇప్పుడు కాదు';

  @override
  String get insReviewPromptNote =>
      'ఇది ఒక సూచన మాత్రమే, రోగనిర్ధారణ కాదు. మీరు ఎంచుకుంటే తప్ప ఏదీ షేర్ కాదు.';

  @override
  String get insInsufficientTitle => 'ట్రెండ్‌కి దాదాపు సరిపోతుంది';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count చెక్-ఇన్‌లు',
      two: 'రెండు చెక్-ఇన్‌లు',
      one: 'ఒక చెక్-ఇన్',
      zero: 'చెక్-ఇన్‌లు ఏవీ లేవు',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ఇంకా $count',
      one: 'ఇంకా ఒకటి',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return 'ఇప్పటివరకు $soFar. $more అయితే, ఊహించకుండానే మీ మొదటి గీతను గీయగలం.';
  }

  @override
  String get insCheckInNow => 'ఇప్పుడే చెక్-ఇన్ చేయండి';

  @override
  String get insInsufficientNote => 'ఖాళీలను మేం ఎప్పుడూ అంచనాలతో నింపం.';

  @override
  String get insConsentTitle => 'ట్రెండ్‌లు, ఇన్‌సైట్స్ ఆన్ చేయండి';

  @override
  String get insConsentBody =>
      'ఇన్‌సైట్స్ మీ సొంత చెక్-ఇన్‌లు, అభ్యాసాన్ని మీ సాధారణ స్థాయితో పోల్చి, ప్యాటర్న్‌లను చూపిస్తాయి. ఏదీ ఎవరితోనూ షేర్ కాదు.';

  @override
  String get insConsentCta => 'ఇన్‌సైట్స్ ఆన్ చేయండి';

  @override
  String get insConsentNote =>
      'ప్రైవసీ సెట్టింగ్‌లలో ఎప్పుడైనా దీన్ని ఆఫ్ చేయవచ్చు.';

  @override
  String get insErrorTitle => 'మీ ఇన్‌సైట్స్‌ను లోడ్ చేయలేకపోయాం';

  @override
  String get insErrorBody =>
      'సమస్య మా వైపు లేదా కనెక్షన్‌లో ఉంది. మీ డేటా సురక్షితంగా ఉంది.';

  @override
  String get insTryAgain => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get insErrorNote =>
      'ఇంకా పని చేయడం లేదా? ఇప్పుడు మీరు చేసే చెక్-ఇన్‌లు మేం తిరిగి వచ్చాక జోడించబడతాయి.';

  @override
  String get insEmptyTitle => 'మీ ట్రెండ్‌లు ఇక్కడే మొదలవుతాయి';

  @override
  String get insEmptyBody =>
      'కొన్నిసార్లు చెక్-ఇన్ చేస్తే, ఈ పేజీ మీ సొంత ప్యాటర్న్‌లతో నిండుతుంది: మూడ్, నిద్ర, అభ్యాసం.';

  @override
  String get insEmptyCta => 'మొదటి చెక్-ఇన్ చేయండి';

  @override
  String get insEmptyNote => 'దీనికి సుమారు పది సెకన్లు పడుతుంది.';

  @override
  String insCheckinsDone(int done, int total) {
    return '$totalలో $done చెక్-ఇన్‌లు పూర్తయ్యాయి';
  }

  @override
  String get insLoading => 'మీ ఇన్‌సైట్స్ లోడ్ అవుతున్నాయి';

  @override
  String get insStatePickerTitle => 'ఇన్‌సైట్స్ స్థితి ప్రివ్యూ';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first మరియు $second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day: $note';
  }

  @override
  String get insCompareWith => 'దీనితో పోల్చండి';

  @override
  String get insUsualFormingTitle => 'మీ సాధారణ పరిధి ఇంకా తయారవుతోంది';

  @override
  String insUsualFormingBody(String metric) {
    return '14 రోజుల $metric రేటింగ్‌ల నుంచి దీన్ని నిర్ణయిస్తాం. అప్పటివరకు గీత మీరు నమోదు చేసినదే చూపిస్తుంది, మేం ఏ పోలికలూ చేయం.';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return 'సాధారణ పరిధి: $progress';
  }

  @override
  String insDaysAWeek(String count) {
    return 'వారానికి $count రోజులు';
  }

  @override
  String insPerWeek(String value) {
    return 'వారానికి $value';
  }

  @override
  String get insComparedWithUsual => 'మీ సాధారణంతో పోలిస్తే';

  @override
  String get insYourUsual => 'మీ సాధారణం';

  @override
  String get insUsualExplained =>
      'ఈ వారానికి ముందు నాలుగు వారాల్లో మీ సొంత ఎంట్రీల మధ్య విలువే మీ సాధారణం.';

  @override
  String get insExplainShows => 'ఇది ఏం చూపిస్తుంది';

  @override
  String get insExplainNotShow => 'ఇది ఏం చూపించదు';

  @override
  String get insExplainNext => 'తర్వాత మీరు ఏం చేయవచ్చు';

  @override
  String get insThingsNoted => 'మీరు గుర్తించినవి';

  @override
  String get insNothingNoted =>
      'ఈ వ్యవధిలో ఏదీ గుర్తించలేదు. చెక్-ఇన్‌కు నోట్ జోడించిన రోజులు ఇక్కడ, చార్ట్‌లో గుర్తించబడతాయి; నోట్ మాత్రం ప్రైవేట్‌గానే ఉంటుంది.';

  @override
  String get insKeepItGoing => 'ఇలాగే కొనసాగించండి';

  @override
  String get insRelatedActivities => 'సంబంధిత యాక్టివిటీలు';

  @override
  String insActivityMeta(int minutes, String category) {
    return '$minutes నిమి. · $category';
  }

  @override
  String get insShareView => 'ఈ వ్యూను నిపుణులతో షేర్ చేయండి';

  @override
  String get insReportWeekly => 'వారపు రిపోర్ట్';

  @override
  String get insReportMonthly => 'నెలవారీ రిపోర్ట్';

  @override
  String get insReportQuarterly => 'మూడు నెలల సారాంశం';

  @override
  String get insExportCopied =>
      'సారాంశం కాపీ అయింది. ఈ వెర్షన్‌లో PDF ఎక్స్‌పోర్ట్ ఇంకా సిద్ధంగా లేదు.';

  @override
  String get insQuarterlyUpgradeTitle =>
      'త్రైమాసిక రిపోర్ట్ Mettafy Proతో వస్తుంది';

  @override
  String get insUseMonthlyReport => 'నెలవారీ రిపోర్ట్ వాడండి';

  @override
  String get insReportLoadFailed => 'మీ రిపోర్ట్‌ను లోడ్ చేయలేకపోయాం';

  @override
  String get insCheckConnection => 'మీ కనెక్షన్ చెక్ చేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get insReportLoading => 'మీ రిపోర్ట్ లోడ్ అవుతోంది';

  @override
  String get insStatCheckins => 'చెక్-ఇన్‌లు';

  @override
  String get insStatPractice => 'అభ్యాసం';

  @override
  String get insStatAvgSleep => 'సగటు నిద్ర';

  @override
  String get insWentWell => 'ఏవి బాగా జరిగాయి';

  @override
  String get insWorthNoticing => 'గమనించదగ్గవి';

  @override
  String get insSuggestionNextWeek => 'వచ్చే వారానికి సూచన';

  @override
  String get insSuggestion => 'సూచన';

  @override
  String get insUpdateRoutine => 'నా దినచర్య అప్‌డేట్ చేయండి';

  @override
  String get insTryIt => 'ప్రయత్నించండి';

  @override
  String get insReportFootnote =>
      'మీ సొంత చెక్-ఇన్‌లు, యాక్టివిటీ నుంచి తయారైంది. ఇది క్లినికల్ అసెస్‌మెంట్ కాదు. వారపు, నెలవారీ, మూడు నెలల రిపోర్ట్‌లు ఒకే ఫార్మాట్‌లో ఉంటాయి.';

  @override
  String get insShareWithPro => 'నిపుణులతో షేర్ చేయండి';

  @override
  String get insShareIntro =>
      'ఏం చేర్చాలో ఎంచుకోండి. కింద మీరు అంగీకరించే వరకు ఏదీ పంపబడదు, తర్వాత యాక్సెస్ ఉపసంహరించుకోవచ్చు.';

  @override
  String insSharedWith(String name) {
    return '$nameతో షేర్ చేశారు';
  }

  @override
  String get insSharedWithGeneric => 'మీ నిపుణులతో షేర్ చేశారు';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$period కాలానికి, మీరు ఎంచుకున్న $count విభాగాలను మాత్రమే వారు చూస్తారు.',
      one:
          '$period కాలానికి, మీరు ఎంచుకున్న 1 విభాగాన్ని మాత్రమే వారు చూస్తారు.',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => 'ఉపసంహరించండి';

  @override
  String get insWithdrawn =>
      'యాక్సెస్ ఉపసంహరించాం. సారాంశం ఇక షేర్ కావడం లేదు.';

  @override
  String get insWhatToInclude => 'ఏం చేర్చాలి';

  @override
  String get insSendTo => 'ఎవరికి పంపాలి';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · మీ కేర్ టీమ్';
  }

  @override
  String get insNobodyDownload => 'ఎవరికీ వద్దు, నేను డౌన్‌లోడ్ చేసుకుంటాను';

  @override
  String get insKeepCopy => 'మీ కోసం ఒక కాపీ ఉంచుకోండి';

  @override
  String get insPreviewWhatTheySee => 'వారు ఏం చూస్తారో ప్రివ్యూ చూడండి';

  @override
  String get insPreview => 'ప్రివ్యూ';

  @override
  String get insChooseOneSection => 'కొనసాగడానికి కనీసం ఒక విభాగం ఎంచుకోండి.';

  @override
  String get insShareSummary => 'సారాంశం షేర్ చేయండి';

  @override
  String get insExportPdf => 'PDF ఎక్స్‌పోర్ట్';

  @override
  String insConsentAgree(String name) {
    return 'ఈ సారాంశాన్ని $nameతో షేర్ చేయడానికి నేను అంగీకరిస్తున్నాను.';
  }

  @override
  String get insConsentDetail =>
      'వారు పైన ఉన్న విభాగాలను మాత్రమే చూస్తారు. ప్రైవసీ సెట్టింగ్‌లలో నేను ఎప్పుడైనా యాక్సెస్ ఉపసంహరించుకోవచ్చు.';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => 'టిక్ చేశారు';

  @override
  String get insNotChecked => 'టిక్ చేయలేదు';

  @override
  String get insPreviewNotes => 'ఈ వ్యవధిలోని మీ చెక్-ఇన్ నోట్స్, పూర్తిగా.';

  @override
  String get insPreviewScreenings =>
      'మీ తాజా స్క్రీనింగ్ ఫలితాలు. ఇది స్క్రీనింగ్ ఫలితం, రోగనిర్ధారణ కాదు.';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return '$name సమ్మతితో షేర్ చేసిన, స్వయంగా నమోదు చేసిన డేటా. ఇది క్లినికల్ అసెస్‌మెంట్ కాదు.';
  }

  @override
  String insNotIncluded(String sections) {
    return 'చేర్చలేదు: $sections.';
  }

  @override
  String get insNotIncludedNothing => 'చేర్చనివి: ఏమీ లేవు.';

  @override
  String get insTitle => 'ఇన్‌సైట్స్';

  @override
  String get insWhatWeNoticed => 'మేం గమనించినవి';

  @override
  String get insOverviewFootnote =>
      'మీ సొంత చెక్-ఇన్‌లు, యాక్టివిటీ నుంచి తయారైంది. ఇది క్లినికల్ అసెస్‌మెంట్ కాదు.';

  @override
  String get insViewAsChart => 'చార్ట్‌గా చూడండి';

  @override
  String get insViewAsTable => 'టేబుల్‌గా చూడండి';

  @override
  String get insDownloadPdf => 'PDFగా డౌన్‌లోడ్ చేయండి';

  @override
  String get insWebSubtitle =>
      'మీ సాధారణ స్థాయితో పోల్చిన మీ సొంత ప్యాటర్న్‌లు. మీ చెక్-ఇన్‌లు, యాక్టివిటీ నుంచి తయారైనవి.';

  @override
  String get insPreviewStates => 'ఇన్‌సైట్స్ స్థితుల ప్రివ్యూ';

  @override
  String get insStatCheckinDays => 'చెక్-ఇన్ రోజులు';

  @override
  String get insStatAverageSleep => 'సగటు నిద్ర';

  @override
  String get insStatAverageMood => 'సగటు మూడ్, 5లో';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source. $period.';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period. మీ దగ్గరే ఉంచుకోండి లేదా మీ కేర్ టీమ్‌లో ఎవరితోనైనా షేర్ చేయండి.';
  }

  @override
  String get insDownloadPdfShort => 'PDF డౌన్‌లోడ్';

  @override
  String get onbTagline => 'రోజుకొక అడుగుతో, మరింత స్థిరంగా';

  @override
  String get onbSplashOpening => 'Mettafy తెరుచుకుంటోంది';

  @override
  String onbStepOf(int step, int total) {
    return '$totalలో $stepవ దశ';
  }

  @override
  String get onbBack => 'వెనుకకు';

  @override
  String get onbSkip => 'దాటవేయండి';

  @override
  String get onbContinue => 'కొనసాగించండి';

  @override
  String get onbOptional => 'ఐచ్ఛికం';

  @override
  String get onbDone => 'పూర్తయింది';

  @override
  String get onbWelcomeOrbLabel => 'Mettafy తోడు';

  @override
  String get onbWelcomeBody =>
      'మీ మనసుకు ఒక తోడు: చెక్-ఇన్ చేయండి, అభ్యాసం చేయండి, కావాలనుకున్నప్పుడు నిపుణులను సంప్రదించండి.';

  @override
  String get onbCreateAccount => 'మీ ఖాతాను సృష్టించండి';

  @override
  String get onbHaveAccount => 'నాకు ఇప్పటికే ఖాతా ఉంది';

  @override
  String get onbWelcomeAdultsNote =>
      '18 ఏళ్లు, అంతకంటే ఎక్కువ వయసు ఉన్నవారి కోసం. Mettafy మీ శ్రేయస్సుకు తోడ్పడుతుంది, నిపుణుల సంరక్షణకు ప్రత్యామ్నాయం కాదు.';

  @override
  String get onbProSignInLink => 'నిపుణుల సైన్-ఇన్';

  @override
  String get onbAdminSignInLink => 'అడ్మిన్ సైన్-ఇన్';

  @override
  String get onbWelcomeStoryTitle =>
      'రోజువారీ మానసిక శ్రేయస్సు కోసం తెలివైన తోడు';

  @override
  String get onbWelcomeStoryBody =>
      'స్క్రీనింగ్, రోజువారీ అభ్యాసం, మనుషుల సంరక్షణ, అన్నీ ఒకే ప్రశాంతమైన చోట. మీ ఫోన్, టాబ్లెట్ లేదా కంప్యూటర్‌లో వాడండి.';

  @override
  String get onbStoryTitle => 'ఇది మీదిగా అనిపించేలా, కొన్ని ప్రశ్నలు';

  @override
  String get onbStoryBody =>
      'సుమారు ఐదు నిమిషాలు. జవాబు ఇవ్వకూడదనుకున్నది ఏదైనా దాటవేయండి, తర్వాత మీ ఫోన్‌లో కొనసాగించవచ్చు.';

  @override
  String get onbStoryPointPrivate => 'మీ జవాబులు మీకు మాత్రమే';

  @override
  String get onbStoryPointScreening =>
      'స్క్రీనింగ్ మీకు తోడ్పడుతుంది. ఎప్పుడూ రోగనిర్ధారణ చేయదు';

  @override
  String get onbStoryPointDevices =>
      'ఇక్కడ మొదలుపెట్టండి, ఏ పరికరంలోనైనా పూర్తి చేయండి';

  @override
  String get onbStoryPointTwoStep => 'ప్రతి సైన్-ఇన్‌కు రెండు దశల ధృవీకరణ';

  @override
  String get onbAccountEye => 'ఖాతా';

  @override
  String get onbAccountTitle => 'మీ ఖాతాను సృష్టించండి';

  @override
  String get onbAccountBody =>
      'మీ ఇమెయిల్‌తోనే మీరు సైన్ ఇన్ చేస్తారు, ఖాతాను తిరిగి పొందుతారు. దాన్ని ఇంకెవరూ చూడరు.';

  @override
  String get onbAccountCta => 'ఖాతా సృష్టించండి';

  @override
  String get onbAccountErrorTitle => 'మీ ఖాతాను సృష్టించలేకపోయాం';

  @override
  String get onbFirstNameLabel => 'మొదటి పేరు';

  @override
  String get onbFirstNameHint => 'మిమ్మల్ని ఏమని పిలవాలి?';

  @override
  String get onbEmailLabel => 'ఇమెయిల్ చిరునామా';

  @override
  String get onbEmailHint => 'you@example.com';

  @override
  String get onbPasswordLabel => 'పాస్‌వర్డ్';

  @override
  String get onbPasswordHint => 'పాస్‌వర్డ్ ఎంచుకోండి';

  @override
  String get onbPasswordHelper =>
      'కనీసం 12 అక్షరాలు. ఒక చిన్న వాక్యం బాగా పనిచేస్తుంది.';

  @override
  String get onbNameError => 'మిమ్మల్ని ఏమని పిలవాలో చెప్పండి';

  @override
  String get onbEmailRequired => 'మీ ఇమెయిల్ చిరునామాను నమోదు చేయండి';

  @override
  String get onbEmailInvalid =>
      'ఇమెయిల్ చిరునామాను సరిచూడండి. ఇది you@example.com లా ఉండాలి';

  @override
  String get onbPasswordError =>
      'కనీసం 12 అక్షరాలు వాడండి. ఒక చిన్న వాక్యం బాగా పనిచేస్తుంది.';

  @override
  String get onbLoginEye => 'లాగిన్';

  @override
  String get onbLoginTitle => 'తిరిగి స్వాగతం';

  @override
  String get onbLoginBody => 'ఆపిన చోటు నుంచే కొనసాగించండి.';

  @override
  String get onbLoginCta => 'లాగిన్ చేయండి';

  @override
  String get onbLoginForgot => 'పాస్‌వర్డ్ మర్చిపోయారా?';

  @override
  String get onbSignInStoryBody =>
      'ఆపిన చోటు నుంచే కొనసాగించండి: మీ దినచర్య, మీ చెక్-ఇన్‌లు, మీరు సేవ్ చేసినవన్నీ.';

  @override
  String get onbSignInEmailInvalid => 'ఇమెయిల్ చిరునామాను సరిచూడండి';

  @override
  String get onbPasswordRequired => 'మీ పాస్‌వర్డ్ నమోదు చేయండి';

  @override
  String get onbRecoveryCodeError => 'పూర్తి రికవరీ కోడ్ నమోదు చేయండి';

  @override
  String get onbCodeError => 'మీ ఆథెంటికేటర్ యాప్‌లోని 6 అంకెలను నమోదు చేయండి';

  @override
  String get onbForgotToast => 'ఆ ఇమెయిల్‌కు ఖాతా ఉంటే, రీసెట్ లింక్ వస్తోంది.';

  @override
  String get onbProStoryTitle =>
      'మీ క్లయింట్లు, వారు షేర్ చేయాలనుకున్నది మాత్రమే';

  @override
  String get onbProStoryBody =>
      'అపాయింట్‌మెంట్‌లు, షేర్ చేసిన స్క్రీనింగ్‌లు, కేర్ ప్లాన్‌లు చూడటానికి మీ Mettafy వర్క్‌స్పేస్‌లో సైన్ ఇన్ చేయండి.';

  @override
  String get onbProStoryPointClients =>
      'మీరు ఏమి చూడవచ్చో క్లయింట్లే నిర్ణయిస్తారు';

  @override
  String get onbProStoryPointRecorded => 'ప్రతి యాక్సెస్ నమోదు అవుతుంది';

  @override
  String get onbAdminStoryTitle => 'Mettafyని సురక్షితంగా నడపండి';

  @override
  String get onbAdminStoryBody =>
      'కంటెంట్, సాధనాలు, వ్యక్తులు, విధానాలు. నోట్స్ లేదా సంభాషణల పాఠ్యాన్ని అడ్మిన్‌లు ఎప్పుడూ చూడరు.';

  @override
  String get onbAdminStoryPointRoles => 'పాత్ర ఆధారిత యాక్సెస్, సర్వర్‌లో అమలు';

  @override
  String get onbAdminStoryPointAudit =>
      'ప్రతి చర్య ఆడిట్ లాగ్‌లో నమోదు అవుతుంది';

  @override
  String get onbProSignInEye => 'నిపుణుల వర్క్‌స్పేస్';

  @override
  String get onbProSignInTitle => 'మీ వర్క్‌స్పేస్‌లో సైన్ ఇన్ చేయండి';

  @override
  String get onbProSignInBody =>
      'మీ ధృవీకరించిన వర్క్ ఖాతాను వాడండి. మీ క్లయింట్ల భద్రత కోసం రెండో దశ ఉంటుంది.';

  @override
  String get onbAdminSignInEye => 'నిర్వహణ';

  @override
  String get onbAdminSignInTitle => 'అడ్మిన్ కన్సోల్‌లో సైన్ ఇన్ చేయండి';

  @override
  String get onbAdminSignInBody =>
      'మీ అడ్మినిస్ట్రేటర్ ఖాతాను వాడండి. ప్రతి సైన్-ఇన్‌కు రెండో దశ ఉంటుంది.';

  @override
  String get onbSignInErrorTitle => 'అది పని చేయలేదు';

  @override
  String get onbWorkEmailLabel => 'వర్క్ ఇమెయిల్';

  @override
  String get onbSignInPasswordHint => 'మీ పాస్‌వర్డ్';

  @override
  String get onbNewToMettafy => 'Mettafyకి కొత్తా?';

  @override
  String get onbCreateAnAccount => 'ఖాతా సృష్టించండి';

  @override
  String get onbWorkspaceAccountsNote =>
      'వర్క్‌స్పేస్ ఖాతాలను ధృవీకరణ తర్వాత Mettafy సృష్టిస్తుంది. మీకు యాక్సెస్ కావాలంటే, మీ సంస్థ అడ్మినిస్ట్రేటర్‌ను అడగండి.';

  @override
  String get onbTwoStepTitle => 'రెండు దశల ధృవీకరణ';

  @override
  String get onbVerifyAndSignIn => 'ధృవీకరించి సైన్ ఇన్ చేయండి';

  @override
  String get onbUseAuthenticator => 'బదులుగా నా ఆథెంటికేటర్ యాప్ వాడతాను';

  @override
  String get onbUseRecoveryCode => 'బదులుగా రికవరీ కోడ్ వాడతాను';

  @override
  String get onbSecondStepEye => 'రెండో దశ';

  @override
  String get onbRecoveryTitle => 'రికవరీ కోడ్ నమోదు చేయండి';

  @override
  String get onbCodeTitle => 'మీ యాప్‌లోని కోడ్ నమోదు చేయండి';

  @override
  String get onbRecoveryBody =>
      'ధృవీకరణ సెటప్ చేసినప్పుడు మీరు సేవ్ చేసిన రికవరీ కోడ్‌లలో ఒకటి వాడండి. ప్రతి కోడ్ ఒక్కసారే పనిచేస్తుంది.';

  @override
  String get onbCodeBody =>
      'మీ ఆథెంటికేటర్ యాప్ తెరిచి, Mettafy కోసం చూపిన 6 అంకెల కోడ్ టైప్ చేయండి.';

  @override
  String get onbRecoveryCodeLabel => 'రికవరీ కోడ్';

  @override
  String get onbCodeLabel => '6 అంకెల కోడ్';

  @override
  String get onbAdminTwoStepNote =>
      'అడ్మిన్ ఖాతాలు ఎప్పుడూ రెండు దశల ధృవీకరణ వాడతాయి. కొత్త పరికరం నుంచి సైన్ ఇన్ చేస్తే ఆడిట్ లాగ్‌లో నమోదు అవుతుంది.';

  @override
  String get onbProTwoStepNote =>
      'నిపుణుల ఖాతాలు ఇతరులు షేర్ చేసిన సమాచారాన్ని తెరుస్తాయి కాబట్టి, అవి ఎప్పుడూ రెండు దశల ధృవీకరణ వాడతాయి.';

  @override
  String get onbAgeEye => 'అర్హత';

  @override
  String get onbAgeTitle => 'మీ వయసు 18 లేదా అంతకంటే ఎక్కువా?';

  @override
  String get onbAgeBody =>
      'Mettafy పెద్దల కోసం రూపొందించబడింది. మేము ఒక్కసారే అడుగుతాం, మీ జవాబును మాత్రమే ఉంచుకుంటాం.';

  @override
  String get onbAgeYes => 'అవును, నా వయసు 18 లేదా అంతకంటే ఎక్కువ';

  @override
  String get onbAgeNo => 'లేదు, నా వయసు 18 కంటే తక్కువ';

  @override
  String get onbUnderageTitle => 'Mettafy పెద్దల కోసం రూపొందించబడింది';

  @override
  String get onbUnderageBody =>
      'మాకు చెప్పినందుకు ధన్యవాదాలు. Mettafy 18 ఏళ్లు, అంతకంటే ఎక్కువ వయసు ఉన్నవారి కోసం రూపొందించబడింది, కాబట్టి మేము మీకు ఖాతా సెటప్ చేయలేము. మీరు నమోదు చేసిన వివరాలను మేము ఉంచుకోలేదు.';

  @override
  String get onbUnderageSupportTitle => 'ఎప్పుడైనా మాట్లాడటానికి ఎవరో ఒకరు';

  @override
  String get onbUnderageSupportBody =>
      'విషయాలు భారంగా అనిపిస్తే, ఉచితమైన, గోప్యమైన సహాయం ఇప్పుడే అందుబాటులో ఉంది.';

  @override
  String get onbGetHelp => 'సహాయం పొందండి';

  @override
  String get onbUnderageBackToStart => 'మొదటికి వెనుకకు';

  @override
  String get onbUnderageWrongAnswer => 'నేను తప్పు జవాబు ఎంచుకున్నాను';

  @override
  String get onbLanguageEye => 'భాష';

  @override
  String get onbLanguageTitle => 'మీకు ఏ భాష అత్యంత సహజంగా అనిపిస్తుంది?';

  @override
  String get onbLanguageBody =>
      'దీన్ని సెట్టింగ్స్‌లో ఎప్పుడైనా మార్చుకోవచ్చు.';

  @override
  String get onbAccessTitle => 'సౌకర్యం, యాక్సెసిబిలిటీ';

  @override
  String get onbAccessBody =>
      'వీటిని ఇప్పుడే లేదా ఎప్పుడైనా సెట్టింగ్స్‌లో సెట్ చేయండి.';

  @override
  String get onbAccessLargerText => 'పెద్ద అక్షరాలు';

  @override
  String get onbAccessLargerTextBody => 'యాప్ అంతటా పెద్ద అక్షరాలు';

  @override
  String get onbAccessReduceMotion => 'కదలికలు తగ్గించండి';

  @override
  String get onbAccessReduceMotionBody =>
      'తక్కువ యానిమేషన్లతో ప్రశాంతమైన స్క్రీన్లు';

  @override
  String get onbAccessCaptions => 'క్యాప్షన్లు, ట్రాన్స్‌క్రిప్ట్‌లు';

  @override
  String get onbAccessCaptionsBody => 'ప్రతి ఆడియో, వీడియో సెషన్‌లో చూపబడతాయి';

  @override
  String get onbIntroEye => 'ఇది ఎలా పనిచేస్తుంది';

  @override
  String get onbIntroTitle => 'Mettafy మీతో కలిసి ఏమి చేయగలదు';

  @override
  String get onbIntroBody =>
      'నాలుగు రకాల సహాయం, అన్నీ కలిపి లేదా ఒక్కొక్కటిగా వాడవచ్చు.';

  @override
  String get onbIntroUnderstandTitle => 'మీరు ఎక్కడ ఉన్నారో అర్థం చేసుకోండి';

  @override
  String get onbIntroUnderstandBody =>
      'మీకు ఒక అవగాహన ఇచ్చే చిన్న శ్రేయస్సు చెక్‌లు, ఎప్పుడూ రోగనిర్ధారణ కాదు.';

  @override
  String get onbIntroPractiseTitle => 'ప్రతిరోజూ కొంచెం అభ్యాసం చేయండి';

  @override
  String get onbIntroPractiseBody =>
      'మీ రోజుకు సరిపోయేలా యోగా, శ్వాస, ధ్యానం, నిద్రకు సహాయం.';

  @override
  String get onbIntroThinkTitle => 'మనసులోది బయటకు చెప్పండి';

  @override
  String get onbIntroThinkBody =>
      'ఏ సమయంలోనైనా విషయాలు మాట్లాడుకోవడానికి ఒక AI తోడు.';

  @override
  String get onbIntroPersonTitle => 'ఒక మనిషిని సంప్రదించండి';

  @override
  String get onbIntroPersonBody =>
      'మనుషుల సంరక్షణ కావాలనుకున్నప్పుడు సైకియాట్రిస్టులు, సైకాలజిస్టులు, కౌన్సెలర్లు.';

  @override
  String get onbGoalsEye => 'మీ లక్ష్యాలు';

  @override
  String get onbGoalsTitle => 'మీకు ఇంకా ఏమి కావాలి?';

  @override
  String get onbGoalsBody =>
      'సరిపోయేవన్నీ ఎంచుకోండి. దీనితో మీ మొదటి దినచర్య రూపొందుతుంది.';

  @override
  String get onbGoalSleep => 'బాగా నిద్రపోవాలి';

  @override
  String get onbGoalCalm => 'ప్రశాంతంగా ఉండాలి';

  @override
  String get onbGoalStress => 'ఒత్తిడిని ఎదుర్కోవాలి';

  @override
  String get onbGoalMood => 'మూడ్ మెరుగవ్వాలి';

  @override
  String get onbGoalFocus => 'బాగా దృష్టి పెట్టాలి';

  @override
  String get onbGoalHabit => 'రోజువారీ అలవాటు చేసుకోవాలి';

  @override
  String get onbConcernsEye => 'ప్రస్తుతం';

  @override
  String get onbConcernsTitle => 'ఈ మధ్య ఏదైనా మిమ్మల్ని బాధపెడుతోందా?';

  @override
  String get onbConcernsBody => 'ఐచ్ఛికం. వర్తించేవి ఎంచుకోండి.';

  @override
  String get onbConcernsWhy =>
      'ఎందుకు అడుగుతున్నామంటే: ఈ జవాబులు సూచనలను మీకు తగినట్లుగా మార్చడానికి మాత్రమే. ఇవి రోగనిర్ధారణ కాదు, మీరు ఎంచుకుంటే తప్ప ఎవరితోనూ షేర్ చేయబడవు.';

  @override
  String get onbConcernWindingDown => 'విశ్రాంతి తీసుకోవడం కష్టంగా ఉంది';

  @override
  String get onbConcernWorry => 'ఆపలేని ఆందోళనలు';

  @override
  String get onbConcernLowEnergy => 'శక్తి లేదా మూడ్ తక్కువగా ఉంది';

  @override
  String get onbConcernLonely => 'ఒంటరిగా అనిపిస్తోంది';

  @override
  String get onbConcernPressure => 'పని లేదా చదువు ఒత్తిడి';

  @override
  String get onbDayEye => 'మీ రోజు';

  @override
  String get onbDayTitle => 'మీ సాధారణ రోజు ఎలా ఉంటుంది?';

  @override
  String get onbDayBody => 'మీకు అనువైన సమయాల్లో సూచనలు వచ్చేలా.';

  @override
  String get onbDayDesk => 'ఎక్కువగా డెస్క్ దగ్గరే';

  @override
  String get onbDayOnFeet => 'రోజంతా ఎక్కువగా నిలబడే/తిరిగే పని';

  @override
  String get onbDayShifts => 'షిఫ్ట్‌లు లేదా క్రమం లేని సమయాలు';

  @override
  String get onbDayCaring => 'ఇంట్లో ఇతరులను చూసుకోవడం';

  @override
  String get onbDayStudying => 'చదువుకుంటున్నాను';

  @override
  String get onbSleepEye => 'నిద్ర';

  @override
  String get onbSleepTitle => 'ఈ నెల మీ నిద్ర ఎలా ఉంది?';

  @override
  String get onbSleepBody => 'మీకు బాగా సరిపోయేదాన్ని ఎంచుకోండి.';

  @override
  String get onbSleepWhy =>
      'నిద్ర జవాబులు మీ విశ్రాంతి సమయాన్ని సెట్ చేయడానికి సహాయపడతాయి. దీన్ని దాటవేసి తర్వాత జోడించవచ్చు.';

  @override
  String get onbSleepEasily => 'నాకు సులభంగా నిద్ర పడుతుంది';

  @override
  String get onbSleepSlow => 'నిద్ర పట్టడానికి కొంత సమయం పడుతుంది';

  @override
  String get onbSleepWakeNight => 'రాత్రి మధ్యలో మెలకువ వస్తుంది';

  @override
  String get onbSleepWakeEarly => 'చాలా త్వరగా మెలకువ వస్తుంది';

  @override
  String get onbSleepVaries => 'చాలా మారుతూ ఉంటుంది';

  @override
  String get onbExperienceEye => 'అనుభవం';

  @override
  String get onbExperienceTitle => 'మీరు యోగా లేదా ధ్యానం ప్రయత్నించారా?';

  @override
  String get onbExperienceBody =>
      'సరైన స్థాయి అంటూ ఏదీ లేదు. మీరు ఉన్న చోటు నుంచే మొదలుపెడతాం.';

  @override
  String get onbExperienceNew => 'రెండూ కొత్తే';

  @override
  String get onbExperienceYoga => 'కొంత యోగా';

  @override
  String get onbExperienceMeditation => 'కొంత ధ్యానం';

  @override
  String get onbExperienceRegular => 'నేను క్రమం తప్పకుండా అభ్యాసం చేస్తాను';

  @override
  String get onbExperienceChair => 'కూర్చుని లేదా కుర్చీలో చేసే అభ్యాసం ఇష్టం';

  @override
  String get onbExperienceChairNote => 'ముందుగా కుర్చీ ఆప్షన్లు అందిస్తాం';

  @override
  String get onbPrefsEye => 'ఇష్టాలు';

  @override
  String get onbPrefsTitle => 'మీకు ఏమి చేయడం ఇష్టం?';

  @override
  String get onbPrefsBody =>
      'మొదలుపెట్టడానికి కొన్ని ఎంచుకోండి. మీ దినచర్య వీటిపై ఆధారపడుతుంది.';

  @override
  String get onbPrefBreathing => 'శ్వాస వ్యాయామాలు';

  @override
  String get onbPrefMeditation => 'గైడెడ్ ధ్యానం';

  @override
  String get onbPrefYoga => 'సున్నితమైన యోగా';

  @override
  String get onbPrefSleepAudio => 'నిద్ర ఆడియో';

  @override
  String get onbPrefJournalling => 'జర్నలింగ్ ప్రాంప్ట్‌లు';

  @override
  String get onbPrefWalks => 'చిన్న నడకలు';

  @override
  String get onbCheckEye => 'శ్రేయస్సు చెక్';

  @override
  String get onbAssessTitle => 'మొదలుపెట్టడానికి ఒక చిన్న చెక్';

  @override
  String get onbAssessBody =>
      'పదహారు ప్రశ్నలు, సుమారు ఐదు నిమిషాలు. ఇది మీకు ఒక మొదటి అవగాహన ఇస్తుంది, మీ ప్లాన్‌ను మీకు తగినట్లుగా మారుస్తుంది.';

  @override
  String get onbAssessCta => 'చెక్ మొదలుపెట్టండి';

  @override
  String get onbAssessLater => 'తర్వాత చేస్తాను';

  @override
  String get onbAssessScreeningTitle => 'ఇది స్క్రీనింగ్, రోగనిర్ధారణ కాదు';

  @override
  String get onbAssessScreeningBody =>
      'అర్హత ఉన్న నిపుణులు మాత్రమే రోగనిర్ధారణ చేయగలరు.';

  @override
  String get onbAssessPauseTitle => 'ఎప్పుడు కావాలంటే అప్పుడు ఆపండి';

  @override
  String get onbAssessPauseBody =>
      'మీ జవాబులు సేవ్ అవుతాయి, మీరు తిరిగి రావచ్చు.';

  @override
  String get onbAssessPrivateTitle => 'మీకు మాత్రమే';

  @override
  String get onbAssessPrivateBody =>
      'మీరు షేర్ చేస్తే తప్ప మీ జవాబులను ఎవరూ చూడరు.';

  @override
  String get onbConsentEye => 'సమ్మతి, గోప్యత';

  @override
  String get onbConsentTitle => 'మీ డేటా, మీ ఎంపికలు';

  @override
  String get onbConsentBody =>
      'చెక్ పనిచేయడానికి మొదటి రెండూ అవసరం. మిగిలినవి మీ ఇష్టం.';

  @override
  String get onbConsentCta => 'అంగీకరించి కొనసాగించండి';

  @override
  String get onbConsentWhy =>
      'వీటిలో దేన్నైనా సెట్టింగ్స్‌లో మార్చుకోవచ్చు, మీ డేటాను మీకు నచ్చినప్పుడు తొలగించవచ్చు.';

  @override
  String get onbConsentProcess =>
      'నా ఫలితాలు చూపడానికి నా జవాబులను ప్రాసెస్ చేయండి';

  @override
  String get onbConsentProcessNote => 'శ్రేయస్సు చెక్‌కు అవసరం';

  @override
  String get onbConsentPersonalise =>
      'సూచనలను నాకు తగినట్లుగా మార్చడానికి నా జవాబులను వాడండి';

  @override
  String get onbConsentPersonaliseNote => 'వ్యక్తిగతీకరణకు అవసరం';

  @override
  String get onbConsentCompanion => 'AI తోడు నా ఫలితాలను ప్రస్తావించవచ్చు';

  @override
  String get onbConsentResearch =>
      'అనామక డేటాతో Mettafyని మెరుగుపరచడంలో సహాయపడండి';

  @override
  String get onbConsentNeeded =>
      'శ్రేయస్సు చెక్‌కు మొదటి రెండూ అవసరం. చెక్ లేకుండా కూడా మీరు కొనసాగవచ్చు.';

  @override
  String get onbContinueWithoutCheck => 'చెక్ లేకుండా కొనసాగించండి';

  @override
  String get onbMediaConsentTitle => 'వాయిస్, వీడియో చెక్-ఇన్‌లు';

  @override
  String get onbMediaConsentNote => 'ఐచ్ఛికం · విడిగా అడుగుతాం';

  @override
  String get onbMediaConsentBody =>
      'తర్వాత చిన్న గైడెడ్ రికార్డింగ్‌లు ప్రయత్నించడానికి వీలు కల్పిస్తుంది. మీరు మొదలుపెట్టే వరకు ఏదీ రికార్డ్ కాదు, రికార్డింగ్ లేకపోవడం వల్ల మీకు ఏదీ ఆగిపోదు, దీన్ని సెట్టింగ్స్‌లో ఎప్పుడైనా ఉపసంహరించుకోవచ్చు.';

  @override
  String onbQuestionOf(int number, int total) {
    return '$totalలో $numberవ ప్రశ్న';
  }

  @override
  String get onbNextQuestion => 'తర్వాతి ప్రశ్న';

  @override
  String get onbPauseCheck => 'ఆపి, తర్వాత పూర్తి చేయండి';

  @override
  String get onbSkipQuestion => 'ఈ ప్రశ్నను దాటవేయండి';

  @override
  String get onbFinishCheck => 'చెక్ పూర్తి చేయండి';

  @override
  String get onbCheckPausedToast =>
      'మీ జవాబులు సేవ్ అయ్యాయి. అసెస్ నుంచి ఎప్పుడైనా చెక్‌ను కొనసాగించండి.';

  @override
  String get onbAnalysingTitle => 'మీ జవాబులను క్రోడీకరిస్తున్నాం';

  @override
  String get onbAnalysingBody =>
      'దీనికి కొన్ని సెకన్లు పడుతుంది. ఏదీ మీ ఖాతా నుంచి బయటకు వెళ్లదు.';

  @override
  String get onbAnalysingCta => 'నా మొదటి అవగాహన చూడండి';

  @override
  String get onbAnalysingReadyLabel => 'మీ మొదటి అవగాహన సిద్ధంగా ఉంది';

  @override
  String get onbAnalysingWorking => 'పని జరుగుతోంది';

  @override
  String get onbAnalysingReady => 'సిద్ధం';

  @override
  String get onbProfileEye => 'మీ శ్రేయస్సు ప్రొఫైల్';

  @override
  String get onbProfileTitle => 'మీ మొదటి అవగాహన';

  @override
  String get onbProfileBody =>
      'ఈ రోజు మీరు చెప్పిన దాని ఆధారంగా. ఇది స్క్రీనింగ్, రోగనిర్ధారణ కాదు.';

  @override
  String get onbProfileUnavailable =>
      'ప్రస్తుతం మీ చెక్‌కు స్కోర్ లెక్కించలేకపోయాం. అసెస్ నుంచి ఎప్పుడైనా దీన్ని చేయవచ్చు.';

  @override
  String get onbRecsEye => 'మీ కోసం సిఫార్సులు';

  @override
  String get onbRecsTitle => 'మీరు ఎక్కడ మొదలుపెట్టాలని మేము సూచిస్తున్నాం';

  @override
  String get onbRecsBody =>
      'మీరు మాకు చెప్పిన విషయాల నుంచే మీ రోజువారీ ప్రణాళిక మొదలవుతుంది. అందులోని ప్రతి సూచన అది ఎందుకు ఉందో చెబుతుంది.';

  @override
  String get onbRecsGoalBody =>
      'మీరు దీన్ని ఎంచుకున్నారు. మీ రోజువారీ ప్రణాళిక దీన్ని పరిగణనలోకి తీసుకుంటుంది.';

  @override
  String get onbRecsNoGoals =>
      'మీరు ఏ లక్ష్యాన్నీ ఎంచుకోలేదు, అందుకే మీ ప్రణాళిక సున్నితమైన మిశ్రమంతో మొదలవుతుంది. అయినా ప్రతి సూచన అది ఎందుకు ఉందో చెబుతుంది.';

  @override
  String get onbRoutineEye => 'మీ మొదటి దినచర్య';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes నిమిషాల్లో సరిపోయే రోజు',
      one: '1 నిమిషంలో సరిపోయే రోజు',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => 'ప్రస్తుతానికి, తేలికైన రోజు';

  @override
  String get onbRoutineBody =>
      'ఏ రోజైనా దేన్నైనా మార్చండి లేదా దాటవేయండి. తేలికైన ప్లాన్ ఎప్పుడూ ఒక్క ట్యాప్ దూరంలోనే ఉంటుంది.';

  @override
  String onbRoutineSlotBody(int minutes) {
    return 'సుమారు $minutes నిమి';
  }

  @override
  String get onbRoutineCta => 'బాగుంది';

  @override
  String get onbRoutineEdit => 'దినచర్య మార్చండి';

  @override
  String get onbRoutineEmpty =>
      'ఇంకా ఏదీ ప్లాన్ చేయలేదు. మీకు నచ్చినప్పుడు నా శ్రేయస్సు నుంచి ఒక చిన్న పని జోడించండి.';

  @override
  String get onbEditRoutineTitle => 'మీ మొదటి దినచర్యను మార్చండి';

  @override
  String get onbEditRoutineBody =>
      'సహాయపడేవాటిని ఉంచుకోండి. తర్వాత ఏ రోజైనా దేన్నైనా మార్చవచ్చు లేదా దాటవేయవచ్చు.';

  @override
  String get onbDoneEye => 'అంతా సిద్ధం';

  @override
  String get onbDoneTitleShort => 'మీరు సిద్ధంగా ఉన్నారు';

  @override
  String onbDoneTitle(String name) {
    return '$name, మీరు సిద్ధంగా ఉన్నారు';
  }

  @override
  String get onbDoneBody =>
      'మీ దినచర్య ఈ రోజే మొదలవుతుంది, మీరు మాట్లాడాలనుకున్నప్పుడల్లా తోడు ఇక్కడే ఉంటుంది.';

  @override
  String get onbGoHome => 'హోమ్‌కు వెళ్లండి';

  @override
  String get onbChapterAccount => 'ఖాతా';

  @override
  String get onbChapterAboutYou => 'మీ గురించి';

  @override
  String get onbChapterCheck => 'చెక్-ఇన్';

  @override
  String get onbChapterPlan => 'మీ ప్రణాళిక';

  @override
  String get setupCardTitle => 'Mettafyని మీదిగా చేసుకోండి';

  @override
  String get setupCardBody =>
      'మూడు చిన్న భాగాలు, సూచనలు మీకు సరిపోయేలా. ఏ క్రమంలోనైనా, వీలైనప్పుడు చేయండి.';

  @override
  String get setupAboutTime => 'సుమారు 2 నిమిషాలు';

  @override
  String get setupCheckTime => 'సుమారు 5 నిమిషాలు';

  @override
  String get setupRoutineTime => 'సుమారు 1 నిమిషం';

  @override
  String setupProgress(int done, int total) {
    return '$totalలో $done పూర్తయ్యాయి';
  }

  @override
  String get setupNotNow => 'ఇప్పుడు కాదు';

  @override
  String get setupDoneTitle => 'అంతా సిద్ధం';

  @override
  String get setupDoneBody =>
      'మీరు చెప్పిన దానికి తగ్గట్టుగా Mettafy ఇప్పుడు ఉంది. సెట్టింగ్స్‌లో ఎప్పుడైనా మార్చవచ్చు.';

  @override
  String get setupGotIt => 'సరే';

  @override
  String get setupSaved =>
      'సేవ్ అయింది. మీ సూచనలు ఇప్పుడు దీన్ని ఉపయోగిస్తాయి.';

  @override
  String get profSlotMorning => 'ఉదయం';

  @override
  String get profSlotMorningDetail => 'తేలికపాటి స్ట్రెచ్, ఒక చెక్-ఇన్';

  @override
  String get profSlotMidday => 'మధ్యాహ్నం';

  @override
  String get profSlotMiddayDetail => 'చిన్న శ్వాస రీసెట్';

  @override
  String get profSlotEvening => 'సాయంత్రం';

  @override
  String get profSlotEveningDetail => 'ఈ రోజు ఎలా గడిచింది?';

  @override
  String get profSlotWindDown => 'విశ్రాంతి సమయం';

  @override
  String get profSlotWindDownDetail => 'నిద్ర కోసం బాడీ స్కాన్';

  @override
  String get profTopicAppointments => 'అపాయింట్‌మెంట్ రిమైండర్‌లు';

  @override
  String get profTopicAppointmentsDetail => 'ఒక రోజు ముందు, 10 నిమిషాల ముందు';

  @override
  String get profTopicResults => 'ఫలితాలు సిద్ధం';

  @override
  String get profTopicResultsDetail =>
      'ఏదైనా చెక్ లేదా రిపోర్ట్ చదవడానికి సిద్ధమైనప్పుడు';

  @override
  String get profTopicInsights => 'వారపు సమీక్ష';

  @override
  String get profTopicInsightsDetail =>
      'ఆదివారం సాయంత్రం, మీ వారంపై ఒక చిన్న చూపు';

  @override
  String get profTopicCompanion => 'తోడు చెక్-ఇన్‌లు';

  @override
  String get profTopicCompanionDetail =>
      'సంభాషణను కొనసాగించమని అప్పుడప్పుడు ఒక చిన్న గుర్తు';

  @override
  String get profConsentAccountTitle => 'నా అకౌంట్‌ను నడపడం';

  @override
  String get profConsentAccountBody =>
      'Mettafy నాకు పనిచేసేలా నా ప్రొఫైల్, చెక్-ఇన్‌లు, ఫలితాలను భద్రపరచండి.';

  @override
  String get profConsentPersonalisationTitle =>
      'సూచనలను నాకు తగ్గట్టుగా మార్చడం';

  @override
  String get profConsentPersonalisationBody =>
      'దినచర్యలు, సూచనలు, ట్రెండ్‌లను రూపొందించడానికి నా సమాధానాలు, యాక్టివిటీని ఉపయోగించండి.';

  @override
  String get profConsentClinicalTitle => 'నా నిపుణులతో పంచుకోవడం';

  @override
  String profConsentClinicalBody(String pro) {
    return 'బుక్ చేసిన కన్సల్టేషన్‌ల కోసం మాత్రమే, నేను ఎంచుకున్న ఫలితాలు, సారాంశాలను $pro చూడనివ్వండి.';
  }

  @override
  String get profConsentAiTitle => 'AI ప్రాసెసింగ్';

  @override
  String get profConsentAiBody =>
      'నాకు సమాధానం ఇవ్వడానికి AI తోడు నా ఫలితాలు, చెక్-ఇన్‌లను చదవనివ్వండి. ఇది వైద్య నిపుణులు కాదు.';

  @override
  String get profConsentAudioTitle => 'వాయిస్ రికార్డింగ్';

  @override
  String get profConsentAudioBody =>
      'వాయిస్ చెక్-ఇన్‌ల కోసం నా గొంతును రికార్డ్ చేయండి. నేను ఎంచుకుంటే తప్ప ఉంచరు; ఎంచుకుంటే 7 రోజుల తర్వాత తొలగిస్తారు.';

  @override
  String get profConsentVideoTitle => 'వీడియో రికార్డింగ్';

  @override
  String get profConsentVideoBody =>
      'చెక్-ఇన్ కోసం వీడియో రికార్డ్ చేయండి. ఆ సెషన్‌కు మాత్రమే ఉపయోగిస్తారు, భావోద్వేగాల కోసం ఎప్పుడూ విశ్లేషించరు.';

  @override
  String get profConsentRemindersTitle => 'రిమైండర్‌లు';

  @override
  String get profConsentRemindersBody =>
      'నా దినచర్య, అపాయింట్‌మెంట్‌ల కోసం నాకు సున్నితమైన రిమైండర్‌లు పంపండి.';

  @override
  String get profConsentImprovementTitle => 'Mettafyని మెరుగుపరచడంలో సహాయం';

  @override
  String get profConsentImprovementBody =>
      'గుర్తింపు తొలగించిన, కలిపిన డేటాను పరిశోధనకు, ప్రోడక్ట్‌ను మెరుగుపరచడానికి ఉపయోగించండి. నా క్లినికల్ లేదా మీడియా డేటాపై మోడల్‌లకు శిక్షణ ఇవ్వడానికి ఎప్పుడూ ఉపయోగించరు.';

  @override
  String get profYourProfessional => 'మీ నిపుణులు';

  @override
  String get profViaOnboarding => 'ఆన్‌బోర్డింగ్';

  @override
  String get profViaSettings => 'సెట్టింగ్‌లు';

  @override
  String get profViaVoiceCheckIn => 'వాయిస్ చెక్-ఇన్';

  @override
  String get profViaBooking => 'బుకింగ్';

  @override
  String get profViaCompanion => 'తోడు';

  @override
  String get profRetRecordings => 'వాయిస్, వీడియో రికార్డింగ్‌లు';

  @override
  String get profRetRecordingsKept => 'మీరు ఎంచుకుంటే తప్ప ఉంచము';

  @override
  String get profRetRecordingsDetail =>
      'మీరు రికార్డింగ్‌ను ఉంచితే, 7 రోజుల తర్వాత అది తొలగించబడుతుంది.';

  @override
  String get profRetConversations => 'తోడుతో సంభాషణలు';

  @override
  String get profRetConversationsKept => 'మీరు తొలగించే వరకు';

  @override
  String get profRetConversationsDetail =>
      'ఎప్పుడైనా ఒకటి లేదా అన్నింటినీ తొలగించండి.';

  @override
  String get profRetCheckIns => 'చెక్-ఇన్‌లు, మూడ్';

  @override
  String get profRetWhileOpen => 'మీ అకౌంట్ తెరిచి ఉన్నంత వరకు';

  @override
  String get profRetDeletedWithAccount => 'మీ అకౌంట్‌తో పాటు తొలగించబడతాయి.';

  @override
  String get profRetScreening => 'స్క్రీనింగ్ ఫలితాలు';

  @override
  String get profRetClinicalNotes => 'క్లినికల్ నోట్స్';

  @override
  String get profRetClinicalNotesKept => 'చట్టం కోరినంత కాలం';

  @override
  String get profRetClinicalNotesDetail =>
      'వైద్య రికార్డు నియమాల ప్రకారం మీ నిపుణులు రాసి, భద్రపరుస్తారు.';

  @override
  String get profSeeYou => 'మీరు';

  @override
  String get profSeeYouSees => 'మీ అకౌంట్‌లోని ప్రతిదీ.';

  @override
  String get profSeePro => 'మీ నిపుణులు';

  @override
  String get profSeeProSees =>
      'బుక్ చేసిన కన్సల్టేషన్ కోసం మీరు పంచుకున్నది మాత్రమే. మీరు పంచుకోవడం ఆపగానే యాక్సెస్ ముగుస్తుంది.';

  @override
  String get profSeeProNever =>
      'మీరు సారాంశాన్ని పంచుకుంటే తప్ప, తోడుతో మీ సంభాషణలు.';

  @override
  String get profSeeAi => 'AI తోడు';

  @override
  String get profSeeAiSees =>
      'AI ప్రాసెసింగ్ ఆన్‌లో ఉన్నంత వరకు, మీ ఫలితాలు, చెక్-ఇన్‌లు.';

  @override
  String get profSeeAiNever =>
      'క్లినికల్ నోట్స్. పంచుకున్న కేర్ ప్లాన్‌ను చదవగలదు, కానీ ఎప్పుడూ మార్చలేదు.';

  @override
  String get profSeeAdmins => 'Mettafy అడ్మినిస్ట్రేటర్లు';

  @override
  String get profSeeAdminsSees =>
      'పర్యవేక్షణ కోసం, అకౌంట్ స్థితి, భద్రతా సంఘటనలు.';

  @override
  String get profSeeAdminsNever => 'ఏ నోట్, ఫలితం లేదా సంభాషణలోని విషయం.';

  @override
  String get profSeeOthers => 'యజమానులు, ఇతరులు';

  @override
  String get profSeeOthersSees => 'మీ గురించి ఏమీ కాదు.';

  @override
  String get profSeeOthersNever => 'ఏ వ్యక్తిగత డేటా అయినా, ఎప్పటికీ.';

  @override
  String get profGrantNothing => 'ప్రస్తుతానికి ఏమీ లేదు';

  @override
  String get profGrantCatScreening => 'స్క్రీనింగ్ ఫలితాలు';

  @override
  String get profGrantCatTrends => 'ట్రెండ్‌లు';

  @override
  String get profGrantCatAiSummaries => 'AI సారాంశాలు';

  @override
  String get profGrantCatCheckIns => 'చెక్-ఇన్‌లు';

  @override
  String get profGoalSleep => 'బాగా నిద్రపోవాలి';

  @override
  String get profGoalCalm => 'ప్రశాంతంగా ఉండాలి';

  @override
  String get profGoalStress => 'ఒత్తిడిని తట్టుకోవాలి';

  @override
  String get profGoalMood => 'మూడ్ మెరుగుపడాలి';

  @override
  String get profGoalFocus => 'బాగా దృష్టి పెట్టాలి';

  @override
  String get profGoalHabit => 'రోజువారీ అలవాటు చేసుకోవాలి';

  @override
  String get profDeviceBrowser => 'ఈ బ్రౌజర్';

  @override
  String get profDevicePhone => 'ఈ ఫోన్';

  @override
  String get profDeviceIos => 'ఈ iPhone లేదా iPad';

  @override
  String get profDeviceWindows => 'ఈ Windows కంప్యూటర్';

  @override
  String get profDeviceMac => 'ఈ Mac';

  @override
  String get profDeviceOther => 'ఈ పరికరం';

  @override
  String get profDeviceActiveNow => 'ఇప్పుడు యాక్టివ్‌గా ఉంది';

  @override
  String get profTopicAll => 'అన్నీ';

  @override
  String get profTopicSleep => 'నిద్ర';

  @override
  String get profTopicStress => 'ఒత్తిడి';

  @override
  String get profTopicMood => 'మూడ్';

  @override
  String get profTopicCare => 'సహాయం పొందడం';

  @override
  String get profTopicPrivacy => 'ప్రైవసీ';

  @override
  String get profGuideSleepTitle => 'మనసు నెమ్మదించడానికి ఎందుకు సమయం పడుతుంది';

  @override
  String get profGuideSleepSummary =>
      'నిద్రకు ముందు గంటలో ఏం జరుగుతుంది, దానికి సహాయపడే మూడు చిన్న మార్గాలు.';

  @override
  String get profGuideSleepBody1 =>
      'మీరు పడుకోవడానికి చాలా ముందే మీ శరీరం నిద్రకు సిద్ధమవడం మొదలుపెడుతుంది. ప్రకాశవంతమైన స్క్రీన్‌లు, ఆఫీసు మెసేజ్‌లు, ఎడతెగని ఆలోచనలు ఆ ప్రక్రియను ఆలస్యం చేయవచ్చు.';

  @override
  String get profGuideSleepBody2 =>
      'విశ్రాంతికి ఒక నిర్దిష్ట సమయం పెట్టుకోండి, ఆ తర్వాత లైట్లు తగ్గించండి, పడుకున్నాక చిన్న బాడీ స్కాన్ చేయండి.';

  @override
  String get profGuideSleepBody3 =>
      'నిద్ర సమస్యలు చాలా వారాలు కొనసాగితే లేదా మీ రోజులపై ప్రభావం చూపితే, ఒక నిపుణులతో మాట్లాడండి.';

  @override
  String get profGuideStressTitle => 'ఒత్తిడి: అది ఏమిటి, ఏది సహాయపడుతుంది';

  @override
  String get profGuideStressSummary =>
      'ఒత్తిడి ఒక సహజమైన ప్రతిస్పందన. దాన్ని ముందుగానే గుర్తించి ఎలా తగ్గించుకోవాలో ఇక్కడ ఉంది.';

  @override
  String get profGuideStressBody1 =>
      'కొద్దిసేపటి ఒత్తిడి మనం పని చేయడానికి సహాయపడుతుంది. అది ఆగకుండా కొనసాగితే, నిద్ర, మూడ్, దృష్టి దెబ్బతినవచ్చు.';

  @override
  String get profGuideStressBody2 =>
      'ఊపిరి ఎక్కువసేపు వదులుతూ నెమ్మదిగా శ్వాస తీసుకోవడం, కాసేపు నడవడం లేదా మీకు కలుగుతున్న భావనకు పేరు పెట్టడం నిమిషాల్లో దాన్ని తగ్గించగలవు.';

  @override
  String get profGuideLowTitle => 'నిరుత్సాహమైన రోజులను ఎలా ఎదుర్కోవాలి';

  @override
  String get profGuideLowSummary =>
      'అంతా భారంగా అనిపించే రోజుల కోసం చిన్న అడుగులు.';

  @override
  String get profGuideLowBody1 =>
      'నిరుత్సాహంగా ఉన్న రోజు, చిన్న లక్ష్యాలు పెట్టుకోండి: ఒక గ్లాసు నీళ్లు, ఒక స్నేహితుడికి ఒక మెసేజ్, బయట ఐదు నిమిషాలు.';

  @override
  String get profGuideLowBody2 =>
      'రెండు వారాలు లేదా అంతకంటే ఎక్కువ కాలం చాలా రోజులు మూడ్ తక్కువగా ఉంటే, ఒక నిపుణులు సహాయం చేయగలరు.';

  @override
  String get profGuideChooseTitle => 'నిపుణులను ఎంచుకోవడం';

  @override
  String get profGuideChooseSummary =>
      'సైకియాట్రిస్ట్, సైకాలజిస్ట్ లేదా కౌన్సెలర్? ఒక్కొక్కరు ఏం చేస్తారు, ఎలా ఎంచుకోవాలి.';

  @override
  String get profGuideChooseBody1 =>
      'సైకియాట్రిస్ట్‌లు డాక్టర్లు, వారు నిర్ధారించి మందులు రాయగలరు. సైకాలజిస్ట్‌లు, కౌన్సెలర్లు మాటల ద్వారా థెరపీ అందిస్తారు.';

  @override
  String get profGuideChooseBody2 =>
      'మీరు భాష, రోజులో సమయం, విధానం ఆధారంగా ఫిల్టర్ చేయవచ్చు, ఎప్పుడైనా నిపుణులను మార్చుకోవచ్చు.';

  @override
  String get profGuideScreeningTitle => 'స్క్రీనింగ్ ఫలితం అంటే ఏమిటి';

  @override
  String get profGuideScreeningSummary =>
      'స్క్రీనింగ్ ఫలితం సంభాషణకు ఒక ప్రారంభం మాత్రమే, నిర్ధారణ కాదు.';

  @override
  String get profGuideScreeningBody1 =>
      'ప్రశ్నావళులు శ్రద్ధ పెట్టాల్సిన అంశాలను సూచిస్తాయి. అర్హత కలిగిన నిపుణులు మాత్రమే నిర్ధారణ చేయగలరు.';

  @override
  String get profGuideScreeningBody2 =>
      'ఫలితాలు తటస్థ శ్రేణుల్లో చూపబడతాయి, వాటిని ఎవరు చూడాలో మీరే నిర్ణయిస్తారు.';

  @override
  String get profGuideDataTitle => 'మీ డేటా, మీ ఎంపిక';

  @override
  String get profGuideDataSummary =>
      'Mettafy ఏమి ఉంచుతుంది, ఎంతకాలం, దాన్ని మీతో ఎలా తీసుకెళ్లాలి.';

  @override
  String get profGuideDataBody1 =>
      'మీ డేటా యొక్క ప్రతి వినియోగానికి వేర్వేరు సమ్మతి ఉంటుంది, ఐచ్ఛికమైన వాటిలో దేనినైనా మీరు ఆఫ్ చేయవచ్చు.';

  @override
  String get profGuideDataBody2 =>
      'సెట్టింగ్‌లు, ప్రైవసీ మరియు డేటాలో కాపీని ఎక్స్‌పోర్ట్ చేయండి లేదా తొలగింపును అభ్యర్థించండి.';

  @override
  String get profFaqTherapyQ => 'Mettafy థెరపీకి ప్రత్యామ్నాయమా?';

  @override
  String get profFaqTherapyA =>
      'కాదు. Mettafy రోజువారీగా మీ మానసిక శ్రేయస్సుకు తోడ్పడుతుంది, అర్హత కలిగిన నిపుణులను చేరుకోవడానికి సహాయపడుతుంది. ఇది నిర్ధారణ లేదా చికిత్స చేయదు.';

  @override
  String get profFaqClinicianQ => 'AI తోడు వైద్య నిపుణులా?';

  @override
  String get profFaqClinicianA =>
      'కాదు. తోడు ఒక AI. ఇది మీరు ఆలోచించుకోవడానికి, యాక్టివిటీలు కనుగొనడానికి సహాయపడుతుంది, అవసరమైనప్పుడు మనుషుల వైపు మిమ్మల్ని మళ్లిస్తుంది.';

  @override
  String get profFaqWatchQ => 'నా సంభాషణలను ఎవరైనా గమనిస్తారా?';

  @override
  String get profFaqWatchA =>
      'మీ సంభాషణలను ఎవరూ రియల్ టైమ్‌లో పర్యవేక్షించరు. Mettafy అత్యవసర సేవ కాదు. మీకు తక్షణ సహాయం కావాలంటే, ఇప్పుడే సహాయం ఉపయోగించండి.';

  @override
  String get profFaqResultsQ => 'నా ఫలితాలను ఎవరు చూడగలరు?';

  @override
  String get profFaqResultsA =>
      'మీరు మాత్రమే, బుక్ చేసిన కన్సల్టేషన్ కోసం నిపుణులతో పంచుకోవాలని మీరు ఎంచుకుంటే తప్ప. మీరు ఎప్పుడైనా పంచుకోవడం ఆపవచ్చు.';

  @override
  String get profFaqCrisisQ => 'సంక్షోభ సహాయం Proలో భాగమా?';

  @override
  String get profFaqCrisisA =>
      'కాదు. ఇప్పుడే సహాయం, క్రైసిస్ లైన్‌లు, గ్రౌండింగ్ వ్యాయామాలు అందరికీ ఎల్లప్పుడూ ఉచితం.';

  @override
  String get profFaqDeleteQ => 'నా డేటాను ఎలా తొలగించాలి?';

  @override
  String get profFaqDeleteA =>
      'సెట్టింగ్‌లు, ప్రైవసీ మరియు డేటాకు వెళ్లండి. రికార్డింగ్‌లు, సంభాషణలు, ఫలితాలను ఒక్కొక్కటి ఒకే దశలో తొలగించవచ్చు, లేదా మీ మొత్తం అకౌంట్‌ను తొలగించవచ్చు.';

  @override
  String get profProfileTitle => 'ప్రొఫైల్';

  @override
  String get profSettingsTitle => 'సెట్టింగ్‌లు';

  @override
  String get profDisclaimer =>
      'Mettafy మానసిక శ్రేయస్సుకు తోడ్పడుతుంది. ఇది నిర్ధారణ చేయదు.';

  @override
  String get profResourcesTitle => 'వనరులు';

  @override
  String get profResourcesSubtitle =>
      'గైడ్‌లు, సమాధానాలు, కాల్ చేయాల్సిన వ్యక్తులు.';

  @override
  String get profGuidesHeader => 'గైడ్‌లు';

  @override
  String get profCommonQuestions => 'సాధారణ ప్రశ్నలు';

  @override
  String profAccountCardLabel(String name) {
    return 'అకౌంట్, $name';
  }

  @override
  String get profGroupAccount => 'అకౌంట్';

  @override
  String get profPlanProSubtitle =>
      'Mettafy Pro. ఇప్పుడే సహాయం ఎల్లప్పుడూ ఉచితం';

  @override
  String get profPlanFreeSubtitle =>
      'ఉచిత ప్లాన్. ఇప్పుడే సహాయం ఎల్లప్పుడూ ఉచితం';

  @override
  String get profGroupPrivacy => 'ప్రైవసీ';

  @override
  String get profGroupPreferences => 'ప్రాధాన్యతలు';

  @override
  String get profAppearance => 'రూపం';

  @override
  String get profGroupSupport => 'సపోర్ట్';

  @override
  String get profHelpNow => 'ఇప్పుడే సహాయం';

  @override
  String get profHelpNowSubtitle =>
      'క్రైసిస్ లైన్‌లు, గ్రౌండింగ్. ఎల్లప్పుడూ ఉచితం.';

  @override
  String get profSecAccount => 'అకౌంట్';

  @override
  String get profSecAccountSub => 'పేరు, ఈమెయిల్, సైన్-ఇన్, పరికరాలు';

  @override
  String get profSecAccountIntro =>
      'మిమ్మల్ని గుర్తించే వివరాలు, సైన్ ఇన్ అయిన పరికరాలు.';

  @override
  String get profSecNotifications => 'నోటిఫికేషన్‌లు';

  @override
  String get profSecNotificationsSub =>
      'రిమైండర్‌లు, నిశ్శబ్ద సమయం, అన్నీ ఆపండి';

  @override
  String get profSecNotificationsIntro =>
      'Mettafy మీకు ఎప్పుడు గుర్తు చేయాలో ఎంచుకోండి. లాక్ స్క్రీన్‌పై నోటిఫికేషన్‌లు ఎప్పుడూ ఫలితాలు, నిపుణుల పేర్లు లేదా సంభాషణ వచనాన్ని చూపవు.';

  @override
  String get profSecPrivacy => 'ప్రైవసీ మరియు డేటా';

  @override
  String get profSecPrivacySub =>
      'యాక్సెస్, ఎక్స్‌పోర్ట్, తొలగింపు, నిల్వ కాలం';

  @override
  String get profSecPrivacyIntro =>
      'మీ డేటా మీదే. ఏమి ఉంచామో చూడండి, ఒక కాపీ తీసుకోండి, లేదా తొలగించమని మమ్మల్ని అడగండి.';

  @override
  String get profSecConsents => 'సమ్మతులు';

  @override
  String get profSecConsentsSub =>
      'మీరు దేనికి, ఎప్పుడు అంగీకరించారు, దాన్ని ఎలా మార్చాలి';

  @override
  String get profSecConsentsIntro =>
      'మీ డేటా యొక్క ప్రతి వినియోగానికి వేర్వేరు సమ్మతి ఉంటుంది. ఐచ్ఛికమైన వాటిని ఎప్పుడైనా ఆఫ్ చేయవచ్చు, ప్రతి మార్పు నమోదవుతుంది.';

  @override
  String get profSecAccessibility => 'యాక్సెసిబిలిటీ';

  @override
  String get profSecAccessibilitySub =>
      'టెక్స్ట్ సైజు, కదలిక, క్యాప్షన్‌లు, కాంట్రాస్ట్';

  @override
  String get profSecAccessibilityIntro =>
      'Mettafyని చదవడం, వినడం, ఉపయోగించడం సులభం చేయండి. మీ పరికర సెట్టింగ్‌లను కూడా ఎల్లప్పుడూ గౌరవిస్తాము.';

  @override
  String get profSecSubscription => 'సబ్‌స్క్రిప్షన్';

  @override
  String get profSecSubscriptionSub =>
      'మీ ప్లాన్. ఇప్పుడే సహాయం ఎల్లప్పుడూ ఉచితం';

  @override
  String get profSecSubscriptionIntro =>
      'మీకు సరిపోయే ప్లాన్ ఎంచుకోండి. భద్రతా సహాయం ఎప్పుడూ ఏ ప్లాన్‌లోనూ భాగం కాదు.';

  @override
  String get profSecLanguage => 'భాష';

  @override
  String get profSecLanguageSub => 'Mettafy మాట్లాడే భాష';

  @override
  String get profSecLanguageIntro =>
      'ఇంకా అనువదించని కంటెంట్ ఇంగ్లీష్‌లో చూపబడుతుంది.';

  @override
  String get profSecAppearance => 'రూపం';

  @override
  String get profSecAppearanceSub => 'లైట్, డార్క్ లేదా మీ పరికరం ప్రకారం';

  @override
  String get profSecAppearanceIntro =>
      'డార్క్ ఒక పూర్తి థీమ్, రంగులను తిప్పడం కాదు.';

  @override
  String get profSecHelp => 'సహాయం మరియు చట్టపరమైనవి';

  @override
  String get profSecHelpSub => 'సపోర్ట్, నిబంధనలు, ప్రైవసీ నోటీసు';

  @override
  String get profSecHelpIntro =>
      'సమాధానాలు, మాట్లాడగల వ్యక్తులు, Mettafyని నియంత్రించే పత్రాలు.';

  @override
  String get profSaveIdle => 'మీ అకౌంట్‌లో, ప్రతి పరికరంలో సేవ్ అయింది.';

  @override
  String get profSaveSaving => 'సేవ్ చేస్తోంది…';

  @override
  String get profSaveSaved => 'మీ అకౌంట్‌లో సేవ్ అయింది.';

  @override
  String get profSaveFailed =>
      'ఇంకా మీ అకౌంట్‌లో సేవ్ కాలేదు. ఈ పరికరంలో ఇది ఇప్పటికీ వర్తిస్తుంది; మీరు మళ్లీ ఆన్‌లైన్‌కి వచ్చాక మళ్లీ మార్చండి.';

  @override
  String get profSearchGuides => 'గైడ్‌లను వెతకండి';

  @override
  String get profA11yTextSize => 'టెక్స్ట్ సైజు';

  @override
  String profPercent(int percent) {
    return '$percent%';
  }

  @override
  String profPercentSpoken(int percent) {
    return '$percent శాతం';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent%. మీ పరికర టెక్స్ట్ సైజు దీనికి అదనంగా కలుస్తుంది.';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent% · డిఫాల్ట్. మీ పరికర టెక్స్ట్ సైజు దీనికి అదనంగా కలుస్తుంది.';
  }

  @override
  String get profA11yMotion => 'కదలిక';

  @override
  String get profA11yReduceMotion => 'కదలికను తగ్గించండి';

  @override
  String get profA11yReduceMotionSystem =>
      'మీ పరికర సెట్టింగ్‌లలో ఆన్‌లో ఉంది, కాబట్టి Mettafy ఇప్పటికే కదలకుండా ఉంటుంది.';

  @override
  String get profA11yReduceMotionBody =>
      'పదే పదే తిరిగే యానిమేషన్‌లను ఆపి, స్లైడ్‌లకు బదులు మెల్లని ఫేడ్‌లను ఉపయోగిస్తుంది.';

  @override
  String get profA11yBreathCount => 'స్క్రీన్‌పై శ్వాసలను లెక్కించండి';

  @override
  String get profA11yBreathCountBody => 'శ్వాస వృత్తంతో పాటు కనిపించే లెక్క.';

  @override
  String get profA11yHearing => 'వినికిడి';

  @override
  String get profA11yCaptions => 'క్యాప్షన్‌లు డిఫాల్ట్‌గా ఆన్';

  @override
  String get profA11yCaptionsBody =>
      'ప్రతి వీడియో సెషన్, కన్సల్టేషన్ రికార్డింగ్‌ కోసం.';

  @override
  String get profA11yTranscripts => 'ట్రాన్స్‌క్రిప్ట్‌లు చూపండి';

  @override
  String get profA11yTranscriptsBody =>
      'ప్రతి ఆడియో సెషన్ కింద చదవగలిగే ట్రాన్స్‌క్రిప్ట్.';

  @override
  String get profA11ySeeing => 'చూపు, స్పర్శ';

  @override
  String get profA11yContrast => 'హై కాంట్రాస్ట్';

  @override
  String get profA11yContrastBody =>
      'మరింత స్పష్టమైన అంచులు, టెక్స్ట్. అర్థాన్ని తెలియజేయడానికి కేవలం రంగుపై ఎప్పుడూ ఆధారపడము.';

  @override
  String get profA11yHaptics => 'హాప్టిక్స్';

  @override
  String get profA11yHapticsBody =>
      'శ్వాస సూచనలు, నిర్ధారణల కోసం మెల్లని వైబ్రేషన్.';

  @override
  String get profA11yScreenReaders =>
      'Mettafy TalkBack, VoiceOver, కీబోర్డ్ నావిగేషన్‌తో పనిచేస్తుంది. ప్రతి కంట్రోల్‌కు ఒక లేబుల్, కనిపించే ఫోకస్ రింగ్ ఉంటాయి.';

  @override
  String profA11yPreviewLabel(int percent) {
    return '$percent శాతం వద్ద ప్రివ్యూ';
  }

  @override
  String get profA11yPreview => 'ప్రివ్యూ';

  @override
  String get profA11yPreviewTitle => 'మరింత స్థిరమైన సాయంత్రాలు';

  @override
  String get profA11yPreviewBody =>
      'గత 7 రోజుల్లో 5 రోజులు మీరు చెక్-ఇన్ చేశారు, విశ్రాంతి పొందడానికి మీకు తక్కువ సమయం పడుతోంది.';

  @override
  String get profErrorGeneric => 'ఏదో తప్పు జరిగింది. మళ్లీ ప్రయత్నించండి.';

  @override
  String get profYourDetails => 'మీ వివరాలు';

  @override
  String get profChangePassword => 'పాస్‌వర్డ్ మార్చండి';

  @override
  String get profTwoStepSetupTitle => 'టూ-స్టెప్ వెరిఫికేషన్ సెటప్ చేయండి';

  @override
  String get profNameRequired => 'మిమ్మల్ని ఏమని పిలవాలో చెప్పండి';

  @override
  String get profDetailsSaved => 'వివరాలు సేవ్ అయ్యాయి';

  @override
  String get profCallYouLabel => 'మిమ్మల్ని ఏమని పిలవాలి?';

  @override
  String get profFullName => 'పూర్తి పేరు';

  @override
  String get profFullNameHelper => 'మీరు బుక్ చేసుకునే నిపుణులకు చూపబడుతుంది.';

  @override
  String get profChangeEmailNote =>
      'మీ ఈమెయిల్ మార్చడానికి, సపోర్ట్‌ను సంప్రదించండి.';

  @override
  String get profSave => 'సేవ్ చేయండి';

  @override
  String get profCurrentPasswordRequired =>
      'మీ ప్రస్తుత పాస్‌వర్డ్ ఎంటర్ చేయండి';

  @override
  String get profPasswordRule =>
      'కనీసం 12 అక్షరాలు. ఒక చిన్న వాక్యం బాగా పనిచేస్తుంది.';

  @override
  String get profPasswordsDiffer =>
      'రెండు కొత్త పాస్‌వర్డ్‌లు వేర్వేరుగా ఉన్నాయి';

  @override
  String get profPasswordChanged => 'పాస్‌వర్డ్ మార్చబడింది';

  @override
  String get profCurrentPassword => 'ప్రస్తుత పాస్‌వర్డ్';

  @override
  String get profNewPassword => 'కొత్త పాస్‌వర్డ్';

  @override
  String get profNewPasswordAgain => 'కొత్త పాస్‌వర్డ్ మళ్లీ';

  @override
  String get profCodeRequired => '6-అంకెల కోడ్ ఎంటర్ చేయండి';

  @override
  String get profTwoStepOn => 'టూ-స్టెప్ వెరిఫికేషన్ ఆన్‌లో ఉంది';

  @override
  String get profTwoStepLoadError => 'సెటప్ ప్రారంభించలేకపోయాము';

  @override
  String get profTwoStepStep1 =>
      '1. ఒక ఆథెంటికేటర్ యాప్‌లో (Google Authenticator లేదా Microsoft Authenticator వంటివి), ఒక అకౌంట్ జోడించి, సెటప్ కీ ఎంటర్ చేసే ఆప్షన్ ఎంచుకోండి.';

  @override
  String get profSetupKeyCaption => 'సెటప్ కీ · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return 'సెటప్ కీ $key';
  }

  @override
  String get profCopySetupKey => 'సెటప్ కీ కాపీ చేయండి';

  @override
  String get profKeyCopied => 'కీ కాపీ అయింది';

  @override
  String get profTwoStepTimeBased =>
      'అడిగితే \"time based\" ఎంచుకోండి. ఈ కీని ఎవరికీ చెప్పకండి.';

  @override
  String get profTwoStepStep2 => '2. యాప్ చూపించే 6-అంకెల కోడ్ ఎంటర్ చేయండి.';

  @override
  String get profCode => 'కోడ్';

  @override
  String get profChecking => 'తనిఖీ చేస్తోంది…';

  @override
  String get profTurnOn => 'ఆన్ చేయండి';

  @override
  String get profConsentsLoadError => 'మీ సమ్మతులను లోడ్ చేయలేకపోయాము';

  @override
  String get profCheckConnection =>
      'మీ కనెక్షన్ చెక్ చేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get profConsentsIntro =>
      'ఒక సమ్మతిని ఆఫ్ చేస్తే, ఇప్పటి నుంచి ఆ వినియోగం ఆగిపోతుంది. ఇప్పటికే నిల్వ ఉన్నదాన్ని అది తొలగించదు; దాన్ని మీరు ప్రైవసీ మరియు డేటాలో చేయవచ్చు.';

  @override
  String get profAuditTrail => 'ఆడిట్ ట్రెయిల్';

  @override
  String get profAuditTrailBody => 'మీరు చేసిన ప్రతి ఎంపిక, కొత్తవి ముందు.';

  @override
  String get profShowFewer => 'తక్కువ చూపండి';

  @override
  String profShowAllChanges(int count) {
    return 'మొత్తం $count మార్పులను చూపండి';
  }

  @override
  String get profConsentOffPersonalisation =>
      'సూచనలు, దినచర్యలు మీకు తగ్గట్టుగా మారడం ఆగిపోతుంది, ట్రెండ్‌లు అప్‌డేట్ కావు. మీ దినచర్య అలాగే ఉంటుంది.';

  @override
  String profConsentOffClinical(String pro) {
    return 'మీరు పంచుకున్నదేదీ $pro ఇకపై చూడలేరు. మీ అపాయింట్‌మెంట్ బుక్ అయ్యే ఉంటుంది.';
  }

  @override
  String get profConsentOffAi =>
      'తోడు మీ ఫలితాలు, చెక్-ఇన్‌లను చదవడం ఆపేస్తుంది. సాధారణ విషయాల్లో మీతో ఇంకా మాట్లాడగలదు.';

  @override
  String get profConsentOffAudio =>
      'వాయిస్ చెక్-ఇన్‌లు అందుబాటులో ఉండవు. మీరు ఎప్పుడైనా టైప్ చేయవచ్చు.';

  @override
  String get profConsentOffVideo =>
      'వీడియో చెక్-ఇన్‌లు అందుబాటులో ఉండవు. ఇంకేమీ మారదు.';

  @override
  String get profConsentOffReminders =>
      'Mettafy మీకు రిమైండర్‌లు పంపడం ఆపేస్తుంది. బుకింగ్ నిర్ధారణలు ఈమెయిల్ ద్వారా వస్తూనే ఉంటాయి.';

  @override
  String get profConsentOffImprovement =>
      'గుర్తింపు తొలగించిన మీ డేటా ఇకపై పరిశోధనకు లేదా Mettafyని మెరుగుపరచడానికి ఉపయోగించబడదు.';

  @override
  String profConsentTurnOffTitle(String consent) {
    return '$consent ఆఫ్ చేయాలా?';
  }

  @override
  String get profTurnOff => 'ఆఫ్ చేయండి';

  @override
  String get profKeepOn => 'ఆన్‌లోనే ఉంచండి';

  @override
  String profConsentTurnedOnToast(String consent) {
    return '$consent ఆన్ అయింది. మీ ఆడిట్ ట్రెయిల్‌లో నమోదైంది.';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return '$consent ఆఫ్ అయింది. మీ ఆడిట్ ట్రెయిల్‌లో నమోదైంది.';
  }

  @override
  String get profRequired => 'తప్పనిసరి';

  @override
  String get profStatusOn => 'ఆన్';

  @override
  String get profStatusOff => 'ఆఫ్';

  @override
  String profStatusOnSince(String stamp, String via) {
    return '$stamp నుంచి ఆన్ · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return '$stamp నుంచి ఆఫ్ · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return '$consent చరిత్రను దాచండి';
  }

  @override
  String profShowHistoryOf(String consent) {
    return '$consent చరిత్రను చూపండి';
  }

  @override
  String get profHistory => 'చరిత్ర';

  @override
  String get profConsentRequiredNote =>
      'మీకు అకౌంట్ ఉన్నంత వరకు ఇది అవసరం. దీన్ని ఉపసంహరించుకోవడానికి, ప్రైవసీ మరియు డేటాలో మీ అకౌంట్‌ను తొలగించండి.';

  @override
  String get profTurnedOn => 'ఆన్ చేశారు';

  @override
  String get profTurnedOff => 'ఆఫ్ చేశారు';

  @override
  String profConsentTurnedOn(String consent) {
    return '$consent ఆన్ అయింది';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return '$consent ఆఫ్ అయింది';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => 'అన్ని రిమైండర్‌లను ఆపండి';

  @override
  String get profPauseAllOn =>
      'మీరు మళ్లీ ఆన్ చేసే వరకు ఆపబడ్డాయి. బుకింగ్ నిర్ధారణలు ఈమెయిల్ ద్వారా వస్తూనే ఉంటాయి.';

  @override
  String get profPauseAllOff =>
      'అన్ని గుర్తుచేతల నుంచి విరామం తీసుకోండి. ఏదీ పోదు.';

  @override
  String get profRoutineReminders => 'దినచర్య రిమైండర్‌లు';

  @override
  String get profRoutineRemindersBody =>
      'మీ రోజులోని ప్రతి భాగానికి ఒక సున్నితమైన గుర్తు.';

  @override
  String profSlotReminder(String slot) {
    return '$slot రిమైండర్';
  }

  @override
  String get profOtherNotifications => 'ఇతర నోటిఫికేషన్‌లు';

  @override
  String get profQuietHours => 'నిశ్శబ్ద సమయం';

  @override
  String get profQuietHoursBody => 'ఈ సమయాల మధ్య రిమైండర్‌లు రావు.';

  @override
  String get profQuietFrom => 'నుంచి';

  @override
  String get profQuietStart => 'నిశ్శబ్ద సమయం ప్రారంభం';

  @override
  String get profQuietUntil => 'వరకు';

  @override
  String get profQuietEnd => 'నిశ్శబ్ద సమయం ముగింపు';

  @override
  String get profLockScreenNote =>
      'లాక్ స్క్రీన్‌పై నోటిఫికేషన్‌లు ఎప్పుడూ ఫలితాలు, నిపుణుల పేర్లు లేదా సంభాషణ వచనాన్ని చూపవు.';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return '$slot రిమైండర్ సమయం, $time. మార్చండి';
  }

  @override
  String get profOwnDataTitle => 'మీ డేటా మీదే';

  @override
  String get profOwnDataBody =>
      'బుక్ చేసిన కన్సల్టేషన్ కోసం మీరు పంచుకున్న తర్వాతే నిపుణులు మీ ఫలితాలను చూస్తారు, మీరు పంచుకోవడం ఆపగానే వారి యాక్సెస్ పోతుంది.';

  @override
  String get profRequestsLoadError => 'మీ డేటా అభ్యర్థనలను లోడ్ చేయలేకపోయాము';

  @override
  String get profYourData => 'మీ డేటా';

  @override
  String get profSeeWhatWeHold => 'మేము ఏమి ఉంచామో చూడండి';

  @override
  String get profSeeWhatWeHoldSub => 'మీ అకౌంట్‌లోని ప్రతి రకమైన డేటా';

  @override
  String get profManageConsents => 'సమ్మతులను నిర్వహించండి';

  @override
  String get profManageConsentsSub =>
      'మీ డేటా యొక్క ప్రతి వినియోగాన్ని ఆన్ లేదా ఆఫ్ చేయండి';

  @override
  String get profDeleteOneStep => 'ఒకే దశలో తొలగించండి';

  @override
  String get profDeleteOneStepBody =>
      'వీటిలో ప్రతిదీ ఇప్పుడే, ఈ పరికరం నుంచి, మా సర్వర్ల నుంచి తొలగిస్తుంది.';

  @override
  String get profKeptRecordings => 'ఉంచిన రికార్డింగ్‌లు';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary. చెక్-ఇన్ సారాంశాలు ఉంటాయి';
  }

  @override
  String get profEverySavedConversation => 'సేవ్ చేసిన ప్రతి సంభాషణ';

  @override
  String get profEveryResult => 'ప్రతి ఫలితం';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary. పంచుకున్న కాపీలు కూడా ఉపసంహరించబడతాయి';
  }

  @override
  String get profDeletionRequested => 'తొలగింపు అభ్యర్థించారు';

  @override
  String get profDeleteAccountData => 'నా అకౌంట్, డేటాను తొలగించండి';

  @override
  String profCancelBefore(String date) {
    return '$date లోపు ఎప్పుడైనా రద్దు చేయవచ్చు';
  }

  @override
  String get profDeleteAccountDataSub =>
      'మీరు రద్దు చేయకపోతే, అడిగిన 30 రోజుల తర్వాత పూర్తవుతుంది';

  @override
  String get profDeleteConfirmTitle => 'మీ అకౌంట్, డేటాను తొలగించాలా?';

  @override
  String get profDeleteConfirmBody =>
      'ఈ రోజు నుండి 30 రోజుల తర్వాత మేము మీ ఖాతాను తొలగిస్తాము. అప్పటివరకు మీరు సైన్ ఇన్ చేసి దాన్ని రద్దు చేయవచ్చు. ఆ తర్వాత మీ డేటా Mettafy నుండి సురక్షిత నిల్వకు వెళ్తుంది: అదే ఇమెయిల్, పాస్‌వర్డ్‌తో సైన్ ఇన్ చేసి దాన్ని తిరిగి పొందండి, లేదా దాన్ని శాశ్వతంగా తొలగించమని మమ్మల్ని అడగండి.';

  @override
  String get profRequestDeletion => 'తొలగింపును అభ్యర్థించండి';

  @override
  String get profKeepMyAccount => 'నా అకౌంట్ ఉంచండి';

  @override
  String get profDeletionRequestedToast =>
      'తొలగింపు అభ్యర్థించారు. రద్దు చేయడానికి 30 రోజుల్లో సైన్ ఇన్ చేయండి.';

  @override
  String get profWhatWeHold => 'మేము ఉంచేవి';

  @override
  String get profLoadErrorThis => 'దీన్ని లోడ్ చేయలేకపోయాము';

  @override
  String get profWhatWeHoldNote =>
      'విషయాలను చూడటానికి ఒక కాపీ ఎక్స్‌పోర్ట్ చేయండి. ఇక్కడి ఏదీ AI మోడల్‌లకు శిక్షణ ఇవ్వడానికి ఉపయోగించబడదు.';

  @override
  String get profYourExport => 'మీ ఎక్స్‌పోర్ట్';

  @override
  String profExportCopied(int kb) {
    return 'మీ డేటా కాపీ (JSON, $kb KB) మీ క్లిప్‌బోర్డ్‌లో ఉంది. దాన్ని ఉంచుకోవడానికి ఒక ఫైల్‌లో పేస్ట్ చేయండి.';
  }

  @override
  String get profNotIncludedYet => 'ఇంకా చేర్చలేదు';

  @override
  String get profDone => 'పూర్తయింది';

  @override
  String get profExportCopy => 'కాపీ ఎక్స్‌పోర్ట్ చేయండి';

  @override
  String get profExportCopySub => 'మీ అకౌంట్‌లోని అన్నింటితో ఒక ఫైల్';

  @override
  String get profExportRequested => 'ఎక్స్‌పోర్ట్ అభ్యర్థించారు';

  @override
  String get profExportPreparing => 'మీ ఎక్స్‌పోర్ట్ సిద్ధమవుతోంది';

  @override
  String profExportPreparingSub(String date) {
    return '$dateన అభ్యర్థించారు. సిద్ధమైందో చూడటానికి ట్యాప్ చేయండి.';
  }

  @override
  String get profCancel => 'రద్దు చేయండి';

  @override
  String get profCancelExport => 'ఎక్స్‌పోర్ట్ రద్దు చేయండి';

  @override
  String get profExportCancelled => 'ఎక్స్‌పోర్ట్ రద్దయింది';

  @override
  String get profExportReady => 'మీ ఎక్స్‌పోర్ట్ సిద్ధంగా ఉంది';

  @override
  String get profExportAvailable7 => '7 రోజులు అందుబాటులో ఉంటుంది';

  @override
  String profExportAvailableUntil(String date) {
    return '$date వరకు అందుబాటులో ఉంటుంది';
  }

  @override
  String get profRemove => 'తీసివేయండి';

  @override
  String get profRemoveExport => 'ఈ ఎక్స్‌పోర్ట్‌ను తీసివేయండి';

  @override
  String get profExportRemoved => 'ఎక్స్‌పోర్ట్ తీసివేయబడింది';

  @override
  String get profDownload => 'డౌన్‌లోడ్';

  @override
  String profDeleteWhatTitle(String what) {
    return '$what తొలగించాలా?';
  }

  @override
  String get profDeleteWhatBody =>
      'దీన్ని వెనక్కి తీసుకోలేరు. మిగతావన్నీ అలాగే ఉంటాయి.';

  @override
  String get profDelete => 'తొలగించండి';

  @override
  String profDeletedToast(String what) {
    return '$what తొలగించబడింది';
  }

  @override
  String get profDeleting => 'తొలగిస్తోంది…';

  @override
  String profDeleteWhatLabel(String what) {
    return '$what తొలగించండి';
  }

  @override
  String get profDeletionCancelled => 'తొలగింపు రద్దయింది. ఏదీ తీసివేయలేదు.';

  @override
  String profDeletionPendingTitle(String date) {
    return 'మీ అకౌంట్ $dateన తొలగించబడుతుంది';
  }

  @override
  String get profDeletionPendingBody =>
      'అప్పటి వరకు అన్నీ యథావిధిగా పనిచేస్తాయి. మీ మనసు మారితే రద్దు చేయండి.';

  @override
  String get profCancelDeletion => 'తొలగింపు అభ్యర్థనను రద్దు చేయండి';

  @override
  String get profRetentionTitle => 'మేము వాటిని ఎంతకాలం ఉంచుతాము';

  @override
  String get profWhoSeesTitle => 'ఎవరు ఏమి చూడగలరు';

  @override
  String profSees(String what) {
    return 'చూస్తారు: $what';
  }

  @override
  String profNever(String what) {
    return 'ఎప్పుడూ కాదు: $what';
  }

  @override
  String get profNoGrants => 'ప్రస్తుతం ఏ నిపుణులూ మీదేదీ చూడలేరు.';

  @override
  String get profGrantPaused =>
      'ఆపబడింది. సమ్మతులలో నిపుణులతో పంచుకోవడం ఆఫ్‌లో ఉంది';

  @override
  String profGrantSees(String categories) {
    return '$categories చూస్తారు';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return '$categories చూస్తారు · $date వరకు';
  }

  @override
  String get profGrantsError =>
      'ఎవరికి యాక్సెస్ ఉందో చెక్ చేయలేకపోయాము. మళ్లీ ప్రయత్నించండి';

  @override
  String get profFreePlan => 'ఉచిత ప్లాన్';

  @override
  String profSince(String date) {
    return '$date నుంచి';
  }

  @override
  String get profEditProfile => 'ప్రొఫైల్ ఎడిట్ చేయండి';

  @override
  String get profPrivacyButton => 'ప్రైవసీ';

  @override
  String get profYourGoals => 'మీ లక్ష్యాలు';

  @override
  String get profEdit => 'ఎడిట్';

  @override
  String get profGoalsBody => 'ఇవి మీ దినచర్య, సూచనలను రూపొందిస్తాయి.';

  @override
  String get profGoalsEmpty =>
      'లక్ష్యాలేవీ ఎంచుకోలేదు. మీరు ఒకటి ఎంచుకునే వరకు సూచనలు సాధారణంగా ఉంటాయి.';

  @override
  String get profGoalsSheetTitle => 'మీకు ఇంకా ఏం కావాలనుకుంటున్నారు?';

  @override
  String get profGoalsSheetBody =>
      'సరిపోయినన్ని ఎంచుకోండి. ఇది మీ దినచర్యను రూపొందిస్తుంది.';

  @override
  String get profYourCare => 'మీ సంరక్షణ';

  @override
  String get profAppointments => 'అపాయింట్‌మెంట్‌లు';

  @override
  String get profNothingBooked => 'ఏదీ బుక్ కాలేదు';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day, $time, $nameతో';
  }

  @override
  String get profCarePlan => 'కేర్ ప్లాన్';

  @override
  String get profCarePlanNone =>
      'కన్సల్టేషన్ తర్వాత మీ నిపుణులు ఒకటి పంచుకోవచ్చు';

  @override
  String profSharedBy(String name) {
    return '$name పంచుకున్నారు';
  }

  @override
  String get profFindProfessional => 'నిపుణులను కనుగొనండి';

  @override
  String get profFindProfessionalSub =>
      'సైకియాట్రిస్ట్‌లు, సైకాలజిస్ట్‌లు, కౌన్సెలర్లు';

  @override
  String get profMore => 'మరిన్ని';

  @override
  String get profResourcesLinkSub => 'గైడ్‌లు, ప్రశ్నలు, క్రైసిస్ లైన్‌లు';

  @override
  String get profSettingsLinkSub =>
      'అకౌంట్, ప్రైవసీ, నోటిఫికేషన్‌లు, యాక్సెసిబిలిటీ';

  @override
  String get profSignOut => 'సైన్ అవుట్';

  @override
  String get profSignOutTitle => 'Mettafy నుంచి సైన్ అవుట్ చేయాలా?';

  @override
  String get profSignOutBody =>
      'అన్నీ మీ అకౌంట్‌లో సేవ్ అయ్యే ఉంటాయి. ఇప్పుడే సహాయం సైన్ ఇన్ చేయకుండానే పనిచేస్తుంది.';

  @override
  String get profNeedHelpNow => 'ఇప్పుడే సహాయం కావాలా?';

  @override
  String get profFreeOnEveryPlan => 'ప్రతి ప్లాన్‌లో, ఎల్లప్పుడూ ఉచితం.';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return '$nameకి కాల్ చేయండి, $number';
  }

  @override
  String get profOpenHelpNow => 'ఇప్పుడే సహాయం తెరవండి';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title. $minutes నిమిషాల చదువు.';
  }

  @override
  String profMinRead(int minutes) {
    return '$minutes నిమి. చదువు';
  }

  @override
  String get profNotMedicalAdvice => 'సాధారణ సమాచారం, వైద్య సలహా కాదు.';

  @override
  String get profClose => 'మూసివేయండి';

  @override
  String get profNoGuidesTitle => 'దీనికి సరిపోయే గైడ్‌లు లేవు';

  @override
  String get profNoGuidesBody =>
      'వేరే పదం లేదా అంశం ప్రయత్నించండి. ఇప్పుడే సహాయం ఎప్పుడూ ఒక ట్యాప్ దూరంలోనే ఉంటుంది.';

  @override
  String get profClearSearch => 'వెతుకులాట క్లియర్ చేయండి';

  @override
  String get profCancelProTitle => 'Mettafy Pro రద్దు చేయాలా?';

  @override
  String get profCancelProNoRenew => 'మీ ప్లాన్ రెన్యూ కాదు.';

  @override
  String profCancelProBody(String date) {
    return '$date వరకు Pro ఆన్‌లో ఉంటుంది, ఆ తర్వాత మీ అకౌంట్ ఉచిత ప్లాన్‌కు మారుతుంది. ఏదీ తొలగించబడదు, సంక్షోభ సహాయం ఉచితంగానే ఉంటుంది.';
  }

  @override
  String get profKeepPro => 'Pro ఉంచండి';

  @override
  String get profCancelPro => 'Pro రద్దు చేయండి';

  @override
  String get profProCancelled => 'Pro రద్దయింది';

  @override
  String profProCancelledUntil(String date) {
    return 'Pro రద్దయింది. $date వరకు ఆన్‌లో ఉంటుంది.';
  }

  @override
  String get profCrisisFreeTitle => 'సంక్షోభ సహాయం ఎల్లప్పుడూ ఉచితం';

  @override
  String get profCrisisFreeBody =>
      'ఇప్పుడే సహాయం, క్రైసిస్ లైన్‌లు, గ్రౌండింగ్ వ్యాయామాలకు ఏ ప్లాన్‌లోనైనా, సైన్ ఇన్ చేసినా చేయకపోయినా సబ్‌స్క్రిప్షన్ ఎప్పుడూ అవసరం లేదు. చెక్-ఇన్‌లు, మీ అపాయింట్‌మెంట్‌లు, మీ డేటాను ఎక్స్‌పోర్ట్ చేయడం లేదా తొలగించడం కూడా ఎప్పుడూ Proకి పరిమితం కావు.';

  @override
  String profYearlySave(int percent) {
    return 'వార్షికం · $percent% ఆదా';
  }

  @override
  String get profYearly => 'వార్షికం';

  @override
  String get profMonthly => 'నెలవారీ';

  @override
  String get profPlanFree => 'ఉచితం';

  @override
  String get profPerAlways => 'ఎల్లప్పుడూ';

  @override
  String get profPerYear => 'సంవత్సరానికి';

  @override
  String get profPerMonth => 'నెలకు';

  @override
  String profAboutPerMonth(String amount) {
    return 'నెలకు సుమారు $amount';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return 'నెలవారీతో పోలిస్తే మీకు $amount ఆదా';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return '12 × $monthlyతో పోలిస్తే మీకు $amount ఆదా';
  }

  @override
  String get profPrepaidNote => 'ప్రీపెయిడ్: ఇది దానంతట అదే రెన్యూ కాదు.';

  @override
  String get profPaymentsUnavailable =>
      'ప్రస్తుతం చెల్లింపులు అందుబాటులో లేవు.';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months నెలలు',
      one: '1 నెల',
    );
    return '$_temp0 జోడించండి';
  }

  @override
  String get profGetProYearly => 'Pro వార్షికంగా పొందండి';

  @override
  String get profGetProMonthly => 'Pro నెలవారీగా పొందండి';

  @override
  String get profConsultSeparate => 'కన్సల్టేషన్‌లు వేరుగా ఉంటాయి';

  @override
  String profConsultSubPro(String percent) {
    return 'ప్రతి బుకింగ్‌కు చెల్లించాలి. Pro $percent% తగ్గిస్తుంది; నిపుణులకు వారి పూర్తి ఫీజు అందుతుంది.';
  }

  @override
  String profConsultSubFree(String percent) {
    return 'ఏ ప్లాన్‌లోనైనా, ప్రతి బుకింగ్‌కు చెల్లించాలి. Pro $percent% తగ్గిస్తుంది.';
  }

  @override
  String profEndsRenewYearly(String date) {
    return '$dateన ముగుస్తుంది · వార్షికంగా రెన్యూ చేయండి';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return '$dateన ముగుస్తుంది · నెలవారీగా రెన్యూ చేయండి';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return 'మీరు ఎంచుకున్నట్లుగా, మీ ప్లాన్ $dateన ముగుస్తుంది.';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months నెలలు',
      one: '1 నెల',
    );
    return 'రెన్యూ చేస్తే $date నుంచి $_temp0 జోడించబడతాయి, కన్సల్టేషన్‌లపై $percent% తగ్గింపు కొనసాగుతుంది. ఏ విధంగానైనా మీరు సేవ్ చేసినదేదీ పోదు.';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return 'వార్షికంగా రెన్యూ చేయండి · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return 'నెలవారీగా రెన్యూ చేయండి · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return 'రద్దయింది. $date వరకు Pro ఆన్‌లో ఉంటుంది, ఆ తర్వాత మీ అకౌంట్ ఉచిత ప్లాన్‌కు మారుతుంది.';
  }

  @override
  String profPaidUntilYearly(String date) {
    return '$date వరకు చెల్లించారు (వార్షిక ప్లాన్). ఇది దానంతట అదే రెన్యూ కాదు; మీకు నచ్చినప్పుడు సమయం జోడించండి.';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return '$date వరకు చెల్లించారు (నెలవారీ ప్లాన్). ఇది దానంతట అదే రెన్యూ కాదు; మీకు నచ్చినప్పుడు సమయం జోడించండి.';
  }

  @override
  String get profBillingHistory => 'బిల్లింగ్ చరిత్ర';

  @override
  String get profNoPayments =>
      'ఇంకా చెల్లింపులు లేవు. Pro, కన్సల్టేషన్‌ల రసీదులు ఇక్కడ కనిపిస్తాయి.';

  @override
  String profReceipt(String id) {
    return 'రసీదు $id';
  }

  @override
  String get profDemoNoMoney => 'డెమో, డబ్బు బదిలీ కాలేదు';

  @override
  String get profStatusPaid => 'చెల్లించారు';

  @override
  String get profStatusRefunded => 'రీఫండ్ అయింది';

  @override
  String get profStatusFailed => 'విఫలమైంది';

  @override
  String get profStatusPending => 'నిర్ధారిస్తున్నాము';

  @override
  String get profYourPlan => 'మీ ప్లాన్';

  @override
  String get profMoreSupport => 'మరింత సహాయం';

  @override
  String get profProfileWebSubtitle =>
      'మీ వివరాలు, మీ లక్ష్యాలు, మీ సంరక్షణకు సంబంధించిన అన్నీ.';

  @override
  String get profResourcesWebSubtitle =>
      'వైద్య నిపుణులు సమీక్షించిన గైడ్‌లు, సాధారణ ప్రశ్నలకు సమాధానాలు, కాల్ చేయాల్సిన వ్యక్తులు.';

  @override
  String get profHelpNowAlwaysFree => 'ఇప్పుడే సహాయం, ఎల్లప్పుడూ ఉచితం';

  @override
  String get profSettingsWebSubtitle =>
      'మీ అకౌంట్, మీ ప్రైవసీ, Mettafy మీ కోసం ఎలా పనిచేస్తుందో.';

  @override
  String get profDetailName => 'పేరు';

  @override
  String get profDetailEmail => 'ఈమెయిల్';

  @override
  String get profDetailPhone => 'ఫోన్';

  @override
  String get profDetailAge => 'వయస్సు';

  @override
  String get profNotAdded => 'జోడించలేదు';

  @override
  String get profAgeConfirmed =>
      'పెద్దవారు, 18 లేదా అంతకంటే ఎక్కువ (నిర్ధారించారు)';

  @override
  String get profAgeNotConfirmed => 'నిర్ధారించలేదు';

  @override
  String get profMemberSince => 'సభ్యులైనప్పటి నుంచి';

  @override
  String get profSignInSecurity => 'సైన్-ఇన్, భద్రత';

  @override
  String get profTwoStep => 'టూ-స్టెప్ వెరిఫికేషన్';

  @override
  String get profTwoStepOnBody =>
      'ఆన్. మీరు సైన్ ఇన్ చేసినప్పుడు మీ ఆథెంటికేటర్ యాప్ నుంచి కోడ్ అడుగుతాము.';

  @override
  String get profTwoStepOffBody =>
      'మీరు సైన్ ఇన్ చేసినప్పుడు ఆథెంటికేటర్ యాప్ నుంచి కోడ్ అడగండి.';

  @override
  String get profTwoStepOffToast =>
      'టూ-స్టెప్ ఆఫ్ చేయడానికి, సపోర్ట్‌ను సంప్రదించండి. ఇది మీ అకౌంట్‌ను మరింత సురక్షితంగా ఉంచుతుంది.';

  @override
  String get profAppLock => 'కొంతసేపు వాడకపోతే లాక్ చేయండి';

  @override
  String get profAppLockBody =>
      '5 నిమిషాలు దూరంగా ఉన్న తర్వాత మీ వేలిముద్ర లేదా PIN అడగండి.';

  @override
  String get profBlurPreview => 'యాప్ స్విచర్‌లో దాచండి';

  @override
  String get profBlurPreviewBody =>
      'యాప్‌ల మధ్య మారేటప్పుడు Mettafyని బ్లర్ చేయండి.';

  @override
  String get profSignedInDevices => 'సైన్ ఇన్ అయిన పరికరాలు';

  @override
  String get profThisDevice => 'ఈ పరికరం';

  @override
  String get profDeleteAccount => 'అకౌంట్ తొలగించండి';

  @override
  String get profDeleteAccountSub => 'మీ అకౌంట్, డేటా తొలగింపును అభ్యర్థించండి';

  @override
  String get profThemeLight => 'లైట్';

  @override
  String get profThemeLightBody => 'ప్రకాశవంతమైన ఉపరితలాలు, పగటి కోసం';

  @override
  String get profThemeDark => 'డార్క్';

  @override
  String get profThemeDarkBody =>
      'దశలవారీ డార్క్ ఉపరితలాలు, రాత్రి కళ్లకు సులభం';

  @override
  String get profThemeMatchDevice => 'నా పరికరం ప్రకారం';

  @override
  String get profThemeMatchDeviceBody =>
      'మీ ఫోన్ లేదా కంప్యూటర్ సెట్టింగ్‌ను అనుసరిస్తుంది';

  @override
  String get profThemeSystem => 'సిస్టమ్';

  @override
  String profOpensHere(String what) {
    return '$what ఇక్కడ తెరుచుకుంటుంది';
  }

  @override
  String get profGuidesAndQuestions => 'గైడ్‌లు, ప్రశ్నలు';

  @override
  String get profGuidesAndQuestionsSub =>
      'ఆర్టికల్స్, సమాధానాలు, క్రైసిస్ వనరులు';

  @override
  String get profContactSupport => 'సపోర్ట్‌ను సంప్రదించండి';

  @override
  String get profContactSupportSub =>
      'సాధారణంగా ఒక పని దినంలోపు సమాధానం ఇస్తాము';

  @override
  String get profReportProblem => 'సమస్యను రిపోర్ట్ చేయండి';

  @override
  String get profLegal => 'చట్టపరమైనవి';

  @override
  String get profTerms => 'వినియోగ నిబంధనలు';

  @override
  String get profPrivacyNotice => 'ప్రైవసీ నోటీసు';

  @override
  String get profClinicalSafety => 'క్లినికల్ భద్రతా ప్రకటన';

  @override
  String get profLicences => 'ఓపెన్-సోర్స్ లైసెన్సులు';

  @override
  String profVersion(String version) {
    return 'వెర్షన్ $version';
  }

  @override
  String get safetyEmergencyServicesName => 'అత్యవసర సేవలు';

  @override
  String get safetyEmergencyServicesDetail =>
      'మీరు ఇప్పుడు ప్రమాదంలో ఉంటే, లేదా మిమ్మల్ని మీరు హాని చేసుకోవాలనే ఆలోచనలపై చర్య తీసుకునే అవకాశం ఉంటే.';

  @override
  String get safetyCrisisLineDetail =>
      'శిక్షణ పొందిన కౌన్సెలర్ల నుండి ఉచిత, గోప్యమైన సహాయం, భారత ప్రభుత్వం నిర్వహిస్తుంది. మీ సొంత భాషలో మాట్లాడండి.';

  @override
  String safetyCallNumber(String number) {
    return '$numberకు కాల్ చేయండి';
  }

  @override
  String get safetyTrustedMessage =>
      'నేను ఇప్పుడు బాగాలేను, ఎవరైనా తోడుగా ఉంటే బాగుంటుంది. నాకు కాల్ చేయగలవా, లేదా ఇక్కడికి రాగలవా?';

  @override
  String get safetyCrisisTitle => 'మీరు ఒంటరి కాదు';

  @override
  String get safetyCrisisIntro =>
      'ఇప్పుడు అంతా భరించలేనంతగా అనిపిస్తే, ఎవరైనా ఒక వ్యక్తిని సంప్రదించండి. సరైన మాటలు అవసరం లేదు, అన్నీ వివరించాల్సిన అవసరమూ లేదు.';

  @override
  String get safetyCrisisHeader => 'ఇప్పుడే సహాయం';

  @override
  String get safetyCrisisClose => 'ఇప్పుడే సహాయం మూసివేయండి';

  @override
  String safetyNumberSemantics(String digits) {
    return 'నంబర్ $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action, $name';
  }

  @override
  String get safetyTrustedTitle => 'మీరు నమ్మే ఎవరితోనైనా మాట్లాడండి';

  @override
  String get safetyTrustedBody =>
      'స్నేహితులు, కుటుంబ సభ్యులు, పొరుగువారు లేదా సహోద్యోగి. మీకు కాల్ చేయమని లేదా కాసేపు మీతో ఉండమని అడగండి.';

  @override
  String get safetyTrustedEyebrow => 'మీరు ఇది పంపవచ్చు';

  @override
  String safetyQuoted(String text) {
    return '“$text”';
  }

  @override
  String get safetyTrustedCopy => 'ఈ సందేశం కాపీ చేయండి';

  @override
  String get safetyTrustedCopied =>
      'సందేశం కాపీ అయింది. ఏ చాట్‌లోనైనా పేస్ట్ చేయండి.';

  @override
  String get safetyGroundTitle => 'ఒక్క క్షణం మిమ్మల్ని మీరు నిలదొక్కుకోండి';

  @override
  String get safetyGroundBody =>
      'మీకు కనిపించే ఐదు విషయాలు, వినిపించే నాలుగు, తాకగలిగే మూడు. 3 నిమిషాలు, కళ్లు తెరిచే.';

  @override
  String get safetyGroundSemantics =>
      'ఒక్క క్షణం మిమ్మల్ని మీరు నిలదొక్కుకోండి. ఐదు ఇంద్రియాలు, 3 నిమిషాలు.';

  @override
  String get safetyNoteFree =>
      'ఇప్పుడే సహాయం అందరికీ, ప్రతి ప్లాన్‌లోనూ ఉచితం. దీనికి ఎప్పుడూ సబ్‌స్క్రిప్షన్ అవసరం లేదు.';

  @override
  String get safetyNoteNotEmergency =>
      'Mettafy అత్యవసర సేవ కాదు, సంభాషణలను పర్యవేక్షించదు. భారతదేశం బయట ఉంటే, మీ స్థానిక అత్యవసర నంబర్‌కు కాల్ చేయండి.';

  @override
  String get wellTagBeginner => 'కొత్తవారికి';

  @override
  String get wellTagGentle => 'సున్నితమైనవి';

  @override
  String get wellTagChair => 'కుర్చీలో';

  @override
  String get wellTagRestorative => 'విశ్రాంతినిచ్చేవి';

  @override
  String get wellTagMobility => 'కదలిక';

  @override
  String get wellTagMorning => 'ఉదయం';

  @override
  String get wellTagEvening => 'సాయంత్రం';

  @override
  String get wellCatYoga => 'యోగా';

  @override
  String get wellCatMeditation => 'ధ్యానం';

  @override
  String get wellCatBreathing => 'శ్వాస';

  @override
  String wellStageOwnPace(String step) {
    return '$step. మీ వేగంలోనే చేయండి.';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return '$inhale సె. లోపలికి · $exhale సె. బయటికి';
  }

  @override
  String get wellNeedsYoga =>
      'ఒక మ్యాట్ లేదా గట్టి కుర్చీ, చేతులు చాచేంత చోటు.';

  @override
  String get wellNeedsMeditation =>
      'సౌకర్యంగా కూర్చోగలిగే లేదా పడుకోగలిగే చోటు. హెడ్‌ఫోన్స్ ఉంటే మంచిది.';

  @override
  String get wellNeedsBreathing =>
      'ఏమీ అక్కర్లేదు. మీకు సౌకర్యంగా కూర్చోండి లేదా నిలబడండి.';

  @override
  String get wellNeedsReflection =>
      'రాసుకోవడానికి ఏదైనా, లేదా మీ ఆలోచనలు చాలు.';

  @override
  String get wellNeedsOther =>
      'ప్రత్యేకంగా ఏమీ అక్కర్లేదు. మీ చోటుకీ శక్తికీ తగ్గట్టు మార్చుకోండి.';

  @override
  String get wellSafetyYoga =>
      'సౌకర్యంగా అనిపించేంత వరకే కదలండి. ఎక్కడైనా నొప్పి అనిపిస్తే, తగ్గించండి లేదా ఆ ఆసనం వదిలేయండి.';

  @override
  String get wellSafetyBreathing =>
      'శ్వాసను సున్నితంగా ఉంచండి, ఎప్పుడూ బిగపట్టకండి. తల తిరిగినా, తేలికగా అనిపించినా, ఆందోళన పెరిగినా ఆపి మామూలుగా శ్వాస తీసుకోండి.';

  @override
  String get wellSafetyMeditation =>
      'ఎప్పుడైనా కళ్లు తెరిచి ఉంచవచ్చు, కదలవచ్చు లేదా ఆపవచ్చు. లోపలికి దృష్టి పెట్టడం ఇబ్బందిగా అనిపిస్తే, కళ్లు తెరిచి చేసే ఆప్షన్ ప్రయత్నించండి.';

  @override
  String get wellSafetySleep =>
      'నిద్ర సమస్య వారాల తరబడి ఉన్నా లేదా మీ రోజులపై ప్రభావం చూపుతున్నా, ఒక నిపుణులతో మాట్లాడటం మంచిది.';

  @override
  String get wellSafetyOther =>
      'ఈ రోజు మీ శరీరం, శక్తి ఎంత అనుమతిస్తే అంతవరకే చేయండి.';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf ఈ అభ్యాసం సాధారణ శ్రేయస్సుకు తోడ్పడుతుంది, ఇది చికిత్స కాదు.';
  }

  @override
  String get wellPracticeFallback => 'అభ్యాసం';

  @override
  String get wellOfflineNotSaved =>
      'మీరు ఆఫ్‌లైన్‌లో ఉన్నారు. ఆ మార్పు సేవ్ కాలేదు.';

  @override
  String get wellDurationAny => 'ఎంత సేపైనా';

  @override
  String get wellDurationShort => '5 నిమి. లోపు';

  @override
  String get wellDurationMedium => '5 నుంచి 15 నిమి.';

  @override
  String get wellDurationLong => '15 నిమి. పైగా';

  @override
  String get wellFormatAny => 'ఏ ఫార్మాట్ అయినా';

  @override
  String get wellFormatVideo => 'వీడియో';

  @override
  String get wellFormatAudio => 'ఆడియో';

  @override
  String get wellFormatGuided => 'గైడెడ్';

  @override
  String get wellFormatRead => 'చదవడానికి';

  @override
  String get wellFeedbackHelpful => 'ఉపయోగపడింది';

  @override
  String get wellFeedbackNotHelpful => 'ఉపయోగపడలేదు';

  @override
  String get wellFeedbackUncomfortable => 'ఇబ్బందిగా అనిపించింది';

  @override
  String get wellFeedbackWorse => 'ఇంకా బాధగా అనిపించింది';

  @override
  String get wellSleepRestless => 'అశాంతిగా';

  @override
  String get wellSleepOkay => 'పర్వాలేదు';

  @override
  String get wellSleepRested => 'విశ్రాంతిగా';

  @override
  String get wellBreathingTitle => 'శ్వాస';

  @override
  String get wellForSleep => 'నిద్ర కోసం';

  @override
  String get wellDayFeelsHeavy => 'రోజు భారంగా అనిపించినప్పుడు';

  @override
  String get wellDayFeelsHeavySub =>
      'ఒత్తిడికి చిన్న సాధనాలు, చాలావరకు కళ్లు తెరిచే.';

  @override
  String get wellSleepStressTitle => 'నిద్ర మరియు ఒత్తిడి';

  @override
  String get wellSleepSettings => 'నిద్ర సెట్టింగ్‌లు';

  @override
  String get wellBack => 'వెనక్కి';

  @override
  String get wellOtherWays => 'అభ్యాసానికి ఇతర మార్గాలు';

  @override
  String get wellPreferDifferent => 'వేరేది కావాలా?';

  @override
  String get wellNotToday => 'ఈ రోజు వద్దా?';

  @override
  String get wellStartSession => 'సెషన్ మొదలుపెట్టండి';

  @override
  String get wellExploreTitle => 'అన్వేషించండి';

  @override
  String get wellSavedSessions => 'సేవ్ చేసిన సెషన్‌లు';

  @override
  String get wellSearchHint => 'యోగా, శ్వాస, నిద్ర వెతకండి';

  @override
  String get wellSearching => 'వెతుకుతోంది…';

  @override
  String get wellNoSessionsFound => 'సెషన్‌లు ఏవీ దొరకలేదు';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సెషన్‌లు',
      one: '1 సెషన్',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return '“$query”కు సరిపోయేది ఏదీ లేదు';
  }

  @override
  String get wellNothingMatchesBody =>
      'చిన్న పదంతో ప్రయత్నించండి, లేదా వర్గాల వారీగా లైబ్రరీ చూడండి.';

  @override
  String get wellOpenLibrary => 'లైబ్రరీ తెరవండి';

  @override
  String get wellLoadPracticesFailed => 'అభ్యాసాలను లోడ్ చేయలేకపోయాం';

  @override
  String wellNothingTagged(String tag) {
    return 'ప్రస్తుతం “$tag” ట్యాగ్‌తో ఏదీ లేదు';
  }

  @override
  String get wellNothingTaggedBody =>
      'వేరే ట్యాగ్ ప్రయత్నించండి, లేదా పూర్తి లైబ్రరీ చూడండి.';

  @override
  String get wellBrowseLibrary => 'పూర్తి లైబ్రరీ చూడండి';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return 'ఈ రోజు దినచర్య, $totalలో $done పూర్తయ్యాయి';
  }

  @override
  String get wellTodaysRoutine => 'ఈ రోజు దినచర్య';

  @override
  String wellDoneOf(int done, int total) {
    return '$totalలో $done పూర్తయ్యాయి';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return '$totalలో $done పూర్తయ్యాయి · సుమారు $minutes నిమి. మిగిలింది';
  }

  @override
  String get wellLibraryTitle => 'యోగా మరియు ధ్యానం';

  @override
  String get wellSearchLibrary => 'లైబ్రరీలో వెతకండి';

  @override
  String get wellFilters => 'ఫిల్టర్‌లు';

  @override
  String wellFiltersCount(int count) {
    return 'ఫిల్టర్‌లు · $count';
  }

  @override
  String get wellChairFriendly => 'కుర్చీలో చేయగలిగేవి';

  @override
  String get wellEyesOpen => 'కళ్లు తెరిచి';

  @override
  String get wellLoadLibraryFailed => 'లైబ్రరీని లోడ్ చేయలేకపోయాం';

  @override
  String get wellEditRoutine => 'దినచర్య మార్చండి';

  @override
  String get wellDone => 'పూర్తయింది';

  @override
  String get wellEditRoutineIntro =>
      'రోజులో ప్రతి భాగానికి సరిపోయేది ఎంచుకోండి. ఏదైనా సమయం ఖాళీగా వదిలినా పర్వాలేదు.';

  @override
  String get wellSaveRoutine => 'దినచర్య సేవ్ చేయండి';

  @override
  String get wellNothingPlanned => 'ఈ రోజు ఏమీ ప్లాన్ చేయలేదు';

  @override
  String get wellNothingPlannedBody =>
      'ఖాళీ రోజు కూడా మంచిదే. కావాలంటే చిన్నది ఏదైనా జోడించండి.';

  @override
  String get wellPlanSomething => 'ఏదైనా ప్లాన్ చేయండి';

  @override
  String get wellNotTodaySwapSkip => 'ఈ రోజు వద్దా? మార్చండి లేదా దాటవేయండి';

  @override
  String get wellMyWellness => 'నా వెల్‌నెస్';

  @override
  String get wellBreathingSubtitle =>
      'చిన్న, సున్నితమైన లయ, ఎప్పుడైనా మార్చుకోవచ్చు. బిగపట్టాల్సింది లేదు, సరిగ్గా చేయాలన్న ఒత్తిడీ లేదు.';

  @override
  String get wellExercises => 'వ్యాయామాలు';

  @override
  String get wellSleepStressSubtitle =>
      'నెమ్మదిగా రోజును ముగించే అలవాటు, మీ వారంపై ఒక చూపు, భారమైన క్షణాలకు చిన్న సాధనాలు.';

  @override
  String get wellWindDownTime => 'విశ్రాంతి సమయం';

  @override
  String get wellExploreWebSubtitle =>
      'ఈ రోజు మీ ప్లాన్, మీకు కావాలనిపించినప్పుడు అన్వేషించడానికి అభ్యాసాలు.';

  @override
  String get wellSaved => 'సేవ్ చేసినవి';

  @override
  String get wellExploreByNeed => 'మీ అవసరాన్ని బట్టి అన్వేషించండి';

  @override
  String get wellSessions => 'సెషన్‌లు';

  @override
  String get wellSeeAll => 'అన్నీ చూడండి';

  @override
  String get wellTodaysPlan => 'ఈ రోజు ప్లాన్';

  @override
  String get wellOpenRoutine => 'దినచర్య తెరవండి';

  @override
  String get wellNothingPlannedShort =>
      'ఈ రోజు ఏమీ ప్లాన్ చేయలేదు. ఖాళీ రోజు కూడా మంచిదే.';

  @override
  String get wellForThisEvening => 'ఈ సాయంత్రం కోసం';

  @override
  String get wellGentleClose => 'రోజును ప్రశాంతంగా ముగించడానికి.';

  @override
  String get wellStart => 'మొదలుపెట్టండి';

  @override
  String wellStartNamed(String title) {
    return '$title మొదలుపెట్టండి';
  }

  @override
  String get wellDetails => 'వివరాలు';

  @override
  String wellDetailsFor(String title) {
    return '$title వివరాలు';
  }

  @override
  String get wellClear => 'తీసివేయండి';

  @override
  String get wellLibrary => 'లైబ్రరీ';

  @override
  String get wellLibrarySubtitle =>
      'సాధారణంగా కొత్తవారికి అనువుగా, అన్నింటిలోనూ కుర్చీలో, కళ్లు తెరిచి చేసే వెర్షన్‌లతో.';

  @override
  String get wellEditEachPart => 'రోజులో ప్రతి భాగాన్నీ మార్చండి';

  @override
  String get wellYourDay => 'మీ రోజు';

  @override
  String get wellDailyRoutine => 'రోజువారీ దినచర్య';

  @override
  String get wellDailyRoutineSubtitle =>
      'మీ సమయం, శక్తికి తగ్గట్టు ఈ రోజుకి ఒక చిన్న ప్లాన్. ఏదైనా మార్చవచ్చు లేదా దాటవేయవచ్చు.';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return '$minutes నిమి.';
  }

  @override
  String get wellYouWillNeed => 'మీకు కావలసినవి';

  @override
  String get wellThePoses => 'ఆసనాలు';

  @override
  String get wellWhatHappens => 'ఏం జరుగుతుంది';

  @override
  String get wellComfortSafety => 'సౌకర్యం మరియు భద్రత';

  @override
  String get wellRemoveFromSaved => 'సేవ్ చేసినవాటి నుంచి తీసివేయండి';

  @override
  String get wellSaveForLater => 'తర్వాత కోసం సేవ్ చేయండి';

  @override
  String get wellSavedForLater => 'తర్వాత కోసం సేవ్ అయింది';

  @override
  String get wellRemovedFromSaved => 'సేవ్ చేసినవాటి నుంచి తీసివేశాం';

  @override
  String get wellLoadPracticeFailed => 'ఈ అభ్యాసాన్ని లోడ్ చేయలేకపోయాం';

  @override
  String get wellPracticeUnavailable => 'ఈ అభ్యాసం అందుబాటులో లేదు';

  @override
  String get wellPracticeUnavailableBody =>
      'సమీక్ష తర్వాత ఇది అప్‌డేట్ అయి ఉండవచ్చు లేదా తీసివేయబడి ఉండవచ్చు. లైబ్రరీలో ఇలాంటి సెషన్‌లు ఉన్నాయి.';

  @override
  String get wellOneMinute => 'ఒక్క నిమిషం';

  @override
  String get wellPauseAnywhere => 'ఎక్కడైనా తీసుకోగలిగే చిన్న విరామం';

  @override
  String get wellSixBreaths =>
      'ఆరు నెమ్మదైన శ్వాసలు. కళ్లు తెరిచి లేదా మూసి, కూర్చుని లేదా నిలబడి.';

  @override
  String get wellStartOneMinuteReset => 'ఒక్క నిమిషం రీసెట్ మొదలుపెట్టండి';

  @override
  String wellBreathCardSemantic(String title, String pattern, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes నిమిషాలు',
      one: '1 నిమిషం',
    );
    return '$title, $pattern, $_temp0';
  }

  @override
  String wellPatternMinutes(String pattern, int minutes) {
    return '$pattern · $minutes నిమి.';
  }

  @override
  String get wellGentleByDesign => 'సున్నితంగా ఉండేలా రూపొందించాం';

  @override
  String get wellGentleByDesignBody =>
      'శ్వాస బిగపట్టడం లేదు, బలవంతం ఏమీ లేదు. తల తిరిగినా, తేలికగా అనిపించినా, ఆందోళన పెరిగినా ఆపి మామూలుగా శ్వాస తీసుకోండి.';

  @override
  String get wellPreferNotBreath => 'శ్వాసపై దృష్టి పెట్టడం ఇష్టం లేదా?';

  @override
  String get wellPreferNotBreathBody =>
      'చాలామందికి అలాగే ఉంటుంది. ఇంద్రియాల ద్వారా గ్రౌండింగ్ చేస్తే దృష్టి శరీరం బయటే ఉంటుంది.';

  @override
  String get wellAll => 'అన్నీ';

  @override
  String get wellLength => 'నిడివి';

  @override
  String get wellFormat => 'ఫార్మాట్';

  @override
  String get wellComfort => 'సౌకర్యం';

  @override
  String get wellChairFriendlyDesc =>
      'ప్రతి కదలికకూ కూర్చుని చేసే వెర్షన్ ఉంది.';

  @override
  String get wellEyesOpenDesc =>
      'కళ్లు మూయమని లేదా లోపలికి దృష్టి పెట్టమని ఏదీ అడగదు.';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సెషన్‌లు చూపించు',
      one: '1 సెషన్ చూపించు',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => 'ఆ ఫిల్టర్‌లకు సరిపోయేది ఏదీ లేదు';

  @override
  String get wellNoFilterMatchesBody =>
      'తక్కువ ఫిల్టర్‌లు లేదా వేరే పదం ప్రయత్నించండి. చాలా సెషన్‌లకు కుర్చీలో, కళ్లు తెరిచి చేసే వెర్షన్‌లు ఉన్నాయి.';

  @override
  String get wellClearFilters => 'ఫిల్టర్‌లు తీసివేయండి';

  @override
  String get wellLoading => 'లోడ్ అవుతోంది';

  @override
  String get wellOffline => 'మీరు ఆఫ్‌లైన్‌లో ఉన్నారు';

  @override
  String get wellLoadFailed => 'దీన్ని లోడ్ చేయలేకపోయాం';

  @override
  String get wellCheckConnection =>
      'మీ కనెక్షన్ చెక్ చేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get wellLoadRoutineFailed => 'ఈ రోజు దినచర్యను లోడ్ చేయలేకపోయాం';

  @override
  String get wellMetaAudioTranscript => 'ట్రాన్‌స్క్రిప్ట్‌తో ఆడియో';

  @override
  String get wellMetaChairOption => 'కుర్చీ ఆప్షన్';

  @override
  String get wellMetaEyesOpen => 'కళ్లు తెరిచి';

  @override
  String get wellFormatReadShort => 'చదవడం';

  @override
  String get wellBadgeChairOption => 'కుర్చీ ఆప్షన్';

  @override
  String get wellBadgeEyesOpen => 'కళ్లు తెరిచి';

  @override
  String get wellBadgeEyesOpenOption => 'కళ్లు తెరిచే ఆప్షన్';

  @override
  String get wellBadgeCaptions => 'క్యాప్షన్‌లు';

  @override
  String get wellBadgeTranscript => 'ట్రాన్‌స్క్రిప్ట్';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label. $caption';
  }

  @override
  String get wellTileYogaCaption => 'సున్నితమైన కదలిక, కుర్చీ ఆప్షన్‌లు';

  @override
  String get wellTileMeditationCaption => 'అన్నింటిలో కళ్లు తెరిచే ఆప్షన్‌లు';

  @override
  String get wellTileBreathingCaption => 'సున్నితమైన లయ, బిగపట్టడం లేదు';

  @override
  String get wellTileSleepCaption => 'విశ్రాంతి మరియు గ్రౌండింగ్';

  @override
  String wellSuggestedBecause(String reason) {
    return 'సూచించడానికి కారణం: $reason';
  }

  @override
  String get wellFootnote =>
      'వెల్‌నెస్ అభ్యాసాలు సాధారణ శ్రేయస్సుకు తోడ్పడతాయి. ఇవి ఏ సమస్యకూ చికిత్స కాదు, నిపుణుల సంరక్షణకు ప్రత్యామ్నాయం కాదు.';

  @override
  String get wellNothingSaved => 'ఇంకా ఏదీ సేవ్ చేయలేదు';

  @override
  String get wellNothingSavedBody =>
      'ఏ సెషన్‌నైనా ఇక్కడ ఉంచుకోవడానికి దానిపై బుక్‌మార్క్ నొక్కండి.';

  @override
  String get wellPause => 'పాజ్';

  @override
  String get wellPlay => 'ప్లే';

  @override
  String wellTimeOf(String position, String total) {
    return '$totalలో $position';
  }

  @override
  String get wellStopWhenever => 'అవసరమైనప్పుడు ఎప్పుడైనా ఆపండి';

  @override
  String get wellUnsafeHelp =>
      'మీకు సురక్షితంగా లేనట్టు లేదా తట్టుకోలేనట్టు అనిపిస్తే, ఇప్పుడే సహాయం పొందవచ్చు. ఇది ఎప్పుడూ ఉచితం.';

  @override
  String get wellStopSession => 'సెషన్ ఆపండి';

  @override
  String get wellGetHelpNow => 'ఇప్పుడే సహాయం పొందండి';

  @override
  String get wellClose => 'మూసివేయండి';

  @override
  String get wellOpenPracticeFailed => 'ఈ అభ్యాసాన్ని తెరవలేకపోయాం';

  @override
  String get wellLoadingPractice => 'అభ్యాసం లోడ్ అవుతోంది';

  @override
  String get wellAllDoneToday => 'ఈ రోజుకి అన్నీ పూర్తయ్యాయి';

  @override
  String wellMinLeftToday(int minutes) {
    return 'ఈ రోజు సుమారు $minutes నిమి. మిగిలింది';
  }

  @override
  String get wellNothingElsePlanned => 'ఈ రోజు ఇంకేమీ ప్లాన్ చేయలేదు';

  @override
  String get wellMinimumDay => 'తక్కువ శ్రమ రోజు';

  @override
  String get wellMinimumDayDesc =>
      'ఒక చిన్న యాక్టివిటీ మాత్రమే ఉంచుతుంది. మీ వారం ప్లాన్ అలాగే ఉంటుంది.';

  @override
  String get wellMinimumDayOn => 'ఈ రోజు ఒక చిన్న యాక్టివిటీ మాత్రమే';

  @override
  String get wellMinimumDayOff => 'మీ పూర్తి ప్లాన్ మళ్లీ వచ్చింది';

  @override
  String get wellMetaAudio => 'ఆడియో';

  @override
  String wellMarkDone(String title) {
    return 'పూర్తయినట్టు గుర్తించండి: $title';
  }

  @override
  String wellMarkNotDone(String title) {
    return 'పూర్తి కానట్టు గుర్తించండి: $title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title, $meta, ఈ రోజుకి దాటవేశారు';
  }

  @override
  String get wellSkippedTomorrowFresh =>
      'ఈ రోజుకి దాటవేశారు · రేపు కొత్తగా మొదలవుతుంది';

  @override
  String get wellUndo => 'రద్దు చేయండి';

  @override
  String wellUndoSkip(String title) {
    return 'దాటవేతను రద్దు చేయండి: $title';
  }

  @override
  String get wellReplaceOrSkip => 'మార్చండి లేదా దాటవేయండి';

  @override
  String get wellSwapAudioOnly => 'ఆడియో మాత్రమే';

  @override
  String get wellSwapSimilar => 'ఇలాంటి ప్రశాంత ప్రభావం';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · $minutes నిమి. ఈ రోజు చేయాలనిపించడం లేదా?';
  }

  @override
  String wellSwapFor(String title) {
    return '$titleతో మార్చండి';
  }

  @override
  String wellSwappedFor(String title) {
    return '$titleతో మార్చాం';
  }

  @override
  String get wellSkipForToday => 'ఈ రోజుకి దాటవేయండి';

  @override
  String get wellSkipForTodayDesc =>
      'తెగిపోయే స్ట్రీక్ ఏదీ లేదు. రేపు కొత్తగా మొదలవుతుంది.';

  @override
  String get wellSkippedToast => 'ఈ రోజుకి దాటవేశారు. ఏమీ పోలేదు.';

  @override
  String get wellEditWholeRoutine => 'మొత్తం దినచర్య మార్చండి';

  @override
  String wellChooseFor(String slot) {
    return '$slot కోసం ఎంచుకోండి';
  }

  @override
  String get wellLoadOptionsFailed => 'ఆప్షన్‌లను లోడ్ చేయలేకపోయాం';

  @override
  String get wellNothingSuitsSlot => 'ప్రస్తుతం ఈ సమయానికి సరిపోయేది ఏదీ లేదు';

  @override
  String get wellLeavingFreeFine => 'ఖాళీగా వదిలినా పర్వాలేదు.';

  @override
  String wellLeaveSlotFree(String slot) {
    return '$slot ఖాళీగా వదిలేయండి';
  }

  @override
  String get wellSlotIntentMorning =>
      'ఉదయం · 3 నుంచి 10 నిమి. కొంచెం కదలికతో సులువైన ప్రారంభం.';

  @override
  String get wellSlotIntentMidday =>
      'మధ్యాహ్నం · 2 నుంచి 5 నిమి. పని మధ్యలో సరిపోయే చిన్న విరామం.';

  @override
  String get wellSlotIntentAfternoon =>
      'మధ్యాహ్నం తర్వాత · 5 నుంచి 15 నిమి. చురుకైనది లేదా అర్థవంతమైనది ఏదైనా.';

  @override
  String get wellSlotIntentEvening =>
      'సాయంత్రం · 5 నుంచి 15 నిమి. రోజు నుంచి నెమ్మదిగా బయటపడటానికి.';

  @override
  String get wellSlotIntentBeforeSleep =>
      'నిద్రకు ముందు · 3 నుంచి 10 నిమి. క్రమమైన నిద్ర వేళకు తోడ్పడుతుంది.';

  @override
  String wellAddSomethingFor(String slot) {
    return '$slot కోసం ఏదైనా జోడించండి';
  }

  @override
  String get wellFreeSlotFine => 'ఐచ్ఛికం. ఖాళీ సమయం ఉన్నా పర్వాలేదు.';

  @override
  String get wellChange => 'మార్చండి';

  @override
  String wellChangeSlotActivity(String slot) {
    return '$slot యాక్టివిటీ మార్చండి';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return '$slot నుంచి తీసివేయండి';
  }

  @override
  String wellSlotNowFree(String slot) {
    return '$slot ఇప్పుడు ఖాళీగా ఉంది';
  }

  @override
  String get wellLighterDay => 'తేలికైన రోజు';

  @override
  String get wellLighterDayBody =>
      'ఈ రోజు మిగతా ప్లాన్ విశ్రాంతిలో ఉంది, పోలేదు. మీకు నచ్చినప్పుడు దీన్ని ఆఫ్ చేయండి.';

  @override
  String get wellTodayDone => 'ఈ రోజుకి అయిపోయింది';

  @override
  String get wellRestIsPlan => 'విశ్రాంతి కూడా ప్లాన్‌లో భాగమే.';

  @override
  String get wellHowPlanned => 'ఈ రోజు ప్లాన్ ఎలా తయారైంది';

  @override
  String get wellHowPlannedGoals =>
      'మీ లక్ష్యాల నుంచి: ప్రశాంతమైన సాయంత్రాలు, రోజువారీ ఒత్తిడి తగ్గడం.';

  @override
  String get wellHowPlannedTime =>
      'వారపు రోజుల్లో మీకు ఉందని చెప్పిన సమయానికి తగ్గట్టు.';

  @override
  String get wellHowPlannedRatings =>
      'మీరు ఉపయోగపడిందని చెప్పినవాటి ఆధారంగా, ఉపయోగపడనివి తక్కువగా.';

  @override
  String get wellHowPlannedNoStreak =>
      'దాటవేయడం ఎప్పుడూ మీకు వ్యతిరేకంగా లెక్కించబడదు. తెగిపోయే స్ట్రీక్ ఏదీ లేదు.';

  @override
  String get wellTonight => 'ఈ రాత్రి';

  @override
  String get wellTonightWindDownOn => 'ఈ రాత్రి · విశ్రాంతి మోడ్ ఆన్';

  @override
  String get wellTakeItSlowly => 'నెమ్మదిగా చేయండి';

  @override
  String wellWindDownStartsAt(String time) {
    return 'విశ్రాంతి సమయం $timeకి మొదలవుతుంది';
  }

  @override
  String get wellWindDownOnBody =>
      'లైట్లు తగ్గించండి, ఫోన్ నిశ్శబ్దంగా ఉంచండి. సిద్ధంగా ఉన్నప్పుడు బాడీ స్కాన్ మొదలుపెట్టండి, లేదా ఊరికే విశ్రాంతి తీసుకోండి.';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return 'సుమారు $minutes నిమిషాలు, $timeకి లైట్లు ఆపడంతో ముగుస్తుంది.';
  }

  @override
  String get wellBeginBodyScan => 'బాడీ స్కాన్ మొదలుపెట్టండి';

  @override
  String get wellEndWindDown => 'విశ్రాంతి సమయం ముగించండి';

  @override
  String get wellStartWindDownNow => 'ఇప్పుడే విశ్రాంతి సమయం మొదలుపెట్టండి';

  @override
  String get wellWindDownChecklist => 'విశ్రాంతి చెక్‌లిస్ట్';

  @override
  String get wellHowDidYouSleep => 'మీరు ఎలా నిద్రపోయారు?';

  @override
  String get wellLastNight => 'నిన్న రాత్రి';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return '$hours గం. $minutes నిమి.';
  }

  @override
  String get wellLoadSleepWeekFailed =>
      'మీ వారపు నిద్ర వివరాలను లోడ్ చేయలేకపోయాం';

  @override
  String get wellRateFewNights =>
      'కొన్ని రాత్రులకు రేటింగ్ ఇస్తే మీ వారం ఇక్కడ కనిపిస్తుంది.';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return 'ఈ వారం నిద్ర, రాత్రికి $low నుంచి $high మధ్య';
  }

  @override
  String wellSleepAverage(String average) {
    return 'ఈ వారం సగటు $average, మీ సొంత చెక్-ఇన్‌ల నుంచి.';
  }

  @override
  String get wellSteadyBedtimeFallback =>
      'క్రమమైన నిద్ర వేళ ఎందుకు సహాయపడుతుంది';

  @override
  String wellMinRead(int minutes) {
    return '$minutes నిమి. చదవడం';
  }

  @override
  String get wellPoorSleepTitle => 'నిద్ర సరిగ్గా పట్టకపోవడం కొనసాగితే';

  @override
  String get wellPoorSleepBody =>
      'నిద్ర సమస్య వారాల తరబడి ఉన్నా లేదా మీ రోజులపై ప్రభావం చూపుతున్నా, కారణం ఏమిటో చూడటానికి ఒక నిపుణులు సహాయపడగలరు. ఈ అభ్యాసాలు దినచర్యకు తోడ్పడతాయి; ఇవి నిద్రలేమికి చికిత్స కాదు.';

  @override
  String get wellFindHelp => 'సహాయం వెతకండి';

  @override
  String get wellWindDownReminder =>
      'లైట్లు ఆపడానికి 20 నిమిషాల ముందు ఒక సున్నితమైన రిమైండర్. ఇది నిశ్శబ్దంగా ఉంటుంది, మళ్లీ మళ్లీ రాదు.';

  @override
  String wellStartAt(String time) {
    return '$timeకి మొదలు';
  }

  @override
  String wellLightsOutAt(String time) {
    return '$timeకి లైట్లు ఆఫ్';
  }

  @override
  String get wellBreatheIn => 'శ్వాస లోపలికి';

  @override
  String get wellBreatheOut => 'శ్వాస బయటికి';

  @override
  String get wellBreatheRest => 'విరామం';

  @override
  String get wellPaused => 'పాజ్ అయింది';

  @override
  String get wellSlower => 'నెమ్మదిగా';

  @override
  String get wellFaster => 'వేగంగా';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return 'మీ లయ: $inhale సెకన్లు లోపలికి, $exhale సెకన్లు బయటికి';
  }

  @override
  String get wellYourPace => 'మీ లయ';

  @override
  String get wellResume => 'కొనసాగించండి';

  @override
  String get wellFinish => 'ముగించండి';

  @override
  String get wellLightHeaded =>
      'తల తేలికగా అనిపిస్తోందా? ఆపి మామూలుగా శ్వాస తీసుకోండి.';

  @override
  String get wellTryGrounding => 'బదులుగా గ్రౌండింగ్ ప్రయత్నించండి';

  @override
  String get wellStopAndClose => 'ఆపి మూసివేయండి';

  @override
  String get wellSafetyInfo => 'భద్రతా సమాచారం';

  @override
  String get wellBreathStopInfo =>
      'శ్వాసను సున్నితంగా ఉంచండి, ఎప్పుడూ బిగపట్టకండి. తల తిరిగినా, తేలికగా అనిపించినా, ఊపిరి ఆడకపోయినా, భయంగా అనిపించినా లేదా బాధ పెరిగినా, ఆపి మామూలుగా శ్వాస తీసుకోండి.';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return '“$inCue” అని లెక్క నడుస్తున్నప్పుడు శ్వాస లోపలికి, “$outCue” అప్పుడు బయటికి తీసుకోండి. సౌకర్యంగా ఉంటే ముక్కుతో.';
  }

  @override
  String get wellBreathHow =>
      'పెరుగుతున్నప్పుడు లోపలికి, తగ్గుతున్నప్పుడు బయటికి. సౌకర్యంగా ఉంటే ముక్కుతో శ్వాస తీసుకోండి.';

  @override
  String get wellTranscript => 'ట్రాన్‌స్క్రిప్ట్';

  @override
  String get wellSleepTimer => 'స్లీప్ టైమర్';

  @override
  String get wellSleepTimerOff => 'ఆఫ్ · చివరి వరకు ప్లే అవుతుంది';

  @override
  String wellPauseAfter(int minutes) {
    return '$minutes నిమి. తర్వాత పాజ్';
  }

  @override
  String get wellCloseSession => 'సెషన్ మూసివేయండి';

  @override
  String get wellCaptionsOn => 'క్యాప్షన్‌లు ఆన్';

  @override
  String get wellCaptionsOff => 'క్యాప్షన్‌లు ఆఫ్';

  @override
  String get wellClosePlayer => 'ప్లేయర్ మూసివేయండి';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'స్లీప్ టైమర్, $minutes నిమిషాలు',
      one: 'స్లీప్ టైమర్, 1 నిమిషం',
    );
    return '$_temp0';
  }

  @override
  String wellPoseOf(int current, int total) {
    return 'ఆసనం $current / $total';
  }

  @override
  String wellStageOf(int current, int total) {
    return 'దశ $current / $total';
  }

  @override
  String wellSeated(String line) {
    return 'కూర్చుని: $line';
  }

  @override
  String get wellBack10 => '10 సెకన్లు వెనక్కి';

  @override
  String get wellForward10 => '10 సెకన్లు ముందుకి';

  @override
  String get wellStandingVersion => 'నిలబడి చేసే వెర్షన్';

  @override
  String get wellChairVersion => 'కుర్చీ వెర్షన్';

  @override
  String get wellNextPose => 'తర్వాతి ఆసనం';

  @override
  String get wellBackgroundSound => 'బ్యాక్‌గ్రౌండ్ సౌండ్';

  @override
  String get wellBackgroundSoundOn => 'బ్యాక్‌గ్రౌండ్ సౌండ్ ఆన్';

  @override
  String get wellBackgroundSoundOff => 'బ్యాక్‌గ్రౌండ్ సౌండ్ ఆఫ్';

  @override
  String wellPlaybackSpeed(String speed) {
    return 'ప్లేబ్యాక్ వేగం $speed';
  }

  @override
  String get wellSafetyWhenStop => 'భద్రత: ఎప్పుడు ఆపాలి';

  @override
  String get wellPainDizziness => 'నొప్పి, తల తిరగడం లేదా బాధగా ఉందా?';

  @override
  String get wellStopAnyTime => 'ఎప్పుడైనా ఆపండి';

  @override
  String get wellHideTranscript => 'ట్రాన్‌స్క్రిప్ట్ దాచండి';

  @override
  String wellVideoSemantic(String title) {
    return '$title వీడియో';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return '$title వీడియో, కుర్చీ వెర్షన్';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time, $title. $line';
  }

  @override
  String get wellRestWell => 'బాగా విశ్రాంతి తీసుకోండి';

  @override
  String get wellNicelyDone => 'చాలా బాగా చేశారు';

  @override
  String get wellAnyPracticeCounts => 'ఏ అభ్యాసమైనా లెక్కలోకి వస్తుంది.';

  @override
  String get wellEverythingToday => 'ఈ రోజుకి అంతా అయిపోయింది.';

  @override
  String wellProgressToday(String done, String total) {
    return 'ఈ రోజుకి $totalలో $done అయ్యాయి.';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'సున్నా',
      '1': 'ఒకటి',
      '2': 'రెండు',
      '3': 'మూడు',
      '4': 'నాలుగు',
      '5': 'ఐదు',
      '6': 'ఆరు',
      '7': 'ఏడు',
      '8': 'ఎనిమిది',
      'other': '$n',
    });
    return '$_temp0';
  }

  @override
  String wellDoneBody(String title, int minutes, String progress) {
    return '$title · $minutes నిమి. $progress';
  }

  @override
  String wellDoneBodyQuiet(String title, int minutes, String progress) {
    return '$title · $minutes నిమి. $progress ఈ రాత్రికి ఇంకేమీ చేయాల్సింది లేదు.';
  }

  @override
  String get wellStoppingFine => 'ఆపడం ఎప్పుడూ పర్వాలేదు';

  @override
  String wellPractisedFor(int minutes) {
    return 'మీరు $minutes నిమి. అభ్యాసం చేశారు. మీకు కావాలంటే, అది కూడా లెక్కలోకి వస్తుంది.';
  }

  @override
  String get wellListeningIsPractice =>
      'మీకు ఏం అవసరమో వినడం కూడా అభ్యాసంలో భాగమే.';

  @override
  String get wellCountItToday => 'ఈ రోజుకి లెక్కించండి';

  @override
  String get wellBackToToday => 'ఈ రోజుకి తిరిగి వెళ్లండి';

  @override
  String get wellTalkWithCompanion => 'దీని గురించి తోడుతో మాట్లాడండి';

  @override
  String get wellFeedbackPrompt =>
      'మీ సమాధానం బట్టి మేం తర్వాత ఏం సూచించాలో నిర్ణయిస్తాం.';

  @override
  String get wellFeedbackHelpfulReply => 'ధన్యవాదాలు. ఇలాంటివి ఇంకా సూచిస్తాం.';

  @override
  String get wellFeedbackNotHelpfulReply =>
      'చెప్పినందుకు ధన్యవాదాలు. దీన్ని తక్కువగా సూచించి, వేరేది ప్రయత్నిస్తాం.';

  @override
  String get wellFeedbackUncomfortableReply =>
      'మాకు చెప్పినందుకు ధన్యవాదాలు. దీన్ని ఇక సూచించం. ఇబ్బందిని భరిస్తూ కొనసాగాల్సిన అవసరం ఎప్పుడూ లేదు.';

  @override
  String get wellGentlerOption => 'ఇంకా సున్నితమైన ఆప్షన్';

  @override
  String get wellHowDidThatFeel => 'అది ఎలా అనిపించింది?';

  @override
  String get wellFeedbackNotSaved =>
      'మీ సమాధానం సేవ్ కాలేదు. కాసేపటి తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String get wellWorseReply =>
      'దీని వల్ల ఇంకా కష్టంగా అనిపించినందుకు క్షమించండి. దీన్ని మళ్లీ సూచించం. ఆ భావన అలాగే ఉంటే, ఎవరితోనైనా మాట్లాడటం సహాయపడుతుంది.';

  @override
  String get wellTalkItThrough => 'మాట్లాడి చూడండి';

  @override
  String get wellTalkItThroughSub => 'AI తోడు · వైద్య నిపుణులు కాదు';

  @override
  String get wellFindProfessional => 'నిపుణులను కనుగొనండి';

  @override
  String get wellFindProfessionalSub =>
      'ఈ వారం సమయం ఉన్న కౌన్సెలర్‌లు, సైకాలజిస్ట్‌లు';

  @override
  String get wellNeedHelpNow => 'ఇప్పుడే సహాయం కావాలా?';

  @override
  String get wellNeedHelpNowSub => 'ఉచిత, తక్షణ సహాయం, ఎప్పుడైనా';

  @override
  String get wellMettafyDisclaimer =>
      'Mettafy శ్రేయస్సుకు తోడ్పడుతుంది. ఇది రోగనిర్ధారణ చేయదు, చికిత్స చేయదు.';

  @override
  String get wellFeelNow => 'ఇప్పుడు ఎలా అనిపిస్తోంది?';

  @override
  String wellFeelBefore(String mood) {
    return 'ముందు మీరు చెప్పింది: $mood.';
  }

  @override
  String wellFeelUp(String before, String after) {
    return '$before నుంచి $afterకి.';
  }

  @override
  String get wellFeelUpBody =>
      'ఈ రోజు కొన్ని నిమిషాలు తేడా తెచ్చాయి. అది మీ సొంతం.';

  @override
  String get wellFeelSame =>
      'మీరు నిలకడగా ఉన్నారు. భావన ఏదైనా, సమయం కేటాయించడమే ముఖ్యం.';

  @override
  String get wellFeelLow =>
      'నిజాయితీగా చెప్పినందుకు ధన్యవాదాలు. కొన్ని రోజులు బరువుగా ఉంటాయి, ఆ బరువును మీరు ఒంటరిగా మోయనక్కర్లేదు.';

  @override
  String get wellFeelThanks =>
      'ధన్యవాదాలు. మీకు ఏది పనిచేస్తుందో Mettafy తెలుసుకోవడానికి ఇది సహాయపడుతుంది.';

  @override
  String get wellNewStar => 'మీ ఆకాశంలో ఒక కొత్త నక్షత్రం';
}
