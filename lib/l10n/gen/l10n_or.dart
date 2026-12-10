// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Oriya (`or`).
class L10nOr extends L10n {
  L10nOr([String locale = 'or']) : super(locale);

  @override
  String get accountRestoreTitle => 'ଆପଣଙ୍କ ଆକାଉଣ୍ଟ ଫେରାଇ ଆଣିବେ?';

  @override
  String get accountRestoreBody =>
      'ଏହି ଆକାଉଣ୍ଟ ଡିଲିଟ୍ ହୋଇଥିଲା। ଏଥିରେ ଥିବା ସବୁକିଛି ସୁରକ୍ଷିତ ରଖାଯାଇଛି ଏବଂ ଆପଣ ଯେପରି ଛାଡିଥିଲେ ସେହିପରି ଏବେ ଫେରିଆସିପାରିବ।';

  @override
  String get accountRestoreAction => 'ମୋ ଆକାଉଣ୍ଟ ଫେରାଇ ଆଣନ୍ତୁ';

  @override
  String get accountRestoreNotNow => 'ଏବେ ନୁହେଁ';

  @override
  String get accountRestoreDeclined =>
      'ଆପଣଙ୍କ ଆକାଉଣ୍ଟ ଡିଲିଟ୍ ହୋଇ ହିଁ ରହିବ। ଏହାକୁ ସ୍ଥାୟୀ ଭାବେ ଲିଭାଇବାକୁ ଆମ ସହ ଯୋଗାଯୋଗ କରନ୍ତୁ।';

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
  String get assessScaleOftenNotAtAll => 'ଆଦୌ ନୁହେଁ';

  @override
  String get assessScaleOftenRarely => 'କ୍ୱଚିତ୍';

  @override
  String get assessScaleOftenSometimes => 'ବେଳେବେଳେ';

  @override
  String get assessScaleOftenOften => 'ପ୍ରାୟତଃ';

  @override
  String get assessScaleOftenMostOfTheTime => 'ଅଧିକାଂଶ ସମୟ';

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
      'ମୁଡ୍ ଅଧିକାଂଶ ଦିନର ସ୍ୱର ସ୍ଥିର କରେ। ଭଲ ଓ କଷ୍ଟକର ଦୁଇ ପ୍ରକାର ମୁହୂର୍ତ୍ତ ବିଷୟରେ ଏକାଠି ପଚାରିଲେ, କେବଳ ଗୋଟିକ ଅପେକ୍ଷା ଅଧିକ ସଠିକ୍ ଚିତ୍ର ମିଳେ।';

  @override
  String get assessWbWhySleep =>
      'ନିଦ ଶକ୍ତି, ମୁଡ୍ ଓ ଏକାଗ୍ରତାକୁ ପ୍ରଭାବିତ କରେ। ଆପଣଙ୍କ ଉତ୍ତର ଆମକୁ ଶୋଇବା ପୂର୍ବରୁ ମନ ଶାନ୍ତ କରିବା ପାଇଁ ଠିକ୍ ଅଭ୍ୟାସ ପରାମର୍ଶ ଦେବାରେ ସାହାଯ୍ୟ କରେ।';

  @override
  String get assessWbWhyStress =>
      'ଯେଉଁ ଚାପ କମେ ନାହିଁ, ତାହା ସାଧାରଣତଃ ନିଦ ଓ ମୁଡ୍‌ରେ ଦେଖାଯାଏ। ଏହା ଚାପ ବଢ଼ୁଛି କି ନାହିଁ ଜାଣିବାରେ ଆମକୁ ସାହାଯ୍ୟ କରେ।';

  @override
  String get assessWbWhyConnection =>
      'ଅନ୍ୟମାନଙ୍କ ସହ ଯୋଡ଼ି ହୋଇ ରହିବା ଅନୁଭବ ସୁସ୍ଥତାର ସବୁଠୁ ମଜବୁତ ସୁରକ୍ଷାମାନଙ୍କ ମଧ୍ୟରୁ ଗୋଟିଏ।';

  @override
  String get assessInsWellbeingTitle => 'ସୁସ୍ଥତା ଚେକ୍';

  @override
  String get assessStemTwoWeeks => 'ଗତ ଦୁଇ ସପ୍ତାହରେ';

  @override
  String get assessInsWellbeingSummary =>
      'ଚାରୋଟି ଦୈନନ୍ଦିନ କ୍ଷେତ୍ରର ଏକ ବ୍ୟାପକ ଝଲକ: ମୁଡ୍, ନିଦ, ଚାପ ଓ ସମ୍ପର୍କ। କେଉଁ କ୍ଷେତ୍ର ଭଲରେ ଚାଲିଛି ଓ କେଉଁଥିରେ ଟିକେ ଧ୍ୟାନ ଦେବା ଦରକାର, ତାହା ଏହା ଦେଖାଏ, ପ୍ରତ୍ୟେକ ପାଇଁ ପରାମର୍ଶ ସହିତ।';

  @override
  String get assessInsWellbeingConcern => 'ଗୋଟିଏ ବା ଅଧିକ କ୍ଷେତ୍ର';

  @override
  String get assessInsWellbeingWhy =>
      'ଏହି ଚେକ୍ ଦୈନନ୍ଦିନ କ୍ଷେତ୍ରଗୁଡ଼ିକୁ ଦେଖେ, ଯାହାଫଳରେ ଆପଣଙ୍କ ଯୋଜନା ଏବେ ଆପଣଙ୍କ ପାଇଁ ସବୁଠୁ ଜରୁରୀ ବିଷୟ ଉପରେ ଧ୍ୟାନ ଦେଇପାରିବ।';

  @override
  String get assessWbQ1 => 'ଆପଣ କେତେ ଥର ଖୁସି ଓ ଭଲ ମନରେ ଅନୁଭବ କରିଛନ୍ତି?';

  @override
  String get assessWbQ2 => 'ଆପଣ କେତେ ଥର ମନ ଖରାପ, ନିରସ ବା ଉଦାସ ଅନୁଭବ କରିଛନ୍ତି?';

  @override
  String get assessWbQ3 =>
      'ସାଧାରଣତଃ ଯାହା କରିବାକୁ ଭଲ ପାଆନ୍ତି, ସେଥିରେ କେତେ ଥର ଆନନ୍ଦ ପାଇଛନ୍ତି?';

  @override
  String get assessWbQ4 =>
      'ଆଗାମୀ ଦିନଗୁଡ଼ିକ ବିଷୟରେ କେତେ ଥର ଆଶାବାଦୀ ଅନୁଭବ କରିଛନ୍ତି?';

  @override
  String get assessWbQ5 => 'କେତେ ଥର ଆପଣ ବିଶ୍ରାମ ପାଇଥିବା ଅନୁଭବ କରି ଉଠିଛନ୍ତି?';

  @override
  String get assessWbQ6 => 'କେତେ ଥର ଶୋଇବାରେ ବା ନିଦରେ ରହିବାରେ ଅସୁବିଧା ହୋଇଛି?';

  @override
  String get assessWbQ7 => 'ଦିନ ବେଳେ କେତେ ଥର ନିଦୁଆ ବା କ୍ଲାନ୍ତ ଅନୁଭବ କରିଛନ୍ତି?';

  @override
  String get assessWbQ8 => 'କେତେ ଥର ଆପଣ ପ୍ରାୟ ନିୟମିତ ସମୟରେ ଶୋଇଛନ୍ତି?';

  @override
  String get assessWbQ9 =>
      'କେତେ ଥର ଆପଣ ଅସ୍ଥିର ଅନୁଭବ କରିଛନ୍ତି ବା ମନକୁ ଶାନ୍ତ କରିପାରିନାହାନ୍ତି?';

  @override
  String get assessWbQ10 =>
      'ଦିନଟି ଯାହା ଦାବି କଲା, ତାହା ସମ୍ଭାଳିପାରିବେ ବୋଲି କେତେ ଥର ଅନୁଭବ କରିଛନ୍ତି?';

  @override
  String get assessWbQ11 =>
      'କେତେ ଥର ଆପଣ ଚିଡ଼ଚିଡ଼ା ବା ଶୀଘ୍ର ରାଗିଯିବା ଅନୁଭବ କରିଛନ୍ତି?';

  @override
  String get assessWbQ12 => 'କେତେ ଥର ଆପଣ ନିଜ ପାଇଁ ସମୟ ପାଇଛନ୍ତି?';

  @override
  String get assessWbQ13 => 'ଆଖପାଖ ଲୋକଙ୍କ ସହ କେତେ ଥର ନିକଟତା ଅନୁଭବ କରିଛନ୍ତି?';

  @override
  String get assessWbQ14 =>
      'କେତେ ଥର ଏକୁଟିଆ ବା ବାଦ୍ ପଡ଼ିଯାଇଥିବା ଅନୁଭବ କରିଛନ୍ତି?';

  @override
  String get assessWbQ15 =>
      'ଦରକାର ବେଳେ କେତେ ଥର କଥା ହେବା ପାଇଁ କେହି ଜଣେ ପାଇଛନ୍ତି?';

  @override
  String get assessWbQ16 =>
      'କେତେ ଥର ଆପଣ ସାଧାରଣ ଅପେକ୍ଷା ଅଧିକ ଏକାକୀ ରହିବାକୁ ଚାହିଁଛନ୍ତି?';

  @override
  String get assessInsPhq9Title => 'ମୁଡ୍ ଚେକ୍';

  @override
  String get assessInsPhq9Summary =>
      'ମନ ଖରାପ, କ୍ଲାନ୍ତି ଓ ଆଗ୍ରହ ହରାଇବା କେତେ ଥର ଆପଣଙ୍କ ବାଟରେ ବାଧା ହେଉଛି, ତାହା ଦେଖେ। ଏହା ଆପଣଙ୍କୁ ଏକ ପରିସର, ତାହାର ବ୍ୟାଖ୍ୟା ଓ ପରବର୍ତ୍ତୀ ପଦକ୍ଷେପ ପାଇଁ ପରାମର୍ଶ ଦିଏ।';

  @override
  String get assessInsPhq9Concern => 'ମନ ଖରାପ';

  @override
  String get assessInsPhq9Why =>
      'ଏହି ପ୍ରଶ୍ନଗୁଡ଼ିକ ଏକ ବହୁଳ ବ୍ୟବହୃତ ମୁଡ୍ ସ୍କ୍ରିନିଂର ଅଂଶ। ମନ ଖରାପ ଦୈନନ୍ଦିନ ଜୀବନକୁ କେତେ ପ୍ରଭାବିତ କରୁଛି, ତାହା ଏଗୁଡ଼ିକ ମିଶି ଦେଖାଏ।';

  @override
  String get assessInsPhq9Topic1 => 'କାମ କରିବାରେ ଆଗ୍ରହ ବା ଆନନ୍ଦ';

  @override
  String get assessInsPhq9Topic2 => 'ମନ ଖରାପ ବା ନିରାଶ ଅନୁଭବ';

  @override
  String get assessInsPhq9Topic3 => 'ନିଦ: ବହୁତ କମ୍ ବା ବହୁତ ଅଧିକ';

  @override
  String get assessInsPhq9Topic4 => 'କ୍ଲାନ୍ତି ବା କମ୍ ଶକ୍ତି';

  @override
  String get assessInsPhq9Topic5 => 'ଭୋକ: ବହୁତ କମ୍ ବା ବହୁତ ଅଧିକ';

  @override
  String get assessInsPhq9Topic6 => 'ନିଜ ବିଷୟରେ ଆପଣ କିପରି ଅନୁଭବ କରୁଛନ୍ତି';

  @override
  String get assessInsPhq9Topic7 => 'ଦୈନନ୍ଦିନ କାମରେ ଧ୍ୟାନ ଦେବା';

  @override
  String get assessInsPhq9Topic8 => 'ଧୀରେ ଚାଲିବା ବା କହିବା, କିମ୍ବା ଅସ୍ଥିର ଅନୁଭବ';

  @override
  String get assessInsPhq9Topic9 =>
      'ଏଠାରେ ନ ରହିଲେ ଭଲ ହୁଅନ୍ତା ବୋଲି ଚିନ୍ତା, ବା ନିଜକୁ କ୍ଷତି କରିବାର ଚିନ୍ତା';

  @override
  String get assessInsGad7Title => 'ଉଦ୍‌ବେଗ ଚେକ୍';

  @override
  String get assessInsGad7Summary =>
      'ଚିନ୍ତା, ନର୍ଭସ୍‌ନେସ୍ ଓ ଅସ୍ଥିରତା କେତେ ଥର ଆପଣଙ୍କ ବାଟରେ ବାଧା ହେଉଛି, ତାହା ଦେଖେ। ଏହା ଆପଣଙ୍କୁ ଏକ ପରିସର, ତାହାର ବ୍ୟାଖ୍ୟା ଓ ପରବର୍ତ୍ତୀ ପଦକ୍ଷେପ ପାଇଁ ପରାମର୍ଶ ଦିଏ।';

  @override
  String get assessInsGad7Concern => 'ଚିନ୍ତା ଓ ନର୍ଭସ୍‌ନେସ୍';

  @override
  String get assessInsGad7Why =>
      'ଏହି ପ୍ରଶ୍ନଗୁଡ଼ିକ ଏକ ବହୁଳ ବ୍ୟବହୃତ ଉଦ୍‌ବେଗ ସ୍କ୍ରିନିଂର ଅଂଶ। ଚିନ୍ତା ଦୈନନ୍ଦିନ ଜୀବନକୁ କେତେ ପ୍ରଭାବିତ କରୁଛି, ତାହା ଏଗୁଡ଼ିକ ଦେଖାଏ।';

  @override
  String get assessInsGad7Topic1 => 'ନର୍ଭସ୍ ବା ଅସ୍ଥିର ଅନୁଭବ';

  @override
  String get assessInsGad7Topic2 => 'ଚିନ୍ତାକୁ ବନ୍ଦ ବା ନିୟନ୍ତ୍ରଣ କରିପାରିବା';

  @override
  String get assessInsGad7Topic3 => 'ଅନେକ ଭିନ୍ନ ଭିନ୍ନ ବିଷୟରେ ଚିନ୍ତା';

  @override
  String get assessInsGad7Topic4 => 'ଆରାମ କରିବାରେ ଅସୁବିଧା';

  @override
  String get assessInsGad7Topic5 =>
      'ଏତେ ଅସ୍ଥିର ଲାଗିବା ଯେ ସ୍ଥିର ହୋଇ ବସିବା କଷ୍ଟକର';

  @override
  String get assessInsGad7Topic6 => 'ସହଜରେ ବିରକ୍ତ ବା ଚିଡ଼ଚିଡ଼ା ହେବା';

  @override
  String get assessInsGad7Topic7 => 'କିଛି ଭୟଙ୍କର ଘଟିପାରେ ବୋଲି ଅନୁଭବ';

  @override
  String get assessInsPss10Title => 'ଚାପ ଚେକ୍';

  @override
  String get assessStemLastMonth => 'ଗତ ମାସରେ';

  @override
  String get assessInsPss10Summary =>
      'ସମ୍ପ୍ରତି ଜୀବନ କେତେ ଅନିଶ୍ଚିତ, ନିୟନ୍ତ୍ରଣ ବାହାରେ ଓ ଭାରାକ୍ରାନ୍ତ ଲାଗିଛି, ତାହା ଦେଖେ। ଏହା ଅନୁଭୂତ ଚାପ ମାପେ, କୌଣସି ରୋଗ ନୁହେଁ।';

  @override
  String get assessInsPss10Concern => 'ଚାପ';

  @override
  String get assessInsPss10Why =>
      'ଏହି ପ୍ରଶ୍ନଗୁଡ଼ିକ ମାପେ ଜୀବନ ଆପଣଙ୍କୁ କେତେ ଚାପପୂର୍ଣ୍ଣ ଲାଗିଛି, ଯାହା କେତେ କିଛି ଘଟୁଛି ତାହାଠାରୁ ଭିନ୍ନ।';

  @override
  String get assessInsPss10Topic1 => 'ଅପ୍ରତ୍ୟାଶିତ କିଛି ଘଟଣାରେ ବିଚଳିତ ହେବା';

  @override
  String get assessInsPss10Topic2 =>
      'ଜରୁରୀ ବିଷୟଗୁଡ଼ିକୁ ନିୟନ୍ତ୍ରଣ କରିନପାରିବା ଅନୁଭବ';

  @override
  String get assessInsPss10Topic3 => 'ନର୍ଭସ୍ ଓ ଚାପଗ୍ରସ୍ତ ଅନୁଭବ';

  @override
  String get assessInsPss10Topic4 => 'ବ୍ୟକ୍ତିଗତ ସମସ୍ୟା ସମ୍ଭାଳିବାରେ ଆତ୍ମବିଶ୍ୱାସ';

  @override
  String get assessInsPss10Topic5 =>
      'ସବୁକିଛି ଆପଣଙ୍କ ମନମୁତାବକ ଚାଲିଛି ବୋଲି ଅନୁଭବ';

  @override
  String get assessInsPss10Topic6 => 'ସବୁକିଛି ସମ୍ଭାଳିନପାରିବା ଅନୁଭବ';

  @override
  String get assessInsPss10Topic7 => 'ବିରକ୍ତିକୁ ନିୟନ୍ତ୍ରଣ କରିପାରିବା';

  @override
  String get assessInsPss10Topic8 => 'ସବୁକିଛି ଆୟତ୍ତରେ ଅଛି ବୋଲି ଅନୁଭବ';

  @override
  String get assessInsPss10Topic9 =>
      'ନିଜ ନିୟନ୍ତ୍ରଣ ବାହାରେ ଥିବା ବିଷୟରେ ରାଗିଯିବା';

  @override
  String get assessInsPss10Topic10 => 'ଅସୁବିଧାଗୁଡ଼ିକ ଅତ୍ୟଧିକ ଜମିଯିବା';

  @override
  String get assessInsIsiTitle => 'ନିଦ ଚେକ୍';

  @override
  String get assessInsIsiSummary =>
      'ଶୋଇପଡ଼ିବା, ନିଦରେ ରହିବା, ଶୀଘ୍ର ଉଠିଯିବା ଓ ନିଦ ଆପଣଙ୍କ ଦିନକୁ କିପରି ପ୍ରଭାବିତ କରେ, ତାହା ଦେଖେ। ଏହା ଆପଣଙ୍କୁ ଏକ ପରିସର ଓ ଭଲ ରାତି ପାଇଁ ପରାମର୍ଶ ଦିଏ।';

  @override
  String get assessInsIsiConcern => 'ନିଦର ଅସୁବିଧା';

  @override
  String get assessInsIsiWhy =>
      'ଏହି ପ୍ରଶ୍ନଗୁଡ଼ିକ ଏକ ବହୁଳ ବ୍ୟବହୃତ ନିଦ ସ୍କ୍ରିନିଂର ଅଂଶ। ନିଦ ଆପଣଙ୍କ ଦିନକୁ କେତେ ପ୍ରଭାବିତ କରୁଛି, ତାହା ଏଗୁଡ଼ିକ ଦେଖାଏ।';

  @override
  String get assessInsIsiTopic1 => 'ଶୋଇପଡ଼ିବାରେ ଅସୁବିଧା';

  @override
  String get assessInsIsiTopic2 => 'ନିଦରେ ରହିବାରେ ଅସୁବିଧା';

  @override
  String get assessInsIsiTopic3 => 'ବହୁତ ଶୀଘ୍ର ଉଠିଯିବା';

  @override
  String get assessInsIsiTopic4 => 'ବର୍ତ୍ତମାନର ନିଦରେ ସନ୍ତୋଷ';

  @override
  String get assessInsIsiTopic5 => 'ନିଦର ସମସ୍ୟା ଅନ୍ୟମାନଙ୍କୁ କେତେ ଜଣାପଡ଼େ';

  @override
  String get assessInsIsiTopic6 => 'ନିଜ ନିଦ ବିଷୟରେ ଚିନ୍ତା ବା କଷ୍ଟ';

  @override
  String get assessInsIsiTopic7 =>
      'ନିଦ ଆପଣଙ୍କ ଦୈନନ୍ଦିନ କାମକାଜକୁ କିପରି ପ୍ରଭାବିତ କରେ';

  @override
  String get assessInsBrsTitle => 'ସହନଶୀଳତା ଚେକ୍';

  @override
  String get assessStemInGeneral => 'ସାଧାରଣତଃ ନିଜ ବିଷୟରେ ଭାବି';

  @override
  String get assessInsBrsSummary =>
      'କଷ୍ଟକର ସମୟ ପରେ ଆପଣ କିପରି ପୁଣି ସମ୍ଭଳି ଉଠନ୍ତି, ତାହା ଦେଖେ। ଏହା ଏକ ଶକ୍ତିକୁ ବର୍ଣ୍ଣନା କରେ ଯାହାକୁ ଆପଣ ବଢ଼ାଇପାରିବେ, ଦୁର୍ବଳତା ନୁହେଁ।';

  @override
  String get assessInsBrsConcern => 'କଷ୍ଟକର ସମୟ ପରେ ପୁଣି ସମ୍ଭଳିବା';

  @override
  String get assessInsBrsWhy =>
      'ଝଟକା ପରେ ଆପଣ ସାଧାରଣତଃ କିପରି ସମ୍ଭଳନ୍ତି ଜାଣିଲେ, ଯାହା ପୂର୍ବରୁ କାମ କରୁଛି ତାହା ଉପରେ ଆଧାର କରି ଅଭ୍ୟାସ ପରାମର୍ଶ ଦେବାରେ ଆମକୁ ସାହାଯ୍ୟ ମିଳେ।';

  @override
  String get assessInsBrsTopic1 => 'କଷ୍ଟକର ସମୟ ପରେ ଶୀଘ୍ର ସମ୍ଭଳିଯିବା';

  @override
  String get assessInsBrsTopic2 => 'ଚାପପୂର୍ଣ୍ଣ ଘଟଣା ପାର କରିବାରେ କଷ୍ଟ';

  @override
  String get assessInsBrsTopic3 => 'ଚାପପୂର୍ଣ୍ଣ ଘଟଣାରୁ ସୁସ୍ଥ ହେବା';

  @override
  String get assessInsBrsTopic4 =>
      'କିଛି ଖରାପ ଘଟିଲେ ପୁଣି ସ୍ୱାଭାବିକ ହେବା କଷ୍ଟକର ଲାଗିବା';

  @override
  String get assessInsBrsTopic5 => 'କଷ୍ଟକର ସମୟ ପାର କରିବା';

  @override
  String get assessInsBrsTopic6 => 'ଝଟକାରୁ ବାହାରିବାକୁ ଅଧିକ ସମୟ ଲାଗିବା';

  @override
  String get assessInsUcla3Title => 'ଏକାକୀତ୍ୱ ଚେକ୍';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary =>
      'ଅନ୍ୟମାନଙ୍କ ସହ ଯୋଡ଼ି ହୋଇ ରହିବା ବିଷୟରେ ତିନୋଟି ଛୋଟ ପ୍ରଶ୍ନ। ଏକାକୀତ୍ୱ ସାଧାରଣ କଥା ଏବଂ ଏହା ବଦଳିପାରେ।';

  @override
  String get assessInsUcla3Concern => 'ବିଚ୍ଛିନ୍ନ ଅନୁଭବ';

  @override
  String get assessInsUcla3Why =>
      'ବିଚ୍ଛିନ୍ନ ଅନୁଭବ ନିଦ, ମୁଡ୍ ଓ ଚାପକୁ ପ୍ରଭାବିତ କରେ। ଏଥିରେ ଧ୍ୟାନ ଦେବା ଦରକାର କି ନାହିଁ ଜାଣିବା ପାଇଁ ତିନୋଟି ପ୍ରଶ୍ନ ଯଥେଷ୍ଟ।';

  @override
  String get assessInsUcla3Topic1 => 'ସାଥୀପଣର ଅଭାବ';

  @override
  String get assessInsUcla3Topic2 => 'ବାଦ୍ ପଡ଼ିଯାଇଥିବା ଅନୁଭବ';

  @override
  String get assessInsUcla3Topic3 => 'ଅନ୍ୟମାନଙ୍କଠାରୁ ଅଲଗା ପଡ଼ିଯାଇଥିବା ଅନୁଭବ';

  @override
  String get assessInsWho5Title => 'ସୁସ୍ଥତା ସୂଚକାଙ୍କ';

  @override
  String get assessInsWho5ShortTitle => 'ସୁସ୍ଥତା ସୂଚକାଙ୍କ';

  @override
  String get assessInsWho5Summary =>
      'ସକାରାତ୍ମକ ସୁସ୍ଥତା ବିଷୟରେ ପାଞ୍ଚୋଟି ଛୋଟ ପ୍ରଶ୍ନ: ମୁଡ୍, ଶାନ୍ତି, ଶକ୍ତି, ବିଶ୍ରାମ ଓ ଆଗ୍ରହ। ଅଧିକ ଉତ୍ତରର ଅର୍ଥ ଭଲ ସୁସ୍ଥତା।';

  @override
  String get assessInsWho5Concern => 'କମ୍ ସୁସ୍ଥତା';

  @override
  String get assessInsWho5Why =>
      'ଏହା ସକାରାତ୍ମକ ସୁସ୍ଥତାର ଏକ ସଂକ୍ଷିପ୍ତ, ବହୁଳ ବ୍ୟବହୃତ ମାପ।';

  @override
  String get assessInsWho5Topic1 => 'ଖୁସି ଓ ଭଲ ମନରେ ଅନୁଭବ';

  @override
  String get assessInsWho5Topic2 => 'ଶାନ୍ତ ଓ ଆରାମରେ ଅନୁଭବ';

  @override
  String get assessInsWho5Topic3 => 'ସକ୍ରିୟ ଓ ଉତ୍ସାହୀ ଅନୁଭବ';

  @override
  String get assessInsWho5Topic4 => 'ସତେଜ ଓ ବିଶ୍ରାମ ପାଇ ଉଠିବା';

  @override
  String get assessInsWho5Topic5 =>
      'ଆପଣଙ୍କୁ ଆଗ୍ରହୀ କରୁଥିବା ବିଷୟରେ ଭରା ଦୈନନ୍ଦିନ ଜୀବନ';

  @override
  String get assessInsAsrsTitle => 'ଧ୍ୟାନ ଚେକ୍';

  @override
  String get assessInsAsrsSummary => 'ଦୈନନ୍ଦିନ ଜୀବନରେ ଧ୍ୟାନ ଓ ଅସ୍ଥିରତାକୁ ଦେଖେ।';

  @override
  String get assessInsAsrsConcern => 'ଧ୍ୟାନ';

  @override
  String get assessInsPcptsd5Title => 'ଆଘାତ-ସମ୍ବନ୍ଧୀୟ ଚେକ୍';

  @override
  String get assessInsPcptsd5Summary =>
      'ଅତୀତର ଏକ କଷ୍ଟକର ଅନୁଭୂତି ଏବେ ବି ଆପଣଙ୍କୁ କିପରି ପ୍ରଭାବିତ କରୁଥାଇପାରେ, ତାହା ଦେଖେ।';

  @override
  String get assessInsPcptsd5Concern => 'ଏକ କଷ୍ଟକର ଅନୁଭୂତି';

  @override
  String get assessInsMdqTitle => 'ମୁଡ୍ ପରିବର୍ତ୍ତନ ଚେକ୍';

  @override
  String get assessInsMdqSummary =>
      'ଅସାଧାରଣ ଅଧିକ ଶକ୍ତି ବା ମୁଡ୍‌ର ସମୟଗୁଡ଼ିକୁ ଦେଖେ।';

  @override
  String get assessInsMdqConcern => 'ମୁଡ୍ ପରିବର୍ତ୍ତନ';

  @override
  String get assessAreaWellbeing => 'ସୁସ୍ଥତା';

  @override
  String get assessAreaMood => 'ମୁଡ୍';

  @override
  String get assessAreaAnxiety => 'ଉଦ୍‌ବେଗ';

  @override
  String get assessAreaStress => 'ଚାପ';

  @override
  String get assessAreaSleep => 'ନିଦ';

  @override
  String get assessAreaResilience => 'ସହନଶୀଳତା';

  @override
  String get assessAreaLoneliness => 'ଏକାକୀତ୍ୱ';

  @override
  String get assessAreaFocused => 'ନିର୍ଦ୍ଦିଷ୍ଟ';

  @override
  String get assessDomainMood => 'ମୁଡ୍';

  @override
  String get assessDomainSleep => 'ନିଦ';

  @override
  String get assessDomainStress => 'ଚାପ';

  @override
  String get assessDomainConnection => 'ସମ୍ପର୍କ';

  @override
  String get assessTimeframeTwoWeeks => 'ଗତ ଦୁଇ ସପ୍ତାହ';

  @override
  String get assessTimeframeMonth => 'ଗତ ମାସ';

  @override
  String get assessTimeframeSixMonths => 'ଗତ ଛଅ ମାସ';

  @override
  String get assessTimeframeGeneral => 'ସାଧାରଣତଃ';

  @override
  String get assessTimeframeEver => 'କେବେ ବି';

  @override
  String get assessBandTypical => 'ସାଧାରଣ';

  @override
  String get assessBandSomewhatElevated => 'କିଛିଟା ଅଧିକ';

  @override
  String get assessBandElevated => 'ଅଧିକ';

  @override
  String get assessBandTypicalLower => 'ସାଧାରଣ';

  @override
  String get assessBandSomewhatElevatedLower => 'କିଛିଟା ଅଧିକ';

  @override
  String get assessBandElevatedLower => 'ଅଧିକ';

  @override
  String assessBandSentence(String band) {
    return 'ଆପଣଙ୍କ ଫଳାଫଳ ପରିସରର $band ଅଂଶରେ ଅଛି';
  }

  @override
  String get assessWhenTwoWeeks => 'ଗତ ଦୁଇ ସପ୍ତାହ';

  @override
  String get assessWhenMonth => 'ଗତ ମାସ';

  @override
  String get assessWhenGeneral => 'ସାଧାରଣତଃ ସବୁକିଛି କିପରି ଚାଲିଛି';

  @override
  String assessNotDiagnosisNote(String when) {
    return 'ଏହା ଏକ ସ୍କ୍ରିନିଂ ଫଳାଫଳ, ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ। ଏହା $when ବିଷୟରେ ଆପଣଙ୍କ ଉତ୍ତରକୁ ଦର୍ଶାଏ ଏବଂ ବଦଳିପାରେ।';
  }

  @override
  String get assessStepTalkTitle => 'କଥା ହୋଇ ଦେଖନ୍ତୁ';

  @override
  String get assessStepTalkDetail => 'ଆପଣଙ୍କ AI ସାଥୀ ସହ, ଏବେ';

  @override
  String get assessStepProTitle => 'ଜଣେ ବିଶେଷଜ୍ଞଙ୍କ ସହ କଥା ହେବା ବିଷୟରେ ଭାବନ୍ତୁ';

  @override
  String get assessStepProDetail => 'ଏହି ସପ୍ତାହରେ କାହା ପାଖରେ ସମୟ ଅଛି ଦେଖନ୍ତୁ';

  @override
  String get assessStepRemindTitle => 'ଦୁଇ ସପ୍ତାହ ପରେ ପୁଣି ଚେକ୍ କରନ୍ତୁ';

  @override
  String get assessStepRemindDetail => 'ଆମେ ଚୁପଚାପ୍ ଥରେ ମନେ ପକାଇଦେବୁ';

  @override
  String get assessStepGentlerTitle => 'ଏହି ସପ୍ତାହ ପାଇଁ ଏକ ହାଲୁକା ରୁଟିନ୍';

  @override
  String get assessStepGentlerDetail =>
      'ଛୋଟ ସେସନ୍, କମ୍ ଶକ୍ତି ଥିବା ଦିନ ପାଇଁ ବଛାଯାଇଛି';

  @override
  String get assessStepRoutineTitle => 'ଆପଣଙ୍କ ରୁଟିନ୍ ଜାରି ରଖନ୍ତୁ';

  @override
  String get assessStepRoutineReady => 'ଆଜି ପାଇଁ ଆପଣଙ୍କ ଯୋଜନା ପ୍ରସ୍ତୁତ';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return 'ଆଜି: $totalରୁ $done ହୋଇଗଲା';
  }

  @override
  String get assessIncompleteHeadline => 'ଏହି ଚେକ୍ ଏପର୍ଯ୍ୟନ୍ତ ଶେଷ ହୋଇନାହିଁ';

  @override
  String assessIncompleteBody(int answered, int total) {
    return 'ଆପଣ $totalଟି ପ୍ରଶ୍ନରୁ $answeredଟିର ଉତ୍ତର ଦେଇଛନ୍ତି। ଅଧା ଉତ୍ତରରୁ ଆମେ ଫଳାଫଳ ଦେଖାଉ ନାହିଁ, କାରଣ ତାହା ଭ୍ରମାତ୍ମକ ହୋଇପାରେ।';
  }

  @override
  String get assessIncompleteNextLabel => 'ଆପଣଙ୍କ ବିକଳ୍ପ';

  @override
  String assessResumeFromQuestion(int number) {
    return 'ପ୍ରଶ୍ନ $numberରୁ ଜାରି ରଖନ୍ତୁ';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ପ୍ରାୟ $count ମିନିଟ୍ ବାକି',
      one: 'ପ୍ରାୟ ଏକ ମିନିଟ୍ ବାକି',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => 'ପୁଣି ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get assessStartAgainFresh => 'ପ୍ରଥମ ପ୍ରଶ୍ନରୁ ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ଆପଣଙ୍କ ସେଭ୍ ହୋଇଥିବା $countଟି ଉତ୍ତର ହଟାଇଦିଏ',
      one: 'ଆପଣଙ୍କ ସେଭ୍ ହୋଇଥିବା ଗୋଟିଏ ଉତ୍ତର ହଟାଇଦିଏ',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline => 'ଆପଣଙ୍କ ଉତ୍ତର ସାଧାରଣ ପରିସରରେ ଅଛି';

  @override
  String get assessTypicalBody =>
      'ଏହି ଚେକ୍ କରୁଥିବା ଅଧିକାଂଶ ଲୋକଙ୍କ ତୁଳନାରେ, ଆପଣଙ୍କ ଉତ୍ତର ଏବେ କୌଣସି ନିର୍ଦ୍ଦିଷ୍ଟ ଚିନ୍ତାର ସଙ୍କେତ ଦେଉନାହିଁ। ପରିସ୍ଥିତି ବଦଳିଲେ, ଆପଣ ଯେକୌଣସି ସମୟରେ ଏହାକୁ ପୁଣି କରିପାରିବେ।';

  @override
  String get assessNextKeepGoing => 'ଏହିପରି ଜାରି ରଖନ୍ତୁ';

  @override
  String get assessMildHeadline => 'ଆପଣଙ୍କ ଉତ୍ତର କିଛିଟା ଅଧିକ ପରିସରରେ ଅଛି';

  @override
  String assessMildBody(String concern, String when) {
    return 'କିଛି ଉତ୍ତର ସୂଚାଏ ଯେ $whenରେ ବେଳେବେଳେ $concern ବାଧା ସୃଷ୍ଟି କରୁଛି। ଏଥିପ୍ରତି ନଜର ରଖିବା ଭଲ, ଏବଂ ଛୋଟ ଛୋଟ ପରିବର୍ତ୍ତନ ପ୍ରାୟତଃ ସାହାଯ୍ୟ କରେ। ଏହାର କାରଣ ଏକ ସ୍କ୍ରିନିଂ କହିପାରେ ନାହିଁ।';
  }

  @override
  String get assessNextWhatYouCanDo => 'ଏହା ପରେ ଆପଣ କ\'ଣ କରିପାରିବେ';

  @override
  String get assessElevatedHeadline => 'ଆପଣଙ୍କ ଉତ୍ତର ଅଧିକ ପରିସରରେ ଅଛି';

  @override
  String assessElevatedBody(String concern, String when) {
    return 'ଅନେକ ଉତ୍ତର ସୂଚାଏ ଯେ $whenରେ $concern ବାଧା ସୃଷ୍ଟି କରୁଛି। ଏଥିପ୍ରତି ଧ୍ୟାନ ଦେବା ଦରକାର, ଏବଂ ଏହା ସାଧାରଣ କଥା। ଏହାର କାରଣ ଏକ ସ୍କ୍ରିନିଂ କହିପାରେ ନାହିଁ।';
  }

  @override
  String get assessReviewHeadline => 'ଜଣେ ବିଶେଷଜ୍ଞଙ୍କ ସମୀକ୍ଷା ପରାମର୍ଶ ଦିଆଯାଉଛି';

  @override
  String get assessReviewBody =>
      'ଆପଣଙ୍କ କିଛି ଉତ୍ତର ସୂଚାଏ ଯେ ଶୀଘ୍ର ଜଣେ ଯୋଗ୍ୟ ବିଶେଷଜ୍ଞଙ୍କ ସହ କଥା ହେବା ସାହାଯ୍ୟ କରିବ। ଏହା ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ। ସାହାଯ୍ୟ କରିବା ପାଇଁ ପ୍ରଶିକ୍ଷିତ କାହା ସହ ଠିକ୍ ଭାବେ କଥା ହେବା ପାଇଁ ଏହା ଏକ ସୂଚନା।';

  @override
  String get assessNextMeantime => 'ଏହି ମଧ୍ୟରେ';

  @override
  String get assessStepBreathingResetTitle => 'ତିନି ମିନିଟର ଶ୍ୱାସ ରିସେଟ୍';

  @override
  String get assessStepBreathingResetDetail => 'ଠିକ୍ ଏବେ ପାଇଁ';

  @override
  String get assessStepSleepTitle => 'ନିଦ ସହାୟତା';

  @override
  String get assessStepSleepDetail => 'ଶୋଇବା ପୂର୍ବର ଅଡିଓ ଓ କୋମଳ ନିଦ ରୁଟିନ୍';

  @override
  String get assessStepStressTitle => 'ଚାପ ପାଇଁ ଶ୍ୱାସ ଅଭ୍ୟାସ';

  @override
  String get assessStepStressDetail =>
      'ମନକୁ ଶାନ୍ତ କରିବାରେ ସାହାଯ୍ୟ କରୁଥିବା ଛୋଟ ଅଭ୍ୟାସ';

  @override
  String get assessStepTakeMoodCheck => 'ମୁଡ୍ ଚେକ୍ କରନ୍ତୁ';

  @override
  String get assessStepTakeSleepCheck => 'ନିଦ ଚେକ୍ କରନ୍ତୁ';

  @override
  String get assessStepTakeStressCheck => 'ଚାପ ଚେକ୍ କରନ୍ତୁ';

  @override
  String get assessStepTakeLonelinessCheck => 'ଏକାକୀତ୍ୱ ଚେକ୍ କରନ୍ତୁ';

  @override
  String assessStepTakeCheckWhy(String area) {
    return '$area ଅଲଗା ଦେଖାଗଲା ବୋଲି ପରାମର୍ଶ ଦିଆଯାଇଛି';
  }

  @override
  String get assessAreasReviewBody =>
      'ଏକାଥରେ ଅନେକ କ୍ଷେତ୍ର ଅଲଗା ଦେଖାଯାଉଛି। ଜଣେ ଯୋଗ୍ୟ ବିଶେଷଜ୍ଞ ଆପଣଙ୍କୁ ଏହା ବୁଝିବାରେ ସାହାଯ୍ୟ କରିପାରିବେ। ଏହା ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ। ସାହାଯ୍ୟ କରିବା ପାଇଁ ପ୍ରଶିକ୍ଷିତ କାହା ସହ ଠିକ୍ ଭାବେ କଥା ହେବା ପାଇଁ ଏହା ଏକ ସୂଚନା।';

  @override
  String get assessAreasTypicalBody =>
      'ମୁଡ୍, ନିଦ, ଚାପ ଓ ସମ୍ପର୍କ ସବୁଥିରେ, ଆପଣଙ୍କ ଉତ୍ତର ଏବେ କୌଣସି ନିର୍ଦ୍ଦିଷ୍ଟ ଚିନ୍ତାର ସଙ୍କେତ ଦେଉନାହିଁ। ପରିସ୍ଥିତି ବଦଳିଲେ, ଆପଣ ଯେକୌଣସି ସମୟରେ ଏହାକୁ ପୁଣି କରିପାରିବେ।';

  @override
  String get assessAreasOneHeadline => 'ଅଧିକାଂଶ କ୍ଷେତ୍ର ସାଧାରଣ ପରିସରରେ ଅଛି';

  @override
  String assessAreasOneBody(String area) {
    return '$area ହିଁ ଗୋଟିଏ କ୍ଷେତ୍ର ଯେଉଁଥିରେ ଟିକେ ଧ୍ୟାନ ଦେବା ଦରକାର। ଏହାର କାରଣ ଏକ ସ୍କ୍ରିନିଂ କହିପାରେ ନାହିଁ, ଏବଂ ଏପରି କଥା ପ୍ରାୟତଃ ବଦଳିଯାଏ।';
  }

  @override
  String get assessAreasSomeHeadline => 'କିଛି କ୍ଷେତ୍ରରେ ଟିକେ ଧ୍ୟାନ ଦେବା ଦରକାର';

  @override
  String assessAreasSomeBody(String areas) {
    return '$areas ଅଲଗା ଦେଖାଯାଉଛି। ଏହା ସାଧାରଣ କଥା, ଏବଂ ଗୋଟିଏରେ ଛୋଟ ପରିବର୍ତ୍ତନ ପ୍ରାୟତଃ ଅନ୍ୟଗୁଡ଼ିକୁ ମଧ୍ୟ ସାହାଯ୍ୟ କରେ। ଏହାର କାରଣ ଏକ ସ୍କ୍ରିନିଂ କହିପାରେ ନାହିଁ।';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first ଓ $last';
  }

  @override
  String get assessListSeparator => ', ';

  @override
  String get assessBadgeCompleted => 'ସମ୍ପୂର୍ଣ୍ଣ';

  @override
  String get assessBadgeIncomplete => 'ଅସମ୍ପୂର୍ଣ୍ଣ';

  @override
  String get assessBadgeReview => 'ସମୀକ୍ଷା ପରାମର୍ଶିତ';

  @override
  String get assessErrorOffline =>
      'ଆପଣ ଅଫଲାଇନ୍ ଅଛନ୍ତି ବା ସର୍ଭର୍ ସହ ସଂଯୋଗ ହୋଇପାରୁନାହିଁ।';

  @override
  String get assessErrorNoSession => 'ଏହି ଚେକ୍ ଆଉ ଚାଲୁ ନାହିଁ।';

  @override
  String get assessToday => 'ଆଜି';

  @override
  String get assessYesterday => 'ଗତକାଲି';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ଦିନ ଆଗରୁ',
      one: '1 ଦିନ ଆଗରୁ',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ସପ୍ତାହ ଆଗରୁ',
      one: '1 ସପ୍ତାହ ଆଗରୁ',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ମାସ ଆଗରୁ',
      one: '1 ମାସ ଆଗରୁ',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ପ୍ରଶ୍ନ',
      one: '1ଟି ପ୍ରଶ୍ନ',
    );
    return '$_temp0 · $minutes ମିନିଟ୍';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ପ୍ରଶ୍ନ',
      one: '1ଟି ପ୍ରଶ୍ନ',
    );
    return '$_temp0 · ପ୍ରାୟ $minutes ମିନିଟ୍';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ପ୍ରଶ୍ନ',
      one: '1ଟି ପ୍ରଶ୍ନ',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => 'ଚାଲୁଅଛି';

  @override
  String get assessStatusNotStarted => 'ଆରମ୍ଭ ହୋଇନାହିଁ';

  @override
  String get assessNotDiagnosisShort =>
      'ଏକ ସ୍କ୍ରିନିଂ ଫଳାଫଳ, ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ।';

  @override
  String get assessOfflineTitle => 'ଆପଣ ଅଫଲାଇନ୍ ଅଛନ୍ତି';

  @override
  String get assessOfflineBody =>
      'ଆପଣଙ୍କ ଉତ୍ତର ଏହି ଡିଭାଇସ୍‌ରେ ସେଭ୍ ହୋଇଛି ଏବଂ ଆପଣ ପୁଣି ଅନଲାଇନ୍ ହେଲେ ସିଙ୍କ୍ ହେବ।';

  @override
  String get assessRetry => 'ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ';

  @override
  String assessAnsweredOf(int done, int total) {
    return '$totalରୁ $done ଉତ୍ତର ଦିଆଗଲା';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return '$totalରୁ $done ଉତ୍ତର ଦିଆଗଲା · ଆପଣଙ୍କ ଉତ୍ତର 7 ଦିନ ପାଇଁ ସେଭ୍ ରହିବ';
  }

  @override
  String get assessResume => 'ଜାରି ରଖନ୍ତୁ';

  @override
  String assessResumeCheck(String check) {
    return '$check ଜାରି ରଖନ୍ତୁ';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return 'ପରାମର୍ଶିତ: $check। $reason';
  }

  @override
  String get assessSuggestedNext => 'ପରବର୍ତ୍ତୀ ପରାମର୍ଶ';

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
      'ଧ୍ୟାନ, ଆଘାତ-ସମ୍ବନ୍ଧୀୟ ଓ ଅନ୍ୟ ନିର୍ଦ୍ଦିଷ୍ଟ ସ୍କ୍ରିନିଂ ଜଣେ ବିଶେଷଜ୍ଞଙ୍କ ସହ ପ୍ରଥମ କଥାବାର୍ତ୍ତା ପରେ ଖୋଲେ।';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area: କହିବା ପାଇଁ ଯଥେଷ୍ଟ ଉତ୍ତର ନାହିଁ';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area: $band';
  }

  @override
  String get assessDomainNotEnough => 'ଯଥେଷ୍ଟ ଉତ୍ତର ନାହିଁ';

  @override
  String get assessScreeningResultEyebrow => 'ସ୍କ୍ରିନିଂ ଫଳାଫଳ';

  @override
  String get assessReviewCardTitle => 'ଶୀଘ୍ର ଜଣେ ବିଶେଷଜ୍ଞଙ୍କ ସହ କଥା ହୁଅନ୍ତୁ';

  @override
  String get assessReviewCardBody =>
      'ବୁକ୍ କରିବା ସମୟରେ ଆପଣ ଏହି ଫଳାଫଳ ସେୟାର୍ କରିପାରିବେ, ଯାହାଫଳରେ ଆପଣଙ୍କୁ ପ୍ରଥମରୁ ବୁଝାଇବାକୁ ପଡ଼ିବ ନାହିଁ।';

  @override
  String get assessFindProfessional => 'ଜଣେ ବିଶେଷଜ୍ଞ ଖୋଜନ୍ତୁ';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return 'ଯଦି ଆପଣ ଏବେ ନିଜକୁ ଅସୁରକ୍ଷିତ ଅନୁଭବ କରୁଛନ୍ତି, ସ୍ଥାନୀୟ ଜରୁରୀକାଳୀନ ସେବା (112) ବା $crisisLine ସହ ଯୋଗାଯୋଗ କରନ୍ତୁ।';
  }

  @override
  String get assessGetHelpNow => 'ଏବେ ସାହାଯ୍ୟ ନିଅନ୍ତୁ';

  @override
  String get assessRemindToast => 'ଦୁଇ ସପ୍ତାହ ପରେ ଆମେ ଥରେ ମନେ ପକାଇଦେବୁ';

  @override
  String get assessStartAgainTitle => 'ପୁଣି ଆରମ୍ଭ କରିବେ?';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ଆପଣଙ୍କ ସେଭ୍ ହୋଇଥିବା $countଟି ଉତ୍ତର ହଟିଯିବ। ଏହାକୁ ଫେରାଯାଇପାରିବ ନାହିଁ।',
      one: 'ଆପଣଙ୍କ ସେଭ୍ ହୋଇଥିବା ଗୋଟିଏ ଉତ୍ତର ହଟିଯିବ। ଏହାକୁ ଫେରାଯାଇପାରିବ ନାହିଁ।',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => 'ମୋ ଉତ୍ତର ରଖନ୍ତୁ';

  @override
  String assessSharedWith(String name) {
    return '$nameଙ୍କ ସହ ସେୟାର୍ କରାଯାଇଛି';
  }

  @override
  String get assessSharedBody =>
      'ସେ ଏହି ଫଳାଫଳ, ଏହାର ତାରିଖ ଓ ସଂସ୍କରଣ ଦେଖନ୍ତି। ଆପଣଙ୍କ ମୂଳ ଉତ୍ତର ନୁହେଁ।';

  @override
  String get assessStop => 'ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get assessStopSharing => 'ସେୟାର୍ କରିବା ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get assessSharingStopped => 'ସେୟାର୍ କରିବା ବନ୍ଦ ହେଲା';

  @override
  String get assessHowWorkedOut => 'ଏହା କିପରି ହିସାବ କରାଯାଏ';

  @override
  String get assessHowWorkedOutBody =>
      'ପ୍ରତ୍ୟେକ ଉତ୍ତରର ଏକ ସ୍ଥିର ମୂଲ୍ୟ ଅଛି। ଆମେ ପରୀକ୍ଷିତ ସ୍କୋରିଂ ନିୟମ ବ୍ୟବହାର କରି ସେଗୁଡ଼ିକୁ ଯୋଡ଼ୁ, କେବେ ବି AI ନୁହେଁ, ଏବଂ ମୋଟକୁ ତିନୋଟି ପରିସର ମଧ୍ୟରୁ ଗୋଟିଏରେ ରଖୁ। ସମାନ ଉତ୍ତର ସବୁବେଳେ ସମାନ ଫଳାଫଳ ଦିଏ।';

  @override
  String get assessHowCheck => 'ଚେକ୍';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check ($code)';
  }

  @override
  String get assessHowInstrumentVersion => 'ଉପକରଣ ସଂସ୍କରଣ';

  @override
  String get assessHowScoringVersion => 'ସ୍କୋରିଂ ସଂସ୍କରଣ';

  @override
  String get assessHowWordingVersion => 'ଶବ୍ଦାବଳୀ ସଂସ୍କରଣ';

  @override
  String get assessHowYourTotal => 'ଆପଣଙ୍କ ମୋଟ';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score (ସମ୍ଭାବ୍ୟ $minରୁ $max)';
  }

  @override
  String get assessHowYourScore => 'ଆପଣଙ୍କ ସ୍କୋର';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return 'ହାରାହାରି $score (ସମ୍ଭାବ୍ୟ $min ରୁ $max)';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent% (ମୋଟ $score, $max ମଧ୍ୟରୁ)';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return '$max ମଧ୍ୟରୁ $score ଯାଞ୍ଚ ପ୍ରଶ୍ନ ମେଳ ଖାଇଲା';
  }

  @override
  String get assessHowSource => 'ଉତ୍ସ';

  @override
  String get assessHowSkipped => 'ଛାଡ଼ିଦିଆଯାଇଛି';

  @override
  String get assessHowCompleted => 'ସମ୍ପୂର୍ଣ୍ଣ ହେଲା';

  @override
  String get assessHowWorkedOutNote =>
      'କେବଳ ଏକ ମୋଟ ସଂଖ୍ୟାକୁ କେବେ ବି ରୋଗ ନିର୍ଣ୍ଣୟ ବା ଚିକିତ୍ସା ସ୍ଥିର କରିବା ପାଇଁ ବ୍ୟବହାର କରାଯାଏ ନାହିଁ। କେବଳ ଜଣେ ଯୋଗ୍ୟ ବିଶେଷଜ୍ଞ ଠିକ୍ ଭାବେ କଥାବାର୍ତ୍ତା କରି ତାହା କରିପାରିବେ।';

  @override
  String get assessShareTitle => 'ସେୟାର୍ ବା ଡାଉନଲୋଡ୍ କରନ୍ତୁ';

  @override
  String assessShareWith(String name) {
    return '$nameଙ୍କ ସହ ସେୟାର୍ କରନ୍ତୁ';
  }

  @override
  String get assessYourProfessional => 'ଆପଣଙ୍କ ବିଶେଷଜ୍ଞ';

  @override
  String get assessShareBeforeConsultation =>
      'ଆପଣଙ୍କ ପରବର୍ତ୍ତୀ ପରାମର୍ଶ ପୂର୍ବରୁ';

  @override
  String assessShareAgreeSemantic(String name) {
    return 'ମୁଁ ଏହି ଫଳାଫଳ, ଏହାର ତାରିଖ ଓ ସଂସ୍କରଣ $nameଙ୍କ ସହ ସେୟାର୍ କରିବାକୁ ସମ୍ମତି ଦେଉଛି';
  }

  @override
  String assessShareAgree(String name) {
    return 'ମୁଁ ଏହି ଫଳାଫଳ, ଏହାର ତାରିଖ ଓ ସଂସ୍କରଣ $nameଙ୍କ ସହ ସେୟାର୍ କରିବାକୁ ସମ୍ମତି ଦେଉଛି। ମୁଁ ଯେକୌଣସି ସମୟରେ ସେୟାର୍ କରିବା ବନ୍ଦ କରିପାରିବି।';
  }

  @override
  String get assessShareResult => 'ଫଳାଫଳ ସେୟାର୍ କରନ୍ତୁ';

  @override
  String assessShareAlready(String name) {
    return 'ଏହି ଫଳାଫଳ $nameଙ୍କ ସହ ସେୟାର୍ କରାଯାଇଛି।';
  }

  @override
  String get assessDownloadSummary => 'ଏକ ସାରାଂଶ ଡାଉନଲୋଡ୍ କରନ୍ତୁ (PDF)';

  @override
  String get assessSummarySaved => 'ସାରାଂଶ ଆପଣଙ୍କ ଡାଉନଲୋଡ୍‌ରେ ସେଭ୍ ହେଲା';

  @override
  String get assessShareNote =>
      'ଆପଣଙ୍କ ମୂଳ ଉତ୍ତର କେବେ ବି ସେୟାର୍ କରାଯାଏ ନାହିଁ। ସାରାଂଶରେ ଚେକ୍, ତାରିଖ, ସଂସ୍କରଣ ଓ ପରିସର ସହ ସ୍କ୍ରିନିଂ ନୋଟ୍ ରହେ।';

  @override
  String get assessWhyTitle => 'ଆମେ ଏହା କାହିଁକି ପଚାରୁ';

  @override
  String assessWhyTopic(String topic) {
    return 'ଏହି ପ୍ରଶ୍ନ $topic ବିଷୟରେ।';
  }

  @override
  String get assessWhyPrivacy =>
      'ଆପଣ ସେୟାର୍ କରିବାକୁ ନ ଚାହିଁଲେ ଆପଣଙ୍କ ଉତ୍ତର କେବଳ ଆପଣଙ୍କ ପାଖରେ ରହେ। ଆପଣ ଯେକୌଣସି ସମୟରେ ବିରତି ନେଇପାରିବେ।';

  @override
  String get assessGotIt => 'ବୁଝିଗଲି';

  @override
  String get assessLockedTitle => 'ଏହା ଏପର୍ଯ୍ୟନ୍ତ ଆପଣଙ୍କ ପାଇଁ ଉପଲବ୍ଧ ନାହିଁ';

  @override
  String get assessLockedBody =>
      'ନିର୍ଦ୍ଦିଷ୍ଟ ସ୍କ୍ରିନିଂ ଜଣେ ବିଶେଷଜ୍ଞଙ୍କ ସହ ପ୍ରଥମ କଥାବାର୍ତ୍ତା ପରେ ଖୋଲେ, ଯାହାଫଳରେ କେହି ଜଣେ ଆପଣଙ୍କ ସହ ଫଳାଫଳଟି ଦେଖିପାରିବେ।';

  @override
  String get assessBackToAssessments => 'ମୂଲ୍ୟାଙ୍କନକୁ ଫେରନ୍ତୁ';

  @override
  String get assessNotFoundTitle => 'ଆମେ ଏହି ଚେକ୍ ଖୋଜିପାଇଲୁ ନାହିଁ';

  @override
  String get assessNotFoundBody =>
      'ଏହାର ନାମ ବଦଳିଯାଇଥାଇପାରେ ବା ଏହା ବନ୍ଦ ହୋଇଯାଇଥାଇପାରେ। ଆପଣଙ୍କ ସେଭ୍ ହୋଇଥିବା ଉତ୍ତର ଓ ଫଳାଫଳ ସୁରକ୍ଷିତ।';

  @override
  String get assessFirstResult => 'ଏହି ଚେକ୍‌ରେ ଆପଣଙ୍କ ପ୍ରଥମ ଫଳାଫଳ।';

  @override
  String assessLastTime(String date, String band) {
    return 'ଗତ ଥର, $date: $band।';
  }

  @override
  String get assessHistoryLink => 'ଇତିହାସ';

  @override
  String get assessConsentScreening =>
      'ମୁଁ ବୁଝୁଛି ଯେ ଏହା ଏକ ସ୍କ୍ରିନିଂ, ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ';

  @override
  String get assessConsentRequired => 'ଜାରି ରଖିବା ପାଇଁ ଆବଶ୍ୟକ';

  @override
  String get assessConsentProcess =>
      'ମୋ ଫଳାଫଳ ଦେଖାଇବା ପାଇଁ ମୋ ଉତ୍ତର ପ୍ରକ୍ରିୟା କରନ୍ତୁ';

  @override
  String assessConsentShare(String name) {
    return 'ଏହି ଫଳାଫଳ $nameଙ୍କ ସହ ସେୟାର୍ କରନ୍ତୁ';
  }

  @override
  String get assessConsentShareDetail =>
      'ଇଚ୍ଛାଧୀନ · ଆପଣଙ୍କ ପରବର୍ତ୍ତୀ ପରାମର୍ଶ ପୂର୍ବରୁ';

  @override
  String get assessScreeningEyebrow => 'ସ୍କ୍ରିନିଂ';

  @override
  String assessAboutMinutes(int minutes) {
    return 'ପ୍ରାୟ $minutes ମିନିଟ୍';
  }

  @override
  String get assessSkipAnyQuestion => 'ଯେକୌଣସି ପ୍ରଶ୍ନ ଛାଡ଼ିପାରିବେ';

  @override
  String get assessBoundaryNote =>
      'ସ୍କ୍ରିନିଂ ଫଳାଫଳ ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ। କେବଳ ଜଣେ ଯୋଗ୍ୟ ବିଶେଷଜ୍ଞ ରୋଗ ନିର୍ଣ୍ଣୟ କରିପାରିବେ ବା ଚିକିତ୍ସା ପରାମର୍ଶ ଦେଇପାରିବେ।';

  @override
  String get assessExpectPrivate =>
      'କେବଳ ଆପଣଙ୍କ ପାଇଁ। ଆପଣ ଫଳାଫଳ ସେୟାର୍ କରିବାକୁ ନ ଚାହିଁଲେ କେହି ଆପଣଙ୍କ ଉତ୍ତର ଦେଖନ୍ତି ନାହିଁ।';

  @override
  String get assessExpectPause =>
      'ଯେକୌଣସି ସମୟରେ ବିରତି ନିଅନ୍ତୁ। ଉତ୍ତର 7 ଦିନ ପାଇଁ ସେଭ୍ ରହେ, ଯେକୌଣସି ଡିଭାଇସ୍‌ରେ।';

  @override
  String get assessExpectOnScreen =>
      'ଆପଣଙ୍କ ଫଳାଫଳ ସ୍କ୍ରିନ୍‌ରେ ଦେଖାଯାଏ, କେବେ ବି ନୋଟିଫିକେସନ୍‌ରେ ନୁହେଁ।';

  @override
  String get assessBeforeYouStart => 'ଆରମ୍ଭ କରିବା ପୂର୍ବରୁ';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title। $detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return 'ପ୍ରଶ୍ନଗୁଡ଼ିକ $codeରୁ ନିଆଯାଇଛି, ଲାଇସେନ୍ସ ଅଧୀନରେ ବ୍ୟବହୃତ ଏବଂ ଆମ କ୍ଲିନିକାଲ୍ ଟିମ୍ ଦ୍ୱାରା ସମୀକ୍ଷିତ।';
  }

  @override
  String get assessSourceOwn =>
      'ପ୍ରଶ୍ନଗୁଡ଼ିକ Mettafy କ୍ଲିନିକାଲ୍ ଟିମ୍ ସରଳ ଭାଷାରେ ଲେଖିଛନ୍ତି।';

  @override
  String get assessStartCheck => 'ଚେକ୍ ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get assessTickToContinue =>
      'ଜାରି ରଖିବା ପାଇଁ ପ୍ରଥମ ଦୁଇଟି ବାକ୍ସରେ ଟିକ୍ କରନ୍ତୁ।';

  @override
  String get assessHistoryNote =>
      'ଫଳାଫଳକୁ କେବଳ ସେହି ଚେକ୍‌ର ଆପଣଙ୍କ ନିଜ ପୂର୍ବ ଫଳାଫଳ ସହ ତୁଳନା କରାଯାଏ। ଆପଣ ଯେକୌଣସିକୁ ଡିଲିଟ୍ କରିପାରିବେ।';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · ସଂସ୍କରଣ $version';
  }

  @override
  String get assessDeleteTitle => 'ଏହି ଫଳାଫଳ ଡିଲିଟ୍ କରିବେ?';

  @override
  String assessDeleteBody(String check, String date) {
    return '$dateର ଆପଣଙ୍କ $check ଆପଣଙ୍କ ଇତିହାସରୁ ଏବଂ ଆପଣ ସେୟାର୍ କରିଥିବା ସବୁଠାରୁ ହଟିଯିବ। ଏହାକୁ ଫେରାଯାଇପାରିବ ନାହିଁ।';
  }

  @override
  String get assessKeepIt => 'ରଖନ୍ତୁ';

  @override
  String get assessDelete => 'ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get assessResultDeleted => 'ଫଳାଫଳ ଡିଲିଟ୍ ହେଲା';

  @override
  String get assessFilterAll => 'ସବୁ';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge। ଡିଲିଟ୍ କରିବା ପାଇଁ ଦବାଇ ଧରନ୍ତୁ।';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return '$dateର $check ଡିଲିଟ୍ କରନ୍ତୁ';
  }

  @override
  String get assessNoResultsTitle => 'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ଫଳାଫଳ ନାହିଁ';

  @override
  String get assessNoResultsBody =>
      'ଆପଣଙ୍କ ପ୍ରଥମ ଚେକ୍ ପରେ, ଫଳାଫଳ ଏଠାରେ ଦେଖାଯିବ, ଯାହାଫଳରେ ସମୟ ସହ ପରିସ୍ଥିତି କିପରି ବଦଳୁଛି ଆପଣ ଦେଖିପାରିବେ।';

  @override
  String get assessTakeWellbeingCheck => 'ସୁସ୍ଥତା ଚେକ୍ କରନ୍ତୁ';

  @override
  String assessNoResultYetBody(String check) {
    return 'ଆପଣଙ୍କ ପ୍ରଥମ $check ପରେ, ଫଳାଫଳ ଏଠାରେ ଦେଖାଯିବ, ଯାହାଫଳରେ ସମୟ ସହ ପରିସ୍ଥିତି କିପରି ବଦଳୁଛି ଆପଣ ଦେଖିପାରିବେ।';
  }

  @override
  String assessTakeCheck(String check) {
    return '$check କରନ୍ତୁ';
  }

  @override
  String get assessNewerInProgress => 'ଏକ ନୂଆ ଚେକ୍ ଚାଲୁଅଛି';

  @override
  String assessQuestionOf(int number, int total) {
    return '$totalଟିରୁ ପ୍ରଶ୍ନ $number';
  }

  @override
  String get assessPause => 'ବିରତି';

  @override
  String assessQuestionAbout(String topic) {
    return 'ବିଷୟ: $topic';
  }

  @override
  String get assessAnswerGroup => 'ଉତ୍ତର';

  @override
  String get assessSkipQuestion => 'ଏହି ପ୍ରଶ୍ନ ଛାଡ଼ନ୍ତୁ';

  @override
  String get assessWhyAsked => 'ମୋତେ ଏହା କାହିଁକି ପଚରାଯାଉଛି?';

  @override
  String get assessPreviousQuestion => 'ପୂର୍ବ ପ୍ରଶ୍ନ';

  @override
  String get assessPauseTitle => 'ଏଠାରେ ବିରତି ନେବେ?';

  @override
  String get assessPauseNothingSaved =>
      'ଏପର୍ଯ୍ୟନ୍ତ କିଛି ସେଭ୍ ହୋଇନାହିଁ। ଆପଣ ଯେତେବେଳେ ଚାହିଁବେ ଆରମ୍ଭ କରିପାରିବେ।';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ଆପଣଙ୍କ $countଟି ଉତ୍ତର 7 ଦିନ ପାଇଁ ସେଭ୍ ରହିବ। ଯେକୌଣସି ଡିଭାଇସ୍‌ରେ ପ୍ରଶ୍ନ $questionରୁ ଜାରି ରଖିପାରିବେ।',
      one:
          'ଆପଣଙ୍କ ଗୋଟିଏ ଉତ୍ତର 7 ଦିନ ପାଇଁ ସେଭ୍ ରହିବ। ଯେକୌଣସି ଡିଭାଇସ୍‌ରେ ପ୍ରଶ୍ନ $questionରୁ ଜାରି ରଖିପାରିବେ।',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => 'ଜାରି ରଖନ୍ତୁ';

  @override
  String get assessLeave => 'ବାହାରନ୍ତୁ';

  @override
  String get assessSaveAndExit => 'ସେଭ୍ କରି ବାହାରନ୍ତୁ';

  @override
  String get assessDiscardAnswers => 'ମୋ ଉତ୍ତର ହଟାନ୍ତୁ';

  @override
  String get assessExpiredTitle => 'ଗୋପନୀୟତା ପାଇଁ ସାଇନ୍ ଆଉଟ୍ କରାଗଲା';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ଆପଣ କିଛି ସମୟ ଦୂରରେ ଥିଲେ। ଆପଣଙ୍କ $countଟି ଉତ୍ତର ସେଭ୍ ଅଛି, ଏବଂ ଆପଣ ସିଧା ପ୍ରଶ୍ନ $questionକୁ ଫେରିବେ।',
      one:
          'ଆପଣ କିଛି ସମୟ ଦୂରରେ ଥିଲେ। ଆପଣଙ୍କ ଗୋଟିଏ ଉତ୍ତର ସେଭ୍ ଅଛି, ଏବଂ ଆପଣ ସିଧା ପ୍ରଶ୍ନ $questionକୁ ଫେରିବେ।',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => 'ପୁଣି ଲଗ୍ ଇନ୍ କରନ୍ତୁ';

  @override
  String get assessNotNow => 'ଏବେ ନୁହେଁ';

  @override
  String get assessSafetyTitle => 'ଆମକୁ କହିଥିବାରୁ ଧନ୍ୟବାଦ';

  @override
  String get assessSafetyBody =>
      'ଆପଣଙ୍କ ଗୋଟିଏ ଉତ୍ତର କହୁଛି ଯେ ଆପଣଙ୍କ ମନରେ ଏଠାରେ ନ ରହିବା, ବା ନିଜକୁ କ୍ଷତି କରିବାର ଚିନ୍ତା ଆସିଛି। ଏହା ବହୁତ ବଡ଼ ବୋଝ, ଏବଂ ଆପଣଙ୍କୁ ଏହାକୁ ଏକୁଟିଆ ବୋହିବାକୁ ପଡ଼ିବ ନାହିଁ। କାହା ସହ କଥା ହେବା ସାହାଯ୍ୟ କରିପାରେ, ଠିକ୍ ଏବେ।';

  @override
  String get assessSafetyTalkNow => 'ଏବେ କାହା ସହ କଥା ହୁଅନ୍ତୁ';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return 'ମାଗଣା ଓ ଗୋପନୀୟ · $crisisLine';
  }

  @override
  String get assessSafetyBookPro => 'ଜଣେ ବିଶେଷଜ୍ଞ ବୁକ୍ କରନ୍ତୁ';

  @override
  String get assessSafetyDanger =>
      'ଯଦି ଆପଣ ତୁରନ୍ତ ବିପଦରେ ଅଛନ୍ତି, ସ୍ଥାନୀୟ ଜରୁରୀକାଳୀନ ସେବା (112) ସହ ଯୋଗାଯୋଗ କରନ୍ତୁ।';

  @override
  String get assessSafetyPrivacy =>
      'ଆପଣଙ୍କ ଉତ୍ତର ଏହି ଚେକ୍ ସହ ରହେ, ଯାହାଫଳରେ ଆପଣଙ୍କ ଫଳାଫଳ ଠିକ୍ ପରବର୍ତ୍ତୀ ପଦକ୍ଷେପ ପରାମର୍ଶ ଦେଇପାରିବ। ଆପଣ ନ ଚାହିଁଲେ ଏହା ସେୟାର୍ କରାଯାଏ ନାହିଁ।';

  @override
  String get assessSafetyGetSupport => 'ଏବେ ସହାୟତା ନିଅନ୍ତୁ';

  @override
  String get assessSafetyContinue => 'ଚେକ୍ ଜାରି ରଖନ୍ତୁ';

  @override
  String get assessProcessingLabel => 'ଆପଣଙ୍କ ଫଳାଫଳ ହିସାବ କରାଯାଉଛି';

  @override
  String get assessProcessingOfflineTitle => 'ଆପଣଙ୍କ ଉତ୍ତର ସେଭ୍ ହୋଇଛି';

  @override
  String get assessProcessingTitle => 'ଆପଣଙ୍କ ଉତ୍ତର ଦେଖାଯାଉଛି';

  @override
  String get assessProcessingOfflineBody =>
      'ଆପଣ ଅଫଲାଇନ୍ ଅଛନ୍ତି। ଆପଣ ପୁଣି ଅନଲାଇନ୍ ହେବା ମାତ୍ରେ ଆମେ ଆପଣଙ୍କ ଫଳାଫଳ ହିସାବ କରିବୁ। ଏହା ଏଠାରେ ଦେଖାଯିବ, କେବେ ବି ନୋଟିଫିକେସନ୍‌ରେ ନୁହେଁ।';

  @override
  String get assessProcessingBody =>
      'କିଛି ସେକେଣ୍ଡ। ଆପଣଙ୍କ ଫଳାଫଳ ଏଠାରେ ଦେଖାଯିବ, କେବେ ବି ନୋଟିଫିକେସନ୍‌ରେ ନୁହେଁ।';

  @override
  String get assessTryAgain => 'ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ';

  @override
  String get assessShowResult => 'ଫଳାଫଳ ଦେଖାନ୍ତୁ';

  @override
  String get assessPreviewTitle => 'ମୂଲ୍ୟାଙ୍କନ ସ୍ଥିତିର ପ୍ରିଭ୍ୟୁ';

  @override
  String get assessPreviewTypical => 'ଫଳାଫଳ · ସାଧାରଣ ପରିସର';

  @override
  String get assessPreviewMild => 'ଫଳାଫଳ · କିଛିଟା ଅଧିକ';

  @override
  String get assessPreviewElevated => 'ଫଳାଫଳ · ଅଧିକ';

  @override
  String get assessPreviewIncomplete => 'ଫଳାଫଳ · ଅସମ୍ପୂର୍ଣ୍ଣ';

  @override
  String get assessPreviewReview => 'ଫଳାଫଳ · ବିଶେଷଜ୍ଞ ସମୀକ୍ଷା';

  @override
  String get assessPreviewSafety => 'ପ୍ରଶ୍ନ · ସୁରକ୍ଷା ପ୍ରତିକ୍ରିୟା';

  @override
  String get assessPreviewSafetyDetail => 'ସହାୟକ ମଧ୍ୟବର୍ତ୍ତୀ ସ୍କ୍ରିନ୍';

  @override
  String get assessPreviewExpired => 'ପ୍ରଶ୍ନ · ସେସନ୍ ସମାପ୍ତ';

  @override
  String get assessPreviewProcessing => 'ପ୍ରକ୍ରିୟା ଚାଲିଛି';

  @override
  String get assessPreviewLocked => 'ନିର୍ଦ୍ଦିଷ୍ଟ ସ୍କ୍ରିନିଂ · ଲକ୍';

  @override
  String get assessPreviewLockedDetail => 'ଅନୁମତି ନାହିଁ';

  @override
  String get assessCentreIntro =>
      'ଛୋଟ ସ୍କ୍ରିନିଂ ଯାହା ଦେଖାଏ ଆଜି ଆପଣ କେଉଁଠି ଅଛନ୍ତି। ଏଗୁଡ଼ିକ କେବେ ବି ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ।';

  @override
  String get assessByArea => 'କ୍ଷେତ୍ର ଅନୁସାରେ';

  @override
  String get assessTitle => 'ମୂଲ୍ୟାଙ୍କନ';

  @override
  String get assessHistoryTitle => 'ମୂଲ୍ୟାଙ୍କନ ଇତିହାସ';

  @override
  String assessSavedToast(int question) {
    return 'ସେଭ୍ ହେଲା। ଯେକୌଣସି ସମୟରେ ପ୍ରଶ୍ନ $questionରୁ ଜାରି ରଖନ୍ତୁ।';
  }

  @override
  String get assessLeaveTitle => 'ସେଭ୍ ନ କରି ବାହାରିବେ?';

  @override
  String get assessLeaveBody =>
      'ଏହି ଚେକ୍‌ର ଆପଣଙ୍କ ଉତ୍ତର ହଟିଯିବ। ଏହାକୁ ଫେରାଯାଇପାରିବ ନାହିଁ।';

  @override
  String get assessDiscardAndLeave => 'ହଟାଇ ବାହାରନ୍ତୁ';

  @override
  String assessSignedInToast(int question) {
    return 'ସାଇନ୍ ଇନ୍ ହେଲା। ଆପଣ ପ୍ରଶ୍ନ $questionକୁ ଫେରିଆସିଛନ୍ତି।';
  }

  @override
  String get assessSeeMyResult => 'ମୋ ଫଳାଫଳ ଦେଖନ୍ତୁ';

  @override
  String get assessNext => 'ପରବର୍ତ୍ତୀ';

  @override
  String get assessByAreaHeader => 'କ୍ଷେତ୍ର ଅନୁସାରେ';

  @override
  String get assessAssessments => 'ମୂଲ୍ୟାଙ୍କନ';

  @override
  String get assessLatestResults => 'ସଦ୍ୟତମ ଫଳାଫଳ';

  @override
  String get assessSeeAll => 'ସବୁ ଦେଖନ୍ତୁ';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge';
  }

  @override
  String get assessBoundaryTitle => 'ସ୍କ୍ରିନିଂ, ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ';

  @override
  String get assessBoundaryScoring =>
      'ଫଳାଫଳ ସ୍ଥିର, ପରୀକ୍ଷିତ ସ୍କୋରିଂ ନିୟମରେ ହିସାବ କରାଯାଏ, କେବେ ବି AI ଦ୍ୱାରା ନୁହେଁ, ଏବଂ କେବଳ ଆପଣଙ୍କ ନିଜ ପୂର୍ବ ଫଳାଫଳ ସହ ତୁଳନା କରାଯାଏ।';

  @override
  String get assessFocusedScreenings => 'ନିର୍ଦ୍ଦିଷ୍ଟ ସ୍କ୍ରିନିଂ';

  @override
  String get assessAfterFirstConversation => 'ପ୍ରଥମ କଥାବାର୍ତ୍ତା ପରେ';

  @override
  String get assessTakeItAgain => 'ପୁଣି କରନ୍ତୁ';

  @override
  String get assessHistoryVersionsNote =>
      'ଏକ ସ୍କ୍ରିନିଂ ଫଳାଫଳ, ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ। ସଂସ୍କରଣ ଦେଖାଏ କେଉଁ ଅନୁମୋଦିତ ଶବ୍ଦାବଳୀ ଓ ସ୍କୋରିଂ ବ୍ୟବହାର ହୋଇଥିଲା।';

  @override
  String get assessResultCrumb => 'ଫଳାଫଳ';

  @override
  String assessResultEyebrow(String date) {
    return 'ସ୍କ୍ରିନିଂ ଫଳାଫଳ · $date';
  }

  @override
  String get assessResultFooter =>
      'Mettafy ସୁସ୍ଥତାରେ ସହାୟତା କରେ। ଏହା ରୋଗ ନିର୍ଣ୍ଣୟ କରେ ନାହିଁ।';

  @override
  String get assessMeansTitle => 'ଏହାର ଅର୍ଥ କ\'ଣ';

  @override
  String get assessMeans1 =>
      'ଏହି ଚେକ୍ କରୁଥିବା ଅଧିକାଂଶ ଲୋକଙ୍କ ତୁଳନାରେ ଆପଣଙ୍କ ଉତ୍ତର କେଉଁଠି ଅଛି।';

  @override
  String assessMeans2(String when) {
    return '$whenରେ ପରିସ୍ଥିତି କିପରି ଥିଲା।';
  }

  @override
  String get assessMeans3 =>
      'କ\'ଣ ସାହାଯ୍ୟ କରିପାରେ ତାହା ବାଛିବା ପାଇଁ ଏକ ଆରମ୍ଭ ବିନ୍ଦୁ।';

  @override
  String get assessNotMeansTitle => 'ଏହାର ଅର୍ଥ କ\'ଣ ନୁହେଁ';

  @override
  String get assessNotMeans1 =>
      'ଏହା ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ। କେବଳ ଜଣେ ଯୋଗ୍ୟ ବିଶେଷଜ୍ଞ ରୋଗ ନିର୍ଣ୍ଣୟ କରିପାରିବେ।';

  @override
  String get assessNotMeans2 =>
      'ଆପଣ କାହିଁକି ଏପରି ଅନୁଭବ କରୁଛନ୍ତି, ଏହା କହିପାରେ ନାହିଁ।';

  @override
  String get assessNotMeans3 =>
      'ଏହା ସ୍ଥାୟୀ ନୁହେଁ। ଫଳାଫଳ ପ୍ରାୟତଃ ବଦଳେ, ଏବଂ ଆପଣ ଏହାକୁ ପୁଣି କରିପାରିବେ।';

  @override
  String get assessShareCardBody =>
      'ଯାହାଫଳରେ ଆପଣଙ୍କୁ ପ୍ରଥମରୁ ବୁଝାଇବାକୁ ପଡ଼ିବ ନାହିଁ। କେବଳ ଆପଣଙ୍କ ସମ୍ମତିରେ, ଏବଂ ଆପଣ ଯେକୌଣସି ସମୟରେ ବନ୍ଦ କରିପାରିବେ।';

  @override
  String assessChangeBetter(String date) {
    return '$date ତୁଳନାରେ ଭଲ: ଏହି ପରିବର୍ତ୍ତନ ଗୁରୁତ୍ୱପୂର୍ଣ୍ଣ ହେବା ଭଳି ବଡ଼।';
  }

  @override
  String assessChangeWorse(String date) {
    return '$date ତୁଳନାରେ କଷ୍ଟକର: ଏହି ପରିବର୍ତ୍ତନ ଗୁରୁତ୍ୱପୂର୍ଣ୍ଣ ହେବା ଭଳି ବଡ଼।';
  }

  @override
  String assessChangeSame(String date) {
    return '$date ଭଳି ପ୍ରାୟ ସମାନ। ଛୋଟ ଉଠାପକା ସ୍ୱାଭାବିକ।';
  }

  @override
  String assessRecheckOn(String date) {
    return 'ପୁଣି ଯାଞ୍ଚ କରିବାର ଭଲ ସମୟ: $date।';
  }

  @override
  String get assessSuggestStart =>
      'ପରାମର୍ଶ ଦିଆଗଲା କାରଣ କେଉଁଠୁ ଆରମ୍ଭ କରିବେ ଜାଣିବାର ଏହା ସବୁଠୁ ଶୀଘ୍ର ଉପାୟ।';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return 'ପରାମର୍ଶ ଦିଆଗଲା କାରଣ $date ର ଆପଣଙ୍କ ସୁସ୍ଥତା ଯାଞ୍ଚରେ $area ସ୍ପଷ୍ଟ ଭାବେ ଦେଖାଗଲା।';
  }

  @override
  String assessSuggestRecheck(String date) {
    return 'ପରାମର୍ଶ ଦିଆଗଲା କାରଣ $date ର ଯାଞ୍ଚ ପରେ ପରିସ୍ଥିତି କିପରି ବଦଳିଛି ଦେଖିବାର ସମୟ ହୋଇଛି।';
  }

  @override
  String get assessInsDailyLifeTopic =>
      'ଏହି ସମସ୍ୟାଗୁଡ଼ିକ କାମ, ଘର ଜୀବନ କିମ୍ବା ଅନ୍ୟମାନଙ୍କ ସହ ମିଶିବାକୁ କେତେ କଷ୍ଟକର କରିଛି';

  @override
  String get assessHowDailyLife => 'ଦୈନନ୍ଦିନ ଜୀବନ ଉପରେ ପ୍ରଭାବ';

  @override
  String get assessTrendTitle => 'ସମୟ ସହ ଆପଣଙ୍କ ଫଳାଫଳ';

  @override
  String get assessTrendHigherBetter => 'ଅଧିକ ହେବା ଭଲ।';

  @override
  String get assessTrendHigherHarder => 'ଅଧିକ ଅର୍ଥ ସମୟ କଷ୍ଟକର ଥିଲା।';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return '$from ରୁ $to ପର୍ଯ୍ୟନ୍ତ $countଟି ଫଳାଫଳ। ସର୍ବଶେଷ: $value।';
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
  String get billPayOnWeb => 'ଏବେ ପାଇଁ ୱେବରେ ପେମେଣ୍ଟ କରନ୍ତୁ।';

  @override
  String get billCheckoutLoadFailed =>
      'Razorpay ର ଚେକଆଉଟ୍ ଲୋଡ୍ ହୋଇପାରିଲା ନାହିଁ। ଆପଣଙ୍କ କନେକ୍ସନ୍ ଯାଞ୍ଚ କରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get billCrisisAlwaysFree => 'ସଙ୍କଟ ସାହାଯ୍ୟ ସବୁବେଳେ ମାଗଣା।';

  @override
  String get billFewerThan20 => '20 ରୁ କମ୍';

  @override
  String get billDemoPaymentLabel => 'ଡେମୋ ପେମେଣ୍ଟ — କୌଣସି ଟଙ୍କା କଟିବ ନାହିଁ';

  @override
  String billDemoBody(String amount) {
    return 'ପେମେଣ୍ଟ ଡେମୋ ମୋଡ୍‌ରେ ଅଛି, ତେଣୁ କିଛି ଚାର୍ଜ ହେବ ନାହିଁ। $amount ର ଏହି ପେମେଣ୍ଟ କିପରି ଶେଷ ହେବ ବାଛନ୍ତୁ।';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return 'ପେମେଣ୍ଟ ଡେମୋ ମୋଡ୍‌ରେ ଅଛି, ତେଣୁ କିଛି ଚାର୍ଜ ହେବ ନାହିଁ। $description ପାଇଁ $amount ର ଏହି ପେମେଣ୍ଟ କିପରି ଶେଷ ହେବ ବାଛନ୍ତୁ।';
  }

  @override
  String get billDemoSucceeds => 'ପେମେଣ୍ଟ ସଫଳ ହୁଏ';

  @override
  String get billDemoPending => 'ପେମେଣ୍ଟ ଏବେ ବି ନିଶ୍ଚିତ ହେଉଛି';

  @override
  String get billDemoFails => 'ପେମେଣ୍ଟ ବିଫଳ ହୁଏ';

  @override
  String get billWelcomePro => 'Mettafy Pro କୁ ସ୍ୱାଗତ। ଧନ୍ୟବାଦ।';

  @override
  String get billPendingTitle => 'ପେମେଣ୍ଟ ନିଶ୍ଚିତ ହେଉଛି';

  @override
  String get billPendingBody =>
      'ଏଥିରେ ଏକ ମିନିଟ୍ ପର୍ଯ୍ୟନ୍ତ ଲାଗିପାରେ। ପେମେଣ୍ଟ ନିଶ୍ଚିତ ହେବା ମାତ୍ରେ ଆପଣଙ୍କ ପ୍ଲାନ୍ ଆରମ୍ଭ ହେବ। ଯଦି ଆପଣଙ୍କ ଆକାଉଣ୍ଟରୁ ଟଙ୍କା କଟିଛି ଏବଂ ଏକ ଘଣ୍ଟା ଭିତରେ କିଛି ବଦଳେ ନାହିଁ, ତାହା ଆପେଆପେ ଫେରସ୍ତ ହୋଇଯିବ।';

  @override
  String get billLater => 'ପରେ';

  @override
  String get billCheckAgain => 'ପୁଣି ଯାଞ୍ଚ କରନ୍ତୁ';

  @override
  String get billPaymentFailed =>
      'ପେମେଣ୍ଟ ହୋଇପାରିଲା ନାହିଁ। ଆପଣଙ୍କଠାରୁ କିଛି ଚାର୍ଜ କରାଯାଇନାହିଁ।';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle =>
      'ଦୀର୍ଘକାଳୀନ ଅନ୍ତର୍ଦୃଷ୍ଟି Mettafy Pro ସହିତ ମିଳେ';

  @override
  String get billUpgradeBody =>
      '3-ମାସର ଦୃଶ୍ୟ ଏବଂ ତ୍ରୈମାସିକ ରିପୋର୍ଟ Mettafy Pro ସହିତ ମିଳେ। ସପ୍ତାହ ଏବଂ ମାସ ମାଗଣା ରହେ।';

  @override
  String get billUpgradeBack => 'ଗତ ମାସ ଦେଖାନ୍ତୁ';

  @override
  String get billSeeMettafyPro => 'Mettafy Pro ଦେଖନ୍ତୁ';

  @override
  String billSaveWithPro(String amount) {
    return 'Pro ସହିତ $amount ବଞ୍ଚାନ୍ତୁ';
  }

  @override
  String billPlanCardPro(int pct) {
    return 'ପ୍ରତ୍ୟେକ ପରାମର୍ଶରେ $pct% ଛାଡ଼';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return 'ପ୍ରତ୍ୟେକ ପରାମର୍ଶରେ $pct% ଛାଡ଼ · $date ପର୍ଯ୍ୟନ୍ତ ପେମେଣ୍ଟ ହୋଇଛି';
  }

  @override
  String get billGetMettafyPro => 'Mettafy Pro ନିଅନ୍ତୁ';

  @override
  String billPlanCardFree(int pct) {
    return 'ପରାମର୍ଶରେ $pct% ଛାଡ଼ ଏବଂ 3-ମାସର ଅନ୍ତର୍ଦୃଷ୍ଟି';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return 'ପରାମର୍ଶରେ $pct% ଛାଡ଼ ଏବଂ 3-ମାସର ଅନ୍ତର୍ଦୃଷ୍ଟି · $price/ମାସ ଠାରୁ';
  }

  @override
  String billConsultNote(int pct) {
    return 'Pro ସଦସ୍ୟମାନେ ପ୍ରତ୍ୟେକ ପରାମର୍ଶରେ $pct% ବଞ୍ଚାନ୍ତି।';
  }

  @override
  String get billSeePro => 'Pro ଦେଖନ୍ତୁ';

  @override
  String billSavingsNote(String amount) {
    return 'Pro ସହିତ ଆପଣ ଏହି ବର୍ଷ ଆପଣଙ୍କ ପରାମର୍ଶରେ $amount ବଞ୍ଚାଇଥାନ୍ତେ।';
  }

  @override
  String get billOfferOptedOut =>
      'ଆମେ ଆଉ ଅଫର୍ ଦେଖାଇବୁ ନାହିଁ। Pro ସବୁବେଳେ ସେଟିଂସ୍ → ସବସ୍କ୍ରିପସନ୍‌ରେ ଅଛି।';

  @override
  String billOfferTitle(int pct) {
    return 'ପ୍ରତ୍ୟେକ ପରାମର୍ଶରେ $pct% ବଞ୍ଚାନ୍ତୁ';
  }

  @override
  String billOfferBody(int pct) {
    return 'Mettafy Pro ପ୍ରତ୍ୟେକ ବୁକିଂରେ $pct% ଛାଡ଼ ଦିଏ ଏବଂ 3-ମାସର ଅନ୍ତର୍ଦୃଷ୍ଟି ଖୋଲେ। ଆପଣଙ୍କ ବିଶେଷଜ୍ଞ ତଥାପି ତାଙ୍କ ପୂରା ଫି ପାଆନ୍ତି।';
  }

  @override
  String get billMonthly => 'ମାସିକ';

  @override
  String get billAnnual => 'ବାର୍ଷିକ';

  @override
  String billPriceMonth(String price) {
    return 'ମାସକୁ $price';
  }

  @override
  String billPriceYear(String price) {
    return 'ବର୍ଷକୁ $price';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return 'ବର୍ଷକୁ $price · $monthly/ମାସ';
  }

  @override
  String billSavePercent(int pct) {
    return '$pct% ବଞ୍ଚାନ୍ତୁ';
  }

  @override
  String get billGetPro => 'Pro ନିଅନ୍ତୁ';

  @override
  String get billNotNow => 'ଏବେ ନୁହେଁ';

  @override
  String get billDontShowOffers => 'ଅଫର୍ ଦେଖାନ୍ତୁ ନାହିଁ';

  @override
  String get billCrisisFreeAnyPlan =>
      'ଯେକୌଣସି ପ୍ଲାନ୍‌ରେ ସଙ୍କଟ ସାହାଯ୍ୟ ସବୁବେଳେ ମାଗଣା।';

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
  String get capQuestionToday => 'ଆଜି ଆପଣଙ୍କ ଦିନ କେମିତି ଗଲା?';

  @override
  String get capQuestionLookingForward => 'ଆପଣ ଅପେକ୍ଷା କରିଥିବା ଗୋଟିଏ କଥା କ’ଣ?';

  @override
  String get capVoiceCheckInTitle => 'ଭଏସ୍ ଚେକ୍-ଇନ୍';

  @override
  String get capVideoConfirmTitle => 'ଭିଡିଓ ମଧ୍ୟ ରେକର୍ଡ କରିବେ?';

  @override
  String get capVideoConfirmBody =>
      'ଭିଡିଓ କେବଳ ଏହି ସେସନ୍ ପାଇଁ ବ୍ୟବହାର ହୁଏ ଏବଂ ଭାବନା ପାଇଁ କେବେ ବିଶ୍ଳେଷଣ କରାଯାଏ ନାହିଁ। ଆପଣ ରେକର୍ଡିଂ ରଖିବାକୁ ବାଛି ନଥିଲେ, ପ୍ରୋସେସ୍ ହେବା ପରେ ଏହା ଡିଲିଟ୍ ହୋଇଯାଏ। ଆପଣ ଯେକୌଣସି ସମୟରେ କ୍ୟାମେରା ବନ୍ଦ କରିପାରିବେ।';

  @override
  String get capVideoConfirmTurnOn => 'ଭିଡିଓ ଚାଲୁ କରନ୍ତୁ';

  @override
  String get capNotNow => 'ଏବେ ନୁହେଁ';

  @override
  String get capMicrophone => 'ମାଇକ୍ରୋଫୋନ୍';

  @override
  String get capMicrophoneHint => 'କିଛି ଶବ୍ଦ କୁହନ୍ତୁ';

  @override
  String get capMicGood => 'ଆମେ ଆପଣଙ୍କୁ ଶୁଣିପାରୁଛୁ';

  @override
  String get capMicCheck => 'ବହୁତ ଧୀର';

  @override
  String get capCamera => 'କ୍ୟାମେରା';

  @override
  String get capCameraHint => 'ଏହି ଚେକ୍-ଇନ୍ ପାଇଁ ଇଚ୍ଛାଧୀନ';

  @override
  String get capCameraGood => 'କାମ କରୁଛି';

  @override
  String get capCameraCheck => 'ମିଳିଲା ନାହିଁ';

  @override
  String get capQualityChecks => 'ଗୁଣବତ୍ତା ଯାଞ୍ଚ';

  @override
  String get capCheckAgain => 'ପୁଣି ଯାଞ୍ଚ କରନ୍ତୁ';

  @override
  String get capQualityNote =>
      'ଶାନ୍ତ କୋଠରି ଏବଂ ସ୍ଥିର ଆଲୋକ ସାହାଯ୍ୟ କରେ। ଏହି ଯାଞ୍ଚ ସମୟରେ କିଛି ରେକର୍ଡ ହୁଏ ନାହିଁ, ଏବଂ ଏଥିରୁ କୌଣସିଟି ଆପଣଙ୍କୁ ଆଗକୁ ବଢ଼ିବାରୁ ରୋକିବ ନାହିଁ।';

  @override
  String get capStartWithVoice => 'ଭଏସ୍ ସହ ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get capUseVideo => 'ଭିଡିଓ ମଧ୍ୟ ବ୍ୟବହାର କରନ୍ତୁ';

  @override
  String get capStepDeviceCheck => 'ଡିଭାଇସ୍ ଯାଞ୍ଚ';

  @override
  String get capDeviceCheckTitle =>
      'ଆସନ୍ତୁ ଆପଣଙ୍କ ମାଇକ୍ରୋଫୋନ୍ ଓ କ୍ୟାମେରା ଯାଞ୍ଚ କରିବା';

  @override
  String get capDiscardTitle => 'ବନ୍ଦ କରି ବାତିଲ୍ କରିବେ?';

  @override
  String get capDiscardBody =>
      'ଏହି ଚେକ୍-ଇନ୍‌ରୁ କିଛି ରଖାଯିବ ନାହିଁ। ଆପଣ ଯେବେ ଚାହିଁବେ ପୁଣି ଚେଷ୍ଟା କରିପାରିବେ, କିମ୍ବା ଏକ ପ୍ରଶ୍ନାବଳୀ ବ୍ୟବହାର କରିପାରିବେ।';

  @override
  String get capDiscardConfirm => 'ବନ୍ଦ କରି ବାତିଲ୍ କରନ୍ତୁ';

  @override
  String get capKeepRecording => 'ରେକର୍ଡିଂ ଜାରି ରଖନ୍ତୁ';

  @override
  String get capRecordingDiscarded => 'ରେକର୍ଡିଂ ବାତିଲ୍ ହେଲା';

  @override
  String get capNoiseHint =>
      'ଟିକେ ଶବ୍ଦ ହେଉଛି। ଜାରି ରଖନ୍ତୁ, କିମ୍ବା କୌଣସି ଶାନ୍ତ ଜାଗାକୁ ଯାଆନ୍ତୁ।';

  @override
  String get capFramingHint =>
      'ଟିକେ ମଝିକୁ ଆସନ୍ତୁ, ଯେପରି ଆପଣଙ୍କ ମୁହଁ ଆଉଟଲାଇନ୍ ଭିତରେ ରହେ।';

  @override
  String get capCameraOff => 'କ୍ୟାମେରା ବନ୍ଦ କରି ଭଏସ୍ ସହ ଜାରି ରଖନ୍ତୁ';

  @override
  String get capStartAgain => 'ପୁଣି ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get capFinishRecording => 'ରେକର୍ଡିଂ ଶେଷ କରନ୍ତୁ';

  @override
  String get capFinishQuestion => 'ଏହି ପ୍ରଶ୍ନ ଶେଷ କରନ୍ତୁ';

  @override
  String get capResumeRecording => 'ରେକର୍ଡିଂ ପୁଣି ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get capPauseRecording => 'ରେକର୍ଡିଂ ବିରତ କରନ୍ତୁ';

  @override
  String capQuestionOf(int index, int total) {
    return '$totalଟିରୁ ପ୍ରଶ୍ନ $index';
  }

  @override
  String get capRecordingTime => 'ରେକର୍ଡିଂ ସମୟ';

  @override
  String get capCameraPreviewCaption =>
      'କ୍ୟାମେରା ପ୍ରିଭ୍ୟୁ। ଆପଣଙ୍କ ମୁହଁ ଆଉଟଲାଇନ୍ ଭିତରେ ରଖନ୍ତୁ';

  @override
  String get capTalkHint =>
      'ପ୍ରାୟ ଏକ ମିନିଟ୍ କଥା କୁହନ୍ତୁ। କୌଣସି ଠିକ୍ ଉତ୍ତର ନାହିଁ।';

  @override
  String get capProcessing => 'ପ୍ରୋସେସ୍ ହେଉଛି';

  @override
  String get capListeningBack => 'ଶୁଣୁଛୁ';

  @override
  String get capProcessingKeep =>
      'ପ୍ରାୟ 20 ସେକେଣ୍ଡ। ଆପଣ ରେକର୍ଡିଂ ରଖିବାକୁ ବାଛିଛନ୍ତି, ତେଣୁ ଏହା 7 ଦିନ ରହିବ।';

  @override
  String get capProcessingDelete =>
      'ପ୍ରାୟ 20 ସେକେଣ୍ଡ। ଏହା ଶେଷ ହେବା ମାତ୍ରେ ଆପଣଙ୍କ ରେକର୍ଡିଂ ଡିଲିଟ୍ ହୋଇଯିବ।';

  @override
  String get capSaveFailed => 'ଆମେ ଏହି ଚେକ୍-ଇନ୍ ସେଭ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get capSimulatedNote =>
      'ଏହି ସଂସ୍କରଣରେ ରେକର୍ଡିଂ ଅନୁକରଣ ମାତ୍ର: ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ଧ୍ୱନି କିମ୍ବା ଭିଡିଓ ଆପଣଙ୍କ ଡିଭାଇସ୍ ବାହାରକୁ ଯାଏ ନାହିଁ।';

  @override
  String get capBackToAssessments => 'ମୂଲ୍ୟାଙ୍କନକୁ ଫେରନ୍ତୁ';

  @override
  String get capBadgeOptional => 'ଇଚ୍ଛାଧୀନ';

  @override
  String get capBadgeExperimental => 'ପରୀକ୍ଷାମୂଳକ';

  @override
  String get capExplainLooksAtLead => 'ଏହା କ’ଣ ଦେଖେ।';

  @override
  String get capExplainLooksAtBody =>
      'ଆପଣଙ୍କ ସ୍ୱରର ଗତି, ବିରତି ଏବଂ ଶକ୍ତି, କେବଳ ଆପଣଙ୍କ ନିଜର ପୂର୍ବ ରେକର୍ଡିଂ ସହ ତୁଳନା କରି।';

  @override
  String get capExplainNeverLead => 'ଏହା କ’ଣ କେବେ କରେ ନାହିଁ।';

  @override
  String get capExplainNeverBody =>
      'ଏହା ଆପଣଙ୍କ ମୁହଁରୁ ଭାବନା ପଢ଼େ ନାହିଁ, ଏବଂ କୌଣସି କଥାର ସମ୍ଭାବନା କିମ୍ବା ରୋଗ ନିର୍ଣ୍ଣୟ କେବେ ଦିଏ ନାହିଁ।';

  @override
  String get capExplainRecordingLead => 'ରେକର୍ଡିଂର କ’ଣ ହୁଏ।';

  @override
  String get capExplainRecordingBody =>
      'ପ୍ରୋସେସ୍ ହେବା ମାତ୍ରେ ଏହା ଡିଲିଟ୍ ହୋଇଯାଏ, ଯଦି ଆପଣ ଏହାକୁ ରଖିବାକୁ ନ ବାଛନ୍ତି।';

  @override
  String get capConsentVoice => 'ଏହି ଚେକ୍-ଇନ୍ ପାଇଁ ମୋ ସ୍ୱର ରେକର୍ଡ କରନ୍ତୁ';

  @override
  String get capConsentVoiceHint => 'ଜାରି ରଖିବା ପାଇଁ ଆବଶ୍ୟକ';

  @override
  String get capConsentVideo => 'ଭିଡିଓ ମଧ୍ୟ ରେକର୍ଡ କରନ୍ତୁ';

  @override
  String get capConsentVideoHint =>
      'ଇଚ୍ଛାଧୀନ। କେବଳ ସେସନ୍ ପାଇଁ ବ୍ୟବହୃତ, ଭାବନା ପାଇଁ କେବେ ବିଶ୍ଳେଷଣ ହୁଏ ନାହିଁ।';

  @override
  String get capConsentKeep => 'ପରେ ରେକର୍ଡିଂ ରଖନ୍ତୁ';

  @override
  String get capConsentKeepOn =>
      'ଚାଲୁ: 7 ଦିନ ରଖାଯାଏ, ତା’ପରେ ଡିଲିଟ୍। ଯେକୌଣସି ସମୟରେ ଆଗରୁ ଡିଲିଟ୍ କରନ୍ତୁ।';

  @override
  String get capConsentKeepOff => 'ବନ୍ଦ: ପ୍ରୋସେସ୍ ହେବା ମାତ୍ରେ ଡିଲିଟ୍';

  @override
  String capConsentShare(String name) {
    return '$nameଙ୍କ ସହ ସାରାଂଶ ସେୟାର୍ କରନ୍ତୁ';
  }

  @override
  String get capConsentShareGeneric =>
      'ଆପଣଙ୍କ ବିଶେଷଜ୍ଞଙ୍କ ସହ ସାରାଂଶ ସେୟାର୍ କରନ୍ତୁ';

  @override
  String get capConsentShareOn =>
      'ଚାଲୁ: ସେମାନେ ସାରାଂଶ ଦେଖନ୍ତି, ରେକର୍ଡିଂ କେବେ ନୁହେଁ';

  @override
  String get capConsentShareOff => 'ବନ୍ଦ: କେବଳ ଆପଣ ଏହା ଦେଖିପାରିବେ';

  @override
  String capNotSaved(String error) {
    return 'ସେଭ୍ ହେଲା ନାହିଁ: $error';
  }

  @override
  String get capPrivacyNote =>
      'ରେକର୍ଡିଂଗୁଡ଼ିକ ଏନକ୍ରିପ୍ଟ କରାଯାଏ, ବିଜ୍ଞାପନ ପାଇଁ କେବେ ବ୍ୟବହାର ହୁଏ ନାହିଁ, ଏବଂ ଆପଣ ଚାଲୁ ନ କଲେ କୌଣସି ବିଶେଷଜ୍ଞଙ୍କ ସହ କେବେ ସେୟାର୍ ହୁଏ ନାହିଁ।';

  @override
  String capStepTitle(int step, int total, String label) {
    return '$totalରୁ ପଦକ୍ଷେପ $step · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return '$totalରୁ ପଦକ୍ଷେପ $step';
  }

  @override
  String get capChecking => 'ଯାଞ୍ଚ ହେଉଛି…';

  @override
  String get capCameraPreview => 'କ୍ୟାମେରା ପ୍ରିଭ୍ୟୁ';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title: $status';
  }

  @override
  String get capLight => 'ଆଲୋକ';

  @override
  String get capLightGood => 'ଆପଣଙ୍କ ମୁହଁରେ ସ୍ଥିର ଆଲୋକ';

  @override
  String get capLightFix =>
      'ଟିକେ ଅନ୍ଧାର। ପାରିଲେ ଝରକା କିମ୍ବା ଲାଇଟ୍ ଆଡ଼କୁ ମୁହଁ କରନ୍ତୁ।';

  @override
  String get capNoise => 'ପଛପଟ ଶବ୍ଦ';

  @override
  String get capNoiseGood => 'ଯଥେଷ୍ଟ ଶାନ୍ତ';

  @override
  String get capNoiseFix =>
      'କିଛି ଶବ୍ଦ ଅଛି। ଶାନ୍ତ ଜାଗା ସାହାଯ୍ୟ କରେ, କିନ୍ତୁ ଆପଣ ଜାରି ରଖିପାରିବେ।';

  @override
  String get capFraming => 'ଫ୍ରେମିଂ';

  @override
  String get capFramingGood => 'ମୁହଁ ଆଉଟଲାଇନ୍ ଭିତରେ';

  @override
  String get capFramingFix => 'ଟିକେ ମଝିକୁ ଆସନ୍ତୁ।';

  @override
  String capRecordingClock(String time) {
    return 'ରେକର୍ଡିଂ · $time';
  }

  @override
  String capPausedClock(String time) {
    return 'ବିରତ · $time';
  }

  @override
  String get capDismiss => 'ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get capLoadFailed => 'ଆମେ ଏହି ଚେକ୍-ଇନ୍ ଲୋଡ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get capCheckConnection =>
      'ଆପଣଙ୍କ କନେକ୍ସନ୍ ଯାଞ୍ଚ କରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get capEmptyTitle => 'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ଚେକ୍-ଇନ୍ ନାହିଁ';

  @override
  String get capEmptyBody =>
      'ଭଏସ୍ ଚେକ୍-ଇନ୍ ଇଚ୍ଛାଧୀନ। ଆପଣ ଗୋଟିଏ କଲେ, ତାହାର ସାରାଂଶ ଏଠାରେ ଦେଖାଯିବ।';

  @override
  String get capEmptyAction => 'ଚେକ୍-ଇନ୍ ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get capNoticedEyebrow => 'ଆମେ କ’ଣ ଲକ୍ଷ୍ୟ କଲୁ';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label: $value। $explain';
  }

  @override
  String get capMeaningEyebrow => 'ଏହାର ଅର୍ଥ କ’ଣ ହୋଇପାରେ';

  @override
  String get capCertaintyEyebrow => 'ଏହା କେତେ ନିଶ୍ଚିତ';

  @override
  String get capLimitsTitle => 'ଏହି ଚେକ୍-ଇନ୍‌ର ସୀମା';

  @override
  String get capLimitExperimental =>
      'ପରୀକ୍ଷାମୂଳକ, ଏବଂ କ୍ଲିନିକାଲ୍ ଉପକରଣ ଭାବେ ପ୍ରମାଣିତ ନୁହେଁ।';

  @override
  String get capLimitAffectedBy =>
      'ପଛପଟ ଶବ୍ଦ, ଥଣ୍ଡା ଏବଂ ଆପଣ କହୁଥିବା ଭାଷା ଦ୍ୱାରା ପ୍ରଭାବିତ ହୁଏ।';

  @override
  String get capLimitNoScore =>
      'କେବେ ସ୍କୋର କିମ୍ବା ସମ୍ଭାବନା ଭାବେ ଦେଖାଯାଏ ନାହିଁ, ଏବଂ କୌଣସି ଫଳାଫଳ ସୂଚାଇବା ପାଇଁ କେବେ ଏକୁଟିଆ ବ୍ୟବହାର ହୁଏ ନାହିଁ।';

  @override
  String get capNotADiagnosis =>
      'ଏହା ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ। କେବଳ ଜଣେ ଯୋଗ୍ୟ ବିଶେଷଜ୍ଞ ରୋଗ ନିର୍ଣ୍ଣୟ କିମ୍ବା ଚିକିତ୍ସା ସୁପାରିଶ କରିପାରିବେ।';

  @override
  String get capTalkSemantics => 'ଆପଣଙ୍କ AI ସାଥୀ ସହ ଏ ବିଷୟରେ କଥା ହୁଅନ୍ତୁ';

  @override
  String get capAiCompanion => 'AI ସାଥୀ';

  @override
  String get capTalkTitle => 'ଏ ବିଷୟରେ କଥା ହୁଅନ୍ତୁ';

  @override
  String get capTalkSubtitle => 'ଆପଣଙ୍କ AI ସାଥୀ ସହ';

  @override
  String capRetentionNote(String note) {
    return '$note ଆପଣ ଡିଲିଟ୍ ନ କରିବା ପର୍ଯ୍ୟନ୍ତ ଏହି ସାରାଂଶ ରହିବ।';
  }

  @override
  String get capKeptTitle => 'ରେକର୍ଡିଂ 7 ଦିନ ପାଇଁ ରଖାଗଲା';

  @override
  String get capKeptBodyAfter7Days =>
      'ଆପଣ ଏହାକୁ ରଖିବାକୁ ବାଛିଛନ୍ତି। 7 ଦିନ ପରେ ଏହା ଆପେ ଆପେ ଡିଲିଟ୍ ହୋଇଯିବ।';

  @override
  String capKeptBodyOn(String date) {
    return 'ଆପଣ ଏହାକୁ ରଖିବାକୁ ବାଛିଛନ୍ତି। $dateରେ ଏହା ଆପେ ଆପେ ଡିଲିଟ୍ ହୋଇଯିବ।';
  }

  @override
  String get capDeleteNow => 'ଏବେ ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get capDeleteRecordingTitle => 'ରେକର୍ଡିଂ ଡିଲିଟ୍ କରିବେ?';

  @override
  String get capDeleteRecordingBody =>
      'ସାରାଂଶ ରହିବ। ଅଡିଓ ଏବଂ କୌଣସି ଭିଡିଓ ତୁରନ୍ତ ହଟାଯିବ।';

  @override
  String get capDeleteRecordingConfirm => 'ରେକର୍ଡିଂ ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get capRecordingDeleted => 'ରେକର୍ଡିଂ ଡିଲିଟ୍ ହେଲା';

  @override
  String get capStopSharing => 'ସେୟାର୍ ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get capShareWithPro => 'ବିଶେଷଜ୍ଞଙ୍କ ସହ ସେୟାର୍ କରନ୍ତୁ';

  @override
  String get capSharingStopped => 'ସେୟାର୍ ବନ୍ଦ ହେଲା';

  @override
  String get capSummaryShared =>
      'ଆପଣଙ୍କ ବିଶେଷଜ୍ଞଙ୍କ ସହ ସାରାଂଶ ସେୟାର୍ ହେଲା। ରେକର୍ଡିଂ କେବେ ସେୟାର୍ ହୁଏ ନାହିଁ।';

  @override
  String get capDeleteCheckIn => 'ଏହି ଚେକ୍-ଇନ୍ ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get capDelete => 'ଡିଲିଟ୍';

  @override
  String get capDeleteCheckInTitle => 'ଏହି ଚେକ୍-ଇନ୍ ଡିଲିଟ୍ କରିବେ?';

  @override
  String get capDeleteCheckInBody =>
      'ସାରାଂଶ ଆପଣଙ୍କ ଆକାଉଣ୍ଟରୁ ତୁରନ୍ତ ଏବଂ ଆମ ବ୍ୟାକଅପ୍‌ରୁ 30 ଦିନ ଭିତରେ ହଟାଯିବ। ଏହାକୁ ଫେରାଇ ହେବ ନାହିଁ।';

  @override
  String get capDeletePermanently => 'ସ୍ଥାୟୀ ଭାବେ ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get capKeepIt => 'ରଖନ୍ତୁ';

  @override
  String get capDeletedTitle => 'ଚେକ୍-ଇନ୍ ଡିଲିଟ୍ ହେଲା';

  @override
  String get capDeletedBody =>
      'ସାରାଂଶ ଆପଣଙ୍କ ଆକାଉଣ୍ଟରୁ ଚାଲିଗଲା, ଏବଂ 30 ଦିନ ଭିତରେ ଆମ ବ୍ୟାକଅପ୍‌ରୁ ମଧ୍ୟ ହଟିଯିବ। ଆଉ କିଛି ବଦଳେ ନାହିଁ: ଆପଣଙ୍କ ରୁଟିନ୍ ଓ ଫଳାଫଳ ଯେମିତି ଥିଲା ସେମିତି ରହିବ।';

  @override
  String get capContinue => 'ଜାରି ରଖନ୍ତୁ';

  @override
  String get capUseQuestionnaire => 'ଏହା ବଦଳରେ ପ୍ରଶ୍ନାବଳୀ ବ୍ୟବହାର କରନ୍ତୁ';

  @override
  String get capIntroTitle => 'ଭଏସ୍ ଓ ଭିଡିଓ ଚେକ୍-ଇନ୍';

  @override
  String get capIntroBody =>
      'ଉତ୍ତର ଟ୍ୟାପ୍ କରିବା ବଦଳରେ ଏକ ମିନିଟ୍ କଥା କୁହନ୍ତୁ। କିଛି ଲୋକଙ୍କୁ ମନର କଥା କହିବା ସହଜ ଲାଗେ।';

  @override
  String get capStepConsent => 'ସମ୍ମତି';

  @override
  String get capVoiceNeeded =>
      'ଏହି ଚେକ୍-ଇନ୍ ପାଇଁ ଭଏସ୍ ରେକର୍ଡିଂ ଆବଶ୍ୟକ। ପ୍ରଶ୍ନାବଳୀ ମଧ୍ୟ ସମାନ ଭାବେ କାମ କରେ।';

  @override
  String get capAgreeContinue => 'ସହମତ ହୋଇ ଜାରି ରଖନ୍ତୁ';

  @override
  String get capConsentTitle => 'କ’ଣ ରେକର୍ଡ ହେବ, ଆପଣ ସ୍ଥିର କରନ୍ତି';

  @override
  String get capConsentBody =>
      'କେବଳ ପ୍ରଥମ ବିକଳ୍ପଟି ଆବଶ୍ୟକ। ଯେକୌଣସିଟି ପରେ ସେଟିଂସ୍‌ରେ ବଦଳାନ୍ତୁ।';

  @override
  String get capHowItWorks => 'ଏହା କିପରି କାମ କରେ';

  @override
  String get capHowStep1 => 'କ’ଣ ରେକର୍ଡ ହେବ ସେଥିପାଇଁ ସମ୍ମତି ଦିଅନ୍ତୁ';

  @override
  String get capHowStep2 => 'ମାଇକ୍ରୋଫୋନ୍ ଓ କ୍ୟାମେରାର ଶୀଘ୍ର ଯାଞ୍ଚ';

  @override
  String get capHowStep3 =>
      'ଦୁଇଟି ପ୍ରଶ୍ନର ଉତ୍ତର ଜୋରରେ କୁହନ୍ତୁ, ପ୍ରତ୍ୟେକ ପ୍ରାୟ ଏକ ମିନିଟ୍';

  @override
  String get capHowStep4 =>
      'ଏକ ଛୋଟ ସାରାଂଶ ପଢ଼ନ୍ତୁ, ତା’ପରେ ରଖନ୍ତୁ କିମ୍ବା ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get capAssessmentsLink => 'ମୂଲ୍ୟାଙ୍କନ';

  @override
  String get capWhatNext => 'ଏହା ପରେ କ’ଣ';

  @override
  String get careNoTimesSoon => 'ଶୀଘ୍ର କୌଣସି ସମୟ ନାହିଁ';

  @override
  String get careScopeCardPsychiatrist =>
      'ମୂଲ୍ୟାଙ୍କନ, ରୋଗ ନିର୍ଣ୍ଣୟ ଏବଂ ଔଷଧ ଲେଖିପାରିବେ।';

  @override
  String get careScopeCardClinical =>
      'ମୂଲ୍ୟାଙ୍କନ ଏବଂ ସାଇକୋଥେରାପି। ଔଷଧ ଲେଖନ୍ତି ନାହିଁ।';

  @override
  String get careScopeCardCounsellingPsych =>
      'ଜୀବନର ଚାପ ଓ ସମ୍ପର୍କ ପାଇଁ କଥାବାର୍ତ୍ତା ଥେରାପି। ଔଷଧ ଲେଖନ୍ତି ନାହିଁ।';

  @override
  String get careScopeCardCounsellor =>
      'ସହାୟକ କାଉନସେଲିଂ। ରୋଗ ନିର୍ଣ୍ଣୟ କରନ୍ତି ନାହିଁ କି ଔଷଧ ଲେଖନ୍ତି ନାହିଁ।';

  @override
  String get careExplainerPsychiatrist =>
      'ଜଣେ ଡାକ୍ତର ଯିଏ ମୂଲ୍ୟାଙ୍କନ, ରୋଗ ନିର୍ଣ୍ଣୟ ଏବଂ ଔଷଧ ଲେଖିପାରନ୍ତି, ଆଉ ଥେରାପି ମଧ୍ୟ ଦେଇପାରନ୍ତି।';

  @override
  String get careExplainerClinical =>
      'ଜଣେ ମନୋବିଜ୍ଞାନୀ ଯିଏ ମୂଲ୍ୟାଙ୍କନ ଏବଂ CBT ଭଳି ସଂରଚିତ ମନସ୍ତାତ୍ତ୍ୱିକ ଥେରାପି ଦେବା ପାଇଁ ପ୍ରଶିକ୍ଷିତ। ଔଷଧ ଲେଖନ୍ତି ନାହିଁ।';

  @override
  String get careExplainerCounsellingPsych =>
      'ଜଣେ ମନୋବିଜ୍ଞାନୀ ଯିଏ ଜୀବନର ଚାପ, ସମ୍ପର୍କ, ଶୋକ ଏବଂ ପରିବର୍ତ୍ତନ ପାଇଁ କଥାବାର୍ତ୍ତା ଥେରାପି ଦିଅନ୍ତି। ଔଷଧ ଲେଖନ୍ତି ନାହିଁ, ଏବଂ କ୍ଲିନିକାଲ୍ ମୂଲ୍ୟାଙ୍କନ ପାଇଁ ଅନ୍ୟତ୍ର ପଠାନ୍ତି।';

  @override
  String get careExplainerCounsellor =>
      'କଥା ହେବା ପାଇଁ ଏକ ଶାନ୍ତ, ବ୍ୟବହାରିକ ସ୍ଥାନ ଦିଅନ୍ତି। କ୍ଲିନିସିଆନ୍ ନୁହଁନ୍ତି: ରୋଗ ନିର୍ଣ୍ଣୟ କରନ୍ତି ନାହିଁ କି ଔଷଧ ଲେଖନ୍ତି ନାହିଁ, ଏବଂ କ୍ଲିନିକାଲ୍ ମୂଲ୍ୟାଙ୍କନ ଦରକାର ହେଲେ ଅନ୍ୟତ୍ର ପଠାନ୍ତି।';

  @override
  String get careCanDoPsychiatrist =>
      'ମୂଲ୍ୟାଙ୍କନ, ରୋଗ ନିର୍ଣ୍ଣୟ ଏବଂ ଔଷଧ ଲେଖିବା। ଥେରାପି ମଧ୍ୟ ଦେଇପାରନ୍ତି।';

  @override
  String get careCanDoClinical =>
      'ମୂଲ୍ୟାଙ୍କନ ଏବଂ ସଂରଚିତ ମନସ୍ତାତ୍ତ୍ୱିକ ଥେରାପି ଦେବା।';

  @override
  String get careCanDoCounsellingPsych =>
      'ଜୀବନର ଚାପ, ସମ୍ପର୍କ ଏବଂ ଶୋକ ପାଇଁ କଥାବାର୍ତ୍ତା ଥେରାପି।';

  @override
  String get careCanDoCounsellor =>
      'ଶୁଣିବା, ସହାୟତା କରିବା ଏବଂ ଆପଣଙ୍କୁ କଥାଗୁଡ଼ିକ ଭାବିବାରେ ସାହାଯ୍ୟ କରିବା।';

  @override
  String get careCannotDoPsychiatrist =>
      'ସାଧାରଣତଃ ଜଣେ ଥେରାପିଷ୍ଟଙ୍କ ତୁଳନାରେ କମ୍ ଓ ଛୋଟ ଫଲୋ-ଅପ୍ ଦିଅନ୍ତି।';

  @override
  String get careCannotDoClinical => 'ଔଷଧ ଲେଖନ୍ତି ନାହିଁ।';

  @override
  String get careCannotDoCounsellingPsych =>
      'ଔଷଧ ଲେଖନ୍ତି ନାହିଁ। କ୍ଲିନିକାଲ୍ ମୂଲ୍ୟାଙ୍କନ ପାଇଁ ଅନ୍ୟତ୍ର ପଠାନ୍ତି।';

  @override
  String get careCannotDoCounsellor =>
      'କ୍ଲିନିସିଆନ୍ ନୁହଁନ୍ତି। ରୋଗ ନିର୍ଣ୍ଣୟ କରନ୍ତି ନାହିଁ କି ଔଷଧ ଲେଖନ୍ତି ନାହିଁ।';

  @override
  String get careGoodWhenPsychiatrist =>
      'ନିଦ, ମୁଡ୍ କିମ୍ବା ଚିନ୍ତା ଦୈନନ୍ଦିନ ଜୀବନକୁ ପ୍ରଭାବିତ କରୁଛି, କିମ୍ବା ଆପଣ ଔଷଧ ବିଷୟରେ କଥା ହେବାକୁ ଚାହାଁନ୍ତି।';

  @override
  String get careGoodWhenClinical =>
      'ଆପଣ କିଛି ସେସନ୍ ମାଧ୍ୟମରେ ନିଜର ଢାଞ୍ଚା ବୁଝିବାକୁ ଓ ଦକ୍ଷତା ଶିଖିବାକୁ ଚାହାଁନ୍ତି।';

  @override
  String get careGoodWhenCounsellingPsych =>
      'ଜୀବନରେ କିଛି ଭାରି ଲାଗୁଛି ଏବଂ ଆପଣ କଥା ହେବା ପାଇଁ ଏକ ସଂରଚିତ ସ୍ଥାନ ଚାହାଁନ୍ତି।';

  @override
  String get careGoodWhenCounsellor =>
      'ଆପଣ ନିଜ ପାଦରେ ଠିଆ ହେବା ବେଳେ କେହି ଜଣେ ଶୁଣନ୍ତୁ ବୋଲି ଚାହାଁନ୍ତି।';

  @override
  String get carePluralPsychiatrists => 'ମନୋରୋଗ ବିଶେଷଜ୍ଞ';

  @override
  String get carePluralClinical => 'କ୍ଲିନିକାଲ୍ ସାଇକୋଲୋଜିଷ୍ଟ';

  @override
  String get carePluralCounsellingPsych => 'କାଉନସେଲିଂ ସାଇକୋଲୋଜିଷ୍ଟ';

  @override
  String get carePluralCounsellors => 'କାଉନସେଲର୍';

  @override
  String get careQualificationMdPsychiatry => 'MD (ମନୋରୋଗ ଚିକିତ୍ସା)';

  @override
  String get careVerifiedRecently => 'ନିକଟରେ';

  @override
  String careTimeRange(String start, String end) {
    return '$start ରୁ $end';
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
  String get careToday => 'ଆଜି';

  @override
  String get careTomorrow => 'ଆସନ୍ତାକାଲି';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ଦିନରେ',
      one: '1 ଦିନରେ',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => '24 ଘଣ୍ଟା';

  @override
  String get careRefundPeriod => '5 ରୁ 7 କାର୍ଯ୍ୟ ଦିବସ';

  @override
  String get careWhenToday => 'ଆଜି';

  @override
  String get careWhenThisWeek => 'ଏହି ସପ୍ତାହ';

  @override
  String get careWhenEvenings => 'ସନ୍ଧ୍ୟା';

  @override
  String get careWhenWeekends => 'ସପ୍ତାହାନ୍ତ';

  @override
  String get careFeeAny => 'ଯେକୌଣସି ଫି';

  @override
  String careFeeUpTo(String amount) {
    return '$amount ପର୍ଯ୍ୟନ୍ତ';
  }

  @override
  String get careGenderWoman => 'ଜଣେ ମହିଳା';

  @override
  String get careGenderMan => 'ଜଣେ ପୁରୁଷ';

  @override
  String get careShareResultsLabel => 'ମୋର ସର୍ବଶେଷ ସ୍କ୍ରିନିଂ ଫଳାଫଳ';

  @override
  String get careShareResultsDescription =>
      'ସମ୍ପୂର୍ଣ୍ଣ ଯାଞ୍ଚରୁ ସ୍କୋର ଏବଂ ସ୍ତର। ଏହା ସ୍କ୍ରିନିଂ ଫଳାଫଳ, ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ।';

  @override
  String get careShareTrendsLabel => 'ମୋର ଚାରି ସପ୍ତାହର ଧାରା';

  @override
  String get careShareTrendsDescription => 'ଗତ 28 ଦିନର ମୁଡ୍, ନିଦ ଏବଂ ଅଭ୍ୟାସ।';

  @override
  String get careShareAiSummaryLabel => 'AI ସାଥୀଙ୍କ ଠାରୁ ଏକ ସାରାଂଶ';

  @override
  String get careShareAiSummaryDescription =>
      'ଏକ ଛୋଟ ସାରାଂଶ ଯାହା ଆପଣ ପ୍ରଥମେ ପଢ଼ିପାରିବେ। କଥୋପକଥନ ନିଜେ କେବେ ବି ନୁହେଁ।';

  @override
  String get careShareNothing => 'କିଛି ସେୟାର୍ ହୋଇନାହିଁ';

  @override
  String get careShareResultsShort => 'ସର୍ବଶେଷ ସ୍କ୍ରିନିଂ ଫଳାଫଳ';

  @override
  String get careShareTrendsShort => 'ଚାରି ସପ୍ତାହର ଧାରା';

  @override
  String get careShareAiSummaryShort => 'AI ସାଥୀ ସାରାଂଶ';

  @override
  String get careListSeparator => ', ';

  @override
  String get careTabUpcoming => 'ଆଗାମୀ';

  @override
  String get careTabPast => 'ପୂର୍ବ';

  @override
  String get careTabCancelled => 'ବାତିଲ୍';

  @override
  String get careRatingHelpful => 'ସାହାଯ୍ୟକାରୀ';

  @override
  String get careRatingMixed => 'ମିଶ୍ରିତ';

  @override
  String get careRatingNotHelpful => 'ସାହାଯ୍ୟକାରୀ ନୁହେଁ';

  @override
  String careReviewWeekOf(String date) {
    return 'ସମୀକ୍ଷା · $date ସପ୍ତାହ';
  }

  @override
  String get careYourProfessional => 'ଆପଣଙ୍କ ବିଶେଷଜ୍ଞ';

  @override
  String get careProNotFoundTitle => 'ଆମେ ଏହି ବିଶେଷଜ୍ଞଙ୍କୁ ଖୋଜି ପାଇଲୁ ନାହିଁ';

  @override
  String get careProNotFoundBody =>
      'ସେ ହୁଏତ ଆଉ ନୂଆ ବୁକିଂ ନେଉନାହାଁନ୍ତି। ସର୍ଚ୍ଚରେ ଦେଖାଯାଉଥିବା ସମସ୍ତେ ଯାଞ୍ଚିତ ଏବଂ ଉପଲବ୍ଧ।';

  @override
  String get careFindAProfessional => 'ଜଣେ ବିଶେଷଜ୍ଞ ଖୋଜନ୍ତୁ';

  @override
  String get careAppointmentsTitle => 'ଆପଏଣ୍ଟମେଣ୍ଟ';

  @override
  String get careRemindersPrivacyNote =>
      'ରିମାଇଣ୍ଡର୍ ଆପଣଙ୍କ ଲକ୍ ସ୍କ୍ରିନରେ କେବେ ବି ବିଶେଷଜ୍ଞଙ୍କ ନାମ ଦେଖାଏ ନାହିଁ।';

  @override
  String get careAppointmentTitle => 'ଆପଏଣ୍ଟମେଣ୍ଟ';

  @override
  String get careAppointmentNotFoundTitle =>
      'ଆମେ ଏହି ଆପଏଣ୍ଟମେଣ୍ଟ ଖୋଜି ପାଇଲୁ ନାହିଁ';

  @override
  String get careAppointmentNotFoundBody =>
      'ଏହାକୁ ହୁଏତ ଘୁଞ୍ଚାଯାଇଛି କିମ୍ବା ହଟାଯାଇଛି।';

  @override
  String get careAllAppointments => 'ସମସ୍ତ ଆପଏଣ୍ଟମେଣ୍ଟ';

  @override
  String get careBookingTitle => 'ବୁକିଂ';

  @override
  String get careBookingClosePending => 'ବନ୍ଦ କରନ୍ତୁ, ବୁକିଂ ବାକି ରହିବ';

  @override
  String get careBookingBackToReview => 'ସମୀକ୍ଷାକୁ ଫେରନ୍ତୁ';

  @override
  String get careViewAppointment => 'ଆପଏଣ୍ଟମେଣ୍ଟ ଦେଖନ୍ତୁ';

  @override
  String get careBackToHome => 'ହୋମ୍‌କୁ ଫେରନ୍ତୁ';

  @override
  String get careYourAppointments => 'ଆପଣଙ୍କ ଆପଏଣ୍ଟମେଣ୍ଟ';

  @override
  String get careFilters => 'ଫିଲ୍ଟର୍';

  @override
  String careFiltersOn(int count) {
    return 'ଫିଲ୍ଟର୍, $count ଚାଲୁ';
  }

  @override
  String get careNoMatches => 'କିଛି ମେଳ ନାହିଁ';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ଜଣ ଯାଞ୍ଚିତ ବିଶେଷଜ୍ଞ',
      one: '1 ଜଣ ଯାଞ୍ଚିତ ବିଶେଷଜ୍ଞ',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote =>
      'ବୁକ୍ କରିବା ପୂର୍ବରୁ Mettafy ପ୍ରତ୍ୟେକ ବିଶେଷଜ୍ଞଙ୍କ ପଞ୍ଜୀକରଣ ଯାଞ୍ଚ କରେ।';

  @override
  String get careRemoveFromSaved => 'ସେଭ୍ ତାଲିକାରୁ ହଟାନ୍ତୁ';

  @override
  String get careSaveProfile => 'ପ୍ରୋଫାଇଲ୍ ସେଭ୍ କରନ୍ତୁ';

  @override
  String get careSavedToList => 'ଆପଣଙ୍କ ତାଲିକାରେ ସେଭ୍ ହେଲା';

  @override
  String get careRemovedFromSaved => 'ସେଭ୍ ତାଲିକାରୁ ହଟାଗଲା';

  @override
  String get careSeeAllAvailability => 'ସମସ୍ତ ଉପଲବ୍ଧ ସମୟ ଦେଖନ୍ତୁ';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return 'ଆପଣଙ୍କ କେୟାର୍ ପ୍ଲାନ୍, $nameଙ୍କ ଦ୍ୱାରା ଲିଖିତ। $date ରେ ଅପଡେଟ୍ ହୋଇଛି';
  }

  @override
  String get careYourCarePlan => 'ଆପଣଙ୍କ କେୟାର୍ ପ୍ଲାନ୍';

  @override
  String careWrittenByUpdated(String name, String date) {
    return '$nameଙ୍କ ଦ୍ୱାରା ଲିଖିତ · $date ରେ ଅପଡେଟ୍';
  }

  @override
  String get careOfflineTitle => 'ଆପଣ ଅଫଲାଇନ୍ ଅଛନ୍ତି';

  @override
  String get careLoadFailedTitle => 'ଆମେ ଏହା ଲୋଡ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get careCheckConnection =>
      'ଆପଣଙ୍କ କନେକ୍ସନ୍ ଯାଞ୍ଚ କରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get careAppointmentMissingTitle =>
      'ଆମେ ସେହି ଆପଏଣ୍ଟମେଣ୍ଟ ଖୋଜି ପାଇଲୁ ନାହିଁ';

  @override
  String get careAppointmentMissingBody =>
      'ଏହା ହୁଏତ ବାତିଲ୍ ହୋଇଛି କିମ୍ବା ଘୁଞ୍ଚାଯାଇଛି।';

  @override
  String get careSearchHint => 'ନାମ, ଭାଷା କିମ୍ବା ସମସ୍ୟା';

  @override
  String get careSearchLabel => 'ନାମ, ଭାଷା କିମ୍ବା ସମସ୍ୟା ଦ୍ୱାରା ଖୋଜନ୍ତୁ';

  @override
  String get careTypeOfProfessional => 'ବିଶେଷଜ୍ଞଙ୍କ ପ୍ରକାର';

  @override
  String get careKindAll => 'ସମସ୍ତ';

  @override
  String get careClearFilters => 'ଫିଲ୍ଟର୍ ହଟାନ୍ତୁ';

  @override
  String get careClear => 'ହଟାନ୍ତୁ';

  @override
  String get careCredentialsVerified => 'ଯୋଗ୍ୟତା ଯାଞ୍ଚିତ';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name, $kind। $scope ପରବର୍ତ୍ତୀ: $next। $languages। $fee';
  }

  @override
  String careKindQualification(String kind, String qualification) {
    return '$kind · $qualification';
  }

  @override
  String careNextSlot(String time) {
    return 'ପରବର୍ତ୍ତୀ: $time';
  }

  @override
  String get careKindGuideCardSemantics =>
      'କାହାକୁ ଦେଖାଇବେ ନିଶ୍ଚିତ ନୁହଁନ୍ତି? ପ୍ରତ୍ୟେକ ପ୍ରକାର ବିଶେଷଜ୍ଞ କ\'ଣ କରିପାରନ୍ତି ଓ କ\'ଣ କରିପାରନ୍ତି ନାହିଁ';

  @override
  String get careNotSureWhoToSee => 'କାହାକୁ ଦେଖାଇବେ ନିଶ୍ଚିତ ନୁହଁନ୍ତି?';

  @override
  String get careKindGuideCardBody =>
      'ପ୍ରତ୍ୟେକ ପ୍ରକାର ବିଶେଷଜ୍ଞ କ\'ଣ କରିପାରନ୍ତି ଓ କ\'ଣ କରିପାରନ୍ତି ନାହିଁ';

  @override
  String get careKindGuideTitle => 'ମୋ ପାଇଁ କେଉଁ ବିଶେଷଜ୍ଞ ଠିକ୍?';

  @override
  String get careKindGuideIntro =>
      'ଏମାନଙ୍କ ମଧ୍ୟରୁ ଯେକେହି ଜଣେ ଭଲ ପ୍ରଥମ ପଦକ୍ଷେପ। ଯଦି ଆପଣ ନିଶ୍ଚିତ ନୁହଁନ୍ତି, ଜଣେ କାଉନସେଲର୍ କିମ୍ବା ମନୋବିଜ୍ଞାନୀ ଆପଣଙ୍କୁ ସ୍ଥିର କରିବାରେ ସାହାଯ୍ୟ କରି ଅନ୍ୟତ୍ର ପଠାଇପାରିବେ।';

  @override
  String get careClinician => 'କ୍ଲିନିସିଆନ୍';

  @override
  String get careNotAClinician => 'କ୍ଲିନିସିଆନ୍ ନୁହଁନ୍ତି';

  @override
  String careSeeKind(String kinds) {
    return '$kinds ଦେଖନ୍ତୁ';
  }

  @override
  String get careNeedHelpNowLead => 'ଏବେ ହିଁ ସାହାଯ୍ୟ ଦରକାର? ';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return 'ଏବେ ସାହାଯ୍ୟ ବ୍ୟବହାର କରନ୍ତୁ, କିମ୍ବା $crisisLine କୁ କଲ୍ କରନ୍ତୁ। ଏହା ମାଗଣା ଏବଂ ସବୁବେଳେ ଉପଲବ୍ଧ।';
  }

  @override
  String get careFilterProfessional => 'ବିଶେଷଜ୍ଞ';

  @override
  String get careFilterConsultationType => 'ପରାମର୍ଶର ପ୍ରକାର';

  @override
  String get careFilterLanguage => 'ଭାଷା';

  @override
  String get careFilterWhen => 'କେବେ';

  @override
  String get careFilterFee => 'ପ୍ରତି ସେସନ୍ ଫି';

  @override
  String get careFilterPreferToSee => 'ମୁଁ ଦେଖାଇବାକୁ ପସନ୍ଦ କରିବି';

  @override
  String get careNoPreference => 'କୌଣସି ପସନ୍ଦ ନାହିଁ';

  @override
  String get careClearAll => 'ସବୁ ହଟାନ୍ତୁ';

  @override
  String get careNoMatchesYet => 'ଏପର୍ଯ୍ୟନ୍ତ କିଛି ମେଳ ନାହିଁ';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ଜଣ ବିଶେଷଜ୍ଞ ଦେଖାନ୍ତୁ',
      one: '1 ଜଣ ବିଶେଷଜ୍ଞ ଦେଖାନ୍ତୁ',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return '“$query” ସହ କିଛି ମେଳ ଖାଉନାହିଁ। ଏକ ନାମ, ଭାଷା କିମ୍ବା ନିଦ ଭଳି ଏକ ସମସ୍ୟା ଚେଷ୍ଟା କରନ୍ତୁ।';
  }

  @override
  String careNoResultsFilters(String filters) {
    return '$filters ଏକାଠି ଏହି ସପ୍ତାହରେ କାହାକୁ ଦେଖାଇଲା ନାହିଁ। ଗୋଟିଏ ଫିଲ୍ଟର୍ ଟିକେ ବଢ଼ାଇଲେ ସାଧାରଣତଃ ସାହାଯ୍ୟ ମିଳେ।';
  }

  @override
  String get careNoResultsTitle => 'ଏହି ସମସ୍ତ ଫିଲ୍ଟର୍ ସହ କେହି ମେଳ ଖାଉନାହାଁନ୍ତି';

  @override
  String get careClearSearch => 'ସର୍ଚ୍ଚ ହଟାନ୍ତୁ';

  @override
  String careRemoveFilter(String filter) {
    return '“$filter” ହଟାନ୍ତୁ';
  }

  @override
  String get careClearAllFilters => 'ସମସ୍ତ ଫିଲ୍ଟର୍ ହଟାନ୍ତୁ';

  @override
  String careListAnd(String items, String last) {
    return '$items ଏବଂ $last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ସମୀକ୍ଷା',
      one: '1ଟି ସମୀକ୍ଷା',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years ବର୍ଷ',
      one: '1 ବର୍ଷ',
    );
    return '$_temp0ରୁ $rating · $_temp1ର ଅଭିଜ୍ଞତା';
  }

  @override
  String careWhatKindDoes(String kind) {
    return 'ଜଣେ $kind କ\'ଣ କରନ୍ତି';
  }

  @override
  String get careCompareKinds => 'ବିଶେଷଜ୍ଞଙ୍କ ପ୍ରକାର ତୁଳନା କରନ୍ତୁ';

  @override
  String get careCredentials => 'ଯୋଗ୍ୟତା';

  @override
  String get careQualification => 'ଶିକ୍ଷାଗତ ଯୋଗ୍ୟତା';

  @override
  String get careRegistration => 'ପଞ୍ଜୀକରଣ';

  @override
  String get careVerifiedByMettafy => 'Mettafy ଦ୍ୱାରା ଯାଞ୍ଚିତ';

  @override
  String get careExperience => 'ଅଭିଜ୍ଞତା';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ବର୍ଷ',
      one: '1 ବର୍ଷ',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => 'ଭାଷା';

  @override
  String get careBasedIn => 'ଅବସ୍ଥାନ';

  @override
  String careBasedInValue(String city) {
    return '$city · ସାରା ଭାରତର ଲୋକଙ୍କୁ ଅନଲାଇନ୍ ଦେଖନ୍ତି';
  }

  @override
  String get careConsultations => 'ପରାମର୍ଶ';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · $minutes ମିନିଟ୍';
  }

  @override
  String careFreeCancelBefore(String window) {
    return 'ଆରମ୍ଭର $window ପୂର୍ବ ପର୍ଯ୍ୟନ୍ତ ମାଗଣାରେ ବାତିଲ୍ କିମ୍ବା ସମୟ ବଦଳାଇପାରିବେ।';
  }

  @override
  String get careAbout => 'ବିଷୟରେ';

  @override
  String get careNextAvailable => 'ପରବର୍ତ୍ତୀ ଉପଲବ୍ଧ';

  @override
  String get careNoOpenTimesThreeWeeks =>
      'ଆଗାମୀ ତିନି ସପ୍ତାହରେ କୌଣସି ଖାଲି ସମୟ ନାହିଁ।';

  @override
  String get careWhatPeopleSay => 'ଲୋକେ କ\'ଣ କହନ୍ତି';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ସମୀକ୍ଷା',
      one: '1ଟି ସମୀକ୍ଷା',
    );
    return '$_temp0ରୁ 5 ମଧ୍ୟରୁ $rating ରେଟିଂ';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote =>
      'ସମୀକ୍ଷାଗୁଡ଼ିକ ସେସନ୍ ସମ୍ପୂର୍ଣ୍ଣ କରିଥିବା ଲୋକଙ୍କ ଠାରୁ ଆସେ। ନାମ କେବେ ବି ଦେଖାଯାଏ ନାହିଁ।';

  @override
  String careQuoted(String text) {
    return '“$text”';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return 'ବୁକିଂ · $total ମଧ୍ୟରୁ ପଦକ୍ଷେପ $step';
  }

  @override
  String careStepOf(int step, int total) {
    return '$total ମଧ୍ୟରୁ ପଦକ୍ଷେପ $step';
  }

  @override
  String get careMorning => 'ସକାଳ';

  @override
  String get careAfternoon => 'ଅପରାହ୍ନ';

  @override
  String get careEvening => 'ସନ୍ଧ୍ୟା';

  @override
  String get carePreviousWeek => 'ପୂର୍ବ ସପ୍ତାହ';

  @override
  String get careNextWeek => 'ପରବର୍ତ୍ତୀ ସପ୍ତାହ';

  @override
  String get careDotMeansOpen => 'ବିନ୍ଦୁ ଥିଲେ ସେଦିନ ଖାଲି ସମୟ ଅଛି।';

  @override
  String careSlotJustBooked(String time) {
    return '$time ଏବେ ଅନ୍ୟ କେହି ବୁକ୍ କରିନେଲେ';
  }

  @override
  String get careSlotJustBookedBody =>
      'ଆପଣଙ୍କଠାରୁ କୌଣସି ଟଙ୍କା କଟାଯାଇନାହିଁ। ତଳେ ଅନ୍ୟ ଏକ ସମୟ ବାଛନ୍ତୁ।';

  @override
  String get careDismiss => 'ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get careThatDidntWork => 'ଏହା କାମ କଲା ନାହିଁ';

  @override
  String careNoTimesLeftOn(String weekday) {
    return '$weekday ରେ ଆଉ ସମୟ ବାକି ନାହିଁ';
  }

  @override
  String get carePickDayWithDot =>
      'ବିନ୍ଦୁ ଥିବା ଏକ ଦିନ ବାଛନ୍ତୁ, କିମ୍ବା ପରବର୍ତ୍ତୀ ସପ୍ତାହ ଦେଖନ୍ତୁ।';

  @override
  String get careTimesInIst =>
      'ସମୟ ଆପଣଙ୍କ ଟାଇମ୍ ଜୋନ୍, ଭାରତୀୟ ମାନକ ସମୟ (IST) ରେ ଦେଖାଯାଉଛି।';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time, ବୁକ୍ ହୋଇସାରିଛି';
  }

  @override
  String get careShareBeforeSession => 'ସେସନ୍ ପୂର୍ବରୁ ସେୟାର୍ କରନ୍ତୁ';

  @override
  String careShareConsentNote(String name) {
    return '$name କ\'ଣ ଦେଖିପାରିବେ ତାହା ଆପଣ ବାଛନ୍ତି, ଏବଂ ଯେକୌଣସି ସମୟରେ ସେୟାର୍ କରିବା ବନ୍ଦ କରିପାରିବେ। Mettafy ରୁ ଆଉ କିଛି ସେୟାର୍ ହୁଏ ନାହିଁ।';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => 'ପରାମର୍ଶ ଫି';

  @override
  String get careProSaving => 'Pro ସଞ୍ଚୟ';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => 'ଟିକସ ଓ ଶୁଳ୍କ';

  @override
  String get careIncluded => 'ଅନ୍ତର୍ଭୁକ୍ତ';

  @override
  String get careYouPay => 'ଆପଣ ଦେବେ';

  @override
  String get careProSavingNote =>
      'ସଞ୍ଚୟ Mettafy ବହନ କରେ: ଆପଣଙ୍କ ବିଶେଷଜ୍ଞ ତଥାପି ସମ୍ପୂର୍ଣ୍ଣ ଫି ପାଆନ୍ତି।';

  @override
  String get carePaymentPending => 'ପେମେଣ୍ଟ ବାକି ଅଛି';

  @override
  String get careStatusCancelled => 'ବାତିଲ୍';

  @override
  String get careStatusCompleted => 'ସମ୍ପୂର୍ଣ୍ଣ';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · $minutes ମିନିଟ୍ · $name';
  }

  @override
  String get careCheckPayment => 'ପେମେଣ୍ଟ ଯାଞ୍ଚ କରନ୍ତୁ';

  @override
  String get careJoinNow => 'ଏବେ ଯୋଗ ଦିଅନ୍ତୁ';

  @override
  String careJoinOpensBefore(int minutes) {
    return '$minutes ମିନିଟ୍ ପୂର୍ବରୁ ଯୋଗଦାନ ଖୋଲିବ';
  }

  @override
  String get careDetails => 'ବିବରଣୀ';

  @override
  String get careBookAgain => 'ପୁଣି ବୁକ୍ କରନ୍ତୁ';

  @override
  String get careGiveFeedback => 'ମତାମତ ଦିଅନ୍ତୁ';

  @override
  String get careBookAnotherTime => 'ଅନ୍ୟ ସମୟ ବୁକ୍ କରନ୍ତୁ';

  @override
  String get careEmptyUpcomingTitle => 'ଏପର୍ଯ୍ୟନ୍ତ କିଛି ବୁକ୍ ହୋଇନାହିଁ';

  @override
  String get careEmptyUpcomingBody =>
      'ଆପଣ ପରାମର୍ଶ ବୁକ୍ କଲେ ଏହା ଏଠାରେ ଦେଖାଯିବ, ଆରମ୍ଭ ପୂର୍ବରୁ ଏକ ରିମାଇଣ୍ଡର୍ ସହ।';

  @override
  String get careEmptyPastTitle => 'କୌଣସି ପୂର୍ବ ପରାମର୍ଶ ନାହିଁ';

  @override
  String get careEmptyPastBody =>
      'ଆପଣ କରିଥିବା ସେସନ୍‌ଗୁଡ଼ିକ ଏଠାରେ ତାଲିକାଭୁକ୍ତ ହେବ।';

  @override
  String get careEmptyCancelledTitle => 'କିଛି ବାତିଲ୍ ହୋଇନାହିଁ';

  @override
  String get careEmptyCancelledBody =>
      'ବାତିଲ୍ ହୋଇଥିବା ଆପଏଣ୍ଟମେଣ୍ଟ ଓ ସେଗୁଡ଼ିକର ରିଫଣ୍ଡ ଏଠାରେ ଦେଖାଯାଏ।';

  @override
  String get careChooseTimeToContinue => 'ଆଗକୁ ବଢ଼ିବା ପାଇଁ ଏକ ସମୟ ବାଛନ୍ତୁ';

  @override
  String get careConfirmNewTime => 'ନୂଆ ସମୟ ନିଶ୍ଚିତ କରନ୍ତୁ';

  @override
  String carePayAndConfirm(String amount) {
    return '$amount ଦେଇ ନିଶ୍ଚିତ କରନ୍ତୁ';
  }

  @override
  String get careContinue => 'ଆଗକୁ ବଢ଼ନ୍ତୁ';

  @override
  String get carePayOnWeb => 'ଆପାତତଃ ୱେବରେ ପେମେଣ୍ଟ କରନ୍ତୁ।';

  @override
  String get carePaymentsUnavailable =>
      'ଏବେ ପେମେଣ୍ଟ ଉପଲବ୍ଧ ନାହିଁ। କୌଣସି ଟଙ୍କା କଟାଯାଇନାହିଁ।';

  @override
  String careMoveAppointmentWith(String name) {
    return '$nameଙ୍କ ସହ ଆପଣଙ୍କ ଆପଏଣ୍ଟମେଣ୍ଟ ଘୁଞ୍ଚାନ୍ତୁ';
  }

  @override
  String careChooseTimeWith(String name) {
    return '$nameଙ୍କ ସହ ଏକ ସମୟ ବାଛନ୍ତୁ';
  }

  @override
  String careCurrently(String when) {
    return 'ବର୍ତ୍ତମାନ $when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return 'ଆରମ୍ଭର $window ପୂର୍ବ ପର୍ଯ୍ୟନ୍ତ ସମୟ ବଦଳାଇବା ମାଗଣା।';
  }

  @override
  String careWhatShouldSee(String name) {
    return 'ଆପଣ $nameଙ୍କୁ କ\'ଣ ଦେଖାଇବାକୁ ଚାହାଁନ୍ତି?';
  }

  @override
  String careShareStepIntro(String name) {
    return '$name କେବଳ ଆପଣ ଏଠାରେ ଚାଲୁ କରିଥିବା ଜିନିଷ ଦେଖନ୍ତି, ଏବଂ କେବଳ ଏହି ପରାମର୍ଶ ପାଇଁ। ସେୟାର୍ କରିବା ଇଚ୍ଛାଧୀନ; ସେସନ୍ ଉଭୟ ପ୍ରକାରେ ଚାଲିବ।';
  }

  @override
  String get careNeverShared => 'କେବେ ବି ସେୟାର୍ ହୁଏ ନାହିଁ';

  @override
  String get careNeverSharedAi => 'AI ସାଥୀଙ୍କ ସହ ଆପଣଙ୍କ କଥୋପକଥନ';

  @override
  String get careNeverSharedJournal => 'ଜର୍ଣ୍ଣାଲ୍ ଲେଖା ଏବଂ ଭଏସ୍ ରେକର୍ଡିଂ';

  @override
  String get careNeverSharedOther => 'ଅନ୍ୟ ଆପଏଣ୍ଟମେଣ୍ଟର କିଛି ବି';

  @override
  String get careNoteLabel => 'କିଛି ବିଷୟରେ କଥା ହେବାକୁ ଚାହାଁନ୍ତି କି? (ଇଚ୍ଛାଧୀନ)';

  @override
  String get careNoteHint => 'ଉଦାହରଣ: ଏକ ଡେଡଲାଇନ୍ ପରଠାରୁ ନିଦ ଆସିବା କଷ୍ଟ ହେଉଛି';

  @override
  String get careNoteHelper =>
      'କେବଳ ଆପଣଙ୍କ ପାଇଁ। ମନେ ରଖିବା ପାଇଁ ଆପଣଙ୍କ ଆପଏଣ୍ଟମେଣ୍ଟରେ ଦେଖାଯିବ।';

  @override
  String get careCheckNewTime => 'ନୂଆ ସମୟ ଯାଞ୍ଚ କରନ୍ତୁ';

  @override
  String get careReviewAndPay => 'ସମୀକ୍ଷା କରି ପେମେଣ୍ଟ କରନ୍ତୁ';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · $minutes ମିନିଟ୍';
  }

  @override
  String careMovingFrom(String when) {
    return '$when ରୁ ଘୁଞ୍ଚାଯାଉଛି';
  }

  @override
  String careSharingWith(String name) {
    return '$nameଙ୍କ ସହ ସେୟାର୍ କରାଯାଉଛି';
  }

  @override
  String get careChange => 'ବଦଳାନ୍ତୁ';

  @override
  String careProEndsBeforeSession(String date) {
    return 'ଆପଣଙ୍କ Pro ପ୍ଲାନ୍ ଏହି ସେସନ୍ ପୂର୍ବରୁ $date ରେ ଶେଷ ହେବ। ଆପଣ ଏବେ ପେମେଣ୍ଟ କରୁଥିବାରୁ ରିହାତି ଲାଗୁ ହେବ।';
  }

  @override
  String get carePayWith => 'ଏହା ମାଧ୍ୟମରେ ପେମେଣ୍ଟ କରନ୍ତୁ';

  @override
  String get careRazorpayCheckout => 'Razorpay ସୁରକ୍ଷିତ ଚେକଆଉଟ୍';

  @override
  String get carePayDemoNote =>
      'ପେମେଣ୍ଟ ଡେମୋ ମୋଡ୍‌ରେ ଅଛି। ପେମେଣ୍ଟ କିପରି ଶେଷ ହେବ ଆପଣ ବାଛନ୍ତୁ; କିଛି ଟଙ୍କା କଟାଯିବ ନାହିଁ।';

  @override
  String get carePayWebOnlyNote =>
      'ଆପାତତଃ ୱେବରେ ପେମେଣ୍ଟ କରନ୍ତୁ। Razorpay ଚେକଆଉଟ୍ Mettafy ର ବ୍ରାଉଜର୍ ସଂସ୍କରଣରେ ଖୋଲେ।';

  @override
  String get carePayRazorpayNote =>
      'କାର୍ଡ, UPI, ନେଟ୍ ବ୍ୟାଙ୍କିଂ କିମ୍ବା ୱାଲେଟ୍। ଆପଣ ପେମେଣ୍ଟ ବିବରଣୀ Razorpay ରେ ଦିଅନ୍ତି, Mettafy ରେ କେବେ ବି ନୁହେଁ।';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return 'ଆପଣ ପେମେଣ୍ଟ କରୁଥିବା ବେଳେ ଆପଣଙ୍କ ସ୍ଲଟ୍ $minutes ମିନିଟ୍ ପାଇଁ ରଖାଯାଇଛି।';
  }

  @override
  String get careAddedToCalendar =>
      'ଆପଣଙ୍କ କ୍ୟାଲେଣ୍ଡରରେ ଯୋଡ଼ାଗଲା। ଇଭେଣ୍ଟର ନାମ କେବଳ “ଆପଏଣ୍ଟମେଣ୍ଟ”।';

  @override
  String get careTryAnotherMethod => 'ଅନ୍ୟ ଉପାୟ ଚେଷ୍ଟା କରନ୍ତୁ';

  @override
  String get careTryAgain => 'ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ';

  @override
  String get carePaymentFailedTitle => 'ପେମେଣ୍ଟ ହୋଇପାରିଲା ନାହିଁ';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return 'ଆପଣଙ୍କଠାରୁ କୌଣସି ଟଙ୍କା କଟାଯାଇନାହିଁ। $nameଙ୍କ ସହ ଆପଣଙ୍କ ସ୍ଲଟ୍ ଆଉ $minutes ମିନିଟ୍ ପାଇଁ ରଖାଯାଇଛି।';
  }

  @override
  String get carePaymentConfirmingTitle => 'ପେମେଣ୍ଟ ନିଶ୍ଚିତ କରାଯାଉଛି';

  @override
  String get carePaymentConfirmingBody =>
      'ଏଥିରେ ଏକ ମିନିଟ୍ ପର୍ଯ୍ୟନ୍ତ ଲାଗିପାରେ। ଦୟାକରି ଏହି ସ୍କ୍ରିନ୍ ଖୋଲା ରଖନ୍ତୁ; ଆପଣଙ୍କ ସ୍ଲଟ୍ ରଖାଯାଉଛି।';

  @override
  String get careCheckStatus => 'ସ୍ଥିତି ଯାଞ୍ଚ କରନ୍ତୁ';

  @override
  String get careNeedHelpWithPayment => 'ପେମେଣ୍ଟରେ ସାହାଯ୍ୟ ଦରକାର?';

  @override
  String get careHelpWithPayment => 'ପେମେଣ୍ଟରେ ସାହାଯ୍ୟ';

  @override
  String get careHelpWithPaymentBody =>
      'ଯଦି ଆପଣଙ୍କ ଆକାଉଣ୍ଟରୁ ଟଙ୍କା କଟିଯାଇଛି କିନ୍ତୁ ଏକ ଘଣ୍ଟା ମଧ୍ୟରେ ବୁକିଂ ନିଶ୍ଚିତ ହୋଇନାହିଁ, ତେବେ ଏହା ଆପେ ଆପେ ଫେରସ୍ତ ହେବ। ଆପଣ ପେମେଣ୍ଟ କରିଥିବା ସମୟ ସହ ସେଟିଂସ୍ ରୁ ସପୋର୍ଟକୁ ମଧ୍ୟ ଲେଖିପାରିବେ।';

  @override
  String careMovedTo(String weekday, String time) {
    return '$weekday, $time କୁ ଘୁଞ୍ଚାଗଲା';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when। $nameଙ୍କୁ ଜଣାଇ ଦିଆଯାଇଛି। ଆପଣ ସେୟାର୍ କରିବାକୁ ବାଛିଥିବା ସବୁକିଛି ସେମିତି ରହିବ।';
  }

  @override
  String get careAddToCalendar => 'କ୍ୟାଲେଣ୍ଡରରେ ଯୋଡ଼ନ୍ତୁ';

  @override
  String get careYouAreBooked => 'ଆପଣଙ୍କ ବୁକିଂ ହୋଇଗଲା';

  @override
  String get careBookedBody =>
      'ଆମେ ବିବରଣୀ ଆପଣଙ୍କ ଇମେଲକୁ ପଠାଇଛୁ। ଆପଏଣ୍ଟମେଣ୍ଟ ବିଷୟରେ କିଛି ବି ଆପଣଙ୍କ ଲକ୍ ସ୍କ୍ରିନରେ ଦେଖାଯିବ ନାହିଁ।';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · $minutes ମିନିଟ୍';
  }

  @override
  String careSharingSummary(String items) {
    return 'ସେୟାର୍ କରାଯାଉଛି: $items';
  }

  @override
  String get careStatusConfirmed => 'ନିଶ୍ଚିତ';

  @override
  String get carePaymentHeldBody =>
      'ଆପଣଙ୍କ ସ୍ଲଟ୍ ରଖାଯାଉଛି। ଏଥିରେ ଏକ ମିନିଟ୍ ପର୍ଯ୍ୟନ୍ତ ଲାଗିପାରେ; ନିଶ୍ଚିତ ହେଲେ ଆମେ ଆପଣଙ୍କୁ ଜଣାଇବୁ।';

  @override
  String get carePaymentReceived => 'ପେମେଣ୍ଟ ମିଳିଲା। ଆପଣଙ୍କ ବୁକିଂ ହୋଇଗଲା।';

  @override
  String get carePaymentStillConfirming =>
      'ଏବେ ବି ନିଶ୍ଚିତ କରାଯାଉଛି। ଆମେ ଆପଣଙ୍କୁ ଜଣାଇବୁ।';

  @override
  String careRangeMode(String range, String mode) {
    return '$range · $mode';
  }

  @override
  String careKindLanguages(String kind, String languages) {
    return '$kind · $languages';
  }

  @override
  String get careJoinAfterPayment => 'ପେମେଣ୍ଟ ନିଶ୍ଚିତ ହେବା ପରେ ଯୋଗଦାନ ଖୋଲିବ';

  @override
  String get careJoinConsultation => 'ପରାମର୍ଶରେ ଯୋଗ ଦିଅନ୍ତୁ';

  @override
  String careJoinOpensAt(String time) {
    return '$time ରେ ଯୋଗଦାନ ଖୋଲିବ';
  }

  @override
  String get careTestCameraMic => 'କ୍ୟାମେରା ଓ ମାଇକ୍ରୋଫୋନ୍ ପରୀକ୍ଷା କରନ୍ତୁ';

  @override
  String get careBeforeYouJoin => 'ଯୋଗ ଦେବା ପୂର୍ବରୁ';

  @override
  String get careNoteWhatToTalkAbout =>
      'କ\'ଣ ବିଷୟରେ କଥା ହେବାକୁ ଚାହାଁନ୍ତି ଲେଖି ରଖନ୍ତୁ';

  @override
  String careYourNoteValue(String note) {
    return 'ଆପଣଙ୍କ ନୋଟ୍: $note';
  }

  @override
  String get careHowToPrepare => 'କିପରି ପ୍ରସ୍ତୁତ ହେବେ';

  @override
  String get careReschedule => 'ସମୟ ବଦଳାନ୍ତୁ';

  @override
  String get careCancel => 'ବାତିଲ୍ କରନ୍ତୁ';

  @override
  String get careCancelAppointment => 'ଆପଏଣ୍ଟମେଣ୍ଟ ବାତିଲ୍ କରନ୍ତୁ';

  @override
  String careFreeCancelUntil(String when) {
    return '$when ପର୍ଯ୍ୟନ୍ତ ମାଗଣାରେ ବାତିଲ୍ କିମ୍ବା ସମୟ ବଦଳାଇପାରିବେ। ତା\'ପରେ ଫି ଫେରସ୍ତ ହେବ ନାହିଁ।';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return 'ଏହା ଆରମ୍ଭର $window ମଧ୍ୟରେ, ତେଣୁ ବାତିଲ୍ କଲେ ଫି ଫେରସ୍ତ ହେବ ନାହିଁ। ଆପଣ ତଥାପି ଥରେ ସମୟ ବଦଳାଇପାରିବେ।';
  }

  @override
  String get careLockScreenNote =>
      'ଏହି ଆପଏଣ୍ଟମେଣ୍ଟ ବିଷୟରେ କିଛି ବି ଆପଣଙ୍କ ଲକ୍ ସ୍କ୍ରିନରେ ଦେଖାଯାଏ ନାହିଁ। ରିମାଇଣ୍ଡର୍ କେବଳ “ଆପଣଙ୍କର ଏକ ଆପଏଣ୍ଟମେଣ୍ଟ ଅଛି” କହେ।';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · $minutes ମିନିଟ୍';
  }

  @override
  String get careHowWasIt => 'କେମିତି ଲାଗିଲା?';

  @override
  String get careThanksForFeedback => 'ଆପଣଙ୍କ ମତାମତ ପାଇଁ ଧନ୍ୟବାଦ';

  @override
  String get careBookFollowUp => 'ଏକ ଫଲୋ-ଅପ୍ ବୁକ୍ କରନ୍ତୁ';

  @override
  String get careWhatYouShared => 'ଆପଣ କ\'ଣ ସେୟାର୍ କଲେ';

  @override
  String get careNothingIsShared => 'କିଛି ସେୟାର୍ ହୋଇନାହିଁ';

  @override
  String careStillShared(String items) {
    return 'ଏବେ ବି ସେୟାର୍ ହେଉଛି: $items';
  }

  @override
  String get careStop => 'ବନ୍ଦ କରନ୍ତୁ';

  @override
  String careNoLongerSees(String name) {
    return '$name ଆଉ ଆପଣ ସେୟାର୍ କରିଥିବା ଜିନିଷ ଦେଖିପାରିବେ ନାହିଁ।';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return '$nameଙ୍କ ଠାରୁ ଆପଣଙ୍କ କେୟାର୍ ପ୍ଲାନ୍';
  }

  @override
  String get careCancelledTitle => 'ଆପଣଙ୍କ ଆପଏଣ୍ଟମେଣ୍ଟ ବାତିଲ୍ ହୋଇଛି';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$nameଙ୍କ ସହ $when। ଆପଣଙ୍କ $amount ରିଫଣ୍ଡ $period ମଧ୍ୟରେ ଆପଣଙ୍କ ମୂଳ ପେମେଣ୍ଟ ପଦ୍ଧତିରେ ପହଞ୍ଚିବ।';
  }

  @override
  String get careTipQuietPlace =>
      'ଏକ ଶାନ୍ତ, ଘରୋଇ ସ୍ଥାନ ଖୋଜନ୍ତୁ ଏବଂ ସମ୍ଭବ ହେଲେ ହେଡଫୋନ୍ ବ୍ୟବହାର କରନ୍ତୁ।';

  @override
  String get careTipWifi =>
      'ସମ୍ଭବ ହେଲେ Wi-Fi ରେ ଯୋଗ ଦିଅନ୍ତୁ। ଦୁର୍ବଳ କନେକ୍ସନରେ କେବଳ ଅଡିଓ କାମ କରେ।';

  @override
  String get careTipJotDown =>
      'ଆପଣ ସବୁଠାରୁ ବେଶୀ କଥା ହେବାକୁ ଚାହୁଁଥିବା ଦୁଇ ତିନୋଟି ବିଷୟ ଲେଖି ରଖନ୍ତୁ।';

  @override
  String get careTipMedicines =>
      'ଦରକାର ହେଲେ, ଆପଣ ନେଉଥିବା ଔଷଧର ଏକ ତାଲିକା ପାଖରେ ରଖନ୍ତୁ।';

  @override
  String careNothingPreparedOk(String name) {
    return 'କିଛି ପ୍ରସ୍ତୁତି ବିନା ଆସିବା ମଧ୍ୟ ଠିକ୍ ଅଛି। $name କଥାବାର୍ତ୍ତାକୁ ମାର୍ଗଦର୍ଶନ କରିବେ।';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text। $action';
  }

  @override
  String careWhatCanSee(String name) {
    return '$name କ\'ଣ ଦେଖିପାରିବେ';
  }

  @override
  String careManageSharingBody(String name) {
    return 'ଆପଣ କୌଣସି ଜିନିଷ ବନ୍ଦ କରିବା ମାତ୍ରେ $name ତାହା ଆଉ ଦେଖିପାରିବେ ନାହିଁ। ସେ ଲେଖୁଥିବା କ୍ଲିନିକାଲ୍ ନୋଟ୍ ତାଙ୍କର; ଆପଣ ସେୟାର୍ କରୁଥିବା ଜିନିଷ ଆପଣଙ୍କର ହିଁ ରହେ।';
  }

  @override
  String get careDone => 'ହୋଇଗଲା';

  @override
  String get careStopSharingEverything => 'ସବୁକିଛି ସେୟାର୍ କରିବା ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get careStarterSleep => 'ନିକଟରେ ନିଦ ଆସିବା କଷ୍ଟ ହେଉଛି';

  @override
  String get careStarterWorry => 'କାମ ପରେ ଚିନ୍ତା';

  @override
  String get careStarterMedication => 'ଔଷଧ ବିଷୟରେ ପ୍ରଶ୍ନ';

  @override
  String get careStarterScreening => 'ସ୍କ୍ରିନିଂ ଫଳାଫଳର ଅର୍ଥ କ\'ଣ';

  @override
  String get careWhatToTalkAbout => 'ଆପଣ କ\'ଣ ବିଷୟରେ କଥା ହେବାକୁ ଚାହାଁନ୍ତି?';

  @override
  String get careNotePrivate =>
      'ଏହି ନୋଟ୍ କେବଳ ଆପଣଙ୍କ ପାଇଁ। ଇଚ୍ଛା ହେଲେ ସେସନରେ ଏହା କହନ୍ତୁ।';

  @override
  String get careYourNote => 'ଆପଣଙ୍କ ନୋଟ୍';

  @override
  String get careNoteFewWords => 'କିଛି ଶବ୍ଦ ଯଥେଷ୍ଟ';

  @override
  String get careSaveNote => 'ନୋଟ୍ ସେଭ୍ କରନ୍ତୁ';

  @override
  String get careNoteSaved => 'ନୋଟ୍ ସେଭ୍ ହେଲା';

  @override
  String get careCancelThisTitle => 'ଏହି ଆପଏଣ୍ଟମେଣ୍ଟ ବାତିଲ୍ କରିବେ?';

  @override
  String careCancelRefundBody(String amount) {
    return 'ଆପଣ ମାଗଣା ବାତିଲ୍ ସମୟସୀମା ମଧ୍ୟରେ ଅଛନ୍ତି, ତେଣୁ $amount ଆପଣଙ୍କ ମୂଳ ପେମେଣ୍ଟ ପଦ୍ଧତିକୁ ଫେରସ୍ତ ହେବ।';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return 'ଆରମ୍ଭ ହେବାକୁ $window ରୁ କମ୍ ସମୟ ବାକି, ତେଣୁ ଫି ଫେରସ୍ତ ହେବ ନାହିଁ। ଥରେ ସମୟ ବଦଳାଇବା ଏବେ ବି ମାଗଣା।';
  }

  @override
  String get careKeepAppointment => 'ମୋ ଆପଏଣ୍ଟମେଣ୍ଟ ରଖନ୍ତୁ';

  @override
  String get careRescheduleInstead => 'ବଦଳରେ ସମୟ ବଦଳାନ୍ତୁ';

  @override
  String get careCancelFailed =>
      'ଆମେ ଏହା ବାତିଲ୍ କରିପାରିଲୁ ନାହିଁ। ଟିକେ ପରେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String careCancelDone(String name) {
    return 'ଆପଏଣ୍ଟମେଣ୍ଟ ବାତିଲ୍ ହେଲା। $nameଙ୍କୁ ଜଣାଇ ଦିଆଯାଇଛି।';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return 'ପ୍ରତ୍ୟେକ ପରାମର୍ଶର $minutes ମିନିଟ୍ ପୂର୍ବରୁ ଯୋଗଦାନ ଖୋଲେ। ପ୍ରତ୍ୟେକ ବିଶେଷଜ୍ଞ କ\'ଣ ଦେଖିପାରିବେ ତାହା ଆପଣ ସ୍ଥିର କରନ୍ତି।';
  }

  @override
  String get careCarePlan => 'କେୟାର୍ ପ୍ଲାନ୍';

  @override
  String get careAppointmentNotFoundBodyWeb =>
      'ଏହାକୁ ହୁଏତ ଘୁଞ୍ଚାଯାଇଛି କିମ୍ବା ହଟାଯାଇଛି। ଆପଣଙ୍କ ଅନ୍ୟ ଆପଏଣ୍ଟମେଣ୍ଟ ତଳେ ଅଛି।';

  @override
  String get careBook => 'ବୁକ୍';

  @override
  String get careBackToProfile => 'ପ୍ରୋଫାଇଲକୁ ଫେରନ୍ତୁ';

  @override
  String get careBack => 'ପଛକୁ';

  @override
  String get careYourBooking => 'ଆପଣଙ୍କ ବୁକିଂ';

  @override
  String get careSummaryWhen => 'କେବେ';

  @override
  String get careNotChosenYet => 'ଏପର୍ଯ୍ୟନ୍ତ ବଛାଯାଇନାହିଁ';

  @override
  String get careSummaryConsultation => 'ପରାମର୍ଶ';

  @override
  String get careSummarySharing => 'ସେୟାରିଂ';

  @override
  String get careFindWebSubtitle =>
      'ମନୋରୋଗ ବିଶେଷଜ୍ଞ, ମନୋବିଜ୍ଞାନୀ ଏବଂ କାଉନସେଲର୍, ପ୍ରତ୍ୟେକ ଯାଞ୍ଚିତ। ପ୍ରତ୍ୟେକ ପ୍ରୋଫାଇଲ୍ କହେ ସେହି ବିଶେଷଜ୍ଞ କ\'ଣ କରିପାରନ୍ତି ଓ କ\'ଣ କରିପାରନ୍ତି ନାହିଁ।';

  @override
  String careFiltersCount(int count) {
    return 'ଫିଲ୍ଟର୍ · $count';
  }

  @override
  String carePreviewOf(String name) {
    return '$nameଙ୍କ ପ୍ରିଭ୍ୟୁ';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · $minutes ମିନିଟ୍';
  }

  @override
  String get careViewFullProfile => 'ପୂରା ପ୍ରୋଫାଇଲ୍ ଦେଖନ୍ତୁ';

  @override
  String get careNoPlanTitle => 'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି କେୟାର୍ ପ୍ଲାନ୍ ନାହିଁ';

  @override
  String get careNoPlanBody =>
      'ପରାମର୍ଶ ପରେ, ଜଣେ ମନୋରୋଗ ବିଶେଷଜ୍ଞ କିମ୍ବା ମନୋବିଜ୍ଞାନୀ ଏଠାରେ ଆପଣଙ୍କ ସହ ଏକ ପ୍ଲାନ୍ ସେୟାର୍ କରିପାରନ୍ତି।';

  @override
  String carePlanWebSubtitle(String name) {
    return '$nameଙ୍କ ଦ୍ୱାରା ଲିଖିତ। କେବଳ ପଢ଼ିବା ପାଇଁ: Mettafy ଆପଣଙ୍କୁ ଏହା ପାଳନ କରିବାରେ ସାହାଯ୍ୟ କରେ, କେବେ ବି ବଦଳାଏ ନାହିଁ।';
  }

  @override
  String get careWrittenByClinician => 'ଆପଣଙ୍କ କ୍ଲିନିସିଆନଙ୍କ ଦ୍ୱାରା ଲିଖିତ';

  @override
  String get careReadOnly => 'କେବଳ ପଢ଼ିବା ପାଇଁ';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · $date ରେ ଅପଡେଟ୍';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return 'କେବଳ $name ଏହି ପ୍ଲାନ୍ ବଦଳାଇପାରିବେ। Mettafy ଏବଂ AI ସାଥୀ ଆପଣଙ୍କୁ ଏହା ମନେ ପକାଇପାରନ୍ତି, କିନ୍ତୁ କେବେ ବି ବଦଳାନ୍ତି ନାହିଁ।';
  }

  @override
  String get careThePlan => 'ପ୍ଲାନ୍';

  @override
  String careInAuthorsWords(String name) {
    return '$nameଙ୍କ ଶବ୍ଦରେ';
  }

  @override
  String get careGoalsFourWeeks => 'ଆଗାମୀ ଚାରି ସପ୍ତାହର ଲକ୍ଷ୍ୟ';

  @override
  String get careFollowUpTasks => 'ଫଲୋ-ଅପ୍ କାମ';

  @override
  String careTasksDoneOf(int done, int total) {
    return 'ଆପଣଙ୍କ $total ମଧ୍ୟରୁ $done ସମ୍ପୂର୍ଣ୍ଣ';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {
      'true': ', ସମ୍ପୂର୍ଣ୍ଣ',
      'other': '',
    });
    return '$title, ଆପଣଙ୍କ ପାଇଁ, $due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return 'ଆପଣ · $due';
  }

  @override
  String careOpenTask(String title) {
    return '$title ଖୋଲନ୍ତୁ';
  }

  @override
  String careTaskTheirsSemantics(String title, String name, String due) {
    return '$title, $nameଙ୍କ ପାଇଁ, $due';
  }

  @override
  String careTaskNameDue(String name, String due) {
    return '$name · $due';
  }

  @override
  String get careTickingNote =>
      'କାମରେ ଟିକ୍ ଦେଲେ ଆପଣଙ୍କ ଅଗ୍ରଗତି ଟ୍ରାକ୍ ହୁଏ। ଏହା ପ୍ଲାନ୍ ବଦଳାଏ ନାହିଁ।';

  @override
  String get careNextReview => 'ପରବର୍ତ୍ତୀ ସମୀକ୍ଷା';

  @override
  String careReviewNotBooked(String when) {
    return '$when · ଏପର୍ଯ୍ୟନ୍ତ ବୁକ୍ ହୋଇନାହିଁ';
  }

  @override
  String careBookedFor(String when) {
    return '$when ପାଇଁ ବୁକ୍ ହୋଇଛି';
  }

  @override
  String get careFindATime => 'ଏକ ସମୟ ଖୋଜନ୍ତୁ';

  @override
  String get careBetweenSessions => 'ସେସନ୍ ମଝିରେ';

  @override
  String get careHelpNow => 'ଏବେ ସାହାଯ୍ୟ';

  @override
  String get careQuestionsAboutPlan =>
      'ପ୍ଲାନ୍ ବିଷୟରେ ପ୍ରଶ୍ନ ଅଛି? ଆପଣଙ୍କ ପରବର୍ତ୍ତୀ ପରାମର୍ଶରେ ପଚାରନ୍ତୁ।';

  @override
  String get careLeaveConsultationTitle => 'ପରାମର୍ଶ ଛାଡ଼ିବେ?';

  @override
  String careLeaveConsultationBody(String time) {
    return 'ଆପଣ $time ପର୍ଯ୍ୟନ୍ତ ଆପଣଙ୍କ ଆପଏଣ୍ଟମେଣ୍ଟରୁ ପୁଣି ଯୋଗ ଦେଇପାରିବେ।';
  }

  @override
  String get careStay => 'ରୁହନ୍ତୁ';

  @override
  String get careLeave => 'ଛାଡ଼ନ୍ତୁ';

  @override
  String get careYourCameraPreview => 'ଆପଣଙ୍କ କ୍ୟାମେରା ପ୍ରିଭ୍ୟୁ';

  @override
  String get careCameraNotAvailable => 'କ୍ୟାମେରା ଉପଲବ୍ଧ ନାହିଁ';

  @override
  String get careStartingCamera => 'ଆପଣଙ୍କ କ୍ୟାମେରା ଆରମ୍ଭ ହେଉଛି…';

  @override
  String get careCameraIsOff => 'କ୍ୟାମେରା ବନ୍ଦ ଅଛି';

  @override
  String get careCouldntConnect => 'ଆମେ ଆପଣଙ୍କୁ ସଂଯୋଗ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get careCameraNotWorkingTitle => 'ଆପଣଙ୍କ କ୍ୟାମେରା କାମ କରୁନାହିଁ';

  @override
  String careCameraNotWorkingBody(String name) {
    return 'ଏହା ଠିକ୍ କରୁଥିବା ବେଳେ ଆପଣ କେବଳ ଅଡିଓ ସହ ଯୋଗ ଦେଇପାରିବେ। $nameଙ୍କୁ ଜଣାଯିବ ଯେ ଆପଣ ଅଡିଓରେ ଅଛନ୍ତି।';
  }

  @override
  String get careCheckCameraMic => 'ଆପଣଙ୍କ କ୍ୟାମେରା ଓ ମାଇକ୍ରୋଫୋନ୍ ଯାଞ୍ଚ କରନ୍ତୁ';

  @override
  String get careReadyToJoin => 'ଯୋଗ ଦେବାକୁ ପ୍ରସ୍ତୁତ?';

  @override
  String get careDeviceCheckNote =>
      'କିଛି ରେକର୍ଡ କିମ୍ବା ପଠାଯାଏ ନାହିଁ। ଏହା କେବଳ ଆପଣଙ୍କ ଡିଭାଇସ୍ ଯାଞ୍ଚ କରେ।';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$nameଙ୍କ ସହ $when। ସେସନ୍ କେବେ ବି ରେକର୍ଡ ହୁଏ ନାହିଁ।';
  }

  @override
  String get careMicPickingUp => 'ମାଇକ୍ରୋଫୋନ୍ ଶବ୍ଦ ଧରୁଛି';

  @override
  String get careMicIsOff => 'ମାଇକ୍ରୋଫୋନ୍ ବନ୍ଦ ଅଛି';

  @override
  String get careMuteMic => 'ମାଇକ୍ରୋଫୋନ୍ ମ୍ୟୁଟ୍ କରନ୍ତୁ';

  @override
  String get careUnmuteMic => 'ମାଇକ୍ରୋଫୋନ୍ ଅନମ୍ୟୁଟ୍ କରନ୍ତୁ';

  @override
  String get careTurnCameraOff => 'କ୍ୟାମେରା ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get careTurnCameraOn => 'କ୍ୟାମେରା ଚାଲୁ କରନ୍ତୁ';

  @override
  String get careJoinWithAudio => 'ଅଡିଓ ସହ ଯୋଗ ଦିଅନ୍ତୁ';

  @override
  String get careTestCameraAgain => 'କ୍ୟାମେରା ପୁଣି ପରୀକ୍ଷା କରନ୍ତୁ';

  @override
  String get careEverythingWorks => 'ସବୁକିଛି କାମ କରୁଛି';

  @override
  String get careMyCameraNotWorking => 'ମୋ କ୍ୟାମେରା କାମ କରୁନାହିଁ';

  @override
  String get careClose => 'ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get careDeviceCheck => 'ଡିଭାଇସ୍ ଯାଞ୍ଚ';

  @override
  String get careVideoConsultation => 'ଭିଡିଓ ପରାମର୍ଶ';

  @override
  String get careNetGood => 'ଭଲ କନେକ୍ସନ୍';

  @override
  String get careNetWeak => 'ଦୁର୍ବଳ କନେକ୍ସନ୍';

  @override
  String get careNetReconnecting => 'ପୁଣି ସଂଯୋଗ ହେଉଛି';

  @override
  String carePrivateSessionElapsed(String clock) {
    return 'ଘରୋଇ ସେସନ୍, $clock ବିତିଲାଣି';
  }

  @override
  String get carePrivateSession => 'ଘରୋଇ ସେସନ୍';

  @override
  String carePrivateClock(String clock) {
    return 'ଘରୋଇ · $clock';
  }

  @override
  String get carePrivate => 'ଘରୋଇ';

  @override
  String careNetSemantics(String status) {
    return '$status। କନେକ୍ସନ୍ ବିବରଣୀ';
  }

  @override
  String careVideoOf(String name) {
    return '$nameଙ୍କ ଭିଡିଓ';
  }

  @override
  String carePeerLeft(String name) {
    return '$name କଲ୍ ଛାଡ଼ି ଚାଲିଗଲେ';
  }

  @override
  String carePeerTold(String name) {
    return '$nameଙ୍କୁ ଜଣାଇ ଦିଆଯାଇଛି ଯେ ଆପଣ ଏଠାରେ ଅଛନ୍ତି';
  }

  @override
  String get careConnecting => 'ସଂଯୋଗ ହେଉଛି…';

  @override
  String carePeerMutedCamOff(String name) {
    return '$name ମ୍ୟୁଟ୍ ଅଛନ୍ତି · କ୍ୟାମେରା ବନ୍ଦ';
  }

  @override
  String get careCameraOff => 'କ୍ୟାମେରା ବନ୍ଦ';

  @override
  String careStayHereRejoin(String name, String time) {
    return 'ଏଠାରେ ରୁହନ୍ତୁ: $name $time ପର୍ଯ୍ୟନ୍ତ ପୁଣି ଯୋଗ ଦେଇପାରିବେ।';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return 'ଆପଣ ୱେଟିଂ ରୁମରେ ଅଛନ୍ତି। $name ଆପଣଙ୍କୁ $time ରେ ଭିତରକୁ ଆଣିବେ।';
  }

  @override
  String get careYourCameraIsOff => 'ଆପଣଙ୍କ କ୍ୟାମେରା ବନ୍ଦ ଅଛି';

  @override
  String get careYou => 'ଆପଣ';

  @override
  String get careYouAreMuted => 'ଆପଣ ମ୍ୟୁଟ୍ ଅଛନ୍ତି';

  @override
  String get careCloseChat => 'ଚାଟ୍ ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get careOpenChat => 'ଚାଟ୍ ଖୋଲନ୍ତୁ';

  @override
  String get careLeaveConsultation => 'ପରାମର୍ଶ ଛାଡ଼ନ୍ତୁ';

  @override
  String get careLeaveWaitingRoom => 'ୱେଟିଂ ରୁମ୍ ଛାଡ଼ନ୍ତୁ';

  @override
  String get careSlowConnectionTitle => 'କନେକ୍ସନ୍ ଧୀର ଅଛି';

  @override
  String get careSlowConnectionBody =>
      'ଭିଡିଓ ଅଟକିପାରେ। ଦୁର୍ବଳ କନେକ୍ସନରେ କେବଳ ଅଡିଓ ଭଲ କାମ କରେ।';

  @override
  String get careAudioOnly => 'କେବଳ ଅଡିଓ';

  @override
  String get careOnAudio => 'ଅଡିଓରେ';

  @override
  String get careConnectionProblem => 'କନେକ୍ସନ୍ ସମସ୍ୟା';

  @override
  String careChatNotReady(String name) {
    return '$name ଯୋଗ ଦେବାର କିଛି ସମୟ ପରେ ଚାଟ୍ ସଂଯୋଗ ହୁଏ। ଟିକେ ପରେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';
  }

  @override
  String get careConnection => 'କନେକ୍ସନ୍';

  @override
  String get careNetGoodBody =>
      'ଆପଣଙ୍କ କନେକ୍ସନ୍ ଭଲ ଅଛି। ଭିଡିଓ ଓ ଅଡିଓ ସ୍ପଷ୍ଟ ହେବା ଉଚିତ।';

  @override
  String get careNetWeakBody =>
      'ଆପଣଙ୍କ କନେକ୍ସନ୍ ଧୀର ଅଛି। ଭିଡିଓ ଅଟକିପାରେ; କେବଳ ଅଡିଓକୁ ବଦଳାଇଲେ ସାଧାରଣତଃ ସାହାଯ୍ୟ ମିଳେ।';

  @override
  String get careNetReconnectingBody =>
      'କିଛି ସମୟ ପାଇଁ କନେକ୍ସନ୍ ଚାଲିଯାଇଥିଲା ଏବଂ ଆମେ ପୁଣି ସଂଯୋଗ କରୁଛୁ।';

  @override
  String get careSwitchToAudio => 'କେବଳ ଅଡିଓକୁ ବଦଳାନ୍ତୁ';

  @override
  String get careTurnVideoOn => 'ଭିଡିଓ ପୁଣି ଚାଲୁ କରନ୍ତୁ';

  @override
  String get careReconnectingEllipsis => 'ପୁଣି ସଂଯୋଗ ହେଉଛି…';

  @override
  String get careReconnectingBody =>
      'ଆପଣ ଏବେ ବି ସେସନରେ ଅଛନ୍ତି। ଏଥିରେ ସାଧାରଣତଃ କିଛି ସେକେଣ୍ଡ ଲାଗେ; ନଷ୍ଟ ହେଉଥିବା ସମୟ ଗଣାଯାଏ ନାହିଁ।';

  @override
  String get careLeaveInstead => 'ବଦଳରେ ଛାଡ଼ନ୍ତୁ';

  @override
  String careFeedbackTitle(String name) {
    return '$nameଙ୍କ ସହ ଆପଣଙ୍କ ସେସନ୍ କେମିତି ଥିଲା?';
  }

  @override
  String careFeedbackIntro(String name) {
    return 'ଆପଣଙ୍କ ଉତ୍ତର Mettafy କୁ ଯାଏ, ନାମ ସହ $nameଙ୍କୁ ନୁହେଁ।';
  }

  @override
  String get careFeedbackRatingGroup => 'ସେସନ୍ କେମିତି ଥିଲା';

  @override
  String get careFeedbackCommentLabel => 'ଆମକୁ କିଛି ଜଣାଇବାକୁ ଚାହାଁନ୍ତି କି?';

  @override
  String get careOptional => 'ଇଚ୍ଛାଧୀନ';

  @override
  String careFollowUpSuggested(String name) {
    return '$name ଦୁଇ ସପ୍ତାହରେ ଏକ ଫଲୋ-ଅପ୍ ପରାମର୍ଶ ଦେଇଛନ୍ତି';
  }

  @override
  String get careCarePlanUnderAppointments =>
      'ଆପଣଙ୍କ କେୟାର୍ ପ୍ଲାନ୍ ଆପଏଣ୍ଟମେଣ୍ଟ ତଳେ ଅଛି';

  @override
  String get careConcernSemantics =>
      'କିଛି ଠିକ୍ ଲାଗିଲା ନାହିଁ। କେୟାର୍ ଟିମକୁ ମୋ ସହ ଯୋଗାଯୋଗ କରିବାକୁ କୁହନ୍ତୁ';

  @override
  String get careConcernTitle => 'କିଛି ଠିକ୍ ଲାଗିଲା ନାହିଁ';

  @override
  String careConcernBody(String name) {
    return 'Mettafy ର କେୟାର୍ ଟିମ୍ ଆପଣଙ୍କ ସହ ଗୋପନରେ ଯୋଗାଯୋଗ କରିବେ। ଏହା କିଏ ଉଠାଇଲେ $nameଙ୍କୁ ଜଣାଯାଏ ନାହିଁ।';
  }

  @override
  String get careSendFeedback => 'ମତାମତ ପଠାନ୍ତୁ';

  @override
  String get careThankYou => 'ଧନ୍ୟବାଦ';

  @override
  String get careFeedbackThanksConcern =>
      'ଆମେ ଆପଣଙ୍କ ମତାମତ ପାଇଛୁ। କେୟାର୍ ଟିମର କେହି ଜଣେ ଏକ କାର୍ଯ୍ୟ ଦିବସ ମଧ୍ୟରେ ଆପଣଙ୍କ ସହ ଯୋଗାଯୋଗ କରିବେ।';

  @override
  String get careFeedbackThanks =>
      'ଆପଣଙ୍କ ମତାମତ Mettafy ରେ ଯତ୍ନକୁ ସୁରକ୍ଷିତ ଓ ଉପଯୋଗୀ ରଖିବାରେ ସାହାଯ୍ୟ କରେ।';

  @override
  String get careViewCarePlan => 'କେୟାର୍ ପ୍ଲାନ୍ ଦେଖନ୍ତୁ';

  @override
  String get careSkip => 'ଛାଡ଼ି ଦିଅନ୍ତୁ';

  @override
  String get careSkipFeedback => 'ମତାମତ ଛାଡ଼ି ଦିଅନ୍ତୁ';

  @override
  String get commonLoading => 'ଲୋଡ୍ ହେଉଛି';

  @override
  String get commonLoadFailedTitle => 'ଆମେ ଏହାକୁ ଲୋଡ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get commonLoadFailedBody =>
      'ଆପଣଙ୍କ କନେକ୍ସନ୍ ଯାଞ୍ଚ କରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get commonRetry => 'ପୁଣି ଚେଷ୍ଟା';

  @override
  String get commonClose => 'ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get commonCancel => 'ବାତିଲ୍';

  @override
  String get commonConfirm => 'ନିଶ୍ଚିତ କରନ୍ତୁ';

  @override
  String get commonCompanionTyping => 'ସାଥୀ ଲେଖୁଛି';

  @override
  String get commonScreenBeingBuilt => 'ଏହି ସ୍କ୍ରିନ୍ ଏବେ ତିଆରି ହେଉଛି।';

  @override
  String commonNumberCopied(String number) {
    return '$number କପି ହେଲା। ଆପଣଙ୍କ ଫୋନରୁ କଲ୍ କରନ୍ତୁ।';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return '$name · $number କପି ହେଲା। ଆପଣଙ୍କ ଫୋନରୁ କଲ୍ କରନ୍ତୁ।';
  }

  @override
  String get commonMoodPrompt => 'ଆପଣ ଏବେ କେମିତି ଅଛନ୍ତି?';

  @override
  String get commonGetHelpNow => 'ଏବେ ସାହାଯ୍ୟ ନିଅନ୍ତୁ';

  @override
  String get shellNotFoundGoStart => 'ଆରମ୍ଭକୁ ଯାଆନ୍ତୁ';

  @override
  String get shellNotFoundBackWorkspace => 'ଆପଣଙ୍କ ୱାର୍କସ୍ପେସକୁ ଫେରନ୍ତୁ';

  @override
  String get shellNotFoundBackAdmin => 'ଆଡମିନ୍ ଓଭରଭ୍ୟୁକୁ ଫେରନ୍ତୁ';

  @override
  String get shellNotFoundBackHome => 'ହୋମକୁ ଫେରନ୍ତୁ';

  @override
  String get shellNotFoundTitle => 'ଆମେ ସେହି ପୃଷ୍ଠା ପାଇଲୁ ନାହିଁ';

  @override
  String get shellNotFoundBody =>
      'ଲିଙ୍କଟି ପୁରୁଣା କିମ୍ବା ଭୁଲ ଟାଇପ୍ ହୋଇଥାଇପାରେ। ଆପଣ ସେଭ୍ କରିଥିବା କିଛି ପ୍ରଭାବିତ ହୋଇନାହିଁ।';

  @override
  String get shellOpenCompanion => 'AI ସାଥୀ ଖୋଲନ୍ତୁ';

  @override
  String get commonCategoryYoga => 'ଯୋଗ';

  @override
  String get commonCategoryYogaLong => 'ଯୋଗ ଏବଂ ହାଲୁକା ବ୍ୟାୟାମ';

  @override
  String get commonCategoryMeditation => 'ଧ୍ୟାନ';

  @override
  String get commonCategoryBreathing => 'ଶ୍ୱାସ ଅଭ୍ୟାସ';

  @override
  String get commonCategorySleep => 'ନିଦ';

  @override
  String get commonCategorySleepLong => 'ନିଦ ପାଇଁ ସହାୟତା';

  @override
  String get commonCategoryStress => 'ଚାପ';

  @override
  String get commonCategoryStressLong => 'ଚାପ ନିୟନ୍ତ୍ରଣ';

  @override
  String get commonCategoryActivation => 'ସକ୍ରିୟତା';

  @override
  String get commonCategoryActivationLong => 'ଆଚରଣଗତ ସକ୍ରିୟତା';

  @override
  String get commonCategoryReflection => 'ଚିନ୍ତନ';

  @override
  String get commonCategoryReflectionLong => 'ଚିନ୍ତନ ଏବଂ ଜର୍ଣ୍ଣାଲ୍ ଲେଖା';

  @override
  String get commonCategoryLearning => 'ଶିକ୍ଷା';

  @override
  String get commonCategoryLearningLong => 'ଜୀବନଶୈଳୀ ଶିକ୍ଷା';

  @override
  String get commonSlotMorning => 'ସକାଳ';

  @override
  String get commonSlotMidday => 'ମଧ୍ୟାହ୍ନ';

  @override
  String get commonSlotAfternoon => 'ଅପରାହ୍ନ';

  @override
  String get commonSlotEvening => 'ସନ୍ଧ୍ୟା';

  @override
  String get commonSlotBeforeSleep => 'ଶୋଇବା ପୂର୍ବରୁ';

  @override
  String get commonFormatVideo => 'ଭିଡିଓ';

  @override
  String get commonFormatAudioTranscript => 'ଟ୍ରାନ୍ସକ୍ରିପ୍ଟ ସହିତ ଅଡିଓ';

  @override
  String get commonFormatGuided => 'ଗାଇଡେଡ୍';

  @override
  String commonActivityMeta(int minutes, String format) {
    return '$minutes ମିନିଟ୍ · $format';
  }

  @override
  String get commonProPsychiatrist => 'ମନୋରୋଗ ବିଶେଷଜ୍ଞ';

  @override
  String get commonProPsychiatristScope =>
      'ମୂଲ୍ୟାଙ୍କନ, ରୋଗ ନିର୍ଣ୍ଣୟ ଏବଂ ଔଷଧ ଲେଖିପାରନ୍ତି।';

  @override
  String get commonProClinicalPsychologist => 'କ୍ଲିନିକାଲ୍ ସାଇକୋଲୋଜିଷ୍ଟ';

  @override
  String get commonProClinicalPsychologistScope =>
      'ମୂଲ୍ୟାଙ୍କନ ଏବଂ ମନସ୍ତାତ୍ତ୍ୱିକ ଥେରାପି ଦେଇପାରନ୍ତି।';

  @override
  String get commonProCounsellingPsychologist => 'କାଉନସେଲିଂ ସାଇକୋଲୋଜିଷ୍ଟ';

  @override
  String get commonProCounsellingPsychologistScope =>
      'କଥାବାର୍ତ୍ତା ଥେରାପି ଏବଂ ସଂରଚିତ ସହାୟତା।';

  @override
  String get commonProCounsellor => 'କାଉନସେଲର୍';

  @override
  String get commonProCounsellorScope =>
      'ଦୈନନ୍ଦିନ ଅସୁବିଧା ପାଇଁ କଥାବାର୍ତ୍ତା ସହାୟତା।';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => 'ଭିଡିଓ';

  @override
  String get commonModeAudio => 'ଅଡିଓ';

  @override
  String get commonModeInPerson => 'ସାମ୍ନାସାମ୍ନି';

  @override
  String get commonModeChat => 'ଚାଟ୍';

  @override
  String get commonMoodRough => 'ବହୁତ ଖରାପ';

  @override
  String get commonMoodLow => 'ଦୁର୍ବଳ';

  @override
  String get commonMoodOkay => 'ଠିକ୍ ଅଛି';

  @override
  String get commonMoodGood => 'ଭଲ';

  @override
  String get commonMoodGreat => 'ବହୁତ ଭଲ';

  @override
  String get commonBandTypical => 'ସାଧାରଣ ସୀମା';

  @override
  String get commonBandMild => 'କିଛି ଲକ୍ଷଣ';

  @override
  String get commonBandElevated => 'ଟିକେ ଧ୍ୟାନ ଦେବା ଦରକାର';

  @override
  String get shellNavHome => 'ହୋମ୍';

  @override
  String get shellNavExplore => 'ଖୋଜନ୍ତୁ';

  @override
  String get shellNavAssess => 'ମୂଲ୍ୟାଙ୍କନ';

  @override
  String get shellNavInsights => 'ଅନ୍ତର୍ଦୃଷ୍ଟି';

  @override
  String get shellNavProfile => 'ପ୍ରୋଫାଇଲ୍';

  @override
  String get shellNavMyWellness => 'ମୋ ସୁସ୍ଥତା';

  @override
  String get shellNavAssessments => 'ମୂଲ୍ୟାଙ୍କନ';

  @override
  String get shellNavAiCompanion => 'AI ସାଥୀ';

  @override
  String get shellNavDailyRoutine => 'ଦୈନିକ ରୁଟିନ୍';

  @override
  String get shellNavYogaMeditation => 'ଯୋଗ ଓ ଧ୍ୟାନ';

  @override
  String get shellNavBreathing => 'ଶ୍ୱାସ ଅଭ୍ୟାସ';

  @override
  String get shellNavSleepStress => 'ନିଦ ଓ ଚାପ';

  @override
  String get shellNavProgressInsights => 'ପ୍ରଗତି ଓ ଅନ୍ତର୍ଦୃଷ୍ଟି';

  @override
  String get shellNavFindProfessional => 'ବିଶେଷଜ୍ଞ ଖୋଜନ୍ତୁ';

  @override
  String get shellNavAppointments => 'ଆପଏଣ୍ଟମେଣ୍ଟ';

  @override
  String get shellNavResources => 'ସମ୍ବଳ';

  @override
  String get shellNavSettings => 'ସେଟିଂସ୍';

  @override
  String get shellNavOverview => 'ଓଭରଭ୍ୟୁ';

  @override
  String get shellNavMyClients => 'ମୋ କ୍ଲାଏଣ୍ଟ';

  @override
  String get shellNavClientInsights => 'କ୍ଲାଏଣ୍ଟ ଅନ୍ତର୍ଦୃଷ୍ଟି';

  @override
  String get shellNavClinicalNotes => 'କ୍ଲିନିକାଲ୍ ନୋଟ୍';

  @override
  String get shellNavCarePlans => 'କେୟାର ପ୍ଲାନ୍';

  @override
  String get shellNavMessages => 'ମେସେଜ୍';

  @override
  String get shellNavAvailability => 'ଉପଲବ୍ଧତା';

  @override
  String get shellNavReports => 'ରିପୋର୍ଟ';

  @override
  String get shellNavUsers => 'ୟୁଜର୍';

  @override
  String get shellNavProfessionals => 'ବିଶେଷଜ୍ଞ';

  @override
  String get shellNavClinicalContent => 'କ୍ଲିନିକାଲ୍ ବିଷୟବସ୍ତୁ';

  @override
  String get shellNavAssessmentInstruments => 'ମୂଲ୍ୟାଙ୍କନ ଉପକରଣ';

  @override
  String get shellNavWellnessLibrary => 'ସୁସ୍ଥତା ଲାଇବ୍ରେରୀ';

  @override
  String get shellNavAiGovernance => 'AI ପରିଚାଳନା';

  @override
  String get shellNavSafetyEvents => 'ସୁରକ୍ଷା ଘଟଣା';

  @override
  String get shellNavSubscriptions => 'ସବସ୍କ୍ରିପସନ୍';

  @override
  String get shellNavPayments => 'ପେମେଣ୍ଟ';

  @override
  String get shellNavAnalytics => 'ଆନାଲିଟିକ୍ସ';

  @override
  String get shellNavAuditLogs => 'ଅଡିଟ୍ ଲଗ୍';

  @override
  String get shellNavPrimary => 'ମୁଖ୍ୟ';

  @override
  String get shellNavMain => 'ମୁଖ୍ୟ ମେନୁ';

  @override
  String get shellSearchHint => 'ସେସନ୍, ଫଳାଫଳ, ଲୋକଙ୍କୁ ଖୋଜନ୍ତୁ';

  @override
  String get shellSearchHintAdmin => 'ଲୋକ, ବିଷୟବସ୍ତୁ, ଘଟଣା ଖୋଜନ୍ତୁ';

  @override
  String get shellSearchHintPro => 'କ୍ଲାଏଣ୍ଟ, ନୋଟ୍, ଆପଏଣ୍ଟମେଣ୍ଟ ଖୋଜନ୍ତୁ';

  @override
  String get shellSwitchTheme => 'ଥିମ୍ ବଦଳାନ୍ତୁ';

  @override
  String get shellNotifications => 'ବିଜ୍ଞପ୍ତି';

  @override
  String get shellYourProfile => 'ଆପଣଙ୍କ ପ୍ରୋଫାଇଲ୍';

  @override
  String get shellUrgentHelp => 'ଜରୁରୀ ସାହାଯ୍ୟ';

  @override
  String get shellRoleAdmin => 'ଆଡମିନ୍';

  @override
  String get shellRoleProfessional => 'ବିଶେଷଜ୍ଞ';

  @override
  String get commonSignOut => 'ସାଇନ୍ ଆଉଟ୍';

  @override
  String get apiOffline =>
      'ଆପଣ ଅଫଲାଇନ୍ ଅଛନ୍ତି କିମ୍ବା ସର୍ଭର ସହିତ ଯୋଗାଯୋଗ ହୋଇପାରୁନାହିଁ।';

  @override
  String get apiTimeout =>
      'ଏଥିରେ ସାଧାରଣ ଅପେକ୍ଷା ଅଧିକ ସମୟ ଲାଗୁଛି। ଟିକେ ପରେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get apiForbidden => 'ଏଥିରେ ଆପଣଙ୍କର ଆକ୍ସେସ୍ ନାହିଁ।';

  @override
  String get apiNotFound => 'ଆମେ ତାହା ପାଇଲୁ ନାହିଁ।';

  @override
  String get apiServerError =>
      'ଆମ ପକ୍ଷରୁ କିଛି ଭୁଲ ହୋଇଗଲା। ଟିକେ ପରେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get apiGenericError => 'କିଛି ଭୁଲ ହୋଇଗଲା। ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get flagCompanionPausedTitle => 'AI ସାଥୀ ବିରତ ଅଛି';

  @override
  String get flagCompanionPausedBody =>
      'ଆମେ କିଛି ସମୟ ପାଇଁ ସାଥୀକୁ ବିରତ କରିଛୁ। ଆପଣଙ୍କ କଥାବାର୍ତ୍ତା ସୁରକ୍ଷିତ ଅଛି। ଶ୍ୱାସ ଅଭ୍ୟାସ, ଅଭ୍ୟାସ ଏବଂ ଚେକ୍-ଇନ୍ ସବୁ ଏବେ ବି କାମ କରୁଛି।';

  @override
  String get flagCapturePausedTitle => 'ଭିଡିଓ ଚେକ୍-ଇନ୍ ବିରତ ଅଛି';

  @override
  String get flagCapturePausedBody =>
      'ଆମେ କିଛି ସମୟ ପାଇଁ ଭିଡିଓ ଚେକ୍-ଇନ୍ ବିରତ କରିଛୁ। ଆଜି ଲିଖିତ ଚେକ୍-ଇନ୍ ମଧ୍ୟ ସମାନ ଭାବେ କାମ କରିବ।';

  @override
  String get flagVideoCallsPausedTitle => 'ଭିଡିଓ ପରାମର୍ଶ ବିରତ ଅଛି';

  @override
  String get flagVideoCallsPausedBody =>
      'ଆମେ କିଛି ସମୟ ପାଇଁ ଭିଡିଓ ପରାମର୍ଶ ବିରତ କରିଛୁ। ଆପଣଙ୍କ ଆପଏଣ୍ଟମେଣ୍ଟ ପ୍ରଭାବିତ ହୋଇନାହିଁ: କିପରି ଦେଖା ହେବ ସେ ବିଷୟରେ ଆପଣଙ୍କ ବିଶେଷଜ୍ଞ ଯୋଗାଯୋଗ କରିବେ।';

  @override
  String get flagBookingPausedTitle => 'ନୂଆ ବୁକିଂ ବିରତ ଅଛି';

  @override
  String get flagBookingPausedBody =>
      'ଆମେ କିଛି ସମୟ ପାଇଁ ନୂଆ ବୁକିଂ ବିରତ କରିଛୁ। ଆପଣଙ୍କ ପୂର୍ବରୁ ଥିବା ଆପଏଣ୍ଟମେଣ୍ଟ ଅପରିବର୍ତ୍ତିତ ଅଛି।';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\nଯଦି ଆପଣଙ୍କୁ ଏବେ ସାହାଯ୍ୟ ଦରକାର, ସହାୟତା ସବୁବେଳେ ଉପଲବ୍ଧ।';
  }

  @override
  String callChatWith(String name) {
    return '$name ଙ୍କ ସହିତ ଚାଟ୍';
  }

  @override
  String get callChat => 'ଚାଟ୍';

  @override
  String get callCloseChat => 'ଚାଟ୍ ବନ୍ଦ କରନ୍ତୁ';

  @override
  String callChatPrivacy(String name) {
    return 'କେବଳ ଆପଣ ଏବଂ $name ଏହି ମେସେଜ୍ ଦେଖିପାରିବେ। ଏଗୁଡ଼ିକ ସେଭ୍ ହୁଏ ନାହିଁ।';
  }

  @override
  String get callChatEmpty =>
      'କହିବା ଅପେକ୍ଷା ଲେଖିବା ସହଜ ଲାଗିଲେ ଏଠାରେ ଟାଇପ୍ କରନ୍ତୁ।';

  @override
  String get callWriteMessage => 'ମେସେଜ୍ ଲେଖନ୍ତୁ';

  @override
  String get callSendMessage => 'ମେସେଜ୍ ପଠାନ୍ତୁ';

  @override
  String get callMicUnavailable =>
      'ଆମେ ଆପଣଙ୍କ ମାଇକ୍ରୋଫୋନ୍ ପାଇପାରୁନାହିଁ। ବ୍ରାଉଜର କିମ୍ବା ଆପ୍ ଏହାକୁ ବ୍ୟବହାର କରିପାରିବ କି ନାହିଁ ଯାଞ୍ଚ କରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get callStartFailed =>
      'ଏହି ଡିଭାଇସରେ ଆମେ କଲ୍ ଆରମ୍ଭ କରିପାରିଲୁ ନାହିଁ। ଦୟାକରି ପୁଣି ଯୋଗ ଦେବାକୁ ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get callConnectionLost =>
      'କନେକ୍ସନ୍ ଚାଲିଗଲା। ବାହାରି ପୁଣି ଯୋଗ ଦିଅନ୍ତୁ, କିମ୍ବା ଆପଣଙ୍କ ଇଣ୍ଟରନେଟ୍ ଯାଞ୍ଚ କରନ୍ତୁ।';

  @override
  String get commonShowPassword => 'ପାସୱାର୍ଡ ଦେଖାନ୍ତୁ';

  @override
  String get commonHidePassword => 'ପାସୱାର୍ଡ ଲୁଚାନ୍ତୁ';

  @override
  String get commonSearch => 'ଖୋଜନ୍ତୁ';

  @override
  String get commonBack => 'ପଛକୁ';

  @override
  String get commonBreadcrumb => 'ବ୍ରେଡକ୍ରମ୍ବ';

  @override
  String commonRemoveItem(String item) {
    return '$item କାଢ଼ନ୍ତୁ';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$duration ମଧ୍ୟରୁ $position';
  }

  @override
  String get commonAiCompanion => 'AI ସାଥୀ';

  @override
  String commonStepOf(int current, int total) {
    return '$total ମଧ୍ୟରୁ ପଦକ୍ଷେପ $current';
  }

  @override
  String get compSourceReviewed =>
      'Mettafy ପାଇଁ ଲେଖାଯାଇଥିବା ସାଧାରଣ ସୁସ୍ଥତା ସୂଚନା · ଡାକ୍ତରୀ ପରାମର୍ଶ ନୁହେଁ';

  @override
  String get compSourceFallback => 'ଉତ୍ସ';

  @override
  String get compTopicDifficultDay => 'ଏକ କଷ୍ଟକର ଦିନ';

  @override
  String get compTopicDifficultDayOpener => 'ଆଜି କାମରେ ମୋର ଦିନଟା କଷ୍ଟକର ଥିଲା।';

  @override
  String get compTopicSleep => 'ନିଦରେ ଅସୁବିଧା';

  @override
  String get compTopicSleepOpener => 'ମୋତେ ନିଦ ହେବାରେ ଅସୁବିଧା ହେଉଛି।';

  @override
  String get compTopicWorry => 'ଏକ ଚିନ୍ତା ଯାହା ଯାଉନାହିଁ';

  @override
  String get compTopicWorryOpener => 'ମୋ ମନରୁ ଗୋଟିଏ ଚିନ୍ତା କିଛିତେ ଯାଉନାହିଁ।';

  @override
  String get compTopicLow => 'ମନ ଖରାପ ଲାଗୁଛି';

  @override
  String get compTopicLowOpener => 'ମୋର ମନ ଖରାପ ଲାଗୁଛି।';

  @override
  String get compTopicGood => 'କିଛି ଭଲ ଘଟିଲା';

  @override
  String get compTopicGoodOpener => 'ଆଜି କିଛି ଭଲ ଘଟିଲା।';

  @override
  String get compTopicUnsure => 'କେଉଁଠୁ ଆରମ୍ଭ କରିବି ଜାଣିନି';

  @override
  String get compTopicUnsureOpener => 'ମୁଁ କେଉଁଠୁ ଆରମ୍ଭ କରିବି ଜାଣିନି।';

  @override
  String get compPromptCantSwitchOff => 'ଆଜି ରାତିରେ ମୋ ମନ ଶାନ୍ତ ହେଉନାହିଁ';

  @override
  String get compPromptPlanTomorrow => 'କାଲି ପାଇଁ ଯୋଜନା କରିବାରେ ସାହାଯ୍ୟ କର';

  @override
  String get compPromptFeelingLow => 'ମୋର ଟିକେ ମନ ଖରାପ ଲାଗୁଛି';

  @override
  String get compPromptTellMore => 'ଆଉ ଟିକେ କୁହ';

  @override
  String get compPromptGuideMe => 'ମୋତେ ଧାପେ ଧାପେ ବାଟ ଦେଖାଅ';

  @override
  String get compPromptSomethingElse => 'ଅନ୍ୟ କିଛି';

  @override
  String get compReflect1 => 'ଆଜିର ଦିନକୁ ଆପଣ କିଛି ଶବ୍ଦରେ କିପରି ବର୍ଣ୍ଣନା କରିବେ?';

  @override
  String get compReflect2 =>
      'ଆଜିର ଏମିତି କେଉଁ କଥା ଅଛି ଯାହା ଏବେ ବି ଆପଣଙ୍କ ମନରେ ଅଛି?';

  @override
  String get compReflect3 =>
      'ଏମିତି ଅନୁଭବ କରୁଥିବା ଜଣେ ବନ୍ଧୁଙ୍କୁ ଆପଣ କ\'ଣ କହିବେ?';

  @override
  String get compReflect4 => 'କାଲି ସାହାଯ୍ୟ କରିପାରୁଥିବା ଗୋଟିଏ ଛୋଟ କଥା କ\'ଣ?';

  @override
  String get compMoodTense => 'ଟେନସନ୍‌ରେ';

  @override
  String get compMoodTired => 'କ୍ଲାନ୍ତ';

  @override
  String get compMoodFlat => 'ନିରସ';

  @override
  String get compMoodRestless => 'ଅସ୍ଥିର';

  @override
  String get compMoodHopeful => 'ଆଶାବାଦୀ';

  @override
  String get compMoodCalm => 'ଶାନ୍ତ';

  @override
  String get compToday => 'ଆଜି';

  @override
  String get compYesterday => 'ଗତକାଲି';

  @override
  String get compConversationFallback => 'କଥାବାର୍ତ୍ତା';

  @override
  String get compVoiceIdleTitle => 'ଆପଣ ପ୍ରସ୍ତୁତ ହେଲେ ମୁଁ ପ୍ରସ୍ତୁତ';

  @override
  String get compVoiceIdleCaption => 'ଆପଣ ଯାହା କହିବେ ତଳେ ଟାଇପ୍ କରନ୍ତୁ।';

  @override
  String get compVoiceMicUnavailable => 'କଥା କହିବା ସୁବିଧା ଏବେ ଉପଲବ୍ଧ ନାହିଁ';

  @override
  String get compVoiceListeningTitle => 'ଶୁଣୁଛି';

  @override
  String get compVoiceListeningCaption => 'ଶୁଣୁଛି।';

  @override
  String get compVoiceProcessingTitle => 'ଭାବୁଛି';

  @override
  String get compVoiceProcessingCaption => 'ଟିକେ ଅପେକ୍ଷା କରନ୍ତୁ।';

  @override
  String get compVoiceMute => 'ମାଇକ୍ରୋଫୋନ୍ ମ୍ୟୁଟ୍ କରନ୍ତୁ';

  @override
  String get compVoiceSpeakingTitle => 'କହୁଛି';

  @override
  String get compVoiceSpeakingCaption => 'ଉତ୍ତର ଏଠାରେ କ୍ୟାପସନ୍ ଭାବେ ଦେଖାଯାଏ।';

  @override
  String get compVoiceInterrupt => 'ବାଧା ଦେଇ କୁହନ୍ତୁ';

  @override
  String get compVoiceMutedTitle => 'ଆପଣ ମ୍ୟୁଟ୍ ଅଛନ୍ତି';

  @override
  String get compVoiceMutedCaption =>
      'ସାଥୀ ଆପଣଙ୍କୁ ଶୁଣିପାରୁନାହିଁ। ଅନମ୍ୟୁଟ୍ କରିବାକୁ ମାଇକ୍ରୋଫୋନରେ ଟ୍ୟାପ୍ କରନ୍ତୁ।';

  @override
  String get compVoiceUnmute => 'ମାଇକ୍ରୋଫୋନ୍ ଅନମ୍ୟୁଟ୍ କରନ୍ତୁ';

  @override
  String get compVoiceErrorTitle => 'ମୁଁ ତାହା ଶୁଣିପାରିଲି ନାହିଁ';

  @override
  String get compVoiceErrorCaption => 'ଅଡିଓରେ ଏକ ସମସ୍ୟା ହେଲା। କିଛି ହଜିନାହିଁ।';

  @override
  String get compVoiceTryAgain => 'ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ';

  @override
  String get compVoiceDisconnectedTitle => 'କନେକ୍ସନ୍ ଚାଲିଗଲା';

  @override
  String get compVoiceDisconnectedCaption =>
      'ଏ ପର୍ଯ୍ୟନ୍ତର କଥାବାର୍ତ୍ତା ସେଭ୍ ହୋଇଛି। ଆପଣ ପୁଣି କନେକ୍ଟ କରିପାରିବେ କିମ୍ବା ଟାଇପ୍ କରି ଜାରି ରଖିପାରିବେ।';

  @override
  String get compVoiceReconnect => 'ପୁଣି କନେକ୍ଟ କରନ୍ତୁ';

  @override
  String get compVoiceModeIdle => 'ନିଷ୍କ୍ରିୟ';

  @override
  String get compVoiceModeListening => 'ଶୁଣୁଛି';

  @override
  String get compVoiceModeProcessing => 'ପ୍ରକ୍ରିୟାକରଣ';

  @override
  String get compVoiceModeSpeaking => 'କହୁଛି';

  @override
  String get compVoiceModeMuted => 'ମ୍ୟୁଟ୍';

  @override
  String get compVoiceModeError => 'ତ୍ରୁଟି';

  @override
  String get compVoiceModeDisconnected => 'ବିଚ୍ଛିନ୍ନ';

  @override
  String get compVoiceTextOnlyNotice =>
      'କଥା କହିବା ସୁବିଧା ଏବେ ଚାଲୁ ହୋଇନାହିଁ। ଆପଣ ଯାହା କହିବେ ତଳେ ଟାଇପ୍ କରନ୍ତୁ; ଉତ୍ତର କ୍ୟାପସନ୍ ଭାବେ ଦେଖାଯିବ।';

  @override
  String get compVoiceGreeting =>
      'ନମସ୍କାର। ଆପଣ ପ୍ରସ୍ତୁତ ହେଲେ, ଆପଣଙ୍କ ମନରେ କ\'ଣ ଅଛି ମୋତେ କୁହନ୍ତୁ।';

  @override
  String get compVoiceNeedsConsent =>
      'AI ବ୍ୟବହାର କରିବା ପାଇଁ ସାଥୀକୁ ପ୍ରଥମେ ଆପଣଙ୍କ ଅନୁମତି ଦରକାର। ଅନୁମତି ଦେବାକୁ ଟାଇପ୍ କରନ୍ତୁ ଟ୍ୟାପ୍ କରନ୍ତୁ।';

  @override
  String get compVoiceNothingLost =>
      'କିଛି ହଜିନାହିଁ। ଟିକେ ପରେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get compSourceSheetTitle => 'ଉତ୍ସ';

  @override
  String get compExplainsTitle => 'ସାଥୀ ବୁଝାଏ, ରୋଗ ନିର୍ଣ୍ଣୟ କରେ ନାହିଁ';

  @override
  String get compExplainsBody =>
      'ଉତ୍ତରଗୁଡ଼ିକ ଅନୁମୋଦିତ ଉତ୍ସରୁ ନିଆଯାଏ ଏବଂ AI ଦ୍ୱାରା ଲେଖାଯାଏ। କେବଳ ଜଣେ ଯୋଗ୍ୟ ବିଶେଷଜ୍ଞ ରୋଗ ନିର୍ଣ୍ଣୟ କିମ୍ବା ଚିକିତ୍ସା ପରାମର୍ଶ ଦେଇପାରିବେ।';

  @override
  String get compUrgentHelp => 'ଜରୁରୀ ସାହାଯ୍ୟ';

  @override
  String compUrgentBody(String crisisLine) {
    return 'ଯଦି ଆପଣ ଅସୁରକ୍ଷିତ କିମ୍ବା ସଙ୍କଟରେ ଅଛନ୍ତି, ଆପଣଙ୍କୁ ଅପେକ୍ଷା କରିବାକୁ ପଡ଼ିବ ନାହିଁ। ସ୍ଥାନୀୟ ଜରୁରୀକାଳୀନ ସେବା ସହିତ ଯୋଗାଯୋଗ କରନ୍ତୁ, କିମ୍ବା $crisisLine କୁ କଲ୍ କରନ୍ତୁ। ସେମାନେ ଦିନରାତି ଉତ୍ତର ଦିଅନ୍ତି, ମାଗଣା ଏବଂ ଗୋପନୀୟ।';
  }

  @override
  String get compUrgentAiNote =>
      'ସାଥୀ ଏକ AI ଏବଂ ଆପଣଙ୍କ ପାଖକୁ ସାହାଯ୍ୟ ପଠାଇପାରିବ ନାହିଁ।';

  @override
  String get compOpenHelpNow => 'ଏବେ ସାହାଯ୍ୟ ଖୋଲନ୍ତୁ';

  @override
  String get compTalkToProfessional => 'ଜଣେ ବିଶେଷଜ୍ଞଙ୍କ ସହିତ କଥା ହୁଅନ୍ତୁ';

  @override
  String get compMenuTitle => 'କଥାବାର୍ତ୍ତା ଏବଂ ଗୋପନୀୟତା';

  @override
  String get compPrivateConversation => 'ଗୋପନୀୟ କଥାବାର୍ତ୍ତା';

  @override
  String get compPrivateOn =>
      'ଚାଲୁ: ଏହି କଥାବାର୍ତ୍ତା ସେଭ୍ ହୁଏ ନାହିଁ ଏବଂ କୌଣସି ସାରାଂଶ ରଖାଯାଏ ନାହିଁ।';

  @override
  String get compPrivateOff =>
      'ବନ୍ଦ: ଆପଣଙ୍କ ଇତିହାସରେ ସେଭ୍ ହୁଏ, କେବଳ ଆପଣ ଦେଖିପାରିବେ।';

  @override
  String get compConversationHistory => 'କଥାବାର୍ତ୍ତା ଇତିହାସ';

  @override
  String get compNewConversation => 'ନୂଆ କଥାବାର୍ତ୍ତା';

  @override
  String get compEndSummarise => 'ଶେଷ କରି ସାରାଂଶ କରନ୍ତୁ';

  @override
  String get compShownOnceDiscarded => 'ଥରେ ଦେଖାଯାଏ, ତା\'ପରେ ହଟାଇଦିଆଯାଏ';

  @override
  String get compDeleteThisConversation => 'ଏହି କଥାବାର୍ତ୍ତା ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get compConversationDeleted => 'କଥାବାର୍ତ୍ତା ଡିଲିଟ୍ ହେଲା';

  @override
  String get compDeleteAllTitle => 'ସବୁ କଥାବାର୍ତ୍ତା ଡିଲିଟ୍ କରିବେ?';

  @override
  String get compDeleteOneTitle => 'ଏହି କଥାବାର୍ତ୍ତା ଡିଲିଟ୍ କରିବେ?';

  @override
  String get compDeleteAllBody =>
      'ପ୍ରତ୍ୟେକ କଥାବାର୍ତ୍ତା ଏବଂ ସାରାଂଶ ଆପଣଙ୍କ ଆକାଉଣ୍ଟରୁ ତୁରନ୍ତ ହଟାଇଦିଆଯିବ। ଏହାକୁ ଫେରାଇହେବ ନାହିଁ।';

  @override
  String get compDeleteOneBody =>
      'ମେସେଜ୍ ଏବଂ ଯେକୌଣସି ସାରାଂଶ ଆପଣଙ୍କ ଆକାଉଣ୍ଟରୁ ତୁରନ୍ତ ହଟାଇଦିଆଯିବ। ଏହାକୁ ଫେରାଇହେବ ନାହିଁ।';

  @override
  String get compDeleteAll => 'ସବୁ ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get compDelete => 'ଡିଲିଟ୍';

  @override
  String get compStopSharing => 'ସାରାଂଶ ସେୟାର୍ କରିବା ବନ୍ଦ କରନ୍ତୁ';

  @override
  String compShareWith(String name) {
    return '$name ଙ୍କ ସହିତ ସାରାଂଶ ସେୟାର୍ କରନ୍ତୁ';
  }

  @override
  String get compYourProfessional => 'ଆପଣଙ୍କ ବିଶେଷଜ୍ଞ';

  @override
  String get compSharedSubtitle =>
      'ଆପଣଙ୍କ ବିଶେଷଜ୍ଞ ଏହି ସାରାଂଶ ଦେଖିପାରିବେ, ମେସେଜ୍ ନୁହେଁ।';

  @override
  String get compShareSubtitle => 'କେବଳ ସାରାଂଶ ସେୟାର୍ ହୁଏ, ମେସେଜ୍ କେବେ ନୁହେଁ।';

  @override
  String get compShareNeedsSummary =>
      'କେବଳ ସେଭ୍ ହୋଇଥିବା ସାରାଂଶ ସେୟାର୍ କରାଯାଇପାରିବ। ପ୍ରଥମେ କଥାବାର୍ତ୍ତା ଶେଷ କରି ସାରାଂଶ କରନ୍ତୁ।';

  @override
  String get compSharingStopped => 'ସେୟାର୍ କରିବା ବନ୍ଦ ହେଲା';

  @override
  String get compSummaryShared => 'ସାରାଂଶ ସେୟାର୍ ହେଲା';

  @override
  String get compDeleteConversation => 'କଥାବାର୍ତ୍ତା ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get compPreviewStateTitle => 'ସାଥୀ ସ୍ଥିତିର ପ୍ରିଭ୍ୟୁ';

  @override
  String get compPrevIntro => 'ପରିଚୟ';

  @override
  String get compPrevStreaming => 'ଆସୁଥିବା ଉତ୍ତର';

  @override
  String get compPrevStreamingDesc => 'ଟାଇପିଂ ବିନ୍ଦୁ, ତା\'ପରେ ଶବ୍ଦ ଆସେ';

  @override
  String get compPrevFailed => 'ଉତ୍ତର ବିଫଳ';

  @override
  String get compPrevFailedDesc =>
      'ଅଫଲାଇନ୍ କିମ୍ବା ପ୍ରୋଭାଇଡର ତ୍ରୁଟି, ପୁଣି ଚେଷ୍ଟା ସହିତ';

  @override
  String get compPrevSafety => 'ସୁରକ୍ଷା ସୂଚନା';

  @override
  String get compPrevSafetyDesc => 'ମେସେଜ୍‌ରେ ସୁରକ୍ଷା ଚିନ୍ତା ଥିଲେ ଦେଖାଯାଏ';

  @override
  String get compPrevNewDesc => 'ପରାମର୍ଶିତ ପ୍ରମ୍ପ୍ଟ ସହିତ ଖାଲି ଚାଟ୍';

  @override
  String get compPrevPrivateDesc => 'ଇତିହାସରେ ସେଭ୍ ହୁଏ ନାହିଁ';

  @override
  String get compPrevTopics => 'ପରାମର୍ଶିତ ବିଷୟ';

  @override
  String get compPrevReflectDesc => '4ଟି ପ୍ରମ୍ପ୍ଟ';

  @override
  String get compPrevSummaryDesc => 'ସାରାଂଶ, ଅଭ୍ୟାସ, ରେଫରାଲ୍';

  @override
  String get compClose => 'ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get compOrbIntroLabel => 'ସାଥୀ ଅର୍ବ';

  @override
  String get compIntroTitle => 'ଆପଣଙ୍କ ସାଥୀଙ୍କୁ ଚିହ୍ନନ୍ତୁ';

  @override
  String get compIntroBody =>
      'ଏକ AI ଯାହା ସହିତ ଆପଣ ମନ ଖୋଲି ଭାବିପାରିବେ। ଏହା ଶୁଣେ, ଯାହା ଶୁଣେ ତାହା ଆପଣଙ୍କୁ ଫେରାଇ କହେ ଏବଂ ଛୋଟ ପରବର୍ତ୍ତୀ ପଦକ୍ଷେପ ପରାମର୍ଶ ଦିଏ।';

  @override
  String get compDiscAiLead => 'ଏହା ଏକ AI, ଡାକ୍ତରୀ ବିଶେଷଜ୍ଞ ନୁହେଁ।';

  @override
  String get compDiscAiBody =>
      'ଏହା ରୋଗ ନିର୍ଣ୍ଣୟ କରିପାରିବ ନାହିଁ, ଔଷଧ ଲେଖିପାରିବ ନାହିଁ କିମ୍ବା ଆପଣଙ୍କ ବିଶେଷଜ୍ଞଙ୍କ କେୟାର ପ୍ଲାନ୍ ବଦଳାଇପାରିବ ନାହିଁ।';

  @override
  String get compDiscPrivateLead => 'କଥାବାର୍ତ୍ତା କେବଳ ଆପଣଙ୍କ ପାଇଁ ଗୋପନୀୟ।';

  @override
  String get compDiscPrivateBody =>
      'ଯେକୌଣସି ସମୟରେ ଯେକୌଣସିଟି, କିମ୍ବା ସବୁଗୁଡ଼ିକ ଡିଲିଟ୍ କରନ୍ତୁ।';

  @override
  String get compDiscUrgentLead => 'ଯଦି ପରିସ୍ଥିତି ଜରୁରୀ ଲାଗେ,';

  @override
  String get compDiscUrgentBody =>
      'ଏହା ଆପଣଙ୍କୁ ତୁରନ୍ତ ସାହାଯ୍ୟ କରିପାରୁଥିବା ଲୋକଙ୍କ ପାଖକୁ ବାଟ ଦେଖାଇବ।';

  @override
  String get compStartTalking => 'କଥା ହେବା ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get compUseVoice => 'ବଦଳରେ ଭଏସ୍ ବ୍ୟବହାର କରନ୍ତୁ';

  @override
  String get compIntroConsent =>
      'ଆରମ୍ଭ କରିବାର ଅର୍ଥ ଆପଣ ଯାହା ଲେଖନ୍ତି କିମ୍ବା କହନ୍ତି ତାହା AI କୁ ପ୍ରକ୍ରିୟା କରିବାକୁ ଅନୁମତି ଦେଉଛନ୍ତି। ଆପଣ ଯେକୌଣସି ସମୟରେ ଗୋପନୀୟତାରେ ଏହାକୁ ବନ୍ଦ କରିପାରିବେ।';

  @override
  String get compStartConversation => 'କଥାବାର୍ତ୍ତା ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get compWhatsOnMind => 'ଆପଣଙ୍କ ମନରେ କ\'ଣ ଅଛି?';

  @override
  String get compFollowGuide => 'କିମ୍ବା ଏକ ଗାଇଡ୍ ଅନୁସରଣ କରନ୍ତୁ';

  @override
  String get compGuidedReflection => 'ଗାଇଡେଡ୍ ଚିନ୍ତନ';

  @override
  String get compReflectMeta => '4ଟି ପ୍ରମ୍ପ୍ଟ · 5 ମିନିଟ୍';

  @override
  String get compMoodCheckIn => 'ମୁଡ୍ ଚେକ୍-ଇନ୍';

  @override
  String get compOneMin => '1 ମିନିଟ୍';

  @override
  String get compMoodQuestion => 'ଆପଣ ଏବେ କେମିତି ଅନୁଭବ କରୁଛନ୍ତି?';

  @override
  String get compMoodWordsQuestion => 'କିଛି ଉପଯୁକ୍ତ ଶବ୍ଦ?';

  @override
  String get compMoodNoteLabel => 'ଚାହିଁଲେ ଏକ ନୋଟ୍ ଯୋଡ଼ନ୍ତୁ';

  @override
  String get compMoodNoteHint => 'ଏହା ପଛରେ କ\'ଣ ଅଛି?';

  @override
  String get compMoodNoteHelper => 'କେବଳ ଆପଣ ଏହା ଦେଖିପାରିବେ।';

  @override
  String get compSaveCheckIn => 'ଚେକ୍-ଇନ୍ ସେଭ୍ କରନ୍ତୁ';

  @override
  String compMoodMessage(String mood) {
    return 'ମୁଡ୍ ଚେକ୍-ଇନ୍: $mood।';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return 'ମୁଡ୍ ଚେକ୍-ଇନ୍: $mood। ଉପଯୁକ୍ତ ଶବ୍ଦ: $words।';
  }

  @override
  String get compCheckInSaved => 'ଚେକ୍-ଇନ୍ ସେଭ୍ ହେଲା';

  @override
  String compReflectProgress(int current, int total) {
    return 'ଗାଇଡେଡ୍ ଚିନ୍ତନ · $total ମଧ୍ୟରୁ $current';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return '$total ମଧ୍ୟରୁ ପ୍ରମ୍ପ୍ଟ $current';
  }

  @override
  String get compFinish => 'ଶେଷ କରନ୍ତୁ';

  @override
  String get compCompanion => 'ସାଥୀ';

  @override
  String get compReflectNote => 'ଗୋଟିଏ ବାକ୍ୟ ଯଥେଷ୍ଟ। କୌଣସି ଠିକ୍ ଉତ୍ତର ନାହିଁ।';

  @override
  String get compReflectHint => 'ଯେତିକି ଇଚ୍ଛା ସେତିକି ଲେଖନ୍ତୁ';

  @override
  String get compSayItInstead => 'ବଦଳରେ କହନ୍ତୁ';

  @override
  String get compSkipThis => 'ଏହାକୁ ଛାଡ଼ନ୍ତୁ';

  @override
  String get compFinishReflection => 'ଚିନ୍ତନ ଶେଷ କରନ୍ତୁ';

  @override
  String get compNextPrompt => 'ପରବର୍ତ୍ତୀ ପ୍ରମ୍ପ୍ଟ';

  @override
  String get compSummaryPrivateBody =>
      'ଏହି ସାରାଂଶ ଥରେ ଦେଖାଯାଏ ଏବଂ ସେଭ୍ ହୁଏ ନାହିଁ।';

  @override
  String get compSummaryWriting =>
      'ଏକ ଛୋଟ ସାରାଂଶ ଲେଖାଯାଉଛି। AI Mettafy ର ନିଜ ସର୍ଭରରେ ଚାଲେ, ତେଣୁ ଏଥିରେ ଏକ ମିନିଟ୍ ପର୍ଯ୍ୟନ୍ତ ଲାଗିପାରେ।';

  @override
  String get compSummaryErrorTitle => 'ଆମେ ସାରାଂଶ ଲେଖିପାରିଲୁ ନାହିଁ';

  @override
  String get compNothingToSummarise => 'ସାରାଂଶ କରିବାକୁ ଏବେ କିଛି ନାହିଁ';

  @override
  String get compNothingToSummariseBody =>
      'ପ୍ରଥମେ ସାଥୀକୁ ଟିକେ କିଛି କୁହନ୍ତୁ, ତା\'ପରେ ଏଠାକୁ ଫେରି ଆସନ୍ତୁ।';

  @override
  String get compBackToConversation => 'କଥାବାର୍ତ୍ତାକୁ ଫେରନ୍ତୁ';

  @override
  String get compThisConversation => 'ଏହି କଥାବାର୍ତ୍ତା';

  @override
  String get compRecommendedNext => 'ପରବର୍ତ୍ତୀ ପରାମର୍ଶ';

  @override
  String compActivityLine(String title, int minutes) {
    return '$title · $minutes ମିନିଟ୍';
  }

  @override
  String compActivityLineReason(String title, int minutes, String reason) {
    return '$title · $minutes ମିନିଟ୍ · $reason';
  }

  @override
  String compMinutes(int minutes) {
    return '$minutes ମିନିଟ୍';
  }

  @override
  String compMinutesReason(int minutes, String reason) {
    return '$minutes ମିନିଟ୍ · $reason';
  }

  @override
  String compActivitySuggested(int minutes) {
    return '$minutes ମିନିଟ୍ · ଆପଣଙ୍କ ସାଥୀଙ୍କ ପରାମର୍ଶ';
  }

  @override
  String get compTalkPersonTitle =>
      'ଜଣେ ମଣିଷଙ୍କ ସହିତ କଥା ହେଲେ କ\'ଣ ସାହାଯ୍ୟ ହେବ?';

  @override
  String get compTalkPersonBody =>
      'ଯଦି ଏହା ବାରମ୍ବାର ଫେରି ଆସୁଛି, ଜଣେ ସାଇକୋଲୋଜିଷ୍ଟ କିମ୍ବା କାଉନସେଲର୍ ଆପଣଙ୍କ ସହିତ ଏହା ଉପରେ କାମ କରିପାରିବେ। ସାଥୀ ତାହାର ସ୍ଥାନ ନେଇପାରିବ ନାହିଁ।';

  @override
  String get compSeeProfessionals => 'ବିଶେଷଜ୍ଞଙ୍କୁ ଦେଖନ୍ତୁ';

  @override
  String compSummaryLabelAi(String label) {
    return '$label। ଏହି କଥାବାର୍ତ୍ତାରୁ AI ଦ୍ୱାରା ଲେଖାଯାଇଛି।';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label। AI ଉପଲବ୍ଧ ନଥିବାରୁ ଏକ ସ୍ଥିର ଟେମ୍ପଲେଟରୁ ଲେଖାଯାଇଛି।';
  }

  @override
  String compLabelSentence(String label) {
    return '$label।';
  }

  @override
  String get compSummariesDisclaimer =>
      'ସାରାଂଶଗୁଡ଼ିକ AI ଦ୍ୱାରା ଲେଖାଯାଏ। ଏଗୁଡ଼ିକ କ୍ଲିନିକାଲ୍ ମୂଲ୍ୟାଙ୍କନ ନୁହେଁ।';

  @override
  String get compSessionSummary => 'ସେସନ୍ ସାରାଂଶ';

  @override
  String get compAutomaticSummary => 'ସ୍ୱୟଂଚାଳିତ ସାରାଂଶ';

  @override
  String get compAiSummary => 'AI ସାରାଂଶ';

  @override
  String get compSaveToInsights => 'ଅନ୍ତର୍ଦୃଷ୍ଟିରେ ସେଭ୍ କରନ୍ତୁ';

  @override
  String get compDone => 'ହୋଇଗଲା';

  @override
  String get compSavedToInsights => 'ଅନ୍ତର୍ଦୃଷ୍ଟିରେ ସେଭ୍ ହେଲା';

  @override
  String compIdentitySemantics(String title) {
    return '$title। AI, ଡାକ୍ତରୀ ବିଶେଷଜ୍ଞ ନୁହେଁ।';
  }

  @override
  String get compOrbLabel => 'ସାଥୀ ଅର୍ବ';

  @override
  String get compPrivateAiNotClinician =>
      'ଗୋପନୀୟ · AI · ଡାକ୍ତରୀ ବିଶେଷଜ୍ଞ ନୁହେଁ';

  @override
  String get compAiNotClinician => 'AI · ଡାକ୍ତରୀ ବିଶେଷଜ୍ଞ ନୁହେଁ';

  @override
  String get compSources => 'ଉତ୍ସ';

  @override
  String compSourceSemantics(String label) {
    return 'ଉତ୍ସ: $label। ବିବରଣୀ ଖୋଲେ';
  }

  @override
  String get compNeedHelpTitle => 'ଏବେ ସାହାଯ୍ୟ ଦରକାର କି?';

  @override
  String compNeedHelpBody(String crisisLine) {
    return 'ଯଦି ଆପଣ ଅସୁରକ୍ଷିତ କିମ୍ବା ସଙ୍କଟରେ ଅଛନ୍ତି, ସ୍ଥାନୀୟ ଜରୁରୀକାଳୀନ ସେବା କିମ୍ବା $crisisLine ସହିତ ଯୋଗାଯୋଗ କରନ୍ତୁ। ସେମାନେ ଦିନରାତି ଉତ୍ତର ଦିଅନ୍ତି।';
  }

  @override
  String get compSafetyQuestion => 'ଆପଣ ଏବେ ସୁରକ୍ଷିତ ଅଛନ୍ତି କି?';

  @override
  String compSafetyBody(String crisisLine) {
    return 'ଆପଣଙ୍କୁ ଏହା ଏକା ସମ୍ଭାଳିବାକୁ ପଡ଼ିବ ନାହିଁ। ଜଣେ ପ୍ରଶିକ୍ଷିତ ବ୍ୟକ୍ତି ଏବେ ଆପଣଙ୍କ ସହିତ କଥା ହୋଇପାରିବେ, ମାଗଣା ଏବଂ ଗୋପନୀୟ: $crisisLine।';
  }

  @override
  String get compGetHelpNow => 'ଏବେ ସାହାଯ୍ୟ ନିଅନ୍ତୁ';

  @override
  String get compFindProfessional => 'ବିଶେଷଜ୍ଞ ଖୋଜନ୍ତୁ';

  @override
  String get compSafeForNow => 'ମୁଁ ଏବେ ପାଇଁ ସୁରକ୍ଷିତ';

  @override
  String get compPrivateNotSaved =>
      'ଗୋପନୀୟ କଥାବାର୍ତ୍ତା · ଇତିହାସରେ ସେଭ୍ ହୁଏ ନାହିଁ';

  @override
  String compPrivateToYou(String when) {
    return 'କେବଳ ଆପଣଙ୍କ ପାଇଁ · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String get compThinking => 'ସାଥୀ ଭାବୁଛି';

  @override
  String get compAiRestingTitle => 'AI ଏବେ ବିଶ୍ରାମ ନେଉଛି';

  @override
  String get compAiRestingBody =>
      'ତାହା AI ନୁହେଁ, ଏକ ସ୍ଥିର ଉତ୍ତର ଥିଲା। ଆପଣଙ୍କ ମେସେଜ୍ ସେଭ୍ ହୋଇଛି। ଏକ ଦୁଇ ମିନିଟ୍ ପରେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get compCouldNotReplyTitle => 'ସାଥୀ ଉତ୍ତର ଦେଇପାରିଲା ନାହିଁ';

  @override
  String get compCouldNotReplyBody =>
      'ଆପଣଙ୍କ ମେସେଜ୍ ସେଭ୍ ହୋଇଛି। ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ, କିମ୍ବା ପରେ ଫେରି ଆସନ୍ତୁ।';

  @override
  String get compRetry => 'ପୁଣି ଚେଷ୍ଟା';

  @override
  String get compEmptyBody =>
      'ଟାଇପ୍ କରନ୍ତୁ, କିମ୍ବା ଭଏସ୍ ବ୍ୟବହାର କରନ୍ତୁ। ସାହାଯ୍ୟ ହେଲେ ତଳୁ ଏକ ଆରମ୍ଭ ବାଛନ୍ତୁ।';

  @override
  String get compSafetyFirst => 'ସୁରକ୍ଷା ପ୍ରଥମେ';

  @override
  String get compFixedReply => 'ସ୍ଥିର ଉତ୍ତର · AI ଉପଲବ୍ଧ ନଥିଲା';

  @override
  String get compYouSaid => 'ଆପଣ କହିଲେ';

  @override
  String get compCompanionSaid => 'ସାଥୀ କହିଲା';

  @override
  String get compConsentTitle => 'AI କୁ ଆପଣଙ୍କ ମେସେଜ୍ ପଢ଼ିବାକୁ ଅନୁମତି ଦେବେ?';

  @override
  String get compConsentBody =>
      'ଆପଣ ଯାହା ଲେଖନ୍ତି ତାହା AI ସହିତ ପ୍ରକ୍ରିୟା କରିବା ପାଇଁ ସାଥୀକୁ ଆପଣଙ୍କ ଅନୁମତି ଦରକାର। ଏହା Mettafy ର ନିଜ ସର୍ଭରରେ ଚାଲେ, କେବେ ରୋଗ ନିର୍ଣ୍ଣୟ ପାଇଁ ବ୍ୟବହାର ହୁଏ ନାହିଁ, ଏବଂ ଆପଣ ଯେକୌଣସି ସମୟରେ ଗୋପନୀୟତାରେ ଏହାକୁ ବନ୍ଦ କରିପାରିବେ।';

  @override
  String get compSaving => 'ସେଭ୍ ହେଉଛି…';

  @override
  String get compAllowContinue => 'ଅନୁମତି ଦେଇ ଜାରି ରଖନ୍ତୁ';

  @override
  String get compHelpNow => 'ଏବେ ସାହାଯ୍ୟ';

  @override
  String get compMessageField => 'ଆପଣଙ୍କ ସାଥୀକୁ ମେସେଜ୍ କରନ୍ତୁ';

  @override
  String get compSwitchToVoice => 'ଭଏସକୁ ବଦଳାନ୍ତୁ';

  @override
  String get compShowWholeReply => 'ପୂରା ଉତ୍ତର ଦେଖାନ୍ତୁ';

  @override
  String get compSend => 'ପଠାନ୍ତୁ';

  @override
  String get compHistoryPrivacy =>
      'କେବଳ ଆପଣ ଏଗୁଡ଼ିକ ଦେଖିପାରିବେ। ଆପଣ ସାରାଂଶ ସେୟାର୍ କରିବାକୁ ବାଛିଲେ ହିଁ ବିଶେଷଜ୍ଞ ଏକ କଥାବାର୍ତ୍ତା ଦେଖନ୍ତି।';

  @override
  String get compConvoActions => 'ଏହି କଥାବାର୍ତ୍ତା ଡିଲିଟ୍ କିମ୍ବା ସେୟାର୍ କରନ୍ତୁ';

  @override
  String get compNoConversations => 'କୌଣସି କଥାବାର୍ତ୍ତା ନାହିଁ';

  @override
  String get compNoConversationsBody =>
      'ଆପଣ ରଖୁଥିବା କଥାବାର୍ତ୍ତା ଏଠାରେ ଦେଖାଯାଏ। ଗୋପନୀୟ କଥାବାର୍ତ୍ତା କେବେ ସେଭ୍ ହୁଏ ନାହିଁ।';

  @override
  String get compAllDeleted => 'ସବୁ କଥାବାର୍ତ୍ତା ଡିଲିଟ୍ ହେଲା';

  @override
  String get compDeleteAllConversations => 'ସବୁ କଥାବାର୍ତ୍ତା ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get compNotSummarised => 'ଏବେ ସାରାଂଶ ହୋଇନାହିଁ';

  @override
  String get compNotSummarisedBody =>
      'ଏକ ଛୋଟ ସାରାଂଶ ଯୋଡ଼ିବାକୁ କଥାବାର୍ତ୍ତା ଖୋଲି ଶେଷ କରି ସାରାଂଶ କରନ୍ତୁ ବାଛନ୍ତୁ।';

  @override
  String get compContinueConversation => 'କଥାବାର୍ତ୍ତା ଜାରି ରଖନ୍ତୁ';

  @override
  String get compHistoryLoadError =>
      'ଆମେ ଆପଣଙ୍କ କଥାବାର୍ତ୍ତା ଲୋଡ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get compCheckConnection =>
      'ଆପଣଙ୍କ କନେକ୍ସନ୍ ଯାଞ୍ଚ କରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get compConversations => 'କଥାବାର୍ତ୍ତା';

  @override
  String get compHistorySubtitle =>
      'ଆପଣ ଯାହା ବିଷୟରେ କଥା ହେଲେ ତାହାର ସାରାଂଶ। ଯେକୌଣସି ସମୟରେ ଯେକୌଣସିଟି ଡିଲିଟ୍ କରନ୍ତୁ।';

  @override
  String get compBackToChat => 'ଚାଟକୁ ଫେରନ୍ତୁ';

  @override
  String get compVoicePreviewTitle => 'ଭଏସ୍ ମୋଡ୍ ପ୍ରିଭ୍ୟୁ';

  @override
  String get compPreviewVoiceModes => 'ଭଏସ୍ ମୋଡ୍ ପ୍ରିଭ୍ୟୁ କରନ୍ତୁ';

  @override
  String get compMinimiseVoice => 'ଭଏସ୍ ଛୋଟ କରନ୍ତୁ';

  @override
  String get compVoiceSemantics => 'ଭଏସ୍। AI, ଡାକ୍ତରୀ ବିଶେଷଜ୍ଞ ନୁହେଁ।';

  @override
  String get compVoice => 'ଭଏସ୍';

  @override
  String get compCaptionsOn => 'କ୍ୟାପସନ୍ ଚାଲୁ';

  @override
  String get compCaptionsOff => 'କ୍ୟାପସନ୍ ବନ୍ଦ';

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
    return 'ଏବେ ସାହାଯ୍ୟ ନିଅନ୍ତୁ · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => 'ଟାଇପ୍ କରନ୍ତୁ';

  @override
  String get compEndVoice => 'ଭଏସ୍ କଥାବାର୍ତ୍ତା ଶେଷ କରନ୍ତୁ';

  @override
  String get compTranscript => 'ଟ୍ରାନ୍ସକ୍ରିପ୍ଟ';

  @override
  String get compTranscriptNote =>
      'ଏହି କଥାବାର୍ତ୍ତା ସହିତ ସେଭ୍ ହୋଇଛି। ଅଡିଓ ରଖାଯାଏ ନାହିଁ।';

  @override
  String get compYou => 'ଆପଣ';

  @override
  String get compTypeWhatYouWouldSay => 'ଆପଣ ଯାହା କହିବେ ଟାଇପ୍ କରନ୍ତୁ';

  @override
  String get compBackToHome => 'ହୋମକୁ ଫେରନ୍ତୁ';

  @override
  String get compAiCompanion => 'AI ସାଥୀ';

  @override
  String get compPreviewStates => 'ସାଥୀ ସ୍ଥିତି ପ୍ରିଭ୍ୟୁ କରନ୍ତୁ';

  @override
  String get compAnAiNotClinician => 'ଏକ AI, ଡାକ୍ତରୀ ବିଶେଷଜ୍ଞ ନୁହେଁ';

  @override
  String get compPanelBody =>
      'ଏହା ଶୁଣେ ଏବଂ ଛୋଟ ପରବର୍ତ୍ତୀ ପଦକ୍ଷେପ ପରାମର୍ଶ ଦିଏ। ଏହା ରୋଗ ନିର୍ଣ୍ଣୟ, ଔଷଧ ଲେଖିବା କିମ୍ବା ଆପଣଙ୍କ କେୟାର ପ୍ଲାନ୍ ବଦଳାଇପାରିବ ନାହିଁ। ଉତ୍ତରଗୁଡ଼ିକ ସେମାନଙ୍କ ଉତ୍ସ ଦେଖାନ୍ତି।';

  @override
  String get compGuides => 'ଗାଇଡ୍';

  @override
  String get compSummaryOfConversation => 'ଏହି କଥାବାର୍ତ୍ତାର AI ସାରାଂଶ';

  @override
  String get compSuggestedForYou => 'ଆପଣଙ୍କ ପାଇଁ ପରାମର୍ଶ';

  @override
  String get compPrivacy => 'ଗୋପନୀୟତା';

  @override
  String get compPrivateShort =>
      'ଇତିହାସରେ ସେଭ୍ ହୁଏ ନାହିଁ, କୌଣସି ସାରାଂଶ ରଖାଯାଏ ନାହିଁ।';

  @override
  String get compWellbeingDisclaimer =>
      'Mettafy ସୁସ୍ଥତାରେ ସହାୟତା କରେ। ଏହା ରୋଗ ନିର୍ଣ୍ଣୟ କରେ ନାହିଁ।';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => 'ଭାରତୀୟ ଭାଷା';

  @override
  String get languageGlobalGroup => 'ଅନ୍ୟ ଭାଷା';

  @override
  String get languageCrisisTitle => 'ସଙ୍କଟ ସୂଚନା ସ୍ଥାନୀୟ ରହେ';

  @override
  String languageCrisisBody(String crisisLine) {
    return 'ଆପଣ ଯେଉଁ ଭାଷା ବାଛନ୍ତୁ ନା କାହିଁକି, ଏବେ ସାହାଯ୍ୟରେ ସବୁବେଳେ $crisisLine ଏବଂ ଭାରତର ଜରୁରୀକାଳୀନ ସେବା ଦେଖାଯାଏ।';
  }

  @override
  String get languageAiTitle => 'ସାଥୀ ଆପଣଙ୍କ ଭାଷାରେ କଥା ହୁଏ';

  @override
  String get languageAiNote =>
      'ଆପଣ ବାଛିଥିବା ଭାଷାରେ ସାଥୀ ଉତ୍ତର ଦିଏ। ଆମେ ଏହାକୁ ଉନ୍ନତ କରୁଥିବା ବେଳେ କିଛି ଉତ୍ତର ଇଂରାଜୀ ଅପେକ୍ଷା ସରଳ ହୋଇପାରେ।';

  @override
  String get languageSaveFailed =>
      'ଏହି ଡିଭାଇସରେ ବଦଳିଗଲା। ଆମେ ଏହାକୁ ଆପଣଙ୍କ ଆକାଉଣ୍ଟରେ ସେଭ୍ କରିପାରିଲୁ ନାହିଁ; ପରଥର ପୁଣି ଚେଷ୍ଟା କରାଯିବ।';

  @override
  String engageWelcomeDay(int day, int total) {
    return '$totalରୁ ଦିନ $day';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return '$totalରୁ $done ସମ୍ପୂର୍ଣ୍ଣ';
  }

  @override
  String get engageMilestoneThanks => 'ଧନ୍ୟବାଦ';

  @override
  String get engageRecapSee => 'ଆପଣଙ୍କ ଅନ୍ତର୍ଦୃଷ୍ଟି ଦେଖନ୍ତୁ';

  @override
  String get engageProgrammes => 'କାର୍ଯ୍ୟକ୍ରମ';

  @override
  String get engageProgrammesIntro =>
      'କିଛି ନିର୍ଦ୍ଦିଷ୍ଟ ଦିନ ପାଇଁ, ଦିନକୁ କିଛି ମିନିଟ୍। ନିଜ ଗତିରେ ଚାଲନ୍ତୁ: ଆପଣ ପ୍ରସ୍ତୁତ ନହେବା ପର୍ଯ୍ୟନ୍ତ ପ୍ରତି ଦିନ ଆପଣଙ୍କ ପାଇଁ ଅପେକ୍ଷା କରେ।';

  @override
  String get engageProgrammesExploreBody =>
      'ନିଦ, ଶାନ୍ତି ଓ ଚାପ ପାଇଁ ମାର୍ଗଦର୍ଶିତ ଦିନ।';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return '$days ଦିନ · ଦିନକୁ $minutes ମିନିଟ୍';
  }

  @override
  String get engageWhyCheck =>
      'ଆପଣଙ୍କ ସାମ୍ପ୍ରତିକ ସୁସ୍ଥତା ଯାଞ୍ଚ ଆଧାରରେ ପରାମର୍ଶିତ';

  @override
  String get engageWhyGoal => 'ଆପଣ ବାଛିଥିବା ଲକ୍ଷ୍ୟ ସହ ମେଳ ଖାଏ';

  @override
  String get engageDraft => 'ଡ୍ରାଫ୍ଟ · କ୍ଲିନିକାଲ୍ ସମୀକ୍ଷା ଚାଲିଛି';

  @override
  String get engageStart => 'କାର୍ଯ୍ୟକ୍ରମ ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get engageContinue => 'ଜାରି ରଖନ୍ତୁ';

  @override
  String engageProgress(int done, int total) {
    return '$totalରୁ $done ଦିନ';
  }

  @override
  String engageDay(int n) {
    return 'ଦିନ $n';
  }

  @override
  String get engageDayOpens => 'ପୂର୍ବ ଦିନ ପରେ ଖୋଲିବ';

  @override
  String get engageOpenPractice => 'ଅଭ୍ୟାସ ଖୋଲନ୍ତୁ';

  @override
  String get engageReflectOn => 'ଭାବିବା ପାଇଁ';

  @override
  String engageMarkDone(int n) {
    return 'ଦିନ $n ସମ୍ପୂର୍ଣ୍ଣ ବୋଲି ଚିହ୍ନିତ କରନ୍ତୁ';
  }

  @override
  String engageDayDone(int n) {
    return 'ଦିନ $n ସମ୍ପୂର୍ଣ୍ଣ।';
  }

  @override
  String get engageFinished =>
      'ଶେଷ ହେଲା। ଯାହା ସାହାଯ୍ୟ କଲା, ତାକୁ ସାଙ୍ଗରେ ରଖନ୍ତୁ।';

  @override
  String get engageStartAgain => 'ପୁଣି ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get engageLeave => 'ଏହି କାର୍ଯ୍ୟକ୍ରମ ବନ୍ଦ କରନ୍ତୁ';

  @override
  String engageLeaveTitle(String title) {
    return '$title ବନ୍ଦ କରିବେ?';
  }

  @override
  String get engageLeaveBody => 'ପରେ ପୁଣି ଆରମ୍ଭ କଲେ, ଏହା ଦିନ 1ରୁ ଆରମ୍ଭ ହେବ।';

  @override
  String get engageLeaveYes => 'ବନ୍ଦ କରନ୍ତୁ';

  @override
  String engageSwitchTitle(String title) {
    return '$title ଆରମ୍ଭ କରିବେ?';
  }

  @override
  String engageSwitchBody(String current) {
    return 'ଏହା $currentକୁ ବନ୍ଦ କରିବ। ଥରକେ ଗୋଟିଏ କାର୍ଯ୍ୟକ୍ରମ ରହିଲେ ସବୁ ହାଲୁକା ରହେ।';
  }

  @override
  String get engageSwitchYes => 'ଏହାକୁ ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get engageTodayInProgramme => 'ଆପଣଙ୍କ କାର୍ଯ୍ୟକ୍ରମରେ ଆଜି';

  @override
  String engageTry(String title) {
    return '$title ଚେଷ୍ଟା କରନ୍ତୁ';
  }

  @override
  String get engageNotNow => 'ଏବେ ନୁହେଁ';

  @override
  String get engageNoProgrammes => 'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି କାର୍ଯ୍ୟକ୍ରମ ନାହିଁ';

  @override
  String get engageNoProgrammesBody =>
      'ସମୀକ୍ଷା ପରେ ନୂଆ କାର୍ଯ୍ୟକ୍ରମ ଏଠାରେ ଦେଖାଯିବ।';

  @override
  String homeGoodMorning(String name) {
    return 'ଶୁଭ ସକାଳ, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'ଶୁଭ ଅପରାହ୍ନ, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'ଶୁଭ ସନ୍ଧ୍ୟା, $name';
  }

  @override
  String homeWelcomeName(String name) {
    return 'ସ୍ୱାଗତ, $name';
  }

  @override
  String get homeGoodMorningPlain => 'ଶୁଭ ସକାଳ';

  @override
  String get homeGoodAfternoonPlain => 'ଶୁଭ ଅପରାହ୍ନ';

  @override
  String get homeGoodEveningPlain => 'ଶୁଭ ସନ୍ଧ୍ୟା';

  @override
  String get homeWelcomePlain => 'ସ୍ୱାଗତ';

  @override
  String get homeNotifications => 'ବିଜ୍ଞପ୍ତି';

  @override
  String get homeYourProfile => 'ଆପଣଙ୍କ ପ୍ରୋଫାଇଲ୍';

  @override
  String get homeWebSubtitleNew =>
      'କିଛି ଛୋଟ ପଦକ୍ଷେପ Mettafy କୁ ଆପଣଙ୍କ ନିଜର କରେ। ଯେକୌଣସି କ୍ରମରେ କରନ୍ତୁ।';

  @override
  String get homeWebSubtitle =>
      'ଆଜି ଆଉ ଗୋଟିଏ ଅଭ୍ୟାସ ବାକି ଅଛି, ଏବଂ ଗୁରୁବାରର ପରାମର୍ଶ ନିଶ୍ଚିତ ହୋଇଛି।';

  @override
  String get homeDailyCheckIn => 'ଦୈନିକ ଚେକ୍-ଇନ୍';

  @override
  String get homeContinueRoutine => 'ରୁଟିନ୍ ଜାରି ରଖନ୍ତୁ';

  @override
  String get homePreviewStates => 'ହୋମ୍ ସ୍ଥିତି ପ୍ରିଭ୍ୟୁ କରନ୍ତୁ';

  @override
  String get homePreviewState => 'ହୋମ୍ ସ୍ଥିତି ପ୍ରିଭ୍ୟୁ';

  @override
  String get homeNotDiagnoseFooter =>
      'Mettafy ସୁସ୍ଥତାରେ ସହାୟତା କରେ। ଏହା ରୋଗ ନିର୍ଣ୍ଣୟ କରେ ନାହିଁ।';

  @override
  String get homeSignInToContinue => 'ଜାରି ରଖିବାକୁ ସାଇନ୍ ଇନ୍ କରନ୍ତୁ';

  @override
  String get homeLeadNewUser => 'ନୂଆ ୟୁଜର୍';

  @override
  String get homeLeadReturning => 'ଫେରି ଆସୁଥିବା ୟୁଜର୍';

  @override
  String get homeLeadIncomplete => 'ଅସମ୍ପୂର୍ଣ୍ଣ ମୂଲ୍ୟାଙ୍କନ';

  @override
  String get homeLeadCompleted => 'ସମ୍ପୂର୍ଣ୍ଣ ମୂଲ୍ୟାଙ୍କନ';

  @override
  String get homeLeadAppointment => 'ଆଗାମୀ ଆପଏଣ୍ଟମେଣ୍ଟ';

  @override
  String get homeLeadInactive => 'ସମ୍ପ୍ରତି କୌଣସି ଗତିବିଧି ନାହିଁ';

  @override
  String get homeLeadReview => 'ବିଶେଷଜ୍ଞ ସମୀକ୍ଷା ପରାମର୍ଶିତ';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return 'ଏହି ସପ୍ତାହରେ $total ମଧ୍ୟରୁ $countଟି ଚେକ୍-ଇନ୍';
  }

  @override
  String get homeOverviewEyebrowWide => 'ସୁସ୍ଥତା ଓଭରଭ୍ୟୁ · ଏହି ସପ୍ତାହ';

  @override
  String get homeThisWeek => 'ଏହି ସପ୍ତାହ';

  @override
  String get homeHeroTitle => 'ଅଧିକ ସ୍ଥିର ସନ୍ଧ୍ୟା';

  @override
  String homeHeroBodyWide(int count, int days) {
    return 'ଗତ $days ଦିନ ମଧ୍ୟରୁ $count ଦିନ ଆପଣ ଚେକ୍-ଇନ୍ କରିଛନ୍ତି, ଏବଂ ଦୁଇ ସପ୍ତାହ ପୂର୍ବ ଅପେକ୍ଷା ଆରାମ କରିବାରେ ଆପଣଙ୍କୁ କମ୍ ସମୟ ଲାଗୁଛି।';
  }

  @override
  String homeHeroBody(int count, int days) {
    return 'ଗତ $days ଦିନ ମଧ୍ୟରୁ $count ଦିନ ଆପଣ ଚେକ୍-ଇନ୍ କରିଛନ୍ତି, ଏବଂ ଆରାମ କରିବାରେ ଆପଣଙ୍କୁ କମ୍ ସମୟ ଲାଗୁଛି।';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$total ମଧ୍ୟରୁ $count';
  }

  @override
  String get homeStatCheckIns => 'ଚେକ୍-ଇନ୍';

  @override
  String homeMinutes(int minutes) {
    return '$minutes ମିନିଟ୍';
  }

  @override
  String get homeStatPractice => 'ଅଭ୍ୟାସ';

  @override
  String get homeStatAverageSleep => 'ହାରାହାରି ନିଦ';

  @override
  String get homeSeeInsights => 'ଅନ୍ତର୍ଦୃଷ୍ଟି ଦେଖନ୍ତୁ';

  @override
  String get homeFirstStepsTitle =>
      'ଏହାକୁ ଆପଣଙ୍କ ନିଜର କରିବାକୁ ତିନୋଟି ଛୋଟ ପଦକ୍ଷେପ';

  @override
  String get homeFirstStepsBody =>
      'ଯେକୌଣସି କ୍ରମରେ କରନ୍ତୁ, କିମ୍ବା ପରେ ଫେରି ଆସନ୍ତୁ।';

  @override
  String get homeFirstStepAccount => 'ଆପଣଙ୍କ ଆକାଉଣ୍ଟ ତିଆରି କରନ୍ତୁ';

  @override
  String get homeFirstStepCheck => 'ସୁସ୍ଥତା ଯାଞ୍ଚ କରନ୍ତୁ';

  @override
  String get homeFirstStepBreathing => 'ଏକ ଶ୍ୱାସ ରିସେଟ୍ ଚେଷ୍ଟା କରନ୍ତୁ';

  @override
  String homeStepsDone(int done, int total) {
    return '$total ମଧ୍ୟରୁ $doneଟି ପଦକ୍ଷେପ ସମ୍ପୂର୍ଣ୍ଣ';
  }

  @override
  String get homeResumeCheckTitle => 'ଆପଣଙ୍କ ସୁସ୍ଥତା ଯାଞ୍ଚ ଜାରି ରଖନ୍ତୁ';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return '$total ମଧ୍ୟରୁ $answeredଟି ଉତ୍ତର ଦିଆଯାଇଛି · ପ୍ରାୟ $minutes ମିନିଟ୍ ବାକି';
  }

  @override
  String homeAnswered(int answered, int total) {
    return '$total ମଧ୍ୟରୁ $answeredଟି ଉତ୍ତର ଦିଆଯାଇଛି';
  }

  @override
  String get homeResumeCheckSaved =>
      'ଏ ପର୍ଯ୍ୟନ୍ତ ଆପଣଙ୍କ ଉତ୍ତର ଆପଣଙ୍କ ଆକାଉଣ୍ଟରେ ସେଭ୍ ହୋଇଛି।';

  @override
  String get homeResume => 'ଜାରି ରଖନ୍ତୁ';

  @override
  String get homeResultReadyTitle => 'ଆପଣଙ୍କ ସୁସ୍ଥତା ଯାଞ୍ଚ ପ୍ରସ୍ତୁତ';

  @override
  String get homeCompletedToday => 'ଆଜି ସମ୍ପୂର୍ଣ୍ଣ ହୋଇଛି';

  @override
  String get homeResultReadyBody =>
      'ଅଧିକାଂଶ କ୍ଷେତ୍ର ସାଧାରଣ ସୀମାରେ ଅଛି। ନିଦ ହିଁ ଟିକେ ଧ୍ୟାନ ଦେବା ଦରକାର ବୋଲି ଜଣାପଡ଼ୁଛି।';

  @override
  String get homeScreeningNotDiagnosis =>
      'ଏକ ସ୍କ୍ରିନିଂ ଫଳାଫଳ, ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ।';

  @override
  String get homeViewResults => 'ଫଳାଫଳ ଦେଖନ୍ତୁ';

  @override
  String get homeNoCatchUpTitle => 'କିଛି ପୂରଣ କରିବା ଦରକାର ନାହିଁ';

  @override
  String get homeNoCatchUpBody =>
      'କିଛି ସମୟ ହୋଇଗଲା, ଏବଂ ତାହା ଠିକ୍ ଅଛି। କିଛି ହଜିନାହିଁ। ମାତ୍ର ଏକ ମିନିଟ୍‌ରୁ ଆରମ୍ଭ କରନ୍ତୁ।';

  @override
  String get homeOneMinuteReset => 'ଏକ ମିନିଟ୍‌ର ରିସେଟ୍';

  @override
  String get homeLighterPlan => 'ହାଲୁକା ପ୍ଲାନ୍';

  @override
  String get homeLighterPlanToast => 'ଆଜି କେବଳ ଗୋଟିଏ ଛୋଟ ଅଭ୍ୟାସ';

  @override
  String get homeReviewTitle => 'ଜଣେ ବିଶେଷଜ୍ଞଙ୍କ ମତ ସାହାଯ୍ୟ କରିପାରେ';

  @override
  String get homeReviewBody =>
      'ଆପଣଙ୍କ ସାମ୍ପ୍ରତିକ ସ୍କ୍ରିନିଂ ଦର୍ଶାଉଛି ଯେ ଜଣେ ଯୋଗ୍ୟ ବିଶେଷଜ୍ଞଙ୍କ ସହିତ କଥା ହେବା ଭଲ ହୋଇପାରେ। ଏହା ଏକ ପରାମର୍ଶ, ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ।';

  @override
  String get homeFindProfessional => 'ବିଶେଷଜ୍ଞ ଖୋଜନ୍ତୁ';

  @override
  String get homeNotNow => 'ଏବେ ନୁହେଁ';

  @override
  String get homeToday => 'ଆଜି';

  @override
  String get homeTomorrow => 'ଆସନ୍ତାକାଲି';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days ଦିନରେ',
      one: '1 ଦିନରେ',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return 'ଆପଏଣ୍ଟମେଣ୍ଟ · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return 'ଭିଡିଓ ପରାମର୍ଶ · $minutes ମିନିଟ୍';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · ଭିଡିଓ, $minutes ମିନିଟ୍';
  }

  @override
  String get homeDetails => 'ବିବରଣୀ';

  @override
  String get homeReschedule => 'ସମୟ ବଦଳାନ୍ତୁ';

  @override
  String get homeJoinOpens => 'ଆରମ୍ଭର 10 ମିନିଟ୍ ପୂର୍ବରୁ ଯୋଗ ଦେଇପାରିବେ।';

  @override
  String get homeAppointmentsEyebrow => 'ଆପଏଣ୍ଟମେଣ୍ଟ';

  @override
  String get homeNothingBooked => 'କିଛି ବୁକ୍ ହୋଇନାହିଁ';

  @override
  String get homeNothingBookedBody =>
      'ଯେବେ ଆପଣ କାହା ସହିତ କଥା ହେବାକୁ ଚାହିଁବେ, ଏଠାରେ ସମୟ ଖୋଜିପାରିବେ।';

  @override
  String get homeMoodQuestion => 'ଆପଣ ଏବେ କେମିତି ଅଛନ୍ତି?';

  @override
  String get homeTapToCheckIn => 'ଚେକ୍-ଇନ୍ କରିବାକୁ ଟ୍ୟାପ୍ କରନ୍ତୁ';

  @override
  String homeCheckInSavedMood(String mood) {
    return 'ଚେକ୍-ଇନ୍ ସେଭ୍ ହେଲା · $mood';
  }

  @override
  String get homeAddDetail => 'ବିବରଣୀ ଯୋଡ଼ନ୍ତୁ';

  @override
  String get homeRoutineLoadError => 'ଆପଣଙ୍କ ରୁଟିନ୍ ଲୋଡ୍ ହେଲା ନାହିଁ';

  @override
  String get homeDailyPlan => 'ଦୈନିକ ଅଭ୍ୟାସ ପ୍ଲାନ୍';

  @override
  String get homeTodaysRoutine => 'ଆଜିର ରୁଟିନ୍';

  @override
  String homeDoneCount(int done, int total) {
    return '$total ମଧ୍ୟରୁ $doneଟି ସମ୍ପୂର୍ଣ୍ଣ';
  }

  @override
  String get homeSeeAll => 'ସବୁ ଦେଖନ୍ତୁ';

  @override
  String get homeNothingPlanned =>
      'ଆଜି ପାଇଁ କିଛି ଯୋଜନା ନାହିଁ। ବିଶ୍ରାମ ମଧ୍ୟ ଗଣାଯାଏ।';

  @override
  String homeRoutineMeta(String slot, int minutes) {
    return '$slot · $minutes ମିନିଟ୍';
  }

  @override
  String homeRoutineMetaWeb(String slot, int minutes, String category) {
    return '$slot · $minutes ମିନିଟ୍ · $category';
  }

  @override
  String homeRoutineRowLabel(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String homeRoutineSkipped(String meta) {
    return '$meta · ଛାଡ଼ିଦିଆଗଲା';
  }

  @override
  String get homeReplaceOrSkip => 'ବଦଳାନ୍ତୁ କିମ୍ବା ଛାଡ଼ନ୍ତୁ';

  @override
  String get homeNotTodayTitle => 'ଆଜି ନୁହେଁ?';

  @override
  String get homeSwapShorter => 'କିଛି ଛୋଟ ଅଭ୍ୟାସ ସହିତ ବଦଳାନ୍ତୁ';

  @override
  String get homeSwappedToast => '3-ମିନିଟ୍‌ର ଗ୍ରାଉଣ୍ଡିଂ ସହିତ ବଦଳାଗଲା';

  @override
  String get homeSkipKeepWeek => 'ଆଜି ପାଇଁ ଛାଡ଼ନ୍ତୁ';

  @override
  String get homeSkippedToast => 'ଛାଡ଼ିଦିଆଗଲା। ଏହା ସମ୍ପୂର୍ଣ୍ଣ ଠିକ୍ ଅଛି।';

  @override
  String get homeTalkItThrough => 'ଏ ବିଷୟରେ କଥା ହୁଅନ୍ତୁ';

  @override
  String get homeTalkPrompt => 'ଏ ବିଷୟରେ କଥା ହେବାକୁ ଚାହୁଁଛନ୍ତି କି?';

  @override
  String get homeAiCompanion => 'AI ସାଥୀ';

  @override
  String get homeHumanSupport => 'ମଣିଷଙ୍କ ସହାୟତା';

  @override
  String get homeAiNotClinician => 'AI · ଡାକ୍ତରୀ ବିଶେଷଜ୍ଞ ନୁହେଁ';

  @override
  String get homeCompanionPrompt =>
      'ମନରେ ଯାହା ବି ଥାଉ, ଏଠାରେ ନିଜ ଭାଷାରେ ସେ ବିଷୟରେ କଥା ହୋଇପାରିବେ।';

  @override
  String get homeContinueConversation => 'କଥାବାର୍ତ୍ତା ଜାରି ରଖନ୍ତୁ';

  @override
  String get homeTalkByVoice => 'ଭଏସରେ କଥା ହୁଅନ୍ତୁ';

  @override
  String get homeMoodWeekFew =>
      'ଆପଣଙ୍କ ସପ୍ତାହର ଚିତ୍ର ଦେଖିବାକୁ ଆଉ କିଛି ଦିନ ଚେକ୍-ଇନ୍ କରନ୍ତୁ।';

  @override
  String get homeMoodWeekSteady =>
      'ଆପଣ ଚେକ୍-ଇନ୍ କରିଥିବା ଦିନଗୁଡ଼ିକରେ ସ୍ଥିର ରହିଛି।';

  @override
  String homeMoodWeekRange(String low, String high) {
    return '$low ରେ ସବୁଠାରୁ କମ୍, $high ରେ ସବୁଠାରୁ ଅଧିକ।';
  }

  @override
  String get homeMoodMonthFew => 'ଆଉ କିଛି ସପ୍ତାହର ଚେକ୍-ଇନ୍ ଆପଣଙ୍କ ଧାରା ଦେଖାଇବ।';

  @override
  String get homeMoodMonthUp => 'ଗତ କିଛି ସପ୍ତାହରେ ଧୀରେ ଧୀରେ ଉନ୍ନତି।';

  @override
  String get homeMoodMonthDown => 'କିଛି ସପ୍ତାହ ପୂର୍ବ ଅପେକ୍ଷା ଟିକେ କମ୍।';

  @override
  String get homeMoodMonthSteady => 'ଗତ କିଛି ସପ୍ତାହରେ ପ୍ରାୟ ସ୍ଥିର।';

  @override
  String get homeMoodThisWeek => 'ଏହି ସପ୍ତାହର ମୁଡ୍';

  @override
  String get homeMoodThisMonth => 'ଏହି ମାସର ମୁଡ୍';

  @override
  String get homeRangeWeek => 'ସପ୍ତାହ';

  @override
  String get homeRangeMonth => 'ମାସ';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title। $summary';
  }

  @override
  String get homeAssessmentSummary => 'ମୂଲ୍ୟାଙ୍କନ ସାରାଂଶ';

  @override
  String get homeMoodCheckTypical => 'ମୁଡ୍ ଯାଞ୍ଚ · ସାଧାରଣ ସୀମା';

  @override
  String get homeTodayScreening => 'ଆଜି · ଏକ ସ୍କ୍ରିନିଂ, ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ';

  @override
  String get homeResultTypicalLabel => 'ଫଳାଫଳ ସୀମାର ସାଧାରଣ ଅଂଶରେ ଅଛି';

  @override
  String get homeWellbeingCheck => 'ସୁସ୍ଥତା ଯାଞ୍ଚ';

  @override
  String get homeSleepThisWeek => 'ଏହି ସପ୍ତାହର ନିଦ';

  @override
  String get homeSleep => 'ନିଦ';

  @override
  String get homeAverage => 'ହାରାହାରି';

  @override
  String homeSleepChartLabel(String average) {
    return 'ଆପଣଙ୍କ ଚେକ୍-ଇନ୍ ଅନୁସାରେ ଏହି ସପ୍ତାହର ପ୍ରତି ରାତିର ନିଦ। ହାରାହାରି $average।';
  }

  @override
  String homeSleepLongest(String day) {
    return 'ଆପଣଙ୍କ ଚେକ୍-ଇନ୍ ଉତ୍ତର ଅନୁସାରେ $day ରେ ସବୁଠାରୁ ଅଧିକ।';
  }

  @override
  String get homeSleepEmpty =>
      'ଆପଣଙ୍କ ରାତିଗୁଡ଼ିକ ଏଠାରେ ଦେଖିବାକୁ ଚେକ୍-ଇନ୍‌ରେ ନିଦ ପ୍ରଶ୍ନର ଉତ୍ତର ଦିଅନ୍ତୁ।';

  @override
  String get homeSupportTitle => 'ସହାୟତା, ଯେବେ ଆପଣ ଚାହିଁବେ';

  @override
  String get homeSupportBody =>
      'ଏହି ସପ୍ତାହରେ ସମୟ ଥିବା ମନୋରୋଗ ବିଶେଷଜ୍ଞ, ସାଇକୋଲୋଜିଷ୍ଟ ଏବଂ କାଉନସେଲର୍।';

  @override
  String get homeNeedHelpNow => 'ଏବେ ସାହାଯ୍ୟ ଦରକାର କି?';

  @override
  String homeContactEmergency(String crisisLine) {
    return 'ସ୍ଥାନୀୟ ଜରୁରୀକାଳୀନ ସେବା କିମ୍ବା $crisisLine ସହିତ ଯୋଗାଯୋଗ କରନ୍ତୁ।';
  }

  @override
  String get homeEyebrow => 'ହୋମ୍';

  @override
  String get homeCheckInSubtitle =>
      'ଆପଣ କେମିତି ଅଛନ୍ତି ଲକ୍ଷ୍ୟ କରିବା ପାଇଁ ଏକ ମିନିଟ୍। କେବଳ ମୁଡ୍ ଦରକାର; ବାକି ସବୁ ଇଚ୍ଛାଧୀନ।';

  @override
  String get homeCancel => 'ବାତିଲ୍';

  @override
  String get homeSaveCheckIn => 'ଚେକ୍-ଇନ୍ ସେଭ୍ କରନ୍ତୁ';

  @override
  String get homeScaleEnergyQuestion => 'ଆପଣଙ୍କ ଶକ୍ତି କେମିତି ଅଛି?';

  @override
  String get homeEnergyLow => 'କମ୍';

  @override
  String get homeEnergySteady => 'ସ୍ଥିର';

  @override
  String get homeEnergyHigh => 'ଅଧିକ';

  @override
  String get homeScaleSleepQuestion => 'ଗତ ରାତିରେ ଆପଣଙ୍କ ନିଦ କେମିତି ହେଲା?';

  @override
  String get homeSleepPoorly => 'ଖରାପ';

  @override
  String get homeSleepLightly => 'ହାଲୁକା';

  @override
  String get homeSleepOkay => 'ଠିକ୍ ଅଛି';

  @override
  String get homeSleepWell => 'ଭଲ';

  @override
  String get homeScaleStressQuestion => 'ଆଜି ଆପଣ କେତେ ଚାପ ଅନୁଭବ କରିଛନ୍ତି?';

  @override
  String get homeStressVeryLittle => 'ବହୁତ କମ୍';

  @override
  String get homeStressSome => 'କିଛି';

  @override
  String get homeStressQuiteALot => 'ବହୁତ ଅଧିକ';

  @override
  String get homeChooseOne => 'ଗୋଟିଏ ବାଛନ୍ତୁ';

  @override
  String get homeOptional => 'ଇଚ୍ଛାଧୀନ';

  @override
  String get homeNoteLabel => 'କିଛି ମନେ ରଖିବାକୁ ଚାହାଁନ୍ତି କି? (ଇଚ୍ଛାଧୀନ)';

  @override
  String get homeNoteHint => 'ଆଜି ବିଷୟରେ ଗୋଟିଏ ଶବ୍ଦ କିମ୍ବା କିଛି ଧାଡ଼ି';

  @override
  String get homeNoteHelper => 'କେବଳ ଆପଣ ଏହି ନୋଟ୍ ଦେଖିପାରିବେ।';

  @override
  String get homeCheckInPrivacy =>
      'ଚେକ୍-ଇନ୍ ସମୟ ସହିତ ଆପଣଙ୍କୁ ଢାଞ୍ଚା ଲକ୍ଷ୍ୟ କରିବାରେ ସାହାଯ୍ୟ କରେ। ଏଗୁଡ଼ିକ କେବଳ ଆପଣଙ୍କ ପାଇଁ ଗୋପନୀୟ ଏବଂ ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ। ଯାହା ଇଚ୍ଛା ଛାଡ଼ିଦିଅନ୍ତୁ।';

  @override
  String get homeSupportSheetTitle =>
      'ଆପଣଙ୍କୁ ଏହାର ସାମ୍ନା ଏକା କରିବାକୁ ପଡ଼ିବ ନାହିଁ';

  @override
  String get homeSupportSheetBody =>
      'ଆପଣଙ୍କ ଚେକ୍-ଇନ୍ ସେଭ୍ ହୋଇଛି। ଆପଣ ଯାହା ଲେଖିଛନ୍ତି ତାହା ସତରେ ବହୁତ କଷ୍ଟକର ଲାଗୁଛି। ଯଦି ଆପଣ ନିଜକୁ କ୍ଷତି ପହଞ୍ଚାଇବା ଚିନ୍ତାରେ କିଛି କରିବସିପାରନ୍ତି, କିମ୍ବା ଆପଣ ଏବେ ସୁରକ୍ଷିତ ନାହାଁନ୍ତି, ଦୟାକରି ଏବେ କାହା ସହିତ କଥା ହୁଅନ୍ତୁ।';

  @override
  String get homeCall => 'କଲ୍ କରନ୍ତୁ';

  @override
  String get homeMoreHelp => 'ଏବେ ସାହାଯ୍ୟ ପାଇବାର ଅଧିକ ଉପାୟ';

  @override
  String get homeBackToHome => 'ହୋମକୁ ଫେରନ୍ତୁ';

  @override
  String get homeNotEmergency =>
      'Mettafy ଏକ ଜରୁରୀକାଳୀନ ସେବା ନୁହେଁ ଏବଂ ଚେକ୍-ଇନ୍ ନିରୀକ୍ଷଣ କରେ ନାହିଁ।';

  @override
  String get homeConnectionError =>
      'ଆପଣଙ୍କ କନେକ୍ସନ୍ ଯାଞ୍ଚ କରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get homeMarkAllRead => 'ସବୁ ପଢ଼ାହୋଇଛି ବୋଲି ଚିହ୍ନିତ କରନ୍ତୁ';

  @override
  String get homeNotificationSettings => 'ବିଜ୍ଞପ୍ତି ସେଟିଂସ୍';

  @override
  String get homeNotificationsNew => 'ନୂଆ';

  @override
  String get homeNotificationsEarlier => 'ପୂର୍ବରୁ';

  @override
  String get homeAllCaughtUpSentence => 'ଆପଣ ସବୁ ଦେଖିସାରିଛନ୍ତି।';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ଆପଣ ଶେଷଥର ଦେଖିବା ପରଠାରୁ $countଟି ନୂଆ।',
      one: 'ଆପଣ ଶେଷଥର ଦେଖିବା ପରଠାରୁ 1ଟି ନୂଆ।',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title। $body। $when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return 'ପଢ଼ାହୋଇନାହିଁ। $title। $body। $when';
  }

  @override
  String get homeNotificationPrivacy =>
      'ବିଜ୍ଞପ୍ତି କେବେ ବି ଆପଣଙ୍କ ଲକ୍ ସ୍କ୍ରିନରେ ଫଳାଫଳ, ବିଶେଷଜ୍ଞଙ୍କ ନାମ କିମ୍ବା କଥାବାର୍ତ୍ତାର ଲେଖା ଦେଖାଏ ନାହିଁ।';

  @override
  String get homeFilterAll => 'ସବୁ';

  @override
  String get homeFilterUnread => 'ପଢ଼ାହୋଇନାହିଁ';

  @override
  String homeFilterUnreadCount(int count) {
    return 'ପଢ଼ାହୋଇନାହିଁ · $count';
  }

  @override
  String get homeAllCaughtUp => 'ଆପଣ ସବୁ ଦେଖିସାରିଛନ୍ତି';

  @override
  String get homeAllCaughtUpBody => 'ନୂଆ ରିମାଇଣ୍ଡର୍ ଏବଂ ଅପଡେଟ୍ ଏଠାରେ ଦେଖାଯିବ।';

  @override
  String get homeNothingHereYet => 'ଏଠାରେ ଏବେ କିଛି ନାହିଁ';

  @override
  String get homeNothingHereYetBody =>
      'ରିମାଇଣ୍ଡର୍, ଆପଏଣ୍ଟମେଣ୍ଟ ଅପଡେଟ୍ ଏବଂ ଆପଣଙ୍କ ସାପ୍ତାହିକ ସମୀକ୍ଷା ଏଠାରେ ଦେଖାଯିବ।';

  @override
  String get homeShowAll => 'ସବୁ ଦେଖାନ୍ତୁ';

  @override
  String get homeNotificationsLoadError =>
      'ଆମେ ଆପଣଙ୍କ ବିଜ୍ଞପ୍ତି ଲୋଡ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get homeJustNow => 'ଏହିମାତ୍ର';

  @override
  String homeMinutesAgo(int minutes) {
    return '$minutes ମିନିଟ୍ ପୂର୍ବରୁ';
  }

  @override
  String homeHoursAgo(int hours) {
    return '$hours ଘଣ୍ଟା ପୂର୍ବରୁ';
  }

  @override
  String get homeYesterday => 'ଗତକାଲି';

  @override
  String get homeSkyNoteWaiting =>
      'ଗତ ରାତିରେ ଆପଣ ନିଜ ପାଇଁ ଲେଖିଥିବା ନୋଟ୍ ତଳେ ଆପଣଙ୍କୁ ଅପେକ୍ଷା କରୁଛି।';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes ମିନିଟ୍',
      one: '1 ମିନିଟ୍',
    );
    return 'ଏହି ସପ୍ତାହରେ $_temp0 ଅଭ୍ୟାସ। ପ୍ରତିଟି ମୁହୂର୍ତ୍ତ ଯୋଡ଼ି ହୋଇଚାଲେ।';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ଦିନ',
      one: '1 ଦିନ',
    );
    return 'ଏହି ସପ୍ତାହରେ ଆପଣ $_temp0 ଚେକ୍-ଇନ୍ କରିଛନ୍ତି।';
  }

  @override
  String get homeSkyFresh => 'ଆଜି ଗୋଟିଏ ଛୋଟ ପାଦ ଯଥେଷ୍ଟ।';

  @override
  String get homeSkyCaredToday => 'ଆଜି ଆପଣ ନିଜ ପାଇଁ ସମୟ ବାହାର କରିସାରିଛନ୍ତି।';

  @override
  String get homeMoodReplyLow =>
      'କହିଥିବାରୁ ଧନ୍ୟବାଦ। ଆଜିର ଦିନଟିକୁ ଛୋଟ ଓ କୋମଳ ରଖିବା।';

  @override
  String get homeMoodReplyOkay =>
      'ଚେକ୍-ଇନ୍ କରିଥିବାରୁ ଧନ୍ୟବାଦ। ଆପଣଙ୍କ ପାଇଁ କିଛି ସ୍ଥିର ଓ ଶାନ୍ତ ଏଠାରେ ଅଛି।';

  @override
  String get homeMoodReplyHigh =>
      'ବହୁତ ସୁନ୍ଦର। ସେହି ଅନୁଭବକୁ ଆଉ ଟିକେ ଧରି ରଖିବା।';

  @override
  String get homeSupportStripTitle => 'କାହା ସହ କଥା ହେବାକୁ ଚାହାନ୍ତି କି?';

  @override
  String get homeSupportStripBody =>
      'ମାଗଣା, ଗୋପନୀୟ ସହାୟତା ଯେକୌଣସି ସମୟରେ ଉପଲବ୍ଧ।';

  @override
  String get homeSupportStripAction => 'ସହାୟତା';

  @override
  String get homeMomentEyebrow => 'ଆଜି ଆପଣଙ୍କ ମୁହୂର୍ତ୍ତ';

  @override
  String get homeMomentWhyLow =>
      'ମନ ଭାରି ଲାଗୁଥିବା ବେଳେ, ଛୋଟ ଓ ସ୍ଥିର। ଏଥିରେ ଠିକ୍-ଭୁଲ୍ କିଛି ନାହିଁ।';

  @override
  String get homeMomentWhyHigh => 'ଅଟକି ଧ୍ୟାନ ଦେଲେ ଭଲ ମୁହୂର୍ତ୍ତ ଅଧିକ ସମୟ ରହେ।';

  @override
  String get homeMomentDone =>
      'ଆଜି ପାଇଁ ହୋଇଗଲା। ଏହାଠାରୁ ଅଧିକ ଯାହା ବି ହେଉ, ତାହା ବୋନସ୍।';

  @override
  String get homeMomentBegin => 'ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get homeMomentOtherIdeas => 'ଆଉ କିଛି ଧାରଣା';

  @override
  String get homeMomentFewerIdeas => 'କମ୍ ଧାରଣା';

  @override
  String get homeMomentOrIfYouPrefer => 'କିମ୍ବା, ଆପଣ ଚାହିଁଲେ';

  @override
  String get homeMomentAllDone =>
      'ଆଜିର ଯୋଜନା ସମ୍ପୂର୍ଣ୍ଣ। ଏହାଠାରୁ ଅଧିକ ଯାହା ବି ହେଉ, ତାହା ବୋନସ୍।';

  @override
  String get homeMomentExplore => 'ଅଭ୍ୟାସଗୁଡ଼ିକ ଦେଖନ୍ତୁ';

  @override
  String get homeSkyTitle => 'ଆପଣଙ୍କ ଆକାଶ';

  @override
  String get homeSkyStay => 'ତାରାଗୁଡ଼ିକ ରହିଥାନ୍ତି। ସବୁଦିନ।';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ଏପର୍ଯ୍ୟନ୍ତ ଯତ୍ନର $countଟି ମୁହୂର୍ତ୍ତ',
      one: 'ଏପର୍ଯ୍ୟନ୍ତ ଯତ୍ନର 1ଟି ମୁହୂର୍ତ୍ତ',
      zero: 'ଆପଣଙ୍କ ପ୍ରଥମ ତାରା ମାତ୍ର ଗୋଟିଏ ମୁହୂର୍ତ୍ତ ଦୂରରେ',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return 'ପ୍ରତ୍ୟେକ ଅଭ୍ୟାସ ଓ ଚେକ୍-ଇନ୍ ଗୋଟିଏ ତାରା ଯୋଡ଼େ। $nextଟି ତାରା ହେଲେ ଏକ ନୂଆ ନକ୍ଷତ୍ରମଣ୍ଡଳ ତିଆରି ହେବ।';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ତାରା',
      one: '1ଟି ତାରା',
    );
    return '$_temp0, ଯତ୍ନର ପ୍ରତ୍ୟେକ ମୁହୂର୍ତ୍ତ ପାଇଁ ଗୋଟିଏ';
  }

  @override
  String get homeFollowEyebrow => 'ଆଗରୁ ହୋଇଥିବା କଥାକୁ ଆଗକୁ ନେଇ';

  @override
  String get homeFollowBetter => 'ଭାବିଥିବାଠାରୁ ଭଲ ହେଲା';

  @override
  String get homeFollowStill => 'ଏବେ ବି ମନରେ ଅଛି';

  @override
  String get homeFollowTalk => 'ଏ ବିଷୟରେ କଥା ହେବା';

  @override
  String get homeFollowBetterReply =>
      'ଯେତିକି ଡର ଥିଲା, ତାଠାରୁ ଭଲ ହେଲା ଜାଣି ଖୁସି ଲାଗିଲା। ପରଥର ପାଇଁ ମନେ ରଖିବା ଭଳି କଥା।';

  @override
  String get homeFollowStillReply =>
      'ଠିକ୍ ଅଛି। କିଛି ମିନିଟ୍ ପାଇଁ ଏହାକୁ ଅଲଗା ରଖିଲେ ସାହାଯ୍ୟ ମିଳିପାରେ, କିମ୍ବା ଆମେ ଏ ବିଷୟରେ କଥା ହୋଇପାରିବା।';

  @override
  String get homePatternEyebrow => 'ଆପଣଙ୍କ ପ୍ୟାଟର୍ନ ଆକାର ନେଉଛି';

  @override
  String get homePatternBadge =>
      'ଆପଣଙ୍କୁ କେଉଁଥିରୁ ସବୁଠାରୁ ଅଧିକ ସାହାଯ୍ୟ ମିଳେ · ଶୀଘ୍ର ଆସୁଛି';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ଚେକ୍-ଇନ୍',
      one: 'ଗୋଟିଏ ଚେକ୍-ଇନ୍',
    );
    return 'ଆଉ $_temp0 ପରେ ଆପଣଙ୍କ ପ୍ରଥମ ପ୍ୟାଟର୍ନ ଏଠାରେ ଦେଖାଯିବ, ଯେପରି କେଉଁ ଅଭ୍ୟାସ ଆପଣଙ୍କ ସନ୍ଧ୍ୟାକୁ ଭଲ କରେ।';
  }

  @override
  String get homePatternReadyTitle => 'ଆପଣଙ୍କ ପ୍ରଥମ ପ୍ୟାଟର୍ନ ପ୍ରସ୍ତୁତ';

  @override
  String get homePatternReadyBody =>
      'ଆପଣଙ୍କ ନିଜ ଚେକ୍-ଇନ୍‌ରୁ ଦେଖନ୍ତୁ, ସାଧାରଣତଃ କେଉଁ ଜିନିଷ ଆପଣଙ୍କ ଦିନକୁ ଭଲ କରେ।';

  @override
  String get homeThoughtEyebrow => 'ଆଜିର ଭାବନା';

  @override
  String get homeThoughtAnother => 'ଆଉ ଏକ ଭାବନା';

  @override
  String get homeThought1Head => 'ନାମ ଦେଲେ, ସମ୍ଭାଳିବା ସହଜ।';

  @override
  String get homeThought1Body =>
      'ଏକ ଅନୁଭବକୁ ଶବ୍ଦରେ କହିଲେ ତାହା ଟିକେ ଛୋଟ ଲାଗିପାରେ।';

  @override
  String get homeThought2Head => 'ବିଶ୍ରାମ ମଧ୍ୟ କାମର ଅଂଶ।';

  @override
  String get homeThought2Body =>
      'ଏବେ ଟିକେ ଅଟକିବା ହିଁ ପରେ ଆଗକୁ ଚାଲୁରହିବାର ଉପାୟ।';

  @override
  String get homeThought3Head => 'ଆପଣଙ୍କ ନିଶ୍ୱାସ ସବୁବେଳେ ଆପଣଙ୍କ ସହିତ ଅଛି।';

  @override
  String get homeThought3Body =>
      'ଧୀରେ ନିଶ୍ୱାସ ଛାଡ଼ିଲେ ଶରୀର ଶାନ୍ତ ହେବାରେ ସାହାଯ୍ୟ ମିଳେ।';

  @override
  String get homeThought4Head => 'ଛୋଟ ବି ଗଣାଯାଏ।';

  @override
  String get homeThought4Body => 'ନିଜ ପାଇଁ ଦୁଇ ମିନିଟ୍‌ର ଯତ୍ନ ମଧ୍ୟ ଯତ୍ନ ହିଁ।';

  @override
  String get homeThought5Head => 'ଅନୁଭବଗୁଡ଼ିକ ଅତିଥି।';

  @override
  String get homeThought5Body =>
      'ସେମାନେ ଆସନ୍ତି, କିଛି ସମୟ ରହନ୍ତି, ତା\'ପରେ ଚାଲିଯାଆନ୍ତି।';

  @override
  String get homeThought6Head => 'ନିଜର ବନ୍ଧୁ ହୁଅନ୍ତୁ।';

  @override
  String get homeThought6Body =>
      'ଆପଣଙ୍କ ଭଳି ଦିନ କାଟିଥିବା ଜଣେ ବନ୍ଧୁଙ୍କୁ ଆପଣ କ\'ଣ କହିବେ? ସେଇ କଥା ନିଜକୁ କହି ଦେଖନ୍ତୁ।';

  @override
  String get homeThought7Head => 'ଗୋଟିଏ ଭଲ କଥା ଲକ୍ଷ୍ୟ କରନ୍ତୁ।';

  @override
  String get homeThought7Body =>
      'ତାହା ବଡ଼ ହେବା ଜରୁରୀ ନୁହେଁ। ଏକ ଗରମ କପ୍, ଏକ ମିଠା କଥା, ଟିକେ ଆକାଶ।';

  @override
  String get homeNoteEyebrowWrite => 'ଆସନ୍ତାକାଲିର ଆପଣଙ୍କ ପାଇଁ ଏକ ନୋଟ୍';

  @override
  String get homeNoteEyebrowRead => 'ଗତ ରାତିର ଏକ ନୋଟ୍';

  @override
  String get homeNotePrompt => 'ସକାଳ ପାଇଁ ଗୋଟିଏ ସ୍ନେହର ଧାଡ଼ି ଲେଖି ରଖନ୍ତୁ';

  @override
  String get homeTomorrowNoteHint =>
      'ଆଜିର ଦିନକୁ ଆପଣ ସମ୍ଭାଳି ନେଲେ। ଧୀରେ ଚାଲନ୍ତୁ।';

  @override
  String get homeNoteSave => 'ଆସନ୍ତାକାଲି ପାଇଁ ରଖନ୍ତୁ';

  @override
  String get homeNoteSaved =>
      'ସେଭ୍ ହେଲା। ଆପଣ ଉଠିଲେ ଏହା ଆପଣଙ୍କୁ ଅପେକ୍ଷା କରିଥିବ।';

  @override
  String get homeNoteChange => 'ନୂଆ ଗୋଟିଏ ଲେଖନ୍ତୁ';

  @override
  String homeNoteWritten(String time) {
    return 'ଆପଣ $timeରେ ଲେଖିଥିଲେ';
  }

  @override
  String get homeNoteNotSaved =>
      'ଆପଣଙ୍କ ନୋଟ୍ ସେଭ୍ ହେଲା ନାହିଁ। ଦୟାକରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get homeRhythmTitle => 'କେବେ ଏକ କୋମଳ ଚେକ୍-ଇନ୍ ଚାହାନ୍ତି?';

  @override
  String get homeRhythmBody =>
      'କେବଳ ଆପଣ ବାଛିଥିବା ସମୟରେ, ଦିନକୁ ଦୁଇଥରରୁ ଅଧିକ କେବେ ନୁହେଁ। ସେଟିଂସ୍‌ରେ ଯେକୌଣସି ସମୟରେ ବଦଳାଇ ପାରିବେ।';

  @override
  String get homeRhythmMornings => 'ସକାଳେ';

  @override
  String get homeRhythmEvenings => 'ସନ୍ଧ୍ୟାରେ';

  @override
  String get homeRhythmBoth => 'ଦୁଇଟି ଯାକ';

  @override
  String get homeRhythmNotNow => 'ଏବେ ନୁହେଁ';

  @override
  String get homeRhythmSaved =>
      'ହୋଇଗଲା। ସେଟିଂସ୍‌ରେ ସମୟ ଯେକୌଣସି ବେଳେ ବଦଳାଇ ପାରିବେ।';

  @override
  String get homeRhythmOff =>
      'କୌଣସି ଚେକ୍-ଇନ୍ ନାହିଁ। ଆପଣ ଯେବେ ବି ଖୋଲିବେ, Mettafy ଏଠାରେ ଅଛି।';

  @override
  String homeCompany(int count) {
    return 'ଗତ ଏକ ଘଣ୍ଟାରେ $count ଜଣ Mettafy ସହ ଏକ ଶାନ୍ତ ମୁହୂର୍ତ୍ତ କଟାଇଛନ୍ତି';
  }

  @override
  String get homeWeekMoodDays => 'ଆପଣ ଚେକ୍-ଇନ୍ କରିଥିବା ଦିନଗୁଡ଼ିକର ମୁଡ୍';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day: $mood';
  }

  @override
  String get homeWeekNoCheckIn => 'ଚେକ୍-ଇନ୍ ନାହିଁ';

  @override
  String homeTomorrowEyebrow(String day) {
    return 'ଆସନ୍ତାକାଲି · $day';
  }

  @override
  String get homeTomorrowWaits => 'ଆପଣ ଯେବେ ବି ପ୍ରସ୍ତୁତ, ଏହା ଏଠାରେ ରହିବ।';

  @override
  String get insRangeWeek => 'ସପ୍ତାହ';

  @override
  String get insRangeMonth => 'ମାସ';

  @override
  String get insRangeQuarter => '3 ମାସ';

  @override
  String get insRangeWeekPhrase => 'ଏହି ସପ୍ତାହ';

  @override
  String get insRangeMonthPhrase => 'ଗତ ଚାରି ସପ୍ତାହ';

  @override
  String get insRangeQuarterPhrase => 'ଗତ ତିନି ମାସ';

  @override
  String insPeriod(String start, String end) {
    return '$start ରୁ $end';
  }

  @override
  String get insMetricMood => 'ମୁଡ୍';

  @override
  String get insMetricSleep => 'ନିଦ';

  @override
  String get insMetricStress => 'ଚାପ';

  @override
  String get insMetricEnergy => 'ଶକ୍ତି';

  @override
  String get insMetricPractice => 'ଅଭ୍ୟାସ';

  @override
  String get insMetricCheckins => 'ଚେକ୍-ଇନ୍';

  @override
  String get insLegendMood => 'ମୁଡ୍, ନିଜେ ଦେଇଥିବା ରେଟିଂ';

  @override
  String get insLegendSleep => 'ନିଦ, ଘଣ୍ଟା (ଆନୁମାନିକ)';

  @override
  String get insLegendStress => 'ଚାପ, ନିଜେ ଦେଇଥିବା ରେଟିଂ';

  @override
  String get insLegendEnergy => 'ଶକ୍ତି, ନିଜେ ଦେଇଥିବା ରେଟିଂ';

  @override
  String get insLegendPractice => 'ଅଭ୍ୟାସ, ମିନିଟ୍';

  @override
  String get insLegendCheckins => 'ଚେକ୍-ଇନ୍';

  @override
  String insMinutes(int count) {
    return '$count ମିନିଟ୍';
  }

  @override
  String get insCheckedIn => 'ଚେକ୍-ଇନ୍ ହୋଇଛି';

  @override
  String get insNoCheckIn => 'ଚେକ୍-ଇନ୍ ନାହିଁ';

  @override
  String insDaysOfTotal(int count, int total) {
    return '$total ମଧ୍ୟରୁ $count ଦିନ';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$total ମଧ୍ୟରୁ $count';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return '$hours ଘ $minutes ମି';
  }

  @override
  String get insYouAddedNote => 'ଆପଣ ଏକ ନୋଟ୍ ଯୋଡ଼ିଥିଲେ।';

  @override
  String get insUsualForming => 'ଆପଣଙ୍କ ସାଧାରଣ ସୀମା ଏବେ ବି ତିଆରି ହେଉଛି।';

  @override
  String insUsualClose(String value) {
    return 'ଆପଣଙ୍କ ସାଧାରଣ ($value) ର ନିକଟତର।';
  }

  @override
  String insUsualLower(String value) {
    return 'ଆପଣଙ୍କ ସାଧାରଣ ($value) ଠାରୁ ଟିକେ କମ୍।';
  }

  @override
  String insUsualHigher(String value) {
    return 'ଆପଣଙ୍କ ସାଧାରଣ ($value) ଠାରୁ ଟିକେ ଅଧିକ।';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric: $range ପାଇଁ କୌଣସି ଏଣ୍ଟ୍ରି ନାହିଁ।';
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
    return '$range ରେ $metric। ସବୁଠାରୁ କମ୍ $low, $lowDay ରେ; ସବୁଠାରୁ ଅଧିକ $high, $highDay ରେ। $baseline';
  }

  @override
  String insChartEvent(String day, String note) {
    return '$day, $note';
  }

  @override
  String insChartWithMarkers(String summary, String markers) {
    return '$summary ଚିହ୍ନିତ: $markers';
  }

  @override
  String get insSeeTrend => 'ଧାରା ଦେଖନ୍ତୁ';

  @override
  String get insFindProfessional => 'ବିଶେଷଜ୍ଞ ଖୋଜନ୍ତୁ';

  @override
  String get insSignInToContinue => 'ଜାରି ରଖିବାକୁ ସାଇନ୍ ଇନ୍ କରନ୍ତୁ';

  @override
  String get insStateReady => 'ତଥ୍ୟ ସହିତ ଓଭରଭ୍ୟୁ';

  @override
  String get insStateLoading => 'ଲୋଡ୍ ହେଉଛି';

  @override
  String get insStateEmpty => 'ଖାଲି · ଏବେ ପର୍ଯ୍ୟନ୍ତ ଚେକ୍-ଇନ୍ ନାହିଁ';

  @override
  String get insStateInsufficient =>
      'ବେସଲାଇନ୍ ତିଆରି ହେଉଛି · 3ଟିରୁ କମ୍ ଚେକ୍-ଇନ୍';

  @override
  String get insStateConsent => 'ଧାରା ପାଇଁ ସମ୍ମତି ଦରକାର';

  @override
  String get insStateUpgrade => 'Mettafy Pro ଦରକାର · 3-ମାସର ଦୃଶ୍ୟ';

  @override
  String get insStateError => 'ତ୍ରୁଟି';

  @override
  String get insSectionMoodStress => 'ମୁଡ୍ ଏବଂ ଚାପ';

  @override
  String get insSectionMoodStressDesc =>
      'ହାରାହାରି ଏବଂ କେତେ ଦିନ ଆପଣ ନୋଟ୍ ଯୋଡ଼ିଥିଲେ (ନୋଟ୍ ନିଜେ କେବେ ନୁହେଁ)';

  @override
  String get insSectionSleep => 'ନିଦ';

  @override
  String get insSectionSleepDesc =>
      'ହାରାହାରି ଘଣ୍ଟା ଏବଂ ଆପଣଙ୍କ ସାଧାରଣଠାରୁ କମ୍ ଥିବା ରାତି';

  @override
  String get insSectionPractice => 'ଅଭ୍ୟାସ ଏବଂ ରୁଟିନ୍';

  @override
  String get insSectionPracticeDesc => 'ସେସନ୍ ଏବଂ ମିନିଟ୍';

  @override
  String get insSectionCheckins => 'ଚେକ୍-ଇନ୍ ନିୟମିତତା';

  @override
  String get insSectionCheckinsDesc => 'କେତେ ଦିନ ଆପଣ ଚେକ୍-ଇନ୍ କରିଥିଲେ';

  @override
  String get insSectionNotes => 'ଆପଣଙ୍କ ଚେକ୍-ଇନ୍ ନୋଟ୍';

  @override
  String get insSectionNotesDesc =>
      'ଡିଫଲ୍ଟ ଭାବେ ବନ୍ଦ। ଆପଣ ଅନ୍ତର୍ଭୁକ୍ତ ନକଲେ ନୋଟ୍ ଗୋପନୀୟ ରହେ';

  @override
  String get insSectionScreenings => 'ସ୍କ୍ରିନିଂ ଫଳାଫଳ';

  @override
  String get insSectionScreeningsDesc =>
      'କେବଳ ସର୍ବଶେଷ ଫଳାଫଳ। ଏକ ସ୍କ୍ରିନିଂ ଫଳାଫଳ, ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary $metric ସହିତ ତୁଳନା: $reading';
  }

  @override
  String get insLegendUsualRange => 'ଆପଣଙ୍କ ସାଧାରଣ ସୀମା';

  @override
  String get insLegendNoted => 'ଆପଣ ନୋଟ୍ କରିଥିବା କିଛି';

  @override
  String get insTableUsualForming => 'ସାଧାରଣ ଏବେ ତିଆରି ହେଉଛି';

  @override
  String get insTableNearUsual => 'ଆପଣଙ୍କ ସାଧାରଣ ନିକଟରେ';

  @override
  String get insTableAboveUsual => 'ଆପଣଙ୍କ ସାଧାରଣଠାରୁ ଅଧିକ';

  @override
  String get insTableBelowUsual => 'ଆପଣଙ୍କ ସାଧାରଣଠାରୁ କମ୍';

  @override
  String get insTableDay => 'ଦିନ';

  @override
  String get insTableDate => 'ତାରିଖ';

  @override
  String get insTableCompared => 'ସାଧାରଣ ସହିତ ତୁଳନା';

  @override
  String get insTableNoEntry => 'ଏଣ୍ଟ୍ରି ନାହିଁ';

  @override
  String get insTableNotEstimated => 'ଆନୁମାନ କରାଯାଇନାହିଁ';

  @override
  String get insTimeRange => 'ସମୟ ସୀମା';

  @override
  String get insCaptionWeek => 'ଏହି ସପ୍ତାହ';

  @override
  String get insCaptionMonth => 'ଗତ 4 ସପ୍ତାହ';

  @override
  String get insCaptionQuarter => 'ଗତ 3 ମାସ';

  @override
  String insOpenTrend(String metric) {
    return '$metric, ବିସ୍ତୃତ ଧାରା ଖୋଲନ୍ତୁ';
  }

  @override
  String insCheckinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ଚେକ୍-ଇନ୍',
      one: '1ଟି ଚେକ୍-ଇନ୍',
    );
    return '$_temp0';
  }

  @override
  String insTwoSentences(String first, String second) {
    return '$first $second';
  }

  @override
  String get insOutOfFive => '5 ମଧ୍ୟରୁ';

  @override
  String insUsualFormingProgress(String progress) {
    return 'ସାଧାରଣ ସୀମା ତିଆରି ହେଉଛି · $progress';
  }

  @override
  String get insHeatLess => 'କମ୍';

  @override
  String get insHeatMoreMinutes => 'ଅଧିକ ମିନିଟ୍';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return 'ଗତ $total ଦିନ ମଧ୍ୟରୁ $days ଦିନ ଅଭ୍ୟାସ';
  }

  @override
  String get insCheckinConsistency => 'ଚେକ୍-ଇନ୍ ନିୟମିତତା';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return 'ଗତ $total ଦିନ ମଧ୍ୟରୁ $days ଦିନ ଚେକ୍-ଇନ୍ କରିଛନ୍ତି';
  }

  @override
  String get insMissedDaysNote =>
      'କିଛି ଦିନ ଛାଡ଼ିଯିବା ଠିକ୍ ଅଛି। ଧାରା କେବଳ ଯାହା ଅଛି ତାହା ବ୍ୟବହାର କରେ ଏବଂ କେବେ ଅନୁମାନରେ ଖାଲି ସ୍ଥାନ ପୂରଣ କରେ ନାହିଁ।';

  @override
  String get insPersonalGoals => 'ବ୍ୟକ୍ତିଗତ ଲକ୍ଷ୍ୟ';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title: $caption';
  }

  @override
  String get insHowWorkedOut => 'ଏହା କିପରି ହିସାବ କରାଗଲା';

  @override
  String get insHideHowWorkedOut => 'ଏହା କିପରି ହିସାବ କରାଗଲା ଲୁଚାନ୍ତୁ';

  @override
  String get insFactUsed => 'କ\'ଣ ବ୍ୟବହାର କଲା';

  @override
  String get insFactWhen => 'କେବେ';

  @override
  String get insFactMayMean => 'ଏହାର ଅର୍ଥ କ\'ଣ ହୋଇପାରେ';

  @override
  String get insFactCannotTell => 'ଏହା କ\'ଣ କହିପାରିବ ନାହିଁ';

  @override
  String get insNotNow => 'ଏବେ ନୁହେଁ';

  @override
  String get insReviewPromptNote =>
      'ଏକ ପରାମର୍ଶ, ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ। ଆପଣ ନ ବାଛିଲେ କିଛି ସେୟାର୍ ହୁଏ ନାହିଁ।';

  @override
  String get insInsufficientTitle => 'ଧାରା ପାଇଁ ପ୍ରାୟ ଯଥେଷ୍ଟ';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ଚେକ୍-ଇନ୍',
      two: 'ଦୁଇଟି ଚେକ୍-ଇନ୍',
      one: 'ଗୋଟିଏ ଚେକ୍-ଇନ୍',
      zero: 'କୌଣସି ଚେକ୍-ଇନ୍ ନାହିଁ',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ଆଉ $countଟି',
      one: 'ଆଉ ଗୋଟିଏ',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return 'ଏ ପର୍ଯ୍ୟନ୍ତ $soFar। $more ହେଲେ ଆମେ ଅନୁମାନ ନକରି ଆପଣଙ୍କ ପ୍ରଥମ ରେଖା ଆଙ୍କିପାରିବୁ।';
  }

  @override
  String get insCheckInNow => 'ଏବେ ଚେକ୍-ଇନ୍ କରନ୍ତୁ';

  @override
  String get insInsufficientNote =>
      'ଆମେ କେବେ ଅନୁମାନରେ ଖାଲି ସ୍ଥାନ ପୂରଣ କରୁନାହିଁ।';

  @override
  String get insConsentTitle => 'ଧାରା ଏବଂ ଅନ୍ତର୍ଦୃଷ୍ଟି ଚାଲୁ କରନ୍ତୁ';

  @override
  String get insConsentBody =>
      'ଅନ୍ତର୍ଦୃଷ୍ଟି ଆପଣଙ୍କ ନିଜ ଚେକ୍-ଇନ୍ ଏବଂ ଅଭ୍ୟାସକୁ ଆପଣଙ୍କ ସାଧାରଣ ସହିତ ତୁଳନା କରେ ଏବଂ ଢାଞ୍ଚା ଦର୍ଶାଏ। କାହା ସହିତ କିଛି ସେୟାର୍ ହୁଏ ନାହିଁ।';

  @override
  String get insConsentCta => 'ଅନ୍ତର୍ଦୃଷ୍ଟି ଚାଲୁ କରନ୍ତୁ';

  @override
  String get insConsentNote =>
      'ଆପଣ ଯେକୌଣସି ସମୟରେ ଗୋପନୀୟତା ସେଟିଂସରେ ଏହାକୁ ବନ୍ଦ କରିପାରିବେ।';

  @override
  String get insErrorTitle => 'ଆମେ ଆପଣଙ୍କ ଅନ୍ତର୍ଦୃଷ୍ଟି ଲୋଡ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get insErrorBody =>
      'ଏହା ଆମ ପକ୍ଷରୁ କିମ୍ବା କନେକ୍ସନ୍‌ରେ ଏକ ସମସ୍ୟା। ଆପଣଙ୍କ ତଥ୍ୟ ସୁରକ୍ଷିତ।';

  @override
  String get insTryAgain => 'ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ';

  @override
  String get insErrorNote =>
      'ଏବେ ବି କାମ କରୁନାହିଁ? ଆପଣ ଏବେ କରୁଥିବା ଚେକ୍-ଇନ୍ ଆମେ ଫେରିବା ପରେ ଯୋଡ଼ାଯିବ।';

  @override
  String get insEmptyTitle => 'ଆପଣଙ୍କ ଧାରା ଏଠାରୁ ଆରମ୍ଭ ହୁଏ';

  @override
  String get insEmptyBody =>
      'କିଛି ଥର ଚେକ୍-ଇନ୍ କରନ୍ତୁ ଏବଂ ଏହି ପୃଷ୍ଠା ଆପଣଙ୍କ ନିଜ ଢାଞ୍ଚାରେ ଭରିଯିବ: ମୁଡ୍, ନିଦ ଏବଂ ଅଭ୍ୟାସ।';

  @override
  String get insEmptyCta => 'ପ୍ରଥମ ଚେକ୍-ଇନ୍ କରନ୍ତୁ';

  @override
  String get insEmptyNote => 'ଏଥିରେ ପ୍ରାୟ ଦଶ ସେକେଣ୍ଡ ଲାଗେ।';

  @override
  String insCheckinsDone(int done, int total) {
    return '$total ମଧ୍ୟରୁ $doneଟି ଚେକ୍-ଇନ୍ ସମ୍ପୂର୍ଣ୍ଣ';
  }

  @override
  String get insLoading => 'ଆପଣଙ୍କ ଅନ୍ତର୍ଦୃଷ୍ଟି ଲୋଡ୍ ହେଉଛି';

  @override
  String get insStatePickerTitle => 'ଅନ୍ତର୍ଦୃଷ୍ଟି ସ୍ଥିତି ପ୍ରିଭ୍ୟୁ';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first ଏବଂ $second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day: $note';
  }

  @override
  String get insCompareWith => 'ତୁଳନା କରନ୍ତୁ';

  @override
  String get insUsualFormingTitle => 'ଆପଣଙ୍କ ସାଧାରଣ ସୀମା ଏବେ ବି ତିଆରି ହେଉଛି';

  @override
  String insUsualFormingBody(String metric) {
    return 'ଆମେ ଏହାକୁ $metric ର 14 ଦିନର ରେଟିଂରୁ ସ୍ଥିର କରୁ। ସେ ପର୍ଯ୍ୟନ୍ତ ରେଖା କେବଳ ଆପଣ ଦେଇଥିବା ତଥ୍ୟ ଦେଖାଏ, ଏବଂ ଆମେ କୌଣସି ତୁଳନା କରୁନାହିଁ।';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return 'ସାଧାରଣ ସୀମା: $progress';
  }

  @override
  String insDaysAWeek(String count) {
    return 'ସପ୍ତାହରେ $count ଦିନ';
  }

  @override
  String insPerWeek(String value) {
    return 'ସପ୍ତାହରେ $value';
  }

  @override
  String get insComparedWithUsual => 'ଆପଣଙ୍କ ସାଧାରଣ ସହିତ ତୁଳନା';

  @override
  String get insYourUsual => 'ଆପଣଙ୍କ ସାଧାରଣ';

  @override
  String get insUsualExplained =>
      'ଆପଣଙ୍କ ସାଧାରଣ ହେଉଛି ଏହି ସପ୍ତାହ ପୂର୍ବର ଚାରି ସପ୍ତାହରେ ଆପଣଙ୍କ ନିଜ ଏଣ୍ଟ୍ରିର ମଧ୍ୟମ ମାନ।';

  @override
  String get insExplainShows => 'ଏହା କ\'ଣ ଦେଖାଏ';

  @override
  String get insExplainNotShow => 'ଏହା କ\'ଣ ଦେଖାଏ ନାହିଁ';

  @override
  String get insExplainNext => 'ଆପଣ ପରେ କ\'ଣ କରିପାରିବେ';

  @override
  String get insThingsNoted => 'ଆପଣ ନୋଟ୍ କରିଥିବା କଥା';

  @override
  String get insNothingNoted =>
      'ଏହି ସମୟରେ କିଛି ନୋଟ୍ ହୋଇନାହିଁ। ଯେଉଁ ଦିନ ଆପଣ ଚେକ୍-ଇନ୍‌ରେ ନୋଟ୍ ଯୋଡ଼ନ୍ତି ତାହା ଏଠାରେ ଏବଂ ଚାର୍ଟରେ ଚିହ୍ନିତ ହୁଏ; ନୋଟ୍ ନିଜେ ଗୋପନୀୟ ରହେ।';

  @override
  String get insKeepItGoing => 'ଏହାକୁ ଜାରି ରଖନ୍ତୁ';

  @override
  String get insRelatedActivities => 'ସମ୍ବନ୍ଧିତ ଅଭ୍ୟାସ';

  @override
  String insActivityMeta(int minutes, String category) {
    return '$minutes ମିନିଟ୍ · $category';
  }

  @override
  String get insShareView => 'ଏହି ଦୃଶ୍ୟ ଜଣେ ବିଶେଷଜ୍ଞଙ୍କ ସହିତ ସେୟାର୍ କରନ୍ତୁ';

  @override
  String get insReportWeekly => 'ସାପ୍ତାହିକ ରିପୋର୍ଟ';

  @override
  String get insReportMonthly => 'ମାସିକ ରିପୋର୍ଟ';

  @override
  String get insReportQuarterly => 'ତିନି ମାସର ସାରାଂଶ';

  @override
  String get insExportCopied =>
      'ସାରାଂଶ କପି ହେଲା। ଏହି ସଂସ୍କରଣରେ PDF ଏକ୍ସପୋର୍ଟ ଏବେ ପ୍ରସ୍ତୁତ ନାହିଁ।';

  @override
  String get insQuarterlyUpgradeTitle =>
      'ତ୍ରୈମାସିକ ରିପୋର୍ଟ Mettafy Pro ସହିତ ମିଳେ';

  @override
  String get insUseMonthlyReport => 'ମାସିକ ରିପୋର୍ଟ ବ୍ୟବହାର କରନ୍ତୁ';

  @override
  String get insReportLoadFailed => 'ଆମେ ଆପଣଙ୍କ ରିପୋର୍ଟ ଲୋଡ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get insCheckConnection =>
      'ଆପଣଙ୍କ କନେକ୍ସନ୍ ଯାଞ୍ଚ କରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get insReportLoading => 'ଆପଣଙ୍କ ରିପୋର୍ଟ ଲୋଡ୍ ହେଉଛି';

  @override
  String get insStatCheckins => 'ଚେକ୍-ଇନ୍';

  @override
  String get insStatPractice => 'ଅଭ୍ୟାସ';

  @override
  String get insStatAvgSleep => 'ହାରାହାରି ନିଦ';

  @override
  String get insWentWell => 'କ\'ଣ ଭଲ ହେଲା';

  @override
  String get insWorthNoticing => 'ଲକ୍ଷ୍ୟ କରିବା ଯୋଗ୍ୟ';

  @override
  String get insSuggestionNextWeek => 'ଆସନ୍ତା ସପ୍ତାହ ପାଇଁ ପରାମର୍ଶ';

  @override
  String get insSuggestion => 'ପରାମର୍ଶ';

  @override
  String get insUpdateRoutine => 'ମୋ ରୁଟିନ୍ ଅପଡେଟ୍ କରନ୍ତୁ';

  @override
  String get insTryIt => 'ଚେଷ୍ଟା କରନ୍ତୁ';

  @override
  String get insReportFootnote =>
      'ଆପଣଙ୍କ ନିଜ ଚେକ୍-ଇନ୍ ଏବଂ ଗତିବିଧିରୁ ତିଆରି। କ୍ଲିନିକାଲ୍ ମୂଲ୍ୟାଙ୍କନ ନୁହେଁ। ସାପ୍ତାହିକ, ମାସିକ ଏବଂ ତିନି ମାସର ରିପୋର୍ଟ ସମାନ ଢାଞ୍ଚାରେ ଥାଏ।';

  @override
  String get insShareWithPro => 'ଜଣେ ବିଶେଷଜ୍ଞଙ୍କ ସହିତ ସେୟାର୍ କରନ୍ତୁ';

  @override
  String get insShareIntro =>
      'କ\'ଣ ଅନ୍ତର୍ଭୁକ୍ତ ହେବ ବାଛନ୍ତୁ। ଆପଣ ତଳେ ସମ୍ମତି ନ ଦେବା ପର୍ଯ୍ୟନ୍ତ କିଛି ପଠାଯିବ ନାହିଁ, ଏବଂ ଆପଣ ପରେ ଆକ୍ସେସ୍ ପ୍ରତ୍ୟାହାର କରିପାରିବେ।';

  @override
  String insSharedWith(String name) {
    return '$name ଙ୍କ ସହିତ ସେୟାର୍ ହୋଇଛି';
  }

  @override
  String get insSharedWithGeneric => 'ଆପଣଙ୍କ ବିଶେଷଜ୍ଞଙ୍କ ସହିତ ସେୟାର୍ ହୋଇଛି';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ସେମାନେ କେବଳ ଆପଣ ବାଛିଥିବା $countଟି ବିଭାଗ $period ପାଇଁ ଦେଖନ୍ତି।',
      one: 'ସେମାନେ କେବଳ ଆପଣ ବାଛିଥିବା 1ଟି ବିଭାଗ $period ପାଇଁ ଦେଖନ୍ତି।',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => 'ପ୍ରତ୍ୟାହାର କରନ୍ତୁ';

  @override
  String get insWithdrawn =>
      'ଆକ୍ସେସ୍ ପ୍ରତ୍ୟାହାର ହେଲା। ସାରାଂଶ ଆଉ ସେୟାର୍ ହୋଇନାହିଁ।';

  @override
  String get insWhatToInclude => 'କ\'ଣ ଅନ୍ତର୍ଭୁକ୍ତ କରିବେ';

  @override
  String get insSendTo => 'କାହାକୁ ପଠାଇବେ';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · ଆପଣଙ୍କ କେୟାର ଟିମ୍';
  }

  @override
  String get insNobodyDownload => 'କାହାକୁ ନୁହେଁ, ମୁଁ ଡାଉନଲୋଡ୍ କରିବି';

  @override
  String get insKeepCopy => 'ନିଜ ପାଇଁ ଏକ କପି ରଖନ୍ତୁ';

  @override
  String get insPreviewWhatTheySee => 'ସେମାନେ କ\'ଣ ଦେଖିବେ ପ୍ରିଭ୍ୟୁ କରନ୍ତୁ';

  @override
  String get insPreview => 'ପ୍ରିଭ୍ୟୁ';

  @override
  String get insChooseOneSection =>
      'ଜାରି ରଖିବାକୁ ଅତି କମରେ ଗୋଟିଏ ବିଭାଗ ବାଛନ୍ତୁ।';

  @override
  String get insShareSummary => 'ସାରାଂଶ ସେୟାର୍ କରନ୍ତୁ';

  @override
  String get insExportPdf => 'PDF ଏକ୍ସପୋର୍ଟ କରନ୍ତୁ';

  @override
  String insConsentAgree(String name) {
    return 'ମୁଁ $name ଙ୍କ ସହିତ ଏହି ସାରାଂଶ ସେୟାର୍ କରିବାକୁ ସମ୍ମତି ଦେଉଛି।';
  }

  @override
  String get insConsentDetail =>
      'ସେମାନେ କେବଳ ଉପରୋକ୍ତ ବିଭାଗଗୁଡ଼ିକ ଦେଖିବେ। ମୁଁ ଯେକୌଣସି ସମୟରେ ଗୋପନୀୟତା ସେଟିଂସରେ ଆକ୍ସେସ୍ ପ୍ରତ୍ୟାହାର କରିପାରିବି।';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => 'ଚିହ୍ନିତ';

  @override
  String get insNotChecked => 'ଚିହ୍ନିତ ନୁହେଁ';

  @override
  String get insPreviewNotes =>
      'ଏହି ସମୟର ଆପଣଙ୍କ ଚେକ୍-ଇନ୍ ନୋଟ୍, ପୂରା ଦେଖାଯାଇଛି।';

  @override
  String get insPreviewScreenings =>
      'ଆପଣଙ୍କ ସର୍ବଶେଷ ସ୍କ୍ରିନିଂ ଫଳାଫଳ। ଏକ ସ୍କ୍ରିନିଂ ଫଳାଫଳ, ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ।';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return '$name ସମ୍ମତି ସହିତ ସେୟାର୍ କରିଥିବା ନିଜେ ଜଣାଇଥିବା ତଥ୍ୟ। କ୍ଲିନିକାଲ୍ ମୂଲ୍ୟାଙ୍କନ ନୁହେଁ।';
  }

  @override
  String insNotIncluded(String sections) {
    return 'ଅନ୍ତର୍ଭୁକ୍ତ ନୁହେଁ: $sections।';
  }

  @override
  String get insNotIncludedNothing => 'ଅନ୍ତର୍ଭୁକ୍ତ ନୁହେଁ: କିଛି ଛାଡ଼ାଯାଇନାହିଁ।';

  @override
  String get insTitle => 'ଅନ୍ତର୍ଦୃଷ୍ଟି';

  @override
  String get insWhatWeNoticed => 'ଆମେ କ\'ଣ ଲକ୍ଷ୍ୟ କଲୁ';

  @override
  String get insOverviewFootnote =>
      'ଆପଣଙ୍କ ନିଜ ଚେକ୍-ଇନ୍ ଏବଂ ଗତିବିଧିରୁ ତିଆରି। କ୍ଲିନିକାଲ୍ ମୂଲ୍ୟାଙ୍କନ ନୁହେଁ।';

  @override
  String get insViewAsChart => 'ଚାର୍ଟ ଭାବେ ଦେଖନ୍ତୁ';

  @override
  String get insViewAsTable => 'ଟେବୁଲ୍ ଭାବେ ଦେଖନ୍ତୁ';

  @override
  String get insDownloadPdf => 'PDF ଭାବେ ଡାଉନଲୋଡ୍ କରନ୍ତୁ';

  @override
  String get insWebSubtitle =>
      'ଆପଣଙ୍କ ନିଜ ଢାଞ୍ଚା, ଆପଣଙ୍କ ସାଧାରଣ ସହିତ ତୁଳନା। ଆପଣଙ୍କ ଚେକ୍-ଇନ୍ ଏବଂ ଗତିବିଧିରୁ ତିଆରି।';

  @override
  String get insPreviewStates => 'ଅନ୍ତର୍ଦୃଷ୍ଟି ସ୍ଥିତି ପ୍ରିଭ୍ୟୁ କରନ୍ତୁ';

  @override
  String get insStatCheckinDays => 'ଚେକ୍-ଇନ୍ ଦିନ';

  @override
  String get insStatAverageSleep => 'ହାରାହାରି ନିଦ';

  @override
  String get insStatAverageMood => 'ହାରାହାରି ମୁଡ୍, 5 ମଧ୍ୟରୁ';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source। $period।';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period। ନିଜ ପାଇଁ ରଖନ୍ତୁ କିମ୍ବା ଆପଣଙ୍କ କେୟାର ଟିମ୍‌ର କାହା ସହିତ ସେୟାର୍ କରନ୍ତୁ।';
  }

  @override
  String get insDownloadPdfShort => 'PDF ଡାଉନଲୋଡ୍';

  @override
  String get onbTagline => 'ଦିନକୁ ଦିନ, ଆହୁରି ସ୍ଥିର ଅନୁଭବ କରନ୍ତୁ';

  @override
  String get onbSplashOpening => 'Mettafy ଖୋଲୁଛି';

  @override
  String onbStepOf(int step, int total) {
    return '$totalରୁ ପଦକ୍ଷେପ $step';
  }

  @override
  String get onbBack => 'ପଛକୁ';

  @override
  String get onbSkip => 'ଛାଡ଼ନ୍ତୁ';

  @override
  String get onbContinue => 'ଜାରି ରଖନ୍ତୁ';

  @override
  String get onbOptional => 'ଇଚ୍ଛାଧୀନ';

  @override
  String get onbDone => 'ହୋଇଗଲା';

  @override
  String get onbWelcomeOrbLabel => 'Mettafy ସାଥୀ';

  @override
  String get onbWelcomeBody =>
      'ଆପଣଙ୍କ ମନ ପାଇଁ ଜଣେ ସାଥୀ: ଚେକ୍-ଇନ୍ କରନ୍ତୁ, ଅଭ୍ୟାସ କରନ୍ତୁ, ଏବଂ ଚାହିଁଲେ ଜଣେ ବିଶେଷଜ୍ଞଙ୍କ ସହ ଯୋଗାଯୋଗ କରନ୍ତୁ।';

  @override
  String get onbCreateAccount => 'ଆପଣଙ୍କ ଆକାଉଣ୍ଟ ତିଆରି କରନ୍ତୁ';

  @override
  String get onbHaveAccount => 'ମୋର ପୂର୍ବରୁ ଆକାଉଣ୍ଟ ଅଛି';

  @override
  String get onbWelcomeAdultsNote =>
      '18 ବର୍ଷ ଓ ତଦୂର୍ଦ୍ଧ୍ୱ ବୟସ୍କଙ୍କ ପାଇଁ। Mettafy ଆପଣଙ୍କ ସୁସ୍ଥତାରେ ସହାୟତା କରେ, କିନ୍ତୁ ବିଶେଷଜ୍ଞ ଚିକିତ୍ସାର ବିକଳ୍ପ ନୁହେଁ।';

  @override
  String get onbProSignInLink => 'ବିଶେଷଜ୍ଞ ସାଇନ୍-ଇନ୍';

  @override
  String get onbAdminSignInLink => 'ଆଡମିନ୍ ସାଇନ୍-ଇନ୍';

  @override
  String get onbWelcomeStoryTitle =>
      'ଦୈନନ୍ଦିନ ମାନସିକ ସୁସ୍ଥତା ପାଇଁ ଏକ ବୁଦ୍ଧିମାନ ସାଥୀ';

  @override
  String get onbWelcomeStoryBody =>
      'ସ୍କ୍ରିନିଂ, ଦୈନିକ ଅଭ୍ୟାସ ଓ ମଣିଷଙ୍କ ଯତ୍ନ, ଗୋଟିଏ ଶାନ୍ତ ସ୍ଥାନରେ। ଆପଣଙ୍କ ଫୋନ୍, ଟାବଲେଟ୍ କିମ୍ବା କମ୍ପ୍ୟୁଟରରେ ବ୍ୟବହାର କରନ୍ତୁ।';

  @override
  String get onbStoryTitle => 'କିଛି ପ୍ରଶ୍ନ, ଯାହାଦ୍ୱାରା ଏହା ଆପଣଙ୍କ ନିଜର ଲାଗିବ';

  @override
  String get onbStoryBody =>
      'ପ୍ରାୟ ପାଞ୍ଚ ମିନିଟ୍। ଯାହାର ଉତ୍ତର ଦେବାକୁ ଚାହୁଁନାହାନ୍ତି ଛାଡ଼ିଦିଅନ୍ତୁ, ଏବଂ ପରେ ଆପଣଙ୍କ ଫୋନ୍‌ରେ ପୁଣି ଆରମ୍ଭ କରନ୍ତୁ।';

  @override
  String get onbStoryPointPrivate => 'ଆପଣଙ୍କ ଉତ୍ତର କେବଳ ଆପଣଙ୍କ ପାଇଁ ଗୋପନୀୟ';

  @override
  String get onbStoryPointScreening =>
      'ସ୍କ୍ରିନିଂ ଆପଣଙ୍କୁ ସହାୟତା କରେ। ଏହା କେବେ ରୋଗ ନିର୍ଣ୍ଣୟ କରେ ନାହିଁ';

  @override
  String get onbStoryPointDevices =>
      'ଏଠାରେ ଆରମ୍ଭ କରନ୍ତୁ, ଯେକୌଣସି ଡିଭାଇସ୍‌ରେ ଶେଷ କରନ୍ତୁ';

  @override
  String get onbStoryPointTwoStep => 'ପ୍ରତ୍ୟେକ ସାଇନ୍-ଇନ୍‌ରେ ଦୁଇ-ପଦକ୍ଷେପ ଯାଞ୍ଚ';

  @override
  String get onbAccountEye => 'ଆକାଉଣ୍ଟ';

  @override
  String get onbAccountTitle => 'ଆପଣଙ୍କ ଆକାଉଣ୍ଟ ତିଆରି କରନ୍ତୁ';

  @override
  String get onbAccountBody =>
      'ଆପଣଙ୍କ ଇମେଲ୍ ଦ୍ୱାରା ଆପଣ ସାଇନ୍ ଇନ୍ କରିବେ ଓ ଆକାଉଣ୍ଟ ଫେରିପାଇବେ। ଅନ୍ୟ କେହି ଏହା ଦେଖନ୍ତି ନାହିଁ।';

  @override
  String get onbAccountCta => 'ଆକାଉଣ୍ଟ ତିଆରି କରନ୍ତୁ';

  @override
  String get onbAccountErrorTitle => 'ଆମେ ଆପଣଙ୍କ ଆକାଉଣ୍ଟ ତିଆରି କରିପାରିଲୁ ନାହିଁ';

  @override
  String get onbFirstNameLabel => 'ପ୍ରଥମ ନାମ';

  @override
  String get onbFirstNameHint => 'ଆମେ ଆପଣଙ୍କୁ କଣ ବୋଲି ଡାକିବୁ?';

  @override
  String get onbEmailLabel => 'ଇମେଲ୍ ଠିକଣା';

  @override
  String get onbEmailHint => 'you@example.com';

  @override
  String get onbPasswordLabel => 'ପାସୱାର୍ଡ';

  @override
  String get onbPasswordHint => 'ଏକ ପାସୱାର୍ଡ ବାଛନ୍ତୁ';

  @override
  String get onbPasswordHelper =>
      'ଅତି କମରେ 12ଟି ଅକ୍ଷର। ଏକ ଛୋଟ ବାକ୍ୟାଂଶ ଭଲ କାମ କରେ।';

  @override
  String get onbNameError => 'ଆମେ ଆପଣଙ୍କୁ କଣ ବୋଲି ଡାକିବୁ କୁହନ୍ତୁ';

  @override
  String get onbEmailRequired => 'ଆପଣଙ୍କ ଇମେଲ୍ ଠିକଣା ଦିଅନ୍ତୁ';

  @override
  String get onbEmailInvalid =>
      'ଇମେଲ୍ ଠିକଣା ଯାଞ୍ଚ କରନ୍ତୁ। ଏହା you@example.com ଭଳି ଦେଖାଯିବା ଉଚିତ';

  @override
  String get onbPasswordError =>
      'ଅତି କମରେ 12ଟି ଅକ୍ଷର ବ୍ୟବହାର କରନ୍ତୁ। ଏକ ଛୋଟ ବାକ୍ୟାଂଶ ଭଲ କାମ କରେ।';

  @override
  String get onbLoginEye => 'ଲଗ୍ ଇନ୍';

  @override
  String get onbLoginTitle => 'ପୁଣି ସ୍ୱାଗତ';

  @override
  String get onbLoginBody => 'ଯେଉଁଠି ଛାଡ଼ିଥିଲେ ସେଠାରୁ ଆରମ୍ଭ କରନ୍ତୁ।';

  @override
  String get onbLoginCta => 'ଲଗ୍ ଇନ୍';

  @override
  String get onbLoginForgot => 'ପାସୱାର୍ଡ ଭୁଲିଗଲେ କି?';

  @override
  String get onbSignInStoryBody =>
      'ଯେଉଁଠି ଛାଡ଼ିଥିଲେ ସେଠାରୁ ଆରମ୍ଭ କରନ୍ତୁ: ଆପଣଙ୍କ ରୁଟିନ୍, ଚେକ୍-ଇନ୍ ଓ ସେଭ୍ କରିଥିବା ସବୁକିଛି।';

  @override
  String get onbSignInEmailInvalid => 'ଇମେଲ୍ ଠିକଣା ଯାଞ୍ଚ କରନ୍ତୁ';

  @override
  String get onbPasswordRequired => 'ଆପଣଙ୍କ ପାସୱାର୍ଡ ଦିଅନ୍ତୁ';

  @override
  String get onbRecoveryCodeError => 'ପୂରା ରିକଭରି କୋଡ୍ ଦିଅନ୍ତୁ';

  @override
  String get onbCodeError => 'ଆପଣଙ୍କ ଅଥେଣ୍ଟିକେଟର୍ ଆପ୍‌ରୁ 6ଟି ଅଙ୍କ ଦିଅନ୍ତୁ';

  @override
  String get onbForgotToast =>
      'ସେହି ଇମେଲ୍‌ରେ ଆକାଉଣ୍ଟ ଥିଲେ, ରିସେଟ୍ ଲିଙ୍କ୍ ପଠାଯାଉଛି।';

  @override
  String get onbProStoryTitle =>
      'ଆପଣଙ୍କ କ୍ଲାଏଣ୍ଟ, କେବଳ ସେମାନେ ସେୟାର୍ କରିବାକୁ ବାଛିଥିବା ସୂଚନା ସହ';

  @override
  String get onbProStoryBody =>
      'ଆପଏଣ୍ଟମେଣ୍ଟ, ସେୟାର୍ ହୋଇଥିବା ସ୍କ୍ରିନିଂ ଓ କେୟାର୍ ପ୍ଲାନ୍ ଦେଖିବାକୁ ଆପଣଙ୍କ Mettafy ୱର୍କସ୍ପେସ୍‌ରେ ସାଇନ୍ ଇନ୍ କରନ୍ତୁ।';

  @override
  String get onbProStoryPointClients =>
      'ଆପଣ କଣ ଦେଖିପାରିବେ ତାହା କ୍ଲାଏଣ୍ଟ ସ୍ଥିର କରନ୍ତି';

  @override
  String get onbProStoryPointRecorded => 'ପ୍ରତ୍ୟେକ ଆକ୍ସେସ୍ ରେକର୍ଡ ହୁଏ';

  @override
  String get onbAdminStoryTitle => 'Mettafyକୁ ସୁରକ୍ଷିତ ଭାବେ ଚଳାନ୍ତୁ';

  @override
  String get onbAdminStoryBody =>
      'ବିଷୟବସ୍ତୁ, ଉପକରଣ, ଲୋକ ଓ ନୀତି। ଆଡମିନ୍ କେବେ ନୋଟ୍ କିମ୍ବା କଥାବାର୍ତ୍ତାର ଲେଖା ଦେଖନ୍ତି ନାହିଁ।';

  @override
  String get onbAdminStoryPointRoles => 'ଭୂମିକା-ଆଧାରିତ ଆକ୍ସେସ୍, ସର୍ଭରରେ ଲାଗୁ';

  @override
  String get onbAdminStoryPointAudit =>
      'ପ୍ରତ୍ୟେକ କାର୍ଯ୍ୟ ଅଡିଟ୍ ଲଗ୍‌ରେ ରେକର୍ଡ ହୁଏ';

  @override
  String get onbProSignInEye => 'ବିଶେଷଜ୍ଞ ୱର୍କସ୍ପେସ୍';

  @override
  String get onbProSignInTitle => 'ଆପଣଙ୍କ ୱର୍କସ୍ପେସ୍‌ରେ ସାଇନ୍ ଇନ୍ କରନ୍ତୁ';

  @override
  String get onbProSignInBody =>
      'ଆପଣଙ୍କ ଯାଞ୍ଚିତ କାର୍ଯ୍ୟ ଆକାଉଣ୍ଟ ବ୍ୟବହାର କରନ୍ତୁ। ଆପଣଙ୍କ କ୍ଲାଏଣ୍ଟଙ୍କୁ ସୁରକ୍ଷିତ ରଖିବା ପାଇଁ ଏକ ଦ୍ୱିତୀୟ ପଦକ୍ଷେପ ଆସିବ।';

  @override
  String get onbAdminSignInEye => 'ପ୍ରଶାସନ';

  @override
  String get onbAdminSignInTitle => 'ଆଡମିନ୍ କନସୋଲ୍‌ରେ ସାଇନ୍ ଇନ୍ କରନ୍ତୁ';

  @override
  String get onbAdminSignInBody =>
      'ଆପଣଙ୍କ ଆଡମିନିଷ୍ଟ୍ରେଟର୍ ଆକାଉଣ୍ଟ ବ୍ୟବହାର କରନ୍ତୁ। ପ୍ରତ୍ୟେକ ସାଇନ୍-ଇନ୍‌ରେ ଏକ ଦ୍ୱିତୀୟ ପଦକ୍ଷେପ ଆସିବ।';

  @override
  String get onbSignInErrorTitle => 'ତାହା କାମ କଲା ନାହିଁ';

  @override
  String get onbWorkEmailLabel => 'କାର୍ଯ୍ୟ ଇମେଲ୍';

  @override
  String get onbSignInPasswordHint => 'ଆପଣଙ୍କ ପାସୱାର୍ଡ';

  @override
  String get onbNewToMettafy => 'Mettafyରେ ନୂଆ କି?';

  @override
  String get onbCreateAnAccount => 'ଏକ ଆକାଉଣ୍ଟ ତିଆରି କରନ୍ତୁ';

  @override
  String get onbWorkspaceAccountsNote =>
      'ୱର୍କସ୍ପେସ୍ ଆକାଉଣ୍ଟ ଯାଞ୍ଚ ପରେ Mettafy ଦ୍ୱାରା ତିଆରି କରାଯାଏ। ଆକ୍ସେସ୍ ଦରକାର ହେଲେ, ଆପଣଙ୍କ ସଂସ୍ଥାର ଆଡମିନିଷ୍ଟ୍ରେଟରଙ୍କୁ ପଚାରନ୍ତୁ।';

  @override
  String get onbTwoStepTitle => 'ଦୁଇ-ପଦକ୍ଷେପ ଯାଞ୍ଚ';

  @override
  String get onbVerifyAndSignIn => 'ଯାଞ୍ଚ କରି ସାଇନ୍ ଇନ୍ କରନ୍ତୁ';

  @override
  String get onbUseAuthenticator => 'ବଦଳରେ ମୋ ଅଥେଣ୍ଟିକେଟର୍ ଆପ୍ ବ୍ୟବହାର କରନ୍ତୁ';

  @override
  String get onbUseRecoveryCode => 'ବଦଳରେ ରିକଭରି କୋଡ୍ ବ୍ୟବହାର କରନ୍ତୁ';

  @override
  String get onbSecondStepEye => 'ଦ୍ୱିତୀୟ ପଦକ୍ଷେପ';

  @override
  String get onbRecoveryTitle => 'ଏକ ରିକଭରି କୋଡ୍ ଦିଅନ୍ତୁ';

  @override
  String get onbCodeTitle => 'ଆପଣଙ୍କ ଆପ୍‌ରୁ କୋଡ୍ ଦିଅନ୍ତୁ';

  @override
  String get onbRecoveryBody =>
      'ଯାଞ୍ଚ ସେଟ୍ ଅପ୍ କରିବା ବେଳେ ସେଭ୍ କରିଥିବା ରିକଭରି କୋଡ୍ ମଧ୍ୟରୁ ଗୋଟିଏ ବ୍ୟବହାର କରନ୍ତୁ। ପ୍ରତ୍ୟେକ କୋଡ୍ ଥରେ କାମ କରେ।';

  @override
  String get onbCodeBody =>
      'ଆପଣଙ୍କ ଅଥେଣ୍ଟିକେଟର୍ ଆପ୍ ଖୋଲନ୍ତୁ ଏବଂ Mettafy ପାଇଁ ଦେଖାଯାଉଥିବା 6-ଅଙ୍କ କୋଡ୍ ଟାଇପ୍ କରନ୍ତୁ।';

  @override
  String get onbRecoveryCodeLabel => 'ରିକଭରି କୋଡ୍';

  @override
  String get onbCodeLabel => '6-ଅଙ୍କ କୋଡ୍';

  @override
  String get onbAdminTwoStepNote =>
      'ଆଡମିନ୍ ଆକାଉଣ୍ଟ ସର୍ବଦା ଦୁଇ-ପଦକ୍ଷେପ ଯାଞ୍ଚ ବ୍ୟବହାର କରେ। ନୂଆ ଡିଭାଇସ୍‌ରୁ ସାଇନ୍ ଇନ୍ ଅଡିଟ୍ ଲଗ୍‌ରେ ରେକର୍ଡ ହୁଏ।';

  @override
  String get onbProTwoStepNote =>
      'ବିଶେଷଜ୍ଞ ଆକାଉଣ୍ଟ ସର୍ବଦା ଦୁଇ-ପଦକ୍ଷେପ ଯାଞ୍ଚ ବ୍ୟବହାର କରେ, କାରଣ ସେଥିରେ ଅନ୍ୟମାନଙ୍କ ସେୟାର୍ ହୋଇଥିବା ସୂଚନା ଖୋଲେ।';

  @override
  String get onbAgeEye => 'ଯୋଗ୍ୟତା';

  @override
  String get onbAgeTitle => 'ଆପଣଙ୍କ ବୟସ 18 ବା ତାଠାରୁ ଅଧିକ କି?';

  @override
  String get onbAgeBody =>
      'Mettafy ବୟସ୍କଙ୍କ ପାଇଁ ତିଆରି। ଆମେ ଥରେ ପଚାରୁ ଏବଂ କେବଳ ଆପଣଙ୍କ ଉତ୍ତର ରଖୁ।';

  @override
  String get onbAgeYes => 'ହଁ, ମୋ ବୟସ 18 ବା ତାଠାରୁ ଅଧିକ';

  @override
  String get onbAgeNo => 'ନା, ମୋ ବୟସ 18ରୁ କମ୍';

  @override
  String get onbUnderageTitle => 'Mettafy ବୟସ୍କଙ୍କ ପାଇଁ ତିଆରି';

  @override
  String get onbUnderageBody =>
      'ଆମକୁ ଜଣାଇଥିବାରୁ ଧନ୍ୟବାଦ। Mettafy 18 ବର୍ଷ ଓ ତଦୂର୍ଦ୍ଧ୍ୱ ଲୋକଙ୍କ ପାଇଁ ତିଆରି, ତେଣୁ ଆମେ ଆପଣଙ୍କ ପାଇଁ ଆକାଉଣ୍ଟ ତିଆରି କରିପାରିବୁ ନାହିଁ। ଆପଣ ଦେଇଥିବା ବିବରଣୀ ଆମେ ରଖିନାହୁଁ।';

  @override
  String get onbUnderageSupportTitle => 'କଥା ହେବାକୁ କେହି ଜଣେ, ଯେକୌଣସି ସମୟରେ';

  @override
  String get onbUnderageSupportBody =>
      'ଯଦି ମନ ଭାରି ଲାଗୁଛି, ମାଗଣା ଓ ଗୋପନୀୟ ସହାୟତା ଏବେ ଉପଲବ୍ଧ।';

  @override
  String get onbGetHelp => 'ସାହାଯ୍ୟ ନିଅନ୍ତୁ';

  @override
  String get onbUnderageBackToStart => 'ଆରମ୍ଭକୁ ଫେରନ୍ତୁ';

  @override
  String get onbUnderageWrongAnswer => 'ମୁଁ ଭୁଲ ଉତ୍ତର ବାଛିଥିଲି';

  @override
  String get onbLanguageEye => 'ଭାଷା';

  @override
  String get onbLanguageTitle => 'କେଉଁ ଭାଷା ଆପଣଙ୍କୁ ସବୁଠାରୁ ସହଜ ଲାଗେ?';

  @override
  String get onbLanguageBody =>
      'ଆପଣ ଏହାକୁ ଯେକୌଣସି ସମୟରେ ସେଟିଂସ୍‌ରେ ବଦଳାଇପାରିବେ।';

  @override
  String get onbAccessTitle => 'ସୁବିଧା ଓ ଆକ୍ସେସିବିଲିଟି';

  @override
  String get onbAccessBody =>
      'ଏବେ କିମ୍ବା ଯେକୌଣସି ସମୟରେ ସେଟିଂସ୍‌ରେ ସେଟ୍ କରନ୍ତୁ।';

  @override
  String get onbAccessLargerText => 'ବଡ଼ ଲେଖା';

  @override
  String get onbAccessLargerTextBody => 'ପୂରା ଆପ୍‌ରେ ବଡ଼ ଅକ୍ଷର';

  @override
  String get onbAccessReduceMotion => 'ଗତି କମାନ୍ତୁ';

  @override
  String get onbAccessReduceMotionBody => 'କମ୍ ଆନିମେସନ୍ ସହ ଶାନ୍ତ ସ୍କ୍ରିନ୍';

  @override
  String get onbAccessCaptions => 'କ୍ୟାପସନ୍ ଓ ଟ୍ରାନ୍ସକ୍ରିପ୍ଟ';

  @override
  String get onbAccessCaptionsBody => 'ପ୍ରତ୍ୟେକ ଅଡିଓ ଓ ଭିଡିଓ ସେସନ୍‌ରେ ଦେଖାଯାଏ';

  @override
  String get onbIntroEye => 'ଏହା କିପରି କାମ କରେ';

  @override
  String get onbIntroTitle => 'Mettafy ଆପଣଙ୍କ ସହ କଣ କରିପାରିବ';

  @override
  String get onbIntroBody =>
      'ଚାରି ପ୍ରକାର ସହାୟତା, ଏକାସାଙ୍ଗରେ କିମ୍ବା ଗୋଟିଏ ଗୋଟିଏ କରି ବ୍ୟବହାର କରନ୍ତୁ।';

  @override
  String get onbIntroUnderstandTitle => 'ଆପଣ କେଉଁଠି ଅଛନ୍ତି ବୁଝନ୍ତୁ';

  @override
  String get onbIntroUnderstandBody =>
      'ଛୋଟ ସୁସ୍ଥତା ଯାଞ୍ଚ ଯାହା ଆପଣଙ୍କୁ ଏକ ଧାରଣା ଦିଏ, କେବେ ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ।';

  @override
  String get onbIntroPractiseTitle => 'ପ୍ରତିଦିନ ଟିକେ ଅଭ୍ୟାସ କରନ୍ତୁ';

  @override
  String get onbIntroPractiseBody =>
      'ଯୋଗ, ପ୍ରାଣାୟାମ, ଧ୍ୟାନ ଓ ନିଦ ସହାୟତା, ଆପଣଙ୍କ ଦିନ ଅନୁସାରେ।';

  @override
  String get onbIntroThinkTitle => 'ମନ ଖୋଲି କଥା କୁହନ୍ତୁ';

  @override
  String get onbIntroThinkBody => 'ଯେକୌଣସି ସମୟରେ କଥା ହେବା ପାଇଁ ଜଣେ AI ସାଥୀ।';

  @override
  String get onbIntroPersonTitle => 'ଜଣେ ମଣିଷଙ୍କ ସହ ଯୋଗାଯୋଗ କରନ୍ତୁ';

  @override
  String get onbIntroPersonBody =>
      'ଯେତେବେଳେ ଆପଣ ମଣିଷଙ୍କ ଯତ୍ନ ଚାହିଁବେ, ମନୋରୋଗ ବିଶେଷଜ୍ଞ, ମନୋବୈଜ୍ଞାନିକ ଓ କାଉନସେଲର।';

  @override
  String get onbGoalsEye => 'ଆପଣଙ୍କ ଲକ୍ଷ୍ୟ';

  @override
  String get onbGoalsTitle => 'ଆପଣ କେଉଁଥିରେ ଉନ୍ନତି ଚାହାଁନ୍ତି?';

  @override
  String get onbGoalsBody =>
      'ଯେତେ ଖାପ ଖାଏ ବାଛନ୍ତୁ। ଏହା ଆପଣଙ୍କ ପ୍ରଥମ ରୁଟିନ୍ ଗଢ଼େ।';

  @override
  String get onbGoalSleep => 'ଭଲ ନିଦ';

  @override
  String get onbGoalCalm => 'ଅଧିକ ଶାନ୍ତ ଅନୁଭବ';

  @override
  String get onbGoalStress => 'ଚାପ ସମ୍ଭାଳିବା';

  @override
  String get onbGoalMood => 'ମୁଡ୍ ଭଲ କରିବା';

  @override
  String get onbGoalFocus => 'ଭଲ ଧ୍ୟାନ';

  @override
  String get onbGoalHabit => 'ଦୈନିକ ଅଭ୍ୟାସ ଗଢ଼ିବା';

  @override
  String get onbConcernsEye => 'ବର୍ତ୍ତମାନ';

  @override
  String get onbConcernsTitle => 'ଆଜିକାଲି କିଛି ଆପଣଙ୍କ ମନରେ ଭାରି ଲାଗୁଛି କି?';

  @override
  String get onbConcernsBody => 'ଇଚ୍ଛାଧୀନ। ଯାହା ଲାଗୁ ହୁଏ ବାଛନ୍ତୁ।';

  @override
  String get onbConcernsWhy =>
      'ଆମେ କାହିଁକି ପଚାରୁ: ଏହି ଉତ୍ତର କେବଳ ପରାମର୍ଶଗୁଡ଼ିକୁ ଆପଣଙ୍କ ଅନୁସାରେ କରେ। ଏହା ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ ଏବଂ ଆପଣ ନ ଚାହିଁଲେ କେବେ ସେୟାର୍ ହୁଏ ନାହିଁ।';

  @override
  String get onbConcernWindingDown => 'ଆରାମ କରିବାରେ ଅସୁବିଧା';

  @override
  String get onbConcernWorry => 'ଚିନ୍ତା ଯାହା ମନରୁ ଯାଉନାହିଁ';

  @override
  String get onbConcernLowEnergy => 'କମ୍ ଶକ୍ତି କିମ୍ବା ମୁଡ୍';

  @override
  String get onbConcernLonely => 'ଏକାକୀ ଅନୁଭବ';

  @override
  String get onbConcernPressure => 'କାମ କିମ୍ବା ପାଠପଢ଼ାର ଚାପ';

  @override
  String get onbDayEye => 'ଆପଣଙ୍କ ଦିନ';

  @override
  String get onbDayTitle => 'ଆପଣଙ୍କ ସାଧାରଣ ଦିନ କିପରି?';

  @override
  String get onbDayBody => 'ଯାହାଦ୍ୱାରା ପରାମର୍ଶ ଆପଣଙ୍କ ସୁବିଧା ସମୟରେ ଆସିବ।';

  @override
  String get onbDayDesk => 'ଅଧିକାଂଶ ସମୟ ଡେସ୍କରେ';

  @override
  String get onbDayOnFeet => 'ଦିନର ଅଧିକାଂଶ ସମୟ ଠିଆ ହୋଇ';

  @override
  String get onbDayShifts => 'ସିଫ୍ଟ କିମ୍ବା ଅନିୟମିତ ସମୟ';

  @override
  String get onbDayCaring => 'ଘରେ ଅନ୍ୟମାନଙ୍କ ଯତ୍ନ ନେବା';

  @override
  String get onbDayStudying => 'ପାଠପଢ଼ା';

  @override
  String get onbSleepEye => 'ନିଦ';

  @override
  String get onbSleepTitle => 'ଏହି ମାସରେ ଆପଣଙ୍କ ନିଦ କିପରି ରହିଛି?';

  @override
  String get onbSleepBody => 'ଯାହା ଆପଣଙ୍କ ସହ ସବୁଠାରୁ ବେଶି ମେଳ ଖାଏ ବାଛନ୍ତୁ।';

  @override
  String get onbSleepWhy =>
      'ନିଦ ବିଷୟରେ ଉତ୍ତର ଆମକୁ ଆପଣଙ୍କ ୱାଇଣ୍ଡ-ଡାଉନ୍ ସମୟ ଠିକ୍ କରିବାରେ ସାହାଯ୍ୟ କରେ। ଆପଣ ଏହା ଛାଡ଼ି ପରେ ଯୋଡ଼ିପାରିବେ।';

  @override
  String get onbSleepEasily => 'ମୋତେ ସହଜରେ ନିଦ ଆସେ';

  @override
  String get onbSleepSlow => 'ନିଦ ଆସିବାକୁ ମୋର ସମୟ ଲାଗେ';

  @override
  String get onbSleepWakeNight => 'ମୁଁ ରାତିରେ ଉଠିଯାଏ';

  @override
  String get onbSleepWakeEarly => 'ମୁଁ ବହୁତ ଶୀଘ୍ର ଉଠିଯାଏ';

  @override
  String get onbSleepVaries => 'ଏହା ବହୁତ ବଦଳେ';

  @override
  String get onbExperienceEye => 'ଅଭିଜ୍ଞତା';

  @override
  String get onbExperienceTitle => 'ଆପଣ ଯୋଗ କିମ୍ବା ଧ୍ୟାନ କରି ଦେଖିଛନ୍ତି କି?';

  @override
  String get onbExperienceBody =>
      'କୌଣସି ସଠିକ୍ ସ୍ତର ନାହିଁ। ଆପଣ ଯେଉଁଠି ଅଛନ୍ତି, ଆମେ ସେଠାରୁ ଆରମ୍ଭ କରିବୁ।';

  @override
  String get onbExperienceNew => 'ଦୁଇଟିରେ ନୂଆ';

  @override
  String get onbExperienceYoga => 'କିଛି ଯୋଗ';

  @override
  String get onbExperienceMeditation => 'କିଛି ଧ୍ୟାନ';

  @override
  String get onbExperienceRegular => 'ମୁଁ ନିୟମିତ ଅଭ୍ୟାସ କରେ';

  @override
  String get onbExperienceChair => 'ମୁଁ ବସି କିମ୍ବା ଚେୟାରରେ ଅଭ୍ୟାସ ପସନ୍ଦ କରେ';

  @override
  String get onbExperienceChairNote => 'ଆମେ ପ୍ରଥମେ ଚେୟାର ବିକଳ୍ପ ଦେବୁ';

  @override
  String get onbPrefsEye => 'ପସନ୍ଦ';

  @override
  String get onbPrefsTitle => 'ଆପଣ କଣ କରିବାକୁ ପସନ୍ଦ କରିବେ?';

  @override
  String get onbPrefsBody =>
      'ଆରମ୍ଭ ପାଇଁ କିଛି ବାଛନ୍ତୁ। ଆପଣଙ୍କ ରୁଟିନ୍ ଏଗୁଡ଼ିକ ଉପରେ ଆଧାରିତ ହେବ।';

  @override
  String get onbPrefBreathing => 'ଶ୍ୱାସ ବ୍ୟାୟାମ';

  @override
  String get onbPrefMeditation => 'ଗାଇଡେଡ୍ ଧ୍ୟାନ';

  @override
  String get onbPrefYoga => 'ହାଲୁକା ଯୋଗ';

  @override
  String get onbPrefSleepAudio => 'ନିଦ ପାଇଁ ଅଡିଓ';

  @override
  String get onbPrefJournalling => 'ଜର୍ଣ୍ଣାଲ୍ ପ୍ରମ୍ପ୍ଟ';

  @override
  String get onbPrefWalks => 'ଛୋଟ ଚାଲିବା';

  @override
  String get onbCheckEye => 'ସୁସ୍ଥତା ଯାଞ୍ଚ';

  @override
  String get onbAssessTitle => 'ଆରମ୍ଭ ପାଇଁ ଏକ ଛୋଟ ଯାଞ୍ଚ';

  @override
  String get onbAssessBody =>
      'ଷୋହଳଟି ପ୍ରଶ୍ନ, ପ୍ରାୟ ପାଞ୍ଚ ମିନିଟ୍। ଏହା ଆପଣଙ୍କୁ ଏକ ପ୍ରଥମ ଧାରଣା ଦିଏ ଏବଂ ଆପଣଙ୍କ ପ୍ଲାନ୍ ଆପଣଙ୍କ ଅନୁସାରେ କରେ।';

  @override
  String get onbAssessCta => 'ଯାଞ୍ଚ ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get onbAssessLater => 'ପରେ କରିବି';

  @override
  String get onbAssessScreeningTitle => 'ଏକ ସ୍କ୍ରିନିଂ, ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ';

  @override
  String get onbAssessScreeningBody =>
      'କେବଳ ଜଣେ ଯୋଗ୍ୟ ବିଶେଷଜ୍ଞ ରୋଗ ନିର୍ଣ୍ଣୟ କରିପାରିବେ।';

  @override
  String get onbAssessPauseTitle => 'ଯେତେବେଳେ ଦରକାର ବିରତି ନିଅନ୍ତୁ';

  @override
  String get onbAssessPauseBody =>
      'ଆପଣଙ୍କ ଉତ୍ତର ସେଭ୍ ହୁଏ ଏବଂ ଆପଣ ପୁଣି ଫେରିପାରିବେ।';

  @override
  String get onbAssessPrivateTitle => 'କେବଳ ଆପଣଙ୍କ ପାଇଁ ଗୋପନୀୟ';

  @override
  String get onbAssessPrivateBody =>
      'ଆପଣ ସେୟାର୍ ନକଲେ କେହି ଆପଣଙ୍କ ଉତ୍ତର ଦେଖନ୍ତି ନାହିଁ।';

  @override
  String get onbConsentEye => 'ସମ୍ମତି ଓ ଗୋପନୀୟତା';

  @override
  String get onbConsentTitle => 'ଆପଣଙ୍କ ଡାଟା, ଆପଣଙ୍କ ପସନ୍ଦ';

  @override
  String get onbConsentBody =>
      'ଯାଞ୍ଚ କାମ କରିବା ପାଇଁ ପ୍ରଥମ ଦୁଇଟି ଦରକାର। ବାକି ଆପଣଙ୍କ ଇଚ୍ଛା।';

  @override
  String get onbConsentCta => 'ସହମତ ହୋଇ ଜାରି ରଖନ୍ତୁ';

  @override
  String get onbConsentWhy =>
      'ଆପଣ ଏଗୁଡ଼ିକ ମଧ୍ୟରୁ ଯେକୌଣସିକୁ ସେଟିଂସ୍‌ରେ ବଦଳାଇପାରିବେ ଏବଂ ଯେତେବେଳେ ଚାହିଁବେ ଆପଣଙ୍କ ଡାଟା ଡିଲିଟ୍ କରିପାରିବେ।';

  @override
  String get onbConsentProcess =>
      'ମୋ ଫଳାଫଳ ଦେଖାଇବା ପାଇଁ ମୋ ଉତ୍ତର ପ୍ରକ୍ରିୟା କରନ୍ତୁ';

  @override
  String get onbConsentProcessNote => 'ସୁସ୍ଥତା ଯାଞ୍ଚ ପାଇଁ ଦରକାର';

  @override
  String get onbConsentPersonalise =>
      'ପରାମର୍ଶକୁ ମୋ ଅନୁସାରେ କରିବା ପାଇଁ ମୋ ଉତ୍ତର ବ୍ୟବହାର କରନ୍ତୁ';

  @override
  String get onbConsentPersonaliseNote => 'ପର୍ସନାଲାଇଜେସନ୍ ପାଇଁ ଦରକାର';

  @override
  String get onbConsentCompanion => 'AI ସାଥୀକୁ ମୋ ଫଳାଫଳ ଉଲ୍ଲେଖ କରିବାକୁ ଦିଅନ୍ତୁ';

  @override
  String get onbConsentResearch =>
      'ପରିଚୟ-ବିହୀନ ଡାଟା ଦ୍ୱାରା Mettafyକୁ ଉନ୍ନତ କରିବାରେ ସାହାଯ୍ୟ କରନ୍ତୁ';

  @override
  String get onbConsentNeeded =>
      'ସୁସ୍ଥତା ଯାଞ୍ଚ ପାଇଁ ପ୍ରଥମ ଦୁଇଟି ଦରକାର। ଯାଞ୍ଚ ବିନା ମଧ୍ୟ ଆପଣ ଆଗକୁ ବଢ଼ିପାରିବେ।';

  @override
  String get onbContinueWithoutCheck => 'ଯାଞ୍ଚ ବିନା ଜାରି ରଖନ୍ତୁ';

  @override
  String get onbMediaConsentTitle => 'ଭଏସ୍ ଓ ଭିଡିଓ ଚେକ୍-ଇନ୍';

  @override
  String get onbMediaConsentNote => 'ଇଚ୍ଛାଧୀନ · ଅଲଗା ଭାବେ ପଚରାଯାଏ';

  @override
  String get onbMediaConsentBody =>
      'ପରେ ଛୋଟ ଗାଇଡେଡ୍ ରେକର୍ଡିଂ ଚେଷ୍ଟା କରିବାକୁ ଦିଏ। ଆପଣ ଆରମ୍ଭ ନକରିବା ପର୍ଯ୍ୟନ୍ତ କିଛି ରେକର୍ଡ ହୁଏ ନାହିଁ, ରେକର୍ଡିଂ ନ ଥିଲେ କିଛି ଅଟକେ ନାହିଁ, ଏବଂ ଆପଣ ଯେକୌଣସି ସମୟରେ ସେଟିଂସ୍‌ରେ ଏହି ସମ୍ମତି ଫେରାଇନେଇପାରିବେ।';

  @override
  String onbQuestionOf(int number, int total) {
    return '$totalରୁ ପ୍ରଶ୍ନ $number';
  }

  @override
  String get onbNextQuestion => 'ପରବର୍ତ୍ତୀ ପ୍ରଶ୍ନ';

  @override
  String get onbPauseCheck => 'ବିରତି ନେଇ ପରେ ଶେଷ କରନ୍ତୁ';

  @override
  String get onbSkipQuestion => 'ଏହି ପ୍ରଶ୍ନ ଛାଡ଼ନ୍ତୁ';

  @override
  String get onbFinishCheck => 'ଯାଞ୍ଚ ଶେଷ କରନ୍ତୁ';

  @override
  String get onbCheckPausedToast =>
      'ଆପଣଙ୍କ ଉତ୍ତର ସେଭ୍ ହୋଇଛି। ଯେକୌଣସି ସମୟରେ ମୂଲ୍ୟାଙ୍କନରୁ ଯାଞ୍ଚ ପୁଣି ଆରମ୍ଭ କରନ୍ତୁ।';

  @override
  String get onbAnalysingTitle => 'ଆପଣଙ୍କ ଉତ୍ତରଗୁଡ଼ିକ ଏକାଠି କରୁଛୁ';

  @override
  String get onbAnalysingBody =>
      'ଏଥିରେ କିଛି ସେକେଣ୍ଡ ଲାଗେ। କିଛି ବି ଆପଣଙ୍କ ଆକାଉଣ୍ଟ ବାହାରକୁ ଯାଏ ନାହିଁ।';

  @override
  String get onbAnalysingCta => 'ମୋ ଆରମ୍ଭିକ ଚିତ୍ର ଦେଖନ୍ତୁ';

  @override
  String get onbAnalysingReadyLabel => 'ଆପଣଙ୍କ ଆରମ୍ଭିକ ଚିତ୍ର ପ୍ରସ୍ତୁତ';

  @override
  String get onbAnalysingWorking => 'କାମ ଚାଲିଛି';

  @override
  String get onbAnalysingReady => 'ପ୍ରସ୍ତୁତ';

  @override
  String get onbProfileEye => 'ଆପଣଙ୍କ ସୁସ୍ଥତା ପ୍ରୋଫାଇଲ୍';

  @override
  String get onbProfileTitle => 'ଆପଣଙ୍କ ଆରମ୍ଭିକ ଚିତ୍ର';

  @override
  String get onbProfileBody =>
      'ଆଜି ଆପଣ ଆମକୁ କହିଥିବା କଥା ଉପରେ ଆଧାରିତ। ଏହା ଏକ ସ୍କ୍ରିନିଂ, ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ।';

  @override
  String get onbProfileUnavailable =>
      'ବର୍ତ୍ତମାନ ଆପଣଙ୍କ ଯାଞ୍ଚର ସ୍କୋର ବାହାର କରିହେଲା ନାହିଁ। ମୂଲ୍ୟାଙ୍କନରୁ ଯେକୌଣସି ସମୟରେ ଏହା କରିପାରିବେ।';

  @override
  String get onbRecsEye => 'ଆପଣଙ୍କ ପାଇଁ ସୁପାରିଶ';

  @override
  String get onbRecsTitle => 'ଆମେ କେଉଁଠୁ ଆରମ୍ଭ କରିବାକୁ ପରାମର୍ଶ ଦେଉ';

  @override
  String get onbRecsBody =>
      'ଆପଣ ଆମକୁ ଯାହା କହିଛନ୍ତି ସେଥିରୁ ଆପଣଙ୍କ ଦୈନିକ ଯୋଜନା ଆରମ୍ଭ ହୁଏ। ଏଥିର ପ୍ରତ୍ୟେକ ପରାମର୍ଶ କହେ ଏହା କାହିଁକି ସେଠାରେ ଅଛି।';

  @override
  String get onbRecsGoalBody =>
      'ଆପଣ ଏହା ବାଛିଛନ୍ତି। ଆପଣଙ୍କ ଦୈନିକ ଯୋଜନା ଏହାକୁ ଧ୍ୟାନରେ ରଖେ।';

  @override
  String get onbRecsNoGoals =>
      'ଆପଣ କୌଣସି ଲକ୍ଷ୍ୟ ବାଛି ନାହାନ୍ତି, ତେଣୁ ଆପଣଙ୍କ ଯୋଜନା ଏକ ହାଲୁକା ମିଶ୍ରଣରୁ ଆରମ୍ଭ ହୁଏ। ତଥାପି ପ୍ରତ୍ୟେକ ପରାମର୍ଶ କହେ ଏହା କାହିଁକି ସେଠାରେ ଅଛି।';

  @override
  String get onbRoutineEye => 'ଆପଣଙ୍କ ପ୍ରଥମ ରୁଟିନ୍';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes ମିନିଟ୍‌ରେ ଖାପ ଖାଉଥିବା ଏକ ଦିନ',
      one: '1 ମିନିଟ୍‌ରେ ଖାପ ଖାଉଥିବା ଏକ ଦିନ',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => 'ଆପାତତଃ, ଏକ ହାଲୁକା ଦିନ';

  @override
  String get onbRoutineBody =>
      'ଯେକୌଣସି ଦିନ ଯାହା ବି ବଦଳାନ୍ତୁ କିମ୍ବା ଛାଡ଼ନ୍ତୁ। ଏକ ହାଲୁକା ପ୍ଲାନ୍ ସର୍ବଦା ଗୋଟିଏ ଟ୍ୟାପ୍ ଦୂରରେ।';

  @override
  String onbRoutineSlotBody(int minutes) {
    return 'ପ୍ରାୟ $minutes ମିନିଟ୍';
  }

  @override
  String get onbRoutineCta => 'ଠିକ୍ ଅଛି';

  @override
  String get onbRoutineEdit => 'ରୁଟିନ୍ ବଦଳାନ୍ତୁ';

  @override
  String get onbRoutineEmpty =>
      'ଏପର୍ଯ୍ୟନ୍ତ କିଛି ଯୋଜନା ହୋଇନାହିଁ। ଯେତେବେଳେ ଚାହିଁବେ ମୋ ସୁସ୍ଥତାରୁ ଗୋଟିଏ ଛୋଟ ଜିନିଷ ଯୋଡ଼ନ୍ତୁ।';

  @override
  String get onbEditRoutineTitle => 'ଆପଣଙ୍କ ପ୍ରଥମ ରୁଟିନ୍ ବଦଳାନ୍ତୁ';

  @override
  String get onbEditRoutineBody =>
      'ଯାହା ସାହାଯ୍ୟ କରେ ରଖନ୍ତୁ। ପରେ ଯେକୌଣସି ଦିନ ଯାହା ବି ବଦଳାଇ କିମ୍ବା ଛାଡ଼ିପାରିବେ।';

  @override
  String get onbDoneEye => 'ସବୁ ପ୍ରସ୍ତୁତ';

  @override
  String get onbDoneTitleShort => 'ଆପଣ ପ୍ରସ୍ତୁତ';

  @override
  String onbDoneTitle(String name) {
    return 'ଆପଣ ପ୍ରସ୍ତୁତ, $name';
  }

  @override
  String get onbDoneBody =>
      'ଆପଣଙ୍କ ରୁଟିନ୍ ଆଜି ଆରମ୍ଭ ହେଉଛି, ଏବଂ ଯେତେବେଳେ ଆପଣ କଥା ହେବାକୁ ଚାହିଁବେ ସାଥୀ ଏଠାରେ ଅଛି।';

  @override
  String get onbGoHome => 'ହୋମ୍‌କୁ ଯାଆନ୍ତୁ';

  @override
  String get onbChapterAccount => 'ଆକାଉଣ୍ଟ';

  @override
  String get onbChapterAboutYou => 'ଆପଣଙ୍କ ବିଷୟରେ';

  @override
  String get onbChapterCheck => 'ଯାଞ୍ଚ';

  @override
  String get onbChapterPlan => 'ଆପଣଙ୍କ ଯୋଜନା';

  @override
  String get setupCardTitle => 'Mettafy କୁ ଆପଣଙ୍କର କରନ୍ତୁ';

  @override
  String get setupCardBody =>
      'ପରାମର୍ଶ ଆପଣଙ୍କ ପାଇଁ ଉପଯୁକ୍ତ ହେବା ପାଇଁ ତିନୋଟି ଛୋଟ ଭାଗ। ଯେକୌଣସି କ୍ରମରେ, ସୁବିଧା ଅନୁସାରେ କରନ୍ତୁ।';

  @override
  String get setupAboutTime => 'ପ୍ରାୟ 2 ମିନିଟ';

  @override
  String get setupCheckTime => 'ପ୍ରାୟ 5 ମିନିଟ';

  @override
  String get setupRoutineTime => 'ପ୍ରାୟ 1 ମିନିଟ';

  @override
  String setupProgress(int done, int total) {
    return '$total ମଧ୍ୟରୁ $done ସମ୍ପୂର୍ଣ୍ଣ';
  }

  @override
  String get setupNotNow => 'ବର୍ତ୍ତମାନ ନୁହେଁ';

  @override
  String get setupDoneTitle => 'ସବୁ ପ୍ରସ୍ତୁତ';

  @override
  String get setupDoneBody =>
      'ଆପଣ କହିଥିବା ଅନୁସାରେ Mettafy ବର୍ତ୍ତମାନ ପ୍ରସ୍ତୁତ। ସେଟିଂସରେ ଯେକୌଣସି ସମୟରେ ବଦଳାଇପାରିବେ।';

  @override
  String get setupGotIt => 'ଠିକ ଅଛି';

  @override
  String get setupSaved =>
      'ସେଭ ହେଲା। ଆପଣଙ୍କ ପରାମର୍ଶ ବର୍ତ୍ତମାନ ଏହାକୁ ବ୍ୟବହାର କରେ।';

  @override
  String get profSlotMorning => 'ସକାଳ';

  @override
  String get profSlotMorningDetail => 'ହାଲୁକା ଷ୍ଟ୍ରେଚ୍ ଓ ଏକ ଚେକ୍-ଇନ୍';

  @override
  String get profSlotMidday => 'ମଧ୍ୟାହ୍ନ';

  @override
  String get profSlotMiddayDetail => 'ଛୋଟ ଶ୍ୱାସ ରିସେଟ୍';

  @override
  String get profSlotEvening => 'ସନ୍ଧ୍ୟା';

  @override
  String get profSlotEveningDetail => 'ଆଜି କେମିତି ଗଲା?';

  @override
  String get profSlotWindDown => 'ଶୋଇବା ପୂର୍ବରୁ';

  @override
  String get profSlotWindDownDetail => 'ନିଦ ପାଇଁ ବଡି ସ୍କାନ୍';

  @override
  String get profTopicAppointments => 'ଆପଏଣ୍ଟମେଣ୍ଟ ରିମାଇଣ୍ଡର୍';

  @override
  String get profTopicAppointmentsDetail => 'ଆଗଦିନ ଓ 10 ମିନିଟ୍ ପୂର୍ବରୁ';

  @override
  String get profTopicResults => 'ଫଳାଫଳ ପ୍ରସ୍ତୁତ';

  @override
  String get profTopicResultsDetail =>
      'କୌଣସି ଯାଞ୍ଚ ବା ରିପୋର୍ଟ ପଢ଼ିବା ପାଇଁ ପ୍ରସ୍ତୁତ ହେଲେ';

  @override
  String get profTopicInsights => 'ସାପ୍ତାହିକ ସମୀକ୍ଷା';

  @override
  String get profTopicInsightsDetail =>
      'ରବିବାର ସନ୍ଧ୍ୟାରେ, ଆପଣଙ୍କ ସପ୍ତାହ ଉପରେ ଛୋଟ ନଜର';

  @override
  String get profTopicCompanion => 'ସାଥୀ ଚେକ୍-ଇନ୍';

  @override
  String get profTopicCompanionDetail =>
      'କଥାବାର୍ତ୍ତା ପୁଣି ଆରମ୍ଭ କରିବା ପାଇଁ ବେଳେବେଳେ ଏକ ମନେପକାଇବା';

  @override
  String get profConsentAccountTitle => 'ମୋ ଆକାଉଣ୍ଟ ଚଳାନ୍ତୁ';

  @override
  String get profConsentAccountBody =>
      'ମୋ ପ୍ରୋଫାଇଲ୍, ଚେକ୍-ଇନ୍ ଓ ଫଳାଫଳ ସଞ୍ଚୟ କରନ୍ତୁ ଯେପରି Mettafy ମୋ ପାଇଁ କାମ କରେ।';

  @override
  String get profConsentPersonalisationTitle =>
      'ପରାମର୍ଶଗୁଡ଼ିକୁ ମୋ ପାଇଁ ଉପଯୁକ୍ତ କରନ୍ତୁ';

  @override
  String get profConsentPersonalisationBody =>
      'ରୁଟିନ୍, ପରାମର୍ଶ ଓ ଟ୍ରେଣ୍ଡ ତିଆରି ପାଇଁ ମୋ ଉତ୍ତର ଓ କାର୍ଯ୍ୟକଳାପ ବ୍ୟବହାର କରନ୍ତୁ।';

  @override
  String get profConsentClinicalTitle => 'ମୋ ବିଶେଷଜ୍ଞଙ୍କ ସହ ସେୟାର କରନ୍ତୁ';

  @override
  String profConsentClinicalBody(String pro) {
    return 'କେବଳ ବୁକ୍ ହୋଇଥିବା ପରାମର୍ଶ ପାଇଁ, ମୁଁ ବାଛିଥିବା ଫଳାଫଳ ଓ ସାରାଂଶ $proଙ୍କୁ ଦେଖିବାକୁ ଦିଅନ୍ତୁ।';
  }

  @override
  String get profConsentAiTitle => 'AI ପ୍ରୋସେସିଂ';

  @override
  String get profConsentAiBody =>
      'ମୋତେ ଉତ୍ତର ଦେବା ପାଇଁ AI ସାଥୀକୁ ମୋ ଫଳାଫଳ ଓ ଚେକ୍-ଇନ୍ ପଢ଼ିବାକୁ ଦିଅନ୍ତୁ। ଏହା ଜଣେ କ୍ଲିନିସିଆନ୍ ନୁହେଁ।';

  @override
  String get profConsentAudioTitle => 'ସ୍ୱର ରେକର୍ଡିଂ';

  @override
  String get profConsentAudioBody =>
      'ଭଏସ୍ ଚେକ୍-ଇନ୍ ପାଇଁ ମୋ ସ୍ୱର ରେକର୍ଡ କରନ୍ତୁ। ମୁଁ ନ ବାଛିଲେ ରଖାଯିବ ନାହିଁ, ବାଛିଲେ 7 ଦିନ ପରେ ଡିଲିଟ୍ ହେବ।';

  @override
  String get profConsentVideoTitle => 'ଭିଡିଓ ରେକର୍ଡିଂ';

  @override
  String get profConsentVideoBody =>
      'ଏକ ଚେକ୍-ଇନ୍ ପାଇଁ ଭିଡିଓ ରେକର୍ଡ କରନ୍ତୁ। କେବଳ ସେହି ସେସନ୍ ପାଇଁ ବ୍ୟବହାର ହେବ, ଭାବନା ପାଇଁ କେବେ ବିଶ୍ଳେଷଣ କରାଯିବ ନାହିଁ।';

  @override
  String get profConsentRemindersTitle => 'ରିମାଇଣ୍ଡର୍';

  @override
  String get profConsentRemindersBody =>
      'ମୋ ରୁଟିନ୍ ଓ ଆପଏଣ୍ଟମେଣ୍ଟ ପାଇଁ ମୋତେ ହାଲୁକା ରିମାଇଣ୍ଡର୍ ପଠାନ୍ତୁ।';

  @override
  String get profConsentImprovementTitle =>
      'Mettafyକୁ ଉନ୍ନତ କରିବାରେ ସାହାଯ୍ୟ କରନ୍ତୁ';

  @override
  String get profConsentImprovementBody =>
      'ଗବେଷଣା ଓ ପ୍ରଡକ୍ଟ ଉନ୍ନତି ପାଇଁ ପରିଚୟହୀନ, ସମଷ୍ଟିଗତ ତଥ୍ୟ ବ୍ୟବହାର କରନ୍ତୁ। ମୋ କ୍ଲିନିକାଲ୍ ବା ମିଡିଆ ତଥ୍ୟରେ ମଡେଲ୍ ଟ୍ରେନ୍ କରିବା ପାଇଁ କେବେ ବ୍ୟବହାର ହେବ ନାହିଁ।';

  @override
  String get profYourProfessional => 'ଆପଣଙ୍କ ବିଶେଷଜ୍ଞ';

  @override
  String get profViaOnboarding => 'ଅନବୋର୍ଡିଂ';

  @override
  String get profViaSettings => 'ସେଟିଂସ୍';

  @override
  String get profViaVoiceCheckIn => 'ଭଏସ୍ ଚେକ୍-ଇନ୍';

  @override
  String get profViaBooking => 'ବୁକିଂ';

  @override
  String get profViaCompanion => 'ସାଥୀ';

  @override
  String get profRetRecordings => 'ସ୍ୱର ଓ ଭିଡିଓ ରେକର୍ଡିଂ';

  @override
  String get profRetRecordingsKept => 'ଆପଣ ନ ବାଛିଲେ ରଖାଯାଏ ନାହିଁ';

  @override
  String get profRetRecordingsDetail =>
      'ଆପଣ କୌଣସି ରେକର୍ଡିଂ ରଖିଲେ, ତାହା 7 ଦିନ ପରେ ଡିଲିଟ୍ ହୁଏ।';

  @override
  String get profRetConversations => 'ସାଥୀ ସହ କଥାବାର୍ତ୍ତା';

  @override
  String get profRetConversationsKept => 'ଆପଣ ଡିଲିଟ୍ କରିବା ପର୍ଯ୍ୟନ୍ତ';

  @override
  String get profRetConversationsDetail =>
      'ଯେକୌଣସି ସମୟରେ ଗୋଟିଏ ବା ସବୁ ଡିଲିଟ୍ କରନ୍ତୁ।';

  @override
  String get profRetCheckIns => 'ଚେକ୍-ଇନ୍ ଓ ମୁଡ୍';

  @override
  String get profRetWhileOpen => 'ଆପଣଙ୍କ ଆକାଉଣ୍ଟ ଖୋଲା ଥିବା ପର୍ଯ୍ୟନ୍ତ';

  @override
  String get profRetDeletedWithAccount => 'ଆପଣଙ୍କ ଆକାଉଣ୍ଟ ସହ ଡିଲିଟ୍ ହୁଏ।';

  @override
  String get profRetScreening => 'ସ୍କ୍ରିନିଂ ଫଳାଫଳ';

  @override
  String get profRetClinicalNotes => 'କ୍ଲିନିକାଲ୍ ନୋଟ୍';

  @override
  String get profRetClinicalNotesKept => 'ଆଇନ ଅନୁସାରେ ଯେତେଦିନ ଆବଶ୍ୟକ';

  @override
  String get profRetClinicalNotesDetail =>
      'ମେଡିକାଲ୍ ରେକର୍ଡ ନିୟମ ଅନୁସାରେ ଆପଣଙ୍କ ବିଶେଷଜ୍ଞ ଲେଖନ୍ତି ଓ ରଖନ୍ତି।';

  @override
  String get profSeeYou => 'ଆପଣ';

  @override
  String get profSeeYouSees => 'ଆପଣଙ୍କ ଆକାଉଣ୍ଟର ସବୁକିଛି।';

  @override
  String get profSeePro => 'ଆପଣଙ୍କ ବିଶେଷଜ୍ଞ';

  @override
  String get profSeeProSees =>
      'କେବଳ ବୁକ୍ ହୋଇଥିବା ପରାମର୍ଶ ପାଇଁ ଆପଣ ଯାହା ସେୟାର କରନ୍ତି। ଆପଣ ସେୟାର ବନ୍ଦ କଲେ ଆକ୍ସେସ୍ ଶେଷ ହୁଏ।';

  @override
  String get profSeeProNever =>
      'ଆପଣ ସାରାଂଶ ସେୟାର ନ କଲେ, ସାଥୀ ସହ ଆପଣଙ୍କ କଥାବାର୍ତ୍ତା।';

  @override
  String get profSeeAi => 'AI ସାଥୀ';

  @override
  String get profSeeAiSees =>
      'AI ପ୍ରୋସେସିଂ ଚାଲୁ ଥିବା ବେଳେ, ଆପଣଙ୍କ ଫଳାଫଳ ଓ ଚେକ୍-ଇନ୍।';

  @override
  String get profSeeAiNever =>
      'କ୍ଲିନିକାଲ୍ ନୋଟ୍। ଏହା ସେୟାର ହୋଇଥିବା କେୟାର ପ୍ଲାନ୍ ପଢ଼ିପାରେ କିନ୍ତୁ କେବେ ବଦଳାଇ ପାରିବ ନାହିଁ।';

  @override
  String get profSeeAdmins => 'Mettafy ଆଡମିନିଷ୍ଟ୍ରେଟର୍';

  @override
  String get profSeeAdminsSees =>
      'ପରିଚାଳନା ପାଇଁ, ଆକାଉଣ୍ଟ ସ୍ଥିତି ଓ ସୁରକ୍ଷା ଘଟଣା।';

  @override
  String get profSeeAdminsNever =>
      'କୌଣସି ନୋଟ୍, ଫଳାଫଳ ବା କଥାବାର୍ତ୍ତାର ବିଷୟବସ୍ତୁ।';

  @override
  String get profSeeOthers => 'ନିଯୁକ୍ତିଦାତା ଓ ଅନ୍ୟମାନେ';

  @override
  String get profSeeOthersSees => 'ଆପଣଙ୍କ ବିଷୟରେ କିଛି ନୁହେଁ।';

  @override
  String get profSeeOthersNever => 'କୌଣସି ବ୍ୟକ୍ତିଗତ ତଥ୍ୟ, କେବେ ବି ନୁହେଁ।';

  @override
  String get profGrantNothing => 'ବର୍ତ୍ତମାନ କିଛି ନାହିଁ';

  @override
  String get profGrantCatScreening => 'ସ୍କ୍ରିନିଂ ଫଳାଫଳ';

  @override
  String get profGrantCatTrends => 'ଟ୍ରେଣ୍ଡ';

  @override
  String get profGrantCatAiSummaries => 'AI ସାରାଂଶ';

  @override
  String get profGrantCatCheckIns => 'ଚେକ୍-ଇନ୍';

  @override
  String get profGoalSleep => 'ଭଲ ନିଦ';

  @override
  String get profGoalCalm => 'ଅଧିକ ଶାନ୍ତ ଅନୁଭବ';

  @override
  String get profGoalStress => 'ଚାପ ସମ୍ଭାଳିବା';

  @override
  String get profGoalMood => 'ମୁଡ୍ ଭଲ କରିବା';

  @override
  String get profGoalFocus => 'ଭଲ ଧ୍ୟାନ';

  @override
  String get profGoalHabit => 'ଦୈନିକ ଅଭ୍ୟାସ ଗଢ଼ିବା';

  @override
  String get profDeviceBrowser => 'ଏହି ବ୍ରାଉଜର୍';

  @override
  String get profDevicePhone => 'ଏହି ଫୋନ୍';

  @override
  String get profDeviceIos => 'ଏହି iPhone ବା iPad';

  @override
  String get profDeviceWindows => 'ଏହି Windows କମ୍ପ୍ୟୁଟର';

  @override
  String get profDeviceMac => 'ଏହି Mac';

  @override
  String get profDeviceOther => 'ଏହି ଡିଭାଇସ୍';

  @override
  String get profDeviceActiveNow => 'ବର୍ତ୍ତମାନ ସକ୍ରିୟ';

  @override
  String get profTopicAll => 'ସବୁ';

  @override
  String get profTopicSleep => 'ନିଦ';

  @override
  String get profTopicStress => 'ଚାପ';

  @override
  String get profTopicMood => 'ମୁଡ୍';

  @override
  String get profTopicCare => 'ଚିକିତ୍ସା ପାଇବା';

  @override
  String get profTopicPrivacy => 'ଗୋପନୀୟତା';

  @override
  String get profGuideSleepTitle =>
      'ଶୋଇବା ପାଇଁ ମନ ଶାନ୍ତ ହେବାରେ କାହିଁକି ସମୟ ଲାଗେ';

  @override
  String get profGuideSleepSummary =>
      'ଶୋଇବାର ପୂର୍ବ ଘଣ୍ଟାରେ କ\'ଣ ହୁଏ, ଓ ଏଥିରେ ସାହାଯ୍ୟ କରିବାର ତିନୋଟି ଛୋଟ ଉପାୟ।';

  @override
  String get profGuideSleepBody1 =>
      'ଆପଣ ଶୋଇବାର ବହୁତ ଆଗରୁ ଆପଣଙ୍କ ଶରୀର ନିଦ ପାଇଁ ପ୍ରସ୍ତୁତ ହେବା ଆରମ୍ଭ କରେ। ଉଜ୍ଜ୍ୱଳ ସ୍କ୍ରିନ୍, କାମର ମେସେଜ୍ ଓ ବ୍ୟସ୍ତ ଚିନ୍ତା ସେହି ପ୍ରକ୍ରିୟାକୁ ପଛକୁ ଠେଲିଦେଇପାରେ।';

  @override
  String get profGuideSleepBody2 =>
      'ଶୋଇବା ପୂର୍ବରୁ ଆରାମ କରିବା ପାଇଁ ଏକ ନିର୍ଦ୍ଦିଷ୍ଟ ସମୟ ରଖନ୍ତୁ, ତା\' ପରେ ଆଲୁଅ କମାନ୍ତୁ, ଓ ବିଛଣାରେ ଶୋଇବା ପରେ ଛୋଟ ବଡି ସ୍କାନ୍ କରନ୍ତୁ।';

  @override
  String get profGuideSleepBody3 =>
      'ଯଦି ନିଦ ସମସ୍ୟା କିଛି ସପ୍ତାହ ଧରି ରହେ ବା ଆପଣଙ୍କ ଦିନକୁ ପ୍ରଭାବିତ କରେ, ଜଣେ ବିଶେଷଜ୍ଞଙ୍କ ସହ କଥା ହୁଅନ୍ତୁ।';

  @override
  String get profGuideStressTitle => 'ଚାପ: ଏହା କ\'ଣ ଓ କ\'ଣ ସାହାଯ୍ୟ କରେ';

  @override
  String get profGuideStressSummary =>
      'ଚାପ ଏକ ସ୍ୱାଭାବିକ ପ୍ରତିକ୍ରିୟା। ଏହାକୁ ଶୀଘ୍ର କିପରି ଚିହ୍ନିବେ ଓ କମାଇବେ, ଏଠାରେ ଦେଖନ୍ତୁ।';

  @override
  String get profGuideStressBody1 =>
      'ଅଳ୍ପ ସମୟର ଚାପ ଆମକୁ କାମ କରିବାରେ ସାହାଯ୍ୟ କରେ। ଯେତେବେଳେ ଏହା ଲଗାତାର ରହେ, ନିଦ, ମୁଡ୍ ଓ ଧ୍ୟାନ ପ୍ରଭାବିତ ହୋଇପାରେ।';

  @override
  String get profGuideStressBody2 =>
      'ଲମ୍ବା ନିଶ୍ୱାସ ଛାଡ଼ି ଧୀରେ ଶ୍ୱାସ ନେବା, ଛୋଟ ଚାଲିବା ବା ଆପଣ ଯାହା ଅନୁଭବ କରୁଛନ୍ତି ତାହାର ନାମ ଦେବା କିଛି ମିନିଟରେ ଏହାକୁ କମାଇପାରେ।';

  @override
  String get profGuideLowTitle => 'ମନ ଖରାପ ଦିନ ଓ ସେଗୁଡ଼ିକୁ କିପରି ସମ୍ଭାଳିବେ';

  @override
  String get profGuideLowSummary =>
      'ଯେଉଁ ଦିନ ସବୁକିଛି ଭାରି ଲାଗେ, ସେଥିପାଇଁ ଛୋଟ ପଦକ୍ଷେପ।';

  @override
  String get profGuideLowBody1 =>
      'ମନ ଖରାପ ଦିନରେ ଛୋଟ ଲକ୍ଷ୍ୟ ରଖନ୍ତୁ: ଗୋଟିଏ ଗ୍ଲାସ୍ ପାଣି, ଜଣେ ସାଙ୍ଗଙ୍କୁ ଗୋଟିଏ ମେସେଜ୍, ବାହାରେ ପାଞ୍ଚ ମିନିଟ୍।';

  @override
  String get profGuideLowBody2 =>
      'ଯଦି ଦୁଇ ସପ୍ତାହ ବା ଅଧିକ ସମୟ ଧରି ଅଧିକାଂଶ ଦିନ ମନ ଖରାପ ରହେ, ଜଣେ ବିଶେଷଜ୍ଞ ସାହାଯ୍ୟ କରିପାରିବେ।';

  @override
  String get profGuideChooseTitle => 'ବିଶେଷଜ୍ଞ ବାଛିବା';

  @override
  String get profGuideChooseSummary =>
      'ମନୋରୋଗ ବିଶେଷଜ୍ଞ, ସାଇକୋଲୋଜିଷ୍ଟ ନା କାଉନସେଲର୍? ପ୍ରତ୍ୟେକେ କ\'ଣ କରନ୍ତି ଓ କିପରି ବାଛିବେ।';

  @override
  String get profGuideChooseBody1 =>
      'ମନୋରୋଗ ବିଶେଷଜ୍ଞମାନେ ଡାକ୍ତର, ଯେଉଁମାନେ ରୋଗ ନିର୍ଣ୍ଣୟ କରିପାରନ୍ତି ଓ ଔଷଧ ଦେଇପାରନ୍ତି। ସାଇକୋଲୋଜିଷ୍ଟ ଓ କାଉନସେଲରମାନେ କଥାବାର୍ତ୍ତା ଥେରାପି ଦିଅନ୍ତି।';

  @override
  String get profGuideChooseBody2 =>
      'ଆପଣ ଭାଷା, ଦିନର ସମୟ ଓ ମୋଡ୍ ଅନୁସାରେ ଫିଲ୍ଟର କରିପାରିବେ, ଏବଂ ଯେକୌଣସି ସମୟରେ ବିଶେଷଜ୍ଞ ବଦଳାଇ ପାରିବେ।';

  @override
  String get profGuideScreeningTitle => 'ସ୍କ୍ରିନିଂ ଫଳାଫଳର ଅର୍ଥ କ\'ଣ';

  @override
  String get profGuideScreeningSummary =>
      'ସ୍କ୍ରିନିଂ ଫଳାଫଳ କଥାବାର୍ତ୍ତା ଆରମ୍ଭ କରିବାର ଏକ ସୂତ୍ର, ରୋଗ ନିର୍ଣ୍ଣୟ ନୁହେଁ।';

  @override
  String get profGuideScreeningBody1 =>
      'ପ୍ରଶ୍ନାବଳୀ ଧ୍ୟାନ ଦେବା ଦରକାର ଥିବା ଦିଗଗୁଡ଼ିକୁ ଦର୍ଶାଏ। କେବଳ ଜଣେ ଯୋଗ୍ୟ ବିଶେଷଜ୍ଞ ରୋଗ ନିର୍ଣ୍ଣୟ କରିପାରିବେ।';

  @override
  String get profGuideScreeningBody2 =>
      'ଫଳାଫଳ ନିରପେକ୍ଷ ସ୍ତରରେ ଦେଖାଯାଏ ଏବଂ କିଏ ଦେଖିବେ ତାହା ଆପଣ ସ୍ଥିର କରନ୍ତି।';

  @override
  String get profGuideDataTitle => 'ଆପଣଙ୍କ ତଥ୍ୟ, ଆପଣଙ୍କ ପସନ୍ଦ';

  @override
  String get profGuideDataSummary =>
      'Mettafy କ\'ଣ ରଖେ, କେତେ ଦିନ ପାଇଁ, ଓ ତାହା କିପରି ନିଜ ସହ ନେଇଯିବେ।';

  @override
  String get profGuideDataBody1 =>
      'ଆପଣଙ୍କ ତଥ୍ୟର ପ୍ରତ୍ୟେକ ବ୍ୟବହାର ପାଇଁ ଅଲଗା ସମ୍ମତି ଅଛି, ଏବଂ ଯେକୌଣସି ଇଚ୍ଛାଧୀନ ସମ୍ମତି ଆପଣ ବନ୍ଦ କରିପାରିବେ।';

  @override
  String get profGuideDataBody2 =>
      'ସେଟିଂସ୍, ଗୋପନୀୟତା ଓ ତଥ୍ୟରେ ଏକ କପି ଏକ୍ସପୋର୍ଟ କରନ୍ତୁ ବା ଡିଲିଟ୍ ପାଇଁ ଅନୁରୋଧ କରନ୍ତୁ।';

  @override
  String get profFaqTherapyQ => 'Mettafy କ\'ଣ ଥେରାପିର ବିକଳ୍ପ?';

  @override
  String get profFaqTherapyA =>
      'ନା। Mettafy ଦୈନନ୍ଦିନ ଆପଣଙ୍କ ସୁସ୍ଥତାରେ ସାହାଯ୍ୟ କରେ ଓ ଯୋଗ୍ୟ ବିଶେଷଜ୍ଞଙ୍କ ପାଖରେ ପହଞ୍ଚିବାରେ ସାହାଯ୍ୟ କରେ। ଏହା ରୋଗ ନିର୍ଣ୍ଣୟ ବା ଚିକିତ୍ସା କରେ ନାହିଁ।';

  @override
  String get profFaqClinicianQ => 'AI ସାଥୀ କ\'ଣ ଜଣେ କ୍ଲିନିସିଆନ୍?';

  @override
  String get profFaqClinicianA =>
      'ନା। ସାଥୀ ଏକ AI। ଏହା ଆପଣଙ୍କୁ ଭାବିବାରେ ଓ କାର୍ଯ୍ୟକଳାପ ଖୋଜିବାରେ ସାହାଯ୍ୟ କରିପାରେ, ଏବଂ ଦରକାର ହେଲେ ଆପଣଙ୍କୁ ଲୋକଙ୍କ ପାଖକୁ ପଠାଇବ।';

  @override
  String get profFaqWatchQ => 'କେହି କ\'ଣ ମୋ କଥାବାର୍ତ୍ତା ଦେଖନ୍ତି?';

  @override
  String get profFaqWatchA =>
      'କେହି ଆପଣଙ୍କ କଥାବାର୍ତ୍ତାକୁ ରିଅଲ୍ ଟାଇମରେ ନଜର ରଖନ୍ତି ନାହିଁ। Mettafy ଏକ ଜରୁରୀକାଳୀନ ସେବା ନୁହେଁ। ତୁରନ୍ତ ସାହାଯ୍ୟ ଦରକାର ହେଲେ, ଏବେ ସାହାଯ୍ୟ ବ୍ୟବହାର କରନ୍ତୁ।';

  @override
  String get profFaqResultsQ => 'ମୋ ଫଳାଫଳ କିଏ ଦେଖିପାରିବେ?';

  @override
  String get profFaqResultsA =>
      'କେବଳ ଆପଣ, ଯଦି ଆପଣ ବୁକ୍ ହୋଇଥିବା ପରାମର୍ଶ ପାଇଁ ଜଣେ ବିଶେଷଜ୍ଞଙ୍କ ସହ ସେୟାର ନ କରନ୍ତି। ଆପଣ ଯେକୌଣସି ସମୟରେ ସେୟାର ବନ୍ଦ କରିପାରିବେ।';

  @override
  String get profFaqCrisisQ => 'ସଙ୍କଟ ସହାୟତା କ\'ଣ Proର ଅଂଶ?';

  @override
  String get profFaqCrisisA =>
      'ନା। ଏବେ ସାହାଯ୍ୟ, ସଙ୍କଟ ହେଲ୍ପଲାଇନ୍ ଓ ଗ୍ରାଉଣ୍ଡିଂ ବ୍ୟାୟାମ ସମସ୍ତଙ୍କ ପାଇଁ ସର୍ବଦା ମାଗଣା।';

  @override
  String get profFaqDeleteQ => 'ମୁଁ ମୋ ତଥ୍ୟ କିପରି ଡିଲିଟ୍ କରିବି?';

  @override
  String get profFaqDeleteA =>
      'ସେଟିଂସ୍, ଗୋପନୀୟତା ଓ ତଥ୍ୟକୁ ଯାଆନ୍ତୁ। ରେକର୍ଡିଂ, କଥାବାର୍ତ୍ତା ଓ ଫଳାଫଳ ପ୍ରତ୍ୟେକକୁ ଗୋଟିଏ ପଦକ୍ଷେପରେ ଡିଲିଟ୍ କରିହେବ, କିମ୍ବା ଆପଣ ପୂରା ଆକାଉଣ୍ଟ ଡିଲିଟ୍ କରିପାରିବେ।';

  @override
  String get profProfileTitle => 'ପ୍ରୋଫାଇଲ୍';

  @override
  String get profSettingsTitle => 'ସେଟିଂସ୍';

  @override
  String get profDisclaimer =>
      'Mettafy ସୁସ୍ଥତାରେ ସାହାଯ୍ୟ କରେ। ଏହା ରୋଗ ନିର୍ଣ୍ଣୟ କରେ ନାହିଁ।';

  @override
  String get profResourcesTitle => 'ସମ୍ବଳ';

  @override
  String get profResourcesSubtitle => 'ଗାଇଡ୍, ଉତ୍ତର ଓ ଫୋନ୍ କରିବା ପାଇଁ ଲୋକ।';

  @override
  String get profGuidesHeader => 'ଗାଇଡ୍';

  @override
  String get profCommonQuestions => 'ସାଧାରଣ ପ୍ରଶ୍ନ';

  @override
  String profAccountCardLabel(String name) {
    return 'ଆକାଉଣ୍ଟ, $name';
  }

  @override
  String get profGroupAccount => 'ଆକାଉଣ୍ଟ';

  @override
  String get profPlanProSubtitle => 'Mettafy Pro। ଏବେ ସାହାଯ୍ୟ ସର୍ବଦା ମାଗଣା';

  @override
  String get profPlanFreeSubtitle => 'ମାଗଣା ପ୍ଲାନ୍। ଏବେ ସାହାଯ୍ୟ ସର୍ବଦା ମାଗଣା';

  @override
  String get profGroupPrivacy => 'ଗୋପନୀୟତା';

  @override
  String get profGroupPreferences => 'ପସନ୍ଦ';

  @override
  String get profAppearance => 'ରୂପ';

  @override
  String get profGroupSupport => 'ସହାୟତା';

  @override
  String get profHelpNow => 'ଏବେ ସାହାଯ୍ୟ';

  @override
  String get profHelpNowSubtitle =>
      'ସଙ୍କଟ ହେଲ୍ପଲାଇନ୍ ଓ ଗ୍ରାଉଣ୍ଡିଂ। ସର୍ବଦା ମାଗଣା।';

  @override
  String get profSecAccount => 'ଆକାଉଣ୍ଟ';

  @override
  String get profSecAccountSub => 'ନାମ, ଇମେଲ୍, ସାଇନ୍-ଇନ୍ ଓ ଡିଭାଇସ୍';

  @override
  String get profSecAccountIntro =>
      'ଆପଣଙ୍କୁ ଚିହ୍ନଟ କରୁଥିବା ବିବରଣୀ, ଓ ସାଇନ୍ ଇନ୍ ହୋଇଥିବା ଡିଭାଇସ୍।';

  @override
  String get profSecNotifications => 'ନୋଟିଫିକେସନ୍';

  @override
  String get profSecNotificationsSub => 'ରିମାଇଣ୍ଡର୍, ଶାନ୍ତ ସମୟ, ସବୁ ବିରତ';

  @override
  String get profSecNotificationsIntro =>
      'Mettafy ଆପଣଙ୍କୁ କେତେବେଳେ ମନେପକାଇବ ତାହା ବାଛନ୍ତୁ। ନୋଟିଫିକେସନ୍ ଲକ୍ ସ୍କ୍ରିନରେ କେବେ ଫଳାଫଳ, ବିଶେଷଜ୍ଞଙ୍କ ନାମ ବା କଥାବାର୍ତ୍ତାର ଲେଖା ଦେଖାଏ ନାହିଁ।';

  @override
  String get profSecPrivacy => 'ଗୋପନୀୟତା ଓ ତଥ୍ୟ';

  @override
  String get profSecPrivacySub => 'ଆକ୍ସେସ୍, ଏକ୍ସପୋର୍ଟ, ଡିଲିଟ୍ ଓ ସଂରକ୍ଷଣ';

  @override
  String get profSecPrivacyIntro =>
      'ଆପଣଙ୍କ ତଥ୍ୟ ଆପଣଙ୍କର। କ\'ଣ ରଖାଯାଇଛି ଦେଖନ୍ତୁ, ଏକ କପି ନିଅନ୍ତୁ, ବା ଆମକୁ ଡିଲିଟ୍ କରିବାକୁ କୁହନ୍ତୁ।';

  @override
  String get profSecConsents => 'ସମ୍ମତି';

  @override
  String get profSecConsentsSub =>
      'ଆପଣ କ\'ଣରେ ସମ୍ମତି ଦେଇଛନ୍ତି, କେବେ, ଓ ତାହା କିପରି ବଦଳାଇବେ';

  @override
  String get profSecConsentsIntro =>
      'ଆପଣଙ୍କ ତଥ୍ୟର ପ୍ରତ୍ୟେକ ବ୍ୟବହାର ପାଇଁ ଅଲଗା ସମ୍ମତି ଅଛି। ଇଚ୍ଛାଧୀନ ସମ୍ମତି ଯେକୌଣସି ସମୟରେ ବନ୍ଦ କରିହେବ, ଏବଂ ପ୍ରତ୍ୟେକ ପରିବର୍ତ୍ତନ ରେକର୍ଡ ହୁଏ।';

  @override
  String get profSecAccessibility => 'ସୁଗମତା';

  @override
  String get profSecAccessibilitySub => 'ଲେଖାର ଆକାର, ଗତି, କ୍ୟାପସନ୍, କଣ୍ଟ୍ରାଷ୍ଟ';

  @override
  String get profSecAccessibilityIntro =>
      'Mettafyକୁ ପଢ଼ିବା, ଶୁଣିବା ଓ ବ୍ୟବହାର କରିବା ସହଜ କରନ୍ତୁ। ଆପଣଙ୍କ ଡିଭାଇସ୍ ସେଟିଂସ୍ ମଧ୍ୟ ସର୍ବଦା ମାନାଯାଏ।';

  @override
  String get profSecSubscription => 'ସବସ୍କ୍ରିପସନ୍';

  @override
  String get profSecSubscriptionSub =>
      'ଆପଣଙ୍କ ପ୍ଲାନ୍। ଏବେ ସାହାଯ୍ୟ ସର୍ବଦା ମାଗଣା';

  @override
  String get profSecSubscriptionIntro =>
      'ଆପଣଙ୍କ ପାଇଁ ଉପଯୁକ୍ତ ପ୍ଲାନ୍ ବାଛନ୍ତୁ। ସୁରକ୍ଷା ସହାୟତା କେବେ କୌଣସି ପ୍ଲାନ୍‌ର ଅଂଶ ନୁହେଁ।';

  @override
  String get profSecLanguage => 'ଭାଷା';

  @override
  String get profSecLanguageSub => 'Mettafy ଯେଉଁ ଭାଷାରେ କଥା କହେ';

  @override
  String get profSecLanguageIntro =>
      'ଯେଉଁ ବିଷୟବସ୍ତୁ ଏପର୍ଯ୍ୟନ୍ତ ଅନୁବାଦ ହୋଇନାହିଁ, ତାହା ଇଂରାଜୀରେ ଦେଖାଯାଏ।';

  @override
  String get profSecAppearance => 'ରୂପ';

  @override
  String get profSecAppearanceSub => 'ଲାଇଟ୍, ଡାର୍କ୍ ବା ଆପଣଙ୍କ ଡିଭାଇସ୍ ଅନୁସାରେ';

  @override
  String get profSecAppearanceIntro =>
      'ଡାର୍କ୍ ଏକ ସମ୍ପୂର୍ଣ୍ଣ ଥିମ୍, କେବଳ ରଙ୍ଗ ଓଲଟା ନୁହେଁ।';

  @override
  String get profSecHelp => 'ସାହାଯ୍ୟ ଓ ଆଇନଗତ';

  @override
  String get profSecHelpSub => 'ସହାୟତା, ସର୍ତ୍ତାବଳୀ ଓ ଗୋପନୀୟତା ବିଜ୍ଞପ୍ତି';

  @override
  String get profSecHelpIntro =>
      'ଉତ୍ତର, କଥା ହେବା ପାଇଁ ଲୋକ, ଓ Mettafy ପରିଚାଳନା କରୁଥିବା ଦଲିଲ।';

  @override
  String get profSaveIdle => 'ଆପଣଙ୍କ ଆକାଉଣ୍ଟରେ, ସବୁ ଡିଭାଇସରେ ସେଭ୍ ହୋଇଛି।';

  @override
  String get profSaveSaving => 'ସେଭ୍ ହେଉଛି…';

  @override
  String get profSaveSaved => 'ଆପଣଙ୍କ ଆକାଉଣ୍ଟରେ ସେଭ୍ ହୋଇଛି।';

  @override
  String get profSaveFailed =>
      'ଏପର୍ଯ୍ୟନ୍ତ ଆପଣଙ୍କ ଆକାଉଣ୍ଟରେ ସେଭ୍ ହୋଇନାହିଁ। ଏହି ଡିଭାଇସରେ ଏହା ଲାଗୁ ଅଛି; ଅନଲାଇନ୍ ଆସିଲେ ପୁଣି ବଦଳାନ୍ତୁ।';

  @override
  String get profSearchGuides => 'ଗାଇଡ୍ ଖୋଜନ୍ତୁ';

  @override
  String get profA11yTextSize => 'ଲେଖାର ଆକାର';

  @override
  String profPercent(int percent) {
    return '$percent%';
  }

  @override
  String profPercentSpoken(int percent) {
    return '$percent ପ୍ରତିଶତ';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent%। ଆପଣଙ୍କ ଡିଭାଇସର ଲେଖା ଆକାର ଏହା ଉପରେ ଯୋଗ ହୁଏ।';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent% · ଡିଫଲ୍ଟ। ଆପଣଙ୍କ ଡିଭାଇସର ଲେଖା ଆକାର ଏହା ଉପରେ ଯୋଗ ହୁଏ।';
  }

  @override
  String get profA11yMotion => 'ଗତି';

  @override
  String get profA11yReduceMotion => 'ଗତି କମାନ୍ତୁ';

  @override
  String get profA11yReduceMotionSystem =>
      'ଆପଣଙ୍କ ଡିଭାଇସ୍ ସେଟିଂସରେ ଚାଲୁ ଅଛି, ତେଣୁ Mettafy ପୂର୍ବରୁ ସ୍ଥିର ରହୁଛି।';

  @override
  String get profA11yReduceMotionBody =>
      'ବାରମ୍ବାର ଚାଲୁଥିବା ଆନିମେସନ୍ ବନ୍ଦ କରେ ଓ ସ୍ଲାଇଡ୍ ବଦଳରେ ଧୀର ଫେଡ୍ ଦେଖାଏ।';

  @override
  String get profA11yBreathCount => 'ସ୍କ୍ରିନରେ ଶ୍ୱାସ ଗଣନ୍ତୁ';

  @override
  String get profA11yBreathCountBody => 'ଶ୍ୱାସ ବୃତ୍ତ ସହିତ ଏକ ଦୃଶ୍ୟ ଗଣନା।';

  @override
  String get profA11yHearing => 'ଶୁଣିବା';

  @override
  String get profA11yCaptions => 'କ୍ୟାପସନ୍ ଡିଫଲ୍ଟ ଭାବେ ଚାଲୁ';

  @override
  String get profA11yCaptionsBody =>
      'ପ୍ରତ୍ୟେକ ଭିଡିଓ ସେସନ୍ ଓ ପରାମର୍ଶ ରେକର୍ଡିଂ ପାଇଁ।';

  @override
  String get profA11yTranscripts => 'ଟ୍ରାନ୍ସକ୍ରିପ୍ଟ ଦେଖାନ୍ତୁ';

  @override
  String get profA11yTranscriptsBody =>
      'ପ୍ରତ୍ୟେକ ଅଡିଓ ସେସନ୍ ତଳେ ପଢ଼ିହେବା ଭଳି ଟ୍ରାନ୍ସକ୍ରିପ୍ଟ।';

  @override
  String get profA11ySeeing => 'ଦେଖିବା ଓ ସ୍ପର୍ଶ';

  @override
  String get profA11yContrast => 'ଉଚ୍ଚ କଣ୍ଟ୍ରାଷ୍ଟ';

  @override
  String get profA11yContrastBody =>
      'ଅଧିକ ସ୍ପଷ୍ଟ ବର୍ଡର୍ ଓ ଲେଖା। କେବଳ ରଙ୍ଗ ଦ୍ୱାରା କେବେ ଅର୍ଥ ଜଣାଯାଏ ନାହିଁ।';

  @override
  String get profA11yHaptics => 'ହାପ୍ଟିକ୍ସ';

  @override
  String get profA11yHapticsBody =>
      'ଶ୍ୱାସ ସଙ୍କେତ ଓ ନିଶ୍ଚିତକରଣ ପାଇଁ ହାଲୁକା କମ୍ପନ।';

  @override
  String get profA11yScreenReaders =>
      'Mettafy TalkBack, VoiceOver ଓ କୀବୋର୍ଡ ନାଭିଗେସନ୍ ସହ କାମ କରେ। ପ୍ରତ୍ୟେକ କଣ୍ଟ୍ରୋଲର ଏକ ଲେବଲ୍ ଓ ଦେଖାଯାଉଥିବା ଫୋକସ୍ ରିଙ୍ଗ ଅଛି।';

  @override
  String profA11yPreviewLabel(int percent) {
    return '$percent ପ୍ରତିଶତରେ ପ୍ରିଭ୍ୟୁ';
  }

  @override
  String get profA11yPreview => 'ପ୍ରିଭ୍ୟୁ';

  @override
  String get profA11yPreviewTitle => 'ଅଧିକ ସ୍ଥିର ସନ୍ଧ୍ୟା';

  @override
  String get profA11yPreviewBody =>
      'ଆପଣ ଗତ 7 ଦିନ ମଧ୍ୟରୁ 5 ଦିନ ଚେକ୍-ଇନ୍ କରିଛନ୍ତି, ଏବଂ ଶୋଇବା ପୂର୍ବରୁ ଶାନ୍ତ ହେବାରେ ଆପଣଙ୍କୁ କମ୍ ସମୟ ଲାଗୁଛି।';

  @override
  String get profErrorGeneric => 'କିଛି ଭୁଲ ହେଲା। ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get profYourDetails => 'ଆପଣଙ୍କ ବିବରଣୀ';

  @override
  String get profChangePassword => 'ପାସୱାର୍ଡ ବଦଳାନ୍ତୁ';

  @override
  String get profTwoStepSetupTitle => 'ଦୁଇ-ପଦକ୍ଷେପ ଯାଞ୍ଚ ସେଟ୍ ଅପ୍ କରନ୍ତୁ';

  @override
  String get profNameRequired => 'ଆପଣଙ୍କୁ କ\'ଣ ବୋଲି ଡାକିବୁ କୁହନ୍ତୁ';

  @override
  String get profDetailsSaved => 'ବିବରଣୀ ସେଭ୍ ହେଲା';

  @override
  String get profCallYouLabel => 'ଆମେ ଆପଣଙ୍କୁ କ\'ଣ ବୋଲି ଡାକିବୁ?';

  @override
  String get profFullName => 'ପୂରା ନାମ';

  @override
  String get profFullNameHelper => 'ଆପଣ ବୁକ୍ କରୁଥିବା ବିଶେଷଜ୍ଞଙ୍କୁ ଦେଖାଯାଏ।';

  @override
  String get profChangeEmailNote =>
      'ଆପଣଙ୍କ ଇମେଲ୍ ବଦଳାଇବା ପାଇଁ ସହାୟତା ସହ ଯୋଗାଯୋଗ କରନ୍ତୁ।';

  @override
  String get profSave => 'ସେଭ୍ କରନ୍ତୁ';

  @override
  String get profCurrentPasswordRequired =>
      'ଆପଣଙ୍କ ବର୍ତ୍ତମାନର ପାସୱାର୍ଡ ଦିଅନ୍ତୁ';

  @override
  String get profPasswordRule =>
      'ଅତି କମରେ 12 ଅକ୍ଷର। ଏକ ଛୋଟ ବାକ୍ୟାଂଶ ଭଲ କାମ କରେ।';

  @override
  String get profPasswordsDiffer => 'ଦୁଇଟି ନୂଆ ପାସୱାର୍ଡ ଅଲଗା ଅଛି';

  @override
  String get profPasswordChanged => 'ପାସୱାର୍ଡ ବଦଳିଗଲା';

  @override
  String get profCurrentPassword => 'ବର୍ତ୍ତମାନର ପାସୱାର୍ଡ';

  @override
  String get profNewPassword => 'ନୂଆ ପାସୱାର୍ଡ';

  @override
  String get profNewPasswordAgain => 'ନୂଆ ପାସୱାର୍ଡ ପୁଣି';

  @override
  String get profCodeRequired => '6-ଅଙ୍କ ବିଶିଷ୍ଟ କୋଡ୍ ଦିଅନ୍ତୁ';

  @override
  String get profTwoStepOn => 'ଦୁଇ-ପଦକ୍ଷେପ ଯାଞ୍ଚ ଚାଲୁ ଅଛି';

  @override
  String get profTwoStepLoadError => 'ଆମେ ସେଟ୍ ଅପ୍ ଆରମ୍ଭ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get profTwoStepStep1 =>
      '1. ଏକ ଅଥେଣ୍ଟିକେଟର୍ ଆପ୍‌ରେ (ଯେପରି Google Authenticator ବା Microsoft Authenticator), ଏକ ଆକାଉଣ୍ଟ ଯୋଡ଼ନ୍ତୁ ଓ ସେଟ୍ ଅପ୍ କୀ ଦେବା ବିକଳ୍ପ ବାଛନ୍ତୁ।';

  @override
  String get profSetupKeyCaption => 'ସେଟ୍ ଅପ୍ କୀ · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return 'ସେଟ୍ ଅପ୍ କୀ $key';
  }

  @override
  String get profCopySetupKey => 'ସେଟ୍ ଅପ୍ କୀ କପି କରନ୍ତୁ';

  @override
  String get profKeyCopied => 'କୀ କପି ହେଲା';

  @override
  String get profTwoStepTimeBased =>
      'ପଚାରିଲେ \"time based\" ବାଛନ୍ତୁ। ଏହି କୀ ଗୋପନ ରଖନ୍ତୁ।';

  @override
  String get profTwoStepStep2 =>
      '2. ଆପ୍ ଦେଖାଉଥିବା 6-ଅଙ୍କ ବିଶିଷ୍ଟ କୋଡ୍ ଦିଅନ୍ତୁ।';

  @override
  String get profCode => 'କୋଡ୍';

  @override
  String get profChecking => 'ଯାଞ୍ଚ ହେଉଛି…';

  @override
  String get profTurnOn => 'ଚାଲୁ କରନ୍ତୁ';

  @override
  String get profConsentsLoadError => 'ଆମେ ଆପଣଙ୍କ ସମ୍ମତି ଲୋଡ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get profCheckConnection =>
      'ଆପଣଙ୍କ କନେକ୍ସନ୍ ଦେଖନ୍ତୁ ଓ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get profConsentsIntro =>
      'ଏକ ସମ୍ମତି ବନ୍ଦ କଲେ ଏବେଠାରୁ ସେହି ବ୍ୟବହାର ବନ୍ଦ ହୁଏ। ଏହା ପୂର୍ବରୁ ସଞ୍ଚିତ ତଥ୍ୟ ଡିଲିଟ୍ କରେ ନାହିଁ; ତାହା ଆପଣ ଗୋପନୀୟତା ଓ ତଥ୍ୟରେ କରିପାରିବେ।';

  @override
  String get profAuditTrail => 'ଅଡିଟ୍ ଟ୍ରେଲ୍';

  @override
  String get profAuditTrailBody => 'ଆପଣ କରିଥିବା ପ୍ରତ୍ୟେକ ପସନ୍ଦ, ନୂଆଟି ପ୍ରଥମେ।';

  @override
  String get profShowFewer => 'କମ୍ ଦେଖାନ୍ତୁ';

  @override
  String profShowAllChanges(int count) {
    return 'ସବୁ $countଟି ପରିବର୍ତ୍ତନ ଦେଖାନ୍ତୁ';
  }

  @override
  String get profConsentOffPersonalisation =>
      'ପରାମର୍ଶ ଓ ରୁଟିନ୍ ଆଉ ଆପଣଙ୍କ ଅନୁସାରେ ବଦଳିବ ନାହିଁ, ଏବଂ ଟ୍ରେଣ୍ଡ ଅପଡେଟ୍ ହେବା ବନ୍ଦ ହେବ। ଆପଣଙ୍କ ରୁଟିନ୍ ଯେମିତି ଅଛି ସେମିତି ରହିବ।';

  @override
  String profConsentOffClinical(String pro) {
    return '$pro ଆପଣ ସେୟାର କରିଥିବା କିଛି ଆଉ ଦେଖିପାରିବେ ନାହିଁ। ଆପଣଙ୍କ ଆପଏଣ୍ଟମେଣ୍ଟ ବୁକ୍ ରହିବ।';
  }

  @override
  String get profConsentOffAi =>
      'ସାଥୀ ଆପଣଙ୍କ ଫଳାଫଳ ଓ ଚେକ୍-ଇନ୍ ପଢ଼ିବା ବନ୍ଦ କରିବ। ଏହା ତଥାପି ସାଧାରଣ ଭାବେ ଆପଣଙ୍କ ସହ କଥା ହୋଇପାରିବ।';

  @override
  String get profConsentOffAudio =>
      'ଭଏସ୍ ଚେକ୍-ଇନ୍ ଉପଲବ୍ଧ ରହିବ ନାହିଁ। ଆପଣ ସବୁବେଳେ ଟାଇପ୍ କରିପାରିବେ।';

  @override
  String get profConsentOffVideo =>
      'ଭିଡିଓ ଚେକ୍-ଇନ୍ ଉପଲବ୍ଧ ରହିବ ନାହିଁ। ଆଉ କିଛି ବଦଳିବ ନାହିଁ।';

  @override
  String get profConsentOffReminders =>
      'Mettafy ଆପଣଙ୍କୁ ରିମାଇଣ୍ଡର୍ ପଠାଇବା ବନ୍ଦ କରିବ। ବୁକିଂ ନିଶ୍ଚିତକରଣ ତଥାପି ଇମେଲରେ ଆସିବ।';

  @override
  String get profConsentOffImprovement =>
      'ଆପଣଙ୍କ ପରିଚୟହୀନ ତଥ୍ୟ ଆଉ ଗବେଷଣା ବା Mettafy ଉନ୍ନତି ପାଇଁ ବ୍ୟବହାର ହେବ ନାହିଁ।';

  @override
  String profConsentTurnOffTitle(String consent) {
    return '$consent ବନ୍ଦ କରିବେ?';
  }

  @override
  String get profTurnOff => 'ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get profKeepOn => 'ଚାଲୁ ରଖନ୍ତୁ';

  @override
  String profConsentTurnedOnToast(String consent) {
    return '$consent ଚାଲୁ ହେଲା। ଆପଣଙ୍କ ଅଡିଟ୍ ଟ୍ରେଲରେ ରେକର୍ଡ ହେଲା।';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return '$consent ବନ୍ଦ ହେଲା। ଆପଣଙ୍କ ଅଡିଟ୍ ଟ୍ରେଲରେ ରେକର୍ଡ ହେଲା।';
  }

  @override
  String get profRequired => 'ଆବଶ୍ୟକ';

  @override
  String get profStatusOn => 'ଚାଲୁ';

  @override
  String get profStatusOff => 'ବନ୍ଦ';

  @override
  String profStatusOnSince(String stamp, String via) {
    return '$stampଠାରୁ ଚାଲୁ · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return '$stampଠାରୁ ବନ୍ଦ · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return '$consentର ଇତିହାସ ଲୁଚାନ୍ତୁ';
  }

  @override
  String profShowHistoryOf(String consent) {
    return '$consentର ଇତିହାସ ଦେଖାନ୍ତୁ';
  }

  @override
  String get profHistory => 'ଇତିହାସ';

  @override
  String get profConsentRequiredNote =>
      'ଆପଣଙ୍କ ଆକାଉଣ୍ଟ ଥିବା ପର୍ଯ୍ୟନ୍ତ ଆବଶ୍ୟକ। ଏହା ପ୍ରତ୍ୟାହାର କରିବାକୁ, ଗୋପନୀୟତା ଓ ତଥ୍ୟରେ ଆପଣଙ୍କ ଆକାଉଣ୍ଟ ଡିଲିଟ୍ କରନ୍ତୁ।';

  @override
  String get profTurnedOn => 'ଚାଲୁ ହେଲା';

  @override
  String get profTurnedOff => 'ବନ୍ଦ ହେଲା';

  @override
  String profConsentTurnedOn(String consent) {
    return '$consent ଚାଲୁ ହେଲା';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return '$consent ବନ୍ଦ ହେଲା';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => 'ସବୁ ରିମାଇଣ୍ଡର୍ ବିରତ କରନ୍ତୁ';

  @override
  String get profPauseAllOn =>
      'ଆପଣ ପୁଣି ଚାଲୁ ନ କରିବା ପର୍ଯ୍ୟନ୍ତ ବିରତ। ବୁକିଂ ନିଶ୍ଚିତକରଣ ତଥାପି ଇମେଲରେ ଆସିବ।';

  @override
  String get profPauseAllOff =>
      'ସବୁ ମନେପକାଇବାରୁ ବିରତି ନିଅନ୍ତୁ। କିଛି ହଜିବ ନାହିଁ।';

  @override
  String get profRoutineReminders => 'ରୁଟିନ୍ ରିମାଇଣ୍ଡର୍';

  @override
  String get profRoutineRemindersBody =>
      'ଆପଣଙ୍କ ଦିନର ପ୍ରତ୍ୟେକ ଭାଗ ପାଇଁ ଗୋଟିଏ ହାଲୁକା ମନେପକାଇବା।';

  @override
  String profSlotReminder(String slot) {
    return '$slot ରିମାଇଣ୍ଡର୍';
  }

  @override
  String get profOtherNotifications => 'ଅନ୍ୟ ନୋଟିଫିକେସନ୍';

  @override
  String get profQuietHours => 'ଶାନ୍ତ ସମୟ';

  @override
  String get profQuietHoursBody => 'ଏହି ସମୟ ମଧ୍ୟରେ କୌଣସି ରିମାଇଣ୍ଡର୍ ନାହିଁ।';

  @override
  String get profQuietFrom => 'ଠାରୁ';

  @override
  String get profQuietStart => 'ଶାନ୍ତ ସମୟ ଆରମ୍ଭ';

  @override
  String get profQuietUntil => 'ପର୍ଯ୍ୟନ୍ତ';

  @override
  String get profQuietEnd => 'ଶାନ୍ତ ସମୟ ଶେଷ';

  @override
  String get profLockScreenNote =>
      'ନୋଟିଫିକେସନ୍ ଲକ୍ ସ୍କ୍ରିନରେ କେବେ ଫଳାଫଳ, ବିଶେଷଜ୍ଞଙ୍କ ନାମ ବା କଥାବାର୍ତ୍ତାର ଲେଖା ଦେଖାଏ ନାହିଁ।';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return '$slot ରିମାଇଣ୍ଡର୍ ସମୟ, $time। ବଦଳାନ୍ତୁ';
  }

  @override
  String get profOwnDataTitle => 'ଆପଣଙ୍କ ତଥ୍ୟ ଆପଣଙ୍କର';

  @override
  String get profOwnDataBody =>
      'ବୁକ୍ ହୋଇଥିବା ପରାମର୍ଶ ପାଇଁ ଆପଣ ସେୟାର କରିବା ପରେ ହିଁ ଜଣେ ବିଶେଷଜ୍ଞ ଆପଣଙ୍କ ଫଳାଫଳ ଦେଖନ୍ତି, ଏବଂ ଆପଣ ସେୟାର ବନ୍ଦ କଲେ ଆକ୍ସେସ୍ ହରାନ୍ତି।';

  @override
  String get profRequestsLoadError =>
      'ଆମେ ଆପଣଙ୍କ ତଥ୍ୟ ଅନୁରୋଧ ଲୋଡ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get profYourData => 'ଆପଣଙ୍କ ତଥ୍ୟ';

  @override
  String get profSeeWhatWeHold => 'ଆମେ କ\'ଣ ରଖିଛୁ ଦେଖନ୍ତୁ';

  @override
  String get profSeeWhatWeHoldSub =>
      'ଆପଣଙ୍କ ଆକାଉଣ୍ଟରେ ଥିବା ପ୍ରତ୍ୟେକ ପ୍ରକାର ତଥ୍ୟ';

  @override
  String get profManageConsents => 'ସମ୍ମତି ପରିଚାଳନା କରନ୍ତୁ';

  @override
  String get profManageConsentsSub =>
      'ଆପଣଙ୍କ ତଥ୍ୟର ପ୍ରତ୍ୟେକ ବ୍ୟବହାର ଚାଲୁ ବା ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get profDeleteOneStep => 'ଗୋଟିଏ ପଦକ୍ଷେପରେ ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get profDeleteOneStepBody =>
      'ଏଗୁଡ଼ିକ ପ୍ରତ୍ୟେକ ଏବେ ହିଁ ଏହି ଡିଭାଇସ୍ ଓ ଆମ ସର୍ଭରରୁ ଡିଲିଟ୍ କରେ।';

  @override
  String get profKeptRecordings => 'ରଖାଯାଇଥିବା ରେକର୍ଡିଂ';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary। ଚେକ୍-ଇନ୍ ସାରାଂଶ ରହିବ';
  }

  @override
  String get profEverySavedConversation => 'ସେଭ୍ ହୋଇଥିବା ସବୁ କଥାବାର୍ତ୍ତା';

  @override
  String get profEveryResult => 'ସବୁ ଫଳାଫଳ';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary। ସେୟାର ହୋଇଥିବା କପି ମଧ୍ୟ ପ୍ରତ୍ୟାହାର ହେବ';
  }

  @override
  String get profDeletionRequested => 'ଡିଲିଟ୍ ଅନୁରୋଧ କରାଯାଇଛି';

  @override
  String get profDeleteAccountData => 'ମୋ ଆକାଉଣ୍ଟ ଓ ତଥ୍ୟ ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String profCancelBefore(String date) {
    return '$date ପୂର୍ବରୁ ଯେକୌଣସି ସମୟରେ ବାତିଲ୍ କରନ୍ତୁ';
  }

  @override
  String get profDeleteAccountDataSub =>
      'ଆପଣ ବାତିଲ୍ ନ କଲେ, ଅନୁରୋଧର 30 ଦିନ ପରେ ସମ୍ପୂର୍ଣ୍ଣ ହୁଏ';

  @override
  String get profDeleteConfirmTitle => 'ଆପଣଙ୍କ ଆକାଉଣ୍ଟ ଓ ତଥ୍ୟ ଡିଲିଟ୍ କରିବେ?';

  @override
  String get profDeleteConfirmBody =>
      'ଆଜିଠାରୁ 30 ଦିନ ପରେ ଆମେ ଆପଣଙ୍କ ଆକାଉଣ୍ଟ ଡିଲିଟ୍ କରିବୁ। ସେପର୍ଯ୍ୟନ୍ତ ଆପଣ ସାଇନ୍ ଇନ୍ କରି ଏହାକୁ ବାତିଲ କରିପାରିବେ। ତା\'ପରେ ଆପଣଙ୍କ ଡାଟା Mettafyରୁ ସୁରକ୍ଷିତ ସଂରକ୍ଷଣକୁ ଯିବ: ସେହି ଇମେଲ ଓ ପାସୱାର୍ଡରେ ସାଇନ୍ ଇନ୍ କରି ଏହାକୁ ଫେରାଇ ଆଣନ୍ତୁ, କିମ୍ବା ଏହାକୁ ସ୍ଥାୟୀ ଭାବେ ଲିଭାଇବାକୁ ଆମକୁ କୁହନ୍ତୁ।';

  @override
  String get profRequestDeletion => 'ଡିଲିଟ୍ ଅନୁରୋଧ କରନ୍ତୁ';

  @override
  String get profKeepMyAccount => 'ମୋ ଆକାଉଣ୍ଟ ରଖନ୍ତୁ';

  @override
  String get profDeletionRequestedToast =>
      'ଡିଲିଟ୍ ଅନୁରୋଧ କରାଗଲା। ବାତିଲ୍ କରିବାକୁ 30 ଦିନ ମଧ୍ୟରେ ସାଇନ୍ ଇନ୍ କରନ୍ତୁ।';

  @override
  String get profWhatWeHold => 'ଆମେ କ\'ଣ ରଖିଛୁ';

  @override
  String get profLoadErrorThis => 'ଆମେ ଏହା ଲୋଡ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get profWhatWeHoldNote =>
      'ବିଷୟବସ୍ତୁ ଦେଖିବା ପାଇଁ ଏକ କପି ଏକ୍ସପୋର୍ଟ କରନ୍ତୁ। ଏଠାରେ ଥିବା କିଛି ବି AI ମଡେଲ୍ ଟ୍ରେନ୍ କରିବାରେ ବ୍ୟବହାର ହୁଏ ନାହିଁ।';

  @override
  String get profYourExport => 'ଆପଣଙ୍କ ଏକ୍ସପୋର୍ଟ';

  @override
  String profExportCopied(int kb) {
    return 'ଆପଣଙ୍କ ତଥ୍ୟର ଏକ କପି (JSON, $kb KB) ଆପଣଙ୍କ କ୍ଲିପବୋର୍ଡରେ ଅଛି। ଏହାକୁ ରଖିବା ପାଇଁ ଏକ ଫାଇଲରେ ପେଷ୍ଟ କରନ୍ତୁ।';
  }

  @override
  String get profNotIncludedYet => 'ଏପର୍ଯ୍ୟନ୍ତ ଅନ୍ତର୍ଭୁକ୍ତ ନୁହେଁ';

  @override
  String get profDone => 'ହୋଇଗଲା';

  @override
  String get profExportCopy => 'ଏକ କପି ଏକ୍ସପୋର୍ଟ କରନ୍ତୁ';

  @override
  String get profExportCopySub => 'ଆପଣଙ୍କ ଆକାଉଣ୍ଟର ସବୁକିଛି ଥିବା ଏକ ଫାଇଲ୍';

  @override
  String get profExportRequested => 'ଏକ୍ସପୋର୍ଟ ଅନୁରୋଧ କରାଯାଇଛି';

  @override
  String get profExportPreparing => 'ଆପଣଙ୍କ ଏକ୍ସପୋର୍ଟ ପ୍ରସ୍ତୁତ ହେଉଛି';

  @override
  String profExportPreparingSub(String date) {
    return '$dateରେ ଅନୁରୋଧ କରାଯାଇଛି। ପ୍ରସ୍ତୁତ କି ନାହିଁ ଦେଖିବାକୁ ଟାପ୍ କରନ୍ତୁ।';
  }

  @override
  String get profCancel => 'ବାତିଲ୍';

  @override
  String get profCancelExport => 'ଏକ୍ସପୋର୍ଟ ବାତିଲ୍ କରନ୍ତୁ';

  @override
  String get profExportCancelled => 'ଏକ୍ସପୋର୍ଟ ବାତିଲ୍ ହେଲା';

  @override
  String get profExportReady => 'ଆପଣଙ୍କ ଏକ୍ସପୋର୍ଟ ପ୍ରସ୍ତୁତ';

  @override
  String get profExportAvailable7 => '7 ଦିନ ପାଇଁ ଉପଲବ୍ଧ';

  @override
  String profExportAvailableUntil(String date) {
    return '$date ପର୍ଯ୍ୟନ୍ତ ଉପଲବ୍ଧ';
  }

  @override
  String get profRemove => 'ହଟାନ୍ତୁ';

  @override
  String get profRemoveExport => 'ଏହି ଏକ୍ସପୋର୍ଟ ହଟାନ୍ତୁ';

  @override
  String get profExportRemoved => 'ଏକ୍ସପୋର୍ଟ ହଟାଗଲା';

  @override
  String get profDownload => 'ଡାଉନଲୋଡ୍';

  @override
  String profDeleteWhatTitle(String what) {
    return '$what ଡିଲିଟ୍ କରିବେ?';
  }

  @override
  String get profDeleteWhatBody =>
      'ଏହା ପୂର୍ବାବସ୍ଥାକୁ ଫେରାଇ ହେବ ନାହିଁ। ଅନ୍ୟ ସବୁକିଛି ଯେମିତି ଅଛି ସେମିତି ରହିବ।';

  @override
  String get profDelete => 'ଡିଲିଟ୍';

  @override
  String profDeletedToast(String what) {
    return '$what ଡିଲିଟ୍ ହେଲା';
  }

  @override
  String get profDeleting => 'ଡିଲିଟ୍ ହେଉଛି…';

  @override
  String profDeleteWhatLabel(String what) {
    return '$what ଡିଲିଟ୍ କରନ୍ତୁ';
  }

  @override
  String get profDeletionCancelled => 'ଡିଲିଟ୍ ବାତିଲ୍ ହେଲା। କିଛି ହଟାଯାଇନାହିଁ।';

  @override
  String profDeletionPendingTitle(String date) {
    return 'ଆପଣଙ୍କ ଆକାଉଣ୍ଟ $dateରେ ଡିଲିଟ୍ ହେବ';
  }

  @override
  String get profDeletionPendingBody =>
      'ସେପର୍ଯ୍ୟନ୍ତ ସବୁକିଛି ସାଧାରଣ ଭାବେ ଚାଲିବ। ମନ ବଦଳିଲେ ବାତିଲ୍ କରନ୍ତୁ।';

  @override
  String get profCancelDeletion => 'ଡିଲିଟ୍ ଅନୁରୋଧ ବାତିଲ୍ କରନ୍ତୁ';

  @override
  String get profRetentionTitle => 'ଆମେ କେତେ ଦିନ ଜିନିଷ ରଖୁ';

  @override
  String get profWhoSeesTitle => 'କିଏ କ\'ଣ ଦେଖିପାରିବେ';

  @override
  String profSees(String what) {
    return 'ଦେଖନ୍ତି: $what';
  }

  @override
  String profNever(String what) {
    return 'କେବେ ନୁହେଁ: $what';
  }

  @override
  String get profNoGrants =>
      'ବର୍ତ୍ତମାନ କୌଣସି ବିଶେଷଜ୍ଞ ଆପଣଙ୍କର କିଛି ଦେଖିପାରିବେ ନାହିଁ।';

  @override
  String get profGrantPaused =>
      'ବିରତ। ସମ୍ମତିରେ ବିଶେଷଜ୍ଞଙ୍କ ସହ ସେୟାରିଂ ବନ୍ଦ ଅଛି';

  @override
  String profGrantSees(String categories) {
    return '$categories ଦେଖନ୍ତି';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return '$categories ଦେଖନ୍ତି · $date ପର୍ଯ୍ୟନ୍ତ';
  }

  @override
  String get profGrantsError =>
      'କାହାର ଆକ୍ସେସ୍ ଅଛି ଯାଞ୍ଚ କରିହେଲା ନାହିଁ। ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ';

  @override
  String get profFreePlan => 'ମାଗଣା ପ୍ଲାନ୍';

  @override
  String profSince(String date) {
    return '$dateଠାରୁ';
  }

  @override
  String get profEditProfile => 'ପ୍ରୋଫାଇଲ୍ ଏଡିଟ୍ କରନ୍ତୁ';

  @override
  String get profPrivacyButton => 'ଗୋପନୀୟତା';

  @override
  String get profYourGoals => 'ଆପଣଙ୍କ ଲକ୍ଷ୍ୟ';

  @override
  String get profEdit => 'ଏଡିଟ୍';

  @override
  String get profGoalsBody => 'ଏଗୁଡ଼ିକ ଆପଣଙ୍କ ରୁଟିନ୍ ଓ ପରାମର୍ଶ ଗଢ଼େ।';

  @override
  String get profGoalsEmpty =>
      'କୌଣସି ଲକ୍ଷ୍ୟ ବଛାଯାଇନାହିଁ। ଆପଣ ଗୋଟିଏ ବାଛିବା ପର୍ଯ୍ୟନ୍ତ ପରାମର୍ଶ ସାଧାରଣ ରହିବ।';

  @override
  String get profGoalsSheetTitle => 'ଆପଣ କ\'ଣ ଅଧିକ ଚାହାଁନ୍ତି?';

  @override
  String get profGoalsSheetBody =>
      'ଯେତେ ଉପଯୁକ୍ତ ସେତେ ବାଛନ୍ତୁ। ଏହା ଆପଣଙ୍କ ରୁଟିନ୍ ଗଢ଼େ।';

  @override
  String get profYourCare => 'ଆପଣଙ୍କ ଚିକିତ୍ସା';

  @override
  String get profAppointments => 'ଆପଏଣ୍ଟମେଣ୍ଟ';

  @override
  String get profNothingBooked => 'କିଛି ବୁକ୍ ହୋଇନାହିଁ';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day, $time, $nameଙ୍କ ସହ';
  }

  @override
  String get profCarePlan => 'କେୟାର ପ୍ଲାନ୍';

  @override
  String get profCarePlanNone =>
      'ପରାମର୍ଶ ପରେ ଆପଣଙ୍କ ବିଶେଷଜ୍ଞ ଗୋଟିଏ ସେୟାର କରିପାରିବେ';

  @override
  String profSharedBy(String name) {
    return '$name ସେୟାର କରିଛନ୍ତି';
  }

  @override
  String get profFindProfessional => 'ବିଶେଷଜ୍ଞ ଖୋଜନ୍ତୁ';

  @override
  String get profFindProfessionalSub =>
      'ମନୋରୋଗ ବିଶେଷଜ୍ଞ, ସାଇକୋଲୋଜିଷ୍ଟ ଓ କାଉନସେଲର୍';

  @override
  String get profMore => 'ଅଧିକ';

  @override
  String get profResourcesLinkSub => 'ଗାଇଡ୍, ପ୍ରଶ୍ନ ଓ ସଙ୍କଟ ହେଲ୍ପଲାଇନ୍';

  @override
  String get profSettingsLinkSub => 'ଆକାଉଣ୍ଟ, ଗୋପନୀୟତା, ନୋଟିଫିକେସନ୍, ସୁଗମତା';

  @override
  String get profSignOut => 'ସାଇନ୍ ଆଉଟ୍';

  @override
  String get profSignOutTitle => 'Mettafyରୁ ସାଇନ୍ ଆଉଟ୍ କରିବେ?';

  @override
  String get profSignOutBody =>
      'ସବୁକିଛି ଆପଣଙ୍କ ଆକାଉଣ୍ଟରେ ସେଭ୍ ରହିବ। ଏବେ ସାହାଯ୍ୟ ସାଇନ୍ ଇନ୍ ନ କରି ମଧ୍ୟ କାମ କରେ।';

  @override
  String get profNeedHelpNow => 'ଏବେ ହିଁ ସାହାଯ୍ୟ ଦରକାର?';

  @override
  String get profFreeOnEveryPlan => 'ପ୍ରତ୍ୟେକ ପ୍ଲାନରେ, ସର୍ବଦା ମାଗଣା।';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return '$nameକୁ କଲ୍ କରନ୍ତୁ, $number';
  }

  @override
  String get profOpenHelpNow => 'ଏବେ ସାହାଯ୍ୟ ଖୋଲନ୍ତୁ';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title। $minutes ମିନିଟ୍ ପଢ଼ିବା।';
  }

  @override
  String profMinRead(int minutes) {
    return '$minutes ମିନିଟ୍ ପଢ଼ିବା';
  }

  @override
  String get profNotMedicalAdvice => 'ସାଧାରଣ ସୂଚନା, ଡାକ୍ତରୀ ପରାମର୍ଶ ନୁହେଁ।';

  @override
  String get profClose => 'ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get profNoGuidesTitle => 'ଏହା ସହ କୌଣସି ଗାଇଡ୍ ମେଳ ଖାଉନାହିଁ';

  @override
  String get profNoGuidesBody =>
      'ଅନ୍ୟ ଶବ୍ଦ ବା ବିଷୟ ଚେଷ୍ଟା କରନ୍ତୁ। ଏବେ ସାହାଯ୍ୟ ସର୍ବଦା ଗୋଟିଏ ଟାପ୍ ଦୂରରେ।';

  @override
  String get profClearSearch => 'ଖୋଜା ସଫା କରନ୍ତୁ';

  @override
  String get profCancelProTitle => 'Mettafy Pro ବାତିଲ୍ କରିବେ?';

  @override
  String get profCancelProNoRenew => 'ଆପଣଙ୍କ ପ୍ଲାନ୍ ନବୀକରଣ ହେବ ନାହିଁ।';

  @override
  String profCancelProBody(String date) {
    return '$date ପର୍ଯ୍ୟନ୍ତ Pro ଚାଲୁ ରହିବ, ତା\' ପରେ ଆପଣଙ୍କ ଆକାଉଣ୍ଟ ମାଗଣା ପ୍ଲାନକୁ ଯିବ। କିଛି ଡିଲିଟ୍ ହେବ ନାହିଁ, ଏବଂ ସଙ୍କଟ ସାହାଯ୍ୟ ମାଗଣା ରହିବ।';
  }

  @override
  String get profKeepPro => 'Pro ରଖନ୍ତୁ';

  @override
  String get profCancelPro => 'Pro ବାତିଲ୍ କରନ୍ତୁ';

  @override
  String get profProCancelled => 'Pro ବାତିଲ୍ ହେଲା';

  @override
  String profProCancelledUntil(String date) {
    return 'Pro ବାତିଲ୍ ହେଲା। $date ପର୍ଯ୍ୟନ୍ତ ଏହା ଚାଲୁ ରହିବ।';
  }

  @override
  String get profCrisisFreeTitle => 'ସଙ୍କଟ ସାହାଯ୍ୟ ସର୍ବଦା ମାଗଣା';

  @override
  String get profCrisisFreeBody =>
      'ଏବେ ସାହାଯ୍ୟ, ସଙ୍କଟ ହେଲ୍ପଲାଇନ୍ ଓ ଗ୍ରାଉଣ୍ଡିଂ ବ୍ୟାୟାମ ପାଇଁ କେବେ ସବସ୍କ୍ରିପସନ୍ ଦରକାର ନାହିଁ, ଯେକୌଣସି ପ୍ଲାନରେ, ସାଇନ୍ ଇନ୍ କରିଥାଆନ୍ତୁ ବା ନାହିଁ। ଚେକ୍-ଇନ୍, ଆପଣଙ୍କ ଆପଏଣ୍ଟମେଣ୍ଟ ଓ ଆପଣଙ୍କ ତଥ୍ୟ ଏକ୍ସପୋର୍ଟ ବା ଡିଲିଟ୍ କରିବା ମଧ୍ୟ କେବେ Pro ପଛରେ ନାହିଁ।';

  @override
  String profYearlySave(int percent) {
    return 'ବାର୍ଷିକ · $percent% ସଞ୍ଚୟ';
  }

  @override
  String get profYearly => 'ବାର୍ଷିକ';

  @override
  String get profMonthly => 'ମାସିକ';

  @override
  String get profPlanFree => 'ମାଗଣା';

  @override
  String get profPerAlways => 'ସର୍ବଦା';

  @override
  String get profPerYear => 'ବର୍ଷକୁ';

  @override
  String get profPerMonth => 'ମାସକୁ';

  @override
  String profAboutPerMonth(String amount) {
    return 'ମାସକୁ ପ୍ରାୟ $amount';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return 'ମାସିକ ତୁଳନାରେ ଆପଣ $amount ସଞ୍ଚୟ କରନ୍ତି';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return '12 × $monthly ତୁଳନାରେ ଆପଣ $amount ସଞ୍ଚୟ କରନ୍ତି';
  }

  @override
  String get profPrepaidNote => 'ପ୍ରିପେଡ୍: ଏହା ନିଜେ ନବୀକରଣ ହୁଏ ନାହିଁ।';

  @override
  String get profPaymentsUnavailable => 'ବର୍ତ୍ତମାନ ପେମେଣ୍ଟ ଉପଲବ୍ଧ ନାହିଁ।';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months ମାସ ଯୋଡ଼ନ୍ତୁ',
      one: '1 ମାସ ଯୋଡ଼ନ୍ତୁ',
    );
    return '$_temp0';
  }

  @override
  String get profGetProYearly => 'ବାର୍ଷିକ Pro ନିଅନ୍ତୁ';

  @override
  String get profGetProMonthly => 'ମାସିକ Pro ନିଅନ୍ତୁ';

  @override
  String get profConsultSeparate => 'ପରାମର୍ଶ ଅଲଗା';

  @override
  String profConsultSubPro(String percent) {
    return 'ପ୍ରତି ବୁକିଂ ପାଇଁ ଦେୟ। Pro $percent% ଛାଡ଼ ଦିଏ; ବିଶେଷଜ୍ଞ ତଥାପି ତାଙ୍କ ପୂରା ଫି ପାଆନ୍ତି।';
  }

  @override
  String profConsultSubFree(String percent) {
    return 'ଯେକୌଣସି ପ୍ଲାନରେ, ପ୍ରତି ବୁକିଂ ପାଇଁ ଦେୟ। Pro $percent% ଛାଡ଼ ଦିଏ।';
  }

  @override
  String profEndsRenewYearly(String date) {
    return '$dateରେ ଶେଷ · ବାର୍ଷିକ ନବୀକରଣ କରନ୍ତୁ';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return '$dateରେ ଶେଷ · ମାସିକ ନବୀକରଣ କରନ୍ତୁ';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return 'ଆପଣ ବାଛିଥିବା ଅନୁସାରେ, ଆପଣଙ୍କ ପ୍ଲାନ୍ $dateରେ ଶେଷ ହେବ।';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other:
          'ନବୀକରଣ କଲେ $dateଠାରୁ $months ମାସ ଯୋଡ଼ିହେବ ଏବଂ ପରାମର୍ଶରେ $percent% ଛାଡ଼ ଜାରି ରହିବ। ଯେକୌଣସି ଅବସ୍ଥାରେ ଆପଣ ସେଭ୍ କରିଥିବା କିଛି ହଜିବ ନାହିଁ।',
      one:
          'ନବୀକରଣ କଲେ $dateଠାରୁ 1 ମାସ ଯୋଡ଼ିହେବ ଏବଂ ପରାମର୍ଶରେ $percent% ଛାଡ଼ ଜାରି ରହିବ। ଯେକୌଣସି ଅବସ୍ଥାରେ ଆପଣ ସେଭ୍ କରିଥିବା କିଛି ହଜିବ ନାହିଁ।',
    );
    return '$_temp0';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return 'ବାର୍ଷିକ ନବୀକରଣ · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return 'ମାସିକ ନବୀକରଣ · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return 'ବାତିଲ୍ ହୋଇଛି। $date ପର୍ଯ୍ୟନ୍ତ Pro ଚାଲୁ ରହିବ, ତା\' ପରେ ଆପଣଙ୍କ ଆକାଉଣ୍ଟ ମାଗଣା ପ୍ଲାନକୁ ଯିବ।';
  }

  @override
  String profPaidUntilYearly(String date) {
    return '$date ପର୍ଯ୍ୟନ୍ତ ଦେୟ ପୈଠ ହୋଇଛି (ବାର୍ଷିକ ପ୍ଲାନ୍)। ଏହା ନିଜେ ନବୀକରଣ ହୁଏ ନାହିଁ; ଯେତେବେଳେ ଇଚ୍ଛା ସମୟ ଯୋଡ଼ନ୍ତୁ।';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return '$date ପର୍ଯ୍ୟନ୍ତ ଦେୟ ପୈଠ ହୋଇଛି (ମାସିକ ପ୍ଲାନ୍)। ଏହା ନିଜେ ନବୀକରଣ ହୁଏ ନାହିଁ; ଯେତେବେଳେ ଇଚ୍ଛା ସମୟ ଯୋଡ଼ନ୍ତୁ।';
  }

  @override
  String get profBillingHistory => 'ବିଲିଂ ଇତିହାସ';

  @override
  String get profNoPayments =>
      'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ପେମେଣ୍ଟ ନାହିଁ। Pro ଓ ପରାମର୍ଶର ରସିଦ ଏଠାରେ ଦେଖାଯିବ।';

  @override
  String profReceipt(String id) {
    return 'ରସିଦ $id';
  }

  @override
  String get profDemoNoMoney => 'ଡେମୋ, କୌଣସି ଟଙ୍କା କଟିନାହିଁ';

  @override
  String get profStatusPaid => 'ପୈଠ ହୋଇଛି';

  @override
  String get profStatusRefunded => 'ଫେରସ୍ତ ହୋଇଛି';

  @override
  String get profStatusFailed => 'ବିଫଳ';

  @override
  String get profStatusPending => 'ନିଶ୍ଚିତ ହେଉଛି';

  @override
  String get profYourPlan => 'ଆପଣଙ୍କ ପ୍ଲାନ୍';

  @override
  String get profMoreSupport => 'ଅଧିକ ସହାୟତା';

  @override
  String get profProfileWebSubtitle =>
      'ଆପଣଙ୍କ ବିବରଣୀ, ଆପଣଙ୍କ ଲକ୍ଷ୍ୟ ଓ ଆପଣଙ୍କ ଚିକିତ୍ସା ସମ୍ବନ୍ଧୀୟ ସବୁକିଛି।';

  @override
  String get profResourcesWebSubtitle =>
      'କ୍ଲିନିସିଆନ୍‌ଙ୍କ ଦ୍ୱାରା ସମୀକ୍ଷିତ ଗାଇଡ୍, ସାଧାରଣ ପ୍ରଶ୍ନର ଉତ୍ତର, ଓ ଫୋନ୍ କରିବା ପାଇଁ ଲୋକ।';

  @override
  String get profHelpNowAlwaysFree => 'ଏବେ ସାହାଯ୍ୟ, ସର୍ବଦା ମାଗଣା';

  @override
  String get profSettingsWebSubtitle =>
      'ଆପଣଙ୍କ ଆକାଉଣ୍ଟ, ଆପଣଙ୍କ ଗୋପନୀୟତା, ଓ Mettafy ଆପଣଙ୍କ ପାଇଁ କିପରି କାମ କରେ।';

  @override
  String get profDetailName => 'ନାମ';

  @override
  String get profDetailEmail => 'ଇମେଲ୍';

  @override
  String get profDetailPhone => 'ଫୋନ୍';

  @override
  String get profDetailAge => 'ବୟସ';

  @override
  String get profNotAdded => 'ଯୋଡ଼ାଯାଇନାହିଁ';

  @override
  String get profAgeConfirmed => 'ବୟସ୍କ, 18 ବା ଅଧିକ (ନିଶ୍ଚିତ)';

  @override
  String get profAgeNotConfirmed => 'ନିଶ୍ଚିତ ହୋଇନାହିଁ';

  @override
  String get profMemberSince => 'ସଦସ୍ୟ ହେବା ତାରିଖ';

  @override
  String get profSignInSecurity => 'ସାଇନ୍-ଇନ୍ ଓ ସୁରକ୍ଷା';

  @override
  String get profTwoStep => 'ଦୁଇ-ପଦକ୍ଷେପ ଯାଞ୍ଚ';

  @override
  String get profTwoStepOnBody =>
      'ଚାଲୁ। ଆପଣ ସାଇନ୍ ଇନ୍ କଲାବେଳେ ଆମେ ଆପଣଙ୍କ ଅଥେଣ୍ଟିକେଟର୍ ଆପ୍‌ରୁ ଏକ କୋଡ୍ ମାଗୁ।';

  @override
  String get profTwoStepOffBody =>
      'ସାଇନ୍ ଇନ୍ କଲାବେଳେ ଏକ ଅଥେଣ୍ଟିକେଟର୍ ଆପ୍‌ରୁ କୋଡ୍ ମାଗନ୍ତୁ।';

  @override
  String get profTwoStepOffToast =>
      'ଦୁଇ-ପଦକ୍ଷେପ ବନ୍ଦ କରିବାକୁ ସହାୟତା ସହ ଯୋଗାଯୋଗ କରନ୍ତୁ। ଏହା ଆପଣଙ୍କ ଆକାଉଣ୍ଟକୁ ଅଧିକ ସୁରକ୍ଷିତ ରଖେ।';

  @override
  String get profAppLock => 'ନିଷ୍କ୍ରିୟ ରହିଲେ ଲକ୍ କରନ୍ତୁ';

  @override
  String get profAppLockBody =>
      '5 ମିନିଟ୍ ଦୂରରେ ରହିବା ପରେ ଆପଣଙ୍କ ଆଙ୍ଗୁଠି ଛାପ ବା PIN ମାଗନ୍ତୁ।';

  @override
  String get profBlurPreview => 'ଆପ୍ ସୁଇଚରରେ ଲୁଚାନ୍ତୁ';

  @override
  String get profBlurPreviewBody =>
      'ଆପ୍ ମଧ୍ୟରେ ବଦଳାଇଲାବେଳେ Mettafyକୁ ଅସ୍ପଷ୍ଟ କରନ୍ତୁ।';

  @override
  String get profSignedInDevices => 'ସାଇନ୍ ଇନ୍ ହୋଇଥିବା ଡିଭାଇସ୍';

  @override
  String get profThisDevice => 'ଏହି ଡିଭାଇସ୍';

  @override
  String get profDeleteAccount => 'ଆକାଉଣ୍ଟ ଡିଲିଟ୍ କରନ୍ତୁ';

  @override
  String get profDeleteAccountSub =>
      'ଆପଣଙ୍କ ଆକାଉଣ୍ଟ ଓ ତଥ୍ୟ ଡିଲିଟ୍ ପାଇଁ ଅନୁରୋଧ କରନ୍ତୁ';

  @override
  String get profThemeLight => 'ଲାଇଟ୍';

  @override
  String get profThemeLightBody => 'ଉଜ୍ଜ୍ୱଳ ପୃଷ୍ଠଭୂମି, ଦିନବେଳା ପାଇଁ';

  @override
  String get profThemeDark => 'ଡାର୍କ୍';

  @override
  String get profThemeDarkBody => 'ସ୍ତରଯୁକ୍ତ ଗାଢ଼ ପୃଷ୍ଠଭୂମି, ରାତିରେ ସହଜ';

  @override
  String get profThemeMatchDevice => 'ମୋ ଡିଭାଇସ୍ ଅନୁସାରେ';

  @override
  String get profThemeMatchDeviceBody =>
      'ଆପଣଙ୍କ ଫୋନ୍ ବା କମ୍ପ୍ୟୁଟର ସେଟିଂ ଅନୁସରଣ କରେ';

  @override
  String get profThemeSystem => 'ସିଷ୍ଟମ୍';

  @override
  String profOpensHere(String what) {
    return '$what ଏଠାରେ ଖୋଲିବ';
  }

  @override
  String get profGuidesAndQuestions => 'ଗାଇଡ୍ ଓ ପ୍ରଶ୍ନ';

  @override
  String get profGuidesAndQuestionsSub => 'ଲେଖା, ଉତ୍ତର ଓ ସଙ୍କଟ ସମ୍ବଳ';

  @override
  String get profContactSupport => 'ସହାୟତା ସହ ଯୋଗାଯୋଗ';

  @override
  String get profContactSupportSub =>
      'ଆମେ ସାଧାରଣତଃ ଗୋଟିଏ କାର୍ଯ୍ୟ ଦିବସ ମଧ୍ୟରେ ଉତ୍ତର ଦେଉ';

  @override
  String get profReportProblem => 'ସମସ୍ୟା ଜଣାନ୍ତୁ';

  @override
  String get profLegal => 'ଆଇନଗତ';

  @override
  String get profTerms => 'ବ୍ୟବହାର ସର୍ତ୍ତାବଳୀ';

  @override
  String get profPrivacyNotice => 'ଗୋପନୀୟତା ବିଜ୍ଞପ୍ତି';

  @override
  String get profClinicalSafety => 'କ୍ଲିନିକାଲ୍ ସୁରକ୍ଷା ବିବୃତି';

  @override
  String get profLicences => 'ଓପନ୍-ସୋର୍ସ ଲାଇସେନ୍ସ';

  @override
  String profVersion(String version) {
    return 'ସଂସ୍କରଣ $version';
  }

  @override
  String get safetyEmergencyServicesName => 'ଜରୁରୀକାଳୀନ ସେବା';

  @override
  String get safetyEmergencyServicesDetail =>
      'ଯଦି ଆପଣ ଏବେ ବିପଦରେ ଅଛନ୍ତି, କିମ୍ବା ନିଜକୁ କ୍ଷତି ପହଞ୍ଚାଇବା ଚିନ୍ତାରେ କିଛି କରିପାରନ୍ତି।';

  @override
  String get safetyCrisisLineDetail =>
      'ଭାରତ ସରକାରଙ୍କ ଦ୍ୱାରା ପରିଚାଳିତ, ପ୍ରଶିକ୍ଷିତ କାଉନସେଲରଙ୍କଠାରୁ ମାଗଣା ଓ ଗୋପନୀୟ ସହାୟତା। ନିଜ ଭାଷାରେ କଥା ହୁଅନ୍ତୁ।';

  @override
  String safetyCallNumber(String number) {
    return '$numberକୁ କଲ୍ କରନ୍ତୁ';
  }

  @override
  String get safetyTrustedMessage =>
      'ମୁଁ ଏବେ ଠିକ୍ ନାହିଁ, ଟିକେ କାହାର ସାଥ ଦରକାର। ତୁମେ ମୋତେ କଲ୍ କରିପାରିବ କି ମୋ ପାଖକୁ ଆସିପାରିବ?';

  @override
  String get safetyCrisisTitle => 'ଆପଣ ଏକା ନୁହଁନ୍ତି';

  @override
  String get safetyCrisisIntro =>
      'ଯଦି ଏବେ ସବୁକିଛି ଅତ୍ୟଧିକ ଲାଗୁଛି, ଜଣେ ମଣିଷଙ୍କ ସହ ଯୋଗାଯୋଗ କରନ୍ତୁ। ଠିକ୍ ଶବ୍ଦ ଖୋଜିବା ଦରକାର ନାହିଁ, ଆଉ ସବୁକିଛି ବୁଝାଇବା ମଧ୍ୟ ଦରକାର ନାହିଁ।';

  @override
  String get safetyCrisisHeader => 'ଏବେ ସାହାଯ୍ୟ';

  @override
  String get safetyCrisisClose => 'ଏବେ ସାହାଯ୍ୟ ବନ୍ଦ କରନ୍ତୁ';

  @override
  String safetyNumberSemantics(String digits) {
    return 'ନମ୍ବର $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action, $name';
  }

  @override
  String get safetyTrustedTitle => 'ଆପଣ ଭରସା କରୁଥିବା କାହା ସହ କଥା ହୁଅନ୍ତୁ';

  @override
  String get safetyTrustedBody =>
      'ଜଣେ ବନ୍ଧୁ, ପରିବାରର କେହି, ପଡ଼ୋଶୀ କିମ୍ବା ସହକର୍ମୀ। ସେମାନଙ୍କୁ ଆପଣଙ୍କୁ କଲ୍ କରିବାକୁ କିମ୍ବା କିଛି ସମୟ ଆପଣଙ୍କ ପାଖରେ ରହିବାକୁ କୁହନ୍ତୁ।';

  @override
  String get safetyTrustedEyebrow => 'ଆପଣ ଏହା ପଠାଇପାରିବେ';

  @override
  String safetyQuoted(String text) {
    return '“$text”';
  }

  @override
  String get safetyTrustedCopy => 'ଏହି ମେସେଜ୍ କପି କରନ୍ତୁ';

  @override
  String get safetyTrustedCopied =>
      'ମେସେଜ୍ କପି ହେଲା। ଯେକୌଣସି ଚାଟ୍‌ରେ ପେଷ୍ଟ କରନ୍ତୁ।';

  @override
  String get safetyGroundTitle => 'କିଛି କ୍ଷଣ ପାଇଁ ନିଜକୁ ସ୍ଥିର କରନ୍ତୁ';

  @override
  String get safetyGroundBody =>
      'ଆପଣ ଦେଖିପାରୁଥିବା ପାଞ୍ଚଟି ଜିନିଷ, ଶୁଣିପାରୁଥିବା ଚାରିଟି, ଛୁଇଁପାରୁଥିବା ତିନୋଟି। 3 ମିନିଟ୍, ଆଖି ଖୋଲା ରଖି।';

  @override
  String get safetyGroundSemantics =>
      'କିଛି କ୍ଷଣ ପାଇଁ ନିଜକୁ ସ୍ଥିର କରନ୍ତୁ। ପାଞ୍ଚ ଇନ୍ଦ୍ରିୟ, 3 ମିନିଟ୍।';

  @override
  String get safetyNoteFree =>
      'ଏବେ ସାହାଯ୍ୟ ସମସ୍ତଙ୍କ ପାଇଁ, ପ୍ରତ୍ୟେକ ପ୍ଲାନ୍‌ରେ ମାଗଣା। ଏଥିପାଇଁ କେବେ ସବସ୍କ୍ରିପସନ୍ ଦରକାର ହୁଏ ନାହିଁ।';

  @override
  String get safetyNoteNotEmergency =>
      'Mettafy ଜରୁରୀକାଳୀନ ସେବା ନୁହେଁ ଏବଂ କଥାବାର୍ତ୍ତା ଉପରେ ନଜର ରଖେ ନାହିଁ। ଭାରତ ବାହାରେ, ଆପଣଙ୍କ ସ୍ଥାନୀୟ ଜରୁରୀକାଳୀନ ନମ୍ବରକୁ କଲ୍ କରନ୍ତୁ।';

  @override
  String get wellTagBeginner => 'ନୂଆ ଆରମ୍ଭକାରୀ';

  @override
  String get wellTagGentle => 'ମୃଦୁ';

  @override
  String get wellTagChair => 'ଚେୟାର୍';

  @override
  String get wellTagRestorative => 'ଆରାମଦାୟକ';

  @override
  String get wellTagMobility => 'ଗତିଶୀଳତା';

  @override
  String get wellTagMorning => 'ସକାଳ';

  @override
  String get wellTagEvening => 'ସନ୍ଧ୍ୟା';

  @override
  String get wellCatYoga => 'ଯୋଗ';

  @override
  String get wellCatMeditation => 'ଧ୍ୟାନ';

  @override
  String get wellCatBreathing => 'ଶ୍ୱାସ ଅଭ୍ୟାସ';

  @override
  String wellStageOwnPace(String step) {
    return '$step। ନିଜ ଗତିରେ କରନ୍ତୁ।';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return '$inhale ସେ. ଭିତରକୁ · $exhale ସେ. ବାହାରକୁ';
  }

  @override
  String get wellNeedsYoga =>
      'ଏକ ମ୍ୟାଟ୍ କିମ୍ବା ମଜବୁତ ଚେୟାର୍, ଏବଂ ହାତ ପ୍ରସାରିବା ପାଇଁ ଯଥେଷ୍ଟ ଜାଗା।';

  @override
  String get wellNeedsMeditation =>
      'ଏମିତି ଏକ ଜାଗା ଯେଉଁଠି ଆପଣ ଆରାମରେ ବସି କିମ୍ବା ଶୋଇପାରିବେ। ହେଡଫୋନ୍ ସାହାଯ୍ୟ କରେ।';

  @override
  String get wellNeedsBreathing =>
      'କିଛି ନୁହେଁ। ଯେମିତି ଆରାମ ଲାଗେ ବସନ୍ତୁ କିମ୍ବା ଠିଆ ହୁଅନ୍ତୁ।';

  @override
  String get wellNeedsReflection =>
      'ଲେଖିବା ପାଇଁ କିଛି, କିମ୍ବା କେବଳ ଆପଣଙ୍କ ଭାବନା।';

  @override
  String get wellNeedsOther =>
      'ବିଶେଷ କିଛି ନୁହେଁ। ଆପଣଙ୍କ ଜାଗା ଓ ଶକ୍ତି ଅନୁସାରେ ଏହାକୁ ବଦଳାନ୍ତୁ।';

  @override
  String get wellSafetyYoga =>
      'ଯେତିକି ଆରାମଦାୟକ ଲାଗେ ସେତିକି ହିଁ ହଲଚଲ କରନ୍ତୁ। କିଛି ଯନ୍ତ୍ରଣା ହେଲେ, ଧୀର କରନ୍ତୁ କିମ୍ବା ସେହି ଆସନ ଛାଡ଼ି ଦିଅନ୍ତୁ।';

  @override
  String get wellSafetyBreathing =>
      'ଶ୍ୱାସକୁ ମୃଦୁ ରଖନ୍ତୁ ଏବଂ କେବେ ଅଟକାନ୍ତୁ ନାହିଁ। ମୁଣ୍ଡ ବୁଲାଇଲେ, ମୁଣ୍ଡ ହାଲୁକା ଲାଗିଲେ କିମ୍ବା ଅଧିକ ଚିନ୍ତା ଲାଗିଲେ, ବନ୍ଦ କରି ସାଧାରଣ ଭାବେ ଶ୍ୱାସ ନିଅନ୍ତୁ।';

  @override
  String get wellSafetyMeditation =>
      'ଆପଣ ଆଖି ଖୋଲା ରଖିପାରିବେ, ହଲଚଲ କରିପାରିବେ, କିମ୍ବା ଯେକୌଣସି ସମୟରେ ବନ୍ଦ କରିପାରିବେ। ଭିତର ଆଡ଼କୁ ଧ୍ୟାନ ଦେବା ଅସୁବିଧା ଲାଗିଲେ, ଆଖି ଖୋଲା ବିକଳ୍ପ ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get wellSafetySleep =>
      'ଯଦି ନିଦର ଅସୁବିଧା କିଛି ସପ୍ତାହ ଧରି ରହେ କିମ୍ବା ଆପଣଙ୍କ ଦିନକୁ ପ୍ରଭାବିତ କରେ, ଜଣେ ବିଶେଷଜ୍ଞଙ୍କ ସହ କଥା ହେବା ଭଲ।';

  @override
  String get wellSafetyOther =>
      'ଆଜି ଆପଣଙ୍କ ଶରୀର ଓ ଶକ୍ତି ଯେତିକି ଅନୁମତି ଦିଏ, ସେହି ଅନୁସାରେ ସବୁକିଛି ବଦଳାନ୍ତୁ।';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf ଏହି ଅଭ୍ୟାସ ସାଧାରଣ ସୁସ୍ଥତାକୁ ସହାୟତା କରେ ଏବଂ ଏହା ଚିକିତ୍ସା ନୁହେଁ।';
  }

  @override
  String get wellPracticeFallback => 'ଅଭ୍ୟାସ';

  @override
  String get wellOfflineNotSaved =>
      'ଆପଣ ଅଫଲାଇନ୍ ଅଛନ୍ତି। ସେହି ପରିବର୍ତ୍ତନ ସେଭ୍ ହେଲା ନାହିଁ।';

  @override
  String get wellDurationAny => 'ଯେକୌଣସି ଅବଧି';

  @override
  String get wellDurationShort => '5 ମିନିଟ୍‌ରୁ କମ୍';

  @override
  String get wellDurationMedium => '5ରୁ 15 ମିନିଟ୍';

  @override
  String get wellDurationLong => '15 ମିନିଟ୍‌ରୁ ଅଧିକ';

  @override
  String get wellFormatAny => 'ଯେକୌଣସି ଫର୍ମାଟ୍';

  @override
  String get wellFormatVideo => 'ଭିଡିଓ';

  @override
  String get wellFormatAudio => 'ଅଡିଓ';

  @override
  String get wellFormatGuided => 'ଗାଇଡେଡ୍';

  @override
  String get wellFormatRead => 'ପଢ଼ିବା ପାଇଁ';

  @override
  String get wellFeedbackHelpful => 'ଉପଯୋଗୀ';

  @override
  String get wellFeedbackNotHelpful => 'ଉପଯୋଗୀ ନୁହେଁ';

  @override
  String get wellFeedbackUncomfortable => 'ଅସୁବିଧାଜନକ';

  @override
  String get wellFeedbackWorse => 'ମୋତେ ଆହୁରି ଖରାପ ଲାଗିଲା';

  @override
  String get wellSleepRestless => 'ଅସ୍ଥିର';

  @override
  String get wellSleepOkay => 'ଠିକ୍ ଅଛି';

  @override
  String get wellSleepRested => 'ଆରାମ ମିଳିଲା';

  @override
  String get wellBreathingTitle => 'ଶ୍ୱାସ ଅଭ୍ୟାସ';

  @override
  String get wellForSleep => 'ନିଦ ପାଇଁ';

  @override
  String get wellDayFeelsHeavy => 'ଯେତେବେଳେ ଦିନଟି ଭାରି ଲାଗେ';

  @override
  String get wellDayFeelsHeavySub => 'ଛୋଟ ଚାପ ଉପକରଣ, ଅଧିକାଂଶ ଆଖି ଖୋଲା ରଖି।';

  @override
  String get wellSleepStressTitle => 'ନିଦ ଓ ଚାପ';

  @override
  String get wellSleepSettings => 'ନିଦ ସେଟିଂସ୍';

  @override
  String get wellBack => 'ପଛକୁ';

  @override
  String get wellOtherWays => 'ଅଭ୍ୟାସ କରିବାର ଅନ୍ୟ ଉପାୟ';

  @override
  String get wellPreferDifferent => 'କିଛି ଅଲଗା ଚାହୁଁଛନ୍ତି?';

  @override
  String get wellNotToday => 'ଆଜି ନୁହେଁ?';

  @override
  String get wellStartSession => 'ସେସନ୍ ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get wellExploreTitle => 'ଖୋଜନ୍ତୁ';

  @override
  String get wellSavedSessions => 'ସେଭ୍ ହୋଇଥିବା ସେସନ୍';

  @override
  String get wellSearchHint => 'ଯୋଗ, ଶ୍ୱାସ, ନିଦ ଖୋଜନ୍ତୁ';

  @override
  String get wellSearching => 'ଖୋଜୁଛି…';

  @override
  String get wellNoSessionsFound => 'କୌଣସି ସେସନ୍ ମିଳିଲା ନାହିଁ';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ସେସନ୍',
      one: '1ଟି ସେସନ୍',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return '“$query” ସହ କିଛି ମେଳ ଖାଉନାହିଁ';
  }

  @override
  String get wellNothingMatchesBody =>
      'ଛୋଟ ଶବ୍ଦ ଚେଷ୍ଟା କରନ୍ତୁ, କିମ୍ବା ବର୍ଗ ଅନୁସାରେ ଲାଇବ୍ରେରୀ ଦେଖନ୍ତୁ।';

  @override
  String get wellOpenLibrary => 'ଲାଇବ୍ରେରୀ ଖୋଲନ୍ତୁ';

  @override
  String get wellLoadPracticesFailed => 'ଆମେ ଅଭ୍ୟାସଗୁଡ଼ିକ ଲୋଡ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String wellNothingTagged(String tag) {
    return 'ଏବେ “$tag” ଟ୍ୟାଗ୍ ସହ କିଛି ନାହିଁ';
  }

  @override
  String get wellNothingTaggedBody =>
      'ଅନ୍ୟ ଟ୍ୟାଗ୍ ଚେଷ୍ଟା କରନ୍ତୁ, କିମ୍ବା ପୂରା ଲାଇବ୍ରେରୀ ଦେଖନ୍ତୁ।';

  @override
  String get wellBrowseLibrary => 'ପୂରା ଲାଇବ୍ରେରୀ ଦେଖନ୍ତୁ';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return 'ଆଜିର ରୁଟିନ୍, $totalରୁ $done ସମ୍ପୂର୍ଣ୍ଣ';
  }

  @override
  String get wellTodaysRoutine => 'ଆଜିର ରୁଟିନ୍';

  @override
  String wellDoneOf(int done, int total) {
    return '$totalରୁ $done ସମ୍ପୂର୍ଣ୍ଣ';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return '$totalରୁ $done ସମ୍ପୂର୍ଣ୍ଣ · ପ୍ରାୟ $minutes ମିନିଟ୍ ବାକି';
  }

  @override
  String get wellLibraryTitle => 'ଯୋଗ ଓ ଧ୍ୟାନ';

  @override
  String get wellSearchLibrary => 'ଲାଇବ୍ରେରୀରେ ଖୋଜନ୍ତୁ';

  @override
  String get wellFilters => 'ଫିଲ୍ଟର୍';

  @override
  String wellFiltersCount(int count) {
    return 'ଫିଲ୍ଟର୍ · $count';
  }

  @override
  String get wellChairFriendly => 'ଚେୟାର୍‌ରେ କରିହେବ';

  @override
  String get wellEyesOpen => 'ଆଖି ଖୋଲା';

  @override
  String get wellLoadLibraryFailed => 'ଆମେ ଲାଇବ୍ରେରୀ ଲୋଡ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get wellEditRoutine => 'ରୁଟିନ୍ ବଦଳାନ୍ତୁ';

  @override
  String get wellDone => 'ହୋଇଗଲା';

  @override
  String get wellEditRoutineIntro =>
      'ଦିନର ପ୍ରତ୍ୟେକ ଅଂଶ ପାଇଁ ଯାହା ଠିକ୍ ଲାଗେ ବାଛନ୍ତୁ। କୌଣସି ସମୟ ଖାଲି ଛାଡ଼ିବା ଠିକ୍ ଅଛି।';

  @override
  String get wellSaveRoutine => 'ରୁଟିନ୍ ସେଭ୍ କରନ୍ତୁ';

  @override
  String get wellNothingPlanned => 'ଆଜି କିଛି ଯୋଜନା ନାହିଁ';

  @override
  String get wellNothingPlannedBody =>
      'ଖାଲି ଦିନ ଠିକ୍ ଅଛି। ଚାହିଁଲେ କିଛି ଛୋଟ ଯୋଡ଼ନ୍ତୁ।';

  @override
  String get wellPlanSomething => 'କିଛି ଯୋଜନା କରନ୍ତୁ';

  @override
  String get wellNotTodaySwapSkip => 'ଆଜି ନୁହେଁ? ବଦଳାନ୍ତୁ କିମ୍ବା ଛାଡ଼ନ୍ତୁ';

  @override
  String get wellMyWellness => 'ମୋ ସୁସ୍ଥତା';

  @override
  String get wellBreathingSubtitle =>
      'ଛୋଟ, ମୃଦୁ ଗତି ଯାହାକୁ ଆପଣ ଯେକୌଣସି ସମୟରେ ବଦଳାଇପାରିବେ। କିଛି ଅଟକାଇବାକୁ ନାହିଁ, କିଛି ଠିକ୍ କରିବାକୁ ନାହିଁ।';

  @override
  String get wellExercises => 'ବ୍ୟାୟାମ';

  @override
  String get wellSleepStressSubtitle =>
      'ଏକ ସ୍ଥିର ୱାଇଣ୍ଡ-ଡାଉନ୍, ଆପଣଙ୍କ ସପ୍ତାହ ଉପରେ ଏକ ନଜର, ଏବଂ କଠିନ ମୁହୂର୍ତ୍ତ ପାଇଁ ଛୋଟ ଉପକରଣ।';

  @override
  String get wellWindDownTime => 'ୱାଇଣ୍ଡ-ଡାଉନ୍ ସମୟ';

  @override
  String get wellExploreWebSubtitle =>
      'ଆଜି ପାଇଁ ଆପଣଙ୍କ ଯୋଜନା, ଏବଂ ଯେବେ ଚାହିଁବେ ଖୋଜିବା ପାଇଁ ଅଭ୍ୟାସ।';

  @override
  String get wellSaved => 'ସେଭ୍ ହୋଇଛି';

  @override
  String get wellExploreByNeed => 'ଆପଣଙ୍କ ଆବଶ୍ୟକତା ଅନୁସାରେ ଖୋଜନ୍ତୁ';

  @override
  String get wellSessions => 'ସେସନ୍';

  @override
  String get wellSeeAll => 'ସବୁ ଦେଖନ୍ତୁ';

  @override
  String get wellTodaysPlan => 'ଆଜିର ଯୋଜନା';

  @override
  String get wellOpenRoutine => 'ରୁଟିନ୍ ଖୋଲନ୍ତୁ';

  @override
  String get wellNothingPlannedShort =>
      'ଆଜି କିଛି ଯୋଜନା ନାହିଁ। ଖାଲି ଦିନ ଠିକ୍ ଅଛି।';

  @override
  String get wellForThisEvening => 'ଆଜି ସନ୍ଧ୍ୟା ପାଇଁ';

  @override
  String get wellGentleClose => 'ଦିନ ଶେଷ କରିବାର ଏକ ମୃଦୁ ଉପାୟ।';

  @override
  String get wellStart => 'ଆରମ୍ଭ';

  @override
  String wellStartNamed(String title) {
    return '$title ଆରମ୍ଭ କରନ୍ତୁ';
  }

  @override
  String get wellDetails => 'ବିବରଣୀ';

  @override
  String wellDetailsFor(String title) {
    return '$titleର ବିବରଣୀ';
  }

  @override
  String get wellClear => 'ସଫା କରନ୍ତୁ';

  @override
  String get wellLibrary => 'ଲାଇବ୍ରେରୀ';

  @override
  String get wellLibrarySubtitle =>
      'ସାଧାରଣତଃ ନୂଆ ଆରମ୍ଭକାରୀଙ୍କ ପାଇଁ ସହଜ, ସବୁଠି ଚେୟାର୍ ଓ ଆଖି-ଖୋଲା ସଂସ୍କରଣ ସହ।';

  @override
  String get wellEditEachPart => 'ଦିନର ପ୍ରତ୍ୟେକ ଅଂଶ ବଦଳାନ୍ତୁ';

  @override
  String get wellYourDay => 'ଆପଣଙ୍କ ଦିନ';

  @override
  String get wellDailyRoutine => 'ଦୈନିକ ରୁଟିନ୍';

  @override
  String get wellDailyRoutineSubtitle =>
      'ଆପଣଙ୍କ ସମୟ ଓ ଶକ୍ତି ଅନୁସାରେ ଆଜି ପାଇଁ ଏକ ଛୋଟ ଯୋଜନା। ଯେକୌଣସି ଜିନିଷ ବଦଳାନ୍ତୁ କିମ୍ବା ଛାଡ଼ନ୍ତୁ।';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return '$minutes ମିନିଟ୍';
  }

  @override
  String get wellYouWillNeed => 'ଆପଣଙ୍କୁ ଦରକାର ହେବ';

  @override
  String get wellThePoses => 'ଆସନଗୁଡ଼ିକ';

  @override
  String get wellWhatHappens => 'କ’ଣ ହୁଏ';

  @override
  String get wellComfortSafety => 'ଆରାମ ଓ ସୁରକ୍ଷା';

  @override
  String get wellRemoveFromSaved => 'ସେଭ୍‌ରୁ ହଟାନ୍ତୁ';

  @override
  String get wellSaveForLater => 'ପରେ ପାଇଁ ସେଭ୍ କରନ୍ତୁ';

  @override
  String get wellSavedForLater => 'ପରେ ପାଇଁ ସେଭ୍ ହେଲା';

  @override
  String get wellRemovedFromSaved => 'ସେଭ୍‌ରୁ ହଟାଗଲା';

  @override
  String get wellLoadPracticeFailed => 'ଆମେ ଏହି ଅଭ୍ୟାସ ଲୋଡ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get wellPracticeUnavailable => 'ଏହି ଅଭ୍ୟାସ ଉପଲବ୍ଧ ନାହିଁ';

  @override
  String get wellPracticeUnavailableBody =>
      'ସମୀକ୍ଷା ପରେ ଏହା ଅପଡେଟ୍ କିମ୍ବା ପ୍ରତ୍ୟାହାର ହୋଇଥାଇପାରେ। ଲାଇବ୍ରେରୀରେ ସମାନ ସେସନ୍ ଅଛି।';

  @override
  String get wellOneMinute => 'ଏକ ମିନିଟ୍';

  @override
  String get wellPauseAnywhere => 'ଯେକୌଣସି ଜାଗାରେ ନେଇପାରିବା ଭଳି ଏକ ବିରତି';

  @override
  String get wellSixBreaths =>
      'ଛଅଟି ଧୀର ଶ୍ୱାସ। ଆଖି ଖୋଲା କିମ୍ବା ବନ୍ଦ, ବସି କିମ୍ବା ଠିଆ ହୋଇ।';

  @override
  String get wellStartOneMinuteReset => 'ଏକ ମିନିଟ୍‌ର ରିସେଟ୍ ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String wellBreathCardSemantic(String title, String pattern, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes ମିନିଟ୍',
      one: '1 ମିନିଟ୍',
    );
    return '$title, $pattern, $_temp0';
  }

  @override
  String wellPatternMinutes(String pattern, int minutes) {
    return '$pattern · $minutes ମିନିଟ୍';
  }

  @override
  String get wellGentleByDesign => 'ମୃଦୁ ଭାବେ ତିଆରି';

  @override
  String get wellGentleByDesignBody =>
      'ଶ୍ୱାସ ଅଟକାଇବା ନାହିଁ ଏବଂ କିଛି ଜୋର୍ କରିବା ନାହିଁ। ମୁଣ୍ଡ ବୁଲାଇଲେ, ମୁଣ୍ଡ ହାଲୁକା ଲାଗିଲେ କିମ୍ବା ଅଧିକ ଚିନ୍ତା ଲାଗିଲେ, ବନ୍ଦ କରି ସାଧାରଣ ଭାବେ ଶ୍ୱାସ ନିଅନ୍ତୁ।';

  @override
  String get wellPreferNotBreath => 'ଶ୍ୱାସ ଉପରେ ଧ୍ୟାନ ଦେବାକୁ ଚାହୁଁନାହାନ୍ତି?';

  @override
  String get wellPreferNotBreathBody =>
      'ଏହା ସାଧାରଣ କଥା। ଇନ୍ଦ୍ରିୟ ମାଧ୍ୟମରେ ଗ୍ରାଉଣ୍ଡିଂ ଧ୍ୟାନକୁ ଶରୀର ବାହାରେ ରଖେ।';

  @override
  String get wellAll => 'ସବୁ';

  @override
  String get wellLength => 'ଅବଧି';

  @override
  String get wellFormat => 'ଫର୍ମାଟ୍';

  @override
  String get wellComfort => 'ଆରାମ';

  @override
  String get wellChairFriendlyDesc => 'ପ୍ରତ୍ୟେକ ଗତିର ବସିକରି କରିବା ସଂସ୍କରଣ ଅଛି।';

  @override
  String get wellEyesOpenDesc =>
      'କିଛି ବି ଆପଣଙ୍କୁ ଆଖି ବନ୍ଦ କରିବାକୁ କିମ୍ବା ଭିତର ଆଡ଼କୁ ଧ୍ୟାନ ଦେବାକୁ କହେ ନାହିଁ।';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ସେସନ୍ ଦେଖାନ୍ତୁ',
      one: '1ଟି ସେସନ୍ ଦେଖାନ୍ତୁ',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => 'ସେହି ଫିଲ୍ଟର୍ ସହ କିଛି ମେଳ ଖାଉନାହିଁ';

  @override
  String get wellNoFilterMatchesBody =>
      'କମ୍ ଫିଲ୍ଟର୍ କିମ୍ବା ଅଲଗା ଶବ୍ଦ ଚେଷ୍ଟା କରନ୍ତୁ। ଅଧିକାଂଶ ସେସନ୍ ପାଇଁ ଚେୟାର୍ ଓ ଆଖି-ଖୋଲା ସଂସ୍କରଣ ଅଛି।';

  @override
  String get wellClearFilters => 'ଫିଲ୍ଟର୍ ସଫା କରନ୍ତୁ';

  @override
  String get wellLoading => 'ଲୋଡ୍ ହେଉଛି';

  @override
  String get wellOffline => 'ଆପଣ ଅଫଲାଇନ୍ ଅଛନ୍ତି';

  @override
  String get wellLoadFailed => 'ଆମେ ଏହା ଲୋଡ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get wellCheckConnection =>
      'ଆପଣଙ୍କ କନେକ୍ସନ୍ ଯାଞ୍ଚ କରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get wellLoadRoutineFailed => 'ଆମେ ଆଜିର ରୁଟିନ୍ ଲୋଡ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get wellMetaAudioTranscript => 'ଟ୍ରାନ୍ସକ୍ରିପ୍ଟ ସହ ଅଡିଓ';

  @override
  String get wellMetaChairOption => 'ଚେୟାର୍ ବିକଳ୍ପ';

  @override
  String get wellMetaEyesOpen => 'ଆଖି ଖୋଲା';

  @override
  String get wellFormatReadShort => 'ପଢ଼ନ୍ତୁ';

  @override
  String get wellBadgeChairOption => 'ଚେୟାର୍ ବିକଳ୍ପ';

  @override
  String get wellBadgeEyesOpen => 'ଆଖି ଖୋଲା';

  @override
  String get wellBadgeEyesOpenOption => 'ଆଖି-ଖୋଲା ବିକଳ୍ପ';

  @override
  String get wellBadgeCaptions => 'କ୍ୟାପସନ୍';

  @override
  String get wellBadgeTranscript => 'ଟ୍ରାନ୍ସକ୍ରିପ୍ଟ';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label। $caption';
  }

  @override
  String get wellTileYogaCaption => 'ମୃଦୁ ଗତି, ଚେୟାର୍ ବିକଳ୍ପ';

  @override
  String get wellTileMeditationCaption => 'ସବୁଠି ଆଖି-ଖୋଲା ବିକଳ୍ପ';

  @override
  String get wellTileBreathingCaption => 'ମୃଦୁ ଗତି, ଅଟକାଇବା ନାହିଁ';

  @override
  String get wellTileSleepCaption => 'ୱାଇଣ୍ଡ-ଡାଉନ୍ ଓ ଗ୍ରାଉଣ୍ଡିଂ';

  @override
  String wellSuggestedBecause(String reason) {
    return 'ପରାମର୍ଶର କାରଣ: $reason';
  }

  @override
  String get wellFootnote =>
      'ସୁସ୍ଥତା ଅଭ୍ୟାସ ସାଧାରଣ ସୁସ୍ଥତାକୁ ସହାୟତା କରେ। ଏଗୁଡ଼ିକ କୌଣସି ରୋଗର ଚିକିତ୍ସା କରେ ନାହିଁ କିମ୍ବା ବିଶେଷଜ୍ଞ ଯତ୍ନର ବଦଳ ନୁହେଁ।';

  @override
  String get wellNothingSaved => 'ଏପର୍ଯ୍ୟନ୍ତ କିଛି ସେଭ୍ ହୋଇନାହିଁ';

  @override
  String get wellNothingSavedBody =>
      'ଏଠାରେ ରଖିବା ପାଇଁ ଯେକୌଣସି ସେସନ୍‌ର ବୁକମାର୍କ ଟ୍ୟାପ୍ କରନ୍ତୁ।';

  @override
  String get wellPause => 'ବିରତି';

  @override
  String get wellPlay => 'ଚଲାନ୍ତୁ';

  @override
  String wellTimeOf(String position, String total) {
    return '$totalରୁ $position';
  }

  @override
  String get wellStopWhenever => 'ଯେବେ ଦରକାର ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get wellUnsafeHelp =>
      'ଯଦି ଆପଣ ଅସୁରକ୍ଷିତ କିମ୍ବା ଅତ୍ୟଧିକ ଭାରାକ୍ରାନ୍ତ ଅନୁଭବ କରୁଛନ୍ତି, ଆପଣ ଏବେ ହିଁ ସାହାଯ୍ୟ ପାଇପାରିବେ। ଏହା ସବୁବେଳେ ମାଗଣା।';

  @override
  String get wellStopSession => 'ସେସନ୍ ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get wellGetHelpNow => 'ଏବେ ସାହାଯ୍ୟ ପାଆନ୍ତୁ';

  @override
  String get wellClose => 'ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get wellOpenPracticeFailed => 'ଆମେ ଏହି ଅଭ୍ୟାସ ଖୋଲିପାରିଲୁ ନାହିଁ';

  @override
  String get wellLoadingPractice => 'ଅଭ୍ୟାସ ଲୋଡ୍ ହେଉଛି';

  @override
  String get wellAllDoneToday => 'ଆଜି ପାଇଁ ସବୁ ହୋଇଗଲା';

  @override
  String wellMinLeftToday(int minutes) {
    return 'ଆଜି ପ୍ରାୟ $minutes ମିନିଟ୍ ବାକି';
  }

  @override
  String get wellNothingElsePlanned => 'ଆଜି ଆଉ କିଛି ଯୋଜନା ନାହିଁ';

  @override
  String get wellMinimumDay => 'ସର୍ବନିମ୍ନ ପ୍ରୟାସର ଦିନ';

  @override
  String get wellMinimumDayDesc =>
      'କେବଳ ଗୋଟିଏ ଛୋଟ କାମ ରଖେ। ଆପଣଙ୍କ ସପ୍ତାହ ଯେମିତି ଅଛି ସେମିତି ରହେ।';

  @override
  String get wellMinimumDayOn => 'ଆଜି କେବଳ ଗୋଟିଏ ଛୋଟ କାମ';

  @override
  String get wellMinimumDayOff => 'ଆପଣଙ୍କ ପୂରା ଯୋଜନା ଫେରିଆସିଲା';

  @override
  String get wellMetaAudio => 'ଅଡିଓ';

  @override
  String wellMarkDone(String title) {
    return 'ସମ୍ପୂର୍ଣ୍ଣ ଚିହ୍ନିତ କରନ୍ତୁ: $title';
  }

  @override
  String wellMarkNotDone(String title) {
    return 'ଅସମ୍ପୂର୍ଣ୍ଣ ଚିହ୍ନିତ କରନ୍ତୁ: $title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title, $meta, ଆଜି ପାଇଁ ଛାଡ଼ାଗଲା';
  }

  @override
  String get wellSkippedTomorrowFresh => 'ଆଜି ପାଇଁ ଛାଡ଼ାଗଲା · କାଲି ନୂଆ ଆରମ୍ଭ';

  @override
  String get wellUndo => 'ପୂର୍ବବତ୍ କରନ୍ତୁ';

  @override
  String wellUndoSkip(String title) {
    return 'ଛାଡ଼ିବା ପୂର୍ବବତ୍ କରନ୍ତୁ: $title';
  }

  @override
  String get wellReplaceOrSkip => 'ବଦଳାନ୍ତୁ କିମ୍ବା ଛାଡ଼ନ୍ତୁ';

  @override
  String get wellSwapAudioOnly => 'କେବଳ ଅଡିଓ';

  @override
  String get wellSwapSimilar => 'ସମାନ ଶାନ୍ତିଦାୟକ ପ୍ରଭାବ';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · $minutes ମିନିଟ୍। ଆଜି ମନ ହେଉନାହିଁ?';
  }

  @override
  String wellSwapFor(String title) {
    return '$title ସହ ବଦଳାନ୍ତୁ';
  }

  @override
  String wellSwappedFor(String title) {
    return '$title ସହ ବଦଳାଗଲା';
  }

  @override
  String get wellSkipForToday => 'ଆଜି ପାଇଁ ଛାଡ଼ନ୍ତୁ';

  @override
  String get wellSkipForTodayDesc =>
      'ଭାଙ୍ଗିବାକୁ କୌଣସି ଷ୍ଟ୍ରିକ୍ ନାହିଁ। କାଲି ନୂଆ ଆରମ୍ଭ।';

  @override
  String get wellSkippedToast => 'ଆଜି ପାଇଁ ଛାଡ଼ାଗଲା। କିଛି ହଜିନାହିଁ।';

  @override
  String get wellEditWholeRoutine => 'ପୂରା ରୁଟିନ୍ ବଦଳାନ୍ତୁ';

  @override
  String wellChooseFor(String slot) {
    return '$slot ପାଇଁ ବାଛନ୍ତୁ';
  }

  @override
  String get wellLoadOptionsFailed => 'ଆମେ ବିକଳ୍ପଗୁଡ଼ିକ ଲୋଡ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get wellNothingSuitsSlot => 'ଏବେ ଏହି ସମୟ ପାଇଁ କିଛି ଉପଯୁକ୍ତ ନାହିଁ';

  @override
  String get wellLeavingFreeFine => 'ଖାଲି ଛାଡ଼ିବା ଠିକ୍ ଅଛି।';

  @override
  String wellLeaveSlotFree(String slot) {
    return '$slot ଖାଲି ଛାଡ଼ନ୍ତୁ';
  }

  @override
  String get wellSlotIntentMorning =>
      'ସକାଳ · 3ରୁ 10 ମିନିଟ୍। କିଛି ଗତି ସହ ଏକ ସହଜ ଆରମ୍ଭ।';

  @override
  String get wellSlotIntentMidday =>
      'ମଧ୍ୟାହ୍ନ · 2ରୁ 5 ମିନିଟ୍। କାମ ମଝିରେ ଏକ ବିରତି।';

  @override
  String get wellSlotIntentAfternoon =>
      'ଅପରାହ୍ନ · 5ରୁ 15 ମିନିଟ୍। କିଛି ସକ୍ରିୟ କିମ୍ବା ଅର୍ଥପୂର୍ଣ୍ଣ।';

  @override
  String get wellSlotIntentEvening =>
      'ସନ୍ଧ୍ୟା · 5ରୁ 15 ମିନିଟ୍। ଦିନରୁ ମୃଦୁ ଭାବେ ବାହାରି ଆସିବା।';

  @override
  String get wellSlotIntentBeforeSleep =>
      'ଶୋଇବା ପୂର୍ବରୁ · 3ରୁ 10 ମିନିଟ୍। ନିୟମିତ ଶୋଇବା ସମୟରେ ସହାୟକ।';

  @override
  String wellAddSomethingFor(String slot) {
    return '$slot ପାଇଁ କିଛି ଯୋଡ଼ନ୍ତୁ';
  }

  @override
  String get wellFreeSlotFine => 'ଇଚ୍ଛାଧୀନ। ଖାଲି ସମୟ ଠିକ୍ ଅଛି।';

  @override
  String get wellChange => 'ବଦଳାନ୍ତୁ';

  @override
  String wellChangeSlotActivity(String slot) {
    return '$slotର କାମ ବଦଳାନ୍ତୁ';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return '$slotରୁ ହଟାନ୍ତୁ';
  }

  @override
  String wellSlotNowFree(String slot) {
    return '$slot ଏବେ ଖାଲି';
  }

  @override
  String get wellLighterDay => 'ଏକ ହାଲୁକା ଦିନ';

  @override
  String get wellLighterDayBody =>
      'ଆଜିର ବାକି ଯୋଜନା ବିଶ୍ରାମରେ ଅଛି, ହଜିନାହିଁ। ଯେବେ ଚାହିଁବେ ଏହାକୁ ବନ୍ଦ କରନ୍ତୁ।';

  @override
  String get wellTodayDone => 'ଆଜି ପାଇଁ ଏତିକି, ହୋଇଗଲା';

  @override
  String get wellRestIsPlan => 'ବିଶ୍ରାମ ମଧ୍ୟ ଯୋଜନାର ଅଂଶ।';

  @override
  String get wellHowPlanned => 'ଆଜିର ଯୋଜନା କିପରି ହେଲା';

  @override
  String get wellHowPlannedGoals =>
      'ଆପଣଙ୍କ ଲକ୍ଷ୍ୟରୁ: ଅଧିକ ସ୍ଥିର ସନ୍ଧ୍ୟା ଏବଂ କମ୍ ଦୈନିକ ଚାପ।';

  @override
  String get wellHowPlannedTime => 'ସପ୍ତାହ ଦିନରେ ଆପଣ କହିଥିବା ସମୟ ଅନୁସାରେ।';

  @override
  String get wellHowPlannedRatings =>
      'ଆପଣ ଯାହାକୁ ଉପଯୋଗୀ କହିଛନ୍ତି ତାହା ଅନୁସାରେ, ଏବଂ ଯାହା ନୁହେଁ ତାହା କମ୍।';

  @override
  String get wellHowPlannedNoStreak =>
      'ଛାଡ଼ିବା କେବେ ଆପଣଙ୍କ ବିରୋଧରେ ଗଣାଯାଏ ନାହିଁ। ଭାଙ୍ଗିବାକୁ କୌଣସି ଷ୍ଟ୍ରିକ୍ ନାହିଁ।';

  @override
  String get wellTonight => 'ଆଜି ରାତି';

  @override
  String get wellTonightWindDownOn => 'ଆଜି ରାତି · ୱାଇଣ୍ଡ-ଡାଉନ୍ ଚାଲୁ';

  @override
  String get wellTakeItSlowly => 'ଧୀରେ ଧୀରେ କରନ୍ତୁ';

  @override
  String wellWindDownStartsAt(String time) {
    return 'ୱାଇଣ୍ଡ-ଡାଉନ୍ $timeରେ ଆରମ୍ଭ';
  }

  @override
  String get wellWindDownOnBody =>
      'ଆଲୋକ କମ୍, ଫୋନ୍ ଚୁପ୍। ଯେବେ ପ୍ରସ୍ତୁତ ହେବେ ବଡି ସ୍କାନ୍ ଆରମ୍ଭ କରନ୍ତୁ, କିମ୍ବା କେବଳ ବିଶ୍ରାମ ନିଅନ୍ତୁ।';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return 'ପ୍ରାୟ $minutes ମିନିଟ୍, $timeରେ ଲାଇଟ୍ ବନ୍ଦ ସହ ଶେଷ।';
  }

  @override
  String get wellBeginBodyScan => 'ବଡି ସ୍କାନ୍ ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get wellEndWindDown => 'ୱାଇଣ୍ଡ-ଡାଉନ୍ ଶେଷ କରନ୍ତୁ';

  @override
  String get wellStartWindDownNow => 'ଏବେ ୱାଇଣ୍ଡ-ଡାଉନ୍ ଆରମ୍ଭ କରନ୍ତୁ';

  @override
  String get wellWindDownChecklist => 'ୱାଇଣ୍ଡ-ଡାଉନ୍ ଚେକଲିଷ୍ଟ';

  @override
  String get wellHowDidYouSleep => 'ଆପଣ କେମିତି ଶୋଇଲେ?';

  @override
  String get wellLastNight => 'ଗତ ରାତି';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return '$hours ଘ. $minutes ମି.';
  }

  @override
  String get wellLoadSleepWeekFailed =>
      'ଆମେ ଆପଣଙ୍କ ସପ୍ତାହର ନିଦ ତଥ୍ୟ ଲୋଡ୍ କରିପାରିଲୁ ନାହିଁ';

  @override
  String get wellRateFewNights =>
      'କିଛି ରାତିର ମୂଲ୍ୟାୟନ କରନ୍ତୁ, ଆପଣଙ୍କ ସପ୍ତାହ ଏଠାରେ ଦେଖାଯିବ।';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return 'ଏହି ସପ୍ତାହର ନିଦ, ରାତିକୁ $lowରୁ $high ମଧ୍ୟରେ';
  }

  @override
  String wellSleepAverage(String average) {
    return 'ଏହି ସପ୍ତାହର ହାରାହାରି $average, ଆପଣଙ୍କ ନିଜ ଚେକ୍-ଇନ୍‌ରୁ।';
  }

  @override
  String get wellSteadyBedtimeFallback =>
      'ନିୟମିତ ଶୋଇବା ସମୟ କାହିଁକି ସାହାଯ୍ୟ କରେ';

  @override
  String wellMinRead(int minutes) {
    return '$minutes ମିନିଟ୍ ପଢ଼ା';
  }

  @override
  String get wellPoorSleepTitle => 'ଯଦି ଖରାପ ନିଦ ଜାରି ରହେ';

  @override
  String get wellPoorSleepBody =>
      'ଯେତେବେଳେ ନିଦର ଅସୁବିଧା କିଛି ସପ୍ତାହ ଧରି ରହେ କିମ୍ବା ଆପଣଙ୍କ ଦିନକୁ ପ୍ରଭାବିତ କରେ, ଜଣେ ବିଶେଷଜ୍ଞ କାରଣ ଖୋଜିବାରେ ସାହାଯ୍ୟ କରିପାରିବେ। ଏହି ଅଭ୍ୟାସଗୁଡ଼ିକ ଏକ ରୁଟିନ୍‌କୁ ସହାୟତା କରେ; ଏଗୁଡ଼ିକ ଅନିଦ୍ରାର ଚିକିତ୍ସା କରେ ନାହିଁ।';

  @override
  String get wellFindHelp => 'ସାହାଯ୍ୟ ଖୋଜନ୍ତୁ';

  @override
  String get wellWindDownReminder =>
      'ଲାଇଟ୍ ବନ୍ଦ କରିବାର 20 ମିନିଟ୍ ପୂର୍ବରୁ ଏକ ମୃଦୁ ରିମାଇଣ୍ଡର୍। ଏହା ଚୁପ୍ ରହେ ଏବଂ କେବେ ଦୋହରାଏ ନାହିଁ।';

  @override
  String wellStartAt(String time) {
    return '$timeରେ ଆରମ୍ଭ';
  }

  @override
  String wellLightsOutAt(String time) {
    return '$timeରେ ଲାଇଟ୍ ବନ୍ଦ';
  }

  @override
  String get wellBreatheIn => 'ଶ୍ୱାସ ନିଅନ୍ତୁ';

  @override
  String get wellBreatheOut => 'ଶ୍ୱାସ ଛାଡ଼ନ୍ତୁ';

  @override
  String get wellBreatheRest => 'ବିଶ୍ରାମ';

  @override
  String get wellPaused => 'ବିରତ';

  @override
  String get wellSlower => 'ଧୀରେ';

  @override
  String get wellFaster => 'ଶୀଘ୍ର';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return 'ଆପଣଙ୍କ ଗତି: $inhale ସେକେଣ୍ଡ ଭିତରକୁ, $exhale ସେକେଣ୍ଡ ବାହାରକୁ';
  }

  @override
  String get wellYourPace => 'ଆପଣଙ୍କ ଗତି';

  @override
  String get wellResume => 'ପୁଣି ଆରମ୍ଭ';

  @override
  String get wellFinish => 'ଶେଷ କରନ୍ତୁ';

  @override
  String get wellLightHeaded =>
      'ମୁଣ୍ଡ ହାଲୁକା ଲାଗୁଛି? ବନ୍ଦ କରି ସାଧାରଣ ଭାବେ ଶ୍ୱାସ ନିଅନ୍ତୁ।';

  @override
  String get wellTryGrounding => 'ଏହା ବଦଳରେ ଗ୍ରାଉଣ୍ଡିଂ ଚେଷ୍ଟା କରନ୍ତୁ';

  @override
  String get wellStopAndClose => 'ବନ୍ଦ କରି ବାହାରନ୍ତୁ';

  @override
  String get wellSafetyInfo => 'ସୁରକ୍ଷା ସୂଚନା';

  @override
  String get wellBreathStopInfo =>
      'ଶ୍ୱାସକୁ ମୃଦୁ ରଖନ୍ତୁ ଏବଂ କେବେ ଅଟକାନ୍ତୁ ନାହିଁ। ମୁଣ୍ଡ ବୁଲାଇଲେ, ମୁଣ୍ଡ ହାଲୁକା ଲାଗିଲେ, ଶ୍ୱାସ କଷ୍ଟ ହେଲେ, ଆତଙ୍କ ଲାଗିଲେ କିମ୍ବା ଅଧିକ ଦୁଃଖ ଲାଗିଲେ, ବନ୍ଦ କରି ସାଧାରଣ ଭାବେ ଶ୍ୱାସ ନିଅନ୍ତୁ।';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return '“$inCue” ସମୟରେ ଗଣନା ଚାଲିବା ବେଳେ ଶ୍ୱାସ ନିଅନ୍ତୁ, ଏବଂ “$outCue” ସମୟରେ ଛାଡ଼ନ୍ତୁ। ଆରାମ ଲାଗିଲେ ନାକ ଦେଇ।';
  }

  @override
  String get wellBreathHow =>
      'ବଢ଼ିବା ବେଳେ ଶ୍ୱାସ ନିଅନ୍ତୁ, ଛୋଟ ହେବା ବେଳେ ଛାଡ଼ନ୍ତୁ। ଆରାମ ଲାଗିଲେ ନାକ ଦେଇ ଶ୍ୱାସ ନିଅନ୍ତୁ।';

  @override
  String get wellTranscript => 'ଟ୍ରାନ୍ସକ୍ରିପ୍ଟ';

  @override
  String get wellSleepTimer => 'ସ୍ଲିପ୍ ଟାଇମର୍';

  @override
  String get wellSleepTimerOff => 'ବନ୍ଦ · ଶେଷ ପର୍ଯ୍ୟନ୍ତ ଚଲାନ୍ତୁ';

  @override
  String wellPauseAfter(int minutes) {
    return '$minutes ମିନିଟ୍ ପରେ ବିରତି';
  }

  @override
  String get wellCloseSession => 'ସେସନ୍ ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get wellCaptionsOn => 'କ୍ୟାପସନ୍ ଚାଲୁ';

  @override
  String get wellCaptionsOff => 'କ୍ୟାପସନ୍ ବନ୍ଦ';

  @override
  String get wellClosePlayer => 'ପ୍ଲେୟାର୍ ବନ୍ଦ କରନ୍ତୁ';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'ସ୍ଲିପ୍ ଟାଇମର୍, $minutes ମିନିଟ୍',
      one: 'ସ୍ଲିପ୍ ଟାଇମର୍, 1 ମିନିଟ୍',
    );
    return '$_temp0';
  }

  @override
  String wellPoseOf(int current, int total) {
    return '$totalରୁ ଆସନ $current';
  }

  @override
  String wellStageOf(int current, int total) {
    return '$totalରୁ ପର୍ଯ୍ୟାୟ $current';
  }

  @override
  String wellSeated(String line) {
    return 'ବସି: $line';
  }

  @override
  String get wellBack10 => '10 ସେକେଣ୍ଡ ପଛକୁ';

  @override
  String get wellForward10 => '10 ସେକେଣ୍ଡ ଆଗକୁ';

  @override
  String get wellStandingVersion => 'ଠିଆ ହୋଇ କରିବା ସଂସ୍କରଣ';

  @override
  String get wellChairVersion => 'ଚେୟାର୍ ସଂସ୍କରଣ';

  @override
  String get wellNextPose => 'ପରବର୍ତ୍ତୀ ଆସନ';

  @override
  String get wellBackgroundSound => 'ପୃଷ୍ଠଭୂମି ଧ୍ୱନି';

  @override
  String get wellBackgroundSoundOn => 'ପୃଷ୍ଠଭୂମି ଧ୍ୱନି ଚାଲୁ';

  @override
  String get wellBackgroundSoundOff => 'ପୃଷ୍ଠଭୂମି ଧ୍ୱନି ବନ୍ଦ';

  @override
  String wellPlaybackSpeed(String speed) {
    return 'ପ୍ଲେବ୍ୟାକ୍ ଗତି $speed';
  }

  @override
  String get wellSafetyWhenStop => 'ସୁରକ୍ଷା: କେବେ ବନ୍ଦ କରିବେ';

  @override
  String get wellPainDizziness => 'ଯନ୍ତ୍ରଣା, ମୁଣ୍ଡ ବୁଲାଇବା କିମ୍ବା ଅସ୍ୱସ୍ତି?';

  @override
  String get wellStopAnyTime => 'ଯେକୌଣସି ସମୟରେ ବନ୍ଦ କରନ୍ତୁ';

  @override
  String get wellHideTranscript => 'ଟ୍ରାନ୍ସକ୍ରିପ୍ଟ ଲୁଚାନ୍ତୁ';

  @override
  String wellVideoSemantic(String title) {
    return '$title ଭିଡିଓ';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return '$title ଭିଡିଓ, ଚେୟାର୍ ସଂସ୍କରଣ';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time, $title। $line';
  }

  @override
  String get wellRestWell => 'ଭଲ ବିଶ୍ରାମ ନିଅନ୍ତୁ';

  @override
  String get wellNicelyDone => 'ବହୁତ ଭଲ କଲେ';

  @override
  String get wellAnyPracticeCounts => 'ଯେକୌଣସି ଅଭ୍ୟାସ ଗଣାଯାଏ।';

  @override
  String get wellEverythingToday => 'ଆଜି ପାଇଁ ସବୁ ଏତିକି।';

  @override
  String wellProgressToday(String done, String total) {
    return 'ଆଜି ପାଇଁ $totalରୁ $done ହେଲା।';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'ଶୂନ',
      '1': 'ଏକ',
      '2': 'ଦୁଇ',
      '3': 'ତିନି',
      '4': 'ଚାରି',
      '5': 'ପାଞ୍ଚ',
      '6': 'ଛଅ',
      '7': 'ସାତ',
      '8': 'ଆଠ',
      'other': '$n',
    });
    return '$_temp0';
  }

  @override
  String wellDoneBody(String title, int minutes, String progress) {
    return '$title · $minutes ମିନିଟ୍। $progress';
  }

  @override
  String wellDoneBodyQuiet(String title, int minutes, String progress) {
    return '$title · $minutes ମିନିଟ୍। $progress ଆଜି ରାତି ଆଉ କିଛି କରିବାକୁ ନାହିଁ।';
  }

  @override
  String get wellStoppingFine => 'ବନ୍ଦ କରିବା ସବୁବେଳେ ଠିକ୍';

  @override
  String wellPractisedFor(int minutes) {
    return 'ଆପଣ $minutes ମିନିଟ୍ ଅଭ୍ୟାସ କଲେ। ଆପଣ ଚାହିଁଲେ, ତାହା ମଧ୍ୟ ଗଣାଯାଏ।';
  }

  @override
  String get wellListeningIsPractice =>
      'ଆପଣଙ୍କୁ କ’ଣ ଦରକାର ତାହା ଶୁଣିବା ମଧ୍ୟ ଅଭ୍ୟାସର ଅଂଶ।';

  @override
  String get wellCountItToday => 'ଆଜି ପାଇଁ ଏହାକୁ ଗଣନ୍ତୁ';

  @override
  String get wellBackToToday => 'ଆଜିକୁ ଫେରନ୍ତୁ';

  @override
  String get wellTalkWithCompanion => 'ସାଥୀ ସହ ଏ ବିଷୟରେ କଥା ହୁଅନ୍ତୁ';

  @override
  String get wellFeedbackPrompt =>
      'ଆପଣଙ୍କ ଉତ୍ତର ଅନୁସାରେ ଆମେ ପରେ କ’ଣ ପରାମର୍ଶ ଦେବୁ ତାହା ସ୍ଥିର ହୁଏ।';

  @override
  String get wellFeedbackHelpfulReply =>
      'ଧନ୍ୟବାଦ। ଆମେ ଏହିପରି ଆହୁରି ପରାମର୍ଶ ଦେବୁ।';

  @override
  String get wellFeedbackNotHelpfulReply =>
      'କହିଥିବାରୁ ଧନ୍ୟବାଦ। ଆମେ ଏହା କମ୍ ପରାମର୍ଶ ଦେବୁ ଏବଂ କିଛି ଅଲଗା ଚେଷ୍ଟା କରିବୁ।';

  @override
  String get wellFeedbackUncomfortableReply =>
      'ଆମକୁ କହିଥିବାରୁ ଧନ୍ୟବାଦ। ଆମେ ଏହା ଆଉ ପରାମର୍ଶ ଦେବୁ ନାହିଁ। ଅସୁବିଧା ସତ୍ତ୍ୱେ ଜୋର୍ କରି ଜାରି ରଖିବାର ଆପଣଙ୍କୁ କେବେ ଦରକାର ନାହିଁ।';

  @override
  String get wellGentlerOption => 'ଏକ ଅଧିକ ମୃଦୁ ବିକଳ୍ପ';

  @override
  String get wellHowDidThatFeel => 'ତାହା କେମିତି ଲାଗିଲା?';

  @override
  String get wellFeedbackNotSaved =>
      'ଆପଣଙ୍କ ଉତ୍ତର ସେଭ୍ ହେଲା ନାହିଁ। ଟିକେ ପରେ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get wellWorseReply =>
      'ଏହା କଥାକୁ କଠିନ କରିଦେଲା ବୋଲି ଆମେ ଦୁଃଖିତ। ଆମେ ଏହା ଆଉ ପରାମର୍ଶ ଦେବୁ ନାହିଁ। ଯଦି ସେହି ଅନୁଭବ ରହିଯାଏ, କାହା ସହ କଥା ହେବା ସାହାଯ୍ୟ କରିପାରେ।';

  @override
  String get wellTalkItThrough => 'ଏ ବିଷୟରେ କଥା ହୁଅନ୍ତୁ';

  @override
  String get wellTalkItThroughSub => 'AI ସାଥୀ · ଚିକିତ୍ସକ ନୁହେଁ';

  @override
  String get wellFindProfessional => 'ଜଣେ ବିଶେଷଜ୍ଞ ଖୋଜନ୍ତୁ';

  @override
  String get wellFindProfessionalSub =>
      'ଏହି ସପ୍ତାହ ସମୟ ଥିବା କାଉନସେଲର୍ ଓ ମନୋବିଜ୍ଞାନୀ';

  @override
  String get wellNeedHelpNow => 'ଏବେ ହିଁ ସାହାଯ୍ୟ ଦରକାର?';

  @override
  String get wellNeedHelpNowSub => 'ମାଗଣା, ତୁରନ୍ତ ସହାୟତା, ଯେକୌଣସି ସମୟରେ';

  @override
  String get wellMettafyDisclaimer =>
      'Mettafy ସୁସ୍ଥତାକୁ ସହାୟତା କରେ। ଏହା ରୋଗ ନିର୍ଣ୍ଣୟ କିମ୍ବା ଚିକିତ୍ସା କରେ ନାହିଁ।';

  @override
  String get wellFeelNow => 'ଏବେ କେମିତି ଲାଗୁଛି?';

  @override
  String wellFeelBefore(String mood) {
    return 'ଆଗରୁ ଆପଣ କହିଥିଲେ: $mood।';
  }

  @override
  String wellFeelUp(String before, String after) {
    return '$beforeରୁ $after।';
  }

  @override
  String get wellFeelUpBody =>
      'ଆଜି କିଛି ମିନିଟ୍ ଏକ ପରିବର୍ତ୍ତନ ଆଣିଲା। ତାହା ଆପଣଙ୍କ ନିଜର।';

  @override
  String get wellFeelSame =>
      'ଆପଣ ସ୍ଥିର ରହିଲେ। ଅନୁଭବ ଯାହା ବି ହେଉ, ସମୟ ଦେବା ହିଁ ଗୁରୁତ୍ୱପୂର୍ଣ୍ଣ।';

  @override
  String get wellFeelLow =>
      'ସଚ୍ଚୋଟ ଭାବେ କହିଥିବାରୁ ଧନ୍ୟବାଦ। କିଛି ଦିନ ଭାରି ଲାଗେ, ଆଉ ସେ ଭାର ଆପଣଙ୍କୁ ଏକା ବହିବାକୁ ପଡ଼ିବ ନାହିଁ।';

  @override
  String get wellFeelThanks =>
      'ଧନ୍ୟବାଦ। ଏହା ଦ୍ୱାରା Mettafy ଜାଣିପାରେ ଆପଣଙ୍କ ପାଇଁ କ\'ଣ କାମ କରେ।';

  @override
  String get wellNewStar => 'ଆପଣଙ୍କ ଆକାଶରେ ଏକ ନୂଆ ତାରା';
}
