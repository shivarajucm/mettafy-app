// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class L10nKn extends L10n {
  L10nKn([String locale = 'kn']) : super(locale);

  @override
  String get accountRestoreTitle => 'ನಿಮ್ಮ ಖಾತೆಯನ್ನು ಮರುಸ್ಥಾಪಿಸಬೇಕೆ?';

  @override
  String get accountRestoreBody =>
      'ಈ ಖಾತೆಯನ್ನು ಅಳಿಸಲಾಗಿತ್ತು. ಇದರಲ್ಲಿನ ಎಲ್ಲವನ್ನೂ ಸುರಕ್ಷಿತವಾಗಿ ಇಡಲಾಗಿದೆ ಮತ್ತು ನೀವು ಬಿಟ್ಟಂತೆಯೇ ಈಗ ಮರಳಿ ಬರಬಹುದು.';

  @override
  String get accountRestoreAction => 'ನನ್ನ ಖಾತೆಯನ್ನು ಮರುಸ್ಥಾಪಿಸಿ';

  @override
  String get accountRestoreNotNow => 'ಈಗ ಬೇಡ';

  @override
  String get accountRestoreDeclined =>
      'ನಿಮ್ಮ ಖಾತೆ ಅಳಿಸಿದ ಸ್ಥಿತಿಯಲ್ಲೇ ಇರುತ್ತದೆ. ಅದನ್ನು ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಲು ನಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸಿ.';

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
  String get assessScaleOftenNotAtAll => 'ಎಂದೂ ಇಲ್ಲ';

  @override
  String get assessScaleOftenRarely => 'ಅಪರೂಪಕ್ಕೆ';

  @override
  String get assessScaleOftenSometimes => 'ಕೆಲವೊಮ್ಮೆ';

  @override
  String get assessScaleOftenOften => 'ಆಗಾಗ';

  @override
  String get assessScaleOftenMostOfTheTime => 'ಹೆಚ್ಚಿನ ಸಮಯ';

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
      'ಮನಸ್ಥಿತಿ ಹೆಚ್ಚಿನ ದಿನಗಳ ಧಾಟಿಯನ್ನು ನಿರ್ಧರಿಸುತ್ತದೆ. ಒಳ್ಳೆಯ ಮತ್ತು ಕಷ್ಟದ ಕ್ಷಣಗಳ ಬಗ್ಗೆ ಒಟ್ಟಿಗೆ ಕೇಳುವುದರಿಂದ, ಯಾವುದಾದರೂ ಒಂದರ ಬಗ್ಗೆ ಮಾತ್ರ ಕೇಳುವುದಕ್ಕಿಂತ ನ್ಯಾಯಯುತ ಚಿತ್ರಣ ಸಿಗುತ್ತದೆ.';

  @override
  String get assessWbWhySleep =>
      'ನಿದ್ರೆ ಶಕ್ತಿ, ಮನಸ್ಥಿತಿ ಮತ್ತು ಏಕಾಗ್ರತೆಯ ಮೇಲೆ ಪ್ರಭಾವ ಬೀರುತ್ತದೆ. ನಿಮ್ಮ ಉತ್ತರಗಳು ಸರಿಯಾದ ವಿಶ್ರಾಂತಿ ಚಟುವಟಿಕೆಗಳನ್ನು ಸೂಚಿಸಲು ನಮಗೆ ಸಹಾಯ ಮಾಡುತ್ತವೆ.';

  @override
  String get assessWbWhyStress =>
      'ಬಿಡದ ಒತ್ತಡ ಸಾಮಾನ್ಯವಾಗಿ ನಿದ್ರೆ ಮತ್ತು ಮನಸ್ಥಿತಿಯಲ್ಲಿ ಕಾಣಿಸಿಕೊಳ್ಳುತ್ತದೆ. ಅದು ಹೆಚ್ಚುತ್ತಿದೆಯೇ ಎಂದು ನೋಡಲು ಇದು ಸಹಾಯ ಮಾಡುತ್ತದೆ.';

  @override
  String get assessWbWhyConnection =>
      'ಇತರರೊಂದಿಗೆ ಹತ್ತಿರವೆನಿಸುವುದು ಯೋಗಕ್ಷೇಮವನ್ನು ಕಾಪಾಡುವ ಅತ್ಯಂತ ಬಲವಾದ ಅಂಶಗಳಲ್ಲಿ ಒಂದು.';

  @override
  String get assessInsWellbeingTitle => 'ಯೋಗಕ್ಷೇಮ ಪರಿಶೀಲನೆ';

  @override
  String get assessStemTwoWeeks => 'ಕಳೆದ ಎರಡು ವಾರಗಳಲ್ಲಿ';

  @override
  String get assessInsWellbeingSummary =>
      'ನಾಲ್ಕು ದಿನನಿತ್ಯದ ಅಂಶಗಳ ವಿಶಾಲ ನೋಟ: ಮನಸ್ಥಿತಿ, ನಿದ್ರೆ, ಒತ್ತಡ ಮತ್ತು ಸಂಬಂಧಗಳು. ಯಾವ ಅಂಶಗಳು ಚೆನ್ನಾಗಿವೆ ಮತ್ತು ಯಾವುವಕ್ಕೆ ಸ್ವಲ್ಪ ಗಮನ ಬೇಕಿರಬಹುದು ಎಂದು ತೋರಿಸುತ್ತದೆ, ಪ್ರತಿಯೊಂದಕ್ಕೂ ಸಲಹೆಗಳೊಂದಿಗೆ.';

  @override
  String get assessInsWellbeingConcern => 'ಒಂದು ಅಥವಾ ಹೆಚ್ಚು ಅಂಶಗಳು';

  @override
  String get assessInsWellbeingWhy =>
      'ನಿಮ್ಮ ಯೋಜನೆ ಈಗ ನಿಮಗೆ ಅತಿ ಮುಖ್ಯವಾದುದರ ಮೇಲೆ ಗಮನ ಹರಿಸುವಂತೆ, ಈ ಪರಿಶೀಲನೆ ದಿನನಿತ್ಯದ ಅಂಶಗಳನ್ನು ಒಟ್ಟಾಗಿ ನೋಡುತ್ತದೆ.';

  @override
  String get assessWbQ1 =>
      'ನೀವು ಎಷ್ಟು ಬಾರಿ ಹರ್ಷಚಿತ್ತರಾಗಿ ಮತ್ತು ಉತ್ಸಾಹದಿಂದ ಇದ್ದೀರಿ?';

  @override
  String get assessWbQ2 =>
      'ನಿಮಗೆ ಎಷ್ಟು ಬಾರಿ ಬೇಸರ, ನಿರುತ್ಸಾಹ ಅಥವಾ ಕುಗ್ಗಿದ ಭಾವನೆ ಅನಿಸಿದೆ?';

  @override
  String get assessWbQ3 =>
      'ನೀವು ಸಾಮಾನ್ಯವಾಗಿ ಇಷ್ಟಪಡುವ ವಿಷಯಗಳನ್ನು ಎಷ್ಟು ಬಾರಿ ಆನಂದಿಸಿದ್ದೀರಿ?';

  @override
  String get assessWbQ4 =>
      'ಮುಂಬರುವ ದಿನಗಳ ಬಗ್ಗೆ ನಿಮಗೆ ಎಷ್ಟು ಬಾರಿ ಭರವಸೆ ಅನಿಸಿದೆ?';

  @override
  String get assessWbQ5 =>
      'ನೀವು ಎಷ್ಟು ಬಾರಿ ವಿಶ್ರಾಂತಿ ಪಡೆದ ಭಾವನೆಯೊಂದಿಗೆ ಎದ್ದಿದ್ದೀರಿ?';

  @override
  String get assessWbQ6 =>
      'ನಿದ್ರೆ ಬರಲು ಅಥವಾ ನಿದ್ರೆಯಲ್ಲೇ ಉಳಿಯಲು ಎಷ್ಟು ಬಾರಿ ಕಷ್ಟವಾಗಿದೆ?';

  @override
  String get assessWbQ7 =>
      'ಹಗಲಿನಲ್ಲಿ ನಿಮಗೆ ಎಷ್ಟು ಬಾರಿ ನಿದ್ದೆಮಂಪರು ಅಥವಾ ಸುಸ್ತು ಅನಿಸಿದೆ?';

  @override
  String get assessWbQ8 =>
      'ನೀವು ಎಷ್ಟು ಬಾರಿ ಹೆಚ್ಚುಕಡಿಮೆ ನಿಯಮಿತ ಸಮಯಕ್ಕೆ ಮಲಗಿದ್ದೀರಿ?';

  @override
  String get assessWbQ9 =>
      'ನಿಮಗೆ ಎಷ್ಟು ಬಾರಿ ಆತಂಕ ಅಥವಾ ಮನಸ್ಸನ್ನು ಬಿಡುವುಗೊಳಿಸಲು ಆಗದ ಭಾವನೆ ಅನಿಸಿದೆ?';

  @override
  String get assessWbQ10 =>
      'ದಿನ ನಿಮ್ಮಿಂದ ಬಯಸಿದ್ದನ್ನು ನಿಭಾಯಿಸಬಲ್ಲೆ ಎಂದು ನಿಮಗೆ ಎಷ್ಟು ಬಾರಿ ಅನಿಸಿದೆ?';

  @override
  String get assessWbQ11 => 'ನಿಮಗೆ ಎಷ್ಟು ಬಾರಿ ಕಿರಿಕಿರಿ ಅಥವಾ ಬೇಗ ಸಿಟ್ಟು ಬಂದಿದೆ?';

  @override
  String get assessWbQ12 => 'ನಿಮ್ಮದೇ ಎನಿಸುವ ಸಮಯ ನಿಮಗೆ ಎಷ್ಟು ಬಾರಿ ಸಿಕ್ಕಿದೆ?';

  @override
  String get assessWbQ13 =>
      'ನಿಮ್ಮ ಸುತ್ತಲಿನ ಜನರೊಂದಿಗೆ ನಿಮಗೆ ಎಷ್ಟು ಬಾರಿ ಹತ್ತಿರವೆನಿಸಿದೆ?';

  @override
  String get assessWbQ14 =>
      'ನಿಮಗೆ ಎಷ್ಟು ಬಾರಿ ಒಂಟಿತನ ಅಥವಾ ಹೊರಗುಳಿದ ಭಾವನೆ ಅನಿಸಿದೆ?';

  @override
  String get assessWbQ15 => 'ಬೇಕಾದಾಗ ಮಾತನಾಡಲು ನಿಮಗೆ ಎಷ್ಟು ಬಾರಿ ಯಾರಾದರೂ ಇದ್ದರು?';

  @override
  String get assessWbQ16 =>
      'ಎಂದಿಗಿಂತ ಹೆಚ್ಚು ನಿಮ್ಮಷ್ಟಕ್ಕೆ ನೀವೇ ಇರಬೇಕೆಂದು ಎಷ್ಟು ಬಾರಿ ಅನಿಸಿದೆ?';

  @override
  String get assessInsPhq9Title => 'ಮನಸ್ಥಿತಿ ಪರಿಶೀಲನೆ';

  @override
  String get assessInsPhq9Summary =>
      'ಬೇಸರದ ಮನಸ್ಥಿತಿ, ದಣಿವು ಮತ್ತು ಆಸಕ್ತಿ ಕಳೆದುಕೊಳ್ಳುವುದು ಎಷ್ಟು ಬಾರಿ ನಿಮಗೆ ಅಡ್ಡಿಯಾಗಿದೆ ಎಂದು ನೋಡುತ್ತದೆ. ಇದು ನಿಮಗೆ ವಿವರಣೆಯೊಂದಿಗೆ ಒಂದು ವ್ಯಾಪ್ತಿಯನ್ನು ಮತ್ತು ಮುಂದೇನು ಮಾಡಬಹುದು ಎಂಬ ಸಲಹೆಗಳನ್ನು ನೀಡುತ್ತದೆ.';

  @override
  String get assessInsPhq9Concern => 'ಬೇಸರದ ಮನಸ್ಥಿತಿ';

  @override
  String get assessInsPhq9Why =>
      'ಈ ಪ್ರಶ್ನೆಗಳು ವ್ಯಾಪಕವಾಗಿ ಬಳಸಲಾಗುವ ಮನಸ್ಥಿತಿ ಸ್ಕ್ರೀನಿಂಗ್‌ನ ಭಾಗ. ಬೇಸರದ ಮನಸ್ಥಿತಿ ದಿನನಿತ್ಯದ ಜೀವನದ ಮೇಲೆ ಎಷ್ಟು ಪ್ರಭಾವ ಬೀರಿದೆ ಎಂದು ಇವು ಒಟ್ಟಾಗಿ ತೋರಿಸುತ್ತವೆ.';

  @override
  String get assessInsPhq9Topic1 => 'ಕೆಲಸಗಳನ್ನು ಮಾಡುವುದರಲ್ಲಿ ಆಸಕ್ತಿ ಅಥವಾ ಖುಷಿ';

  @override
  String get assessInsPhq9Topic2 => 'ಬೇಸರ ಅಥವಾ ಭರವಸೆಯಿಲ್ಲದ ಭಾವನೆ';

  @override
  String get assessInsPhq9Topic3 => 'ನಿದ್ರೆ: ತುಂಬಾ ಕಡಿಮೆ ಅಥವಾ ತುಂಬಾ ಹೆಚ್ಚು';

  @override
  String get assessInsPhq9Topic4 => 'ದಣಿವು ಅಥವಾ ಕಡಿಮೆ ಶಕ್ತಿ';

  @override
  String get assessInsPhq9Topic5 => 'ಹಸಿವು: ತುಂಬಾ ಕಡಿಮೆ ಅಥವಾ ತುಂಬಾ ಹೆಚ್ಚು';

  @override
  String get assessInsPhq9Topic6 => 'ನಿಮ್ಮ ಬಗ್ಗೆ ನಿಮಗೆ ಹೇಗೆ ಅನಿಸುತ್ತಿದೆ';

  @override
  String get assessInsPhq9Topic7 => 'ದಿನನಿತ್ಯದ ವಿಷಯಗಳ ಮೇಲೆ ಏಕಾಗ್ರತೆ';

  @override
  String get assessInsPhq9Topic8 =>
      'ನಿಧಾನವಾಗಿ ಚಲಿಸುವುದು ಅಥವಾ ಮಾತನಾಡುವುದು, ಅಥವಾ ಚಡಪಡಿಕೆ';

  @override
  String get assessInsPhq9Topic9 =>
      'ಇಲ್ಲದಿದ್ದರೇ ಒಳ್ಳೆಯದಿತ್ತು ಎಂಬ ಯೋಚನೆಗಳು, ಅಥವಾ ನಿಮಗೆ ನೀವೇ ಹಾನಿ ಮಾಡಿಕೊಳ್ಳುವ ಯೋಚನೆಗಳು';

  @override
  String get assessInsGad7Title => 'ಆತಂಕ ಪರಿಶೀಲನೆ';

  @override
  String get assessInsGad7Summary =>
      'ಚಿಂತೆ, ಗಾಬರಿ ಮತ್ತು ಆತಂಕ ಎಷ್ಟು ಬಾರಿ ನಿಮಗೆ ಅಡ್ಡಿಯಾಗಿದೆ ಎಂದು ನೋಡುತ್ತದೆ. ಇದು ನಿಮಗೆ ವಿವರಣೆಯೊಂದಿಗೆ ಒಂದು ವ್ಯಾಪ್ತಿಯನ್ನು ಮತ್ತು ಮುಂದೇನು ಮಾಡಬಹುದು ಎಂಬ ಸಲಹೆಗಳನ್ನು ನೀಡುತ್ತದೆ.';

  @override
  String get assessInsGad7Concern => 'ಚಿಂತೆ ಮತ್ತು ಗಾಬರಿ';

  @override
  String get assessInsGad7Why =>
      'ಈ ಪ್ರಶ್ನೆಗಳು ವ್ಯಾಪಕವಾಗಿ ಬಳಸಲಾಗುವ ಆತಂಕ ಸ್ಕ್ರೀನಿಂಗ್‌ನ ಭಾಗ. ಚಿಂತೆ ದಿನನಿತ್ಯದ ಜೀವನದ ಮೇಲೆ ಎಷ್ಟು ಪ್ರಭಾವ ಬೀರಿದೆ ಎಂದು ಇವು ತೋರಿಸುತ್ತವೆ.';

  @override
  String get assessInsGad7Topic1 => 'ಗಾಬರಿ ಅಥವಾ ಆತಂಕದ ಭಾವನೆ';

  @override
  String get assessInsGad7Topic2 =>
      'ಚಿಂತೆಯನ್ನು ನಿಲ್ಲಿಸಲು ಅಥವಾ ನಿಯಂತ್ರಿಸಲು ಸಾಧ್ಯವಾಗುವುದು';

  @override
  String get assessInsGad7Topic3 => 'ಹಲವು ಬೇರೆ ಬೇರೆ ವಿಷಯಗಳ ಬಗ್ಗೆ ಚಿಂತೆ';

  @override
  String get assessInsGad7Topic4 => 'ವಿಶ್ರಾಂತಿ ಪಡೆಯಲು ಕಷ್ಟ';

  @override
  String get assessInsGad7Topic5 => 'ಸುಮ್ಮನೆ ಕೂರಲಾಗದಷ್ಟು ಚಡಪಡಿಕೆ';

  @override
  String get assessInsGad7Topic6 => 'ಬೇಗ ಕಿರಿಕಿರಿ ಅಥವಾ ಸಿಟ್ಟು';

  @override
  String get assessInsGad7Topic7 => 'ಏನೋ ಕೆಟ್ಟದು ಆಗಬಹುದು ಎಂಬ ಭಾವನೆ';

  @override
  String get assessInsPss10Title => 'ಒತ್ತಡ ಪರಿಶೀಲನೆ';

  @override
  String get assessStemLastMonth => 'ಕಳೆದ ತಿಂಗಳಲ್ಲಿ';

  @override
  String get assessInsPss10Summary =>
      'ಇತ್ತೀಚೆಗೆ ಜೀವನ ಎಷ್ಟು ಅನಿರೀಕ್ಷಿತ, ನಿಯಂತ್ರಣಕ್ಕೆ ಸಿಗದ ಮತ್ತು ಭಾರವೆನಿಸಿದೆ ಎಂದು ನೋಡುತ್ತದೆ. ಇದು ನಿಮಗೆ ಅನಿಸುವ ಒತ್ತಡವನ್ನು ಅಳೆಯುತ್ತದೆ, ಕಾಯಿಲೆಯನ್ನಲ್ಲ.';

  @override
  String get assessInsPss10Concern => 'ಒತ್ತಡ';

  @override
  String get assessInsPss10Why =>
      'ಈ ಪ್ರಶ್ನೆಗಳು ಜೀವನ ನಿಮಗೆ ಎಷ್ಟು ಒತ್ತಡದಾಯಕವೆನಿಸಿದೆ ಎಂದು ಅಳೆಯುತ್ತವೆ, ಇದು ಎಷ್ಟು ವಿಷಯಗಳು ನಡೆಯುತ್ತಿವೆ ಎಂಬುದಕ್ಕಿಂತ ಬೇರೆ.';

  @override
  String get assessInsPss10Topic1 => 'ಅನಿರೀಕ್ಷಿತ ಘಟನೆಯಿಂದ ಬೇಸರ';

  @override
  String get assessInsPss10Topic2 => 'ಮುಖ್ಯ ವಿಷಯಗಳನ್ನು ನಿಯಂತ್ರಿಸಲಾಗದ ಭಾವನೆ';

  @override
  String get assessInsPss10Topic3 => 'ಗಾಬರಿ ಮತ್ತು ಒತ್ತಡದ ಭಾವನೆ';

  @override
  String get assessInsPss10Topic4 => 'ವೈಯಕ್ತಿಕ ಸಮಸ್ಯೆಗಳನ್ನು ನಿಭಾಯಿಸುವ ವಿಶ್ವಾಸ';

  @override
  String get assessInsPss10Topic5 =>
      'ವಿಷಯಗಳು ನಿಮ್ಮ ಪರವಾಗಿ ನಡೆಯುತ್ತಿವೆ ಎಂಬ ಭಾವನೆ';

  @override
  String get assessInsPss10Topic6 => 'ಎಲ್ಲವನ್ನೂ ನಿಭಾಯಿಸಲಾಗದ ಭಾವನೆ';

  @override
  String get assessInsPss10Topic7 => 'ಕಿರಿಕಿರಿಗಳನ್ನು ನಿಯಂತ್ರಿಸಲು ಸಾಧ್ಯವಾಗುವುದು';

  @override
  String get assessInsPss10Topic8 => 'ಎಲ್ಲವೂ ನಿಮ್ಮ ಹಿಡಿತದಲ್ಲಿದೆ ಎಂಬ ಭಾವನೆ';

  @override
  String get assessInsPss10Topic9 => 'ನಿಮ್ಮ ನಿಯಂತ್ರಣದ ಹೊರಗಿನ ವಿಷಯಗಳಿಂದ ಸಿಟ್ಟು';

  @override
  String get assessInsPss10Topic10 => 'ಕಷ್ಟಗಳು ತುಂಬಾ ರಾಶಿಯಾಗುವುದು';

  @override
  String get assessInsIsiTitle => 'ನಿದ್ರೆ ಪರಿಶೀಲನೆ';

  @override
  String get assessInsIsiSummary =>
      'ನಿದ್ರೆ ಬರುವುದು, ನಿದ್ರೆಯಲ್ಲೇ ಉಳಿಯುವುದು, ಬೇಗ ಎಚ್ಚರವಾಗುವುದು ಮತ್ತು ನಿದ್ರೆ ನಿಮ್ಮ ದಿನಗಳ ಮೇಲೆ ಹೇಗೆ ಪ್ರಭಾವ ಬೀರುತ್ತದೆ ಎಂದು ನೋಡುತ್ತದೆ. ಇದು ನಿಮಗೆ ಒಂದು ವ್ಯಾಪ್ತಿ ಮತ್ತು ಉತ್ತಮ ರಾತ್ರಿಗಳಿಗಾಗಿ ಸಲಹೆಗಳನ್ನು ನೀಡುತ್ತದೆ.';

  @override
  String get assessInsIsiConcern => 'ನಿದ್ರೆಯ ತೊಂದರೆಗಳು';

  @override
  String get assessInsIsiWhy =>
      'ಈ ಪ್ರಶ್ನೆಗಳು ವ್ಯಾಪಕವಾಗಿ ಬಳಸಲಾಗುವ ನಿದ್ರೆ ಸ್ಕ್ರೀನಿಂಗ್‌ನ ಭಾಗ. ನಿದ್ರೆ ನಿಮ್ಮ ದಿನಗಳ ಮೇಲೆ ಎಷ್ಟು ಪ್ರಭಾವ ಬೀರಿದೆ ಎಂದು ಇವು ತೋರಿಸುತ್ತವೆ.';

  @override
  String get assessInsIsiTopic1 => 'ನಿದ್ರೆ ಬರಲು ಕಷ್ಟ';

  @override
  String get assessInsIsiTopic2 => 'ನಿದ್ರೆಯಲ್ಲೇ ಉಳಿಯಲು ಕಷ್ಟ';

  @override
  String get assessInsIsiTopic3 => 'ತುಂಬಾ ಬೇಗ ಎಚ್ಚರವಾಗುವುದು';

  @override
  String get assessInsIsiTopic4 => 'ಈಗಿನ ನಿಮ್ಮ ನಿದ್ರೆಯ ಬಗ್ಗೆ ತೃಪ್ತಿ';

  @override
  String get assessInsIsiTopic5 =>
      'ನಿದ್ರೆಯ ತೊಂದರೆಗಳು ಇತರರಿಗೆ ಎಷ್ಟು ಗಮನಕ್ಕೆ ಬರುತ್ತವೆ';

  @override
  String get assessInsIsiTopic6 => 'ನಿಮ್ಮ ನಿದ್ರೆಯ ಬಗ್ಗೆ ಚಿಂತೆ ಅಥವಾ ಸಂಕಟ';

  @override
  String get assessInsIsiTopic7 =>
      'ನಿದ್ರೆ ನಿಮ್ಮ ದಿನನಿತ್ಯದ ಕಾರ್ಯಗಳ ಮೇಲೆ ಹೇಗೆ ಪ್ರಭಾವ ಬೀರುತ್ತದೆ';

  @override
  String get assessInsBrsTitle => 'ಚೇತರಿಕೆ ಸಾಮರ್ಥ್ಯ ಪರಿಶೀಲನೆ';

  @override
  String get assessStemInGeneral => 'ಸಾಮಾನ್ಯವಾಗಿ ನಿಮ್ಮ ಬಗ್ಗೆ ಯೋಚಿಸಿದಾಗ';

  @override
  String get assessInsBrsSummary =>
      'ಕಷ್ಟದ ಸಮಯದ ನಂತರ ನೀವು ಸಾಮಾನ್ಯವಾಗಿ ಹೇಗೆ ಚೇತರಿಸಿಕೊಳ್ಳುತ್ತೀರಿ ಎಂದು ನೋಡುತ್ತದೆ. ಇದು ನೀವು ಬೆಳೆಸಬಹುದಾದ ಒಂದು ಸಾಮರ್ಥ್ಯವನ್ನು ವಿವರಿಸುತ್ತದೆ, ದೌರ್ಬಲ್ಯವನ್ನಲ್ಲ.';

  @override
  String get assessInsBrsConcern => 'ಕಷ್ಟದ ಸಮಯದಿಂದ ಚೇತರಿಸಿಕೊಳ್ಳುವುದು';

  @override
  String get assessInsBrsWhy =>
      'ಹಿನ್ನಡೆಗಳಿಂದ ನೀವು ಸಾಮಾನ್ಯವಾಗಿ ಹೇಗೆ ಚೇತರಿಸಿಕೊಳ್ಳುತ್ತೀರಿ ಎಂದು ತಿಳಿದರೆ, ಈಗಾಗಲೇ ಕೆಲಸ ಮಾಡುತ್ತಿರುವುದರ ಮೇಲೆ ಬೆಳೆಯುವ ಅಭ್ಯಾಸಗಳನ್ನು ಸೂಚಿಸಲು ಸಹಾಯವಾಗುತ್ತದೆ.';

  @override
  String get assessInsBrsTopic1 => 'ಕಷ್ಟದ ಸಮಯದ ನಂತರ ಬೇಗ ಚೇತರಿಸಿಕೊಳ್ಳುವುದು';

  @override
  String get assessInsBrsTopic2 => 'ಒತ್ತಡದ ಘಟನೆಗಳನ್ನು ದಾಟಲು ಕಷ್ಟವಾಗುವುದು';

  @override
  String get assessInsBrsTopic3 => 'ಒತ್ತಡದ ಘಟನೆಯಿಂದ ಚೇತರಿಸಿಕೊಳ್ಳುವುದು';

  @override
  String get assessInsBrsTopic4 =>
      'ಏನಾದರೂ ಕೆಟ್ಟದು ಆದಾಗ ಮತ್ತೆ ಸರಿಹೋಗಲು ಕಷ್ಟವಾಗುವುದು';

  @override
  String get assessInsBrsTopic5 => 'ಕಷ್ಟದ ಸಮಯವನ್ನು ದಾಟಿ ಬರುವುದು';

  @override
  String get assessInsBrsTopic6 => 'ಹಿನ್ನಡೆಗಳಿಂದ ಹೊರಬರಲು ತುಂಬಾ ಸಮಯ ಹಿಡಿಯುವುದು';

  @override
  String get assessInsUcla3Title => 'ಒಂಟಿತನ ಪರಿಶೀಲನೆ';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary =>
      'ಇತರರೊಂದಿಗೆ ಹತ್ತಿರವೆನಿಸುವ ಬಗ್ಗೆ ಮೂರು ಸಣ್ಣ ಪ್ರಶ್ನೆಗಳು. ಒಂಟಿತನ ಸಾಮಾನ್ಯ, ಮತ್ತು ಅದು ಬದಲಾಗಬಹುದು.';

  @override
  String get assessInsUcla3Concern => 'ಸಂಬಂಧಗಳಿಂದ ದೂರವಾದ ಭಾವನೆ';

  @override
  String get assessInsUcla3Why =>
      'ಸಂಬಂಧಗಳಿಂದ ದೂರವಾದ ಭಾವನೆ ನಿದ್ರೆ, ಮನಸ್ಥಿತಿ ಮತ್ತು ಒತ್ತಡದ ಮೇಲೆ ಪ್ರಭಾವ ಬೀರುತ್ತದೆ. ಇದಕ್ಕೆ ಗಮನ ಬೇಕೇ ಎಂದು ನೋಡಲು ಮೂರು ಪ್ರಶ್ನೆಗಳು ಸಾಕು.';

  @override
  String get assessInsUcla3Topic1 => 'ಸಾಂಗತ್ಯದ ಕೊರತೆ';

  @override
  String get assessInsUcla3Topic2 => 'ಹೊರಗುಳಿದ ಭಾವನೆ';

  @override
  String get assessInsUcla3Topic3 => 'ಇತರರಿಂದ ಪ್ರತ್ಯೇಕವಾದ ಭಾವನೆ';

  @override
  String get assessInsWho5Title => 'ಯೋಗಕ್ಷೇಮ ಸೂಚ್ಯಂಕ';

  @override
  String get assessInsWho5ShortTitle => 'ಯೋಗಕ್ಷೇಮ ಸೂಚ್ಯಂಕ';

  @override
  String get assessInsWho5Summary =>
      'ಸಕಾರಾತ್ಮಕ ಯೋಗಕ್ಷೇಮದ ಬಗ್ಗೆ ಐದು ಸಣ್ಣ ಪ್ರಶ್ನೆಗಳು: ಮನಸ್ಥಿತಿ, ಶಾಂತಿ, ಶಕ್ತಿ, ವಿಶ್ರಾಂತಿ ಮತ್ತು ಆಸಕ್ತಿ. ಹೆಚ್ಚಿನ ಉತ್ತರಗಳು ಉತ್ತಮ ಯೋಗಕ್ಷೇಮವನ್ನು ಸೂಚಿಸುತ್ತವೆ.';

  @override
  String get assessInsWho5Concern => 'ಕಡಿಮೆ ಯೋಗಕ್ಷೇಮ';

  @override
  String get assessInsWho5Why =>
      'ಇದು ಸಕಾರಾತ್ಮಕ ಯೋಗಕ್ಷೇಮದ ಸಂಕ್ಷಿಪ್ತ, ವ್ಯಾಪಕವಾಗಿ ಬಳಸಲಾಗುವ ಅಳತೆ.';

  @override
  String get assessInsWho5Topic1 => 'ಹರ್ಷಚಿತ್ತ ಮತ್ತು ಉತ್ಸಾಹದ ಭಾವನೆ';

  @override
  String get assessInsWho5Topic2 => 'ಶಾಂತ ಮತ್ತು ನಿರಾಳ ಭಾವನೆ';

  @override
  String get assessInsWho5Topic3 => 'ಚುರುಕು ಮತ್ತು ಹುರುಪಿನ ಭಾವನೆ';

  @override
  String get assessInsWho5Topic4 =>
      'ತಾಜಾ ಮತ್ತು ವಿಶ್ರಾಂತಿ ಪಡೆದ ಭಾವನೆಯೊಂದಿಗೆ ಎಚ್ಚರವಾಗುವುದು';

  @override
  String get assessInsWho5Topic5 =>
      'ನಿಮಗೆ ಆಸಕ್ತಿಯಿರುವ ವಿಷಯಗಳಿಂದ ತುಂಬಿದ ದಿನನಿತ್ಯದ ಜೀವನ';

  @override
  String get assessInsAsrsTitle => 'ಗಮನ ಪರಿಶೀಲನೆ';

  @override
  String get assessInsAsrsSummary =>
      'ದಿನನಿತ್ಯದ ಜೀವನದಲ್ಲಿ ಗಮನ ಮತ್ತು ಚಡಪಡಿಕೆಯನ್ನು ನೋಡುತ್ತದೆ.';

  @override
  String get assessInsAsrsConcern => 'ಗಮನ';

  @override
  String get assessInsPcptsd5Title => 'ಆಘಾತ ಸಂಬಂಧಿತ ಪರಿಶೀಲನೆ';

  @override
  String get assessInsPcptsd5Summary =>
      'ಹಿಂದಿನ ಕಷ್ಟದ ಅನುಭವವೊಂದು ಈಗಲೂ ನಿಮ್ಮ ಮೇಲೆ ಹೇಗೆ ಪ್ರಭಾವ ಬೀರುತ್ತಿರಬಹುದು ಎಂದು ನೋಡುತ್ತದೆ.';

  @override
  String get assessInsPcptsd5Concern => 'ಒಂದು ಕಷ್ಟದ ಅನುಭವ';

  @override
  String get assessInsMdqTitle => 'ಮನಸ್ಥಿತಿ ಏರಿಳಿತ ಪರಿಶೀಲನೆ';

  @override
  String get assessInsMdqSummary =>
      'ಅಸಾಮಾನ್ಯವಾಗಿ ಹೆಚ್ಚಿನ ಶಕ್ತಿ ಅಥವಾ ಮನಸ್ಥಿತಿಯ ಅವಧಿಗಳನ್ನು ನೋಡುತ್ತದೆ.';

  @override
  String get assessInsMdqConcern => 'ಮನಸ್ಥಿತಿಯ ಏರಿಳಿತಗಳು';

  @override
  String get assessAreaWellbeing => 'ಯೋಗಕ್ಷೇಮ';

  @override
  String get assessAreaMood => 'ಮನಸ್ಥಿತಿ';

  @override
  String get assessAreaAnxiety => 'ಆತಂಕ';

  @override
  String get assessAreaStress => 'ಒತ್ತಡ';

  @override
  String get assessAreaSleep => 'ನಿದ್ರೆ';

  @override
  String get assessAreaResilience => 'ಚೇತರಿಕೆ';

  @override
  String get assessAreaLoneliness => 'ಒಂಟಿತನ';

  @override
  String get assessAreaFocused => 'ಕೇಂದ್ರೀಕೃತ';

  @override
  String get assessDomainMood => 'ಮನಸ್ಥಿತಿ';

  @override
  String get assessDomainSleep => 'ನಿದ್ರೆ';

  @override
  String get assessDomainStress => 'ಒತ್ತಡ';

  @override
  String get assessDomainConnection => 'ಸಂಬಂಧಗಳು';

  @override
  String get assessTimeframeTwoWeeks => 'ಕಳೆದ ಎರಡು ವಾರ';

  @override
  String get assessTimeframeMonth => 'ಕಳೆದ ತಿಂಗಳು';

  @override
  String get assessTimeframeSixMonths => 'ಕಳೆದ ಆರು ತಿಂಗಳು';

  @override
  String get assessTimeframeGeneral => 'ಸಾಮಾನ್ಯವಾಗಿ';

  @override
  String get assessTimeframeEver => 'ಎಂದಾದರೂ';

  @override
  String get assessBandTypical => 'ಸಾಮಾನ್ಯ';

  @override
  String get assessBandSomewhatElevated => 'ಸ್ವಲ್ಪ ಹೆಚ್ಚು';

  @override
  String get assessBandElevated => 'ಹೆಚ್ಚು';

  @override
  String get assessBandTypicalLower => 'ಸಾಮಾನ್ಯ';

  @override
  String get assessBandSomewhatElevatedLower => 'ಸ್ವಲ್ಪ ಹೆಚ್ಚು';

  @override
  String get assessBandElevatedLower => 'ಹೆಚ್ಚು';

  @override
  String assessBandSentence(String band) {
    return 'ನಿಮ್ಮ ಫಲಿತಾಂಶ ವ್ಯಾಪ್ತಿಯ “$band” ಭಾಗದಲ್ಲಿದೆ';
  }

  @override
  String get assessWhenTwoWeeks => 'ಕಳೆದ ಎರಡು ವಾರಗಳ';

  @override
  String get assessWhenMonth => 'ಕಳೆದ ತಿಂಗಳ';

  @override
  String get assessWhenGeneral => 'ಸಾಮಾನ್ಯ ಸ್ಥಿತಿಯ';

  @override
  String assessNotDiagnosisNote(String when) {
    return 'ಇದು ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶ, ರೋಗನಿರ್ಣಯವಲ್ಲ. ಇದು $when ಕುರಿತ ನಿಮ್ಮ ಉತ್ತರಗಳನ್ನು ಪ್ರತಿಬಿಂಬಿಸುತ್ತದೆ ಮತ್ತು ಬದಲಾಗಬಹುದು.';
  }

  @override
  String get assessStepTalkTitle => 'ಮಾತನಾಡಿ ಹಗುರಾಗಿ';

  @override
  String get assessStepTalkDetail => 'ನಿಮ್ಮ AI ಒಡನಾಡಿಯೊಂದಿಗೆ, ಈಗಲೇ';

  @override
  String get assessStepProTitle => 'ತಜ್ಞರೊಂದಿಗೆ ಮಾತನಾಡುವುದನ್ನು ಪರಿಗಣಿಸಿ';

  @override
  String get assessStepProDetail => 'ಈ ವಾರ ಯಾರಿಗೆ ಸಮಯವಿದೆ ಎಂದು ನೋಡಿ';

  @override
  String get assessStepRemindTitle => 'ಎರಡು ವಾರಗಳಲ್ಲಿ ಮತ್ತೆ ಪರಿಶೀಲಿಸಿ';

  @override
  String get assessStepRemindDetail => 'ನಾವು ಒಮ್ಮೆ, ಸದ್ದಿಲ್ಲದೆ ನೆನಪಿಸುತ್ತೇವೆ';

  @override
  String get assessStepGentlerTitle => 'ಈ ವಾರ ಹೆಚ್ಚು ಸೌಮ್ಯ ದಿನಚರಿ';

  @override
  String get assessStepGentlerDetail =>
      'ಕಡಿಮೆ ಶಕ್ತಿಯ ದಿನಗಳಿಗಾಗಿ ಆರಿಸಿದ ಚಿಕ್ಕ ಸೆಷನ್‌ಗಳು';

  @override
  String get assessStepRoutineTitle => 'ನಿಮ್ಮ ದಿನಚರಿ ಮುಂದುವರಿಸಿ';

  @override
  String get assessStepRoutineReady => 'ಇಂದಿನ ನಿಮ್ಮ ಯೋಜನೆ ಸಿದ್ಧವಾಗಿದೆ';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return 'ಇಂದು: $total ರಲ್ಲಿ $done ಮುಗಿದಿದೆ';
  }

  @override
  String get assessIncompleteHeadline => 'ಈ ಪರಿಶೀಲನೆ ಇನ್ನೂ ಮುಗಿದಿಲ್ಲ';

  @override
  String assessIncompleteBody(int answered, int total) {
    return 'ನೀವು $total ರಲ್ಲಿ $answered ಪ್ರಶ್ನೆಗಳಿಗೆ ಉತ್ತರಿಸಿದ್ದೀರಿ. ಅರ್ಧ ಉತ್ತರಗಳಿಂದ ಫಲಿತಾಂಶ ತಪ್ಪು ದಾರಿಗೆ ಎಳೆಯಬಹುದು, ಹಾಗಾಗಿ ನಾವು ಅದನ್ನು ತೋರಿಸುವುದಿಲ್ಲ.';
  }

  @override
  String get assessIncompleteNextLabel => 'ನಿಮ್ಮ ಆಯ್ಕೆಗಳು';

  @override
  String assessResumeFromQuestion(int number) {
    return 'ಪ್ರಶ್ನೆ $number ರಿಂದ ಮುಂದುವರಿಸಿ';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಸುಮಾರು $count ನಿಮಿಷ ಬಾಕಿ',
      one: 'ಸುಮಾರು ಒಂದು ನಿಮಿಷ ಬಾಕಿ',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => 'ಮತ್ತೆ ಆರಂಭಿಸಿ';

  @override
  String get assessStartAgainFresh => 'ಮೊದಲ ಪ್ರಶ್ನೆಯಿಂದ ಆರಂಭಿಸಿ';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಉಳಿಸಿದ ನಿಮ್ಮ $count ಉತ್ತರಗಳನ್ನು ಅಳಿಸುತ್ತದೆ',
      one: 'ಉಳಿಸಿದ ನಿಮ್ಮ ಒಂದು ಉತ್ತರವನ್ನು ಅಳಿಸುತ್ತದೆ',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline => 'ನಿಮ್ಮ ಉತ್ತರಗಳು ಸಾಮಾನ್ಯ ಮಟ್ಟದಲ್ಲಿವೆ';

  @override
  String get assessTypicalBody =>
      'ಈ ಪರಿಶೀಲನೆ ಮಾಡುವ ಹೆಚ್ಚಿನವರೊಂದಿಗೆ ಹೋಲಿಸಿದರೆ, ನಿಮ್ಮ ಉತ್ತರಗಳು ಸದ್ಯಕ್ಕೆ ಯಾವುದೇ ನಿರ್ದಿಷ್ಟ ಕಾಳಜಿಯನ್ನು ಸೂಚಿಸುವುದಿಲ್ಲ. ವಿಷಯಗಳು ಬದಲಾದರೆ, ಯಾವಾಗ ಬೇಕಾದರೂ ಮತ್ತೆ ಮಾಡಬಹುದು.';

  @override
  String get assessNextKeepGoing => 'ಹೀಗೆಯೇ ಮುಂದುವರಿಸಿ';

  @override
  String get assessMildHeadline => 'ನಿಮ್ಮ ಉತ್ತರಗಳು ಸ್ವಲ್ಪ ಹೆಚ್ಚಿನ ಮಟ್ಟದಲ್ಲಿವೆ';

  @override
  String assessMildBody(String concern, String when) {
    return '$when ಕುರಿತ ನಿಮ್ಮ ಕೆಲವು ಉತ್ತರಗಳು, $concern ಆಗಾಗ ಅಡ್ಡಿಯಾಗುತ್ತಿದೆ ಎಂದು ಸೂಚಿಸುತ್ತವೆ. ಇದರ ಮೇಲೆ ಕಣ್ಣಿಡುವುದು ಒಳ್ಳೆಯದು, ಮತ್ತು ಸಣ್ಣ ಬದಲಾವಣೆಗಳು ಹೆಚ್ಚಾಗಿ ಸಹಾಯ ಮಾಡುತ್ತವೆ. ಯಾಕೆ ಎಂದು ಸ್ಕ್ರೀನಿಂಗ್ ಹೇಳಲಾರದು.';
  }

  @override
  String get assessNextWhatYouCanDo => 'ಮುಂದೆ ನೀವು ಏನು ಮಾಡಬಹುದು';

  @override
  String get assessElevatedHeadline => 'ನಿಮ್ಮ ಉತ್ತರಗಳು ಹೆಚ್ಚಿನ ಮಟ್ಟದಲ್ಲಿವೆ';

  @override
  String assessElevatedBody(String concern, String when) {
    return '$when ಕುರಿತ ನಿಮ್ಮ ಹಲವು ಉತ್ತರಗಳು, $concern ಅಡ್ಡಿಯಾಗುತ್ತಿದೆ ಎಂದು ಸೂಚಿಸುತ್ತವೆ. ಇದಕ್ಕೆ ಗಮನ ಕೊಡುವುದು ಒಳ್ಳೆಯದು, ಮತ್ತು ಇದು ಸಾಮಾನ್ಯ. ಯಾಕೆ ಎಂದು ಸ್ಕ್ರೀನಿಂಗ್ ಹೇಳಲಾರದು.';
  }

  @override
  String get assessReviewHeadline => 'ತಜ್ಞರ ಪರಿಶೀಲನೆ ಶಿಫಾರಸು ಮಾಡಲಾಗಿದೆ';

  @override
  String get assessReviewBody =>
      'ನಿಮ್ಮ ಕೆಲವು ಉತ್ತರಗಳ ಪ್ರಕಾರ, ಶೀಘ್ರದಲ್ಲೇ ಅರ್ಹ ತಜ್ಞರೊಂದಿಗೆ ಮಾತನಾಡುವುದು ಸಹಾಯ ಮಾಡಬಹುದು. ಇದು ರೋಗನಿರ್ಣಯವಲ್ಲ. ಸಹಾಯ ಮಾಡಲು ತರಬೇತಿ ಪಡೆದವರೊಂದಿಗೆ ಸರಿಯಾಗಿ ಮಾತನಾಡಲು ಇದೊಂದು ಸೂಚನೆ.';

  @override
  String get assessNextMeantime => 'ಅಲ್ಲಿಯವರೆಗೆ';

  @override
  String get assessStepBreathingResetTitle => 'ಮೂರು ನಿಮಿಷದ ಉಸಿರಾಟದ ರೀಸೆಟ್';

  @override
  String get assessStepBreathingResetDetail => 'ಈ ಕ್ಷಣಕ್ಕಾಗಿ';

  @override
  String get assessStepSleepTitle => 'ನಿದ್ರೆಗೆ ಬೆಂಬಲ';

  @override
  String get assessStepSleepDetail =>
      'ವಿಶ್ರಾಂತಿ ಆಡಿಯೊ ಮತ್ತು ಸೌಮ್ಯ ನಿದ್ರೆಯ ದಿನಚರಿಗಳು';

  @override
  String get assessStepStressTitle => 'ಒತ್ತಡಕ್ಕಾಗಿ ಉಸಿರಾಟ';

  @override
  String get assessStepStressDetail =>
      'ಮನಸ್ಸನ್ನು ಬಿಡುವುಗೊಳಿಸಲು ಸಹಾಯ ಮಾಡುವ ಸಣ್ಣ ಅಭ್ಯಾಸಗಳು';

  @override
  String get assessStepTakeMoodCheck => 'ಮನಸ್ಥಿತಿ ಪರಿಶೀಲನೆ ಮಾಡಿ';

  @override
  String get assessStepTakeSleepCheck => 'ನಿದ್ರೆ ಪರಿಶೀಲನೆ ಮಾಡಿ';

  @override
  String get assessStepTakeStressCheck => 'ಒತ್ತಡ ಪರಿಶೀಲನೆ ಮಾಡಿ';

  @override
  String get assessStepTakeLonelinessCheck => 'ಒಂಟಿತನ ಪರಿಶೀಲನೆ ಮಾಡಿ';

  @override
  String assessStepTakeCheckWhy(String area) {
    return '$area ಎದ್ದು ಕಂಡಿದ್ದರಿಂದ ಸೂಚಿಸಲಾಗಿದೆ';
  }

  @override
  String get assessAreasReviewBody =>
      'ಒಂದೇ ಬಾರಿಗೆ ಹಲವು ಅಂಶಗಳು ಎದ್ದು ಕಾಣುತ್ತಿವೆ. ಅರ್ಹ ತಜ್ಞರು ಇದನ್ನು ಅರ್ಥಮಾಡಿಕೊಳ್ಳಲು ಸಹಾಯ ಮಾಡಬಹುದು. ಇದು ರೋಗನಿರ್ಣಯವಲ್ಲ. ಸಹಾಯ ಮಾಡಲು ತರಬೇತಿ ಪಡೆದವರೊಂದಿಗೆ ಸರಿಯಾಗಿ ಮಾತನಾಡಲು ಇದೊಂದು ಸೂಚನೆ.';

  @override
  String get assessAreasTypicalBody =>
      'ಮನಸ್ಥಿತಿ, ನಿದ್ರೆ, ಒತ್ತಡ ಮತ್ತು ಸಂಬಂಧಗಳಲ್ಲಿ, ನಿಮ್ಮ ಉತ್ತರಗಳು ಸದ್ಯಕ್ಕೆ ಯಾವುದೇ ನಿರ್ದಿಷ್ಟ ಕಾಳಜಿಯನ್ನು ಸೂಚಿಸುವುದಿಲ್ಲ. ವಿಷಯಗಳು ಬದಲಾದರೆ, ಯಾವಾಗ ಬೇಕಾದರೂ ಮತ್ತೆ ಮಾಡಬಹುದು.';

  @override
  String get assessAreasOneHeadline => 'ಹೆಚ್ಚಿನ ಅಂಶಗಳು ಸಾಮಾನ್ಯ ಮಟ್ಟದಲ್ಲಿವೆ';

  @override
  String assessAreasOneBody(String area) {
    return '$area ಸ್ವಲ್ಪ ಗಮನ ಕೊಡಬೇಕಾದ ಅಂಶವಾಗಿ ಎದ್ದು ಕಾಣುತ್ತಿದೆ. ಯಾಕೆ ಎಂದು ಸ್ಕ್ರೀನಿಂಗ್ ಹೇಳಲಾರದು, ಮತ್ತು ಇಂತಹವು ಹೆಚ್ಚಾಗಿ ಬದಲಾಗುತ್ತವೆ.';
  }

  @override
  String get assessAreasSomeHeadline => 'ಕೆಲವು ಅಂಶಗಳಿಗೆ ಸ್ವಲ್ಪ ಗಮನ ಬೇಕಿರಬಹುದು';

  @override
  String assessAreasSomeBody(String areas) {
    return '$areas ಎದ್ದು ಕಾಣುತ್ತಿವೆ. ಇದು ಸಾಮಾನ್ಯ, ಮತ್ತು ಒಂದರಲ್ಲಿ ಸಣ್ಣ ಬದಲಾವಣೆಗಳು ಹೆಚ್ಚಾಗಿ ಉಳಿದವುಗಳಿಗೂ ಸಹಾಯ ಮಾಡುತ್ತವೆ. ಯಾಕೆ ಎಂದು ಸ್ಕ್ರೀನಿಂಗ್ ಹೇಳಲಾರದು.';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first ಮತ್ತು $last';
  }

  @override
  String get assessListSeparator => ', ';

  @override
  String get assessBadgeCompleted => 'ಪೂರ್ಣಗೊಂಡಿದೆ';

  @override
  String get assessBadgeIncomplete => 'ಅಪೂರ್ಣ';

  @override
  String get assessBadgeReview => 'ಪರಿಶೀಲನೆ ಸೂಚಿಸಲಾಗಿದೆ';

  @override
  String get assessErrorOffline =>
      'ನೀವು ಆಫ್‌ಲೈನ್ ಇದ್ದೀರಿ ಅಥವಾ ಸರ್ವರ್ ತಲುಪಲು ಆಗುತ್ತಿಲ್ಲ.';

  @override
  String get assessErrorNoSession => 'ಈ ಪರಿಶೀಲನೆ ಈಗ ಪ್ರಗತಿಯಲ್ಲಿಲ್ಲ.';

  @override
  String get assessToday => 'ಇಂದು';

  @override
  String get assessYesterday => 'ನಿನ್ನೆ';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ದಿನಗಳ ಹಿಂದೆ',
      one: '1 ದಿನದ ಹಿಂದೆ',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ವಾರಗಳ ಹಿಂದೆ',
      one: '1 ವಾರದ ಹಿಂದೆ',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ತಿಂಗಳುಗಳ ಹಿಂದೆ',
      one: '1 ತಿಂಗಳ ಹಿಂದೆ',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪ್ರಶ್ನೆಗಳು',
      one: '1 ಪ್ರಶ್ನೆ',
    );
    return '$_temp0 · $minutes ನಿಮಿಷ';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪ್ರಶ್ನೆಗಳು',
      one: '1 ಪ್ರಶ್ನೆ',
    );
    return '$_temp0 · ಸುಮಾರು $minutes ನಿಮಿಷ';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪ್ರಶ್ನೆಗಳು',
      one: '1 ಪ್ರಶ್ನೆ',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => 'ಪ್ರಗತಿಯಲ್ಲಿದೆ';

  @override
  String get assessStatusNotStarted => 'ಆರಂಭಿಸಿಲ್ಲ';

  @override
  String get assessNotDiagnosisShort =>
      'ಇದು ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶ, ರೋಗನಿರ್ಣಯವಲ್ಲ.';

  @override
  String get assessOfflineTitle => 'ನೀವು ಆಫ್‌ಲೈನ್ ಇದ್ದೀರಿ';

  @override
  String get assessOfflineBody =>
      'ನಿಮ್ಮ ಉತ್ತರಗಳು ಈ ಸಾಧನದಲ್ಲಿ ಉಳಿದಿವೆ ಮತ್ತು ನೀವು ಮತ್ತೆ ಆನ್‌ಲೈನ್ ಬಂದಾಗ ಸಿಂಕ್ ಆಗುತ್ತವೆ.';

  @override
  String get assessRetry => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String assessAnsweredOf(int done, int total) {
    return '$total ರಲ್ಲಿ $done ಉತ್ತರಿಸಲಾಗಿದೆ';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return '$total ರಲ್ಲಿ $done ಉತ್ತರಿಸಲಾಗಿದೆ · ನಿಮ್ಮ ಉತ್ತರಗಳು 7 ದಿನ ಉಳಿಯುತ್ತವೆ';
  }

  @override
  String get assessResume => 'ಮುಂದುವರಿಸಿ';

  @override
  String assessResumeCheck(String check) {
    return '$check ಮುಂದುವರಿಸಿ';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return 'ಸೂಚಿಸಿದ್ದು: $check. $reason';
  }

  @override
  String get assessSuggestedNext => 'ಮುಂದಿನ ಸಲಹೆ';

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
      'ಗಮನ, ಆಘಾತ ಸಂಬಂಧಿತ ಮತ್ತು ಇತರ ಕೇಂದ್ರೀಕೃತ ಸ್ಕ್ರೀನಿಂಗ್‌ಗಳು ತಜ್ಞರೊಂದಿಗೆ ಮೊದಲ ಮಾತುಕತೆಯ ನಂತರ ತೆರೆಯುತ್ತವೆ.';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area: ಹೇಳಲು ಸಾಕಷ್ಟು ಉತ್ತರಗಳಿಲ್ಲ';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area: $band';
  }

  @override
  String get assessDomainNotEnough => 'ಸಾಕಷ್ಟು ಉತ್ತರಗಳಿಲ್ಲ';

  @override
  String get assessScreeningResultEyebrow => 'ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶ';

  @override
  String get assessReviewCardTitle => 'ಶೀಘ್ರದಲ್ಲೇ ತಜ್ಞರೊಂದಿಗೆ ಮಾತನಾಡಿ';

  @override
  String get assessReviewCardBody =>
      'ಬುಕ್ ಮಾಡುವಾಗ ಈ ಫಲಿತಾಂಶವನ್ನು ಹಂಚಿಕೊಳ್ಳಬಹುದು, ಹಾಗಾಗಿ ಮೊದಲಿನಿಂದ ವಿವರಿಸಬೇಕಾಗಿಲ್ಲ.';

  @override
  String get assessFindProfessional => 'ತಜ್ಞರನ್ನು ಹುಡುಕಿ';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return 'ಈಗ ನಿಮಗೆ ಅಸುರಕ್ಷಿತ ಅನಿಸಿದರೆ, ಸ್ಥಳೀಯ ತುರ್ತು ಸೇವೆಗಳನ್ನು (112) ಅಥವಾ $crisisLine ಅನ್ನು ಸಂಪರ್ಕಿಸಿ.';
  }

  @override
  String get assessGetHelpNow => 'ಈಗಲೇ ಸಹಾಯ ಪಡೆಯಿರಿ';

  @override
  String get assessRemindToast => 'ಎರಡು ವಾರಗಳಲ್ಲಿ ಒಮ್ಮೆ ನಿಮಗೆ ನೆನಪಿಸುತ್ತೇವೆ';

  @override
  String get assessStartAgainTitle => 'ಮತ್ತೆ ಆರಂಭಿಸಬೇಕೇ?';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ಉಳಿಸಿದ ನಿಮ್ಮ $count ಉತ್ತರಗಳು ಅಳಿಸಲ್ಪಡುತ್ತವೆ. ಇದನ್ನು ಹಿಂಪಡೆಯಲು ಆಗುವುದಿಲ್ಲ.',
      one:
          'ಉಳಿಸಿದ ನಿಮ್ಮ ಒಂದು ಉತ್ತರ ಅಳಿಸಲ್ಪಡುತ್ತದೆ. ಇದನ್ನು ಹಿಂಪಡೆಯಲು ಆಗುವುದಿಲ್ಲ.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => 'ನನ್ನ ಉತ್ತರಗಳು ಇರಲಿ';

  @override
  String assessSharedWith(String name) {
    return '$name ಅವರೊಂದಿಗೆ ಹಂಚಿಕೊಳ್ಳಲಾಗಿದೆ';
  }

  @override
  String get assessSharedBody =>
      'ಅವರು ಈ ಫಲಿತಾಂಶ, ಅದರ ದಿನಾಂಕ ಮತ್ತು ಆವೃತ್ತಿಯನ್ನು ನೋಡುತ್ತಾರೆ. ನಿಮ್ಮ ಮೂಲ ಉತ್ತರಗಳನ್ನಲ್ಲ.';

  @override
  String get assessStop => 'ನಿಲ್ಲಿಸಿ';

  @override
  String get assessStopSharing => 'ಹಂಚಿಕೆ ನಿಲ್ಲಿಸಿ';

  @override
  String get assessSharingStopped => 'ಹಂಚಿಕೆ ನಿಲ್ಲಿಸಲಾಗಿದೆ';

  @override
  String get assessHowWorkedOut => 'ಇದನ್ನು ಹೇಗೆ ಲೆಕ್ಕ ಹಾಕಲಾಗುತ್ತದೆ';

  @override
  String get assessHowWorkedOutBody =>
      'ಪ್ರತಿ ಉತ್ತರಕ್ಕೂ ನಿಗದಿತ ಮೌಲ್ಯವಿದೆ. ನಾವು ಅವುಗಳನ್ನು ಪರೀಕ್ಷಿತ ಸ್ಕೋರಿಂಗ್ ನಿಯಮಗಳಿಂದ ಕೂಡಿಸುತ್ತೇವೆ, ಎಂದಿಗೂ AI ಯಿಂದ ಅಲ್ಲ, ಮತ್ತು ಒಟ್ಟು ಮೊತ್ತವನ್ನು ಮೂರು ವ್ಯಾಪ್ತಿಗಳಲ್ಲಿ ಒಂದರಲ್ಲಿ ಇಡುತ್ತೇವೆ. ಒಂದೇ ಉತ್ತರಗಳು ಯಾವಾಗಲೂ ಒಂದೇ ಫಲಿತಾಂಶ ನೀಡುತ್ತವೆ.';

  @override
  String get assessHowCheck => 'ಪರಿಶೀಲನೆ';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check ($code)';
  }

  @override
  String get assessHowInstrumentVersion => 'ಸಾಧನದ ಆವೃತ್ತಿ';

  @override
  String get assessHowScoringVersion => 'ಸ್ಕೋರಿಂಗ್ ಆವೃತ್ತಿ';

  @override
  String get assessHowWordingVersion => 'ಪದರಚನೆಯ ಆವೃತ್ತಿ';

  @override
  String get assessHowYourTotal => 'ನಿಮ್ಮ ಒಟ್ಟು';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score (ಸಾಧ್ಯ $min ರಿಂದ $max)';
  }

  @override
  String get assessHowYourScore => 'ನಿಮ್ಮ ಅಂಕ';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return 'ಸರಾಸರಿ $score (ಸಾಧ್ಯ $min ರಿಂದ $max)';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent% (ಒಟ್ಟು $score, $max ರಲ್ಲಿ)';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return '$max ರಲ್ಲಿ $score ತಪಾಸಣಾ ಪ್ರಶ್ನೆಗಳು ಹೊಂದಿಕೆಯಾಗಿವೆ';
  }

  @override
  String get assessHowSource => 'ಮೂಲ';

  @override
  String get assessHowSkipped => 'ಬಿಟ್ಟವು';

  @override
  String get assessHowCompleted => 'ಪೂರ್ಣಗೊಂಡದ್ದು';

  @override
  String get assessHowWorkedOutNote =>
      'ಒಟ್ಟು ಮೊತ್ತವನ್ನು ಮಾತ್ರ ಬಳಸಿ ಎಂದಿಗೂ ರೋಗನಿರ್ಣಯ ಅಥವಾ ಚಿಕಿತ್ಸೆ ನಿರ್ಧರಿಸುವುದಿಲ್ಲ. ಸರಿಯಾದ ಮಾತುಕತೆಯೊಂದಿಗೆ, ಅರ್ಹ ತಜ್ಞರು ಮಾತ್ರ ಅದನ್ನು ಮಾಡಬಹುದು.';

  @override
  String get assessShareTitle => 'ಹಂಚಿಕೊಳ್ಳಿ ಅಥವಾ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String assessShareWith(String name) {
    return '$name ಅವರೊಂದಿಗೆ ಹಂಚಿಕೊಳ್ಳಿ';
  }

  @override
  String get assessYourProfessional => 'ನಿಮ್ಮ ತಜ್ಞರು';

  @override
  String get assessShareBeforeConsultation => 'ನಿಮ್ಮ ಮುಂದಿನ ಸಮಾಲೋಚನೆಗೆ ಮುನ್ನ';

  @override
  String assessShareAgreeSemantic(String name) {
    return 'ಈ ಫಲಿತಾಂಶ, ಅದರ ದಿನಾಂಕ ಮತ್ತು ಆವೃತ್ತಿಯನ್ನು $name ಅವರೊಂದಿಗೆ ಹಂಚಿಕೊಳ್ಳಲು ನಾನು ಒಪ್ಪುತ್ತೇನೆ';
  }

  @override
  String assessShareAgree(String name) {
    return 'ಈ ಫಲಿತಾಂಶ, ಅದರ ದಿನಾಂಕ ಮತ್ತು ಆವೃತ್ತಿಯನ್ನು $name ಅವರೊಂದಿಗೆ ಹಂಚಿಕೊಳ್ಳಲು ನಾನು ಒಪ್ಪುತ್ತೇನೆ. ಯಾವಾಗ ಬೇಕಾದರೂ ಹಂಚಿಕೆ ನಿಲ್ಲಿಸಬಹುದು.';
  }

  @override
  String get assessShareResult => 'ಫಲಿತಾಂಶ ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String assessShareAlready(String name) {
    return 'ಈ ಫಲಿತಾಂಶವನ್ನು $name ಅವರೊಂದಿಗೆ ಹಂಚಿಕೊಳ್ಳಲಾಗಿದೆ.';
  }

  @override
  String get assessDownloadSummary => 'ಸಾರಾಂಶ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ (PDF)';

  @override
  String get assessSummarySaved =>
      'ಸಾರಾಂಶವನ್ನು ನಿಮ್ಮ ಡೌನ್‌ಲೋಡ್‌ಗಳಿಗೆ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get assessShareNote =>
      'ನಿಮ್ಮ ಮೂಲ ಉತ್ತರಗಳನ್ನು ಎಂದಿಗೂ ಹಂಚಿಕೊಳ್ಳುವುದಿಲ್ಲ. ಸಾರಾಂಶದಲ್ಲಿ ಪರಿಶೀಲನೆ, ದಿನಾಂಕ, ಆವೃತ್ತಿ ಮತ್ತು ವ್ಯಾಪ್ತಿ ಇರುತ್ತದೆ, ಸ್ಕ್ರೀನಿಂಗ್ ಟಿಪ್ಪಣಿಯೊಂದಿಗೆ.';

  @override
  String get assessWhyTitle => 'ಇದನ್ನು ಯಾಕೆ ಕೇಳುತ್ತೇವೆ';

  @override
  String assessWhyTopic(String topic) {
    return 'ಈ ಪ್ರಶ್ನೆ ಇದರ ಬಗ್ಗೆ: $topic.';
  }

  @override
  String get assessWhyPrivacy =>
      'ನೀವು ಹಂಚಿಕೊಳ್ಳಲು ಆರಿಸದ ಹೊರತು ನಿಮ್ಮ ಉತ್ತರಗಳು ನಿಮಗೆ ಮಾತ್ರ ಖಾಸಗಿ. ಯಾವಾಗ ಬೇಕಾದರೂ ವಿರಾಮ ತೆಗೆದುಕೊಳ್ಳಬಹುದು.';

  @override
  String get assessGotIt => 'ಅರ್ಥವಾಯಿತು';

  @override
  String get assessLockedTitle => 'ಇದು ನಿಮಗೆ ಇನ್ನೂ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get assessLockedBody =>
      'ತಜ್ಞರೊಂದಿಗೆ ಮೊದಲ ಮಾತುಕತೆಯ ನಂತರ ಕೇಂದ್ರೀಕೃತ ಸ್ಕ್ರೀನಿಂಗ್‌ಗಳು ತೆರೆಯುತ್ತವೆ, ಹಾಗಾಗಿ ಫಲಿತಾಂಶವನ್ನು ಯಾರಾದರೂ ನಿಮ್ಮೊಂದಿಗೆ ನೋಡಬಹುದು.';

  @override
  String get assessBackToAssessments => 'ಮೌಲ್ಯಮಾಪನಗಳಿಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get assessNotFoundTitle => 'ಈ ಪರಿಶೀಲನೆ ಸಿಗಲಿಲ್ಲ';

  @override
  String get assessNotFoundBody =>
      'ಇದರ ಹೆಸರು ಬದಲಾಗಿರಬಹುದು ಅಥವಾ ನಿವೃತ್ತಿಗೊಳಿಸಿರಬಹುದು. ನಿಮ್ಮ ಉಳಿಸಿದ ಉತ್ತರಗಳು ಮತ್ತು ಫಲಿತಾಂಶಗಳು ಸುರಕ್ಷಿತವಾಗಿವೆ.';

  @override
  String get assessFirstResult => 'ಈ ಪರಿಶೀಲನೆಯ ನಿಮ್ಮ ಮೊದಲ ಫಲಿತಾಂಶ.';

  @override
  String assessLastTime(String date, String band) {
    return 'ಕಳೆದ ಬಾರಿ, $date: $band.';
  }

  @override
  String get assessHistoryLink => 'ಇತಿಹಾಸ';

  @override
  String get assessConsentScreening =>
      'ಇದು ಸ್ಕ್ರೀನಿಂಗ್, ರೋಗನಿರ್ಣಯವಲ್ಲ ಎಂದು ನನಗೆ ಅರ್ಥವಾಗಿದೆ';

  @override
  String get assessConsentRequired => 'ಮುಂದುವರಿಯಲು ಅಗತ್ಯ';

  @override
  String get assessConsentProcess =>
      'ನನ್ನ ಫಲಿತಾಂಶ ತೋರಿಸಲು ನನ್ನ ಉತ್ತರಗಳನ್ನು ಪ್ರಕ್ರಿಯೆಗೊಳಿಸಿ';

  @override
  String assessConsentShare(String name) {
    return 'ಈ ಫಲಿತಾಂಶವನ್ನು $name ಅವರೊಂದಿಗೆ ಹಂಚಿಕೊಳ್ಳಿ';
  }

  @override
  String get assessConsentShareDetail =>
      'ಐಚ್ಛಿಕ · ನಿಮ್ಮ ಮುಂದಿನ ಸಮಾಲೋಚನೆಗೆ ಮುನ್ನ';

  @override
  String get assessScreeningEyebrow => 'ಸ್ಕ್ರೀನಿಂಗ್';

  @override
  String assessAboutMinutes(int minutes) {
    return 'ಸುಮಾರು $minutes ನಿಮಿಷ';
  }

  @override
  String get assessSkipAnyQuestion => 'ಯಾವುದೇ ಪ್ರಶ್ನೆ ಬಿಟ್ಟುಬಿಡಬಹುದು';

  @override
  String get assessBoundaryNote =>
      'ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶ ರೋಗನಿರ್ಣಯವಲ್ಲ. ಅರ್ಹ ತಜ್ಞರು ಮಾತ್ರ ರೋಗನಿರ್ಣಯ ಮಾಡಬಹುದು ಅಥವಾ ಚಿಕಿತ್ಸೆ ಶಿಫಾರಸು ಮಾಡಬಹುದು.';

  @override
  String get assessExpectPrivate =>
      'ನಿಮಗೆ ಮಾತ್ರ ಖಾಸಗಿ. ನೀವು ಫಲಿತಾಂಶ ಹಂಚಿಕೊಳ್ಳಲು ಆರಿಸದ ಹೊರತು ನಿಮ್ಮ ಉತ್ತರಗಳನ್ನು ಯಾರೂ ನೋಡುವುದಿಲ್ಲ.';

  @override
  String get assessExpectPause =>
      'ಯಾವಾಗ ಬೇಕಾದರೂ ವಿರಾಮ ತೆಗೆದುಕೊಳ್ಳಿ. ಉತ್ತರಗಳು 7 ದಿನ ಉಳಿಯುತ್ತವೆ, ಯಾವುದೇ ಸಾಧನದಲ್ಲಿ.';

  @override
  String get assessExpectOnScreen =>
      'ನಿಮ್ಮ ಫಲಿತಾಂಶ ಸ್ಕ್ರೀನ್ ಮೇಲೆ ಕಾಣಿಸುತ್ತದೆ, ಎಂದಿಗೂ ಅಧಿಸೂಚನೆಯಲ್ಲಿ ಅಲ್ಲ.';

  @override
  String get assessBeforeYouStart => 'ಆರಂಭಿಸುವ ಮುನ್ನ';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title. $detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return 'ಪ್ರಶ್ನೆಗಳು $code ನಿಂದ ಬಂದಿವೆ, ಪರವಾನಗಿ ಅಡಿಯಲ್ಲಿ ಬಳಸಲಾಗಿದೆ ಮತ್ತು ನಮ್ಮ ಕ್ಲಿನಿಕಲ್ ತಂಡ ಪರಿಶೀಲಿಸಿದೆ.';
  }

  @override
  String get assessSourceOwn =>
      'ಪ್ರಶ್ನೆಗಳನ್ನು Mettafy ಕ್ಲಿನಿಕಲ್ ತಂಡ ಸರಳ ಭಾಷೆಯಲ್ಲಿ ಬರೆದಿದೆ.';

  @override
  String get assessStartCheck => 'ಪರಿಶೀಲನೆ ಆರಂಭಿಸಿ';

  @override
  String get assessTickToContinue =>
      'ಮುಂದುವರಿಯಲು ಮೊದಲ ಎರಡು ಬಾಕ್ಸ್‌ಗಳನ್ನು ಟಿಕ್ ಮಾಡಿ.';

  @override
  String get assessHistoryNote =>
      'ಫಲಿತಾಂಶಗಳನ್ನು ಅದೇ ಪರಿಶೀಲನೆಯ ನಿಮ್ಮದೇ ಹಿಂದಿನ ಫಲಿತಾಂಶಗಳೊಂದಿಗೆ ಮಾತ್ರ ಹೋಲಿಸಲಾಗುತ್ತದೆ. ಯಾವುದನ್ನಾದರೂ ಅಳಿಸಬಹುದು.';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · ಆವೃತ್ತಿ $version';
  }

  @override
  String get assessDeleteTitle => 'ಈ ಫಲಿತಾಂಶ ಅಳಿಸಬೇಕೇ?';

  @override
  String assessDeleteBody(String check, String date) {
    return '$date ರ ನಿಮ್ಮ $check ನಿಮ್ಮ ಇತಿಹಾಸದಿಂದ ಮತ್ತು ನೀವು ಹಂಚಿಕೊಂಡ ಎಲ್ಲದರಿಂದ ತೆಗೆದುಹಾಕಲ್ಪಡುತ್ತದೆ. ಇದನ್ನು ಹಿಂಪಡೆಯಲು ಆಗುವುದಿಲ್ಲ.';
  }

  @override
  String get assessKeepIt => 'ಇರಲಿ';

  @override
  String get assessDelete => 'ಅಳಿಸಿ';

  @override
  String get assessResultDeleted => 'ಫಲಿತಾಂಶ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get assessFilterAll => 'ಎಲ್ಲಾ';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge. ಅಳಿಸಲು ದೀರ್ಘವಾಗಿ ಒತ್ತಿ.';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return '$date ರ $check ಅಳಿಸಿ';
  }

  @override
  String get assessNoResultsTitle => 'ಇನ್ನೂ ಫಲಿತಾಂಶಗಳಿಲ್ಲ';

  @override
  String get assessNoResultsBody =>
      'ನಿಮ್ಮ ಮೊದಲ ಪರಿಶೀಲನೆಯ ನಂತರ ಫಲಿತಾಂಶಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ, ಹಾಗಾಗಿ ಕಾಲಕ್ರಮೇಣ ವಿಷಯಗಳು ಹೇಗೆ ಬದಲಾಗುತ್ತವೆ ಎಂದು ನೋಡಬಹುದು.';

  @override
  String get assessTakeWellbeingCheck => 'ಯೋಗಕ್ಷೇಮ ಪರಿಶೀಲನೆ ಮಾಡಿ';

  @override
  String assessNoResultYetBody(String check) {
    return 'ನಿಮ್ಮ ಮೊದಲ $check ನಂತರ, ನಿಮ್ಮ ಫಲಿತಾಂಶ ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತದೆ, ಹಾಗಾಗಿ ಕಾಲಕ್ರಮೇಣ ವಿಷಯಗಳು ಹೇಗೆ ಬದಲಾಗುತ್ತವೆ ಎಂದು ನೋಡಬಹುದು.';
  }

  @override
  String assessTakeCheck(String check) {
    return '$check ಮಾಡಿ';
  }

  @override
  String get assessNewerInProgress => 'ಹೊಸ ಪರಿಶೀಲನೆಯೊಂದು ಪ್ರಗತಿಯಲ್ಲಿದೆ';

  @override
  String assessQuestionOf(int number, int total) {
    return '$total ರಲ್ಲಿ ಪ್ರಶ್ನೆ $number';
  }

  @override
  String get assessPause => 'ವಿರಾಮ';

  @override
  String assessQuestionAbout(String topic) {
    return 'ವಿಷಯ: $topic';
  }

  @override
  String get assessAnswerGroup => 'ಉತ್ತರ';

  @override
  String get assessSkipQuestion => 'ಈ ಪ್ರಶ್ನೆ ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get assessWhyAsked => 'ಇದನ್ನು ನನ್ನನ್ನು ಯಾಕೆ ಕೇಳುತ್ತಿದ್ದೀರಿ?';

  @override
  String get assessPreviousQuestion => 'ಹಿಂದಿನ ಪ್ರಶ್ನೆ';

  @override
  String get assessPauseTitle => 'ಇಲ್ಲಿ ವಿರಾಮ ತೆಗೆದುಕೊಳ್ಳಬೇಕೇ?';

  @override
  String get assessPauseNothingSaved =>
      'ಇನ್ನೂ ಏನೂ ಉಳಿಸಿಲ್ಲ. ನಿಮಗೆ ಬೇಕಾದಾಗ ಆರಂಭಿಸಬಹುದು.';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ನಿಮ್ಮ $count ಉತ್ತರಗಳು 7 ದಿನ ಉಳಿಯುತ್ತವೆ. ಯಾವುದೇ ಸಾಧನದಲ್ಲಿ ಪ್ರಶ್ನೆ $question ರಿಂದ ಮುಂದುವರಿಸಬಹುದು.',
      one:
          'ನಿಮ್ಮ ಒಂದು ಉತ್ತರ 7 ದಿನ ಉಳಿಯುತ್ತದೆ. ಯಾವುದೇ ಸಾಧನದಲ್ಲಿ ಪ್ರಶ್ನೆ $question ರಿಂದ ಮುಂದುವರಿಸಬಹುದು.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => 'ಮುಂದುವರಿಸಿ';

  @override
  String get assessLeave => 'ಹೊರಡಿ';

  @override
  String get assessSaveAndExit => 'ಉಳಿಸಿ ಹೊರಡಿ';

  @override
  String get assessDiscardAnswers => 'ನನ್ನ ಉತ್ತರಗಳನ್ನು ಅಳಿಸಿ';

  @override
  String get assessExpiredTitle => 'ಗೌಪ್ಯತೆಗಾಗಿ ಸೈನ್ ಔಟ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ನೀವು ಸ್ವಲ್ಪ ಸಮಯ ದೂರವಿದ್ದಿರಿ. ನಿಮ್ಮ $count ಉತ್ತರಗಳು ಉಳಿದಿವೆ, ನೀವು ನೇರವಾಗಿ ಪ್ರಶ್ನೆ $question ಕ್ಕೆ ಹಿಂತಿರುಗುತ್ತೀರಿ.',
      one:
          'ನೀವು ಸ್ವಲ್ಪ ಸಮಯ ದೂರವಿದ್ದಿರಿ. ನಿಮ್ಮ ಒಂದು ಉತ್ತರ ಉಳಿದಿದೆ, ನೀವು ನೇರವಾಗಿ ಪ್ರಶ್ನೆ $question ಕ್ಕೆ ಹಿಂತಿರುಗುತ್ತೀರಿ.',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => 'ಮತ್ತೆ ಲಾಗಿನ್ ಮಾಡಿ';

  @override
  String get assessNotNow => 'ಈಗ ಬೇಡ';

  @override
  String get assessSafetyTitle => 'ನಮಗೆ ತಿಳಿಸಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದಗಳು';

  @override
  String get assessSafetyBody =>
      'ನಿಮಗೆ ಇಲ್ಲದಿದ್ದರೇ ಒಳ್ಳೆಯದು ಎಂಬ ಯೋಚನೆಗಳು, ಅಥವಾ ನಿಮಗೆ ನೀವೇ ಹಾನಿ ಮಾಡಿಕೊಳ್ಳುವ ಯೋಚನೆಗಳು ಬಂದಿವೆ ಎಂದು ನಿಮ್ಮ ಒಂದು ಉತ್ತರ ಹೇಳುತ್ತದೆ. ಇದು ಹೊರಲು ತುಂಬಾ ಭಾರ, ಮತ್ತು ನೀವು ಇದನ್ನು ಒಬ್ಬರೇ ಹೊರಬೇಕಿಲ್ಲ. ಯಾರೊಂದಿಗಾದರೂ ಮಾತನಾಡುವುದು ಈಗಲೇ ಸಹಾಯ ಮಾಡಬಹುದು.';

  @override
  String get assessSafetyTalkNow => 'ಈಗಲೇ ಯಾರೊಂದಿಗಾದರೂ ಮಾತನಾಡಿ';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return 'ಉಚಿತ ಮತ್ತು ಗೋಪ್ಯ · $crisisLine';
  }

  @override
  String get assessSafetyBookPro => 'ತಜ್ಞರನ್ನು ಬುಕ್ ಮಾಡಿ';

  @override
  String get assessSafetyDanger =>
      'ನೀವು ತಕ್ಷಣದ ಅಪಾಯದಲ್ಲಿದ್ದರೆ, ಸ್ಥಳೀಯ ತುರ್ತು ಸೇವೆಗಳನ್ನು (112) ಸಂಪರ್ಕಿಸಿ.';

  @override
  String get assessSafetyPrivacy =>
      'ನಿಮ್ಮ ಫಲಿತಾಂಶ ಸರಿಯಾದ ಮುಂದಿನ ಹೆಜ್ಜೆಯನ್ನು ಸೂಚಿಸಲು, ನಿಮ್ಮ ಉತ್ತರ ಈ ಪರಿಶೀಲನೆಯೊಂದಿಗೆ ಉಳಿಯುತ್ತದೆ. ನೀವು ಆರಿಸದ ಹೊರತು ಅದನ್ನು ಹಂಚಿಕೊಳ್ಳುವುದಿಲ್ಲ.';

  @override
  String get assessSafetyGetSupport => 'ಈಗಲೇ ಬೆಂಬಲ ಪಡೆಯಿರಿ';

  @override
  String get assessSafetyContinue => 'ಪರಿಶೀಲನೆ ಮುಂದುವರಿಸಿ';

  @override
  String get assessProcessingLabel => 'ನಿಮ್ಮ ಫಲಿತಾಂಶ ಲೆಕ್ಕ ಹಾಕಲಾಗುತ್ತಿದೆ';

  @override
  String get assessProcessingOfflineTitle => 'ನಿಮ್ಮ ಉತ್ತರಗಳು ಉಳಿದಿವೆ';

  @override
  String get assessProcessingTitle => 'ನಿಮ್ಮ ಉತ್ತರಗಳನ್ನು ನೋಡುತ್ತಿದ್ದೇವೆ';

  @override
  String get assessProcessingOfflineBody =>
      'ನೀವು ಆಫ್‌ಲೈನ್ ಇದ್ದೀರಿ. ನೀವು ಮತ್ತೆ ಆನ್‌ಲೈನ್ ಬಂದ ತಕ್ಷಣ ನಿಮ್ಮ ಫಲಿತಾಂಶ ಲೆಕ್ಕ ಹಾಕುತ್ತೇವೆ. ಅದು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತದೆ, ಎಂದಿಗೂ ಅಧಿಸೂಚನೆಯಲ್ಲಿ ಅಲ್ಲ.';

  @override
  String get assessProcessingBody =>
      'ಕೆಲವು ಸೆಕೆಂಡುಗಳು. ನಿಮ್ಮ ಫಲಿತಾಂಶ ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತದೆ, ಎಂದಿಗೂ ಅಧಿಸೂಚನೆಯಲ್ಲಿ ಅಲ್ಲ.';

  @override
  String get assessTryAgain => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get assessShowResult => 'ಫಲಿತಾಂಶ ತೋರಿಸಿ';

  @override
  String get assessPreviewTitle => 'ಮೌಲ್ಯಮಾಪನ ಸ್ಥಿತಿಗಳ ಪ್ರಿವ್ಯೂ';

  @override
  String get assessPreviewTypical => 'ಫಲಿತಾಂಶ · ಸಾಮಾನ್ಯ ಮಟ್ಟ';

  @override
  String get assessPreviewMild => 'ಫಲಿತಾಂಶ · ಸ್ವಲ್ಪ ಹೆಚ್ಚು';

  @override
  String get assessPreviewElevated => 'ಫಲಿತಾಂಶ · ಹೆಚ್ಚು';

  @override
  String get assessPreviewIncomplete => 'ಫಲಿತಾಂಶ · ಅಪೂರ್ಣ';

  @override
  String get assessPreviewReview => 'ಫಲಿತಾಂಶ · ತಜ್ಞರ ಪರಿಶೀಲನೆ';

  @override
  String get assessPreviewSafety => 'ಪ್ರಶ್ನೆ · ಸುರಕ್ಷತಾ ಪ್ರತಿಕ್ರಿಯೆ';

  @override
  String get assessPreviewSafetyDetail => 'ಬೆಂಬಲದ ಮಧ್ಯಂತರ ಪರದೆ';

  @override
  String get assessPreviewExpired => 'ಪ್ರಶ್ನೆ · ಸೆಷನ್ ಅವಧಿ ಮುಗಿದಿದೆ';

  @override
  String get assessPreviewProcessing => 'ಪ್ರಕ್ರಿಯೆಗೊಳಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get assessPreviewLocked => 'ಕೇಂದ್ರೀಕೃತ ಸ್ಕ್ರೀನಿಂಗ್ · ಲಾಕ್ ಆಗಿದೆ';

  @override
  String get assessPreviewLockedDetail => 'ಅನುಮತಿ ನಿರಾಕರಿಸಲಾಗಿದೆ';

  @override
  String get assessCentreIntro =>
      'ಇಂದು ನೀವು ಎಲ್ಲಿದ್ದೀರಿ ಎಂದು ತೋರಿಸುವ ಸಣ್ಣ ಸ್ಕ್ರೀನಿಂಗ್‌ಗಳು. ಇವು ಎಂದಿಗೂ ರೋಗನಿರ್ಣಯವಲ್ಲ.';

  @override
  String get assessByArea => 'ಅಂಶಗಳ ಪ್ರಕಾರ';

  @override
  String get assessTitle => 'ಮೌಲ್ಯಮಾಪನ';

  @override
  String get assessHistoryTitle => 'ಮೌಲ್ಯಮಾಪನ ಇತಿಹಾಸ';

  @override
  String assessSavedToast(int question) {
    return 'ಉಳಿಸಲಾಗಿದೆ. ಯಾವಾಗ ಬೇಕಾದರೂ ಪ್ರಶ್ನೆ $question ರಿಂದ ಮುಂದುವರಿಸಿ.';
  }

  @override
  String get assessLeaveTitle => 'ಉಳಿಸದೆ ಹೊರಡಬೇಕೇ?';

  @override
  String get assessLeaveBody =>
      'ಈ ಪರಿಶೀಲನೆಗೆ ನಿಮ್ಮ ಉತ್ತರಗಳು ಅಳಿಸಲ್ಪಡುತ್ತವೆ. ಇದನ್ನು ಹಿಂಪಡೆಯಲು ಆಗುವುದಿಲ್ಲ.';

  @override
  String get assessDiscardAndLeave => 'ಅಳಿಸಿ ಹೊರಡಿ';

  @override
  String assessSignedInToast(int question) {
    return 'ಸೈನ್ ಇನ್ ಆಗಿದೆ. ನೀವು ಪ್ರಶ್ನೆ $question ಗೆ ಮರಳಿದ್ದೀರಿ.';
  }

  @override
  String get assessSeeMyResult => 'ನನ್ನ ಫಲಿತಾಂಶ ನೋಡಿ';

  @override
  String get assessNext => 'ಮುಂದೆ';

  @override
  String get assessByAreaHeader => 'ಅಂಶಗಳ ಪ್ರಕಾರ';

  @override
  String get assessAssessments => 'ಮೌಲ್ಯಮಾಪನಗಳು';

  @override
  String get assessLatestResults => 'ಇತ್ತೀಚಿನ ಫಲಿತಾಂಶಗಳು';

  @override
  String get assessSeeAll => 'ಎಲ್ಲಾ ನೋಡಿ';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge';
  }

  @override
  String get assessBoundaryTitle => 'ಸ್ಕ್ರೀನಿಂಗ್, ರೋಗನಿರ್ಣಯವಲ್ಲ';

  @override
  String get assessBoundaryScoring =>
      'ಫಲಿತಾಂಶಗಳನ್ನು ನಿಗದಿತ, ಪರೀಕ್ಷಿತ ಸ್ಕೋರಿಂಗ್ ನಿಯಮಗಳಿಂದ ಲೆಕ್ಕ ಹಾಕಲಾಗುತ್ತದೆ, ಎಂದಿಗೂ AI ಯಿಂದ ಅಲ್ಲ, ಮತ್ತು ನಿಮ್ಮದೇ ಹಿಂದಿನ ಫಲಿತಾಂಶಗಳೊಂದಿಗೆ ಮಾತ್ರ ಹೋಲಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get assessFocusedScreenings => 'ಕೇಂದ್ರೀಕೃತ ಸ್ಕ್ರೀನಿಂಗ್‌ಗಳು';

  @override
  String get assessAfterFirstConversation => 'ಮೊದಲ ಮಾತುಕತೆಯ ನಂತರ';

  @override
  String get assessTakeItAgain => 'ಮತ್ತೆ ಮಾಡಿ';

  @override
  String get assessHistoryVersionsNote =>
      'ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶ, ರೋಗನಿರ್ಣಯವಲ್ಲ. ಯಾವ ಅನುಮೋದಿತ ಪದರಚನೆ ಮತ್ತು ಸ್ಕೋರಿಂಗ್ ಬಳಸಲಾಗಿದೆ ಎಂದು ಆವೃತ್ತಿಗಳು ತೋರಿಸುತ್ತವೆ.';

  @override
  String get assessResultCrumb => 'ಫಲಿತಾಂಶ';

  @override
  String assessResultEyebrow(String date) {
    return 'ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶ · $date';
  }

  @override
  String get assessResultFooter =>
      'Mettafy ಯೋಗಕ್ಷೇಮಕ್ಕೆ ಬೆಂಬಲ ನೀಡುತ್ತದೆ. ಇದು ರೋಗನಿರ್ಣಯ ಮಾಡುವುದಿಲ್ಲ.';

  @override
  String get assessMeansTitle => 'ಇದರ ಅರ್ಥ ಏನು';

  @override
  String get assessMeans1 =>
      'ಈ ಪರಿಶೀಲನೆ ಮಾಡುವ ಹೆಚ್ಚಿನವರೊಂದಿಗೆ ಹೋಲಿಸಿದರೆ ನಿಮ್ಮ ಉತ್ತರಗಳು ಎಲ್ಲಿವೆ.';

  @override
  String assessMeans2(String when) {
    return '$when ಅನುಭವ ಹೇಗಿತ್ತು.';
  }

  @override
  String get assessMeans3 =>
      'ಯಾವುದು ಸಹಾಯ ಮಾಡಬಹುದು ಎಂದು ಆರಿಸಲು ಒಂದು ಆರಂಭ ಬಿಂದು.';

  @override
  String get assessNotMeansTitle => 'ಇದರ ಅರ್ಥ ಏನಲ್ಲ';

  @override
  String get assessNotMeans1 =>
      'ಇದು ರೋಗನಿರ್ಣಯವಲ್ಲ. ಅರ್ಹ ತಜ್ಞರು ಮಾತ್ರ ರೋಗನಿರ್ಣಯ ಮಾಡಬಹುದು.';

  @override
  String get assessNotMeans2 =>
      'ನಿಮಗೆ ಯಾಕೆ ಹೀಗೆ ಅನಿಸುತ್ತಿದೆ ಎಂದು ಇದು ಹೇಳಲಾರದು.';

  @override
  String get assessNotMeans3 =>
      'ಇದು ಸ್ಥಿರವಲ್ಲ. ಫಲಿತಾಂಶಗಳು ಹೆಚ್ಚಾಗಿ ಬದಲಾಗುತ್ತವೆ, ಮತ್ತು ನೀವು ಮತ್ತೆ ಮಾಡಬಹುದು.';

  @override
  String get assessShareCardBody =>
      'ಹಾಗಾಗಿ ಮೊದಲಿನಿಂದ ವಿವರಿಸಬೇಕಾಗಿಲ್ಲ. ನಿಮ್ಮ ಸಮ್ಮತಿಯೊಂದಿಗೆ ಮಾತ್ರ, ಮತ್ತು ಯಾವಾಗ ಬೇಕಾದರೂ ನಿಲ್ಲಿಸಬಹುದು.';

  @override
  String assessChangeBetter(String date) {
    return '$date ಕ್ಕಿಂತ ಉತ್ತಮ: ಈ ಬದಲಾವಣೆ ಮಹತ್ವದ್ದಾಗುವಷ್ಟು ದೊಡ್ಡದು.';
  }

  @override
  String assessChangeWorse(String date) {
    return '$date ಕ್ಕಿಂತ ಕಷ್ಟ: ಈ ಬದಲಾವಣೆ ಮಹತ್ವದ್ದಾಗುವಷ್ಟು ದೊಡ್ಡದು.';
  }

  @override
  String assessChangeSame(String date) {
    return '$date ರಂತೆಯೇ. ಸಣ್ಣ ಏರಿಳಿತಗಳು ಸಹಜ.';
  }

  @override
  String assessRecheckOn(String date) {
    return 'ಮತ್ತೆ ಪರಿಶೀಲಿಸಲು ಉತ್ತಮ ಸಮಯ: $date.';
  }

  @override
  String get assessSuggestStart =>
      'ಎಲ್ಲಿಂದ ಆರಂಭಿಸಬೇಕು ಎಂದು ನೋಡಲು ಇದು ವೇಗವಾದ ಮಾರ್ಗವಾದ್ದರಿಂದ ಸೂಚಿಸಲಾಗಿದೆ.';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return '$date ರ ನಿಮ್ಮ ಯೋಗಕ್ಷೇಮ ಪರಿಶೀಲನೆಯಲ್ಲಿ $area ಎದ್ದು ಕಂಡದ್ದರಿಂದ ಸೂಚಿಸಲಾಗಿದೆ.';
  }

  @override
  String assessSuggestRecheck(String date) {
    return '$date ರ ಪರಿಶೀಲನೆಯ ನಂತರ ವಿಷಯಗಳು ಹೇಗೆ ಬದಲಾಗಿವೆ ಎಂದು ನೋಡುವ ಸಮಯ ಬಂದಿರುವುದರಿಂದ ಸೂಚಿಸಲಾಗಿದೆ.';
  }

  @override
  String get assessInsDailyLifeTopic =>
      'ಈ ಸಮಸ್ಯೆಗಳು ಕೆಲಸ, ಮನೆಯ ಜೀವನ ಅಥವಾ ಇತರರೊಂದಿಗೆ ಹೊಂದಿಕೊಳ್ಳುವುದನ್ನು ಎಷ್ಟು ಕಷ್ಟಗೊಳಿಸಿವೆ';

  @override
  String get assessHowDailyLife => 'ದೈನಂದಿನ ಜೀವನದ ಮೇಲೆ ಪರಿಣಾಮ';

  @override
  String get assessTrendTitle => 'ಕಾಲಾನಂತರ ನಿಮ್ಮ ಫಲಿತಾಂಶಗಳು';

  @override
  String get assessTrendHigherBetter => 'ಹೆಚ್ಚಿದ್ದರೆ ಉತ್ತಮ.';

  @override
  String get assessTrendHigherHarder => 'ಹೆಚ್ಚು ಎಂದರೆ ಸಮಯ ಕಷ್ಟವಾಗಿತ್ತು.';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return '$from ರಿಂದ $to ವರೆಗೆ $count ಫಲಿತಾಂಶಗಳು. ಇತ್ತೀಚಿನದು: $value.';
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
  String get billPayOnWeb => 'ಸದ್ಯಕ್ಕೆ ವೆಬ್‌ನಲ್ಲಿ ಪಾವತಿಸಿ.';

  @override
  String get billCheckoutLoadFailed =>
      'Razorpay ಚೆಕ್‌ಔಟ್ ಲೋಡ್ ಆಗಲಿಲ್ಲ. ನಿಮ್ಮ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get billCrisisAlwaysFree => 'ತುರ್ತು ಸಹಾಯ ಯಾವಾಗಲೂ ಉಚಿತ.';

  @override
  String get billFewerThan20 => '20 ಕ್ಕಿಂತ ಕಡಿಮೆ';

  @override
  String get billDemoPaymentLabel => 'ಡೆಮೊ ಪಾವತಿ — ಯಾವುದೇ ಹಣ ಕಡಿತವಾಗುವುದಿಲ್ಲ';

  @override
  String billDemoBody(String amount) {
    return 'ಪಾವತಿಗಳು ಡೆಮೊ ಮೋಡ್‌ನಲ್ಲಿವೆ, ಹಾಗಾಗಿ ಏನೂ ಶುಲ್ಕ ವಿಧಿಸುವುದಿಲ್ಲ. $amount ರ ಈ ಪಾವತಿ ಹೇಗೆ ಮುಗಿಯಬೇಕು ಎಂದು ಆರಿಸಿ.';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return 'ಪಾವತಿಗಳು ಡೆಮೊ ಮೋಡ್‌ನಲ್ಲಿವೆ, ಹಾಗಾಗಿ ಏನೂ ಶುಲ್ಕ ವಿಧಿಸುವುದಿಲ್ಲ. $description ಗಾಗಿ $amount ರ ಈ ಪಾವತಿ ಹೇಗೆ ಮುಗಿಯಬೇಕು ಎಂದು ಆರಿಸಿ.';
  }

  @override
  String get billDemoSucceeds => 'ಪಾವತಿ ಯಶಸ್ವಿ';

  @override
  String get billDemoPending => 'ಪಾವತಿ ಇನ್ನೂ ಖಚಿತವಾಗುತ್ತಿದೆ';

  @override
  String get billDemoFails => 'ಪಾವತಿ ವಿಫಲ';

  @override
  String get billWelcomePro => 'Mettafy Pro ಗೆ ಸ್ವಾಗತ. ಧನ್ಯವಾದಗಳು.';

  @override
  String get billPendingTitle => 'ಪಾವತಿ ಖಚಿತವಾಗುತ್ತಿದೆ';

  @override
  String get billPendingBody =>
      'ಇದಕ್ಕೆ ಒಂದು ನಿಮಿಷದವರೆಗೆ ಬೇಕಾಗಬಹುದು. ಪಾವತಿ ಖಚಿತವಾದ ತಕ್ಷಣ ನಿಮ್ಮ ಪ್ಲಾನ್ ಆರಂಭವಾಗುತ್ತದೆ. ನಿಮ್ಮ ಖಾತೆಯಿಂದ ಹಣ ಕಡಿತವಾಗಿ ಒಂದು ಗಂಟೆಯೊಳಗೆ ಏನೂ ಬದಲಾಗದಿದ್ದರೆ, ಅದು ತಾನಾಗಿಯೇ ಹಿಂತಿರುಗುತ್ತದೆ.';

  @override
  String get billLater => 'ನಂತರ';

  @override
  String get billCheckAgain => 'ಮತ್ತೆ ಪರಿಶೀಲಿಸಿ';

  @override
  String get billPaymentFailed =>
      'ಪಾವತಿ ಆಗಲಿಲ್ಲ. ನಿಮಗೆ ಯಾವುದೇ ಶುಲ್ಕ ವಿಧಿಸಿಲ್ಲ.';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle => 'ದೀರ್ಘಾವಧಿ ಒಳನೋಟಗಳು Mettafy Pro ನಲ್ಲಿ ಲಭ್ಯ';

  @override
  String get billUpgradeBody =>
      '3 ತಿಂಗಳ ನೋಟ ಮತ್ತು ತ್ರೈಮಾಸಿಕ ವರದಿ Mettafy Pro ನಲ್ಲಿ ಲಭ್ಯ. ವಾರ ಮತ್ತು ತಿಂಗಳ ನೋಟ ಉಚಿತವಾಗಿಯೇ ಇರುತ್ತವೆ.';

  @override
  String get billUpgradeBack => 'ಕಳೆದ ತಿಂಗಳು ತೋರಿಸಿ';

  @override
  String get billSeeMettafyPro => 'Mettafy Pro ನೋಡಿ';

  @override
  String billSaveWithPro(String amount) {
    return 'Pro ಮೂಲಕ $amount ಉಳಿಸಿ';
  }

  @override
  String billPlanCardPro(int pct) {
    return 'ಪ್ರತಿ ಸಮಾಲೋಚನೆಗೆ $pct% ರಿಯಾಯಿತಿ';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return 'ಪ್ರತಿ ಸಮಾಲೋಚನೆಗೆ $pct% ರಿಯಾಯಿತಿ · $date ವರೆಗೆ ಪಾವತಿಸಲಾಗಿದೆ';
  }

  @override
  String get billGetMettafyPro => 'Mettafy Pro ಪಡೆಯಿರಿ';

  @override
  String billPlanCardFree(int pct) {
    return 'ಸಮಾಲೋಚನೆಗಳಿಗೆ $pct% ರಿಯಾಯಿತಿ ಮತ್ತು 3 ತಿಂಗಳ ಒಳನೋಟಗಳು';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return 'ಸಮಾಲೋಚನೆಗಳಿಗೆ $pct% ರಿಯಾಯಿತಿ ಮತ್ತು 3 ತಿಂಗಳ ಒಳನೋಟಗಳು · ತಿಂಗಳಿಗೆ $price ರಿಂದ';
  }

  @override
  String billConsultNote(int pct) {
    return 'Pro ಸದಸ್ಯರು ಪ್ರತಿ ಸಮಾಲೋಚನೆಯಲ್ಲಿ $pct% ಉಳಿಸುತ್ತಾರೆ.';
  }

  @override
  String get billSeePro => 'Pro ನೋಡಿ';

  @override
  String billSavingsNote(String amount) {
    return 'Pro ಇದ್ದಿದ್ದರೆ ಈ ವರ್ಷ ನಿಮ್ಮ ಸಮಾಲೋಚನೆಗಳಲ್ಲಿ $amount ಉಳಿಸುತ್ತಿದ್ದಿರಿ.';
  }

  @override
  String get billOfferOptedOut =>
      'ಇನ್ನು ಆಫರ್‌ಗಳನ್ನು ತೋರಿಸುವುದಿಲ್ಲ. Pro ಯಾವಾಗಲೂ ಸೆಟ್ಟಿಂಗ್‌ಗಳು → ಚಂದಾದಾರಿಕೆಯಲ್ಲಿ ಇರುತ್ತದೆ.';

  @override
  String billOfferTitle(int pct) {
    return 'ಪ್ರತಿ ಸಮಾಲೋಚನೆಯಲ್ಲಿ $pct% ಉಳಿಸಿ';
  }

  @override
  String billOfferBody(int pct) {
    return 'Mettafy Pro ಪ್ರತಿ ಬುಕಿಂಗ್‌ಗೆ $pct% ರಿಯಾಯಿತಿ ನೀಡುತ್ತದೆ ಮತ್ತು 3 ತಿಂಗಳ ಒಳನೋಟಗಳನ್ನು ತೆರೆಯುತ್ತದೆ. ನಿಮ್ಮ ತಜ್ಞರಿಗೆ ಅವರ ಪೂರ್ಣ ಶುಲ್ಕ ಸಿಗುತ್ತದೆ.';
  }

  @override
  String get billMonthly => 'ಮಾಸಿಕ';

  @override
  String get billAnnual => 'ವಾರ್ಷಿಕ';

  @override
  String billPriceMonth(String price) {
    return 'ತಿಂಗಳಿಗೆ $price';
  }

  @override
  String billPriceYear(String price) {
    return 'ವರ್ಷಕ್ಕೆ $price';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return 'ವರ್ಷಕ್ಕೆ $price · ತಿಂಗಳಿಗೆ $monthly';
  }

  @override
  String billSavePercent(int pct) {
    return '$pct% ಉಳಿಸಿ';
  }

  @override
  String get billGetPro => 'Pro ಪಡೆಯಿರಿ';

  @override
  String get billNotNow => 'ಈಗ ಬೇಡ';

  @override
  String get billDontShowOffers => 'ಆಫರ್‌ಗಳನ್ನು ತೋರಿಸಬೇಡಿ';

  @override
  String get billCrisisFreeAnyPlan =>
      'ಯಾವುದೇ ಪ್ಲಾನ್‌ನಲ್ಲಿದ್ದರೂ ತುರ್ತು ಸಹಾಯ ಯಾವಾಗಲೂ ಉಚಿತ.';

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
  String get capQuestionToday => 'ಇಂದಿನ ದಿನ ನಿಮಗೆ ಹೇಗಿತ್ತು?';

  @override
  String get capQuestionLookingForward =>
      'ನೀವು ಎದುರು ನೋಡುತ್ತಿರುವ ಒಂದು ವಿಷಯ ಯಾವುದು?';

  @override
  String get capVoiceCheckInTitle => 'ಧ್ವನಿ ಚೆಕ್-ಇನ್';

  @override
  String get capVideoConfirmTitle => 'ವೀಡಿಯೊ ಕೂಡ ರೆಕಾರ್ಡ್ ಮಾಡಬೇಕೇ?';

  @override
  String get capVideoConfirmBody =>
      'ವೀಡಿಯೊವನ್ನು ಈ ಸೆಷನ್‌ಗೆ ಮಾತ್ರ ಬಳಸಲಾಗುತ್ತದೆ ಮತ್ತು ಭಾವನೆಗಳಿಗಾಗಿ ಎಂದಿಗೂ ವಿಶ್ಲೇಷಿಸಲಾಗುವುದಿಲ್ಲ. ನೀವು ರೆಕಾರ್ಡಿಂಗ್‌ಗಳನ್ನು ಉಳಿಸಲು ಆರಿಸದಿದ್ದರೆ, ಪ್ರಕ್ರಿಯೆ ಮುಗಿದ ತಕ್ಷಣ ಅದನ್ನು ಅಳಿಸಲಾಗುತ್ತದೆ. ಯಾವಾಗ ಬೇಕಾದರೂ ಕ್ಯಾಮೆರಾ ಆಫ್ ಮಾಡಬಹುದು.';

  @override
  String get capVideoConfirmTurnOn => 'ವೀಡಿಯೊ ಆನ್ ಮಾಡಿ';

  @override
  String get capNotNow => 'ಈಗ ಬೇಡ';

  @override
  String get capMicrophone => 'ಮೈಕ್ರೊಫೋನ್';

  @override
  String get capMicrophoneHint => 'ಕೆಲವು ಪದಗಳನ್ನು ಹೇಳಿ';

  @override
  String get capMicGood => 'ನಿಮ್ಮ ಧ್ವನಿ ಕೇಳಿಸುತ್ತಿದೆ';

  @override
  String get capMicCheck => 'ತುಂಬಾ ಮೆಲ್ಲಗಿದೆ';

  @override
  String get capCamera => 'ಕ್ಯಾಮೆರಾ';

  @override
  String get capCameraHint => 'ಈ ಚೆಕ್-ಇನ್‌ಗೆ ಐಚ್ಛಿಕ';

  @override
  String get capCameraGood => 'ಕೆಲಸ ಮಾಡುತ್ತಿದೆ';

  @override
  String get capCameraCheck => 'ಸಿಗಲಿಲ್ಲ';

  @override
  String get capQualityChecks => 'ಗುಣಮಟ್ಟ ಪರಿಶೀಲನೆಗಳು';

  @override
  String get capCheckAgain => 'ಮತ್ತೆ ಪರಿಶೀಲಿಸಿ';

  @override
  String get capQualityNote =>
      'ಶಾಂತ ಕೋಣೆ ಮತ್ತು ಸ್ಥಿರ ಬೆಳಕು ಸಹಾಯ ಮಾಡುತ್ತವೆ. ಈ ಪರಿಶೀಲನೆಯ ವೇಳೆ ಏನೂ ರೆಕಾರ್ಡ್ ಆಗುವುದಿಲ್ಲ, ಮತ್ತು ಇವುಗಳಲ್ಲಿ ಯಾವುದೂ ನೀವು ಮುಂದುವರಿಯುವುದನ್ನು ತಡೆಯುವುದಿಲ್ಲ.';

  @override
  String get capStartWithVoice => 'ಧ್ವನಿಯೊಂದಿಗೆ ಆರಂಭಿಸಿ';

  @override
  String get capUseVideo => 'ವೀಡಿಯೊ ಕೂಡ ಬಳಸಿ';

  @override
  String get capStepDeviceCheck => 'ಸಾಧನ ಪರಿಶೀಲನೆ';

  @override
  String get capDeviceCheckTitle =>
      'ನಿಮ್ಮ ಮೈಕ್ರೊಫೋನ್ ಮತ್ತು ಕ್ಯಾಮೆರಾ ಪರಿಶೀಲಿಸೋಣ';

  @override
  String get capDiscardTitle => 'ನಿಲ್ಲಿಸಿ ಅಳಿಸಬೇಕೇ?';

  @override
  String get capDiscardBody =>
      'ಈ ಚೆಕ್-ಇನ್‌ನಿಂದ ಏನನ್ನೂ ಉಳಿಸಲಾಗುವುದಿಲ್ಲ. ಯಾವಾಗ ಬೇಕಾದರೂ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಬಹುದು, ಅಥವಾ ಪ್ರಶ್ನಾವಳಿ ಬಳಸಬಹುದು.';

  @override
  String get capDiscardConfirm => 'ನಿಲ್ಲಿಸಿ ಅಳಿಸಿ';

  @override
  String get capKeepRecording => 'ರೆಕಾರ್ಡಿಂಗ್ ಮುಂದುವರಿಸಿ';

  @override
  String get capRecordingDiscarded => 'ರೆಕಾರ್ಡಿಂಗ್ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get capNoiseHint =>
      'ಸ್ವಲ್ಪ ಗದ್ದಲವಿದೆ. ಮುಂದುವರಿಸಿ, ಅಥವಾ ಹೆಚ್ಚು ಶಾಂತವಾದ ಜಾಗಕ್ಕೆ ಹೋಗಿ.';

  @override
  String get capFramingHint =>
      'ನಿಮ್ಮ ಮುಖ ಗೆರೆಯೊಳಗೆ ಬರುವಂತೆ ಸ್ವಲ್ಪ ಮಧ್ಯಕ್ಕೆ ಸರಿಯಿರಿ.';

  @override
  String get capCameraOff => 'ಕ್ಯಾಮೆರಾ ಆಫ್ ಮಾಡಿ ಧ್ವನಿಯೊಂದಿಗೆ ಮುಂದುವರಿಸಿ';

  @override
  String get capStartAgain => 'ಮತ್ತೆ ಆರಂಭಿಸಿ';

  @override
  String get capFinishRecording => 'ರೆಕಾರ್ಡಿಂಗ್ ಮುಗಿಸಿ';

  @override
  String get capFinishQuestion => 'ಈ ಪ್ರಶ್ನೆ ಮುಗಿಸಿ';

  @override
  String get capResumeRecording => 'ರೆಕಾರ್ಡಿಂಗ್ ಮುಂದುವರಿಸಿ';

  @override
  String get capPauseRecording => 'ರೆಕಾರ್ಡಿಂಗ್ ವಿರಾಮಗೊಳಿಸಿ';

  @override
  String capQuestionOf(int index, int total) {
    return '$total ರಲ್ಲಿ ಪ್ರಶ್ನೆ $index';
  }

  @override
  String get capRecordingTime => 'ರೆಕಾರ್ಡಿಂಗ್ ಸಮಯ';

  @override
  String get capCameraPreviewCaption =>
      'ಕ್ಯಾಮೆರಾ ಪ್ರಿವ್ಯೂ. ನಿಮ್ಮ ಮುಖವನ್ನು ಗೆರೆಯೊಳಗೆ ಇಡಿ';

  @override
  String get capTalkHint => 'ಸುಮಾರು ಒಂದು ನಿಮಿಷ ಮಾತನಾಡಿ. ಸರಿ ಉತ್ತರ ಎಂಬುದಿಲ್ಲ.';

  @override
  String get capProcessing => 'ಪ್ರಕ್ರಿಯೆಗೊಳಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get capListeningBack => 'ಮತ್ತೆ ಕೇಳುತ್ತಿದ್ದೇವೆ';

  @override
  String get capProcessingKeep =>
      'ಸುಮಾರು 20 ಸೆಕೆಂಡು. ನೀವು ರೆಕಾರ್ಡಿಂಗ್ ಉಳಿಸಲು ಆರಿಸಿದ್ದೀರಿ, ಹಾಗಾಗಿ ಅದು 7 ದಿನ ಇರುತ್ತದೆ.';

  @override
  String get capProcessingDelete =>
      'ಸುಮಾರು 20 ಸೆಕೆಂಡು. ಇದು ಮುಗಿದ ಕ್ಷಣವೇ ನಿಮ್ಮ ರೆಕಾರ್ಡಿಂಗ್ ಅಳಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get capSaveFailed => 'ಈ ಚೆಕ್-ಇನ್ ಉಳಿಸಲು ಆಗಲಿಲ್ಲ';

  @override
  String get capSimulatedNote =>
      'ಈ ಆವೃತ್ತಿಯಲ್ಲಿ ರೆಕಾರ್ಡಿಂಗ್ ಅನುಕರಣೆ ಮಾತ್ರ: ಯಾವುದೇ ಧ್ವನಿ ಅಥವಾ ವೀಡಿಯೊ ಇನ್ನೂ ನಿಮ್ಮ ಸಾಧನದಿಂದ ಹೊರಗೆ ಹೋಗುವುದಿಲ್ಲ.';

  @override
  String get capBackToAssessments => 'ಮೌಲ್ಯಮಾಪನಗಳಿಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get capBadgeOptional => 'ಐಚ್ಛಿಕ';

  @override
  String get capBadgeExperimental => 'ಪ್ರಾಯೋಗಿಕ';

  @override
  String get capExplainLooksAtLead => 'ಇದು ಏನನ್ನು ಗಮನಿಸುತ್ತದೆ.';

  @override
  String get capExplainLooksAtBody =>
      'ನಿಮ್ಮ ಧ್ವನಿಯ ವೇಗ, ವಿರಾಮಗಳು ಮತ್ತು ಶಕ್ತಿ — ನಿಮ್ಮದೇ ಹಿಂದಿನ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳೊಂದಿಗೆ ಮಾತ್ರ ಹೋಲಿಸಿ.';

  @override
  String get capExplainNeverLead => 'ಇದು ಎಂದಿಗೂ ಏನು ಮಾಡುವುದಿಲ್ಲ.';

  @override
  String get capExplainNeverBody =>
      'ಇದು ನಿಮ್ಮ ಮುಖದಿಂದ ಭಾವನೆಗಳನ್ನು ಓದುವುದಿಲ್ಲ, ಮತ್ತು ಯಾವುದರ ಬಗ್ಗೆಯೂ ಸಂಭವನೀಯತೆ ಅಥವಾ ರೋಗನಿರ್ಣಯವನ್ನು ಎಂದಿಗೂ ನೀಡುವುದಿಲ್ಲ.';

  @override
  String get capExplainRecordingLead => 'ರೆಕಾರ್ಡಿಂಗ್‌ಗೆ ಏನಾಗುತ್ತದೆ.';

  @override
  String get capExplainRecordingBody =>
      'ನೀವು ಉಳಿಸಲು ಆರಿಸದಿದ್ದರೆ, ಪ್ರಕ್ರಿಯೆ ಮುಗಿದ ತಕ್ಷಣ ಅದನ್ನು ಅಳಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get capConsentVoice => 'ಈ ಚೆಕ್-ಇನ್‌ಗಾಗಿ ನನ್ನ ಧ್ವನಿ ರೆಕಾರ್ಡ್ ಮಾಡಿ';

  @override
  String get capConsentVoiceHint => 'ಮುಂದುವರಿಯಲು ಅಗತ್ಯ';

  @override
  String get capConsentVideo => 'ವೀಡಿಯೊ ಕೂಡ ರೆಕಾರ್ಡ್ ಮಾಡಿ';

  @override
  String get capConsentVideoHint =>
      'ಐಚ್ಛಿಕ. ಸೆಷನ್‌ಗೆ ಮಾತ್ರ ಬಳಕೆ, ಭಾವನೆಗಳಿಗಾಗಿ ಎಂದಿಗೂ ವಿಶ್ಲೇಷಿಸುವುದಿಲ್ಲ.';

  @override
  String get capConsentKeep => 'ನಂತರ ರೆಕಾರ್ಡಿಂಗ್ ಉಳಿಸಿ';

  @override
  String get capConsentKeepOn =>
      'ಆನ್: 7 ದಿನ ಉಳಿಸಿ, ನಂತರ ಅಳಿಸಲಾಗುತ್ತದೆ. ಅದಕ್ಕೂ ಮುನ್ನ ಯಾವಾಗ ಬೇಕಾದರೂ ಅಳಿಸಿ.';

  @override
  String get capConsentKeepOff => 'ಆಫ್: ಪ್ರಕ್ರಿಯೆ ಮುಗಿದ ತಕ್ಷಣ ಅಳಿಸಲಾಗುತ್ತದೆ';

  @override
  String capConsentShare(String name) {
    return '$name ಅವರೊಂದಿಗೆ ಸಾರಾಂಶ ಹಂಚಿಕೊಳ್ಳಿ';
  }

  @override
  String get capConsentShareGeneric => 'ನಿಮ್ಮ ತಜ್ಞರೊಂದಿಗೆ ಸಾರಾಂಶ ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String get capConsentShareOn =>
      'ಆನ್: ಅವರು ಸಾರಾಂಶ ನೋಡುತ್ತಾರೆ, ರೆಕಾರ್ಡಿಂಗ್ ಎಂದಿಗೂ ಅಲ್ಲ';

  @override
  String get capConsentShareOff => 'ಆಫ್: ನೀವು ಮಾತ್ರ ನೋಡಬಹುದು';

  @override
  String capNotSaved(String error) {
    return 'ಉಳಿಸಲಾಗಿಲ್ಲ: $error';
  }

  @override
  String get capPrivacyNote =>
      'ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು ಎನ್‌ಕ್ರಿಪ್ಟ್ ಆಗಿರುತ್ತವೆ, ಜಾಹೀರಾತಿಗೆ ಎಂದಿಗೂ ಬಳಸುವುದಿಲ್ಲ, ಮತ್ತು ನೀವು ಆನ್ ಮಾಡದ ಹೊರತು ತಜ್ಞರೊಂದಿಗೆ ಎಂದಿಗೂ ಹಂಚಿಕೊಳ್ಳುವುದಿಲ್ಲ.';

  @override
  String capStepTitle(int step, int total, String label) {
    return '$total ರಲ್ಲಿ ಹಂತ $step · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return '$total ರಲ್ಲಿ ಹಂತ $step';
  }

  @override
  String get capChecking => 'ಪರಿಶೀಲಿಸಲಾಗುತ್ತಿದೆ…';

  @override
  String get capCameraPreview => 'ಕ್ಯಾಮೆರಾ ಪ್ರಿವ್ಯೂ';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title: $status';
  }

  @override
  String get capLight => 'ಬೆಳಕು';

  @override
  String get capLightGood => 'ನಿಮ್ಮ ಮುಖದ ಮೇಲೆ ಸ್ಥಿರ ಬೆಳಕು';

  @override
  String get capLightFix =>
      'ಸ್ವಲ್ಪ ಮಂದವಾಗಿದೆ. ಸಾಧ್ಯವಾದರೆ ಕಿಟಕಿ ಅಥವಾ ದೀಪದ ಕಡೆ ಮುಖ ಮಾಡಿ.';

  @override
  String get capNoise => 'ಹಿನ್ನೆಲೆ ಗದ್ದಲ';

  @override
  String get capNoiseGood => 'ಸಾಕಷ್ಟು ಶಾಂತವಾಗಿದೆ';

  @override
  String get capNoiseFix =>
      'ಸ್ವಲ್ಪ ಗದ್ದಲವಿದೆ. ಶಾಂತ ಜಾಗ ಸಹಾಯ ಮಾಡುತ್ತದೆ, ಆದರೆ ನೀವು ಮುಂದುವರಿಸಬಹುದು.';

  @override
  String get capFraming => 'ಫ್ರೇಮಿಂಗ್';

  @override
  String get capFramingGood => 'ಮುಖ ಗೆರೆಯೊಳಗಿದೆ';

  @override
  String get capFramingFix => 'ಸ್ವಲ್ಪ ಮಧ್ಯಕ್ಕೆ ಸರಿಯಿರಿ.';

  @override
  String capRecordingClock(String time) {
    return 'ರೆಕಾರ್ಡ್ ಆಗುತ್ತಿದೆ · $time';
  }

  @override
  String capPausedClock(String time) {
    return 'ವಿರಾಮ · $time';
  }

  @override
  String get capDismiss => 'ಮುಚ್ಚಿ';

  @override
  String get capLoadFailed => 'ಈ ಚೆಕ್-ಇನ್ ಲೋಡ್ ಮಾಡಲು ಆಗಲಿಲ್ಲ';

  @override
  String get capCheckConnection => 'ನಿಮ್ಮ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get capEmptyTitle => 'ಇನ್ನೂ ಚೆಕ್-ಇನ್‌ಗಳಿಲ್ಲ';

  @override
  String get capEmptyBody =>
      'ಧ್ವನಿ ಚೆಕ್-ಇನ್‌ಗಳು ಐಚ್ಛಿಕ. ನೀವು ಒಂದನ್ನು ಮಾಡಿದಾಗ, ಅದರ ಸಾರಾಂಶ ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತದೆ.';

  @override
  String get capEmptyAction => 'ಚೆಕ್-ಇನ್ ಆರಂಭಿಸಿ';

  @override
  String get capNoticedEyebrow => 'ನಾವು ಗಮನಿಸಿದ್ದು';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label: $value. $explain';
  }

  @override
  String get capMeaningEyebrow => 'ಅದರ ಅರ್ಥ ಏನಿರಬಹುದು';

  @override
  String get capCertaintyEyebrow => 'ಇದು ಎಷ್ಟು ಖಚಿತ';

  @override
  String get capLimitsTitle => 'ಈ ಚೆಕ್-ಇನ್‌ನ ಮಿತಿಗಳು';

  @override
  String get capLimitExperimental =>
      'ಪ್ರಾಯೋಗಿಕ, ಮತ್ತು ಕ್ಲಿನಿಕಲ್ ಸಾಧನವಾಗಿ ಮಾನ್ಯತೆ ಪಡೆದಿಲ್ಲ.';

  @override
  String get capLimitAffectedBy =>
      'ಹಿನ್ನೆಲೆ ಗದ್ದಲ, ನೆಗಡಿ ಮತ್ತು ನೀವು ಮಾತನಾಡುವ ಭಾಷೆಯಿಂದ ಪ್ರಭಾವಿತವಾಗುತ್ತದೆ.';

  @override
  String get capLimitNoScore =>
      'ಎಂದಿಗೂ ಸ್ಕೋರ್ ಅಥವಾ ಸಂಭವನೀಯತೆಯಾಗಿ ತೋರಿಸುವುದಿಲ್ಲ, ಮತ್ತು ಫಲಿತಾಂಶ ಸೂಚಿಸಲು ಇದೊಂದನ್ನೇ ಎಂದಿಗೂ ಬಳಸುವುದಿಲ್ಲ.';

  @override
  String get capNotADiagnosis =>
      'ಇದು ರೋಗನಿರ್ಣಯವಲ್ಲ. ಅರ್ಹ ತಜ್ಞರು ಮಾತ್ರ ರೋಗನಿರ್ಣಯ ಮಾಡಬಹುದು ಅಥವಾ ಚಿಕಿತ್ಸೆ ಶಿಫಾರಸು ಮಾಡಬಹುದು.';

  @override
  String get capTalkSemantics => 'ನಿಮ್ಮ AI ಒಡನಾಡಿಯೊಂದಿಗೆ ಮಾತನಾಡಿ';

  @override
  String get capAiCompanion => 'AI ಒಡನಾಡಿ';

  @override
  String get capTalkTitle => 'ಮಾತನಾಡಿ ಹಗುರಾಗಿ';

  @override
  String get capTalkSubtitle => 'ನಿಮ್ಮ AI ಒಡನಾಡಿಯೊಂದಿಗೆ';

  @override
  String capRetentionNote(String note) {
    return '$note ನೀವು ಅಳಿಸುವವರೆಗೆ ಈ ಸಾರಾಂಶ ಉಳಿಯುತ್ತದೆ.';
  }

  @override
  String get capKeptTitle => 'ರೆಕಾರ್ಡಿಂಗ್ 7 ದಿನ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get capKeptBodyAfter7Days =>
      'ನೀವು ಉಳಿಸಲು ಆರಿಸಿದ್ದೀರಿ. 7 ದಿನಗಳ ನಂತರ ಅದು ತಾನಾಗಿಯೇ ಅಳಿಸಲ್ಪಡುತ್ತದೆ.';

  @override
  String capKeptBodyOn(String date) {
    return 'ನೀವು ಉಳಿಸಲು ಆರಿಸಿದ್ದೀರಿ. $date ರಂದು ಅದು ತಾನಾಗಿಯೇ ಅಳಿಸಲ್ಪಡುತ್ತದೆ.';
  }

  @override
  String get capDeleteNow => 'ಈಗಲೇ ಅಳಿಸಿ';

  @override
  String get capDeleteRecordingTitle => 'ರೆಕಾರ್ಡಿಂಗ್ ಅಳಿಸಬೇಕೇ?';

  @override
  String get capDeleteRecordingBody =>
      'ಸಾರಾಂಶ ಉಳಿಯುತ್ತದೆ. ಆಡಿಯೊ ಮತ್ತು ಯಾವುದೇ ವೀಡಿಯೊ ತಕ್ಷಣ ತೆಗೆದುಹಾಕಲ್ಪಡುತ್ತವೆ.';

  @override
  String get capDeleteRecordingConfirm => 'ರೆಕಾರ್ಡಿಂಗ್ ಅಳಿಸಿ';

  @override
  String get capRecordingDeleted => 'ರೆಕಾರ್ಡಿಂಗ್ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get capStopSharing => 'ಹಂಚಿಕೆ ನಿಲ್ಲಿಸಿ';

  @override
  String get capShareWithPro => 'ತಜ್ಞರೊಂದಿಗೆ ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String get capSharingStopped => 'ಹಂಚಿಕೆ ನಿಲ್ಲಿಸಲಾಗಿದೆ';

  @override
  String get capSummaryShared =>
      'ಸಾರಾಂಶವನ್ನು ನಿಮ್ಮ ತಜ್ಞರೊಂದಿಗೆ ಹಂಚಿಕೊಳ್ಳಲಾಗಿದೆ. ರೆಕಾರ್ಡಿಂಗ್ ಎಂದಿಗೂ ಹಂಚಿಕೊಳ್ಳುವುದಿಲ್ಲ.';

  @override
  String get capDeleteCheckIn => 'ಈ ಚೆಕ್-ಇನ್ ಅಳಿಸಿ';

  @override
  String get capDelete => 'ಅಳಿಸಿ';

  @override
  String get capDeleteCheckInTitle => 'ಈ ಚೆಕ್-ಇನ್ ಅಳಿಸಬೇಕೇ?';

  @override
  String get capDeleteCheckInBody =>
      'ಸಾರಾಂಶ ನಿಮ್ಮ ಖಾತೆಯಿಂದ ತಕ್ಷಣ ಮತ್ತು ನಮ್ಮ ಬ್ಯಾಕಪ್‌ಗಳಿಂದ 30 ದಿನಗಳಲ್ಲಿ ತೆಗೆದುಹಾಕಲ್ಪಡುತ್ತದೆ. ಇದನ್ನು ಹಿಂಪಡೆಯಲು ಆಗುವುದಿಲ್ಲ.';

  @override
  String get capDeletePermanently => 'ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಿ';

  @override
  String get capKeepIt => 'ಇರಲಿ';

  @override
  String get capDeletedTitle => 'ಚೆಕ್-ಇನ್ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get capDeletedBody =>
      'ಸಾರಾಂಶ ನಿಮ್ಮ ಖಾತೆಯಿಂದ ಹೋಗಿದೆ, ಮತ್ತು 30 ದಿನಗಳಲ್ಲಿ ನಮ್ಮ ಬ್ಯಾಕಪ್‌ಗಳಿಂದಲೂ ಹೋಗುತ್ತದೆ. ಬೇರೇನೂ ಬದಲಾಗುವುದಿಲ್ಲ: ನಿಮ್ಮ ದಿನಚರಿ ಮತ್ತು ಫಲಿತಾಂಶಗಳು ಹಾಗೆಯೇ ಇವೆ.';

  @override
  String get capContinue => 'ಮುಂದುವರಿಸಿ';

  @override
  String get capUseQuestionnaire => 'ಬದಲಿಗೆ ಪ್ರಶ್ನಾವಳಿ ಬಳಸಿ';

  @override
  String get capIntroTitle => 'ಧ್ವನಿ ಮತ್ತು ವೀಡಿಯೊ ಚೆಕ್-ಇನ್';

  @override
  String get capIntroBody =>
      'ಉತ್ತರಗಳನ್ನು ಟ್ಯಾಪ್ ಮಾಡುವ ಬದಲು ಒಂದು ನಿಮಿಷ ಮಾತನಾಡಿ. ಕೆಲವರಿಗೆ ಹೇಗಿದ್ದೇವೆ ಎಂದು ಹೇಳುವುದೇ ಸುಲಭ.';

  @override
  String get capStepConsent => 'ಸಮ್ಮತಿ';

  @override
  String get capVoiceNeeded =>
      'ಈ ಚೆಕ್-ಇನ್‌ಗೆ ಧ್ವನಿ ರೆಕಾರ್ಡಿಂಗ್ ಅಗತ್ಯ. ಪ್ರಶ್ನಾವಳಿ ಕೂಡ ಅಷ್ಟೇ ಚೆನ್ನಾಗಿ ಕೆಲಸ ಮಾಡುತ್ತದೆ.';

  @override
  String get capAgreeContinue => 'ಒಪ್ಪಿ ಮುಂದುವರಿಸಿ';

  @override
  String get capConsentTitle => 'ಏನು ರೆಕಾರ್ಡ್ ಆಗಬೇಕು ಎಂದು ನೀವೇ ನಿರ್ಧರಿಸಿ';

  @override
  String get capConsentBody =>
      'ಮೊದಲ ಆಯ್ಕೆ ಮಾತ್ರ ಅಗತ್ಯ. ಯಾವುದನ್ನಾದರೂ ನಂತರ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಬದಲಿಸಿ.';

  @override
  String get capHowItWorks => 'ಇದು ಹೇಗೆ ಕೆಲಸ ಮಾಡುತ್ತದೆ';

  @override
  String get capHowStep1 => 'ಏನು ರೆಕಾರ್ಡ್ ಆಗಬೇಕು ಎಂಬುದಕ್ಕೆ ಸಮ್ಮತಿ ನೀಡಿ';

  @override
  String get capHowStep2 => 'ಮೈಕ್ರೊಫೋನ್ ಮತ್ತು ಕ್ಯಾಮೆರಾದ ಸಣ್ಣ ಪರಿಶೀಲನೆ';

  @override
  String get capHowStep3 =>
      'ಎರಡು ಪ್ರಶ್ನೆಗಳಿಗೆ ಜೋರಾಗಿ ಉತ್ತರಿಸಿ, ಪ್ರತಿಯೊಂದಕ್ಕೂ ಸುಮಾರು ಒಂದು ನಿಮಿಷ';

  @override
  String get capHowStep4 => 'ಸಣ್ಣ ಸಾರಾಂಶ ಓದಿ, ನಂತರ ಉಳಿಸಿ ಅಥವಾ ಅಳಿಸಿ';

  @override
  String get capAssessmentsLink => 'ಮೌಲ್ಯಮಾಪನಗಳು';

  @override
  String get capWhatNext => 'ಮುಂದೇನು';

  @override
  String get careNoTimesSoon => 'ಸದ್ಯದಲ್ಲಿ ಸಮಯ ಇಲ್ಲ';

  @override
  String get careScopeCardPsychiatrist =>
      'ಮೌಲ್ಯಮಾಪನ, ರೋಗನಿರ್ಣಯ ಮತ್ತು ಔಷಧ ಸೂಚಿಸಬಲ್ಲರು.';

  @override
  String get careScopeCardClinical =>
      'ಮೌಲ್ಯಮಾಪನ ಮತ್ತು ಮನೋಚಿಕಿತ್ಸೆ. ಔಷಧ ಸೂಚಿಸುವುದಿಲ್ಲ.';

  @override
  String get careScopeCardCounsellingPsych =>
      'ಜೀವನದ ಒತ್ತಡ ಮತ್ತು ಸಂಬಂಧಗಳಿಗೆ ಮಾತಿನ ಚಿಕಿತ್ಸೆ. ಔಷಧ ಸೂಚಿಸುವುದಿಲ್ಲ.';

  @override
  String get careScopeCardCounsellor =>
      'ಬೆಂಬಲದ ಕೌನ್ಸೆಲಿಂಗ್. ರೋಗನಿರ್ಣಯ ಮಾಡುವುದಿಲ್ಲ ಅಥವಾ ಔಷಧ ಸೂಚಿಸುವುದಿಲ್ಲ.';

  @override
  String get careExplainerPsychiatrist =>
      'ಮೌಲ್ಯಮಾಪನ, ರೋಗನಿರ್ಣಯ ಮತ್ತು ಔಷಧ ಸೂಚಿಸಬಲ್ಲ ವೈದ್ಯರು, ಚಿಕಿತ್ಸೆಯನ್ನೂ ನೀಡಬಹುದು.';

  @override
  String get careExplainerClinical =>
      'ಮೌಲ್ಯಮಾಪನ ಮಾಡಲು ಮತ್ತು CBT ಯಂತಹ ವ್ಯವಸ್ಥಿತ ಮಾನಸಿಕ ಚಿಕಿತ್ಸೆ ನೀಡಲು ತರಬೇತಿ ಪಡೆದ ಮನಶ್ಶಾಸ್ತ್ರಜ್ಞರು. ಔಷಧ ಸೂಚಿಸುವುದಿಲ್ಲ.';

  @override
  String get careExplainerCounsellingPsych =>
      'ಜೀವನದ ಒತ್ತಡ, ಸಂಬಂಧಗಳು, ದುಃಖ ಮತ್ತು ಬದಲಾವಣೆಗಳಿಗೆ ಮಾತಿನ ಚಿಕಿತ್ಸೆ ನೀಡುವ ಮನಶ್ಶಾಸ್ತ್ರಜ್ಞರು. ಔಷಧ ಸೂಚಿಸುವುದಿಲ್ಲ, ಕ್ಲಿನಿಕಲ್ ಮೌಲ್ಯಮಾಪನಕ್ಕೆ ಬೇರೆಡೆ ಶಿಫಾರಸು ಮಾಡುತ್ತಾರೆ.';

  @override
  String get careExplainerCounsellor =>
      'ಮಾತನಾಡಲು ಶಾಂತ, ಪ್ರಾಯೋಗಿಕ ಜಾಗ ನೀಡುತ್ತಾರೆ. ವೈದ್ಯಕೀಯ ತಜ್ಞರಲ್ಲ: ರೋಗನಿರ್ಣಯ ಮಾಡುವುದಿಲ್ಲ ಅಥವಾ ಔಷಧ ಸೂಚಿಸುವುದಿಲ್ಲ, ಕ್ಲಿನಿಕಲ್ ಮೌಲ್ಯಮಾಪನ ಬೇಕಾದಾಗ ಬೇರೆಡೆ ಶಿಫಾರಸು ಮಾಡುತ್ತಾರೆ.';

  @override
  String get careCanDoPsychiatrist =>
      'ಮೌಲ್ಯಮಾಪನ, ರೋಗನಿರ್ಣಯ ಮತ್ತು ಔಷಧ ಸೂಚಿಸುವುದು. ಚಿಕಿತ್ಸೆಯನ್ನೂ ನೀಡಬಹುದು.';

  @override
  String get careCanDoClinical => 'ಮೌಲ್ಯಮಾಪನ ಮತ್ತು ವ್ಯವಸ್ಥಿತ ಮಾನಸಿಕ ಚಿಕಿತ್ಸೆ.';

  @override
  String get careCanDoCounsellingPsych =>
      'ಜೀವನದ ಒತ್ತಡ, ಸಂಬಂಧಗಳು ಮತ್ತು ದುಃಖಕ್ಕೆ ಮಾತಿನ ಚಿಕಿತ್ಸೆ.';

  @override
  String get careCanDoCounsellor =>
      'ಕೇಳುವುದು, ಬೆಂಬಲಿಸುವುದು ಮತ್ತು ವಿಷಯಗಳನ್ನು ಯೋಚಿಸಲು ಸಹಾಯ ಮಾಡುವುದು.';

  @override
  String get careCannotDoPsychiatrist =>
      'ಸಾಮಾನ್ಯವಾಗಿ ಥೆರಪಿಸ್ಟ್‌ಗಿಂತ ಕಡಿಮೆ, ಚಿಕ್ಕ ಫಾಲೋ-ಅಪ್‌ಗಳನ್ನು ನೀಡುತ್ತಾರೆ.';

  @override
  String get careCannotDoClinical => 'ಔಷಧ ಸೂಚಿಸುವುದಿಲ್ಲ.';

  @override
  String get careCannotDoCounsellingPsych =>
      'ಔಷಧ ಸೂಚಿಸುವುದಿಲ್ಲ. ಕ್ಲಿನಿಕಲ್ ಮೌಲ್ಯಮಾಪನಕ್ಕೆ ಬೇರೆಡೆ ಶಿಫಾರಸು ಮಾಡುತ್ತಾರೆ.';

  @override
  String get careCannotDoCounsellor =>
      'ವೈದ್ಯಕೀಯ ತಜ್ಞರಲ್ಲ. ರೋಗನಿರ್ಣಯ ಮಾಡುವುದಿಲ್ಲ ಅಥವಾ ಔಷಧ ಸೂಚಿಸುವುದಿಲ್ಲ.';

  @override
  String get careGoodWhenPsychiatrist =>
      'ನಿದ್ರೆ, ಮನಸ್ಥಿತಿ ಅಥವಾ ಚಿಂತೆ ದಿನನಿತ್ಯದ ಜೀವನದ ಮೇಲೆ ಪ್ರಭಾವ ಬೀರುತ್ತಿದ್ದರೆ, ಅಥವಾ ಔಷಧದ ಬಗ್ಗೆ ಮಾತನಾಡಬೇಕಿದ್ದರೆ.';

  @override
  String get careGoodWhenClinical =>
      'ಹಲವು ಸೆಷನ್‌ಗಳಲ್ಲಿ ಮಾದರಿಗಳನ್ನು ಅರ್ಥಮಾಡಿಕೊಂಡು ಕೌಶಲಗಳನ್ನು ಕಲಿಯಬೇಕಿದ್ದರೆ.';

  @override
  String get careGoodWhenCounsellingPsych =>
      'ಜೀವನದಲ್ಲಿ ಏನೋ ಭಾರವೆನಿಸುತ್ತಿದ್ದು, ಮಾತನಾಡಲು ವ್ಯವಸ್ಥಿತ ಜಾಗ ಬೇಕಿದ್ದರೆ.';

  @override
  String get careGoodWhenCounsellor =>
      'ನೀವು ನೆಲೆ ಕಂಡುಕೊಳ್ಳುವಾಗ ಯಾರಾದರೂ ಕೇಳುವವರು ಬೇಕಿದ್ದರೆ.';

  @override
  String get carePluralPsychiatrists => 'ಮನೋವೈದ್ಯರು';

  @override
  String get carePluralClinical => 'ಕ್ಲಿನಿಕಲ್ ಮನಶ್ಶಾಸ್ತ್ರಜ್ಞರು';

  @override
  String get carePluralCounsellingPsych => 'ಕೌನ್ಸೆಲಿಂಗ್ ಮನಶ್ಶಾಸ್ತ್ರಜ್ಞರು';

  @override
  String get carePluralCounsellors => 'ಕೌನ್ಸೆಲರ್‌ಗಳು';

  @override
  String get careQualificationMdPsychiatry => 'MD (ಮನೋವೈದ್ಯಶಾಸ್ತ್ರ)';

  @override
  String get careVerifiedRecently => 'ಇತ್ತೀಚೆಗೆ';

  @override
  String careTimeRange(String start, String end) {
    return '$start ರಿಂದ $end';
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
  String get careToday => 'ಇಂದು';

  @override
  String get careTomorrow => 'ನಾಳೆ';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ದಿನಗಳಲ್ಲಿ',
      one: '1 ದಿನದಲ್ಲಿ',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => '24 ಗಂಟೆ';

  @override
  String get careRefundPeriod => '5 ರಿಂದ 7 ಕೆಲಸದ ದಿನಗಳು';

  @override
  String get careWhenToday => 'ಇಂದು';

  @override
  String get careWhenThisWeek => 'ಈ ವಾರ';

  @override
  String get careWhenEvenings => 'ಸಂಜೆ';

  @override
  String get careWhenWeekends => 'ವಾರಾಂತ್ಯ';

  @override
  String get careFeeAny => 'ಯಾವುದೇ ಶುಲ್ಕ';

  @override
  String careFeeUpTo(String amount) {
    return '$amount ವರೆಗೆ';
  }

  @override
  String get careGenderWoman => 'ಮಹಿಳೆ';

  @override
  String get careGenderMan => 'ಪುರುಷ';

  @override
  String get careShareResultsLabel => 'ನನ್ನ ಇತ್ತೀಚಿನ ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶಗಳು';

  @override
  String get careShareResultsDescription =>
      'ಪೂರ್ಣಗೊಂಡ ಪರಿಶೀಲನೆಗಳ ಸ್ಕೋರ್‌ಗಳು ಮತ್ತು ಮಟ್ಟಗಳು. ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶಗಳು, ರೋಗನಿರ್ಣಯವಲ್ಲ.';

  @override
  String get careShareTrendsLabel => 'ನನ್ನ ನಾಲ್ಕು ವಾರಗಳ ಟ್ರೆಂಡ್‌ಗಳು';

  @override
  String get careShareTrendsDescription =>
      'ಕಳೆದ 28 ದಿನಗಳ ಮನಸ್ಥಿತಿ, ನಿದ್ರೆ ಮತ್ತು ಅಭ್ಯಾಸ.';

  @override
  String get careShareAiSummaryLabel => 'AI ಒಡನಾಡಿಯಿಂದ ಒಂದು ಸಾರಾಂಶ';

  @override
  String get careShareAiSummaryDescription =>
      'ನೀವು ಮೊದಲು ಓದಬಹುದಾದ ಒಂದು ಸಣ್ಣ ಸಾರಾಂಶ. ಸಂಭಾಷಣೆ ಎಂದಿಗೂ ಅಲ್ಲ.';

  @override
  String get careShareNothing => 'ಏನೂ ಹಂಚಿಕೊಂಡಿಲ್ಲ';

  @override
  String get careShareResultsShort => 'ಇತ್ತೀಚಿನ ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶಗಳು';

  @override
  String get careShareTrendsShort => 'ನಾಲ್ಕು ವಾರಗಳ ಟ್ರೆಂಡ್‌ಗಳು';

  @override
  String get careShareAiSummaryShort => 'AI ಒಡನಾಡಿಯ ಸಾರಾಂಶ';

  @override
  String get careListSeparator => ', ';

  @override
  String get careTabUpcoming => 'ಮುಂಬರುವವು';

  @override
  String get careTabPast => 'ಹಿಂದಿನವು';

  @override
  String get careTabCancelled => 'ರದ್ದಾದವು';

  @override
  String get careRatingHelpful => 'ಸಹಾಯಕ';

  @override
  String get careRatingMixed => 'ಮಿಶ್ರ';

  @override
  String get careRatingNotHelpful => 'ಸಹಾಯಕವಲ್ಲ';

  @override
  String careReviewWeekOf(String date) {
    return 'ವಿಮರ್ಶೆ · $date ರ ವಾರ';
  }

  @override
  String get careYourProfessional => 'ನಿಮ್ಮ ತಜ್ಞರು';

  @override
  String get careProNotFoundTitle => 'ಈ ತಜ್ಞರು ಸಿಗಲಿಲ್ಲ';

  @override
  String get careProNotFoundBody =>
      'ಅವರು ಈಗ ಹೊಸ ಬುಕಿಂಗ್‌ಗಳನ್ನು ತೆಗೆದುಕೊಳ್ಳುತ್ತಿಲ್ಲದಿರಬಹುದು. ಹುಡುಕಾಟದಲ್ಲಿ ಪಟ್ಟಿ ಮಾಡಿದ ಎಲ್ಲರೂ ಪರಿಶೀಲಿತರು ಮತ್ತು ಲಭ್ಯರು.';

  @override
  String get careFindAProfessional => 'ತಜ್ಞರನ್ನು ಹುಡುಕಿ';

  @override
  String get careAppointmentsTitle => 'ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ಗಳು';

  @override
  String get careRemindersPrivacyNote =>
      'ಜ್ಞಾಪನೆಗಳು ನಿಮ್ಮ ಲಾಕ್ ಸ್ಕ್ರೀನ್‌ನಲ್ಲಿ ತಜ್ಞರ ಹೆಸರನ್ನು ಎಂದಿಗೂ ತೋರಿಸುವುದಿಲ್ಲ.';

  @override
  String get careAppointmentTitle => 'ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್';

  @override
  String get careAppointmentNotFoundTitle => 'ಈ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್ ಸಿಗಲಿಲ್ಲ';

  @override
  String get careAppointmentNotFoundBody =>
      'ಇದನ್ನು ಬದಲಿಸಿರಬಹುದು ಅಥವಾ ತೆಗೆದುಹಾಕಿರಬಹುದು.';

  @override
  String get careAllAppointments => 'ಎಲ್ಲಾ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ಗಳು';

  @override
  String get careBookingTitle => 'ಬುಕಿಂಗ್';

  @override
  String get careBookingClosePending => 'ಮುಚ್ಚಿ, ಬುಕಿಂಗ್ ಬಾಕಿ ಉಳಿಯುತ್ತದೆ';

  @override
  String get careBookingBackToReview => 'ವಿಮರ್ಶೆಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get careViewAppointment => 'ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್ ನೋಡಿ';

  @override
  String get careBackToHome => 'ಹೋಮ್‌ಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get careYourAppointments => 'ನಿಮ್ಮ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ಗಳು';

  @override
  String get careFilters => 'ಫಿಲ್ಟರ್‌ಗಳು';

  @override
  String careFiltersOn(int count) {
    return 'ಫಿಲ್ಟರ್‌ಗಳು, $count ಆನ್';
  }

  @override
  String get careNoMatches => 'ಯಾವುದೂ ಹೊಂದುತ್ತಿಲ್ಲ';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಪರಿಶೀಲಿತ ತಜ್ಞರು',
      one: '1 ಪರಿಶೀಲಿತ ತಜ್ಞ',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote =>
      'ಬುಕ್ ಮಾಡಲು ಲಭ್ಯವಾಗುವ ಮುನ್ನ ಪ್ರತಿ ತಜ್ಞರ ನೋಂದಣಿಯನ್ನು Mettafy ಪರಿಶೀಲಿಸುತ್ತದೆ.';

  @override
  String get careRemoveFromSaved => 'ಉಳಿಸಿದವುಗಳಿಂದ ತೆಗೆಯಿರಿ';

  @override
  String get careSaveProfile => 'ಪ್ರೊಫೈಲ್ ಉಳಿಸಿ';

  @override
  String get careSavedToList => 'ನಿಮ್ಮ ಪಟ್ಟಿಗೆ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get careRemovedFromSaved => 'ಉಳಿಸಿದವುಗಳಿಂದ ತೆಗೆಯಲಾಗಿದೆ';

  @override
  String get careSeeAllAvailability => 'ಎಲ್ಲಾ ಲಭ್ಯತೆ ನೋಡಿ';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return 'ನಿಮ್ಮ ಆರೈಕೆ ಯೋಜನೆ, $name ಬರೆದದ್ದು. $date ರಂದು ಅಪ್‌ಡೇಟ್ ಆಗಿದೆ';
  }

  @override
  String get careYourCarePlan => 'ನಿಮ್ಮ ಆರೈಕೆ ಯೋಜನೆ';

  @override
  String careWrittenByUpdated(String name, String date) {
    return '$name ಬರೆದದ್ದು · $date ರಂದು ಅಪ್‌ಡೇಟ್';
  }

  @override
  String get careOfflineTitle => 'ನೀವು ಆಫ್‌ಲೈನ್ ಇದ್ದೀರಿ';

  @override
  String get careLoadFailedTitle => 'ಇದನ್ನು ಲೋಡ್ ಮಾಡಲು ಆಗಲಿಲ್ಲ';

  @override
  String get careCheckConnection => 'ನಿಮ್ಮ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get careAppointmentMissingTitle => 'ಆ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್ ಸಿಗಲಿಲ್ಲ';

  @override
  String get careAppointmentMissingBody =>
      'ಅದು ರದ್ದಾಗಿರಬಹುದು ಅಥವಾ ಬದಲಾಗಿರಬಹುದು.';

  @override
  String get careSearchHint => 'ಹೆಸರು, ಭಾಷೆ ಅಥವಾ ಸಮಸ್ಯೆ';

  @override
  String get careSearchLabel => 'ಹೆಸರು, ಭಾಷೆ ಅಥವಾ ಸಮಸ್ಯೆಯ ಮೂಲಕ ಹುಡುಕಿ';

  @override
  String get careTypeOfProfessional => 'ತಜ್ಞರ ಪ್ರಕಾರ';

  @override
  String get careKindAll => 'ಎಲ್ಲಾ';

  @override
  String get careClearFilters => 'ಫಿಲ್ಟರ್‌ಗಳನ್ನು ತೆರವುಗೊಳಿಸಿ';

  @override
  String get careClear => 'ತೆರವುಗೊಳಿಸಿ';

  @override
  String get careCredentialsVerified => 'ಅರ್ಹತೆಗಳು ಪರಿಶೀಲಿತ';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name, $kind. $scope ಮುಂದಿನ ಸಮಯ: $next. $languages. $fee';
  }

  @override
  String careKindQualification(String kind, String qualification) {
    return '$kind · $qualification';
  }

  @override
  String careNextSlot(String time) {
    return 'ಮುಂದೆ: $time';
  }

  @override
  String get careKindGuideCardSemantics =>
      'ಯಾರನ್ನು ಭೇಟಿಯಾಗಬೇಕು ಎಂದು ಖಚಿತವಿಲ್ಲವೇ? ಪ್ರತಿ ರೀತಿಯ ತಜ್ಞರು ಏನು ಮಾಡಬಲ್ಲರು ಮತ್ತು ಏನು ಮಾಡಲಾರರು';

  @override
  String get careNotSureWhoToSee => 'ಯಾರನ್ನು ಭೇಟಿಯಾಗಬೇಕು ಎಂದು ಖಚಿತವಿಲ್ಲವೇ?';

  @override
  String get careKindGuideCardBody =>
      'ಪ್ರತಿ ರೀತಿಯ ತಜ್ಞರು ಏನು ಮಾಡಬಲ್ಲರು ಮತ್ತು ಏನು ಮಾಡಲಾರರು';

  @override
  String get careKindGuideTitle => 'ನನಗೆ ಯಾವ ತಜ್ಞರು ಸರಿ?';

  @override
  String get careKindGuideIntro =>
      'ಇವರಲ್ಲಿ ಯಾರಾದರೂ ಒಳ್ಳೆಯ ಮೊದಲ ಹೆಜ್ಜೆ. ಖಚಿತವಿಲ್ಲದಿದ್ದರೆ, ಕೌನ್ಸೆಲರ್ ಅಥವಾ ಮನಶ್ಶಾಸ್ತ್ರಜ್ಞರು ನಿರ್ಧರಿಸಲು ಸಹಾಯ ಮಾಡಿ ಬೇರೆಡೆ ಶಿಫಾರಸು ಮಾಡಬಹುದು.';

  @override
  String get careClinician => 'ವೈದ್ಯಕೀಯ ತಜ್ಞ';

  @override
  String get careNotAClinician => 'ವೈದ್ಯಕೀಯ ತಜ್ಞರಲ್ಲ';

  @override
  String careSeeKind(String kinds) {
    return '$kinds ನೋಡಿ';
  }

  @override
  String get careNeedHelpNowLead => 'ಈಗಲೇ ಸಹಾಯ ಬೇಕೇ? ';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return 'ತಕ್ಷಣದ ಸಹಾಯ ಬಳಸಿ, ಅಥವಾ $crisisLine ಗೆ ಕರೆ ಮಾಡಿ. ಇದು ಉಚಿತ ಮತ್ತು ಯಾವಾಗಲೂ ಲಭ್ಯ.';
  }

  @override
  String get careFilterProfessional => 'ತಜ್ಞರು';

  @override
  String get careFilterConsultationType => 'ಸಮಾಲೋಚನೆಯ ಪ್ರಕಾರ';

  @override
  String get careFilterLanguage => 'ಭಾಷೆ';

  @override
  String get careFilterWhen => 'ಯಾವಾಗ';

  @override
  String get careFilterFee => 'ಪ್ರತಿ ಸೆಷನ್ ಶುಲ್ಕ';

  @override
  String get careFilterPreferToSee => 'ನಾನು ಭೇಟಿಯಾಗಲು ಬಯಸುವುದು';

  @override
  String get careNoPreference => 'ಆದ್ಯತೆ ಇಲ್ಲ';

  @override
  String get careClearAll => 'ಎಲ್ಲಾ ತೆರವುಗೊಳಿಸಿ';

  @override
  String get careNoMatchesYet => 'ಇನ್ನೂ ಯಾವುದೂ ಹೊಂದುತ್ತಿಲ್ಲ';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ತಜ್ಞರನ್ನು ತೋರಿಸಿ',
      one: '1 ತಜ್ಞರನ್ನು ತೋರಿಸಿ',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return '“$query” ಗೆ ಏನೂ ಹೊಂದುತ್ತಿಲ್ಲ. ಹೆಸರು, ಭಾಷೆ ಅಥವಾ ನಿದ್ರೆಯಂತಹ ಸಮಸ್ಯೆಯನ್ನು ಪ್ರಯತ್ನಿಸಿ.';
  }

  @override
  String careNoResultsFilters(String filters) {
    return '$filters — ಇವೆಲ್ಲ ಒಟ್ಟಿಗೆ ಈ ವಾರ ಯಾರನ್ನೂ ತೋರಿಸಲಿಲ್ಲ. ಒಂದು ಫಿಲ್ಟರ್ ಸಡಿಲಿಸಿದರೆ ಸಾಮಾನ್ಯವಾಗಿ ಸಹಾಯವಾಗುತ್ತದೆ.';
  }

  @override
  String get careNoResultsTitle => 'ಈ ಎಲ್ಲಾ ಫಿಲ್ಟರ್‌ಗಳಿಗೆ ಯಾರೂ ಹೊಂದುತ್ತಿಲ್ಲ';

  @override
  String get careClearSearch => 'ಹುಡುಕಾಟ ತೆರವುಗೊಳಿಸಿ';

  @override
  String careRemoveFilter(String filter) {
    return '“$filter” ತೆಗೆದುಹಾಕಿ';
  }

  @override
  String get careClearAllFilters => 'ಎಲ್ಲಾ ಫಿಲ್ಟರ್‌ಗಳನ್ನು ತೆರವುಗೊಳಿಸಿ';

  @override
  String careListAnd(String items, String last) {
    return '$items ಮತ್ತು $last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ವಿಮರ್ಶೆಗಳಿಂದ',
      one: '1 ವಿಮರ್ಶೆಯಿಂದ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years ವರ್ಷಗಳ',
      one: '1 ವರ್ಷದ',
    );
    return '$_temp0 $rating · $_temp1 ಅನುಭವ';
  }

  @override
  String careWhatKindDoes(String kind) {
    return '$kind ಏನು ಮಾಡುತ್ತಾರೆ';
  }

  @override
  String get careCompareKinds => 'ತಜ್ಞರ ಪ್ರಕಾರಗಳನ್ನು ಹೋಲಿಸಿ';

  @override
  String get careCredentials => 'ಅರ್ಹತೆಗಳು';

  @override
  String get careQualification => 'ವಿದ್ಯಾರ್ಹತೆ';

  @override
  String get careRegistration => 'ನೋಂದಣಿ';

  @override
  String get careVerifiedByMettafy => 'Mettafy ಪರಿಶೀಲಿಸಿದೆ';

  @override
  String get careExperience => 'ಅನುಭವ';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ವರ್ಷಗಳು',
      one: '1 ವರ್ಷ',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => 'ಭಾಷೆಗಳು';

  @override
  String get careBasedIn => 'ನೆಲೆಸಿರುವುದು';

  @override
  String careBasedInValue(String city) {
    return '$city · ಭಾರತದಾದ್ಯಂತ ಆನ್‌ಲೈನ್‌ನಲ್ಲಿ ಭೇಟಿಯಾಗುತ್ತಾರೆ';
  }

  @override
  String get careConsultations => 'ಸಮಾಲೋಚನೆಗಳು';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · $minutes ನಿಮಿಷ';
  }

  @override
  String careFreeCancelBefore(String window) {
    return 'ಆರಂಭಕ್ಕೆ $window ಮುನ್ನದವರೆಗೆ ಉಚಿತವಾಗಿ ರದ್ದುಮಾಡಬಹುದು ಅಥವಾ ಸಮಯ ಬದಲಿಸಬಹುದು.';
  }

  @override
  String get careAbout => 'ಪರಿಚಯ';

  @override
  String get careNextAvailable => 'ಮುಂದಿನ ಲಭ್ಯತೆ';

  @override
  String get careNoOpenTimesThreeWeeks =>
      'ಮುಂದಿನ ಮೂರು ವಾರಗಳಲ್ಲಿ ಯಾವುದೇ ಸಮಯ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get careWhatPeopleSay => 'ಜನರು ಏನು ಹೇಳುತ್ತಾರೆ';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ವಿಮರ್ಶೆಗಳಿಂದ',
      one: '1 ವಿಮರ್ಶೆಯಿಂದ',
    );
    return '$_temp0 5 ರಲ್ಲಿ $rating ರೇಟಿಂಗ್';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote =>
      'ವಿಮರ್ಶೆಗಳು ಸೆಷನ್ ಪೂರ್ಣಗೊಳಿಸಿದವರಿಂದ ಬರುತ್ತವೆ. ಹೆಸರುಗಳನ್ನು ಎಂದಿಗೂ ತೋರಿಸುವುದಿಲ್ಲ.';

  @override
  String careQuoted(String text) {
    return '“$text”';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return 'ಬುಕಿಂಗ್ · $total ರಲ್ಲಿ ಹಂತ $step';
  }

  @override
  String careStepOf(int step, int total) {
    return '$total ರಲ್ಲಿ ಹಂತ $step';
  }

  @override
  String get careMorning => 'ಬೆಳಿಗ್ಗೆ';

  @override
  String get careAfternoon => 'ಮಧ್ಯಾಹ್ನ';

  @override
  String get careEvening => 'ಸಂಜೆ';

  @override
  String get carePreviousWeek => 'ಹಿಂದಿನ ವಾರ';

  @override
  String get careNextWeek => 'ಮುಂದಿನ ವಾರ';

  @override
  String get careDotMeansOpen => 'ಚುಕ್ಕೆ ಎಂದರೆ ಆ ದಿನ ಸಮಯ ಲಭ್ಯವಿದೆ.';

  @override
  String careSlotJustBooked(String time) {
    return '$time ಅನ್ನು ಈಗಷ್ಟೇ ಬೇರೊಬ್ಬರು ಬುಕ್ ಮಾಡಿದರು';
  }

  @override
  String get careSlotJustBookedBody =>
      'ನಿಮಗೆ ಯಾವುದೇ ಶುಲ್ಕ ವಿಧಿಸಿಲ್ಲ. ಕೆಳಗೆ ಬೇರೆ ಸಮಯ ಆರಿಸಿ.';

  @override
  String get careDismiss => 'ಮುಚ್ಚಿ';

  @override
  String get careThatDidntWork => 'ಅದು ಆಗಲಿಲ್ಲ';

  @override
  String careNoTimesLeftOn(String weekday) {
    return '$weekday ರಂದು ಯಾವುದೇ ಸಮಯ ಉಳಿದಿಲ್ಲ';
  }

  @override
  String get carePickDayWithDot =>
      'ಚುಕ್ಕೆ ಇರುವ ದಿನ ಆರಿಸಿ, ಅಥವಾ ಮುಂದಿನ ವಾರ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get careTimesInIst =>
      'ಸಮಯಗಳನ್ನು ನಿಮ್ಮ ಸಮಯ ವಲಯ, ಭಾರತೀಯ ಪ್ರಮಾಣಿತ ಸಮಯದಲ್ಲಿ ತೋರಿಸಲಾಗಿದೆ.';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time, ಬುಕ್ ಆಗಿದೆ';
  }

  @override
  String get careShareBeforeSession => 'ಸೆಷನ್‌ಗೆ ಮುನ್ನ ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String careShareConsentNote(String name) {
    return '$name ಅವರು ಏನು ನೋಡಬಹುದು ಎಂದು ನೀವೇ ಆರಿಸುತ್ತೀರಿ, ಮತ್ತು ಯಾವಾಗ ಬೇಕಾದರೂ ಹಂಚಿಕೆ ನಿಲ್ಲಿಸಬಹುದು. Mettafy ಯಿಂದ ಬೇರೇನೂ ಹಂಚಿಕೊಳ್ಳುವುದಿಲ್ಲ.';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => 'ಸಮಾಲೋಚನಾ ಶುಲ್ಕ';

  @override
  String get careProSaving => 'Pro ಉಳಿತಾಯ';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => 'ತೆರಿಗೆಗಳು ಮತ್ತು ಶುಲ್ಕಗಳು';

  @override
  String get careIncluded => 'ಸೇರಿದೆ';

  @override
  String get careYouPay => 'ನೀವು ಪಾವತಿಸುವುದು';

  @override
  String get careProSavingNote =>
      'ಉಳಿತಾಯವನ್ನು Mettafy ಭರಿಸುತ್ತದೆ: ನಿಮ್ಮ ತಜ್ಞರಿಗೆ ಅವರ ಪೂರ್ಣ ಶುಲ್ಕ ಸಿಗುತ್ತದೆ.';

  @override
  String get carePaymentPending => 'ಪಾವತಿ ಬಾಕಿ';

  @override
  String get careStatusCancelled => 'ರದ್ದಾಗಿದೆ';

  @override
  String get careStatusCompleted => 'ಪೂರ್ಣಗೊಂಡಿದೆ';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · $minutes ನಿಮಿಷ · $name';
  }

  @override
  String get careCheckPayment => 'ಪಾವತಿ ಪರಿಶೀಲಿಸಿ';

  @override
  String get careJoinNow => 'ಈಗ ಸೇರಿ';

  @override
  String careJoinOpensBefore(int minutes) {
    return '$minutes ನಿಮಿಷ ಮುನ್ನ ಸೇರಲು ತೆರೆಯುತ್ತದೆ';
  }

  @override
  String get careDetails => 'ವಿವರಗಳು';

  @override
  String get careBookAgain => 'ಮತ್ತೆ ಬುಕ್ ಮಾಡಿ';

  @override
  String get careGiveFeedback => 'ಪ್ರತಿಕ್ರಿಯೆ ನೀಡಿ';

  @override
  String get careBookAnotherTime => 'ಬೇರೆ ಸಮಯ ಬುಕ್ ಮಾಡಿ';

  @override
  String get careEmptyUpcomingTitle => 'ಇನ್ನೂ ಏನೂ ಬುಕ್ ಆಗಿಲ್ಲ';

  @override
  String get careEmptyUpcomingBody =>
      'ನೀವು ಸಮಾಲೋಚನೆ ಬುಕ್ ಮಾಡಿದಾಗ ಅದು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತದೆ, ಆರಂಭಕ್ಕೆ ಮುನ್ನ ಜ್ಞಾಪನೆಯೊಂದಿಗೆ.';

  @override
  String get careEmptyPastTitle => 'ಹಿಂದಿನ ಸಮಾಲೋಚನೆಗಳಿಲ್ಲ';

  @override
  String get careEmptyPastBody => 'ನೀವು ಪಡೆದ ಸೆಷನ್‌ಗಳು ಇಲ್ಲಿ ಪಟ್ಟಿಯಾಗುತ್ತವೆ.';

  @override
  String get careEmptyCancelledTitle => 'ಏನೂ ರದ್ದಾಗಿಲ್ಲ';

  @override
  String get careEmptyCancelledBody =>
      'ರದ್ದಾದ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ಗಳು ಮತ್ತು ಅವುಗಳ ಮರುಪಾವತಿಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String get careChooseTimeToContinue => 'ಮುಂದುವರಿಯಲು ಸಮಯ ಆರಿಸಿ';

  @override
  String get careConfirmNewTime => 'ಹೊಸ ಸಮಯ ಖಚಿತಪಡಿಸಿ';

  @override
  String carePayAndConfirm(String amount) {
    return '$amount ಪಾವತಿಸಿ ಖಚಿತಪಡಿಸಿ';
  }

  @override
  String get careContinue => 'ಮುಂದುವರಿಸಿ';

  @override
  String get carePayOnWeb => 'ಸದ್ಯಕ್ಕೆ ವೆಬ್‌ನಲ್ಲಿ ಪಾವತಿಸಿ.';

  @override
  String get carePaymentsUnavailable =>
      'ಪಾವತಿಗಳು ಈಗ ಲಭ್ಯವಿಲ್ಲ. ಯಾವುದೇ ಶುಲ್ಕ ವಿಧಿಸಿಲ್ಲ.';

  @override
  String careMoveAppointmentWith(String name) {
    return '$name ಅವರೊಂದಿಗಿನ ನಿಮ್ಮ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್ ಬದಲಿಸಿ';
  }

  @override
  String careChooseTimeWith(String name) {
    return '$name ಅವರೊಂದಿಗೆ ಸಮಯ ಆರಿಸಿ';
  }

  @override
  String careCurrently(String when) {
    return 'ಸದ್ಯ $when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return 'ಆರಂಭಕ್ಕೆ $window ಮುನ್ನದವರೆಗೆ ಸಮಯ ಬದಲಿಸುವುದು ಉಚಿತ.';
  }

  @override
  String careWhatShouldSee(String name) {
    return '$name ಅವರು ಏನನ್ನು ನೋಡಬೇಕೆಂದು ಬಯಸುತ್ತೀರಿ?';
  }

  @override
  String careShareStepIntro(String name) {
    return 'ನೀವು ಇಲ್ಲಿ ಆನ್ ಮಾಡಿದ್ದನ್ನು ಮಾತ್ರ, ಈ ಸಮಾಲೋಚನೆಗೆ ಮಾತ್ರ $name ನೋಡುತ್ತಾರೆ. ಹಂಚಿಕೆ ಐಚ್ಛಿಕ; ಹೇಗಿದ್ದರೂ ಸೆಷನ್ ನಡೆಯುತ್ತದೆ.';
  }

  @override
  String get careNeverShared => 'ಎಂದಿಗೂ ಹಂಚಿಕೊಳ್ಳುವುದಿಲ್ಲ';

  @override
  String get careNeverSharedAi => 'AI ಒಡನಾಡಿಯೊಂದಿಗಿನ ನಿಮ್ಮ ಸಂಭಾಷಣೆಗಳು';

  @override
  String get careNeverSharedJournal =>
      'ಜರ್ನಲ್ ನಮೂದುಗಳು ಮತ್ತು ಧ್ವನಿ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು';

  @override
  String get careNeverSharedOther => 'ಇತರ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ಗಳ ಯಾವುದೇ ವಿಷಯ';

  @override
  String get careNoteLabel => 'ಯಾವುದರ ಬಗ್ಗೆ ಮಾತನಾಡಲು ಬಯಸುತ್ತೀರಿ? (ಐಚ್ಛಿಕ)';

  @override
  String get careNoteHint => 'ಉದಾಹರಣೆಗೆ: ಒಂದು ಡೆಡ್‌ಲೈನ್ ನಂತರ ನಿದ್ರೆ ಕಷ್ಟವಾಗಿದೆ';

  @override
  String get careNoteHelper =>
      'ನಿಮಗೆ ಮಾತ್ರ ಖಾಸಗಿ. ನಿಮಗೆ ನೆನಪಿರಲೆಂದು ನಿಮ್ಮ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ನಲ್ಲಿ ತೋರಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get careCheckNewTime => 'ಹೊಸ ಸಮಯ ಪರಿಶೀಲಿಸಿ';

  @override
  String get careReviewAndPay => 'ಪರಿಶೀಲಿಸಿ ಪಾವತಿಸಿ';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · $minutes ನಿಮಿಷ';
  }

  @override
  String careMovingFrom(String when) {
    return '$when ರಿಂದ ಬದಲಿಸಲಾಗುತ್ತಿದೆ';
  }

  @override
  String careSharingWith(String name) {
    return '$name ಅವರೊಂದಿಗೆ ಹಂಚಿಕೆ';
  }

  @override
  String get careChange => 'ಬದಲಿಸಿ';

  @override
  String careProEndsBeforeSession(String date) {
    return 'ನಿಮ್ಮ Pro ಪ್ಲಾನ್ $date ರಂದು, ಈ ಸೆಷನ್‌ಗೆ ಮುನ್ನ ಮುಗಿಯುತ್ತದೆ. ನೀವು ಈಗ ಪಾವತಿಸುತ್ತಿರುವುದರಿಂದ ರಿಯಾಯಿತಿ ಅನ್ವಯಿಸುತ್ತದೆ.';
  }

  @override
  String get carePayWith => 'ಇದರ ಮೂಲಕ ಪಾವತಿಸಿ';

  @override
  String get careRazorpayCheckout => 'Razorpay ಸುರಕ್ಷಿತ ಚೆಕ್‌ಔಟ್';

  @override
  String get carePayDemoNote =>
      'ಪಾವತಿಗಳು ಡೆಮೊ ಮೋಡ್‌ನಲ್ಲಿವೆ. ಪಾವತಿ ಹೇಗೆ ಮುಗಿಯಬೇಕು ಎಂದು ನೀವೇ ಆರಿಸುತ್ತೀರಿ; ಏನೂ ಶುಲ್ಕ ವಿಧಿಸುವುದಿಲ್ಲ.';

  @override
  String get carePayWebOnlyNote =>
      'ಸದ್ಯಕ್ಕೆ ವೆಬ್‌ನಲ್ಲಿ ಪಾವತಿಸಿ. Razorpay ಚೆಕ್‌ಔಟ್ Mettafy ನ ಬ್ರೌಸರ್ ಆವೃತ್ತಿಯಲ್ಲಿ ತೆರೆಯುತ್ತದೆ.';

  @override
  String get carePayRazorpayNote =>
      'ಕಾರ್ಡ್, UPI, ನೆಟ್ ಬ್ಯಾಂಕಿಂಗ್ ಅಥವಾ ವಾಲೆಟ್. ಪಾವತಿ ವಿವರಗಳನ್ನು ನೀವು Razorpay ನಲ್ಲಿ ನಮೂದಿಸುತ್ತೀರಿ, ಎಂದಿಗೂ Mettafy ನಲ್ಲಿ ಅಲ್ಲ.';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return 'ನೀವು ಪಾವತಿಸುವಾಗ ನಿಮ್ಮ ಸಮಯವನ್ನು $minutes ನಿಮಿಷ ಕಾಯ್ದಿರಿಸಲಾಗುತ್ತದೆ.';
  }

  @override
  String get careAddedToCalendar =>
      'ನಿಮ್ಮ ಕ್ಯಾಲೆಂಡರ್‌ಗೆ ಸೇರಿಸಲಾಗಿದೆ. ಈವೆಂಟ್‌ನ ಶೀರ್ಷಿಕೆ ಕೇವಲ “ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್”.';

  @override
  String get careTryAnotherMethod => 'ಬೇರೆ ವಿಧಾನ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get careTryAgain => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get carePaymentFailedTitle => 'ಪಾವತಿ ಆಗಲಿಲ್ಲ';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return 'ನಿಮಗೆ ಯಾವುದೇ ಶುಲ್ಕ ವಿಧಿಸಿಲ್ಲ. $name ಅವರೊಂದಿಗಿನ ನಿಮ್ಮ ಸಮಯವನ್ನು ಇನ್ನೂ $minutes ನಿಮಿಷ ಕಾಯ್ದಿರಿಸಲಾಗಿದೆ.';
  }

  @override
  String get carePaymentConfirmingTitle => 'ಪಾವತಿ ಖಚಿತವಾಗುತ್ತಿದೆ';

  @override
  String get carePaymentConfirmingBody =>
      'ಇದಕ್ಕೆ ಒಂದು ನಿಮಿಷದವರೆಗೆ ಬೇಕಾಗಬಹುದು. ದಯವಿಟ್ಟು ಈ ಸ್ಕ್ರೀನ್ ತೆರೆದಿಡಿ; ನಿಮ್ಮ ಸಮಯವನ್ನು ಕಾಯ್ದಿರಿಸಲಾಗಿದೆ.';

  @override
  String get careCheckStatus => 'ಸ್ಥಿತಿ ಪರಿಶೀಲಿಸಿ';

  @override
  String get careNeedHelpWithPayment => 'ಪಾವತಿಯಲ್ಲಿ ಸಹಾಯ ಬೇಕೇ?';

  @override
  String get careHelpWithPayment => 'ಪಾವತಿಯಲ್ಲಿ ಸಹಾಯ';

  @override
  String get careHelpWithPaymentBody =>
      'ನಿಮ್ಮ ಖಾತೆಯಿಂದ ಹಣ ಕಡಿತವಾಗಿದ್ದು ಒಂದು ಗಂಟೆಯೊಳಗೆ ಬುಕಿಂಗ್ ಖಚಿತವಾಗದಿದ್ದರೆ, ಅದು ತಾನಾಗಿಯೇ ಮರುಪಾವತಿಯಾಗುತ್ತದೆ. ನೀವು ಪಾವತಿಸಿದ ಸಮಯದೊಂದಿಗೆ, ಸೆಟ್ಟಿಂಗ್‌ಗಳಿಂದ ಬೆಂಬಲ ತಂಡಕ್ಕೂ ಬರೆಯಬಹುದು.';

  @override
  String careMovedTo(String weekday, String time) {
    return '$weekday, $time ಕ್ಕೆ ಬದಲಾಗಿದೆ';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when. $name ಅವರಿಗೆ ತಿಳಿಸಲಾಗಿದೆ. ನೀವು ಹಂಚಿಕೊಳ್ಳಲು ಆರಿಸಿದ್ದೆಲ್ಲವೂ ಹಾಗೆಯೇ ಇರುತ್ತದೆ.';
  }

  @override
  String get careAddToCalendar => 'ಕ್ಯಾಲೆಂಡರ್‌ಗೆ ಸೇರಿಸಿ';

  @override
  String get careYouAreBooked => 'ನಿಮ್ಮ ಬುಕಿಂಗ್ ಆಗಿದೆ';

  @override
  String get careBookedBody =>
      'ವಿವರಗಳನ್ನು ನಿಮ್ಮ ಇಮೇಲ್‌ಗೆ ಕಳುಹಿಸಿದ್ದೇವೆ. ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್ ಬಗ್ಗೆ ಏನೂ ನಿಮ್ಮ ಲಾಕ್ ಸ್ಕ್ರೀನ್‌ನಲ್ಲಿ ಕಾಣಿಸುವುದಿಲ್ಲ.';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · $minutes ನಿಮಿಷ';
  }

  @override
  String careSharingSummary(String items) {
    return 'ಹಂಚಿಕೆ: $items';
  }

  @override
  String get careStatusConfirmed => 'ಖಚಿತವಾಗಿದೆ';

  @override
  String get carePaymentHeldBody =>
      'ನಿಮ್ಮ ಸಮಯವನ್ನು ಕಾಯ್ದಿರಿಸಲಾಗಿದೆ. ಇದಕ್ಕೆ ಒಂದು ನಿಮಿಷದವರೆಗೆ ಬೇಕಾಗಬಹುದು; ಖಚಿತವಾದಾಗ ನಿಮಗೆ ತಿಳಿಸುತ್ತೇವೆ.';

  @override
  String get carePaymentReceived =>
      'ಪಾವತಿ ಸ್ವೀಕರಿಸಲಾಗಿದೆ. ನಿಮ್ಮ ಬುಕಿಂಗ್ ಆಗಿದೆ.';

  @override
  String get carePaymentStillConfirming =>
      'ಇನ್ನೂ ಖಚಿತವಾಗುತ್ತಿದೆ. ನಾವು ನಿಮಗೆ ತಿಳಿಸುತ್ತೇವೆ.';

  @override
  String careRangeMode(String range, String mode) {
    return '$range · $mode';
  }

  @override
  String careKindLanguages(String kind, String languages) {
    return '$kind · $languages';
  }

  @override
  String get careJoinAfterPayment => 'ಪಾವತಿ ಖಚಿತವಾದ ನಂತರ ಸೇರಲು ತೆರೆಯುತ್ತದೆ';

  @override
  String get careJoinConsultation => 'ಸಮಾಲೋಚನೆಗೆ ಸೇರಿ';

  @override
  String careJoinOpensAt(String time) {
    return '$time ಕ್ಕೆ ಸೇರಲು ತೆರೆಯುತ್ತದೆ';
  }

  @override
  String get careTestCameraMic => 'ಕ್ಯಾಮೆರಾ ಮತ್ತು ಮೈಕ್ರೊಫೋನ್ ಪರೀಕ್ಷಿಸಿ';

  @override
  String get careBeforeYouJoin => 'ಸೇರುವ ಮುನ್ನ';

  @override
  String get careNoteWhatToTalkAbout =>
      'ನೀವು ಏನು ಮಾತನಾಡಬೇಕೆಂದಿದ್ದೀರಿ ಎಂದು ಬರೆದಿಡಿ';

  @override
  String careYourNoteValue(String note) {
    return 'ನಿಮ್ಮ ಟಿಪ್ಪಣಿ: $note';
  }

  @override
  String get careHowToPrepare => 'ಹೇಗೆ ಸಿದ್ಧರಾಗಬೇಕು';

  @override
  String get careReschedule => 'ಸಮಯ ಬದಲಿಸಿ';

  @override
  String get careCancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get careCancelAppointment => 'ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್ ರದ್ದುಮಾಡಿ';

  @override
  String careFreeCancelUntil(String when) {
    return '$when ವರೆಗೆ ಉಚಿತವಾಗಿ ರದ್ದುಮಾಡಬಹುದು ಅಥವಾ ಸಮಯ ಬದಲಿಸಬಹುದು. ಅದರ ನಂತರ ಶುಲ್ಕ ಮರುಪಾವತಿಯಾಗುವುದಿಲ್ಲ.';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return 'ಇದು ಆರಂಭಕ್ಕೆ $window ಒಳಗಿದೆ, ಹಾಗಾಗಿ ರದ್ದುಮಾಡಿದರೆ ಶುಲ್ಕ ಮರುಪಾವತಿಯಾಗುವುದಿಲ್ಲ. ನೀವು ಇನ್ನೂ ಒಮ್ಮೆ ಸಮಯ ಬದಲಿಸಬಹುದು.';
  }

  @override
  String get careLockScreenNote =>
      'ಈ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್ ಬಗ್ಗೆ ಏನೂ ನಿಮ್ಮ ಲಾಕ್ ಸ್ಕ್ರೀನ್‌ನಲ್ಲಿ ಕಾಣಿಸುವುದಿಲ್ಲ. ಜ್ಞಾಪನೆಗಳು ಕೇವಲ “ನಿಮಗೆ ಒಂದು ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್ ಇದೆ” ಎಂದು ಹೇಳುತ್ತವೆ.';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · $minutes ನಿಮಿಷ';
  }

  @override
  String get careHowWasIt => 'ಹೇಗಿತ್ತು?';

  @override
  String get careThanksForFeedback => 'ನಿಮ್ಮ ಪ್ರತಿಕ್ರಿಯೆಗೆ ಧನ್ಯವಾದಗಳು';

  @override
  String get careBookFollowUp => 'ಫಾಲೋ-ಅಪ್ ಬುಕ್ ಮಾಡಿ';

  @override
  String get careWhatYouShared => 'ನೀವು ಹಂಚಿಕೊಂಡದ್ದು';

  @override
  String get careNothingIsShared => 'ಏನೂ ಹಂಚಿಕೊಂಡಿಲ್ಲ';

  @override
  String careStillShared(String items) {
    return 'ಇನ್ನೂ ಹಂಚಿಕೆಯಲ್ಲಿದೆ: $items';
  }

  @override
  String get careStop => 'ನಿಲ್ಲಿಸಿ';

  @override
  String careNoLongerSees(String name) {
    return 'ನೀವು ಹಂಚಿಕೊಂಡದ್ದನ್ನು $name ಅವರು ಇನ್ನು ನೋಡಲು ಆಗುವುದಿಲ್ಲ.';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return '$name ಅವರಿಂದ ನಿಮ್ಮ ಆರೈಕೆ ಯೋಜನೆ';
  }

  @override
  String get careCancelledTitle => 'ನಿಮ್ಮ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್ ರದ್ದಾಗಿದೆ';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$when, $name ಅವರೊಂದಿಗೆ. $amount ರ ನಿಮ್ಮ ಮರುಪಾವತಿ $period ಒಳಗೆ ನಿಮ್ಮ ಮೂಲ ಪಾವತಿ ವಿಧಾನಕ್ಕೆ ತಲುಪುತ್ತದೆ.';
  }

  @override
  String get careTipQuietPlace =>
      'ಶಾಂತ, ಖಾಸಗಿ ಜಾಗ ಹುಡುಕಿ, ಸಾಧ್ಯವಾದರೆ ಹೆಡ್‌ಫೋನ್ ಬಳಸಿ.';

  @override
  String get careTipWifi =>
      'ಸಾಧ್ಯವಾದರೆ Wi-Fi ನಲ್ಲಿ ಸೇರಿ. ದುರ್ಬಲ ಸಂಪರ್ಕದಲ್ಲಿ ಆಡಿಯೊ ಮಾತ್ರ ಚೆನ್ನಾಗಿ ಕೆಲಸ ಮಾಡುತ್ತದೆ.';

  @override
  String get careTipJotDown =>
      'ನೀವು ಹೆಚ್ಚು ಮಾತನಾಡಬೇಕೆಂದಿರುವ ಎರಡು ಮೂರು ವಿಷಯಗಳನ್ನು ಬರೆದಿಡಿ.';

  @override
  String get careTipMedicines =>
      'ಅಗತ್ಯವಿದ್ದರೆ, ನೀವು ತೆಗೆದುಕೊಳ್ಳುವ ಔಷಧಗಳ ಪಟ್ಟಿ ಇಟ್ಟುಕೊಳ್ಳಿ.';

  @override
  String careNothingPreparedOk(String name) {
    return 'ಏನೂ ಸಿದ್ಧಪಡಿಸದೆ ಬಂದರೂ ಪರವಾಗಿಲ್ಲ. $name ಅವರು ಮಾತುಕತೆಗೆ ಮಾರ್ಗದರ್ಶನ ಮಾಡುತ್ತಾರೆ.';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text. $action';
  }

  @override
  String careWhatCanSee(String name) {
    return '$name ಅವರು ಏನು ನೋಡಬಹುದು';
  }

  @override
  String careManageSharingBody(String name) {
    return 'ನೀವು ಯಾವುದಾದರೂ ಅಂಶವನ್ನು ಆಫ್ ಮಾಡಿದ ತಕ್ಷಣ $name ಅವರು ಪ್ರವೇಶ ಕಳೆದುಕೊಳ್ಳುತ್ತಾರೆ. ಅವರು ಬರೆಯುವ ಕ್ಲಿನಿಕಲ್ ಟಿಪ್ಪಣಿಗಳು ಅವರದು; ನೀವು ಹಂಚಿಕೊಳ್ಳುವುದು ನಿಮ್ಮದೇ.';
  }

  @override
  String get careDone => 'ಮುಗಿಯಿತು';

  @override
  String get careStopSharingEverything => 'ಎಲ್ಲಾ ಹಂಚಿಕೆ ನಿಲ್ಲಿಸಿ';

  @override
  String get careStarterSleep => 'ಇತ್ತೀಚೆಗೆ ನಿದ್ರೆ ಕಷ್ಟವಾಗಿದೆ';

  @override
  String get careStarterWorry => 'ಕೆಲಸದ ನಂತರ ಚಿಂತೆ';

  @override
  String get careStarterMedication => 'ಔಷಧದ ಬಗ್ಗೆ ಪ್ರಶ್ನೆಗಳು';

  @override
  String get careStarterScreening => 'ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶದ ಅರ್ಥ';

  @override
  String get careWhatToTalkAbout => 'ಯಾವುದರ ಬಗ್ಗೆ ಮಾತನಾಡಲು ಬಯಸುತ್ತೀರಿ?';

  @override
  String get careNotePrivate =>
      'ಈ ಟಿಪ್ಪಣಿ ನಿಮಗೆ ಮಾತ್ರ ಖಾಸಗಿ. ಬೇಕಿದ್ದರೆ ಸೆಷನ್‌ನಲ್ಲಿ ಇದನ್ನು ಪ್ರಸ್ತಾಪಿಸಿ.';

  @override
  String get careYourNote => 'ನಿಮ್ಮ ಟಿಪ್ಪಣಿ';

  @override
  String get careNoteFewWords => 'ಕೆಲವು ಪದಗಳು ಸಾಕು';

  @override
  String get careSaveNote => 'ಟಿಪ್ಪಣಿ ಉಳಿಸಿ';

  @override
  String get careNoteSaved => 'ಟಿಪ್ಪಣಿ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get careCancelThisTitle => 'ಈ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್ ರದ್ದುಮಾಡಬೇಕೇ?';

  @override
  String careCancelRefundBody(String amount) {
    return 'ನೀವು ಉಚಿತ ರದ್ದತಿ ಅವಧಿಯಲ್ಲಿದ್ದೀರಿ, ಹಾಗಾಗಿ $amount ನಿಮ್ಮ ಮೂಲ ಪಾವತಿ ವಿಧಾನಕ್ಕೆ ಮರುಪಾವತಿಯಾಗುತ್ತದೆ.';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return 'ಇದು ಆರಂಭಕ್ಕೆ $window ಗಿಂತ ಕಡಿಮೆ ಮುನ್ನ, ಹಾಗಾಗಿ ಶುಲ್ಕ ಮರುಪಾವತಿಯಾಗುವುದಿಲ್ಲ. ಒಮ್ಮೆ ಸಮಯ ಬದಲಿಸುವುದು ಇನ್ನೂ ಉಚಿತ.';
  }

  @override
  String get careKeepAppointment => 'ನನ್ನ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್ ಇರಲಿ';

  @override
  String get careRescheduleInstead => 'ಬದಲಿಗೆ ಸಮಯ ಬದಲಿಸಿ';

  @override
  String get careCancelFailed =>
      'ಇದನ್ನು ರದ್ದುಮಾಡಲು ಆಗಲಿಲ್ಲ. ಸ್ವಲ್ಪ ಹೊತ್ತಿನ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String careCancelDone(String name) {
    return 'ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್ ರದ್ದಾಗಿದೆ. $name ಅವರಿಗೆ ತಿಳಿಸಲಾಗಿದೆ.';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return 'ಪ್ರತಿ ಸಮಾಲೋಚನೆಗೆ $minutes ನಿಮಿಷ ಮುನ್ನ ಸೇರಲು ತೆರೆಯುತ್ತದೆ. ಪ್ರತಿ ತಜ್ಞರು ಏನು ನೋಡಬಹುದು ಎಂದು ನೀವೇ ನಿರ್ಧರಿಸುತ್ತೀರಿ.';
  }

  @override
  String get careCarePlan => 'ಆರೈಕೆ ಯೋಜನೆ';

  @override
  String get careAppointmentNotFoundBodyWeb =>
      'ಇದನ್ನು ಬದಲಿಸಿರಬಹುದು ಅಥವಾ ತೆಗೆದುಹಾಕಿರಬಹುದು. ನಿಮ್ಮ ಇತರ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ಗಳು ಕೆಳಗಿವೆ.';

  @override
  String get careBook => 'ಬುಕ್';

  @override
  String get careBackToProfile => 'ಪ್ರೊಫೈಲ್‌ಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get careBack => 'ಹಿಂದೆ';

  @override
  String get careYourBooking => 'ನಿಮ್ಮ ಬುಕಿಂಗ್';

  @override
  String get careSummaryWhen => 'ಯಾವಾಗ';

  @override
  String get careNotChosenYet => 'ಇನ್ನೂ ಆರಿಸಿಲ್ಲ';

  @override
  String get careSummaryConsultation => 'ಸಮಾಲೋಚನೆ';

  @override
  String get careSummarySharing => 'ಹಂಚಿಕೆ';

  @override
  String get careFindWebSubtitle =>
      'ಮನೋವೈದ್ಯರು, ಮನಶ್ಶಾಸ್ತ್ರಜ್ಞರು ಮತ್ತು ಕೌನ್ಸೆಲರ್‌ಗಳು, ಎಲ್ಲರೂ ಪರಿಶೀಲಿತರು. ಪ್ರತಿ ಪ್ರೊಫೈಲ್ ಆ ತಜ್ಞರು ಏನು ಮಾಡಬಲ್ಲರು ಮತ್ತು ಏನು ಮಾಡಲಾರರು ಎಂದು ತಿಳಿಸುತ್ತದೆ.';

  @override
  String careFiltersCount(int count) {
    return 'ಫಿಲ್ಟರ್‌ಗಳು · $count';
  }

  @override
  String carePreviewOf(String name) {
    return '$name ಅವರ ಪ್ರಿವ್ಯೂ';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · $minutes ನಿಮಿಷ';
  }

  @override
  String get careViewFullProfile => 'ಪೂರ್ಣ ಪ್ರೊಫೈಲ್ ನೋಡಿ';

  @override
  String get careNoPlanTitle => 'ಇನ್ನೂ ಆರೈಕೆ ಯೋಜನೆ ಇಲ್ಲ';

  @override
  String get careNoPlanBody =>
      'ಸಮಾಲೋಚನೆಯ ನಂತರ, ಮನೋವೈದ್ಯರು ಅಥವಾ ಮನಶ್ಶಾಸ್ತ್ರಜ್ಞರು ಇಲ್ಲಿ ನಿಮ್ಮೊಂದಿಗೆ ಯೋಜನೆ ಹಂಚಿಕೊಳ್ಳಬಹುದು.';

  @override
  String carePlanWebSubtitle(String name) {
    return '$name ಬರೆದದ್ದು. ಓದಲು ಮಾತ್ರ: Mettafy ಇದನ್ನು ಅನುಸರಿಸಲು ಸಹಾಯ ಮಾಡುತ್ತದೆ, ಎಂದಿಗೂ ಬದಲಿಸುವುದಿಲ್ಲ.';
  }

  @override
  String get careWrittenByClinician => 'ನಿಮ್ಮ ವೈದ್ಯಕೀಯ ತಜ್ಞರು ಬರೆದದ್ದು';

  @override
  String get careReadOnly => 'ಓದಲು ಮಾತ್ರ';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · $date ರಂದು ಅಪ್‌ಡೇಟ್';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return '$name ಮಾತ್ರ ಈ ಯೋಜನೆಯನ್ನು ಬದಲಿಸಬಹುದು. Mettafy ಮತ್ತು AI ಒಡನಾಡಿ ಇದರ ಬಗ್ಗೆ ನಿಮಗೆ ನೆನಪಿಸಬಹುದು, ಆದರೆ ಎಂದಿಗೂ ಬದಲಿಸುವುದಿಲ್ಲ.';
  }

  @override
  String get careThePlan => 'ಯೋಜನೆ';

  @override
  String careInAuthorsWords(String name) {
    return '$name ಅವರ ಮಾತುಗಳಲ್ಲಿ';
  }

  @override
  String get careGoalsFourWeeks => 'ಮುಂದಿನ ನಾಲ್ಕು ವಾರಗಳ ಗುರಿಗಳು';

  @override
  String get careFollowUpTasks => 'ಫಾಲೋ-ಅಪ್ ಕಾರ್ಯಗಳು';

  @override
  String careTasksDoneOf(int done, int total) {
    return 'ನಿಮ್ಮ $total ರಲ್ಲಿ $done ಮುಗಿದಿವೆ';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {
      'true': ', ಮುಗಿದಿದೆ',
      'other': '',
    });
    return '$title, ನಿಮಗಾಗಿ, $due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return 'ನೀವು · $due';
  }

  @override
  String careOpenTask(String title) {
    return '$title ತೆರೆಯಿರಿ';
  }

  @override
  String careTaskTheirsSemantics(String title, String name, String due) {
    return '$title, $name ಅವರಿಗಾಗಿ, $due';
  }

  @override
  String careTaskNameDue(String name, String due) {
    return '$name · $due';
  }

  @override
  String get careTickingNote =>
      'ಕಾರ್ಯವನ್ನು ಟಿಕ್ ಮಾಡಿದರೆ ನಿಮ್ಮ ಪ್ರಗತಿ ದಾಖಲಾಗುತ್ತದೆ. ಇದು ಯೋಜನೆಯನ್ನು ಬದಲಿಸುವುದಿಲ್ಲ.';

  @override
  String get careNextReview => 'ಮುಂದಿನ ವಿಮರ್ಶೆ';

  @override
  String careReviewNotBooked(String when) {
    return '$when · ಇನ್ನೂ ಬುಕ್ ಆಗಿಲ್ಲ';
  }

  @override
  String careBookedFor(String when) {
    return '$when ಕ್ಕೆ ಬುಕ್ ಆಗಿದೆ';
  }

  @override
  String get careFindATime => 'ಸಮಯ ಹುಡುಕಿ';

  @override
  String get careBetweenSessions => 'ಸೆಷನ್‌ಗಳ ನಡುವೆ';

  @override
  String get careHelpNow => 'ತಕ್ಷಣದ ಸಹಾಯ';

  @override
  String get careQuestionsAboutPlan =>
      'ಯೋಜನೆಯ ಬಗ್ಗೆ ಪ್ರಶ್ನೆಗಳಿವೆಯೇ? ಮುಂದಿನ ಸಮಾಲೋಚನೆಯಲ್ಲಿ ಕೇಳಿ.';

  @override
  String get careLeaveConsultationTitle => 'ಸಮಾಲೋಚನೆಯಿಂದ ಹೊರಡಬೇಕೇ?';

  @override
  String careLeaveConsultationBody(String time) {
    return '$time ವರೆಗೆ ನಿಮ್ಮ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ನಿಂದ ಮತ್ತೆ ಸೇರಬಹುದು.';
  }

  @override
  String get careStay => 'ಇಲ್ಲೇ ಇರಿ';

  @override
  String get careLeave => 'ಹೊರಡಿ';

  @override
  String get careYourCameraPreview => 'ನಿಮ್ಮ ಕ್ಯಾಮೆರಾ ಪ್ರಿವ್ಯೂ';

  @override
  String get careCameraNotAvailable => 'ಕ್ಯಾಮೆರಾ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get careStartingCamera => 'ನಿಮ್ಮ ಕ್ಯಾಮೆರಾ ಆರಂಭವಾಗುತ್ತಿದೆ…';

  @override
  String get careCameraIsOff => 'ಕ್ಯಾಮೆರಾ ಆಫ್ ಆಗಿದೆ';

  @override
  String get careCouldntConnect => 'ನಿಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸಲು ಆಗಲಿಲ್ಲ';

  @override
  String get careCameraNotWorkingTitle => 'ನಿಮ್ಮ ಕ್ಯಾಮೆರಾ ಕೆಲಸ ಮಾಡುತ್ತಿಲ್ಲ';

  @override
  String careCameraNotWorkingBody(String name) {
    return 'ಅದನ್ನು ಸರಿಪಡಿಸುವವರೆಗೆ ಆಡಿಯೊ ಮಾತ್ರದಲ್ಲಿ ಸೇರಬಹುದು. ನೀವು ಆಡಿಯೊದಲ್ಲಿ ಇದ್ದೀರಿ ಎಂದು $name ಅವರಿಗೆ ತಿಳಿಸಲಾಗುತ್ತದೆ.';
  }

  @override
  String get careCheckCameraMic => 'ನಿಮ್ಮ ಕ್ಯಾಮೆರಾ ಮತ್ತು ಮೈಕ್ರೊಫೋನ್ ಪರಿಶೀಲಿಸಿ';

  @override
  String get careReadyToJoin => 'ಸೇರಲು ಸಿದ್ಧರೇ?';

  @override
  String get careDeviceCheckNote =>
      'ಏನೂ ರೆಕಾರ್ಡ್ ಆಗುವುದಿಲ್ಲ ಅಥವಾ ಕಳುಹಿಸುವುದಿಲ್ಲ. ಇದು ನಿಮ್ಮ ಸಾಧನಗಳನ್ನು ಮಾತ್ರ ಪರಿಶೀಲಿಸುತ್ತದೆ.';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$when, $name ಅವರೊಂದಿಗೆ. ಸೆಷನ್‌ಗಳನ್ನು ಎಂದಿಗೂ ರೆಕಾರ್ಡ್ ಮಾಡುವುದಿಲ್ಲ.';
  }

  @override
  String get careMicPickingUp => 'ಮೈಕ್ರೊಫೋನ್ ಧ್ವನಿ ಗ್ರಹಿಸುತ್ತಿದೆ';

  @override
  String get careMicIsOff => 'ಮೈಕ್ರೊಫೋನ್ ಆಫ್ ಆಗಿದೆ';

  @override
  String get careMuteMic => 'ಮೈಕ್ರೊಫೋನ್ ಮ್ಯೂಟ್ ಮಾಡಿ';

  @override
  String get careUnmuteMic => 'ಮೈಕ್ರೊಫೋನ್ ಅನ್‌ಮ್ಯೂಟ್ ಮಾಡಿ';

  @override
  String get careTurnCameraOff => 'ಕ್ಯಾಮೆರಾ ಆಫ್ ಮಾಡಿ';

  @override
  String get careTurnCameraOn => 'ಕ್ಯಾಮೆರಾ ಆನ್ ಮಾಡಿ';

  @override
  String get careJoinWithAudio => 'ಆಡಿಯೊದಲ್ಲಿ ಸೇರಿ';

  @override
  String get careTestCameraAgain => 'ಕ್ಯಾಮೆರಾ ಮತ್ತೆ ಪರೀಕ್ಷಿಸಿ';

  @override
  String get careEverythingWorks => 'ಎಲ್ಲವೂ ಕೆಲಸ ಮಾಡುತ್ತಿದೆ';

  @override
  String get careMyCameraNotWorking => 'ನನ್ನ ಕ್ಯಾಮೆರಾ ಕೆಲಸ ಮಾಡುತ್ತಿಲ್ಲ';

  @override
  String get careClose => 'ಮುಚ್ಚಿ';

  @override
  String get careDeviceCheck => 'ಸಾಧನ ಪರಿಶೀಲನೆ';

  @override
  String get careVideoConsultation => 'ವೀಡಿಯೊ ಸಮಾಲೋಚನೆ';

  @override
  String get careNetGood => 'ಉತ್ತಮ ಸಂಪರ್ಕ';

  @override
  String get careNetWeak => 'ದುರ್ಬಲ ಸಂಪರ್ಕ';

  @override
  String get careNetReconnecting => 'ಮತ್ತೆ ಸಂಪರ್ಕಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String carePrivateSessionElapsed(String clock) {
    return 'ಖಾಸಗಿ ಸೆಷನ್, $clock ಕಳೆದಿದೆ';
  }

  @override
  String get carePrivateSession => 'ಖಾಸಗಿ ಸೆಷನ್';

  @override
  String carePrivateClock(String clock) {
    return 'ಖಾಸಗಿ · $clock';
  }

  @override
  String get carePrivate => 'ಖಾಸಗಿ';

  @override
  String careNetSemantics(String status) {
    return '$status. ಸಂಪರ್ಕದ ವಿವರಗಳು';
  }

  @override
  String careVideoOf(String name) {
    return '$name ಅವರ ವೀಡಿಯೊ';
  }

  @override
  String carePeerLeft(String name) {
    return '$name ಅವರು ಕರೆಯಿಂದ ಹೊರಟಿದ್ದಾರೆ';
  }

  @override
  String carePeerTold(String name) {
    return 'ನೀವು ಇಲ್ಲಿದ್ದೀರಿ ಎಂದು $name ಅವರಿಗೆ ತಿಳಿಸಲಾಗಿದೆ';
  }

  @override
  String get careConnecting => 'ಸಂಪರ್ಕಿಸಲಾಗುತ್ತಿದೆ…';

  @override
  String carePeerMutedCamOff(String name) {
    return '$name ಮ್ಯೂಟ್‌ನಲ್ಲಿದ್ದಾರೆ · ಕ್ಯಾಮೆರಾ ಆಫ್';
  }

  @override
  String get careCameraOff => 'ಕ್ಯಾಮೆರಾ ಆಫ್';

  @override
  String careStayHereRejoin(String name, String time) {
    return 'ಇಲ್ಲೇ ಇರಿ: $name ಅವರು $time ವರೆಗೆ ಮತ್ತೆ ಸೇರಬಹುದು.';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return 'ನೀವು ವೇಟಿಂಗ್ ರೂಮ್‌ನಲ್ಲಿದ್ದೀರಿ. $name ಅವರು $time ಕ್ಕೆ ನಿಮ್ಮನ್ನು ಒಳಗೆ ಬಿಡುತ್ತಾರೆ.';
  }

  @override
  String get careYourCameraIsOff => 'ನಿಮ್ಮ ಕ್ಯಾಮೆರಾ ಆಫ್ ಆಗಿದೆ';

  @override
  String get careYou => 'ನೀವು';

  @override
  String get careYouAreMuted => 'ನೀವು ಮ್ಯೂಟ್‌ನಲ್ಲಿದ್ದೀರಿ';

  @override
  String get careCloseChat => 'ಚಾಟ್ ಮುಚ್ಚಿ';

  @override
  String get careOpenChat => 'ಚಾಟ್ ತೆರೆಯಿರಿ';

  @override
  String get careLeaveConsultation => 'ಸಮಾಲೋಚನೆಯಿಂದ ಹೊರಡಿ';

  @override
  String get careLeaveWaitingRoom => 'ವೇಟಿಂಗ್ ರೂಮ್‌ನಿಂದ ಹೊರಡಿ';

  @override
  String get careSlowConnectionTitle => 'ಸಂಪರ್ಕ ನಿಧಾನವಾಗಿದೆ';

  @override
  String get careSlowConnectionBody =>
      'ವೀಡಿಯೊ ನಿಲ್ಲಬಹುದು. ದುರ್ಬಲ ಸಂಪರ್ಕದಲ್ಲಿ ಆಡಿಯೊ ಮಾತ್ರ ಚೆನ್ನಾಗಿ ಕೆಲಸ ಮಾಡುತ್ತದೆ.';

  @override
  String get careAudioOnly => 'ಆಡಿಯೊ ಮಾತ್ರ';

  @override
  String get careOnAudio => 'ಆಡಿಯೊದಲ್ಲಿ';

  @override
  String get careConnectionProblem => 'ಸಂಪರ್ಕ ಸಮಸ್ಯೆ';

  @override
  String careChatNotReady(String name) {
    return '$name ಅವರು ಸೇರಿದ ಸ್ವಲ್ಪ ಹೊತ್ತಿನ ನಂತರ ಚಾಟ್ ಸಂಪರ್ಕವಾಗುತ್ತದೆ. ಸ್ವಲ್ಪ ಹೊತ್ತಿನಲ್ಲಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';
  }

  @override
  String get careConnection => 'ಸಂಪರ್ಕ';

  @override
  String get careNetGoodBody =>
      'ನಿಮ್ಮ ಸಂಪರ್ಕ ಉತ್ತಮವಾಗಿದೆ. ವೀಡಿಯೊ ಮತ್ತು ಆಡಿಯೊ ಸ್ಪಷ್ಟವಾಗಿರಬೇಕು.';

  @override
  String get careNetWeakBody =>
      'ನಿಮ್ಮ ಸಂಪರ್ಕ ನಿಧಾನವಾಗಿದೆ. ವೀಡಿಯೊ ನಿಲ್ಲಬಹುದು; ಆಡಿಯೊ ಮಾತ್ರಕ್ಕೆ ಬದಲಿಸಿದರೆ ಸಾಮಾನ್ಯವಾಗಿ ಸಹಾಯವಾಗುತ್ತದೆ.';

  @override
  String get careNetReconnectingBody =>
      'ಒಂದು ಕ್ಷಣ ಸಂಪರ್ಕ ಕಡಿತಗೊಂಡಿತು, ಮತ್ತೆ ಸಂಪರ್ಕಿಸುತ್ತಿದ್ದೇವೆ.';

  @override
  String get careSwitchToAudio => 'ಆಡಿಯೊ ಮಾತ್ರಕ್ಕೆ ಬದಲಿಸಿ';

  @override
  String get careTurnVideoOn => 'ವೀಡಿಯೊ ಮತ್ತೆ ಆನ್ ಮಾಡಿ';

  @override
  String get careReconnectingEllipsis => 'ಮತ್ತೆ ಸಂಪರ್ಕಿಸಲಾಗುತ್ತಿದೆ…';

  @override
  String get careReconnectingBody =>
      'ನೀವು ಇನ್ನೂ ಸೆಷನ್‌ನಲ್ಲಿದ್ದೀರಿ. ಇದಕ್ಕೆ ಸಾಮಾನ್ಯವಾಗಿ ಕೆಲವು ಸೆಕೆಂಡು ಬೇಕು; ನೀವು ಕಳೆದುಕೊಳ್ಳುವ ಸಮಯವನ್ನು ಲೆಕ್ಕಕ್ಕೆ ತೆಗೆದುಕೊಳ್ಳುವುದಿಲ್ಲ.';

  @override
  String get careLeaveInstead => 'ಬದಲಿಗೆ ಹೊರಡಿ';

  @override
  String careFeedbackTitle(String name) {
    return '$name ಅವರೊಂದಿಗಿನ ನಿಮ್ಮ ಸೆಷನ್ ಹೇಗಿತ್ತು?';
  }

  @override
  String careFeedbackIntro(String name) {
    return 'ನಿಮ್ಮ ಉತ್ತರ Mettafy ಗೆ ಹೋಗುತ್ತದೆ, ನಿಮ್ಮ ಹೆಸರಿನೊಂದಿಗೆ $name ಅವರಿಗೆ ಅಲ್ಲ.';
  }

  @override
  String get careFeedbackRatingGroup => 'ಸೆಷನ್ ಹೇಗಿತ್ತು';

  @override
  String get careFeedbackCommentLabel => 'ನಮಗೆ ತಿಳಿಸಬೇಕಾದದ್ದು ಏನಾದರೂ ಇದೆಯೇ?';

  @override
  String get careOptional => 'ಐಚ್ಛಿಕ';

  @override
  String careFollowUpSuggested(String name) {
    return '$name ಅವರು ಎರಡು ವಾರಗಳಲ್ಲಿ ಫಾಲೋ-ಅಪ್ ಸೂಚಿಸಿದ್ದಾರೆ';
  }

  @override
  String get careCarePlanUnderAppointments =>
      'ನಿಮ್ಮ ಆರೈಕೆ ಯೋಜನೆ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ಗಳ ಅಡಿಯಲ್ಲಿದೆ';

  @override
  String get careConcernSemantics =>
      'ಏನೋ ಸರಿಯಿಲ್ಲವೆನಿಸಿತು. ನನ್ನನ್ನು ಸಂಪರ್ಕಿಸಲು ಆರೈಕೆ ತಂಡವನ್ನು ಕೇಳಿ';

  @override
  String get careConcernTitle => 'ಏನೋ ಸರಿಯಿಲ್ಲವೆನಿಸಿತು';

  @override
  String careConcernBody(String name) {
    return 'Mettafy ಆರೈಕೆ ತಂಡ ನಿಮ್ಮನ್ನು ಖಾಸಗಿಯಾಗಿ ಸಂಪರ್ಕಿಸುತ್ತದೆ. ಇದನ್ನು ಯಾರು ತಿಳಿಸಿದರು ಎಂದು $name ಅವರಿಗೆ ಹೇಳುವುದಿಲ್ಲ.';
  }

  @override
  String get careSendFeedback => 'ಪ್ರತಿಕ್ರಿಯೆ ಕಳುಹಿಸಿ';

  @override
  String get careThankYou => 'ಧನ್ಯವಾದಗಳು';

  @override
  String get careFeedbackThanksConcern =>
      'ನಿಮ್ಮ ಪ್ರತಿಕ್ರಿಯೆ ನಮಗೆ ತಲುಪಿದೆ. ಆರೈಕೆ ತಂಡದ ಯಾರಾದರೂ ಒಂದು ಕೆಲಸದ ದಿನದೊಳಗೆ ನಿಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸುತ್ತಾರೆ.';

  @override
  String get careFeedbackThanks =>
      'ನಿಮ್ಮ ಪ್ರತಿಕ್ರಿಯೆ Mettafy ನಲ್ಲಿನ ಆರೈಕೆಯನ್ನು ಸುರಕ್ಷಿತ ಮತ್ತು ಉಪಯುಕ್ತವಾಗಿಡಲು ಸಹಾಯ ಮಾಡುತ್ತದೆ.';

  @override
  String get careViewCarePlan => 'ಆರೈಕೆ ಯೋಜನೆ ನೋಡಿ';

  @override
  String get careSkip => 'ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get careSkipFeedback => 'ಪ್ರತಿಕ್ರಿಯೆ ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get commonLoading => 'ಲೋಡ್ ಆಗುತ್ತಿದೆ';

  @override
  String get commonLoadFailedTitle => 'ಇದನ್ನು ಲೋಡ್ ಮಾಡಲು ಆಗಲಿಲ್ಲ';

  @override
  String get commonLoadFailedBody => 'ನಿಮ್ಮ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get commonRetry => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get commonClose => 'ಮುಚ್ಚಿ';

  @override
  String get commonCancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get commonConfirm => 'ಖಚಿತಪಡಿಸಿ';

  @override
  String get commonCompanionTyping => 'ಒಡನಾಡಿ ಟೈಪ್ ಮಾಡುತ್ತಿದೆ';

  @override
  String get commonScreenBeingBuilt => 'ಈ ಸ್ಕ್ರೀನ್ ಇನ್ನೂ ತಯಾರಾಗುತ್ತಿದೆ.';

  @override
  String commonNumberCopied(String number) {
    return '$number ಕಾಪಿ ಆಗಿದೆ. ನಿಮ್ಮ ಫೋನ್‌ನಿಂದ ಕರೆ ಮಾಡಿ.';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return '$name · $number ಕಾಪಿ ಆಗಿದೆ. ನಿಮ್ಮ ಫೋನ್‌ನಿಂದ ಕರೆ ಮಾಡಿ.';
  }

  @override
  String get commonMoodPrompt => 'ಈಗ ನೀವು ಹೇಗಿದ್ದೀರಿ?';

  @override
  String get commonGetHelpNow => 'ಈಗಲೇ ಸಹಾಯ ಪಡೆಯಿರಿ';

  @override
  String get shellNotFoundGoStart => 'ಆರಂಭಕ್ಕೆ ಹೋಗಿ';

  @override
  String get shellNotFoundBackWorkspace => 'ನಿಮ್ಮ ವರ್ಕ್‌ಸ್ಪೇಸ್‌ಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get shellNotFoundBackAdmin => 'ಅಡ್ಮಿನ್ ಅವಲೋಕನಕ್ಕೆ ಹಿಂತಿರುಗಿ';

  @override
  String get shellNotFoundBackHome => 'ಹೋಮ್‌ಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get shellNotFoundTitle => 'ಆ ಪುಟ ಸಿಗಲಿಲ್ಲ';

  @override
  String get shellNotFoundBody =>
      'ಲಿಂಕ್ ಹಳೆಯದಾಗಿರಬಹುದು ಅಥವಾ ತಪ್ಪಾಗಿ ಟೈಪ್ ಆಗಿರಬಹುದು. ನೀವು ಉಳಿಸಿದ ಯಾವುದಕ್ಕೂ ತೊಂದರೆಯಾಗಿಲ್ಲ.';

  @override
  String get shellOpenCompanion => 'AI ಒಡನಾಡಿಯನ್ನು ತೆರೆಯಿರಿ';

  @override
  String get commonCategoryYoga => 'ಯೋಗ';

  @override
  String get commonCategoryYogaLong => 'ಯೋಗ ಮತ್ತು ಸೌಮ್ಯ ಚಲನೆ';

  @override
  String get commonCategoryMeditation => 'ಧ್ಯಾನ';

  @override
  String get commonCategoryBreathing => 'ಉಸಿರಾಟ';

  @override
  String get commonCategorySleep => 'ನಿದ್ರೆ';

  @override
  String get commonCategorySleepLong => 'ನಿದ್ರೆಗೆ ಬೆಂಬಲ';

  @override
  String get commonCategoryStress => 'ಒತ್ತಡ';

  @override
  String get commonCategoryStressLong => 'ಒತ್ತಡ ನಿಯಂತ್ರಣ';

  @override
  String get commonCategoryActivation => 'ಚಟುವಟಿಕೆ';

  @override
  String get commonCategoryActivationLong => 'ವರ್ತನಾತ್ಮಕ ಸಕ್ರಿಯತೆ';

  @override
  String get commonCategoryReflection => 'ಆತ್ಮಾವಲೋಕನ';

  @override
  String get commonCategoryReflectionLong => 'ಆತ್ಮಾವಲೋಕನ ಮತ್ತು ಜರ್ನಲಿಂಗ್';

  @override
  String get commonCategoryLearning => 'ಕಲಿಕೆ';

  @override
  String get commonCategoryLearningLong => 'ಜೀವನಶೈಲಿ ಶಿಕ್ಷಣ';

  @override
  String get commonSlotMorning => 'ಬೆಳಿಗ್ಗೆ';

  @override
  String get commonSlotMidday => 'ಮಧ್ಯಾಹ್ನ';

  @override
  String get commonSlotAfternoon => 'ಮಧ್ಯಾಹ್ನದ ನಂತರ';

  @override
  String get commonSlotEvening => 'ಸಂಜೆ';

  @override
  String get commonSlotBeforeSleep => 'ಮಲಗುವ ಮುನ್ನ';

  @override
  String get commonFormatVideo => 'ವೀಡಿಯೊ';

  @override
  String get commonFormatAudioTranscript => 'ಟ್ರಾನ್ಸ್‌ಕ್ರಿಪ್ಟ್ ಸಹಿತ ಆಡಿಯೊ';

  @override
  String get commonFormatGuided => 'ಮಾರ್ಗದರ್ಶಿತ';

  @override
  String commonActivityMeta(int minutes, String format) {
    return '$minutes ನಿಮಿಷ · $format';
  }

  @override
  String get commonProPsychiatrist => 'ಮನೋವೈದ್ಯರು';

  @override
  String get commonProPsychiatristScope =>
      'ಮೌಲ್ಯಮಾಪನ, ರೋಗನಿರ್ಣಯ ಮತ್ತು ಔಷಧ ಸೂಚಿಸಬಲ್ಲರು.';

  @override
  String get commonProClinicalPsychologist => 'ಕ್ಲಿನಿಕಲ್ ಮನಶ್ಶಾಸ್ತ್ರಜ್ಞರು';

  @override
  String get commonProClinicalPsychologistScope =>
      'ಮೌಲ್ಯಮಾಪನ ಮಾಡಿ ಮಾನಸಿಕ ಚಿಕಿತ್ಸೆ ನೀಡಬಲ್ಲರು.';

  @override
  String get commonProCounsellingPsychologist => 'ಕೌನ್ಸೆಲಿಂಗ್ ಮನಶ್ಶಾಸ್ತ್ರಜ್ಞರು';

  @override
  String get commonProCounsellingPsychologistScope =>
      'ಮಾತಿನ ಚಿಕಿತ್ಸೆ ಮತ್ತು ವ್ಯವಸ್ಥಿತ ಬೆಂಬಲ.';

  @override
  String get commonProCounsellor => 'ಕೌನ್ಸೆಲರ್';

  @override
  String get commonProCounsellorScope => 'ದಿನನಿತ್ಯದ ಕಷ್ಟಗಳಿಗೆ ಮಾತಿನ ಬೆಂಬಲ.';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => 'ವೀಡಿಯೊ';

  @override
  String get commonModeAudio => 'ಆಡಿಯೊ';

  @override
  String get commonModeInPerson => 'ಖುದ್ದಾಗಿ';

  @override
  String get commonModeChat => 'ಚಾಟ್';

  @override
  String get commonMoodRough => 'ತುಂಬಾ ಕಷ್ಟ';

  @override
  String get commonMoodLow => 'ಬೇಸರ';

  @override
  String get commonMoodOkay => 'ಪರವಾಗಿಲ್ಲ';

  @override
  String get commonMoodGood => 'ಚೆನ್ನಾಗಿದೆ';

  @override
  String get commonMoodGreat => 'ತುಂಬಾ ಚೆನ್ನಾಗಿದೆ';

  @override
  String get commonBandTypical => 'ಸಾಮಾನ್ಯ ಮಟ್ಟ';

  @override
  String get commonBandMild => 'ಕೆಲವು ಲಕ್ಷಣಗಳು';

  @override
  String get commonBandElevated => 'ಹತ್ತಿರದಿಂದ ನೋಡುವುದು ಒಳ್ಳೆಯದು';

  @override
  String get shellNavHome => 'ಹೋಮ್';

  @override
  String get shellNavExplore => 'ಅನ್ವೇಷಿಸಿ';

  @override
  String get shellNavAssess => 'ಮೌಲ್ಯಮಾಪನ';

  @override
  String get shellNavInsights => 'ಒಳನೋಟಗಳು';

  @override
  String get shellNavProfile => 'ಪ್ರೊಫೈಲ್';

  @override
  String get shellNavMyWellness => 'ನನ್ನ ಯೋಗಕ್ಷೇಮ';

  @override
  String get shellNavAssessments => 'ಮೌಲ್ಯಮಾಪನಗಳು';

  @override
  String get shellNavAiCompanion => 'AI ಒಡನಾಡಿ';

  @override
  String get shellNavDailyRoutine => 'ದೈನಂದಿನ ದಿನಚರಿ';

  @override
  String get shellNavYogaMeditation => 'ಯೋಗ ಮತ್ತು ಧ್ಯಾನ';

  @override
  String get shellNavBreathing => 'ಉಸಿರಾಟ';

  @override
  String get shellNavSleepStress => 'ನಿದ್ರೆ ಮತ್ತು ಒತ್ತಡ';

  @override
  String get shellNavProgressInsights => 'ಪ್ರಗತಿ ಮತ್ತು ಒಳನೋಟಗಳು';

  @override
  String get shellNavFindProfessional => 'ತಜ್ಞರನ್ನು ಹುಡುಕಿ';

  @override
  String get shellNavAppointments => 'ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ಗಳು';

  @override
  String get shellNavResources => 'ಸಂಪನ್ಮೂಲಗಳು';

  @override
  String get shellNavSettings => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get shellNavOverview => 'ಅವಲೋಕನ';

  @override
  String get shellNavMyClients => 'ನನ್ನ ಕ್ಲೈಂಟ್‌ಗಳು';

  @override
  String get shellNavClientInsights => 'ಕ್ಲೈಂಟ್ ಒಳನೋಟಗಳು';

  @override
  String get shellNavClinicalNotes => 'ಕ್ಲಿನಿಕಲ್ ಟಿಪ್ಪಣಿಗಳು';

  @override
  String get shellNavCarePlans => 'ಆರೈಕೆ ಯೋಜನೆಗಳು';

  @override
  String get shellNavMessages => 'ಸಂದೇಶಗಳು';

  @override
  String get shellNavAvailability => 'ಲಭ್ಯತೆ';

  @override
  String get shellNavReports => 'ವರದಿಗಳು';

  @override
  String get shellNavUsers => 'ಬಳಕೆದಾರರು';

  @override
  String get shellNavProfessionals => 'ತಜ್ಞರು';

  @override
  String get shellNavClinicalContent => 'ಕ್ಲಿನಿಕಲ್ ವಿಷಯ';

  @override
  String get shellNavAssessmentInstruments => 'ಮೌಲ್ಯಮಾಪನ ಸಾಧನಗಳು';

  @override
  String get shellNavWellnessLibrary => 'ಯೋಗಕ್ಷೇಮ ಲೈಬ್ರರಿ';

  @override
  String get shellNavAiGovernance => 'AI ಆಡಳಿತ';

  @override
  String get shellNavSafetyEvents => 'ಸುರಕ್ಷತಾ ಘಟನೆಗಳು';

  @override
  String get shellNavSubscriptions => 'ಚಂದಾದಾರಿಕೆಗಳು';

  @override
  String get shellNavPayments => 'ಪಾವತಿಗಳು';

  @override
  String get shellNavAnalytics => 'ವಿಶ್ಲೇಷಣೆ';

  @override
  String get shellNavAuditLogs => 'ಆಡಿಟ್ ಲಾಗ್‌ಗಳು';

  @override
  String get shellNavPrimary => 'ಮುಖ್ಯ ನ್ಯಾವಿಗೇಶನ್';

  @override
  String get shellNavMain => 'ಮುಖ್ಯ';

  @override
  String get shellSearchHint => 'ಸೆಷನ್‌ಗಳು, ಫಲಿತಾಂಶಗಳು, ಜನರನ್ನು ಹುಡುಕಿ';

  @override
  String get shellSearchHintAdmin => 'ಜನರು, ವಿಷಯ, ಘಟನೆಗಳನ್ನು ಹುಡುಕಿ';

  @override
  String get shellSearchHintPro =>
      'ಕ್ಲೈಂಟ್‌ಗಳು, ಟಿಪ್ಪಣಿಗಳು, ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ಗಳನ್ನು ಹುಡುಕಿ';

  @override
  String get shellSwitchTheme => 'ಥೀಮ್ ಬದಲಿಸಿ';

  @override
  String get shellNotifications => 'ಅಧಿಸೂಚನೆಗಳು';

  @override
  String get shellYourProfile => 'ನಿಮ್ಮ ಪ್ರೊಫೈಲ್';

  @override
  String get shellUrgentHelp => 'ತುರ್ತು ಸಹಾಯ';

  @override
  String get shellRoleAdmin => 'ಅಡ್ಮಿನ್';

  @override
  String get shellRoleProfessional => 'ತಜ್ಞ';

  @override
  String get commonSignOut => 'ಸೈನ್ ಔಟ್';

  @override
  String get apiOffline =>
      'ನೀವು ಆಫ್‌ಲೈನ್ ಇದ್ದೀರಿ ಅಥವಾ ಸರ್ವರ್ ತಲುಪಲು ಆಗುತ್ತಿಲ್ಲ.';

  @override
  String get apiTimeout =>
      'ಇದು ಎಂದಿಗಿಂತ ಹೆಚ್ಚು ಸಮಯ ತೆಗೆದುಕೊಳ್ಳುತ್ತಿದೆ. ಸ್ವಲ್ಪ ಹೊತ್ತಿನ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get apiForbidden => 'ಇದಕ್ಕೆ ನಿಮಗೆ ಪ್ರವೇಶವಿಲ್ಲ.';

  @override
  String get apiNotFound => 'ಅದು ಸಿಗಲಿಲ್ಲ.';

  @override
  String get apiServerError =>
      'ನಮ್ಮ ಕಡೆಯಿಂದ ಏನೋ ತಪ್ಪಾಗಿದೆ. ಸ್ವಲ್ಪ ಹೊತ್ತಿನ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get apiGenericError => 'ಏನೋ ತಪ್ಪಾಗಿದೆ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get flagCompanionPausedTitle => 'AI ಒಡನಾಡಿ ತಾತ್ಕಾಲಿಕವಾಗಿ ನಿಂತಿದೆ';

  @override
  String get flagCompanionPausedBody =>
      'ಸ್ವಲ್ಪ ಸಮಯಕ್ಕೆ ಒಡನಾಡಿಯನ್ನು ನಿಲ್ಲಿಸಿದ್ದೇವೆ. ನಿಮ್ಮ ಸಂಭಾಷಣೆಗಳು ಸುರಕ್ಷಿತವಾಗಿವೆ. ಉಸಿರಾಟ, ಅಭ್ಯಾಸಗಳು ಮತ್ತು ಚೆಕ್-ಇನ್‌ಗಳು ಎಲ್ಲವೂ ಎಂದಿನಂತೆ ಕೆಲಸ ಮಾಡುತ್ತವೆ.';

  @override
  String get flagCapturePausedTitle =>
      'ವೀಡಿಯೊ ಚೆಕ್-ಇನ್‌ಗಳು ತಾತ್ಕಾಲಿಕವಾಗಿ ನಿಂತಿವೆ';

  @override
  String get flagCapturePausedBody =>
      'ಸ್ವಲ್ಪ ಸಮಯಕ್ಕೆ ವೀಡಿಯೊ ಚೆಕ್-ಇನ್‌ಗಳನ್ನು ನಿಲ್ಲಿಸಿದ್ದೇವೆ. ಇವತ್ತು ಬರಹದ ಚೆಕ್-ಇನ್ ಕೂಡ ಅಷ್ಟೇ ಚೆನ್ನಾಗಿ ಕೆಲಸ ಮಾಡುತ್ತದೆ.';

  @override
  String get flagVideoCallsPausedTitle =>
      'ವೀಡಿಯೊ ಸಮಾಲೋಚನೆಗಳು ತಾತ್ಕಾಲಿಕವಾಗಿ ನಿಂತಿವೆ';

  @override
  String get flagVideoCallsPausedBody =>
      'ಸ್ವಲ್ಪ ಸಮಯಕ್ಕೆ ವೀಡಿಯೊ ಸಮಾಲೋಚನೆಗಳನ್ನು ನಿಲ್ಲಿಸಿದ್ದೇವೆ. ನಿಮ್ಮ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ಗೆ ತೊಂದರೆಯಿಲ್ಲ: ಹೇಗೆ ಭೇಟಿಯಾಗುವುದು ಎಂದು ನಿಮ್ಮ ತಜ್ಞರು ನಿಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸುತ್ತಾರೆ.';

  @override
  String get flagBookingPausedTitle => 'ಹೊಸ ಬುಕಿಂಗ್‌ಗಳು ತಾತ್ಕಾಲಿಕವಾಗಿ ನಿಂತಿವೆ';

  @override
  String get flagBookingPausedBody =>
      'ಸ್ವಲ್ಪ ಸಮಯಕ್ಕೆ ಹೊಸ ಬುಕಿಂಗ್‌ಗಳನ್ನು ನಿಲ್ಲಿಸಿದ್ದೇವೆ. ಈಗಿರುವ ನಿಮ್ಮ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ಗಳು ಬದಲಾಗಿಲ್ಲ.';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\nನಿಮಗೆ ಈಗಲೇ ಸಹಾಯ ಬೇಕಿದ್ದರೆ, ಬೆಂಬಲ ಯಾವಾಗಲೂ ಲಭ್ಯವಿದೆ.';
  }

  @override
  String callChatWith(String name) {
    return '$name ಅವರೊಂದಿಗೆ ಚಾಟ್';
  }

  @override
  String get callChat => 'ಚಾಟ್';

  @override
  String get callCloseChat => 'ಚಾಟ್ ಮುಚ್ಚಿ';

  @override
  String callChatPrivacy(String name) {
    return 'ಈ ಸಂದೇಶಗಳನ್ನು ನೀವು ಮತ್ತು $name ಮಾತ್ರ ನೋಡಬಹುದು. ಇವು ಉಳಿಸಲ್ಪಡುವುದಿಲ್ಲ.';
  }

  @override
  String get callChatEmpty =>
      'ಹೇಳುವುದಕ್ಕಿಂತ ಬರೆಯುವುದು ಸುಲಭವೆನಿಸಿದರೆ ಇಲ್ಲಿ ಟೈಪ್ ಮಾಡಿ.';

  @override
  String get callWriteMessage => 'ಸಂದೇಶ ಬರೆಯಿರಿ';

  @override
  String get callSendMessage => 'ಸಂದೇಶ ಕಳುಹಿಸಿ';

  @override
  String get callMicUnavailable =>
      'ನಿಮ್ಮ ಮೈಕ್ರೊಫೋನ್ ತಲುಪಲು ಆಗುತ್ತಿಲ್ಲ. ಬ್ರೌಸರ್ ಅಥವಾ ಆ್ಯಪ್‌ಗೆ ಅದನ್ನು ಬಳಸಲು ಅನುಮತಿ ಇದೆಯೇ ನೋಡಿ, ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get callStartFailed =>
      'ಈ ಸಾಧನದಲ್ಲಿ ಕರೆ ಆರಂಭಿಸಲು ಆಗಲಿಲ್ಲ. ದಯವಿಟ್ಟು ಮತ್ತೆ ಸೇರಲು ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get callConnectionLost =>
      'ಸಂಪರ್ಕ ಕಡಿತಗೊಂಡಿತು. ಹೊರಬಂದು ಮತ್ತೆ ಸೇರಿ, ಅಥವಾ ನಿಮ್ಮ ಇಂಟರ್ನೆಟ್ ಪರಿಶೀಲಿಸಿ.';

  @override
  String get commonShowPassword => 'ಪಾಸ್‌ವರ್ಡ್ ತೋರಿಸಿ';

  @override
  String get commonHidePassword => 'ಪಾಸ್‌ವರ್ಡ್ ಮರೆಮಾಡಿ';

  @override
  String get commonSearch => 'ಹುಡುಕಿ';

  @override
  String get commonBack => 'ಹಿಂದೆ';

  @override
  String get commonBreadcrumb => 'ಬ್ರೆಡ್‌ಕ್ರಂಬ್';

  @override
  String commonRemoveItem(String item) {
    return '$item ತೆಗೆದುಹಾಕಿ';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$duration ರಲ್ಲಿ $position';
  }

  @override
  String get commonAiCompanion => 'AI ಒಡನಾಡಿ';

  @override
  String commonStepOf(int current, int total) {
    return '$total ರಲ್ಲಿ ಹಂತ $current';
  }

  @override
  String get compSourceReviewed =>
      'Mettafy ಗಾಗಿ ಬರೆದ ಸಾಮಾನ್ಯ ಯೋಗಕ್ಷೇಮ ಮಾಹಿತಿ · ವೈದ್ಯಕೀಯ ಸಲಹೆಯಲ್ಲ';

  @override
  String get compSourceFallback => 'ಮೂಲ';

  @override
  String get compTopicDifficultDay => 'ಕಷ್ಟದ ದಿನ';

  @override
  String get compTopicDifficultDayOpener =>
      'ಇವತ್ತು ಕೆಲಸದಲ್ಲಿ ತುಂಬಾ ಕಷ್ಟದ ದಿನ ಆಯ್ತು.';

  @override
  String get compTopicSleep => 'ನಿದ್ರೆಯ ತೊಂದರೆ';

  @override
  String get compTopicSleepOpener => 'ನನಗೆ ಸರಿಯಾಗಿ ನಿದ್ರೆ ಬರುತ್ತಿಲ್ಲ.';

  @override
  String get compTopicWorry => 'ಬಿಡದೆ ಕಾಡುವ ಚಿಂತೆ';

  @override
  String get compTopicWorryOpener => 'ಒಂದು ಚಿಂತೆ ನನ್ನನ್ನು ಬಿಡದೆ ಕಾಡುತ್ತಿದೆ.';

  @override
  String get compTopicLow => 'ಮನಸ್ಸು ಬೇಸರವಾಗಿದೆ';

  @override
  String get compTopicLowOpener => 'ನನಗೆ ಮನಸ್ಸು ಬೇಸರವಾಗಿದೆ.';

  @override
  String get compTopicGood => 'ಏನೋ ಒಳ್ಳೆಯದು ಆಯಿತು';

  @override
  String get compTopicGoodOpener => 'ಇವತ್ತು ಏನೋ ಒಳ್ಳೆಯದು ಆಯಿತು.';

  @override
  String get compTopicUnsure => 'ಎಲ್ಲಿಂದ ಶುರು ಮಾಡಬೇಕು ಗೊತ್ತಿಲ್ಲ';

  @override
  String get compTopicUnsureOpener =>
      'ಎಲ್ಲಿಂದ ಶುರು ಮಾಡಬೇಕು ಅಂತ ನನಗೆ ಗೊತ್ತಿಲ್ಲ.';

  @override
  String get compPromptCantSwitchOff => 'ಇವತ್ತು ರಾತ್ರಿ ಮನಸ್ಸು ಶಾಂತವಾಗುತ್ತಿಲ್ಲ';

  @override
  String get compPromptPlanTomorrow => 'ನಾಳೆಯನ್ನು ಯೋಜಿಸಲು ಸಹಾಯ ಮಾಡಿ';

  @override
  String get compPromptFeelingLow => 'ನನಗೆ ಸ್ವಲ್ಪ ಬೇಸರವಾಗಿದೆ';

  @override
  String get compPromptTellMore => 'ಇನ್ನಷ್ಟು ಹೇಳಿ';

  @override
  String get compPromptGuideMe => 'ಹಂತ ಹಂತವಾಗಿ ಮಾರ್ಗದರ್ಶನ ಮಾಡಿ';

  @override
  String get compPromptSomethingElse => 'ಬೇರೆ ಏನೋ';

  @override
  String get compReflect1 =>
      'ಇಂದಿನ ದಿನವನ್ನು ಕೆಲವೇ ಪದಗಳಲ್ಲಿ ಹೇಗೆ ವಿವರಿಸುತ್ತೀರಿ?';

  @override
  String get compReflect2 => 'ಇಂದಿನ ಯಾವ ಒಂದು ವಿಷಯ ಇನ್ನೂ ನಿಮ್ಮ ಮನಸ್ಸಿನಲ್ಲಿದೆ?';

  @override
  String get compReflect3 =>
      'ಹೀಗೆಯೇ ಅನಿಸುತ್ತಿರುವ ಸ್ನೇಹಿತರಿಗೆ ನೀವು ಏನು ಹೇಳುತ್ತೀರಿ?';

  @override
  String get compReflect4 => 'ನಾಳೆ ಸಹಾಯ ಮಾಡಬಹುದಾದ ಒಂದು ಸಣ್ಣ ವಿಷಯ ಯಾವುದು?';

  @override
  String get compMoodTense => 'ಉದ್ವಿಗ್ನ';

  @override
  String get compMoodTired => 'ದಣಿವು';

  @override
  String get compMoodFlat => 'ನಿರುತ್ಸಾಹ';

  @override
  String get compMoodRestless => 'ಚಡಪಡಿಕೆ';

  @override
  String get compMoodHopeful => 'ಆಶಾವಾದಿ';

  @override
  String get compMoodCalm => 'ಶಾಂತ';

  @override
  String get compToday => 'ಇಂದು';

  @override
  String get compYesterday => 'ನಿನ್ನೆ';

  @override
  String get compConversationFallback => 'ಸಂಭಾಷಣೆ';

  @override
  String get compVoiceIdleTitle => 'ನೀವು ಸಿದ್ಧವಾದಾಗ ಆರಂಭಿಸಿ';

  @override
  String get compVoiceIdleCaption =>
      'ನೀವು ಹೇಳಬೇಕೆಂದಿರುವುದನ್ನು ಕೆಳಗೆ ಟೈಪ್ ಮಾಡಿ.';

  @override
  String get compVoiceMicUnavailable => 'ಧ್ವನಿ ಇನ್ನೂ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get compVoiceListeningTitle => 'ಕೇಳುತ್ತಿದೆ';

  @override
  String get compVoiceListeningCaption => 'ಕೇಳುತ್ತಿದೆ.';

  @override
  String get compVoiceProcessingTitle => 'ಯೋಚಿಸುತ್ತಿದೆ';

  @override
  String get compVoiceProcessingCaption => 'ಒಂದು ಕ್ಷಣ.';

  @override
  String get compVoiceMute => 'ಮೈಕ್ರೊಫೋನ್ ಮ್ಯೂಟ್ ಮಾಡಿ';

  @override
  String get compVoiceSpeakingTitle => 'ಮಾತನಾಡುತ್ತಿದೆ';

  @override
  String get compVoiceSpeakingCaption =>
      'ಉತ್ತರ ಇಲ್ಲಿ ಶೀರ್ಷಿಕೆಗಳಾಗಿ ಕಾಣಿಸುತ್ತದೆ.';

  @override
  String get compVoiceInterrupt => 'ಮಧ್ಯೆ ನಿಲ್ಲಿಸಿ ಮಾತನಾಡಿ';

  @override
  String get compVoiceMutedTitle => 'ನೀವು ಮ್ಯೂಟ್‌ನಲ್ಲಿದ್ದೀರಿ';

  @override
  String get compVoiceMutedCaption =>
      'ಒಡನಾಡಿಗೆ ನಿಮ್ಮ ಧ್ವನಿ ಕೇಳಿಸುವುದಿಲ್ಲ. ಅನ್‌ಮ್ಯೂಟ್ ಮಾಡಲು ಮೈಕ್ರೊಫೋನ್ ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String get compVoiceUnmute => 'ಮೈಕ್ರೊಫೋನ್ ಅನ್‌ಮ್ಯೂಟ್ ಮಾಡಿ';

  @override
  String get compVoiceErrorTitle => 'ಅದು ನನಗೆ ಸರಿಯಾಗಿ ಕೇಳಿಸಲಿಲ್ಲ';

  @override
  String get compVoiceErrorCaption =>
      'ಆಡಿಯೊದಲ್ಲಿ ಸಮಸ್ಯೆಯಾಯಿತು. ಏನೂ ಕಳೆದುಹೋಗಿಲ್ಲ.';

  @override
  String get compVoiceTryAgain => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get compVoiceDisconnectedTitle => 'ಸಂಪರ್ಕ ಕಡಿತಗೊಂಡಿದೆ';

  @override
  String get compVoiceDisconnectedCaption =>
      'ಇಲ್ಲಿಯವರೆಗಿನ ನಿಮ್ಮ ಸಂಭಾಷಣೆ ಉಳಿದಿದೆ. ಮತ್ತೆ ಸಂಪರ್ಕಿಸಬಹುದು ಅಥವಾ ಟೈಪ್ ಮಾಡಿ ಮುಂದುವರಿಸಬಹುದು.';

  @override
  String get compVoiceReconnect => 'ಮತ್ತೆ ಸಂಪರ್ಕಿಸಿ';

  @override
  String get compVoiceModeIdle => 'ನಿಷ್ಕ್ರಿಯ';

  @override
  String get compVoiceModeListening => 'ಕೇಳುತ್ತಿದೆ';

  @override
  String get compVoiceModeProcessing => 'ಪ್ರಕ್ರಿಯೆಗೊಳಿಸುತ್ತಿದೆ';

  @override
  String get compVoiceModeSpeaking => 'ಮಾತನಾಡುತ್ತಿದೆ';

  @override
  String get compVoiceModeMuted => 'ಮ್ಯೂಟ್';

  @override
  String get compVoiceModeError => 'ದೋಷ';

  @override
  String get compVoiceModeDisconnected => 'ಸಂಪರ್ಕ ಕಡಿತ';

  @override
  String get compVoiceTextOnlyNotice =>
      'ಧ್ವನಿ ಇನ್ನೂ ಆನ್ ಆಗಿಲ್ಲ. ನೀವು ಹೇಳಬೇಕೆಂದಿರುವುದನ್ನು ಕೆಳಗೆ ಟೈಪ್ ಮಾಡಿ; ಉತ್ತರ ಶೀರ್ಷಿಕೆಗಳಾಗಿ ಕಾಣಿಸುತ್ತದೆ.';

  @override
  String get compVoiceGreeting =>
      'ನಮಸ್ಕಾರ. ನೀವು ಸಿದ್ಧವಾದಾಗ ನಿಮ್ಮ ಮನಸ್ಸಿನಲ್ಲಿ ಏನಿದೆ ಎಂದು ಹೇಳಿ.';

  @override
  String get compVoiceNeedsConsent =>
      'ಒಡನಾಡಿಗೆ ಮೊದಲು AI ಬಳಸಲು ನಿಮ್ಮ ಅನುಮತಿ ಬೇಕು. ಅನುಮತಿ ನೀಡಲು ಬದಲಿಗೆ ಟೈಪ್ ಮಾಡಿ ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String get compVoiceNothingLost =>
      'ಏನೂ ಕಳೆದುಹೋಗಿಲ್ಲ. ಸ್ವಲ್ಪ ಹೊತ್ತಿನ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get compSourceSheetTitle => 'ಮೂಲ';

  @override
  String get compExplainsTitle => 'ಒಡನಾಡಿ ವಿವರಿಸುತ್ತದೆ, ರೋಗನಿರ್ಣಯ ಮಾಡುವುದಿಲ್ಲ';

  @override
  String get compExplainsBody =>
      'ಉತ್ತರಗಳನ್ನು ಅನುಮೋದಿತ ಮೂಲಗಳಿಂದ ತೆಗೆದುಕೊಂಡು AI ಬರೆಯುತ್ತದೆ. ಅರ್ಹ ತಜ್ಞರು ಮಾತ್ರ ರೋಗನಿರ್ಣಯ ಮಾಡಬಹುದು ಅಥವಾ ಚಿಕಿತ್ಸೆ ಶಿಫಾರಸು ಮಾಡಬಹುದು.';

  @override
  String get compUrgentHelp => 'ತುರ್ತು ಸಹಾಯ';

  @override
  String compUrgentBody(String crisisLine) {
    return 'ನಿಮಗೆ ಅಸುರಕ್ಷಿತ ಅನಿಸಿದರೆ ಅಥವಾ ಸಂಕಟದಲ್ಲಿದ್ದರೆ, ಕಾಯಬೇಕಿಲ್ಲ. ಸ್ಥಳೀಯ ತುರ್ತು ಸೇವೆಗಳನ್ನು ಸಂಪರ್ಕಿಸಿ, ಅಥವಾ $crisisLine ಗೆ ಕರೆ ಮಾಡಿ. ಅವರು ಹಗಲು ರಾತ್ರಿ ಉತ್ತರಿಸುತ್ತಾರೆ, ಉಚಿತ ಮತ್ತು ಗೋಪ್ಯ.';
  }

  @override
  String get compUrgentAiNote =>
      'ಒಡನಾಡಿ ಒಂದು AI, ಅದು ನಿಮಗೆ ಸಹಾಯವನ್ನು ಕಳುಹಿಸಲಾರದು.';

  @override
  String get compOpenHelpNow => 'ತಕ್ಷಣದ ಸಹಾಯ ತೆರೆಯಿರಿ';

  @override
  String get compTalkToProfessional => 'ತಜ್ಞರೊಂದಿಗೆ ಮಾತನಾಡಿ';

  @override
  String get compMenuTitle => 'ಸಂಭಾಷಣೆಗಳು ಮತ್ತು ಗೌಪ್ಯತೆ';

  @override
  String get compPrivateConversation => 'ಖಾಸಗಿ ಸಂಭಾಷಣೆ';

  @override
  String get compPrivateOn =>
      'ಆನ್: ಈ ಸಂಭಾಷಣೆ ಉಳಿಸುವುದಿಲ್ಲ ಮತ್ತು ಯಾವುದೇ ಸಾರಾಂಶ ಇಡುವುದಿಲ್ಲ.';

  @override
  String get compPrivateOff =>
      'ಆಫ್: ನಿಮ್ಮ ಇತಿಹಾಸದಲ್ಲಿ ಉಳಿಸಲಾಗುತ್ತದೆ, ನಿಮಗೆ ಮಾತ್ರ ಕಾಣಿಸುತ್ತದೆ.';

  @override
  String get compConversationHistory => 'ಸಂಭಾಷಣೆಯ ಇತಿಹಾಸ';

  @override
  String get compNewConversation => 'ಹೊಸ ಸಂಭಾಷಣೆ';

  @override
  String get compEndSummarise => 'ಮುಗಿಸಿ ಸಾರಾಂಶ ಮಾಡಿ';

  @override
  String get compShownOnceDiscarded => 'ಒಮ್ಮೆ ತೋರಿಸಿ, ನಂತರ ಅಳಿಸಲಾಗುತ್ತದೆ';

  @override
  String get compDeleteThisConversation => 'ಈ ಸಂಭಾಷಣೆ ಅಳಿಸಿ';

  @override
  String get compConversationDeleted => 'ಸಂಭಾಷಣೆ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get compDeleteAllTitle => 'ಎಲ್ಲಾ ಸಂಭಾಷಣೆಗಳನ್ನು ಅಳಿಸಬೇಕೇ?';

  @override
  String get compDeleteOneTitle => 'ಈ ಸಂಭಾಷಣೆ ಅಳಿಸಬೇಕೇ?';

  @override
  String get compDeleteAllBody =>
      'ಪ್ರತಿ ಸಂಭಾಷಣೆ ಮತ್ತು ಸಾರಾಂಶ ನಿಮ್ಮ ಖಾತೆಯಿಂದ ತಕ್ಷಣ ತೆಗೆದುಹಾಕಲ್ಪಡುತ್ತದೆ. ಇದನ್ನು ಹಿಂಪಡೆಯಲು ಆಗುವುದಿಲ್ಲ.';

  @override
  String get compDeleteOneBody =>
      'ಸಂದೇಶಗಳು ಮತ್ತು ಯಾವುದೇ ಸಾರಾಂಶ ನಿಮ್ಮ ಖಾತೆಯಿಂದ ತಕ್ಷಣ ತೆಗೆದುಹಾಕಲ್ಪಡುತ್ತವೆ. ಇದನ್ನು ಹಿಂಪಡೆಯಲು ಆಗುವುದಿಲ್ಲ.';

  @override
  String get compDeleteAll => 'ಎಲ್ಲಾ ಅಳಿಸಿ';

  @override
  String get compDelete => 'ಅಳಿಸಿ';

  @override
  String get compStopSharing => 'ಸಾರಾಂಶ ಹಂಚಿಕೆ ನಿಲ್ಲಿಸಿ';

  @override
  String compShareWith(String name) {
    return 'ಸಾರಾಂಶವನ್ನು $name ಅವರೊಂದಿಗೆ ಹಂಚಿಕೊಳ್ಳಿ';
  }

  @override
  String get compYourProfessional => 'ನಿಮ್ಮ ತಜ್ಞರು';

  @override
  String get compSharedSubtitle =>
      'ನಿಮ್ಮ ತಜ್ಞರು ಈ ಸಾರಾಂಶವನ್ನು ನೋಡಬಹುದು, ಸಂದೇಶಗಳನ್ನಲ್ಲ.';

  @override
  String get compShareSubtitle =>
      'ಸಾರಾಂಶ ಮಾತ್ರ ಹಂಚಿಕೊಳ್ಳಲಾಗುತ್ತದೆ, ಸಂದೇಶಗಳನ್ನು ಎಂದಿಗೂ ಅಲ್ಲ.';

  @override
  String get compShareNeedsSummary =>
      'ಉಳಿಸಿದ ಸಾರಾಂಶವನ್ನು ಮಾತ್ರ ಹಂಚಿಕೊಳ್ಳಬಹುದು. ಮೊದಲು ಸಂಭಾಷಣೆಯನ್ನು ಮುಗಿಸಿ ಸಾರಾಂಶ ಮಾಡಿ.';

  @override
  String get compSharingStopped => 'ಹಂಚಿಕೆ ನಿಲ್ಲಿಸಲಾಗಿದೆ';

  @override
  String get compSummaryShared => 'ಸಾರಾಂಶ ಹಂಚಿಕೊಳ್ಳಲಾಗಿದೆ';

  @override
  String get compDeleteConversation => 'ಸಂಭಾಷಣೆ ಅಳಿಸಿ';

  @override
  String get compPreviewStateTitle => 'ಒಡನಾಡಿ ಸ್ಥಿತಿಯ ಪ್ರಿವ್ಯೂ';

  @override
  String get compPrevIntro => 'ಪರಿಚಯ';

  @override
  String get compPrevStreaming => 'ಬರುತ್ತಿರುವ ಉತ್ತರ';

  @override
  String get compPrevStreamingDesc => 'ಟೈಪಿಂಗ್ ಚುಕ್ಕೆಗಳು, ನಂತರ ಪದಗಳು ಬರುತ್ತವೆ';

  @override
  String get compPrevFailed => 'ಉತ್ತರ ವಿಫಲ';

  @override
  String get compPrevFailedDesc =>
      'ಆಫ್‌ಲೈನ್ ಅಥವಾ ಪೂರೈಕೆದಾರ ದೋಷ, ಮರುಪ್ರಯತ್ನದೊಂದಿಗೆ';

  @override
  String get compPrevSafety => 'ಸುರಕ್ಷತಾ ಮಧ್ಯಂತರ ಪರದೆ';

  @override
  String get compPrevSafetyDesc =>
      'ಸಂದೇಶವೊಂದು ಸುರಕ್ಷತೆಯ ಕಾಳಜಿ ಮೂಡಿಸಿದಾಗ ತೋರಿಸಲಾಗುತ್ತದೆ';

  @override
  String get compPrevNewDesc => 'ಸೂಚಿತ ಪ್ರಾಂಪ್ಟ್‌ಗಳೊಂದಿಗೆ ಖಾಲಿ ಚಾಟ್';

  @override
  String get compPrevPrivateDesc => 'ಇತಿಹಾಸದಲ್ಲಿ ಉಳಿಸುವುದಿಲ್ಲ';

  @override
  String get compPrevTopics => 'ಸೂಚಿತ ವಿಷಯಗಳು';

  @override
  String get compPrevReflectDesc => '4 ಪ್ರಾಂಪ್ಟ್‌ಗಳು';

  @override
  String get compPrevSummaryDesc => 'ಸಾರಾಂಶ, ಚಟುವಟಿಕೆ, ಶಿಫಾರಸು';

  @override
  String get compClose => 'ಮುಚ್ಚಿ';

  @override
  String get compOrbIntroLabel => 'ಒಡನಾಡಿಯ ಗೋಳ';

  @override
  String get compIntroTitle => 'ನಿಮ್ಮ ಒಡನಾಡಿಯನ್ನು ಭೇಟಿಯಾಗಿ';

  @override
  String get compIntroBody =>
      'ನೀವು ಜೋರಾಗಿ ಯೋಚಿಸಬಹುದಾದ ಒಂದು AI. ಇದು ಕೇಳುತ್ತದೆ, ಕೇಳಿದ್ದನ್ನು ನಿಮಗೆ ಮರಳಿ ಪ್ರತಿಬಿಂಬಿಸುತ್ತದೆ ಮತ್ತು ಮುಂದಿನ ಸಣ್ಣ ಹೆಜ್ಜೆಗಳನ್ನು ಸೂಚಿಸುತ್ತದೆ.';

  @override
  String get compDiscAiLead => 'ಇದು AI, ವೈದ್ಯಕೀಯ ತಜ್ಞರಲ್ಲ.';

  @override
  String get compDiscAiBody =>
      'ಇದು ರೋಗನಿರ್ಣಯ ಮಾಡಲು, ಔಷಧ ಸೂಚಿಸಲು ಅಥವಾ ನಿಮ್ಮ ತಜ್ಞರ ಆರೈಕೆ ಯೋಜನೆಯನ್ನು ಬದಲಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ.';

  @override
  String get compDiscPrivateLead => 'ಸಂಭಾಷಣೆಗಳು ನಿಮಗೆ ಮಾತ್ರ ಖಾಸಗಿ.';

  @override
  String get compDiscPrivateBody =>
      'ಯಾವುದನ್ನಾದರೂ, ಅಥವಾ ಎಲ್ಲವನ್ನೂ, ಯಾವಾಗ ಬೇಕಾದರೂ ಅಳಿಸಿ.';

  @override
  String get compDiscUrgentLead => 'ಪರಿಸ್ಥಿತಿ ತುರ್ತು ಎನಿಸಿದರೆ,';

  @override
  String get compDiscUrgentBody =>
      'ತಕ್ಷಣ ಸಹಾಯ ಮಾಡಬಲ್ಲ ಜನರ ಕಡೆಗೆ ಇದು ನಿಮಗೆ ದಾರಿ ತೋರಿಸುತ್ತದೆ.';

  @override
  String get compStartTalking => 'ಮಾತನಾಡಲು ಆರಂಭಿಸಿ';

  @override
  String get compUseVoice => 'ಬದಲಿಗೆ ಧ್ವನಿ ಬಳಸಿ';

  @override
  String get compIntroConsent =>
      'ಆರಂಭಿಸಿದರೆ, ನೀವು ಬರೆಯುವ ಅಥವಾ ಹೇಳುವುದನ್ನು AI ಪ್ರಕ್ರಿಯೆಗೊಳಿಸಲು ನೀವು ಅನುಮತಿ ನೀಡುತ್ತೀರಿ. ಗೌಪ್ಯತೆಯಲ್ಲಿ ಯಾವಾಗ ಬೇಕಾದರೂ ಇದನ್ನು ಆಫ್ ಮಾಡಬಹುದು.';

  @override
  String get compStartConversation => 'ಸಂಭಾಷಣೆ ಆರಂಭಿಸಿ';

  @override
  String get compWhatsOnMind => 'ನಿಮ್ಮ ಮನಸ್ಸಿನಲ್ಲಿ ಏನಿದೆ?';

  @override
  String get compFollowGuide => 'ಅಥವಾ ಮಾರ್ಗದರ್ಶಿ ಅನುಸರಿಸಿ';

  @override
  String get compGuidedReflection => 'ಮಾರ್ಗದರ್ಶಿತ ಆತ್ಮಾವಲೋಕನ';

  @override
  String get compReflectMeta => '4 ಪ್ರಾಂಪ್ಟ್‌ಗಳು · 5 ನಿಮಿಷ';

  @override
  String get compMoodCheckIn => 'ಮನಸ್ಥಿತಿ ಚೆಕ್-ಇನ್';

  @override
  String get compOneMin => '1 ನಿಮಿಷ';

  @override
  String get compMoodQuestion => 'ಈಗ ನಿಮಗೆ ಹೇಗನಿಸುತ್ತಿದೆ?';

  @override
  String get compMoodWordsQuestion => 'ಹೊಂದುವ ಯಾವುದಾದರೂ ಪದಗಳು?';

  @override
  String get compMoodNoteLabel => 'ಬೇಕಿದ್ದರೆ ಟಿಪ್ಪಣಿ ಸೇರಿಸಿ';

  @override
  String get compMoodNoteHint => 'ಇದರ ಹಿಂದೆ ಏನಿದೆ?';

  @override
  String get compMoodNoteHelper => 'ಇದನ್ನು ನೀವು ಮಾತ್ರ ನೋಡಬಹುದು.';

  @override
  String get compSaveCheckIn => 'ಚೆಕ್-ಇನ್ ಉಳಿಸಿ';

  @override
  String compMoodMessage(String mood) {
    return 'ಮನಸ್ಥಿತಿ ಚೆಕ್-ಇನ್: $mood.';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return 'ಮನಸ್ಥಿತಿ ಚೆಕ್-ಇನ್: $mood. ಹೊಂದುವ ಪದಗಳು: $words.';
  }

  @override
  String get compCheckInSaved => 'ಚೆಕ್-ಇನ್ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String compReflectProgress(int current, int total) {
    return 'ಮಾರ್ಗದರ್ಶಿತ ಆತ್ಮಾವಲೋಕನ · $total ರಲ್ಲಿ $current';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return '$total ರಲ್ಲಿ ಪ್ರಾಂಪ್ಟ್ $current';
  }

  @override
  String get compFinish => 'ಮುಗಿಸಿ';

  @override
  String get compCompanion => 'ಒಡನಾಡಿ';

  @override
  String get compReflectNote => 'ಒಂದು ವಾಕ್ಯ ಸಾಕು. ಸರಿ ಉತ್ತರ ಎಂಬುದಿಲ್ಲ.';

  @override
  String get compReflectHint => 'ನಿಮಗೆ ಬೇಕಾದಷ್ಟು ಹೆಚ್ಚು ಅಥವಾ ಕಡಿಮೆ ಬರೆಯಿರಿ';

  @override
  String get compSayItInstead => 'ಬದಲಿಗೆ ಹೇಳಿ';

  @override
  String get compSkipThis => 'ಇದನ್ನು ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get compFinishReflection => 'ಆತ್ಮಾವಲೋಕನ ಮುಗಿಸಿ';

  @override
  String get compNextPrompt => 'ಮುಂದಿನ ಪ್ರಾಂಪ್ಟ್';

  @override
  String get compSummaryPrivateBody =>
      'ಈ ಸಾರಾಂಶವನ್ನು ಒಮ್ಮೆ ಮಾತ್ರ ತೋರಿಸಲಾಗುತ್ತದೆ ಮತ್ತು ಉಳಿಸುವುದಿಲ್ಲ.';

  @override
  String get compSummaryWriting =>
      'ಸಣ್ಣ ಸಾರಾಂಶ ಬರೆಯಲಾಗುತ್ತಿದೆ. AI, Mettafy ನ ಸ್ವಂತ ಸರ್ವರ್‌ನಲ್ಲಿ ನಡೆಯುತ್ತದೆ, ಹಾಗಾಗಿ ಒಂದು ನಿಮಿಷದವರೆಗೆ ಬೇಕಾಗಬಹುದು.';

  @override
  String get compSummaryErrorTitle => 'ಸಾರಾಂಶ ಬರೆಯಲು ಆಗಲಿಲ್ಲ';

  @override
  String get compNothingToSummarise => 'ಸಾರಾಂಶ ಮಾಡಲು ಇನ್ನೂ ಏನೂ ಇಲ್ಲ';

  @override
  String get compNothingToSummariseBody =>
      'ಮೊದಲು ಒಡನಾಡಿಯೊಂದಿಗೆ ಸ್ವಲ್ಪ ಮಾತನಾಡಿ, ನಂತರ ಇಲ್ಲಿಗೆ ಬನ್ನಿ.';

  @override
  String get compBackToConversation => 'ಸಂಭಾಷಣೆಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get compThisConversation => 'ಈ ಸಂಭಾಷಣೆ';

  @override
  String get compRecommendedNext => 'ಮುಂದಿನ ಶಿಫಾರಸು';

  @override
  String compActivityLine(String title, int minutes) {
    return '$title · $minutes ನಿಮಿಷ';
  }

  @override
  String compActivityLineReason(String title, int minutes, String reason) {
    return '$title · $minutes ನಿಮಿಷ · $reason';
  }

  @override
  String compMinutes(int minutes) {
    return '$minutes ನಿಮಿಷ';
  }

  @override
  String compMinutesReason(int minutes, String reason) {
    return '$minutes ನಿಮಿಷ · $reason';
  }

  @override
  String compActivitySuggested(int minutes) {
    return '$minutes ನಿಮಿಷ · ನಿಮ್ಮ ಒಡನಾಡಿ ಸೂಚಿಸಿದ್ದು';
  }

  @override
  String get compTalkPersonTitle =>
      'ಒಬ್ಬ ವ್ಯಕ್ತಿಯೊಂದಿಗೆ ಮಾತನಾಡುವುದು ಸಹಾಯ ಮಾಡಬಹುದೇ?';

  @override
  String get compTalkPersonBody =>
      'ಇದು ಮತ್ತೆ ಮತ್ತೆ ಮರುಕಳಿಸುತ್ತಿದ್ದರೆ, ಮನಶ್ಶಾಸ್ತ್ರಜ್ಞರು ಅಥವಾ ಕೌನ್ಸೆಲರ್ ನಿಮ್ಮೊಂದಿಗೆ ಇದರ ಮೇಲೆ ಕೆಲಸ ಮಾಡಬಹುದು. ಒಡನಾಡಿ ಅದರ ಬದಲಿಯಾಗಲಾರದು.';

  @override
  String get compSeeProfessionals => 'ತಜ್ಞರನ್ನು ನೋಡಿ';

  @override
  String compSummaryLabelAi(String label) {
    return '$label. ಈ ಸಂಭಾಷಣೆಯಿಂದ AI ಬರೆದದ್ದು.';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label. AI ಲಭ್ಯವಿಲ್ಲದ ಕಾರಣ ನಿಗದಿತ ಮಾದರಿಯಿಂದ ಬರೆದದ್ದು.';
  }

  @override
  String compLabelSentence(String label) {
    return '$label.';
  }

  @override
  String get compSummariesDisclaimer =>
      'ಸಾರಾಂಶಗಳನ್ನು AI ಬರೆಯುತ್ತದೆ. ಅವು ಕ್ಲಿನಿಕಲ್ ಮೌಲ್ಯಮಾಪನವಲ್ಲ.';

  @override
  String get compSessionSummary => 'ಸೆಷನ್ ಸಾರಾಂಶ';

  @override
  String get compAutomaticSummary => 'ಸ್ವಯಂಚಾಲಿತ ಸಾರಾಂಶ';

  @override
  String get compAiSummary => 'AI ಸಾರಾಂಶ';

  @override
  String get compSaveToInsights => 'ಒಳನೋಟಗಳಿಗೆ ಉಳಿಸಿ';

  @override
  String get compDone => 'ಮುಗಿಯಿತು';

  @override
  String get compSavedToInsights => 'ಒಳನೋಟಗಳಿಗೆ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String compIdentitySemantics(String title) {
    return '$title. AI, ವೈದ್ಯಕೀಯ ತಜ್ಞರಲ್ಲ.';
  }

  @override
  String get compOrbLabel => 'ಒಡನಾಡಿಯ ಗೋಳ';

  @override
  String get compPrivateAiNotClinician => 'ಖಾಸಗಿ · AI · ವೈದ್ಯಕೀಯ ತಜ್ಞರಲ್ಲ';

  @override
  String get compAiNotClinician => 'AI · ವೈದ್ಯಕೀಯ ತಜ್ಞರಲ್ಲ';

  @override
  String get compSources => 'ಮೂಲಗಳು';

  @override
  String compSourceSemantics(String label) {
    return 'ಮೂಲ: $label. ವಿವರಗಳನ್ನು ತೆರೆಯುತ್ತದೆ';
  }

  @override
  String get compNeedHelpTitle => 'ಈಗಲೇ ಸಹಾಯ ಬೇಕೇ?';

  @override
  String compNeedHelpBody(String crisisLine) {
    return 'ನಿಮಗೆ ಅಸುರಕ್ಷಿತ ಅನಿಸಿದರೆ ಅಥವಾ ಸಂಕಟದಲ್ಲಿದ್ದರೆ, ಸ್ಥಳೀಯ ತುರ್ತು ಸೇವೆಗಳನ್ನು ಅಥವಾ $crisisLine ಅನ್ನು ಸಂಪರ್ಕಿಸಿ. ಅವರು ಹಗಲು ರಾತ್ರಿ ಉತ್ತರಿಸುತ್ತಾರೆ.';
  }

  @override
  String get compSafetyQuestion => 'ನೀವು ಈಗ ಸುರಕ್ಷಿತವಾಗಿದ್ದೀರಾ?';

  @override
  String compSafetyBody(String crisisLine) {
    return 'ಇದನ್ನು ನೀವು ಒಬ್ಬರೇ ನಿಭಾಯಿಸಬೇಕಿಲ್ಲ. ತರಬೇತಿ ಪಡೆದ ವ್ಯಕ್ತಿಯೊಬ್ಬರು ಈಗಲೇ ನಿಮ್ಮೊಂದಿಗೆ ಮಾತನಾಡಬಹುದು, ಉಚಿತ ಮತ್ತು ಗೋಪ್ಯವಾಗಿ: $crisisLine.';
  }

  @override
  String get compGetHelpNow => 'ಈಗಲೇ ಸಹಾಯ ಪಡೆಯಿರಿ';

  @override
  String get compFindProfessional => 'ತಜ್ಞರನ್ನು ಹುಡುಕಿ';

  @override
  String get compSafeForNow => 'ಸದ್ಯಕ್ಕೆ ನಾನು ಸುರಕ್ಷಿತವಾಗಿದ್ದೇನೆ';

  @override
  String get compPrivateNotSaved => 'ಖಾಸಗಿ ಸಂಭಾಷಣೆ · ಇತಿಹಾಸದಲ್ಲಿ ಉಳಿಸುವುದಿಲ್ಲ';

  @override
  String compPrivateToYou(String when) {
    return 'ನಿಮಗೆ ಮಾತ್ರ ಖಾಸಗಿ · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String get compThinking => 'ಒಡನಾಡಿ ಯೋಚಿಸುತ್ತಿದೆ';

  @override
  String get compAiRestingTitle => 'AI ಈಗ ವಿಶ್ರಾಂತಿಯಲ್ಲಿದೆ';

  @override
  String get compAiRestingBody =>
      'ಅದು AI ಅಲ್ಲ, ನಿಗದಿತ ಉತ್ತರವಾಗಿತ್ತು. ನಿಮ್ಮ ಸಂದೇಶ ಉಳಿದಿದೆ. ಒಂದೆರಡು ನಿಮಿಷದಲ್ಲಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get compCouldNotReplyTitle => 'ಒಡನಾಡಿಗೆ ಉತ್ತರಿಸಲು ಆಗಲಿಲ್ಲ';

  @override
  String get compCouldNotReplyBody =>
      'ನಿಮ್ಮ ಸಂದೇಶ ಉಳಿದಿದೆ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ, ಅಥವಾ ನಂತರ ಬನ್ನಿ.';

  @override
  String get compRetry => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get compEmptyBody =>
      'ಟೈಪ್ ಮಾಡಿ, ಅಥವಾ ಧ್ವನಿ ಬಳಸಿ. ಸಹಾಯವಾದರೆ ಕೆಳಗಿನ ಯಾವುದಾದರೂ ಆರಂಭ ಆರಿಸಿ.';

  @override
  String get compSafetyFirst => 'ಮೊದಲು ಸುರಕ್ಷತೆ';

  @override
  String get compFixedReply => 'ನಿಗದಿತ ಉತ್ತರ · AI ಲಭ್ಯವಿರಲಿಲ್ಲ';

  @override
  String get compYouSaid => 'ನೀವು ಹೇಳಿದ್ದು';

  @override
  String get compCompanionSaid => 'ಒಡನಾಡಿ ಹೇಳಿದ್ದು';

  @override
  String get compConsentTitle => 'ನಿಮ್ಮ ಸಂದೇಶಗಳನ್ನು ಓದಲು AI ಗೆ ಅನುಮತಿ ನೀಡಬೇಕೇ?';

  @override
  String get compConsentBody =>
      'ನೀವು ಬರೆಯುವುದನ್ನು AI ಮೂಲಕ ಪ್ರಕ್ರಿಯೆಗೊಳಿಸಲು ಒಡನಾಡಿಗೆ ನಿಮ್ಮ ಅನುಮತಿ ಬೇಕು. ಇದು Mettafy ನ ಸ್ವಂತ ಸರ್ವರ್‌ನಲ್ಲಿ ನಡೆಯುತ್ತದೆ, ರೋಗನಿರ್ಣಯಕ್ಕೆ ಎಂದಿಗೂ ಬಳಸುವುದಿಲ್ಲ, ಮತ್ತು ಗೌಪ್ಯತೆಯಲ್ಲಿ ಯಾವಾಗ ಬೇಕಾದರೂ ಆಫ್ ಮಾಡಬಹುದು.';

  @override
  String get compSaving => 'ಉಳಿಸಲಾಗುತ್ತಿದೆ…';

  @override
  String get compAllowContinue => 'ಅನುಮತಿಸಿ ಮುಂದುವರಿಸಿ';

  @override
  String get compHelpNow => 'ತಕ್ಷಣದ ಸಹಾಯ';

  @override
  String get compMessageField => 'ನಿಮ್ಮ ಒಡನಾಡಿಗೆ ಸಂದೇಶ ಬರೆಯಿರಿ';

  @override
  String get compSwitchToVoice => 'ಧ್ವನಿಗೆ ಬದಲಿಸಿ';

  @override
  String get compShowWholeReply => 'ಪೂರ್ಣ ಉತ್ತರ ತೋರಿಸಿ';

  @override
  String get compSend => 'ಕಳುಹಿಸಿ';

  @override
  String get compHistoryPrivacy =>
      'ಇವುಗಳನ್ನು ನೀವು ಮಾತ್ರ ನೋಡಬಹುದು. ನೀವು ಸಾರಾಂಶ ಹಂಚಿಕೊಳ್ಳಲು ಆರಿಸಿದರೆ ಮಾತ್ರ ತಜ್ಞರು ಸಂಭಾಷಣೆಯನ್ನು ನೋಡುತ್ತಾರೆ.';

  @override
  String get compConvoActions => 'ಈ ಸಂಭಾಷಣೆ ಅಳಿಸಿ ಅಥವಾ ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String get compNoConversations => 'ಸಂಭಾಷಣೆಗಳಿಲ್ಲ';

  @override
  String get compNoConversationsBody =>
      'ನೀವು ಉಳಿಸುವ ಸಂಭಾಷಣೆಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ. ಖಾಸಗಿ ಸಂಭಾಷಣೆಗಳನ್ನು ಎಂದಿಗೂ ಉಳಿಸುವುದಿಲ್ಲ.';

  @override
  String get compAllDeleted => 'ಎಲ್ಲಾ ಸಂಭಾಷಣೆಗಳನ್ನು ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get compDeleteAllConversations => 'ಎಲ್ಲಾ ಸಂಭಾಷಣೆಗಳನ್ನು ಅಳಿಸಿ';

  @override
  String get compNotSummarised => 'ಇನ್ನೂ ಸಾರಾಂಶ ಮಾಡಿಲ್ಲ';

  @override
  String get compNotSummarisedBody =>
      'ಸಣ್ಣ ಸಾರಾಂಶ ಸೇರಿಸಲು ಸಂಭಾಷಣೆ ತೆರೆದು ಮುಗಿಸಿ ಸಾರಾಂಶ ಮಾಡಿ ಆರಿಸಿ.';

  @override
  String get compContinueConversation => 'ಸಂಭಾಷಣೆ ಮುಂದುವರಿಸಿ';

  @override
  String get compHistoryLoadError => 'ನಿಮ್ಮ ಸಂಭಾಷಣೆಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ಆಗಲಿಲ್ಲ';

  @override
  String get compCheckConnection => 'ನಿಮ್ಮ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get compConversations => 'ಸಂಭಾಷಣೆಗಳು';

  @override
  String get compHistorySubtitle =>
      'ನೀವು ಮಾತನಾಡಿದ ವಿಷಯಗಳ ಸಾರಾಂಶಗಳು. ಯಾವುದನ್ನಾದರೂ ಯಾವಾಗ ಬೇಕಾದರೂ ಅಳಿಸಿ.';

  @override
  String get compBackToChat => 'ಚಾಟ್‌ಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get compVoicePreviewTitle => 'ಧ್ವನಿ ಮೋಡ್ ಪ್ರಿವ್ಯೂ';

  @override
  String get compPreviewVoiceModes => 'ಧ್ವನಿ ಮೋಡ್‌ಗಳ ಪ್ರಿವ್ಯೂ';

  @override
  String get compMinimiseVoice => 'ಧ್ವನಿ ಚಿಕ್ಕದಾಗಿಸಿ';

  @override
  String get compVoiceSemantics => 'ಧ್ವನಿ. AI, ವೈದ್ಯಕೀಯ ತಜ್ಞರಲ್ಲ.';

  @override
  String get compVoice => 'ಧ್ವನಿ';

  @override
  String get compCaptionsOn => 'ಶೀರ್ಷಿಕೆಗಳು ಆನ್';

  @override
  String get compCaptionsOff => 'ಶೀರ್ಷಿಕೆಗಳು ಆಫ್';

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
    return 'ಈಗಲೇ ಸಹಾಯ ಪಡೆಯಿರಿ · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => 'ಬದಲಿಗೆ ಟೈಪ್ ಮಾಡಿ';

  @override
  String get compEndVoice => 'ಧ್ವನಿ ಸಂಭಾಷಣೆ ಮುಗಿಸಿ';

  @override
  String get compTranscript => 'ಪ್ರತಿಲಿಪಿ';

  @override
  String get compTranscriptNote =>
      'ಈ ಸಂಭಾಷಣೆಯೊಂದಿಗೆ ಉಳಿಸಲಾಗಿದೆ. ಆಡಿಯೊ ಉಳಿಸುವುದಿಲ್ಲ.';

  @override
  String get compYou => 'ನೀವು';

  @override
  String get compTypeWhatYouWouldSay => 'ನೀವು ಹೇಳಬೇಕೆಂದಿರುವುದನ್ನು ಟೈಪ್ ಮಾಡಿ';

  @override
  String get compBackToHome => 'ಹೋಮ್‌ಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get compAiCompanion => 'AI ಒಡನಾಡಿ';

  @override
  String get compPreviewStates => 'ಒಡನಾಡಿ ಸ್ಥಿತಿಗಳ ಪ್ರಿವ್ಯೂ';

  @override
  String get compAnAiNotClinician => 'ಒಂದು AI, ವೈದ್ಯಕೀಯ ತಜ್ಞರಲ್ಲ';

  @override
  String get compPanelBody =>
      'ಇದು ಕೇಳುತ್ತದೆ ಮತ್ತು ಮುಂದಿನ ಸಣ್ಣ ಹೆಜ್ಜೆಗಳನ್ನು ಸೂಚಿಸುತ್ತದೆ. ಇದು ರೋಗನಿರ್ಣಯ ಮಾಡಲು, ಔಷಧ ಸೂಚಿಸಲು ಅಥವಾ ನಿಮ್ಮ ಆರೈಕೆ ಯೋಜನೆಯನ್ನು ಬದಲಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ. ಉತ್ತರಗಳು ತಮ್ಮ ಮೂಲಗಳನ್ನು ತೋರಿಸುತ್ತವೆ.';

  @override
  String get compGuides => 'ಮಾರ್ಗದರ್ಶಿಗಳು';

  @override
  String get compSummaryOfConversation => 'ಈ ಸಂಭಾಷಣೆಯ AI ಸಾರಾಂಶ';

  @override
  String get compSuggestedForYou => 'ನಿಮಗಾಗಿ ಸೂಚಿಸಿದವು';

  @override
  String get compPrivacy => 'ಗೌಪ್ಯತೆ';

  @override
  String get compPrivateShort =>
      'ಇತಿಹಾಸದಲ್ಲಿ ಉಳಿಸುವುದಿಲ್ಲ, ಯಾವುದೇ ಸಾರಾಂಶ ಇಡುವುದಿಲ್ಲ.';

  @override
  String get compWellbeingDisclaimer =>
      'Mettafy ಯೋಗಕ್ಷೇಮಕ್ಕೆ ಬೆಂಬಲ ನೀಡುತ್ತದೆ. ಇದು ರೋಗನಿರ್ಣಯ ಮಾಡುವುದಿಲ್ಲ.';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => 'ಭಾರತೀಯ ಭಾಷೆಗಳು';

  @override
  String get languageGlobalGroup => 'ಇತರ ಭಾಷೆಗಳು';

  @override
  String get languageCrisisTitle => 'ತುರ್ತು ಮಾಹಿತಿ ಸ್ಥಳೀಯವಾಗಿಯೇ ಇರುತ್ತದೆ';

  @override
  String languageCrisisBody(String crisisLine) {
    return 'ನೀವು ಯಾವ ಭಾಷೆ ಆರಿಸಿದರೂ, ತಕ್ಷಣದ ಸಹಾಯ ವಿಭಾಗದಲ್ಲಿ $crisisLine ಮತ್ತು ಭಾರತದ ತುರ್ತು ಸೇವೆಗಳು ಯಾವಾಗಲೂ ಕಾಣಿಸುತ್ತವೆ.';
  }

  @override
  String get languageAiTitle => 'ಒಡನಾಡಿ ನಿಮ್ಮ ಭಾಷೆಯಲ್ಲೇ ಮಾತನಾಡುತ್ತದೆ';

  @override
  String get languageAiNote =>
      'ನೀವು ಆರಿಸಿದ ಭಾಷೆಯಲ್ಲಿ ಒಡನಾಡಿ ಉತ್ತರಿಸುತ್ತದೆ. ನಾವು ಇದನ್ನು ಸುಧಾರಿಸುತ್ತಿರುವಾಗ, ಕೆಲವು ಉತ್ತರಗಳು ಇಂಗ್ಲಿಷ್‌ಗಿಂತ ಸರಳವಾಗಿರಬಹುದು.';

  @override
  String get languageSaveFailed =>
      'ಈ ಸಾಧನದಲ್ಲಿ ಬದಲಾಗಿದೆ. ನಿಮ್ಮ ಖಾತೆಗೆ ಉಳಿಸಲು ಆಗಲಿಲ್ಲ; ಮುಂದಿನ ಬಾರಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಲಾಗುತ್ತದೆ.';

  @override
  String engageWelcomeDay(int day, int total) {
    return '$total ರಲ್ಲಿ ದಿನ $day';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return '$total ರಲ್ಲಿ $done ಮುಗಿದಿದೆ';
  }

  @override
  String get engageMilestoneThanks => 'ಧನ್ಯವಾದಗಳು';

  @override
  String get engageRecapSee => 'ನಿಮ್ಮ ಒಳನೋಟಗಳನ್ನು ನೋಡಿ';

  @override
  String get engageProgrammes => 'ಕಾರ್ಯಕ್ರಮಗಳು';

  @override
  String get engageProgrammesIntro =>
      'ನಿಗದಿತ ಕೆಲವು ದಿನಗಳವರೆಗೆ, ದಿನಕ್ಕೆ ಕೆಲವು ನಿಮಿಷ. ನಿಮ್ಮದೇ ವೇಗದಲ್ಲಿ ಸಾಗಿ: ನೀವು ಸಿದ್ಧರಾಗುವವರೆಗೆ ಪ್ರತಿ ದಿನ ನಿಮಗಾಗಿ ಕಾಯುತ್ತದೆ.';

  @override
  String get engageProgrammesExploreBody =>
      'ನಿದ್ರೆ, ಶಾಂತಿ ಮತ್ತು ಒತ್ತಡಕ್ಕಾಗಿ ಮಾರ್ಗದರ್ಶಿತ ದಿನಗಳು.';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return '$days ದಿನಗಳು · ದಿನಕ್ಕೆ $minutes ನಿಮಿಷ';
  }

  @override
  String get engageWhyCheck =>
      'ನಿಮ್ಮ ಇತ್ತೀಚಿನ ಯೋಗಕ್ಷೇಮ ಪರಿಶೀಲನೆ ಆಧರಿಸಿ ಸೂಚಿಸಲಾಗಿದೆ';

  @override
  String get engageWhyGoal => 'ನೀವು ಆರಿಸಿದ ಗುರಿಗೆ ಹೊಂದುತ್ತದೆ';

  @override
  String get engageDraft => 'ಕರಡು · ಕ್ಲಿನಿಕಲ್ ಪರಿಶೀಲನೆಯಲ್ಲಿದೆ';

  @override
  String get engageStart => 'ಕಾರ್ಯಕ್ರಮ ಆರಂಭಿಸಿ';

  @override
  String get engageContinue => 'ಮುಂದುವರಿಸಿ';

  @override
  String engageProgress(int done, int total) {
    return '$total ರಲ್ಲಿ $done ದಿನ';
  }

  @override
  String engageDay(int n) {
    return 'ದಿನ $n';
  }

  @override
  String get engageDayOpens => 'ಹಿಂದಿನ ದಿನದ ನಂತರ ತೆರೆಯುತ್ತದೆ';

  @override
  String get engageOpenPractice => 'ಅಭ್ಯಾಸ ತೆರೆಯಿರಿ';

  @override
  String get engageReflectOn => 'ಯೋಚಿಸಲು';

  @override
  String engageMarkDone(int n) {
    return 'ದಿನ $n ಮುಗಿದಿದೆ ಎಂದು ಗುರುತಿಸಿ';
  }

  @override
  String engageDayDone(int n) {
    return 'ದಿನ $n ಮುಗಿದಿದೆ.';
  }

  @override
  String get engageFinished =>
      'ಮುಗಿದಿದೆ. ನೆರವಾದದ್ದನ್ನು ನಿಮ್ಮೊಂದಿಗೆ ಇಟ್ಟುಕೊಳ್ಳಿ.';

  @override
  String get engageStartAgain => 'ಮತ್ತೆ ಆರಂಭಿಸಿ';

  @override
  String get engageLeave => 'ಈ ಕಾರ್ಯಕ್ರಮ ನಿಲ್ಲಿಸಿ';

  @override
  String engageLeaveTitle(String title) {
    return '$title ನಿಲ್ಲಿಸಬೇಕೆ?';
  }

  @override
  String get engageLeaveBody =>
      'ನಂತರ ಮತ್ತೆ ಆರಂಭಿಸಿದರೆ, ಇದು ದಿನ 1 ರಿಂದ ಶುರುವಾಗುತ್ತದೆ.';

  @override
  String get engageLeaveYes => 'ನಿಲ್ಲಿಸಿ';

  @override
  String engageSwitchTitle(String title) {
    return '$title ಆರಂಭಿಸಬೇಕೆ?';
  }

  @override
  String engageSwitchBody(String current) {
    return 'ಇದರಿಂದ $current ನಿಲ್ಲುತ್ತದೆ. ಒಮ್ಮೆಗೆ ಒಂದೇ ಕಾರ್ಯಕ್ರಮ ಇದ್ದರೆ ಹಗುರವಾಗಿರುತ್ತದೆ.';
  }

  @override
  String get engageSwitchYes => 'ಇದನ್ನು ಆರಂಭಿಸಿ';

  @override
  String get engageTodayInProgramme => 'ನಿಮ್ಮ ಕಾರ್ಯಕ್ರಮದಲ್ಲಿ ಇಂದು';

  @override
  String engageTry(String title) {
    return '$title ಪ್ರಯತ್ನಿಸಿ';
  }

  @override
  String get engageNotNow => 'ಈಗ ಬೇಡ';

  @override
  String get engageNoProgrammes => 'ಇನ್ನೂ ಕಾರ್ಯಕ್ರಮಗಳಿಲ್ಲ';

  @override
  String get engageNoProgrammesBody =>
      'ಪರಿಶೀಲನೆಯ ನಂತರ ಹೊಸ ಕಾರ್ಯಕ್ರಮಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String homeGoodMorning(String name) {
    return 'ಶುಭೋದಯ, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'ಶುಭ ಮಧ್ಯಾಹ್ನ, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'ಶುಭ ಸಂಜೆ, $name';
  }

  @override
  String homeWelcomeName(String name) {
    return 'ಸ್ವಾಗತ, $name';
  }

  @override
  String get homeGoodMorningPlain => 'ಶುಭೋದಯ';

  @override
  String get homeGoodAfternoonPlain => 'ಶುಭ ಮಧ್ಯಾಹ್ನ';

  @override
  String get homeGoodEveningPlain => 'ಶುಭ ಸಂಜೆ';

  @override
  String get homeWelcomePlain => 'ಸ್ವಾಗತ';

  @override
  String get homeNotifications => 'ಅಧಿಸೂಚನೆಗಳು';

  @override
  String get homeYourProfile => 'ನಿಮ್ಮ ಪ್ರೊಫೈಲ್';

  @override
  String get homeWebSubtitleNew =>
      'ಕೆಲವು ಸಣ್ಣ ಹಂತಗಳು Mettafy ಅನ್ನು ನಿಮ್ಮದಾಗಿಸುತ್ತವೆ. ಯಾವ ಕ್ರಮದಲ್ಲಾದರೂ ಮಾಡಿ.';

  @override
  String get homeWebSubtitle =>
      'ಇಂದು ಇನ್ನು ಒಂದು ಚಟುವಟಿಕೆ ಬಾಕಿ ಇದೆ, ಮತ್ತು ಗುರುವಾರದ ಸಮಾಲೋಚನೆ ಖಚಿತವಾಗಿದೆ.';

  @override
  String get homeDailyCheckIn => 'ದೈನಂದಿನ ಚೆಕ್-ಇನ್';

  @override
  String get homeContinueRoutine => 'ದಿನಚರಿ ಮುಂದುವರಿಸಿ';

  @override
  String get homePreviewStates => 'ಹೋಮ್ ಸ್ಥಿತಿಗಳ ಪ್ರಿವ್ಯೂ';

  @override
  String get homePreviewState => 'ಹೋಮ್ ಸ್ಥಿತಿಯ ಪ್ರಿವ್ಯೂ';

  @override
  String get homeNotDiagnoseFooter =>
      'Mettafy ಯೋಗಕ್ಷೇಮಕ್ಕೆ ಬೆಂಬಲ ನೀಡುತ್ತದೆ. ಇದು ರೋಗನಿರ್ಣಯ ಮಾಡುವುದಿಲ್ಲ.';

  @override
  String get homeSignInToContinue => 'ಮುಂದುವರಿಸಲು ಸೈನ್ ಇನ್ ಮಾಡಿ';

  @override
  String get homeLeadNewUser => 'ಹೊಸ ಬಳಕೆದಾರ';

  @override
  String get homeLeadReturning => 'ಮರಳಿ ಬಂದ ಬಳಕೆದಾರ';

  @override
  String get homeLeadIncomplete => 'ಅಪೂರ್ಣ ಮೌಲ್ಯಮಾಪನ';

  @override
  String get homeLeadCompleted => 'ಪೂರ್ಣಗೊಂಡ ಮೌಲ್ಯಮಾಪನ';

  @override
  String get homeLeadAppointment => 'ಮುಂಬರುವ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್';

  @override
  String get homeLeadInactive => 'ಇತ್ತೀಚಿನ ಚಟುವಟಿಕೆ ಇಲ್ಲ';

  @override
  String get homeLeadReview => 'ತಜ್ಞರ ಪರಿಶೀಲನೆ ಶಿಫಾರಸು';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return 'ಈ ವಾರ $total ರಲ್ಲಿ $count ಚೆಕ್-ಇನ್‌ಗಳು';
  }

  @override
  String get homeOverviewEyebrowWide => 'ಯೋಗಕ್ಷೇಮ ಅವಲೋಕನ · ಈ ವಾರ';

  @override
  String get homeThisWeek => 'ಈ ವಾರ';

  @override
  String get homeHeroTitle => 'ಹೆಚ್ಚು ಶಾಂತವಾದ ಸಂಜೆಗಳು';

  @override
  String homeHeroBodyWide(int count, int days) {
    return 'ಕಳೆದ $days ದಿನಗಳಲ್ಲಿ $count ದಿನ ನೀವು ಚೆಕ್-ಇನ್ ಮಾಡಿದ್ದೀರಿ, ಮತ್ತು ವಿಶ್ರಾಂತಿಗೆ ಜಾರಲು ಎರಡು ವಾರಗಳ ಹಿಂದಿಗಿಂತ ಕಡಿಮೆ ಸಮಯ ಬೇಕಾಗುತ್ತಿದೆ.';
  }

  @override
  String homeHeroBody(int count, int days) {
    return 'ಕಳೆದ $days ದಿನಗಳಲ್ಲಿ $count ದಿನ ನೀವು ಚೆಕ್-ಇನ್ ಮಾಡಿದ್ದೀರಿ, ಮತ್ತು ವಿಶ್ರಾಂತಿಗೆ ಜಾರಲು ಕಡಿಮೆ ಸಮಯ ಬೇಕಾಗುತ್ತಿದೆ.';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$total ರಲ್ಲಿ $count';
  }

  @override
  String get homeStatCheckIns => 'ಚೆಕ್-ಇನ್‌ಗಳು';

  @override
  String homeMinutes(int minutes) {
    return '$minutes ನಿಮಿಷ';
  }

  @override
  String get homeStatPractice => 'ಅಭ್ಯಾಸ';

  @override
  String get homeStatAverageSleep => 'ಸರಾಸರಿ ನಿದ್ರೆ';

  @override
  String get homeSeeInsights => 'ಒಳನೋಟಗಳನ್ನು ನೋಡಿ';

  @override
  String get homeFirstStepsTitle => 'ಇದನ್ನು ನಿಮ್ಮದಾಗಿಸಲು ಮೂರು ಸಣ್ಣ ಹಂತಗಳು';

  @override
  String get homeFirstStepsBody => 'ಯಾವ ಕ್ರಮದಲ್ಲಾದರೂ ಮಾಡಿ, ಅಥವಾ ನಂತರ ಬನ್ನಿ.';

  @override
  String get homeFirstStepAccount => 'ನಿಮ್ಮ ಖಾತೆ ರಚಿಸಿ';

  @override
  String get homeFirstStepCheck => 'ಯೋಗಕ್ಷೇಮ ಪರಿಶೀಲನೆ ಮಾಡಿ';

  @override
  String get homeFirstStepBreathing => 'ಉಸಿರಾಟದ ರೀಸೆಟ್ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String homeStepsDone(int done, int total) {
    return '$total ರಲ್ಲಿ $done ಹಂತಗಳು ಮುಗಿದಿವೆ';
  }

  @override
  String get homeResumeCheckTitle => 'ನಿಮ್ಮ ಯೋಗಕ್ಷೇಮ ಪರಿಶೀಲನೆ ಮುಂದುವರಿಸಿ';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return '$total ರಲ್ಲಿ $answered ಉತ್ತರಿಸಲಾಗಿದೆ · ಸುಮಾರು $minutes ನಿಮಿಷ ಬಾಕಿ';
  }

  @override
  String homeAnswered(int answered, int total) {
    return '$total ರಲ್ಲಿ $answered ಉತ್ತರಿಸಲಾಗಿದೆ';
  }

  @override
  String get homeResumeCheckSaved =>
      'ಇಲ್ಲಿಯವರೆಗಿನ ನಿಮ್ಮ ಉತ್ತರಗಳು ನಿಮ್ಮ ಖಾತೆಯಲ್ಲಿ ಉಳಿದಿವೆ.';

  @override
  String get homeResume => 'ಮುಂದುವರಿಸಿ';

  @override
  String get homeResultReadyTitle => 'ನಿಮ್ಮ ಯೋಗಕ್ಷೇಮ ಪರಿಶೀಲನೆ ಸಿದ್ಧವಾಗಿದೆ';

  @override
  String get homeCompletedToday => 'ಇಂದು ಪೂರ್ಣಗೊಂಡಿದೆ';

  @override
  String get homeResultReadyBody =>
      'ಹೆಚ್ಚಿನ ಅಂಶಗಳು ಸಾಮಾನ್ಯ ಮಟ್ಟದಲ್ಲಿವೆ. ನಿದ್ರೆ ಮಾತ್ರ ಸ್ವಲ್ಪ ಗಮನ ಕೊಡಬೇಕಾದ ವಿಷಯವಾಗಿ ಕಾಣುತ್ತಿದೆ.';

  @override
  String get homeScreeningNotDiagnosis =>
      'ಇದು ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶ, ರೋಗನಿರ್ಣಯವಲ್ಲ.';

  @override
  String get homeViewResults => 'ಫಲಿತಾಂಶಗಳನ್ನು ನೋಡಿ';

  @override
  String get homeNoCatchUpTitle => 'ಹಿಂದಿನದನ್ನು ಸರಿದೂಗಿಸಬೇಕಿಲ್ಲ';

  @override
  String get homeNoCatchUpBody =>
      'ಸ್ವಲ್ಪ ಸಮಯವಾಗಿದೆ, ಪರವಾಗಿಲ್ಲ. ಏನೂ ಕಳೆದುಹೋಗಿಲ್ಲ. ಒಂದೇ ಒಂದು ನಿಮಿಷದಿಂದ ಆರಂಭಿಸಿ.';

  @override
  String get homeOneMinuteReset => 'ಒಂದು ನಿಮಿಷದ ರೀಸೆಟ್';

  @override
  String get homeLighterPlan => 'ಹಗುರ ಯೋಜನೆ';

  @override
  String get homeLighterPlanToast => 'ಇಂದಿಗೆ ಒಂದೇ ಚಿಕ್ಕ ಚಟುವಟಿಕೆ';

  @override
  String get homeReviewTitle => 'ತಜ್ಞರ ಅಭಿಪ್ರಾಯ ಸಹಾಯ ಮಾಡಬಹುದು';

  @override
  String get homeReviewBody =>
      'ನಿಮ್ಮ ಇತ್ತೀಚಿನ ಸ್ಕ್ರೀನಿಂಗ್ ಪ್ರಕಾರ, ಅರ್ಹ ತಜ್ಞರೊಂದಿಗೆ ವಿಷಯಗಳನ್ನು ಮಾತನಾಡುವುದು ಒಳ್ಳೆಯದಾಗಬಹುದು. ಇದು ಸಲಹೆ ಮಾತ್ರ, ರೋಗನಿರ್ಣಯವಲ್ಲ.';

  @override
  String get homeFindProfessional => 'ತಜ್ಞರನ್ನು ಹುಡುಕಿ';

  @override
  String get homeNotNow => 'ಈಗ ಬೇಡ';

  @override
  String get homeToday => 'ಇಂದು';

  @override
  String get homeTomorrow => 'ನಾಳೆ';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days ದಿನಗಳಲ್ಲಿ',
      one: '1 ದಿನದಲ್ಲಿ',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return 'ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್ · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return 'ವೀಡಿಯೊ ಸಮಾಲೋಚನೆ · $minutes ನಿಮಿಷ';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · ವೀಡಿಯೊ, $minutes ನಿಮಿಷ';
  }

  @override
  String get homeDetails => 'ವಿವರಗಳು';

  @override
  String get homeReschedule => 'ಸಮಯ ಬದಲಿಸಿ';

  @override
  String get homeJoinOpens =>
      'ಆರಂಭಕ್ಕೆ 10 ನಿಮಿಷ ಮುನ್ನ ಸೇರಲು ಅವಕಾಶ ತೆರೆಯುತ್ತದೆ.';

  @override
  String get homeAppointmentsEyebrow => 'ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ಗಳು';

  @override
  String get homeNothingBooked => 'ಏನೂ ಬುಕ್ ಆಗಿಲ್ಲ';

  @override
  String get homeNothingBookedBody =>
      'ಯಾರೊಂದಿಗಾದರೂ ಮಾತನಾಡಬೇಕೆನಿಸಿದಾಗ, ಇಲ್ಲಿ ಸಮಯ ಹುಡುಕಬಹುದು.';

  @override
  String get homeMoodQuestion => 'ಈಗ ನೀವು ಹೇಗಿದ್ದೀರಿ?';

  @override
  String get homeTapToCheckIn => 'ಚೆಕ್-ಇನ್ ಮಾಡಲು ಟ್ಯಾಪ್ ಮಾಡಿ';

  @override
  String homeCheckInSavedMood(String mood) {
    return 'ಚೆಕ್-ಇನ್ ಉಳಿಸಲಾಗಿದೆ · $mood';
  }

  @override
  String get homeAddDetail => 'ವಿವರ ಸೇರಿಸಿ';

  @override
  String get homeRoutineLoadError => 'ನಿಮ್ಮ ದಿನಚರಿ ಲೋಡ್ ಆಗಲಿಲ್ಲ';

  @override
  String get homeDailyPlan => 'ದೈನಂದಿನ ಚಟುವಟಿಕೆ ಯೋಜನೆ';

  @override
  String get homeTodaysRoutine => 'ಇಂದಿನ ದಿನಚರಿ';

  @override
  String homeDoneCount(int done, int total) {
    return '$total ರಲ್ಲಿ $done ಮುಗಿದಿದೆ';
  }

  @override
  String get homeSeeAll => 'ಎಲ್ಲಾ ನೋಡಿ';

  @override
  String get homeNothingPlanned => 'ಇಂದಿಗೆ ಏನೂ ಯೋಜಿಸಿಲ್ಲ. ವಿಶ್ರಾಂತಿಯೂ ಮುಖ್ಯ.';

  @override
  String homeRoutineMeta(String slot, int minutes) {
    return '$slot · $minutes ನಿಮಿಷ';
  }

  @override
  String homeRoutineMetaWeb(String slot, int minutes, String category) {
    return '$slot · $minutes ನಿಮಿಷ · $category';
  }

  @override
  String homeRoutineRowLabel(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String homeRoutineSkipped(String meta) {
    return '$meta · ಬಿಟ್ಟುಬಿಡಲಾಗಿದೆ';
  }

  @override
  String get homeReplaceOrSkip => 'ಬದಲಿಸಿ ಅಥವಾ ಬಿಡಿ';

  @override
  String get homeNotTodayTitle => 'ಇಂದು ಬೇಡವೇ?';

  @override
  String get homeSwapShorter => 'ಚಿಕ್ಕದಾದ ಯಾವುದಕ್ಕಾದರೂ ಬದಲಿಸಿ';

  @override
  String get homeSwappedToast => '3 ನಿಮಿಷದ ಗ್ರೌಂಡಿಂಗ್‌ಗೆ ಬದಲಿಸಲಾಗಿದೆ';

  @override
  String get homeSkipKeepWeek => 'ಇಂದಿಗೆ ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get homeSkippedToast => 'ಬಿಟ್ಟುಬಿಡಲಾಗಿದೆ. ಇದು ಸಂಪೂರ್ಣವಾಗಿ ಪರವಾಗಿಲ್ಲ.';

  @override
  String get homeTalkItThrough => 'ಮಾತನಾಡಿ ಹಗುರಾಗಿ';

  @override
  String get homeTalkPrompt => 'ಇದರ ಬಗ್ಗೆ ಮಾತನಾಡಲು ಬಯಸುವಿರಾ?';

  @override
  String get homeAiCompanion => 'AI ಒಡನಾಡಿ';

  @override
  String get homeHumanSupport => 'ಮಾನವ ಬೆಂಬಲ';

  @override
  String get homeAiNotClinician => 'AI · ವೈದ್ಯಕೀಯ ತಜ್ಞರಲ್ಲ';

  @override
  String get homeCompanionPrompt =>
      'ನಿಮ್ಮ ಮನಸ್ಸಿನಲ್ಲಿ ಏನೇ ಇದ್ದರೂ, ಇಲ್ಲಿ ನಿಮ್ಮದೇ ಮಾತುಗಳಲ್ಲಿ ಅದರ ಬಗ್ಗೆ ಮಾತನಾಡಬಹುದು.';

  @override
  String get homeContinueConversation => 'ಸಂಭಾಷಣೆ ಮುಂದುವರಿಸಿ';

  @override
  String get homeTalkByVoice => 'ಧ್ವನಿಯಲ್ಲಿ ಮಾತನಾಡಿ';

  @override
  String get homeMoodWeekFew =>
      'ನಿಮ್ಮ ವಾರದ ಚಿತ್ರಣ ಕಾಣಲು ಇನ್ನೂ ಕೆಲವು ದಿನ ಚೆಕ್-ಇನ್ ಮಾಡಿ.';

  @override
  String get homeMoodWeekSteady => 'ನೀವು ಚೆಕ್-ಇನ್ ಮಾಡಿದ ದಿನಗಳಲ್ಲಿ ಸ್ಥಿರವಾಗಿದೆ.';

  @override
  String homeMoodWeekRange(String low, String high) {
    return '$low ರಂದು ಅತಿ ಕಡಿಮೆ, $high ರಂದು ಅತಿ ಹೆಚ್ಚು.';
  }

  @override
  String get homeMoodMonthFew =>
      'ಇನ್ನೂ ಕೆಲವು ವಾರಗಳ ಚೆಕ್-ಇನ್‌ಗಳು ನಿಮ್ಮ ಟ್ರೆಂಡ್ ತೋರಿಸುತ್ತವೆ.';

  @override
  String get homeMoodMonthUp => 'ಕಳೆದ ಕೆಲವು ವಾರಗಳಲ್ಲಿ ನಿಧಾನವಾಗಿ ಮೇಲೇರುತ್ತಿದೆ.';

  @override
  String get homeMoodMonthDown => 'ಕೆಲವು ವಾರಗಳ ಹಿಂದಿಗಿಂತ ಸ್ವಲ್ಪ ಕಡಿಮೆ.';

  @override
  String get homeMoodMonthSteady =>
      'ಕಳೆದ ಕೆಲವು ವಾರಗಳಲ್ಲಿ ಹೆಚ್ಚುಕಡಿಮೆ ಸ್ಥಿರವಾಗಿದೆ.';

  @override
  String get homeMoodThisWeek => 'ಈ ವಾರದ ಮನಸ್ಥಿತಿ';

  @override
  String get homeMoodThisMonth => 'ಈ ತಿಂಗಳ ಮನಸ್ಥಿತಿ';

  @override
  String get homeRangeWeek => 'ವಾರ';

  @override
  String get homeRangeMonth => 'ತಿಂಗಳು';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title. $summary';
  }

  @override
  String get homeAssessmentSummary => 'ಮೌಲ್ಯಮಾಪನ ಸಾರಾಂಶ';

  @override
  String get homeMoodCheckTypical => 'ಮನಸ್ಥಿತಿ ಪರಿಶೀಲನೆ · ಸಾಮಾನ್ಯ ಮಟ್ಟ';

  @override
  String get homeTodayScreening => 'ಇಂದು · ಸ್ಕ್ರೀನಿಂಗ್, ರೋಗನಿರ್ಣಯವಲ್ಲ';

  @override
  String get homeResultTypicalLabel => 'ಫಲಿತಾಂಶ ಸಾಮಾನ್ಯ ಮಟ್ಟದಲ್ಲಿದೆ';

  @override
  String get homeWellbeingCheck => 'ಯೋಗಕ್ಷೇಮ ಪರಿಶೀಲನೆ';

  @override
  String get homeSleepThisWeek => 'ಈ ವಾರದ ನಿದ್ರೆ';

  @override
  String get homeSleep => 'ನಿದ್ರೆ';

  @override
  String get homeAverage => 'ಸರಾಸರಿ';

  @override
  String homeSleepChartLabel(String average) {
    return 'ನಿಮ್ಮ ಚೆಕ್-ಇನ್‌ಗಳಿಂದ, ಈ ವಾರ ಪ್ರತಿ ರಾತ್ರಿಯ ನಿದ್ರೆ. ಸರಾಸರಿ $average.';
  }

  @override
  String homeSleepLongest(String day) {
    return 'ನಿಮ್ಮ ಚೆಕ್-ಇನ್ ಉತ್ತರಗಳ ಪ್ರಕಾರ, $day ರಂದು ಅತಿ ಹೆಚ್ಚು.';
  }

  @override
  String get homeSleepEmpty =>
      'ನಿಮ್ಮ ರಾತ್ರಿಗಳನ್ನು ಇಲ್ಲಿ ನೋಡಲು ಚೆಕ್-ಇನ್‌ನಲ್ಲಿ ನಿದ್ರೆಯ ಪ್ರಶ್ನೆಗೆ ಉತ್ತರಿಸಿ.';

  @override
  String get homeSupportTitle => 'ಬೇಕೆನಿಸಿದಾಗ ಬೆಂಬಲ';

  @override
  String get homeSupportBody =>
      'ಈ ವಾರ ಸಮಯ ಇರುವ ಮನೋವೈದ್ಯರು, ಮನಶ್ಶಾಸ್ತ್ರಜ್ಞರು ಮತ್ತು ಕೌನ್ಸೆಲರ್‌ಗಳು.';

  @override
  String get homeNeedHelpNow => 'ಈಗಲೇ ಸಹಾಯ ಬೇಕೇ?';

  @override
  String homeContactEmergency(String crisisLine) {
    return 'ಸ್ಥಳೀಯ ತುರ್ತು ಸೇವೆಗಳನ್ನು ಅಥವಾ $crisisLine ಅನ್ನು ಸಂಪರ್ಕಿಸಿ.';
  }

  @override
  String get homeEyebrow => 'ಹೋಮ್';

  @override
  String get homeCheckInSubtitle =>
      'ನೀವು ಹೇಗಿದ್ದೀರಿ ಎಂದು ಗಮನಿಸಲು ಒಂದು ನಿಮಿಷ. ಮನಸ್ಥಿತಿ ಮಾತ್ರ ಅಗತ್ಯ; ಉಳಿದೆಲ್ಲವೂ ಐಚ್ಛಿಕ.';

  @override
  String get homeCancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get homeSaveCheckIn => 'ಚೆಕ್-ಇನ್ ಉಳಿಸಿ';

  @override
  String get homeScaleEnergyQuestion => 'ನಿಮ್ಮ ಶಕ್ತಿ ಹೇಗಿದೆ?';

  @override
  String get homeEnergyLow => 'ಕಡಿಮೆ';

  @override
  String get homeEnergySteady => 'ಸ್ಥಿರ';

  @override
  String get homeEnergyHigh => 'ಹೆಚ್ಚು';

  @override
  String get homeScaleSleepQuestion => 'ನಿನ್ನೆ ರಾತ್ರಿ ನಿದ್ರೆ ಹೇಗಿತ್ತು?';

  @override
  String get homeSleepPoorly => 'ಕಳಪೆ';

  @override
  String get homeSleepLightly => 'ಹಗುರ';

  @override
  String get homeSleepOkay => 'ಪರವಾಗಿಲ್ಲ';

  @override
  String get homeSleepWell => 'ಚೆನ್ನಾಗಿ';

  @override
  String get homeScaleStressQuestion => 'ಇಂದು ನಿಮಗೆ ಎಷ್ಟು ಒತ್ತಡ ಅನಿಸಿದೆ?';

  @override
  String get homeStressVeryLittle => 'ತುಂಬಾ ಕಡಿಮೆ';

  @override
  String get homeStressSome => 'ಸ್ವಲ್ಪ';

  @override
  String get homeStressQuiteALot => 'ಸಾಕಷ್ಟು';

  @override
  String get homeChooseOne => 'ಒಂದನ್ನು ಆರಿಸಿ';

  @override
  String get homeOptional => 'ಐಚ್ಛಿಕ';

  @override
  String get homeNoteLabel => 'ನೆನಪಿಟ್ಟುಕೊಳ್ಳಬೇಕಾದ ಏನಾದರೂ ಇದೆಯೇ? (ಐಚ್ಛಿಕ)';

  @override
  String get homeNoteHint => 'ಇಂದಿನ ಬಗ್ಗೆ ಒಂದು ಪದ ಅಥವಾ ಕೆಲವು ಸಾಲುಗಳು';

  @override
  String get homeNoteHelper => 'ಈ ಟಿಪ್ಪಣಿಯನ್ನು ನೀವು ಮಾತ್ರ ನೋಡಬಹುದು.';

  @override
  String get homeCheckInPrivacy =>
      'ಚೆಕ್-ಇನ್‌ಗಳು ಕಾಲಕ್ರಮೇಣ ಮಾದರಿಗಳನ್ನು ಗಮನಿಸಲು ಸಹಾಯ ಮಾಡುತ್ತವೆ. ಇವು ನಿಮಗೆ ಮಾತ್ರ ಖಾಸಗಿ ಮತ್ತು ರೋಗನಿರ್ಣಯವಲ್ಲ. ಬೇಕಾದುದನ್ನು ಬಿಟ್ಟುಬಿಡಿ.';

  @override
  String get homeSupportSheetTitle => 'ನೀವು ಇದನ್ನು ಒಬ್ಬರೇ ಎದುರಿಸಬೇಕಿಲ್ಲ';

  @override
  String get homeSupportSheetBody =>
      'ನಿಮ್ಮ ಚೆಕ್-ಇನ್ ಉಳಿಸಲಾಗಿದೆ. ನೀವು ಬರೆದದ್ದು ತುಂಬಾ ಕಷ್ಟಕರವಾಗಿ ಕಾಣುತ್ತಿದೆ. ನಿಮಗೆ ನೀವೇ ಹಾನಿ ಮಾಡಿಕೊಳ್ಳುವ ಯೋಚನೆಗಳ ಮೇಲೆ ಕ್ರಮ ತೆಗೆದುಕೊಳ್ಳಬಹುದು ಎನಿಸಿದರೆ, ಅಥವಾ ಈಗ ನೀವು ಸುರಕ್ಷಿತವಾಗಿಲ್ಲದಿದ್ದರೆ, ದಯವಿಟ್ಟು ಈಗಲೇ ಯಾರೊಂದಿಗಾದರೂ ಮಾತನಾಡಿ.';

  @override
  String get homeCall => 'ಕರೆ ಮಾಡಿ';

  @override
  String get homeMoreHelp => 'ತಕ್ಷಣ ಸಹಾಯ ಪಡೆಯಲು ಇನ್ನಷ್ಟು ದಾರಿಗಳು';

  @override
  String get homeBackToHome => 'ಹೋಮ್‌ಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get homeNotEmergency =>
      'Mettafy ತುರ್ತು ಸೇವೆಯಲ್ಲ ಮತ್ತು ಚೆಕ್-ಇನ್‌ಗಳನ್ನು ಗಮನಿಸುವುದಿಲ್ಲ.';

  @override
  String get homeConnectionError => 'ನಿಮ್ಮ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get homeMarkAllRead => 'ಎಲ್ಲವನ್ನೂ ಓದಿದೆ ಎಂದು ಗುರುತಿಸಿ';

  @override
  String get homeNotificationSettings => 'ಅಧಿಸೂಚನೆ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get homeNotificationsNew => 'ಹೊಸದು';

  @override
  String get homeNotificationsEarlier => 'ಹಿಂದಿನವು';

  @override
  String get homeAllCaughtUpSentence => 'ನೀವು ಎಲ್ಲವನ್ನೂ ನೋಡಿದ್ದೀರಿ.';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ನೀವು ಕೊನೆಯ ಬಾರಿ ನೋಡಿದ ನಂತರ $count ಹೊಸವು.',
      one: 'ನೀವು ಕೊನೆಯ ಬಾರಿ ನೋಡಿದ ನಂತರ 1 ಹೊಸದು.',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title. $body. $when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return 'ಓದಿಲ್ಲ. $title. $body. $when';
  }

  @override
  String get homeNotificationPrivacy =>
      'ಅಧಿಸೂಚನೆಗಳು ನಿಮ್ಮ ಲಾಕ್ ಸ್ಕ್ರೀನ್‌ನಲ್ಲಿ ಫಲಿತಾಂಶಗಳು, ತಜ್ಞರ ಹೆಸರುಗಳು ಅಥವಾ ಸಂಭಾಷಣೆಯ ಪಠ್ಯವನ್ನು ಎಂದಿಗೂ ತೋರಿಸುವುದಿಲ್ಲ.';

  @override
  String get homeFilterAll => 'ಎಲ್ಲಾ';

  @override
  String get homeFilterUnread => 'ಓದದವು';

  @override
  String homeFilterUnreadCount(int count) {
    return 'ಓದದವು · $count';
  }

  @override
  String get homeAllCaughtUp => 'ನೀವು ಎಲ್ಲವನ್ನೂ ನೋಡಿದ್ದೀರಿ';

  @override
  String get homeAllCaughtUpBody =>
      'ಹೊಸ ಜ್ಞಾಪನೆಗಳು ಮತ್ತು ಅಪ್‌ಡೇಟ್‌ಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String get homeNothingHereYet => 'ಇಲ್ಲಿ ಇನ್ನೂ ಏನೂ ಇಲ್ಲ';

  @override
  String get homeNothingHereYetBody =>
      'ಜ್ಞಾಪನೆಗಳು, ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್ ಅಪ್‌ಡೇಟ್‌ಗಳು ಮತ್ತು ನಿಮ್ಮ ವಾರದ ವಿಮರ್ಶೆ ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String get homeShowAll => 'ಎಲ್ಲಾ ತೋರಿಸಿ';

  @override
  String get homeNotificationsLoadError =>
      'ನಿಮ್ಮ ಅಧಿಸೂಚನೆಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ಆಗಲಿಲ್ಲ';

  @override
  String get homeJustNow => 'ಈಗಷ್ಟೇ';

  @override
  String homeMinutesAgo(int minutes) {
    return '$minutes ನಿಮಿಷದ ಹಿಂದೆ';
  }

  @override
  String homeHoursAgo(int hours) {
    return '$hours ಗಂಟೆ ಹಿಂದೆ';
  }

  @override
  String get homeYesterday => 'ನಿನ್ನೆ';

  @override
  String get homeSkyNoteWaiting =>
      'ನಿನ್ನೆ ರಾತ್ರಿ ನೀವು ನಿಮಗಾಗಿ ಬರೆದ ಟಿಪ್ಪಣಿ ಕೆಳಗೆ ನಿಮಗಾಗಿ ಕಾಯುತ್ತಿದೆ.';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes ನಿಮಿಷ',
      one: '1 ನಿಮಿಷ',
    );
    return 'ಈ ವಾರ $_temp0 ಅಭ್ಯಾಸ. ಪ್ರತಿಯೊಂದೂ ಕೂಡುತ್ತಾ ಹೋಗುತ್ತದೆ.';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ದಿನ',
      one: '1 ದಿನ',
    );
    return 'ಈ ವಾರ ನೀವು $_temp0 ಚೆಕ್-ಇನ್ ಮಾಡಿದ್ದೀರಿ.';
  }

  @override
  String get homeSkyFresh => 'ಇಂದು ಒಂದು ಸಣ್ಣ ಹೆಜ್ಜೆ ಸಾಕು.';

  @override
  String get homeSkyCaredToday =>
      'ಇಂದು ನೀವು ನಿಮಗಾಗಿ ಈಗಾಗಲೇ ಸಮಯ ಮಾಡಿಕೊಂಡಿದ್ದೀರಿ.';

  @override
  String get homeMoodReplyLow =>
      'ಹೇಳಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದ. ಇಂದಿನ ದಿನವನ್ನು ಸಣ್ಣದಾಗಿ, ಮೃದುವಾಗಿ ಇಟ್ಟುಕೊಳ್ಳೋಣ.';

  @override
  String get homeMoodReplyOkay =>
      'ಚೆಕ್-ಇನ್ ಮಾಡಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದ. ನಿಮಗಾಗಿ ಸ್ಥಿರವಾದ ಒಂದು ಇಲ್ಲಿದೆ.';

  @override
  String get homeMoodReplyHigh =>
      'ಬಹಳ ಚೆನ್ನಾಗಿದೆ. ಆ ಭಾವನೆ ಇನ್ನಷ್ಟು ಉಳಿಯುವಂತೆ ಮಾಡೋಣ.';

  @override
  String get homeSupportStripTitle => 'ಯಾರೊಂದಿಗಾದರೂ ಮಾತನಾಡಬೇಕೇ?';

  @override
  String get homeSupportStripBody =>
      'ಉಚಿತ, ಗೋಪ್ಯ ಬೆಂಬಲ ಯಾವಾಗ ಬೇಕಾದರೂ ಸಿಗುತ್ತದೆ.';

  @override
  String get homeSupportStripAction => 'ಬೆಂಬಲ';

  @override
  String get homeMomentEyebrow => 'ಇಂದಿನ ನಿಮ್ಮ ಕ್ಷಣ';

  @override
  String get homeMomentWhyLow =>
      'ಮನಸ್ಸು ಭಾರವೆನಿಸಿದಾಗ, ಸಣ್ಣದಾಗಿ ಮತ್ತು ಸ್ಥಿರವಾಗಿ. ಇದರಲ್ಲಿ ಸರಿ-ತಪ್ಪು ಎಂಬುದಿಲ್ಲ.';

  @override
  String get homeMomentWhyHigh =>
      'ನಿಂತು ಗಮನಿಸಿದಾಗ ಒಳ್ಳೆಯ ಕ್ಷಣಗಳು ಹೆಚ್ಚು ಹೊತ್ತು ಉಳಿಯುತ್ತವೆ.';

  @override
  String get homeMomentDone =>
      'ಇಂದಿಗೆ ಆಯಿತು. ಇದಕ್ಕಿಂತ ಹೆಚ್ಚಿನದು ಏನಿದ್ದರೂ ಅದು ಬೋನಸ್.';

  @override
  String get homeMomentBegin => 'ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get homeMomentOtherIdeas => 'ಇನ್ನಷ್ಟು ಆಲೋಚನೆಗಳು';

  @override
  String get homeMomentFewerIdeas => 'ಕಡಿಮೆ ಆಲೋಚನೆಗಳು';

  @override
  String get homeMomentOrIfYouPrefer => 'ಅಥವಾ, ನಿಮಗೆ ಇಷ್ಟವಾದರೆ';

  @override
  String get homeMomentAllDone =>
      'ಇಂದಿನ ಯೋಜನೆ ಮುಗಿಯಿತು. ಇದಕ್ಕಿಂತ ಹೆಚ್ಚಿನದು ಏನಿದ್ದರೂ ಅದು ಬೋನಸ್.';

  @override
  String get homeMomentExplore => 'ಅಭ್ಯಾಸಗಳನ್ನು ನೋಡಿ';

  @override
  String get homeSkyTitle => 'ನಿಮ್ಮ ಆಕಾಶ';

  @override
  String get homeSkyStay => 'ನಕ್ಷತ್ರಗಳು ಉಳಿಯುತ್ತವೆ. ಯಾವಾಗಲೂ.';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಇಲ್ಲಿಯವರೆಗೆ ಕಾಳಜಿಯ $count ಕ್ಷಣಗಳು',
      one: 'ಇಲ್ಲಿಯವರೆಗೆ ಕಾಳಜಿಯ 1 ಕ್ಷಣ',
      zero: 'ನಿಮ್ಮ ಮೊದಲ ನಕ್ಷತ್ರ ಒಂದೇ ಕ್ಷಣದ ದೂರದಲ್ಲಿದೆ',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return 'ಪ್ರತಿ ಅಭ್ಯಾಸ ಮತ್ತು ಚೆಕ್-ಇನ್ ಒಂದು ನಕ್ಷತ್ರವನ್ನು ಸೇರಿಸುತ್ತದೆ. $next ನಕ್ಷತ್ರಗಳಾದಾಗ ಹೊಸ ನಕ್ಷತ್ರಪುಂಜ ರೂಪುಗೊಳ್ಳುತ್ತದೆ.';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ನಕ್ಷತ್ರಗಳು',
      one: '1 ನಕ್ಷತ್ರ',
    );
    return '$_temp0, ಕಾಳಜಿಯ ಪ್ರತಿ ಕ್ಷಣಕ್ಕೆ ಒಂದು';
  }

  @override
  String get homeFollowEyebrow => 'ಹಿಂದಿನ ಮಾತನ್ನು ಮುಂದುವರಿಸುತ್ತಾ';

  @override
  String get homeFollowBetter => 'ಅಂದುಕೊಂಡಿದ್ದಕ್ಕಿಂತ ಚೆನ್ನಾಗಿತ್ತು';

  @override
  String get homeFollowStill => 'ಇನ್ನೂ ಮನಸ್ಸಿನಲ್ಲಿದೆ';

  @override
  String get homeFollowTalk => 'ಇದರ ಬಗ್ಗೆ ಮಾತನಾಡೋಣ';

  @override
  String get homeFollowBetterReply =>
      'ಭಯಪಟ್ಟಿದ್ದಕ್ಕಿಂತ ಚೆನ್ನಾಗಿ ನಡೆದದ್ದು ಸಂತೋಷದ ವಿಷಯ. ಮುಂದಿನ ಸಲಕ್ಕೆ ನೆನಪಿಡುವಂಥದ್ದು.';

  @override
  String get homeFollowStillReply =>
      'ಪರವಾಗಿಲ್ಲ. ಕೆಲವು ನಿಮಿಷ ಅದನ್ನು ಪಕ್ಕಕ್ಕಿಡುವುದು ಸಹಾಯ ಮಾಡಬಹುದು, ಅಥವಾ ನಾವು ಅದರ ಬಗ್ಗೆ ಮಾತನಾಡಬಹುದು.';

  @override
  String get homePatternEyebrow => 'ನಿಮ್ಮ ಪ್ಯಾಟರ್ನ್ ರೂಪುಗೊಳ್ಳುತ್ತಿದೆ';

  @override
  String get homePatternBadge =>
      'ನಿಮಗೆ ಯಾವುದು ಹೆಚ್ಚು ಸಹಾಯ ಮಾಡುತ್ತದೆ · ಶೀಘ್ರದಲ್ಲೇ';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಚೆಕ್-ಇನ್‌ಗಳು',
      one: 'ಒಂದು ಚೆಕ್-ಇನ್',
    );
    return 'ಇನ್ನೂ $_temp0 ಆದರೆ ನಿಮ್ಮ ಮೊದಲ ಪ್ಯಾಟರ್ನ್ ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತದೆ, ಉದಾಹರಣೆಗೆ ಯಾವ ಅಭ್ಯಾಸ ನಿಮ್ಮ ಸಂಜೆಗಳನ್ನು ಹಗುರಾಗಿಸುತ್ತದೆ ಎಂದು.';
  }

  @override
  String get homePatternReadyTitle => 'ನಿಮ್ಮ ಮೊದಲ ಪ್ಯಾಟರ್ನ್ ಸಿದ್ಧವಾಗಿದೆ';

  @override
  String get homePatternReadyBody =>
      'ನಿಮ್ಮದೇ ಚೆಕ್-ಇನ್‌ಗಳಿಂದ, ನಿಮ್ಮ ದಿನಗಳನ್ನು ಸಾಮಾನ್ಯವಾಗಿ ಯಾವುದು ಹಗುರಾಗಿಸುತ್ತದೆ ಎಂದು ನೋಡಿ.';

  @override
  String get homeThoughtEyebrow => 'ಇಂದಿನ ಆಲೋಚನೆ';

  @override
  String get homeThoughtAnother => 'ಇನ್ನೊಂದು ಆಲೋಚನೆ';

  @override
  String get homeThought1Head => 'ಹೆಸರು ಕೊಟ್ಟರೆ, ನಿಭಾಯಿಸುವುದು ಸುಲಭ.';

  @override
  String get homeThought1Body =>
      'ಒಂದು ಭಾವನೆಯನ್ನು ಮಾತಿನಲ್ಲಿ ಹೇಳಿದರೆ ಅದು ಸ್ವಲ್ಪ ಚಿಕ್ಕದಾಗಿ ಅನಿಸಬಹುದು.';

  @override
  String get homeThought2Head => 'ವಿಶ್ರಾಂತಿಯೂ ಕೆಲಸದ ಒಂದು ಭಾಗ.';

  @override
  String get homeThought2Body => 'ಈಗ ಸ್ವಲ್ಪ ನಿಲ್ಲುವುದೇ ಮುಂದೆ ಸಾಗುತ್ತಿರಲು ದಾರಿ.';

  @override
  String get homeThought3Head => 'ನಿಮ್ಮ ಉಸಿರು ಯಾವಾಗಲೂ ನಿಮ್ಮೊಂದಿಗಿದೆ.';

  @override
  String get homeThought3Body =>
      'ನಿಧಾನವಾಗಿ ಉಸಿರು ಬಿಡುವುದರಿಂದ ದೇಹ ಶಾಂತವಾಗುತ್ತದೆ.';

  @override
  String get homeThought4Head => 'ಸಣ್ಣದೂ ಲೆಕ್ಕಕ್ಕೆ ಬರುತ್ತದೆ.';

  @override
  String get homeThought4Body => 'ನಿಮಗಾಗಿ ಎರಡು ನಿಮಿಷದ ಕಾಳಜಿಯೂ ಕಾಳಜಿಯೇ.';

  @override
  String get homeThought5Head => 'ಭಾವನೆಗಳು ಅತಿಥಿಗಳು.';

  @override
  String get homeThought5Body =>
      'ಅವು ಬರುತ್ತವೆ, ಸ್ವಲ್ಪ ಹೊತ್ತು ಇರುತ್ತವೆ, ಆಮೇಲೆ ಹೊರಟುಹೋಗುತ್ತವೆ.';

  @override
  String get homeThought6Head => 'ನಿಮಗೆ ನೀವೇ ಸ್ನೇಹಿತರಾಗಿ.';

  @override
  String get homeThought6Body =>
      'ನಿಮ್ಮಂಥದೇ ದಿನ ಕಳೆದ ಸ್ನೇಹಿತರಿಗೆ ನೀವು ಏನು ಹೇಳುತ್ತೀರಿ? ಅದನ್ನೇ ನಿಮಗೆ ಹೇಳಿಕೊಂಡು ನೋಡಿ.';

  @override
  String get homeThought7Head => 'ಒಂದು ಒಳ್ಳೆಯ ವಿಷಯವನ್ನು ಗಮನಿಸಿ.';

  @override
  String get homeThought7Body =>
      'ಅದು ದೊಡ್ಡದಾಗಿರಬೇಕಿಲ್ಲ. ಒಂದು ಬಿಸಿ ಕಪ್, ಒಂದು ಪ್ರೀತಿಯ ಮಾತು, ಸ್ವಲ್ಪ ಆಕಾಶ.';

  @override
  String get homeNoteEyebrowWrite => 'ನಾಳೆಯ ನಿಮಗಾಗಿ ಒಂದು ಟಿಪ್ಪಣಿ';

  @override
  String get homeNoteEyebrowRead => 'ನಿನ್ನೆ ರಾತ್ರಿಯ ಒಂದು ಟಿಪ್ಪಣಿ';

  @override
  String get homeNotePrompt => 'ಬೆಳಗ್ಗೆಗಾಗಿ ಒಂದು ಪ್ರೀತಿಯ ಸಾಲನ್ನು ಬರೆದಿಡಿ';

  @override
  String get homeTomorrowNoteHint =>
      'ಇಂದಿನ ದಿನವನ್ನು ನೀವು ನಿಭಾಯಿಸಿದಿರಿ. ನಿಧಾನವಾಗಿ ಸಾಗಿ.';

  @override
  String get homeNoteSave => 'ನಾಳೆಗಾಗಿ ಇಡಿ';

  @override
  String get homeNoteSaved =>
      'ಉಳಿಸಲಾಗಿದೆ. ನೀವು ಎದ್ದಾಗ ಇದು ನಿಮಗಾಗಿ ಕಾಯುತ್ತಿರುತ್ತದೆ.';

  @override
  String get homeNoteChange => 'ಹೊಸದನ್ನು ಬರೆಯಿರಿ';

  @override
  String homeNoteWritten(String time) {
    return 'ನೀವು $timeಕ್ಕೆ ಬರೆದದ್ದು';
  }

  @override
  String get homeNoteNotSaved =>
      'ನಿಮ್ಮ ಟಿಪ್ಪಣಿ ಉಳಿಸಲಾಗಲಿಲ್ಲ. ದಯವಿಟ್ಟು ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get homeRhythmTitle => 'ಮೃದುವಾದ ಚೆಕ್-ಇನ್ ಯಾವಾಗ ಬೇಕು?';

  @override
  String get homeRhythmBody =>
      'ನೀವು ಆರಿಸಿದ ಸಮಯದಲ್ಲಿ ಮಾತ್ರ, ದಿನಕ್ಕೆ ಎರಡು ಬಾರಿಗಿಂತ ಹೆಚ್ಚು ಎಂದೂ ಇಲ್ಲ. ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಯಾವಾಗ ಬೇಕಾದರೂ ಬದಲಾಯಿಸಬಹುದು.';

  @override
  String get homeRhythmMornings => 'ಬೆಳಗ್ಗೆ';

  @override
  String get homeRhythmEvenings => 'ಸಂಜೆ';

  @override
  String get homeRhythmBoth => 'ಎರಡೂ';

  @override
  String get homeRhythmNotNow => 'ಈಗ ಬೇಡ';

  @override
  String get homeRhythmSaved =>
      'ಆಯಿತು. ಸಮಯವನ್ನು ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಯಾವಾಗ ಬೇಕಾದರೂ ಬದಲಾಯಿಸಬಹುದು.';

  @override
  String get homeRhythmOff =>
      'ಚೆಕ್-ಇನ್‌ಗಳಿಲ್ಲ. ನೀವು ಯಾವಾಗ ತೆರೆದರೂ Mettafy ಇಲ್ಲೇ ಇರುತ್ತದೆ.';

  @override
  String homeCompany(int count) {
    return 'ಕಳೆದ ಒಂದು ಗಂಟೆಯಲ್ಲಿ $count ಜನರು Mettafy ಜೊತೆ ಶಾಂತ ಕ್ಷಣವೊಂದನ್ನು ಕಳೆದರು';
  }

  @override
  String get homeWeekMoodDays => 'ನೀವು ಚೆಕ್-ಇನ್ ಮಾಡಿದ ದಿನಗಳ ಮನಸ್ಥಿತಿ';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day: $mood';
  }

  @override
  String get homeWeekNoCheckIn => 'ಚೆಕ್-ಇನ್ ಇಲ್ಲ';

  @override
  String homeTomorrowEyebrow(String day) {
    return 'ನಾಳೆ · $day';
  }

  @override
  String get homeTomorrowWaits => 'ನೀವು ಸಿದ್ಧರಾದಾಗ ಇದು ಇಲ್ಲೇ ಇರುತ್ತದೆ.';

  @override
  String get insRangeWeek => 'ವಾರ';

  @override
  String get insRangeMonth => 'ತಿಂಗಳು';

  @override
  String get insRangeQuarter => '3 ತಿಂಗಳು';

  @override
  String get insRangeWeekPhrase => 'ಈ ವಾರ';

  @override
  String get insRangeMonthPhrase => 'ಕಳೆದ ನಾಲ್ಕು ವಾರಗಳು';

  @override
  String get insRangeQuarterPhrase => 'ಕಳೆದ ಮೂರು ತಿಂಗಳುಗಳು';

  @override
  String insPeriod(String start, String end) {
    return '$start ರಿಂದ $end';
  }

  @override
  String get insMetricMood => 'ಮನಸ್ಥಿತಿ';

  @override
  String get insMetricSleep => 'ನಿದ್ರೆ';

  @override
  String get insMetricStress => 'ಒತ್ತಡ';

  @override
  String get insMetricEnergy => 'ಶಕ್ತಿ';

  @override
  String get insMetricPractice => 'ಅಭ್ಯಾಸ';

  @override
  String get insMetricCheckins => 'ಚೆಕ್-ಇನ್‌ಗಳು';

  @override
  String get insLegendMood => 'ಮನಸ್ಥಿತಿ, ಸ್ವಯಂ ಮೌಲ್ಯಮಾಪನ';

  @override
  String get insLegendSleep => 'ನಿದ್ರೆ, ಗಂಟೆಗಳು (ಅಂದಾಜು)';

  @override
  String get insLegendStress => 'ಒತ್ತಡ, ಸ್ವಯಂ ಮೌಲ್ಯಮಾಪನ';

  @override
  String get insLegendEnergy => 'ಶಕ್ತಿ, ಸ್ವಯಂ ಮೌಲ್ಯಮಾಪನ';

  @override
  String get insLegendPractice => 'ಅಭ್ಯಾಸ, ನಿಮಿಷಗಳು';

  @override
  String get insLegendCheckins => 'ಚೆಕ್-ಇನ್‌ಗಳು';

  @override
  String insMinutes(int count) {
    return '$count ನಿಮಿಷ';
  }

  @override
  String get insCheckedIn => 'ಚೆಕ್-ಇನ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String get insNoCheckIn => 'ಚೆಕ್-ಇನ್ ಇಲ್ಲ';

  @override
  String insDaysOfTotal(int count, int total) {
    return '$total ರಲ್ಲಿ $count ದಿನ';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$total ರಲ್ಲಿ $count';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return '$hours ಗಂ $minutes ನಿ';
  }

  @override
  String get insYouAddedNote => 'ನೀವು ಟಿಪ್ಪಣಿ ಸೇರಿಸಿದ್ದೀರಿ.';

  @override
  String get insUsualForming => 'ನಿಮ್ಮ ಸಾಮಾನ್ಯ ಮಟ್ಟ ಇನ್ನೂ ರೂಪುಗೊಳ್ಳುತ್ತಿದೆ.';

  @override
  String insUsualClose(String value) {
    return 'ನಿಮ್ಮ ಸಾಮಾನ್ಯ ಮಟ್ಟಕ್ಕೆ ಹತ್ತಿರ ($value).';
  }

  @override
  String insUsualLower(String value) {
    return 'ನಿಮ್ಮ ಸಾಮಾನ್ಯ ಮಟ್ಟಕ್ಕಿಂತ ಸ್ವಲ್ಪ ಕಡಿಮೆ ($value).';
  }

  @override
  String insUsualHigher(String value) {
    return 'ನಿಮ್ಮ ಸಾಮಾನ್ಯ ಮಟ್ಟಕ್ಕಿಂತ ಸ್ವಲ್ಪ ಹೆಚ್ಚು ($value).';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric · $range: ಯಾವುದೇ ನಮೂದುಗಳಿಲ್ಲ.';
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
    return '$metric · $range. ಅತಿ ಕಡಿಮೆ $low ($lowDay), ಅತಿ ಹೆಚ್ಚು $high ($highDay). $baseline';
  }

  @override
  String insChartEvent(String day, String note) {
    return '$day, $note';
  }

  @override
  String insChartWithMarkers(String summary, String markers) {
    return '$summary ಗುರುತಿಸಿದವು: $markers';
  }

  @override
  String get insSeeTrend => 'ಟ್ರೆಂಡ್ ನೋಡಿ';

  @override
  String get insFindProfessional => 'ತಜ್ಞರನ್ನು ಹುಡುಕಿ';

  @override
  String get insSignInToContinue => 'ಮುಂದುವರಿಸಲು ಸೈನ್ ಇನ್ ಮಾಡಿ';

  @override
  String get insStateReady => 'ಡೇಟಾದೊಂದಿಗೆ ಅವಲೋಕನ';

  @override
  String get insStateLoading => 'ಲೋಡ್ ಆಗುತ್ತಿದೆ';

  @override
  String get insStateEmpty => 'ಖಾಲಿ · ಇನ್ನೂ ಚೆಕ್-ಇನ್‌ಗಳಿಲ್ಲ';

  @override
  String get insStateInsufficient =>
      'ಮೂಲಮಟ್ಟ ರೂಪುಗೊಳ್ಳುತ್ತಿದೆ · 3 ಕ್ಕಿಂತ ಕಡಿಮೆ ಚೆಕ್-ಇನ್‌ಗಳು';

  @override
  String get insStateConsent => 'ಟ್ರೆಂಡ್‌ಗಳಿಗೆ ಸಮ್ಮತಿ ಬೇಕು';

  @override
  String get insStateUpgrade => 'Mettafy Pro ಬೇಕು · 3 ತಿಂಗಳ ನೋಟ';

  @override
  String get insStateError => 'ದೋಷ';

  @override
  String get insSectionMoodStress => 'ಮನಸ್ಥಿತಿ ಮತ್ತು ಒತ್ತಡ';

  @override
  String get insSectionMoodStressDesc =>
      'ಸರಾಸರಿಗಳು ಮತ್ತು ನೀವು ಎಷ್ಟು ದಿನ ಟಿಪ್ಪಣಿ ಸೇರಿಸಿದ್ದೀರಿ (ಟಿಪ್ಪಣಿ ಎಂದಿಗೂ ಅಲ್ಲ)';

  @override
  String get insSectionSleep => 'ನಿದ್ರೆ';

  @override
  String get insSectionSleepDesc =>
      'ಸರಾಸರಿ ಗಂಟೆಗಳು ಮತ್ತು ನಿಮ್ಮ ಸಾಮಾನ್ಯಕ್ಕಿಂತ ಕಡಿಮೆ ಇದ್ದ ರಾತ್ರಿಗಳು';

  @override
  String get insSectionPractice => 'ಅಭ್ಯಾಸ ಮತ್ತು ದಿನಚರಿ';

  @override
  String get insSectionPracticeDesc => 'ಸೆಷನ್‌ಗಳು ಮತ್ತು ನಿಮಿಷಗಳು';

  @override
  String get insSectionCheckins => 'ಚೆಕ್-ಇನ್ ನಿಯಮಿತತೆ';

  @override
  String get insSectionCheckinsDesc => 'ನೀವು ಎಷ್ಟು ದಿನ ಚೆಕ್-ಇನ್ ಮಾಡಿದ್ದೀರಿ';

  @override
  String get insSectionNotes => 'ನಿಮ್ಮ ಚೆಕ್-ಇನ್ ಟಿಪ್ಪಣಿಗಳು';

  @override
  String get insSectionNotesDesc =>
      'ಡೀಫಾಲ್ಟ್ ಆಗಿ ಆಫ್. ನೀವು ಸೇರಿಸದ ಹೊರತು ಟಿಪ್ಪಣಿಗಳು ಖಾಸಗಿಯಾಗಿರುತ್ತವೆ';

  @override
  String get insSectionScreenings => 'ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶಗಳು';

  @override
  String get insSectionScreeningsDesc =>
      'ಇತ್ತೀಚಿನ ಫಲಿತಾಂಶಗಳು ಮಾತ್ರ. ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶ, ರೋಗನಿರ್ಣಯವಲ್ಲ';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary $metric ಜೊತೆ ಹೋಲಿಸಿದರೆ: $reading';
  }

  @override
  String get insLegendUsualRange => 'ನಿಮ್ಮ ಸಾಮಾನ್ಯ ಮಟ್ಟ';

  @override
  String get insLegendNoted => 'ನೀವು ಗುರುತಿಸಿದ್ದು';

  @override
  String get insTableUsualForming => 'ಸಾಮಾನ್ಯ ಮಟ್ಟ ಇನ್ನೂ ರೂಪುಗೊಳ್ಳುತ್ತಿದೆ';

  @override
  String get insTableNearUsual => 'ಸಾಮಾನ್ಯಕ್ಕೆ ಹತ್ತಿರ';

  @override
  String get insTableAboveUsual => 'ಸಾಮಾನ್ಯಕ್ಕಿಂತ ಹೆಚ್ಚು';

  @override
  String get insTableBelowUsual => 'ಸಾಮಾನ್ಯಕ್ಕಿಂತ ಕಡಿಮೆ';

  @override
  String get insTableDay => 'ದಿನ';

  @override
  String get insTableDate => 'ದಿನಾಂಕ';

  @override
  String get insTableCompared => 'ಸಾಮಾನ್ಯದೊಂದಿಗೆ ಹೋಲಿಕೆ';

  @override
  String get insTableNoEntry => 'ನಮೂದು ಇಲ್ಲ';

  @override
  String get insTableNotEstimated => 'ಅಂದಾಜಿಸಿಲ್ಲ';

  @override
  String get insTimeRange => 'ಸಮಯದ ವ್ಯಾಪ್ತಿ';

  @override
  String get insCaptionWeek => 'ಈ ವಾರ';

  @override
  String get insCaptionMonth => 'ಕಳೆದ 4 ವಾರಗಳು';

  @override
  String get insCaptionQuarter => 'ಕಳೆದ 3 ತಿಂಗಳುಗಳು';

  @override
  String insOpenTrend(String metric) {
    return '$metric, ವಿವರವಾದ ಟ್ರೆಂಡ್ ತೆರೆಯಿರಿ';
  }

  @override
  String insCheckinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಚೆಕ್-ಇನ್‌ಗಳು',
      one: '1 ಚೆಕ್-ಇನ್',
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
    return 'ಸಾಮಾನ್ಯ ಮಟ್ಟ ರೂಪುಗೊಳ್ಳುತ್ತಿದೆ · $progress';
  }

  @override
  String get insHeatLess => 'ಕಡಿಮೆ';

  @override
  String get insHeatMoreMinutes => 'ಹೆಚ್ಚು ನಿಮಿಷಗಳು';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return 'ಕಳೆದ $total ದಿನಗಳಲ್ಲಿ $days ದಿನ ಅಭ್ಯಾಸ';
  }

  @override
  String get insCheckinConsistency => 'ಚೆಕ್-ಇನ್ ನಿಯಮಿತತೆ';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return 'ಕಳೆದ $total ದಿನಗಳಲ್ಲಿ $days ದಿನ ಚೆಕ್-ಇನ್ ಮಾಡಲಾಗಿದೆ';
  }

  @override
  String get insMissedDaysNote =>
      'ಕೆಲವು ದಿನ ತಪ್ಪಿದರೆ ಪರವಾಗಿಲ್ಲ. ಟ್ರೆಂಡ್‌ಗಳು ಇರುವುದನ್ನು ಮಾತ್ರ ಬಳಸುತ್ತವೆ, ಖಾಲಿ ಜಾಗಗಳನ್ನು ಅಂದಾಜುಗಳಿಂದ ಎಂದಿಗೂ ತುಂಬುವುದಿಲ್ಲ.';

  @override
  String get insPersonalGoals => 'ವೈಯಕ್ತಿಕ ಗುರಿಗಳು';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title: $caption';
  }

  @override
  String get insHowWorkedOut => 'ಇದನ್ನು ಹೇಗೆ ಲೆಕ್ಕ ಹಾಕಲಾಯಿತು';

  @override
  String get insHideHowWorkedOut =>
      'ಇದನ್ನು ಹೇಗೆ ಲೆಕ್ಕ ಹಾಕಲಾಯಿತು ಎಂಬುದನ್ನು ಮರೆಮಾಡಿ';

  @override
  String get insFactUsed => 'ಏನನ್ನು ಬಳಸಿದೆ';

  @override
  String get insFactWhen => 'ಯಾವಾಗ';

  @override
  String get insFactMayMean => 'ಇದರ ಅರ್ಥ ಏನಿರಬಹುದು';

  @override
  String get insFactCannotTell => 'ಇದು ಏನನ್ನು ಹೇಳಲಾರದು';

  @override
  String get insNotNow => 'ಈಗ ಬೇಡ';

  @override
  String get insReviewPromptNote =>
      'ಇದು ಸಲಹೆ, ರೋಗನಿರ್ಣಯವಲ್ಲ. ನೀವು ಆರಿಸದ ಹೊರತು ಏನನ್ನೂ ಹಂಚಿಕೊಳ್ಳುವುದಿಲ್ಲ.';

  @override
  String get insInsufficientTitle => 'ಟ್ರೆಂಡ್‌ಗೆ ಇನ್ನೂ ಸ್ವಲ್ಪವೇ ಬಾಕಿ';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಚೆಕ್-ಇನ್‌ಗಳು',
      two: 'ಎರಡು ಚೆಕ್-ಇನ್‌ಗಳು',
      one: 'ಒಂದು ಚೆಕ್-ಇನ್',
      zero: 'ಯಾವುದೇ ಚೆಕ್-ಇನ್ ಇಲ್ಲ',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಇನ್ನೂ $count ಆದರೆ',
      one: 'ಇನ್ನೊಂದು ಆದರೆ',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return 'ಇಲ್ಲಿಯವರೆಗೆ $soFar. $more, ಊಹಿಸದೆ ನಿಮ್ಮ ಮೊದಲ ರೇಖೆಯನ್ನು ಎಳೆಯಬಹುದು.';
  }

  @override
  String get insCheckInNow => 'ಈಗ ಚೆಕ್-ಇನ್ ಮಾಡಿ';

  @override
  String get insInsufficientNote =>
      'ನಾವು ಖಾಲಿ ಜಾಗಗಳನ್ನು ಅಂದಾಜುಗಳಿಂದ ಎಂದಿಗೂ ತುಂಬುವುದಿಲ್ಲ.';

  @override
  String get insConsentTitle => 'ಟ್ರೆಂಡ್‌ಗಳು ಮತ್ತು ಒಳನೋಟಗಳನ್ನು ಆನ್ ಮಾಡಿ';

  @override
  String get insConsentBody =>
      'ಒಳನೋಟಗಳು ನಿಮ್ಮದೇ ಚೆಕ್-ಇನ್‌ಗಳು ಮತ್ತು ಅಭ್ಯಾಸವನ್ನು ನಿಮ್ಮ ಸಾಮಾನ್ಯ ಮಟ್ಟದೊಂದಿಗೆ ಹೋಲಿಸಿ, ಮಾದರಿಗಳನ್ನು ತೋರಿಸುತ್ತವೆ. ಯಾರೊಂದಿಗೂ ಏನನ್ನೂ ಹಂಚಿಕೊಳ್ಳುವುದಿಲ್ಲ.';

  @override
  String get insConsentCta => 'ಒಳನೋಟಗಳನ್ನು ಆನ್ ಮಾಡಿ';

  @override
  String get insConsentNote =>
      'ಗೌಪ್ಯತೆ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಯಾವಾಗ ಬೇಕಾದರೂ ಇದನ್ನು ಆಫ್ ಮಾಡಬಹುದು.';

  @override
  String get insErrorTitle => 'ನಿಮ್ಮ ಒಳನೋಟಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ಆಗಲಿಲ್ಲ';

  @override
  String get insErrorBody =>
      'ಇದು ನಮ್ಮ ಕಡೆಯ ಅಥವಾ ಸಂಪರ್ಕದ ಸಮಸ್ಯೆ. ನಿಮ್ಮ ಡೇಟಾ ಸುರಕ್ಷಿತವಾಗಿದೆ.';

  @override
  String get insTryAgain => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get insErrorNote =>
      'ಇನ್ನೂ ಕೆಲಸ ಮಾಡುತ್ತಿಲ್ಲವೇ? ಈಗ ಮಾಡುವ ಚೆಕ್-ಇನ್‌ಗಳು ನಾವು ಮರಳಿ ಬಂದಾಗ ಸೇರಿಸಲ್ಪಡುತ್ತವೆ.';

  @override
  String get insEmptyTitle => 'ನಿಮ್ಮ ಟ್ರೆಂಡ್‌ಗಳು ಇಲ್ಲಿಂದ ಆರಂಭ';

  @override
  String get insEmptyBody =>
      'ಕೆಲವು ಬಾರಿ ಚೆಕ್-ಇನ್ ಮಾಡಿ, ಈ ಪುಟ ನಿಮ್ಮದೇ ಮಾದರಿಗಳಿಂದ ತುಂಬುತ್ತದೆ: ಮನಸ್ಥಿತಿ, ನಿದ್ರೆ ಮತ್ತು ಅಭ್ಯಾಸ.';

  @override
  String get insEmptyCta => 'ಮೊದಲ ಚೆಕ್-ಇನ್ ಮಾಡಿ';

  @override
  String get insEmptyNote => 'ಸುಮಾರು ಹತ್ತು ಸೆಕೆಂಡು ಸಾಕು.';

  @override
  String insCheckinsDone(int done, int total) {
    return '$total ರಲ್ಲಿ $done ಚೆಕ್-ಇನ್‌ಗಳು ಮುಗಿದಿವೆ';
  }

  @override
  String get insLoading => 'ನಿಮ್ಮ ಒಳನೋಟಗಳು ಲೋಡ್ ಆಗುತ್ತಿವೆ';

  @override
  String get insStatePickerTitle => 'ಒಳನೋಟ ಸ್ಥಿತಿಯ ಪ್ರಿವ್ಯೂ';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first ಮತ್ತು $second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day: $note';
  }

  @override
  String get insCompareWith => 'ಇದರೊಂದಿಗೆ ಹೋಲಿಸಿ';

  @override
  String get insUsualFormingTitle =>
      'ನಿಮ್ಮ ಸಾಮಾನ್ಯ ಮಟ್ಟ ಇನ್ನೂ ರೂಪುಗೊಳ್ಳುತ್ತಿದೆ';

  @override
  String insUsualFormingBody(String metric) {
    return '14 ದಿನಗಳ $metric ರೇಟಿಂಗ್‌ಗಳಿಂದ ನಾವು ಅದನ್ನು ನಿಗದಿಪಡಿಸುತ್ತೇವೆ. ಅಲ್ಲಿಯವರೆಗೆ ರೇಖೆ ನೀವು ನಮೂದಿಸಿದ್ದನ್ನು ಮಾತ್ರ ತೋರಿಸುತ್ತದೆ, ನಾವು ಯಾವುದೇ ಹೋಲಿಕೆ ಮಾಡುವುದಿಲ್ಲ.';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return 'ಸಾಮಾನ್ಯ ಮಟ್ಟ: $progress';
  }

  @override
  String insDaysAWeek(String count) {
    return 'ವಾರಕ್ಕೆ $count ದಿನ';
  }

  @override
  String insPerWeek(String value) {
    return 'ವಾರಕ್ಕೆ $value';
  }

  @override
  String get insComparedWithUsual => 'ನಿಮ್ಮ ಸಾಮಾನ್ಯದೊಂದಿಗೆ ಹೋಲಿಕೆ';

  @override
  String get insYourUsual => 'ನಿಮ್ಮ ಸಾಮಾನ್ಯ';

  @override
  String get insUsualExplained =>
      'ಈ ವಾರಕ್ಕೂ ಮುನ್ನಿನ ನಾಲ್ಕು ವಾರಗಳಲ್ಲಿ ನಿಮ್ಮದೇ ನಮೂದುಗಳ ಮಧ್ಯಮ ಮೌಲ್ಯವೇ ನಿಮ್ಮ ಸಾಮಾನ್ಯ ಮಟ್ಟ.';

  @override
  String get insExplainShows => 'ಇದು ಏನನ್ನು ತೋರಿಸುತ್ತದೆ';

  @override
  String get insExplainNotShow => 'ಇದು ಏನನ್ನು ತೋರಿಸುವುದಿಲ್ಲ';

  @override
  String get insExplainNext => 'ಮುಂದೆ ನೀವು ಏನು ಮಾಡಬಹುದು';

  @override
  String get insThingsNoted => 'ನೀವು ಗುರುತಿಸಿದ ವಿಷಯಗಳು';

  @override
  String get insNothingNoted =>
      'ಈ ಅವಧಿಯಲ್ಲಿ ಏನೂ ಗುರುತಿಸಿಲ್ಲ. ಚೆಕ್-ಇನ್‌ಗೆ ಟಿಪ್ಪಣಿ ಸೇರಿಸಿದ ದಿನಗಳನ್ನು ಇಲ್ಲಿ ಮತ್ತು ಚಾರ್ಟ್‌ನಲ್ಲಿ ಗುರುತಿಸಲಾಗುತ್ತದೆ; ಟಿಪ್ಪಣಿ ಮಾತ್ರ ಖಾಸಗಿಯಾಗಿರುತ್ತದೆ.';

  @override
  String get insKeepItGoing => 'ಹೀಗೆಯೇ ಮುಂದುವರಿಸಿ';

  @override
  String get insRelatedActivities => 'ಸಂಬಂಧಿತ ಚಟುವಟಿಕೆಗಳು';

  @override
  String insActivityMeta(int minutes, String category) {
    return '$minutes ನಿಮಿಷ · $category';
  }

  @override
  String get insShareView => 'ಈ ನೋಟವನ್ನು ತಜ್ಞರೊಂದಿಗೆ ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String get insReportWeekly => 'ವಾರದ ವರದಿ';

  @override
  String get insReportMonthly => 'ತಿಂಗಳ ವರದಿ';

  @override
  String get insReportQuarterly => 'ಮೂರು ತಿಂಗಳ ಸಾರಾಂಶ';

  @override
  String get insExportCopied =>
      'ಸಾರಾಂಶ ಕಾಪಿ ಆಗಿದೆ. ಈ ಆವೃತ್ತಿಯಲ್ಲಿ PDF ರಫ್ತು ಇನ್ನೂ ಸಿದ್ಧವಾಗಿಲ್ಲ.';

  @override
  String get insQuarterlyUpgradeTitle =>
      'ತ್ರೈಮಾಸಿಕ ವರದಿ Mettafy Pro ನಲ್ಲಿ ಲಭ್ಯ';

  @override
  String get insUseMonthlyReport => 'ತಿಂಗಳ ವರದಿ ಬಳಸಿ';

  @override
  String get insReportLoadFailed => 'ನಿಮ್ಮ ವರದಿ ಲೋಡ್ ಮಾಡಲು ಆಗಲಿಲ್ಲ';

  @override
  String get insCheckConnection => 'ನಿಮ್ಮ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get insReportLoading => 'ನಿಮ್ಮ ವರದಿ ಲೋಡ್ ಆಗುತ್ತಿದೆ';

  @override
  String get insStatCheckins => 'ಚೆಕ್-ಇನ್‌ಗಳು';

  @override
  String get insStatPractice => 'ಅಭ್ಯಾಸ';

  @override
  String get insStatAvgSleep => 'ಸರಾಸರಿ ನಿದ್ರೆ';

  @override
  String get insWentWell => 'ಯಾವುದು ಚೆನ್ನಾಗಿ ನಡೆಯಿತು';

  @override
  String get insWorthNoticing => 'ಗಮನಿಸಬೇಕಾದದ್ದು';

  @override
  String get insSuggestionNextWeek => 'ಮುಂದಿನ ವಾರಕ್ಕೆ ಸಲಹೆ';

  @override
  String get insSuggestion => 'ಸಲಹೆ';

  @override
  String get insUpdateRoutine => 'ನನ್ನ ದಿನಚರಿ ಅಪ್‌ಡೇಟ್ ಮಾಡಿ';

  @override
  String get insTryIt => 'ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get insReportFootnote =>
      'ನಿಮ್ಮದೇ ಚೆಕ್-ಇನ್‌ಗಳು ಮತ್ತು ಚಟುವಟಿಕೆಯಿಂದ ತಯಾರಿಸಲಾಗಿದೆ. ಕ್ಲಿನಿಕಲ್ ಮೌಲ್ಯಮಾಪನವಲ್ಲ. ವಾರದ, ತಿಂಗಳ ಮತ್ತು ಮೂರು ತಿಂಗಳ ವರದಿಗಳು ಒಂದೇ ಮಾದರಿಯಲ್ಲಿರುತ್ತವೆ.';

  @override
  String get insShareWithPro => 'ತಜ್ಞರೊಂದಿಗೆ ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String get insShareIntro =>
      'ಏನು ಸೇರಬೇಕು ಎಂದು ಆರಿಸಿ. ಕೆಳಗೆ ನೀವು ಒಪ್ಪುವವರೆಗೆ ಏನನ್ನೂ ಕಳುಹಿಸುವುದಿಲ್ಲ, ಮತ್ತು ನಂತರ ಪ್ರವೇಶವನ್ನು ಹಿಂಪಡೆಯಬಹುದು.';

  @override
  String insSharedWith(String name) {
    return '$name ಅವರೊಂದಿಗೆ ಹಂಚಿಕೊಳ್ಳಲಾಗಿದೆ';
  }

  @override
  String get insSharedWithGeneric => 'ನಿಮ್ಮ ತಜ್ಞರೊಂದಿಗೆ ಹಂಚಿಕೊಳ್ಳಲಾಗಿದೆ';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$period ಅವಧಿಗೆ, ನೀವು ಆರಿಸಿದ $count ವಿಭಾಗಗಳನ್ನು ಮಾತ್ರ ಅವರು ನೋಡುತ್ತಾರೆ.',
      one: '$period ಅವಧಿಗೆ, ನೀವು ಆರಿಸಿದ 1 ವಿಭಾಗವನ್ನು ಮಾತ್ರ ಅವರು ನೋಡುತ್ತಾರೆ.',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => 'ಹಿಂಪಡೆಯಿರಿ';

  @override
  String get insWithdrawn =>
      'ಪ್ರವೇಶ ಹಿಂಪಡೆಯಲಾಗಿದೆ. ಸಾರಾಂಶ ಇನ್ನು ಹಂಚಿಕೆಯಲ್ಲಿಲ್ಲ.';

  @override
  String get insWhatToInclude => 'ಏನನ್ನು ಸೇರಿಸಬೇಕು';

  @override
  String get insSendTo => 'ಯಾರಿಗೆ ಕಳುಹಿಸಬೇಕು';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · ನಿಮ್ಮ ಆರೈಕೆ ತಂಡ';
  }

  @override
  String get insNobodyDownload => 'ಯಾರಿಗೂ ಬೇಡ, ನಾನೇ ಡೌನ್‌ಲೋಡ್ ಮಾಡುತ್ತೇನೆ';

  @override
  String get insKeepCopy => 'ನಿಮಗಾಗಿ ಒಂದು ಪ್ರತಿ ಇಟ್ಟುಕೊಳ್ಳಿ';

  @override
  String get insPreviewWhatTheySee => 'ಅವರು ಏನು ನೋಡುತ್ತಾರೆ ಎಂದು ಪ್ರಿವ್ಯೂ ಮಾಡಿ';

  @override
  String get insPreview => 'ಪ್ರಿವ್ಯೂ';

  @override
  String get insChooseOneSection => 'ಮುಂದುವರಿಯಲು ಕನಿಷ್ಠ ಒಂದು ವಿಭಾಗ ಆರಿಸಿ.';

  @override
  String get insShareSummary => 'ಸಾರಾಂಶ ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String get insExportPdf => 'PDF ರಫ್ತು ಮಾಡಿ';

  @override
  String insConsentAgree(String name) {
    return 'ಈ ಸಾರಾಂಶವನ್ನು $name ಅವರೊಂದಿಗೆ ಹಂಚಿಕೊಳ್ಳಲು ನಾನು ಒಪ್ಪುತ್ತೇನೆ.';
  }

  @override
  String get insConsentDetail =>
      'ಅವರು ಮೇಲಿನ ವಿಭಾಗಗಳನ್ನು ಮಾತ್ರ ನೋಡುತ್ತಾರೆ. ಗೌಪ್ಯತೆ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಯಾವಾಗ ಬೇಕಾದರೂ ನಾನು ಪ್ರವೇಶವನ್ನು ಹಿಂಪಡೆಯಬಹುದು.';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => 'ಆಯ್ಕೆ ಮಾಡಲಾಗಿದೆ';

  @override
  String get insNotChecked => 'ಆಯ್ಕೆ ಮಾಡಿಲ್ಲ';

  @override
  String get insPreviewNotes => 'ಈ ಅವಧಿಯ ನಿಮ್ಮ ಚೆಕ್-ಇನ್ ಟಿಪ್ಪಣಿಗಳು, ಪೂರ್ಣವಾಗಿ.';

  @override
  String get insPreviewScreenings =>
      'ನಿಮ್ಮ ಇತ್ತೀಚಿನ ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶಗಳು. ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶ, ರೋಗನಿರ್ಣಯವಲ್ಲ.';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return 'ಸಮ್ಮತಿಯೊಂದಿಗೆ $name ಹಂಚಿಕೊಂಡ ಸ್ವಯಂ-ವರದಿ ಡೇಟಾ. ಕ್ಲಿನಿಕಲ್ ಮೌಲ್ಯಮಾಪನವಲ್ಲ.';
  }

  @override
  String insNotIncluded(String sections) {
    return 'ಸೇರಿಸಿಲ್ಲ: $sections.';
  }

  @override
  String get insNotIncludedNothing => 'ಸೇರಿಸಿಲ್ಲ: ಏನೂ ಬಿಟ್ಟಿಲ್ಲ.';

  @override
  String get insTitle => 'ಒಳನೋಟಗಳು';

  @override
  String get insWhatWeNoticed => 'ನಾವು ಗಮನಿಸಿದ್ದು';

  @override
  String get insOverviewFootnote =>
      'ನಿಮ್ಮದೇ ಚೆಕ್-ಇನ್‌ಗಳು ಮತ್ತು ಚಟುವಟಿಕೆಯಿಂದ ತಯಾರಿಸಲಾಗಿದೆ. ಕ್ಲಿನಿಕಲ್ ಮೌಲ್ಯಮಾಪನವಲ್ಲ.';

  @override
  String get insViewAsChart => 'ಚಾರ್ಟ್ ಆಗಿ ನೋಡಿ';

  @override
  String get insViewAsTable => 'ಟೇಬಲ್ ಆಗಿ ನೋಡಿ';

  @override
  String get insDownloadPdf => 'PDF ಆಗಿ ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';

  @override
  String get insWebSubtitle =>
      'ನಿಮ್ಮದೇ ಮಾದರಿಗಳು, ನಿಮ್ಮ ಸಾಮಾನ್ಯದೊಂದಿಗೆ ಹೋಲಿಸಿ. ನಿಮ್ಮ ಚೆಕ್-ಇನ್‌ಗಳು ಮತ್ತು ಚಟುವಟಿಕೆಯಿಂದ ತಯಾರಿಸಲಾಗಿದೆ.';

  @override
  String get insPreviewStates => 'ಒಳನೋಟ ಸ್ಥಿತಿಗಳ ಪ್ರಿವ್ಯೂ';

  @override
  String get insStatCheckinDays => 'ಚೆಕ್-ಇನ್ ದಿನಗಳು';

  @override
  String get insStatAverageSleep => 'ಸರಾಸರಿ ನಿದ್ರೆ';

  @override
  String get insStatAverageMood => 'ಸರಾಸರಿ ಮನಸ್ಥಿತಿ, 5 ರಲ್ಲಿ';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source. $period.';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period. ನಿಮಗಾಗಿ ಇಟ್ಟುಕೊಳ್ಳಿ ಅಥವಾ ನಿಮ್ಮ ಆರೈಕೆ ತಂಡದ ಯಾರೊಂದಿಗಾದರೂ ಹಂಚಿಕೊಳ್ಳಿ.';
  }

  @override
  String get insDownloadPdfShort => 'PDF ಡೌನ್‌ಲೋಡ್';

  @override
  String get onbTagline => 'ದಿನದಿಂದ ದಿನಕ್ಕೆ, ಹೆಚ್ಚು ನೆಮ್ಮದಿಯಾಗಿ';

  @override
  String get onbSplashOpening => 'Mettafy ತೆರೆಯುತ್ತಿದೆ';

  @override
  String onbStepOf(int step, int total) {
    return '$total ರಲ್ಲಿ ಹಂತ $step';
  }

  @override
  String get onbBack => 'ಹಿಂದೆ';

  @override
  String get onbSkip => 'ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get onbContinue => 'ಮುಂದುವರಿಸಿ';

  @override
  String get onbOptional => 'ಐಚ್ಛಿಕ';

  @override
  String get onbDone => 'ಮುಗಿಯಿತು';

  @override
  String get onbWelcomeOrbLabel => 'Mettafy ಒಡನಾಡಿ';

  @override
  String get onbWelcomeBody =>
      'ನಿಮ್ಮ ಮನಸ್ಸಿನ ಒಡನಾಡಿ: ಚೆಕ್-ಇನ್ ಮಾಡಿ, ಅಭ್ಯಾಸ ಮಾಡಿ, ಬೇಕೆನಿಸಿದಾಗ ತಜ್ಞರನ್ನು ಸಂಪರ್ಕಿಸಿ.';

  @override
  String get onbCreateAccount => 'ನಿಮ್ಮ ಖಾತೆ ರಚಿಸಿ';

  @override
  String get onbHaveAccount => 'ನನಗೆ ಈಗಾಗಲೇ ಖಾತೆ ಇದೆ';

  @override
  String get onbWelcomeAdultsNote =>
      '18 ಮತ್ತು ಅದಕ್ಕಿಂತ ಹೆಚ್ಚಿನ ವಯಸ್ಸಿನವರಿಗೆ. Mettafy ನಿಮ್ಮ ಯೋಗಕ್ಷೇಮಕ್ಕೆ ಬೆಂಬಲ ನೀಡುತ್ತದೆ, ತಜ್ಞರ ಆರೈಕೆಗೆ ಬದಲಿಯಲ್ಲ.';

  @override
  String get onbProSignInLink => 'ತಜ್ಞರ ಸೈನ್ ಇನ್';

  @override
  String get onbAdminSignInLink => 'ಅಡ್ಮಿನ್ ಸೈನ್ ಇನ್';

  @override
  String get onbWelcomeStoryTitle =>
      'ದಿನನಿತ್ಯದ ಮಾನಸಿಕ ಯೋಗಕ್ಷೇಮಕ್ಕೆ ಬುದ್ಧಿವಂತ ಒಡನಾಡಿ';

  @override
  String get onbWelcomeStoryBody =>
      'ಸ್ಕ್ರೀನಿಂಗ್, ದೈನಂದಿನ ಅಭ್ಯಾಸ ಮತ್ತು ಮಾನವ ಆರೈಕೆ, ಒಂದೇ ಶಾಂತ ಜಾಗದಲ್ಲಿ. ನಿಮ್ಮ ಫೋನ್, ಟ್ಯಾಬ್ಲೆಟ್ ಅಥವಾ ಕಂಪ್ಯೂಟರ್‌ನಲ್ಲಿ ಬಳಸಿ.';

  @override
  String get onbStoryTitle => 'ಇದು ನಿಮ್ಮದೆನಿಸಲು ಕೆಲವು ಪ್ರಶ್ನೆಗಳು';

  @override
  String get onbStoryBody =>
      'ಸುಮಾರು ಐದು ನಿಮಿಷ. ಉತ್ತರಿಸಲು ಇಷ್ಟವಿಲ್ಲದ್ದನ್ನು ಬಿಟ್ಟುಬಿಡಿ, ನಂತರ ನಿಮ್ಮ ಫೋನ್‌ನಲ್ಲಿ ಮುಂದುವರಿಸಿ.';

  @override
  String get onbStoryPointPrivate => 'ನಿಮ್ಮ ಉತ್ತರಗಳು ನಿಮಗೆ ಮಾತ್ರ ಖಾಸಗಿ';

  @override
  String get onbStoryPointScreening =>
      'ಸ್ಕ್ರೀನಿಂಗ್ ನಿಮಗೆ ಬೆಂಬಲ ನೀಡುತ್ತದೆ. ಇದು ಎಂದಿಗೂ ರೋಗನಿರ್ಣಯ ಮಾಡುವುದಿಲ್ಲ';

  @override
  String get onbStoryPointDevices => 'ಇಲ್ಲಿ ಆರಂಭಿಸಿ, ಯಾವುದೇ ಸಾಧನದಲ್ಲಿ ಮುಗಿಸಿ';

  @override
  String get onbStoryPointTwoStep => 'ಪ್ರತಿ ಸೈನ್ ಇನ್‌ಗೂ ಎರಡು ಹಂತದ ಪರಿಶೀಲನೆ';

  @override
  String get onbAccountEye => 'ಖಾತೆ';

  @override
  String get onbAccountTitle => 'ನಿಮ್ಮ ಖಾತೆ ರಚಿಸಿ';

  @override
  String get onbAccountBody =>
      'ನಿಮ್ಮ ಇಮೇಲ್ ಮೂಲಕ ನೀವು ಸೈನ್ ಇನ್ ಮಾಡುತ್ತೀರಿ ಮತ್ತು ಖಾತೆಯನ್ನು ಮರುಪಡೆಯುತ್ತೀರಿ. ಬೇರೆ ಯಾರಿಗೂ ಅದು ಕಾಣಿಸುವುದಿಲ್ಲ.';

  @override
  String get onbAccountCta => 'ಖಾತೆ ರಚಿಸಿ';

  @override
  String get onbAccountErrorTitle => 'ನಿಮ್ಮ ಖಾತೆ ರಚಿಸಲು ಆಗಲಿಲ್ಲ';

  @override
  String get onbFirstNameLabel => 'ಮೊದಲ ಹೆಸರು';

  @override
  String get onbFirstNameHint => 'ನಿಮ್ಮನ್ನು ಏನೆಂದು ಕರೆಯಲಿ?';

  @override
  String get onbEmailLabel => 'ಇಮೇಲ್ ವಿಳಾಸ';

  @override
  String get onbEmailHint => 'you@example.com';

  @override
  String get onbPasswordLabel => 'ಪಾಸ್‌ವರ್ಡ್';

  @override
  String get onbPasswordHint => 'ಪಾಸ್‌ವರ್ಡ್ ಆರಿಸಿ';

  @override
  String get onbPasswordHelper =>
      'ಕನಿಷ್ಠ 12 ಅಕ್ಷರಗಳು. ಒಂದು ಚಿಕ್ಕ ವಾಕ್ಯ ಚೆನ್ನಾಗಿ ಕೆಲಸ ಮಾಡುತ್ತದೆ.';

  @override
  String get onbNameError => 'ನಿಮ್ಮನ್ನು ಏನೆಂದು ಕರೆಯಬೇಕು ಎಂದು ತಿಳಿಸಿ';

  @override
  String get onbEmailRequired => 'ನಿಮ್ಮ ಇಮೇಲ್ ವಿಳಾಸ ನಮೂದಿಸಿ';

  @override
  String get onbEmailInvalid =>
      'ಇಮೇಲ್ ವಿಳಾಸ ಪರಿಶೀಲಿಸಿ. ಅದು you@example.com ರೀತಿ ಇರಬೇಕು';

  @override
  String get onbPasswordError =>
      'ಕನಿಷ್ಠ 12 ಅಕ್ಷರಗಳನ್ನು ಬಳಸಿ. ಒಂದು ಚಿಕ್ಕ ವಾಕ್ಯ ಚೆನ್ನಾಗಿ ಕೆಲಸ ಮಾಡುತ್ತದೆ.';

  @override
  String get onbLoginEye => 'ಲಾಗಿನ್';

  @override
  String get onbLoginTitle => 'ಮರಳಿ ಸ್ವಾಗತ';

  @override
  String get onbLoginBody => 'ನೀವು ನಿಲ್ಲಿಸಿದಲ್ಲಿಂದ ಮುಂದುವರಿಸಿ.';

  @override
  String get onbLoginCta => 'ಲಾಗಿನ್ ಮಾಡಿ';

  @override
  String get onbLoginForgot => 'ಪಾಸ್‌ವರ್ಡ್ ಮರೆತಿರಾ?';

  @override
  String get onbSignInStoryBody =>
      'ನೀವು ನಿಲ್ಲಿಸಿದಲ್ಲಿಂದ ಮುಂದುವರಿಸಿ: ನಿಮ್ಮ ದಿನಚರಿ, ನಿಮ್ಮ ಚೆಕ್-ಇನ್‌ಗಳು ಮತ್ತು ನೀವು ಉಳಿಸಿದ ಎಲ್ಲವೂ.';

  @override
  String get onbSignInEmailInvalid => 'ಇಮೇಲ್ ವಿಳಾಸ ಪರಿಶೀಲಿಸಿ';

  @override
  String get onbPasswordRequired => 'ನಿಮ್ಮ ಪಾಸ್‌ವರ್ಡ್ ನಮೂದಿಸಿ';

  @override
  String get onbRecoveryCodeError => 'ಪೂರ್ಣ ರಿಕವರಿ ಕೋಡ್ ನಮೂದಿಸಿ';

  @override
  String get onbCodeError => 'ನಿಮ್ಮ ದೃಢೀಕರಣ ಆ್ಯಪ್‌ನ 6 ಅಂಕೆಗಳನ್ನು ನಮೂದಿಸಿ';

  @override
  String get onbForgotToast =>
      'ಆ ಇಮೇಲ್‌ಗೆ ಖಾತೆ ಇದ್ದರೆ, ರೀಸೆಟ್ ಲಿಂಕ್ ಕಳುಹಿಸಲಾಗುತ್ತಿದೆ.';

  @override
  String get onbProStoryTitle =>
      'ನಿಮ್ಮ ಕ್ಲೈಂಟ್‌ಗಳು, ಅವರು ಹಂಚಿಕೊಳ್ಳಲು ಆರಿಸಿದ್ದು ಮಾತ್ರ';

  @override
  String get onbProStoryBody =>
      'ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ಗಳು, ಹಂಚಿಕೊಂಡ ಸ್ಕ್ರೀನಿಂಗ್‌ಗಳು ಮತ್ತು ಆರೈಕೆ ಯೋಜನೆಗಳನ್ನು ನೋಡಲು ನಿಮ್ಮ Mettafy ವರ್ಕ್‌ಸ್ಪೇಸ್‌ಗೆ ಸೈನ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get onbProStoryPointClients =>
      'ನೀವು ಏನು ನೋಡಬಹುದು ಎಂದು ಕ್ಲೈಂಟ್‌ಗಳೇ ನಿರ್ಧರಿಸುತ್ತಾರೆ';

  @override
  String get onbProStoryPointRecorded => 'ಪ್ರತಿ ಪ್ರವೇಶವನ್ನೂ ದಾಖಲಿಸಲಾಗುತ್ತದೆ';

  @override
  String get onbAdminStoryTitle => 'Mettafy ಅನ್ನು ಸುರಕ್ಷಿತವಾಗಿ ನಡೆಸಿ';

  @override
  String get onbAdminStoryBody =>
      'ವಿಷಯ, ಸಾಧನಗಳು, ಜನರು ಮತ್ತು ನೀತಿಗಳು. ಅಡ್ಮಿನ್‌ಗಳು ಟಿಪ್ಪಣಿ ಅಥವಾ ಸಂಭಾಷಣೆಯ ಪಠ್ಯವನ್ನು ಎಂದಿಗೂ ನೋಡುವುದಿಲ್ಲ.';

  @override
  String get onbAdminStoryPointRoles =>
      'ಪಾತ್ರ ಆಧಾರಿತ ಪ್ರವೇಶ, ಸರ್ವರ್‌ನಲ್ಲಿ ಜಾರಿ';

  @override
  String get onbAdminStoryPointAudit =>
      'ಪ್ರತಿ ಕ್ರಿಯೆಯನ್ನೂ ಆಡಿಟ್ ಲಾಗ್‌ನಲ್ಲಿ ದಾಖಲಿಸಲಾಗುತ್ತದೆ';

  @override
  String get onbProSignInEye => 'ತಜ್ಞರ ವರ್ಕ್‌ಸ್ಪೇಸ್';

  @override
  String get onbProSignInTitle => 'ನಿಮ್ಮ ವರ್ಕ್‌ಸ್ಪೇಸ್‌ಗೆ ಸೈನ್ ಇನ್ ಮಾಡಿ';

  @override
  String get onbProSignInBody =>
      'ನಿಮ್ಮ ಪರಿಶೀಲಿತ ಕೆಲಸದ ಖಾತೆ ಬಳಸಿ. ನಿಮ್ಮ ಕ್ಲೈಂಟ್‌ಗಳ ಸುರಕ್ಷತೆಗಾಗಿ ಎರಡನೇ ಹಂತ ಇರುತ್ತದೆ.';

  @override
  String get onbAdminSignInEye => 'ಆಡಳಿತ';

  @override
  String get onbAdminSignInTitle => 'ಅಡ್ಮಿನ್ ಕನ್ಸೋಲ್‌ಗೆ ಸೈನ್ ಇನ್ ಮಾಡಿ';

  @override
  String get onbAdminSignInBody =>
      'ನಿಮ್ಮ ಅಡ್ಮಿನಿಸ್ಟ್ರೇಟರ್ ಖಾತೆ ಬಳಸಿ. ಪ್ರತಿ ಸೈನ್ ಇನ್‌ಗೂ ಎರಡನೇ ಹಂತ ಇರುತ್ತದೆ.';

  @override
  String get onbSignInErrorTitle => 'ಅದು ಆಗಲಿಲ್ಲ';

  @override
  String get onbWorkEmailLabel => 'ಕೆಲಸದ ಇಮೇಲ್';

  @override
  String get onbSignInPasswordHint => 'ನಿಮ್ಮ ಪಾಸ್‌ವರ್ಡ್';

  @override
  String get onbNewToMettafy => 'Mettafy ಗೆ ಹೊಸಬರೇ?';

  @override
  String get onbCreateAnAccount => 'ಖಾತೆ ರಚಿಸಿ';

  @override
  String get onbWorkspaceAccountsNote =>
      'ವರ್ಕ್‌ಸ್ಪೇಸ್ ಖಾತೆಗಳನ್ನು ಪರಿಶೀಲನೆಯ ನಂತರ Mettafy ರಚಿಸುತ್ತದೆ. ನಿಮಗೆ ಪ್ರವೇಶ ಬೇಕಿದ್ದರೆ, ನಿಮ್ಮ ಸಂಸ್ಥೆಯ ಅಡ್ಮಿನಿಸ್ಟ್ರೇಟರ್ ಅನ್ನು ಕೇಳಿ.';

  @override
  String get onbTwoStepTitle => 'ಎರಡು ಹಂತದ ಪರಿಶೀಲನೆ';

  @override
  String get onbVerifyAndSignIn => 'ಪರಿಶೀಲಿಸಿ ಸೈನ್ ಇನ್ ಮಾಡಿ';

  @override
  String get onbUseAuthenticator => 'ಬದಲಿಗೆ ನನ್ನ ದೃಢೀಕರಣ ಆ್ಯಪ್ ಬಳಸಿ';

  @override
  String get onbUseRecoveryCode => 'ಬದಲಿಗೆ ರಿಕವರಿ ಕೋಡ್ ಬಳಸಿ';

  @override
  String get onbSecondStepEye => 'ಎರಡನೇ ಹಂತ';

  @override
  String get onbRecoveryTitle => 'ರಿಕವರಿ ಕೋಡ್ ನಮೂದಿಸಿ';

  @override
  String get onbCodeTitle => 'ನಿಮ್ಮ ಆ್ಯಪ್‌ನ ಕೋಡ್ ನಮೂದಿಸಿ';

  @override
  String get onbRecoveryBody =>
      'ಪರಿಶೀಲನೆ ಹೊಂದಿಸುವಾಗ ನೀವು ಉಳಿಸಿದ ರಿಕವರಿ ಕೋಡ್‌ಗಳಲ್ಲಿ ಒಂದನ್ನು ಬಳಸಿ. ಪ್ರತಿ ಕೋಡ್ ಒಮ್ಮೆ ಮಾತ್ರ ಕೆಲಸ ಮಾಡುತ್ತದೆ.';

  @override
  String get onbCodeBody =>
      'ನಿಮ್ಮ ದೃಢೀಕರಣ ಆ್ಯಪ್ ತೆರೆದು Mettafy ಗಾಗಿ ತೋರಿಸಿರುವ 6 ಅಂಕೆಯ ಕೋಡ್ ಟೈಪ್ ಮಾಡಿ.';

  @override
  String get onbRecoveryCodeLabel => 'ರಿಕವರಿ ಕೋಡ್';

  @override
  String get onbCodeLabel => '6 ಅಂಕೆಯ ಕೋಡ್';

  @override
  String get onbAdminTwoStepNote =>
      'ಅಡ್ಮಿನ್ ಖಾತೆಗಳು ಯಾವಾಗಲೂ ಎರಡು ಹಂತದ ಪರಿಶೀಲನೆ ಬಳಸುತ್ತವೆ. ಹೊಸ ಸಾಧನದಿಂದ ಸೈನ್ ಇನ್ ಮಾಡಿದರೆ ಆಡಿಟ್ ಲಾಗ್‌ನಲ್ಲಿ ದಾಖಲಾಗುತ್ತದೆ.';

  @override
  String get onbProTwoStepNote =>
      'ತಜ್ಞರ ಖಾತೆಗಳು ಇತರರು ಹಂಚಿಕೊಂಡ ಮಾಹಿತಿಯನ್ನು ತೆರೆಯುವುದರಿಂದ, ಯಾವಾಗಲೂ ಎರಡು ಹಂತದ ಪರಿಶೀಲನೆ ಬಳಸುತ್ತವೆ.';

  @override
  String get onbAgeEye => 'ಅರ್ಹತೆ';

  @override
  String get onbAgeTitle => 'ನಿಮಗೆ 18 ಅಥವಾ ಅದಕ್ಕಿಂತ ಹೆಚ್ಚು ವಯಸ್ಸಾಗಿದೆಯೇ?';

  @override
  String get onbAgeBody =>
      'Mettafy ವಯಸ್ಕರಿಗಾಗಿ ವಿನ್ಯಾಸಗೊಂಡಿದೆ. ನಾವು ಒಮ್ಮೆ ಕೇಳುತ್ತೇವೆ ಮತ್ತು ನಿಮ್ಮ ಉತ್ತರವನ್ನು ಮಾತ್ರ ಇಟ್ಟುಕೊಳ್ಳುತ್ತೇವೆ.';

  @override
  String get onbAgeYes => 'ಹೌದು, ನನಗೆ 18 ಅಥವಾ ಹೆಚ್ಚು';

  @override
  String get onbAgeNo => 'ಇಲ್ಲ, ನನಗೆ 18 ಕ್ಕಿಂತ ಕಡಿಮೆ';

  @override
  String get onbUnderageTitle => 'Mettafy ವಯಸ್ಕರಿಗಾಗಿ ಮಾಡಲಾಗಿದೆ';

  @override
  String get onbUnderageBody =>
      'ತಿಳಿಸಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದಗಳು. Mettafy 18 ಮತ್ತು ಅದಕ್ಕಿಂತ ಹೆಚ್ಚಿನ ವಯಸ್ಸಿನವರಿಗಾಗಿ ವಿನ್ಯಾಸಗೊಂಡಿದೆ, ಹಾಗಾಗಿ ನಿಮಗಾಗಿ ಖಾತೆ ರಚಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ. ನೀವು ನಮೂದಿಸಿದ ವಿವರಗಳನ್ನು ನಾವು ಇಟ್ಟುಕೊಂಡಿಲ್ಲ.';

  @override
  String get onbUnderageSupportTitle => 'ಯಾವಾಗ ಬೇಕಾದರೂ ಮಾತನಾಡಲು ಯಾರಾದರೂ';

  @override
  String get onbUnderageSupportBody =>
      'ಮನಸ್ಸು ಭಾರವೆನಿಸಿದರೆ, ಉಚಿತ ಮತ್ತು ಗೋಪ್ಯ ಬೆಂಬಲ ಈಗಲೇ ಲಭ್ಯವಿದೆ.';

  @override
  String get onbGetHelp => 'ಸಹಾಯ ಪಡೆಯಿರಿ';

  @override
  String get onbUnderageBackToStart => 'ಆರಂಭಕ್ಕೆ ಹಿಂತಿರುಗಿ';

  @override
  String get onbUnderageWrongAnswer => 'ನಾನು ತಪ್ಪು ಉತ್ತರ ಆರಿಸಿದೆ';

  @override
  String get onbLanguageEye => 'ಭಾಷೆ';

  @override
  String get onbLanguageTitle => 'ಯಾವ ಭಾಷೆ ನಿಮಗೆ ಹೆಚ್ಚು ಸಹಜವೆನಿಸುತ್ತದೆ?';

  @override
  String get onbLanguageBody =>
      'ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಯಾವಾಗ ಬೇಕಾದರೂ ಇದನ್ನು ಬದಲಿಸಬಹುದು.';

  @override
  String get onbAccessTitle => 'ಆರಾಮ ಮತ್ತು ಪ್ರವೇಶಸಾಧ್ಯತೆ';

  @override
  String get onbAccessBody =>
      'ಇವುಗಳನ್ನು ಈಗ ಅಥವಾ ಯಾವಾಗ ಬೇಕಾದರೂ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಹೊಂದಿಸಿ.';

  @override
  String get onbAccessLargerText => 'ದೊಡ್ಡ ಅಕ್ಷರಗಳು';

  @override
  String get onbAccessLargerTextBody => 'ಆ್ಯಪ್‌ನಾದ್ಯಂತ ದೊಡ್ಡ ಅಕ್ಷರಗಳು';

  @override
  String get onbAccessReduceMotion => 'ಚಲನೆ ಕಡಿಮೆ ಮಾಡಿ';

  @override
  String get onbAccessReduceMotionBody =>
      'ಕಡಿಮೆ ಅನಿಮೇಶನ್‌ಗಳೊಂದಿಗೆ ಶಾಂತ ಸ್ಕ್ರೀನ್‌ಗಳು';

  @override
  String get onbAccessCaptions => 'ಶೀರ್ಷಿಕೆಗಳು ಮತ್ತು ಪ್ರತಿಲಿಪಿಗಳು';

  @override
  String get onbAccessCaptionsBody =>
      'ಪ್ರತಿ ಆಡಿಯೊ ಮತ್ತು ವೀಡಿಯೊ ಸೆಷನ್‌ನಲ್ಲಿ ತೋರಿಸಲಾಗುತ್ತದೆ';

  @override
  String get onbIntroEye => 'ಇದು ಹೇಗೆ ಕೆಲಸ ಮಾಡುತ್ತದೆ';

  @override
  String get onbIntroTitle => 'Mettafy ನಿಮ್ಮೊಂದಿಗೆ ಏನು ಮಾಡಬಹುದು';

  @override
  String get onbIntroBody => 'ನಾಲ್ಕು ರೀತಿಯ ಬೆಂಬಲ, ಒಟ್ಟಿಗೆ ಅಥವಾ ಒಂದೊಂದಾಗಿ ಬಳಸಿ.';

  @override
  String get onbIntroUnderstandTitle => 'ನೀವು ಎಲ್ಲಿದ್ದೀರಿ ಎಂದು ಅರಿಯಿರಿ';

  @override
  String get onbIntroUnderstandBody =>
      'ನಿಮಗೆ ಒಂದು ಚಿತ್ರಣ ನೀಡುವ ಸಣ್ಣ ಯೋಗಕ್ಷೇಮ ಪರಿಶೀಲನೆಗಳು, ಎಂದಿಗೂ ರೋಗನಿರ್ಣಯವಲ್ಲ.';

  @override
  String get onbIntroPractiseTitle => 'ಪ್ರತಿದಿನ ಸ್ವಲ್ಪ ಅಭ್ಯಾಸ ಮಾಡಿ';

  @override
  String get onbIntroPractiseBody =>
      'ನಿಮ್ಮ ದಿನಕ್ಕೆ ಹೊಂದುವ ಯೋಗ, ಉಸಿರಾಟ, ಧ್ಯಾನ ಮತ್ತು ನಿದ್ರೆಯ ಬೆಂಬಲ.';

  @override
  String get onbIntroThinkTitle => 'ಜೋರಾಗಿ ಯೋಚಿಸಿ';

  @override
  String get onbIntroThinkBody =>
      'ಯಾವುದೇ ಹೊತ್ತಿನಲ್ಲಿ ವಿಷಯಗಳನ್ನು ಮಾತನಾಡಲು ಒಂದು AI ಒಡನಾಡಿ.';

  @override
  String get onbIntroPersonTitle => 'ಒಬ್ಬ ವ್ಯಕ್ತಿಯನ್ನು ಸಂಪರ್ಕಿಸಿ';

  @override
  String get onbIntroPersonBody =>
      'ಮಾನವ ಆರೈಕೆ ಬೇಕೆನಿಸಿದಾಗ ಮನೋವೈದ್ಯರು, ಮನಶ್ಶಾಸ್ತ್ರಜ್ಞರು ಮತ್ತು ಕೌನ್ಸೆಲರ್‌ಗಳು.';

  @override
  String get onbGoalsEye => 'ನಿಮ್ಮ ಗುರಿಗಳು';

  @override
  String get onbGoalsTitle => 'ನಿಮಗೆ ಯಾವುದು ಹೆಚ್ಚು ಬೇಕು?';

  @override
  String get onbGoalsBody =>
      'ಹೊಂದುವಷ್ಟನ್ನು ಆರಿಸಿ. ಇದು ನಿಮ್ಮ ಮೊದಲ ದಿನಚರಿಯನ್ನು ರೂಪಿಸುತ್ತದೆ.';

  @override
  String get onbGoalSleep => 'ಉತ್ತಮ ನಿದ್ರೆ';

  @override
  String get onbGoalCalm => 'ಹೆಚ್ಚು ಶಾಂತಿ';

  @override
  String get onbGoalStress => 'ಒತ್ತಡ ನಿಭಾಯಿಸುವುದು';

  @override
  String get onbGoalMood => 'ಮನಸ್ಥಿತಿ ಸುಧಾರಣೆ';

  @override
  String get onbGoalFocus => 'ಉತ್ತಮ ಏಕಾಗ್ರತೆ';

  @override
  String get onbGoalHabit => 'ದೈನಂದಿನ ಅಭ್ಯಾಸ ರೂಢಿಸಿಕೊಳ್ಳುವುದು';

  @override
  String get onbConcernsEye => 'ಈಗ';

  @override
  String get onbConcernsTitle => 'ಇತ್ತೀಚೆಗೆ ಏನಾದರೂ ನಿಮ್ಮನ್ನು ಕಾಡುತ್ತಿದೆಯೇ?';

  @override
  String get onbConcernsBody => 'ಐಚ್ಛಿಕ. ಅನ್ವಯಿಸುವುದನ್ನು ಆರಿಸಿ.';

  @override
  String get onbConcernsWhy =>
      'ಯಾಕೆ ಕೇಳುತ್ತೇವೆ: ಈ ಉತ್ತರಗಳು ಸಲಹೆಗಳನ್ನು ಹೊಂದಿಸಲು ಮಾತ್ರ. ಇವು ರೋಗನಿರ್ಣಯವಲ್ಲ ಮತ್ತು ನೀವು ಆರಿಸದ ಹೊರತು ಎಂದಿಗೂ ಹಂಚಿಕೊಳ್ಳುವುದಿಲ್ಲ.';

  @override
  String get onbConcernWindingDown => 'ವಿಶ್ರಾಂತಿಗೆ ಜಾರಲು ಕಷ್ಟ';

  @override
  String get onbConcernWorry => 'ಬಿಡಲಾಗದ ಚಿಂತೆ';

  @override
  String get onbConcernLowEnergy => 'ಕಡಿಮೆ ಶಕ್ತಿ ಅಥವಾ ಬೇಸರದ ಮನಸ್ಥಿತಿ';

  @override
  String get onbConcernLonely => 'ಒಂಟಿತನ';

  @override
  String get onbConcernPressure => 'ಕೆಲಸ ಅಥವಾ ಓದಿನ ಒತ್ತಡ';

  @override
  String get onbDayEye => 'ನಿಮ್ಮ ದಿನ';

  @override
  String get onbDayTitle => 'ನಿಮ್ಮ ಸಾಮಾನ್ಯ ದಿನ ಹೇಗಿರುತ್ತದೆ?';

  @override
  String get onbDayBody => 'ಹಾಗಾಗಿ ಸಲಹೆಗಳು ನಿಮಗೆ ಹೊಂದುವ ಸಮಯದಲ್ಲಿ ಬರುತ್ತವೆ.';

  @override
  String get onbDayDesk => 'ಹೆಚ್ಚಾಗಿ ಡೆಸ್ಕ್‌ನಲ್ಲಿ';

  @override
  String get onbDayOnFeet => 'ದಿನದ ಹೆಚ್ಚಿನ ಸಮಯ ನಿಂತುಕೊಂಡು ಓಡಾಡುತ್ತಾ';

  @override
  String get onbDayShifts => 'ಶಿಫ್ಟ್‌ಗಳು ಅಥವಾ ಅನಿಯಮಿತ ಸಮಯ';

  @override
  String get onbDayCaring => 'ಮನೆಯಲ್ಲಿ ಇತರರನ್ನು ನೋಡಿಕೊಳ್ಳುತ್ತಾ';

  @override
  String get onbDayStudying => 'ಓದುತ್ತಿದ್ದೇನೆ';

  @override
  String get onbSleepEye => 'ನಿದ್ರೆ';

  @override
  String get onbSleepTitle => 'ಈ ತಿಂಗಳು ನಿಮ್ಮ ನಿದ್ರೆ ಹೇಗಿದೆ?';

  @override
  String get onbSleepBody => 'ನಿಮಗೆ ಹೆಚ್ಚು ಹೊಂದುವ ಒಂದನ್ನು ಆರಿಸಿ.';

  @override
  String get onbSleepWhy =>
      'ನಿದ್ರೆಯ ಉತ್ತರಗಳು ನಿಮ್ಮ ವಿಶ್ರಾಂತಿ ಸಮಯವನ್ನು ಹೊಂದಿಸಲು ಸಹಾಯ ಮಾಡುತ್ತವೆ. ಇದನ್ನು ಬಿಟ್ಟು ನಂತರ ಸೇರಿಸಬಹುದು.';

  @override
  String get onbSleepEasily => 'ನನಗೆ ಸುಲಭವಾಗಿ ನಿದ್ರೆ ಬರುತ್ತದೆ';

  @override
  String get onbSleepSlow => 'ನಿದ್ರೆ ಬರಲು ಸ್ವಲ್ಪ ಸಮಯ ಬೇಕಾಗುತ್ತದೆ';

  @override
  String get onbSleepWakeNight => 'ರಾತ್ರಿ ಮಧ್ಯೆ ಎಚ್ಚರವಾಗುತ್ತದೆ';

  @override
  String get onbSleepWakeEarly => 'ತುಂಬಾ ಬೇಗ ಎಚ್ಚರವಾಗುತ್ತದೆ';

  @override
  String get onbSleepVaries => 'ತುಂಬಾ ಬದಲಾಗುತ್ತಿರುತ್ತದೆ';

  @override
  String get onbExperienceEye => 'ಅನುಭವ';

  @override
  String get onbExperienceTitle => 'ನೀವು ಯೋಗ ಅಥವಾ ಧ್ಯಾನ ಪ್ರಯತ್ನಿಸಿದ್ದೀರಾ?';

  @override
  String get onbExperienceBody =>
      'ಸರಿಯಾದ ಮಟ್ಟ ಎಂಬುದಿಲ್ಲ. ನೀವು ಎಲ್ಲಿದ್ದೀರೋ ಅಲ್ಲಿಂದಲೇ ಆರಂಭಿಸೋಣ.';

  @override
  String get onbExperienceNew => 'ಎರಡಕ್ಕೂ ಹೊಸಬ';

  @override
  String get onbExperienceYoga => 'ಸ್ವಲ್ಪ ಯೋಗ';

  @override
  String get onbExperienceMeditation => 'ಸ್ವಲ್ಪ ಧ್ಯಾನ';

  @override
  String get onbExperienceRegular => 'ನಾನು ನಿಯಮಿತವಾಗಿ ಅಭ್ಯಾಸ ಮಾಡುತ್ತೇನೆ';

  @override
  String get onbExperienceChair => 'ಕುಳಿತು ಅಥವಾ ಕುರ್ಚಿಯಲ್ಲಿ ಅಭ್ಯಾಸ ಇಷ್ಟ';

  @override
  String get onbExperienceChairNote => 'ಕುರ್ಚಿ ಆಯ್ಕೆಗಳನ್ನು ಮೊದಲು ನೀಡುತ್ತೇವೆ';

  @override
  String get onbPrefsEye => 'ಆದ್ಯತೆಗಳು';

  @override
  String get onbPrefsTitle => 'ನಿಮಗೆ ಏನು ಮಾಡಲು ಇಷ್ಟ?';

  @override
  String get onbPrefsBody =>
      'ಆರಂಭಕ್ಕೆ ಕೆಲವನ್ನು ಆರಿಸಿ. ನಿಮ್ಮ ದಿನಚರಿ ಇವುಗಳನ್ನು ಆಧರಿಸುತ್ತದೆ.';

  @override
  String get onbPrefBreathing => 'ಉಸಿರಾಟದ ವ್ಯಾಯಾಮಗಳು';

  @override
  String get onbPrefMeditation => 'ಮಾರ್ಗದರ್ಶಿತ ಧ್ಯಾನ';

  @override
  String get onbPrefYoga => 'ಸೌಮ್ಯ ಯೋಗ';

  @override
  String get onbPrefSleepAudio => 'ನಿದ್ರೆಯ ಆಡಿಯೊ';

  @override
  String get onbPrefJournalling => 'ಜರ್ನಲಿಂಗ್ ಪ್ರಾಂಪ್ಟ್‌ಗಳು';

  @override
  String get onbPrefWalks => 'ಸಣ್ಣ ನಡಿಗೆಗಳು';

  @override
  String get onbCheckEye => 'ಯೋಗಕ್ಷೇಮ ಪರಿಶೀಲನೆ';

  @override
  String get onbAssessTitle => 'ಆರಂಭಕ್ಕೆ ಒಂದು ಸಣ್ಣ ಪರಿಶೀಲನೆ';

  @override
  String get onbAssessBody =>
      'ಹದಿನಾರು ಪ್ರಶ್ನೆಗಳು, ಸುಮಾರು ಐದು ನಿಮಿಷ. ಇದು ನಿಮಗೆ ಮೊದಲ ಚಿತ್ರಣ ನೀಡುತ್ತದೆ ಮತ್ತು ನಿಮ್ಮ ಯೋಜನೆಯನ್ನು ವೈಯಕ್ತೀಕರಿಸುತ್ತದೆ.';

  @override
  String get onbAssessCta => 'ಪರಿಶೀಲನೆ ಆರಂಭಿಸಿ';

  @override
  String get onbAssessLater => 'ಇದನ್ನು ನಂತರ ಮಾಡಿ';

  @override
  String get onbAssessScreeningTitle => 'ಇದು ಸ್ಕ್ರೀನಿಂಗ್, ರೋಗನಿರ್ಣಯವಲ್ಲ';

  @override
  String get onbAssessScreeningBody => 'ಅರ್ಹ ತಜ್ಞರು ಮಾತ್ರ ರೋಗನಿರ್ಣಯ ಮಾಡಬಹುದು.';

  @override
  String get onbAssessPauseTitle => 'ಬೇಕಾದಾಗ ವಿರಾಮ ತೆಗೆದುಕೊಳ್ಳಿ';

  @override
  String get onbAssessPauseBody =>
      'ನಿಮ್ಮ ಉತ್ತರಗಳು ಉಳಿಯುತ್ತವೆ, ನೀವು ಮತ್ತೆ ಬರಬಹುದು.';

  @override
  String get onbAssessPrivateTitle => 'ನಿಮಗೆ ಮಾತ್ರ ಖಾಸಗಿ';

  @override
  String get onbAssessPrivateBody =>
      'ನೀವು ಹಂಚಿಕೊಳ್ಳದ ಹೊರತು ನಿಮ್ಮ ಉತ್ತರಗಳನ್ನು ಯಾರೂ ನೋಡುವುದಿಲ್ಲ.';

  @override
  String get onbConsentEye => 'ಸಮ್ಮತಿ ಮತ್ತು ಗೌಪ್ಯತೆ';

  @override
  String get onbConsentTitle => 'ನಿಮ್ಮ ಡೇಟಾ, ನಿಮ್ಮ ಆಯ್ಕೆಗಳು';

  @override
  String get onbConsentBody =>
      'ಪರಿಶೀಲನೆ ಕೆಲಸ ಮಾಡಲು ಮೊದಲ ಎರಡು ಅಗತ್ಯ. ಉಳಿದವು ನಿಮ್ಮ ಇಚ್ಛೆ.';

  @override
  String get onbConsentCta => 'ಒಪ್ಪಿ ಮುಂದುವರಿಸಿ';

  @override
  String get onbConsentWhy =>
      'ಇವುಗಳಲ್ಲಿ ಯಾವುದನ್ನಾದರೂ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಬದಲಿಸಬಹುದು ಮತ್ತು ಯಾವಾಗ ಬೇಕಾದರೂ ನಿಮ್ಮ ಡೇಟಾ ಅಳಿಸಬಹುದು.';

  @override
  String get onbConsentProcess =>
      'ನನ್ನ ಫಲಿತಾಂಶಗಳನ್ನು ತೋರಿಸಲು ನನ್ನ ಉತ್ತರಗಳನ್ನು ಪ್ರಕ್ರಿಯೆಗೊಳಿಸಿ';

  @override
  String get onbConsentProcessNote => 'ಯೋಗಕ್ಷೇಮ ಪರಿಶೀಲನೆಗೆ ಅಗತ್ಯ';

  @override
  String get onbConsentPersonalise =>
      'ಸಲಹೆಗಳನ್ನು ವೈಯಕ್ತೀಕರಿಸಲು ನನ್ನ ಉತ್ತರಗಳನ್ನು ಬಳಸಿ';

  @override
  String get onbConsentPersonaliseNote => 'ವೈಯಕ್ತೀಕರಣಕ್ಕೆ ಅಗತ್ಯ';

  @override
  String get onbConsentCompanion => 'AI ಒಡನಾಡಿ ನನ್ನ ಫಲಿತಾಂಶಗಳನ್ನು ಉಲ್ಲೇಖಿಸಲಿ';

  @override
  String get onbConsentResearch =>
      'ಅನಾಮಧೇಯ ಡೇಟಾದ ಮೂಲಕ Mettafy ಸುಧಾರಿಸಲು ಸಹಾಯ ಮಾಡಿ';

  @override
  String get onbConsentNeeded =>
      'ಯೋಗಕ್ಷೇಮ ಪರಿಶೀಲನೆಗೆ ಮೊದಲ ಎರಡು ಬೇಕು. ಪರಿಶೀಲನೆ ಇಲ್ಲದೆಯೂ ನೀವು ಮುಂದುವರಿಸಬಹುದು.';

  @override
  String get onbContinueWithoutCheck => 'ಪರಿಶೀಲನೆ ಇಲ್ಲದೆ ಮುಂದುವರಿಸಿ';

  @override
  String get onbMediaConsentTitle => 'ಧ್ವನಿ ಮತ್ತು ವೀಡಿಯೊ ಚೆಕ್-ಇನ್‌ಗಳು';

  @override
  String get onbMediaConsentNote => 'ಐಚ್ಛಿಕ · ಪ್ರತ್ಯೇಕವಾಗಿ ಕೇಳಲಾಗುತ್ತದೆ';

  @override
  String get onbMediaConsentBody =>
      'ನಂತರ ಸಣ್ಣ ಮಾರ್ಗದರ್ಶಿತ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳನ್ನು ಪ್ರಯತ್ನಿಸಲು ಅವಕಾಶ ನೀಡುತ್ತದೆ. ನೀವು ಒಂದನ್ನು ಆರಂಭಿಸುವವರೆಗೆ ಏನೂ ರೆಕಾರ್ಡ್ ಆಗುವುದಿಲ್ಲ, ರೆಕಾರ್ಡಿಂಗ್ ಇಲ್ಲದಿರುವುದರಿಂದ ಯಾವುದೂ ತಡೆಯಾಗುವುದಿಲ್ಲ, ಮತ್ತು ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಯಾವಾಗ ಬೇಕಾದರೂ ಇದನ್ನು ಹಿಂಪಡೆಯಬಹುದು.';

  @override
  String onbQuestionOf(int number, int total) {
    return '$total ರಲ್ಲಿ ಪ್ರಶ್ನೆ $number';
  }

  @override
  String get onbNextQuestion => 'ಮುಂದಿನ ಪ್ರಶ್ನೆ';

  @override
  String get onbPauseCheck => 'ವಿರಾಮ ತೆಗೆದು ನಂತರ ಮುಗಿಸಿ';

  @override
  String get onbSkipQuestion => 'ಈ ಪ್ರಶ್ನೆ ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get onbFinishCheck => 'ಪರಿಶೀಲನೆ ಮುಗಿಸಿ';

  @override
  String get onbCheckPausedToast =>
      'ನಿಮ್ಮ ಉತ್ತರಗಳು ಉಳಿದಿವೆ. ಮೌಲ್ಯಮಾಪನ ವಿಭಾಗದಿಂದ ಯಾವಾಗ ಬೇಕಾದರೂ ಪರಿಶೀಲನೆ ಮುಂದುವರಿಸಿ.';

  @override
  String get onbAnalysingTitle => 'ನಿಮ್ಮ ಉತ್ತರಗಳನ್ನು ಒಟ್ಟುಗೂಡಿಸುತ್ತಿದ್ದೇವೆ';

  @override
  String get onbAnalysingBody =>
      'ಇದಕ್ಕೆ ಕೆಲವು ಸೆಕೆಂಡು ಬೇಕು. ನಿಮ್ಮ ಖಾತೆಯಿಂದ ಏನೂ ಹೊರಗೆ ಹೋಗುವುದಿಲ್ಲ.';

  @override
  String get onbAnalysingCta => 'ನನ್ನ ಆರಂಭಿಕ ಚಿತ್ರಣ ನೋಡಿ';

  @override
  String get onbAnalysingReadyLabel => 'ನಿಮ್ಮ ಆರಂಭಿಕ ಚಿತ್ರಣ ಸಿದ್ಧವಾಗಿದೆ';

  @override
  String get onbAnalysingWorking => 'ಕೆಲಸ ನಡೆಯುತ್ತಿದೆ';

  @override
  String get onbAnalysingReady => 'ಸಿದ್ಧ';

  @override
  String get onbProfileEye => 'ನಿಮ್ಮ ಯೋಗಕ್ಷೇಮ ಪ್ರೊಫೈಲ್';

  @override
  String get onbProfileTitle => 'ನಿಮ್ಮ ಆರಂಭಿಕ ಚಿತ್ರಣ';

  @override
  String get onbProfileBody =>
      'ಇಂದು ನೀವು ತಿಳಿಸಿದ್ದನ್ನು ಆಧರಿಸಿ. ಇದು ಸ್ಕ್ರೀನಿಂಗ್, ರೋಗನಿರ್ಣಯವಲ್ಲ.';

  @override
  String get onbProfileUnavailable =>
      'ಈಗ ನಿಮ್ಮ ಪರಿಶೀಲನೆಗೆ ಅಂಕ ಲೆಕ್ಕ ಹಾಕಲಾಗಲಿಲ್ಲ. ಮೌಲ್ಯಮಾಪನ ವಿಭಾಗದಿಂದ ಯಾವಾಗ ಬೇಕಾದರೂ ಇದನ್ನು ಮಾಡಬಹುದು.';

  @override
  String get onbRecsEye => 'ನಿಮಗಾಗಿ ಶಿಫಾರಸು';

  @override
  String get onbRecsTitle => 'ಎಲ್ಲಿಂದ ಆರಂಭಿಸಬಹುದು ಎಂಬ ನಮ್ಮ ಸಲಹೆ';

  @override
  String get onbRecsBody =>
      'ನೀವು ನಮಗೆ ಹೇಳಿದ ವಿಷಯಗಳಿಂದಲೇ ನಿಮ್ಮ ದೈನಂದಿನ ಯೋಜನೆ ಆರಂಭವಾಗುತ್ತದೆ. ಅದರಲ್ಲಿನ ಪ್ರತಿ ಸಲಹೆಯೂ ಅದು ಯಾಕೆ ಅಲ್ಲಿದೆ ಎಂದು ತಿಳಿಸುತ್ತದೆ.';

  @override
  String get onbRecsGoalBody =>
      'ನೀವು ಇದನ್ನು ಆರಿಸಿದ್ದೀರಿ. ನಿಮ್ಮ ದೈನಂದಿನ ಯೋಜನೆ ಇದನ್ನು ಗಮನಕ್ಕೆ ತೆಗೆದುಕೊಳ್ಳುತ್ತದೆ.';

  @override
  String get onbRecsNoGoals =>
      'ನೀವು ಯಾವುದೇ ಗುರಿಯನ್ನು ಆರಿಸಿಲ್ಲ, ಹಾಗಾಗಿ ನಿಮ್ಮ ಯೋಜನೆ ಸೌಮ್ಯವಾದ ಮಿಶ್ರಣದಿಂದ ಆರಂಭವಾಗುತ್ತದೆ. ಆದರೂ ಪ್ರತಿ ಸಲಹೆಯೂ ಅದು ಯಾಕೆ ಅಲ್ಲಿದೆ ಎಂದು ತಿಳಿಸುತ್ತದೆ.';

  @override
  String get onbRoutineEye => 'ನಿಮ್ಮ ಮೊದಲ ದಿನಚರಿ';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes ನಿಮಿಷಗಳಲ್ಲಿ ಹೊಂದುವ ದಿನ',
      one: '1 ನಿಮಿಷದಲ್ಲಿ ಹೊಂದುವ ದಿನ',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => 'ಸದ್ಯಕ್ಕೆ, ಹಗುರವಾದ ದಿನ';

  @override
  String get onbRoutineBody =>
      'ಯಾವುದನ್ನಾದರೂ, ಯಾವ ದಿನವಾದರೂ ಬದಲಿಸಿ ಅಥವಾ ಬಿಟ್ಟುಬಿಡಿ. ಹಗುರ ಯೋಜನೆ ಯಾವಾಗಲೂ ಒಂದು ಟ್ಯಾಪ್ ದೂರದಲ್ಲಿದೆ.';

  @override
  String onbRoutineSlotBody(int minutes) {
    return 'ಸುಮಾರು $minutes ನಿಮಿಷ';
  }

  @override
  String get onbRoutineCta => 'ಚೆನ್ನಾಗಿದೆ';

  @override
  String get onbRoutineEdit => 'ದಿನಚರಿ ಬದಲಿಸಿ';

  @override
  String get onbRoutineEmpty =>
      'ಇನ್ನೂ ಏನೂ ಯೋಜಿಸಿಲ್ಲ. ನನ್ನ ಯೋಗಕ್ಷೇಮ ವಿಭಾಗದಿಂದ ಯಾವಾಗ ಬೇಕಾದರೂ ಒಂದು ಸಣ್ಣ ವಿಷಯ ಸೇರಿಸಿ.';

  @override
  String get onbEditRoutineTitle => 'ನಿಮ್ಮ ಮೊದಲ ದಿನಚರಿ ಬದಲಿಸಿ';

  @override
  String get onbEditRoutineBody =>
      'ಸಹಾಯವಾಗುವುದನ್ನು ಇಟ್ಟುಕೊಳ್ಳಿ. ನಂತರ ಯಾವ ದಿನವಾದರೂ ಯಾವುದನ್ನಾದರೂ ಬದಲಿಸಬಹುದು ಅಥವಾ ಬಿಡಬಹುದು.';

  @override
  String get onbDoneEye => 'ಎಲ್ಲಾ ಸಿದ್ಧ';

  @override
  String get onbDoneTitleShort => 'ನೀವು ಸಿದ್ಧರಿದ್ದೀರಿ';

  @override
  String onbDoneTitle(String name) {
    return 'ನೀವು ಸಿದ್ಧರಿದ್ದೀರಿ, $name';
  }

  @override
  String get onbDoneBody =>
      'ನಿಮ್ಮ ದಿನಚರಿ ಇಂದಿನಿಂದ ಆರಂಭ, ಮತ್ತು ನೀವು ಮಾತನಾಡಬೇಕೆನಿಸಿದಾಗಲೆಲ್ಲಾ ಒಡನಾಡಿ ಇಲ್ಲಿದೆ.';

  @override
  String get onbGoHome => 'ಹೋಮ್‌ಗೆ ಹೋಗಿ';

  @override
  String get onbChapterAccount => 'ಖಾತೆ';

  @override
  String get onbChapterAboutYou => 'ನಿಮ್ಮ ಬಗ್ಗೆ';

  @override
  String get onbChapterCheck => 'ಪರಿಶೀಲನೆ';

  @override
  String get onbChapterPlan => 'ನಿಮ್ಮ ಯೋಜನೆ';

  @override
  String get setupCardTitle => 'Mettafy ಅನ್ನು ನಿಮ್ಮದಾಗಿಸಿಕೊಳ್ಳಿ';

  @override
  String get setupCardBody =>
      'ಸಲಹೆಗಳು ನಿಮಗೆ ಹೊಂದುವಂತೆ ಮೂರು ಚಿಕ್ಕ ಭಾಗಗಳು. ಯಾವುದೇ ಕ್ರಮದಲ್ಲಿ, ಅನುಕೂಲವಾದಾಗ ಮಾಡಿ.';

  @override
  String get setupAboutTime => 'ಸುಮಾರು 2 ನಿಮಿಷ';

  @override
  String get setupCheckTime => 'ಸುಮಾರು 5 ನಿಮಿಷ';

  @override
  String get setupRoutineTime => 'ಸುಮಾರು 1 ನಿಮಿಷ';

  @override
  String setupProgress(int done, int total) {
    return '$total ರಲ್ಲಿ $done ಮುಗಿದಿದೆ';
  }

  @override
  String get setupNotNow => 'ಈಗ ಬೇಡ';

  @override
  String get setupDoneTitle => 'ಎಲ್ಲವೂ ಸಿದ್ಧ';

  @override
  String get setupDoneBody =>
      'ನೀವು ಹೇಳಿದಂತೆ Mettafy ಈಗ ಹೊಂದಿಕೊಂಡಿದೆ. ಸೆಟ್ಟಿಂಗ್ಸ್‌ನಲ್ಲಿ ಯಾವಾಗ ಬೇಕಾದರೂ ಬದಲಿಸಬಹುದು.';

  @override
  String get setupGotIt => 'ಸರಿ';

  @override
  String get setupSaved => 'ಉಳಿಸಲಾಗಿದೆ. ನಿಮ್ಮ ಸಲಹೆಗಳು ಈಗ ಇದನ್ನು ಬಳಸುತ್ತವೆ.';

  @override
  String get profSlotMorning => 'ಬೆಳಿಗ್ಗೆ';

  @override
  String get profSlotMorningDetail => 'ಸೌಮ್ಯ ಸ್ಟ್ರೆಚ್ ಮತ್ತು ಒಂದು ಚೆಕ್-ಇನ್';

  @override
  String get profSlotMidday => 'ಮಧ್ಯಾಹ್ನ';

  @override
  String get profSlotMiddayDetail => 'ಒಂದು ಚಿಕ್ಕ ಉಸಿರಾಟದ ರೀಸೆಟ್';

  @override
  String get profSlotEvening => 'ಸಂಜೆ';

  @override
  String get profSlotEveningDetail => 'ಇಂದು ಹೇಗಿತ್ತು?';

  @override
  String get profSlotWindDown => 'ವಿಶ್ರಾಂತಿ';

  @override
  String get profSlotWindDownDetail => 'ನಿದ್ರೆಗಾಗಿ ಬಾಡಿ ಸ್ಕ್ಯಾನ್';

  @override
  String get profTopicAppointments => 'ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್ ಜ್ಞಾಪನೆಗಳು';

  @override
  String get profTopicAppointmentsDetail => 'ಹಿಂದಿನ ದಿನ ಮತ್ತು 10 ನಿಮಿಷ ಮುನ್ನ';

  @override
  String get profTopicResults => 'ಫಲಿತಾಂಶಗಳು ಸಿದ್ಧ';

  @override
  String get profTopicResultsDetail => 'ಪರಿಶೀಲನೆ ಅಥವಾ ವರದಿ ಓದಲು ಸಿದ್ಧವಾದಾಗ';

  @override
  String get profTopicInsights => 'ವಾರದ ವಿಮರ್ಶೆ';

  @override
  String get profTopicInsightsDetail =>
      'ಭಾನುವಾರ ಸಂಜೆ, ನಿಮ್ಮ ವಾರದ ಒಂದು ಸಣ್ಣ ನೋಟ';

  @override
  String get profTopicCompanion => 'ಒಡನಾಡಿಯ ಚೆಕ್-ಇನ್‌ಗಳು';

  @override
  String get profTopicCompanionDetail =>
      'ಸಂಭಾಷಣೆ ಮುಂದುವರಿಸಲು ಆಗೊಮ್ಮೆ ಈಗೊಮ್ಮೆ ಒಂದು ನೆನಪು';

  @override
  String get profConsentAccountTitle => 'ನನ್ನ ಖಾತೆ ನಡೆಸಿ';

  @override
  String get profConsentAccountBody =>
      'Mettafy ನನಗಾಗಿ ಕೆಲಸ ಮಾಡಲು ನನ್ನ ಪ್ರೊಫೈಲ್, ಚೆಕ್-ಇನ್‌ಗಳು ಮತ್ತು ಫಲಿತಾಂಶಗಳನ್ನು ಸಂಗ್ರಹಿಸಿ.';

  @override
  String get profConsentPersonalisationTitle => 'ಸಲಹೆಗಳನ್ನು ವೈಯಕ್ತೀಕರಿಸಿ';

  @override
  String get profConsentPersonalisationBody =>
      'ದಿನಚರಿಗಳು, ಸಲಹೆಗಳು ಮತ್ತು ಟ್ರೆಂಡ್‌ಗಳನ್ನು ರೂಪಿಸಲು ನನ್ನ ಉತ್ತರಗಳು ಮತ್ತು ಚಟುವಟಿಕೆಯನ್ನು ಬಳಸಿ.';

  @override
  String get profConsentClinicalTitle => 'ನನ್ನ ತಜ್ಞರೊಂದಿಗೆ ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String profConsentClinicalBody(String pro) {
    return 'ನಾನು ಆರಿಸುವ ಫಲಿತಾಂಶಗಳು ಮತ್ತು ಸಾರಾಂಶಗಳನ್ನು, ಬುಕ್ ಮಾಡಿದ ಸಮಾಲೋಚನೆಗಳಿಗೆ ಮಾತ್ರ, $pro ನೋಡಬಹುದು.';
  }

  @override
  String get profConsentAiTitle => 'AI ಪ್ರಕ್ರಿಯೆ';

  @override
  String get profConsentAiBody =>
      'ನನಗೆ ಉತ್ತರಿಸಲು AI ಒಡನಾಡಿ ನನ್ನ ಫಲಿತಾಂಶಗಳು ಮತ್ತು ಚೆಕ್-ಇನ್‌ಗಳನ್ನು ಓದಬಹುದು. ಅದು ವೈದ್ಯಕೀಯ ತಜ್ಞರಲ್ಲ.';

  @override
  String get profConsentAudioTitle => 'ಧ್ವನಿ ರೆಕಾರ್ಡಿಂಗ್';

  @override
  String get profConsentAudioBody =>
      'ಧ್ವನಿ ಚೆಕ್-ಇನ್‌ಗಳಿಗಾಗಿ ನನ್ನ ಧ್ವನಿ ರೆಕಾರ್ಡ್ ಮಾಡಿ. ನಾನು ಆರಿಸದ ಹೊರತು ಉಳಿಸುವುದಿಲ್ಲ, ಆರಿಸಿದರೆ 7 ದಿನಗಳ ನಂತರ ಅಳಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get profConsentVideoTitle => 'ವೀಡಿಯೊ ರೆಕಾರ್ಡಿಂಗ್';

  @override
  String get profConsentVideoBody =>
      'ಚೆಕ್-ಇನ್‌ಗಾಗಿ ವೀಡಿಯೊ ರೆಕಾರ್ಡ್ ಮಾಡಿ. ಆ ಸೆಷನ್‌ಗೆ ಮಾತ್ರ ಬಳಕೆ, ಭಾವನೆಗಳಿಗಾಗಿ ಎಂದಿಗೂ ವಿಶ್ಲೇಷಿಸುವುದಿಲ್ಲ.';

  @override
  String get profConsentRemindersTitle => 'ಜ್ಞಾಪನೆಗಳು';

  @override
  String get profConsentRemindersBody =>
      'ನನ್ನ ದಿನಚರಿ ಮತ್ತು ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ಗಳಿಗೆ ಸೌಮ್ಯ ಜ್ಞಾಪನೆಗಳನ್ನು ಕಳುಹಿಸಿ.';

  @override
  String get profConsentImprovementTitle => 'Mettafy ಸುಧಾರಿಸಲು ಸಹಾಯ ಮಾಡಿ';

  @override
  String get profConsentImprovementBody =>
      'ಸಂಶೋಧನೆಗೆ ಮತ್ತು ಉತ್ಪನ್ನ ಸುಧಾರಿಸಲು ಗುರುತು ತೆಗೆದ, ಒಟ್ಟುಗೂಡಿಸಿದ ಡೇಟಾ ಬಳಸಿ. ನನ್ನ ಕ್ಲಿನಿಕಲ್ ಅಥವಾ ಮೀಡಿಯಾ ಡೇಟಾದ ಮೇಲೆ ಮಾಡೆಲ್‌ಗಳಿಗೆ ತರಬೇತಿ ನೀಡಲು ಎಂದಿಗೂ ಬಳಸುವುದಿಲ್ಲ.';

  @override
  String get profYourProfessional => 'ನಿಮ್ಮ ತಜ್ಞರು';

  @override
  String get profViaOnboarding => 'ಆನ್‌ಬೋರ್ಡಿಂಗ್';

  @override
  String get profViaSettings => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get profViaVoiceCheckIn => 'ಧ್ವನಿ ಚೆಕ್-ಇನ್';

  @override
  String get profViaBooking => 'ಬುಕಿಂಗ್';

  @override
  String get profViaCompanion => 'ಒಡನಾಡಿ';

  @override
  String get profRetRecordings => 'ಧ್ವನಿ ಮತ್ತು ವೀಡಿಯೊ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು';

  @override
  String get profRetRecordingsKept => 'ನೀವು ಆರಿಸದ ಹೊರತು ಉಳಿಸುವುದಿಲ್ಲ';

  @override
  String get profRetRecordingsDetail =>
      'ನೀವು ರೆಕಾರ್ಡಿಂಗ್ ಉಳಿಸಿದರೆ, 7 ದಿನಗಳ ನಂತರ ಅದನ್ನು ಅಳಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get profRetConversations => 'ಒಡನಾಡಿಯೊಂದಿಗಿನ ಸಂಭಾಷಣೆಗಳು';

  @override
  String get profRetConversationsKept => 'ನೀವು ಅಳಿಸುವವರೆಗೆ';

  @override
  String get profRetConversationsDetail =>
      'ಯಾವಾಗ ಬೇಕಾದರೂ ಒಂದನ್ನು ಅಥವಾ ಎಲ್ಲವನ್ನೂ ಅಳಿಸಿ.';

  @override
  String get profRetCheckIns => 'ಚೆಕ್-ಇನ್‌ಗಳು ಮತ್ತು ಮನಸ್ಥಿತಿ';

  @override
  String get profRetWhileOpen => 'ನಿಮ್ಮ ಖಾತೆ ತೆರೆದಿರುವವರೆಗೆ';

  @override
  String get profRetDeletedWithAccount => 'ನಿಮ್ಮ ಖಾತೆಯೊಂದಿಗೆ ಅಳಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get profRetScreening => 'ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶಗಳು';

  @override
  String get profRetClinicalNotes => 'ಕ್ಲಿನಿಕಲ್ ಟಿಪ್ಪಣಿಗಳು';

  @override
  String get profRetClinicalNotesKept => 'ಕಾನೂನು ಬಯಸುವಷ್ಟು ಕಾಲ';

  @override
  String get profRetClinicalNotesDetail =>
      'ವೈದ್ಯಕೀಯ ದಾಖಲೆ ನಿಯಮಗಳಡಿ ನಿಮ್ಮ ತಜ್ಞರು ಬರೆದು ಇಟ್ಟುಕೊಳ್ಳುತ್ತಾರೆ.';

  @override
  String get profSeeYou => 'ನೀವು';

  @override
  String get profSeeYouSees => 'ನಿಮ್ಮ ಖಾತೆಯಲ್ಲಿರುವ ಎಲ್ಲವೂ.';

  @override
  String get profSeePro => 'ನಿಮ್ಮ ತಜ್ಞರು';

  @override
  String get profSeeProSees =>
      'ಬುಕ್ ಮಾಡಿದ ಸಮಾಲೋಚನೆಗಾಗಿ ನೀವು ಹಂಚಿಕೊಳ್ಳುವುದು ಮಾತ್ರ. ನೀವು ಹಂಚಿಕೆ ನಿಲ್ಲಿಸಿದಾಗ ಪ್ರವೇಶ ಮುಗಿಯುತ್ತದೆ.';

  @override
  String get profSeeProNever =>
      'ನೀವು ಸಾರಾಂಶ ಹಂಚಿಕೊಳ್ಳದ ಹೊರತು, ಒಡನಾಡಿಯೊಂದಿಗಿನ ನಿಮ್ಮ ಸಂಭಾಷಣೆಗಳು.';

  @override
  String get profSeeAi => 'AI ಒಡನಾಡಿ';

  @override
  String get profSeeAiSees =>
      'AI ಪ್ರಕ್ರಿಯೆ ಆನ್ ಇರುವಾಗ, ನಿಮ್ಮ ಫಲಿತಾಂಶಗಳು ಮತ್ತು ಚೆಕ್-ಇನ್‌ಗಳು.';

  @override
  String get profSeeAiNever =>
      'ಕ್ಲಿನಿಕಲ್ ಟಿಪ್ಪಣಿಗಳು. ಹಂಚಿಕೊಂಡ ಆರೈಕೆ ಯೋಜನೆಯನ್ನು ಓದಬಹುದು, ಆದರೆ ಎಂದಿಗೂ ಬದಲಿಸುವುದಿಲ್ಲ.';

  @override
  String get profSeeAdmins => 'Mettafy ಅಡ್ಮಿನಿಸ್ಟ್ರೇಟರ್‌ಗಳು';

  @override
  String get profSeeAdminsSees =>
      'ಆಡಳಿತಕ್ಕಾಗಿ, ಖಾತೆಯ ಸ್ಥಿತಿ ಮತ್ತು ಸುರಕ್ಷತಾ ಘಟನೆಗಳು.';

  @override
  String get profSeeAdminsNever =>
      'ಯಾವುದೇ ಟಿಪ್ಪಣಿ, ಫಲಿತಾಂಶ ಅಥವಾ ಸಂಭಾಷಣೆಯ ಒಳವಿಷಯ.';

  @override
  String get profSeeOthers => 'ಉದ್ಯೋಗದಾತರು ಮತ್ತು ಇತರರು';

  @override
  String get profSeeOthersSees => 'ನಿಮ್ಮ ಬಗ್ಗೆ ಏನೂ ಇಲ್ಲ.';

  @override
  String get profSeeOthersNever => 'ಯಾವುದೇ ವೈಯಕ್ತಿಕ ಡೇಟಾ, ಎಂದಿಗೂ.';

  @override
  String get profGrantNothing => 'ಸದ್ಯಕ್ಕೆ ಏನೂ ಇಲ್ಲ';

  @override
  String get profGrantCatScreening => 'ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶಗಳು';

  @override
  String get profGrantCatTrends => 'ಟ್ರೆಂಡ್‌ಗಳು';

  @override
  String get profGrantCatAiSummaries => 'AI ಸಾರಾಂಶಗಳು';

  @override
  String get profGrantCatCheckIns => 'ಚೆಕ್-ಇನ್‌ಗಳು';

  @override
  String get profGoalSleep => 'ಉತ್ತಮ ನಿದ್ರೆ';

  @override
  String get profGoalCalm => 'ಹೆಚ್ಚು ಶಾಂತಿ';

  @override
  String get profGoalStress => 'ಒತ್ತಡ ನಿಭಾಯಿಸುವುದು';

  @override
  String get profGoalMood => 'ಮನಸ್ಥಿತಿ ಸುಧಾರಣೆ';

  @override
  String get profGoalFocus => 'ಉತ್ತಮ ಏಕಾಗ್ರತೆ';

  @override
  String get profGoalHabit => 'ದೈನಂದಿನ ಅಭ್ಯಾಸ ರೂಢಿಸಿಕೊಳ್ಳುವುದು';

  @override
  String get profDeviceBrowser => 'ಈ ಬ್ರೌಸರ್';

  @override
  String get profDevicePhone => 'ಈ ಫೋನ್';

  @override
  String get profDeviceIos => 'ಈ iPhone ಅಥವಾ iPad';

  @override
  String get profDeviceWindows => 'ಈ Windows ಕಂಪ್ಯೂಟರ್';

  @override
  String get profDeviceMac => 'ಈ Mac';

  @override
  String get profDeviceOther => 'ಈ ಸಾಧನ';

  @override
  String get profDeviceActiveNow => 'ಈಗ ಸಕ್ರಿಯ';

  @override
  String get profTopicAll => 'ಎಲ್ಲಾ';

  @override
  String get profTopicSleep => 'ನಿದ್ರೆ';

  @override
  String get profTopicStress => 'ಒತ್ತಡ';

  @override
  String get profTopicMood => 'ಮನಸ್ಥಿತಿ';

  @override
  String get profTopicCare => 'ಆರೈಕೆ ಪಡೆಯುವುದು';

  @override
  String get profTopicPrivacy => 'ಗೌಪ್ಯತೆ';

  @override
  String get profGuideSleepTitle => 'ವಿಶ್ರಾಂತಿಗೆ ಜಾರಲು ಯಾಕೆ ಸಮಯ ಬೇಕು';

  @override
  String get profGuideSleepSummary =>
      'ನಿದ್ರೆಗೆ ಮುನ್ನದ ಒಂದು ಗಂಟೆಯಲ್ಲಿ ಏನಾಗುತ್ತದೆ, ಮತ್ತು ಅದಕ್ಕೆ ಸಹಾಯ ಮಾಡುವ ಮೂರು ಸಣ್ಣ ದಾರಿಗಳು.';

  @override
  String get profGuideSleepBody1 =>
      'ನೀವು ಮಲಗುವುದಕ್ಕೂ ಸಾಕಷ್ಟು ಮುನ್ನವೇ ನಿಮ್ಮ ದೇಹ ನಿದ್ರೆಗೆ ಸಿದ್ಧವಾಗಲು ಆರಂಭಿಸುತ್ತದೆ. ಪ್ರಕಾಶಮಾನ ಸ್ಕ್ರೀನ್‌ಗಳು, ಕೆಲಸದ ಸಂದೇಶಗಳು ಮತ್ತು ಓಡುವ ಯೋಚನೆಗಳು ಆ ಪ್ರಕ್ರಿಯೆಯನ್ನು ತಡಮಾಡಬಹುದು.';

  @override
  String get profGuideSleepBody2 =>
      'ನಿಗದಿತ ವಿಶ್ರಾಂತಿ ಸಮಯ ಇಟ್ಟುಕೊಳ್ಳಿ, ಅದರ ನಂತರ ದೀಪ ಮಂದ ಮಾಡಿ, ಮತ್ತು ಹಾಸಿಗೆಯಲ್ಲಿ ಒಂದು ಚಿಕ್ಕ ಬಾಡಿ ಸ್ಕ್ಯಾನ್ ಮಾಡಿ.';

  @override
  String get profGuideSleepBody3 =>
      'ನಿದ್ರೆಯ ತೊಂದರೆಗಳು ಹಲವು ವಾರಗಳವರೆಗೆ ಮುಂದುವರಿದರೆ ಅಥವಾ ನಿಮ್ಮ ದಿನಗಳ ಮೇಲೆ ಪ್ರಭಾವ ಬೀರಿದರೆ, ತಜ್ಞರೊಂದಿಗೆ ಮಾತನಾಡಿ.';

  @override
  String get profGuideStressTitle => 'ಒತ್ತಡ: ಅದು ಏನು ಮತ್ತು ಏನು ಸಹಾಯ ಮಾಡುತ್ತದೆ';

  @override
  String get profGuideStressSummary =>
      'ಒತ್ತಡ ಒಂದು ಸಾಮಾನ್ಯ ಪ್ರತಿಕ್ರಿಯೆ. ಅದನ್ನು ಬೇಗ ಗುರುತಿಸಿ ಕಡಿಮೆ ಮಾಡುವುದು ಹೇಗೆ ಎಂದು ಇಲ್ಲಿದೆ.';

  @override
  String get profGuideStressBody1 =>
      'ಅಲ್ಪಾವಧಿಯ ಒತ್ತಡ ನಮಗೆ ಕ್ರಿಯಾಶೀಲರಾಗಲು ಸಹಾಯ ಮಾಡುತ್ತದೆ. ಅದು ನಿರಂತರವಾಗಿದ್ದರೆ, ನಿದ್ರೆ, ಮನಸ್ಥಿತಿ ಮತ್ತು ಏಕಾಗ್ರತೆ ಹಾಳಾಗಬಹುದು.';

  @override
  String get profGuideStressBody2 =>
      'ಉದ್ದವಾದ ಹೊರ ಉಸಿರಿನೊಂದಿಗೆ ನಿಧಾನ ಉಸಿರಾಟ, ಒಂದು ಸಣ್ಣ ನಡಿಗೆ ಅಥವಾ ನಿಮಗೆ ಏನು ಅನಿಸುತ್ತಿದೆ ಎಂದು ಹೆಸರಿಸುವುದು ಕೆಲವೇ ನಿಮಿಷಗಳಲ್ಲಿ ಅದನ್ನು ಕಡಿಮೆ ಮಾಡಬಹುದು.';

  @override
  String get profGuideLowTitle => 'ಬೇಸರದ ದಿನಗಳು ಮತ್ತು ಅವುಗಳನ್ನು ಎದುರಿಸುವುದು';

  @override
  String get profGuideLowSummary =>
      'ಎಲ್ಲವೂ ಭಾರವೆನಿಸುವ ದಿನಗಳಿಗೆ ಸಣ್ಣ ಹೆಜ್ಜೆಗಳು.';

  @override
  String get profGuideLowBody1 =>
      'ಬೇಸರದ ದಿನ, ಸಣ್ಣ ಗುರಿ ಇಟ್ಟುಕೊಳ್ಳಿ: ಒಂದು ಲೋಟ ನೀರು, ಸ್ನೇಹಿತರಿಗೆ ಒಂದು ಸಂದೇಶ, ಐದು ನಿಮಿಷ ಹೊರಗೆ.';

  @override
  String get profGuideLowBody2 =>
      'ಎರಡು ವಾರ ಅಥವಾ ಹೆಚ್ಚು ಕಾಲ ಹೆಚ್ಚಿನ ದಿನಗಳಲ್ಲಿ ಮನಸ್ಸು ಬೇಸರವಾಗಿದ್ದರೆ, ತಜ್ಞರು ಸಹಾಯ ಮಾಡಬಹುದು.';

  @override
  String get profGuideChooseTitle => 'ತಜ್ಞರನ್ನು ಆರಿಸುವುದು';

  @override
  String get profGuideChooseSummary =>
      'ಮನೋವೈದ್ಯರೇ, ಮನಶ್ಶಾಸ್ತ್ರಜ್ಞರೇ ಅಥವಾ ಕೌನ್ಸೆಲರೇ? ಪ್ರತಿಯೊಬ್ಬರೂ ಏನು ಮಾಡುತ್ತಾರೆ ಮತ್ತು ಹೇಗೆ ಆರಿಸುವುದು.';

  @override
  String get profGuideChooseBody1 =>
      'ಮನೋವೈದ್ಯರು ರೋಗನಿರ್ಣಯ ಮಾಡಬಲ್ಲ ಮತ್ತು ಔಷಧ ಸೂಚಿಸಬಲ್ಲ ವೈದ್ಯರು. ಮನಶ್ಶಾಸ್ತ್ರಜ್ಞರು ಮತ್ತು ಕೌನ್ಸೆಲರ್‌ಗಳು ಮಾತಿನ ಚಿಕಿತ್ಸೆ ನೀಡುತ್ತಾರೆ.';

  @override
  String get profGuideChooseBody2 =>
      'ಭಾಷೆ, ದಿನದ ಸಮಯ ಮತ್ತು ವಿಧಾನದ ಪ್ರಕಾರ ಫಿಲ್ಟರ್ ಮಾಡಬಹುದು, ಮತ್ತು ಯಾವಾಗ ಬೇಕಾದರೂ ತಜ್ಞರನ್ನು ಬದಲಿಸಬಹುದು.';

  @override
  String get profGuideScreeningTitle => 'ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶದ ಅರ್ಥ';

  @override
  String get profGuideScreeningSummary =>
      'ಸ್ಕ್ರೀನಿಂಗ್ ಫಲಿತಾಂಶ ಮಾತುಕತೆಗೆ ಒಂದು ಆರಂಭ ಬಿಂದು, ರೋಗನಿರ್ಣಯವಲ್ಲ.';

  @override
  String get profGuideScreeningBody1 =>
      'ಪ್ರಶ್ನಾವಳಿಗಳು ಗಮನ ಕೊಡಬೇಕಾದ ಅಂಶಗಳನ್ನು ತೋರಿಸುತ್ತವೆ. ಅರ್ಹ ತಜ್ಞರು ಮಾತ್ರ ರೋಗನಿರ್ಣಯ ಮಾಡಬಹುದು.';

  @override
  String get profGuideScreeningBody2 =>
      'ಫಲಿತಾಂಶಗಳನ್ನು ತಟಸ್ಥ ಮಟ್ಟಗಳಲ್ಲಿ ತೋರಿಸಲಾಗುತ್ತದೆ, ಮತ್ತು ಅವುಗಳನ್ನು ಯಾರು ನೋಡಬೇಕು ಎಂದು ನೀವೇ ನಿರ್ಧರಿಸುತ್ತೀರಿ.';

  @override
  String get profGuideDataTitle => 'ನಿಮ್ಮ ಡೇಟಾ, ನಿಮ್ಮ ಆಯ್ಕೆ';

  @override
  String get profGuideDataSummary =>
      'Mettafy ಏನನ್ನು ಇಟ್ಟುಕೊಳ್ಳುತ್ತದೆ, ಎಷ್ಟು ಕಾಲ, ಮತ್ತು ಅದನ್ನು ನಿಮ್ಮೊಂದಿಗೆ ಕೊಂಡೊಯ್ಯುವುದು ಹೇಗೆ.';

  @override
  String get profGuideDataBody1 =>
      'ನಿಮ್ಮ ಡೇಟಾದ ಪ್ರತಿ ಬಳಕೆಗೂ ಪ್ರತ್ಯೇಕ ಸಮ್ಮತಿ ಇದೆ, ಮತ್ತು ಯಾವುದೇ ಐಚ್ಛಿಕ ಸಮ್ಮತಿಯನ್ನು ಆಫ್ ಮಾಡಬಹುದು.';

  @override
  String get profGuideDataBody2 =>
      'ಸೆಟ್ಟಿಂಗ್‌ಗಳು, ಗೌಪ್ಯತೆ ಮತ್ತು ಡೇಟಾದಲ್ಲಿ ಪ್ರತಿ ರಫ್ತು ಮಾಡಿ ಅಥವಾ ಅಳಿಸಲು ವಿನಂತಿಸಿ.';

  @override
  String get profFaqTherapyQ => 'Mettafy ಚಿಕಿತ್ಸೆಗೆ ಬದಲಿಯೇ?';

  @override
  String get profFaqTherapyA =>
      'ಇಲ್ಲ. Mettafy ದಿನನಿತ್ಯ ನಿಮ್ಮ ಯೋಗಕ್ಷೇಮಕ್ಕೆ ಬೆಂಬಲ ನೀಡುತ್ತದೆ ಮತ್ತು ಅರ್ಹ ತಜ್ಞರನ್ನು ತಲುಪಲು ಸಹಾಯ ಮಾಡುತ್ತದೆ. ಇದು ರೋಗನಿರ್ಣಯ ಅಥವಾ ಚಿಕಿತ್ಸೆ ಮಾಡುವುದಿಲ್ಲ.';

  @override
  String get profFaqClinicianQ => 'AI ಒಡನಾಡಿ ವೈದ್ಯಕೀಯ ತಜ್ಞರೇ?';

  @override
  String get profFaqClinicianA =>
      'ಇಲ್ಲ. ಒಡನಾಡಿ ಒಂದು AI. ಇದು ಆತ್ಮಾವಲೋಕನಕ್ಕೆ ಮತ್ತು ಚಟುವಟಿಕೆಗಳನ್ನು ಹುಡುಕಲು ಸಹಾಯ ಮಾಡಬಲ್ಲದು, ಮತ್ತು ಅಗತ್ಯವಿದ್ದಾಗ ನಿಮ್ಮನ್ನು ಜನರ ಕಡೆಗೆ ಕಳುಹಿಸುತ್ತದೆ.';

  @override
  String get profFaqWatchQ => 'ನನ್ನ ಸಂಭಾಷಣೆಗಳನ್ನು ಯಾರಾದರೂ ನೋಡುತ್ತಾರೆಯೇ?';

  @override
  String get profFaqWatchA =>
      'ನಿಮ್ಮ ಸಂಭಾಷಣೆಗಳನ್ನು ಯಾರೂ ನೇರವಾಗಿ ಗಮನಿಸುವುದಿಲ್ಲ. Mettafy ತುರ್ತು ಸೇವೆಯಲ್ಲ. ತುರ್ತು ಸಹಾಯ ಬೇಕಿದ್ದರೆ, ತಕ್ಷಣದ ಸಹಾಯ ಬಳಸಿ.';

  @override
  String get profFaqResultsQ => 'ನನ್ನ ಫಲಿತಾಂಶಗಳನ್ನು ಯಾರು ನೋಡಬಹುದು?';

  @override
  String get profFaqResultsA =>
      'ನೀವು ಮಾತ್ರ, ಬುಕ್ ಮಾಡಿದ ಸಮಾಲೋಚನೆಗಾಗಿ ತಜ್ಞರೊಂದಿಗೆ ಹಂಚಿಕೊಳ್ಳಲು ನೀವು ಆರಿಸದ ಹೊರತು. ಯಾವಾಗ ಬೇಕಾದರೂ ಹಂಚಿಕೆ ನಿಲ್ಲಿಸಬಹುದು.';

  @override
  String get profFaqCrisisQ => 'ತುರ್ತು ಬೆಂಬಲ Pro ನ ಭಾಗವೇ?';

  @override
  String get profFaqCrisisA =>
      'ಇಲ್ಲ. ತಕ್ಷಣದ ಸಹಾಯ, ತುರ್ತು ಸಹಾಯವಾಣಿಗಳು ಮತ್ತು ಗ್ರೌಂಡಿಂಗ್ ವ್ಯಾಯಾಮಗಳು ಎಲ್ಲರಿಗೂ, ಯಾವಾಗಲೂ ಉಚಿತ.';

  @override
  String get profFaqDeleteQ => 'ನನ್ನ ಡೇಟಾ ಅಳಿಸುವುದು ಹೇಗೆ?';

  @override
  String get profFaqDeleteA =>
      'ಸೆಟ್ಟಿಂಗ್‌ಗಳು, ಗೌಪ್ಯತೆ ಮತ್ತು ಡೇಟಾಗೆ ಹೋಗಿ. ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು, ಸಂಭಾಷಣೆಗಳು ಮತ್ತು ಫಲಿತಾಂಶಗಳನ್ನು ಪ್ರತ್ಯೇಕವಾಗಿ ಒಂದೇ ಹಂತದಲ್ಲಿ ಅಳಿಸಬಹುದು, ಅಥವಾ ನಿಮ್ಮ ಪೂರ್ಣ ಖಾತೆಯನ್ನು ಅಳಿಸಬಹುದು.';

  @override
  String get profProfileTitle => 'ಪ್ರೊಫೈಲ್';

  @override
  String get profSettingsTitle => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get profDisclaimer =>
      'Mettafy ಯೋಗಕ್ಷೇಮಕ್ಕೆ ಬೆಂಬಲ ನೀಡುತ್ತದೆ. ಇದು ರೋಗನಿರ್ಣಯ ಮಾಡುವುದಿಲ್ಲ.';

  @override
  String get profResourcesTitle => 'ಸಂಪನ್ಮೂಲಗಳು';

  @override
  String get profResourcesSubtitle =>
      'ಮಾರ್ಗದರ್ಶಿಗಳು, ಉತ್ತರಗಳು ಮತ್ತು ಕರೆ ಮಾಡಬಹುದಾದ ಜನರು.';

  @override
  String get profGuidesHeader => 'ಮಾರ್ಗದರ್ಶಿಗಳು';

  @override
  String get profCommonQuestions => 'ಸಾಮಾನ್ಯ ಪ್ರಶ್ನೆಗಳು';

  @override
  String profAccountCardLabel(String name) {
    return 'ಖಾತೆ, $name';
  }

  @override
  String get profGroupAccount => 'ಖಾತೆ';

  @override
  String get profPlanProSubtitle => 'Mettafy Pro. ತಕ್ಷಣದ ಸಹಾಯ ಯಾವಾಗಲೂ ಉಚಿತ';

  @override
  String get profPlanFreeSubtitle => 'ಉಚಿತ ಪ್ಲಾನ್. ತಕ್ಷಣದ ಸಹಾಯ ಯಾವಾಗಲೂ ಉಚಿತ';

  @override
  String get profGroupPrivacy => 'ಗೌಪ್ಯತೆ';

  @override
  String get profGroupPreferences => 'ಆದ್ಯತೆಗಳು';

  @override
  String get profAppearance => 'ಗೋಚರತೆ';

  @override
  String get profGroupSupport => 'ಬೆಂಬಲ';

  @override
  String get profHelpNow => 'ತಕ್ಷಣದ ಸಹಾಯ';

  @override
  String get profHelpNowSubtitle =>
      'ತುರ್ತು ಸಹಾಯವಾಣಿಗಳು ಮತ್ತು ಗ್ರೌಂಡಿಂಗ್. ಯಾವಾಗಲೂ ಉಚಿತ.';

  @override
  String get profSecAccount => 'ಖಾತೆ';

  @override
  String get profSecAccountSub => 'ಹೆಸರು, ಇಮೇಲ್, ಸೈನ್ ಇನ್ ಮತ್ತು ಸಾಧನಗಳು';

  @override
  String get profSecAccountIntro =>
      'ನಿಮ್ಮನ್ನು ಗುರುತಿಸುವ ವಿವರಗಳು, ಮತ್ತು ಸೈನ್ ಇನ್ ಆಗಿರುವ ಸಾಧನಗಳು.';

  @override
  String get profSecNotifications => 'ಅಧಿಸೂಚನೆಗಳು';

  @override
  String get profSecNotificationsSub => 'ಜ್ಞಾಪನೆಗಳು, ಶಾಂತ ಸಮಯ, ಎಲ್ಲಾ ವಿರಾಮ';

  @override
  String get profSecNotificationsIntro =>
      'Mettafy ನಿಮಗೆ ಯಾವಾಗ ನೆನಪಿಸಬಹುದು ಎಂದು ಆರಿಸಿ. ಅಧಿಸೂಚನೆಗಳು ಲಾಕ್ ಸ್ಕ್ರೀನ್‌ನಲ್ಲಿ ಫಲಿತಾಂಶಗಳು, ತಜ್ಞರ ಹೆಸರುಗಳು ಅಥವಾ ಸಂಭಾಷಣೆಯ ಪಠ್ಯವನ್ನು ಎಂದಿಗೂ ತೋರಿಸುವುದಿಲ್ಲ.';

  @override
  String get profSecPrivacy => 'ಗೌಪ್ಯತೆ ಮತ್ತು ಡೇಟಾ';

  @override
  String get profSecPrivacySub =>
      'ಪ್ರವೇಶ, ರಫ್ತು, ಅಳಿಸುವಿಕೆ ಮತ್ತು ಉಳಿಸಿಡುವ ಅವಧಿ';

  @override
  String get profSecPrivacyIntro =>
      'ನಿಮ್ಮ ಡೇಟಾ ನಿಮ್ಮದು. ಏನನ್ನು ಇಟ್ಟುಕೊಳ್ಳಲಾಗಿದೆ ಎಂದು ನೋಡಿ, ಪ್ರತಿ ತೆಗೆದುಕೊಳ್ಳಿ, ಅಥವಾ ಅಳಿಸಲು ನಮ್ಮನ್ನು ಕೇಳಿ.';

  @override
  String get profSecConsents => 'ಸಮ್ಮತಿಗಳು';

  @override
  String get profSecConsentsSub =>
      'ನೀವು ಏನಕ್ಕೆ ಒಪ್ಪಿದ್ದೀರಿ, ಯಾವಾಗ, ಮತ್ತು ಅದನ್ನು ಹೇಗೆ ಬದಲಿಸುವುದು';

  @override
  String get profSecConsentsIntro =>
      'ನಿಮ್ಮ ಡೇಟಾದ ಪ್ರತಿ ಬಳಕೆಗೂ ಪ್ರತ್ಯೇಕ ಸಮ್ಮತಿ ಇದೆ. ಐಚ್ಛಿಕವಾದವುಗಳನ್ನು ಯಾವಾಗ ಬೇಕಾದರೂ ಆಫ್ ಮಾಡಬಹುದು, ಮತ್ತು ಪ್ರತಿ ಬದಲಾವಣೆಯನ್ನೂ ದಾಖಲಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get profSecAccessibility => 'ಪ್ರವೇಶಸಾಧ್ಯತೆ';

  @override
  String get profSecAccessibilitySub =>
      'ಅಕ್ಷರದ ಗಾತ್ರ, ಚಲನೆ, ಶೀರ್ಷಿಕೆಗಳು, ಕಾಂಟ್ರಾಸ್ಟ್';

  @override
  String get profSecAccessibilityIntro =>
      'Mettafy ಅನ್ನು ಓದಲು, ಕೇಳಲು ಮತ್ತು ಬಳಸಲು ಸುಲಭವಾಗಿಸಿ. ನಿಮ್ಮ ಸಾಧನದ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನೂ ಯಾವಾಗಲೂ ಗೌರವಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get profSecSubscription => 'ಚಂದಾದಾರಿಕೆ';

  @override
  String get profSecSubscriptionSub => 'ನಿಮ್ಮ ಪ್ಲಾನ್. ತಕ್ಷಣದ ಸಹಾಯ ಯಾವಾಗಲೂ ಉಚಿತ';

  @override
  String get profSecSubscriptionIntro =>
      'ನಿಮಗೆ ಹೊಂದುವ ಪ್ಲಾನ್ ಆರಿಸಿ. ಸುರಕ್ಷತಾ ಬೆಂಬಲ ಎಂದಿಗೂ ಯಾವುದೇ ಪ್ಲಾನ್‌ನ ಭಾಗವಲ್ಲ.';

  @override
  String get profSecLanguage => 'ಭಾಷೆ';

  @override
  String get profSecLanguageSub => 'Mettafy ಮಾತನಾಡುವ ಭಾಷೆ';

  @override
  String get profSecLanguageIntro =>
      'ಇನ್ನೂ ಅನುವಾದವಾಗದ ವಿಷಯವನ್ನು ಇಂಗ್ಲಿಷ್‌ನಲ್ಲಿ ತೋರಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get profSecAppearance => 'ಗೋಚರತೆ';

  @override
  String get profSecAppearanceSub => 'ಲೈಟ್, ಡಾರ್ಕ್ ಅಥವಾ ನಿಮ್ಮ ಸಾಧನದಂತೆ';

  @override
  String get profSecAppearanceIntro =>
      'ಡಾರ್ಕ್ ಒಂದು ಪೂರ್ಣ ಥೀಮ್, ಕೇವಲ ಬಣ್ಣ ತಿರುಗಿಸುವುದಲ್ಲ.';

  @override
  String get profSecHelp => 'ಸಹಾಯ ಮತ್ತು ಕಾನೂನು';

  @override
  String get profSecHelpSub => 'ಬೆಂಬಲ, ನಿಯಮಗಳು ಮತ್ತು ಗೌಪ್ಯತಾ ಸೂಚನೆ';

  @override
  String get profSecHelpIntro =>
      'ಉತ್ತರಗಳು, ಮಾತನಾಡಲು ಜನರು, ಮತ್ತು Mettafy ಅನ್ನು ನಿಯಂತ್ರಿಸುವ ದಾಖಲೆಗಳು.';

  @override
  String get profSaveIdle => 'ನಿಮ್ಮ ಖಾತೆಗೆ, ಎಲ್ಲಾ ಸಾಧನಗಳಲ್ಲಿ ಉಳಿಸಲಾಗಿದೆ.';

  @override
  String get profSaveSaving => 'ಉಳಿಸಲಾಗುತ್ತಿದೆ…';

  @override
  String get profSaveSaved => 'ನಿಮ್ಮ ಖಾತೆಗೆ ಉಳಿಸಲಾಗಿದೆ.';

  @override
  String get profSaveFailed =>
      'ಇನ್ನೂ ನಿಮ್ಮ ಖಾತೆಗೆ ಉಳಿಸಿಲ್ಲ. ಈ ಸಾಧನದಲ್ಲಿ ಇದು ಅನ್ವಯವಾಗುತ್ತದೆ; ನೀವು ಮತ್ತೆ ಆನ್‌ಲೈನ್ ಬಂದಾಗ ಮತ್ತೆ ಬದಲಿಸಿ.';

  @override
  String get profSearchGuides => 'ಮಾರ್ಗದರ್ಶಿಗಳನ್ನು ಹುಡುಕಿ';

  @override
  String get profA11yTextSize => 'ಅಕ್ಷರದ ಗಾತ್ರ';

  @override
  String profPercent(int percent) {
    return '$percent%';
  }

  @override
  String profPercentSpoken(int percent) {
    return '$percent ಶೇಕಡಾ';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent%. ನಿಮ್ಮ ಸಾಧನದ ಅಕ್ಷರ ಗಾತ್ರ ಇದರ ಮೇಲೆ ಸೇರುತ್ತದೆ.';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent% · ಡೀಫಾಲ್ಟ್. ನಿಮ್ಮ ಸಾಧನದ ಅಕ್ಷರ ಗಾತ್ರ ಇದರ ಮೇಲೆ ಸೇರುತ್ತದೆ.';
  }

  @override
  String get profA11yMotion => 'ಚಲನೆ';

  @override
  String get profA11yReduceMotion => 'ಚಲನೆ ಕಡಿಮೆ ಮಾಡಿ';

  @override
  String get profA11yReduceMotionSystem =>
      'ನಿಮ್ಮ ಸಾಧನದ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಆನ್ ಆಗಿದೆ, ಹಾಗಾಗಿ Mettafy ಈಗಾಗಲೇ ಸ್ಥಿರವಾಗಿರುತ್ತದೆ.';

  @override
  String get profA11yReduceMotionBody =>
      'ಮತ್ತೆ ಮತ್ತೆ ಆಡುವ ಅನಿಮೇಶನ್‌ಗಳನ್ನು ನಿಲ್ಲಿಸಿ, ಸ್ಲೈಡ್‌ಗಳ ಬದಲು ಸೌಮ್ಯ ಫೇಡ್‌ಗಳನ್ನು ಬಳಸುತ್ತದೆ.';

  @override
  String get profA11yBreathCount => 'ಸ್ಕ್ರೀನ್ ಮೇಲೆ ಉಸಿರು ಎಣಿಸಿ';

  @override
  String get profA11yBreathCountBody => 'ಉಸಿರಾಟದ ವೃತ್ತದ ಜೊತೆಗೆ ಕಾಣುವ ಎಣಿಕೆ.';

  @override
  String get profA11yHearing => 'ಶ್ರವಣ';

  @override
  String get profA11yCaptions => 'ಡೀಫಾಲ್ಟ್ ಆಗಿ ಶೀರ್ಷಿಕೆಗಳು ಆನ್';

  @override
  String get profA11yCaptionsBody =>
      'ಪ್ರತಿ ವೀಡಿಯೊ ಸೆಷನ್ ಮತ್ತು ಸಮಾಲೋಚನಾ ರೆಕಾರ್ಡಿಂಗ್‌ಗೆ.';

  @override
  String get profA11yTranscripts => 'ಪ್ರತಿಲಿಪಿಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get profA11yTranscriptsBody =>
      'ಪ್ರತಿ ಆಡಿಯೊ ಸೆಷನ್‌ನ ಕೆಳಗೆ ಓದಬಹುದಾದ ಪ್ರತಿಲಿಪಿ.';

  @override
  String get profA11ySeeing => 'ದೃಷ್ಟಿ ಮತ್ತು ಸ್ಪರ್ಶ';

  @override
  String get profA11yContrast => 'ಹೆಚ್ಚಿನ ಕಾಂಟ್ರಾಸ್ಟ್';

  @override
  String get profA11yContrastBody =>
      'ಗಾಢವಾದ ಅಂಚುಗಳು ಮತ್ತು ಅಕ್ಷರಗಳು. ಬಣ್ಣ ಮಾತ್ರ ಎಂದಿಗೂ ಅರ್ಥ ಸೂಚಿಸುವುದಿಲ್ಲ.';

  @override
  String get profA11yHaptics => 'ಹ್ಯಾಪ್ಟಿಕ್ಸ್';

  @override
  String get profA11yHapticsBody =>
      'ಉಸಿರಾಟದ ಸೂಚನೆಗಳು ಮತ್ತು ದೃಢೀಕರಣಗಳಿಗೆ ಸೌಮ್ಯ ಕಂಪನ.';

  @override
  String get profA11yScreenReaders =>
      'Mettafy, TalkBack, VoiceOver ಮತ್ತು ಕೀಬೋರ್ಡ್ ನ್ಯಾವಿಗೇಶನ್‌ನೊಂದಿಗೆ ಕೆಲಸ ಮಾಡುತ್ತದೆ. ಪ್ರತಿ ನಿಯಂತ್ರಣಕ್ಕೂ ಲೇಬಲ್ ಮತ್ತು ಕಾಣುವ ಫೋಕಸ್ ರಿಂಗ್ ಇದೆ.';

  @override
  String profA11yPreviewLabel(int percent) {
    return '$percent ಶೇಕಡಾದಲ್ಲಿ ಪ್ರಿವ್ಯೂ';
  }

  @override
  String get profA11yPreview => 'ಪ್ರಿವ್ಯೂ';

  @override
  String get profA11yPreviewTitle => 'ಹೆಚ್ಚು ಶಾಂತವಾದ ಸಂಜೆಗಳು';

  @override
  String get profA11yPreviewBody =>
      'ಕಳೆದ 7 ದಿನಗಳಲ್ಲಿ 5 ದಿನ ನೀವು ಚೆಕ್-ಇನ್ ಮಾಡಿದ್ದೀರಿ, ಮತ್ತು ವಿಶ್ರಾಂತಿಗೆ ಜಾರಲು ಕಡಿಮೆ ಸಮಯ ಬೇಕಾಗುತ್ತಿದೆ.';

  @override
  String get profErrorGeneric => 'ಏನೋ ತಪ್ಪಾಗಿದೆ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get profYourDetails => 'ನಿಮ್ಮ ವಿವರಗಳು';

  @override
  String get profChangePassword => 'ಪಾಸ್‌ವರ್ಡ್ ಬದಲಿಸಿ';

  @override
  String get profTwoStepSetupTitle => 'ಎರಡು ಹಂತದ ಪರಿಶೀಲನೆ ಹೊಂದಿಸಿ';

  @override
  String get profNameRequired => 'ನಿಮ್ಮನ್ನು ಏನೆಂದು ಕರೆಯಬೇಕು ಎಂದು ತಿಳಿಸಿ';

  @override
  String get profDetailsSaved => 'ವಿವರಗಳನ್ನು ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get profCallYouLabel => 'ನಿಮ್ಮನ್ನು ಏನೆಂದು ಕರೆಯಲಿ?';

  @override
  String get profFullName => 'ಪೂರ್ಣ ಹೆಸರು';

  @override
  String get profFullNameHelper => 'ನೀವು ಬುಕ್ ಮಾಡುವ ತಜ್ಞರಿಗೆ ತೋರಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get profChangeEmailNote =>
      'ನಿಮ್ಮ ಇಮೇಲ್ ಬದಲಿಸಲು, ಬೆಂಬಲ ತಂಡವನ್ನು ಸಂಪರ್ಕಿಸಿ.';

  @override
  String get profSave => 'ಉಳಿಸಿ';

  @override
  String get profCurrentPasswordRequired => 'ನಿಮ್ಮ ಈಗಿನ ಪಾಸ್‌ವರ್ಡ್ ನಮೂದಿಸಿ';

  @override
  String get profPasswordRule =>
      'ಕನಿಷ್ಠ 12 ಅಕ್ಷರಗಳು. ಒಂದು ಚಿಕ್ಕ ವಾಕ್ಯ ಚೆನ್ನಾಗಿ ಕೆಲಸ ಮಾಡುತ್ತದೆ.';

  @override
  String get profPasswordsDiffer => 'ಎರಡು ಹೊಸ ಪಾಸ್‌ವರ್ಡ್‌ಗಳು ಬೇರೆ ಬೇರೆಯಾಗಿವೆ';

  @override
  String get profPasswordChanged => 'ಪಾಸ್‌ವರ್ಡ್ ಬದಲಾಗಿದೆ';

  @override
  String get profCurrentPassword => 'ಈಗಿನ ಪಾಸ್‌ವರ್ಡ್';

  @override
  String get profNewPassword => 'ಹೊಸ ಪಾಸ್‌ವರ್ಡ್';

  @override
  String get profNewPasswordAgain => 'ಹೊಸ ಪಾಸ್‌ವರ್ಡ್ ಮತ್ತೊಮ್ಮೆ';

  @override
  String get profCodeRequired => '6 ಅಂಕೆಯ ಕೋಡ್ ನಮೂದಿಸಿ';

  @override
  String get profTwoStepOn => 'ಎರಡು ಹಂತದ ಪರಿಶೀಲನೆ ಆನ್ ಆಗಿದೆ';

  @override
  String get profTwoStepLoadError => 'ಹೊಂದಿಸುವಿಕೆ ಆರಂಭಿಸಲು ಆಗಲಿಲ್ಲ';

  @override
  String get profTwoStepStep1 =>
      '1. ದೃಢೀಕರಣ ಆ್ಯಪ್‌ನಲ್ಲಿ (Google Authenticator ಅಥವಾ Microsoft Authenticator ನಂತಹ), ಖಾತೆ ಸೇರಿಸಿ ಮತ್ತು ಸೆಟಪ್ ಕೀ ನಮೂದಿಸುವ ಆಯ್ಕೆ ಆರಿಸಿ.';

  @override
  String get profSetupKeyCaption => 'ಸೆಟಪ್ ಕೀ · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return 'ಸೆಟಪ್ ಕೀ $key';
  }

  @override
  String get profCopySetupKey => 'ಸೆಟಪ್ ಕೀ ಕಾಪಿ ಮಾಡಿ';

  @override
  String get profKeyCopied => 'ಕೀ ಕಾಪಿ ಆಗಿದೆ';

  @override
  String get profTwoStepTimeBased =>
      'ಕೇಳಿದರೆ \"time based\" ಆರಿಸಿ. ಈ ಕೀಯನ್ನು ಖಾಸಗಿಯಾಗಿಡಿ.';

  @override
  String get profTwoStepStep2 => '2. ಆ್ಯಪ್ ತೋರಿಸುವ 6 ಅಂಕೆಯ ಕೋಡ್ ನಮೂದಿಸಿ.';

  @override
  String get profCode => 'ಕೋಡ್';

  @override
  String get profChecking => 'ಪರಿಶೀಲಿಸಲಾಗುತ್ತಿದೆ…';

  @override
  String get profTurnOn => 'ಆನ್ ಮಾಡಿ';

  @override
  String get profConsentsLoadError => 'ನಿಮ್ಮ ಸಮ್ಮತಿಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ಆಗಲಿಲ್ಲ';

  @override
  String get profCheckConnection => 'ನಿಮ್ಮ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get profConsentsIntro =>
      'ಸಮ್ಮತಿಯನ್ನು ಆಫ್ ಮಾಡಿದರೆ ಇನ್ನು ಮುಂದೆ ಆ ಬಳಕೆ ನಿಲ್ಲುತ್ತದೆ. ಈಗಾಗಲೇ ಸಂಗ್ರಹವಾಗಿರುವುದನ್ನು ಅದು ಅಳಿಸುವುದಿಲ್ಲ; ಅದನ್ನು ಗೌಪ್ಯತೆ ಮತ್ತು ಡೇಟಾದಲ್ಲಿ ಮಾಡಬಹುದು.';

  @override
  String get profAuditTrail => 'ಆಡಿಟ್ ದಾಖಲೆ';

  @override
  String get profAuditTrailBody => 'ನೀವು ಮಾಡಿದ ಪ್ರತಿ ಆಯ್ಕೆ, ಹೊಸದು ಮೊದಲು.';

  @override
  String get profShowFewer => 'ಕಡಿಮೆ ತೋರಿಸಿ';

  @override
  String profShowAllChanges(int count) {
    return 'ಎಲ್ಲಾ $count ಬದಲಾವಣೆಗಳನ್ನು ತೋರಿಸಿ';
  }

  @override
  String get profConsentOffPersonalisation =>
      'ಸಲಹೆಗಳು ಮತ್ತು ದಿನಚರಿಗಳು ನಿಮಗೆ ತಕ್ಕಂತೆ ಹೊಂದಿಕೊಳ್ಳುವುದನ್ನು ನಿಲ್ಲಿಸುತ್ತವೆ, ಮತ್ತು ಟ್ರೆಂಡ್‌ಗಳು ಅಪ್‌ಡೇಟ್ ಆಗುವುದಿಲ್ಲ. ನಿಮ್ಮ ದಿನಚರಿ ಹಾಗೆಯೇ ಇರುತ್ತದೆ.';

  @override
  String profConsentOffClinical(String pro) {
    return 'ನೀವು ಹಂಚಿಕೊಂಡ ಯಾವುದನ್ನೂ $pro ಇನ್ನು ನೋಡುವುದಿಲ್ಲ. ನಿಮ್ಮ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್ ಬುಕ್ ಆಗಿಯೇ ಇರುತ್ತದೆ.';
  }

  @override
  String get profConsentOffAi =>
      'ಒಡನಾಡಿ ನಿಮ್ಮ ಫಲಿತಾಂಶಗಳು ಮತ್ತು ಚೆಕ್-ಇನ್‌ಗಳನ್ನು ಓದುವುದನ್ನು ನಿಲ್ಲಿಸುತ್ತದೆ. ಸಾಮಾನ್ಯ ವಿಷಯಗಳಲ್ಲಿ ಅದು ಇನ್ನೂ ನಿಮ್ಮೊಂದಿಗೆ ಮಾತನಾಡಬಹುದು.';

  @override
  String get profConsentOffAudio =>
      'ಧ್ವನಿ ಚೆಕ್-ಇನ್‌ಗಳು ಲಭ್ಯವಿರುವುದಿಲ್ಲ. ನೀವು ಯಾವಾಗಲೂ ಟೈಪ್ ಮಾಡಬಹುದು.';

  @override
  String get profConsentOffVideo =>
      'ವೀಡಿಯೊ ಚೆಕ್-ಇನ್‌ಗಳು ಲಭ್ಯವಿರುವುದಿಲ್ಲ. ಬೇರೇನೂ ಬದಲಾಗುವುದಿಲ್ಲ.';

  @override
  String get profConsentOffReminders =>
      'Mettafy ನಿಮಗೆ ಜ್ಞಾಪನೆಗಳನ್ನು ಕಳುಹಿಸುವುದನ್ನು ನಿಲ್ಲಿಸುತ್ತದೆ. ಬುಕಿಂಗ್ ದೃಢೀಕರಣಗಳು ಇಮೇಲ್ ಮೂಲಕ ಬರುತ್ತಲೇ ಇರುತ್ತವೆ.';

  @override
  String get profConsentOffImprovement =>
      'ನಿಮ್ಮ ಗುರುತು ತೆಗೆದ ಡೇಟಾವನ್ನು ಇನ್ನು ಸಂಶೋಧನೆಗೆ ಅಥವಾ Mettafy ಸುಧಾರಿಸಲು ಬಳಸುವುದಿಲ್ಲ.';

  @override
  String profConsentTurnOffTitle(String consent) {
    return '$consent ಆಫ್ ಮಾಡಬೇಕೇ?';
  }

  @override
  String get profTurnOff => 'ಆಫ್ ಮಾಡಿ';

  @override
  String get profKeepOn => 'ಆನ್ ಇರಲಿ';

  @override
  String profConsentTurnedOnToast(String consent) {
    return '$consent ಆನ್ ಆಗಿದೆ. ನಿಮ್ಮ ಆಡಿಟ್ ದಾಖಲೆಯಲ್ಲಿ ದಾಖಲಾಗಿದೆ.';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return '$consent ಆಫ್ ಆಗಿದೆ. ನಿಮ್ಮ ಆಡಿಟ್ ದಾಖಲೆಯಲ್ಲಿ ದಾಖಲಾಗಿದೆ.';
  }

  @override
  String get profRequired => 'ಅಗತ್ಯ';

  @override
  String get profStatusOn => 'ಆನ್';

  @override
  String get profStatusOff => 'ಆಫ್';

  @override
  String profStatusOnSince(String stamp, String via) {
    return '$stamp ರಿಂದ ಆನ್ · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return '$stamp ರಿಂದ ಆಫ್ · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return '$consent ಇತಿಹಾಸ ಮರೆಮಾಡಿ';
  }

  @override
  String profShowHistoryOf(String consent) {
    return '$consent ಇತಿಹಾಸ ತೋರಿಸಿ';
  }

  @override
  String get profHistory => 'ಇತಿಹಾಸ';

  @override
  String get profConsentRequiredNote =>
      'ನಿಮಗೆ ಖಾತೆ ಇರುವವರೆಗೆ ಅಗತ್ಯ. ಇದನ್ನು ಹಿಂಪಡೆಯಲು, ಗೌಪ್ಯತೆ ಮತ್ತು ಡೇಟಾದಲ್ಲಿ ನಿಮ್ಮ ಖಾತೆ ಅಳಿಸಿ.';

  @override
  String get profTurnedOn => 'ಆನ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String get profTurnedOff => 'ಆಫ್ ಮಾಡಲಾಗಿದೆ';

  @override
  String profConsentTurnedOn(String consent) {
    return '$consent ಆನ್ ಆಗಿದೆ';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return '$consent ಆಫ್ ಆಗಿದೆ';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => 'ಎಲ್ಲಾ ಜ್ಞಾಪನೆಗಳಿಗೆ ವಿರಾಮ';

  @override
  String get profPauseAllOn =>
      'ನೀವು ಮತ್ತೆ ಆನ್ ಮಾಡುವವರೆಗೆ ವಿರಾಮದಲ್ಲಿವೆ. ಬುಕಿಂಗ್ ದೃಢೀಕರಣಗಳು ಇಮೇಲ್ ಮೂಲಕ ಬರುತ್ತಲೇ ಇರುತ್ತವೆ.';

  @override
  String get profPauseAllOff =>
      'ಎಲ್ಲಾ ನೆನಪಿಸುವಿಕೆಗಳಿಂದ ವಿರಾಮ ತೆಗೆದುಕೊಳ್ಳಿ. ಏನೂ ಕಳೆದುಹೋಗುವುದಿಲ್ಲ.';

  @override
  String get profRoutineReminders => 'ದಿನಚರಿ ಜ್ಞಾಪನೆಗಳು';

  @override
  String get profRoutineRemindersBody =>
      'ನಿಮ್ಮ ದಿನದ ಪ್ರತಿ ಭಾಗಕ್ಕೆ ಒಂದು ಸೌಮ್ಯ ನೆನಪು.';

  @override
  String profSlotReminder(String slot) {
    return '$slot ಜ್ಞಾಪನೆ';
  }

  @override
  String get profOtherNotifications => 'ಇತರ ಅಧಿಸೂಚನೆಗಳು';

  @override
  String get profQuietHours => 'ಶಾಂತ ಸಮಯ';

  @override
  String get profQuietHoursBody => 'ಈ ಸಮಯಗಳ ನಡುವೆ ಯಾವುದೇ ಜ್ಞಾಪನೆಗಳಿಲ್ಲ.';

  @override
  String get profQuietFrom => 'ಇಂದ';

  @override
  String get profQuietStart => 'ಶಾಂತ ಸಮಯ ಆರಂಭ';

  @override
  String get profQuietUntil => 'ವರೆಗೆ';

  @override
  String get profQuietEnd => 'ಶಾಂತ ಸಮಯ ಅಂತ್ಯ';

  @override
  String get profLockScreenNote =>
      'ಅಧಿಸೂಚನೆಗಳು ಲಾಕ್ ಸ್ಕ್ರೀನ್‌ನಲ್ಲಿ ಫಲಿತಾಂಶಗಳು, ತಜ್ಞರ ಹೆಸರುಗಳು ಅಥವಾ ಸಂಭಾಷಣೆಯ ಪಠ್ಯವನ್ನು ಎಂದಿಗೂ ತೋರಿಸುವುದಿಲ್ಲ.';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return '$slot ಜ್ಞಾಪನೆಯ ಸಮಯ, $time. ಬದಲಿಸಿ';
  }

  @override
  String get profOwnDataTitle => 'ನಿಮ್ಮ ಡೇಟಾ ನಿಮ್ಮದು';

  @override
  String get profOwnDataBody =>
      'ಬುಕ್ ಮಾಡಿದ ಸಮಾಲೋಚನೆಗಾಗಿ ನೀವು ಹಂಚಿಕೊಂಡ ನಂತರವೇ ತಜ್ಞರು ನಿಮ್ಮ ಫಲಿತಾಂಶಗಳನ್ನು ನೋಡುತ್ತಾರೆ, ಮತ್ತು ನೀವು ಹಂಚಿಕೆ ನಿಲ್ಲಿಸಿದಾಗ ಪ್ರವೇಶ ಕಳೆದುಕೊಳ್ಳುತ್ತಾರೆ.';

  @override
  String get profRequestsLoadError =>
      'ನಿಮ್ಮ ಡೇಟಾ ವಿನಂತಿಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ಆಗಲಿಲ್ಲ';

  @override
  String get profYourData => 'ನಿಮ್ಮ ಡೇಟಾ';

  @override
  String get profSeeWhatWeHold => 'ನಾವು ಏನನ್ನು ಇಟ್ಟುಕೊಂಡಿದ್ದೇವೆ ಎಂದು ನೋಡಿ';

  @override
  String get profSeeWhatWeHoldSub => 'ನಿಮ್ಮ ಖಾತೆಯಲ್ಲಿರುವ ಪ್ರತಿ ರೀತಿಯ ಡೇಟಾ';

  @override
  String get profManageConsents => 'ಸಮ್ಮತಿಗಳನ್ನು ನಿರ್ವಹಿಸಿ';

  @override
  String get profManageConsentsSub =>
      'ನಿಮ್ಮ ಡೇಟಾದ ಪ್ರತಿ ಬಳಕೆಯನ್ನು ಆನ್ ಅಥವಾ ಆಫ್ ಮಾಡಿ';

  @override
  String get profDeleteOneStep => 'ಒಂದೇ ಹಂತದಲ್ಲಿ ಅಳಿಸಿ';

  @override
  String get profDeleteOneStepBody =>
      'ಇವುಗಳಲ್ಲಿ ಪ್ರತಿಯೊಂದೂ ಈ ಸಾಧನ ಮತ್ತು ನಮ್ಮ ಸರ್ವರ್‌ಗಳಿಂದ ಈಗಲೇ ಅಳಿಸುತ್ತದೆ.';

  @override
  String get profKeptRecordings => 'ಉಳಿಸಿದ ರೆಕಾರ್ಡಿಂಗ್‌ಗಳು';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary. ಚೆಕ್-ಇನ್ ಸಾರಾಂಶಗಳು ಉಳಿಯುತ್ತವೆ';
  }

  @override
  String get profEverySavedConversation => 'ಉಳಿಸಿದ ಪ್ರತಿ ಸಂಭಾಷಣೆ';

  @override
  String get profEveryResult => 'ಪ್ರತಿ ಫಲಿತಾಂಶ';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary. ಹಂಚಿಕೊಂಡ ಪ್ರತಿಗಳನ್ನೂ ಹಿಂಪಡೆಯಲಾಗುತ್ತದೆ';
  }

  @override
  String get profDeletionRequested => 'ಅಳಿಸಲು ವಿನಂತಿಸಲಾಗಿದೆ';

  @override
  String get profDeleteAccountData => 'ನನ್ನ ಖಾತೆ ಮತ್ತು ಡೇಟಾ ಅಳಿಸಿ';

  @override
  String profCancelBefore(String date) {
    return '$date ಕ್ಕೆ ಮುನ್ನ ಯಾವಾಗ ಬೇಕಾದರೂ ರದ್ದುಮಾಡಿ';
  }

  @override
  String get profDeleteAccountDataSub =>
      'ನೀವು ರದ್ದುಮಾಡದ ಹೊರತು, ಕೇಳಿದ 30 ದಿನಗಳ ನಂತರ ಪೂರ್ಣಗೊಳ್ಳುತ್ತದೆ';

  @override
  String get profDeleteConfirmTitle => 'ನಿಮ್ಮ ಖಾತೆ ಮತ್ತು ಡೇಟಾ ಅಳಿಸಬೇಕೇ?';

  @override
  String get profDeleteConfirmBody =>
      'ಇಂದಿನಿಂದ 30 ದಿನಗಳ ನಂತರ ನಾವು ನಿಮ್ಮ ಖಾತೆಯನ್ನು ಅಳಿಸುತ್ತೇವೆ. ಅಲ್ಲಿಯವರೆಗೆ ನೀವು ಸೈನ್ ಇನ್ ಮಾಡಿ ಅದನ್ನು ರದ್ದುಗೊಳಿಸಬಹುದು. ಅದರ ನಂತರ ನಿಮ್ಮ ಡೇಟಾ Mettafy ಯಿಂದ ಸುರಕ್ಷಿತ ಸಂಗ್ರಹಕ್ಕೆ ಹೋಗುತ್ತದೆ: ಅದೇ ಇಮೇಲ್ ಮತ್ತು ಪಾಸ್‌ವರ್ಡ್‌ನೊಂದಿಗೆ ಸೈನ್ ಇನ್ ಮಾಡಿ ಅದನ್ನು ಮರಳಿ ಪಡೆಯಿರಿ, ಅಥವಾ ಅದನ್ನು ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಲು ನಮ್ಮನ್ನು ಕೇಳಿ.';

  @override
  String get profRequestDeletion => 'ಅಳಿಸಲು ವಿನಂತಿಸಿ';

  @override
  String get profKeepMyAccount => 'ನನ್ನ ಖಾತೆ ಇರಲಿ';

  @override
  String get profDeletionRequestedToast =>
      'ಅಳಿಸಲು ವಿನಂತಿಸಲಾಗಿದೆ. ರದ್ದುಮಾಡಲು 30 ದಿನಗಳೊಳಗೆ ಸೈನ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get profWhatWeHold => 'ನಾವು ಇಟ್ಟುಕೊಂಡಿರುವುದು';

  @override
  String get profLoadErrorThis => 'ಇದನ್ನು ಲೋಡ್ ಮಾಡಲು ಆಗಲಿಲ್ಲ';

  @override
  String get profWhatWeHoldNote =>
      'ಒಳವಿಷಯ ನೋಡಲು ಪ್ರತಿ ರಫ್ತು ಮಾಡಿ. ಇಲ್ಲಿರುವ ಯಾವುದನ್ನೂ AI ಮಾಡೆಲ್‌ಗಳಿಗೆ ತರಬೇತಿ ನೀಡಲು ಬಳಸುವುದಿಲ್ಲ.';

  @override
  String get profYourExport => 'ನಿಮ್ಮ ರಫ್ತು';

  @override
  String profExportCopied(int kb) {
    return 'ನಿಮ್ಮ ಡೇಟಾದ ಪ್ರತಿ (JSON, $kb KB) ನಿಮ್ಮ ಕ್ಲಿಪ್‌ಬೋರ್ಡ್‌ನಲ್ಲಿದೆ. ಅದನ್ನು ಇಟ್ಟುಕೊಳ್ಳಲು ಒಂದು ಫೈಲ್‌ನಲ್ಲಿ ಪೇಸ್ಟ್ ಮಾಡಿ.';
  }

  @override
  String get profNotIncludedYet => 'ಇನ್ನೂ ಸೇರಿಸಿಲ್ಲ';

  @override
  String get profDone => 'ಮುಗಿಯಿತು';

  @override
  String get profExportCopy => 'ಪ್ರತಿ ರಫ್ತು ಮಾಡಿ';

  @override
  String get profExportCopySub => 'ನಿಮ್ಮ ಖಾತೆಯ ಎಲ್ಲವನ್ನೂ ಒಳಗೊಂಡ ಒಂದು ಫೈಲ್';

  @override
  String get profExportRequested => 'ರಫ್ತು ವಿನಂತಿಸಲಾಗಿದೆ';

  @override
  String get profExportPreparing => 'ನಿಮ್ಮ ರಫ್ತು ಸಿದ್ಧವಾಗುತ್ತಿದೆ';

  @override
  String profExportPreparingSub(String date) {
    return '$date ರಂದು ವಿನಂತಿಸಲಾಗಿದೆ. ಸಿದ್ಧವಾಗಿದೆಯೇ ಎಂದು ನೋಡಲು ಟ್ಯಾಪ್ ಮಾಡಿ.';
  }

  @override
  String get profCancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get profCancelExport => 'ರಫ್ತು ರದ್ದುಮಾಡಿ';

  @override
  String get profExportCancelled => 'ರಫ್ತು ರದ್ದಾಗಿದೆ';

  @override
  String get profExportReady => 'ನಿಮ್ಮ ರಫ್ತು ಸಿದ್ಧವಾಗಿದೆ';

  @override
  String get profExportAvailable7 => '7 ದಿನ ಲಭ್ಯ';

  @override
  String profExportAvailableUntil(String date) {
    return '$date ವರೆಗೆ ಲಭ್ಯ';
  }

  @override
  String get profRemove => 'ತೆಗೆದುಹಾಕಿ';

  @override
  String get profRemoveExport => 'ಈ ರಫ್ತು ತೆಗೆದುಹಾಕಿ';

  @override
  String get profExportRemoved => 'ರಫ್ತು ತೆಗೆದುಹಾಕಲಾಗಿದೆ';

  @override
  String get profDownload => 'ಡೌನ್‌ಲೋಡ್';

  @override
  String profDeleteWhatTitle(String what) {
    return '$what ಅಳಿಸಬೇಕೇ?';
  }

  @override
  String get profDeleteWhatBody =>
      'ಇದನ್ನು ಹಿಂಪಡೆಯಲು ಆಗುವುದಿಲ್ಲ. ಉಳಿದೆಲ್ಲವೂ ಹಾಗೆಯೇ ಇರುತ್ತದೆ.';

  @override
  String get profDelete => 'ಅಳಿಸಿ';

  @override
  String profDeletedToast(String what) {
    return '$what ಅಳಿಸಲಾಗಿದೆ';
  }

  @override
  String get profDeleting => 'ಅಳಿಸಲಾಗುತ್ತಿದೆ…';

  @override
  String profDeleteWhatLabel(String what) {
    return '$what ಅಳಿಸಿ';
  }

  @override
  String get profDeletionCancelled =>
      'ಅಳಿಸುವಿಕೆ ರದ್ದಾಗಿದೆ. ಏನನ್ನೂ ತೆಗೆದುಹಾಕಿಲ್ಲ.';

  @override
  String profDeletionPendingTitle(String date) {
    return 'ನಿಮ್ಮ ಖಾತೆ $date ರಂದು ಅಳಿಸಲ್ಪಡುತ್ತದೆ';
  }

  @override
  String get profDeletionPendingBody =>
      'ಅಲ್ಲಿಯವರೆಗೆ ಎಲ್ಲವೂ ಎಂದಿನಂತೆ ಕೆಲಸ ಮಾಡುತ್ತದೆ. ಮನಸ್ಸು ಬದಲಾದರೆ ರದ್ದುಮಾಡಿ.';

  @override
  String get profCancelDeletion => 'ಅಳಿಸುವ ವಿನಂತಿ ರದ್ದುಮಾಡಿ';

  @override
  String get profRetentionTitle =>
      'ನಾವು ವಿಷಯಗಳನ್ನು ಎಷ್ಟು ಕಾಲ ಇಟ್ಟುಕೊಳ್ಳುತ್ತೇವೆ';

  @override
  String get profWhoSeesTitle => 'ಯಾರು ಏನನ್ನು ನೋಡಬಹುದು';

  @override
  String profSees(String what) {
    return 'ನೋಡುತ್ತಾರೆ: $what';
  }

  @override
  String profNever(String what) {
    return 'ಎಂದಿಗೂ ಇಲ್ಲ: $what';
  }

  @override
  String get profNoGrants =>
      'ಸದ್ಯಕ್ಕೆ ಯಾವ ತಜ್ಞರೂ ನಿಮ್ಮದು ಏನನ್ನೂ ನೋಡಲು ಆಗುವುದಿಲ್ಲ.';

  @override
  String get profGrantPaused =>
      'ವಿರಾಮದಲ್ಲಿದೆ. ಸಮ್ಮತಿಗಳಲ್ಲಿ ತಜ್ಞರೊಂದಿಗೆ ಹಂಚಿಕೆ ಆಫ್ ಆಗಿದೆ';

  @override
  String profGrantSees(String categories) {
    return '$categories ನೋಡುತ್ತಾರೆ';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return '$categories ನೋಡುತ್ತಾರೆ · $date ವರೆಗೆ';
  }

  @override
  String get profGrantsError =>
      'ಯಾರಿಗೆ ಪ್ರವೇಶವಿದೆ ಎಂದು ಪರಿಶೀಲಿಸಲು ಆಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get profFreePlan => 'ಉಚಿತ ಪ್ಲಾನ್';

  @override
  String profSince(String date) {
    return '$date ರಿಂದ';
  }

  @override
  String get profEditProfile => 'ಪ್ರೊಫೈಲ್ ಬದಲಿಸಿ';

  @override
  String get profPrivacyButton => 'ಗೌಪ್ಯತೆ';

  @override
  String get profYourGoals => 'ನಿಮ್ಮ ಗುರಿಗಳು';

  @override
  String get profEdit => 'ಬದಲಿಸಿ';

  @override
  String get profGoalsBody => 'ಇವು ನಿಮ್ಮ ದಿನಚರಿ ಮತ್ತು ಸಲಹೆಗಳನ್ನು ರೂಪಿಸುತ್ತವೆ.';

  @override
  String get profGoalsEmpty =>
      'ಯಾವುದೇ ಗುರಿ ಆರಿಸಿಲ್ಲ. ನೀವು ಒಂದನ್ನು ಆರಿಸುವವರೆಗೆ ಸಲಹೆಗಳು ಸಾಮಾನ್ಯವಾಗಿರುತ್ತವೆ.';

  @override
  String get profGoalsSheetTitle => 'ನಿಮಗೆ ಯಾವುದು ಹೆಚ್ಚು ಬೇಕು?';

  @override
  String get profGoalsSheetBody =>
      'ಹೊಂದುವಷ್ಟನ್ನು ಆರಿಸಿ. ಇದು ನಿಮ್ಮ ದಿನಚರಿಯನ್ನು ರೂಪಿಸುತ್ತದೆ.';

  @override
  String get profYourCare => 'ನಿಮ್ಮ ಆರೈಕೆ';

  @override
  String get profAppointments => 'ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ಗಳು';

  @override
  String get profNothingBooked => 'ಏನೂ ಬುಕ್ ಆಗಿಲ್ಲ';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day, $time, $name ಅವರೊಂದಿಗೆ';
  }

  @override
  String get profCarePlan => 'ಆರೈಕೆ ಯೋಜನೆ';

  @override
  String get profCarePlanNone =>
      'ಸಮಾಲೋಚನೆಯ ನಂತರ ನಿಮ್ಮ ತಜ್ಞರು ಒಂದನ್ನು ಹಂಚಿಕೊಳ್ಳಬಹುದು';

  @override
  String profSharedBy(String name) {
    return '$name ಹಂಚಿಕೊಂಡದ್ದು';
  }

  @override
  String get profFindProfessional => 'ತಜ್ಞರನ್ನು ಹುಡುಕಿ';

  @override
  String get profFindProfessionalSub =>
      'ಮನೋವೈದ್ಯರು, ಮನಶ್ಶಾಸ್ತ್ರಜ್ಞರು ಮತ್ತು ಕೌನ್ಸೆಲರ್‌ಗಳು';

  @override
  String get profMore => 'ಇನ್ನಷ್ಟು';

  @override
  String get profResourcesLinkSub =>
      'ಮಾರ್ಗದರ್ಶಿಗಳು, ಪ್ರಶ್ನೆಗಳು ಮತ್ತು ತುರ್ತು ಸಹಾಯವಾಣಿಗಳು';

  @override
  String get profSettingsLinkSub => 'ಖಾತೆ, ಗೌಪ್ಯತೆ, ಅಧಿಸೂಚನೆಗಳು, ಪ್ರವೇಶಸಾಧ್ಯತೆ';

  @override
  String get profSignOut => 'ಸೈನ್ ಔಟ್';

  @override
  String get profSignOutTitle => 'Mettafy ಯಿಂದ ಸೈನ್ ಔಟ್ ಆಗಬೇಕೇ?';

  @override
  String get profSignOutBody =>
      'ಎಲ್ಲವೂ ನಿಮ್ಮ ಖಾತೆಯಲ್ಲಿ ಉಳಿದಿರುತ್ತದೆ. ತಕ್ಷಣದ ಸಹಾಯ ಸೈನ್ ಇನ್ ಇಲ್ಲದೆಯೂ ಕೆಲಸ ಮಾಡುತ್ತದೆ.';

  @override
  String get profNeedHelpNow => 'ಈಗಲೇ ಸಹಾಯ ಬೇಕೇ?';

  @override
  String get profFreeOnEveryPlan => 'ಎಲ್ಲಾ ಪ್ಲಾನ್‌ಗಳಲ್ಲೂ, ಯಾವಾಗಲೂ ಉಚಿತ.';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return '$name ಗೆ ಕರೆ ಮಾಡಿ, $number';
  }

  @override
  String get profOpenHelpNow => 'ತಕ್ಷಣದ ಸಹಾಯ ತೆರೆಯಿರಿ';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title. $minutes ನಿಮಿಷದ ಓದು.';
  }

  @override
  String profMinRead(int minutes) {
    return '$minutes ನಿಮಿಷದ ಓದು';
  }

  @override
  String get profNotMedicalAdvice => 'ಸಾಮಾನ್ಯ ಮಾಹಿತಿ, ವೈದ್ಯಕೀಯ ಸಲಹೆಯಲ್ಲ.';

  @override
  String get profClose => 'ಮುಚ್ಚಿ';

  @override
  String get profNoGuidesTitle => 'ಅದಕ್ಕೆ ಯಾವುದೇ ಮಾರ್ಗದರ್ಶಿ ಹೊಂದುತ್ತಿಲ್ಲ';

  @override
  String get profNoGuidesBody =>
      'ಬೇರೆ ಪದ ಅಥವಾ ವಿಷಯ ಪ್ರಯತ್ನಿಸಿ. ತಕ್ಷಣದ ಸಹಾಯ ಯಾವಾಗಲೂ ಒಂದು ಟ್ಯಾಪ್ ದೂರದಲ್ಲಿದೆ.';

  @override
  String get profClearSearch => 'ಹುಡುಕಾಟ ತೆರವುಗೊಳಿಸಿ';

  @override
  String get profCancelProTitle => 'Mettafy Pro ರದ್ದುಮಾಡಬೇಕೇ?';

  @override
  String get profCancelProNoRenew => 'ನಿಮ್ಮ ಪ್ಲಾನ್ ನವೀಕರಣಗೊಳ್ಳುವುದಿಲ್ಲ.';

  @override
  String profCancelProBody(String date) {
    return 'Pro $date ವರೆಗೆ ಇರುತ್ತದೆ, ನಂತರ ನಿಮ್ಮ ಖಾತೆ ಉಚಿತ ಪ್ಲಾನ್‌ಗೆ ಬದಲಾಗುತ್ತದೆ. ಏನನ್ನೂ ಅಳಿಸುವುದಿಲ್ಲ, ಮತ್ತು ತುರ್ತು ಸಹಾಯ ಉಚಿತವಾಗಿಯೇ ಇರುತ್ತದೆ.';
  }

  @override
  String get profKeepPro => 'Pro ಇರಲಿ';

  @override
  String get profCancelPro => 'Pro ರದ್ದುಮಾಡಿ';

  @override
  String get profProCancelled => 'Pro ರದ್ದಾಗಿದೆ';

  @override
  String profProCancelledUntil(String date) {
    return 'Pro ರದ್ದಾಗಿದೆ. ಅದು $date ವರೆಗೆ ಇರುತ್ತದೆ.';
  }

  @override
  String get profCrisisFreeTitle => 'ತುರ್ತು ಸಹಾಯ ಯಾವಾಗಲೂ ಉಚಿತ';

  @override
  String get profCrisisFreeBody =>
      'ತಕ್ಷಣದ ಸಹಾಯ, ತುರ್ತು ಸಹಾಯವಾಣಿಗಳು ಮತ್ತು ಗ್ರೌಂಡಿಂಗ್ ವ್ಯಾಯಾಮಗಳಿಗೆ ಎಂದಿಗೂ ಚಂದಾದಾರಿಕೆ ಬೇಕಿಲ್ಲ, ಯಾವುದೇ ಪ್ಲಾನ್‌ನಲ್ಲಿ, ಸೈನ್ ಇನ್ ಆಗಿರಲಿ ಇಲ್ಲದಿರಲಿ. ಚೆಕ್-ಇನ್‌ಗಳು, ನಿಮ್ಮ ಅಪಾಯಿಂಟ್‌ಮೆಂಟ್‌ಗಳು ಮತ್ತು ನಿಮ್ಮ ಡೇಟಾ ರಫ್ತು ಅಥವಾ ಅಳಿಸುವುದು ಕೂಡ ಎಂದಿಗೂ Pro ಹಿಂದೆ ಇರುವುದಿಲ್ಲ.';

  @override
  String profYearlySave(int percent) {
    return 'ವಾರ್ಷಿಕ · $percent% ಉಳಿಸಿ';
  }

  @override
  String get profYearly => 'ವಾರ್ಷಿಕ';

  @override
  String get profMonthly => 'ಮಾಸಿಕ';

  @override
  String get profPlanFree => 'ಉಚಿತ';

  @override
  String get profPerAlways => 'ಯಾವಾಗಲೂ';

  @override
  String get profPerYear => 'ವರ್ಷಕ್ಕೆ';

  @override
  String get profPerMonth => 'ತಿಂಗಳಿಗೆ';

  @override
  String profAboutPerMonth(String amount) {
    return 'ತಿಂಗಳಿಗೆ ಸುಮಾರು $amount';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return 'ಮಾಸಿಕಕ್ಕೆ ಹೋಲಿಸಿದರೆ ನೀವು $amount ಉಳಿಸುತ್ತೀರಿ';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return '12 × $monthly ಗೆ ಹೋಲಿಸಿದರೆ ನೀವು $amount ಉಳಿಸುತ್ತೀರಿ';
  }

  @override
  String get profPrepaidNote => 'ಪ್ರೀಪೇಯ್ಡ್: ಇದು ತಾನಾಗಿಯೇ ನವೀಕರಣಗೊಳ್ಳುವುದಿಲ್ಲ.';

  @override
  String get profPaymentsUnavailable => 'ಪಾವತಿಗಳು ಈಗ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months ತಿಂಗಳು ಸೇರಿಸಿ',
      one: '1 ತಿಂಗಳು ಸೇರಿಸಿ',
    );
    return '$_temp0';
  }

  @override
  String get profGetProYearly => 'ವಾರ್ಷಿಕ Pro ಪಡೆಯಿರಿ';

  @override
  String get profGetProMonthly => 'ಮಾಸಿಕ Pro ಪಡೆಯಿರಿ';

  @override
  String get profConsultSeparate => 'ಸಮಾಲೋಚನೆಗಳು ಪ್ರತ್ಯೇಕ';

  @override
  String profConsultSubPro(String percent) {
    return 'ಪ್ರತಿ ಬುಕಿಂಗ್‌ಗೆ ಪಾವತಿ. Pro $percent% ರಿಯಾಯಿತಿ ನೀಡುತ್ತದೆ; ತಜ್ಞರಿಗೆ ಅವರ ಪೂರ್ಣ ಶುಲ್ಕ ಸಿಗುತ್ತದೆ.';
  }

  @override
  String profConsultSubFree(String percent) {
    return 'ಯಾವುದೇ ಪ್ಲಾನ್‌ನಲ್ಲಿ, ಪ್ರತಿ ಬುಕಿಂಗ್‌ಗೆ ಪಾವತಿ. Pro $percent% ರಿಯಾಯಿತಿ ನೀಡುತ್ತದೆ.';
  }

  @override
  String profEndsRenewYearly(String date) {
    return '$date ರಂದು ಮುಗಿಯುತ್ತದೆ · ವಾರ್ಷಿಕ ನವೀಕರಿಸಿ';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return '$date ರಂದು ಮುಗಿಯುತ್ತದೆ · ಮಾಸಿಕ ನವೀಕರಿಸಿ';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return 'ನೀವು ಆರಿಸಿದಂತೆ, ನಿಮ್ಮ ಪ್ಲಾನ್ $date ರಂದು ಮುಗಿಯುತ್ತದೆ.';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months ತಿಂಗಳು',
      one: '1 ತಿಂಗಳು',
    );
    return 'ನವೀಕರಿಸಿದರೆ $date ರಿಂದ $_temp0 ಸೇರುತ್ತದೆ ಮತ್ತು ಸಮಾಲೋಚನೆಗಳ ಮೇಲೆ $percent% ರಿಯಾಯಿತಿ ಮುಂದುವರಿಯುತ್ತದೆ. ಹೇಗಿದ್ದರೂ ನೀವು ಉಳಿಸಿದ ಯಾವುದೂ ಕಳೆದುಹೋಗುವುದಿಲ್ಲ.';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return 'ವಾರ್ಷಿಕ ನವೀಕರಿಸಿ · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return 'ಮಾಸಿಕ ನವೀಕರಿಸಿ · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return 'ರದ್ದಾಗಿದೆ. Pro $date ವರೆಗೆ ಇರುತ್ತದೆ, ನಂತರ ನಿಮ್ಮ ಖಾತೆ ಉಚಿತ ಪ್ಲಾನ್‌ಗೆ ಬದಲಾಗುತ್ತದೆ.';
  }

  @override
  String profPaidUntilYearly(String date) {
    return '$date ವರೆಗೆ ಪಾವತಿಸಲಾಗಿದೆ (ವಾರ್ಷಿಕ ಪ್ಲಾನ್). ಇದು ತಾನಾಗಿಯೇ ನವೀಕರಣಗೊಳ್ಳುವುದಿಲ್ಲ; ಯಾವಾಗ ಬೇಕಾದರೂ ಸಮಯ ಸೇರಿಸಿ.';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return '$date ವರೆಗೆ ಪಾವತಿಸಲಾಗಿದೆ (ಮಾಸಿಕ ಪ್ಲಾನ್). ಇದು ತಾನಾಗಿಯೇ ನವೀಕರಣಗೊಳ್ಳುವುದಿಲ್ಲ; ಯಾವಾಗ ಬೇಕಾದರೂ ಸಮಯ ಸೇರಿಸಿ.';
  }

  @override
  String get profBillingHistory => 'ಬಿಲ್ಲಿಂಗ್ ಇತಿಹಾಸ';

  @override
  String get profNoPayments =>
      'ಇನ್ನೂ ಯಾವುದೇ ಪಾವತಿಗಳಿಲ್ಲ. Pro ಮತ್ತು ಸಮಾಲೋಚನೆಗಳ ರಸೀದಿಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String profReceipt(String id) {
    return 'ರಸೀದಿ $id';
  }

  @override
  String get profDemoNoMoney => 'ಡೆಮೊ, ಯಾವುದೇ ಹಣ ಕಡಿತವಾಗಿಲ್ಲ';

  @override
  String get profStatusPaid => 'ಪಾವತಿಸಲಾಗಿದೆ';

  @override
  String get profStatusRefunded => 'ಮರುಪಾವತಿಸಲಾಗಿದೆ';

  @override
  String get profStatusFailed => 'ವಿಫಲ';

  @override
  String get profStatusPending => 'ಖಚಿತವಾಗುತ್ತಿದೆ';

  @override
  String get profYourPlan => 'ನಿಮ್ಮ ಪ್ಲಾನ್';

  @override
  String get profMoreSupport => 'ಇನ್ನಷ್ಟು ಬೆಂಬಲ';

  @override
  String get profProfileWebSubtitle =>
      'ನಿಮ್ಮ ವಿವರಗಳು, ನಿಮ್ಮ ಗುರಿಗಳು ಮತ್ತು ನಿಮ್ಮ ಆರೈಕೆಗೆ ಸಂಬಂಧಿಸಿದ ಎಲ್ಲವೂ.';

  @override
  String get profResourcesWebSubtitle =>
      'ವೈದ್ಯಕೀಯ ತಜ್ಞರು ಪರಿಶೀಲಿಸಿದ ಮಾರ್ಗದರ್ಶಿಗಳು, ಸಾಮಾನ್ಯ ಪ್ರಶ್ನೆಗಳಿಗೆ ಉತ್ತರಗಳು, ಮತ್ತು ಕರೆ ಮಾಡಬಹುದಾದ ಜನರು.';

  @override
  String get profHelpNowAlwaysFree => 'ತಕ್ಷಣದ ಸಹಾಯ, ಯಾವಾಗಲೂ ಉಚಿತ';

  @override
  String get profSettingsWebSubtitle =>
      'ನಿಮ್ಮ ಖಾತೆ, ನಿಮ್ಮ ಗೌಪ್ಯತೆ, ಮತ್ತು Mettafy ನಿಮಗಾಗಿ ಹೇಗೆ ಕೆಲಸ ಮಾಡುತ್ತದೆ.';

  @override
  String get profDetailName => 'ಹೆಸರು';

  @override
  String get profDetailEmail => 'ಇಮೇಲ್';

  @override
  String get profDetailPhone => 'ಫೋನ್';

  @override
  String get profDetailAge => 'ವಯಸ್ಸು';

  @override
  String get profNotAdded => 'ಸೇರಿಸಿಲ್ಲ';

  @override
  String get profAgeConfirmed => 'ವಯಸ್ಕರು, 18 ಅಥವಾ ಹೆಚ್ಚು (ಖಚಿತಪಡಿಸಲಾಗಿದೆ)';

  @override
  String get profAgeNotConfirmed => 'ಖಚಿತಪಡಿಸಿಲ್ಲ';

  @override
  String get profMemberSince => 'ಸದಸ್ಯರಾದದ್ದು';

  @override
  String get profSignInSecurity => 'ಸೈನ್ ಇನ್ ಮತ್ತು ಭದ್ರತೆ';

  @override
  String get profTwoStep => 'ಎರಡು ಹಂತದ ಪರಿಶೀಲನೆ';

  @override
  String get profTwoStepOnBody =>
      'ಆನ್. ನೀವು ಸೈನ್ ಇನ್ ಮಾಡುವಾಗ ನಿಮ್ಮ ದೃಢೀಕರಣ ಆ್ಯಪ್‌ನಿಂದ ಕೋಡ್ ಕೇಳುತ್ತೇವೆ.';

  @override
  String get profTwoStepOffBody =>
      'ಸೈನ್ ಇನ್ ಮಾಡುವಾಗ ದೃಢೀಕರಣ ಆ್ಯಪ್‌ನಿಂದ ಕೋಡ್ ಕೇಳಿ.';

  @override
  String get profTwoStepOffToast =>
      'ಎರಡು ಹಂತದ ಪರಿಶೀಲನೆ ಆಫ್ ಮಾಡಲು, ಬೆಂಬಲ ತಂಡವನ್ನು ಸಂಪರ್ಕಿಸಿ. ಇದು ನಿಮ್ಮ ಖಾತೆಯನ್ನು ಹೆಚ್ಚು ಸುರಕ್ಷಿತವಾಗಿಡುತ್ತದೆ.';

  @override
  String get profAppLock => 'ನಿಷ್ಕ್ರಿಯತೆಯ ನಂತರ ಲಾಕ್ ಮಾಡಿ';

  @override
  String get profAppLockBody =>
      '5 ನಿಮಿಷ ದೂರವಿದ್ದ ನಂತರ ನಿಮ್ಮ ಬೆರಳಚ್ಚು ಅಥವಾ PIN ಕೇಳಿ.';

  @override
  String get profBlurPreview => 'ಆ್ಯಪ್ ಸ್ವಿಚರ್‌ನಲ್ಲಿ ಮರೆಮಾಡಿ';

  @override
  String get profBlurPreviewBody =>
      'ಆ್ಯಪ್‌ಗಳ ನಡುವೆ ಬದಲಿಸುವಾಗ Mettafy ಅನ್ನು ಮಸುಕಾಗಿಸಿ.';

  @override
  String get profSignedInDevices => 'ಸೈನ್ ಇನ್ ಆಗಿರುವ ಸಾಧನಗಳು';

  @override
  String get profThisDevice => 'ಈ ಸಾಧನ';

  @override
  String get profDeleteAccount => 'ಖಾತೆ ಅಳಿಸಿ';

  @override
  String get profDeleteAccountSub => 'ನಿಮ್ಮ ಖಾತೆ ಮತ್ತು ಡೇಟಾ ಅಳಿಸಲು ವಿನಂತಿಸಿ';

  @override
  String get profThemeLight => 'ಲೈಟ್';

  @override
  String get profThemeLightBody => 'ಪ್ರಕಾಶಮಾನ ಮೇಲ್ಮೈಗಳು, ಹಗಲಿಗಾಗಿ';

  @override
  String get profThemeDark => 'ಡಾರ್ಕ್';

  @override
  String get profThemeDarkBody => 'ಹಂತ ಹಂತದ ಗಾಢ ಮೇಲ್ಮೈಗಳು, ರಾತ್ರಿಗೆ ಸುಲಭ';

  @override
  String get profThemeMatchDevice => 'ನನ್ನ ಸಾಧನದಂತೆ';

  @override
  String get profThemeMatchDeviceBody =>
      'ನಿಮ್ಮ ಫೋನ್ ಅಥವಾ ಕಂಪ್ಯೂಟರ್ ಸೆಟ್ಟಿಂಗ್ ಅನುಸರಿಸುತ್ತದೆ';

  @override
  String get profThemeSystem => 'ಸಿಸ್ಟಮ್';

  @override
  String profOpensHere(String what) {
    return '$what ಇಲ್ಲಿ ತೆರೆಯುತ್ತದೆ';
  }

  @override
  String get profGuidesAndQuestions => 'ಮಾರ್ಗದರ್ಶಿಗಳು ಮತ್ತು ಪ್ರಶ್ನೆಗಳು';

  @override
  String get profGuidesAndQuestionsSub =>
      'ಲೇಖನಗಳು, ಉತ್ತರಗಳು ಮತ್ತು ತುರ್ತು ಸಂಪನ್ಮೂಲಗಳು';

  @override
  String get profContactSupport => 'ಬೆಂಬಲ ತಂಡವನ್ನು ಸಂಪರ್ಕಿಸಿ';

  @override
  String get profContactSupportSub =>
      'ನಾವು ಸಾಮಾನ್ಯವಾಗಿ ಒಂದು ಕೆಲಸದ ದಿನದೊಳಗೆ ಉತ್ತರಿಸುತ್ತೇವೆ';

  @override
  String get profReportProblem => 'ಸಮಸ್ಯೆ ವರದಿ ಮಾಡಿ';

  @override
  String get profLegal => 'ಕಾನೂನು';

  @override
  String get profTerms => 'ಬಳಕೆಯ ನಿಯಮಗಳು';

  @override
  String get profPrivacyNotice => 'ಗೌಪ್ಯತಾ ಸೂಚನೆ';

  @override
  String get profClinicalSafety => 'ಕ್ಲಿನಿಕಲ್ ಸುರಕ್ಷತಾ ಹೇಳಿಕೆ';

  @override
  String get profLicences => 'ಓಪನ್-ಸೋರ್ಸ್ ಪರವಾನಗಿಗಳು';

  @override
  String profVersion(String version) {
    return 'ಆವೃತ್ತಿ $version';
  }

  @override
  String get safetyEmergencyServicesName => 'ತುರ್ತು ಸೇವೆಗಳು';

  @override
  String get safetyEmergencyServicesDetail =>
      'ನೀವು ಈಗ ಅಪಾಯದಲ್ಲಿದ್ದರೆ, ಅಥವಾ ನಿಮಗೆ ನೀವೇ ಹಾನಿ ಮಾಡಿಕೊಳ್ಳುವ ಯೋಚನೆಗಳ ಮೇಲೆ ಕ್ರಮ ತೆಗೆದುಕೊಳ್ಳಬಹುದು ಎನಿಸಿದರೆ.';

  @override
  String get safetyCrisisLineDetail =>
      'ತರಬೇತಿ ಪಡೆದ ಕೌನ್ಸೆಲರ್‌ಗಳಿಂದ ಉಚಿತ, ಗೋಪ್ಯ ಬೆಂಬಲ, ಭಾರತ ಸರ್ಕಾರ ನಡೆಸುತ್ತದೆ. ನಿಮ್ಮದೇ ಭಾಷೆಯಲ್ಲಿ ಮಾತನಾಡಿ.';

  @override
  String safetyCallNumber(String number) {
    return '$number ಗೆ ಕರೆ ಮಾಡಿ';
  }

  @override
  String get safetyTrustedMessage =>
      'ನನಗೆ ಈಗ ಸರಿ ಇಲ್ಲ, ಯಾರಾದರೂ ಜೊತೆಗಿದ್ದರೆ ಒಳ್ಳೆಯದು ಅನಿಸುತ್ತಿದೆ. ನನಗೆ ಕರೆ ಮಾಡುತ್ತೀಯಾ ಅಥವಾ ಬರುತ್ತೀಯಾ?';

  @override
  String get safetyCrisisTitle => 'ನೀವು ಒಂಟಿಯಲ್ಲ';

  @override
  String get safetyCrisisIntro =>
      'ಈಗ ಎಲ್ಲವೂ ತುಂಬಾ ಭಾರವೆನಿಸಿದರೆ, ಯಾರಾದರೂ ವ್ಯಕ್ತಿಯನ್ನು ಸಂಪರ್ಕಿಸಿ. ಸರಿಯಾದ ಪದಗಳು ಬೇಕಾಗಿಲ್ಲ, ಎಲ್ಲವನ್ನೂ ವಿವರಿಸಬೇಕಾಗಿಯೂ ಇಲ್ಲ.';

  @override
  String get safetyCrisisHeader => 'ತಕ್ಷಣದ ಸಹಾಯ';

  @override
  String get safetyCrisisClose => 'ತಕ್ಷಣದ ಸಹಾಯ ಮುಚ್ಚಿ';

  @override
  String safetyNumberSemantics(String digits) {
    return 'ಸಂಖ್ಯೆ $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action, $name';
  }

  @override
  String get safetyTrustedTitle => 'ನೀವು ನಂಬುವ ಯಾರಾದರೊಂದಿಗೆ ಮಾತನಾಡಿ';

  @override
  String get safetyTrustedBody =>
      'ಸ್ನೇಹಿತರು, ಕುಟುಂಬದವರು, ನೆರೆಹೊರೆಯವರು ಅಥವಾ ಸಹೋದ್ಯೋಗಿ. ನಿಮಗೆ ಕರೆ ಮಾಡಲು ಅಥವಾ ಸ್ವಲ್ಪ ಹೊತ್ತು ನಿಮ್ಮ ಜೊತೆಗಿರಲು ಕೇಳಿ.';

  @override
  String get safetyTrustedEyebrow => 'ನೀವು ಕಳುಹಿಸಬಹುದು';

  @override
  String safetyQuoted(String text) {
    return '“$text”';
  }

  @override
  String get safetyTrustedCopy => 'ಈ ಸಂದೇಶ ಕಾಪಿ ಮಾಡಿ';

  @override
  String get safetyTrustedCopied =>
      'ಸಂದೇಶ ಕಾಪಿ ಆಗಿದೆ. ಯಾವುದೇ ಚಾಟ್‌ನಲ್ಲಿ ಪೇಸ್ಟ್ ಮಾಡಿ.';

  @override
  String get safetyGroundTitle => 'ಒಂದು ಕ್ಷಣ ನಿಮ್ಮನ್ನು ನೆಲೆಗೊಳಿಸಿಕೊಳ್ಳಿ';

  @override
  String get safetyGroundBody =>
      'ನೀವು ನೋಡಬಹುದಾದ ಐದು ವಸ್ತುಗಳು, ಕೇಳಬಹುದಾದ ನಾಲ್ಕು, ಮುಟ್ಟಬಹುದಾದ ಮೂರು. 3 ನಿಮಿಷ, ಕಣ್ಣು ತೆರೆದು.';

  @override
  String get safetyGroundSemantics =>
      'ಒಂದು ಕ್ಷಣ ನಿಮ್ಮನ್ನು ನೆಲೆಗೊಳಿಸಿಕೊಳ್ಳಿ. ಪಂಚೇಂದ್ರಿಯಗಳು, 3 ನಿಮಿಷ.';

  @override
  String get safetyNoteFree =>
      'ತಕ್ಷಣದ ಸಹಾಯ ಎಲ್ಲರಿಗೂ, ಎಲ್ಲಾ ಪ್ಲಾನ್‌ಗಳಲ್ಲೂ ಉಚಿತ. ಇದಕ್ಕೆ ಎಂದಿಗೂ ಚಂದಾದಾರಿಕೆ ಬೇಕಿಲ್ಲ.';

  @override
  String get safetyNoteNotEmergency =>
      'Mettafy ತುರ್ತು ಸೇವೆಯಲ್ಲ ಮತ್ತು ಸಂಭಾಷಣೆಗಳನ್ನು ಗಮನಿಸುವುದಿಲ್ಲ. ಭಾರತದ ಹೊರಗೆ ಇದ್ದರೆ, ನಿಮ್ಮ ಸ್ಥಳೀಯ ತುರ್ತು ಸಂಖ್ಯೆಗೆ ಕರೆ ಮಾಡಿ.';

  @override
  String get wellTagBeginner => 'ಆರಂಭಿಕರಿಗೆ';

  @override
  String get wellTagGentle => 'ಸೌಮ್ಯ';

  @override
  String get wellTagChair => 'ಕುರ್ಚಿ';

  @override
  String get wellTagRestorative => 'ಪುನಶ್ಚೇತನ';

  @override
  String get wellTagMobility => 'ಚಲನಶೀಲತೆ';

  @override
  String get wellTagMorning => 'ಬೆಳಿಗ್ಗೆ';

  @override
  String get wellTagEvening => 'ಸಂಜೆ';

  @override
  String get wellCatYoga => 'ಯೋಗ';

  @override
  String get wellCatMeditation => 'ಧ್ಯಾನ';

  @override
  String get wellCatBreathing => 'ಉಸಿರಾಟ';

  @override
  String wellStageOwnPace(String step) {
    return '$step. ನಿಮ್ಮದೇ ವೇಗದಲ್ಲಿ ಮಾಡಿ.';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return '$inhale ಸೆ ಒಳಗೆ · $exhale ಸೆ ಹೊರಗೆ';
  }

  @override
  String get wellNeedsYoga =>
      'ಒಂದು ಮ್ಯಾಟ್ ಅಥವಾ ಗಟ್ಟಿಯಾದ ಕುರ್ಚಿ, ಮತ್ತು ಕೈಗಳನ್ನು ಚಾಚುವಷ್ಟು ಜಾಗ.';

  @override
  String get wellNeedsMeditation =>
      'ಆರಾಮವಾಗಿ ಕುಳಿತುಕೊಳ್ಳಲು ಅಥವಾ ಮಲಗಲು ಒಂದು ಜಾಗ. ಹೆಡ್‌ಫೋನ್‌ಗಳು ಸಹಾಯ ಮಾಡುತ್ತವೆ.';

  @override
  String get wellNeedsBreathing =>
      'ಏನೂ ಬೇಕಿಲ್ಲ. ಆರಾಮವೆನಿಸುವಂತೆ ಕುಳಿತುಕೊಳ್ಳಿ ಅಥವಾ ನಿಂತುಕೊಳ್ಳಿ.';

  @override
  String get wellNeedsReflection =>
      'ಬರೆಯಲು ಏನಾದರೂ, ಅಥವಾ ನಿಮ್ಮ ಯೋಚನೆಗಳು ಮಾತ್ರ ಸಾಕು.';

  @override
  String get wellNeedsOther =>
      'ವಿಶೇಷವಾಗಿ ಏನೂ ಬೇಕಿಲ್ಲ. ನಿಮ್ಮ ಜಾಗ ಮತ್ತು ಶಕ್ತಿಗೆ ತಕ್ಕಂತೆ ಹೊಂದಿಸಿಕೊಳ್ಳಿ.';

  @override
  String get wellSafetyYoga =>
      'ಆರಾಮವೆನಿಸುವ ಮಿತಿಯೊಳಗೆ ಚಲಿಸಿ. ಏನಾದರೂ ನೋವಾದರೆ, ಸಡಿಲಿಸಿ ಅಥವಾ ಆ ಭಂಗಿಯನ್ನು ಬಿಟ್ಟುಬಿಡಿ.';

  @override
  String get wellSafetyBreathing =>
      'ಉಸಿರನ್ನು ಸೌಮ್ಯವಾಗಿಡಿ, ಎಂದಿಗೂ ಹಿಡಿದಿಡಬೇಡಿ. ತಲೆ ಸುತ್ತಿದರೆ, ತಲೆ ಹಗುರವೆನಿಸಿದರೆ ಅಥವಾ ಆತಂಕ ಹೆಚ್ಚಾದರೆ, ನಿಲ್ಲಿಸಿ ಸಾಮಾನ್ಯವಾಗಿ ಉಸಿರಾಡಿ.';

  @override
  String get wellSafetyMeditation =>
      'ಯಾವಾಗ ಬೇಕಾದರೂ ಕಣ್ಣು ತೆರೆದಿಡಬಹುದು, ಚಲಿಸಬಹುದು ಅಥವಾ ನಿಲ್ಲಿಸಬಹುದು. ಒಳಮುಖವಾಗಿ ಗಮನಿಸುವುದು ಅಹಿತವೆನಿಸಿದರೆ, ಕಣ್ಣು ತೆರೆದ ಆಯ್ಕೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get wellSafetySleep =>
      'ನಿದ್ರೆಯ ತೊಂದರೆ ವಾರಗಟ್ಟಲೆ ಮುಂದುವರಿದರೆ ಅಥವಾ ನಿಮ್ಮ ದಿನಗಳ ಮೇಲೆ ಪ್ರಭಾವ ಬೀರಿದರೆ, ತಜ್ಞರೊಂದಿಗೆ ಮಾತನಾಡುವುದು ಒಳ್ಳೆಯದು.';

  @override
  String get wellSafetyOther =>
      'ಇಂದು ನಿಮ್ಮ ದೇಹ ಮತ್ತು ಶಕ್ತಿ ಅನುಮತಿಸುವಷ್ಟಕ್ಕೆ ಎಲ್ಲವನ್ನೂ ಹೊಂದಿಸಿಕೊಳ್ಳಿ.';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf ಈ ಅಭ್ಯಾಸ ಸಾಮಾನ್ಯ ಯೋಗಕ್ಷೇಮಕ್ಕೆ ಬೆಂಬಲ ನೀಡುತ್ತದೆ, ಇದು ಚಿಕಿತ್ಸೆಯಲ್ಲ.';
  }

  @override
  String get wellPracticeFallback => 'ಅಭ್ಯಾಸ';

  @override
  String get wellOfflineNotSaved =>
      'ನೀವು ಆಫ್‌ಲೈನ್ ಇದ್ದೀರಿ. ಆ ಬದಲಾವಣೆ ಉಳಿಸಲಾಗಿಲ್ಲ.';

  @override
  String get wellDurationAny => 'ಯಾವುದೇ ಅವಧಿ';

  @override
  String get wellDurationShort => '5 ನಿಮಿಷಕ್ಕಿಂತ ಕಡಿಮೆ';

  @override
  String get wellDurationMedium => '5 ರಿಂದ 15 ನಿಮಿಷ';

  @override
  String get wellDurationLong => '15 ನಿಮಿಷಕ್ಕಿಂತ ಹೆಚ್ಚು';

  @override
  String get wellFormatAny => 'ಯಾವುದೇ ಸ್ವರೂಪ';

  @override
  String get wellFormatVideo => 'ವೀಡಿಯೊ';

  @override
  String get wellFormatAudio => 'ಆಡಿಯೊ';

  @override
  String get wellFormatGuided => 'ಮಾರ್ಗದರ್ಶಿತ';

  @override
  String get wellFormatRead => 'ಓದಲು';

  @override
  String get wellFeedbackHelpful => 'ಸಹಾಯಕವಾಯಿತು';

  @override
  String get wellFeedbackNotHelpful => 'ಸಹಾಯಕವಾಗಲಿಲ್ಲ';

  @override
  String get wellFeedbackUncomfortable => 'ಅಹಿತವೆನಿಸಿತು';

  @override
  String get wellFeedbackWorse => 'ಇನ್ನಷ್ಟು ಹದಗೆಡಿಸಿತು';

  @override
  String get wellSleepRestless => 'ಚಡಪಡಿಕೆ';

  @override
  String get wellSleepOkay => 'ಪರವಾಗಿಲ್ಲ';

  @override
  String get wellSleepRested => 'ವಿಶ್ರಾಂತಿ ಸಿಕ್ಕಿತು';

  @override
  String get wellBreathingTitle => 'ಉಸಿರಾಟ';

  @override
  String get wellForSleep => 'ನಿದ್ರೆಗಾಗಿ';

  @override
  String get wellDayFeelsHeavy => 'ದಿನ ಭಾರವೆನಿಸಿದಾಗ';

  @override
  String get wellDayFeelsHeavySub =>
      'ಒತ್ತಡಕ್ಕೆ ಸಣ್ಣ ಸಾಧನಗಳು, ಹೆಚ್ಚಿನವು ಕಣ್ಣು ತೆರೆದು ಮಾಡುವಂತಹವು.';

  @override
  String get wellSleepStressTitle => 'ನಿದ್ರೆ ಮತ್ತು ಒತ್ತಡ';

  @override
  String get wellSleepSettings => 'ನಿದ್ರೆ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get wellBack => 'ಹಿಂದೆ';

  @override
  String get wellOtherWays => 'ಅಭ್ಯಾಸ ಮಾಡಲು ಇತರ ದಾರಿಗಳು';

  @override
  String get wellPreferDifferent => 'ಬೇರೆ ಏನಾದರೂ ಬೇಕೇ?';

  @override
  String get wellNotToday => 'ಇಂದು ಬೇಡವೇ?';

  @override
  String get wellStartSession => 'ಸೆಷನ್ ಆರಂಭಿಸಿ';

  @override
  String get wellExploreTitle => 'ಅನ್ವೇಷಿಸಿ';

  @override
  String get wellSavedSessions => 'ಉಳಿಸಿದ ಸೆಷನ್‌ಗಳು';

  @override
  String get wellSearchHint => 'ಯೋಗ, ಉಸಿರಾಟ, ನಿದ್ರೆ ಹುಡುಕಿ';

  @override
  String get wellSearching => 'ಹುಡುಕಲಾಗುತ್ತಿದೆ…';

  @override
  String get wellNoSessionsFound => 'ಯಾವುದೇ ಸೆಷನ್ ಸಿಗಲಿಲ್ಲ';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸೆಷನ್‌ಗಳು',
      one: '1 ಸೆಷನ್',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return '“$query” ಗೆ ಏನೂ ಹೊಂದುತ್ತಿಲ್ಲ';
  }

  @override
  String get wellNothingMatchesBody =>
      'ಚಿಕ್ಕ ಪದ ಪ್ರಯತ್ನಿಸಿ, ಅಥವಾ ವರ್ಗದ ಪ್ರಕಾರ ಲೈಬ್ರರಿ ನೋಡಿ.';

  @override
  String get wellOpenLibrary => 'ಲೈಬ್ರರಿ ತೆರೆಯಿರಿ';

  @override
  String get wellLoadPracticesFailed => 'ಅಭ್ಯಾಸಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ಆಗಲಿಲ್ಲ';

  @override
  String wellNothingTagged(String tag) {
    return 'ಸದ್ಯಕ್ಕೆ “$tag” ಟ್ಯಾಗ್‌ನಲ್ಲಿ ಏನೂ ಇಲ್ಲ';
  }

  @override
  String get wellNothingTaggedBody =>
      'ಬೇರೆ ಟ್ಯಾಗ್ ಪ್ರಯತ್ನಿಸಿ, ಅಥವಾ ಪೂರ್ಣ ಲೈಬ್ರರಿ ನೋಡಿ.';

  @override
  String get wellBrowseLibrary => 'ಪೂರ್ಣ ಲೈಬ್ರರಿ ನೋಡಿ';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return 'ಇಂದಿನ ದಿನಚರಿ, $total ರಲ್ಲಿ $done ಮುಗಿದಿದೆ';
  }

  @override
  String get wellTodaysRoutine => 'ಇಂದಿನ ದಿನಚರಿ';

  @override
  String wellDoneOf(int done, int total) {
    return '$total ರಲ್ಲಿ $done ಮುಗಿದಿದೆ';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return '$total ರಲ್ಲಿ $done ಮುಗಿದಿದೆ · ಸುಮಾರು $minutes ನಿಮಿಷ ಬಾಕಿ';
  }

  @override
  String get wellLibraryTitle => 'ಯೋಗ ಮತ್ತು ಧ್ಯಾನ';

  @override
  String get wellSearchLibrary => 'ಲೈಬ್ರರಿಯಲ್ಲಿ ಹುಡುಕಿ';

  @override
  String get wellFilters => 'ಫಿಲ್ಟರ್‌ಗಳು';

  @override
  String wellFiltersCount(int count) {
    return 'ಫಿಲ್ಟರ್‌ಗಳು · $count';
  }

  @override
  String get wellChairFriendly => 'ಕುರ್ಚಿಯಲ್ಲಿ ಮಾಡಬಹುದು';

  @override
  String get wellEyesOpen => 'ಕಣ್ಣು ತೆರೆದು';

  @override
  String get wellLoadLibraryFailed => 'ಲೈಬ್ರರಿ ಲೋಡ್ ಮಾಡಲು ಆಗಲಿಲ್ಲ';

  @override
  String get wellEditRoutine => 'ದಿನಚರಿ ಬದಲಿಸಿ';

  @override
  String get wellDone => 'ಮುಗಿಯಿತು';

  @override
  String get wellEditRoutineIntro =>
      'ದಿನದ ಪ್ರತಿ ಭಾಗಕ್ಕೆ ಹೊಂದುವುದನ್ನು ಆರಿಸಿ. ಒಂದು ಸಮಯವನ್ನು ಖಾಲಿ ಬಿಟ್ಟರೂ ಪರವಾಗಿಲ್ಲ.';

  @override
  String get wellSaveRoutine => 'ದಿನಚರಿ ಉಳಿಸಿ';

  @override
  String get wellNothingPlanned => 'ಇಂದು ಏನೂ ಯೋಜಿಸಿಲ್ಲ';

  @override
  String get wellNothingPlannedBody =>
      'ಬಿಡುವಿನ ದಿನವೂ ಒಳ್ಳೆಯದೇ. ಬೇಕಿದ್ದರೆ ಏನಾದರೂ ಸಣ್ಣದನ್ನು ಸೇರಿಸಿ.';

  @override
  String get wellPlanSomething => 'ಏನಾದರೂ ಯೋಜಿಸಿ';

  @override
  String get wellNotTodaySwapSkip => 'ಇಂದು ಬೇಡವೇ? ಬದಲಿಸಿ ಅಥವಾ ಬಿಡಿ';

  @override
  String get wellMyWellness => 'ನನ್ನ ಯೋಗಕ್ಷೇಮ';

  @override
  String get wellBreathingSubtitle =>
      'ಯಾವಾಗ ಬೇಕಾದರೂ ಬದಲಿಸಬಹುದಾದ ಚಿಕ್ಕ, ಸೌಮ್ಯ ಉಸಿರಾಟದ ಲಯ. ಹಿಡಿದಿಡುವುದು ಏನೂ ಇಲ್ಲ, ಸರಿಯಾಗಿ ಮಾಡಬೇಕಾದ್ದೂ ಏನೂ ಇಲ್ಲ.';

  @override
  String get wellExercises => 'ವ್ಯಾಯಾಮಗಳು';

  @override
  String get wellSleepStressSubtitle =>
      'ಸ್ಥಿರವಾದ ವಿಶ್ರಾಂತಿ, ನಿಮ್ಮ ವಾರದ ನೋಟ, ಮತ್ತು ಭಾರವಾದ ಕ್ಷಣಗಳಿಗೆ ಸಣ್ಣ ಸಾಧನಗಳು.';

  @override
  String get wellWindDownTime => 'ವಿಶ್ರಾಂತಿ ಸಮಯ';

  @override
  String get wellExploreWebSubtitle =>
      'ಇಂದಿನ ನಿಮ್ಮ ಯೋಜನೆ, ಮತ್ತು ಬೇಕಾದಾಗ ಅನ್ವೇಷಿಸಲು ಅಭ್ಯಾಸಗಳು.';

  @override
  String get wellSaved => 'ಉಳಿಸಿದವು';

  @override
  String get wellExploreByNeed => 'ನಿಮ್ಮ ಅಗತ್ಯದ ಪ್ರಕಾರ ಅನ್ವೇಷಿಸಿ';

  @override
  String get wellSessions => 'ಸೆಷನ್‌ಗಳು';

  @override
  String get wellSeeAll => 'ಎಲ್ಲಾ ನೋಡಿ';

  @override
  String get wellTodaysPlan => 'ಇಂದಿನ ಯೋಜನೆ';

  @override
  String get wellOpenRoutine => 'ದಿನಚರಿ ತೆರೆಯಿರಿ';

  @override
  String get wellNothingPlannedShort =>
      'ಇಂದು ಏನೂ ಯೋಜಿಸಿಲ್ಲ. ಬಿಡುವಿನ ದಿನವೂ ಒಳ್ಳೆಯದೇ.';

  @override
  String get wellForThisEvening => 'ಈ ಸಂಜೆಗಾಗಿ';

  @override
  String get wellGentleClose => 'ದಿನವನ್ನು ಮುಗಿಸಲು ಒಂದು ಸೌಮ್ಯ ದಾರಿ.';

  @override
  String get wellStart => 'ಆರಂಭಿಸಿ';

  @override
  String wellStartNamed(String title) {
    return '$title ಆರಂಭಿಸಿ';
  }

  @override
  String get wellDetails => 'ವಿವರಗಳು';

  @override
  String wellDetailsFor(String title) {
    return '$title ನ ವಿವರಗಳು';
  }

  @override
  String get wellClear => 'ತೆರವುಗೊಳಿಸಿ';

  @override
  String get wellLibrary => 'ಲೈಬ್ರರಿ';

  @override
  String get wellLibrarySubtitle =>
      'ಡೀಫಾಲ್ಟ್ ಆಗಿ ಆರಂಭಿಕರಿಗೆ ಸೂಕ್ತ, ಎಲ್ಲೆಡೆ ಕುರ್ಚಿ ಆಧಾರಿತ ಮತ್ತು ಕಣ್ಣು ತೆರೆದ ಆವೃತ್ತಿಗಳೊಂದಿಗೆ.';

  @override
  String get wellEditEachPart => 'ದಿನದ ಪ್ರತಿ ಭಾಗವನ್ನು ಬದಲಿಸಿ';

  @override
  String get wellYourDay => 'ನಿಮ್ಮ ದಿನ';

  @override
  String get wellDailyRoutine => 'ದೈನಂದಿನ ದಿನಚರಿ';

  @override
  String get wellDailyRoutineSubtitle =>
      'ನಿಮ್ಮ ಸಮಯ ಮತ್ತು ಶಕ್ತಿಗೆ ತಕ್ಕಂತೆ ಇಂದಿಗೆ ಒಂದು ಚಿಕ್ಕ ಯೋಜನೆ. ಯಾವುದನ್ನಾದರೂ ಬದಲಿಸಿ ಅಥವಾ ಬಿಡಿ.';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return '$minutes ನಿಮಿಷ';
  }

  @override
  String get wellYouWillNeed => 'ನಿಮಗೆ ಬೇಕಾಗುವುದು';

  @override
  String get wellThePoses => 'ಭಂಗಿಗಳು';

  @override
  String get wellWhatHappens => 'ಏನು ನಡೆಯುತ್ತದೆ';

  @override
  String get wellComfortSafety => 'ಆರಾಮ ಮತ್ತು ಸುರಕ್ಷತೆ';

  @override
  String get wellRemoveFromSaved => 'ಉಳಿಸಿದವುಗಳಿಂದ ತೆಗೆಯಿರಿ';

  @override
  String get wellSaveForLater => 'ನಂತರಕ್ಕೆ ಉಳಿಸಿ';

  @override
  String get wellSavedForLater => 'ನಂತರಕ್ಕೆ ಉಳಿಸಲಾಗಿದೆ';

  @override
  String get wellRemovedFromSaved => 'ಉಳಿಸಿದವುಗಳಿಂದ ತೆಗೆಯಲಾಗಿದೆ';

  @override
  String get wellLoadPracticeFailed => 'ಈ ಅಭ್ಯಾಸ ಲೋಡ್ ಮಾಡಲು ಆಗಲಿಲ್ಲ';

  @override
  String get wellPracticeUnavailable => 'ಈ ಅಭ್ಯಾಸ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get wellPracticeUnavailableBody =>
      'ಪರಿಶೀಲನೆಯ ನಂತರ ಇದನ್ನು ಅಪ್‌ಡೇಟ್ ಮಾಡಿರಬಹುದು ಅಥವಾ ಹಿಂಪಡೆದಿರಬಹುದು. ಲೈಬ್ರರಿಯಲ್ಲಿ ಇದೇ ರೀತಿಯ ಸೆಷನ್‌ಗಳಿವೆ.';

  @override
  String get wellOneMinute => 'ಒಂದು ನಿಮಿಷ';

  @override
  String get wellPauseAnywhere => 'ಎಲ್ಲಿ ಬೇಕಾದರೂ ತೆಗೆದುಕೊಳ್ಳಬಹುದಾದ ವಿರಾಮ';

  @override
  String get wellSixBreaths =>
      'ಆರು ನಿಧಾನ ಉಸಿರುಗಳು. ಕಣ್ಣು ತೆರೆದು ಅಥವಾ ಮುಚ್ಚಿ, ಕುಳಿತು ಅಥವಾ ನಿಂತು.';

  @override
  String get wellStartOneMinuteReset => 'ಒಂದು ನಿಮಿಷದ ರೀಸೆಟ್ ಆರಂಭಿಸಿ';

  @override
  String wellBreathCardSemantic(String title, String pattern, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes ನಿಮಿಷಗಳು',
      one: '1 ನಿಮಿಷ',
    );
    return '$title, $pattern, $_temp0';
  }

  @override
  String wellPatternMinutes(String pattern, int minutes) {
    return '$pattern · $minutes ನಿಮಿಷ';
  }

  @override
  String get wellGentleByDesign => 'ಸೌಮ್ಯವಾಗಿರುವಂತೆ ವಿನ್ಯಾಸ';

  @override
  String get wellGentleByDesignBody =>
      'ಉಸಿರು ಹಿಡಿದಿಡುವುದಿಲ್ಲ, ಒತ್ತಾಯದ್ದು ಏನೂ ಇಲ್ಲ. ತಲೆ ಸುತ್ತಿದರೆ, ತಲೆ ಹಗುರವೆನಿಸಿದರೆ ಅಥವಾ ಆತಂಕ ಹೆಚ್ಚಾದರೆ, ನಿಲ್ಲಿಸಿ ಸಾಮಾನ್ಯವಾಗಿ ಉಸಿರಾಡಿ.';

  @override
  String get wellPreferNotBreath => 'ಉಸಿರಿನ ಮೇಲೆ ಗಮನ ಹರಿಸಲು ಇಷ್ಟವಿಲ್ಲವೇ?';

  @override
  String get wellPreferNotBreathBody =>
      'ಇದು ಸಾಮಾನ್ಯ. ಇಂದ್ರಿಯಗಳ ಮೂಲಕ ಗ್ರೌಂಡಿಂಗ್ ಗಮನವನ್ನು ದೇಹದ ಹೊರಗೆ ಇಡುತ್ತದೆ.';

  @override
  String get wellAll => 'ಎಲ್ಲಾ';

  @override
  String get wellLength => 'ಅವಧಿ';

  @override
  String get wellFormat => 'ಸ್ವರೂಪ';

  @override
  String get wellComfort => 'ಆರಾಮ';

  @override
  String get wellChairFriendlyDesc => 'ಪ್ರತಿ ಚಲನೆಗೂ ಕುಳಿತು ಮಾಡುವ ಆವೃತ್ತಿ ಇದೆ.';

  @override
  String get wellEyesOpenDesc =>
      'ಕಣ್ಣು ಮುಚ್ಚಲು ಅಥವಾ ಒಳಮುಖವಾಗಲು ಯಾವುದೂ ಕೇಳುವುದಿಲ್ಲ.';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಸೆಷನ್‌ಗಳನ್ನು ತೋರಿಸಿ',
      one: '1 ಸೆಷನ್ ತೋರಿಸಿ',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => 'ಆ ಫಿಲ್ಟರ್‌ಗಳಿಗೆ ಏನೂ ಹೊಂದುತ್ತಿಲ್ಲ';

  @override
  String get wellNoFilterMatchesBody =>
      'ಕಡಿಮೆ ಫಿಲ್ಟರ್‌ಗಳು ಅಥವಾ ಬೇರೆ ಪದ ಪ್ರಯತ್ನಿಸಿ. ಹೆಚ್ಚಿನ ಸೆಷನ್‌ಗಳಿಗೆ ಕುರ್ಚಿ ಆಧಾರಿತ ಮತ್ತು ಕಣ್ಣು ತೆರೆದ ಆವೃತ್ತಿಗಳಿವೆ.';

  @override
  String get wellClearFilters => 'ಫಿಲ್ಟರ್‌ಗಳನ್ನು ತೆರವುಗೊಳಿಸಿ';

  @override
  String get wellLoading => 'ಲೋಡ್ ಆಗುತ್ತಿದೆ';

  @override
  String get wellOffline => 'ನೀವು ಆಫ್‌ಲೈನ್ ಇದ್ದೀರಿ';

  @override
  String get wellLoadFailed => 'ಇದನ್ನು ಲೋಡ್ ಮಾಡಲು ಆಗಲಿಲ್ಲ';

  @override
  String get wellCheckConnection => 'ನಿಮ್ಮ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get wellLoadRoutineFailed => 'ಇಂದಿನ ದಿನಚರಿ ಲೋಡ್ ಮಾಡಲು ಆಗಲಿಲ್ಲ';

  @override
  String get wellMetaAudioTranscript => 'ಟ್ರಾನ್ಸ್‌ಕ್ರಿಪ್ಟ್ ಸಹಿತ ಆಡಿಯೊ';

  @override
  String get wellMetaChairOption => 'ಕುರ್ಚಿ ಆಯ್ಕೆ';

  @override
  String get wellMetaEyesOpen => 'ಕಣ್ಣು ತೆರೆದು';

  @override
  String get wellFormatReadShort => 'ಓದು';

  @override
  String get wellBadgeChairOption => 'ಕುರ್ಚಿ ಆಯ್ಕೆ';

  @override
  String get wellBadgeEyesOpen => 'ಕಣ್ಣು ತೆರೆದು';

  @override
  String get wellBadgeEyesOpenOption => 'ಕಣ್ಣು ತೆರೆದ ಆಯ್ಕೆ';

  @override
  String get wellBadgeCaptions => 'ಶೀರ್ಷಿಕೆಗಳು';

  @override
  String get wellBadgeTranscript => 'ಪ್ರತಿಲಿಪಿ';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label. $caption';
  }

  @override
  String get wellTileYogaCaption => 'ಸೌಮ್ಯ ಚಲನೆ, ಕುರ್ಚಿ ಆಯ್ಕೆಗಳು';

  @override
  String get wellTileMeditationCaption => 'ಎಲ್ಲೆಡೆ ಕಣ್ಣು ತೆರೆದ ಆಯ್ಕೆಗಳು';

  @override
  String get wellTileBreathingCaption => 'ಸೌಮ್ಯ ಲಯ, ಹಿಡಿದಿಡುವುದಿಲ್ಲ';

  @override
  String get wellTileSleepCaption => 'ವಿಶ್ರಾಂತಿ ಮತ್ತು ಗ್ರೌಂಡಿಂಗ್';

  @override
  String wellSuggestedBecause(String reason) {
    return 'ಸೂಚಿಸಲು ಕಾರಣ: $reason';
  }

  @override
  String get wellFootnote =>
      'ಯೋಗಕ್ಷೇಮ ಅಭ್ಯಾಸಗಳು ಸಾಮಾನ್ಯ ಯೋಗಕ್ಷೇಮಕ್ಕೆ ಬೆಂಬಲ ನೀಡುತ್ತವೆ. ಅವು ಯಾವುದೇ ಸ್ಥಿತಿಗೆ ಚಿಕಿತ್ಸೆ ನೀಡುವುದಿಲ್ಲ ಅಥವಾ ತಜ್ಞರ ಆರೈಕೆಗೆ ಬದಲಿಯಲ್ಲ.';

  @override
  String get wellNothingSaved => 'ಇನ್ನೂ ಏನೂ ಉಳಿಸಿಲ್ಲ';

  @override
  String get wellNothingSavedBody =>
      'ಯಾವುದೇ ಸೆಷನ್ ಅನ್ನು ಇಲ್ಲಿ ಇಡಲು ಅದರ ಬುಕ್‌ಮಾರ್ಕ್ ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String get wellPause => 'ವಿರಾಮ';

  @override
  String get wellPlay => 'ಪ್ಲೇ';

  @override
  String wellTimeOf(String position, String total) {
    return '$total ರಲ್ಲಿ $position';
  }

  @override
  String get wellStopWhenever => 'ಬೇಕಾದಾಗ ನಿಲ್ಲಿಸಿ';

  @override
  String get wellUnsafeHelp =>
      'ನಿಮಗೆ ಅಸುರಕ್ಷಿತ ಅಥವಾ ಭಾರವೆನಿಸಿದರೆ, ಈಗಲೇ ಸಹಾಯ ಪಡೆಯಬಹುದು. ಇದು ಯಾವಾಗಲೂ ಉಚಿತ.';

  @override
  String get wellStopSession => 'ಸೆಷನ್ ನಿಲ್ಲಿಸಿ';

  @override
  String get wellGetHelpNow => 'ಈಗಲೇ ಸಹಾಯ ಪಡೆಯಿರಿ';

  @override
  String get wellClose => 'ಮುಚ್ಚಿ';

  @override
  String get wellOpenPracticeFailed => 'ಈ ಅಭ್ಯಾಸ ತೆರೆಯಲು ಆಗಲಿಲ್ಲ';

  @override
  String get wellLoadingPractice => 'ಅಭ್ಯಾಸ ಲೋಡ್ ಆಗುತ್ತಿದೆ';

  @override
  String get wellAllDoneToday => 'ಇಂದಿಗೆ ಎಲ್ಲಾ ಮುಗಿಯಿತು';

  @override
  String wellMinLeftToday(int minutes) {
    return 'ಇಂದು ಸುಮಾರು $minutes ನಿಮಿಷ ಬಾಕಿ';
  }

  @override
  String get wellNothingElsePlanned => 'ಇಂದು ಬೇರೇನೂ ಯೋಜಿಸಿಲ್ಲ';

  @override
  String get wellMinimumDay => 'ಕನಿಷ್ಠ ಪ್ರಯತ್ನದ ದಿನ';

  @override
  String get wellMinimumDayDesc =>
      'ಒಂದು ಚಿಕ್ಕ ಚಟುವಟಿಕೆ ಮಾತ್ರ ಉಳಿಸುತ್ತದೆ. ನಿಮ್ಮ ವಾರ ಹಾಗೆಯೇ ಇರುತ್ತದೆ.';

  @override
  String get wellMinimumDayOn => 'ಇಂದಿಗೆ ಒಂದೇ ಚಿಕ್ಕ ಚಟುವಟಿಕೆ';

  @override
  String get wellMinimumDayOff => 'ನಿಮ್ಮ ಪೂರ್ಣ ಯೋಜನೆ ಮರಳಿ ಬಂದಿದೆ';

  @override
  String get wellMetaAudio => 'ಆಡಿಯೊ';

  @override
  String wellMarkDone(String title) {
    return 'ಮುಗಿದಿದೆ ಎಂದು ಗುರುತಿಸಿ: $title';
  }

  @override
  String wellMarkNotDone(String title) {
    return 'ಮುಗಿದಿಲ್ಲ ಎಂದು ಗುರುತಿಸಿ: $title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title, $meta, ಇಂದಿಗೆ ಬಿಟ್ಟುಬಿಡಲಾಗಿದೆ';
  }

  @override
  String get wellSkippedTomorrowFresh =>
      'ಇಂದಿಗೆ ಬಿಟ್ಟುಬಿಡಲಾಗಿದೆ · ನಾಳೆ ಹೊಸ ಆರಂಭ';

  @override
  String get wellUndo => 'ರದ್ದುಮಾಡಿ';

  @override
  String wellUndoSkip(String title) {
    return 'ಬಿಟ್ಟಿದ್ದನ್ನು ರದ್ದುಮಾಡಿ: $title';
  }

  @override
  String get wellReplaceOrSkip => 'ಬದಲಿಸಿ ಅಥವಾ ಬಿಡಿ';

  @override
  String get wellSwapAudioOnly => 'ಆಡಿಯೊ ಮಾತ್ರ';

  @override
  String get wellSwapSimilar => 'ಇದೇ ರೀತಿಯ ಶಾಂತಗೊಳಿಸುವ ಪರಿಣಾಮ';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · $minutes ನಿಮಿಷ. ಇಂದು ಮನಸ್ಸಿಲ್ಲವೇ?';
  }

  @override
  String wellSwapFor(String title) {
    return '$title ಗೆ ಬದಲಿಸಿ';
  }

  @override
  String wellSwappedFor(String title) {
    return '$title ಗೆ ಬದಲಿಸಲಾಗಿದೆ';
  }

  @override
  String get wellSkipForToday => 'ಇಂದಿಗೆ ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get wellSkipForTodayDesc =>
      'ಮುರಿಯಲು ಯಾವುದೇ ಸ್ಟ್ರೀಕ್ ಇಲ್ಲ. ನಾಳೆ ಹೊಸ ಆರಂಭ.';

  @override
  String get wellSkippedToast => 'ಇಂದಿಗೆ ಬಿಟ್ಟುಬಿಡಲಾಗಿದೆ. ಏನೂ ಕಳೆದುಹೋಗಿಲ್ಲ.';

  @override
  String get wellEditWholeRoutine => 'ಪೂರ್ಣ ದಿನಚರಿ ಬದಲಿಸಿ';

  @override
  String wellChooseFor(String slot) {
    return '$slot ಗಾಗಿ ಆರಿಸಿ';
  }

  @override
  String get wellLoadOptionsFailed => 'ಆಯ್ಕೆಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ಆಗಲಿಲ್ಲ';

  @override
  String get wellNothingSuitsSlot => 'ಸದ್ಯಕ್ಕೆ ಈ ಸಮಯಕ್ಕೆ ಯಾವುದೂ ಹೊಂದುತ್ತಿಲ್ಲ';

  @override
  String get wellLeavingFreeFine => 'ಖಾಲಿ ಬಿಟ್ಟರೂ ಪರವಾಗಿಲ್ಲ.';

  @override
  String wellLeaveSlotFree(String slot) {
    return '$slot ಖಾಲಿ ಬಿಡಿ';
  }

  @override
  String get wellSlotIntentMorning =>
      'ಬೆಳಿಗ್ಗೆ · 3 ರಿಂದ 10 ನಿಮಿಷ. ಸ್ವಲ್ಪ ಚಲನೆಯೊಂದಿಗೆ ಸಾಧ್ಯವಾಗುವ ಆರಂಭ.';

  @override
  String get wellSlotIntentMidday =>
      'ಮಧ್ಯಾಹ್ನ · 2 ರಿಂದ 5 ನಿಮಿಷ. ಕೆಲಸದ ನಡುವೆ ಹೊಂದುವ ವಿರಾಮ.';

  @override
  String get wellSlotIntentAfternoon =>
      'ಮಧ್ಯಾಹ್ನದ ನಂತರ · 5 ರಿಂದ 15 ನಿಮಿಷ. ಚುರುಕಾದ ಅಥವಾ ಅರ್ಥಪೂರ್ಣವಾದ ಏನಾದರೂ.';

  @override
  String get wellSlotIntentEvening =>
      'ಸಂಜೆ · 5 ರಿಂದ 15 ನಿಮಿಷ. ದಿನದಿಂದ ಹೊರಬರಲು ಒಂದು ಸೌಮ್ಯ ಪರಿವರ್ತನೆ.';

  @override
  String get wellSlotIntentBeforeSleep =>
      'ಮಲಗುವ ಮುನ್ನ · 3 ರಿಂದ 10 ನಿಮಿಷ. ಸ್ಥಿರವಾದ ನಿದ್ರೆಯ ಸಮಯಕ್ಕೆ ಬೆಂಬಲ.';

  @override
  String wellAddSomethingFor(String slot) {
    return '$slot ಗಾಗಿ ಏನಾದರೂ ಸೇರಿಸಿ';
  }

  @override
  String get wellFreeSlotFine => 'ಐಚ್ಛಿಕ. ಖಾಲಿ ಸಮಯವೂ ಪರವಾಗಿಲ್ಲ.';

  @override
  String get wellChange => 'ಬದಲಿಸಿ';

  @override
  String wellChangeSlotActivity(String slot) {
    return '$slot ಚಟುವಟಿಕೆ ಬದಲಿಸಿ';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return '$slot ನಿಂದ ತೆಗೆಯಿರಿ';
  }

  @override
  String wellSlotNowFree(String slot) {
    return '$slot ಈಗ ಖಾಲಿ ಇದೆ';
  }

  @override
  String get wellLighterDay => 'ಹಗುರವಾದ ದಿನ';

  @override
  String get wellLighterDayBody =>
      'ಇಂದಿನ ಯೋಜನೆಯ ಉಳಿದ ಭಾಗ ವಿಶ್ರಾಂತಿಯಲ್ಲಿದೆ, ಕಳೆದುಹೋಗಿಲ್ಲ. ಯಾವಾಗ ಬೇಕಾದರೂ ಇದನ್ನು ಆಫ್ ಮಾಡಿ.';

  @override
  String get wellTodayDone => 'ಇಂದಿನದ್ದು ಮುಗಿಯಿತು';

  @override
  String get wellRestIsPlan => 'ವಿಶ್ರಾಂತಿಯೂ ಯೋಜನೆಯ ಭಾಗ.';

  @override
  String get wellHowPlanned => 'ಇಂದಿನ ಯೋಜನೆ ಹೇಗೆ ಮಾಡಲಾಯಿತು';

  @override
  String get wellHowPlannedGoals =>
      'ನಿಮ್ಮ ಗುರಿಗಳಿಂದ: ಹೆಚ್ಚು ಶಾಂತ ಸಂಜೆಗಳು ಮತ್ತು ಕಡಿಮೆ ದೈನಂದಿನ ಒತ್ತಡ.';

  @override
  String get wellHowPlannedTime =>
      'ವಾರದ ದಿನಗಳಲ್ಲಿ ನಿಮಗಿದೆ ಎಂದು ಹೇಳಿದ ಸಮಯಕ್ಕೆ ತಕ್ಕಂತೆ.';

  @override
  String get wellHowPlannedRatings =>
      'ನೀವು ಸಹಾಯಕವೆಂದು ರೇಟ್ ಮಾಡಿದ್ದನ್ನು ಹೆಚ್ಚು, ಆಗದಿದ್ದುದನ್ನು ಕಡಿಮೆ ಸೇರಿಸಿ ರೂಪಿಸಲಾಗಿದೆ.';

  @override
  String get wellHowPlannedNoStreak =>
      'ಬಿಟ್ಟುಬಿಡುವುದು ಎಂದಿಗೂ ನಿಮ್ಮ ವಿರುದ್ಧ ಲೆಕ್ಕವಾಗುವುದಿಲ್ಲ. ಮುರಿಯಲು ಯಾವುದೇ ಸ್ಟ್ರೀಕ್ ಇಲ್ಲ.';

  @override
  String get wellTonight => 'ಇಂದು ರಾತ್ರಿ';

  @override
  String get wellTonightWindDownOn => 'ಇಂದು ರಾತ್ರಿ · ವಿಶ್ರಾಂತಿ ಆನ್';

  @override
  String get wellTakeItSlowly => 'ನಿಧಾನವಾಗಿ ಮಾಡಿ';

  @override
  String wellWindDownStartsAt(String time) {
    return 'ವಿಶ್ರಾಂತಿ $time ಕ್ಕೆ ಆರಂಭ';
  }

  @override
  String get wellWindDownOnBody =>
      'ದೀಪ ಮಂದ, ಫೋನ್ ನಿಶ್ಯಬ್ದ. ನೀವು ಸಿದ್ಧವಾದಾಗ ಬಾಡಿ ಸ್ಕ್ಯಾನ್ ಆರಂಭಿಸಿ, ಅಥವಾ ಸುಮ್ಮನೆ ವಿಶ್ರಮಿಸಿ.';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return 'ಸುಮಾರು $minutes ನಿಮಿಷ, $time ಕ್ಕೆ ದೀಪ ಆರಿಸುವುದರೊಂದಿಗೆ ಮುಗಿಯುತ್ತದೆ.';
  }

  @override
  String get wellBeginBodyScan => 'ಬಾಡಿ ಸ್ಕ್ಯಾನ್ ಆರಂಭಿಸಿ';

  @override
  String get wellEndWindDown => 'ವಿಶ್ರಾಂತಿ ಮುಗಿಸಿ';

  @override
  String get wellStartWindDownNow => 'ಈಗಲೇ ವಿಶ್ರಾಂತಿ ಆರಂಭಿಸಿ';

  @override
  String get wellWindDownChecklist => 'ವಿಶ್ರಾಂತಿ ಪರಿಶೀಲನಾಪಟ್ಟಿ';

  @override
  String get wellHowDidYouSleep => 'ನಿದ್ರೆ ಹೇಗಿತ್ತು?';

  @override
  String get wellLastNight => 'ನಿನ್ನೆ ರಾತ್ರಿ';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return '$hours ಗಂ $minutes ನಿ';
  }

  @override
  String get wellLoadSleepWeekFailed => 'ನಿಮ್ಮ ನಿದ್ರೆಯ ವಾರ ಲೋಡ್ ಮಾಡಲು ಆಗಲಿಲ್ಲ';

  @override
  String get wellRateFewNights =>
      'ಕೆಲವು ರಾತ್ರಿಗಳನ್ನು ರೇಟ್ ಮಾಡಿ, ನಿಮ್ಮ ವಾರ ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತದೆ.';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return 'ಈ ವಾರದ ನಿದ್ರೆ, ರಾತ್ರಿಗೆ $low ಮತ್ತು $high ನಡುವೆ';
  }

  @override
  String wellSleepAverage(String average) {
    return 'ನಿಮ್ಮದೇ ಚೆಕ್-ಇನ್‌ಗಳಿಂದ, ಈ ವಾರದ ಸರಾಸರಿ $average.';
  }

  @override
  String get wellSteadyBedtimeFallback =>
      'ಸ್ಥಿರವಾದ ನಿದ್ರೆಯ ಸಮಯ ಯಾಕೆ ಸಹಾಯ ಮಾಡುತ್ತದೆ';

  @override
  String wellMinRead(int minutes) {
    return '$minutes ನಿಮಿಷದ ಓದು';
  }

  @override
  String get wellPoorSleepTitle => 'ಕಳಪೆ ನಿದ್ರೆ ಮುಂದುವರಿದರೆ';

  @override
  String get wellPoorSleepBody =>
      'ನಿದ್ರೆಯ ತೊಂದರೆ ವಾರಗಟ್ಟಲೆ ಮುಂದುವರಿದರೆ ಅಥವಾ ನಿಮ್ಮ ದಿನಗಳ ಮೇಲೆ ಪ್ರಭಾವ ಬೀರಿದರೆ, ಯಾಕೆ ಎಂದು ನೋಡಲು ತಜ್ಞರು ಸಹಾಯ ಮಾಡಬಹುದು. ಈ ಅಭ್ಯಾಸಗಳು ದಿನಚರಿಗೆ ಬೆಂಬಲ ನೀಡುತ್ತವೆ; ನಿದ್ರಾಹೀನತೆಗೆ ಚಿಕಿತ್ಸೆ ನೀಡುವುದಿಲ್ಲ.';

  @override
  String get wellFindHelp => 'ಸಹಾಯ ಹುಡುಕಿ';

  @override
  String get wellWindDownReminder =>
      'ದೀಪ ಆರಿಸುವ 20 ನಿಮಿಷ ಮುನ್ನ ಒಂದು ಸೌಮ್ಯ ಜ್ಞಾಪನೆ. ಅದು ಸದ್ದಿಲ್ಲದಿರುತ್ತದೆ ಮತ್ತು ಎಂದಿಗೂ ಪುನರಾವರ್ತಿಸುವುದಿಲ್ಲ.';

  @override
  String wellStartAt(String time) {
    return '$time ಕ್ಕೆ ಆರಂಭ';
  }

  @override
  String wellLightsOutAt(String time) {
    return '$time ಕ್ಕೆ ದೀಪ ಆರಿಸಿ';
  }

  @override
  String get wellBreatheIn => 'ಉಸಿರು ಒಳಗೆ';

  @override
  String get wellBreatheOut => 'ಉಸಿರು ಹೊರಗೆ';

  @override
  String get wellBreatheRest => 'ವಿರಮಿಸಿ';

  @override
  String get wellPaused => 'ವಿರಾಮ';

  @override
  String get wellSlower => 'ನಿಧಾನ';

  @override
  String get wellFaster => 'ವೇಗ';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return 'ನಿಮ್ಮ ಲಯ: $inhale ಸೆಕೆಂಡು ಒಳಗೆ, $exhale ಸೆಕೆಂಡು ಹೊರಗೆ';
  }

  @override
  String get wellYourPace => 'ನಿಮ್ಮ ಲಯ';

  @override
  String get wellResume => 'ಮುಂದುವರಿಸಿ';

  @override
  String get wellFinish => 'ಮುಗಿಸಿ';

  @override
  String get wellLightHeaded =>
      'ತಲೆ ಹಗುರವೆನಿಸುತ್ತಿದೆಯೇ? ನಿಲ್ಲಿಸಿ ಸಾಮಾನ್ಯವಾಗಿ ಉಸಿರಾಡಿ.';

  @override
  String get wellTryGrounding => 'ಬದಲಿಗೆ ಗ್ರೌಂಡಿಂಗ್ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get wellStopAndClose => 'ನಿಲ್ಲಿಸಿ ಮುಚ್ಚಿ';

  @override
  String get wellSafetyInfo => 'ಸುರಕ್ಷತಾ ಮಾಹಿತಿ';

  @override
  String get wellBreathStopInfo =>
      'ಉಸಿರನ್ನು ಸೌಮ್ಯವಾಗಿಡಿ, ಎಂದಿಗೂ ಹಿಡಿದಿಡಬೇಡಿ. ತಲೆ ಸುತ್ತಿದರೆ, ತಲೆ ಹಗುರವೆನಿಸಿದರೆ, ಉಸಿರು ಕಟ್ಟಿದಂತಾದರೆ, ಗಾಬರಿಯಾದರೆ ಅಥವಾ ಸಂಕಟ ಹೆಚ್ಚಾದರೆ, ನಿಲ್ಲಿಸಿ ಸಾಮಾನ್ಯವಾಗಿ ಉಸಿರಾಡಿ.';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return 'ಎಣಿಕೆ “$inCue” ನಲ್ಲಿದ್ದಾಗ ಉಸಿರು ಒಳಗೆ ತೆಗೆದುಕೊಳ್ಳಿ, “$outCue” ನಲ್ಲಿದ್ದಾಗ ಹೊರಗೆ ಬಿಡಿ. ಆರಾಮವೆನಿಸಿದರೆ ಮೂಗಿನ ಮೂಲಕ.';
  }

  @override
  String get wellBreathHow =>
      'ವೃತ್ತ ದೊಡ್ಡದಾದಂತೆ ಉಸಿರು ಒಳಗೆ, ಚಿಕ್ಕದಾದಂತೆ ಹೊರಗೆ. ಆರಾಮವೆನಿಸಿದರೆ ಮೂಗಿನ ಮೂಲಕ ಉಸಿರಾಡಿ.';

  @override
  String get wellTranscript => 'ಪ್ರತಿಲಿಪಿ';

  @override
  String get wellSleepTimer => 'ಸ್ಲೀಪ್ ಟೈಮರ್';

  @override
  String get wellSleepTimerOff => 'ಆಫ್ · ಕೊನೆಯವರೆಗೆ ಪ್ಲೇ';

  @override
  String wellPauseAfter(int minutes) {
    return '$minutes ನಿಮಿಷದ ನಂತರ ವಿರಾಮ';
  }

  @override
  String get wellCloseSession => 'ಸೆಷನ್ ಮುಚ್ಚಿ';

  @override
  String get wellCaptionsOn => 'ಶೀರ್ಷಿಕೆಗಳು ಆನ್';

  @override
  String get wellCaptionsOff => 'ಶೀರ್ಷಿಕೆಗಳು ಆಫ್';

  @override
  String get wellClosePlayer => 'ಪ್ಲೇಯರ್ ಮುಚ್ಚಿ';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'ಸ್ಲೀಪ್ ಟೈಮರ್, $minutes ನಿಮಿಷಗಳು',
      one: 'ಸ್ಲೀಪ್ ಟೈಮರ್, 1 ನಿಮಿಷ',
    );
    return '$_temp0';
  }

  @override
  String wellPoseOf(int current, int total) {
    return '$total ರಲ್ಲಿ ಭಂಗಿ $current';
  }

  @override
  String wellStageOf(int current, int total) {
    return '$total ರಲ್ಲಿ ಹಂತ $current';
  }

  @override
  String wellSeated(String line) {
    return 'ಕುಳಿತು: $line';
  }

  @override
  String get wellBack10 => '10 ಸೆಕೆಂಡು ಹಿಂದೆ';

  @override
  String get wellForward10 => '10 ಸೆಕೆಂಡು ಮುಂದೆ';

  @override
  String get wellStandingVersion => 'ನಿಂತು ಮಾಡುವ ಆವೃತ್ತಿ';

  @override
  String get wellChairVersion => 'ಕುರ್ಚಿ ಆವೃತ್ತಿ';

  @override
  String get wellNextPose => 'ಮುಂದಿನ ಭಂಗಿ';

  @override
  String get wellBackgroundSound => 'ಹಿನ್ನೆಲೆ ಧ್ವನಿ';

  @override
  String get wellBackgroundSoundOn => 'ಹಿನ್ನೆಲೆ ಧ್ವನಿ ಆನ್';

  @override
  String get wellBackgroundSoundOff => 'ಹಿನ್ನೆಲೆ ಧ್ವನಿ ಆಫ್';

  @override
  String wellPlaybackSpeed(String speed) {
    return 'ಪ್ಲೇಬ್ಯಾಕ್ ವೇಗ $speed';
  }

  @override
  String get wellSafetyWhenStop => 'ಸುರಕ್ಷತೆ: ಯಾವಾಗ ನಿಲ್ಲಿಸಬೇಕು';

  @override
  String get wellPainDizziness => 'ನೋವು, ತಲೆ ಸುತ್ತು ಅಥವಾ ಸಂಕಟವೇ?';

  @override
  String get wellStopAnyTime => 'ಯಾವಾಗ ಬೇಕಾದರೂ ನಿಲ್ಲಿಸಿ';

  @override
  String get wellHideTranscript => 'ಪ್ರತಿಲಿಪಿ ಮರೆಮಾಡಿ';

  @override
  String wellVideoSemantic(String title) {
    return '$title ವೀಡಿಯೊ';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return '$title ವೀಡಿಯೊ, ಕುರ್ಚಿ ಆವೃತ್ತಿ';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time, $title. $line';
  }

  @override
  String get wellRestWell => 'ಚೆನ್ನಾಗಿ ವಿಶ್ರಮಿಸಿ';

  @override
  String get wellNicelyDone => 'ಚೆನ್ನಾಗಿ ಮಾಡಿದಿರಿ';

  @override
  String get wellAnyPracticeCounts => 'ಯಾವುದೇ ಅಭ್ಯಾಸವೂ ಲೆಕ್ಕಕ್ಕೆ ಬರುತ್ತದೆ.';

  @override
  String get wellEverythingToday => 'ಇಂದಿಗೆ ಅಷ್ಟೇ, ಎಲ್ಲಾ ಮುಗಿಯಿತು.';

  @override
  String wellProgressToday(String done, String total) {
    return 'ಇಂದು $total ಅಭ್ಯಾಸಗಳಲ್ಲಿ $done ಮುಗಿದಿದೆ.';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'ಸೊನ್ನೆ',
      '1': 'ಒಂದು',
      '2': 'ಎರಡು',
      '3': 'ಮೂರು',
      '4': 'ನಾಲ್ಕು',
      '5': 'ಐದು',
      '6': 'ಆರು',
      '7': 'ಏಳು',
      '8': 'ಎಂಟು',
      'other': '$n',
    });
    return '$_temp0';
  }

  @override
  String wellDoneBody(String title, int minutes, String progress) {
    return '$title · $minutes ನಿಮಿಷ. $progress';
  }

  @override
  String wellDoneBodyQuiet(String title, int minutes, String progress) {
    return '$title · $minutes ನಿಮಿಷ. $progress ಇಂದು ರಾತ್ರಿ ಬೇರೇನೂ ಮಾಡಬೇಕಿಲ್ಲ.';
  }

  @override
  String get wellStoppingFine => 'ನಿಲ್ಲಿಸುವುದು ಯಾವಾಗಲೂ ಪರವಾಗಿಲ್ಲ';

  @override
  String wellPractisedFor(int minutes) {
    return 'ನೀವು $minutes ನಿಮಿಷ ಅಭ್ಯಾಸ ಮಾಡಿದಿರಿ. ನೀವು ಬಯಸಿದರೆ, ಅದೂ ಲೆಕ್ಕಕ್ಕೆ ಬರುತ್ತದೆ.';
  }

  @override
  String get wellListeningIsPractice =>
      'ನಿಮಗೆ ಏನು ಬೇಕು ಎಂದು ಆಲಿಸುವುದೂ ಅಭ್ಯಾಸದ ಭಾಗ.';

  @override
  String get wellCountItToday => 'ಇಂದಿಗೆ ಲೆಕ್ಕಕ್ಕೆ ಸೇರಿಸಿ';

  @override
  String get wellBackToToday => 'ಇಂದಿಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get wellTalkWithCompanion => 'ಒಡನಾಡಿಯೊಂದಿಗೆ ಇದರ ಬಗ್ಗೆ ಮಾತನಾಡಿ';

  @override
  String get wellFeedbackPrompt =>
      'ನಿಮ್ಮ ಉತ್ತರ ನಾವು ಮುಂದೆ ಏನು ಸೂಚಿಸುತ್ತೇವೆ ಎಂಬುದನ್ನು ರೂಪಿಸುತ್ತದೆ.';

  @override
  String get wellFeedbackHelpfulReply =>
      'ಧನ್ಯವಾದಗಳು. ಇಂತಹವನ್ನು ಇನ್ನಷ್ಟು ಸೂಚಿಸುತ್ತೇವೆ.';

  @override
  String get wellFeedbackNotHelpfulReply =>
      'ತಿಳಿಸಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದಗಳು. ಇದನ್ನು ಕಡಿಮೆ ಸೂಚಿಸುತ್ತೇವೆ ಮತ್ತು ಬೇರೆ ಏನಾದರೂ ಪ್ರಯತ್ನಿಸುತ್ತೇವೆ.';

  @override
  String get wellFeedbackUncomfortableReply =>
      'ನಮಗೆ ತಿಳಿಸಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದಗಳು. ಇದನ್ನು ಇನ್ನು ಸೂಚಿಸುವುದಿಲ್ಲ. ಅಹಿತವನ್ನು ಸಹಿಸಿಕೊಂಡು ಮುಂದುವರಿಯುವ ಅಗತ್ಯ ಎಂದಿಗೂ ಇಲ್ಲ.';

  @override
  String get wellGentlerOption => 'ಹೆಚ್ಚು ಸೌಮ್ಯವಾದ ಆಯ್ಕೆ';

  @override
  String get wellHowDidThatFeel => 'ಅದು ಹೇಗನಿಸಿತು?';

  @override
  String get wellFeedbackNotSaved =>
      'ನಿಮ್ಮ ಉತ್ತರ ಉಳಿಯಲಿಲ್ಲ. ಸ್ವಲ್ಪ ಹೊತ್ತಿನ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get wellWorseReply =>
      'ಇದು ವಿಷಯಗಳನ್ನು ಇನ್ನಷ್ಟು ಕಷ್ಟಗೊಳಿಸಿದ್ದಕ್ಕೆ ವಿಷಾದಿಸುತ್ತೇವೆ. ಇದನ್ನು ಮತ್ತೆ ಸೂಚಿಸುವುದಿಲ್ಲ. ಆ ಭಾವನೆ ಹಾಗೆಯೇ ಉಳಿದರೆ, ಯಾರೊಂದಿಗಾದರೂ ಮಾತನಾಡುವುದು ಸಹಾಯ ಮಾಡಬಹುದು.';

  @override
  String get wellTalkItThrough => 'ಮಾತನಾಡಿ ಹಗುರಾಗಿ';

  @override
  String get wellTalkItThroughSub => 'AI ಒಡನಾಡಿ · ವೈದ್ಯಕೀಯ ತಜ್ಞರಲ್ಲ';

  @override
  String get wellFindProfessional => 'ತಜ್ಞರನ್ನು ಹುಡುಕಿ';

  @override
  String get wellFindProfessionalSub =>
      'ಈ ವಾರ ಸಮಯ ಇರುವ ಕೌನ್ಸೆಲರ್‌ಗಳು ಮತ್ತು ಮನಶ್ಶಾಸ್ತ್ರಜ್ಞರು';

  @override
  String get wellNeedHelpNow => 'ಈಗಲೇ ಸಹಾಯ ಬೇಕೇ?';

  @override
  String get wellNeedHelpNowSub => 'ಉಚಿತ, ತಕ್ಷಣದ ಬೆಂಬಲ, ಯಾವಾಗ ಬೇಕಾದರೂ';

  @override
  String get wellMettafyDisclaimer =>
      'Mettafy ಯೋಗಕ್ಷೇಮಕ್ಕೆ ಬೆಂಬಲ ನೀಡುತ್ತದೆ. ಇದು ರೋಗನಿರ್ಣಯ ಅಥವಾ ಚಿಕಿತ್ಸೆ ಮಾಡುವುದಿಲ್ಲ.';

  @override
  String get wellFeelNow => 'ಈಗ ಹೇಗನಿಸುತ್ತಿದೆ?';

  @override
  String wellFeelBefore(String mood) {
    return 'ಮೊದಲು ನೀವು ಹೇಳಿದ್ದು: $mood.';
  }

  @override
  String wellFeelUp(String before, String after) {
    return '$before ಇಂದ $after.';
  }

  @override
  String get wellFeelUpBody =>
      'ಇಂದು ಕೆಲವು ನಿಮಿಷಗಳು ವ್ಯತ್ಯಾಸ ತಂದವು. ಅದು ನಿಮ್ಮದೇ.';

  @override
  String get wellFeelSame =>
      'ನೀವು ಸ್ಥಿರವಾಗಿದ್ದಿರಿ. ಭಾವನೆ ಯಾವುದೇ ಇರಲಿ, ಸಮಯ ಮಾಡಿಕೊಂಡಿದ್ದೇ ಮುಖ್ಯ.';

  @override
  String get wellFeelLow =>
      'ಮನಬಿಚ್ಚಿ ಹೇಳಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದ. ಕೆಲವು ದಿನಗಳು ಭಾರವಾಗಿರುತ್ತವೆ, ಆ ಭಾರವನ್ನು ನೀವು ಒಬ್ಬರೇ ಹೊರಬೇಕಿಲ್ಲ.';

  @override
  String get wellFeelThanks =>
      'ಧನ್ಯವಾದ. ನಿಮಗೆ ಯಾವುದು ಸಹಾಯ ಮಾಡುತ್ತದೆ ಎಂದು Mettafy ತಿಳಿಯಲು ಇದು ನೆರವಾಗುತ್ತದೆ.';

  @override
  String get wellNewStar => 'ನಿಮ್ಮ ಆಕಾಶದಲ್ಲಿ ಒಂದು ಹೊಸ ನಕ್ಷತ್ರ';
}
