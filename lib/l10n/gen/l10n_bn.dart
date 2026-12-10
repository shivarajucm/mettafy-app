// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class L10nBn extends L10n {
  L10nBn([String locale = 'bn']) : super(locale);

  @override
  String get accountRestoreTitle => 'আপনার অ্যাকাউন্ট ফিরিয়ে আনবেন?';

  @override
  String get accountRestoreBody =>
      'এই অ্যাকাউন্টটি মুছে ফেলা হয়েছিল। এর সবকিছু নিরাপদে রাখা আছে এবং আপনি যেমন রেখে গিয়েছিলেন, এখনই তেমনভাবে ফিরে আসতে পারে।';

  @override
  String get accountRestoreAction => 'আমার অ্যাকাউন্ট ফিরিয়ে আনুন';

  @override
  String get accountRestoreNotNow => 'এখন নয়';

  @override
  String get accountRestoreDeclined =>
      'আপনার অ্যাকাউন্ট মুছে ফেলা অবস্থাতেই থাকবে। চিরতরে মুছে ফেলতে আমাদের সঙ্গে যোগাযোগ করুন।';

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
  String get assessScaleOftenNotAtAll => 'একেবারেই না';

  @override
  String get assessScaleOftenRarely => 'কদাচিৎ';

  @override
  String get assessScaleOftenSometimes => 'মাঝে মাঝে';

  @override
  String get assessScaleOftenOften => 'প্রায়ই';

  @override
  String get assessScaleOftenMostOfTheTime => 'বেশিরভাগ সময়';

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
      'মুডই বেশিরভাগ দিনের সুর ঠিক করে দেয়। ভালো আর কঠিন মুহূর্ত দুটো নিয়েই একসঙ্গে জিজ্ঞেস করলে, যেকোনো একটার চেয়ে বেশি ন্যায্য ছবি পাওয়া যায়।';

  @override
  String get assessWbWhySleep =>
      'ঘুম এনার্জি, মুড আর মনোযোগের উপর প্রভাব ফেলে। আপনার উত্তর থেকে আমরা ঠিকঠাক বিশ্রামের অ্যাক্টিভিটি সাজেস্ট করতে পারি।';

  @override
  String get assessWbWhyStress =>
      'যে স্ট্রেস থামে না, তা প্রায়ই ঘুম আর মুডে দেখা দেয়। এতে বোঝা যায় এটা জমে উঠছে কিনা।';

  @override
  String get assessWbWhyConnection =>
      'অন্যদের সঙ্গে কাছের সম্পর্ক অনুভব করা ভালো থাকার সবচেয়ে বড় সুরক্ষাগুলোর একটা।';

  @override
  String get assessInsWellbeingTitle => 'ভালো থাকার চেক';

  @override
  String get assessStemTwoWeeks => 'গত দুই সপ্তাহে';

  @override
  String get assessInsWellbeingSummary =>
      'রোজকার চারটে দিকের উপর একটা বিস্তৃত নজর: মুড, ঘুম, স্ট্রেস আর সম্পর্ক। কোন দিকগুলো ভালো চলছে আর কোনগুলোয় একটু নজর দেওয়া ভালো, তা দেখায়, প্রতিটির জন্য পরামর্শসহ।';

  @override
  String get assessInsWellbeingConcern => 'এক বা একাধিক দিক';

  @override
  String get assessInsWellbeingWhy =>
      'এই চেক রোজকার নানা দিক দেখে, যাতে আপনার প্ল্যান এই মুহূর্তে আপনার কাছে যা সবচেয়ে জরুরি তার উপর মন দিতে পারে।';

  @override
  String get assessWbQ1 => 'কতবার আপনি খুশি আর ফুরফুরে মেজাজে ছিলেন?';

  @override
  String get assessWbQ2 => 'কতবার আপনার মন খারাপ, নিস্তেজ বা ভারী লেগেছে?';

  @override
  String get assessWbQ3 => 'সাধারণত যা করতে ভালো লাগে, কতবার তা উপভোগ করেছেন?';

  @override
  String get assessWbQ4 => 'সামনের দিনগুলো নিয়ে কতবার আশাবাদী বোধ করেছেন?';

  @override
  String get assessWbQ5 =>
      'কতবার ঘুম থেকে উঠে বিশ্রাম পেয়েছেন বলে মনে হয়েছে?';

  @override
  String get assessWbQ6 => 'কতবার ঘুম আসতে বা ঘুম ধরে রাখতে অসুবিধা হয়েছে?';

  @override
  String get assessWbQ7 => 'দিনের বেলায় কতবার ঘুম ঘুম বা ক্লান্ত লেগেছে?';

  @override
  String get assessWbQ8 => 'কতবার মোটামুটি নিয়মিত সময়ে ঘুমোতে গেছেন?';

  @override
  String get assessWbQ9 => 'কতবার অস্থির লেগেছে বা মনকে থামাতে পারেননি?';

  @override
  String get assessWbQ10 =>
      'দিনটা আপনার কাছে যা চেয়েছে, কতবার মনে হয়েছে তা সামলাতে পারছেন?';

  @override
  String get assessWbQ11 => 'কতবার খিটখিটে লেগেছে বা সহজে রেগে গেছেন?';

  @override
  String get assessWbQ12 =>
      'কতবার এমন সময় পেয়েছেন, যা একান্তই আপনার নিজের মনে হয়েছে?';

  @override
  String get assessWbQ13 => 'আশেপাশের মানুষদের কতবার কাছের মনে হয়েছে?';

  @override
  String get assessWbQ14 => 'কতবার একা বা বাদ পড়ে গেছেন বলে মনে হয়েছে?';

  @override
  String get assessWbQ15 => 'দরকারের সময় কতবার কথা বলার মতো কাউকে পেয়েছেন?';

  @override
  String get assessWbQ16 =>
      'কতবার স্বাভাবিকের চেয়ে বেশি নিজের মধ্যে গুটিয়ে থাকতে ইচ্ছে করেছে?';

  @override
  String get assessInsPhq9Title => 'মুড চেক';

  @override
  String get assessInsPhq9Summary =>
      'মন খারাপ, ক্লান্তি আর আগ্রহ কমে যাওয়া কতবার আপনার পথে বাধা হয়েছে, তা দেখে। এটা আপনাকে একটা সীমা দেয়, ব্যাখ্যাসহ, আর এরপর কী করতে পারেন তার পরামর্শ।';

  @override
  String get assessInsPhq9Concern => 'মন খারাপ';

  @override
  String get assessInsPhq9Why =>
      'এই প্রশ্নগুলো বহুল ব্যবহৃত একটা মুড স্ক্রিনিংয়ের অংশ। একসঙ্গে এগুলো দেখায় মন খারাপ রোজকার জীবনে কতটা প্রভাব ফেলছে।';

  @override
  String get assessInsPhq9Topic1 => 'কাজকর্মে আগ্রহ বা আনন্দ';

  @override
  String get assessInsPhq9Topic2 => 'মন খারাপ বা আশাহীন লাগা';

  @override
  String get assessInsPhq9Topic3 => 'ঘুম: খুব কম বা খুব বেশি';

  @override
  String get assessInsPhq9Topic4 => 'ক্লান্তি বা এনার্জি কম থাকা';

  @override
  String get assessInsPhq9Topic5 => 'খিদে: খুব কম বা খুব বেশি';

  @override
  String get assessInsPhq9Topic6 => 'নিজের সম্পর্কে আপনার কেমন লাগছে';

  @override
  String get assessInsPhq9Topic7 => 'রোজকার কাজে মনোযোগ দেওয়া';

  @override
  String get assessInsPhq9Topic8 => 'ধীরে নড়াচড়া বা কথা বলা, বা অস্থির লাগা';

  @override
  String get assessInsPhq9Topic9 =>
      'না থাকলেই ভালো হত, বা নিজেকে আঘাত করার চিন্তা';

  @override
  String get assessInsGad7Title => 'উদ্বেগ চেক';

  @override
  String get assessInsGad7Summary =>
      'দুশ্চিন্তা, নার্ভাস লাগা আর অস্থিরতা কতবার আপনার পথে বাধা হয়েছে, তা দেখে। এটা আপনাকে একটা সীমা দেয়, ব্যাখ্যাসহ, আর এরপর কী করতে পারেন তার পরামর্শ।';

  @override
  String get assessInsGad7Concern => 'দুশ্চিন্তা আর নার্ভাস লাগা';

  @override
  String get assessInsGad7Why =>
      'এই প্রশ্নগুলো বহুল ব্যবহৃত একটা উদ্বেগ স্ক্রিনিংয়ের অংশ। এগুলো দেখায় দুশ্চিন্তা রোজকার জীবনে কতটা প্রভাব ফেলছে।';

  @override
  String get assessInsGad7Topic1 => 'নার্ভাস বা অস্থির লাগা';

  @override
  String get assessInsGad7Topic2 => 'দুশ্চিন্তা থামাতে বা নিয়ন্ত্রণ করতে পারা';

  @override
  String get assessInsGad7Topic3 => 'নানা বিষয় নিয়ে দুশ্চিন্তা';

  @override
  String get assessInsGad7Topic4 => 'রিল্যাক্স করতে অসুবিধা';

  @override
  String get assessInsGad7Topic5 => 'এতটা অস্থির লাগা যে স্থির হয়ে বসা কঠিন';

  @override
  String get assessInsGad7Topic6 => 'সহজে বিরক্ত বা খিটখিটে হয়ে যাওয়া';

  @override
  String get assessInsGad7Topic7 => 'মনে হওয়া যেন খুব খারাপ কিছু ঘটতে পারে';

  @override
  String get assessInsPss10Title => 'স্ট্রেস চেক';

  @override
  String get assessStemLastMonth => 'গত এক মাসে';

  @override
  String get assessInsPss10Summary =>
      'ইদানীং জীবন কতটা অনিশ্চিত, নিয়ন্ত্রণের বাইরে আর চাপে ভরা লেগেছে, তা দেখে। এটা অনুভূত স্ট্রেস মাপে, কোনো অসুখ নয়।';

  @override
  String get assessInsPss10Concern => 'স্ট্রেস';

  @override
  String get assessInsPss10Why =>
      'এই প্রশ্নগুলো মাপে জীবন আপনার কাছে কতটা চাপের লেগেছে, যা আসলে কতকিছু ঘটছে তার থেকে আলাদা।';

  @override
  String get assessInsPss10Topic1 => 'অপ্রত্যাশিত কিছুতে বিচলিত হওয়া';

  @override
  String get assessInsPss10Topic2 =>
      'গুরুত্বপূর্ণ বিষয় নিয়ন্ত্রণ করতে না পারার অনুভূতি';

  @override
  String get assessInsPss10Topic3 => 'নার্ভাস আর চাপে থাকা';

  @override
  String get assessInsPss10Topic4 =>
      'ব্যক্তিগত সমস্যা সামলাতে আত্মবিশ্বাসী লাগা';

  @override
  String get assessInsPss10Topic5 => 'মনে হওয়া যে সব কিছু আপনার মতো চলছে';

  @override
  String get assessInsPss10Topic6 => 'সব কিছু সামলাতে না পারার অনুভূতি';

  @override
  String get assessInsPss10Topic7 => 'বিরক্তি নিয়ন্ত্রণ করতে পারা';

  @override
  String get assessInsPss10Topic8 => 'সব কিছু নিজের নিয়ন্ত্রণে আছে মনে হওয়া';

  @override
  String get assessInsPss10Topic9 => 'নিয়ন্ত্রণের বাইরের বিষয়ে রেগে যাওয়া';

  @override
  String get assessInsPss10Topic10 => 'সমস্যা এত জমে যাওয়া যে সামলানো যায় না';

  @override
  String get assessInsIsiTitle => 'ঘুম চেক';

  @override
  String get assessInsIsiSummary =>
      'ঘুম আসা, ঘুম ধরে রাখা, ভোরে জেগে যাওয়া আর ঘুম আপনার দিনের উপর কেমন প্রভাব ফেলে, তা দেখে। এটা আপনাকে একটা সীমা দেয় আর ভালো রাতের জন্য পরামর্শ।';

  @override
  String get assessInsIsiConcern => 'ঘুমের সমস্যা';

  @override
  String get assessInsIsiWhy =>
      'এই প্রশ্নগুলো বহুল ব্যবহৃত একটা ঘুম স্ক্রিনিংয়ের অংশ। এগুলো দেখায় ঘুম আপনার দিনগুলোর উপর কতটা প্রভাব ফেলছে।';

  @override
  String get assessInsIsiTopic1 => 'ঘুম আসতে অসুবিধা';

  @override
  String get assessInsIsiTopic2 => 'ঘুম ধরে রাখতে অসুবিধা';

  @override
  String get assessInsIsiTopic3 => 'খুব তাড়াতাড়ি জেগে যাওয়া';

  @override
  String get assessInsIsiTopic4 => 'এখনকার ঘুম নিয়ে সন্তুষ্টি';

  @override
  String get assessInsIsiTopic5 => 'ঘুমের সমস্যা অন্যদের চোখে কতটা পড়ে';

  @override
  String get assessInsIsiTopic6 => 'ঘুম নিয়ে দুশ্চিন্তা বা কষ্ট';

  @override
  String get assessInsIsiTopic7 => 'ঘুম আপনার রোজকার কাজকর্মে কেমন প্রভাব ফেলে';

  @override
  String get assessInsBrsTitle => 'মানসিক দৃঢ়তা চেক';

  @override
  String get assessStemInGeneral => 'সাধারণভাবে নিজের কথা ভেবে';

  @override
  String get assessInsBrsSummary =>
      'কঠিন সময়ের পরে আপনি সাধারণত কীভাবে আবার ঘুরে দাঁড়ান, তা দেখে। এটা এমন একটা শক্তির কথা বলে যা গড়ে তোলা যায়, কোনো দুর্বলতা নয়।';

  @override
  String get assessInsBrsConcern => 'কঠিন সময়ের পরে ঘুরে দাঁড়ানো';

  @override
  String get assessInsBrsWhy =>
      'ধাক্কা খেয়ে আপনি সাধারণত কীভাবে সামলে ওঠেন তা জানলে, যা ইতিমধ্যে কাজ করছে তার উপর ভিত্তি করে আমরা অনুশীলন সাজেস্ট করতে পারি।';

  @override
  String get assessInsBrsTopic1 => 'কঠিন সময়ের পরে তাড়াতাড়ি ঘুরে দাঁড়ানো';

  @override
  String get assessInsBrsTopic2 => 'চাপের ঘটনা পার হতে কষ্ট হওয়া';

  @override
  String get assessInsBrsTopic3 => 'চাপের ঘটনা থেকে সামলে ওঠা';

  @override
  String get assessInsBrsTopic4 =>
      'খারাপ কিছু ঘটলে আবার আগের অবস্থায় ফিরতে অসুবিধা';

  @override
  String get assessInsBrsTopic5 => 'কঠিন সময় পেরিয়ে আসা';

  @override
  String get assessInsBrsTopic6 => 'ধাক্কা সামলে উঠতে অনেক সময় লাগা';

  @override
  String get assessInsUcla3Title => 'একাকীত্ব চেক';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary =>
      'অন্যদের সঙ্গে কাছের সম্পর্ক অনুভব করা নিয়ে তিনটে ছোট প্রশ্ন। একাকীত্ব খুব সাধারণ, আর এটা বদলাতে পারে।';

  @override
  String get assessInsUcla3Concern => 'বিচ্ছিন্ন লাগা';

  @override
  String get assessInsUcla3Why =>
      'বিচ্ছিন্ন লাগা ঘুম, মুড আর স্ট্রেসের উপর প্রভাব ফেলে। এতে নজর দেওয়া দরকার কিনা বুঝতে তিনটে প্রশ্নই যথেষ্ট।';

  @override
  String get assessInsUcla3Topic1 => 'সঙ্গীর অভাব';

  @override
  String get assessInsUcla3Topic2 => 'বাদ পড়ে যাওয়ার অনুভূতি';

  @override
  String get assessInsUcla3Topic3 => 'অন্যদের থেকে বিচ্ছিন্ন লাগা';

  @override
  String get assessInsWho5Title => 'ভালো থাকার সূচক';

  @override
  String get assessInsWho5ShortTitle => 'ভালো থাকার সূচক';

  @override
  String get assessInsWho5Summary =>
      'ইতিবাচক ভালো থাকা নিয়ে পাঁচটা ছোট প্রশ্ন: মুড, শান্তি, এনার্জি, বিশ্রাম আর আগ্রহ। উত্তর যত বেশি, ভালো থাকা তত ভালো।';

  @override
  String get assessInsWho5Concern => 'ভালো না থাকা';

  @override
  String get assessInsWho5Why =>
      'এটা ইতিবাচক ভালো থাকার একটা ছোট, বহুল ব্যবহৃত মাপকাঠি।';

  @override
  String get assessInsWho5Topic1 => 'খুশি আর ফুরফুরে মেজাজে থাকা';

  @override
  String get assessInsWho5Topic2 => 'শান্ত আর নিশ্চিন্ত লাগা';

  @override
  String get assessInsWho5Topic3 => 'সক্রিয় আর প্রাণবন্ত লাগা';

  @override
  String get assessInsWho5Topic4 => 'সতেজ আর বিশ্রাম নিয়ে ঘুম থেকে ওঠা';

  @override
  String get assessInsWho5Topic5 => 'রোজকার জীবন আগ্রহের জিনিসে ভরা';

  @override
  String get assessInsAsrsTitle => 'মনোযোগ চেক';

  @override
  String get assessInsAsrsSummary => 'রোজকার জীবনে মনোযোগ আর অস্থিরতা দেখে।';

  @override
  String get assessInsAsrsConcern => 'মনোযোগ';

  @override
  String get assessInsPcptsd5Title => 'কষ্টকর অভিজ্ঞতা সংক্রান্ত চেক';

  @override
  String get assessInsPcptsd5Summary =>
      'অতীতের কোনো কঠিন অভিজ্ঞতা এখনও আপনার উপর কেমন প্রভাব ফেলছে, তা দেখে।';

  @override
  String get assessInsPcptsd5Concern => 'একটা কঠিন অভিজ্ঞতা';

  @override
  String get assessInsMdqTitle => 'মুডের ওঠানামা চেক';

  @override
  String get assessInsMdqSummary =>
      'অস্বাভাবিক বেশি এনার্জি বা মুডের সময়গুলো দেখে।';

  @override
  String get assessInsMdqConcern => 'মুডের ওঠানামা';

  @override
  String get assessAreaWellbeing => 'ভালো থাকা';

  @override
  String get assessAreaMood => 'মুড';

  @override
  String get assessAreaAnxiety => 'উদ্বেগ';

  @override
  String get assessAreaStress => 'স্ট্রেস';

  @override
  String get assessAreaSleep => 'ঘুম';

  @override
  String get assessAreaResilience => 'মানসিক দৃঢ়তা';

  @override
  String get assessAreaLoneliness => 'একাকীত্ব';

  @override
  String get assessAreaFocused => 'নির্দিষ্ট';

  @override
  String get assessDomainMood => 'মুড';

  @override
  String get assessDomainSleep => 'ঘুম';

  @override
  String get assessDomainStress => 'স্ট্রেস';

  @override
  String get assessDomainConnection => 'সম্পর্ক';

  @override
  String get assessTimeframeTwoWeeks => 'গত দুই সপ্তাহ';

  @override
  String get assessTimeframeMonth => 'গত এক মাস';

  @override
  String get assessTimeframeSixMonths => 'গত ছয় মাস';

  @override
  String get assessTimeframeGeneral => 'সাধারণভাবে';

  @override
  String get assessTimeframeEver => 'কখনো';

  @override
  String get assessBandTypical => 'সাধারণ';

  @override
  String get assessBandSomewhatElevated => 'কিছুটা বেশি';

  @override
  String get assessBandElevated => 'বেশি';

  @override
  String get assessBandTypicalLower => 'সাধারণ';

  @override
  String get assessBandSomewhatElevatedLower => 'কিছুটা বেশি';

  @override
  String get assessBandElevatedLower => 'বেশি';

  @override
  String assessBandSentence(String band) {
    return 'আপনার ফল সীমার $band অংশে আছে';
  }

  @override
  String get assessWhenTwoWeeks => 'গত দুই সপ্তাহ';

  @override
  String get assessWhenMonth => 'গত এক মাস';

  @override
  String get assessWhenGeneral => 'সাধারণভাবে আপনি কেমন আছেন';

  @override
  String assessNotDiagnosisNote(String when) {
    return 'এটা স্ক্রিনিংয়ের ফল, রোগনির্ণয় নয়। এটা $when নিয়ে আপনার উত্তরের প্রতিফলন, আর এটা বদলাতে পারে।';
  }

  @override
  String get assessStepTalkTitle => 'কথা বলে দেখুন';

  @override
  String get assessStepTalkDetail => 'আপনার AI সঙ্গীর সঙ্গে, এখনই';

  @override
  String get assessStepProTitle => 'একজন বিশেষজ্ঞের সঙ্গে কথা বলার কথা ভাবুন';

  @override
  String get assessStepProDetail => 'এই সপ্তাহে কার সময় আছে দেখুন';

  @override
  String get assessStepRemindTitle => 'দুই সপ্তাহ পরে আবার চেক করুন';

  @override
  String get assessStepRemindDetail => 'আমরা চুপচাপ একবার মনে করিয়ে দেব';

  @override
  String get assessStepGentlerTitle => 'এই সপ্তাহে আরও হালকা রুটিন';

  @override
  String get assessStepGentlerDetail =>
      'ছোট সেশন, কম এনার্জির দিনের জন্য বাছাই করা';

  @override
  String get assessStepRoutineTitle => 'আপনার রুটিন চালিয়ে যান';

  @override
  String get assessStepRoutineReady => 'আজকের জন্য আপনার প্ল্যান তৈরি';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return 'আজ: $totalটির মধ্যে $doneটি হয়েছে';
  }

  @override
  String get assessIncompleteHeadline => 'এই চেক এখনও শেষ হয়নি';

  @override
  String assessIncompleteBody(int answered, int total) {
    return 'আপনি $totalটি প্রশ্নের মধ্যে $answeredটির উত্তর দিয়েছেন। আংশিক উত্তর থেকে আমরা ফল দেখাই না, কারণ তা ভুল ধারণা দিতে পারে।';
  }

  @override
  String get assessIncompleteNextLabel => 'আপনার বিকল্প';

  @override
  String assessResumeFromQuestion(int number) {
    return 'প্রশ্ন $number থেকে আবার শুরু করুন';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'প্রায় $count মিনিট বাকি',
      one: 'প্রায় এক মিনিট বাকি',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => 'নতুন করে শুরু করুন';

  @override
  String get assessStartAgainFresh => 'প্রথম প্রশ্ন থেকে শুরু করুন';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আপনার সেভ করা $countটি উত্তর মুছে যাবে',
      one: 'আপনার সেভ করা একটা উত্তর মুছে যাবে',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline => 'আপনার উত্তর সাধারণ সীমার মধ্যে আছে';

  @override
  String get assessTypicalBody =>
      'যাঁরা এই চেক করেন তাঁদের বেশিরভাগের তুলনায়, আপনার উত্তর এই মুহূর্তে কোনো নির্দিষ্ট উদ্বেগের দিকে ইঙ্গিত করছে না। পরিস্থিতি বদলালে, যেকোনো সময় আবার করতে পারেন।';

  @override
  String get assessNextKeepGoing => 'চালিয়ে যান';

  @override
  String get assessMildHeadline => 'আপনার উত্তর কিছুটা বেশি সীমার মধ্যে আছে';

  @override
  String assessMildBody(String concern, String when) {
    return 'কিছু উত্তর বলছে, $when মাঝে মাঝে $concern আপনার পথে বাধা হয়েছে। এর দিকে নজর রাখা ভালো, আর ছোট ছোট বদল প্রায়ই সাহায্য করে। কেন এমন হচ্ছে, স্ক্রিনিং তা বলতে পারে না।';
  }

  @override
  String get assessNextWhatYouCanDo => 'এরপর আপনি কী করতে পারেন';

  @override
  String get assessElevatedHeadline => 'আপনার উত্তর বেশি সীমার মধ্যে আছে';

  @override
  String assessElevatedBody(String concern, String when) {
    return 'বেশ কিছু উত্তর বলছে, $when $concern আপনার পথে বাধা হয়েছে। এতে মন দেওয়া দরকার, আর এমনটা খুবই সাধারণ। কেন এমন হচ্ছে, স্ক্রিনিং তা বলতে পারে না।';
  }

  @override
  String get assessReviewHeadline =>
      'একজন বিশেষজ্ঞের পরামর্শ নেওয়ার সুপারিশ করা হচ্ছে';

  @override
  String get assessReviewBody =>
      'আপনার কিছু উত্তর বলছে, শিগগিরই একজন যোগ্য বিশেষজ্ঞের সঙ্গে কথা বললে সুবিধা হবে। এটা রোগনির্ণয় নয়। এটা সাহায্য করার প্রশিক্ষণ পাওয়া কারও সঙ্গে ঠিকমতো কথা বলার একটা ইঙ্গিত।';

  @override
  String get assessNextMeantime => 'ততক্ষণ';

  @override
  String get assessStepBreathingResetTitle => 'তিন মিনিটের শ্বাসের রিসেট';

  @override
  String get assessStepBreathingResetDetail => 'এই মুহূর্তের জন্য';

  @override
  String get assessStepSleepTitle => 'ঘুমের সহায়তা';

  @override
  String get assessStepSleepDetail => 'বিশ্রামের অডিও আর হালকা ঘুমের রুটিন';

  @override
  String get assessStepStressTitle => 'স্ট্রেসের জন্য শ্বাস';

  @override
  String get assessStepStressDetail => 'মন থামাতে সাহায্য করে এমন ছোট অনুশীলন';

  @override
  String get assessStepTakeMoodCheck => 'মুড চেক করুন';

  @override
  String get assessStepTakeSleepCheck => 'ঘুম চেক করুন';

  @override
  String get assessStepTakeStressCheck => 'স্ট্রেস চেক করুন';

  @override
  String get assessStepTakeLonelinessCheck => 'একাকীত্ব চেক করুন';

  @override
  String assessStepTakeCheckWhy(String area) {
    return 'সাজেস্ট করা হয়েছে কারণ $area আলাদা করে চোখে পড়েছে';
  }

  @override
  String get assessAreasReviewBody =>
      'একসঙ্গে বেশ কয়েকটা দিক চোখে পড়ছে। একজন যোগ্য বিশেষজ্ঞ এটা বুঝতে আপনাকে সাহায্য করতে পারেন। এটা রোগনির্ণয় নয়। এটা সাহায্য করার প্রশিক্ষণ পাওয়া কারও সঙ্গে ঠিকমতো কথা বলার একটা ইঙ্গিত।';

  @override
  String get assessAreasTypicalBody =>
      'মুড, ঘুম, স্ট্রেস আর সম্পর্ক, সব দিকেই আপনার উত্তর এই মুহূর্তে কোনো নির্দিষ্ট উদ্বেগের দিকে ইঙ্গিত করছে না। পরিস্থিতি বদলালে, যেকোনো সময় আবার করতে পারেন।';

  @override
  String get assessAreasOneHeadline => 'বেশিরভাগ দিক সাধারণ সীমার মধ্যে আছে';

  @override
  String assessAreasOneBody(String area) {
    return 'শুধু $area-এর দিকে একটু নজর দেওয়া ভালো। কেন এমন হচ্ছে স্ক্রিনিং তা বলতে পারে না, আর এ ধরনের বিষয় প্রায়ই বদলায়।';
  }

  @override
  String get assessAreasSomeHeadline =>
      'কয়েকটা দিকে একটু নজর দেওয়া যেতে পারে';

  @override
  String assessAreasSomeBody(String areas) {
    return '$areas চোখে পড়ছে। এটা খুব সাধারণ, আর একটায় ছোট বদল আনলে প্রায়ই বাকিগুলোতেও সুবিধা হয়। কেন এমন হচ্ছে, স্ক্রিনিং তা বলতে পারে না।';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first আর $last';
  }

  @override
  String get assessListSeparator => ', ';

  @override
  String get assessBadgeCompleted => 'সম্পূর্ণ';

  @override
  String get assessBadgeIncomplete => 'অসম্পূর্ণ';

  @override
  String get assessBadgeReview => 'পরামর্শের সুপারিশ';

  @override
  String get assessErrorOffline =>
      'আপনি অফলাইনে আছেন, বা সার্ভারে পৌঁছানো যাচ্ছে না।';

  @override
  String get assessErrorNoSession => 'এই চেক আর চলছে না।';

  @override
  String get assessToday => 'আজ';

  @override
  String get assessYesterday => 'গতকাল';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন আগে',
      one: '1 দিন আগে',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সপ্তাহ আগে',
      one: '1 সপ্তাহ আগে',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count মাস আগে',
      one: '1 মাস আগে',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি প্রশ্ন',
      one: '1টি প্রশ্ন',
    );
    return '$_temp0 · $minutes মিনিট';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি প্রশ্ন',
      one: '1টি প্রশ্ন',
    );
    return '$_temp0 · প্রায় $minutes মিনিট';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি প্রশ্ন',
      one: '1টি প্রশ্ন',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => 'চলছে';

  @override
  String get assessStatusNotStarted => 'শুরু হয়নি';

  @override
  String get assessNotDiagnosisShort => 'স্ক্রিনিংয়ের ফল, রোগনির্ণয় নয়।';

  @override
  String get assessOfflineTitle => 'আপনি অফলাইনে আছেন';

  @override
  String get assessOfflineBody =>
      'আপনার উত্তর এই ডিভাইসে সেভ করা আছে, অনলাইনে ফিরলে সিঙ্ক হয়ে যাবে।';

  @override
  String get assessRetry => 'আবার চেষ্টা';

  @override
  String assessAnsweredOf(int done, int total) {
    return '$totalটির মধ্যে $doneটির উত্তর দেওয়া হয়েছে';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return '$totalটির মধ্যে $doneটির উত্তর দেওয়া হয়েছে · আপনার উত্তর 7 দিন সেভ থাকবে';
  }

  @override
  String get assessResume => 'আবার শুরু';

  @override
  String assessResumeCheck(String check) {
    return '$check আবার শুরু করুন';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return 'সাজেস্ট করা: $check। $reason';
  }

  @override
  String get assessSuggestedNext => 'এরপর যা সাজেস্ট করা হচ্ছে';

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
      'মনোযোগ, কষ্টকর অভিজ্ঞতা সংক্রান্ত আর অন্যান্য নির্দিষ্ট স্ক্রিনিং একজন বিশেষজ্ঞের সঙ্গে প্রথম কথোপকথনের পরে খোলে।';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area: বলার মতো যথেষ্ট উত্তর নেই';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area: $band';
  }

  @override
  String get assessDomainNotEnough => 'যথেষ্ট উত্তর নেই';

  @override
  String get assessScreeningResultEyebrow => 'স্ক্রিনিংয়ের ফল';

  @override
  String get assessReviewCardTitle => 'শিগগিরই একজন বিশেষজ্ঞের সঙ্গে কথা বলুন';

  @override
  String get assessReviewCardBody =>
      'বুক করার সময় এই ফল শেয়ার করতে পারেন, তাহলে আর গোড়া থেকে বোঝাতে হবে না।';

  @override
  String get assessFindProfessional => 'বিশেষজ্ঞ খুঁজুন';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return 'এই মুহূর্তে নিরাপদ বোধ না করলে, স্থানীয় জরুরি পরিষেবা (112) বা $crisisLine-এ যোগাযোগ করুন।';
  }

  @override
  String get assessGetHelpNow => 'এখনই সাহায্য নিন';

  @override
  String get assessRemindToast => 'দুই সপ্তাহ পরে আমরা একবার মনে করিয়ে দেব';

  @override
  String get assessStartAgainTitle => 'নতুন করে শুরু করবেন?';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আপনার সেভ করা $countটি উত্তর মুছে যাবে। এটা আর ফেরানো যাবে না।',
      one: 'আপনার সেভ করা একটা উত্তর মুছে যাবে। এটা আর ফেরানো যাবে না।',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => 'আমার উত্তর রেখে দিন';

  @override
  String assessSharedWith(String name) {
    return '$name-এর সঙ্গে শেয়ার করা হয়েছে';
  }

  @override
  String get assessSharedBody =>
      'উনি এই ফল, এর তারিখ আর ভার্সন দেখতে পান। আপনার আসল উত্তরগুলো নয়।';

  @override
  String get assessStop => 'বন্ধ করুন';

  @override
  String get assessStopSharing => 'শেয়ার বন্ধ করুন';

  @override
  String get assessSharingStopped => 'শেয়ার করা বন্ধ হয়েছে';

  @override
  String get assessHowWorkedOut => 'এটা কীভাবে হিসেব করা হয়';

  @override
  String get assessHowWorkedOutBody =>
      'প্রতিটি উত্তরের একটা নির্দিষ্ট মান আছে। পরীক্ষিত স্কোরিং নিয়ম মেনে আমরা সেগুলো যোগ করি, কখনো AI দিয়ে নয়, আর মোটটা তিনটে সীমার একটায় রাখি। একই উত্তরে সবসময় একই ফল আসে।';

  @override
  String get assessHowCheck => 'চেক';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check ($code)';
  }

  @override
  String get assessHowInstrumentVersion => 'প্রশ্নাবলির ভার্সন';

  @override
  String get assessHowScoringVersion => 'স্কোরিংয়ের ভার্সন';

  @override
  String get assessHowWordingVersion => 'শব্দচয়নের ভার্সন';

  @override
  String get assessHowYourTotal => 'আপনার মোট';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score (সম্ভাব্য $min থেকে $max)';
  }

  @override
  String get assessHowYourScore => 'আপনার স্কোর';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return 'গড় $score (সম্ভাব্য $min থেকে $max)';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent% (মোট $score, $max-এর মধ্যে)';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return '$maxটির মধ্যে $scoreটি স্ক্রিনিং প্রশ্ন মিলেছে';
  }

  @override
  String get assessHowSource => 'উৎস';

  @override
  String get assessHowSkipped => 'বাদ দেওয়া';

  @override
  String get assessHowCompleted => 'সম্পূর্ণ হয়েছে';

  @override
  String get assessHowWorkedOutNote =>
      'শুধু মোট সংখ্যা দিয়ে কখনো রোগনির্ণয় বা চিকিৎসার সিদ্ধান্ত নেওয়া হয় না। সেটা শুধু একজন যোগ্য বিশেষজ্ঞই পারেন, ঠিকমতো কথা বলে।';

  @override
  String get assessShareTitle => 'শেয়ার বা ডাউনলোড';

  @override
  String assessShareWith(String name) {
    return '$name-এর সঙ্গে শেয়ার করুন';
  }

  @override
  String get assessYourProfessional => 'আপনার বিশেষজ্ঞ';

  @override
  String get assessShareBeforeConsultation => 'আপনার পরবর্তী কনসালটেশনের আগে';

  @override
  String assessShareAgreeSemantic(String name) {
    return 'আমি এই ফল, এর তারিখ আর ভার্সন $name-এর সঙ্গে শেয়ার করতে সম্মতি দিচ্ছি';
  }

  @override
  String assessShareAgree(String name) {
    return 'আমি এই ফল, এর তারিখ আর ভার্সন $name-এর সঙ্গে শেয়ার করতে সম্মতি দিচ্ছি। আমি যেকোনো সময় শেয়ার করা বন্ধ করতে পারি।';
  }

  @override
  String get assessShareResult => 'ফল শেয়ার করুন';

  @override
  String assessShareAlready(String name) {
    return 'এই ফল $name-এর সঙ্গে শেয়ার করা আছে।';
  }

  @override
  String get assessDownloadSummary => 'সারাংশ ডাউনলোড করুন (PDF)';

  @override
  String get assessSummarySaved => 'সারাংশ আপনার ডাউনলোডে সেভ হয়েছে';

  @override
  String get assessShareNote =>
      'আপনার আসল উত্তর কখনো শেয়ার করা হয় না। সারাংশে থাকে চেক, তারিখ, ভার্সন আর সীমা, স্ক্রিনিংয়ের নোটসহ।';

  @override
  String get assessWhyTitle => 'আমরা কেন এটা জিজ্ঞেস করি';

  @override
  String assessWhyTopic(String topic) {
    return 'এই প্রশ্নটা $topic নিয়ে।';
  }

  @override
  String get assessWhyPrivacy =>
      'আপনি শেয়ার না করলে আপনার উত্তর শুধু আপনার কাছেই থাকে। যেকোনো সময় থামতে পারেন।';

  @override
  String get assessGotIt => 'বুঝেছি';

  @override
  String get assessLockedTitle => 'এটা এখনও আপনার জন্য খোলা নয়';

  @override
  String get assessLockedBody =>
      'একজন বিশেষজ্ঞের সঙ্গে প্রথম কথোপকথনের পরে নির্দিষ্ট স্ক্রিনিংগুলো খোলে, যাতে কেউ আপনার সঙ্গে ফলাফলটা দেখে নিতে পারেন।';

  @override
  String get assessBackToAssessments => 'মূল্যায়নে ফিরুন';

  @override
  String get assessNotFoundTitle => 'এই চেক খুঁজে পাওয়া যায়নি';

  @override
  String get assessNotFoundBody =>
      'হয়তো এর নাম বদলেছে বা এটা বন্ধ করা হয়েছে। আপনার সেভ করা উত্তর আর ফলাফল নিরাপদ আছে।';

  @override
  String get assessFirstResult => 'এই চেকে আপনার প্রথম ফল।';

  @override
  String assessLastTime(String date, String band) {
    return 'গতবার, $date: $band।';
  }

  @override
  String get assessHistoryLink => 'ইতিহাস';

  @override
  String get assessConsentScreening =>
      'আমি বুঝেছি এটা স্ক্রিনিং, রোগনির্ণয় নয়';

  @override
  String get assessConsentRequired => 'চালিয়ে যেতে দরকার';

  @override
  String get assessConsentProcess => 'আমার ফল দেখাতে আমার উত্তর প্রসেস করুন';

  @override
  String assessConsentShare(String name) {
    return '$name-এর সঙ্গে এই ফল শেয়ার করুন';
  }

  @override
  String get assessConsentShareDetail =>
      'ঐচ্ছিক · আপনার পরবর্তী কনসালটেশনের আগে';

  @override
  String get assessScreeningEyebrow => 'স্ক্রিনিং';

  @override
  String assessAboutMinutes(int minutes) {
    return 'প্রায় $minutes মিনিট';
  }

  @override
  String get assessSkipAnyQuestion => 'যেকোনো প্রশ্ন বাদ দিতে পারেন';

  @override
  String get assessBoundaryNote =>
      'স্ক্রিনিংয়ের ফল রোগনির্ণয় নয়। শুধু একজন যোগ্য বিশেষজ্ঞই রোগনির্ণয় করতে বা চিকিৎসার পরামর্শ দিতে পারেন।';

  @override
  String get assessExpectPrivate =>
      'শুধু আপনার জন্য। আপনি কোনো ফল শেয়ার না করলে কেউ আপনার উত্তর দেখতে পায় না।';

  @override
  String get assessExpectPause =>
      'যেকোনো সময় থামুন। উত্তর 7 দিন সেভ থাকে, যেকোনো ডিভাইসে।';

  @override
  String get assessExpectOnScreen =>
      'আপনার ফল স্ক্রিনে দেখা যায়, কখনো নোটিফিকেশনে নয়।';

  @override
  String get assessBeforeYouStart => 'শুরু করার আগে';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title। $detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return 'প্রশ্নগুলো $code থেকে নেওয়া, লাইসেন্স নিয়ে ব্যবহার করা আর আমাদের ক্লিনিক্যাল টিমের রিভিউ করা।';
  }

  @override
  String get assessSourceOwn =>
      'প্রশ্নগুলো Mettafy-র ক্লিনিক্যাল টিম সহজ ভাষায় লিখেছে।';

  @override
  String get assessStartCheck => 'চেক শুরু করুন';

  @override
  String get assessTickToContinue => 'চালিয়ে যেতে প্রথম দুটো বাক্সে টিক দিন।';

  @override
  String get assessHistoryNote =>
      'ফলাফল শুধু একই চেকে আপনার নিজের আগের ফলের সঙ্গে তুলনা করা হয়। যেকোনোটা মুছে ফেলতে পারেন।';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · ভার্সন $version';
  }

  @override
  String get assessDeleteTitle => 'এই ফল মুছবেন?';

  @override
  String assessDeleteBody(String check, String date) {
    return '$date-এর আপনার $check আপনার ইতিহাস থেকে আর আপনি যা শেয়ার করেছেন সেখান থেকে সরিয়ে দেওয়া হবে। এটা আর ফেরানো যাবে না।';
  }

  @override
  String get assessKeepIt => 'রেখে দিন';

  @override
  String get assessDelete => 'মুছুন';

  @override
  String get assessResultDeleted => 'ফল মুছে ফেলা হয়েছে';

  @override
  String get assessFilterAll => 'সব';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge। মুছতে চেপে ধরে রাখুন।';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return '$date-এর $check মুছুন';
  }

  @override
  String get assessNoResultsTitle => 'এখনও কোনো ফলাফল নেই';

  @override
  String get assessNoResultsBody =>
      'আপনার প্রথম চেকের পরে ফলাফল এখানে দেখা যাবে, যাতে সময়ের সঙ্গে কী বদলাচ্ছে তা দেখতে পারেন।';

  @override
  String get assessTakeWellbeingCheck => 'ভালো থাকার চেক করুন';

  @override
  String assessNoResultYetBody(String check) {
    return 'আপনার প্রথম $check-এর পরে আপনার ফল এখানে দেখা যাবে, যাতে সময়ের সঙ্গে কী বদলাচ্ছে তা দেখতে পারেন।';
  }

  @override
  String assessTakeCheck(String check) {
    return '$check করুন';
  }

  @override
  String get assessNewerInProgress => 'একটা নতুন চেক চলছে';

  @override
  String assessQuestionOf(int number, int total) {
    return 'প্রশ্ন $number / $total';
  }

  @override
  String get assessPause => 'থামুন';

  @override
  String assessQuestionAbout(String topic) {
    return 'বিষয়: $topic';
  }

  @override
  String get assessAnswerGroup => 'উত্তর';

  @override
  String get assessSkipQuestion => 'এই প্রশ্ন বাদ দিন';

  @override
  String get assessWhyAsked => 'আমাকে এটা কেন জিজ্ঞেস করা হচ্ছে?';

  @override
  String get assessPreviousQuestion => 'আগের প্রশ্ন';

  @override
  String get assessPauseTitle => 'এখানে থামবেন?';

  @override
  String get assessPauseNothingSaved =>
      'এখনও কিছু সেভ হয়নি। যখন খুশি শুরু করতে পারেন।';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'আপনার $countটি উত্তর 7 দিন সেভ থাকবে। যেকোনো ডিভাইসে প্রশ্ন $question থেকে আবার শুরু করতে পারেন।',
      one:
          'আপনার একটা উত্তর 7 দিন সেভ থাকবে। যেকোনো ডিভাইসে প্রশ্ন $question থেকে আবার শুরু করতে পারেন।',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => 'চালিয়ে যান';

  @override
  String get assessLeave => 'বেরিয়ে যান';

  @override
  String get assessSaveAndExit => 'সেভ করে বেরোন';

  @override
  String get assessDiscardAnswers => 'আমার উত্তর বাতিল করুন';

  @override
  String get assessExpiredTitle => 'গোপনীয়তা রক্ষায় সাইন আউট করা হয়েছে';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'আপনি কিছুক্ষণ দূরে ছিলেন। আপনার $countটি উত্তর সেভ করা আছে, আর আপনি সরাসরি প্রশ্ন $question-এ ফিরে আসবেন।',
      one:
          'আপনি কিছুক্ষণ দূরে ছিলেন। আপনার একটা উত্তর সেভ করা আছে, আর আপনি সরাসরি প্রশ্ন $question-এ ফিরে আসবেন।',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => 'আবার লগ ইন করুন';

  @override
  String get assessNotNow => 'এখন না';

  @override
  String get assessSafetyTitle => 'আমাদের জানানোর জন্য ধন্যবাদ';

  @override
  String get assessSafetyBody =>
      'আপনার একটা উত্তর বলছে, আপনার মনে না থাকার, বা নিজেকে আঘাত করার চিন্তা এসেছে। এটা অনেক ভারী একটা বোঝা, আর এটা আপনাকে একা বইতে হবে না। কারও সঙ্গে কথা বললে সাহায্য হতে পারে, এখনই।';

  @override
  String get assessSafetyTalkNow => 'এখনই কারও সঙ্গে কথা বলুন';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return 'বিনামূল্যে আর গোপনীয় · $crisisLine';
  }

  @override
  String get assessSafetyBookPro => 'একজন বিশেষজ্ঞ বুক করুন';

  @override
  String get assessSafetyDanger =>
      'আপনি যদি এই মুহূর্তে বিপদে থাকেন, স্থানীয় জরুরি পরিষেবায় (112) যোগাযোগ করুন।';

  @override
  String get assessSafetyPrivacy =>
      'আপনার উত্তর এই চেকের সঙ্গেই থাকে, যাতে আপনার ফল ঠিক পরের পদক্ষেপ সাজেস্ট করতে পারে। আপনি না চাইলে এটা শেয়ার করা হয় না।';

  @override
  String get assessSafetyGetSupport => 'এখনই সহায়তা নিন';

  @override
  String get assessSafetyContinue => 'চেক চালিয়ে যান';

  @override
  String get assessProcessingLabel => 'আপনার ফল হিসেব করা হচ্ছে';

  @override
  String get assessProcessingOfflineTitle => 'আপনার উত্তর সেভ করা আছে';

  @override
  String get assessProcessingTitle => 'আপনার উত্তর দেখা হচ্ছে';

  @override
  String get assessProcessingOfflineBody =>
      'আপনি অফলাইনে আছেন। অনলাইনে ফিরলেই আমরা আপনার ফল হিসেব করব। এটা এখানেই দেখা যাবে, কখনো নোটিফিকেশনে নয়।';

  @override
  String get assessProcessingBody =>
      'কয়েক সেকেন্ড। আপনার ফল এখানেই দেখা যাবে, কখনো নোটিফিকেশনে নয়।';

  @override
  String get assessTryAgain => 'আবার চেষ্টা করুন';

  @override
  String get assessShowResult => 'ফল দেখান';

  @override
  String get assessPreviewTitle => 'মূল্যায়নের অবস্থাগুলো প্রিভিউ';

  @override
  String get assessPreviewTypical => 'ফল · সাধারণ সীমা';

  @override
  String get assessPreviewMild => 'ফল · কিছুটা বেশি';

  @override
  String get assessPreviewElevated => 'ফল · বেশি';

  @override
  String get assessPreviewIncomplete => 'ফল · অসম্পূর্ণ';

  @override
  String get assessPreviewReview => 'ফল · বিশেষজ্ঞের পরামর্শ';

  @override
  String get assessPreviewSafety => 'প্রশ্ন · নিরাপত্তা প্রতিক্রিয়া';

  @override
  String get assessPreviewSafetyDetail => 'সহায়ক মধ্যবর্তী স্ক্রিন';

  @override
  String get assessPreviewExpired => 'প্রশ্ন · সেশনের মেয়াদ শেষ';

  @override
  String get assessPreviewProcessing => 'প্রসেস হচ্ছে';

  @override
  String get assessPreviewLocked => 'নির্দিষ্ট স্ক্রিনিং · লক করা';

  @override
  String get assessPreviewLockedDetail => 'অনুমতি নেই';

  @override
  String get assessCentreIntro =>
      'ছোট স্ক্রিনিং, যা দেখায় আজ আপনি কোথায় আছেন। এগুলো কখনো রোগনির্ণয় নয়।';

  @override
  String get assessByArea => 'দিক অনুযায়ী';

  @override
  String get assessTitle => 'মূল্যায়ন';

  @override
  String get assessHistoryTitle => 'মূল্যায়নের ইতিহাস';

  @override
  String assessSavedToast(int question) {
    return 'সেভ হয়েছে। যেকোনো সময় প্রশ্ন $question থেকে আবার শুরু করুন।';
  }

  @override
  String get assessLeaveTitle => 'সেভ না করেই বেরোবেন?';

  @override
  String get assessLeaveBody =>
      'এই চেকে আপনার উত্তরগুলো মুছে যাবে। এটা আর ফেরানো যাবে না।';

  @override
  String get assessDiscardAndLeave => 'বাতিল করে বেরিয়ে যান';

  @override
  String assessSignedInToast(int question) {
    return 'সাইন ইন হয়েছে। আপনি আবার প্রশ্ন $question-এ ফিরে এসেছেন।';
  }

  @override
  String get assessSeeMyResult => 'আমার ফল দেখুন';

  @override
  String get assessNext => 'পরের';

  @override
  String get assessByAreaHeader => 'দিক অনুযায়ী';

  @override
  String get assessAssessments => 'মূল্যায়ন';

  @override
  String get assessLatestResults => 'সাম্প্রতিক ফলাফল';

  @override
  String get assessSeeAll => 'সব দেখুন';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge';
  }

  @override
  String get assessBoundaryTitle => 'স্ক্রিনিং, রোগনির্ণয় নয়';

  @override
  String get assessBoundaryScoring =>
      'ফলাফল হিসেব করা হয় নির্দিষ্ট, পরীক্ষিত স্কোরিং নিয়মে, কখনো AI দিয়ে নয়, আর তুলনা করা হয় শুধু আপনার নিজের আগের ফলের সঙ্গে।';

  @override
  String get assessFocusedScreenings => 'নির্দিষ্ট স্ক্রিনিং';

  @override
  String get assessAfterFirstConversation => 'প্রথম কথোপকথনের পরে';

  @override
  String get assessTakeItAgain => 'আবার করুন';

  @override
  String get assessHistoryVersionsNote =>
      'স্ক্রিনিংয়ের ফল, রোগনির্ণয় নয়। ভার্সন দেখায় কোন অনুমোদিত শব্দচয়ন আর স্কোরিং ব্যবহার করা হয়েছে।';

  @override
  String get assessResultCrumb => 'ফল';

  @override
  String assessResultEyebrow(String date) {
    return 'স্ক্রিনিংয়ের ফল · $date';
  }

  @override
  String get assessResultFooter =>
      'Mettafy ভালো থাকায় সাহায্য করে। এটা রোগনির্ণয় করে না।';

  @override
  String get assessMeansTitle => 'এর মানে কী';

  @override
  String get assessMeans1 =>
      'যাঁরা এই চেক করেন তাঁদের বেশিরভাগের তুলনায় আপনার উত্তর কোথায় আছে।';

  @override
  String assessMeans2(String when) {
    return '$when কেমন কেটেছে।';
  }

  @override
  String get assessMeans3 => 'কী সাহায্য করতে পারে, তা বেছে নেওয়ার একটা শুরু।';

  @override
  String get assessNotMeansTitle => 'এর মানে কী নয়';

  @override
  String get assessNotMeans1 =>
      'এটা রোগনির্ণয় নয়। শুধু একজন যোগ্য বিশেষজ্ঞই রোগনির্ণয় করতে পারেন।';

  @override
  String get assessNotMeans2 => 'আপনার কেন এমন লাগছে, এটা তা বলতে পারে না।';

  @override
  String get assessNotMeans3 =>
      'এটা স্থায়ী নয়। ফলাফল প্রায়ই বদলায়, আর আপনি আবার করতে পারেন।';

  @override
  String get assessShareCardBody =>
      'যাতে গোড়া থেকে বোঝাতে না হয়। শুধু আপনার সম্মতি নিয়ে, আর যেকোনো সময় বন্ধ করতে পারেন।';

  @override
  String assessChangeBetter(String date) {
    return '$date-এর তুলনায় ভালো: পরিবর্তনটি গুরুত্বপূর্ণ হওয়ার মতো বড়।';
  }

  @override
  String assessChangeWorse(String date) {
    return '$date-এর তুলনায় কঠিন: পরিবর্তনটি গুরুত্বপূর্ণ হওয়ার মতো বড়।';
  }

  @override
  String assessChangeSame(String date) {
    return '$date-এর মতোই। ছোটখাটো ওঠানামা স্বাভাবিক।';
  }

  @override
  String assessRecheckOn(String date) {
    return 'আবার যাচাই করার ভালো সময়: $date।';
  }

  @override
  String get assessSuggestStart =>
      'প্রস্তাবিত, কারণ কোথা থেকে শুরু করবেন তা দেখার এটাই দ্রুততম উপায়।';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return 'প্রস্তাবিত, কারণ $date-এর ওয়েলবিইং যাচাইয়ে $area আলাদা করে চোখে পড়েছে।';
  }

  @override
  String assessSuggestRecheck(String date) {
    return 'প্রস্তাবিত, কারণ $date-এর যাচাইয়ের পর পরিস্থিতি কেমন বদলেছে তা দেখার সময় হয়েছে।';
  }

  @override
  String get assessInsDailyLifeTopic =>
      'এই সমস্যাগুলো কাজ, ঘরের জীবন বা অন্যদের সঙ্গে মানিয়ে চলা কতটা কঠিন করেছে';

  @override
  String get assessHowDailyLife => 'দৈনন্দিন জীবনে প্রভাব';

  @override
  String get assessTrendTitle => 'সময়ের সঙ্গে আপনার ফলাফল';

  @override
  String get assessTrendHigherBetter => 'বেশি হলে ভালো।';

  @override
  String get assessTrendHigherHarder => 'বেশি মানে সময়টা কঠিন গেছে।';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return '$from থেকে $to পর্যন্ত $countটি ফলাফল। সর্বশেষ: $value।';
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
  String get billPayOnWeb => 'আপাতত ওয়েবে পেমেন্ট করুন।';

  @override
  String get billCheckoutLoadFailed =>
      'Razorpay-এর চেকআউট লোড হয়নি। আপনার কানেকশন দেখে আবার চেষ্টা করুন।';

  @override
  String get billCrisisAlwaysFree => 'সংকটে সাহায্য সবসময় বিনামূল্যে।';

  @override
  String get billFewerThan20 => '20-এর কম';

  @override
  String get billDemoPaymentLabel => 'ডেমো পেমেন্ট — কোনো টাকা কাটা হবে না';

  @override
  String billDemoBody(String amount) {
    return 'পেমেন্ট ডেমো মোডে আছে, তাই কোনো টাকা কাটা হবে না। $amount-এর এই পেমেন্ট কীভাবে শেষ হবে, বেছে নিন।';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return 'পেমেন্ট ডেমো মোডে আছে, তাই কোনো টাকা কাটা হবে না। $description-এর জন্য $amount-এর এই পেমেন্ট কীভাবে শেষ হবে, বেছে নিন।';
  }

  @override
  String get billDemoSucceeds => 'পেমেন্ট সফল হয়';

  @override
  String get billDemoPending => 'পেমেন্ট এখনও নিশ্চিত হচ্ছে';

  @override
  String get billDemoFails => 'পেমেন্ট ব্যর্থ হয়';

  @override
  String get billWelcomePro => 'Mettafy Pro-তে স্বাগত। ধন্যবাদ।';

  @override
  String get billPendingTitle => 'পেমেন্ট নিশ্চিত হচ্ছে';

  @override
  String get billPendingBody =>
      'এতে এক মিনিট পর্যন্ত লাগতে পারে। পেমেন্ট নিশ্চিত হলেই আপনার প্ল্যান শুরু হবে। যদি আপনার অ্যাকাউন্ট থেকে টাকা কেটে যায় আর এক ঘণ্টার মধ্যে কিছু না বদলায়, টাকা নিজে থেকেই ফেরত চলে যাবে।';

  @override
  String get billLater => 'পরে';

  @override
  String get billCheckAgain => 'আবার দেখুন';

  @override
  String get billPaymentFailed => 'পেমেন্ট হয়নি। আপনার কোনো টাকা কাটা হয়নি।';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle => 'দীর্ঘমেয়াদি ইনসাইট পাবেন Mettafy Pro-তে';

  @override
  String get billUpgradeBody =>
      '3 মাসের ভিউ আর ত্রৈমাসিক রিপোর্ট পাবেন Mettafy Pro-তে। সপ্তাহ আর মাসের ভিউ বিনামূল্যেই থাকছে।';

  @override
  String get billUpgradeBack => 'গত মাস দেখান';

  @override
  String get billSeeMettafyPro => 'Mettafy Pro দেখুন';

  @override
  String billSaveWithPro(String amount) {
    return 'Pro-তে $amount বাঁচান';
  }

  @override
  String billPlanCardPro(int pct) {
    return 'প্রতিটি কনসালটেশনে $pct% ছাড়';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return 'প্রতিটি কনসালটেশনে $pct% ছাড় · $date পর্যন্ত পেমেন্ট করা আছে';
  }

  @override
  String get billGetMettafyPro => 'Mettafy Pro নিন';

  @override
  String billPlanCardFree(int pct) {
    return 'কনসালটেশনে $pct% ছাড় আর 3 মাসের ইনসাইট';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return 'কনসালটেশনে $pct% ছাড় আর 3 মাসের ইনসাইট · $price/মাস থেকে';
  }

  @override
  String billConsultNote(int pct) {
    return 'Pro সদস্যরা প্রতিটি কনসালটেশনে $pct% বাঁচান।';
  }

  @override
  String get billSeePro => 'Pro দেখুন';

  @override
  String billSavingsNote(String amount) {
    return 'Pro থাকলে এ বছর আপনার কনসালটেশনে $amount বাঁচত।';
  }

  @override
  String get billOfferOptedOut =>
      'আর অফার দেখানো হবে না। Pro সবসময় সেটিংস → সাবস্ক্রিপশন-এ পাবেন।';

  @override
  String billOfferTitle(int pct) {
    return 'প্রতিটি কনসালটেশনে $pct% বাঁচান';
  }

  @override
  String billOfferBody(int pct) {
    return 'Mettafy Pro প্রতিটি বুকিংয়ে $pct% ছাড় দেয় আর 3 মাসের ইনসাইট খুলে দেয়। আপনার বিশেষজ্ঞ তবুও তাঁর পুরো ফি পান।';
  }

  @override
  String get billMonthly => 'মাসিক';

  @override
  String get billAnnual => 'বার্ষিক';

  @override
  String billPriceMonth(String price) {
    return 'মাসে $price';
  }

  @override
  String billPriceYear(String price) {
    return 'বছরে $price';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return 'বছরে $price · $monthly/মাস';
  }

  @override
  String billSavePercent(int pct) {
    return '$pct% বাঁচান';
  }

  @override
  String get billGetPro => 'Pro নিন';

  @override
  String get billNotNow => 'এখন না';

  @override
  String get billDontShowOffers => 'অফার দেখাবেন না';

  @override
  String get billCrisisFreeAnyPlan =>
      'যেকোনো প্ল্যানে সংকটে সাহায্য সবসময় বিনামূল্যে।';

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
  String get capQuestionToday => 'আজকের দিনটা আপনার কেমন গেল?';

  @override
  String get capQuestionLookingForward =>
      'এমন একটা জিনিস বলুন, যার জন্য আপনি অপেক্ষা করে আছেন।';

  @override
  String get capVoiceCheckInTitle => 'ভয়েস চেক-ইন';

  @override
  String get capVideoConfirmTitle => 'ভিডিওও রেকর্ড করবেন?';

  @override
  String get capVideoConfirmBody =>
      'ভিডিও শুধু এই সেশনের জন্য ব্যবহার করা হয়, আর আবেগ বোঝার জন্য কখনো বিশ্লেষণ করা হয় না। প্রসেস হয়ে গেলেই এটা মুছে ফেলা হয়, যদি না আপনি রেকর্ডিং রেখে দেওয়া বেছে নেন। আপনি যেকোনো সময় ক্যামেরা বন্ধ করতে পারেন।';

  @override
  String get capVideoConfirmTurnOn => 'ভিডিও চালু করুন';

  @override
  String get capNotNow => 'এখন না';

  @override
  String get capMicrophone => 'মাইক্রোফোন';

  @override
  String get capMicrophoneHint => 'কয়েকটা কথা বলুন';

  @override
  String get capMicGood => 'আপনাকে শোনা যাচ্ছে';

  @override
  String get capMicCheck => 'খুব আস্তে';

  @override
  String get capCamera => 'ক্যামেরা';

  @override
  String get capCameraHint => 'এই চেক-ইনে ঐচ্ছিক';

  @override
  String get capCameraGood => 'কাজ করছে';

  @override
  String get capCameraCheck => 'পাওয়া যায়নি';

  @override
  String get capQualityChecks => 'মান যাচাই';

  @override
  String get capCheckAgain => 'আবার দেখুন';

  @override
  String get capQualityNote =>
      'শান্ত ঘর আর স্থির আলো সাহায্য করে। এই যাচাইয়ের সময় কিছুই রেকর্ড হয় না, আর এর কোনোটাই আপনাকে এগোতে আটকাবে না।';

  @override
  String get capStartWithVoice => 'ভয়েস দিয়ে শুরু করুন';

  @override
  String get capUseVideo => 'ভিডিওও ব্যবহার করুন';

  @override
  String get capStepDeviceCheck => 'ডিভাইস যাচাই';

  @override
  String get capDeviceCheckTitle =>
      'চলুন আপনার মাইক্রোফোন আর ক্যামেরা দেখে নিই';

  @override
  String get capDiscardTitle => 'থামিয়ে বাতিল করবেন?';

  @override
  String get capDiscardBody =>
      'এই চেক-ইনের কিছুই রাখা হবে না। যখন খুশি আবার চেষ্টা করতে পারেন, বা প্রশ্নাবলি ব্যবহার করতে পারেন।';

  @override
  String get capDiscardConfirm => 'থামিয়ে বাতিল করুন';

  @override
  String get capKeepRecording => 'রেকর্ডিং চালিয়ে যান';

  @override
  String get capRecordingDiscarded => 'রেকর্ডিং বাতিল হয়েছে';

  @override
  String get capNoiseHint =>
      'একটু আওয়াজ হচ্ছে। চালিয়ে যান, বা কোনো শান্ত জায়গায় যান।';

  @override
  String get capFramingHint =>
      'একটু মাঝখানে সরে আসুন, যাতে আপনার মুখ আউটলাইনের ভিতরে থাকে।';

  @override
  String get capCameraOff => 'ক্যামেরা বন্ধ করে ভয়েস দিয়ে চালিয়ে যান';

  @override
  String get capStartAgain => 'আবার শুরু করুন';

  @override
  String get capFinishRecording => 'রেকর্ডিং শেষ করুন';

  @override
  String get capFinishQuestion => 'এই প্রশ্ন শেষ করুন';

  @override
  String get capResumeRecording => 'রেকর্ডিং আবার শুরু করুন';

  @override
  String get capPauseRecording => 'রেকর্ডিং থামান';

  @override
  String capQuestionOf(int index, int total) {
    return 'প্রশ্ন $index / $total';
  }

  @override
  String get capRecordingTime => 'রেকর্ডিংয়ের সময়';

  @override
  String get capCameraPreviewCaption =>
      'ক্যামেরা প্রিভিউ। আপনার মুখ আউটলাইনের ভিতরে রাখুন';

  @override
  String get capTalkHint => 'মোটামুটি এক মিনিট কথা বলুন। কোনো উত্তরই ভুল নয়।';

  @override
  String get capProcessing => 'প্রসেস হচ্ছে';

  @override
  String get capListeningBack => 'শুনে দেখা হচ্ছে';

  @override
  String get capProcessingKeep =>
      'প্রায় 20 সেকেন্ড। আপনি রেকর্ডিং রেখে দেওয়া বেছেছেন, তাই এটা 7 দিন থাকবে।';

  @override
  String get capProcessingDelete =>
      'প্রায় 20 সেকেন্ড। এটা শেষ হওয়ার সঙ্গে সঙ্গেই আপনার রেকর্ডিং মুছে ফেলা হবে।';

  @override
  String get capSaveFailed => 'এই চেক-ইন সেভ করা যায়নি';

  @override
  String get capSimulatedNote =>
      'এই ভার্সনে রেকর্ডিং শুধু অনুকরণ করা হয়: এখনও কোনো আওয়াজ বা ভিডিও আপনার ডিভাইসের বাইরে যায় না।';

  @override
  String get capBackToAssessments => 'মূল্যায়নে ফিরুন';

  @override
  String get capBadgeOptional => 'ঐচ্ছিক';

  @override
  String get capBadgeExperimental => 'পরীক্ষামূলক';

  @override
  String get capExplainLooksAtLead => 'এটা কী দেখে।';

  @override
  String get capExplainLooksAtBody =>
      'আপনার গলার গতি, থামা আর এনার্জি, শুধু আপনার নিজের আগের রেকর্ডিংয়ের সঙ্গে তুলনা করে।';

  @override
  String get capExplainNeverLead => 'এটা কখনো যা করে না।';

  @override
  String get capExplainNeverBody =>
      'এটা আপনার মুখ দেখে আবেগ বোঝার চেষ্টা করে না, আর কখনো কোনো কিছুর সম্ভাবনা বা রোগনির্ণয় দেয় না।';

  @override
  String get capExplainRecordingLead => 'রেকর্ডিংয়ের কী হয়।';

  @override
  String get capExplainRecordingBody =>
      'প্রসেস হয়ে গেলেই এটা মুছে ফেলা হয়, যদি না আপনি রেখে দেওয়া বেছে নেন।';

  @override
  String get capConsentVoice => 'এই চেক-ইনের জন্য আমার ভয়েস রেকর্ড করুন';

  @override
  String get capConsentVoiceHint => 'চালিয়ে যেতে দরকার';

  @override
  String get capConsentVideo => 'ভিডিওও রেকর্ড করুন';

  @override
  String get capConsentVideoHint =>
      'ঐচ্ছিক। শুধু সেশনের জন্য ব্যবহার হয়, আবেগ বোঝার জন্য কখনো বিশ্লেষণ হয় না।';

  @override
  String get capConsentKeep => 'পরে রেকর্ডিং রেখে দিন';

  @override
  String get capConsentKeepOn =>
      'চালু: 7 দিন রাখা হবে, তারপর মুছে ফেলা হবে। যেকোনো সময় আগেই মুছতে পারেন।';

  @override
  String get capConsentKeepOff => 'বন্ধ: প্রসেস হলেই মুছে ফেলা হবে';

  @override
  String capConsentShare(String name) {
    return '$name-এর সঙ্গে সারাংশ শেয়ার করুন';
  }

  @override
  String get capConsentShareGeneric =>
      'আপনার বিশেষজ্ঞের সঙ্গে সারাংশ শেয়ার করুন';

  @override
  String get capConsentShareOn => 'চালু: উনি সারাংশ দেখবেন, রেকর্ডিং কখনো নয়';

  @override
  String get capConsentShareOff => 'বন্ধ: শুধু আপনিই দেখতে পাবেন';

  @override
  String capNotSaved(String error) {
    return 'সেভ হয়নি: $error';
  }

  @override
  String get capPrivacyNote =>
      'রেকর্ডিং এনক্রিপ্ট করা থাকে, কখনো বিজ্ঞাপনের জন্য ব্যবহার হয় না, আর আপনি চালু না করলে কখনো কোনো বিশেষজ্ঞের সঙ্গে শেয়ার হয় না।';

  @override
  String capStepTitle(int step, int total, String label) {
    return 'ধাপ $step / $total · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return 'ধাপ $step / $total';
  }

  @override
  String get capChecking => 'দেখা হচ্ছে…';

  @override
  String get capCameraPreview => 'ক্যামেরা প্রিভিউ';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title: $status';
  }

  @override
  String get capLight => 'আলো';

  @override
  String get capLightGood => 'মুখে স্থির আলো আছে';

  @override
  String get capLightFix => 'একটু অন্ধকার। পারলে জানালা বা আলোর দিকে মুখ করুন।';

  @override
  String get capNoise => 'চারপাশের আওয়াজ';

  @override
  String get capNoiseGood => 'যথেষ্ট শান্ত';

  @override
  String get capNoiseFix =>
      'কিছুটা আওয়াজ আছে। শান্ত জায়গা হলে ভালো, তবে চালিয়ে যেতে পারেন।';

  @override
  String get capFraming => 'ফ্রেমিং';

  @override
  String get capFramingGood => 'মুখ আউটলাইনের ভিতরে';

  @override
  String get capFramingFix => 'একটু মাঝখানে সরে আসুন।';

  @override
  String capRecordingClock(String time) {
    return 'রেকর্ড হচ্ছে · $time';
  }

  @override
  String capPausedClock(String time) {
    return 'থামানো · $time';
  }

  @override
  String get capDismiss => 'সরান';

  @override
  String get capLoadFailed => 'এই চেক-ইন লোড করা যায়নি';

  @override
  String get capCheckConnection => 'আপনার কানেকশন দেখে আবার চেষ্টা করুন।';

  @override
  String get capEmptyTitle => 'এখনও কোনো চেক-ইন নেই';

  @override
  String get capEmptyBody =>
      'ভয়েস চেক-ইন ঐচ্ছিক। একটা করলে, তার সারাংশ এখানে দেখা যাবে।';

  @override
  String get capEmptyAction => 'চেক-ইন শুরু করুন';

  @override
  String get capNoticedEyebrow => 'আমরা যা খেয়াল করেছি';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label: $value। $explain';
  }

  @override
  String get capMeaningEyebrow => 'এর মানে কী হতে পারে';

  @override
  String get capCertaintyEyebrow => 'এটা কতটা নিশ্চিত';

  @override
  String get capLimitsTitle => 'এই চেক-ইনের সীমাবদ্ধতা';

  @override
  String get capLimitExperimental =>
      'পরীক্ষামূলক, আর ক্লিনিক্যাল টুল হিসেবে যাচাই করা নয়।';

  @override
  String get capLimitAffectedBy =>
      'চারপাশের আওয়াজ, সর্দি-কাশি আর আপনি কোন ভাষায় কথা বলছেন, তার উপর নির্ভর করে বদলাতে পারে।';

  @override
  String get capLimitNoScore =>
      'কখনো স্কোর বা সম্ভাবনা হিসেবে দেখানো হয় না, আর কখনো একা এর ভিত্তিতে কোনো ফলাফলের ইঙ্গিত দেওয়া হয় না।';

  @override
  String get capNotADiagnosis =>
      'এটা রোগনির্ণয় নয়। শুধু একজন যোগ্য বিশেষজ্ঞই রোগনির্ণয় করতে বা চিকিৎসার পরামর্শ দিতে পারেন।';

  @override
  String get capTalkSemantics => 'আপনার AI সঙ্গীর সঙ্গে কথা বলে দেখুন';

  @override
  String get capAiCompanion => 'AI সঙ্গী';

  @override
  String get capTalkTitle => 'কথা বলে দেখুন';

  @override
  String get capTalkSubtitle => 'আপনার AI সঙ্গীর সঙ্গে';

  @override
  String capRetentionNote(String note) {
    return '$note আপনি না মোছা পর্যন্ত এই সারাংশ থাকবে।';
  }

  @override
  String get capKeptTitle => 'রেকর্ডিং 7 দিনের জন্য রাখা হয়েছে';

  @override
  String get capKeptBodyAfter7Days =>
      'আপনি এটা রেখে দেওয়া বেছেছেন। 7 দিন পরে এটা নিজে থেকেই মুছে যাবে।';

  @override
  String capKeptBodyOn(String date) {
    return 'আপনি এটা রেখে দেওয়া বেছেছেন। $date-এ এটা নিজে থেকেই মুছে যাবে।';
  }

  @override
  String get capDeleteNow => 'এখনই মুছুন';

  @override
  String get capDeleteRecordingTitle => 'রেকর্ডিং মুছবেন?';

  @override
  String get capDeleteRecordingBody =>
      'সারাংশ থাকবে। অডিও আর যেকোনো ভিডিও সঙ্গে সঙ্গে মুছে ফেলা হবে।';

  @override
  String get capDeleteRecordingConfirm => 'রেকর্ডিং মুছুন';

  @override
  String get capRecordingDeleted => 'রেকর্ডিং মুছে ফেলা হয়েছে';

  @override
  String get capStopSharing => 'শেয়ার বন্ধ করুন';

  @override
  String get capShareWithPro => 'একজন বিশেষজ্ঞের সঙ্গে শেয়ার করুন';

  @override
  String get capSharingStopped => 'শেয়ার করা বন্ধ হয়েছে';

  @override
  String get capSummaryShared =>
      'আপনার বিশেষজ্ঞের সঙ্গে সারাংশ শেয়ার করা হয়েছে। রেকর্ডিং কখনো শেয়ার করা হয় না।';

  @override
  String get capDeleteCheckIn => 'এই চেক-ইন মুছুন';

  @override
  String get capDelete => 'মুছুন';

  @override
  String get capDeleteCheckInTitle => 'এই চেক-ইন মুছবেন?';

  @override
  String get capDeleteCheckInBody =>
      'সারাংশ আপনার অ্যাকাউন্ট থেকে সঙ্গে সঙ্গে, আর আমাদের ব্যাকআপ থেকে 30 দিনের মধ্যে মুছে ফেলা হবে। এটা আর ফেরানো যাবে না।';

  @override
  String get capDeletePermanently => 'চিরতরে মুছুন';

  @override
  String get capKeepIt => 'রেখে দিন';

  @override
  String get capDeletedTitle => 'চেক-ইন মুছে ফেলা হয়েছে';

  @override
  String get capDeletedBody =>
      'সারাংশ আপনার অ্যাকাউন্ট থেকে মুছে গেছে, আর 30 দিনের মধ্যে আমাদের ব্যাকআপ থেকেও মুছে যাবে। আর কিছু বদলায়নি: আপনার রুটিন আর ফলাফল আগের মতোই আছে।';

  @override
  String get capContinue => 'চালিয়ে যান';

  @override
  String get capUseQuestionnaire => 'বরং প্রশ্নাবলি ব্যবহার করুন';

  @override
  String get capIntroTitle => 'ভয়েস আর ভিডিও চেক-ইন';

  @override
  String get capIntroBody =>
      'উত্তরে ট্যাপ করার বদলে এক মিনিট কথা বলুন। অনেকের কাছে নিজের অবস্থা মুখে বলাটা সহজ লাগে।';

  @override
  String get capStepConsent => 'সম্মতি';

  @override
  String get capVoiceNeeded =>
      'এই চেক-ইনের জন্য ভয়েস রেকর্ডিং দরকার। প্রশ্নাবলিও একই রকম কাজ করে।';

  @override
  String get capAgreeContinue => 'সম্মতি দিয়ে চালিয়ে যান';

  @override
  String get capConsentTitle => 'কী রেকর্ড হবে, তা আপনিই ঠিক করবেন';

  @override
  String get capConsentBody =>
      'শুধু প্রথমটা দরকার। পরে সেটিংসে গিয়ে যেকোনোটা বদলাতে পারেন।';

  @override
  String get capHowItWorks => 'এটা কীভাবে কাজ করে';

  @override
  String get capHowStep1 => 'কী রেকর্ড হবে, তাতে সম্মতি দিন';

  @override
  String get capHowStep2 => 'মাইক্রোফোন আর ক্যামেরার দ্রুত যাচাই';

  @override
  String get capHowStep3 =>
      'দুটো প্রশ্নের উত্তর মুখে বলুন, প্রতিটা মোটামুটি এক মিনিট';

  @override
  String get capHowStep4 =>
      'ছোট একটা সারাংশ পড়ুন, তারপর রেখে দিন বা মুছে ফেলুন';

  @override
  String get capAssessmentsLink => 'মূল্যায়ন';

  @override
  String get capWhatNext => 'এরপর কী';

  @override
  String get careNoTimesSoon => 'শিগগির কোনো সময় নেই';

  @override
  String get careScopeCardPsychiatrist =>
      'মূল্যায়ন, রোগনির্ণয় আর ওষুধ লিখতে পারেন।';

  @override
  String get careScopeCardClinical =>
      'মূল্যায়ন আর সাইকোথেরাপি। ওষুধ লেখেন না।';

  @override
  String get careScopeCardCounsellingPsych =>
      'জীবনের চাপ আর সম্পর্ক নিয়ে কথা বলে থেরাপি। ওষুধ লেখেন না।';

  @override
  String get careScopeCardCounsellor =>
      'সহায়ক কাউন্সেলিং। রোগনির্ণয় করেন না বা ওষুধ লেখেন না।';

  @override
  String get careExplainerPsychiatrist =>
      'একজন ডাক্তার, যিনি মূল্যায়ন, রোগনির্ণয় আর ওষুধ লিখতে পারেন, আর থেরাপিও দিতে পারেন।';

  @override
  String get careExplainerClinical =>
      'একজন সাইকোলজিস্ট, যিনি মূল্যায়ন আর CBT-র মতো পরিকল্পিত সাইকোলজিক্যাল থেরাপি দেওয়ার প্রশিক্ষণ পেয়েছেন। ওষুধ লেখেন না।';

  @override
  String get careExplainerCounsellingPsych =>
      'একজন সাইকোলজিস্ট, যিনি জীবনের চাপ, সম্পর্ক, শোক আর জীবনের পরিবর্তন নিয়ে কথা বলে থেরাপি দেন। ওষুধ লেখেন না, আর ক্লিনিক্যাল মূল্যায়নের জন্য অন্যত্র পাঠান।';

  @override
  String get careExplainerCounsellor =>
      'কথা বলার জন্য একটা শান্ত, ব্যবহারিক জায়গা দেন। চিকিৎসক নন: রোগনির্ণয় করেন না বা ওষুধ লেখেন না, আর ক্লিনিক্যাল মূল্যায়ন দরকার হলে অন্যত্র পাঠান।';

  @override
  String get careCanDoPsychiatrist =>
      'মূল্যায়ন, রোগনির্ণয় আর ওষুধ লিখতে পারেন। থেরাপিও দিতে পারেন।';

  @override
  String get careCanDoClinical =>
      'মূল্যায়ন আর পরিকল্পিত সাইকোলজিক্যাল থেরাপি দিতে পারেন।';

  @override
  String get careCanDoCounsellingPsych =>
      'জীবনের চাপ, সম্পর্ক আর শোক নিয়ে কথা বলে থেরাপি।';

  @override
  String get careCanDoCounsellor =>
      'শোনেন, পাশে থাকেন আর বিষয়গুলো ভেবে দেখতে সাহায্য করেন।';

  @override
  String get careCannotDoPsychiatrist =>
      'সাধারণত থেরাপিস্টের চেয়ে কম আর ছোট ফলো-আপ দেন।';

  @override
  String get careCannotDoClinical => 'ওষুধ লেখেন না।';

  @override
  String get careCannotDoCounsellingPsych =>
      'ওষুধ লেখেন না। ক্লিনিক্যাল মূল্যায়নের জন্য অন্যত্র পাঠান।';

  @override
  String get careCannotDoCounsellor =>
      'চিকিৎসক নন। রোগনির্ণয় করেন না বা ওষুধ লেখেন না।';

  @override
  String get careGoodWhenPsychiatrist =>
      'ঘুম, মুড বা দুশ্চিন্তা রোজকার জীবনে প্রভাব ফেলছে, বা আপনি ওষুধ নিয়ে কথা বলতে চান।';

  @override
  String get careGoodWhenClinical =>
      'আপনি কয়েকটা সেশন ধরে প্যাটার্ন বুঝতে আর নতুন দক্ষতা শিখতে চান।';

  @override
  String get careGoodWhenCounsellingPsych =>
      'জীবনে কিছু ভারী লাগছে, আর আপনি কথা বলার জন্য একটা গোছানো জায়গা চান।';

  @override
  String get careGoodWhenCounsellor =>
      'আপনি নিজেকে সামলে নেওয়ার সময় কেউ আপনার কথা শুনুক, এটা চান।';

  @override
  String get carePluralPsychiatrists => 'সাইকিয়াট্রিস্ট';

  @override
  String get carePluralClinical => 'ক্লিনিক্যাল সাইকোলজিস্ট';

  @override
  String get carePluralCounsellingPsych => 'কাউন্সেলিং সাইকোলজিস্ট';

  @override
  String get carePluralCounsellors => 'কাউন্সেলর';

  @override
  String get careQualificationMdPsychiatry => 'MD (সাইকিয়াট্রি)';

  @override
  String get careVerifiedRecently => 'সম্প্রতি';

  @override
  String careTimeRange(String start, String end) {
    return '$start থেকে $end';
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
  String get careToday => 'আজ';

  @override
  String get careTomorrow => 'আগামীকাল';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন পরে',
      one: '1 দিন পরে',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => '24 ঘণ্টা';

  @override
  String get careRefundPeriod => '5 থেকে 7 কাজের দিন';

  @override
  String get careWhenToday => 'আজ';

  @override
  String get careWhenThisWeek => 'এই সপ্তাহ';

  @override
  String get careWhenEvenings => 'সন্ধ্যা';

  @override
  String get careWhenWeekends => 'সপ্তাহান্ত';

  @override
  String get careFeeAny => 'যেকোনো ফি';

  @override
  String careFeeUpTo(String amount) {
    return '$amount পর্যন্ত';
  }

  @override
  String get careGenderWoman => 'একজন মহিলা';

  @override
  String get careGenderMan => 'একজন পুরুষ';

  @override
  String get careShareResultsLabel => 'আমার সাম্প্রতিক স্ক্রিনিংয়ের ফলাফল';

  @override
  String get careShareResultsDescription =>
      'সম্পূর্ণ চেকের স্কোর আর সীমা। স্ক্রিনিংয়ের ফল, রোগনির্ণয় নয়।';

  @override
  String get careShareTrendsLabel => 'আমার চার সপ্তাহের প্রবণতা';

  @override
  String get careShareTrendsDescription => 'গত 28 দিনের মুড, ঘুম আর অনুশীলন।';

  @override
  String get careShareAiSummaryLabel => 'AI সঙ্গীর একটা সারাংশ';

  @override
  String get careShareAiSummaryDescription =>
      'একটা ছোট সারাংশ, যা আপনি আগে পড়ে নিতে পারেন। কথোপকথনটা কখনো নয়।';

  @override
  String get careShareNothing => 'কিছুই শেয়ার করা হয়নি';

  @override
  String get careShareResultsShort => 'সাম্প্রতিক স্ক্রিনিংয়ের ফলাফল';

  @override
  String get careShareTrendsShort => 'চার সপ্তাহের প্রবণতা';

  @override
  String get careShareAiSummaryShort => 'AI সঙ্গীর সারাংশ';

  @override
  String get careListSeparator => ', ';

  @override
  String get careTabUpcoming => 'আসন্ন';

  @override
  String get careTabPast => 'আগের';

  @override
  String get careTabCancelled => 'বাতিল';

  @override
  String get careRatingHelpful => 'কাজে লেগেছে';

  @override
  String get careRatingMixed => 'মিশ্র';

  @override
  String get careRatingNotHelpful => 'কাজে লাগেনি';

  @override
  String careReviewWeekOf(String date) {
    return 'রিভিউ · $date-এর সপ্তাহ';
  }

  @override
  String get careYourProfessional => 'আপনার বিশেষজ্ঞ';

  @override
  String get careProNotFoundTitle => 'এই বিশেষজ্ঞকে খুঁজে পাওয়া যায়নি';

  @override
  String get careProNotFoundBody =>
      'হয়তো উনি আর নতুন বুকিং নিচ্ছেন না। সার্চে যাঁদের দেখানো হয়, তাঁরা সবাই যাচাই করা আর সময় দিতে পারেন।';

  @override
  String get careFindAProfessional => 'বিশেষজ্ঞ খুঁজুন';

  @override
  String get careAppointmentsTitle => 'অ্যাপয়েন্টমেন্ট';

  @override
  String get careRemindersPrivacyNote =>
      'রিমাইন্ডারে আপনার লক স্ক্রিনে কখনো বিশেষজ্ঞের নাম দেখানো হয় না।';

  @override
  String get careAppointmentTitle => 'অ্যাপয়েন্টমেন্ট';

  @override
  String get careAppointmentNotFoundTitle =>
      'এই অ্যাপয়েন্টমেন্ট খুঁজে পাওয়া যায়নি';

  @override
  String get careAppointmentNotFoundBody =>
      'হয়তো এটা সরানো বা মুছে ফেলা হয়েছে।';

  @override
  String get careAllAppointments => 'সব অ্যাপয়েন্টমেন্ট';

  @override
  String get careBookingTitle => 'বুকিং';

  @override
  String get careBookingClosePending => 'বন্ধ করুন, বুকিং অপেক্ষায় থাকবে';

  @override
  String get careBookingBackToReview => 'রিভিউতে ফিরুন';

  @override
  String get careViewAppointment => 'অ্যাপয়েন্টমেন্ট দেখুন';

  @override
  String get careBackToHome => 'হোমে ফিরুন';

  @override
  String get careYourAppointments => 'আপনার অ্যাপয়েন্টমেন্ট';

  @override
  String get careFilters => 'ফিল্টার';

  @override
  String careFiltersOn(int count) {
    return 'ফিল্টার, $countটি চালু';
  }

  @override
  String get careNoMatches => 'কোনো মিল নেই';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count জন যাচাই করা বিশেষজ্ঞ',
      one: '1 জন যাচাই করা বিশেষজ্ঞ',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote =>
      'বুক করার আগে প্রত্যেক বিশেষজ্ঞের রেজিস্ট্রেশন Mettafy যাচাই করে।';

  @override
  String get careRemoveFromSaved => 'সেভ করা থেকে সরান';

  @override
  String get careSaveProfile => 'প্রোফাইল সেভ করুন';

  @override
  String get careSavedToList => 'আপনার তালিকায় সেভ হয়েছে';

  @override
  String get careRemovedFromSaved => 'সেভ করা থেকে সরানো হয়েছে';

  @override
  String get careSeeAllAvailability => 'সব সময়সূচি দেখুন';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return 'আপনার কেয়ার প্ল্যান, $name-এর লেখা। আপডেট $date';
  }

  @override
  String get careYourCarePlan => 'আপনার কেয়ার প্ল্যান';

  @override
  String careWrittenByUpdated(String name, String date) {
    return '$name-এর লেখা · আপডেট $date';
  }

  @override
  String get careOfflineTitle => 'আপনি অফলাইনে আছেন';

  @override
  String get careLoadFailedTitle => 'এটা লোড করা যায়নি';

  @override
  String get careCheckConnection => 'আপনার কানেকশন দেখে আবার চেষ্টা করুন।';

  @override
  String get careAppointmentMissingTitle =>
      'ওই অ্যাপয়েন্টমেন্ট খুঁজে পাওয়া যায়নি';

  @override
  String get careAppointmentMissingBody =>
      'হয়তো এটা বাতিল হয়েছে বা সরানো হয়েছে।';

  @override
  String get careSearchHint => 'নাম, ভাষা বা সমস্যা';

  @override
  String get careSearchLabel => 'নাম, ভাষা বা সমস্যা দিয়ে খুঁজুন';

  @override
  String get careTypeOfProfessional => 'বিশেষজ্ঞের ধরন';

  @override
  String get careKindAll => 'সব';

  @override
  String get careClearFilters => 'ফিল্টার মুছুন';

  @override
  String get careClear => 'মুছুন';

  @override
  String get careCredentialsVerified => 'যোগ্যতা যাচাই করা';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name, $kind। $scope পরের সময়: $next। $languages। $fee';
  }

  @override
  String careKindQualification(String kind, String qualification) {
    return '$kind · $qualification';
  }

  @override
  String careNextSlot(String time) {
    return 'পরের সময়: $time';
  }

  @override
  String get careKindGuideCardSemantics =>
      'কার কাছে যাবেন বুঝতে পারছেন না? প্রত্যেক ধরনের বিশেষজ্ঞ কী পারেন আর কী পারেন না';

  @override
  String get careNotSureWhoToSee => 'কার কাছে যাবেন বুঝতে পারছেন না?';

  @override
  String get careKindGuideCardBody =>
      'প্রত্যেক ধরনের বিশেষজ্ঞ কী পারেন আর কী পারেন না';

  @override
  String get careKindGuideTitle => 'আমার জন্য কোন বিশেষজ্ঞ ঠিক?';

  @override
  String get careKindGuideIntro =>
      'যেকোনো একজনই প্রথম পদক্ষেপ হিসেবে ভালো। নিশ্চিত না হলে, একজন কাউন্সেলর বা সাইকোলজিস্ট আপনাকে ঠিক করতে সাহায্য করতে পারেন আর অন্যত্র পাঠাতে পারেন।';

  @override
  String get careClinician => 'চিকিৎসক';

  @override
  String get careNotAClinician => 'চিকিৎসক নন';

  @override
  String careSeeKind(String kinds) {
    return '$kinds দেখুন';
  }

  @override
  String get careNeedHelpNowLead => 'এই মুহূর্তে সাহায্য দরকার? ';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return 'এখনই সাহায্য ব্যবহার করুন, বা $crisisLine-এ কল করুন। এটা বিনামূল্যে আর সবসময় পাওয়া যায়।';
  }

  @override
  String get careFilterProfessional => 'বিশেষজ্ঞ';

  @override
  String get careFilterConsultationType => 'কনসালটেশনের ধরন';

  @override
  String get careFilterLanguage => 'ভাষা';

  @override
  String get careFilterWhen => 'কখন';

  @override
  String get careFilterFee => 'প্রতি সেশনের ফি';

  @override
  String get careFilterPreferToSee => 'আমি যাঁর কাছে যেতে চাই';

  @override
  String get careNoPreference => 'কোনো পছন্দ নেই';

  @override
  String get careClearAll => 'সব মুছুন';

  @override
  String get careNoMatchesYet => 'এখনও কোনো মিল নেই';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count জন বিশেষজ্ঞ দেখান',
      one: '1 জন বিশেষজ্ঞ দেখান',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return '“$query”-এর সঙ্গে কিছুই মেলেনি। নাম, ভাষা বা ঘুমের মতো কোনো সমস্যা লিখে দেখুন।';
  }

  @override
  String careNoResultsFilters(String filters) {
    return '$filters একসঙ্গে দিয়ে এই সপ্তাহে কাউকে পাওয়া যায়নি। একটা ফিল্টার একটু বাড়ালে সাধারণত কাজ হয়।';
  }

  @override
  String get careNoResultsTitle => 'এই সব ফিল্টারের সঙ্গে কারও মিল নেই';

  @override
  String get careClearSearch => 'সার্চ মুছুন';

  @override
  String careRemoveFilter(String filter) {
    return '“$filter” সরান';
  }

  @override
  String get careClearAllFilters => 'সব ফিল্টার মুছুন';

  @override
  String careListAnd(String items, String last) {
    return '$items আর $last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি রিভিউ',
      one: '1টি রিভিউ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years বছরের',
      one: '1 বছরের',
    );
    return '$_temp0 থেকে $rating · $_temp1 অভিজ্ঞতা';
  }

  @override
  String careWhatKindDoes(String kind) {
    return 'একজন $kind কী করেন';
  }

  @override
  String get careCompareKinds => 'বিশেষজ্ঞের ধরন তুলনা করুন';

  @override
  String get careCredentials => 'যোগ্যতা';

  @override
  String get careQualification => 'শিক্ষাগত যোগ্যতা';

  @override
  String get careRegistration => 'রেজিস্ট্রেশন';

  @override
  String get careVerifiedByMettafy => 'Mettafy-র যাচাই করা';

  @override
  String get careExperience => 'অভিজ্ঞতা';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count বছর',
      one: '1 বছর',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => 'ভাষা';

  @override
  String get careBasedIn => 'কোথায় থাকেন';

  @override
  String careBasedInValue(String city) {
    return '$city · সারা ভারতের মানুষকে অনলাইনে দেখেন';
  }

  @override
  String get careConsultations => 'কনসালটেশন';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · $minutes মিনিট';
  }

  @override
  String careFreeCancelBefore(String window) {
    return 'শুরুর $window আগে পর্যন্ত বিনামূল্যে বাতিল বা সময় বদল করা যায়।';
  }

  @override
  String get careAbout => 'পরিচিতি';

  @override
  String get careNextAvailable => 'পরের ফাঁকা সময়';

  @override
  String get careNoOpenTimesThreeWeeks =>
      'আগামী তিন সপ্তাহে কোনো ফাঁকা সময় নেই।';

  @override
  String get careWhatPeopleSay => 'মানুষ কী বলছেন';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি রিভিউ',
      one: '1টি রিভিউ',
    );
    return '$_temp0 থেকে 5-এর মধ্যে $rating রেটিং';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote =>
      'রিভিউ আসে তাঁদের কাছ থেকে যাঁরা সেশন সম্পূর্ণ করেছেন। নাম কখনো দেখানো হয় না।';

  @override
  String careQuoted(String text) {
    return '“$text”';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return 'বুকিং · ধাপ $step / $total';
  }

  @override
  String careStepOf(int step, int total) {
    return 'ধাপ $step / $total';
  }

  @override
  String get careMorning => 'সকাল';

  @override
  String get careAfternoon => 'বিকেল';

  @override
  String get careEvening => 'সন্ধ্যা';

  @override
  String get carePreviousWeek => 'আগের সপ্তাহ';

  @override
  String get careNextWeek => 'পরের সপ্তাহ';

  @override
  String get careDotMeansOpen => 'ডট মানে সেদিন ফাঁকা সময় আছে।';

  @override
  String careSlotJustBooked(String time) {
    return '$time এইমাত্র অন্য কেউ বুক করেছেন';
  }

  @override
  String get careSlotJustBookedBody =>
      'আপনার কোনো টাকা কাটা হয়নি। নিচে থেকে অন্য সময় বেছে নিন।';

  @override
  String get careDismiss => 'সরান';

  @override
  String get careThatDidntWork => 'হল না';

  @override
  String careNoTimesLeftOn(String weekday) {
    return '$weekday-এ আর কোনো সময় বাকি নেই';
  }

  @override
  String get carePickDayWithDot =>
      'ডট আছে এমন দিন বেছে নিন, বা পরের সপ্তাহ দেখুন।';

  @override
  String get careTimesInIst =>
      'সময় আপনার টাইম জোনে দেখানো হচ্ছে, ভারতীয় সময় (IST)।';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time, বুক করা';
  }

  @override
  String get careShareBeforeSession => 'সেশনের আগে শেয়ার করুন';

  @override
  String careShareConsentNote(String name) {
    return '$name কী দেখতে পাবেন, তা আপনিই ঠিক করেন, আর যেকোনো সময় শেয়ার বন্ধ করতে পারেন। Mettafy থেকে আর কিছুই শেয়ার করা হয় না।';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => 'কনসালটেশন ফি';

  @override
  String get careProSaving => 'Pro সাশ্রয়';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => 'কর ও চার্জ';

  @override
  String get careIncluded => 'অন্তর্ভুক্ত';

  @override
  String get careYouPay => 'আপনি দেবেন';

  @override
  String get careProSavingNote =>
      'সাশ্রয়ের টাকা Mettafy দেয়: আপনার বিশেষজ্ঞ তবুও তাঁর পুরো ফি পান।';

  @override
  String get carePaymentPending => 'পেমেন্ট বাকি';

  @override
  String get careStatusCancelled => 'বাতিল';

  @override
  String get careStatusCompleted => 'সম্পূর্ণ';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · $minutes মিনিট · $name';
  }

  @override
  String get careCheckPayment => 'পেমেন্ট দেখুন';

  @override
  String get careJoinNow => 'এখনই জয়েন করুন';

  @override
  String careJoinOpensBefore(int minutes) {
    return '$minutes মিনিট আগে জয়েন করা যাবে';
  }

  @override
  String get careDetails => 'বিস্তারিত';

  @override
  String get careBookAgain => 'আবার বুক করুন';

  @override
  String get careGiveFeedback => 'মতামত দিন';

  @override
  String get careBookAnotherTime => 'অন্য সময় বুক করুন';

  @override
  String get careEmptyUpcomingTitle => 'এখনও কিছু বুক করা নেই';

  @override
  String get careEmptyUpcomingBody =>
      'কনসালটেশন বুক করলে তা এখানে দেখা যাবে, শুরুর আগে রিমাইন্ডারসহ।';

  @override
  String get careEmptyPastTitle => 'আগের কোনো কনসালটেশন নেই';

  @override
  String get careEmptyPastBody => 'আপনার হয়ে যাওয়া সেশনগুলো এখানে দেখা যাবে।';

  @override
  String get careEmptyCancelledTitle => 'কিছুই বাতিল হয়নি';

  @override
  String get careEmptyCancelledBody =>
      'বাতিল অ্যাপয়েন্টমেন্ট আর তার রিফান্ড এখানে দেখা যায়।';

  @override
  String get careChooseTimeToContinue => 'চালিয়ে যেতে একটা সময় বেছে নিন';

  @override
  String get careConfirmNewTime => 'নতুন সময় নিশ্চিত করুন';

  @override
  String carePayAndConfirm(String amount) {
    return '$amount দিয়ে নিশ্চিত করুন';
  }

  @override
  String get careContinue => 'চালিয়ে যান';

  @override
  String get carePayOnWeb => 'আপাতত ওয়েবে পেমেন্ট করুন।';

  @override
  String get carePaymentsUnavailable =>
      'এই মুহূর্তে পেমেন্ট করা যাচ্ছে না। কোনো টাকা কাটা হয়নি।';

  @override
  String careMoveAppointmentWith(String name) {
    return '$name-এর সঙ্গে আপনার অ্যাপয়েন্টমেন্ট সরান';
  }

  @override
  String careChooseTimeWith(String name) {
    return '$name-এর সঙ্গে একটা সময় বেছে নিন';
  }

  @override
  String careCurrently(String when) {
    return 'এখন $when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return 'শুরুর $window আগে পর্যন্ত সময় বদল বিনামূল্যে।';
  }

  @override
  String careWhatShouldSee(String name) {
    return 'আপনি $name-কে কী দেখাতে চান?';
  }

  @override
  String careShareStepIntro(String name) {
    return 'এখানে আপনি যা চালু করবেন, $name শুধু সেটুকুই দেখবেন, আর শুধু এই কনসালটেশনের জন্য। শেয়ার করা ঐচ্ছিক; সেশন দুই ভাবেই চলবে।';
  }

  @override
  String get careNeverShared => 'কখনো শেয়ার করা হয় না';

  @override
  String get careNeverSharedAi => 'AI সঙ্গীর সঙ্গে আপনার কথোপকথন';

  @override
  String get careNeverSharedJournal => 'জার্নালের লেখা আর ভয়েস রেকর্ডিং';

  @override
  String get careNeverSharedOther => 'অন্য অ্যাপয়েন্টমেন্টের কোনো কিছু';

  @override
  String get careNoteLabel => 'কোনো বিষয়ে কথা বলতে চান? (ঐচ্ছিক)';

  @override
  String get careNoteHint =>
      'যেমন: একটা ডেডলাইনের পর থেকে ঘুম আরও খারাপ হয়েছে';

  @override
  String get careNoteHelper =>
      'শুধু আপনার জন্য। মনে রাখার জন্য আপনার অ্যাপয়েন্টমেন্টে দেখানো হয়।';

  @override
  String get careCheckNewTime => 'নতুন সময় দেখে নিন';

  @override
  String get careReviewAndPay => 'রিভিউ করে পেমেন্ট করুন';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · $minutes মিনিট';
  }

  @override
  String careMovingFrom(String when) {
    return '$when থেকে সরানো হচ্ছে';
  }

  @override
  String careSharingWith(String name) {
    return '$name-এর সঙ্গে শেয়ার করা হচ্ছে';
  }

  @override
  String get careChange => 'বদলান';

  @override
  String careProEndsBeforeSession(String date) {
    return 'আপনার Pro প্ল্যান $date-এ, এই সেশনের আগেই শেষ হচ্ছে। আপনি এখন পেমেন্ট করছেন বলে ছাড়টা পাবেন।';
  }

  @override
  String get carePayWith => 'পেমেন্টের মাধ্যম';

  @override
  String get careRazorpayCheckout => 'Razorpay সুরক্ষিত চেকআউট';

  @override
  String get carePayDemoNote =>
      'পেমেন্ট ডেমো মোডে আছে। পেমেন্ট কীভাবে শেষ হবে আপনি বেছে নেবেন; কোনো টাকা কাটা হবে না।';

  @override
  String get carePayWebOnlyNote =>
      'আপাতত ওয়েবে পেমেন্ট করুন। Razorpay চেকআউট Mettafy-র ব্রাউজার ভার্সনে খোলে।';

  @override
  String get carePayRazorpayNote =>
      'কার্ড, UPI, নেট ব্যাঙ্কিং বা ওয়ালেট। পেমেন্টের তথ্য আপনি Razorpay-তে দেবেন, কখনো Mettafy-তে নয়।';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return 'আপনি পেমেন্ট করার সময় আপনার স্লট $minutes মিনিট ধরে রাখা হবে।';
  }

  @override
  String get careAddedToCalendar =>
      'আপনার ক্যালেন্ডারে যোগ হয়েছে। ইভেন্টের নাম শুধু “অ্যাপয়েন্টমেন্ট”।';

  @override
  String get careTryAnotherMethod => 'অন্য পদ্ধতি চেষ্টা করুন';

  @override
  String get careTryAgain => 'আবার চেষ্টা করুন';

  @override
  String get carePaymentFailedTitle => 'পেমেন্ট হয়নি';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return 'আপনার কোনো টাকা কাটা হয়নি। $name-এর সঙ্গে আপনার স্লট আরও $minutes মিনিট ধরে রাখা হয়েছে।';
  }

  @override
  String get carePaymentConfirmingTitle => 'পেমেন্ট নিশ্চিত হচ্ছে';

  @override
  String get carePaymentConfirmingBody =>
      'এতে এক মিনিট পর্যন্ত লাগতে পারে। দয়া করে এই স্ক্রিনটা খোলা রাখুন; আপনার স্লট ধরে রাখা হয়েছে।';

  @override
  String get careCheckStatus => 'স্ট্যাটাস দেখুন';

  @override
  String get careNeedHelpWithPayment => 'পেমেন্টে সাহায্য দরকার?';

  @override
  String get careHelpWithPayment => 'পেমেন্টে সাহায্য';

  @override
  String get careHelpWithPaymentBody =>
      'আপনার অ্যাকাউন্ট থেকে টাকা কেটে গেলেও যদি এক ঘণ্টার মধ্যে বুকিং নিশ্চিত না হয়, টাকা নিজে থেকেই ফেরত চলে যাবে। আপনি সেটিংস থেকে পেমেন্টের সময় জানিয়ে সাপোর্টেও লিখতে পারেন।';

  @override
  String careMovedTo(String weekday, String time) {
    return '$weekday, $time-এ সরানো হয়েছে';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when। $name-কে জানানো হয়েছে। আপনি যা শেয়ার করবেন বলে বেছেছিলেন, সব আগের মতোই থাকছে।';
  }

  @override
  String get careAddToCalendar => 'ক্যালেন্ডারে যোগ করুন';

  @override
  String get careYouAreBooked => 'আপনার বুকিং হয়ে গেছে';

  @override
  String get careBookedBody =>
      'আমরা বিস্তারিত আপনার ইমেলে পাঠিয়েছি। অ্যাপয়েন্টমেন্টের কিছুই আপনার লক স্ক্রিনে দেখা যাবে না।';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · $minutes মিনিট';
  }

  @override
  String careSharingSummary(String items) {
    return 'শেয়ার করা হচ্ছে: $items';
  }

  @override
  String get careStatusConfirmed => 'নিশ্চিত';

  @override
  String get carePaymentHeldBody =>
      'আপনার স্লট ধরে রাখা হয়েছে। এতে এক মিনিট পর্যন্ত লাগতে পারে; নিশ্চিত হলেই আমরা জানাব।';

  @override
  String get carePaymentReceived =>
      'পেমেন্ট পাওয়া গেছে। আপনার বুকিং হয়ে গেছে।';

  @override
  String get carePaymentStillConfirming => 'এখনও নিশ্চিত হচ্ছে। আমরা জানাব।';

  @override
  String careRangeMode(String range, String mode) {
    return '$range · $mode';
  }

  @override
  String careKindLanguages(String kind, String languages) {
    return '$kind · $languages';
  }

  @override
  String get careJoinAfterPayment => 'পেমেন্ট নিশ্চিত হলে জয়েন করা যাবে';

  @override
  String get careJoinConsultation => 'কনসালটেশনে জয়েন করুন';

  @override
  String careJoinOpensAt(String time) {
    return '$time-এ জয়েন করা যাবে';
  }

  @override
  String get careTestCameraMic => 'ক্যামেরা আর মাইক্রোফোন পরীক্ষা করুন';

  @override
  String get careBeforeYouJoin => 'জয়েন করার আগে';

  @override
  String get careNoteWhatToTalkAbout => 'কী নিয়ে কথা বলতে চান, লিখে রাখুন';

  @override
  String careYourNoteValue(String note) {
    return 'আপনার নোট: $note';
  }

  @override
  String get careHowToPrepare => 'কীভাবে প্রস্তুতি নেবেন';

  @override
  String get careReschedule => 'সময় বদলান';

  @override
  String get careCancel => 'বাতিল করুন';

  @override
  String get careCancelAppointment => 'অ্যাপয়েন্টমেন্ট বাতিল করুন';

  @override
  String careFreeCancelUntil(String when) {
    return '$when পর্যন্ত বিনামূল্যে বাতিল বা সময় বদল করা যায়। তারপরে ফি ফেরত দেওয়া হয় না।';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return 'শুরুর $window-এর মধ্যে, তাই বাতিল করলে ফি ফেরত দেওয়া হবে না। তবে একবার সময় বদল করতে পারেন।';
  }

  @override
  String get careLockScreenNote =>
      'এই অ্যাপয়েন্টমেন্টের কিছুই আপনার লক স্ক্রিনে দেখা যায় না। রিমাইন্ডারে শুধু লেখা থাকে “আপনার একটা অ্যাপয়েন্টমেন্ট আছে”।';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · $minutes মিনিট';
  }

  @override
  String get careHowWasIt => 'কেমন লাগল?';

  @override
  String get careThanksForFeedback => 'মতামতের জন্য ধন্যবাদ';

  @override
  String get careBookFollowUp => 'ফলো-আপ বুক করুন';

  @override
  String get careWhatYouShared => 'আপনি যা শেয়ার করেছেন';

  @override
  String get careNothingIsShared => 'কিছুই শেয়ার করা হয়নি';

  @override
  String careStillShared(String items) {
    return 'এখনও শেয়ার করা: $items';
  }

  @override
  String get careStop => 'বন্ধ করুন';

  @override
  String careNoLongerSees(String name) {
    return 'আপনি যা শেয়ার করেছিলেন, $name আর তা দেখতে পাবেন না।';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return '$name-এর দেওয়া আপনার কেয়ার প্ল্যান';
  }

  @override
  String get careCancelledTitle => 'আপনার অ্যাপয়েন্টমেন্ট বাতিল হয়েছে';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$when, $name-এর সঙ্গে। $amount-এর রিফান্ড $period-এর মধ্যে আপনার আগের পেমেন্ট পদ্ধতিতে পৌঁছে যাবে।';
  }

  @override
  String get careTipQuietPlace =>
      'একটা শান্ত, নিরিবিলি জায়গা বেছে নিন, আর পারলে হেডফোন ব্যবহার করুন।';

  @override
  String get careTipWifi =>
      'পারলে Wi-Fi-তে জয়েন করুন। দুর্বল কানেকশনেও শুধু অডিও কাজ করে।';

  @override
  String get careTipJotDown =>
      'যে দুই-তিনটে বিষয় নিয়ে সবচেয়ে বেশি কথা বলতে চান, লিখে রাখুন।';

  @override
  String get careTipMedicines =>
      'দরকার হলে, যে ওষুধগুলো খান তার একটা তালিকা হাতের কাছে রাখুন।';

  @override
  String careNothingPreparedOk(String name) {
    return 'কিছু প্রস্তুতি ছাড়াই আসা একদম ঠিক আছে। $name কথোপকথনটা এগিয়ে নিয়ে যাবেন।';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text। $action';
  }

  @override
  String careWhatCanSee(String name) {
    return '$name কী দেখতে পাবেন';
  }

  @override
  String careManageSharingBody(String name) {
    return 'আপনি কোনো কিছু বন্ধ করলেই $name সেটার অ্যাক্সেস হারাবেন। ওঁর লেখা ক্লিনিক্যাল নোট ওঁর নিজের; আপনি যা শেয়ার করেন তা আপনারই থাকে।';
  }

  @override
  String get careDone => 'হয়ে গেছে';

  @override
  String get careStopSharingEverything => 'সব শেয়ার করা বন্ধ করুন';

  @override
  String get careStarterSleep => 'ইদানীং ঘুম আরও কঠিন হয়েছে';

  @override
  String get careStarterWorry => 'কাজের পরে দুশ্চিন্তা';

  @override
  String get careStarterMedication => 'ওষুধ নিয়ে প্রশ্ন';

  @override
  String get careStarterScreening => 'স্ক্রিনিংয়ের ফলের মানে কী';

  @override
  String get careWhatToTalkAbout => 'কী নিয়ে কথা বলতে চান?';

  @override
  String get careNotePrivate =>
      'এই নোট শুধু আপনার জন্য। চাইলে সেশনে এটা তুলতে পারেন।';

  @override
  String get careYourNote => 'আপনার নোট';

  @override
  String get careNoteFewWords => 'কয়েকটা কথাই যথেষ্ট';

  @override
  String get careSaveNote => 'নোট সেভ করুন';

  @override
  String get careNoteSaved => 'নোট সেভ হয়েছে';

  @override
  String get careCancelThisTitle => 'এই অ্যাপয়েন্টমেন্ট বাতিল করবেন?';

  @override
  String careCancelRefundBody(String amount) {
    return 'আপনি বিনামূল্যে বাতিলের সময়সীমার মধ্যে আছেন, তাই $amount আপনার আগের পেমেন্ট পদ্ধতিতে ফেরত দেওয়া হবে।';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return 'শুরুর $window-এর কম সময় বাকি, তাই ফি ফেরত দেওয়া হবে না। তবে একবার সময় বদল এখনও বিনামূল্যে।';
  }

  @override
  String get careKeepAppointment => 'আমার অ্যাপয়েন্টমেন্ট রাখুন';

  @override
  String get careRescheduleInstead => 'বরং সময় বদলান';

  @override
  String get careCancelFailed =>
      'এটা বাতিল করা যায়নি। একটু পরে আবার চেষ্টা করুন।';

  @override
  String careCancelDone(String name) {
    return 'অ্যাপয়েন্টমেন্ট বাতিল হয়েছে। $name-কে জানানো হয়েছে।';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return 'প্রতিটি কনসালটেশনের $minutes মিনিট আগে জয়েন করা যায়। প্রত্যেক বিশেষজ্ঞ কী দেখতে পাবেন, তা আপনিই ঠিক করেন।';
  }

  @override
  String get careCarePlan => 'কেয়ার প্ল্যান';

  @override
  String get careAppointmentNotFoundBodyWeb =>
      'হয়তো এটা সরানো বা মুছে ফেলা হয়েছে। আপনার অন্য অ্যাপয়েন্টমেন্টগুলো নিচে আছে।';

  @override
  String get careBook => 'বুক';

  @override
  String get careBackToProfile => 'প্রোফাইলে ফিরুন';

  @override
  String get careBack => 'পিছনে';

  @override
  String get careYourBooking => 'আপনার বুকিং';

  @override
  String get careSummaryWhen => 'কখন';

  @override
  String get careNotChosenYet => 'এখনও বাছা হয়নি';

  @override
  String get careSummaryConsultation => 'কনসালটেশন';

  @override
  String get careSummarySharing => 'শেয়ার';

  @override
  String get careFindWebSubtitle =>
      'সাইকিয়াট্রিস্ট, সাইকোলজিস্ট আর কাউন্সেলর, প্রত্যেকে যাচাই করা। প্রতিটি প্রোফাইলে লেখা আছে সেই বিশেষজ্ঞ কী পারেন আর কী পারেন না।';

  @override
  String careFiltersCount(int count) {
    return 'ফিল্টার · $count';
  }

  @override
  String carePreviewOf(String name) {
    return '$name-এর প্রিভিউ';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · $minutes মিনিট';
  }

  @override
  String get careViewFullProfile => 'পুরো প্রোফাইল দেখুন';

  @override
  String get careNoPlanTitle => 'এখনও কোনো কেয়ার প্ল্যান নেই';

  @override
  String get careNoPlanBody =>
      'কনসালটেশনের পরে, একজন সাইকিয়াট্রিস্ট বা সাইকোলজিস্ট এখানে আপনার সঙ্গে একটা প্ল্যান শেয়ার করতে পারেন।';

  @override
  String carePlanWebSubtitle(String name) {
    return '$name-এর লেখা। শুধু পড়ার জন্য: Mettafy আপনাকে এটা মেনে চলতে সাহায্য করে, কখনো বদলায় না।';
  }

  @override
  String get careWrittenByClinician => 'আপনার চিকিৎসকের লেখা';

  @override
  String get careReadOnly => 'শুধু পড়ার জন্য';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · আপডেট $date';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return 'শুধু $name-ই এই প্ল্যান বদলাতে পারেন। Mettafy আর AI সঙ্গী আপনাকে এটা মনে করিয়ে দিতে পারে, কিন্তু কখনো বদলাতে পারে না।';
  }

  @override
  String get careThePlan => 'প্ল্যান';

  @override
  String careInAuthorsWords(String name) {
    return '$name-এর ভাষায়';
  }

  @override
  String get careGoalsFourWeeks => 'আগামী চার সপ্তাহের লক্ষ্য';

  @override
  String get careFollowUpTasks => 'ফলো-আপের কাজ';

  @override
  String careTasksDoneOf(int done, int total) {
    return 'আপনার $totalটির মধ্যে $doneটি হয়েছে';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {
      'true': ', হয়ে গেছে',
      'other': '',
    });
    return '$title, আপনার জন্য, $due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return 'আপনি · $due';
  }

  @override
  String careOpenTask(String title) {
    return '$title খুলুন';
  }

  @override
  String careTaskTheirsSemantics(String title, String name, String due) {
    return '$title, $name-এর জন্য, $due';
  }

  @override
  String careTaskNameDue(String name, String due) {
    return '$name · $due';
  }

  @override
  String get careTickingNote =>
      'কাজে টিক দিলে আপনার অগ্রগতি ট্র্যাক হয়। এতে প্ল্যান বদলায় না।';

  @override
  String get careNextReview => 'পরের রিভিউ';

  @override
  String careReviewNotBooked(String when) {
    return '$when · এখনও বুক করা হয়নি';
  }

  @override
  String careBookedFor(String when) {
    return '$when-এর জন্য বুক করা';
  }

  @override
  String get careFindATime => 'সময় খুঁজুন';

  @override
  String get careBetweenSessions => 'সেশনের মাঝে';

  @override
  String get careHelpNow => 'এখনই সাহায্য';

  @override
  String get careQuestionsAboutPlan =>
      'প্ল্যান নিয়ে প্রশ্ন আছে? পরের কনসালটেশনে সেগুলো নিয়ে আসুন।';

  @override
  String get careLeaveConsultationTitle => 'কনসালটেশন থেকে বেরোবেন?';

  @override
  String careLeaveConsultationBody(String time) {
    return '$time পর্যন্ত আপনার অ্যাপয়েন্টমেন্ট থেকে আবার জয়েন করতে পারবেন।';
  }

  @override
  String get careStay => 'থাকুন';

  @override
  String get careLeave => 'বেরিয়ে যান';

  @override
  String get careYourCameraPreview => 'আপনার ক্যামেরা প্রিভিউ';

  @override
  String get careCameraNotAvailable => 'ক্যামেরা পাওয়া যাচ্ছে না';

  @override
  String get careStartingCamera => 'আপনার ক্যামেরা চালু হচ্ছে…';

  @override
  String get careCameraIsOff => 'ক্যামেরা বন্ধ';

  @override
  String get careCouldntConnect => 'আপনাকে কানেক্ট করা যায়নি';

  @override
  String get careCameraNotWorkingTitle => 'আপনার ক্যামেরা কাজ করছে না';

  @override
  String careCameraNotWorkingBody(String name) {
    return 'ঠিক না হওয়া পর্যন্ত শুধু অডিও দিয়ে জয়েন করতে পারেন। $name-কে জানানো হবে যে আপনি অডিওতে আছেন।';
  }

  @override
  String get careCheckCameraMic => 'আপনার ক্যামেরা আর মাইক্রোফোন দেখে নিন';

  @override
  String get careReadyToJoin => 'জয়েন করতে তৈরি?';

  @override
  String get careDeviceCheckNote =>
      'কিছুই রেকর্ড হয় না বা পাঠানো হয় না। এটা শুধু আপনার ডিভাইস যাচাই করে।';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$when, $name-এর সঙ্গে। সেশন কখনো রেকর্ড করা হয় না।';
  }

  @override
  String get careMicPickingUp => 'মাইক্রোফোন আওয়াজ ধরছে';

  @override
  String get careMicIsOff => 'মাইক্রোফোন বন্ধ';

  @override
  String get careMuteMic => 'মাইক্রোফোন মিউট করুন';

  @override
  String get careUnmuteMic => 'মাইক্রোফোন আনমিউট করুন';

  @override
  String get careTurnCameraOff => 'ক্যামেরা বন্ধ করুন';

  @override
  String get careTurnCameraOn => 'ক্যামেরা চালু করুন';

  @override
  String get careJoinWithAudio => 'অডিও দিয়ে জয়েন করুন';

  @override
  String get careTestCameraAgain => 'আবার ক্যামেরা পরীক্ষা করুন';

  @override
  String get careEverythingWorks => 'সব ঠিকঠাক কাজ করছে';

  @override
  String get careMyCameraNotWorking => 'আমার ক্যামেরা কাজ করছে না';

  @override
  String get careClose => 'বন্ধ করুন';

  @override
  String get careDeviceCheck => 'ডিভাইস যাচাই';

  @override
  String get careVideoConsultation => 'ভিডিও কনসালটেশন';

  @override
  String get careNetGood => 'ভালো কানেকশন';

  @override
  String get careNetWeak => 'দুর্বল কানেকশন';

  @override
  String get careNetReconnecting => 'আবার কানেক্ট হচ্ছে';

  @override
  String carePrivateSessionElapsed(String clock) {
    return 'প্রাইভেট সেশন, $clock কেটেছে';
  }

  @override
  String get carePrivateSession => 'প্রাইভেট সেশন';

  @override
  String carePrivateClock(String clock) {
    return 'প্রাইভেট · $clock';
  }

  @override
  String get carePrivate => 'প্রাইভেট';

  @override
  String careNetSemantics(String status) {
    return '$status। কানেকশনের বিবরণ';
  }

  @override
  String careVideoOf(String name) {
    return '$name-এর ভিডিও';
  }

  @override
  String carePeerLeft(String name) {
    return '$name কল ছেড়ে চলে গেছেন';
  }

  @override
  String carePeerTold(String name) {
    return '$name-কে জানানো হয়েছে যে আপনি এসে গেছেন';
  }

  @override
  String get careConnecting => 'কানেক্ট হচ্ছে…';

  @override
  String carePeerMutedCamOff(String name) {
    return '$name মিউট · ক্যামেরা বন্ধ';
  }

  @override
  String get careCameraOff => 'ক্যামেরা বন্ধ';

  @override
  String careStayHereRejoin(String name, String time) {
    return 'এখানেই থাকুন: $name $time পর্যন্ত আবার জয়েন করতে পারেন।';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return 'আপনি ওয়েটিং রুমে আছেন। $name $time-এ আপনাকে ভিতরে আনবেন।';
  }

  @override
  String get careYourCameraIsOff => 'আপনার ক্যামেরা বন্ধ';

  @override
  String get careYou => 'আপনি';

  @override
  String get careYouAreMuted => 'আপনি মিউট আছেন';

  @override
  String get careCloseChat => 'চ্যাট বন্ধ করুন';

  @override
  String get careOpenChat => 'চ্যাট খুলুন';

  @override
  String get careLeaveConsultation => 'কনসালটেশন থেকে বেরোন';

  @override
  String get careLeaveWaitingRoom => 'ওয়েটিং রুম থেকে বেরোন';

  @override
  String get careSlowConnectionTitle => 'কানেকশন ধীর';

  @override
  String get careSlowConnectionBody =>
      'ভিডিও থেমে যেতে পারে। দুর্বল কানেকশনে শুধু অডিও ভালো কাজ করে।';

  @override
  String get careAudioOnly => 'শুধু অডিও';

  @override
  String get careOnAudio => 'অডিওতে';

  @override
  String get careConnectionProblem => 'কানেকশনে সমস্যা';

  @override
  String careChatNotReady(String name) {
    return '$name জয়েন করার একটু পরে চ্যাট কানেক্ট হয়। একটু পরে আবার চেষ্টা করুন।';
  }

  @override
  String get careConnection => 'কানেকশন';

  @override
  String get careNetGoodBody =>
      'আপনার কানেকশন ভালো। ভিডিও আর অডিও পরিষ্কার হওয়া উচিত।';

  @override
  String get careNetWeakBody =>
      'আপনার কানেকশন ধীর। ভিডিও থেমে যেতে পারে; শুধু অডিওতে গেলে সাধারণত সুবিধা হয়।';

  @override
  String get careNetReconnectingBody =>
      'কিছুক্ষণের জন্য কানেকশন চলে গিয়েছিল, আবার কানেক্ট করা হচ্ছে।';

  @override
  String get careSwitchToAudio => 'শুধু অডিওতে যান';

  @override
  String get careTurnVideoOn => 'আবার ভিডিও চালু করুন';

  @override
  String get careReconnectingEllipsis => 'আবার কানেক্ট হচ্ছে…';

  @override
  String get careReconnectingBody =>
      'আপনি এখনও সেশনেই আছেন। এতে সাধারণত কয়েক সেকেন্ড লাগে; যে সময়টা নষ্ট হয় তা গোনা হয় না।';

  @override
  String get careLeaveInstead => 'বরং বেরিয়ে যান';

  @override
  String careFeedbackTitle(String name) {
    return '$name-এর সঙ্গে আপনার সেশন কেমন হল?';
  }

  @override
  String careFeedbackIntro(String name) {
    return 'আপনার উত্তর Mettafy-র কাছে যায়, নাম দিয়ে $name-এর কাছে নয়।';
  }

  @override
  String get careFeedbackRatingGroup => 'সেশন কেমন হল';

  @override
  String get careFeedbackCommentLabel => 'আমাদের কিছু জানাতে চান?';

  @override
  String get careOptional => 'ঐচ্ছিক';

  @override
  String careFollowUpSuggested(String name) {
    return '$name দুই সপ্তাহ পরে একটা ফলো-আপের পরামর্শ দিয়েছেন';
  }

  @override
  String get careCarePlanUnderAppointments =>
      'আপনার কেয়ার প্ল্যান অ্যাপয়েন্টমেন্টের মধ্যে আছে';

  @override
  String get careConcernSemantics =>
      'কিছু একটা ঠিক লাগেনি। কেয়ার টিমকে আমার সঙ্গে যোগাযোগ করতে বলুন';

  @override
  String get careConcernTitle => 'কিছু একটা ঠিক লাগেনি';

  @override
  String careConcernBody(String name) {
    return 'Mettafy-র কেয়ার টিম গোপনে আপনার সঙ্গে যোগাযোগ করবে। কে এটা জানিয়েছেন, $name-কে তা বলা হবে না।';
  }

  @override
  String get careSendFeedback => 'মতামত পাঠান';

  @override
  String get careThankYou => 'ধন্যবাদ';

  @override
  String get careFeedbackThanksConcern =>
      'আপনার মতামত আমরা পেয়েছি। এক কাজের দিনের মধ্যে কেয়ার টিমের কেউ আপনার সঙ্গে যোগাযোগ করবেন।';

  @override
  String get careFeedbackThanks =>
      'আপনার মতামত Mettafy-তে যত্নকে নিরাপদ আর কাজের রাখতে সাহায্য করে।';

  @override
  String get careViewCarePlan => 'কেয়ার প্ল্যান দেখুন';

  @override
  String get careSkip => 'বাদ দিন';

  @override
  String get careSkipFeedback => 'মতামত বাদ দিন';

  @override
  String get commonLoading => 'লোড হচ্ছে';

  @override
  String get commonLoadFailedTitle => 'এটা লোড করা যায়নি';

  @override
  String get commonLoadFailedBody =>
      'আপনার কানেকশন দেখে নিয়ে আবার চেষ্টা করুন।';

  @override
  String get commonRetry => 'আবার চেষ্টা';

  @override
  String get commonClose => 'বন্ধ করুন';

  @override
  String get commonCancel => 'বাতিল';

  @override
  String get commonConfirm => 'নিশ্চিত করুন';

  @override
  String get commonCompanionTyping => 'সঙ্গী লিখছে';

  @override
  String get commonScreenBeingBuilt => 'এই স্ক্রিনটা তৈরি হচ্ছে।';

  @override
  String commonNumberCopied(String number) {
    return '$number কপি হয়েছে। আপনার ফোন থেকে কল করুন।';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return '$name · $number কপি হয়েছে। আপনার ফোন থেকে কল করুন।';
  }

  @override
  String get commonMoodPrompt => 'এই মুহূর্তে আপনি কেমন আছেন?';

  @override
  String get commonGetHelpNow => 'এখনই সাহায্য নিন';

  @override
  String get shellNotFoundGoStart => 'শুরুতে যান';

  @override
  String get shellNotFoundBackWorkspace => 'আপনার ওয়ার্কস্পেসে ফিরুন';

  @override
  String get shellNotFoundBackAdmin => 'অ্যাডমিন ওভারভিউতে ফিরুন';

  @override
  String get shellNotFoundBackHome => 'হোমে ফিরুন';

  @override
  String get shellNotFoundTitle => 'পেজটা খুঁজে পাওয়া যায়নি';

  @override
  String get shellNotFoundBody =>
      'লিংকটা হয়তো পুরনো বা ভুল টাইপ করা। আপনার সেভ করা কিছুতে কোনো প্রভাব পড়েনি।';

  @override
  String get shellOpenCompanion => 'AI সঙ্গী খুলুন';

  @override
  String get commonCategoryYoga => 'যোগ';

  @override
  String get commonCategoryYogaLong => 'যোগ আর হালকা ব্যায়াম';

  @override
  String get commonCategoryMeditation => 'ধ্যান';

  @override
  String get commonCategoryBreathing => 'শ্বাস';

  @override
  String get commonCategorySleep => 'ঘুম';

  @override
  String get commonCategorySleepLong => 'ঘুমের সহায়তা';

  @override
  String get commonCategoryStress => 'স্ট্রেস';

  @override
  String get commonCategoryStressLong => 'স্ট্রেস সামলানো';

  @override
  String get commonCategoryActivation => 'সক্রিয়তা';

  @override
  String get commonCategoryActivationLong => 'আচরণগত সক্রিয়তা';

  @override
  String get commonCategoryReflection => 'ভাবনা';

  @override
  String get commonCategoryReflectionLong => 'নিজেকে নিয়ে ভাবা ও জার্নালিং';

  @override
  String get commonCategoryLearning => 'শেখা';

  @override
  String get commonCategoryLearningLong => 'জীবনযাপন নিয়ে শিক্ষা';

  @override
  String get commonSlotMorning => 'সকাল';

  @override
  String get commonSlotMidday => 'দুপুর';

  @override
  String get commonSlotAfternoon => 'বিকেল';

  @override
  String get commonSlotEvening => 'সন্ধ্যা';

  @override
  String get commonSlotBeforeSleep => 'ঘুমের আগে';

  @override
  String get commonFormatVideo => 'ভিডিও';

  @override
  String get commonFormatAudioTranscript => 'ট্রান্সক্রিপ্টসহ অডিও';

  @override
  String get commonFormatGuided => 'গাইডেড';

  @override
  String commonActivityMeta(int minutes, String format) {
    return '$minutes মিনিট · $format';
  }

  @override
  String get commonProPsychiatrist => 'সাইকিয়াট্রিস্ট';

  @override
  String get commonProPsychiatristScope =>
      'মূল্যায়ন, রোগনির্ণয় আর ওষুধ লিখতে পারেন।';

  @override
  String get commonProClinicalPsychologist => 'ক্লিনিক্যাল সাইকোলজিস্ট';

  @override
  String get commonProClinicalPsychologistScope =>
      'মূল্যায়ন আর সাইকোলজিক্যাল থেরাপি দিতে পারেন।';

  @override
  String get commonProCounsellingPsychologist => 'কাউন্সেলিং সাইকোলজিস্ট';

  @override
  String get commonProCounsellingPsychologistScope =>
      'কথা বলে থেরাপি আর পরিকল্পিত সহায়তা।';

  @override
  String get commonProCounsellor => 'কাউন্সেলর';

  @override
  String get commonProCounsellorScope => 'রোজকার সমস্যায় কথা বলে সহায়তা।';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => 'ভিডিও';

  @override
  String get commonModeAudio => 'অডিও';

  @override
  String get commonModeInPerson => 'সামনাসামনি';

  @override
  String get commonModeChat => 'চ্যাট';

  @override
  String get commonMoodRough => 'খুব খারাপ';

  @override
  String get commonMoodLow => 'মন খারাপ';

  @override
  String get commonMoodOkay => 'ঠিকঠাক';

  @override
  String get commonMoodGood => 'ভালো';

  @override
  String get commonMoodGreat => 'দারুণ';

  @override
  String get commonBandTypical => 'সাধারণ সীমার মধ্যে';

  @override
  String get commonBandMild => 'কিছু লক্ষণ';

  @override
  String get commonBandElevated => 'একটু খতিয়ে দেখা ভালো';

  @override
  String get shellNavHome => 'হোম';

  @override
  String get shellNavExplore => 'এক্সপ্লোর';

  @override
  String get shellNavAssess => 'মূল্যায়ন';

  @override
  String get shellNavInsights => 'ইনসাইট';

  @override
  String get shellNavProfile => 'প্রোফাইল';

  @override
  String get shellNavMyWellness => 'আমার ভালো থাকা';

  @override
  String get shellNavAssessments => 'মূল্যায়ন';

  @override
  String get shellNavAiCompanion => 'AI সঙ্গী';

  @override
  String get shellNavDailyRoutine => 'দৈনিক রুটিন';

  @override
  String get shellNavYogaMeditation => 'যোগ ও ধ্যান';

  @override
  String get shellNavBreathing => 'শ্বাস';

  @override
  String get shellNavSleepStress => 'ঘুম ও স্ট্রেস';

  @override
  String get shellNavProgressInsights => 'অগ্রগতি ও ইনসাইট';

  @override
  String get shellNavFindProfessional => 'বিশেষজ্ঞ খুঁজুন';

  @override
  String get shellNavAppointments => 'অ্যাপয়েন্টমেন্ট';

  @override
  String get shellNavResources => 'রিসোর্স';

  @override
  String get shellNavSettings => 'সেটিংস';

  @override
  String get shellNavOverview => 'ওভারভিউ';

  @override
  String get shellNavMyClients => 'আমার ক্লায়েন্ট';

  @override
  String get shellNavClientInsights => 'ক্লায়েন্ট ইনসাইট';

  @override
  String get shellNavClinicalNotes => 'ক্লিনিক্যাল নোট';

  @override
  String get shellNavCarePlans => 'কেয়ার প্ল্যান';

  @override
  String get shellNavMessages => 'মেসেজ';

  @override
  String get shellNavAvailability => 'সময়সূচি';

  @override
  String get shellNavReports => 'রিপোর্ট';

  @override
  String get shellNavUsers => 'ইউজার';

  @override
  String get shellNavProfessionals => 'বিশেষজ্ঞরা';

  @override
  String get shellNavClinicalContent => 'ক্লিনিক্যাল কনটেন্ট';

  @override
  String get shellNavAssessmentInstruments => 'মূল্যায়নের প্রশ্নাবলি';

  @override
  String get shellNavWellnessLibrary => 'ওয়েলনেস লাইব্রেরি';

  @override
  String get shellNavAiGovernance => 'AI তত্ত্বাবধান';

  @override
  String get shellNavSafetyEvents => 'নিরাপত্তা ঘটনা';

  @override
  String get shellNavSubscriptions => 'সাবস্ক্রিপশন';

  @override
  String get shellNavPayments => 'পেমেন্ট';

  @override
  String get shellNavAnalytics => 'অ্যানালিটিক্স';

  @override
  String get shellNavAuditLogs => 'অডিট লগ';

  @override
  String get shellNavPrimary => 'প্রধান';

  @override
  String get shellNavMain => 'মূল মেনু';

  @override
  String get shellSearchHint => 'সেশন, ফলাফল, মানুষ খুঁজুন';

  @override
  String get shellSearchHintAdmin => 'মানুষ, কনটেন্ট, ঘটনা খুঁজুন';

  @override
  String get shellSearchHintPro => 'ক্লায়েন্ট, নোট, অ্যাপয়েন্টমেন্ট খুঁজুন';

  @override
  String get shellSwitchTheme => 'থিম বদলান';

  @override
  String get shellNotifications => 'নোটিফিকেশন';

  @override
  String get shellYourProfile => 'আপনার প্রোফাইল';

  @override
  String get shellUrgentHelp => 'জরুরি সাহায্য';

  @override
  String get shellRoleAdmin => 'অ্যাডমিন';

  @override
  String get shellRoleProfessional => 'বিশেষজ্ঞ';

  @override
  String get commonSignOut => 'সাইন আউট';

  @override
  String get apiOffline => 'আপনি অফলাইনে আছেন, বা সার্ভারে পৌঁছানো যাচ্ছে না।';

  @override
  String get apiTimeout =>
      'স্বাভাবিকের চেয়ে বেশি সময় লাগছে। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get apiForbidden => 'এটা দেখার অনুমতি আপনার নেই।';

  @override
  String get apiNotFound => 'এটা খুঁজে পাওয়া যায়নি।';

  @override
  String get apiServerError =>
      'আমাদের দিকে কিছু সমস্যা হয়েছে। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get apiGenericError => 'কিছু একটা সমস্যা হয়েছে। আবার চেষ্টা করুন।';

  @override
  String get flagCompanionPausedTitle => 'AI সঙ্গী আপাতত বন্ধ আছে';

  @override
  String get flagCompanionPausedBody =>
      'আমরা অল্প সময়ের জন্য সঙ্গীকে বন্ধ রেখেছি। আপনার কথোপকথন নিরাপদ আছে। শ্বাস, অনুশীলন আর চেক-ইন সব আগের মতোই চলছে।';

  @override
  String get flagCapturePausedTitle => 'ভিডিও চেক-ইন আপাতত বন্ধ আছে';

  @override
  String get flagCapturePausedBody =>
      'আমরা অল্প সময়ের জন্য ভিডিও চেক-ইন বন্ধ রেখেছি। আজ লিখে চেক-ইন করলেও একই রকম কাজ হবে।';

  @override
  String get flagVideoCallsPausedTitle => 'ভিডিও কনসালটেশন আপাতত বন্ধ আছে';

  @override
  String get flagVideoCallsPausedBody =>
      'আমরা অল্প সময়ের জন্য ভিডিও কনসালটেশন বন্ধ রেখেছি। আপনার অ্যাপয়েন্টমেন্টে কোনো প্রভাব পড়েনি: কীভাবে দেখা হবে, তা জানাতে আপনার বিশেষজ্ঞ যোগাযোগ করবেন।';

  @override
  String get flagBookingPausedTitle => 'নতুন বুকিং আপাতত বন্ধ আছে';

  @override
  String get flagBookingPausedBody =>
      'আমরা অল্প সময়ের জন্য নতুন বুকিং বন্ধ রেখেছি। আপনার আগের অ্যাপয়েন্টমেন্টগুলো যেমন ছিল তেমনই আছে।';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\nএই মুহূর্তে সাহায্য দরকার হলে, সহায়তা সবসময় পাওয়া যায়।';
  }

  @override
  String callChatWith(String name) {
    return '$name-এর সঙ্গে চ্যাট';
  }

  @override
  String get callChat => 'চ্যাট';

  @override
  String get callCloseChat => 'চ্যাট বন্ধ করুন';

  @override
  String callChatPrivacy(String name) {
    return 'এই মেসেজগুলো শুধু আপনি আর $name দেখতে পাবেন। এগুলো সেভ হয় না।';
  }

  @override
  String get callChatEmpty => 'বলার চেয়ে লেখা সহজ মনে হলে এখানে টাইপ করুন।';

  @override
  String get callWriteMessage => 'একটা মেসেজ লিখুন';

  @override
  String get callSendMessage => 'মেসেজ পাঠান';

  @override
  String get callMicUnavailable =>
      'আপনার মাইক্রোফোনে পৌঁছানো যাচ্ছে না। ব্রাউজার বা অ্যাপকে মাইক ব্যবহারের অনুমতি দেওয়া আছে কিনা দেখে আবার চেষ্টা করুন।';

  @override
  String get callStartFailed =>
      'এই ডিভাইসে কল শুরু করা যায়নি। দয়া করে আবার জয়েন করার চেষ্টা করুন।';

  @override
  String get callConnectionLost =>
      'কানেকশন চলে গেছে। বেরিয়ে গিয়ে আবার জয়েন করুন, বা আপনার ইন্টারনেট দেখে নিন।';

  @override
  String get commonShowPassword => 'পাসওয়ার্ড দেখান';

  @override
  String get commonHidePassword => 'পাসওয়ার্ড লুকান';

  @override
  String get commonSearch => 'খুঁজুন';

  @override
  String get commonBack => 'পিছনে';

  @override
  String get commonBreadcrumb => 'ব্রেডক্রাম্ব';

  @override
  String commonRemoveItem(String item) {
    return '$item সরান';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$duration-এর মধ্যে $position';
  }

  @override
  String get commonAiCompanion => 'AI সঙ্গী';

  @override
  String commonStepOf(int current, int total) {
    return '$total-এর মধ্যে ধাপ $current';
  }

  @override
  String get compSourceReviewed =>
      'Mettafy-র জন্য লেখা ভালো থাকা নিয়ে সাধারণ তথ্য · চিকিৎসা-পরামর্শ নয়';

  @override
  String get compSourceFallback => 'সূত্র';

  @override
  String get compTopicDifficultDay => 'একটা কঠিন দিন';

  @override
  String get compTopicDifficultDayOpener => 'আজ অফিসে দিনটা খুব কঠিন গেছে।';

  @override
  String get compTopicSleep => 'ঘুমের সমস্যা';

  @override
  String get compTopicSleepOpener => 'আমার ঘুমাতে সমস্যা হচ্ছে।';

  @override
  String get compTopicWorry => 'একটা দুশ্চিন্তা যা যাচ্ছে না';

  @override
  String get compTopicWorryOpener =>
      'একটা দুশ্চিন্তা কিছুতেই মাথা থেকে যাচ্ছে না।';

  @override
  String get compTopicLow => 'মন খারাপ';

  @override
  String get compTopicLowOpener => 'আমার মন খারাপ লাগছে।';

  @override
  String get compTopicGood => 'ভালো কিছু ঘটেছে';

  @override
  String get compTopicGoodOpener => 'আজ ভালো কিছু ঘটেছে।';

  @override
  String get compTopicUnsure => 'কোথা থেকে শুরু করব জানি না';

  @override
  String get compTopicUnsureOpener => 'কোথা থেকে শুরু করব, বুঝতে পারছি না।';

  @override
  String get compPromptCantSwitchOff => 'আজ রাতে মনটা থামাতে পারছি না';

  @override
  String get compPromptPlanTomorrow => 'কালকের প্ল্যান করতে সাহায্য করো';

  @override
  String get compPromptFeelingLow => 'একটু মন খারাপ লাগছে';

  @override
  String get compPromptTellMore => 'আরও বলো';

  @override
  String get compPromptGuideMe => 'ধাপে ধাপে দেখাও';

  @override
  String get compPromptSomethingElse => 'অন্য কিছু';

  @override
  String get compReflect1 => 'আজকের দিনটা কয়েকটা কথায় কীভাবে বর্ণনা করবেন?';

  @override
  String get compReflect2 => 'আজকের এমন একটা কথা বলুন, যা এখনও মনে রয়ে গেছে।';

  @override
  String get compReflect3 => 'কোনো বন্ধুর এমন লাগলে, আপনি তাকে কী বলতেন?';

  @override
  String get compReflect4 => 'কাল সাহায্য করতে পারে, এমন একটা ছোট জিনিস কী?';

  @override
  String get compMoodTense => 'টেনশন';

  @override
  String get compMoodTired => 'ক্লান্ত';

  @override
  String get compMoodFlat => 'নিস্তেজ';

  @override
  String get compMoodRestless => 'অস্থির';

  @override
  String get compMoodHopeful => 'আশাবাদী';

  @override
  String get compMoodCalm => 'শান্ত';

  @override
  String get compToday => 'আজ';

  @override
  String get compYesterday => 'গতকাল';

  @override
  String get compConversationFallback => 'কথোপকথন';

  @override
  String get compVoiceIdleTitle => 'আপনি তৈরি হলেই শুরু';

  @override
  String get compVoiceIdleCaption => 'যা বলতে চান, নিচে টাইপ করুন।';

  @override
  String get compVoiceMicUnavailable => 'কথা বলার সুবিধা এখনও চালু হয়নি';

  @override
  String get compVoiceListeningTitle => 'শুনছি';

  @override
  String get compVoiceListeningCaption => 'শুনছি।';

  @override
  String get compVoiceProcessingTitle => 'ভাবছি';

  @override
  String get compVoiceProcessingCaption => 'এক মুহূর্ত।';

  @override
  String get compVoiceMute => 'মাইক্রোফোন মিউট করুন';

  @override
  String get compVoiceSpeakingTitle => 'বলছি';

  @override
  String get compVoiceSpeakingCaption =>
      'উত্তর এখানে ক্যাপশন হিসেবে দেখা যাবে।';

  @override
  String get compVoiceInterrupt => 'থামিয়ে কথা বলুন';

  @override
  String get compVoiceMutedTitle => 'আপনি মিউট আছেন';

  @override
  String get compVoiceMutedCaption =>
      'সঙ্গী আপনার কথা শুনতে পাচ্ছে না। আনমিউট করতে মাইক্রোফোনে ট্যাপ করুন।';

  @override
  String get compVoiceUnmute => 'মাইক্রোফোন আনমিউট করুন';

  @override
  String get compVoiceErrorTitle => 'কথাটা ঠিক ধরতে পারিনি';

  @override
  String get compVoiceErrorCaption =>
      'অডিওতে একটা সমস্যা হয়েছে। কিছুই হারায়নি।';

  @override
  String get compVoiceTryAgain => 'আবার চেষ্টা করুন';

  @override
  String get compVoiceDisconnectedTitle => 'কানেকশন চলে গেছে';

  @override
  String get compVoiceDisconnectedCaption =>
      'এ পর্যন্ত আপনার কথোপকথন সেভ করা আছে। আবার কানেক্ট করতে পারেন, বা টাইপ করে চালিয়ে যেতে পারেন।';

  @override
  String get compVoiceReconnect => 'আবার কানেক্ট করুন';

  @override
  String get compVoiceModeIdle => 'নিষ্ক্রিয়';

  @override
  String get compVoiceModeListening => 'শুনছে';

  @override
  String get compVoiceModeProcessing => 'প্রসেস হচ্ছে';

  @override
  String get compVoiceModeSpeaking => 'বলছে';

  @override
  String get compVoiceModeMuted => 'মিউট';

  @override
  String get compVoiceModeError => 'এরর';

  @override
  String get compVoiceModeDisconnected => 'সংযোগ বিচ্ছিন্ন';

  @override
  String get compVoiceTextOnlyNotice =>
      'কথা বলার সুবিধা এখনও চালু হয়নি। যা বলতে চান, নিচে টাইপ করুন; উত্তর ক্যাপশন হিসেবে দেখা যাবে।';

  @override
  String get compVoiceGreeting =>
      'নমস্কার। আপনি তৈরি হলে, মনে যা আছে আমাকে বলুন।';

  @override
  String get compVoiceNeedsConsent =>
      'AI ব্যবহারের জন্য আগে সঙ্গীর আপনার অনুমতি দরকার। অনুমতি দিতে “বরং টাইপ করুন”-এ ট্যাপ করুন।';

  @override
  String get compVoiceNothingLost =>
      'কিছুই হারায়নি। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get compSourceSheetTitle => 'সূত্র';

  @override
  String get compExplainsTitle => 'সঙ্গী বুঝিয়ে বলে, রোগনির্ণয় করে না';

  @override
  String get compExplainsBody =>
      'উত্তরগুলো অনুমোদিত সূত্র থেকে নেওয়া আর AI দিয়ে লেখা। শুধু একজন যোগ্য বিশেষজ্ঞই রোগনির্ণয় করতে বা চিকিৎসার পরামর্শ দিতে পারেন।';

  @override
  String get compUrgentHelp => 'জরুরি সাহায্য';

  @override
  String compUrgentBody(String crisisLine) {
    return 'যদি আপনি নিরাপদ বোধ না করেন বা সংকটে থাকেন, অপেক্ষা করার দরকার নেই। স্থানীয় জরুরি পরিষেবায় যোগাযোগ করুন, বা $crisisLine-এ কল করুন। ওঁরা দিনে-রাতে সাড়া দেন, বিনামূল্যে আর গোপনীয়ভাবে।';
  }

  @override
  String get compUrgentAiNote =>
      'সঙ্গী একটা AI, তাই আপনার কাছে সাহায্য পাঠাতে পারে না।';

  @override
  String get compOpenHelpNow => 'এখনই সাহায্য খুলুন';

  @override
  String get compTalkToProfessional => 'একজন বিশেষজ্ঞের সঙ্গে কথা বলুন';

  @override
  String get compMenuTitle => 'কথোপকথন আর প্রাইভেসি';

  @override
  String get compPrivateConversation => 'প্রাইভেট কথোপকথন';

  @override
  String get compPrivateOn =>
      'চালু: এই কথোপকথন সেভ হবে না আর কোনো সারাংশ রাখা হবে না।';

  @override
  String get compPrivateOff =>
      'বন্ধ: আপনার ইতিহাসে সেভ হবে, শুধু আপনিই দেখতে পাবেন।';

  @override
  String get compConversationHistory => 'কথোপকথনের ইতিহাস';

  @override
  String get compNewConversation => 'নতুন কথোপকথন';

  @override
  String get compEndSummarise => 'শেষ করে সারাংশ তৈরি করুন';

  @override
  String get compShownOnceDiscarded => 'একবার দেখানো হবে, তারপর মুছে যাবে';

  @override
  String get compDeleteThisConversation => 'এই কথোপকথন মুছুন';

  @override
  String get compConversationDeleted => 'কথোপকথন মুছে ফেলা হয়েছে';

  @override
  String get compDeleteAllTitle => 'সব কথোপকথন মুছবেন?';

  @override
  String get compDeleteOneTitle => 'এই কথোপকথন মুছবেন?';

  @override
  String get compDeleteAllBody =>
      'প্রতিটি কথোপকথন আর সারাংশ আপনার অ্যাকাউন্ট থেকে সঙ্গে সঙ্গে মুছে ফেলা হবে। এটা আর ফেরানো যাবে না।';

  @override
  String get compDeleteOneBody =>
      'মেসেজ আর যেকোনো সারাংশ আপনার অ্যাকাউন্ট থেকে সঙ্গে সঙ্গে মুছে ফেলা হবে। এটা আর ফেরানো যাবে না।';

  @override
  String get compDeleteAll => 'সব মুছুন';

  @override
  String get compDelete => 'মুছুন';

  @override
  String get compStopSharing => 'সারাংশ শেয়ার করা বন্ধ করুন';

  @override
  String compShareWith(String name) {
    return '$name-এর সঙ্গে সারাংশ শেয়ার করুন';
  }

  @override
  String get compYourProfessional => 'আপনার বিশেষজ্ঞ';

  @override
  String get compSharedSubtitle =>
      'আপনার বিশেষজ্ঞ এই সারাংশ দেখতে পান, মেসেজগুলো নয়।';

  @override
  String get compShareSubtitle => 'শুধু সারাংশ শেয়ার হয়, মেসেজ কখনো নয়।';

  @override
  String get compShareNeedsSummary =>
      'শুধু সেভ করা সারাংশই শেয়ার করা যায়। আগে কথোপকথন শেষ করে সারাংশ তৈরি করুন।';

  @override
  String get compSharingStopped => 'শেয়ার করা বন্ধ হয়েছে';

  @override
  String get compSummaryShared => 'সারাংশ শেয়ার করা হয়েছে';

  @override
  String get compDeleteConversation => 'কথোপকথন মুছুন';

  @override
  String get compPreviewStateTitle => 'সঙ্গীর অবস্থা প্রিভিউ';

  @override
  String get compPrevIntro => 'পরিচিতি';

  @override
  String get compPrevStreaming => 'উত্তর আসছে';

  @override
  String get compPrevStreamingDesc => 'টাইপিংয়ের ডট, তারপর শব্দ আসে';

  @override
  String get compPrevFailed => 'উত্তর ব্যর্থ';

  @override
  String get compPrevFailedDesc =>
      'অফলাইন বা প্রোভাইডারের এরর, আবার চেষ্টার সুবিধাসহ';

  @override
  String get compPrevSafety => 'নিরাপত্তা বার্তা';

  @override
  String get compPrevSafetyDesc =>
      'কোনো মেসেজে নিরাপত্তা নিয়ে উদ্বেগ দেখা দিলে দেখানো হয়';

  @override
  String get compPrevNewDesc => 'সাজেস্ট করা প্রম্পটসহ খালি চ্যাট';

  @override
  String get compPrevPrivateDesc => 'ইতিহাসে সেভ হয় না';

  @override
  String get compPrevTopics => 'সাজেস্ট করা বিষয়';

  @override
  String get compPrevReflectDesc => '4টি প্রম্পট';

  @override
  String get compPrevSummaryDesc => 'সারাংশ, অ্যাক্টিভিটি, রেফারাল';

  @override
  String get compClose => 'বন্ধ করুন';

  @override
  String get compOrbIntroLabel => 'সঙ্গীর অর্ব';

  @override
  String get compIntroTitle => 'আপনার সঙ্গীর সঙ্গে পরিচিত হোন';

  @override
  String get compIntroBody =>
      'একটা AI, যার সঙ্গে আপনি মনের কথা খুলে ভাবতে পারেন। এটা শোনে, যা শোনে তা আপনাকে ফিরিয়ে বলে, আর এরপর কী করা যায় তার ছোট ছোট পরামর্শ দেয়।';

  @override
  String get compDiscAiLead => 'এটা একটা AI, চিকিৎসক নয়।';

  @override
  String get compDiscAiBody =>
      'এটা রোগনির্ণয় করতে, ওষুধ লিখতে বা আপনার বিশেষজ্ঞের কেয়ার প্ল্যান বদলাতে পারে না।';

  @override
  String get compDiscPrivateLead => 'কথোপকথন শুধু আপনার জন্য।';

  @override
  String get compDiscPrivateBody =>
      'যখন খুশি যেকোনোটা, বা সবগুলো মুছে ফেলতে পারেন।';

  @override
  String get compDiscUrgentLead => 'পরিস্থিতি জরুরি মনে হলে,';

  @override
  String get compDiscUrgentBody =>
      'এটা আপনাকে এমন মানুষদের কাছে পৌঁছে দেবে যাঁরা সঙ্গে সঙ্গে সাহায্য করতে পারেন।';

  @override
  String get compStartTalking => 'কথা শুরু করুন';

  @override
  String get compUseVoice => 'বরং ভয়েস ব্যবহার করুন';

  @override
  String get compIntroConsent =>
      'শুরু করলে আপনি যা লেখেন বা বলেন, তা AI-কে প্রসেস করার অনুমতি দিচ্ছেন। প্রাইভেসিতে গিয়ে যেকোনো সময় এটা বন্ধ করতে পারেন।';

  @override
  String get compStartConversation => 'কথোপকথন শুরু করুন';

  @override
  String get compWhatsOnMind => 'আপনার মনে কী চলছে?';

  @override
  String get compFollowGuide => 'বা একটা গাইড অনুসরণ করুন';

  @override
  String get compGuidedReflection => 'গাইডেড ভাবনা';

  @override
  String get compReflectMeta => '4টি প্রম্পট · 5 মিনিট';

  @override
  String get compMoodCheckIn => 'মুড চেক-ইন';

  @override
  String get compOneMin => '1 মিনিট';

  @override
  String get compMoodQuestion => 'এই মুহূর্তে আপনার কেমন লাগছে?';

  @override
  String get compMoodWordsQuestion => 'কোনো শব্দ মিলছে?';

  @override
  String get compMoodNoteLabel => 'চাইলে একটা নোট যোগ করুন';

  @override
  String get compMoodNoteHint => 'এর পিছনে কী আছে?';

  @override
  String get compMoodNoteHelper => 'এটা শুধু আপনিই দেখতে পাবেন।';

  @override
  String get compSaveCheckIn => 'চেক-ইন সেভ করুন';

  @override
  String compMoodMessage(String mood) {
    return 'মুড চেক-ইন: $mood।';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return 'মুড চেক-ইন: $mood। যে শব্দগুলো মেলে: $words।';
  }

  @override
  String get compCheckInSaved => 'চেক-ইন সেভ হয়েছে';

  @override
  String compReflectProgress(int current, int total) {
    return 'গাইডেড ভাবনা · $current / $total';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return 'প্রম্পট $current / $total';
  }

  @override
  String get compFinish => 'শেষ করুন';

  @override
  String get compCompanion => 'সঙ্গী';

  @override
  String get compReflectNote => 'একটা বাক্যই যথেষ্ট। কোনো উত্তরই ভুল নয়।';

  @override
  String get compReflectHint => 'যত খুশি কম বা বেশি লিখুন';

  @override
  String get compSayItInstead => 'বরং মুখে বলুন';

  @override
  String get compSkipThis => 'এটা বাদ দিন';

  @override
  String get compFinishReflection => 'ভাবনা শেষ করুন';

  @override
  String get compNextPrompt => 'পরের প্রম্পট';

  @override
  String get compSummaryPrivateBody =>
      'এই সারাংশ একবারই দেখানো হবে, সেভ হবে না।';

  @override
  String get compSummaryWriting =>
      'একটা ছোট সারাংশ লেখা হচ্ছে। AI চলে Mettafy-র নিজের সার্ভারে, তাই এক মিনিট পর্যন্ত লাগতে পারে।';

  @override
  String get compSummaryErrorTitle => 'সারাংশ লেখা যায়নি';

  @override
  String get compNothingToSummarise => 'সারাংশ করার মতো এখনও কিছু নেই';

  @override
  String get compNothingToSummariseBody =>
      'আগে সঙ্গীকে একটু কিছু বলুন, তারপর এখানে ফিরে আসুন।';

  @override
  String get compBackToConversation => 'কথোপকথনে ফিরুন';

  @override
  String get compThisConversation => 'এই কথোপকথন';

  @override
  String get compRecommendedNext => 'এরপর যা করতে পারেন';

  @override
  String compActivityLine(String title, int minutes) {
    return '$title · $minutes মিনিট';
  }

  @override
  String compActivityLineReason(String title, int minutes, String reason) {
    return '$title · $minutes মিনিট · $reason';
  }

  @override
  String compMinutes(int minutes) {
    return '$minutes মিনিট';
  }

  @override
  String compMinutesReason(int minutes, String reason) {
    return '$minutes মিনিট · $reason';
  }

  @override
  String compActivitySuggested(int minutes) {
    return '$minutes মিনিট · আপনার সঙ্গীর পরামর্শ';
  }

  @override
  String get compTalkPersonTitle => 'কারও সঙ্গে কথা বললে কি সুবিধা হবে?';

  @override
  String get compTalkPersonBody =>
      'এটা যদি বারবার ফিরে আসে, একজন সাইকোলজিস্ট বা কাউন্সেলর আপনার সঙ্গে এটা নিয়ে কাজ করতে পারেন। সঙ্গী তার বিকল্প হতে পারে না।';

  @override
  String get compSeeProfessionals => 'বিশেষজ্ঞদের দেখুন';

  @override
  String compSummaryLabelAi(String label) {
    return '$label। এই কথোপকথন থেকে AI-এর লেখা।';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label। AI পাওয়া না যাওয়ায় একটা নির্দিষ্ট ছাঁচ থেকে লেখা।';
  }

  @override
  String compLabelSentence(String label) {
    return '$label।';
  }

  @override
  String get compSummariesDisclaimer =>
      'সারাংশগুলো AI-এর লেখা। এগুলো ক্লিনিক্যাল মূল্যায়ন নয়।';

  @override
  String get compSessionSummary => 'সেশনের সারাংশ';

  @override
  String get compAutomaticSummary => 'স্বয়ংক্রিয় সারাংশ';

  @override
  String get compAiSummary => 'AI সারাংশ';

  @override
  String get compSaveToInsights => 'ইনসাইটে সেভ করুন';

  @override
  String get compDone => 'হয়ে গেছে';

  @override
  String get compSavedToInsights => 'ইনসাইটে সেভ হয়েছে';

  @override
  String compIdentitySemantics(String title) {
    return '$title। AI, চিকিৎসক নয়।';
  }

  @override
  String get compOrbLabel => 'সঙ্গীর অর্ব';

  @override
  String get compPrivateAiNotClinician => 'প্রাইভেট · AI · চিকিৎসক নয়';

  @override
  String get compAiNotClinician => 'AI · চিকিৎসক নয়';

  @override
  String get compSources => 'সূত্র';

  @override
  String compSourceSemantics(String label) {
    return 'সূত্র: $label। বিস্তারিত খোলে';
  }

  @override
  String get compNeedHelpTitle => 'এই মুহূর্তে সাহায্য দরকার?';

  @override
  String compNeedHelpBody(String crisisLine) {
    return 'যদি আপনি নিরাপদ বোধ না করেন বা সংকটে থাকেন, স্থানীয় জরুরি পরিষেবা বা $crisisLine-এ যোগাযোগ করুন। ওঁরা দিনে-রাতে সাড়া দেন।';
  }

  @override
  String get compSafetyQuestion => 'আপনি কি এই মুহূর্তে নিরাপদ আছেন?';

  @override
  String compSafetyBody(String crisisLine) {
    return 'এটা আপনাকে একা সামলাতে হবে না। একজন প্রশিক্ষিত মানুষ এখনই আপনার সঙ্গে কথা বলতে পারেন, বিনামূল্যে আর গোপনীয়ভাবে: $crisisLine।';
  }

  @override
  String get compGetHelpNow => 'এখনই সাহায্য নিন';

  @override
  String get compFindProfessional => 'বিশেষজ্ঞ খুঁজুন';

  @override
  String get compSafeForNow => 'আপাতত আমি নিরাপদ আছি';

  @override
  String get compPrivateNotSaved => 'প্রাইভেট কথোপকথন · ইতিহাসে সেভ হয় না';

  @override
  String compPrivateToYou(String when) {
    return 'শুধু আপনার জন্য · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String get compThinking => 'সঙ্গী ভাবছে';

  @override
  String get compAiRestingTitle => 'AI এখন বিশ্রাম নিচ্ছে';

  @override
  String get compAiRestingBody =>
      'ওটা একটা নির্দিষ্ট উত্তর ছিল, AI-এর নয়। আপনার মেসেজ সেভ করা আছে। এক-দুই মিনিট পরে আবার চেষ্টা করুন।';

  @override
  String get compCouldNotReplyTitle => 'সঙ্গী উত্তর দিতে পারেনি';

  @override
  String get compCouldNotReplyBody =>
      'আপনার মেসেজ সেভ করা আছে। আবার চেষ্টা করুন, বা পরে ফিরে আসুন।';

  @override
  String get compRetry => 'আবার চেষ্টা';

  @override
  String get compEmptyBody =>
      'টাইপ করুন, বা ভয়েস ব্যবহার করুন। সুবিধা হলে নিচে থেকে একটা শুরুর বিষয় বেছে নিন।';

  @override
  String get compSafetyFirst => 'আগে নিরাপত্তা';

  @override
  String get compFixedReply => 'নির্দিষ্ট উত্তর · AI পাওয়া যায়নি';

  @override
  String get compYouSaid => 'আপনি বলেছেন';

  @override
  String get compCompanionSaid => 'সঙ্গী বলেছে';

  @override
  String get compConsentTitle => 'AI-কে আপনার মেসেজ পড়ার অনুমতি দেবেন?';

  @override
  String get compConsentBody =>
      'আপনি যা লেখেন তা AI দিয়ে প্রসেস করতে সঙ্গীর আপনার অনুমতি দরকার। এটা চলে Mettafy-র নিজের সার্ভারে, কখনো রোগনির্ণয়ের জন্য ব্যবহার হয় না, আর প্রাইভেসিতে গিয়ে যেকোনো সময় এটা বন্ধ করতে পারেন।';

  @override
  String get compSaving => 'সেভ হচ্ছে…';

  @override
  String get compAllowContinue => 'অনুমতি দিয়ে চালিয়ে যান';

  @override
  String get compHelpNow => 'এখনই সাহায্য';

  @override
  String get compMessageField => 'আপনার সঙ্গীকে মেসেজ করুন';

  @override
  String get compSwitchToVoice => 'ভয়েসে যান';

  @override
  String get compShowWholeReply => 'পুরো উত্তর দেখান';

  @override
  String get compSend => 'পাঠান';

  @override
  String get compHistoryPrivacy =>
      'এগুলো শুধু আপনিই দেখতে পান। আপনি কোনো কথোপকথনের সারাংশ শেয়ার করলে তবেই বিশেষজ্ঞরা সেটা দেখতে পান।';

  @override
  String get compConvoActions => 'এই কথোপকথন মুছুন বা শেয়ার করুন';

  @override
  String get compNoConversations => 'কোনো কথোপকথন নেই';

  @override
  String get compNoConversationsBody =>
      'যে কথোপকথনগুলো রাখবেন, সেগুলো এখানে দেখা যাবে। প্রাইভেট কথোপকথন কখনো সেভ হয় না।';

  @override
  String get compAllDeleted => 'সব কথোপকথন মুছে ফেলা হয়েছে';

  @override
  String get compDeleteAllConversations => 'সব কথোপকথন মুছুন';

  @override
  String get compNotSummarised => 'এখনও সারাংশ হয়নি';

  @override
  String get compNotSummarisedBody =>
      'একটা ছোট সারাংশ যোগ করতে কথোপকথনটা খুলে “শেষ করে সারাংশ তৈরি করুন” বেছে নিন।';

  @override
  String get compContinueConversation => 'কথোপকথন চালিয়ে যান';

  @override
  String get compHistoryLoadError => 'আপনার কথোপকথন লোড করা যায়নি';

  @override
  String get compCheckConnection => 'আপনার কানেকশন দেখে আবার চেষ্টা করুন।';

  @override
  String get compConversations => 'কথোপকথন';

  @override
  String get compHistorySubtitle =>
      'আপনি যা নিয়ে কথা বলেছেন তার সারাংশ। যখন খুশি যেকোনোটা মুছে ফেলতে পারেন।';

  @override
  String get compBackToChat => 'চ্যাটে ফিরুন';

  @override
  String get compVoicePreviewTitle => 'ভয়েস মোড প্রিভিউ';

  @override
  String get compPreviewVoiceModes => 'ভয়েস মোডগুলো প্রিভিউ';

  @override
  String get compMinimiseVoice => 'ভয়েস ছোট করুন';

  @override
  String get compVoiceSemantics => 'ভয়েস। AI, চিকিৎসক নয়।';

  @override
  String get compVoice => 'ভয়েস';

  @override
  String get compCaptionsOn => 'ক্যাপশন চালু';

  @override
  String get compCaptionsOff => 'ক্যাপশন বন্ধ';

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
    return 'এখনই সাহায্য নিন · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => 'বরং টাইপ করুন';

  @override
  String get compEndVoice => 'ভয়েস কথোপকথন শেষ করুন';

  @override
  String get compTranscript => 'ট্রান্সক্রিপ্ট';

  @override
  String get compTranscriptNote =>
      'এই কথোপকথনের সঙ্গে সেভ করা। অডিও রাখা হয় না।';

  @override
  String get compYou => 'আপনি';

  @override
  String get compTypeWhatYouWouldSay => 'যা বলতে চান, টাইপ করুন';

  @override
  String get compBackToHome => 'হোমে ফিরুন';

  @override
  String get compAiCompanion => 'AI সঙ্গী';

  @override
  String get compPreviewStates => 'সঙ্গীর অবস্থাগুলো প্রিভিউ';

  @override
  String get compAnAiNotClinician => 'একটা AI, চিকিৎসক নয়';

  @override
  String get compPanelBody =>
      'এটা শোনে আর এরপর কী করা যায় তার ছোট পরামর্শ দেয়। এটা রোগনির্ণয় করতে, ওষুধ লিখতে বা আপনার কেয়ার প্ল্যান বদলাতে পারে না। উত্তরের সঙ্গে সূত্র দেখানো হয়।';

  @override
  String get compGuides => 'গাইড';

  @override
  String get compSummaryOfConversation => 'এই কথোপকথনের AI সারাংশ';

  @override
  String get compSuggestedForYou => 'আপনার জন্য সাজেস্ট করা';

  @override
  String get compPrivacy => 'প্রাইভেসি';

  @override
  String get compPrivateShort => 'ইতিহাসে সেভ হয় না, কোনো সারাংশ রাখা হয় না।';

  @override
  String get compWellbeingDisclaimer =>
      'Mettafy ভালো থাকায় সাহায্য করে। এটা রোগনির্ণয় করে না।';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => 'ভারতীয় ভাষা';

  @override
  String get languageGlobalGroup => 'অন্যান্য ভাষা';

  @override
  String get languageCrisisTitle => 'সংকটের তথ্য স্থানীয়ই থাকে';

  @override
  String languageCrisisBody(String crisisLine) {
    return 'আপনি যে ভাষাই বেছে নিন, এখনই সাহায্য-তে সবসময় $crisisLine আর ভারতের জরুরি পরিষেবা দেখানো হয়।';
  }

  @override
  String get languageAiTitle => 'সঙ্গী আপনার ভাষায় কথা বলে';

  @override
  String get languageAiNote =>
      'আপনি যে ভাষা বেছে নেবেন, সঙ্গী সেই ভাষাতেই উত্তর দেয়। আমরা এটা উন্নত করছি, তাই কিছু উত্তর ইংরেজির চেয়ে একটু সহজ হতে পারে।';

  @override
  String get languageSaveFailed =>
      'এই ডিভাইসে বদলানো হয়েছে। আপনার অ্যাকাউন্টে সেভ করা যায়নি; পরের বার আবার চেষ্টা করা হবে।';

  @override
  String engageWelcomeDay(int day, int total) {
    return '$total দিনের মধ্যে দিন $day';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return '$totalটির মধ্যে $doneটি হয়েছে';
  }

  @override
  String get engageMilestoneThanks => 'ধন্যবাদ';

  @override
  String get engageRecapSee => 'আপনার ইনসাইট দেখুন';

  @override
  String get engageProgrammes => 'প্রোগ্রাম';

  @override
  String get engageProgrammesIntro =>
      'নির্দিষ্ট কয়েক দিন, রোজ কয়েক মিনিট। নিজের গতিতে চলুন: আপনি তৈরি না হওয়া পর্যন্ত প্রতিটি দিন আপনার জন্য অপেক্ষা করে।';

  @override
  String get engageProgrammesExploreBody =>
      'ঘুম, শান্তি আর স্ট্রেসের জন্য গাইড করা দিন।';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return '$days দিন · রোজ $minutes মিনিট';
  }

  @override
  String get engageWhyCheck => 'আপনার সাম্প্রতিক ওয়েলবিইং যাচাই থেকে সুপারিশ';

  @override
  String get engageWhyGoal => 'আপনার বেছে নেওয়া একটি লক্ষ্যের সঙ্গে মেলে';

  @override
  String get engageDraft => 'খসড়া · ক্লিনিক্যাল পর্যালোচনা চলছে';

  @override
  String get engageStart => 'প্রোগ্রাম শুরু করুন';

  @override
  String get engageContinue => 'চালিয়ে যান';

  @override
  String engageProgress(int done, int total) {
    return '$total দিনের মধ্যে $done দিন';
  }

  @override
  String engageDay(int n) {
    return 'দিন $n';
  }

  @override
  String get engageDayOpens => 'আগের দিনের পরে খুলবে';

  @override
  String get engageOpenPractice => 'অনুশীলন খুলুন';

  @override
  String get engageReflectOn => 'ভেবে দেখার জন্য';

  @override
  String engageMarkDone(int n) {
    return 'দিন $n সম্পন্ন করুন';
  }

  @override
  String engageDayDone(int n) {
    return 'দিন $n সম্পন্ন।';
  }

  @override
  String get engageFinished => 'শেষ হয়েছে। যা কাজে লেগেছে, তা সঙ্গে রাখুন।';

  @override
  String get engageStartAgain => 'আবার শুরু করুন';

  @override
  String get engageLeave => 'এই প্রোগ্রাম বন্ধ করুন';

  @override
  String engageLeaveTitle(String title) {
    return '$title বন্ধ করবেন?';
  }

  @override
  String get engageLeaveBody => 'পরে আবার শুরু করলে এটি দিন 1 থেকে শুরু হবে।';

  @override
  String get engageLeaveYes => 'বন্ধ করুন';

  @override
  String engageSwitchTitle(String title) {
    return '$title শুরু করবেন?';
  }

  @override
  String engageSwitchBody(String current) {
    return 'এতে $current বন্ধ হবে। একবারে একটি প্রোগ্রাম রাখলে সবকিছু হালকা থাকে।';
  }

  @override
  String get engageSwitchYes => 'এটি শুরু করুন';

  @override
  String get engageTodayInProgramme => 'আপনার প্রোগ্রামে আজ';

  @override
  String engageTry(String title) {
    return '$title চেষ্টা করুন';
  }

  @override
  String get engageNotNow => 'এখন নয়';

  @override
  String get engageNoProgrammes => 'এখনও কোনো প্রোগ্রাম নেই';

  @override
  String get engageNoProgrammesBody =>
      'পর্যালোচনা হয়ে গেলে নতুন প্রোগ্রাম এখানে দেখা যাবে।';

  @override
  String homeGoodMorning(String name) {
    return 'সুপ্রভাত, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'শুভ দুপুর, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'শুভ সন্ধ্যা, $name';
  }

  @override
  String homeWelcomeName(String name) {
    return 'স্বাগত, $name';
  }

  @override
  String get homeGoodMorningPlain => 'সুপ্রভাত';

  @override
  String get homeGoodAfternoonPlain => 'শুভ দুপুর';

  @override
  String get homeGoodEveningPlain => 'শুভ সন্ধ্যা';

  @override
  String get homeWelcomePlain => 'স্বাগত';

  @override
  String get homeNotifications => 'নোটিফিকেশন';

  @override
  String get homeYourProfile => 'আপনার প্রোফাইল';

  @override
  String get homeWebSubtitleNew =>
      'ছোট ছোট ধাপে Mettafy হয়ে উঠবে আপনার নিজের। যেকোনো ক্রমে করুন।';

  @override
  String get homeWebSubtitle =>
      'আজ আর একটা অ্যাক্টিভিটি বাকি, আর বৃহস্পতিবারের কনসালটেশন নিশ্চিত হয়েছে।';

  @override
  String get homeDailyCheckIn => 'দৈনিক চেক-ইন';

  @override
  String get homeContinueRoutine => 'রুটিন চালিয়ে যান';

  @override
  String get homePreviewStates => 'হোমের অবস্থাগুলো দেখুন';

  @override
  String get homePreviewState => 'হোমের অবস্থা দেখুন';

  @override
  String get homeNotDiagnoseFooter =>
      'Mettafy ভালো থাকায় সাহায্য করে। এটা রোগনির্ণয় করে না।';

  @override
  String get homeSignInToContinue => 'চালিয়ে যেতে সাইন ইন করুন';

  @override
  String get homeLeadNewUser => 'নতুন ইউজার';

  @override
  String get homeLeadReturning => 'ফিরে আসা ইউজার';

  @override
  String get homeLeadIncomplete => 'অসম্পূর্ণ মূল্যায়ন';

  @override
  String get homeLeadCompleted => 'সম্পূর্ণ মূল্যায়ন';

  @override
  String get homeLeadAppointment => 'আসন্ন অ্যাপয়েন্টমেন্ট';

  @override
  String get homeLeadInactive => 'সাম্প্রতিক কোনো অ্যাক্টিভিটি নেই';

  @override
  String get homeLeadReview => 'বিশেষজ্ঞের পরামর্শ নেওয়ার সুপারিশ';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return 'এই সপ্তাহে $total-এর মধ্যে $countটি চেক-ইন';
  }

  @override
  String get homeOverviewEyebrowWide => 'ভালো থাকার ওভারভিউ · এই সপ্তাহ';

  @override
  String get homeThisWeek => 'এই সপ্তাহ';

  @override
  String get homeHeroTitle => 'আরও শান্ত সন্ধ্যা';

  @override
  String homeHeroBodyWide(int count, int days) {
    return 'গত $days দিনের মধ্যে $count দিন আপনি চেক-ইন করেছেন, আর দুই সপ্তাহ আগের চেয়ে এখন মন শান্ত করতে আপনার কম সময় লাগছে।';
  }

  @override
  String homeHeroBody(int count, int days) {
    return 'গত $days দিনের মধ্যে $count দিন আপনি চেক-ইন করেছেন, আর মন শান্ত করতে এখন কম সময় লাগছে।';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$total-এর মধ্যে $count';
  }

  @override
  String get homeStatCheckIns => 'চেক-ইন';

  @override
  String homeMinutes(int minutes) {
    return '$minutes মিনিট';
  }

  @override
  String get homeStatPractice => 'অনুশীলন';

  @override
  String get homeStatAverageSleep => 'গড় ঘুম';

  @override
  String get homeSeeInsights => 'ইনসাইট দেখুন';

  @override
  String get homeFirstStepsTitle => 'এটাকে নিজের করে নিতে তিনটে ছোট ধাপ';

  @override
  String get homeFirstStepsBody => 'যেকোনো ক্রমে করুন, বা পরে ফিরে আসুন।';

  @override
  String get homeFirstStepAccount => 'আপনার অ্যাকাউন্ট তৈরি করুন';

  @override
  String get homeFirstStepCheck => 'ভালো থাকার চেক করুন';

  @override
  String get homeFirstStepBreathing => 'একটা শ্বাসের রিসেট করে দেখুন';

  @override
  String homeStepsDone(int done, int total) {
    return '$totalটি ধাপের মধ্যে $doneটি হয়ে গেছে';
  }

  @override
  String get homeResumeCheckTitle => 'আপনার ভালো থাকার চেক আবার শুরু করুন';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return '$totalটির মধ্যে $answeredটির উত্তর দেওয়া হয়েছে · প্রায় $minutes মিনিট বাকি';
  }

  @override
  String homeAnswered(int answered, int total) {
    return '$totalটির মধ্যে $answeredটির উত্তর দেওয়া হয়েছে';
  }

  @override
  String get homeResumeCheckSaved =>
      'এ পর্যন্ত আপনার উত্তরগুলো আপনার অ্যাকাউন্টে সেভ করা আছে।';

  @override
  String get homeResume => 'আবার শুরু';

  @override
  String get homeResultReadyTitle => 'আপনার ভালো থাকার চেকের ফল তৈরি';

  @override
  String get homeCompletedToday => 'আজ শেষ হয়েছে';

  @override
  String get homeResultReadyBody =>
      'বেশিরভাগ দিক সাধারণ সীমার মধ্যে আছে। শুধু ঘুমের দিকে একটু নজর দেওয়া ভালো।';

  @override
  String get homeScreeningNotDiagnosis =>
      'এটা স্ক্রিনিংয়ের ফল, রোগনির্ণয় নয়।';

  @override
  String get homeViewResults => 'ফলাফল দেখুন';

  @override
  String get homeNoCatchUpTitle => 'পিছিয়ে পড়া পূরণ করার দরকার নেই';

  @override
  String get homeNoCatchUpBody =>
      'কিছুদিন হয়ে গেছে, তাতে কোনো অসুবিধা নেই। কিছুই হারায়নি। মাত্র এক মিনিট দিয়ে শুরু করুন।';

  @override
  String get homeOneMinuteReset => 'এক মিনিটের রিসেট';

  @override
  String get homeLighterPlan => 'হালকা প্ল্যান';

  @override
  String get homeLighterPlanToast => 'আজ শুধু একটা ছোট অ্যাক্টিভিটি রাখা হল';

  @override
  String get homeReviewTitle => 'একজন বিশেষজ্ঞের মতামত কাজে আসতে পারে';

  @override
  String get homeReviewBody =>
      'আপনার সাম্প্রতিক স্ক্রিনিং বলছে, একজন যোগ্য বিশেষজ্ঞের সঙ্গে কথা বলে দেখা ভালো হতে পারে। এটা একটা পরামর্শ, রোগনির্ণয় নয়।';

  @override
  String get homeFindProfessional => 'বিশেষজ্ঞ খুঁজুন';

  @override
  String get homeNotNow => 'এখন না';

  @override
  String get homeToday => 'আজ';

  @override
  String get homeTomorrow => 'আগামীকাল';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days দিন পরে',
      one: '1 দিন পরে',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return 'অ্যাপয়েন্টমেন্ট · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return 'ভিডিও কনসালটেশন · $minutes মিনিট';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · ভিডিও, $minutes মিনিট';
  }

  @override
  String get homeDetails => 'বিস্তারিত';

  @override
  String get homeReschedule => 'সময় বদলান';

  @override
  String get homeJoinOpens => 'শুরুর 10 মিনিট আগে জয়েন করা যাবে।';

  @override
  String get homeAppointmentsEyebrow => 'অ্যাপয়েন্টমেন্ট';

  @override
  String get homeNothingBooked => 'কিছু বুক করা নেই';

  @override
  String get homeNothingBookedBody =>
      'কারও সঙ্গে কথা বলতে চাইলে এখানে সময় খুঁজে নিতে পারেন।';

  @override
  String get homeMoodQuestion => 'এই মুহূর্তে আপনি কেমন আছেন?';

  @override
  String get homeTapToCheckIn => 'চেক-ইন করতে ট্যাপ করুন';

  @override
  String homeCheckInSavedMood(String mood) {
    return 'চেক-ইন সেভ হয়েছে · $mood';
  }

  @override
  String get homeAddDetail => 'বিস্তারিত যোগ করুন';

  @override
  String get homeRoutineLoadError => 'আপনার রুটিন লোড হয়নি';

  @override
  String get homeDailyPlan => 'দৈনিক অ্যাক্টিভিটি প্ল্যান';

  @override
  String get homeTodaysRoutine => 'আজকের রুটিন';

  @override
  String homeDoneCount(int done, int total) {
    return '$totalটির মধ্যে $doneটি হয়েছে';
  }

  @override
  String get homeSeeAll => 'সব দেখুন';

  @override
  String get homeNothingPlanned =>
      'আজ কিছু প্ল্যান করা নেই। বিশ্রামও গুরুত্বপূর্ণ।';

  @override
  String homeRoutineMeta(String slot, int minutes) {
    return '$slot · $minutes মিনিট';
  }

  @override
  String homeRoutineMetaWeb(String slot, int minutes, String category) {
    return '$slot · $minutes মিনিট · $category';
  }

  @override
  String homeRoutineRowLabel(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String homeRoutineSkipped(String meta) {
    return '$meta · বাদ দেওয়া হয়েছে';
  }

  @override
  String get homeReplaceOrSkip => 'বদলান বা বাদ দিন';

  @override
  String get homeNotTodayTitle => 'আজ নয়?';

  @override
  String get homeSwapShorter => 'ছোট কিছু দিয়ে বদলান';

  @override
  String get homeSwappedToast => '3 মিনিটের গ্রাউন্ডিং দিয়ে বদলানো হয়েছে';

  @override
  String get homeSkipKeepWeek => 'আজকের জন্য বাদ দিন';

  @override
  String get homeSkippedToast => 'বাদ দেওয়া হয়েছে। এতে কোনো সমস্যা নেই।';

  @override
  String get homeTalkItThrough => 'কথা বলে দেখুন';

  @override
  String get homeTalkPrompt => 'এ নিয়ে কথা বলতে চান?';

  @override
  String get homeAiCompanion => 'AI সঙ্গী';

  @override
  String get homeHumanSupport => 'মানুষের সহায়তা';

  @override
  String get homeAiNotClinician => 'AI · চিকিৎসক নয়';

  @override
  String get homeCompanionPrompt =>
      'মনে যা-ই থাকুক, এখানে নিজের ভাষায় তা নিয়ে কথা বলতে পারেন।';

  @override
  String get homeContinueConversation => 'কথোপকথন চালিয়ে যান';

  @override
  String get homeTalkByVoice => 'ভয়েসে কথা বলুন';

  @override
  String get homeMoodWeekFew =>
      'আরও কয়েকদিন চেক-ইন করলে আপনার সপ্তাহের ছবিটা স্পষ্ট হবে।';

  @override
  String get homeMoodWeekSteady =>
      'যেদিনগুলো চেক-ইন করেছেন, সেগুলোয় মোটামুটি একই রকম।';

  @override
  String homeMoodWeekRange(String low, String high) {
    return 'সবচেয়ে কম $low, সবচেয়ে বেশি $high।';
  }

  @override
  String get homeMoodMonthFew =>
      'আরও কয়েক সপ্তাহ চেক-ইন করলে আপনার প্রবণতা দেখা যাবে।';

  @override
  String get homeMoodMonthUp => 'গত কয়েক সপ্তাহে ধীরে ধীরে একটু উন্নতি।';

  @override
  String get homeMoodMonthDown => 'কয়েক সপ্তাহ আগের চেয়ে একটু কম।';

  @override
  String get homeMoodMonthSteady => 'গত কয়েক সপ্তাহে মোটামুটি স্থির।';

  @override
  String get homeMoodThisWeek => 'এই সপ্তাহের মুড';

  @override
  String get homeMoodThisMonth => 'এই মাসের মুড';

  @override
  String get homeRangeWeek => 'সপ্তাহ';

  @override
  String get homeRangeMonth => 'মাস';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title। $summary';
  }

  @override
  String get homeAssessmentSummary => 'মূল্যায়নের সারাংশ';

  @override
  String get homeMoodCheckTypical => 'মুড চেক · সাধারণ সীমা';

  @override
  String get homeTodayScreening => 'আজ · স্ক্রিনিং, রোগনির্ণয় নয়';

  @override
  String get homeResultTypicalLabel => 'ফল সাধারণ সীমার মধ্যে';

  @override
  String get homeWellbeingCheck => 'ভালো থাকার চেক';

  @override
  String get homeSleepThisWeek => 'এই সপ্তাহের ঘুম';

  @override
  String get homeSleep => 'ঘুম';

  @override
  String get homeAverage => 'গড়';

  @override
  String homeSleepChartLabel(String average) {
    return 'এই সপ্তাহে প্রতি রাতের ঘুম, আপনার চেক-ইন থেকে। গড় $average।';
  }

  @override
  String homeSleepLongest(String day) {
    return 'সবচেয়ে বেশি $day, আপনার চেক-ইনের উত্তর থেকে।';
  }

  @override
  String get homeSleepEmpty =>
      'আপনার রাতগুলো এখানে দেখতে চেক-ইনে ঘুমের প্রশ্নের উত্তর দিন।';

  @override
  String get homeSupportTitle => 'সহায়তা, যখন আপনি চাইবেন';

  @override
  String get homeSupportBody =>
      'এই সপ্তাহে সময় আছে এমন সাইকিয়াট্রিস্ট, সাইকোলজিস্ট আর কাউন্সেলর।';

  @override
  String get homeNeedHelpNow => 'এই মুহূর্তে সাহায্য দরকার?';

  @override
  String homeContactEmergency(String crisisLine) {
    return 'স্থানীয় জরুরি পরিষেবা বা $crisisLine-এ যোগাযোগ করুন।';
  }

  @override
  String get homeEyebrow => 'হোম';

  @override
  String get homeCheckInSubtitle =>
      'আপনি কেমন আছেন, তা খেয়াল করার জন্য এক মিনিট। শুধু মুড দরকার; বাকি সব ঐচ্ছিক।';

  @override
  String get homeCancel => 'বাতিল';

  @override
  String get homeSaveCheckIn => 'চেক-ইন সেভ করুন';

  @override
  String get homeScaleEnergyQuestion => 'আপনার এনার্জি কেমন?';

  @override
  String get homeEnergyLow => 'কম';

  @override
  String get homeEnergySteady => 'স্থির';

  @override
  String get homeEnergyHigh => 'বেশি';

  @override
  String get homeScaleSleepQuestion => 'কাল রাতে কেমন ঘুম হয়েছে?';

  @override
  String get homeSleepPoorly => 'খারাপ';

  @override
  String get homeSleepLightly => 'হালকা';

  @override
  String get homeSleepOkay => 'ঠিকঠাক';

  @override
  String get homeSleepWell => 'ভালো';

  @override
  String get homeScaleStressQuestion => 'আজ কতটা স্ট্রেস অনুভব করেছেন?';

  @override
  String get homeStressVeryLittle => 'খুব কম';

  @override
  String get homeStressSome => 'কিছুটা';

  @override
  String get homeStressQuiteALot => 'বেশ অনেকটা';

  @override
  String get homeChooseOne => 'একটা বেছে নিন';

  @override
  String get homeOptional => 'ঐচ্ছিক';

  @override
  String get homeNoteLabel => 'কিছু মনে রাখতে চান? (ঐচ্ছিক)';

  @override
  String get homeNoteHint => 'আজকের দিন নিয়ে একটা শব্দ বা কয়েক লাইন';

  @override
  String get homeNoteHelper => 'এই নোট শুধু আপনিই দেখতে পাবেন।';

  @override
  String get homeCheckInPrivacy =>
      'চেক-ইন সময়ের সঙ্গে আপনার প্যাটার্ন খেয়াল করতে সাহায্য করে। এগুলো শুধু আপনার জন্য, আর এগুলো রোগনির্ণয় নয়। যা ইচ্ছে বাদ দিতে পারেন।';

  @override
  String get homeSupportSheetTitle => 'এটা আপনাকে একা সামলাতে হবে না';

  @override
  String get homeSupportSheetBody =>
      'আপনার চেক-ইন সেভ হয়েছে। আপনি যা লিখেছেন, তা সত্যিই খুব কঠিন শোনাচ্ছে। যদি নিজের ক্ষতি করার চিন্তা থেকে কিছু করে ফেলতে পারেন, বা এই মুহূর্তে নিরাপদ না থাকেন, দয়া করে এখনই কারও সঙ্গে কথা বলুন।';

  @override
  String get homeCall => 'কল করুন';

  @override
  String get homeMoreHelp => 'এখনই সাহায্য পাওয়ার আরও উপায়';

  @override
  String get homeBackToHome => 'হোমে ফিরুন';

  @override
  String get homeNotEmergency =>
      'Mettafy জরুরি পরিষেবা নয়, আর চেক-ইন নজরে রাখে না।';

  @override
  String get homeConnectionError => 'আপনার কানেকশন দেখে আবার চেষ্টা করুন।';

  @override
  String get homeMarkAllRead => 'সব পড়া হয়েছে চিহ্নিত করুন';

  @override
  String get homeNotificationSettings => 'নোটিফিকেশন সেটিংস';

  @override
  String get homeNotificationsNew => 'নতুন';

  @override
  String get homeNotificationsEarlier => 'আগের';

  @override
  String get homeAllCaughtUpSentence => 'আপনার সব দেখা হয়ে গেছে।';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'গতবার দেখার পর $countটি নতুন।',
      one: 'গতবার দেখার পর 1টি নতুন।',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title। $body। $when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return 'পড়া হয়নি। $title। $body। $when';
  }

  @override
  String get homeNotificationPrivacy =>
      'নোটিফিকেশনে আপনার লক স্ক্রিনে কখনো ফলাফল, বিশেষজ্ঞের নাম বা কথোপকথনের লেখা দেখানো হয় না।';

  @override
  String get homeFilterAll => 'সব';

  @override
  String get homeFilterUnread => 'পড়া হয়নি';

  @override
  String homeFilterUnreadCount(int count) {
    return 'পড়া হয়নি · $count';
  }

  @override
  String get homeAllCaughtUp => 'আপনার সব দেখা হয়ে গেছে';

  @override
  String get homeAllCaughtUpBody => 'নতুন রিমাইন্ডার আর আপডেট এখানে দেখা যাবে।';

  @override
  String get homeNothingHereYet => 'এখানে এখনও কিছু নেই';

  @override
  String get homeNothingHereYetBody =>
      'রিমাইন্ডার, অ্যাপয়েন্টমেন্টের আপডেট আর আপনার সাপ্তাহিক রিভিউ এখানে দেখা যাবে।';

  @override
  String get homeShowAll => 'সব দেখান';

  @override
  String get homeNotificationsLoadError => 'আপনার নোটিফিকেশন লোড করা যায়নি';

  @override
  String get homeJustNow => 'এইমাত্র';

  @override
  String homeMinutesAgo(int minutes) {
    return '$minutes মিনিট আগে';
  }

  @override
  String homeHoursAgo(int hours) {
    return '$hours ঘণ্টা আগে';
  }

  @override
  String get homeYesterday => 'গতকাল';

  @override
  String get homeSkyNoteWaiting =>
      'গত রাতে আপনি নিজের জন্য যে নোটটি লিখেছিলেন, সেটি নিচে আপনার অপেক্ষায় আছে।';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes মিনিট',
      one: '1 মিনিট',
    );
    return 'এই সপ্তাহে $_temp0 অনুশীলন। প্রতিটি মুহূর্ত যোগ হয়ে চলেছে।';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন',
      one: '1 দিন',
    );
    return 'এই সপ্তাহে আপনি $_temp0 চেক-ইন করেছেন।';
  }

  @override
  String get homeSkyFresh => 'আজ একটা ছোট পদক্ষেপই যথেষ্ট।';

  @override
  String get homeSkyCaredToday => 'আজ আপনি নিজের জন্য সময় বের করেছেন।';

  @override
  String get homeMoodReplyLow =>
      'জানানোর জন্য ধন্যবাদ। আজকের দিনটা ছোট আর কোমল রাখি।';

  @override
  String get homeMoodReplyOkay =>
      'চেক-ইন করার জন্য ধন্যবাদ। আপনার জন্য রইল শান্ত, স্থির কিছু।';

  @override
  String get homeMoodReplyHigh =>
      'খুব ভালো। চলুন, এই অনুভূতিটা আরেকটু ধরে রাখি।';

  @override
  String get homeSupportStripTitle => 'কারও সঙ্গে কথা বলতে চান?';

  @override
  String get homeSupportStripBody =>
      'বিনামূল্যে, গোপনীয় সহায়তা যেকোনো সময় পাওয়া যায়।';

  @override
  String get homeSupportStripAction => 'সহায়তা';

  @override
  String get homeMomentEyebrow => 'আজ আপনার মুহূর্ত';

  @override
  String get homeMomentWhyLow =>
      'ছোট আর স্থির, যখন মন ভারী লাগে। এখানে ঠিক-ভুল বলে কিছু নেই।';

  @override
  String get homeMomentWhyHigh =>
      'থেমে খেয়াল করলে ভালো মুহূর্তগুলো আরও বেশিক্ষণ থাকে।';

  @override
  String get homeMomentDone =>
      'আজকের জন্য হয়ে গেছে। এর বেশি যা হবে, তা বাড়তি পাওনা।';

  @override
  String get homeMomentBegin => 'শুরু করুন';

  @override
  String get homeMomentOtherIdeas => 'আরও আইডিয়া';

  @override
  String get homeMomentFewerIdeas => 'কম আইডিয়া';

  @override
  String get homeMomentOrIfYouPrefer => 'অথবা, আপনি চাইলে';

  @override
  String get homeMomentAllDone =>
      'আজকের পরিকল্পনা শেষ। এর বেশি যা হবে, তা বাড়তি পাওনা।';

  @override
  String get homeMomentExplore => 'অনুশীলনগুলো দেখুন';

  @override
  String get homeSkyTitle => 'আপনার আকাশ';

  @override
  String get homeSkyStay => 'তারাগুলো থেকে যায়। সবসময়।';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'এখন পর্যন্ত যত্নের $countটি মুহূর্ত',
      one: 'এখন পর্যন্ত যত্নের 1টি মুহূর্ত',
      zero: 'আপনার প্রথম তারা মাত্র এক মুহূর্ত দূরে',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return 'প্রতিটি অনুশীলন আর চেক-ইনে একটি করে তারা যোগ হয়। $nextটি তারা হলে একটি নতুন নক্ষত্রমণ্ডল তৈরি হবে।';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি তারা',
      one: '1টি তারা',
    );
    return '$_temp0, যত্নের প্রতিটি মুহূর্তের জন্য একটি';
  }

  @override
  String get homeFollowEyebrow => 'আগের কথার সূত্র ধরে';

  @override
  String get homeFollowBetter => 'ভেবেছিলাম তার চেয়ে ভালো হয়েছে';

  @override
  String get homeFollowStill => 'এখনও মনে ঘুরছে';

  @override
  String get homeFollowTalk => 'এ নিয়ে কথা বলি';

  @override
  String get homeFollowBetterReply =>
      'যতটা ভয় ছিল, তার চেয়ে ভালো হয়েছে জেনে ভালো লাগল। পরের বার মনে রাখার মতো।';

  @override
  String get homeFollowStillReply =>
      'সেটা ঠিক আছে। কয়েক মিনিটের জন্য এটা সরিয়ে রাখলে সাহায্য হতে পারে, অথবা আমরা এ নিয়ে কথা বলতে পারি।';

  @override
  String get homePatternEyebrow => 'আপনার প্যাটার্ন তৈরি হচ্ছে';

  @override
  String get homePatternBadge =>
      'আপনাকে সবচেয়ে বেশি কী সাহায্য করে · শিগগিরই আসছে';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি চেক-ইন',
      one: 'একটি চেক-ইন',
    );
    return 'আর $_temp0 হলেই আপনার প্রথম প্যাটার্ন এখানে দেখা যাবে, যেমন কোন অনুশীলন আপনার সন্ধ্যাগুলো ভালো করে।';
  }

  @override
  String get homePatternReadyTitle => 'আপনার প্রথম প্যাটার্ন তৈরি';

  @override
  String get homePatternReadyBody =>
      'আপনার নিজের চেক-ইন থেকে দেখুন কোন জিনিসগুলো সাধারণত আপনার দিন ভালো করে।';

  @override
  String get homeThoughtEyebrow => 'আজকের ভাবনা';

  @override
  String get homeThoughtAnother => 'আরেকটি ভাবনা';

  @override
  String get homeThought1Head => 'নাম দিলে সামলানো সহজ।';

  @override
  String get homeThought1Body =>
      'কোনো অনুভূতিকে কথায় প্রকাশ করলে সেটা একটু ছোট মনে হতে পারে।';

  @override
  String get homeThought2Head => 'বিশ্রামও কাজেরই অংশ।';

  @override
  String get homeThought2Body => 'এখন একটু থামলেই পরে এগিয়ে চলা যায়।';

  @override
  String get homeThought3Head => 'আপনার শ্বাস সবসময় আপনার সঙ্গে।';

  @override
  String get homeThought3Body =>
      'ধীরে শ্বাস ছাড়লে শরীর শান্ত হতে সাহায্য পায়।';

  @override
  String get homeThought4Head => 'ছোটও গুরুত্বপূর্ণ।';

  @override
  String get homeThought4Body => 'নিজের প্রতি দুই মিনিটের যত্নও যত্নই।';

  @override
  String get homeThought5Head => 'অনুভূতিরা অতিথির মতো।';

  @override
  String get homeThought5Body => 'তারা আসে, কিছুক্ষণ থাকে, তারপর চলে যায়।';

  @override
  String get homeThought6Head => 'নিজের বন্ধু হয়ে উঠুন।';

  @override
  String get homeThought6Body =>
      'আপনার মতো দিন কাটানো কোনো বন্ধুকে আপনি কী বলতেন? সেটাই নিজেকে বলে দেখুন।';

  @override
  String get homeThought7Head => 'একটা ভালো জিনিস খেয়াল করুন।';

  @override
  String get homeThought7Body =>
      'বড় কিছু হতে হবে না। এক কাপ গরম চা, একটা মিষ্টি কথা, এক টুকরো আকাশ।';

  @override
  String get homeNoteEyebrowWrite => 'আগামীকালের আপনার জন্য একটি নোট';

  @override
  String get homeNoteEyebrowRead => 'গত রাতের একটি নোট';

  @override
  String get homeNotePrompt => 'সকালের জন্য একটা কোমল লাইন রেখে যান';

  @override
  String get homeTomorrowNoteHint =>
      'আজকের দিনটা আপনি সামলে নিয়েছেন। ধীরে চলুন।';

  @override
  String get homeNoteSave => 'আগামীকালের জন্য রাখুন';

  @override
  String get homeNoteSaved =>
      'সেভ হয়েছে। ঘুম থেকে উঠলে এটা আপনার অপেক্ষায় থাকবে।';

  @override
  String get homeNoteChange => 'নতুন একটা লিখুন';

  @override
  String homeNoteWritten(String time) {
    return 'আপনি $time-এ লিখেছেন';
  }

  @override
  String get homeNoteNotSaved => 'আপনার নোট সেভ হয়নি। আবার চেষ্টা করুন।';

  @override
  String get homeRhythmTitle => 'কখন একটা আলতো চেক-ইন চান?';

  @override
  String get homeRhythmBody =>
      'শুধু আপনার বেছে নেওয়া সময়ে, দিনে দুবারের বেশি কখনো নয়। সেটিংস-এ যেকোনো সময় বদলাতে পারবেন।';

  @override
  String get homeRhythmMornings => 'সকালে';

  @override
  String get homeRhythmEvenings => 'সন্ধ্যায়';

  @override
  String get homeRhythmBoth => 'দুটোই';

  @override
  String get homeRhythmNotNow => 'এখন নয়';

  @override
  String get homeRhythmSaved =>
      'হয়ে গেছে। সেটিংস-এ যেকোনো সময় সময় বদলাতে পারবেন।';

  @override
  String get homeRhythmOff =>
      'কোনো চেক-ইন নয়। যখনই খুলবেন, Mettafy এখানেই আছে।';

  @override
  String homeCompany(int count) {
    return 'গত এক ঘণ্টায় $count জন Mettafy-র সঙ্গে একটি শান্ত মুহূর্ত কাটিয়েছেন';
  }

  @override
  String get homeWeekMoodDays => 'যেদিনগুলো চেক-ইন করেছেন, সেদিনের মুড';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day: $mood';
  }

  @override
  String get homeWeekNoCheckIn => 'চেক-ইন নেই';

  @override
  String homeTomorrowEyebrow(String day) {
    return 'আগামীকাল · $day';
  }

  @override
  String get homeTomorrowWaits => 'আপনি যখনই প্রস্তুত হবেন, এটি এখানেই থাকবে।';

  @override
  String get insRangeWeek => 'সপ্তাহ';

  @override
  String get insRangeMonth => 'মাস';

  @override
  String get insRangeQuarter => '3 মাস';

  @override
  String get insRangeWeekPhrase => 'এই সপ্তাহে';

  @override
  String get insRangeMonthPhrase => 'গত চার সপ্তাহে';

  @override
  String get insRangeQuarterPhrase => 'গত তিন মাসে';

  @override
  String insPeriod(String start, String end) {
    return '$start থেকে $end';
  }

  @override
  String get insMetricMood => 'মুড';

  @override
  String get insMetricSleep => 'ঘুম';

  @override
  String get insMetricStress => 'স্ট্রেস';

  @override
  String get insMetricEnergy => 'এনার্জি';

  @override
  String get insMetricPractice => 'অনুশীলন';

  @override
  String get insMetricCheckins => 'চেক-ইন';

  @override
  String get insLegendMood => 'মুড, নিজের দেওয়া রেটিং';

  @override
  String get insLegendSleep => 'ঘুম, ঘণ্টা (আনুমানিক)';

  @override
  String get insLegendStress => 'স্ট্রেস, নিজের দেওয়া রেটিং';

  @override
  String get insLegendEnergy => 'এনার্জি, নিজের দেওয়া রেটিং';

  @override
  String get insLegendPractice => 'অনুশীলন, মিনিট';

  @override
  String get insLegendCheckins => 'চেক-ইন';

  @override
  String insMinutes(int count) {
    return '$count মিনিট';
  }

  @override
  String get insCheckedIn => 'চেক-ইন করেছেন';

  @override
  String get insNoCheckIn => 'চেক-ইন নেই';

  @override
  String insDaysOfTotal(int count, int total) {
    return '$total দিনের মধ্যে $count দিন';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$total-এর মধ্যে $count';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return '$hours ঘ $minutes মি';
  }

  @override
  String get insYouAddedNote => 'আপনি একটা নোট যোগ করেছেন।';

  @override
  String get insUsualForming => 'আপনার স্বাভাবিক সীমা এখনও তৈরি হচ্ছে।';

  @override
  String insUsualClose(String value) {
    return 'আপনার স্বাভাবিকের কাছাকাছি ($value)।';
  }

  @override
  String insUsualLower(String value) {
    return 'আপনার স্বাভাবিকের ($value) চেয়ে একটু কম।';
  }

  @override
  String insUsualHigher(String value) {
    return 'আপনার স্বাভাবিকের ($value) চেয়ে একটু বেশি।';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric: $range কোনো এন্ট্রি নেই।';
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
    return '$range $metric। সবচেয়ে কম $low, $lowDay; সবচেয়ে বেশি $high, $highDay। $baseline';
  }

  @override
  String insChartEvent(String day, String note) {
    return '$day, $note';
  }

  @override
  String insChartWithMarkers(String summary, String markers) {
    return '$summary চিহ্নিত: $markers';
  }

  @override
  String get insSeeTrend => 'প্রবণতা দেখুন';

  @override
  String get insFindProfessional => 'বিশেষজ্ঞ খুঁজুন';

  @override
  String get insSignInToContinue => 'চালিয়ে যেতে সাইন ইন করুন';

  @override
  String get insStateReady => 'ডেটাসহ ওভারভিউ';

  @override
  String get insStateLoading => 'লোড হচ্ছে';

  @override
  String get insStateEmpty => 'খালি · এখনও কোনো চেক-ইন নেই';

  @override
  String get insStateInsufficient => 'বেসলাইন তৈরি হচ্ছে · 3টির কম চেক-ইন';

  @override
  String get insStateConsent => 'প্রবণতার জন্য সম্মতি দরকার';

  @override
  String get insStateUpgrade => 'Mettafy Pro দরকার · 3 মাসের ভিউ';

  @override
  String get insStateError => 'এরর';

  @override
  String get insSectionMoodStress => 'মুড আর স্ট্রেস';

  @override
  String get insSectionMoodStressDesc =>
      'গড়, আর কতদিন আপনি নোট যোগ করেছেন (নোটটা কখনো নয়)';

  @override
  String get insSectionSleep => 'ঘুম';

  @override
  String get insSectionSleepDesc =>
      'গড় ঘণ্টা, আর স্বাভাবিকের চেয়ে কম ঘুমের রাত';

  @override
  String get insSectionPractice => 'অনুশীলন আর রুটিন';

  @override
  String get insSectionPracticeDesc => 'সেশন আর মিনিট';

  @override
  String get insSectionCheckins => 'চেক-ইনের নিয়মিততা';

  @override
  String get insSectionCheckinsDesc => 'কতদিন আপনি চেক-ইন করেছেন';

  @override
  String get insSectionNotes => 'আপনার চেক-ইনের নোট';

  @override
  String get insSectionNotesDesc =>
      'ডিফল্টভাবে বন্ধ। আপনি যোগ না করলে নোট গোপনই থাকে';

  @override
  String get insSectionScreenings => 'স্ক্রিনিংয়ের ফলাফল';

  @override
  String get insSectionScreeningsDesc =>
      'শুধু সাম্প্রতিক ফলাফল। স্ক্রিনিংয়ের ফল, রোগনির্ণয় নয়';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary $metric-এর সঙ্গে তুলনা: $reading';
  }

  @override
  String get insLegendUsualRange => 'আপনার স্বাভাবিক সীমা';

  @override
  String get insLegendNoted => 'আপনার লিখে রাখা কিছু';

  @override
  String get insTableUsualForming => 'স্বাভাবিক সীমা এখনও তৈরি হচ্ছে';

  @override
  String get insTableNearUsual => 'স্বাভাবিকের কাছাকাছি';

  @override
  String get insTableAboveUsual => 'স্বাভাবিকের চেয়ে বেশি';

  @override
  String get insTableBelowUsual => 'স্বাভাবিকের চেয়ে কম';

  @override
  String get insTableDay => 'দিন';

  @override
  String get insTableDate => 'তারিখ';

  @override
  String get insTableCompared => 'স্বাভাবিকের সঙ্গে তুলনা';

  @override
  String get insTableNoEntry => 'এন্ট্রি নেই';

  @override
  String get insTableNotEstimated => 'আন্দাজ করা হয়নি';

  @override
  String get insTimeRange => 'সময়সীমা';

  @override
  String get insCaptionWeek => 'এই সপ্তাহ';

  @override
  String get insCaptionMonth => 'গত 4 সপ্তাহ';

  @override
  String get insCaptionQuarter => 'গত 3 মাস';

  @override
  String insOpenTrend(String metric) {
    return '$metric, বিস্তারিত প্রবণতা খুলুন';
  }

  @override
  String insCheckinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি চেক-ইন',
      one: '1টি চেক-ইন',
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
    return 'স্বাভাবিক সীমা তৈরি হচ্ছে · $progress';
  }

  @override
  String get insHeatLess => 'কম';

  @override
  String get insHeatMoreMinutes => 'বেশি মিনিট';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return 'গত $total দিনের মধ্যে $days দিন অনুশীলন';
  }

  @override
  String get insCheckinConsistency => 'চেক-ইনের নিয়মিততা';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return 'গত $total দিনের মধ্যে $days দিন চেক-ইন করেছেন';
  }

  @override
  String get insMissedDaysNote =>
      'কিছুদিন বাদ পড়লে অসুবিধা নেই। প্রবণতা শুধু যা আছে তা-ই ব্যবহার করে, ফাঁক কখনো আন্দাজ দিয়ে ভরায় না।';

  @override
  String get insPersonalGoals => 'ব্যক্তিগত লক্ষ্য';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title: $caption';
  }

  @override
  String get insHowWorkedOut => 'এটা কীভাবে হিসেব করা হয়েছে';

  @override
  String get insHideHowWorkedOut => 'হিসেবের বিবরণ লুকান';

  @override
  String get insFactUsed => 'কী ব্যবহার করা হয়েছে';

  @override
  String get insFactWhen => 'কখন';

  @override
  String get insFactMayMean => 'এর মানে কী হতে পারে';

  @override
  String get insFactCannotTell => 'এটা কী বলতে পারে না';

  @override
  String get insNotNow => 'এখন না';

  @override
  String get insReviewPromptNote =>
      'এটা একটা পরামর্শ, রোগনির্ণয় নয়। আপনি না চাইলে কিছুই শেয়ার করা হয় না।';

  @override
  String get insInsufficientTitle => 'প্রবণতা দেখানোর প্রায় কাছাকাছি';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি চেক-ইন',
      two: 'দুটো চেক-ইন',
      one: 'একটা চেক-ইন',
      zero: 'কোনো চেক-ইন নেই',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আর $countটি',
      one: 'আর একটা',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return 'এ পর্যন্ত $soFar। $more হলেই আন্দাজ ছাড়াই আপনার প্রথম রেখা আঁকতে পারব।';
  }

  @override
  String get insCheckInNow => 'এখনই চেক-ইন করুন';

  @override
  String get insInsufficientNote => 'আমরা কখনো ফাঁক আন্দাজ দিয়ে ভরাই না।';

  @override
  String get insConsentTitle => 'প্রবণতা আর ইনসাইট চালু করুন';

  @override
  String get insConsentBody =>
      'ইনসাইট আপনার নিজের চেক-ইন আর অনুশীলনকে আপনার স্বাভাবিকের সঙ্গে তুলনা করে, আর প্যাটার্ন দেখিয়ে দেয়। কারও সঙ্গে কিছুই শেয়ার করা হয় না।';

  @override
  String get insConsentCta => 'ইনসাইট চালু করুন';

  @override
  String get insConsentNote =>
      'প্রাইভেসি সেটিংসে গিয়ে যেকোনো সময় এটা বন্ধ করতে পারেন।';

  @override
  String get insErrorTitle => 'আপনার ইনসাইট লোড করা যায়নি';

  @override
  String get insErrorBody =>
      'এটা আমাদের দিকের বা কানেকশনের সমস্যা। আপনার ডেটা নিরাপদ আছে।';

  @override
  String get insTryAgain => 'আবার চেষ্টা করুন';

  @override
  String get insErrorNote =>
      'এখনও কাজ করছে না? এখন যে চেক-ইন করবেন, আমরা ফিরলেই সেগুলো যোগ হয়ে যাবে।';

  @override
  String get insEmptyTitle => 'আপনার প্রবণতা এখান থেকে শুরু';

  @override
  String get insEmptyBody =>
      'কয়েকবার চেক-ইন করুন, এই পেজ আপনার নিজের প্যাটার্নে ভরে উঠবে: মুড, ঘুম আর অনুশীলন।';

  @override
  String get insEmptyCta => 'প্রথম চেক-ইন করুন';

  @override
  String get insEmptyNote => 'মোটামুটি দশ সেকেন্ড লাগে।';

  @override
  String insCheckinsDone(int done, int total) {
    return '$totalটির মধ্যে $doneটি চেক-ইন হয়েছে';
  }

  @override
  String get insLoading => 'আপনার ইনসাইট লোড হচ্ছে';

  @override
  String get insStatePickerTitle => 'ইনসাইটের অবস্থা প্রিভিউ';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first আর $second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day: $note';
  }

  @override
  String get insCompareWith => 'তুলনা করুন';

  @override
  String get insUsualFormingTitle => 'আপনার স্বাভাবিক সীমা এখনও তৈরি হচ্ছে';

  @override
  String insUsualFormingBody(String metric) {
    return 'আমরা এটা ঠিক করি $metric-এর 14 দিনের রেটিং থেকে। ততদিন রেখায় শুধু আপনার দেওয়া তথ্যই দেখা যাবে, আর আমরা কোনো তুলনা করি না।';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return 'স্বাভাবিক সীমা: $progress';
  }

  @override
  String insDaysAWeek(String count) {
    return 'সপ্তাহে $count দিন';
  }

  @override
  String insPerWeek(String value) {
    return 'সপ্তাহে $value';
  }

  @override
  String get insComparedWithUsual => 'আপনার স্বাভাবিকের সঙ্গে তুলনা';

  @override
  String get insYourUsual => 'আপনার স্বাভাবিক';

  @override
  String get insUsualExplained =>
      'আপনার স্বাভাবিক হল এই সপ্তাহের আগের চার সপ্তাহে আপনার নিজের এন্ট্রিগুলোর মাঝামাঝি মান।';

  @override
  String get insExplainShows => 'এটা কী দেখায়';

  @override
  String get insExplainNotShow => 'এটা কী দেখায় না';

  @override
  String get insExplainNext => 'এরপর আপনি কী করতে পারেন';

  @override
  String get insThingsNoted => 'আপনার লিখে রাখা বিষয়';

  @override
  String get insNothingNoted =>
      'এই সময়ে কিছু লিখে রাখা হয়নি। যেদিন চেক-ইনে নোট যোগ করবেন, সেই দিনগুলো এখানে আর চার্টে চিহ্নিত হবে; নোটটা গোপনই থাকবে।';

  @override
  String get insKeepItGoing => 'চালিয়ে যান';

  @override
  String get insRelatedActivities => 'সম্পর্কিত অ্যাক্টিভিটি';

  @override
  String insActivityMeta(int minutes, String category) {
    return '$minutes মিনিট · $category';
  }

  @override
  String get insShareView => 'এই ভিউ একজন বিশেষজ্ঞের সঙ্গে শেয়ার করুন';

  @override
  String get insReportWeekly => 'সাপ্তাহিক রিপোর্ট';

  @override
  String get insReportMonthly => 'মাসিক রিপোর্ট';

  @override
  String get insReportQuarterly => 'তিন মাসের সারাংশ';

  @override
  String get insExportCopied =>
      'সারাংশ কপি হয়েছে। এই ভার্সনে PDF এক্সপোর্ট এখনও তৈরি নয়।';

  @override
  String get insQuarterlyUpgradeTitle =>
      'ত্রৈমাসিক রিপোর্ট পাবেন Mettafy Pro-তে';

  @override
  String get insUseMonthlyReport => 'মাসিক রিপোর্ট ব্যবহার করুন';

  @override
  String get insReportLoadFailed => 'আপনার রিপোর্ট লোড করা যায়নি';

  @override
  String get insCheckConnection => 'আপনার কানেকশন দেখে আবার চেষ্টা করুন।';

  @override
  String get insReportLoading => 'আপনার রিপোর্ট লোড হচ্ছে';

  @override
  String get insStatCheckins => 'চেক-ইন';

  @override
  String get insStatPractice => 'অনুশীলন';

  @override
  String get insStatAvgSleep => 'গড় ঘুম';

  @override
  String get insWentWell => 'যা ভালো গেছে';

  @override
  String get insWorthNoticing => 'খেয়াল করার মতো';

  @override
  String get insSuggestionNextWeek => 'পরের সপ্তাহের জন্য পরামর্শ';

  @override
  String get insSuggestion => 'পরামর্শ';

  @override
  String get insUpdateRoutine => 'আমার রুটিন আপডেট করুন';

  @override
  String get insTryIt => 'করে দেখুন';

  @override
  String get insReportFootnote =>
      'আপনার নিজের চেক-ইন আর অ্যাক্টিভিটি থেকে তৈরি। ক্লিনিক্যাল মূল্যায়ন নয়। সাপ্তাহিক, মাসিক আর তিন মাসের রিপোর্ট একই ধাঁচে হয়।';

  @override
  String get insShareWithPro => 'একজন বিশেষজ্ঞের সঙ্গে শেয়ার করুন';

  @override
  String get insShareIntro =>
      'কী থাকবে বেছে নিন। নিচে আপনি সম্মতি না দেওয়া পর্যন্ত কিছুই পাঠানো হবে না, আর পরে অ্যাক্সেস তুলে নিতে পারবেন।';

  @override
  String insSharedWith(String name) {
    return '$name-এর সঙ্গে শেয়ার করা হয়েছে';
  }

  @override
  String get insSharedWithGeneric => 'আপনার বিশেষজ্ঞের সঙ্গে শেয়ার করা হয়েছে';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'উনি শুধু আপনার বেছে নেওয়া $countটি অংশ দেখতে পাবেন, $period সময়ের জন্য।',
      one:
          'উনি শুধু আপনার বেছে নেওয়া 1টি অংশ দেখতে পাবেন, $period সময়ের জন্য।',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => 'তুলে নিন';

  @override
  String get insWithdrawn =>
      'অ্যাক্সেস তুলে নেওয়া হয়েছে। সারাংশ আর শেয়ার করা নেই।';

  @override
  String get insWhatToInclude => 'কী থাকবে';

  @override
  String get insSendTo => 'কাকে পাঠাবেন';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · আপনার কেয়ার টিম';
  }

  @override
  String get insNobodyDownload => 'কাউকে না, আমি ডাউনলোড করে নেব';

  @override
  String get insKeepCopy => 'নিজের জন্য একটা কপি রাখুন';

  @override
  String get insPreviewWhatTheySee => 'উনি কী দেখবেন, প্রিভিউ করুন';

  @override
  String get insPreview => 'প্রিভিউ';

  @override
  String get insChooseOneSection => 'চালিয়ে যেতে অন্তত একটা অংশ বেছে নিন।';

  @override
  String get insShareSummary => 'সারাংশ শেয়ার করুন';

  @override
  String get insExportPdf => 'PDF এক্সপোর্ট';

  @override
  String insConsentAgree(String name) {
    return 'আমি এই সারাংশ $name-এর সঙ্গে শেয়ার করতে সম্মতি দিচ্ছি।';
  }

  @override
  String get insConsentDetail =>
      'উনি শুধু উপরের অংশগুলোই দেখবেন। আমি প্রাইভেসি সেটিংসে গিয়ে যেকোনো সময় অ্যাক্সেস তুলে নিতে পারি।';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => 'টিক দেওয়া';

  @override
  String get insNotChecked => 'টিক দেওয়া নেই';

  @override
  String get insPreviewNotes =>
      'এই সময়ের আপনার চেক-ইনের নোট, পুরোটা দেখানো হবে।';

  @override
  String get insPreviewScreenings =>
      'আপনার সাম্প্রতিক স্ক্রিনিংয়ের ফলাফল। স্ক্রিনিংয়ের ফল, রোগনির্ণয় নয়।';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return '$name সম্মতি দিয়ে নিজের দেওয়া এই তথ্য শেয়ার করেছেন। ক্লিনিক্যাল মূল্যায়ন নয়।';
  }

  @override
  String insNotIncluded(String sections) {
    return 'যা রাখা হয়নি: $sections।';
  }

  @override
  String get insNotIncludedNothing => 'যা রাখা হয়নি: কিছুই বাদ নেই।';

  @override
  String get insTitle => 'ইনসাইট';

  @override
  String get insWhatWeNoticed => 'আমরা যা খেয়াল করেছি';

  @override
  String get insOverviewFootnote =>
      'আপনার নিজের চেক-ইন আর অ্যাক্টিভিটি থেকে তৈরি। ক্লিনিক্যাল মূল্যায়ন নয়।';

  @override
  String get insViewAsChart => 'চার্ট হিসেবে দেখুন';

  @override
  String get insViewAsTable => 'টেবিল হিসেবে দেখুন';

  @override
  String get insDownloadPdf => 'PDF হিসেবে ডাউনলোড করুন';

  @override
  String get insWebSubtitle =>
      'আপনার নিজের প্যাটার্ন, আপনার স্বাভাবিকের সঙ্গে তুলনা করে। আপনার চেক-ইন আর অ্যাক্টিভিটি থেকে তৈরি।';

  @override
  String get insPreviewStates => 'ইনসাইটের অবস্থাগুলো প্রিভিউ';

  @override
  String get insStatCheckinDays => 'চেক-ইনের দিন';

  @override
  String get insStatAverageSleep => 'গড় ঘুম';

  @override
  String get insStatAverageMood => 'গড় মুড, 5-এর মধ্যে';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source। $period।';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period। নিজের কাছে রাখুন, বা আপনার কেয়ার টিমের কারও সঙ্গে শেয়ার করুন।';
  }

  @override
  String get insDownloadPdfShort => 'PDF ডাউনলোড';

  @override
  String get onbTagline => 'দিনে দিনে, আরও স্থির থাকুন';

  @override
  String get onbSplashOpening => 'Mettafy খুলছে';

  @override
  String onbStepOf(int step, int total) {
    return 'ধাপ $step / $total';
  }

  @override
  String get onbBack => 'পিছনে';

  @override
  String get onbSkip => 'বাদ দিন';

  @override
  String get onbContinue => 'চালিয়ে যান';

  @override
  String get onbOptional => 'ঐচ্ছিক';

  @override
  String get onbDone => 'হয়ে গেছে';

  @override
  String get onbWelcomeOrbLabel => 'Mettafy সঙ্গী';

  @override
  String get onbWelcomeBody =>
      'আপনার মনের এক সঙ্গী: চেক-ইন করুন, অনুশীলন করুন, আর যখন চাইবেন একজন বিশেষজ্ঞের কাছে পৌঁছান।';

  @override
  String get onbCreateAccount => 'আপনার অ্যাকাউন্ট তৈরি করুন';

  @override
  String get onbHaveAccount => 'আমার আগে থেকেই অ্যাকাউন্ট আছে';

  @override
  String get onbWelcomeAdultsNote =>
      '18 বছর বা তার বেশি বয়সীদের জন্য। Mettafy আপনার ভালো থাকায় সাহায্য করে, বিশেষজ্ঞের চিকিৎসার বিকল্প নয়।';

  @override
  String get onbProSignInLink => 'বিশেষজ্ঞ সাইন-ইন';

  @override
  String get onbAdminSignInLink => 'অ্যাডমিন সাইন-ইন';

  @override
  String get onbWelcomeStoryTitle =>
      'রোজকার মানসিক ভালো থাকার এক বুদ্ধিমান সঙ্গী';

  @override
  String get onbWelcomeStoryBody =>
      'স্ক্রিনিং, দৈনিক অনুশীলন আর মানুষের যত্ন, এক শান্ত জায়গায়। ফোন, ট্যাবলেট বা কম্পিউটারে ব্যবহার করুন।';

  @override
  String get onbStoryTitle => 'কয়েকটা প্রশ্ন, যাতে এটা আপনার নিজের মনে হয়';

  @override
  String get onbStoryBody =>
      'মোটামুটি পাঁচ মিনিট। যে প্রশ্নের উত্তর দিতে চান না তা বাদ দিন, আর পরে ফোনে আবার শুরু করুন।';

  @override
  String get onbStoryPointPrivate => 'আপনার উত্তর শুধু আপনার জন্য';

  @override
  String get onbStoryPointScreening =>
      'স্ক্রিনিং আপনাকে সাহায্য করে। কখনো রোগনির্ণয় করে না';

  @override
  String get onbStoryPointDevices => 'এখানে শুরু করুন, যেকোনো ডিভাইসে শেষ করুন';

  @override
  String get onbStoryPointTwoStep => 'প্রতিটি সাইন-ইনে দুই-ধাপের যাচাই';

  @override
  String get onbAccountEye => 'অ্যাকাউন্ট';

  @override
  String get onbAccountTitle => 'আপনার অ্যাকাউন্ট তৈরি করুন';

  @override
  String get onbAccountBody =>
      'আপনার ইমেল দিয়েই আপনি সাইন ইন করবেন আর অ্যাকাউন্ট ফেরত পাবেন। আর কেউ এটা দেখতে পায় না।';

  @override
  String get onbAccountCta => 'অ্যাকাউন্ট তৈরি করুন';

  @override
  String get onbAccountErrorTitle => 'আপনার অ্যাকাউন্ট তৈরি করা যায়নি';

  @override
  String get onbFirstNameLabel => 'নামের প্রথম অংশ';

  @override
  String get onbFirstNameHint => 'আপনাকে কী নামে ডাকব?';

  @override
  String get onbEmailLabel => 'ইমেল ঠিকানা';

  @override
  String get onbEmailHint => 'you@example.com';

  @override
  String get onbPasswordLabel => 'পাসওয়ার্ড';

  @override
  String get onbPasswordHint => 'একটা পাসওয়ার্ড বেছে নিন';

  @override
  String get onbPasswordHelper =>
      'অন্তত 12টি অক্ষর। ছোট একটা বাক্যাংশ ভালো কাজ করে।';

  @override
  String get onbNameError => 'আপনাকে কী নামে ডাকব, বলুন';

  @override
  String get onbEmailRequired => 'আপনার ইমেল ঠিকানা লিখুন';

  @override
  String get onbEmailInvalid =>
      'ইমেল ঠিকানাটা দেখে নিন। এটা you@example.com-এর মতো হওয়া উচিত';

  @override
  String get onbPasswordError =>
      'অন্তত 12টি অক্ষর ব্যবহার করুন। ছোট একটা বাক্যাংশ ভালো কাজ করে।';

  @override
  String get onbLoginEye => 'লগ ইন';

  @override
  String get onbLoginTitle => 'আবার স্বাগত';

  @override
  String get onbLoginBody => 'যেখানে থেমেছিলেন, সেখান থেকে শুরু করুন।';

  @override
  String get onbLoginCta => 'লগ ইন';

  @override
  String get onbLoginForgot => 'পাসওয়ার্ড ভুলে গেছেন?';

  @override
  String get onbSignInStoryBody =>
      'যেখানে থেমেছিলেন সেখান থেকে শুরু করুন: আপনার রুটিন, আপনার চেক-ইন আর যা কিছু সেভ করেছেন।';

  @override
  String get onbSignInEmailInvalid => 'ইমেল ঠিকানাটা দেখে নিন';

  @override
  String get onbPasswordRequired => 'আপনার পাসওয়ার্ড লিখুন';

  @override
  String get onbRecoveryCodeError => 'পুরো রিকভারি কোডটা লিখুন';

  @override
  String get onbCodeError => 'আপনার অথেন্টিকেটর অ্যাপের 6টি সংখ্যা লিখুন';

  @override
  String get onbForgotToast =>
      'ওই ইমেলে অ্যাকাউন্ট থাকলে, রিসেট লিংক পাঠানো হচ্ছে।';

  @override
  String get onbProStoryTitle =>
      'আপনার ক্লায়েন্টরা, শুধু ওঁরা যা শেয়ার করতে চেয়েছেন তা নিয়ে';

  @override
  String get onbProStoryBody =>
      'অ্যাপয়েন্টমেন্ট, শেয়ার করা স্ক্রিনিং আর কেয়ার প্ল্যান দেখতে আপনার Mettafy ওয়ার্কস্পেসে সাইন ইন করুন।';

  @override
  String get onbProStoryPointClients =>
      'আপনি কী দেখতে পাবেন, তা ক্লায়েন্টরাই ঠিক করেন';

  @override
  String get onbProStoryPointRecorded => 'প্রতিটি অ্যাক্সেস রেকর্ড করা হয়';

  @override
  String get onbAdminStoryTitle => 'Mettafy নিরাপদে চালান';

  @override
  String get onbAdminStoryBody =>
      'কনটেন্ট, প্রশ্নাবলি, মানুষ আর নীতি। অ্যাডমিনরা কখনো নোট বা কথোপকথনের লেখা দেখতে পান না।';

  @override
  String get onbAdminStoryPointRoles =>
      'ভূমিকা অনুযায়ী অ্যাক্সেস, সার্ভারে প্রয়োগ করা';

  @override
  String get onbAdminStoryPointAudit => 'প্রতিটি কাজ অডিট লগে রেকর্ড করা হয়';

  @override
  String get onbProSignInEye => 'বিশেষজ্ঞ ওয়ার্কস্পেস';

  @override
  String get onbProSignInTitle => 'আপনার ওয়ার্কস্পেসে সাইন ইন করুন';

  @override
  String get onbProSignInBody =>
      'আপনার যাচাই করা কাজের অ্যাকাউন্ট ব্যবহার করুন। আপনার ক্লায়েন্টদের নিরাপদ রাখতে এরপর আরও একটা ধাপ আছে।';

  @override
  String get onbAdminSignInEye => 'প্রশাসন';

  @override
  String get onbAdminSignInTitle => 'অ্যাডমিন কনসোলে সাইন ইন করুন';

  @override
  String get onbAdminSignInBody =>
      'আপনার অ্যাডমিনিস্ট্রেটর অ্যাকাউন্ট ব্যবহার করুন। প্রতিটি সাইন-ইনে এরপর আরও একটা ধাপ আছে।';

  @override
  String get onbSignInErrorTitle => 'হল না';

  @override
  String get onbWorkEmailLabel => 'কাজের ইমেল';

  @override
  String get onbSignInPasswordHint => 'আপনার পাসওয়ার্ড';

  @override
  String get onbNewToMettafy => 'Mettafy-তে নতুন?';

  @override
  String get onbCreateAnAccount => 'অ্যাকাউন্ট তৈরি করুন';

  @override
  String get onbWorkspaceAccountsNote =>
      'যাচাইয়ের পরে Mettafy ওয়ার্কস্পেস অ্যাকাউন্ট তৈরি করে। অ্যাক্সেস দরকার হলে আপনার প্রতিষ্ঠানের অ্যাডমিনিস্ট্রেটরকে বলুন।';

  @override
  String get onbTwoStepTitle => 'দুই-ধাপের যাচাই';

  @override
  String get onbVerifyAndSignIn => 'যাচাই করে সাইন ইন করুন';

  @override
  String get onbUseAuthenticator => 'বরং আমার অথেন্টিকেটর অ্যাপ ব্যবহার করুন';

  @override
  String get onbUseRecoveryCode => 'বরং রিকভারি কোড ব্যবহার করুন';

  @override
  String get onbSecondStepEye => 'দ্বিতীয় ধাপ';

  @override
  String get onbRecoveryTitle => 'রিকভারি কোড লিখুন';

  @override
  String get onbCodeTitle => 'আপনার অ্যাপের কোডটা লিখুন';

  @override
  String get onbRecoveryBody =>
      'যাচাই সেট আপ করার সময় যে রিকভারি কোডগুলো সেভ করেছিলেন, তার একটা ব্যবহার করুন। প্রতিটি কোড একবারই কাজ করে।';

  @override
  String get onbCodeBody =>
      'আপনার অথেন্টিকেটর অ্যাপ খুলে Mettafy-র জন্য দেখানো 6 সংখ্যার কোডটা লিখুন।';

  @override
  String get onbRecoveryCodeLabel => 'রিকভারি কোড';

  @override
  String get onbCodeLabel => '6 সংখ্যার কোড';

  @override
  String get onbAdminTwoStepNote =>
      'অ্যাডমিন অ্যাকাউন্টে সবসময় দুই-ধাপের যাচাই হয়। নতুন ডিভাইস থেকে সাইন ইন করলে তা অডিট লগে রেকর্ড হয়।';

  @override
  String get onbProTwoStepNote =>
      'বিশেষজ্ঞ অ্যাকাউন্টে সবসময় দুই-ধাপের যাচাই হয়, কারণ এগুলো দিয়ে অন্যদের শেয়ার করা তথ্য খোলা হয়।';

  @override
  String get onbAgeEye => 'যোগ্যতা';

  @override
  String get onbAgeTitle => 'আপনার বয়স কি 18 বা তার বেশি?';

  @override
  String get onbAgeBody =>
      'Mettafy প্রাপ্তবয়স্কদের জন্য তৈরি। আমরা একবারই জিজ্ঞেস করি আর শুধু আপনার উত্তরটা রাখি।';

  @override
  String get onbAgeYes => 'হ্যাঁ, আমার বয়স 18 বা তার বেশি';

  @override
  String get onbAgeNo => 'না, আমার বয়স 18-এর কম';

  @override
  String get onbUnderageTitle => 'Mettafy প্রাপ্তবয়স্কদের জন্য তৈরি';

  @override
  String get onbUnderageBody =>
      'জানানোর জন্য ধন্যবাদ। Mettafy 18 বছর বা তার বেশি বয়সীদের জন্য তৈরি, তাই আমরা আপনার জন্য অ্যাকাউন্ট তৈরি করতে পারছি না। আপনি যে তথ্য দিয়েছিলেন, তা আমরা রাখিনি।';

  @override
  String get onbUnderageSupportTitle => 'কথা বলার কেউ, যেকোনো সময়';

  @override
  String get onbUnderageSupportBody =>
      'মন ভারী লাগলে, বিনামূল্যে আর গোপনীয় সহায়তা এখনই পাওয়া যায়।';

  @override
  String get onbGetHelp => 'সাহায্য নিন';

  @override
  String get onbUnderageBackToStart => 'শুরুতে ফিরুন';

  @override
  String get onbUnderageWrongAnswer => 'আমি ভুল উত্তর বেছেছি';

  @override
  String get onbLanguageEye => 'ভাষা';

  @override
  String get onbLanguageTitle => 'কোন ভাষা আপনার কাছে সবচেয়ে স্বাভাবিক?';

  @override
  String get onbLanguageBody => 'সেটিংসে গিয়ে যেকোনো সময় এটা বদলাতে পারেন।';

  @override
  String get onbAccessTitle => 'স্বাচ্ছন্দ্য ও অ্যাক্সেস';

  @override
  String get onbAccessBody => 'এখনই সেট করুন, বা পরে যেকোনো সময় সেটিংসে।';

  @override
  String get onbAccessLargerText => 'বড় লেখা';

  @override
  String get onbAccessLargerTextBody => 'পুরো অ্যাপে বড় অক্ষর';

  @override
  String get onbAccessReduceMotion => 'কম অ্যানিমেশন';

  @override
  String get onbAccessReduceMotionBody => 'কম অ্যানিমেশনসহ শান্ত স্ক্রিন';

  @override
  String get onbAccessCaptions => 'ক্যাপশন আর ট্রান্সক্রিপ্ট';

  @override
  String get onbAccessCaptionsBody => 'প্রতিটি অডিও আর ভিডিও সেশনে দেখানো হয়';

  @override
  String get onbIntroEye => 'এটা কীভাবে কাজ করে';

  @override
  String get onbIntroTitle => 'Mettafy আপনার সঙ্গে কী করতে পারে';

  @override
  String get onbIntroBody => 'চার রকমের সহায়তা, একসঙ্গে বা একটা একটা করে।';

  @override
  String get onbIntroUnderstandTitle => 'আপনি কোথায় আছেন, বুঝুন';

  @override
  String get onbIntroUnderstandBody =>
      'ভালো থাকার ছোট চেক, যা আপনাকে একটা ছবি দেয়, কখনো রোগনির্ণয় নয়।';

  @override
  String get onbIntroPractiseTitle => 'রোজ একটু অনুশীলন করুন';

  @override
  String get onbIntroPractiseBody =>
      'যোগ, শ্বাস, ধ্যান আর ঘুমের সহায়তা, আপনার দিনের মাপে।';

  @override
  String get onbIntroThinkTitle => 'মনের কথা খুলে বলুন';

  @override
  String get onbIntroThinkBody =>
      'যেকোনো সময় কথা বলে বিষয়গুলো ভেবে দেখার জন্য একটা AI সঙ্গী।';

  @override
  String get onbIntroPersonTitle => 'একজন মানুষের কাছে পৌঁছান';

  @override
  String get onbIntroPersonBody =>
      'মানুষের যত্ন চাইলে সাইকিয়াট্রিস্ট, সাইকোলজিস্ট আর কাউন্সেলর।';

  @override
  String get onbGoalsEye => 'আপনার লক্ষ্য';

  @override
  String get onbGoalsTitle => 'আপনি কী আরও বেশি চান?';

  @override
  String get onbGoalsBody =>
      'যতগুলো মেলে বেছে নিন। এর উপর ভিত্তি করে আপনার প্রথম রুটিন তৈরি হবে।';

  @override
  String get onbGoalSleep => 'ভালো ঘুম';

  @override
  String get onbGoalCalm => 'আরও শান্ত থাকা';

  @override
  String get onbGoalStress => 'স্ট্রেস সামলানো';

  @override
  String get onbGoalMood => 'মন ভালো রাখা';

  @override
  String get onbGoalFocus => 'আরও মনোযোগ';

  @override
  String get onbGoalHabit => 'রোজের অভ্যাস তৈরি';

  @override
  String get onbConcernsEye => 'এই মুহূর্তে';

  @override
  String get onbConcernsTitle => 'ইদানীং কিছু কি আপনার মনে ভার হয়ে আছে?';

  @override
  String get onbConcernsBody => 'ঐচ্ছিক। যেগুলো খাটে, বেছে নিন।';

  @override
  String get onbConcernsWhy =>
      'কেন জিজ্ঞেস করছি: এই উত্তরগুলো শুধু পরামর্শ আপনার মতো করে সাজাতে ব্যবহার হয়। এগুলো রোগনির্ণয় নয়, আর আপনি না চাইলে কখনো শেয়ার করা হয় না।';

  @override
  String get onbConcernWindingDown => 'মন শান্ত করতে অসুবিধা';

  @override
  String get onbConcernWorry => 'এমন দুশ্চিন্তা যা থামানো কঠিন';

  @override
  String get onbConcernLowEnergy => 'এনার্জি কম বা মন খারাপ';

  @override
  String get onbConcernLonely => 'একা লাগা';

  @override
  String get onbConcernPressure => 'কাজ বা পড়াশোনার চাপ';

  @override
  String get onbDayEye => 'আপনার দিন';

  @override
  String get onbDayTitle => 'আপনার সাধারণ দিন কেমন কাটে?';

  @override
  String get onbDayBody => 'যাতে পরামর্শগুলো আপনার সুবিধামতো সময়ে আসে।';

  @override
  String get onbDayDesk => 'বেশিরভাগ সময় ডেস্কে';

  @override
  String get onbDayOnFeet => 'দিনের বেশিরভাগ সময় দাঁড়িয়ে বা চলাফেরায়';

  @override
  String get onbDayShifts => 'শিফটে বা অনিয়মিত সময়ে';

  @override
  String get onbDayCaring => 'বাড়িতে অন্যদের দেখাশোনা';

  @override
  String get onbDayStudying => 'পড়াশোনা';

  @override
  String get onbSleepEye => 'ঘুম';

  @override
  String get onbSleepTitle => 'এই মাসে আপনার ঘুম কেমন হয়েছে?';

  @override
  String get onbSleepBody => 'যেটা আপনার সঙ্গে সবচেয়ে বেশি মেলে, বেছে নিন।';

  @override
  String get onbSleepWhy =>
      'ঘুমের উত্তর থেকে আমরা আপনার বিশ্রামের সময় ঠিক করতে পারি। এটা বাদ দিয়ে পরে যোগ করতে পারেন।';

  @override
  String get onbSleepEasily => 'আমি সহজেই ঘুমিয়ে পড়ি';

  @override
  String get onbSleepSlow => 'ঘুম আসতে আমার কিছুটা সময় লাগে';

  @override
  String get onbSleepWakeNight => 'রাতে আমার ঘুম ভেঙে যায়';

  @override
  String get onbSleepWakeEarly => 'আমি খুব তাড়াতাড়ি জেগে যাই';

  @override
  String get onbSleepVaries => 'অনেক বদলায়';

  @override
  String get onbExperienceEye => 'অভিজ্ঞতা';

  @override
  String get onbExperienceTitle => 'আপনি কি যোগ বা ধ্যান করে দেখেছেন?';

  @override
  String get onbExperienceBody =>
      'কোনো নির্দিষ্ট স্তর ঠিক বা ভুল নয়। আপনি যেখানে আছেন, আমরা সেখান থেকেই শুরু করব।';

  @override
  String get onbExperienceNew => 'দুটোতেই নতুন';

  @override
  String get onbExperienceYoga => 'কিছুটা যোগ';

  @override
  String get onbExperienceMeditation => 'কিছুটা ধ্যান';

  @override
  String get onbExperienceRegular => 'আমি নিয়মিত অনুশীলন করি';

  @override
  String get onbExperienceChair => 'আমি বসে বা চেয়ারে অনুশীলন পছন্দ করি';

  @override
  String get onbExperienceChairNote => 'আমরা আগে চেয়ারের বিকল্পগুলো দেব';

  @override
  String get onbPrefsEye => 'পছন্দ';

  @override
  String get onbPrefsTitle => 'কী করতে আপনার ভালো লাগবে?';

  @override
  String get onbPrefsBody =>
      'শুরুতে কয়েকটা বেছে নিন। আপনার রুটিন এগুলোর উপর বেশি ভর দেবে।';

  @override
  String get onbPrefBreathing => 'শ্বাসের ব্যায়াম';

  @override
  String get onbPrefMeditation => 'গাইডেড ধ্যান';

  @override
  String get onbPrefYoga => 'হালকা যোগ';

  @override
  String get onbPrefSleepAudio => 'ঘুমের অডিও';

  @override
  String get onbPrefJournalling => 'জার্নালিংয়ের প্রম্পট';

  @override
  String get onbPrefWalks => 'অল্প হাঁটা';

  @override
  String get onbCheckEye => 'ভালো থাকার চেক';

  @override
  String get onbAssessTitle => 'শুরু করার জন্য একটা ছোট চেক';

  @override
  String get onbAssessBody =>
      'ষোলোটা প্রশ্ন, মোটামুটি পাঁচ মিনিট। এতে আপনি প্রথম একটা ছবি পাবেন আর আপনার প্ল্যান আপনার মতো করে সাজানো হবে।';

  @override
  String get onbAssessCta => 'চেক শুরু করুন';

  @override
  String get onbAssessLater => 'পরে করব';

  @override
  String get onbAssessScreeningTitle => 'একটা স্ক্রিনিং, রোগনির্ণয় নয়';

  @override
  String get onbAssessScreeningBody =>
      'শুধু একজন যোগ্য বিশেষজ্ঞই রোগনির্ণয় করতে পারেন।';

  @override
  String get onbAssessPauseTitle => 'যখন দরকার থামুন';

  @override
  String get onbAssessPauseBody =>
      'আপনার উত্তর সেভ থাকে, আপনি পরে ফিরে আসতে পারেন।';

  @override
  String get onbAssessPrivateTitle => 'শুধু আপনার জন্য';

  @override
  String get onbAssessPrivateBody =>
      'আপনি শেয়ার না করলে কেউ আপনার উত্তর দেখতে পায় না।';

  @override
  String get onbConsentEye => 'সম্মতি ও প্রাইভেসি';

  @override
  String get onbConsentTitle => 'আপনার ডেটা, আপনার সিদ্ধান্ত';

  @override
  String get onbConsentBody =>
      'চেক কাজ করার জন্য প্রথম দুটো দরকার। বাকিগুলো আপনার ইচ্ছে।';

  @override
  String get onbConsentCta => 'সম্মতি দিয়ে চালিয়ে যান';

  @override
  String get onbConsentWhy =>
      'সেটিংসে গিয়ে এর যেকোনোটা বদলাতে পারেন, আর যখন খুশি আপনার ডেটা মুছে ফেলতে পারেন।';

  @override
  String get onbConsentProcess => 'আমার ফলাফল দেখাতে আমার উত্তর প্রসেস করুন';

  @override
  String get onbConsentProcessNote => 'ভালো থাকার চেকের জন্য দরকার';

  @override
  String get onbConsentPersonalise =>
      'পরামর্শ আমার মতো করে সাজাতে আমার উত্তর ব্যবহার করুন';

  @override
  String get onbConsentPersonaliseNote => 'পার্সোনালাইজেশনের জন্য দরকার';

  @override
  String get onbConsentCompanion => 'AI সঙ্গীকে আমার ফলাফলের উল্লেখ করতে দিন';

  @override
  String get onbConsentResearch =>
      'পরিচয়হীন ডেটা দিয়ে Mettafy উন্নত করতে সাহায্য করুন';

  @override
  String get onbConsentNeeded =>
      'ভালো থাকার চেকের জন্য প্রথম দুটো দরকার। চেক ছাড়াও আপনি চালিয়ে যেতে পারেন।';

  @override
  String get onbContinueWithoutCheck => 'চেক ছাড়াই চালিয়ে যান';

  @override
  String get onbMediaConsentTitle => 'ভয়েস আর ভিডিও চেক-ইন';

  @override
  String get onbMediaConsentNote => 'ঐচ্ছিক · আলাদাভাবে জিজ্ঞেস করা হয়';

  @override
  String get onbMediaConsentBody =>
      'এতে পরে ছোট গাইডেড রেকর্ডিং করে দেখতে পারবেন। আপনি শুরু না করা পর্যন্ত কিছুই রেকর্ড হয় না, রেকর্ডিং না থাকলে কিছুই আটকায় না, আর সেটিংসে গিয়ে যেকোনো সময় এই সম্মতি তুলে নিতে পারেন।';

  @override
  String onbQuestionOf(int number, int total) {
    return 'প্রশ্ন $number / $total';
  }

  @override
  String get onbNextQuestion => 'পরের প্রশ্ন';

  @override
  String get onbPauseCheck => 'থামুন, পরে শেষ করুন';

  @override
  String get onbSkipQuestion => 'এই প্রশ্ন বাদ দিন';

  @override
  String get onbFinishCheck => 'চেক শেষ করুন';

  @override
  String get onbCheckPausedToast =>
      'আপনার উত্তর সেভ করা আছে। মূল্যায়ন থেকে যেকোনো সময় চেক আবার শুরু করুন।';

  @override
  String get onbAnalysingTitle => 'আপনার উত্তরগুলো একসঙ্গে গোছানো হচ্ছে';

  @override
  String get onbAnalysingBody =>
      'কয়েক সেকেন্ড লাগবে। আপনার অ্যাকাউন্টের বাইরে কিছুই যায় না।';

  @override
  String get onbAnalysingCta => 'আমার শুরুর ছবি দেখুন';

  @override
  String get onbAnalysingReadyLabel => 'আপনার শুরুর ছবি তৈরি';

  @override
  String get onbAnalysingWorking => 'কাজ চলছে';

  @override
  String get onbAnalysingReady => 'তৈরি';

  @override
  String get onbProfileEye => 'আপনার ভালো থাকার প্রোফাইল';

  @override
  String get onbProfileTitle => 'আপনার শুরুর ছবি';

  @override
  String get onbProfileBody =>
      'আজ আপনি যা বলেছেন তার ভিত্তিতে। এটা স্ক্রিনিং, রোগনির্ণয় নয়।';

  @override
  String get onbProfileUnavailable =>
      'এই মুহূর্তে আপনার চেকের স্কোর বের করা গেল না। মূল্যায়ন থেকে যেকোনো সময় এটা করতে পারেন।';

  @override
  String get onbRecsEye => 'আপনার জন্য সুপারিশ';

  @override
  String get onbRecsTitle => 'আমরা যেখান থেকে শুরু করার পরামর্শ দিই';

  @override
  String get onbRecsBody =>
      'আপনি আমাদের যা বলেছেন, সেখান থেকেই আপনার দৈনিক পরিকল্পনা শুরু হয়। এর প্রতিটি পরামর্শে লেখা থাকে কেন সেটা সেখানে আছে।';

  @override
  String get onbRecsGoalBody =>
      'আপনি এটা বেছে নিয়েছেন। আপনার দৈনিক পরিকল্পনা এটা মাথায় রাখে।';

  @override
  String get onbRecsNoGoals =>
      'আপনি কোনো লক্ষ্য বাছেননি, তাই আপনার পরিকল্পনা একটা হালকা মিশ্রণ দিয়ে শুরু হয়। প্রতিটি পরামর্শে তবুও লেখা থাকে কেন সেটা সেখানে আছে।';

  @override
  String get onbRoutineEye => 'আপনার প্রথম রুটিন';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes মিনিটে এঁটে যাওয়া একটা দিন',
      one: '1 মিনিটে এঁটে যাওয়া একটা দিন',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => 'আপাতত একটা হালকা দিন';

  @override
  String get onbRoutineBody =>
      'যেকোনো দিন যেকোনো কিছু বদলান বা বাদ দিন। হালকা প্ল্যান সবসময় এক ট্যাপ দূরে।';

  @override
  String onbRoutineSlotBody(int minutes) {
    return 'প্রায় $minutes মিনিট';
  }

  @override
  String get onbRoutineCta => 'ঠিক আছে';

  @override
  String get onbRoutineEdit => 'রুটিন এডিট করুন';

  @override
  String get onbRoutineEmpty =>
      'এখনও কিছু প্ল্যান করা নেই। যখন খুশি “আমার ভালো থাকা” থেকে একটা ছোট কিছু যোগ করুন।';

  @override
  String get onbEditRoutineTitle => 'আপনার প্রথম রুটিন এডিট করুন';

  @override
  String get onbEditRoutineBody =>
      'যা কাজে আসে রাখুন। পরে যেকোনো দিন যেকোনো কিছু বদলাতে বা বাদ দিতে পারবেন।';

  @override
  String get onbDoneEye => 'সব তৈরি';

  @override
  String get onbDoneTitleShort => 'আপনি তৈরি';

  @override
  String onbDoneTitle(String name) {
    return 'আপনি তৈরি, $name';
  }

  @override
  String get onbDoneBody =>
      'আপনার রুটিন আজ থেকেই শুরু, আর আপনি যখনই কথা বলতে চাইবেন সঙ্গী এখানে আছে।';

  @override
  String get onbGoHome => 'হোমে যান';

  @override
  String get onbChapterAccount => 'অ্যাকাউন্ট';

  @override
  String get onbChapterAboutYou => 'আপনার সম্পর্কে';

  @override
  String get onbChapterCheck => 'চেক-ইন';

  @override
  String get onbChapterPlan => 'আপনার পরিকল্পনা';

  @override
  String get setupCardTitle => 'Mettafy-কে নিজের করে নিন';

  @override
  String get setupCardBody =>
      'তিনটি ছোট অংশ, যাতে পরামর্শগুলো আপনার মতো হয়। যেকোনো ক্রমে, যখন সুবিধা হয় করুন।';

  @override
  String get setupAboutTime => 'প্রায় 2 মিনিট';

  @override
  String get setupCheckTime => 'প্রায় 5 মিনিট';

  @override
  String get setupRoutineTime => 'প্রায় 1 মিনিট';

  @override
  String setupProgress(int done, int total) {
    return '$total-এর মধ্যে $doneটি সম্পন্ন';
  }

  @override
  String get setupNotNow => 'এখন নয়';

  @override
  String get setupDoneTitle => 'সব প্রস্তুত';

  @override
  String get setupDoneBody =>
      'Mettafy এখন আপনার জানানো তথ্য অনুযায়ী। সেটিংসে যেকোনো সময় বদলাতে পারেন।';

  @override
  String get setupGotIt => 'বুঝেছি';

  @override
  String get setupSaved => 'সংরক্ষিত। আপনার পরামর্শ এখন এটি ব্যবহার করে।';

  @override
  String get profSlotMorning => 'সকাল';

  @override
  String get profSlotMorningDetail => 'হালকা স্ট্রেচ আর একটা চেক-ইন';

  @override
  String get profSlotMidday => 'দুপুর';

  @override
  String get profSlotMiddayDetail => 'ছোট একটা শ্বাসের রিসেট';

  @override
  String get profSlotEvening => 'সন্ধ্যা';

  @override
  String get profSlotEveningDetail => 'আজকের দিনটা কেমন গেল?';

  @override
  String get profSlotWindDown => 'বিশ্রাম';

  @override
  String get profSlotWindDownDetail => 'ঘুমের জন্য বডি স্ক্যান';

  @override
  String get profTopicAppointments => 'অ্যাপয়েন্টমেন্টের রিমাইন্ডার';

  @override
  String get profTopicAppointmentsDetail => 'আগের দিন আর 10 মিনিট আগে';

  @override
  String get profTopicResults => 'ফলাফল তৈরি';

  @override
  String get profTopicResultsDetail =>
      'যখন কোনো চেক বা রিপোর্ট পড়ার জন্য তৈরি';

  @override
  String get profTopicInsights => 'সাপ্তাহিক রিভিউ';

  @override
  String get profTopicInsightsDetail =>
      'রবিবার সন্ধ্যায়, আপনার সপ্তাহের এক ঝলক';

  @override
  String get profTopicCompanion => 'সঙ্গীর চেক-ইন';

  @override
  String get profTopicCompanionDetail =>
      'মাঝে মাঝে কথোপকথন আবার শুরু করার একটা মৃদু ইঙ্গিত';

  @override
  String get profConsentAccountTitle => 'আমার অ্যাকাউন্ট চালানো';

  @override
  String get profConsentAccountBody =>
      'Mettafy যাতে আমার জন্য কাজ করে, তাই আমার প্রোফাইল, চেক-ইন আর ফলাফল সংরক্ষণ করুন।';

  @override
  String get profConsentPersonalisationTitle => 'পরামর্শ আমার মতো করে সাজানো';

  @override
  String get profConsentPersonalisationBody =>
      'রুটিন, পরামর্শ আর প্রবণতা তৈরিতে আমার উত্তর আর অ্যাক্টিভিটি ব্যবহার করুন।';

  @override
  String get profConsentClinicalTitle => 'আমার বিশেষজ্ঞের সঙ্গে শেয়ার';

  @override
  String profConsentClinicalBody(String pro) {
    return 'আমি যে ফলাফল আর সারাংশ বেছে নেব, শুধু বুক করা কনসালটেশনের জন্য $pro-কে তা দেখতে দিন।';
  }

  @override
  String get profConsentAiTitle => 'AI প্রসেসিং';

  @override
  String get profConsentAiBody =>
      'আমাকে উত্তর দেওয়ার জন্য AI সঙ্গীকে আমার ফলাফল আর চেক-ইন পড়তে দিন। এটা চিকিৎসক নয়।';

  @override
  String get profConsentAudioTitle => 'ভয়েস রেকর্ডিং';

  @override
  String get profConsentAudioBody =>
      'ভয়েস চেক-ইনের জন্য আমার ভয়েস রেকর্ড করুন। আমি না চাইলে রাখা হবে না, আর রাখলে 7 দিন পরে মুছে ফেলা হবে।';

  @override
  String get profConsentVideoTitle => 'ভিডিও রেকর্ডিং';

  @override
  String get profConsentVideoBody =>
      'চেক-ইনের জন্য ভিডিও রেকর্ড করুন। শুধু ওই সেশনের জন্য ব্যবহার হয়, আবেগ বোঝার জন্য কখনো বিশ্লেষণ হয় না।';

  @override
  String get profConsentRemindersTitle => 'রিমাইন্ডার';

  @override
  String get profConsentRemindersBody =>
      'আমার রুটিন আর অ্যাপয়েন্টমেন্টের জন্য আমাকে হালকা রিমাইন্ডার পাঠান।';

  @override
  String get profConsentImprovementTitle => 'Mettafy উন্নত করতে সাহায্য';

  @override
  String get profConsentImprovementBody =>
      'গবেষণা আর প্রোডাক্ট উন্নত করতে পরিচয়হীন, একত্রিত ডেটা ব্যবহার করুন। আমার ক্লিনিক্যাল বা মিডিয়া ডেটা দিয়ে কখনো মডেল ট্রেন করা হয় না।';

  @override
  String get profYourProfessional => 'আপনার বিশেষজ্ঞ';

  @override
  String get profViaOnboarding => 'শুরুর ধাপ';

  @override
  String get profViaSettings => 'সেটিংস';

  @override
  String get profViaVoiceCheckIn => 'ভয়েস চেক-ইন';

  @override
  String get profViaBooking => 'বুকিং';

  @override
  String get profViaCompanion => 'সঙ্গী';

  @override
  String get profRetRecordings => 'ভয়েস আর ভিডিও রেকর্ডিং';

  @override
  String get profRetRecordingsKept => 'আপনি না চাইলে রাখা হয় না';

  @override
  String get profRetRecordingsDetail =>
      'রেকর্ডিং রাখলে, 7 দিন পরে তা মুছে ফেলা হয়।';

  @override
  String get profRetConversations => 'সঙ্গীর সঙ্গে কথোপকথন';

  @override
  String get profRetConversationsKept => 'আপনি না মোছা পর্যন্ত';

  @override
  String get profRetConversationsDetail =>
      'যেকোনো সময় একটা বা সবগুলো মুছে ফেলুন।';

  @override
  String get profRetCheckIns => 'চেক-ইন আর মুড';

  @override
  String get profRetWhileOpen => 'আপনার অ্যাকাউন্ট চালু থাকা পর্যন্ত';

  @override
  String get profRetDeletedWithAccount =>
      'আপনার অ্যাকাউন্টের সঙ্গে মুছে ফেলা হয়।';

  @override
  String get profRetScreening => 'স্ক্রিনিংয়ের ফলাফল';

  @override
  String get profRetClinicalNotes => 'ক্লিনিক্যাল নোট';

  @override
  String get profRetClinicalNotesKept => 'আইন অনুযায়ী যতদিন দরকার';

  @override
  String get profRetClinicalNotesDetail =>
      'মেডিক্যাল রেকর্ডের নিয়ম মেনে আপনার বিশেষজ্ঞ লেখেন ও রাখেন।';

  @override
  String get profSeeYou => 'আপনি';

  @override
  String get profSeeYouSees => 'আপনার অ্যাকাউন্টের সব কিছু।';

  @override
  String get profSeePro => 'আপনার বিশেষজ্ঞ';

  @override
  String get profSeeProSees =>
      'বুক করা কনসালটেশনের জন্য আপনি যা শেয়ার করেন, শুধু সেটুকুই। শেয়ার বন্ধ করলেই অ্যাক্সেস শেষ।';

  @override
  String get profSeeProNever =>
      'সঙ্গীর সঙ্গে আপনার কথোপকথন, যদি না আপনি সারাংশ শেয়ার করেন।';

  @override
  String get profSeeAi => 'AI সঙ্গী';

  @override
  String get profSeeAiSees => 'AI প্রসেসিং চালু থাকলে আপনার ফলাফল আর চেক-ইন।';

  @override
  String get profSeeAiNever =>
      'ক্লিনিক্যাল নোট। শেয়ার করা কেয়ার প্ল্যান পড়তে পারে, কিন্তু কখনো বদলাতে পারে না।';

  @override
  String get profSeeAdmins => 'Mettafy-র অ্যাডমিনিস্ট্রেটর';

  @override
  String get profSeeAdminsSees =>
      'তত্ত্বাবধানের জন্য অ্যাকাউন্টের অবস্থা আর নিরাপত্তা ঘটনা।';

  @override
  String get profSeeAdminsNever => 'কোনো নোট, ফলাফল বা কথোপকথনের ভিতরের লেখা।';

  @override
  String get profSeeOthers => 'নিয়োগকর্তা ও অন্যরা';

  @override
  String get profSeeOthersSees => 'আপনার সম্পর্কে কিছুই না।';

  @override
  String get profSeeOthersNever => 'কোনো ব্যক্তিগত ডেটা, কখনো না।';

  @override
  String get profGrantNothing => 'এই মুহূর্তে কিছুই না';

  @override
  String get profGrantCatScreening => 'স্ক্রিনিংয়ের ফলাফল';

  @override
  String get profGrantCatTrends => 'প্রবণতা';

  @override
  String get profGrantCatAiSummaries => 'AI সারাংশ';

  @override
  String get profGrantCatCheckIns => 'চেক-ইন';

  @override
  String get profGoalSleep => 'ভালো ঘুম';

  @override
  String get profGoalCalm => 'আরও শান্ত থাকা';

  @override
  String get profGoalStress => 'স্ট্রেস সামলানো';

  @override
  String get profGoalMood => 'মন ভালো রাখা';

  @override
  String get profGoalFocus => 'আরও মনোযোগ';

  @override
  String get profGoalHabit => 'রোজের অভ্যাস তৈরি';

  @override
  String get profDeviceBrowser => 'এই ব্রাউজার';

  @override
  String get profDevicePhone => 'এই ফোন';

  @override
  String get profDeviceIos => 'এই iPhone বা iPad';

  @override
  String get profDeviceWindows => 'এই Windows কম্পিউটার';

  @override
  String get profDeviceMac => 'এই Mac';

  @override
  String get profDeviceOther => 'এই ডিভাইস';

  @override
  String get profDeviceActiveNow => 'এখন সক্রিয়';

  @override
  String get profTopicAll => 'সব';

  @override
  String get profTopicSleep => 'ঘুম';

  @override
  String get profTopicStress => 'স্ট্রেস';

  @override
  String get profTopicMood => 'মুড';

  @override
  String get profTopicCare => 'যত্ন নেওয়া';

  @override
  String get profTopicPrivacy => 'প্রাইভেসি';

  @override
  String get profGuideSleepTitle => 'মন শান্ত হতে কেন সময় লাগে';

  @override
  String get profGuideSleepSummary =>
      'ঘুমের আগের এক ঘণ্টায় কী হয়, আর তাতে সাহায্য করার তিনটে ছোট উপায়।';

  @override
  String get profGuideSleepBody1 =>
      'শুয়ে পড়ার অনেক আগে থেকেই আপনার শরীর ঘুমের জন্য তৈরি হতে শুরু করে। উজ্জ্বল স্ক্রিন, কাজের মেসেজ আর ব্যস্ত ভাবনা সেই প্রক্রিয়াকে পিছিয়ে দিতে পারে।';

  @override
  String get profGuideSleepBody2 =>
      'বিশ্রামের একটা নির্দিষ্ট সময় ঠিক করুন, তারপর আলো কমিয়ে দিন, আর বিছানায় শুয়ে একটা ছোট বডি স্ক্যান করুন।';

  @override
  String get profGuideSleepBody3 =>
      'ঘুমের সমস্যা কয়েক সপ্তাহ ধরে চললে বা আপনার দিনের উপর প্রভাব ফেললে, একজন বিশেষজ্ঞের সঙ্গে কথা বলুন।';

  @override
  String get profGuideStressTitle => 'স্ট্রেস: এটা কী আর কী সাহায্য করে';

  @override
  String get profGuideStressSummary =>
      'স্ট্রেস একটা স্বাভাবিক প্রতিক্রিয়া। কীভাবে তাড়াতাড়ি এটা খেয়াল করবেন আর কমাবেন, তা এখানে।';

  @override
  String get profGuideStressBody1 =>
      'অল্প সময়ের স্ট্রেস আমাদের কাজ করতে সাহায্য করে। কিন্তু এটা চলতেই থাকলে ঘুম, মুড আর মনোযোগে প্রভাব পড়তে পারে।';

  @override
  String get profGuideStressBody2 =>
      'লম্বা করে শ্বাস ছেড়ে ধীরে শ্বাস নেওয়া, অল্প হাঁটা, বা যা অনুভব করছেন তার নাম দেওয়া কয়েক মিনিটেই এটা কমাতে পারে।';

  @override
  String get profGuideLowTitle => 'মন খারাপের দিন আর কীভাবে সেগুলো সামলাবেন';

  @override
  String get profGuideLowSummary =>
      'যেদিন সব কিছু ভারী লাগে, সেদিনের জন্য ছোট ছোট পদক্ষেপ।';

  @override
  String get profGuideLowBody1 =>
      'মন খারাপের দিনে ছোট লক্ষ্য রাখুন: এক গ্লাস জল, কোনো বন্ধুকে একটা মেসেজ, বাইরে পাঁচ মিনিট।';

  @override
  String get profGuideLowBody2 =>
      'দুই সপ্তাহ বা তার বেশি সময় ধরে বেশিরভাগ দিন মন খারাপ থাকলে, একজন বিশেষজ্ঞ সাহায্য করতে পারেন।';

  @override
  String get profGuideChooseTitle => 'বিশেষজ্ঞ বেছে নেওয়া';

  @override
  String get profGuideChooseSummary =>
      'সাইকিয়াট্রিস্ট, সাইকোলজিস্ট না কাউন্সেলর? কে কী করেন আর কীভাবে বেছে নেবেন।';

  @override
  String get profGuideChooseBody1 =>
      'সাইকিয়াট্রিস্টরা ডাক্তার, যাঁরা রোগনির্ণয় করতে আর ওষুধ লিখতে পারেন। সাইকোলজিস্ট আর কাউন্সেলররা কথা বলে থেরাপি দেন।';

  @override
  String get profGuideChooseBody2 =>
      'ভাষা, দিনের সময় আর মাধ্যম দিয়ে ফিল্টার করতে পারেন, আর যেকোনো সময় বিশেষজ্ঞ বদলাতে পারেন।';

  @override
  String get profGuideScreeningTitle => 'স্ক্রিনিংয়ের ফলের মানে কী';

  @override
  String get profGuideScreeningSummary =>
      'স্ক্রিনিংয়ের ফল কথোপকথন শুরুর একটা জায়গা, রোগনির্ণয় নয়।';

  @override
  String get profGuideScreeningBody1 =>
      'প্রশ্নাবলি দেখায় কোন দিকে নজর দেওয়া দরকার। শুধু একজন যোগ্য বিশেষজ্ঞই রোগনির্ণয় করতে পারেন।';

  @override
  String get profGuideScreeningBody2 =>
      'ফলাফল নিরপেক্ষ সীমায় দেখানো হয়, আর কে দেখবে তা আপনিই ঠিক করেন।';

  @override
  String get profGuideDataTitle => 'আপনার ডেটা, আপনার সিদ্ধান্ত';

  @override
  String get profGuideDataSummary =>
      'Mettafy কী রাখে, কতদিন রাখে, আর কীভাবে আপনি তা নিজের সঙ্গে নিয়ে যেতে পারেন।';

  @override
  String get profGuideDataBody1 =>
      'আপনার ডেটার প্রতিটি ব্যবহারের জন্য আলাদা সম্মতি আছে, আর যেকোনো ঐচ্ছিক সম্মতি বন্ধ করতে পারেন।';

  @override
  String get profGuideDataBody2 =>
      'সেটিংস > প্রাইভেসি আর ডেটা-তে গিয়ে একটা কপি এক্সপোর্ট করুন বা মুছে ফেলার অনুরোধ করুন।';

  @override
  String get profFaqTherapyQ => 'Mettafy কি থেরাপির বিকল্প?';

  @override
  String get profFaqTherapyA =>
      'না। Mettafy রোজকার ভালো থাকায় সাহায্য করে আর যোগ্য বিশেষজ্ঞদের কাছে পৌঁছাতে সাহায্য করে। এটা রোগনির্ণয় বা চিকিৎসা করে না।';

  @override
  String get profFaqClinicianQ => 'AI সঙ্গী কি একজন চিকিৎসক?';

  @override
  String get profFaqClinicianA =>
      'না। সঙ্গী একটা AI। এটা আপনাকে ভাবতে আর অ্যাক্টিভিটি খুঁজে পেতে সাহায্য করতে পারে, আর যখন মানুষের সাহায্য কাজে আসবে তখন আপনাকে তাঁদের কাছে পৌঁছে দেবে।';

  @override
  String get profFaqWatchQ => 'কেউ কি আমার কথোপকথন নজরে রাখে?';

  @override
  String get profFaqWatchA =>
      'কেউ রিয়েল টাইমে আপনার কথোপকথন নজরে রাখে না। Mettafy জরুরি পরিষেবা নয়। জরুরি সাহায্য দরকার হলে, এখনই সাহায্য ব্যবহার করুন।';

  @override
  String get profFaqResultsQ => 'আমার ফলাফল কে দেখতে পায়?';

  @override
  String get profFaqResultsA =>
      'শুধু আপনি, যদি না বুক করা কনসালটেশনের জন্য কোনো বিশেষজ্ঞের সঙ্গে শেয়ার করেন। যেকোনো সময় শেয়ার করা বন্ধ করতে পারেন।';

  @override
  String get profFaqCrisisQ => 'সংকটের সহায়তা কি Pro-র অংশ?';

  @override
  String get profFaqCrisisA =>
      'না। এখনই সাহায্য, ক্রাইসিস লাইন আর গ্রাউন্ডিং ব্যায়াম সবার জন্য, সবসময় বিনামূল্যে।';

  @override
  String get profFaqDeleteQ => 'আমি কীভাবে আমার ডেটা মুছব?';

  @override
  String get profFaqDeleteA =>
      'সেটিংস > প্রাইভেসি আর ডেটা-তে যান। রেকর্ডিং, কথোপকথন আর ফলাফল প্রতিটি এক ধাপেই মোছা যায়, বা আপনি পুরো অ্যাকাউন্ট মুছে ফেলতে পারেন।';

  @override
  String get profProfileTitle => 'প্রোফাইল';

  @override
  String get profSettingsTitle => 'সেটিংস';

  @override
  String get profDisclaimer =>
      'Mettafy ভালো থাকায় সাহায্য করে। এটা রোগনির্ণয় করে না।';

  @override
  String get profResourcesTitle => 'রিসোর্স';

  @override
  String get profResourcesSubtitle => 'গাইড, উত্তর আর যাঁদের ফোন করতে পারেন।';

  @override
  String get profGuidesHeader => 'গাইড';

  @override
  String get profCommonQuestions => 'সাধারণ প্রশ্ন';

  @override
  String profAccountCardLabel(String name) {
    return 'অ্যাকাউন্ট, $name';
  }

  @override
  String get profGroupAccount => 'অ্যাকাউন্ট';

  @override
  String get profPlanProSubtitle =>
      'Mettafy Pro। এখনই সাহায্য সবসময় বিনামূল্যে';

  @override
  String get profPlanFreeSubtitle =>
      'ফ্রি প্ল্যান। এখনই সাহায্য সবসময় বিনামূল্যে';

  @override
  String get profGroupPrivacy => 'প্রাইভেসি';

  @override
  String get profGroupPreferences => 'পছন্দ';

  @override
  String get profAppearance => 'চেহারা';

  @override
  String get profGroupSupport => 'সাপোর্ট';

  @override
  String get profHelpNow => 'এখনই সাহায্য';

  @override
  String get profHelpNowSubtitle =>
      'ক্রাইসিস লাইন আর গ্রাউন্ডিং। সবসময় বিনামূল্যে।';

  @override
  String get profSecAccount => 'অ্যাকাউন্ট';

  @override
  String get profSecAccountSub => 'নাম, ইমেল, সাইন-ইন আর ডিভাইস';

  @override
  String get profSecAccountIntro =>
      'যে তথ্য দিয়ে আপনাকে চেনা যায়, আর যে ডিভাইসগুলোয় সাইন ইন করা আছে।';

  @override
  String get profSecNotifications => 'নোটিফিকেশন';

  @override
  String get profSecNotificationsSub => 'রিমাইন্ডার, নিরিবিলি সময়, সব থামান';

  @override
  String get profSecNotificationsIntro =>
      'Mettafy কখন আপনাকে মনে করাতে পারবে, বেছে নিন। নোটিফিকেশনে লক স্ক্রিনে কখনো ফলাফল, বিশেষজ্ঞের নাম বা কথোপকথনের লেখা দেখানো হয় না।';

  @override
  String get profSecPrivacy => 'প্রাইভেসি আর ডেটা';

  @override
  String get profSecPrivacySub => 'অ্যাক্সেস, এক্সপোর্ট, মোছা আর সংরক্ষণ';

  @override
  String get profSecPrivacyIntro =>
      'আপনার ডেটা আপনার। কী রাখা আছে দেখুন, একটা কপি নিন, বা আমাদের মুছে ফেলতে বলুন।';

  @override
  String get profSecConsents => 'সম্মতি';

  @override
  String get profSecConsentsSub =>
      'কীসে সম্মতি দিয়েছেন, কখন, আর কীভাবে বদলাবেন';

  @override
  String get profSecConsentsIntro =>
      'আপনার ডেটার প্রতিটি ব্যবহারের জন্য আলাদা সম্মতি আছে। ঐচ্ছিকগুলো যেকোনো সময় বন্ধ করা যায়, আর প্রতিটি বদল রেকর্ড করা হয়।';

  @override
  String get profSecAccessibility => 'অ্যাক্সেসিবিলিটি';

  @override
  String get profSecAccessibilitySub =>
      'লেখার মাপ, অ্যানিমেশন, ক্যাপশন, কনট্রাস্ট';

  @override
  String get profSecAccessibilityIntro =>
      'Mettafy পড়া, শোনা আর ব্যবহার করা সহজ করুন। আপনার ডিভাইসের সেটিংসও সবসময় মানা হয়।';

  @override
  String get profSecSubscription => 'সাবস্ক্রিপশন';

  @override
  String get profSecSubscriptionSub =>
      'আপনার প্ল্যান। এখনই সাহায্য সবসময় বিনামূল্যে';

  @override
  String get profSecSubscriptionIntro =>
      'আপনার উপযোগী প্ল্যান বেছে নিন। নিরাপত্তার সহায়তা কখনো কোনো প্ল্যানের অংশ নয়।';

  @override
  String get profSecLanguage => 'ভাষা';

  @override
  String get profSecLanguageSub => 'Mettafy যে ভাষায় কথা বলে';

  @override
  String get profSecLanguageIntro =>
      'যে কনটেন্ট এখনও অনুবাদ হয়নি, তা ইংরেজিতে দেখানো হয়।';

  @override
  String get profSecAppearance => 'চেহারা';

  @override
  String get profSecAppearanceSub => 'লাইট, ডার্ক বা আপনার ডিভাইসের মতো';

  @override
  String get profSecAppearanceIntro =>
      'ডার্ক একটা পূর্ণাঙ্গ থিম, শুধু রং উল্টে দেওয়া নয়।';

  @override
  String get profSecHelp => 'সাহায্য ও আইনি তথ্য';

  @override
  String get profSecHelpSub => 'সাপোর্ট, শর্তাবলি আর প্রাইভেসি নোটিস';

  @override
  String get profSecHelpIntro =>
      'উত্তর, কথা বলার মানুষ, আর যে নথিগুলো Mettafy পরিচালনা করে।';

  @override
  String get profSaveIdle => 'আপনার অ্যাকাউন্টে সেভ করা, প্রতিটি ডিভাইসে।';

  @override
  String get profSaveSaving => 'সেভ হচ্ছে…';

  @override
  String get profSaveSaved => 'আপনার অ্যাকাউন্টে সেভ হয়েছে।';

  @override
  String get profSaveFailed =>
      'এখনও আপনার অ্যাকাউন্টে সেভ হয়নি। এই ডিভাইসে এটা চালু আছে; অনলাইনে ফিরে আবার বদলান।';

  @override
  String get profSearchGuides => 'গাইড খুঁজুন';

  @override
  String get profA11yTextSize => 'লেখার মাপ';

  @override
  String profPercent(int percent) {
    return '$percent%';
  }

  @override
  String profPercentSpoken(int percent) {
    return '$percent শতাংশ';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent%। আপনার ডিভাইসের লেখার মাপ এর উপরে যোগ হয়।';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent% · ডিফল্ট। আপনার ডিভাইসের লেখার মাপ এর উপরে যোগ হয়।';
  }

  @override
  String get profA11yMotion => 'অ্যানিমেশন';

  @override
  String get profA11yReduceMotion => 'কম অ্যানিমেশন';

  @override
  String get profA11yReduceMotionSystem =>
      'আপনার ডিভাইসের সেটিংসে চালু আছে, তাই Mettafy আগে থেকেই স্থির থাকে।';

  @override
  String get profA11yReduceMotionBody =>
      'বারবার চলা অ্যানিমেশন বন্ধ করে আর স্লাইডের বদলে হালকা ফেড দেখায়।';

  @override
  String get profA11yBreathCount => 'স্ক্রিনে শ্বাস গুনুন';

  @override
  String get profA11yBreathCountBody =>
      'শ্বাসের বৃত্তের পাশে চোখে দেখা যায় এমন একটা গোনা।';

  @override
  String get profA11yHearing => 'শোনা';

  @override
  String get profA11yCaptions => 'ডিফল্টভাবে ক্যাপশন চালু';

  @override
  String get profA11yCaptionsBody =>
      'প্রতিটি ভিডিও সেশন আর কনসালটেশন রেকর্ডিংয়ের জন্য।';

  @override
  String get profA11yTranscripts => 'ট্রান্সক্রিপ্ট দেখান';

  @override
  String get profA11yTranscriptsBody =>
      'প্রতিটি অডিও সেশনের নিচে পড়ার মতো ট্রান্সক্রিপ্ট।';

  @override
  String get profA11ySeeing => 'দেখা ও স্পর্শ';

  @override
  String get profA11yContrast => 'হাই কনট্রাস্ট';

  @override
  String get profA11yContrastBody =>
      'আরও গাঢ় বর্ডার আর লেখা। শুধু রং দিয়ে কখনো কোনো অর্থ বোঝানো হয় না।';

  @override
  String get profA11yHaptics => 'হ্যাপটিক্স';

  @override
  String get profA11yHapticsBody =>
      'শ্বাসের সংকেত আর নিশ্চিতকরণের জন্য হালকা ভাইব্রেশন।';

  @override
  String get profA11yScreenReaders =>
      'Mettafy TalkBack, VoiceOver আর কিবোর্ড দিয়ে চালানোর সঙ্গে কাজ করে। প্রতিটি কন্ট্রোলের একটা লেবেল আর দেখা যায় এমন ফোকাস রিং আছে।';

  @override
  String profA11yPreviewLabel(int percent) {
    return '$percent শতাংশে প্রিভিউ';
  }

  @override
  String get profA11yPreview => 'প্রিভিউ';

  @override
  String get profA11yPreviewTitle => 'আরও শান্ত সন্ধ্যা';

  @override
  String get profA11yPreviewBody =>
      'গত 7 দিনের মধ্যে 5 দিন আপনি চেক-ইন করেছেন, আর মন শান্ত করতে এখন কম সময় লাগছে।';

  @override
  String get profErrorGeneric => 'কিছু একটা সমস্যা হয়েছে। আবার চেষ্টা করুন।';

  @override
  String get profYourDetails => 'আপনার তথ্য';

  @override
  String get profChangePassword => 'পাসওয়ার্ড বদলান';

  @override
  String get profTwoStepSetupTitle => 'দুই-ধাপের যাচাই সেট আপ করুন';

  @override
  String get profNameRequired => 'আপনাকে কী নামে ডাকব, বলুন';

  @override
  String get profDetailsSaved => 'তথ্য সেভ হয়েছে';

  @override
  String get profCallYouLabel => 'আপনাকে কী নামে ডাকব?';

  @override
  String get profFullName => 'পুরো নাম';

  @override
  String get profFullNameHelper =>
      'আপনি যে বিশেষজ্ঞকে বুক করবেন, তাঁকে দেখানো হয়।';

  @override
  String get profChangeEmailNote => 'ইমেল বদলাতে সাপোর্টে যোগাযোগ করুন।';

  @override
  String get profSave => 'সেভ করুন';

  @override
  String get profCurrentPasswordRequired => 'আপনার বর্তমান পাসওয়ার্ড লিখুন';

  @override
  String get profPasswordRule =>
      'অন্তত 12টি অক্ষর। ছোট একটা বাক্যাংশ ভালো কাজ করে।';

  @override
  String get profPasswordsDiffer => 'নতুন পাসওয়ার্ড দুটো মিলছে না';

  @override
  String get profPasswordChanged => 'পাসওয়ার্ড বদলানো হয়েছে';

  @override
  String get profCurrentPassword => 'বর্তমান পাসওয়ার্ড';

  @override
  String get profNewPassword => 'নতুন পাসওয়ার্ড';

  @override
  String get profNewPasswordAgain => 'আবার নতুন পাসওয়ার্ড';

  @override
  String get profCodeRequired => '6 সংখ্যার কোডটা লিখুন';

  @override
  String get profTwoStepOn => 'দুই-ধাপের যাচাই চালু আছে';

  @override
  String get profTwoStepLoadError => 'সেট আপ শুরু করা যায়নি';

  @override
  String get profTwoStepStep1 =>
      '1. একটা অথেন্টিকেটর অ্যাপে (যেমন Google Authenticator বা Microsoft Authenticator) একটা অ্যাকাউন্ট যোগ করুন আর সেটআপ কী লেখার বিকল্প বেছে নিন।';

  @override
  String get profSetupKeyCaption => 'সেটআপ কী · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return 'সেটআপ কী $key';
  }

  @override
  String get profCopySetupKey => 'সেটআপ কী কপি করুন';

  @override
  String get profKeyCopied => 'কী কপি হয়েছে';

  @override
  String get profTwoStepTimeBased =>
      'জিজ্ঞেস করলে \"time based\" বেছে নিন। এই কী গোপন রাখুন।';

  @override
  String get profTwoStepStep2 => '2. অ্যাপে দেখানো 6 সংখ্যার কোডটা লিখুন।';

  @override
  String get profCode => 'কোড';

  @override
  String get profChecking => 'দেখা হচ্ছে…';

  @override
  String get profTurnOn => 'চালু করুন';

  @override
  String get profConsentsLoadError => 'আপনার সম্মতিগুলো লোড করা যায়নি';

  @override
  String get profCheckConnection => 'আপনার কানেকশন দেখে আবার চেষ্টা করুন।';

  @override
  String get profConsentsIntro =>
      'কোনো সম্মতি বন্ধ করলে, এখন থেকে সেই ব্যবহার বন্ধ হয়। যা আগে থেকে সংরক্ষিত আছে তা মোছে না; সেটা প্রাইভেসি আর ডেটা-তে গিয়ে করতে পারেন।';

  @override
  String get profAuditTrail => 'অডিট ট্রেইল';

  @override
  String get profAuditTrailBody =>
      'আপনার নেওয়া প্রতিটি সিদ্ধান্ত, নতুনটা আগে।';

  @override
  String get profShowFewer => 'কম দেখান';

  @override
  String profShowAllChanges(int count) {
    return 'সব $countটি বদল দেখান';
  }

  @override
  String get profConsentOffPersonalisation =>
      'পরামর্শ আর রুটিন আর আপনার মতো করে বদলাবে না, আর প্রবণতা আপডেট হওয়া বন্ধ হবে। আপনার রুটিন যেমন আছে তেমনই থাকবে।';

  @override
  String profConsentOffClinical(String pro) {
    return 'আপনি যা শেয়ার করেছিলেন, $pro আর কিছুই দেখতে পাবেন না। আপনার অ্যাপয়েন্টমেন্ট বুক করাই থাকবে।';
  }

  @override
  String get profConsentOffAi =>
      'সঙ্গী আপনার ফলাফল আর চেক-ইন পড়া বন্ধ করবে। তবে সাধারণভাবে আপনার সঙ্গে কথা বলতে পারবে।';

  @override
  String get profConsentOffAudio =>
      'ভয়েস চেক-ইন পাওয়া যাবে না। আপনি সবসময় টাইপ করতে পারেন।';

  @override
  String get profConsentOffVideo =>
      'ভিডিও চেক-ইন পাওয়া যাবে না। আর কিছু বদলাবে না।';

  @override
  String get profConsentOffReminders =>
      'Mettafy আপনাকে রিমাইন্ডার পাঠানো বন্ধ করবে। বুকিং নিশ্চিতকরণ তবুও ইমেলে আসবে।';

  @override
  String get profConsentOffImprovement =>
      'আপনার পরিচয়হীন ডেটা আর গবেষণা বা Mettafy উন্নত করার জন্য ব্যবহার হবে না।';

  @override
  String profConsentTurnOffTitle(String consent) {
    return '$consent বন্ধ করবেন?';
  }

  @override
  String get profTurnOff => 'বন্ধ করুন';

  @override
  String get profKeepOn => 'চালু রাখুন';

  @override
  String profConsentTurnedOnToast(String consent) {
    return '$consent চালু হয়েছে। আপনার অডিট ট্রেইলে রেকর্ড করা হয়েছে।';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return '$consent বন্ধ হয়েছে। আপনার অডিট ট্রেইলে রেকর্ড করা হয়েছে।';
  }

  @override
  String get profRequired => 'আবশ্যক';

  @override
  String get profStatusOn => 'চালু';

  @override
  String get profStatusOff => 'বন্ধ';

  @override
  String profStatusOnSince(String stamp, String via) {
    return '$stamp থেকে চালু · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return '$stamp থেকে বন্ধ · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return '$consent-এর ইতিহাস লুকান';
  }

  @override
  String profShowHistoryOf(String consent) {
    return '$consent-এর ইতিহাস দেখান';
  }

  @override
  String get profHistory => 'ইতিহাস';

  @override
  String get profConsentRequiredNote =>
      'অ্যাকাউন্ট থাকা পর্যন্ত এটা দরকার। তুলে নিতে চাইলে, প্রাইভেসি আর ডেটা-তে গিয়ে আপনার অ্যাকাউন্ট মুছে ফেলুন।';

  @override
  String get profTurnedOn => 'চালু করা হয়েছে';

  @override
  String get profTurnedOff => 'বন্ধ করা হয়েছে';

  @override
  String profConsentTurnedOn(String consent) {
    return '$consent চালু হয়েছে';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return '$consent বন্ধ হয়েছে';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => 'সব রিমাইন্ডার থামান';

  @override
  String get profPauseAllOn =>
      'আপনি আবার চালু না করা পর্যন্ত থামানো থাকবে। বুকিং নিশ্চিতকরণ তবুও ইমেলে আসবে।';

  @override
  String get profPauseAllOff =>
      'সব রিমাইন্ডার থেকে একটু বিরতি নিন। কিছুই হারাবে না।';

  @override
  String get profRoutineReminders => 'রুটিনের রিমাইন্ডার';

  @override
  String get profRoutineRemindersBody =>
      'দিনের প্রতিটি অংশে একটা করে হালকা রিমাইন্ডার।';

  @override
  String profSlotReminder(String slot) {
    return '$slot-এর রিমাইন্ডার';
  }

  @override
  String get profOtherNotifications => 'অন্যান্য নোটিফিকেশন';

  @override
  String get profQuietHours => 'নিরিবিলি সময়';

  @override
  String get profQuietHoursBody => 'এই সময়ের মধ্যে কোনো রিমাইন্ডার আসবে না।';

  @override
  String get profQuietFrom => 'থেকে';

  @override
  String get profQuietStart => 'নিরিবিলি সময় শুরু';

  @override
  String get profQuietUntil => 'পর্যন্ত';

  @override
  String get profQuietEnd => 'নিরিবিলি সময় শেষ';

  @override
  String get profLockScreenNote =>
      'নোটিফিকেশনে লক স্ক্রিনে কখনো ফলাফল, বিশেষজ্ঞের নাম বা কথোপকথনের লেখা দেখানো হয় না।';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return '$slot-এর রিমাইন্ডারের সময়, $time। বদলান';
  }

  @override
  String get profOwnDataTitle => 'আপনার ডেটা আপনার';

  @override
  String get profOwnDataBody =>
      'বুক করা কনসালটেশনের জন্য আপনি শেয়ার করলে তবেই একজন বিশেষজ্ঞ আপনার ফলাফল দেখতে পান, আর শেয়ার বন্ধ করলে অ্যাক্সেস হারান।';

  @override
  String get profRequestsLoadError => 'আপনার ডেটার অনুরোধগুলো লোড করা যায়নি';

  @override
  String get profYourData => 'আপনার ডেটা';

  @override
  String get profSeeWhatWeHold => 'আমাদের কাছে কী আছে দেখুন';

  @override
  String get profSeeWhatWeHoldSub => 'আপনার অ্যাকাউন্টের প্রতিটি ধরনের ডেটা';

  @override
  String get profManageConsents => 'সম্মতি পরিচালনা করুন';

  @override
  String get profManageConsentsSub =>
      'আপনার ডেটার প্রতিটি ব্যবহার চালু বা বন্ধ করুন';

  @override
  String get profDeleteOneStep => 'এক ধাপে মুছুন';

  @override
  String get profDeleteOneStepBody =>
      'এর প্রতিটি এখনই মুছে যায়, এই ডিভাইস আর আমাদের সার্ভার থেকে।';

  @override
  String get profKeptRecordings => 'রেখে দেওয়া রেকর্ডিং';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary। চেক-ইনের সারাংশ থাকবে';
  }

  @override
  String get profEverySavedConversation => 'প্রতিটি সেভ করা কথোপকথন';

  @override
  String get profEveryResult => 'প্রতিটি ফলাফল';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary। শেয়ার করা কপিগুলোও তুলে নেওয়া হবে';
  }

  @override
  String get profDeletionRequested => 'মুছে ফেলার অনুরোধ করা হয়েছে';

  @override
  String get profDeleteAccountData => 'আমার অ্যাকাউন্ট আর ডেটা মুছুন';

  @override
  String profCancelBefore(String date) {
    return '$date-এর আগে যেকোনো সময় বাতিল করুন';
  }

  @override
  String get profDeleteAccountDataSub =>
      'অনুরোধের 30 দিন পরে সম্পূর্ণ হয়, যদি না আপনি বাতিল করেন';

  @override
  String get profDeleteConfirmTitle => 'আপনার অ্যাকাউন্ট আর ডেটা মুছবেন?';

  @override
  String get profDeleteConfirmBody =>
      'আজ থেকে 30 দিন পরে আমরা আপনার অ্যাকাউন্ট মুছে দেব। তার আগে সাইন ইন করে আপনি তা বাতিল করতে পারেন। এরপর আপনার ডেটা Mettafy থেকে সুরক্ষিত সংরক্ষণে চলে যাবে: একই ইমেল ও পাসওয়ার্ড দিয়ে সাইন ইন করে তা ফিরিয়ে আনুন, অথবা চিরতরে মুছে ফেলতে আমাদের বলুন।';

  @override
  String get profRequestDeletion => 'মুছে ফেলার অনুরোধ করুন';

  @override
  String get profKeepMyAccount => 'আমার অ্যাকাউন্ট রাখুন';

  @override
  String get profDeletionRequestedToast =>
      'মুছে ফেলার অনুরোধ করা হয়েছে। বাতিল করতে 30 দিনের মধ্যে সাইন ইন করুন।';

  @override
  String get profWhatWeHold => 'আমাদের কাছে যা আছে';

  @override
  String get profLoadErrorThis => 'এটা লোড করা যায়নি';

  @override
  String get profWhatWeHoldNote =>
      'ভিতরে কী আছে দেখতে একটা কপি এক্সপোর্ট করুন। এখানকার কিছুই AI মডেল ট্রেন করতে ব্যবহার হয় না।';

  @override
  String get profYourExport => 'আপনার এক্সপোর্ট';

  @override
  String profExportCopied(int kb) {
    return 'আপনার ডেটার একটা কপি (JSON, $kb KB) ক্লিপবোর্ডে আছে। রাখতে চাইলে একটা ফাইলে পেস্ট করুন।';
  }

  @override
  String get profNotIncludedYet => 'এখনও অন্তর্ভুক্ত নয়';

  @override
  String get profDone => 'হয়ে গেছে';

  @override
  String get profExportCopy => 'একটা কপি এক্সপোর্ট করুন';

  @override
  String get profExportCopySub => 'আপনার অ্যাকাউন্টের সব কিছুসহ একটা ফাইল';

  @override
  String get profExportRequested => 'এক্সপোর্টের অনুরোধ করা হয়েছে';

  @override
  String get profExportPreparing => 'আপনার এক্সপোর্ট তৈরি হচ্ছে';

  @override
  String profExportPreparingSub(String date) {
    return '$date-এ অনুরোধ করা হয়েছে। তৈরি কিনা দেখতে ট্যাপ করুন।';
  }

  @override
  String get profCancel => 'বাতিল';

  @override
  String get profCancelExport => 'এক্সপোর্ট বাতিল করুন';

  @override
  String get profExportCancelled => 'এক্সপোর্ট বাতিল হয়েছে';

  @override
  String get profExportReady => 'আপনার এক্সপোর্ট তৈরি';

  @override
  String get profExportAvailable7 => '7 দিন পাওয়া যাবে';

  @override
  String profExportAvailableUntil(String date) {
    return '$date পর্যন্ত পাওয়া যাবে';
  }

  @override
  String get profRemove => 'সরান';

  @override
  String get profRemoveExport => 'এই এক্সপোর্ট সরান';

  @override
  String get profExportRemoved => 'এক্সপোর্ট সরানো হয়েছে';

  @override
  String get profDownload => 'ডাউনলোড';

  @override
  String profDeleteWhatTitle(String what) {
    return '$what মুছবেন?';
  }

  @override
  String get profDeleteWhatBody =>
      'এটা আর ফেরানো যাবে না। বাকি সব যেমন আছে তেমনই থাকবে।';

  @override
  String get profDelete => 'মুছুন';

  @override
  String profDeletedToast(String what) {
    return '$what মুছে ফেলা হয়েছে';
  }

  @override
  String get profDeleting => 'মোছা হচ্ছে…';

  @override
  String profDeleteWhatLabel(String what) {
    return '$what মুছুন';
  }

  @override
  String get profDeletionCancelled =>
      'মুছে ফেলা বাতিল হয়েছে। কিছুই সরানো হয়নি।';

  @override
  String profDeletionPendingTitle(String date) {
    return '$date-এ আপনার অ্যাকাউন্ট মুছে ফেলা হবে';
  }

  @override
  String get profDeletionPendingBody =>
      'ততদিন সব আগের মতোই চলবে। মত বদলালে বাতিল করুন।';

  @override
  String get profCancelDeletion => 'মুছে ফেলার অনুরোধ বাতিল করুন';

  @override
  String get profRetentionTitle => 'আমরা কতদিন রাখি';

  @override
  String get profWhoSeesTitle => 'কে কী দেখতে পায়';

  @override
  String profSees(String what) {
    return 'দেখতে পায়: $what';
  }

  @override
  String profNever(String what) {
    return 'কখনো না: $what';
  }

  @override
  String get profNoGrants =>
      'এই মুহূর্তে কোনো বিশেষজ্ঞ আপনার কিছুই দেখতে পান না।';

  @override
  String get profGrantPaused =>
      'থামানো। সম্মতিতে বিশেষজ্ঞদের সঙ্গে শেয়ার বন্ধ আছে';

  @override
  String profGrantSees(String categories) {
    return 'দেখতে পান: $categories';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return 'দেখতে পান: $categories · $date পর্যন্ত';
  }

  @override
  String get profGrantsError =>
      'কার অ্যাক্সেস আছে দেখা যায়নি। আবার চেষ্টা করুন';

  @override
  String get profFreePlan => 'ফ্রি প্ল্যান';

  @override
  String profSince(String date) {
    return '$date থেকে';
  }

  @override
  String get profEditProfile => 'প্রোফাইল এডিট করুন';

  @override
  String get profPrivacyButton => 'প্রাইভেসি';

  @override
  String get profYourGoals => 'আপনার লক্ষ্য';

  @override
  String get profEdit => 'এডিট';

  @override
  String get profGoalsBody =>
      'এগুলোর ভিত্তিতে আপনার রুটিন আর পরামর্শ তৈরি হয়।';

  @override
  String get profGoalsEmpty =>
      'কোনো লক্ষ্য বাছা হয়নি। একটা বেছে না নেওয়া পর্যন্ত পরামর্শ সাধারণ থাকবে।';

  @override
  String get profGoalsSheetTitle => 'আপনি কী আরও বেশি চান?';

  @override
  String get profGoalsSheetBody =>
      'যতগুলো মেলে বেছে নিন। এর ভিত্তিতে আপনার রুটিন তৈরি হয়।';

  @override
  String get profYourCare => 'আপনার যত্ন';

  @override
  String get profAppointments => 'অ্যাপয়েন্টমেন্ট';

  @override
  String get profNothingBooked => 'কিছু বুক করা নেই';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day, $time, $name-এর সঙ্গে';
  }

  @override
  String get profCarePlan => 'কেয়ার প্ল্যান';

  @override
  String get profCarePlanNone =>
      'কনসালটেশনের পরে আপনার বিশেষজ্ঞ একটা শেয়ার করতে পারেন';

  @override
  String profSharedBy(String name) {
    return '$name শেয়ার করেছেন';
  }

  @override
  String get profFindProfessional => 'বিশেষজ্ঞ খুঁজুন';

  @override
  String get profFindProfessionalSub =>
      'সাইকিয়াট্রিস্ট, সাইকোলজিস্ট আর কাউন্সেলর';

  @override
  String get profMore => 'আরও';

  @override
  String get profResourcesLinkSub => 'গাইড, প্রশ্ন আর ক্রাইসিস লাইন';

  @override
  String get profSettingsLinkSub =>
      'অ্যাকাউন্ট, প্রাইভেসি, নোটিফিকেশন, অ্যাক্সেসিবিলিটি';

  @override
  String get profSignOut => 'সাইন আউট';

  @override
  String get profSignOutTitle => 'Mettafy থেকে সাইন আউট করবেন?';

  @override
  String get profSignOutBody =>
      'সব কিছু আপনার অ্যাকাউন্টে সেভ থাকবে। এখনই সাহায্য সাইন ইন ছাড়াই কাজ করে।';

  @override
  String get profNeedHelpNow => 'এই মুহূর্তে সাহায্য দরকার?';

  @override
  String get profFreeOnEveryPlan => 'সব প্ল্যানে, সবসময় বিনামূল্যে।';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return '$name-এ কল করুন, $number';
  }

  @override
  String get profOpenHelpNow => 'এখনই সাহায্য খুলুন';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title। $minutes মিনিটে পড়া যায়।';
  }

  @override
  String profMinRead(int minutes) {
    return '$minutes মিনিটে পড়া যায়';
  }

  @override
  String get profNotMedicalAdvice => 'সাধারণ তথ্য, চিকিৎসা-পরামর্শ নয়।';

  @override
  String get profClose => 'বন্ধ করুন';

  @override
  String get profNoGuidesTitle => 'এর সঙ্গে কোনো গাইড মেলেনি';

  @override
  String get profNoGuidesBody =>
      'অন্য শব্দ বা বিষয় দিয়ে চেষ্টা করুন। এখনই সাহায্য সবসময় এক ট্যাপ দূরে।';

  @override
  String get profClearSearch => 'সার্চ মুছুন';

  @override
  String get profCancelProTitle => 'Mettafy Pro বাতিল করবেন?';

  @override
  String get profCancelProNoRenew => 'আপনার প্ল্যান রিনিউ হবে না।';

  @override
  String profCancelProBody(String date) {
    return '$date পর্যন্ত Pro চালু থাকবে, তারপর আপনার অ্যাকাউন্ট ফ্রি-তে চলে যাবে। কিছুই মোছা হবে না, আর সংকটে সাহায্য বিনামূল্যেই থাকবে।';
  }

  @override
  String get profKeepPro => 'Pro রাখুন';

  @override
  String get profCancelPro => 'Pro বাতিল করুন';

  @override
  String get profProCancelled => 'Pro বাতিল হয়েছে';

  @override
  String profProCancelledUntil(String date) {
    return 'Pro বাতিল হয়েছে। $date পর্যন্ত চালু থাকবে।';
  }

  @override
  String get profCrisisFreeTitle => 'সংকটে সাহায্য সবসময় বিনামূল্যে';

  @override
  String get profCrisisFreeBody =>
      'এখনই সাহায্য, ক্রাইসিস লাইন আর গ্রাউন্ডিং ব্যায়ামের জন্য কখনো সাবস্ক্রিপশন লাগে না, যেকোনো প্ল্যানে, সাইন ইন করা থাকুক বা না থাকুক। চেক-ইন, আপনার অ্যাপয়েন্টমেন্ট আর ডেটা এক্সপোর্ট বা মোছাও কখনো Pro-র পিছনে আটকে থাকে না।';

  @override
  String profYearlySave(int percent) {
    return 'বার্ষিক · $percent% বাঁচান';
  }

  @override
  String get profYearly => 'বার্ষিক';

  @override
  String get profMonthly => 'মাসিক';

  @override
  String get profPlanFree => 'ফ্রি';

  @override
  String get profPerAlways => 'সবসময়';

  @override
  String get profPerYear => 'বছরে';

  @override
  String get profPerMonth => 'মাসে';

  @override
  String profAboutPerMonth(String amount) {
    return 'মাসে প্রায় $amount';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return 'মাসিকের তুলনায় আপনি $amount বাঁচাচ্ছেন';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return '12 × $monthly-এর তুলনায় আপনি $amount বাঁচাচ্ছেন';
  }

  @override
  String get profPrepaidNote => 'প্রিপেড: এটা নিজে থেকে রিনিউ হয় না।';

  @override
  String get profPaymentsUnavailable => 'এই মুহূর্তে পেমেন্ট করা যাচ্ছে না।';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months মাস যোগ করুন',
      one: '1 মাস যোগ করুন',
    );
    return '$_temp0';
  }

  @override
  String get profGetProYearly => 'বার্ষিক Pro নিন';

  @override
  String get profGetProMonthly => 'মাসিক Pro নিন';

  @override
  String get profConsultSeparate => 'কনসালটেশন আলাদা';

  @override
  String profConsultSubPro(String percent) {
    return 'প্রতি বুকিংয়ে পেমেন্ট। Pro-তে $percent% ছাড়; বিশেষজ্ঞ তবুও তাঁর পুরো ফি পান।';
  }

  @override
  String profConsultSubFree(String percent) {
    return 'যেকোনো প্ল্যানে প্রতি বুকিংয়ে পেমেন্ট। Pro-তে $percent% ছাড়।';
  }

  @override
  String profEndsRenewYearly(String date) {
    return '$date-এ শেষ · বার্ষিক রিনিউ করুন';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return '$date-এ শেষ · মাসিক রিনিউ করুন';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return 'আপনার বেছে নেওয়া মতো, আপনার প্ল্যান $date-এ শেষ হবে।';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months মাস',
      one: '1 মাস',
    );
    return 'রিনিউ করলে $date থেকে $_temp0 যোগ হবে আর কনসালটেশনে $percent% ছাড় থাকবে। যেভাবেই হোক, আপনার সেভ করা কিছুই হারাবে না।';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return 'বার্ষিক রিনিউ · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return 'মাসিক রিনিউ · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return 'বাতিল। $date পর্যন্ত Pro চালু থাকবে, তারপর আপনার অ্যাকাউন্ট ফ্রি-তে চলে যাবে।';
  }

  @override
  String profPaidUntilYearly(String date) {
    return '$date পর্যন্ত পেমেন্ট করা (বার্ষিক প্ল্যান)। এটা নিজে থেকে রিনিউ হয় না; যখন খুশি সময় যোগ করুন।';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return '$date পর্যন্ত পেমেন্ট করা (মাসিক প্ল্যান)। এটা নিজে থেকে রিনিউ হয় না; যখন খুশি সময় যোগ করুন।';
  }

  @override
  String get profBillingHistory => 'বিলিংয়ের ইতিহাস';

  @override
  String get profNoPayments =>
      'এখনও কোনো পেমেন্ট নেই। Pro আর কনসালটেশনের রসিদ এখানে দেখা যাবে।';

  @override
  String profReceipt(String id) {
    return 'রসিদ $id';
  }

  @override
  String get profDemoNoMoney => 'ডেমো, কোনো টাকা লেনদেন হয়নি';

  @override
  String get profStatusPaid => 'পেমেন্ট হয়েছে';

  @override
  String get profStatusRefunded => 'রিফান্ড হয়েছে';

  @override
  String get profStatusFailed => 'ব্যর্থ';

  @override
  String get profStatusPending => 'নিশ্চিত হচ্ছে';

  @override
  String get profYourPlan => 'আপনার প্ল্যান';

  @override
  String get profMoreSupport => 'আরও সহায়তা';

  @override
  String get profProfileWebSubtitle =>
      'আপনার তথ্য, আপনার লক্ষ্য আর আপনার যত্ন সংক্রান্ত সব কিছু।';

  @override
  String get profResourcesWebSubtitle =>
      'চিকিৎসকদের রিভিউ করা গাইড, সাধারণ প্রশ্নের উত্তর, আর যাঁদের ফোন করতে পারেন।';

  @override
  String get profHelpNowAlwaysFree => 'এখনই সাহায্য, সবসময় বিনামূল্যে';

  @override
  String get profSettingsWebSubtitle =>
      'আপনার অ্যাকাউন্ট, আপনার প্রাইভেসি, আর Mettafy আপনার জন্য কীভাবে কাজ করে।';

  @override
  String get profDetailName => 'নাম';

  @override
  String get profDetailEmail => 'ইমেল';

  @override
  String get profDetailPhone => 'ফোন';

  @override
  String get profDetailAge => 'বয়স';

  @override
  String get profNotAdded => 'যোগ করা হয়নি';

  @override
  String get profAgeConfirmed => 'প্রাপ্তবয়স্ক, 18 বা তার বেশি (নিশ্চিত)';

  @override
  String get profAgeNotConfirmed => 'নিশ্চিত নয়';

  @override
  String get profMemberSince => 'সদস্য যবে থেকে';

  @override
  String get profSignInSecurity => 'সাইন-ইন ও সুরক্ষা';

  @override
  String get profTwoStep => 'দুই-ধাপের যাচাই';

  @override
  String get profTwoStepOnBody =>
      'চালু। সাইন ইন করার সময় আমরা আপনার অথেন্টিকেটর অ্যাপের একটা কোড চাই।';

  @override
  String get profTwoStepOffBody =>
      'সাইন ইন করার সময় অথেন্টিকেটর অ্যাপের একটা কোড চাওয়া হবে।';

  @override
  String get profTwoStepOffToast =>
      'দুই-ধাপের যাচাই বন্ধ করতে সাপোর্টে যোগাযোগ করুন। এটা আপনার অ্যাকাউন্টকে আরও নিরাপদ রাখে।';

  @override
  String get profAppLock => 'কিছুক্ষণ ব্যবহার না হলে লক করুন';

  @override
  String get profAppLockBody =>
      '5 মিনিট দূরে থাকার পরে আপনার আঙুলের ছাপ বা PIN চাওয়া হবে।';

  @override
  String get profBlurPreview => 'অ্যাপ সুইচারে লুকান';

  @override
  String get profBlurPreviewBody => 'অ্যাপ বদলানোর সময় Mettafy ঝাপসা করে দিন।';

  @override
  String get profSignedInDevices => 'সাইন ইন করা ডিভাইস';

  @override
  String get profThisDevice => 'এই ডিভাইস';

  @override
  String get profDeleteAccount => 'অ্যাকাউন্ট মুছুন';

  @override
  String get profDeleteAccountSub =>
      'আপনার অ্যাকাউন্ট আর ডেটা মুছে ফেলার অনুরোধ করুন';

  @override
  String get profThemeLight => 'লাইট';

  @override
  String get profThemeLightBody => 'উজ্জ্বল পটভূমি, দিনের বেলার জন্য';

  @override
  String get profThemeDark => 'ডার্ক';

  @override
  String get profThemeDarkBody =>
      'ধাপে ধাপে গাঢ় পটভূমি, রাতে চোখের জন্য আরামদায়ক';

  @override
  String get profThemeMatchDevice => 'আমার ডিভাইসের মতো';

  @override
  String get profThemeMatchDeviceBody =>
      'আপনার ফোন বা কম্পিউটারের সেটিং অনুসরণ করে';

  @override
  String get profThemeSystem => 'সিস্টেম';

  @override
  String profOpensHere(String what) {
    return '$what এখানে খুলবে';
  }

  @override
  String get profGuidesAndQuestions => 'গাইড আর প্রশ্ন';

  @override
  String get profGuidesAndQuestionsSub => 'লেখা, উত্তর আর সংকটের রিসোর্স';

  @override
  String get profContactSupport => 'সাপোর্টে যোগাযোগ করুন';

  @override
  String get profContactSupportSub =>
      'আমরা সাধারণত এক কাজের দিনের মধ্যে উত্তর দিই';

  @override
  String get profReportProblem => 'সমস্যা জানান';

  @override
  String get profLegal => 'আইনি তথ্য';

  @override
  String get profTerms => 'ব্যবহারের শর্তাবলি';

  @override
  String get profPrivacyNotice => 'প্রাইভেসি নোটিস';

  @override
  String get profClinicalSafety => 'ক্লিনিক্যাল নিরাপত্তা বিবৃতি';

  @override
  String get profLicences => 'ওপেন-সোর্স লাইসেন্স';

  @override
  String profVersion(String version) {
    return 'ভার্সন $version';
  }

  @override
  String get safetyEmergencyServicesName => 'জরুরি পরিষেবা';

  @override
  String get safetyEmergencyServicesDetail =>
      'যদি আপনি এখন বিপদে থাকেন, বা নিজের ক্ষতি করার চিন্তা থেকে কিছু করে ফেলতে পারেন।';

  @override
  String get safetyCrisisLineDetail =>
      'প্রশিক্ষিত কাউন্সেলরদের কাছ থেকে বিনামূল্যে, গোপনীয় সহায়তা, ভারত সরকার পরিচালিত। নিজের ভাষায় কথা বলুন।';

  @override
  String safetyCallNumber(String number) {
    return '$number-এ কল করুন';
  }

  @override
  String get safetyTrustedMessage =>
      'আমি এখন ভালো নেই, কেউ পাশে থাকলে ভালো লাগবে। তুমি কি আমাকে একটা ফোন করতে পারবে, বা একবার আসতে পারবে?';

  @override
  String get safetyCrisisTitle => 'আপনি একা নন';

  @override
  String get safetyCrisisIntro =>
      'এই মুহূর্তে সব কিছু খুব বেশি মনে হলে, একজন মানুষের সঙ্গে যোগাযোগ করুন। ঠিকঠাক শব্দ খোঁজার দরকার নেই, আর সব কিছু ব্যাখ্যা করারও দরকার নেই।';

  @override
  String get safetyCrisisHeader => 'এখনই সাহায্য';

  @override
  String get safetyCrisisClose => 'এখনই সাহায্য বন্ধ করুন';

  @override
  String safetyNumberSemantics(String digits) {
    return 'নম্বর $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action, $name';
  }

  @override
  String get safetyTrustedTitle => 'বিশ্বাসের কারও সঙ্গে কথা বলুন';

  @override
  String get safetyTrustedBody =>
      'কোনো বন্ধু, পরিবারের কেউ, প্রতিবেশী বা সহকর্মী। তাঁদের বলুন আপনাকে ফোন করতে, বা কিছুক্ষণ আপনার সঙ্গে থাকতে।';

  @override
  String get safetyTrustedEyebrow => 'আপনি পাঠাতে পারেন';

  @override
  String safetyQuoted(String text) {
    return '“$text”';
  }

  @override
  String get safetyTrustedCopy => 'এই মেসেজটা কপি করুন';

  @override
  String get safetyTrustedCopied =>
      'মেসেজ কপি হয়েছে। যেকোনো চ্যাটে পেস্ট করুন।';

  @override
  String get safetyGroundTitle => 'একটু সময় নিয়ে নিজেকে স্থির করুন';

  @override
  String get safetyGroundBody =>
      'পাঁচটা জিনিস যা আপনি দেখতে পাচ্ছেন, চারটে যা শুনতে পাচ্ছেন, তিনটে যা ছুঁতে পারছেন। 3 মিনিট, চোখ খোলা রেখে।';

  @override
  String get safetyGroundSemantics =>
      'একটু সময় নিয়ে নিজেকে স্থির করুন। পাঁচ ইন্দ্রিয়, 3 মিনিট।';

  @override
  String get safetyNoteFree =>
      'এখনই সাহায্য সবার জন্য, সব প্ল্যানে বিনামূল্যে। এর জন্য কখনো সাবস্ক্রিপশন লাগে না।';

  @override
  String get safetyNoteNotEmergency =>
      'Mettafy জরুরি পরিষেবা নয়, আর কথোপকথন নজরে রাখে না। ভারতের বাইরে থাকলে, আপনার স্থানীয় জরুরি নম্বরে কল করুন।';

  @override
  String get wellTagBeginner => 'নতুনদের জন্য';

  @override
  String get wellTagGentle => 'হালকা';

  @override
  String get wellTagChair => 'চেয়ার';

  @override
  String get wellTagRestorative => 'আরামদায়ক';

  @override
  String get wellTagMobility => 'নড়াচড়া';

  @override
  String get wellTagMorning => 'সকাল';

  @override
  String get wellTagEvening => 'সন্ধ্যা';

  @override
  String get wellCatYoga => 'যোগ';

  @override
  String get wellCatMeditation => 'ধ্যান';

  @override
  String get wellCatBreathing => 'শ্বাস';

  @override
  String wellStageOwnPace(String step) {
    return '$step। নিজের গতিতে করুন।';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return '$inhale সে শ্বাস নিন · $exhale সে ছাড়ুন';
  }

  @override
  String get wellNeedsYoga =>
      'একটা ম্যাট বা মজবুত চেয়ার, আর হাত ছড়ানোর মতো জায়গা।';

  @override
  String get wellNeedsMeditation =>
      'এমন একটা জায়গা যেখানে আরাম করে বসতে বা শুতে পারেন। হেডফোন থাকলে ভালো।';

  @override
  String get wellNeedsBreathing =>
      'কিছুই না। যেভাবে আরাম লাগে বসুন বা দাঁড়ান।';

  @override
  String get wellNeedsReflection => 'লেখার জন্য কিছু, বা শুধু আপনার ভাবনা।';

  @override
  String get wellNeedsOther =>
      'বিশেষ কিছু না। আপনার জায়গা আর এনার্জি অনুযায়ী মানিয়ে নিন।';

  @override
  String get wellSafetyYoga =>
      'যতটা আরামে পারেন ততটাই নড়াচড়া করুন। কোথাও ব্যথা লাগলে আলগা দিন বা ওই আসনটা বাদ দিন।';

  @override
  String get wellSafetyBreathing =>
      'শ্বাস হালকা রাখুন আর কখনো আটকে রাখবেন না। মাথা ঘোরালে, হালকা লাগলে বা উদ্বেগ বাড়লে থামুন আর স্বাভাবিকভাবে শ্বাস নিন।';

  @override
  String get wellSafetyMeditation =>
      'আপনি চোখ খোলা রাখতে, নড়াচড়া করতে বা যেকোনো সময় থামতে পারেন। ভিতরের দিকে মন দিতে অস্বস্তি হলে, চোখ খোলা রাখার বিকল্পটা করে দেখুন।';

  @override
  String get wellSafetySleep =>
      'ঘুমের সমস্যা যদি কয়েক সপ্তাহ ধরে চলে বা আপনার দিনের উপর প্রভাব ফেলে, একজন বিশেষজ্ঞের সঙ্গে কথা বলা ভালো।';

  @override
  String get wellSafetyOther =>
      'আজ আপনার শরীর আর এনার্জি যতটা পারে, সব কিছু সেই অনুযায়ী মানিয়ে নিন।';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf এই অনুশীলন সাধারণ ভালো থাকায় সাহায্য করে, এটা কোনো চিকিৎসা নয়।';
  }

  @override
  String get wellPracticeFallback => 'অনুশীলন';

  @override
  String get wellOfflineNotSaved => 'আপনি অফলাইনে আছেন। ওই বদলটা সেভ হয়নি।';

  @override
  String get wellDurationAny => 'যেকোনো দৈর্ঘ্য';

  @override
  String get wellDurationShort => '5 মিনিটের কম';

  @override
  String get wellDurationMedium => '5 থেকে 15 মিনিট';

  @override
  String get wellDurationLong => '15 মিনিটের বেশি';

  @override
  String get wellFormatAny => 'যেকোনো ফরম্যাট';

  @override
  String get wellFormatVideo => 'ভিডিও';

  @override
  String get wellFormatAudio => 'অডিও';

  @override
  String get wellFormatGuided => 'গাইডেড';

  @override
  String get wellFormatRead => 'পড়ার জন্য';

  @override
  String get wellFeedbackHelpful => 'কাজে লেগেছে';

  @override
  String get wellFeedbackNotHelpful => 'কাজে লাগেনি';

  @override
  String get wellFeedbackUncomfortable => 'অস্বস্তিকর';

  @override
  String get wellFeedbackWorse => 'আরও খারাপ লেগেছে';

  @override
  String get wellSleepRestless => 'অস্থির';

  @override
  String get wellSleepOkay => 'ঠিকঠাক';

  @override
  String get wellSleepRested => 'বিশ্রাম পেয়েছি';

  @override
  String get wellBreathingTitle => 'শ্বাস';

  @override
  String get wellForSleep => 'ঘুমের জন্য';

  @override
  String get wellDayFeelsHeavy => 'যখন দিনটা ভারী লাগে';

  @override
  String get wellDayFeelsHeavySub =>
      'স্ট্রেস সামলানোর ছোট উপায়, বেশিরভাগ চোখ খোলা রেখে।';

  @override
  String get wellSleepStressTitle => 'ঘুম আর স্ট্রেস';

  @override
  String get wellSleepSettings => 'ঘুমের সেটিংস';

  @override
  String get wellBack => 'পিছনে';

  @override
  String get wellOtherWays => 'অনুশীলনের অন্য উপায়';

  @override
  String get wellPreferDifferent => 'অন্য কিছু চান?';

  @override
  String get wellNotToday => 'আজ নয়?';

  @override
  String get wellStartSession => 'সেশন শুরু করুন';

  @override
  String get wellExploreTitle => 'এক্সপ্লোর';

  @override
  String get wellSavedSessions => 'সেভ করা সেশন';

  @override
  String get wellSearchHint => 'যোগ, শ্বাস, ঘুম খুঁজুন';

  @override
  String get wellSearching => 'খোঁজা হচ্ছে…';

  @override
  String get wellNoSessionsFound => 'কোনো সেশন পাওয়া যায়নি';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সেশন',
      one: '1টি সেশন',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return '“$query”-এর সঙ্গে কিছুই মেলেনি';
  }

  @override
  String get wellNothingMatchesBody =>
      'ছোট কোনো শব্দ দিয়ে চেষ্টা করুন, বা বিভাগ ধরে লাইব্রেরি দেখুন।';

  @override
  String get wellOpenLibrary => 'লাইব্রেরি খুলুন';

  @override
  String get wellLoadPracticesFailed => 'অনুশীলনগুলো লোড করা যায়নি';

  @override
  String wellNothingTagged(String tag) {
    return 'এই মুহূর্তে “$tag” ট্যাগ করা কিছু নেই';
  }

  @override
  String get wellNothingTaggedBody =>
      'অন্য ট্যাগ দিয়ে চেষ্টা করুন, বা পুরো লাইব্রেরি দেখুন।';

  @override
  String get wellBrowseLibrary => 'পুরো লাইব্রেরি দেখুন';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return 'আজকের রুটিন, $totalটির মধ্যে $doneটি হয়েছে';
  }

  @override
  String get wellTodaysRoutine => 'আজকের রুটিন';

  @override
  String wellDoneOf(int done, int total) {
    return '$totalটির মধ্যে $doneটি হয়েছে';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return '$totalটির মধ্যে $doneটি হয়েছে · প্রায় $minutes মিনিট বাকি';
  }

  @override
  String get wellLibraryTitle => 'যোগ আর ধ্যান';

  @override
  String get wellSearchLibrary => 'লাইব্রেরিতে খুঁজুন';

  @override
  String get wellFilters => 'ফিল্টার';

  @override
  String wellFiltersCount(int count) {
    return 'ফিল্টার · $count';
  }

  @override
  String get wellChairFriendly => 'চেয়ারে করা যায়';

  @override
  String get wellEyesOpen => 'চোখ খোলা রেখে';

  @override
  String get wellLoadLibraryFailed => 'লাইব্রেরি লোড করা যায়নি';

  @override
  String get wellEditRoutine => 'রুটিন এডিট করুন';

  @override
  String get wellDone => 'হয়ে গেছে';

  @override
  String get wellEditRoutineIntro =>
      'দিনের প্রতিটি অংশে যা মানায় বেছে নিন। কোনো স্লট ফাঁকা রাখলেও অসুবিধা নেই।';

  @override
  String get wellSaveRoutine => 'রুটিন সেভ করুন';

  @override
  String get wellNothingPlanned => 'আজ কিছু প্ল্যান করা নেই';

  @override
  String get wellNothingPlannedBody =>
      'ছুটির দিনও ভালো। চাইলে ছোট কিছু যোগ করুন।';

  @override
  String get wellPlanSomething => 'কিছু প্ল্যান করুন';

  @override
  String get wellNotTodaySwapSkip => 'আজ নয়? বদলান বা বাদ দিন';

  @override
  String get wellMyWellness => 'আমার ভালো থাকা';

  @override
  String get wellBreathingSubtitle =>
      'ছোট, হালকা ছন্দ, যা যেকোনো সময় বদলাতে পারেন। শ্বাস আটকে রাখার কিছু নেই, ঠিক-ভুলেরও কিছু নেই।';

  @override
  String get wellExercises => 'ব্যায়াম';

  @override
  String get wellSleepStressSubtitle =>
      'একটা স্থির বিশ্রামের রুটিন, আপনার সপ্তাহের এক ঝলক, আর ভারী মুহূর্তের জন্য ছোট উপায়।';

  @override
  String get wellWindDownTime => 'বিশ্রামের সময়';

  @override
  String get wellExploreWebSubtitle =>
      'আজকের জন্য আপনার প্ল্যান, আর যখন চাইবেন তখন এক্সপ্লোর করার মতো অনুশীলন।';

  @override
  String get wellSaved => 'সেভ করা';

  @override
  String get wellExploreByNeed => 'আপনার যা দরকার, সেই অনুযায়ী দেখুন';

  @override
  String get wellSessions => 'সেশন';

  @override
  String get wellSeeAll => 'সব দেখুন';

  @override
  String get wellTodaysPlan => 'আজকের প্ল্যান';

  @override
  String get wellOpenRoutine => 'রুটিন খুলুন';

  @override
  String get wellNothingPlannedShort =>
      'আজ কিছু প্ল্যান করা নেই। ছুটির দিনও ভালো।';

  @override
  String get wellForThisEvening => 'আজ সন্ধ্যার জন্য';

  @override
  String get wellGentleClose => 'দিনটা শান্তভাবে শেষ করার একটা উপায়।';

  @override
  String get wellStart => 'শুরু করুন';

  @override
  String wellStartNamed(String title) {
    return '$title শুরু করুন';
  }

  @override
  String get wellDetails => 'বিস্তারিত';

  @override
  String wellDetailsFor(String title) {
    return '$title-এর বিস্তারিত';
  }

  @override
  String get wellClear => 'মুছুন';

  @override
  String get wellLibrary => 'লাইব্রেরি';

  @override
  String get wellLibrarySubtitle =>
      'ডিফল্টভাবে নতুনদের উপযোগী, সব জায়গায় চেয়ারে বসে আর চোখ খোলা রেখে করার সংস্করণসহ।';

  @override
  String get wellEditEachPart => 'দিনের প্রতিটি অংশ এডিট করুন';

  @override
  String get wellYourDay => 'আপনার দিন';

  @override
  String get wellDailyRoutine => 'দৈনিক রুটিন';

  @override
  String get wellDailyRoutineSubtitle =>
      'আজকের জন্য একটা ছোট প্ল্যান, আপনার সময় আর এনার্জি মাথায় রেখে। যেকোনো কিছু বদলান বা বাদ দিন।';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return '$minutes মিনিট';
  }

  @override
  String get wellYouWillNeed => 'যা লাগবে';

  @override
  String get wellThePoses => 'আসনগুলো';

  @override
  String get wellWhatHappens => 'কী হয়';

  @override
  String get wellComfortSafety => 'আরাম আর নিরাপত্তা';

  @override
  String get wellRemoveFromSaved => 'সেভ করা থেকে সরান';

  @override
  String get wellSaveForLater => 'পরের জন্য সেভ করুন';

  @override
  String get wellSavedForLater => 'পরের জন্য সেভ হয়েছে';

  @override
  String get wellRemovedFromSaved => 'সেভ করা থেকে সরানো হয়েছে';

  @override
  String get wellLoadPracticeFailed => 'এই অনুশীলন লোড করা যায়নি';

  @override
  String get wellPracticeUnavailable => 'এই অনুশীলন পাওয়া যাচ্ছে না';

  @override
  String get wellPracticeUnavailableBody =>
      'রিভিউয়ের পরে এটা হয়তো আপডেট করা বা সরিয়ে নেওয়া হয়েছে। লাইব্রেরিতে একই রকম সেশন আছে।';

  @override
  String get wellOneMinute => 'এক মিনিট';

  @override
  String get wellPauseAnywhere => 'যেকোনো জায়গায় নেওয়া যায় এমন একটা বিরতি';

  @override
  String get wellSixBreaths =>
      'ছটা ধীর শ্বাস। চোখ খোলা বা বন্ধ, বসে বা দাঁড়িয়ে।';

  @override
  String get wellStartOneMinuteReset => 'এক মিনিটের রিসেট শুরু করুন';

  @override
  String wellBreathCardSemantic(String title, String pattern, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes মিনিট',
      one: '1 মিনিট',
    );
    return '$title, $pattern, $_temp0';
  }

  @override
  String wellPatternMinutes(String pattern, int minutes) {
    return '$pattern · $minutes মিনিট';
  }

  @override
  String get wellGentleByDesign => 'স্বভাবতই হালকা';

  @override
  String get wellGentleByDesignBody =>
      'শ্বাস আটকে রাখা নেই, জোর খাটানোর কিছু নেই। মাথা ঘোরালে, হালকা লাগলে বা উদ্বেগ বাড়লে থামুন আর স্বাভাবিকভাবে শ্বাস নিন।';

  @override
  String get wellPreferNotBreath => 'শ্বাসে মন দিতে চান না?';

  @override
  String get wellPreferNotBreathBody =>
      'এটা খুব সাধারণ। ইন্দ্রিয় দিয়ে গ্রাউন্ডিং করলে মনোযোগ শরীরের বাইরে থাকে।';

  @override
  String get wellAll => 'সব';

  @override
  String get wellLength => 'দৈর্ঘ্য';

  @override
  String get wellFormat => 'ফরম্যাট';

  @override
  String get wellComfort => 'আরাম';

  @override
  String get wellChairFriendlyDesc => 'প্রতিটি নড়াচড়ার বসে করার সংস্করণ আছে।';

  @override
  String get wellEyesOpenDesc =>
      'কোথাও চোখ বন্ধ করতে বা ভিতরের দিকে মন দিতে বলা হয় না।';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সেশন দেখান',
      one: '1টি সেশন দেখান',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => 'ওই ফিল্টারগুলোর সঙ্গে কিছুই মেলেনি';

  @override
  String get wellNoFilterMatchesBody =>
      'কম ফিল্টার বা অন্য শব্দ দিয়ে চেষ্টা করুন। বেশিরভাগ সেশনের চেয়ারে বসে আর চোখ খোলা রেখে করার সংস্করণ আছে।';

  @override
  String get wellClearFilters => 'ফিল্টার মুছুন';

  @override
  String get wellLoading => 'লোড হচ্ছে';

  @override
  String get wellOffline => 'আপনি অফলাইনে আছেন';

  @override
  String get wellLoadFailed => 'এটা লোড করা যায়নি';

  @override
  String get wellCheckConnection => 'আপনার কানেকশন দেখে আবার চেষ্টা করুন।';

  @override
  String get wellLoadRoutineFailed => 'আজকের রুটিন লোড করা যায়নি';

  @override
  String get wellMetaAudioTranscript => 'ট্রান্সক্রিপ্টসহ অডিও';

  @override
  String get wellMetaChairOption => 'চেয়ারের বিকল্প';

  @override
  String get wellMetaEyesOpen => 'চোখ খোলা রেখে';

  @override
  String get wellFormatReadShort => 'পড়ুন';

  @override
  String get wellBadgeChairOption => 'চেয়ারের বিকল্প';

  @override
  String get wellBadgeEyesOpen => 'চোখ খোলা রেখে';

  @override
  String get wellBadgeEyesOpenOption => 'চোখ খোলা রাখার বিকল্প';

  @override
  String get wellBadgeCaptions => 'ক্যাপশন';

  @override
  String get wellBadgeTranscript => 'ট্রান্সক্রিপ্ট';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label। $caption';
  }

  @override
  String get wellTileYogaCaption => 'হালকা নড়াচড়া, চেয়ারের বিকল্প';

  @override
  String get wellTileMeditationCaption => 'সব জায়গায় চোখ খোলা রাখার বিকল্প';

  @override
  String get wellTileBreathingCaption => 'হালকা ছন্দ, শ্বাস আটকানো নেই';

  @override
  String get wellTileSleepCaption => 'বিশ্রাম আর গ্রাউন্ডিং';

  @override
  String wellSuggestedBecause(String reason) {
    return 'সাজেস্ট করার কারণ: $reason';
  }

  @override
  String get wellFootnote =>
      'ওয়েলনেস অনুশীলন সাধারণ ভালো থাকায় সাহায্য করে। এগুলো কোনো রোগের চিকিৎসা করে না বা বিশেষজ্ঞের যত্নের বিকল্প নয়।';

  @override
  String get wellNothingSaved => 'এখনও কিছু সেভ করা নেই';

  @override
  String get wellNothingSavedBody =>
      'কোনো সেশন এখানে রাখতে তার বুকমার্কে ট্যাপ করুন।';

  @override
  String get wellPause => 'থামান';

  @override
  String get wellPlay => 'চালান';

  @override
  String wellTimeOf(String position, String total) {
    return '$total-এর মধ্যে $position';
  }

  @override
  String get wellStopWhenever => 'যখন দরকার থামুন';

  @override
  String get wellUnsafeHelp =>
      'নিরাপদ বোধ না করলে বা সব কিছু খুব বেশি মনে হলে, এখনই সাহায্য পেতে পারেন। এটা সবসময় বিনামূল্যে।';

  @override
  String get wellStopSession => 'সেশন থামান';

  @override
  String get wellGetHelpNow => 'এখনই সাহায্য নিন';

  @override
  String get wellClose => 'বন্ধ করুন';

  @override
  String get wellOpenPracticeFailed => 'এই অনুশীলন খোলা যায়নি';

  @override
  String get wellLoadingPractice => 'অনুশীলন লোড হচ্ছে';

  @override
  String get wellAllDoneToday => 'আজকের সব হয়ে গেছে';

  @override
  String wellMinLeftToday(int minutes) {
    return 'আজ প্রায় $minutes মিনিট বাকি';
  }

  @override
  String get wellNothingElsePlanned => 'আজ আর কিছু প্ল্যান করা নেই';

  @override
  String get wellMinimumDay => 'ন্যূনতম চেষ্টার দিন';

  @override
  String get wellMinimumDayDesc =>
      'শুধু একটা ছোট অ্যাক্টিভিটি থাকে। আপনার সপ্তাহ অটুট থাকে।';

  @override
  String get wellMinimumDayOn => 'আজ শুধু একটা ছোট অ্যাক্টিভিটি রাখা হল';

  @override
  String get wellMinimumDayOff => 'আপনার পুরো প্ল্যান ফিরে এসেছে';

  @override
  String get wellMetaAudio => 'অডিও';

  @override
  String wellMarkDone(String title) {
    return 'হয়েছে চিহ্নিত করুন: $title';
  }

  @override
  String wellMarkNotDone(String title) {
    return 'হয়নি চিহ্নিত করুন: $title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title, $meta, আজকের জন্য বাদ দেওয়া হয়েছে';
  }

  @override
  String get wellSkippedTomorrowFresh => 'আজকের জন্য বাদ · কাল নতুন করে শুরু';

  @override
  String get wellUndo => 'আগের মতো করুন';

  @override
  String wellUndoSkip(String title) {
    return 'বাদ দেওয়া ফেরান: $title';
  }

  @override
  String get wellReplaceOrSkip => 'বদলান বা বাদ দিন';

  @override
  String get wellSwapAudioOnly => 'শুধু অডিও';

  @override
  String get wellSwapSimilar => 'একই রকম শান্ত করার প্রভাব';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · $minutes মিনিট। আজ ইচ্ছে করছে না?';
  }

  @override
  String wellSwapFor(String title) {
    return '$title দিয়ে বদলান';
  }

  @override
  String wellSwappedFor(String title) {
    return '$title দিয়ে বদলানো হয়েছে';
  }

  @override
  String get wellSkipForToday => 'আজকের জন্য বাদ দিন';

  @override
  String get wellSkipForTodayDesc =>
      'ভাঙার মতো কোনো স্ট্রিক নেই। কাল নতুন করে শুরু।';

  @override
  String get wellSkippedToast =>
      'আজকের জন্য বাদ দেওয়া হয়েছে। কিছুই হারায়নি।';

  @override
  String get wellEditWholeRoutine => 'পুরো রুটিন এডিট করুন';

  @override
  String wellChooseFor(String slot) {
    return '$slot-এর জন্য বেছে নিন';
  }

  @override
  String get wellLoadOptionsFailed => 'বিকল্পগুলো লোড করা যায়নি';

  @override
  String get wellNothingSuitsSlot => 'এই মুহূর্তে এই স্লটে কিছুই মানাচ্ছে না';

  @override
  String get wellLeavingFreeFine => 'ফাঁকা রাখলেও অসুবিধা নেই।';

  @override
  String wellLeaveSlotFree(String slot) {
    return '$slot ফাঁকা রাখুন';
  }

  @override
  String get wellSlotIntentMorning =>
      'সকাল · 3 থেকে 10 মিনিট। কিছুটা নড়াচড়া দিয়ে সহজ একটা শুরু।';

  @override
  String get wellSlotIntentMidday =>
      'দুপুর · 2 থেকে 5 মিনিট। কাজের ফাঁকে একটা বিরতি।';

  @override
  String get wellSlotIntentAfternoon =>
      'বিকেল · 5 থেকে 15 মিনিট। সক্রিয় বা অর্থপূর্ণ কিছু।';

  @override
  String get wellSlotIntentEvening =>
      'সন্ধ্যা · 5 থেকে 15 মিনিট। দিন থেকে আস্তে আস্তে বেরিয়ে আসা।';

  @override
  String get wellSlotIntentBeforeSleep =>
      'ঘুমের আগে · 3 থেকে 10 মিনিট। নিয়মিত ঘুমের সময়ে সাহায্য করে।';

  @override
  String wellAddSomethingFor(String slot) {
    return '$slot-এর জন্য কিছু যোগ করুন';
  }

  @override
  String get wellFreeSlotFine => 'ঐচ্ছিক। ফাঁকা স্লটেও অসুবিধা নেই।';

  @override
  String get wellChange => 'বদলান';

  @override
  String wellChangeSlotActivity(String slot) {
    return '$slot-এর অ্যাক্টিভিটি বদলান';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return '$slot থেকে সরান';
  }

  @override
  String wellSlotNowFree(String slot) {
    return '$slot এখন ফাঁকা';
  }

  @override
  String get wellLighterDay => 'একটা হালকা দিন';

  @override
  String get wellLighterDayBody =>
      'আজকের প্ল্যানের বাকিটা বিশ্রামে আছে, হারায়নি। যখন খুশি এটা বন্ধ করুন।';

  @override
  String get wellTodayDone => 'আজকের মতো হয়ে গেল';

  @override
  String get wellRestIsPlan => 'বিশ্রামও প্ল্যানেরই অংশ।';

  @override
  String get wellHowPlanned => 'আজকের প্ল্যান কীভাবে তৈরি হল';

  @override
  String get wellHowPlannedGoals =>
      'আপনার লক্ষ্য থেকে: আরও শান্ত সন্ধ্যা আর রোজের স্ট্রেস কম।';

  @override
  String get wellHowPlannedTime =>
      'সপ্তাহের দিনগুলোয় আপনার হাতে যতটা সময় আছে বলেছেন, সেই মাপে।';

  @override
  String get wellHowPlannedRatings =>
      'যা কাজে লেগেছে বলে রেট করেছেন তা বেশি, আর যা লাগেনি তা কম রেখে।';

  @override
  String get wellHowPlannedNoStreak =>
      'বাদ দিলে কখনো আপনার বিরুদ্ধে গোনা হয় না। ভাঙার মতো কোনো স্ট্রিক নেই।';

  @override
  String get wellTonight => 'আজ রাত';

  @override
  String get wellTonightWindDownOn => 'আজ রাত · বিশ্রাম চালু';

  @override
  String get wellTakeItSlowly => 'ধীরে ধীরে করুন';

  @override
  String wellWindDownStartsAt(String time) {
    return 'বিশ্রাম শুরু $time-এ';
  }

  @override
  String get wellWindDownOnBody =>
      'আলো কমিয়ে দিন, ফোন চুপ করিয়ে রাখুন। তৈরি হলে বডি স্ক্যান শুরু করুন, বা শুধু বিশ্রাম নিন।';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return 'প্রায় $minutes মিনিট, শেষে $time-এ আলো নিভিয়ে।';
  }

  @override
  String get wellBeginBodyScan => 'বডি স্ক্যান শুরু করুন';

  @override
  String get wellEndWindDown => 'বিশ্রাম শেষ করুন';

  @override
  String get wellStartWindDownNow => 'এখনই বিশ্রাম শুরু করুন';

  @override
  String get wellWindDownChecklist => 'বিশ্রামের চেকলিস্ট';

  @override
  String get wellHowDidYouSleep => 'কেমন ঘুম হয়েছে?';

  @override
  String get wellLastNight => 'গত রাত';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return '$hours ঘ $minutes মি';
  }

  @override
  String get wellLoadSleepWeekFailed => 'আপনার ঘুমের সপ্তাহ লোড করা যায়নি';

  @override
  String get wellRateFewNights =>
      'কয়েকটা রাতের রেটিং দিন, আপনার সপ্তাহ এখানে দেখা যাবে।';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return 'এই সপ্তাহের ঘুম, রাতে $low থেকে $high';
  }

  @override
  String wellSleepAverage(String average) {
    return 'এই সপ্তাহের গড় $average, আপনার নিজের চেক-ইন থেকে।';
  }

  @override
  String get wellSteadyBedtimeFallback => 'নিয়মিত ঘুমের সময় কেন সাহায্য করে';

  @override
  String wellMinRead(int minutes) {
    return '$minutes মিনিটে পড়া যায়';
  }

  @override
  String get wellPoorSleepTitle => 'ঘুম খারাপ হওয়া যদি চলতেই থাকে';

  @override
  String get wellPoorSleepBody =>
      'ঘুমের সমস্যা কয়েক সপ্তাহ ধরে চললে বা আপনার দিনের উপর প্রভাব ফেললে, কেন হচ্ছে তা দেখতে একজন বিশেষজ্ঞ সাহায্য করতে পারেন। এই অনুশীলনগুলো রুটিনে সাহায্য করে; এগুলো অনিদ্রার চিকিৎসা করে না।';

  @override
  String get wellFindHelp => 'সাহায্য খুঁজুন';

  @override
  String get wellWindDownReminder =>
      'আলো নেভানোর 20 মিনিট আগে একটা হালকা রিমাইন্ডার। এটা নিঃশব্দ থাকে আর কখনো আবার আসে না।';

  @override
  String wellStartAt(String time) {
    return '$time-এ শুরু';
  }

  @override
  String wellLightsOutAt(String time) {
    return '$time-এ আলো নেভানো';
  }

  @override
  String get wellBreatheIn => 'শ্বাস নিন';

  @override
  String get wellBreatheOut => 'শ্বাস ছাড়ুন';

  @override
  String get wellBreatheRest => 'বিরতি';

  @override
  String get wellPaused => 'থামানো';

  @override
  String get wellSlower => 'ধীরে';

  @override
  String get wellFaster => 'দ্রুত';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return 'আপনার ছন্দ: $inhale সেকেন্ড শ্বাস নেওয়া, $exhale সেকেন্ড ছাড়া';
  }

  @override
  String get wellYourPace => 'আপনার ছন্দ';

  @override
  String get wellResume => 'আবার শুরু';

  @override
  String get wellFinish => 'শেষ করুন';

  @override
  String get wellLightHeaded =>
      'মাথা হালকা লাগছে? থামুন আর স্বাভাবিকভাবে শ্বাস নিন।';

  @override
  String get wellTryGrounding => 'বরং গ্রাউন্ডিং করে দেখুন';

  @override
  String get wellStopAndClose => 'থামিয়ে বন্ধ করুন';

  @override
  String get wellSafetyInfo => 'নিরাপত্তার তথ্য';

  @override
  String get wellBreathStopInfo =>
      'শ্বাস হালকা রাখুন আর কখনো আটকে রাখবেন না। মাথা ঘোরালে, হালকা লাগলে, শ্বাসকষ্ট হলে, আতঙ্ক লাগলে বা কষ্ট বাড়লে থামুন আর স্বাভাবিকভাবে শ্বাস নিন।';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return '“$inCue” গোনার সময় শ্বাস নিন, আর “$outCue”-এর সময় ছাড়ুন। আরাম লাগলে নাক দিয়ে।';
  }

  @override
  String get wellBreathHow =>
      'বড় হলে শ্বাস নিন, ছোট হলে ছাড়ুন। আরাম লাগলে নাক দিয়ে শ্বাস নিন।';

  @override
  String get wellTranscript => 'ট্রান্সক্রিপ্ট';

  @override
  String get wellSleepTimer => 'স্লিপ টাইমার';

  @override
  String get wellSleepTimerOff => 'বন্ধ · শেষ পর্যন্ত চলবে';

  @override
  String wellPauseAfter(int minutes) {
    return '$minutes মিনিট পরে থামান';
  }

  @override
  String get wellCloseSession => 'সেশন বন্ধ করুন';

  @override
  String get wellCaptionsOn => 'ক্যাপশন চালু';

  @override
  String get wellCaptionsOff => 'ক্যাপশন বন্ধ';

  @override
  String get wellClosePlayer => 'প্লেয়ার বন্ধ করুন';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'স্লিপ টাইমার, $minutes মিনিট',
      one: 'স্লিপ টাইমার, 1 মিনিট',
    );
    return '$_temp0';
  }

  @override
  String wellPoseOf(int current, int total) {
    return 'আসন $current / $total';
  }

  @override
  String wellStageOf(int current, int total) {
    return 'পর্ব $current / $total';
  }

  @override
  String wellSeated(String line) {
    return 'বসে: $line';
  }

  @override
  String get wellBack10 => '10 সেকেন্ড পিছনে';

  @override
  String get wellForward10 => '10 সেকেন্ড সামনে';

  @override
  String get wellStandingVersion => 'দাঁড়িয়ে করার সংস্করণ';

  @override
  String get wellChairVersion => 'চেয়ারের সংস্করণ';

  @override
  String get wellNextPose => 'পরের আসন';

  @override
  String get wellBackgroundSound => 'ব্যাকগ্রাউন্ড সাউন্ড';

  @override
  String get wellBackgroundSoundOn => 'ব্যাকগ্রাউন্ড সাউন্ড চালু';

  @override
  String get wellBackgroundSoundOff => 'ব্যাকগ্রাউন্ড সাউন্ড বন্ধ';

  @override
  String wellPlaybackSpeed(String speed) {
    return 'প্লেব্যাক স্পিড $speed';
  }

  @override
  String get wellSafetyWhenStop => 'নিরাপত্তা: কখন থামবেন';

  @override
  String get wellPainDizziness => 'ব্যথা, মাথা ঘোরা বা কষ্ট?';

  @override
  String get wellStopAnyTime => 'যেকোনো সময় থামুন';

  @override
  String get wellHideTranscript => 'ট্রান্সক্রিপ্ট লুকান';

  @override
  String wellVideoSemantic(String title) {
    return '$title ভিডিও';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return '$title ভিডিও, চেয়ারের সংস্করণ';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time, $title। $line';
  }

  @override
  String get wellRestWell => 'ভালো করে বিশ্রাম নিন';

  @override
  String get wellNicelyDone => 'খুব ভালো হয়েছে';

  @override
  String get wellAnyPracticeCounts => 'যেকোনো অনুশীলনই গোনা হয়।';

  @override
  String get wellEverythingToday => 'আজকের জন্য এটুকুই।';

  @override
  String wellProgressToday(String done, String total) {
    return 'আজকের জন্য মোট $total, তার মধ্যে $done হয়ে গেল।';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'শূন্য',
      '1': 'একটা',
      '2': 'দুটো',
      '3': 'তিনটে',
      '4': 'চারটে',
      '5': 'পাঁচটা',
      '6': 'ছটা',
      '7': 'সাতটা',
      '8': 'আটটা',
      'other': '$nটা',
    });
    return '$_temp0';
  }

  @override
  String wellDoneBody(String title, int minutes, String progress) {
    return '$title · $minutes মিনিট। $progress';
  }

  @override
  String wellDoneBodyQuiet(String title, int minutes, String progress) {
    return '$title · $minutes মিনিট। $progress আজ রাতে আর কিছু করার নেই।';
  }

  @override
  String get wellStoppingFine => 'থামলেও সবসময় অসুবিধা নেই';

  @override
  String wellPractisedFor(int minutes) {
    return 'আপনি $minutes মিনিট অনুশীলন করেছেন। আপনি চাইলে সেটাও গোনা হবে।';
  }

  @override
  String get wellListeningIsPractice =>
      'আপনার কী দরকার তা শোনাও অনুশীলনেরই অংশ।';

  @override
  String get wellCountItToday => 'আজকের জন্য গুনে নিন';

  @override
  String get wellBackToToday => 'আজকে ফিরুন';

  @override
  String get wellTalkWithCompanion => 'সঙ্গীর সঙ্গে এ নিয়ে কথা বলুন';

  @override
  String get wellFeedbackPrompt =>
      'আপনার উত্তর থেকে আমরা ঠিক করি এরপর কী সাজেস্ট করব।';

  @override
  String get wellFeedbackHelpfulReply => 'ধন্যবাদ। আমরা এরকম আরও সাজেস্ট করব।';

  @override
  String get wellFeedbackNotHelpfulReply =>
      'জানানোর জন্য ধন্যবাদ। আমরা এটা কম সাজেস্ট করব আর অন্য কিছু চেষ্টা করব।';

  @override
  String get wellFeedbackUncomfortableReply =>
      'আমাদের জানানোর জন্য ধন্যবাদ। আমরা এটা আর সাজেস্ট করব না। অস্বস্তি সহ্য করে চালিয়ে যাওয়ার কোনো দরকার নেই।';

  @override
  String get wellGentlerOption => 'আরও হালকা একটা বিকল্প';

  @override
  String get wellHowDidThatFeel => 'কেমন লাগল?';

  @override
  String get wellFeedbackNotSaved =>
      'আপনার উত্তর সেভ হয়নি। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get wellWorseReply =>
      'এতে আরও কঠিন লাগল বলে আমরা দুঃখিত। আমরা এটা আর সাজেস্ট করব না। অনুভূতিটা থেকে গেলে, কারও সঙ্গে কথা বললে সাহায্য হতে পারে।';

  @override
  String get wellTalkItThrough => 'কথা বলে দেখুন';

  @override
  String get wellTalkItThroughSub => 'AI সঙ্গী · চিকিৎসক নয়';

  @override
  String get wellFindProfessional => 'বিশেষজ্ঞ খুঁজুন';

  @override
  String get wellFindProfessionalSub =>
      'এই সপ্তাহে সময় আছে এমন কাউন্সেলর আর সাইকোলজিস্ট';

  @override
  String get wellNeedHelpNow => 'এই মুহূর্তে সাহায্য দরকার?';

  @override
  String get wellNeedHelpNowSub => 'বিনামূল্যে, তাৎক্ষণিক সহায়তা, যেকোনো সময়';

  @override
  String get wellMettafyDisclaimer =>
      'Mettafy ভালো থাকায় সাহায্য করে। এটা রোগনির্ণয় বা চিকিৎসা করে না।';

  @override
  String get wellFeelNow => 'এখন কেমন লাগছে?';

  @override
  String wellFeelBefore(String mood) {
    return 'আগে আপনি বলেছিলেন: $mood।';
  }

  @override
  String wellFeelUp(String before, String after) {
    return '$before থেকে $after।';
  }

  @override
  String get wellFeelUpBody =>
      'আজ কয়েক মিনিট একটা পার্থক্য এনেছে। এটা আপনার নিজের।';

  @override
  String get wellFeelSame =>
      'আপনি স্থির ছিলেন। সময় দেওয়াটাই গুরুত্বপূর্ণ, অনুভূতি যা-ই হোক।';

  @override
  String get wellFeelLow =>
      'সৎভাবে জানানোর জন্য ধন্যবাদ। কিছু দিন ভারী হয়, আর সেটা আপনাকে একা বইতে হবে না।';

  @override
  String get wellFeelThanks =>
      'ধন্যবাদ। এতে Mettafy বুঝতে পারে আপনার জন্য কী কাজ করে।';

  @override
  String get wellNewStar => 'আপনার আকাশে একটি নতুন তারা';
}
