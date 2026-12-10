// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class L10nTa extends L10n {
  L10nTa([String locale = 'ta']) : super(locale);

  @override
  String get accountRestoreTitle => 'உங்கள் கணக்கை மீட்டெடுக்கவா?';

  @override
  String get accountRestoreBody =>
      'இந்தக் கணக்கு நீக்கப்பட்டது. இதிலுள்ள அனைத்தும் பாதுகாப்பாக வைக்கப்பட்டுள்ளன; நீங்கள் விட்டுச் சென்றபடியே இப்போது திரும்பக் கொண்டுவரலாம்.';

  @override
  String get accountRestoreAction => 'என் கணக்கை மீட்டெடு';

  @override
  String get accountRestoreNotNow => 'இப்போது வேண்டாம்';

  @override
  String get accountRestoreDeclined =>
      'உங்கள் கணக்கு நீக்கப்பட்ட நிலையிலேயே இருக்கும். நிரந்தரமாக அழிக்க எங்களைத் தொடர்புகொள்ளுங்கள்.';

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
  String get assessScaleOftenNotAtAll => 'ஒருபோதும் இல்லை';

  @override
  String get assessScaleOftenRarely => 'அரிதாக';

  @override
  String get assessScaleOftenSometimes => 'சில நேரங்களில்';

  @override
  String get assessScaleOftenOften => 'அடிக்கடி';

  @override
  String get assessScaleOftenMostOfTheTime => 'பெரும்பாலான நேரம்';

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
      'பெரும்பாலான நாட்களின் தன்மையை மனநிலையே தீர்மானிக்கிறது. நல்ல தருணங்களையும் கடினமான தருணங்களையும் சேர்த்துக் கேட்பது, ஏதாவது ஒன்றை மட்டும் கேட்பதை விட நியாயமான படத்தைத் தரும்.';

  @override
  String get assessWbWhySleep =>
      'தூக்கம் ஆற்றல், மனநிலை, கவனம் ஆகியவற்றைப் பாதிக்கிறது. சரியான ஓய்வுத் தயாரிப்புச் செயல்பாடுகளைப் பரிந்துரைக்க உங்கள் பதில்கள் உதவும்.';

  @override
  String get assessWbWhyStress =>
      'விடுபடாத மன அழுத்தம் பெரும்பாலும் தூக்கத்திலும் மனநிலையிலும் வெளிப்படும். அது அதிகரித்து வருகிறதா என்று பார்க்க இது உதவும்.';

  @override
  String get assessWbWhyConnection =>
      'மற்றவர்களுடன் இணைந்திருப்பதாக உணர்வது நலவாழ்வின் மிக வலுவான பாதுகாப்புகளில் ஒன்று.';

  @override
  String get assessInsWellbeingTitle => 'நலவாழ்வுச் சோதனை';

  @override
  String get assessStemTwoWeeks => 'கடந்த இரண்டு வாரங்களில்';

  @override
  String get assessInsWellbeingSummary =>
      'நான்கு அன்றாடப் பகுதிகளின் பரந்த பார்வை: மனநிலை, தூக்கம், மன அழுத்தம், இணைப்பு. எந்தப் பகுதிகள் நன்றாக உள்ளன, எவை சற்றுக் கவனம் தேவைப்படலாம் என்பதை, ஒவ்வொன்றுக்குமான பரிந்துரைகளுடன் காட்டும்.';

  @override
  String get assessInsWellbeingConcern =>
      'ஒன்று அல்லது அதற்கு மேற்பட்ட பகுதிகள்';

  @override
  String get assessInsWellbeingWhy =>
      'இப்போது உங்களுக்கு மிக முக்கியமானவற்றில் உங்கள் திட்டம் கவனம் செலுத்த, இந்தச் சோதனை அன்றாடப் பகுதிகள் அனைத்தையும் பார்க்கிறது.';

  @override
  String get assessWbQ1 =>
      'எவ்வளவு அடிக்கடி மகிழ்ச்சியாகவும் உற்சாகமாகவும் உணர்ந்தீர்கள்?';

  @override
  String get assessWbQ2 =>
      'எவ்வளவு அடிக்கடி சோர்வாகவோ, உணர்வற்றோ, மனம் தளர்ந்தோ உணர்ந்தீர்கள்?';

  @override
  String get assessWbQ3 =>
      'வழக்கமாக நீங்கள் விரும்பிச் செய்யும் விஷயங்களை எவ்வளவு அடிக்கடி ரசித்தீர்கள்?';

  @override
  String get assessWbQ4 =>
      'வரவிருக்கும் நாட்களைப் பற்றி எவ்வளவு அடிக்கடி நம்பிக்கையுடன் உணர்ந்தீர்கள்?';

  @override
  String get assessWbQ5 =>
      'எவ்வளவு அடிக்கடி புத்துணர்வுடன் விழித்தெழுந்தீர்கள்?';

  @override
  String get assessWbQ6 =>
      'தூக்கம் வருவதோ தொடர்ந்து தூங்குவதோ எவ்வளவு அடிக்கடி கடினமாக இருந்தது?';

  @override
  String get assessWbQ7 =>
      'பகலில் எவ்வளவு அடிக்கடி தூக்கக் கலக்கமாகவோ களைத்தோ உணர்ந்தீர்கள்?';

  @override
  String get assessWbQ8 =>
      'எவ்வளவு அடிக்கடி ஓரளவு சீரான தூக்க நேரத்தைக் கடைப்பிடித்தீர்கள்?';

  @override
  String get assessWbQ9 =>
      'எவ்வளவு அடிக்கடி பதற்றமாகவோ மனதை விடுவிக்க முடியாமலோ உணர்ந்தீர்கள்?';

  @override
  String get assessWbQ10 =>
      'அன்றைய நாள் உங்களிடம் எதிர்பார்த்ததைச் சமாளிக்க முடியும் என்று எவ்வளவு அடிக்கடி உணர்ந்தீர்கள்?';

  @override
  String get assessWbQ11 =>
      'எவ்வளவு அடிக்கடி எரிச்சலாகவோ சட்டென்று கோபப்படுபவராகவோ உணர்ந்தீர்கள்?';

  @override
  String get assessWbQ12 =>
      'உங்களுக்கே சொந்தமான நேரம் என்று உணர்ந்த நேரம் எவ்வளவு அடிக்கடி கிடைத்தது?';

  @override
  String get assessWbQ13 =>
      'உங்களைச் சுற்றியுள்ளவர்களுடன் எவ்வளவு அடிக்கடி நெருக்கமாக உணர்ந்தீர்கள்?';

  @override
  String get assessWbQ14 =>
      'எவ்வளவு அடிக்கடி தனிமையாகவோ ஒதுக்கப்பட்டவராகவோ உணர்ந்தீர்கள்?';

  @override
  String get assessWbQ15 =>
      'தேவைப்பட்டபோது பேச யாராவது எவ்வளவு அடிக்கடி இருந்தார்கள்?';

  @override
  String get assessWbQ16 =>
      'வழக்கத்தை விட அதிகமாகத் தனித்திருக்க எவ்வளவு அடிக்கடி விரும்பினீர்கள்?';

  @override
  String get assessInsPhq9Title => 'மனநிலைச் சோதனை';

  @override
  String get assessInsPhq9Summary =>
      'சோர்வான மனநிலை, களைப்பு, ஆர்வமின்மை ஆகியவை எவ்வளவு அடிக்கடி உங்களுக்குத் தடையாக இருந்தன என்று பார்க்கிறது. விளக்கத்துடன் ஒரு வரம்பையும், அடுத்து என்ன செய்யலாம் என்ற பரிந்துரைகளையும் தரும்.';

  @override
  String get assessInsPhq9Concern => 'சோர்வான மனநிலை';

  @override
  String get assessInsPhq9Why =>
      'இந்தக் கேள்விகள் பரவலாகப் பயன்படுத்தப்படும் ஒரு மனநிலைப் பரிசோதனையின் பகுதி. சோர்வான மனநிலை அன்றாட வாழ்க்கையை எவ்வளவு பாதித்துள்ளது என்பதை இவை சேர்ந்து காட்டும்.';

  @override
  String get assessInsPhq9Topic1 =>
      'விஷயங்களைச் செய்வதில் ஆர்வம் அல்லது மகிழ்ச்சி';

  @override
  String get assessInsPhq9Topic2 => 'சோர்வாக அல்லது நம்பிக்கையின்றி உணர்வது';

  @override
  String get assessInsPhq9Topic3 => 'தூக்கம்: மிகக் குறைவு அல்லது மிக அதிகம்';

  @override
  String get assessInsPhq9Topic4 => 'களைப்பு அல்லது குறைந்த ஆற்றல்';

  @override
  String get assessInsPhq9Topic5 => 'பசி: மிகக் குறைவு அல்லது மிக அதிகம்';

  @override
  String get assessInsPhq9Topic6 =>
      'உங்களைப் பற்றி நீங்கள் எப்படி உணர்ந்து வருகிறீர்கள்';

  @override
  String get assessInsPhq9Topic7 => 'அன்றாட விஷயங்களில் கவனம் செலுத்துவது';

  @override
  String get assessInsPhq9Topic8 =>
      'மெதுவாக அசைவது அல்லது பேசுவது, அல்லது அமைதியின்றி உணர்வது';

  @override
  String get assessInsPhq9Topic9 =>
      'இங்கே இல்லாமல் இருப்பதே நல்லது என்ற எண்ணங்கள், அல்லது உங்களையே காயப்படுத்தும் எண்ணங்கள்';

  @override
  String get assessInsGad7Title => 'பதற்றச் சோதனை';

  @override
  String get assessInsGad7Summary =>
      'கவலை, பதற்றம், நிலைகொள்ளாமை ஆகியவை எவ்வளவு அடிக்கடி உங்களுக்குத் தடையாக இருந்தன என்று பார்க்கிறது. விளக்கத்துடன் ஒரு வரம்பையும், அடுத்து என்ன செய்யலாம் என்ற பரிந்துரைகளையும் தரும்.';

  @override
  String get assessInsGad7Concern => 'கவலையும் பதற்றமும்';

  @override
  String get assessInsGad7Why =>
      'இந்தக் கேள்விகள் பரவலாகப் பயன்படுத்தப்படும் ஒரு பதற்றப் பரிசோதனையின் பகுதி. கவலை அன்றாட வாழ்க்கையை எவ்வளவு பாதித்துள்ளது என்பதை இவை காட்டும்.';

  @override
  String get assessInsGad7Topic1 => 'பதற்றமாக அல்லது நிலைகொள்ளாமல் உணர்வது';

  @override
  String get assessInsGad7Topic2 => 'கவலையை நிறுத்தவோ கட்டுப்படுத்தவோ முடிவது';

  @override
  String get assessInsGad7Topic3 => 'பல்வேறு விஷயங்களைப் பற்றிக் கவலைப்படுவது';

  @override
  String get assessInsGad7Topic4 => 'ஓய்வெடுப்பதில் சிரமம்';

  @override
  String get assessInsGad7Topic5 =>
      'அசையாமல் உட்கார முடியாத அளவுக்கு அமைதியின்மை';

  @override
  String get assessInsGad7Topic6 => 'எளிதில் எரிச்சல் அல்லது கோபம் அடைவது';

  @override
  String get assessInsGad7Topic7 => 'ஏதோ மோசமானது நடக்கப்போவது போல் உணர்வது';

  @override
  String get assessInsPss10Title => 'மன அழுத்தச் சோதனை';

  @override
  String get assessStemLastMonth => 'கடந்த மாதத்தில்';

  @override
  String get assessInsPss10Summary =>
      'சமீபத்தில் வாழ்க்கை எவ்வளவு கணிக்க முடியாததாகவும், கட்டுப்படுத்த முடியாததாகவும், சுமை நிறைந்ததாகவும் தோன்றியது என்று பார்க்கிறது. இது உணரப்படும் மன அழுத்தத்தை அளவிடுகிறது, நோயை அல்ல.';

  @override
  String get assessInsPss10Concern => 'மன அழுத்தம்';

  @override
  String get assessInsPss10Why =>
      'இந்தக் கேள்விகள் வாழ்க்கை உங்களுக்கு எவ்வளவு மன அழுத்தம் தருவதாகத் தோன்றியது என்பதை அளவிடுகின்றன; இது எவ்வளவு விஷயங்கள் நடக்கின்றன என்பதிலிருந்து வேறுபட்டது.';

  @override
  String get assessInsPss10Topic1 => 'எதிர்பாராத ஒன்றால் மனம் கலங்குவது';

  @override
  String get assessInsPss10Topic2 =>
      'முக்கியமான விஷயங்களைக் கட்டுப்படுத்த முடியாதது போல் உணர்வது';

  @override
  String get assessInsPss10Topic3 => 'பதற்றமாகவும் மன அழுத்தத்துடனும் உணர்வது';

  @override
  String get assessInsPss10Topic4 =>
      'தனிப்பட்ட பிரச்சினைகளைச் சமாளிப்பதில் நம்பிக்கையுடன் உணர்வது';

  @override
  String get assessInsPss10Topic5 =>
      'விஷயங்கள் உங்களுக்குச் சாதகமாக நடப்பதாக உணர்வது';

  @override
  String get assessInsPss10Topic6 =>
      'எல்லாவற்றையும் சமாளிக்க முடியாதது போல் உணர்வது';

  @override
  String get assessInsPss10Topic7 => 'எரிச்சல்களைக் கட்டுப்படுத்த முடிவது';

  @override
  String get assessInsPss10Topic8 =>
      'விஷயங்கள் உங்கள் கட்டுப்பாட்டில் இருப்பதாக உணர்வது';

  @override
  String get assessInsPss10Topic9 =>
      'உங்கள் கட்டுப்பாட்டுக்கு அப்பாற்பட்ட விஷயங்களால் கோபப்படுவது';

  @override
  String get assessInsPss10Topic10 =>
      'சிரமங்கள் சமாளிக்க முடியாத அளவுக்குக் குவிவது';

  @override
  String get assessInsIsiTitle => 'தூக்கச் சோதனை';

  @override
  String get assessInsIsiSummary =>
      'தூக்கம் வருவது, தொடர்ந்து தூங்குவது, முன்னதாக விழிப்பது, தூக்கம் உங்கள் நாட்களை எப்படிப் பாதிக்கிறது என்பதைப் பார்க்கிறது. ஒரு வரம்பையும், சிறந்த இரவுகளுக்கான பரிந்துரைகளையும் தரும்.';

  @override
  String get assessInsIsiConcern => 'தூக்கச் சிரமங்கள்';

  @override
  String get assessInsIsiWhy =>
      'இந்தக் கேள்விகள் பரவலாகப் பயன்படுத்தப்படும் ஒரு தூக்கப் பரிசோதனையின் பகுதி. தூக்கம் உங்கள் நாட்களை எவ்வளவு பாதித்துள்ளது என்பதை இவை காட்டும்.';

  @override
  String get assessInsIsiTopic1 => 'தூக்கம் வருவதில் சிரமம்';

  @override
  String get assessInsIsiTopic2 => 'தொடர்ந்து தூங்குவதில் சிரமம்';

  @override
  String get assessInsIsiTopic3 => 'மிக முன்னதாக விழிப்பது';

  @override
  String get assessInsIsiTopic4 => 'உங்கள் தற்போதைய தூக்கத்தில் திருப்தி';

  @override
  String get assessInsIsiTopic5 =>
      'தூக்கப் பிரச்சினைகள் மற்றவர்களுக்கு எவ்வளவு தெரிகின்றன';

  @override
  String get assessInsIsiTopic6 =>
      'உங்கள் தூக்கம் பற்றிய கவலை அல்லது மன உளைச்சல்';

  @override
  String get assessInsIsiTopic7 =>
      'தூக்கம் உங்கள் அன்றாடச் செயல்பாட்டை எப்படிப் பாதிக்கிறது';

  @override
  String get assessInsBrsTitle => 'மீண்டெழும் திறன் சோதனை';

  @override
  String get assessStemInGeneral => 'பொதுவாக உங்களைப் பற்றி யோசிக்கும்போது';

  @override
  String get assessInsBrsSummary =>
      'கடினமான காலங்களுக்குப் பிறகு நீங்கள் எப்படி மீண்டு வருகிறீர்கள் என்று பார்க்கிறது. இது நீங்கள் வளர்த்துக்கொள்ளக்கூடிய ஒரு பலத்தை விவரிக்கிறது, பலவீனத்தை அல்ல.';

  @override
  String get assessInsBrsConcern => 'கடினமான காலங்களிலிருந்து மீண்டு வருவது';

  @override
  String get assessInsBrsWhy =>
      'பின்னடைவுகளிலிருந்து நீங்கள் வழக்கமாக எப்படி மீள்கிறீர்கள் என்று தெரிந்தால், ஏற்கனவே பலன் தருவதை வலுப்படுத்தும் பயிற்சிகளைப் பரிந்துரைக்க முடியும்.';

  @override
  String get assessInsBrsTopic1 =>
      'கடினமான காலங்களுக்குப் பிறகு விரைவாக மீண்டு வருவது';

  @override
  String get assessInsBrsTopic2 => 'மன அழுத்தமான நிகழ்வுகளைக் கடப்பதில் சிரமம்';

  @override
  String get assessInsBrsTopic3 => 'மன அழுத்தமான நிகழ்விலிருந்து மீள்வது';

  @override
  String get assessInsBrsTopic4 =>
      'ஏதாவது மோசமாக நடந்தால் மீண்டு வருவது கடினமாக இருப்பது';

  @override
  String get assessInsBrsTopic5 => 'கடினமான காலங்களைக் கடந்து வருவது';

  @override
  String get assessInsBrsTopic6 => 'பின்னடைவுகளிலிருந்து மீள நீண்ட நேரம் ஆவது';

  @override
  String get assessInsUcla3Title => 'தனிமைச் சோதனை';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary =>
      'மற்றவர்களுடன் இணைந்திருப்பதாக உணர்வது பற்றிய மூன்று சிறிய கேள்விகள். தனிமை பொதுவானது, அது மாறக்கூடியது.';

  @override
  String get assessInsUcla3Concern => 'தொடர்பற்றதாக உணர்வது';

  @override
  String get assessInsUcla3Why =>
      'தொடர்பற்றதாக உணர்வது தூக்கம், மனநிலை, மன அழுத்தம் ஆகியவற்றைப் பாதிக்கிறது. இது கவனிக்கத்தக்கதா என்று பார்க்க மூன்று கேள்விகளே போதும்.';

  @override
  String get assessInsUcla3Topic1 => 'துணையின்மை';

  @override
  String get assessInsUcla3Topic2 => 'ஒதுக்கப்பட்டதாக உணர்வது';

  @override
  String get assessInsUcla3Topic3 =>
      'மற்றவர்களிடமிருந்து தனிமைப்படுத்தப்பட்டதாக உணர்வது';

  @override
  String get assessInsWho5Title => 'நலவாழ்வுக் குறியீடு';

  @override
  String get assessInsWho5ShortTitle => 'நலவாழ்வுக் குறியீடு';

  @override
  String get assessInsWho5Summary =>
      'நேர்மறையான நலவாழ்வு பற்றிய ஐந்து சிறிய கேள்விகள்: மனநிலை, அமைதி, ஆற்றல், ஓய்வு, ஆர்வம். அதிகமான பதில்கள் சிறந்த நலவாழ்வைக் குறிக்கும்.';

  @override
  String get assessInsWho5Concern => 'குறைந்த நலவாழ்வு';

  @override
  String get assessInsWho5Why =>
      'இது நேர்மறையான நலவாழ்வின் சுருக்கமான, பரவலாகப் பயன்படுத்தப்படும் அளவீடு.';

  @override
  String get assessInsWho5Topic1 => 'மகிழ்ச்சியாகவும் உற்சாகமாகவும் உணர்வது';

  @override
  String get assessInsWho5Topic2 => 'அமைதியாகவும் நிதானமாகவும் உணர்வது';

  @override
  String get assessInsWho5Topic3 => 'சுறுசுறுப்பாகவும் வீரியத்துடனும் உணர்வது';

  @override
  String get assessInsWho5Topic4 =>
      'புத்துணர்வுடன், ஓய்வெடுத்த நிலையில் விழிப்பது';

  @override
  String get assessInsWho5Topic5 =>
      'உங்களுக்கு ஆர்வமான விஷயங்களால் நிறைந்த அன்றாட வாழ்க்கை';

  @override
  String get assessInsAsrsTitle => 'கவனச் சோதனை';

  @override
  String get assessInsAsrsSummary =>
      'அன்றாட வாழ்க்கையில் கவனத்தையும் அமைதியின்மையையும் பார்க்கிறது.';

  @override
  String get assessInsAsrsConcern => 'கவனம்';

  @override
  String get assessInsPcptsd5Title => 'அதிர்ச்சி தொடர்பான சோதனை';

  @override
  String get assessInsPcptsd5Summary =>
      'கடந்தகாலக் கடினமான அனுபவம் இன்னும் உங்களை எப்படிப் பாதிக்கக்கூடும் என்று பார்க்கிறது.';

  @override
  String get assessInsPcptsd5Concern => 'ஒரு கடினமான அனுபவம்';

  @override
  String get assessInsMdqTitle => 'மனநிலை ஏற்ற இறக்கச் சோதனை';

  @override
  String get assessInsMdqSummary =>
      'வழக்கத்துக்கு மாறாக அதிக ஆற்றல் அல்லது மனநிலை இருந்த காலங்களைப் பார்க்கிறது.';

  @override
  String get assessInsMdqConcern => 'மனநிலை ஏற்ற இறக்கங்கள்';

  @override
  String get assessAreaWellbeing => 'நலவாழ்வு';

  @override
  String get assessAreaMood => 'மனநிலை';

  @override
  String get assessAreaAnxiety => 'பதற்றம்';

  @override
  String get assessAreaStress => 'மன அழுத்தம்';

  @override
  String get assessAreaSleep => 'தூக்கம்';

  @override
  String get assessAreaResilience => 'மீண்டெழும் திறன்';

  @override
  String get assessAreaLoneliness => 'தனிமை';

  @override
  String get assessAreaFocused => 'விரிவானவை';

  @override
  String get assessDomainMood => 'மனநிலை';

  @override
  String get assessDomainSleep => 'தூக்கம்';

  @override
  String get assessDomainStress => 'மன அழுத்தம்';

  @override
  String get assessDomainConnection => 'இணைப்பு';

  @override
  String get assessTimeframeTwoWeeks => 'கடந்த இரண்டு வாரங்கள்';

  @override
  String get assessTimeframeMonth => 'கடந்த மாதம்';

  @override
  String get assessTimeframeSixMonths => 'கடந்த ஆறு மாதங்கள்';

  @override
  String get assessTimeframeGeneral => 'பொதுவாக';

  @override
  String get assessTimeframeEver => 'எப்போதாவது';

  @override
  String get assessBandTypical => 'வழக்கமானது';

  @override
  String get assessBandSomewhatElevated => 'சற்று அதிகம்';

  @override
  String get assessBandElevated => 'அதிகம்';

  @override
  String get assessBandTypicalLower => 'வழக்கமானது';

  @override
  String get assessBandSomewhatElevatedLower => 'சற்று அதிகம்';

  @override
  String get assessBandElevatedLower => 'அதிகம்';

  @override
  String assessBandSentence(String band) {
    return 'உங்கள் முடிவு வரம்பின் $band பகுதியில் உள்ளது';
  }

  @override
  String get assessWhenTwoWeeks => 'கடந்த இரண்டு வாரங்கள்';

  @override
  String get assessWhenMonth => 'கடந்த மாதம்';

  @override
  String get assessWhenGeneral => 'பொதுவாக விஷயங்கள் எப்படி இருக்கின்றன';

  @override
  String assessNotDiagnosisNote(String when) {
    return 'இது ஒரு பரிசோதனை முடிவு, நோயறிதல் அல்ல. இது $when பற்றிய உங்கள் பதில்களைப் பிரதிபலிக்கிறது, மாறக்கூடியது.';
  }

  @override
  String get assessStepTalkTitle => 'பேசித் தெளிவடையுங்கள்';

  @override
  String get assessStepTalkDetail => 'உங்கள் AI துணையுடன், இப்போதே';

  @override
  String get assessStepProTitle => 'ஒரு நிபுணரிடம் பேசுவதைப் பற்றி யோசியுங்கள்';

  @override
  String get assessStepProDetail =>
      'இந்த வாரம் யாருக்கு நேரம் உள்ளது என்று பாருங்கள்';

  @override
  String get assessStepRemindTitle => 'இரண்டு வாரங்களில் மீண்டும் சோதியுங்கள்';

  @override
  String get assessStepRemindDetail => 'ஒருமுறை, அமைதியாக நினைவூட்டுவோம்';

  @override
  String get assessStepGentlerTitle => 'இந்த வாரம் இன்னும் மென்மையான வழக்கம்';

  @override
  String get assessStepGentlerDetail =>
      'குறைந்த ஆற்றல் நாட்களுக்காகத் தேர்ந்தெடுத்த சிறிய அமர்வுகள்';

  @override
  String get assessStepRoutineTitle => 'உங்கள் வழக்கத்தைத் தொடருங்கள்';

  @override
  String get assessStepRoutineReady => 'இன்றைய உங்கள் திட்டம் தயார்';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return 'இன்று: $total-இல் $done முடிந்தது';
  }

  @override
  String get assessIncompleteHeadline => 'இந்தச் சோதனை இன்னும் முடியவில்லை';

  @override
  String assessIncompleteBody(int answered, int total) {
    return '$total கேள்விகளில் $answered-க்குப் பதிலளித்துள்ளீர்கள். பகுதிப் பதில்களிலிருந்து முடிவைக் காட்ட மாட்டோம், ஏனெனில் அது தவறான புரிதலைத் தரலாம்.';
  }

  @override
  String get assessIncompleteNextLabel => 'உங்கள் தேர்வுகள்';

  @override
  String assessResumeFromQuestion(int number) {
    return 'கேள்வி $number-இலிருந்து தொடர்';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'சுமார் $count நிமிடங்கள் மீதம்',
      one: 'சுமார் ஒரு நிமிடம் மீதம்',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => 'மீண்டும் தொடங்கு';

  @override
  String get assessStartAgainFresh => 'முதல் கேள்வியிலிருந்து தொடங்கு';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'சேமித்த உங்கள் $count பதில்களை அழிக்கும்',
      one: 'சேமித்த உங்கள் ஒரு பதிலை அழிக்கும்',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline => 'உங்கள் பதில்கள் வழக்கமான வரம்பில் உள்ளன';

  @override
  String get assessTypicalBody =>
      'இந்தச் சோதனையைச் செய்யும் பெரும்பாலானவர்களுடன் ஒப்பிடும்போது, உங்கள் பதில்கள் இப்போது குறிப்பிட்ட கவலை எதையும் சுட்டிக்காட்டவில்லை. விஷயங்கள் மாறினால், எப்போது வேண்டுமானாலும் மீண்டும் செய்யலாம்.';

  @override
  String get assessNextKeepGoing => 'தொடர்ந்து செய்யுங்கள்';

  @override
  String get assessMildHeadline =>
      'உங்கள் பதில்கள் சற்று அதிகமான வரம்பில் உள்ளன';

  @override
  String assessMildBody(String concern, String when) {
    return '$when காலத்தில் சில நேரங்களில் $concern தடையாக இருந்ததாகச் சில பதில்கள் காட்டுகின்றன. இதைக் கவனித்து வருவது நல்லது, சிறிய மாற்றங்கள் பெரும்பாலும் உதவும். ஒரு பரிசோதனையால் இதற்கான காரணத்தைச் சொல்ல முடியாது.';
  }

  @override
  String get assessNextWhatYouCanDo => 'அடுத்து நீங்கள் செய்யக்கூடியவை';

  @override
  String get assessElevatedHeadline => 'உங்கள் பதில்கள் அதிகமான வரம்பில் உள்ளன';

  @override
  String assessElevatedBody(String concern, String when) {
    return '$when காலத்தில் $concern தடையாக இருந்ததாகப் பல பதில்கள் காட்டுகின்றன. இது கவனம் செலுத்த வேண்டியது, இது பொதுவானதும் கூட. ஒரு பரிசோதனையால் இதற்கான காரணத்தைச் சொல்ல முடியாது.';
  }

  @override
  String get assessReviewHeadline => 'நிபுணர் ஆய்வு பரிந்துரைக்கப்படுகிறது';

  @override
  String get assessReviewBody =>
      'விரைவில் தகுதியான நிபுணர் ஒருவரிடம் பேசுவது உதவும் என்று உங்கள் சில பதில்கள் காட்டுகின்றன. இது நோயறிதல் அல்ல. உதவப் பயிற்சி பெற்ற ஒருவருடன் முறையாகப் பேசுவதற்கான ஒரு தூண்டுதல்.';

  @override
  String get assessNextMeantime => 'இதற்கிடையில்';

  @override
  String get assessStepBreathingResetTitle =>
      'மூன்று நிமிட மூச்சுப் பயிற்சி மீட்டமைப்பு';

  @override
  String get assessStepBreathingResetDetail => 'இப்போதைக்கு';

  @override
  String get assessStepSleepTitle => 'தூக்கத்துக்கான உதவி';

  @override
  String get assessStepSleepDetail =>
      'ஓய்வுத் தயாரிப்பு ஆடியோவும் மென்மையான தூக்க வழக்கங்களும்';

  @override
  String get assessStepStressTitle => 'மன அழுத்தத்துக்கான மூச்சுப் பயிற்சி';

  @override
  String get assessStepStressDetail => 'மனதை விடுவிக்க உதவும் சிறிய பயிற்சிகள்';

  @override
  String get assessStepTakeMoodCheck => 'மனநிலைச் சோதனையைச் செய்யுங்கள்';

  @override
  String get assessStepTakeSleepCheck => 'தூக்கச் சோதனையைச் செய்யுங்கள்';

  @override
  String get assessStepTakeStressCheck => 'மன அழுத்தச் சோதனையைச் செய்யுங்கள்';

  @override
  String get assessStepTakeLonelinessCheck => 'தனிமைச் சோதனையைச் செய்யுங்கள்';

  @override
  String assessStepTakeCheckWhy(String area) {
    return '$area தனித்துத் தெரிந்ததால் பரிந்துரைக்கப்பட்டது';
  }

  @override
  String get assessAreasReviewBody =>
      'பல பகுதிகள் ஒரே நேரத்தில் தனித்துத் தெரிகின்றன. இதைப் புரிந்துகொள்ள தகுதியான நிபுணர் ஒருவர் உதவ முடியும். இது நோயறிதல் அல்ல. உதவப் பயிற்சி பெற்ற ஒருவருடன் முறையாகப் பேசுவதற்கான ஒரு தூண்டுதல்.';

  @override
  String get assessAreasTypicalBody =>
      'மனநிலை, தூக்கம், மன அழுத்தம், இணைப்பு ஆகியவற்றில் உங்கள் பதில்கள் இப்போது குறிப்பிட்ட கவலை எதையும் சுட்டிக்காட்டவில்லை. விஷயங்கள் மாறினால், எப்போது வேண்டுமானாலும் மீண்டும் செய்யலாம்.';

  @override
  String get assessAreasOneHeadline =>
      'பெரும்பாலான பகுதிகள் வழக்கமான வரம்பில் உள்ளன';

  @override
  String assessAreasOneBody(String area) {
    return '$area சற்றுக் கவனம் தேவைப்படும் பகுதியாகத் தனித்துத் தெரிகிறது. ஒரு பரிசோதனையால் காரணத்தைச் சொல்ல முடியாது, இது போன்றவை பெரும்பாலும் மாறும்.';
  }

  @override
  String get assessAreasSomeHeadline =>
      'சில பகுதிகளுக்குச் சற்றுக் கவனம் தேவைப்படலாம்';

  @override
  String assessAreasSomeBody(String areas) {
    return '$areas தனித்துத் தெரிகின்றன. இது பொதுவானது, ஒன்றில் செய்யும் சிறிய மாற்றங்கள் பெரும்பாலும் மற்றவற்றுக்கும் உதவும். ஒரு பரிசோதனையால் காரணத்தைச் சொல்ல முடியாது.';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first மற்றும் $last';
  }

  @override
  String get assessListSeparator => ', ';

  @override
  String get assessBadgeCompleted => 'முடிந்தது';

  @override
  String get assessBadgeIncomplete => 'முழுமையடையவில்லை';

  @override
  String get assessBadgeReview => 'ஆய்வு பரிந்துரைக்கப்படுகிறது';

  @override
  String get assessErrorOffline =>
      'நீங்கள் ஆஃப்லைனில் இருக்கிறீர்கள் அல்லது சர்வரை அணுக முடியவில்லை.';

  @override
  String get assessErrorNoSession => 'இந்தச் சோதனை இப்போது நடப்பில் இல்லை.';

  @override
  String get assessToday => 'இன்று';

  @override
  String get assessYesterday => 'நேற்று';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நாட்கள் முன்',
      one: '1 நாள் முன்',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வாரங்கள் முன்',
      one: '1 வாரம் முன்',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மாதங்கள் முன்',
      one: '1 மாதம் முன்',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count கேள்விகள்',
      one: '1 கேள்வி',
    );
    return '$_temp0 · $minutes நிமி';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count கேள்விகள்',
      one: '1 கேள்வி',
    );
    return '$_temp0 · சுமார் $minutes நிமி';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count கேள்விகள்',
      one: '1 கேள்வி',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => 'நடப்பில் உள்ளது';

  @override
  String get assessStatusNotStarted => 'தொடங்கப்படவில்லை';

  @override
  String get assessNotDiagnosisShort =>
      'இது ஒரு பரிசோதனை முடிவு, நோயறிதல் அல்ல.';

  @override
  String get assessOfflineTitle => 'நீங்கள் ஆஃப்லைனில் இருக்கிறீர்கள்';

  @override
  String get assessOfflineBody =>
      'உங்கள் பதில்கள் இந்தச் சாதனத்தில் சேமிக்கப்பட்டுள்ளன, நீங்கள் மீண்டும் ஆன்லைனுக்கு வந்ததும் ஒத்திசைக்கப்படும்.';

  @override
  String get assessRetry => 'மீண்டும் முயல்';

  @override
  String assessAnsweredOf(int done, int total) {
    return '$total-இல் $done பதிலளிக்கப்பட்டது';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return '$total-இல் $done பதிலளிக்கப்பட்டது · உங்கள் பதில்கள் 7 நாட்களுக்குச் சேமிக்கப்படும்';
  }

  @override
  String get assessResume => 'தொடர்';

  @override
  String assessResumeCheck(String check) {
    return '$check தொடர்';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return 'பரிந்துரை: $check. $reason';
  }

  @override
  String get assessSuggestedNext => 'அடுத்துப் பரிந்துரைக்கப்படுவது';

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
      'கவனம், அதிர்ச்சி தொடர்பானவை மற்றும் பிற விரிவான பரிசோதனைகள், ஒரு நிபுணருடன் முதல் உரையாடலுக்குப் பிறகு திறக்கும்.';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area: சொல்லப் போதுமான பதில்கள் இல்லை';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area: $band';
  }

  @override
  String get assessDomainNotEnough => 'போதுமான பதில்கள் இல்லை';

  @override
  String get assessScreeningResultEyebrow => 'பரிசோதனை முடிவு';

  @override
  String get assessReviewCardTitle => 'விரைவில் ஒரு நிபுணரிடம் பேசுங்கள்';

  @override
  String get assessReviewCardBody =>
      'முன்பதிவு செய்யும்போது இந்த முடிவைப் பகிரலாம், அப்போது தொடக்கத்திலிருந்து விளக்க வேண்டியதில்லை.';

  @override
  String get assessFindProfessional => 'நிபுணரைக் கண்டறியுங்கள்';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return 'இப்போது நீங்கள் பாதுகாப்பற்றதாக உணர்ந்தால், உள்ளூர் அவசர சேவைகளை (112) அல்லது $crisisLine-ஐத் தொடர்புகொள்ளுங்கள்.';
  }

  @override
  String get assessGetHelpNow => 'உடனடி உதவி பெறுங்கள்';

  @override
  String get assessRemindToast => 'இரண்டு வாரங்களில் ஒருமுறை நினைவூட்டுவோம்';

  @override
  String get assessStartAgainTitle => 'மீண்டும் தொடங்கவா?';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'சேமித்த உங்கள் $count பதில்கள் அழிக்கப்படும். இதைத் திரும்பப் பெற முடியாது.',
      one:
          'சேமித்த உங்கள் ஒரு பதில் அழிக்கப்படும். இதைத் திரும்பப் பெற முடியாது.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => 'என் பதில்களை வைத்துக்கொள்';

  @override
  String assessSharedWith(String name) {
    return '$name உடன் பகிரப்பட்டது';
  }

  @override
  String get assessSharedBody =>
      'அவர் இந்த முடிவையும், அதன் தேதியையும் பதிப்பையும் பார்ப்பார். உங்கள் மூலப் பதில்களை அல்ல.';

  @override
  String get assessStop => 'நிறுத்து';

  @override
  String get assessStopSharing => 'பகிர்வதை நிறுத்து';

  @override
  String get assessSharingStopped => 'பகிர்வு நிறுத்தப்பட்டது';

  @override
  String get assessHowWorkedOut => 'இது எப்படிக் கணக்கிடப்படுகிறது';

  @override
  String get assessHowWorkedOutBody =>
      'ஒவ்வொரு பதிலுக்கும் ஒரு நிலையான மதிப்பு உண்டு. சோதிக்கப்பட்ட மதிப்பெண் விதிகளைப் பயன்படுத்தி அவற்றைக் கூட்டுகிறோம், ஒருபோதும் AI அல்ல, மொத்தத்தை மூன்று வரம்புகளில் ஒன்றில் வைக்கிறோம். அதே பதில்கள் எப்போதும் அதே முடிவைத் தரும்.';

  @override
  String get assessHowCheck => 'சோதனை';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check ($code)';
  }

  @override
  String get assessHowInstrumentVersion => 'கருவியின் பதிப்பு';

  @override
  String get assessHowScoringVersion => 'மதிப்பெண் முறையின் பதிப்பு';

  @override
  String get assessHowWordingVersion => 'சொல்லமைப்பின் பதிப்பு';

  @override
  String get assessHowYourTotal => 'உங்கள் மொத்தம்';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score ($min முதல் $max வரை சாத்தியம்)';
  }

  @override
  String get assessHowYourScore => 'உங்கள் மதிப்பெண்';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return 'சராசரி $score ($min முதல் $max வரை சாத்தியம்)';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent% (மொத்தம் $score, $max-இல்)';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return '$max-இல் $score பரிசோதனைக் கேள்விகள் பொருந்தின';
  }

  @override
  String get assessHowSource => 'மூலம்';

  @override
  String get assessHowSkipped => 'தவிர்க்கப்பட்டவை';

  @override
  String get assessHowCompleted => 'முடிந்த தேதி';

  @override
  String get assessHowWorkedOutNote =>
      'ஒரு மொத்த மதிப்பெண் மட்டுமே நோயறியவோ சிகிச்சையைத் தீர்மானிக்கவோ ஒருபோதும் பயன்படுத்தப்படாது. முறையான உரையாடலுடன், தகுதியான நிபுணர் மட்டுமே அதைச் செய்ய முடியும்.';

  @override
  String get assessShareTitle => 'பகிர் அல்லது பதிவிறக்கு';

  @override
  String assessShareWith(String name) {
    return '$name உடன் பகிர்';
  }

  @override
  String get assessYourProfessional => 'உங்கள் நிபுணர்';

  @override
  String get assessShareBeforeConsultation => 'உங்கள் அடுத்த ஆலோசனைக்கு முன்';

  @override
  String assessShareAgreeSemantic(String name) {
    return 'இந்த முடிவையும், அதன் தேதியையும் பதிப்பையும் $name உடன் பகிர நான் ஒப்புக்கொள்கிறேன்';
  }

  @override
  String assessShareAgree(String name) {
    return 'இந்த முடிவையும், அதன் தேதியையும் பதிப்பையும் $name உடன் பகிர நான் ஒப்புக்கொள்கிறேன். எப்போது வேண்டுமானாலும் பகிர்வதை நிறுத்தலாம்.';
  }

  @override
  String get assessShareResult => 'முடிவைப் பகிர்';

  @override
  String assessShareAlready(String name) {
    return 'இந்த முடிவு $name உடன் பகிரப்பட்டுள்ளது.';
  }

  @override
  String get assessDownloadSummary => 'சுருக்கத்தைப் பதிவிறக்கு (PDF)';

  @override
  String get assessSummarySaved =>
      'சுருக்கம் உங்கள் பதிவிறக்கங்களில் சேமிக்கப்பட்டது';

  @override
  String get assessShareNote =>
      'உங்கள் மூலப் பதில்கள் ஒருபோதும் பகிரப்படாது. சுருக்கத்தில் சோதனை, தேதி, பதிப்பு, வரம்பு ஆகியவை பரிசோதனைக் குறிப்புடன் இருக்கும்.';

  @override
  String get assessWhyTitle => 'நாங்கள் இதை ஏன் கேட்கிறோம்';

  @override
  String assessWhyTopic(String topic) {
    return 'இந்தக் கேள்வி $topic பற்றியது.';
  }

  @override
  String get assessWhyPrivacy =>
      'நீங்கள் பகிரத் தேர்ந்தெடுக்காவிட்டால் உங்கள் பதில்கள் உங்களுக்கு மட்டுமே தனிப்பட்டவை. எந்த நேரத்திலும் இடைநிறுத்தலாம்.';

  @override
  String get assessGotIt => 'புரிந்தது';

  @override
  String get assessLockedTitle => 'இது இன்னும் உங்களுக்குக் கிடைக்கவில்லை';

  @override
  String get assessLockedBody =>
      'ஒரு நிபுணருடன் முதல் உரையாடலுக்குப் பிறகே விரிவான பரிசோதனைகள் திறக்கும், அப்போதுதான் யாராவது முடிவை உங்களுடன் சேர்ந்து பார்க்க முடியும்.';

  @override
  String get assessBackToAssessments => 'மதிப்பீடுகளுக்குத் திரும்பு';

  @override
  String get assessNotFoundTitle => 'இந்தச் சோதனையைக் கண்டுபிடிக்க முடியவில்லை';

  @override
  String get assessNotFoundBody =>
      'இதன் பெயர் மாற்றப்பட்டிருக்கலாம் அல்லது நீக்கப்பட்டிருக்கலாம். நீங்கள் சேமித்த பதில்களும் முடிவுகளும் பாதுகாப்பாக உள்ளன.';

  @override
  String get assessFirstResult => 'இந்தச் சோதனைக்கான உங்கள் முதல் முடிவு.';

  @override
  String assessLastTime(String date, String band) {
    return 'கடந்த முறை, $date: $band.';
  }

  @override
  String get assessHistoryLink => 'வரலாறு';

  @override
  String get assessConsentScreening =>
      'இது ஒரு பரிசோதனை, நோயறிதல் அல்ல என்பதை நான் புரிந்துகொள்கிறேன்';

  @override
  String get assessConsentRequired => 'தொடர இது தேவை';

  @override
  String get assessConsentProcess =>
      'என் முடிவைக் காட்ட என் பதில்களைச் செயலாக்கு';

  @override
  String assessConsentShare(String name) {
    return 'இந்த முடிவை $name உடன் பகிர்';
  }

  @override
  String get assessConsentShareDetail =>
      'விருப்பத்துக்குரியது · உங்கள் அடுத்த ஆலோசனைக்கு முன்';

  @override
  String get assessScreeningEyebrow => 'பரிசோதனை';

  @override
  String assessAboutMinutes(int minutes) {
    return 'சுமார் $minutes நிமி';
  }

  @override
  String get assessSkipAnyQuestion => 'எந்தக் கேள்வியையும் தவிர்க்கலாம்';

  @override
  String get assessBoundaryNote =>
      'பரிசோதனை முடிவு நோயறிதல் அல்ல. தகுதியான நிபுணர் மட்டுமே நோயறியவோ சிகிச்சையைப் பரிந்துரைக்கவோ முடியும்.';

  @override
  String get assessExpectPrivate =>
      'உங்களுக்கு மட்டுமே. நீங்கள் ஒரு முடிவைப் பகிரத் தேர்ந்தெடுக்காவிட்டால், உங்கள் பதில்களை யாரும் பார்க்க மாட்டார்கள்.';

  @override
  String get assessExpectPause =>
      'எந்த நேரத்திலும் இடைநிறுத்தலாம். பதில்கள் 7 நாட்களுக்கு, எந்தச் சாதனத்திலும் சேமிக்கப்படும்.';

  @override
  String get assessExpectOnScreen =>
      'உங்கள் முடிவு திரையில் தோன்றும், அறிவிப்பில் ஒருபோதும் வராது.';

  @override
  String get assessBeforeYouStart => 'தொடங்கும் முன்';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title. $detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return 'கேள்விகள் $code-இலிருந்து எடுக்கப்பட்டவை, உரிமத்தின் கீழ் பயன்படுத்தப்பட்டு, எங்கள் மருத்துவக் குழுவால் மதிப்பாய்வு செய்யப்பட்டவை.';
  }

  @override
  String get assessSourceOwn =>
      'கேள்விகள் Mettafy மருத்துவக் குழுவால் எளிய மொழியில் எழுதப்பட்டவை.';

  @override
  String get assessStartCheck => 'சோதனையைத் தொடங்கு';

  @override
  String get assessTickToContinue =>
      'தொடர முதல் இரண்டு பெட்டிகளையும் தேர்வுசெய்யுங்கள்.';

  @override
  String get assessHistoryNote =>
      'முடிவுகள் அதே சோதனையின் உங்கள் முந்தைய முடிவுகளுடன் மட்டுமே ஒப்பிடப்படுகின்றன. இவற்றில் எதையும் நீக்கலாம்.';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · பதிப்பு $version';
  }

  @override
  String get assessDeleteTitle => 'இந்த முடிவை நீக்கவா?';

  @override
  String assessDeleteBody(String check, String date) {
    return '$date அன்றைய உங்கள் $check உங்கள் வரலாற்றிலிருந்தும், நீங்கள் பகிர்ந்த எல்லாவற்றிலிருந்தும் நீக்கப்படும். இதைத் திரும்பப் பெற முடியாது.';
  }

  @override
  String get assessKeepIt => 'வைத்துக்கொள்';

  @override
  String get assessDelete => 'நீக்கு';

  @override
  String get assessResultDeleted => 'முடிவு நீக்கப்பட்டது';

  @override
  String get assessFilterAll => 'அனைத்தும்';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge. நீக்க நீண்ட நேரம் அழுத்துங்கள்.';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return '$date அன்றைய $check-ஐ நீக்கு';
  }

  @override
  String get assessNoResultsTitle => 'இன்னும் முடிவுகள் இல்லை';

  @override
  String get assessNoResultsBody =>
      'உங்கள் முதல் சோதனைக்குப் பிறகு, முடிவுகள் இங்கே தோன்றும், காலப்போக்கில் எப்படி மாறுகிறது என்று பார்க்கலாம்.';

  @override
  String get assessTakeWellbeingCheck => 'நலவாழ்வுச் சோதனையைச் செய்யுங்கள்';

  @override
  String assessNoResultYetBody(String check) {
    return 'உங்கள் முதல் $check-க்குப் பிறகு, உங்கள் முடிவு இங்கே தோன்றும், காலப்போக்கில் எப்படி மாறுகிறது என்று பார்க்கலாம்.';
  }

  @override
  String assessTakeCheck(String check) {
    return '$check செய்யுங்கள்';
  }

  @override
  String get assessNewerInProgress => 'புதிய சோதனை ஒன்று நடப்பில் உள்ளது';

  @override
  String assessQuestionOf(int number, int total) {
    return 'கேள்வி $number / $total';
  }

  @override
  String get assessPause => 'இடைநிறுத்து';

  @override
  String assessQuestionAbout(String topic) {
    return 'பற்றியது: $topic';
  }

  @override
  String get assessAnswerGroup => 'பதில்';

  @override
  String get assessSkipQuestion => 'இந்தக் கேள்வியைத் தவிர்';

  @override
  String get assessWhyAsked => 'இது ஏன் என்னிடம் கேட்கப்படுகிறது?';

  @override
  String get assessPreviousQuestion => 'முந்தைய கேள்வி';

  @override
  String get assessPauseTitle => 'இங்கே இடைநிறுத்தவா?';

  @override
  String get assessPauseNothingSaved =>
      'இன்னும் எதுவும் சேமிக்கப்படவில்லை. நீங்கள் விரும்பும்போது தொடங்கலாம்.';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'உங்கள் $count பதில்கள் 7 நாட்களுக்குச் சேமிக்கப்பட்டுள்ளன. எந்தச் சாதனத்திலும் கேள்வி $question-இலிருந்து தொடரலாம்.',
      one:
          'உங்கள் ஒரு பதில் 7 நாட்களுக்குச் சேமிக்கப்பட்டுள்ளது. எந்தச் சாதனத்திலும் கேள்வி $question-இலிருந்து தொடரலாம்.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => 'தொடருங்கள்';

  @override
  String get assessLeave => 'வெளியேறு';

  @override
  String get assessSaveAndExit => 'சேமித்து வெளியேறு';

  @override
  String get assessDiscardAnswers => 'என் பதில்களை நீக்கு';

  @override
  String get assessExpiredTitle => 'தனியுரிமைக்காக வெளியேற்றப்பட்டீர்கள்';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'நீங்கள் சிறிது நேரம் விலகியிருந்தீர்கள். உங்கள் $count பதில்கள் சேமிக்கப்பட்டுள்ளன, நீங்கள் நேராகக் கேள்வி $question-க்கே திரும்புவீர்கள்.',
      one:
          'நீங்கள் சிறிது நேரம் விலகியிருந்தீர்கள். உங்கள் ஒரு பதில் சேமிக்கப்பட்டுள்ளது, நீங்கள் நேராகக் கேள்வி $question-க்கே திரும்புவீர்கள்.',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => 'மீண்டும் உள்நுழை';

  @override
  String get assessNotNow => 'இப்போது வேண்டாம்';

  @override
  String get assessSafetyTitle => 'எங்களிடம் சொன்னதற்கு நன்றி';

  @override
  String get assessSafetyBody =>
      'இங்கே இல்லாமல் போவது பற்றியோ, உங்களையே காயப்படுத்திக்கொள்வது பற்றியோ உங்களுக்கு எண்ணங்கள் இருந்ததாக உங்கள் பதில்களில் ஒன்று சொல்கிறது. அது சுமக்க மிகவும் கனமானது, அதை நீங்கள் தனியாகச் சுமக்க வேண்டியதில்லை. யாரிடமாவது பேசுவது இப்போதே உதவலாம்.';

  @override
  String get assessSafetyTalkNow => 'இப்போதே யாரிடமாவது பேசுங்கள்';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return 'இலவசம், ரகசியமானது · $crisisLine';
  }

  @override
  String get assessSafetyBookPro => 'நிபுணரை முன்பதிவு செய்யுங்கள்';

  @override
  String get assessSafetyDanger =>
      'நீங்கள் உடனடி ஆபத்தில் இருந்தால், உள்ளூர் அவசர சேவைகளைத் (112) தொடர்புகொள்ளுங்கள்.';

  @override
  String get assessSafetyPrivacy =>
      'உங்கள் முடிவு சரியான அடுத்த படியைப் பரிந்துரைக்க, உங்கள் பதில் இந்தச் சோதனையுடனேயே இருக்கும். நீங்கள் தேர்ந்தெடுக்காவிட்டால் அது பகிரப்படாது.';

  @override
  String get assessSafetyGetSupport => 'இப்போதே உதவி பெறுங்கள்';

  @override
  String get assessSafetyContinue => 'சோதனையைத் தொடர்';

  @override
  String get assessProcessingLabel => 'உங்கள் முடிவைக் கணக்கிடுகிறோம்';

  @override
  String get assessProcessingOfflineTitle =>
      'உங்கள் பதில்கள் சேமிக்கப்பட்டுள்ளன';

  @override
  String get assessProcessingTitle => 'உங்கள் பதில்களைப் பார்க்கிறோம்';

  @override
  String get assessProcessingOfflineBody =>
      'நீங்கள் ஆஃப்லைனில் இருக்கிறீர்கள். நீங்கள் மீண்டும் ஆன்லைனுக்கு வந்தவுடன் உங்கள் முடிவைக் கணக்கிடுவோம். அது இங்கே தோன்றும், அறிவிப்பில் ஒருபோதும் வராது.';

  @override
  String get assessProcessingBody =>
      'சில விநாடிகள். உங்கள் முடிவு இங்கே தோன்றும், அறிவிப்பில் ஒருபோதும் வராது.';

  @override
  String get assessTryAgain => 'மீண்டும் முயலுங்கள்';

  @override
  String get assessShowResult => 'முடிவைக் காட்டு';

  @override
  String get assessPreviewTitle => 'மதிப்பீட்டு நிலைகளை முன்னோட்டமிடு';

  @override
  String get assessPreviewTypical => 'முடிவு · வழக்கமான வரம்பு';

  @override
  String get assessPreviewMild => 'முடிவு · சற்று அதிகம்';

  @override
  String get assessPreviewElevated => 'முடிவு · அதிகம்';

  @override
  String get assessPreviewIncomplete => 'முடிவு · முழுமையடையவில்லை';

  @override
  String get assessPreviewReview => 'முடிவு · நிபுணர் ஆய்வு';

  @override
  String get assessPreviewSafety => 'கேள்வி · பாதுகாப்புப் பதில்';

  @override
  String get assessPreviewSafetyDetail => 'ஆதரவான இடைத்திரை';

  @override
  String get assessPreviewExpired => 'கேள்வி · அமர்வு காலாவதியானது';

  @override
  String get assessPreviewProcessing => 'செயலாக்குகிறது';

  @override
  String get assessPreviewLocked => 'விரிவான பரிசோதனை · பூட்டப்பட்டது';

  @override
  String get assessPreviewLockedDetail => 'அனுமதி மறுக்கப்பட்டது';

  @override
  String get assessCentreIntro =>
      'இன்று நீங்கள் எங்கே இருக்கிறீர்கள் என்று காட்டும் சிறிய பரிசோதனைகள். அவை ஒருபோதும் நோயறிதல் அல்ல.';

  @override
  String get assessByArea => 'பகுதி வாரியாக';

  @override
  String get assessTitle => 'மதிப்பீடு';

  @override
  String get assessHistoryTitle => 'மதிப்பீட்டு வரலாறு';

  @override
  String assessSavedToast(int question) {
    return 'சேமிக்கப்பட்டது. எப்போது வேண்டுமானாலும் கேள்வி $question-இலிருந்து தொடரலாம்.';
  }

  @override
  String get assessLeaveTitle => 'சேமிக்காமல் வெளியேறவா?';

  @override
  String get assessLeaveBody =>
      'இந்தச் சோதனைக்கான உங்கள் பதில்கள் அழிக்கப்படும். இதைத் திரும்பப் பெற முடியாது.';

  @override
  String get assessDiscardAndLeave => 'நீக்கி வெளியேறு';

  @override
  String assessSignedInToast(int question) {
    return 'உள்நுழைந்துவிட்டீர்கள். நீங்கள் மீண்டும் கேள்வி $question-இல் இருக்கிறீர்கள்.';
  }

  @override
  String get assessSeeMyResult => 'என் முடிவைப் பார்';

  @override
  String get assessNext => 'அடுத்து';

  @override
  String get assessByAreaHeader => 'பகுதி வாரியாக';

  @override
  String get assessAssessments => 'மதிப்பீடுகள்';

  @override
  String get assessLatestResults => 'சமீபத்திய முடிவுகள்';

  @override
  String get assessSeeAll => 'அனைத்தையும் பார்';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge';
  }

  @override
  String get assessBoundaryTitle => 'பரிசோதனை, நோயறிதல் அல்ல';

  @override
  String get assessBoundaryScoring =>
      'முடிவுகள் நிலையான, சோதிக்கப்பட்ட மதிப்பெண் விதிகளால் கணக்கிடப்படுகின்றன, ஒருபோதும் AI-ஆல் அல்ல, உங்கள் முந்தைய முடிவுகளுடன் மட்டுமே ஒப்பிடப்படுகின்றன.';

  @override
  String get assessFocusedScreenings => 'விரிவான பரிசோதனைகள்';

  @override
  String get assessAfterFirstConversation => 'முதல் உரையாடலுக்குப் பிறகு';

  @override
  String get assessTakeItAgain => 'மீண்டும் செய்யுங்கள்';

  @override
  String get assessHistoryVersionsNote =>
      'இது ஒரு பரிசோதனை முடிவு, நோயறிதல் அல்ல. எந்த அங்கீகரிக்கப்பட்ட சொல்லமைப்பும் மதிப்பெண் முறையும் பயன்படுத்தப்பட்டன என்பதைப் பதிப்புகள் காட்டும்.';

  @override
  String get assessResultCrumb => 'முடிவு';

  @override
  String assessResultEyebrow(String date) {
    return 'பரிசோதனை முடிவு · $date';
  }

  @override
  String get assessResultFooter =>
      'Mettafy நலவாழ்வுக்கு உதவுகிறது. இது நோயறிதல் செய்யாது.';

  @override
  String get assessMeansTitle => 'இதன் பொருள்';

  @override
  String get assessMeans1 =>
      'இந்தச் சோதனையைச் செய்யும் பெரும்பாலானவர்களுடன் ஒப்பிடும்போது உங்கள் பதில்கள் எங்கே உள்ளன.';

  @override
  String assessMeans2(String when) {
    return '$when காலத்தில் விஷயங்கள் எப்படி இருந்தன.';
  }

  @override
  String get assessMeans3 =>
      'எது உதவக்கூடும் என்று தேர்ந்தெடுக்க ஒரு தொடக்கப் புள்ளி.';

  @override
  String get assessNotMeansTitle => 'இதன் பொருள் அல்லாதவை';

  @override
  String get assessNotMeans1 =>
      'இது நோயறிதல் அல்ல. தகுதியான நிபுணர் மட்டுமே நோயறிய முடியும்.';

  @override
  String get assessNotMeans2 =>
      'நீங்கள் ஏன் இப்படி உணர்கிறீர்கள் என்று இதனால் சொல்ல முடியாது.';

  @override
  String get assessNotMeans3 =>
      'இது நிரந்தரமானது அல்ல. முடிவுகள் அடிக்கடி மாறும், நீங்கள் மீண்டும் செய்யலாம்.';

  @override
  String get assessShareCardBody =>
      'அப்போது நீங்கள் தொடக்கத்திலிருந்து விளக்க வேண்டியதில்லை. உங்கள் ஒப்புதலுடன் மட்டுமே, எப்போது வேண்டுமானாலும் நிறுத்தலாம்.';

  @override
  String assessChangeBetter(String date) {
    return '$date அன்றை விட மேம்பட்டுள்ளது: இந்த மாற்றம் முக்கியமான அளவுக்கு பெரியது.';
  }

  @override
  String assessChangeWorse(String date) {
    return '$date அன்றை விட கடினமாக உள்ளது: இந்த மாற்றம் முக்கியமான அளவுக்கு பெரியது.';
  }

  @override
  String assessChangeSame(String date) {
    return '$date அன்று இருந்ததைப் போலவே. சிறிய ஏற்ற இறக்கங்கள் இயல்பானவை.';
  }

  @override
  String assessRecheckOn(String date) {
    return 'மீண்டும் சரிபார்க்க நல்ல நேரம்: $date.';
  }

  @override
  String get assessSuggestStart =>
      'எங்கிருந்து தொடங்குவது என்று பார்க்க இதுவே விரைவான வழி என்பதால் பரிந்துரைக்கப்பட்டது.';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return '$date அன்றைய உங்கள் நலவாழ்வு சோதனையில் $area தனித்துத் தெரிந்ததால் பரிந்துரைக்கப்பட்டது.';
  }

  @override
  String assessSuggestRecheck(String date) {
    return '$date அன்றைய சோதனைக்குப் பிறகு நிலைமை எப்படி மாறியுள்ளது என்று பார்க்கும் நேரம் வந்ததால் பரிந்துரைக்கப்பட்டது.';
  }

  @override
  String get assessInsDailyLifeTopic =>
      'இந்தப் பிரச்சினைகள் வேலை, வீட்டு வாழ்க்கை அல்லது மற்றவர்களுடன் ஒத்துப்போவதை எவ்வளவு கடினமாக்கின';

  @override
  String get assessHowDailyLife => 'அன்றாட வாழ்க்கையில் தாக்கம்';

  @override
  String get assessTrendTitle => 'காலப்போக்கில் உங்கள் முடிவுகள்';

  @override
  String get assessTrendHigherBetter => 'அதிகமாக இருந்தால் நல்லது.';

  @override
  String get assessTrendHigherHarder =>
      'அதிகம் என்றால் காலம் கடினமாக இருந்தது என்று பொருள்.';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return '$from முதல் $to வரை $count முடிவுகள். சமீபத்தியது: $value.';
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
  String get billPayOnWeb => 'இப்போதைக்கு இணையத்தில் பணம் செலுத்துங்கள்.';

  @override
  String get billCheckoutLoadFailed =>
      'Razorpay கட்டணப் பக்கம் ஏற்றப்படவில்லை. இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';

  @override
  String get billCrisisAlwaysFree => 'அவசர உதவி எப்போதும் இலவசம்.';

  @override
  String get billFewerThan20 => '20-க்கும் குறைவு';

  @override
  String get billDemoPaymentLabel =>
      'டெமோ கட்டணம் — பணம் எதுவும் எடுக்கப்படாது';

  @override
  String billDemoBody(String amount) {
    return 'கட்டணங்கள் டெமோ பயன்முறையில் உள்ளன, எனவே எதுவும் வசூலிக்கப்படாது. $amount செலுத்தும் இந்தக் கட்டணம் எப்படி முடிய வேண்டும் என்பதைத் தேர்ந்தெடுங்கள்.';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return 'கட்டணங்கள் டெமோ பயன்முறையில் உள்ளன, எனவே எதுவும் வசூலிக்கப்படாது. $description-க்கான $amount கட்டணம் எப்படி முடிய வேண்டும் என்பதைத் தேர்ந்தெடுங்கள்.';
  }

  @override
  String get billDemoSucceeds => 'கட்டணம் வெற்றி';

  @override
  String get billDemoPending => 'கட்டணம் இன்னும் உறுதிசெய்யப்படுகிறது';

  @override
  String get billDemoFails => 'கட்டணம் தோல்வி';

  @override
  String get billWelcomePro => 'Mettafy Pro-க்கு வரவேற்கிறோம். நன்றி.';

  @override
  String get billPendingTitle => 'கட்டணம் உறுதிசெய்யப்படுகிறது';

  @override
  String get billPendingBody =>
      'இதற்கு ஒரு நிமிடம் வரை ஆகலாம். கட்டணம் உறுதியானதும் உங்கள் திட்டம் தொடங்கும். உங்கள் கணக்கிலிருந்து பணம் போய், ஒரு மணி நேரத்தில் எதுவும் மாறவில்லை என்றால், அது தானாகவே திருப்பித் தரப்படும்.';

  @override
  String get billLater => 'பிறகு';

  @override
  String get billCheckAgain => 'மீண்டும் சரிபார்';

  @override
  String get billPaymentFailed =>
      'கட்டணம் செல்லவில்லை. உங்களிடம் பணம் வசூலிக்கப்படவில்லை.';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle =>
      'நீண்டகால நுண்ணறிவுகள் Mettafy Pro-வுடன் கிடைக்கும்';

  @override
  String get billUpgradeBody =>
      '3 மாதப் பார்வையும் காலாண்டு அறிக்கையும் Mettafy Pro-வுடன் கிடைக்கும். வாரம், மாதப் பார்வைகள் இலவசமாகவே இருக்கும்.';

  @override
  String get billUpgradeBack => 'கடந்த மாதத்தைக் காட்டு';

  @override
  String get billSeeMettafyPro => 'Mettafy Pro-வைப் பாருங்கள்';

  @override
  String billSaveWithPro(String amount) {
    return 'Pro மூலம் $amount சேமியுங்கள்';
  }

  @override
  String billPlanCardPro(int pct) {
    return 'ஒவ்வொரு ஆலோசனைக்கும் $pct% தள்ளுபடி';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return 'ஒவ்வொரு ஆலோசனைக்கும் $pct% தள்ளுபடி · $date வரை செலுத்தப்பட்டது';
  }

  @override
  String get billGetMettafyPro => 'Mettafy Pro பெறுங்கள்';

  @override
  String billPlanCardFree(int pct) {
    return 'ஆலோசனைகளுக்கு $pct% தள்ளுபடி, 3 மாத நுண்ணறிவுகள்';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return 'ஆலோசனைகளுக்கு $pct% தள்ளுபடி, 3 மாத நுண்ணறிவுகள் · மாதம் $price முதல்';
  }

  @override
  String billConsultNote(int pct) {
    return 'Pro உறுப்பினர்கள் ஒவ்வொரு ஆலோசனையிலும் $pct% சேமிக்கிறார்கள்.';
  }

  @override
  String get billSeePro => 'Pro-வைப் பாருங்கள்';

  @override
  String billSavingsNote(String amount) {
    return 'Pro இருந்திருந்தால், இந்த ஆண்டு உங்கள் ஆலோசனைகளில் $amount சேமித்திருப்பீர்கள்.';
  }

  @override
  String get billOfferOptedOut =>
      'இனி சலுகைகளைக் காட்ட மாட்டோம். Pro எப்போதும் அமைப்புகள் → சந்தா பகுதியில் இருக்கும்.';

  @override
  String billOfferTitle(int pct) {
    return 'ஒவ்வொரு ஆலோசனையிலும் $pct% சேமியுங்கள்';
  }

  @override
  String billOfferBody(int pct) {
    return 'Mettafy Pro ஒவ்வொரு முன்பதிவிலும் $pct% குறைத்து, 3 மாத நுண்ணறிவுகளைத் திறக்கும். உங்கள் நிபுணருக்கு அவரது முழுக் கட்டணமும் கிடைக்கும்.';
  }

  @override
  String get billMonthly => 'மாதாந்திரம்';

  @override
  String get billAnnual => 'ஆண்டுதோறும்';

  @override
  String billPriceMonth(String price) {
    return 'மாதம் $price';
  }

  @override
  String billPriceYear(String price) {
    return 'ஆண்டுக்கு $price';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return 'ஆண்டுக்கு $price · மாதம் $monthly';
  }

  @override
  String billSavePercent(int pct) {
    return '$pct% சேமிப்பு';
  }

  @override
  String get billGetPro => 'Pro பெறுங்கள்';

  @override
  String get billNotNow => 'இப்போது வேண்டாம்';

  @override
  String get billDontShowOffers => 'சலுகைகளைக் காட்ட வேண்டாம்';

  @override
  String get billCrisisFreeAnyPlan =>
      'எந்தத் திட்டத்திலும் அவசர உதவி எப்போதும் இலவசம்.';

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
  String get capQuestionToday => 'இன்று உங்களுக்கு எப்படி இருந்தது?';

  @override
  String get capQuestionLookingForward =>
      'நீங்கள் ஆவலுடன் எதிர்பார்க்கும் ஒரு விஷயம் என்ன?';

  @override
  String get capVoiceCheckInTitle => 'குரல் செக்-இன்';

  @override
  String get capVideoConfirmTitle => 'வீடியோவும் பதிவு செய்யவா?';

  @override
  String get capVideoConfirmBody =>
      'வீடியோ இந்த அமர்வுக்கு மட்டுமே பயன்படுத்தப்படும், உணர்ச்சிகளுக்காக ஒருபோதும் பகுப்பாய்வு செய்யப்படாது. பதிவுகளை வைத்துக்கொள்ள நீங்கள் தேர்ந்தெடுக்காவிட்டால், செயலாக்கப்பட்டதும் அது நீக்கப்படும். எந்த நேரத்திலும் கேமராவை அணைக்கலாம்.';

  @override
  String get capVideoConfirmTurnOn => 'வீடியோவை இயக்கு';

  @override
  String get capNotNow => 'இப்போது வேண்டாம்';

  @override
  String get capMicrophone => 'மைக்ரோஃபோன்';

  @override
  String get capMicrophoneHint => 'சில வார்த்தைகள் பேசுங்கள்';

  @override
  String get capMicGood => 'உங்கள் குரல் கேட்கிறது';

  @override
  String get capMicCheck => 'மிகவும் மெதுவாக உள்ளது';

  @override
  String get capCamera => 'கேமரா';

  @override
  String get capCameraHint => 'இந்த செக்-இன்னுக்கு விருப்பத்துக்குரியது';

  @override
  String get capCameraGood => 'வேலை செய்கிறது';

  @override
  String get capCameraCheck => 'கண்டறியப்படவில்லை';

  @override
  String get capQualityChecks => 'தரச் சோதனைகள்';

  @override
  String get capCheckAgain => 'மீண்டும் சோதி';

  @override
  String get capQualityNote =>
      'அமைதியான அறையும் சீரான வெளிச்சமும் உதவும். இந்தச் சோதனையின்போது எதுவும் பதிவு செய்யப்படாது, இவற்றில் எதுவும் நீங்கள் தொடர்வதைத் தடுக்காது.';

  @override
  String get capStartWithVoice => 'குரலுடன் தொடங்கு';

  @override
  String get capUseVideo => 'வீடியோவையும் பயன்படுத்து';

  @override
  String get capStepDeviceCheck => 'சாதனச் சோதனை';

  @override
  String get capDeviceCheckTitle =>
      'உங்கள் மைக்ரோஃபோனையும் கேமராவையும் சோதிப்போம்';

  @override
  String get capDiscardTitle => 'நிறுத்தி நீக்கவா?';

  @override
  String get capDiscardBody =>
      'இந்த செக்-இன்னிலிருந்து எதுவும் வைக்கப்படாது. நீங்கள் விரும்பும்போது மீண்டும் முயலலாம், அல்லது கேள்வித்தாளைப் பயன்படுத்தலாம்.';

  @override
  String get capDiscardConfirm => 'நிறுத்தி நீக்கு';

  @override
  String get capKeepRecording => 'பதிவைத் தொடர்';

  @override
  String get capRecordingDiscarded => 'பதிவு நீக்கப்பட்டது';

  @override
  String get capNoiseHint =>
      'சற்றுச் சத்தமாக உள்ளது. தொடருங்கள், அல்லது அமைதியான இடத்துக்குச் செல்லுங்கள்.';

  @override
  String get capFramingHint =>
      'உங்கள் முகம் வெளிக்கோட்டுக்குள் வர, சற்று நடுவுக்கு நகருங்கள்.';

  @override
  String get capCameraOff => 'கேமராவை அணைத்து குரலுடன் தொடர்';

  @override
  String get capStartAgain => 'மீண்டும் தொடங்கு';

  @override
  String get capFinishRecording => 'பதிவை முடி';

  @override
  String get capFinishQuestion => 'இந்தக் கேள்வியை முடி';

  @override
  String get capResumeRecording => 'பதிவைத் தொடர்';

  @override
  String get capPauseRecording => 'பதிவை இடைநிறுத்து';

  @override
  String capQuestionOf(int index, int total) {
    return 'கேள்வி $index / $total';
  }

  @override
  String get capRecordingTime => 'பதிவு நேரம்';

  @override
  String get capCameraPreviewCaption =>
      'கேமரா முன்னோட்டம். உங்கள் முகத்தை வெளிக்கோட்டுக்குள் வையுங்கள்';

  @override
  String get capTalkHint =>
      'சுமார் ஒரு நிமிடம் பேசுங்கள். சரியான பதில் என்று எதுவும் இல்லை.';

  @override
  String get capProcessing => 'செயலாக்குகிறது';

  @override
  String get capListeningBack => 'மீண்டும் கேட்கிறோம்';

  @override
  String get capProcessingKeep =>
      'சுமார் 20 விநாடிகள். பதிவை வைத்துக்கொள்ள நீங்கள் தேர்ந்தெடுத்தீர்கள், எனவே அது 7 நாட்கள் இருக்கும்.';

  @override
  String get capProcessingDelete =>
      'சுமார் 20 விநாடிகள். இது முடிந்தவுடனே உங்கள் பதிவு நீக்கப்படும்.';

  @override
  String get capSaveFailed => 'இந்த செக்-இன்னைச் சேமிக்க முடியவில்லை';

  @override
  String get capSimulatedNote =>
      'இந்தப் பதிப்பில் பதிவு செய்வது ஒரு மாதிரி மட்டுமே: இன்னும் எந்த ஒலியோ வீடியோவோ உங்கள் சாதனத்தை விட்டு வெளியே செல்லாது.';

  @override
  String get capBackToAssessments => 'மதிப்பீடுகளுக்குத் திரும்பு';

  @override
  String get capBadgeOptional => 'விருப்பத்துக்குரியது';

  @override
  String get capBadgeExperimental => 'சோதனை நிலை';

  @override
  String get capExplainLooksAtLead => 'இது கவனிப்பவை.';

  @override
  String get capExplainLooksAtBody =>
      'உங்கள் குரலின் வேகம், இடைநிறுத்தங்கள், ஆற்றல் — உங்கள் முந்தைய பதிவுகளுடன் மட்டுமே ஒப்பிடப்படும்.';

  @override
  String get capExplainNeverLead => 'இது ஒருபோதும் செய்யாதவை.';

  @override
  String get capExplainNeverBody =>
      'இது உங்கள் முகத்திலிருந்து உணர்ச்சிகளைப் படிக்காது, எதற்கும் நிகழ்தகவையோ நோயறிதலையோ ஒருபோதும் தராது.';

  @override
  String get capExplainRecordingLead => 'பதிவுக்கு என்ன ஆகும்.';

  @override
  String get capExplainRecordingBody =>
      'நீங்கள் வைத்துக்கொள்ளத் தேர்ந்தெடுக்காவிட்டால், செயலாக்கப்பட்டவுடன் அது நீக்கப்படும்.';

  @override
  String get capConsentVoice => 'இந்த செக்-இன்னுக்கு என் குரலைப் பதிவு செய்';

  @override
  String get capConsentVoiceHint => 'தொடர இது தேவை';

  @override
  String get capConsentVideo => 'வீடியோவும் பதிவு செய்';

  @override
  String get capConsentVideoHint =>
      'விருப்பத்துக்குரியது. அமர்வுக்கு மட்டுமே பயன்படும், உணர்ச்சிகளுக்காக ஒருபோதும் பகுப்பாய்வு செய்யப்படாது.';

  @override
  String get capConsentKeep => 'பிறகும் பதிவை வைத்துக்கொள்';

  @override
  String get capConsentKeepOn =>
      'இயக்கத்தில்: 7 நாட்கள் வைக்கப்பட்டு, பின் நீக்கப்படும். அதற்கு முன்பே எப்போது வேண்டுமானாலும் நீக்கலாம்.';

  @override
  String get capConsentKeepOff => 'அணைப்பில்: செயலாக்கப்பட்டவுடன் நீக்கப்படும்';

  @override
  String capConsentShare(String name) {
    return 'சுருக்கத்தை $name உடன் பகிர்';
  }

  @override
  String get capConsentShareGeneric => 'சுருக்கத்தை உங்கள் நிபுணருடன் பகிர்';

  @override
  String get capConsentShareOn =>
      'இயக்கத்தில்: அவர் சுருக்கத்தை மட்டுமே பார்ப்பார், பதிவை ஒருபோதும் பார்க்க மாட்டார்';

  @override
  String get capConsentShareOff =>
      'அணைப்பில்: நீங்கள் மட்டுமே பார்க்க முடியும்';

  @override
  String capNotSaved(String error) {
    return 'சேமிக்கப்படவில்லை: $error';
  }

  @override
  String get capPrivacyNote =>
      'பதிவுகள் மறையாக்கம் செய்யப்படுகின்றன, விளம்பரத்துக்கு ஒருபோதும் பயன்படுத்தப்படாது, நீங்கள் இயக்காவிட்டால் எந்த நிபுணருடனும் பகிரப்படாது.';

  @override
  String capStepTitle(int step, int total, String label) {
    return 'படி $step / $total · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return 'படி $step / $total';
  }

  @override
  String get capChecking => 'சோதிக்கிறது…';

  @override
  String get capCameraPreview => 'கேமரா முன்னோட்டம்';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title: $status';
  }

  @override
  String get capLight => 'வெளிச்சம்';

  @override
  String get capLightGood => 'உங்கள் முகத்தில் சீரான வெளிச்சம்';

  @override
  String get capLightFix =>
      'சற்று மங்கலாக உள்ளது. முடிந்தால் ஜன்னல் அல்லது விளக்கை நோக்கி அமருங்கள்.';

  @override
  String get capNoise => 'பின்னணிச் சத்தம்';

  @override
  String get capNoiseGood => 'போதுமான அமைதி';

  @override
  String get capNoiseFix =>
      'சிறிது சத்தம். அமைதியான இடம் உதவும், ஆனால் நீங்கள் தொடரலாம்.';

  @override
  String get capFraming => 'சட்டகம்';

  @override
  String get capFramingGood => 'முகம் வெளிக்கோட்டுக்குள் உள்ளது';

  @override
  String get capFramingFix => 'சற்று நடுவுக்கு நகருங்கள்.';

  @override
  String capRecordingClock(String time) {
    return 'பதிவாகிறது · $time';
  }

  @override
  String capPausedClock(String time) {
    return 'இடைநிறுத்தம் · $time';
  }

  @override
  String get capDismiss => 'மூடு';

  @override
  String get capLoadFailed => 'இந்த செக்-இன்னை ஏற்ற முடியவில்லை';

  @override
  String get capCheckConnection => 'இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';

  @override
  String get capEmptyTitle => 'இன்னும் செக்-இன்கள் இல்லை';

  @override
  String get capEmptyBody =>
      'குரல் செக்-இன்கள் விருப்பத்துக்குரியவை. ஒன்றைச் செய்தால், அதன் சுருக்கம் இங்கே தோன்றும்.';

  @override
  String get capEmptyAction => 'செக்-இன் தொடங்கு';

  @override
  String get capNoticedEyebrow => 'நாங்கள் கவனித்தவை';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label: $value. $explain';
  }

  @override
  String get capMeaningEyebrow => 'இதன் பொருள் என்னவாக இருக்கலாம்';

  @override
  String get capCertaintyEyebrow => 'இது எவ்வளவு உறுதியானது';

  @override
  String get capLimitsTitle => 'இந்த செக்-இன்னின் வரம்புகள்';

  @override
  String get capLimitExperimental =>
      'சோதனை நிலையில் உள்ளது, மருத்துவக் கருவியாகச் சரிபார்க்கப்படவில்லை.';

  @override
  String get capLimitAffectedBy =>
      'பின்னணிச் சத்தம், சளி, நீங்கள் பேசும் மொழி ஆகியவற்றால் பாதிக்கப்படும்.';

  @override
  String get capLimitNoScore =>
      'மதிப்பெண்ணாகவோ நிகழ்தகவாகவோ ஒருபோதும் காட்டப்படாது, ஒரு முடிவைப் பரிந்துரைக்கத் தனியாக ஒருபோதும் பயன்படுத்தப்படாது.';

  @override
  String get capNotADiagnosis =>
      'இது நோயறிதல் அல்ல. தகுதியான நிபுணர் மட்டுமே நோயறியவோ சிகிச்சையைப் பரிந்துரைக்கவோ முடியும்.';

  @override
  String get capTalkSemantics => 'உங்கள் AI துணையுடன் பேசித் தெளிவடையுங்கள்';

  @override
  String get capAiCompanion => 'AI துணை';

  @override
  String get capTalkTitle => 'பேசித் தெளிவடையுங்கள்';

  @override
  String get capTalkSubtitle => 'உங்கள் AI துணையுடன்';

  @override
  String capRetentionNote(String note) {
    return '$note நீங்கள் நீக்கும் வரை இந்தச் சுருக்கம் இருக்கும்.';
  }

  @override
  String get capKeptTitle => 'பதிவு 7 நாட்கள் வைக்கப்படும்';

  @override
  String get capKeptBodyAfter7Days =>
      'இதை வைத்துக்கொள்ள நீங்கள் தேர்ந்தெடுத்தீர்கள். 7 நாட்களுக்குப் பிறகு இது தானாக நீக்கப்படும்.';

  @override
  String capKeptBodyOn(String date) {
    return 'இதை வைத்துக்கொள்ள நீங்கள் தேர்ந்தெடுத்தீர்கள். $date அன்று இது தானாக நீக்கப்படும்.';
  }

  @override
  String get capDeleteNow => 'இப்போதே நீக்கு';

  @override
  String get capDeleteRecordingTitle => 'பதிவை நீக்கவா?';

  @override
  String get capDeleteRecordingBody =>
      'சுருக்கம் இருக்கும். ஆடியோவும் வீடியோவும் உடனே நீக்கப்படும்.';

  @override
  String get capDeleteRecordingConfirm => 'பதிவை நீக்கு';

  @override
  String get capRecordingDeleted => 'பதிவு நீக்கப்பட்டது';

  @override
  String get capStopSharing => 'பகிர்வதை நிறுத்து';

  @override
  String get capShareWithPro => 'நிபுணருடன் பகிர்';

  @override
  String get capSharingStopped => 'பகிர்வு நிறுத்தப்பட்டது';

  @override
  String get capSummaryShared =>
      'சுருக்கம் உங்கள் நிபுணருடன் பகிரப்பட்டது. பதிவு ஒருபோதும் பகிரப்படாது.';

  @override
  String get capDeleteCheckIn => 'இந்த செக்-இன்னை நீக்கு';

  @override
  String get capDelete => 'நீக்கு';

  @override
  String get capDeleteCheckInTitle => 'இந்த செக்-இன்னை நீக்கவா?';

  @override
  String get capDeleteCheckInBody =>
      'சுருக்கம் உங்கள் கணக்கிலிருந்து உடனேயும், எங்கள் காப்புப் பிரதிகளிலிருந்து 30 நாட்களுக்குள்ளும் நீக்கப்படும். இதைத் திரும்பப் பெற முடியாது.';

  @override
  String get capDeletePermanently => 'நிரந்தரமாக நீக்கு';

  @override
  String get capKeepIt => 'வைத்துக்கொள்';

  @override
  String get capDeletedTitle => 'செக்-இன் நீக்கப்பட்டது';

  @override
  String get capDeletedBody =>
      'சுருக்கம் உங்கள் கணக்கிலிருந்து நீக்கப்பட்டது, 30 நாட்களுக்குள் எங்கள் காப்புப் பிரதிகளிலிருந்தும் நீங்கும். வேறு எதுவும் மாறவில்லை: உங்கள் வழக்கமும் முடிவுகளும் அப்படியே உள்ளன.';

  @override
  String get capContinue => 'தொடர்';

  @override
  String get capUseQuestionnaire => 'பதிலாகக் கேள்வித்தாளைப் பயன்படுத்து';

  @override
  String get capIntroTitle => 'குரல் மற்றும் வீடியோ செக்-இன்';

  @override
  String get capIntroBody =>
      'பதில்களைத் தட்டுவதற்குப் பதிலாக ஒரு நிமிடம் பேசுங்கள். சிலருக்கு, விஷயங்கள் எப்படி இருக்கின்றன என்று சொல்வது எளிதாக இருக்கும்.';

  @override
  String get capStepConsent => 'ஒப்புதல்';

  @override
  String get capVoiceNeeded =>
      'இந்த செக்-இன்னுக்குக் குரல் பதிவு தேவை. கேள்வித்தாளும் அதே அளவு நன்றாக வேலை செய்யும்.';

  @override
  String get capAgreeContinue => 'ஒப்புக்கொண்டு தொடர்';

  @override
  String get capConsentTitle =>
      'எது பதிவு செய்யப்படும் என்பதை நீங்களே முடிவு செய்யுங்கள்';

  @override
  String get capConsentBody =>
      'முதல் தேர்வு மட்டுமே தேவை. இவற்றில் எதையும் பிறகு அமைப்புகளில் மாற்றலாம்.';

  @override
  String get capHowItWorks => 'இது எப்படி வேலை செய்கிறது';

  @override
  String get capHowStep1 =>
      'எது பதிவு செய்யப்படும் என்பதற்கு ஒப்புதல் தாருங்கள்';

  @override
  String get capHowStep2 => 'மைக்ரோஃபோன் மற்றும் கேமராவின் விரைவுச் சோதனை';

  @override
  String get capHowStep3 =>
      'இரண்டு கேள்விகளுக்குக் குரலில் பதிலளியுங்கள், ஒவ்வொன்றுக்கும் சுமார் ஒரு நிமிடம்';

  @override
  String get capHowStep4 =>
      'ஒரு சிறிய சுருக்கத்தைப் படித்து, அதை வைத்துக்கொள்ளுங்கள் அல்லது நீக்குங்கள்';

  @override
  String get capAssessmentsLink => 'மதிப்பீடுகள்';

  @override
  String get capWhatNext => 'அடுத்து என்ன';

  @override
  String get careNoTimesSoon => 'விரைவில் நேரம் இல்லை';

  @override
  String get careScopeCardPsychiatrist =>
      'மதிப்பிடவும், நோயறியவும், மருந்து பரிந்துரைக்கவும் முடியும்.';

  @override
  String get careScopeCardClinical =>
      'மதிப்பீடும் உளவியல் சிகிச்சையும். மருந்து பரிந்துரைப்பதில்லை.';

  @override
  String get careScopeCardCounsellingPsych =>
      'வாழ்க்கை அழுத்தம் மற்றும் உறவுகளுக்கான பேச்சு சிகிச்சை. மருந்து பரிந்துரைப்பதில்லை.';

  @override
  String get careScopeCardCounsellor =>
      'ஆதரவான ஆலோசனை. நோயறிதலோ மருந்து பரிந்துரையோ செய்வதில்லை.';

  @override
  String get careExplainerPsychiatrist =>
      'மதிப்பிடவும், நோயறியவும், மருந்து பரிந்துரைக்கவும் கூடிய ஒரு மருத்துவர்; சிகிச்சையும் அளிக்கலாம்.';

  @override
  String get careExplainerClinical =>
      'மதிப்பிடவும், CBT போன்ற முறையான உளவியல் சிகிச்சை அளிக்கவும் பயிற்சி பெற்ற உளவியலாளர். மருந்து பரிந்துரைப்பதில்லை.';

  @override
  String get careExplainerCounsellingPsych =>
      'வாழ்க்கை அழுத்தம், உறவுகள், துக்கம், வாழ்க்கை மாற்றங்கள் ஆகியவற்றுக்குப் பேச்சு சிகிச்சை அளிக்கும் உளவியலாளர். மருந்து பரிந்துரைப்பதில்லை; மருத்துவ மதிப்பீட்டுக்கு வேறொருவரிடம் அனுப்புவார்.';

  @override
  String get careExplainerCounsellor =>
      'பேச அமைதியான, நடைமுறையான ஒரு இடத்தைத் தருபவர். மருத்துவர் அல்ல: நோயறிதலோ மருந்து பரிந்துரையோ செய்வதில்லை; மருத்துவ மதிப்பீடு தேவைப்படும்போது வேறொருவரிடம் அனுப்புவார்.';

  @override
  String get careCanDoPsychiatrist =>
      'மதிப்பிடுதல், நோயறிதல், மருந்து பரிந்துரைத்தல். சிகிச்சையும் அளிக்கலாம்.';

  @override
  String get careCanDoClinical =>
      'மதிப்பிடுதலும் முறையான உளவியல் சிகிச்சையும்.';

  @override
  String get careCanDoCounsellingPsych =>
      'வாழ்க்கை அழுத்தம், உறவுகள், துக்கம் ஆகியவற்றுக்கான பேச்சு சிகிச்சை.';

  @override
  String get careCanDoCounsellor =>
      'கேட்பது, ஆதரவளிப்பது, விஷயங்களை யோசிக்க உதவுவது.';

  @override
  String get careCannotDoPsychiatrist =>
      'பொதுவாக ஒரு சிகிச்சையாளரை விடக் குறைவான, சிறிய தொடர் சந்திப்புகளை வழங்குவார்.';

  @override
  String get careCannotDoClinical => 'மருந்து பரிந்துரைப்பதில்லை.';

  @override
  String get careCannotDoCounsellingPsych =>
      'மருந்து பரிந்துரைப்பதில்லை. மருத்துவ மதிப்பீட்டுக்கு வேறொருவரிடம் அனுப்புவார்.';

  @override
  String get careCannotDoCounsellor =>
      'மருத்துவர் அல்ல. நோயறிதலோ மருந்து பரிந்துரையோ செய்வதில்லை.';

  @override
  String get careGoodWhenPsychiatrist =>
      'தூக்கம், மனநிலை அல்லது கவலை அன்றாட வாழ்க்கையைப் பாதிக்கும்போது, அல்லது மருந்து பற்றிப் பேச விரும்பும்போது.';

  @override
  String get careGoodWhenClinical =>
      'பல அமர்வுகளில் உங்கள் போக்குகளைப் புரிந்துகொண்டு திறன்களைக் கற்க விரும்பும்போது.';

  @override
  String get careGoodWhenCounsellingPsych =>
      'வாழ்க்கையில் ஏதோ கனமாகத் தோன்றி, பேச ஒரு முறையான இடம் வேண்டும்போது.';

  @override
  String get careGoodWhenCounsellor =>
      'நீங்கள் நிலைகொள்ளும் வரை யாராவது கேட்க வேண்டும் என்று விரும்பும்போது.';

  @override
  String get carePluralPsychiatrists => 'மனநல மருத்துவர்கள்';

  @override
  String get carePluralClinical => 'மருத்துவ உளவியலாளர்கள்';

  @override
  String get carePluralCounsellingPsych => 'ஆலோசனை உளவியலாளர்கள்';

  @override
  String get carePluralCounsellors => 'ஆலோசகர்கள்';

  @override
  String get careQualificationMdPsychiatry => 'MD (மனநல மருத்துவம்)';

  @override
  String get careVerifiedRecently => 'சமீபத்தில்';

  @override
  String careTimeRange(String start, String end) {
    return '$start முதல் $end வரை';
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
  String get careToday => 'இன்று';

  @override
  String get careTomorrow => 'நாளை';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நாட்களில்',
      one: '1 நாளில்',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => '24 மணிநேரம்';

  @override
  String get careRefundPeriod => '5 முதல் 7 வேலை நாட்கள்';

  @override
  String get careWhenToday => 'இன்று';

  @override
  String get careWhenThisWeek => 'இந்த வாரம்';

  @override
  String get careWhenEvenings => 'மாலை நேரங்கள்';

  @override
  String get careWhenWeekends => 'வார இறுதிகள்';

  @override
  String get careFeeAny => 'எந்தக் கட்டணமும்';

  @override
  String careFeeUpTo(String amount) {
    return '$amount வரை';
  }

  @override
  String get careGenderWoman => 'பெண்';

  @override
  String get careGenderMan => 'ஆண்';

  @override
  String get careShareResultsLabel => 'என் சமீபத்திய பரிசோதனை முடிவுகள்';

  @override
  String get careShareResultsDescription =>
      'முடிந்த சோதனைகளின் மதிப்பெண்களும் வரம்புகளும். பரிசோதனை முடிவுகள், நோயறிதல் அல்ல.';

  @override
  String get careShareTrendsLabel => 'என் நான்கு வாரப் போக்குகள்';

  @override
  String get careShareTrendsDescription =>
      'கடந்த 28 நாட்களின் மனநிலை, தூக்கம், பயிற்சி.';

  @override
  String get careShareAiSummaryLabel => 'AI துணையிடமிருந்து ஒரு சுருக்கம்';

  @override
  String get careShareAiSummaryDescription =>
      'நீங்கள் முதலில் படிக்கக்கூடிய சிறிய சுருக்கம். உரையாடல் ஒருபோதும் பகிரப்படாது.';

  @override
  String get careShareNothing => 'எதுவும் பகிரப்படவில்லை';

  @override
  String get careShareResultsShort => 'சமீபத்திய பரிசோதனை முடிவுகள்';

  @override
  String get careShareTrendsShort => 'நான்கு வாரப் போக்குகள்';

  @override
  String get careShareAiSummaryShort => 'AI துணைச் சுருக்கம்';

  @override
  String get careListSeparator => ', ';

  @override
  String get careTabUpcoming => 'வரவிருப்பவை';

  @override
  String get careTabPast => 'முந்தையவை';

  @override
  String get careTabCancelled => 'ரத்தானவை';

  @override
  String get careRatingHelpful => 'உதவியாக இருந்தது';

  @override
  String get careRatingMixed => 'கலவையானது';

  @override
  String get careRatingNotHelpful => 'உதவவில்லை';

  @override
  String careReviewWeekOf(String date) {
    return 'மதிப்பாய்வு · $date வாரம்';
  }

  @override
  String get careYourProfessional => 'உங்கள் நிபுணர்';

  @override
  String get careProNotFoundTitle => 'இந்த நிபுணரைக் கண்டுபிடிக்க முடியவில்லை';

  @override
  String get careProNotFoundBody =>
      'அவர் இப்போது புதிய முன்பதிவுகளை ஏற்காமல் இருக்கலாம். தேடலில் பட்டியலிடப்பட்ட அனைவரும் சரிபார்க்கப்பட்டவர்கள், கிடைப்பவர்கள்.';

  @override
  String get careFindAProfessional => 'நிபுணரைக் கண்டறியுங்கள்';

  @override
  String get careAppointmentsTitle => 'சந்திப்புகள்';

  @override
  String get careRemindersPrivacyNote =>
      'நினைவூட்டல்கள் உங்கள் பூட்டுத் திரையில் நிபுணரின் பெயரை ஒருபோதும் காட்டாது.';

  @override
  String get careAppointmentTitle => 'சந்திப்பு';

  @override
  String get careAppointmentNotFoundTitle =>
      'இந்தச் சந்திப்பைக் கண்டுபிடிக்க முடியவில்லை';

  @override
  String get careAppointmentNotFoundBody =>
      'இது மாற்றப்பட்டிருக்கலாம் அல்லது நீக்கப்பட்டிருக்கலாம்.';

  @override
  String get careAllAppointments => 'எல்லாச் சந்திப்புகளும்';

  @override
  String get careBookingTitle => 'முன்பதிவு';

  @override
  String get careBookingClosePending => 'மூடு, முன்பதிவு நிலுவையில் இருக்கும்';

  @override
  String get careBookingBackToReview => 'மதிப்பாய்வுக்குத் திரும்பு';

  @override
  String get careViewAppointment => 'சந்திப்பைப் பார்';

  @override
  String get careBackToHome => 'முகப்புக்குத் திரும்பு';

  @override
  String get careYourAppointments => 'உங்கள் சந்திப்புகள்';

  @override
  String get careFilters => 'வடிகட்டிகள்';

  @override
  String careFiltersOn(int count) {
    return 'வடிகட்டிகள், $count இயக்கத்தில்';
  }

  @override
  String get careNoMatches => 'பொருத்தங்கள் இல்லை';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count சரிபார்க்கப்பட்ட நிபுணர்கள்',
      one: '1 சரிபார்க்கப்பட்ட நிபுணர்',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote =>
      'ஒவ்வொரு நிபுணரின் பதிவும், அவரை முன்பதிவு செய்வதற்கு முன் Mettafy-ஆல் சரிபார்க்கப்படுகிறது.';

  @override
  String get careRemoveFromSaved => 'சேமித்தவற்றிலிருந்து நீக்கு';

  @override
  String get careSaveProfile => 'சுயவிவரத்தைச் சேமி';

  @override
  String get careSavedToList => 'உங்கள் பட்டியலில் சேமிக்கப்பட்டது';

  @override
  String get careRemovedFromSaved => 'சேமித்தவற்றிலிருந்து நீக்கப்பட்டது';

  @override
  String get careSeeAllAvailability => 'கிடைக்கும் எல்லா நேரங்களையும் பார்';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return '$name எழுதிய உங்கள் பராமரிப்புத் திட்டம். $date அன்று புதுப்பிக்கப்பட்டது';
  }

  @override
  String get careYourCarePlan => 'உங்கள் பராமரிப்புத் திட்டம்';

  @override
  String careWrittenByUpdated(String name, String date) {
    return 'எழுதியவர் $name · $date அன்று புதுப்பிக்கப்பட்டது';
  }

  @override
  String get careOfflineTitle => 'நீங்கள் ஆஃப்லைனில் இருக்கிறீர்கள்';

  @override
  String get careLoadFailedTitle => 'இதை ஏற்ற முடியவில்லை';

  @override
  String get careCheckConnection =>
      'இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';

  @override
  String get careAppointmentMissingTitle =>
      'அந்தச் சந்திப்பைக் கண்டுபிடிக்க முடியவில்லை';

  @override
  String get careAppointmentMissingBody =>
      'இது ரத்துசெய்யப்பட்டிருக்கலாம் அல்லது மாற்றப்பட்டிருக்கலாம்.';

  @override
  String get careSearchHint => 'பெயர், மொழி அல்லது கவலை';

  @override
  String get careSearchLabel => 'பெயர், மொழி அல்லது கவலை மூலம் தேடுங்கள்';

  @override
  String get careTypeOfProfessional => 'நிபுணரின் வகை';

  @override
  String get careKindAll => 'அனைவரும்';

  @override
  String get careClearFilters => 'வடிகட்டிகளை அழி';

  @override
  String get careClear => 'அழி';

  @override
  String get careCredentialsVerified => 'தகுதிச் சான்றுகள் சரிபார்க்கப்பட்டன';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name, $kind. $scope அடுத்தது: $next. $languages. $fee';
  }

  @override
  String careKindQualification(String kind, String qualification) {
    return '$kind · $qualification';
  }

  @override
  String careNextSlot(String time) {
    return 'அடுத்தது: $time';
  }

  @override
  String get careKindGuideCardSemantics =>
      'யாரைப் பார்ப்பது என்று உறுதியில்லையா? ஒவ்வொரு வகை நிபுணரும் என்ன செய்ய முடியும், என்ன செய்ய முடியாது';

  @override
  String get careNotSureWhoToSee => 'யாரைப் பார்ப்பது என்று உறுதியில்லையா?';

  @override
  String get careKindGuideCardBody =>
      'ஒவ்வொரு வகை நிபுணரும் என்ன செய்ய முடியும், என்ன செய்ய முடியாது';

  @override
  String get careKindGuideTitle => 'எனக்கு எந்த நிபுணர் சரியானவர்?';

  @override
  String get careKindGuideIntro =>
      'இவர்களில் எவரும் ஒரு நல்ல முதல் படிதான். உறுதியில்லை என்றால், ஒரு ஆலோசகரோ உளவியலாளரோ முடிவெடுக்க உதவி, வேறொருவரிடம் அனுப்ப முடியும்.';

  @override
  String get careClinician => 'மருத்துவர்';

  @override
  String get careNotAClinician => 'மருத்துவர் அல்ல';

  @override
  String careSeeKind(String kinds) {
    return '$kinds பாருங்கள்';
  }

  @override
  String get careNeedHelpNowLead => 'இப்போதே உதவி தேவையா? ';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return 'உடனடி உதவியைப் பயன்படுத்துங்கள், அல்லது $crisisLine-ஐ அழையுங்கள். இது இலவசம், எப்போதும் கிடைக்கும்.';
  }

  @override
  String get careFilterProfessional => 'நிபுணர்';

  @override
  String get careFilterConsultationType => 'ஆலோசனை வகை';

  @override
  String get careFilterLanguage => 'மொழி';

  @override
  String get careFilterWhen => 'எப்போது';

  @override
  String get careFilterFee => 'ஒரு அமர்வுக்கான கட்டணம்';

  @override
  String get careFilterPreferToSee => 'நான் சந்திக்க விரும்புவது';

  @override
  String get careNoPreference => 'விருப்பம் இல்லை';

  @override
  String get careClearAll => 'அனைத்தையும் அழி';

  @override
  String get careNoMatchesYet => 'இன்னும் பொருத்தங்கள் இல்லை';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நிபுணர்களைக் காட்டு',
      one: '1 நிபுணரைக் காட்டு',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return '“$query” உடன் எதுவும் பொருந்தவில்லை. ஒரு பெயர், மொழி அல்லது தூக்கம் போன்ற கவலையை முயலுங்கள்.';
  }

  @override
  String careNoResultsFilters(String filters) {
    return '$filters — இவை சேர்ந்து இந்த வாரம் யாரையும் காட்டவில்லை. ஒரு வடிகட்டியைத் தளர்த்தினால் பொதுவாக உதவும்.';
  }

  @override
  String get careNoResultsTitle =>
      'இந்த எல்லா வடிகட்டிகளுக்கும் பொருந்துபவர் யாரும் இல்லை';

  @override
  String get careClearSearch => 'தேடலை அழி';

  @override
  String careRemoveFilter(String filter) {
    return '“$filter” நீக்கு';
  }

  @override
  String get careClearAllFilters => 'எல்லா வடிகட்டிகளையும் அழி';

  @override
  String careListAnd(String items, String last) {
    return '$items மற்றும் $last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மதிப்புரைகளிலிருந்து',
      one: '1 மதிப்புரையிலிருந்து',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years ஆண்டுகள்',
      one: '1 ஆண்டு',
    );
    return '$_temp0 $rating · $_temp1 அனுபவம்';
  }

  @override
  String careWhatKindDoes(String kind) {
    return 'ஒரு $kind என்ன செய்வார்';
  }

  @override
  String get careCompareKinds => 'நிபுணர் வகைகளை ஒப்பிடுங்கள்';

  @override
  String get careCredentials => 'தகுதிச் சான்றுகள்';

  @override
  String get careQualification => 'தகுதி';

  @override
  String get careRegistration => 'பதிவு';

  @override
  String get careVerifiedByMettafy => 'Mettafy-ஆல் சரிபார்க்கப்பட்டது';

  @override
  String get careExperience => 'அனுபவம்';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஆண்டுகள்',
      one: '1 ஆண்டு',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => 'மொழிகள்';

  @override
  String get careBasedIn => 'இருப்பிடம்';

  @override
  String careBasedInValue(String city) {
    return '$city · இந்தியா முழுவதும் ஆன்லைனில் சந்திக்கிறார்';
  }

  @override
  String get careConsultations => 'ஆலோசனைகள்';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · $minutes நிமி';
  }

  @override
  String careFreeCancelBefore(String window) {
    return 'தொடங்குவதற்கு $window முன்பு வரை இலவசமாக ரத்துசெய்யலாம் அல்லது நேரத்தை மாற்றலாம்.';
  }

  @override
  String get careAbout => 'பற்றி';

  @override
  String get careNextAvailable => 'அடுத்து கிடைக்கும் நேரம்';

  @override
  String get careNoOpenTimesThreeWeeks =>
      'அடுத்த மூன்று வாரங்களில் கிடைக்கும் நேரங்கள் இல்லை.';

  @override
  String get careWhatPeopleSay => 'மக்கள் சொல்வது';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மதிப்புரைகளிலிருந்து',
      one: '1 மதிப்புரையிலிருந்து',
    );
    return '$_temp0 5-க்கு $rating மதிப்பீடு';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote =>
      'மதிப்புரைகள் ஒரு அமர்வை முடித்தவர்களிடமிருந்து வருகின்றன. பெயர்கள் ஒருபோதும் காட்டப்படாது.';

  @override
  String careQuoted(String text) {
    return '“$text”';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return 'முன்பதிவு · படி $step / $total';
  }

  @override
  String careStepOf(int step, int total) {
    return 'படி $step / $total';
  }

  @override
  String get careMorning => 'காலை';

  @override
  String get careAfternoon => 'மதியம்';

  @override
  String get careEvening => 'மாலை';

  @override
  String get carePreviousWeek => 'முந்தைய வாரம்';

  @override
  String get careNextWeek => 'அடுத்த வாரம்';

  @override
  String get careDotMeansOpen =>
      'புள்ளி இருந்தால், அந்த நாளில் கிடைக்கும் நேரங்கள் உள்ளன என்று பொருள்.';

  @override
  String careSlotJustBooked(String time) {
    return '$time இப்போதுதான் வேறொருவரால் முன்பதிவு செய்யப்பட்டது';
  }

  @override
  String get careSlotJustBookedBody =>
      'உங்களிடம் பணம் வசூலிக்கப்படவில்லை. கீழே வேறு நேரத்தைத் தேர்ந்தெடுங்கள்.';

  @override
  String get careDismiss => 'மூடு';

  @override
  String get careThatDidntWork => 'அது வேலை செய்யவில்லை';

  @override
  String careNoTimesLeftOn(String weekday) {
    return '$weekday அன்று நேரங்கள் மீதம் இல்லை';
  }

  @override
  String get carePickDayWithDot =>
      'புள்ளி உள்ள ஒரு நாளைத் தேர்ந்தெடுங்கள், அல்லது அடுத்த வாரத்தை முயலுங்கள்.';

  @override
  String get careTimesInIst =>
      'நேரங்கள் உங்கள் நேர மண்டலமான இந்திய நேரப்படி (IST) காட்டப்படுகின்றன.';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time, முன்பதிவு செய்யப்பட்டது';
  }

  @override
  String get careShareBeforeSession => 'அமர்வுக்கு முன் பகிருங்கள்';

  @override
  String careShareConsentNote(String name) {
    return '$name எதைப் பார்க்கலாம் என்பதை நீங்களே தேர்ந்தெடுக்கிறீர்கள், எப்போது வேண்டுமானாலும் பகிர்வதை நிறுத்தலாம். Mettafy-யிலிருந்து வேறு எதுவும் பகிரப்படாது.';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => 'ஆலோசனைக் கட்டணம்';

  @override
  String get careProSaving => 'Pro சேமிப்பு';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => 'வரிகளும் கட்டணங்களும்';

  @override
  String get careIncluded => 'சேர்க்கப்பட்டுள்ளது';

  @override
  String get careYouPay => 'நீங்கள் செலுத்துவது';

  @override
  String get careProSavingNote =>
      'சேமிப்பை Mettafy ஏற்கிறது: உங்கள் நிபுணருக்கு அவரது முழுக் கட்டணமும் கிடைக்கும்.';

  @override
  String get carePaymentPending => 'கட்டணம் நிலுவையில் உள்ளது';

  @override
  String get careStatusCancelled => 'ரத்துசெய்யப்பட்டது';

  @override
  String get careStatusCompleted => 'முடிந்தது';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · $minutes நிமி · $name';
  }

  @override
  String get careCheckPayment => 'கட்டணத்தைச் சரிபார்';

  @override
  String get careJoinNow => 'இப்போது இணை';

  @override
  String careJoinOpensBefore(int minutes) {
    return '$minutes நிமி முன் இணையலாம்';
  }

  @override
  String get careDetails => 'விவரங்கள்';

  @override
  String get careBookAgain => 'மீண்டும் முன்பதிவு செய்';

  @override
  String get careGiveFeedback => 'கருத்து தெரிவி';

  @override
  String get careBookAnotherTime => 'வேறு நேரம் முன்பதிவு செய்';

  @override
  String get careEmptyUpcomingTitle =>
      'இன்னும் எதுவும் முன்பதிவு செய்யப்படவில்லை';

  @override
  String get careEmptyUpcomingBody =>
      'நீங்கள் ஒரு ஆலோசனையை முன்பதிவு செய்தால், அது தொடங்குவதற்கு முன் நினைவூட்டலுடன் இங்கே தோன்றும்.';

  @override
  String get careEmptyPastTitle => 'முந்தைய ஆலோசனைகள் இல்லை';

  @override
  String get careEmptyPastBody =>
      'நீங்கள் கலந்துகொண்ட அமர்வுகள் இங்கே பட்டியலிடப்படும்.';

  @override
  String get careEmptyCancelledTitle => 'எதுவும் ரத்துசெய்யப்படவில்லை';

  @override
  String get careEmptyCancelledBody =>
      'ரத்துசெய்யப்பட்ட சந்திப்புகளும் அவற்றின் பணத்திருப்பங்களும் இங்கே காட்டப்படும்.';

  @override
  String get careChooseTimeToContinue => 'தொடர ஒரு நேரத்தைத் தேர்ந்தெடுங்கள்';

  @override
  String get careConfirmNewTime => 'புதிய நேரத்தை உறுதிசெய்';

  @override
  String carePayAndConfirm(String amount) {
    return '$amount செலுத்தி உறுதிசெய்';
  }

  @override
  String get careContinue => 'தொடர்';

  @override
  String get carePayOnWeb => 'இப்போதைக்கு இணையத்தில் பணம் செலுத்துங்கள்.';

  @override
  String get carePaymentsUnavailable =>
      'இப்போது கட்டணம் செலுத்த முடியாது. எதுவும் வசூலிக்கப்படவில்லை.';

  @override
  String careMoveAppointmentWith(String name) {
    return '$name உடனான உங்கள் சந்திப்பை மாற்றுங்கள்';
  }

  @override
  String careChooseTimeWith(String name) {
    return '$name உடன் ஒரு நேரத்தைத் தேர்ந்தெடுங்கள்';
  }

  @override
  String careCurrently(String when) {
    return 'தற்போது $when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return 'தொடங்குவதற்கு $window முன்பு வரை நேரத்தை இலவசமாக மாற்றலாம்.';
  }

  @override
  String careWhatShouldSee(String name) {
    return '$name எதைப் பார்க்க வேண்டும் என்று விரும்புகிறீர்கள்?';
  }

  @override
  String careShareStepIntro(String name) {
    return 'நீங்கள் இங்கே இயக்குவதை மட்டுமே, இந்த ஆலோசனைக்கு மட்டுமே $name பார்ப்பார். பகிர்வது விருப்பத்துக்குரியது; எப்படியிருந்தாலும் அமர்வு நடக்கும்.';
  }

  @override
  String get careNeverShared => 'ஒருபோதும் பகிரப்படாதவை';

  @override
  String get careNeverSharedAi => 'AI துணையுடனான உங்கள் உரையாடல்கள்';

  @override
  String get careNeverSharedJournal =>
      'குறிப்பேட்டுப் பதிவுகளும் குரல் பதிவுகளும்';

  @override
  String get careNeverSharedOther => 'மற்ற சந்திப்புகளிலிருந்து எதுவும்';

  @override
  String get careNoteLabel =>
      'நீங்கள் பேச விரும்புவது ஏதேனும்? (விருப்பத்துக்குரியது)';

  @override
  String get careNoteHint =>
      'உதாரணமாக: ஒரு காலக்கெடுவுக்குப் பிறகு தூக்கம் கடினமாகிவிட்டது';

  @override
  String get careNoteHelper =>
      'உங்களுக்கு மட்டுமே. நீங்கள் நினைவில் வைக்க உங்கள் சந்திப்பில் காட்டப்படும்.';

  @override
  String get careCheckNewTime => 'புதிய நேரத்தைச் சரிபாருங்கள்';

  @override
  String get careReviewAndPay => 'சரிபார்த்துப் பணம் செலுத்துங்கள்';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · $minutes நிமி';
  }

  @override
  String careMovingFrom(String when) {
    return '$when-இலிருந்து மாற்றப்படுகிறது';
  }

  @override
  String careSharingWith(String name) {
    return '$name உடன் பகிரப்படுகிறது';
  }

  @override
  String get careChange => 'மாற்று';

  @override
  String careProEndsBeforeSession(String date) {
    return 'உங்கள் Pro திட்டம் இந்த அமர்வுக்கு முன்பே $date அன்று முடிகிறது. நீங்கள் இப்போது பணம் செலுத்துவதால் தள்ளுபடி பொருந்தும்.';
  }

  @override
  String get carePayWith => 'பணம் செலுத்தும் முறை';

  @override
  String get careRazorpayCheckout => 'Razorpay பாதுகாப்பான கட்டணப் பக்கம்';

  @override
  String get carePayDemoNote =>
      'கட்டணங்கள் டெமோ பயன்முறையில் உள்ளன. கட்டணம் எப்படி முடிய வேண்டும் என்பதை நீங்களே தேர்ந்தெடுக்கலாம்; எதுவும் வசூலிக்கப்படாது.';

  @override
  String get carePayWebOnlyNote =>
      'இப்போதைக்கு இணையத்தில் பணம் செலுத்துங்கள். Razorpay கட்டணப் பக்கம் Mettafy-யின் பிரவுசர் பதிப்பில் திறக்கும்.';

  @override
  String get carePayRazorpayNote =>
      'கார்டு, UPI, நெட் பேங்கிங் அல்லது வாலெட். கட்டண விவரங்களை Razorpay-இல் உள்ளிடுவீர்கள், ஒருபோதும் Mettafy-யில் அல்ல.';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return 'நீங்கள் பணம் செலுத்தும்போது உங்கள் நேரம் $minutes நிமிடங்களுக்கு ஒதுக்கி வைக்கப்படும்.';
  }

  @override
  String get careAddedToCalendar =>
      'உங்கள் நாள்காட்டியில் சேர்க்கப்பட்டது. நிகழ்வின் தலைப்பு “சந்திப்பு” என்று மட்டுமே இருக்கும்.';

  @override
  String get careTryAnotherMethod => 'வேறு முறையை முயலுங்கள்';

  @override
  String get careTryAgain => 'மீண்டும் முயலுங்கள்';

  @override
  String get carePaymentFailedTitle => 'கட்டணம் செல்லவில்லை';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return 'உங்களிடம் பணம் வசூலிக்கப்படவில்லை. $name உடனான உங்கள் நேரம் இன்னும் $minutes நிமிடங்களுக்கு ஒதுக்கி வைக்கப்பட்டுள்ளது.';
  }

  @override
  String get carePaymentConfirmingTitle => 'கட்டணம் உறுதிசெய்யப்படுகிறது';

  @override
  String get carePaymentConfirmingBody =>
      'இதற்கு ஒரு நிமிடம் வரை ஆகலாம். இந்தத் திரையைத் திறந்தே வையுங்கள்; உங்கள் நேரம் ஒதுக்கி வைக்கப்பட்டுள்ளது.';

  @override
  String get careCheckStatus => 'நிலையைச் சரிபார்';

  @override
  String get careNeedHelpWithPayment => 'கட்டணத்தில் உதவி தேவையா?';

  @override
  String get careHelpWithPayment => 'கட்டண உதவி';

  @override
  String get careHelpWithPaymentBody =>
      'உங்கள் கணக்கிலிருந்து பணம் போய், ஒரு மணி நேரத்தில் முன்பதிவு உறுதியாகவில்லை என்றால், அது தானாகவே திருப்பித் தரப்படும். நீங்கள் பணம் செலுத்திய நேரத்துடன், அமைப்புகளிலிருந்து உதவிக் குழுவுக்கும் எழுதலாம்.';

  @override
  String careMovedTo(String weekday, String time) {
    return '$weekday, $time-க்கு மாற்றப்பட்டது';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when. $name-க்குத் தெரிவிக்கப்பட்டது. நீங்கள் பகிரத் தேர்ந்தெடுத்தவை அனைத்தும் அப்படியே இருக்கும்.';
  }

  @override
  String get careAddToCalendar => 'நாள்காட்டியில் சேர்';

  @override
  String get careYouAreBooked => 'முன்பதிவு உறுதியானது';

  @override
  String get careBookedBody =>
      'விவரங்களை உங்கள் மின்னஞ்சலுக்கு அனுப்பியுள்ளோம். சந்திப்பு பற்றி எதுவும் உங்கள் பூட்டுத் திரையில் காட்டப்படாது.';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · $minutes நிமி';
  }

  @override
  String careSharingSummary(String items) {
    return 'பகிரப்படுபவை: $items';
  }

  @override
  String get careStatusConfirmed => 'உறுதியானது';

  @override
  String get carePaymentHeldBody =>
      'உங்கள் நேரம் ஒதுக்கி வைக்கப்பட்டுள்ளது. இதற்கு ஒரு நிமிடம் வரை ஆகலாம்; உறுதியானதும் தெரிவிப்போம்.';

  @override
  String get carePaymentReceived =>
      'கட்டணம் பெறப்பட்டது. முன்பதிவு உறுதியானது.';

  @override
  String get carePaymentStillConfirming =>
      'இன்னும் உறுதிசெய்யப்படுகிறது. தெரிவிப்போம்.';

  @override
  String careRangeMode(String range, String mode) {
    return '$range · $mode';
  }

  @override
  String careKindLanguages(String kind, String languages) {
    return '$kind · $languages';
  }

  @override
  String get careJoinAfterPayment => 'கட்டணம் உறுதியானதும் இணையலாம்';

  @override
  String get careJoinConsultation => 'ஆலோசனையில் இணை';

  @override
  String careJoinOpensAt(String time) {
    return '$time-க்கு இணையலாம்';
  }

  @override
  String get careTestCameraMic => 'கேமராவையும் மைக்ரோஃபோனையும் சோதி';

  @override
  String get careBeforeYouJoin => 'இணைவதற்கு முன்';

  @override
  String get careNoteWhatToTalkAbout =>
      'நீங்கள் பேச விரும்புவதைக் குறித்துக்கொள்ளுங்கள்';

  @override
  String careYourNoteValue(String note) {
    return 'உங்கள் குறிப்பு: $note';
  }

  @override
  String get careHowToPrepare => 'எப்படித் தயாராவது';

  @override
  String get careReschedule => 'நேரத்தை மாற்று';

  @override
  String get careCancel => 'ரத்துசெய்';

  @override
  String get careCancelAppointment => 'சந்திப்பை ரத்துசெய்';

  @override
  String careFreeCancelUntil(String when) {
    return '$when வரை இலவசமாக ரத்துசெய்யலாம் அல்லது நேரத்தை மாற்றலாம். அதன் பிறகு கட்டணம் திருப்பித் தரப்படாது.';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return 'இது தொடங்குவதற்கு $window-க்குள் உள்ளது, எனவே ரத்துசெய்தால் கட்டணம் திருப்பித் தரப்படாது. இருந்தாலும் ஒருமுறை நேரத்தை மாற்றலாம்.';
  }

  @override
  String get careLockScreenNote =>
      'இந்தச் சந்திப்பு பற்றி எதுவும் உங்கள் பூட்டுத் திரையில் காட்டப்படாது. நினைவூட்டல்கள் “உங்களுக்கு ஒரு சந்திப்பு உள்ளது” என்று மட்டுமே சொல்லும்.';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · $minutes நிமி';
  }

  @override
  String get careHowWasIt => 'எப்படி இருந்தது?';

  @override
  String get careThanksForFeedback => 'உங்கள் கருத்துக்கு நன்றி';

  @override
  String get careBookFollowUp => 'தொடர் சந்திப்பை முன்பதிவு செய்';

  @override
  String get careWhatYouShared => 'நீங்கள் பகிர்ந்தவை';

  @override
  String get careNothingIsShared => 'எதுவும் பகிரப்படவில்லை';

  @override
  String careStillShared(String items) {
    return 'இன்னும் பகிரப்படுபவை: $items';
  }

  @override
  String get careStop => 'நிறுத்து';

  @override
  String careNoLongerSees(String name) {
    return 'நீங்கள் பகிர்ந்தவற்றை $name இனி பார்க்க முடியாது.';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return '$name வழங்கிய உங்கள் பராமரிப்புத் திட்டம்';
  }

  @override
  String get careCancelledTitle => 'உங்கள் சந்திப்பு ரத்துசெய்யப்பட்டது';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$when, $name உடன். உங்கள் $amount பணத்திருப்பம் $period-இல் உங்கள் அசல் கட்டண முறைக்கு வந்து சேரும்.';
  }

  @override
  String get careTipQuietPlace =>
      'அமைதியான, தனிப்பட்ட இடத்தைக் கண்டுபிடித்து, முடிந்தால் ஹெட்ஃபோன்களைப் பயன்படுத்துங்கள்.';

  @override
  String get careTipWifi =>
      'முடிந்தால் Wi-Fi-இல் இணையுங்கள். பலவீனமான இணைப்பில் ஆடியோ மட்டும் வேலை செய்யும்.';

  @override
  String get careTipJotDown =>
      'நீங்கள் மிகவும் பேச விரும்பும் இரண்டு மூன்று விஷயங்களைக் குறித்துக்கொள்ளுங்கள்.';

  @override
  String get careTipMedicines =>
      'பொருந்தினால், நீங்கள் எடுக்கும் மருந்துகளின் பட்டியலை வைத்திருங்கள்.';

  @override
  String careNothingPreparedOk(String name) {
    return 'எதுவும் தயார் செய்யாமல் வருவதும் பரவாயில்லை. $name உரையாடலை வழிநடத்துவார்.';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text. $action';
  }

  @override
  String careWhatCanSee(String name) {
    return '$name பார்க்கக்கூடியவை';
  }

  @override
  String careManageSharingBody(String name) {
    return 'நீங்கள் ஒன்றை அணைத்தவுடனே $name அதற்கான அணுகலை இழப்பார். அவர் எழுதும் மருத்துவக் குறிப்புகள் அவருடையவை; நீங்கள் பகிர்வது உங்களுடையதாகவே இருக்கும்.';
  }

  @override
  String get careDone => 'முடிந்தது';

  @override
  String get careStopSharingEverything => 'எல்லாவற்றையும் பகிர்வதை நிறுத்து';

  @override
  String get careStarterSleep => 'சமீபத்தில் தூக்கம் கடினமாக உள்ளது';

  @override
  String get careStarterWorry => 'வேலைக்குப் பிறகு கவலை';

  @override
  String get careStarterMedication => 'மருந்து பற்றிய கேள்விகள்';

  @override
  String get careStarterScreening => 'பரிசோதனை முடிவின் பொருள் என்ன';

  @override
  String get careWhatToTalkAbout =>
      'நீங்கள் எதைப் பற்றிப் பேச விரும்புகிறீர்கள்?';

  @override
  String get careNotePrivate =>
      'இந்தக் குறிப்பு உங்களுக்கு மட்டுமே. விரும்பினால் அமர்வில் இதைப் பற்றிப் பேசுங்கள்.';

  @override
  String get careYourNote => 'உங்கள் குறிப்பு';

  @override
  String get careNoteFewWords => 'சில வார்த்தைகளே போதும்';

  @override
  String get careSaveNote => 'குறிப்பைச் சேமி';

  @override
  String get careNoteSaved => 'குறிப்பு சேமிக்கப்பட்டது';

  @override
  String get careCancelThisTitle => 'இந்தச் சந்திப்பை ரத்துசெய்யவா?';

  @override
  String careCancelRefundBody(String amount) {
    return 'நீங்கள் இலவச ரத்துக் காலத்துக்குள் இருக்கிறீர்கள், எனவே $amount உங்கள் அசல் கட்டண முறைக்குத் திருப்பித் தரப்படும்.';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return 'இது தொடங்குவதற்கு $window-க்கும் குறைவான நேரமே உள்ளது, எனவே கட்டணம் திருப்பித் தரப்படாது. ஒருமுறை நேரத்தை மாற்றுவது இன்னும் இலவசம்.';
  }

  @override
  String get careKeepAppointment => 'என் சந்திப்பை வைத்துக்கொள்';

  @override
  String get careRescheduleInstead => 'பதிலாக நேரத்தை மாற்று';

  @override
  String get careCancelFailed =>
      'இதை ரத்துசெய்ய முடியவில்லை. சிறிது நேரத்தில் மீண்டும் முயலுங்கள்.';

  @override
  String careCancelDone(String name) {
    return 'சந்திப்பு ரத்துசெய்யப்பட்டது. $name-க்குத் தெரிவிக்கப்பட்டது.';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return 'ஒவ்வொரு ஆலோசனைக்கும் $minutes நிமிடங்கள் முன் இணையலாம். ஒவ்வொரு நிபுணரும் எதைப் பார்க்கலாம் என்பதை நீங்களே முடிவு செய்கிறீர்கள்.';
  }

  @override
  String get careCarePlan => 'பராமரிப்புத் திட்டம்';

  @override
  String get careAppointmentNotFoundBodyWeb =>
      'இது மாற்றப்பட்டிருக்கலாம் அல்லது நீக்கப்பட்டிருக்கலாம். உங்கள் மற்ற சந்திப்புகள் கீழே உள்ளன.';

  @override
  String get careBook => 'முன்பதிவு';

  @override
  String get careBackToProfile => 'சுயவிவரத்துக்குத் திரும்பு';

  @override
  String get careBack => 'பின்செல்';

  @override
  String get careYourBooking => 'உங்கள் முன்பதிவு';

  @override
  String get careSummaryWhen => 'எப்போது';

  @override
  String get careNotChosenYet => 'இன்னும் தேர்ந்தெடுக்கவில்லை';

  @override
  String get careSummaryConsultation => 'ஆலோசனை';

  @override
  String get careSummarySharing => 'பகிர்வு';

  @override
  String get careFindWebSubtitle =>
      'மனநல மருத்துவர்கள், உளவியலாளர்கள், ஆலோசகர்கள் — ஒவ்வொருவரும் சரிபார்க்கப்பட்டவர்கள். ஒவ்வொரு சுயவிவரமும் அந்த நிபுணர் என்ன செய்ய முடியும், என்ன செய்ய முடியாது என்று சொல்லும்.';

  @override
  String careFiltersCount(int count) {
    return 'வடிகட்டிகள் · $count';
  }

  @override
  String carePreviewOf(String name) {
    return '$name முன்னோட்டம்';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · $minutes நிமி';
  }

  @override
  String get careViewFullProfile => 'முழுச் சுயவிவரத்தைப் பார்';

  @override
  String get careNoPlanTitle => 'இன்னும் பராமரிப்புத் திட்டம் இல்லை';

  @override
  String get careNoPlanBody =>
      'ஒரு ஆலோசனைக்குப் பிறகு, மனநல மருத்துவர் அல்லது உளவியலாளர் ஒரு திட்டத்தை இங்கே உங்களுடன் பகிரலாம்.';

  @override
  String carePlanWebSubtitle(String name) {
    return 'எழுதியவர் $name. படிக்க மட்டும்: இதைப் பின்பற்ற Mettafy உதவும், ஒருபோதும் இதை மாற்றாது.';
  }

  @override
  String get careWrittenByClinician => 'உங்கள் மருத்துவர் எழுதியது';

  @override
  String get careReadOnly => 'படிக்க மட்டும்';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · $date அன்று புதுப்பிக்கப்பட்டது';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return '$name மட்டுமே இந்தத் திட்டத்தை மாற்ற முடியும். Mettafy-யும் AI துணையும் இதைப் பற்றி நினைவூட்டலாம், ஆனால் ஒருபோதும் மாற்றாது.';
  }

  @override
  String get careThePlan => 'திட்டம்';

  @override
  String careInAuthorsWords(String name) {
    return '$name அவர்களின் வார்த்தைகளில்';
  }

  @override
  String get careGoalsFourWeeks => 'அடுத்த நான்கு வாரங்களுக்கான இலக்குகள்';

  @override
  String get careFollowUpTasks => 'தொடர் பணிகள்';

  @override
  String careTasksDoneOf(int done, int total) {
    return 'உங்களுடைய $total-இல் $done முடிந்தன';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {
      'true': ', முடிந்தது',
      'other': '',
    });
    return '$title, உங்களுக்கு, $due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return 'நீங்கள் · $due';
  }

  @override
  String careOpenTask(String title) {
    return '$title திற';
  }

  @override
  String careTaskTheirsSemantics(String title, String name, String due) {
    return '$title, $name-க்கு, $due';
  }

  @override
  String careTaskNameDue(String name, String due) {
    return '$name · $due';
  }

  @override
  String get careTickingNote =>
      'ஒரு பணியைத் தேர்வுசெய்வது உங்கள் முன்னேற்றத்தைக் கண்காணிக்கும். அது திட்டத்தை மாற்றாது.';

  @override
  String get careNextReview => 'அடுத்த மதிப்பாய்வு';

  @override
  String careReviewNotBooked(String when) {
    return '$when · இன்னும் முன்பதிவு செய்யப்படவில்லை';
  }

  @override
  String careBookedFor(String when) {
    return '$when-க்கு முன்பதிவு செய்யப்பட்டது';
  }

  @override
  String get careFindATime => 'ஒரு நேரத்தைக் கண்டறி';

  @override
  String get careBetweenSessions => 'அமர்வுகளுக்கு இடையே';

  @override
  String get careHelpNow => 'உடனடி உதவி';

  @override
  String get careQuestionsAboutPlan =>
      'திட்டம் பற்றிக் கேள்விகள் உள்ளதா? அவற்றை உங்கள் அடுத்த ஆலோசனையில் கேளுங்கள்.';

  @override
  String get careLeaveConsultationTitle => 'ஆலோசனையிலிருந்து வெளியேறவா?';

  @override
  String careLeaveConsultationBody(String time) {
    return '$time வரை உங்கள் சந்திப்பிலிருந்து மீண்டும் இணையலாம்.';
  }

  @override
  String get careStay => 'இருங்கள்';

  @override
  String get careLeave => 'வெளியேறு';

  @override
  String get careYourCameraPreview => 'உங்கள் கேமரா முன்னோட்டம்';

  @override
  String get careCameraNotAvailable => 'கேமரா கிடைக்கவில்லை';

  @override
  String get careStartingCamera => 'உங்கள் கேமராவைத் தொடங்குகிறது…';

  @override
  String get careCameraIsOff => 'கேமரா அணைக்கப்பட்டுள்ளது';

  @override
  String get careCouldntConnect => 'உங்களை இணைக்க முடியவில்லை';

  @override
  String get careCameraNotWorkingTitle => 'உங்கள் கேமரா வேலை செய்யவில்லை';

  @override
  String careCameraNotWorkingBody(String name) {
    return 'அதைச் சரிசெய்யும் வரை ஆடியோவில் மட்டும் இணையலாம். நீங்கள் ஆடியோவில் இருப்பது $name-க்குத் தெரிவிக்கப்படும்.';
  }

  @override
  String get careCheckCameraMic =>
      'உங்கள் கேமராவையும் மைக்ரோஃபோனையும் சரிபாருங்கள்';

  @override
  String get careReadyToJoin => 'இணையத் தயாரா?';

  @override
  String get careDeviceCheckNote =>
      'எதுவும் பதிவு செய்யப்படவோ அனுப்பப்படவோ இல்லை. இது உங்கள் சாதனங்களை மட்டுமே சோதிக்கிறது.';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$when, $name உடன். அமர்வுகள் ஒருபோதும் பதிவு செய்யப்படாது.';
  }

  @override
  String get careMicPickingUp => 'மைக்ரோஃபோன் ஒலியைப் பெறுகிறது';

  @override
  String get careMicIsOff => 'மைக்ரோஃபோன் அணைக்கப்பட்டுள்ளது';

  @override
  String get careMuteMic => 'மைக்ரோஃபோனை முடக்கு';

  @override
  String get careUnmuteMic => 'மைக்ரோஃபோன் முடக்கத்தை நீக்கு';

  @override
  String get careTurnCameraOff => 'கேமராவை அணை';

  @override
  String get careTurnCameraOn => 'கேமராவை இயக்கு';

  @override
  String get careJoinWithAudio => 'ஆடியோவுடன் இணை';

  @override
  String get careTestCameraAgain => 'கேமராவை மீண்டும் சோதி';

  @override
  String get careEverythingWorks => 'எல்லாம் வேலை செய்கிறது';

  @override
  String get careMyCameraNotWorking => 'என் கேமரா வேலை செய்யவில்லை';

  @override
  String get careClose => 'மூடு';

  @override
  String get careDeviceCheck => 'சாதனச் சோதனை';

  @override
  String get careVideoConsultation => 'வீடியோ ஆலோசனை';

  @override
  String get careNetGood => 'நல்ல இணைப்பு';

  @override
  String get careNetWeak => 'பலவீனமான இணைப்பு';

  @override
  String get careNetReconnecting => 'மீண்டும் இணைகிறது';

  @override
  String carePrivateSessionElapsed(String clock) {
    return 'தனிப்பட்ட அமர்வு, $clock கடந்தது';
  }

  @override
  String get carePrivateSession => 'தனிப்பட்ட அமர்வு';

  @override
  String carePrivateClock(String clock) {
    return 'தனிப்பட்டது · $clock';
  }

  @override
  String get carePrivate => 'தனிப்பட்டது';

  @override
  String careNetSemantics(String status) {
    return '$status. இணைப்பு விவரங்கள்';
  }

  @override
  String careVideoOf(String name) {
    return '$name வீடியோ';
  }

  @override
  String carePeerLeft(String name) {
    return '$name அழைப்பிலிருந்து வெளியேறினார்';
  }

  @override
  String carePeerTold(String name) {
    return 'நீங்கள் இங்கே இருப்பது $name-க்குத் தெரிவிக்கப்பட்டது';
  }

  @override
  String get careConnecting => 'இணைக்கிறது…';

  @override
  String carePeerMutedCamOff(String name) {
    return '$name முடக்கத்தில் · கேமரா அணைப்பில்';
  }

  @override
  String get careCameraOff => 'கேமரா அணைப்பில்';

  @override
  String careStayHereRejoin(String name, String time) {
    return 'இங்கேயே இருங்கள்: $time வரை $name மீண்டும் இணையலாம்.';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return 'நீங்கள் காத்திருப்பு அறையில் இருக்கிறீர்கள். $time-க்கு $name உங்களை உள்ளே அனுமதிப்பார்.';
  }

  @override
  String get careYourCameraIsOff => 'உங்கள் கேமரா அணைப்பில் உள்ளது';

  @override
  String get careYou => 'நீங்கள்';

  @override
  String get careYouAreMuted => 'நீங்கள் முடக்கத்தில் இருக்கிறீர்கள்';

  @override
  String get careCloseChat => 'சாட்டை மூடு';

  @override
  String get careOpenChat => 'சாட்டைத் திற';

  @override
  String get careLeaveConsultation => 'ஆலோசனையிலிருந்து வெளியேறு';

  @override
  String get careLeaveWaitingRoom => 'காத்திருப்பு அறையிலிருந்து வெளியேறு';

  @override
  String get careSlowConnectionTitle => 'இணைப்பு மெதுவாக உள்ளது';

  @override
  String get careSlowConnectionBody =>
      'வீடியோ இடைநிற்கலாம். பலவீனமான இணைப்பில் ஆடியோ மட்டும் நன்றாக வேலை செய்யும்.';

  @override
  String get careAudioOnly => 'ஆடியோ மட்டும்';

  @override
  String get careOnAudio => 'ஆடியோவில்';

  @override
  String get careConnectionProblem => 'இணைப்புச் சிக்கல்';

  @override
  String careChatNotReady(String name) {
    return '$name இணைந்த சிறிது நேரத்தில் சாட் இணையும். சற்று நேரத்தில் மீண்டும் முயலுங்கள்.';
  }

  @override
  String get careConnection => 'இணைப்பு';

  @override
  String get careNetGoodBody =>
      'உங்கள் இணைப்பு நன்றாக உள்ளது. வீடியோவும் ஆடியோவும் தெளிவாக இருக்கும்.';

  @override
  String get careNetWeakBody =>
      'உங்கள் இணைப்பு மெதுவாக உள்ளது. வீடியோ இடைநிற்கலாம்; ஆடியோ மட்டுமுக்கு மாறுவது பொதுவாக உதவும்.';

  @override
  String get careNetReconnectingBody =>
      'ஒரு கணம் இணைப்பு துண்டிக்கப்பட்டது, மீண்டும் இணைக்கிறோம்.';

  @override
  String get careSwitchToAudio => 'ஆடியோ மட்டுமுக்கு மாறு';

  @override
  String get careTurnVideoOn => 'வீடியோவை மீண்டும் இயக்கு';

  @override
  String get careReconnectingEllipsis => 'மீண்டும் இணைகிறது…';

  @override
  String get careReconnectingBody =>
      'நீங்கள் இன்னும் அமர்வில் இருக்கிறீர்கள். இதற்குப் பொதுவாகச் சில விநாடிகள் ஆகும்; இழக்கும் நேரம் கணக்கில் எடுக்கப்படாது.';

  @override
  String get careLeaveInstead => 'பதிலாக வெளியேறு';

  @override
  String careFeedbackTitle(String name) {
    return '$name உடனான உங்கள் அமர்வு எப்படி இருந்தது?';
  }

  @override
  String careFeedbackIntro(String name) {
    return 'உங்கள் பதில் Mettafy-க்குச் செல்லும், உங்கள் பெயருடன் $name-க்கு அல்ல.';
  }

  @override
  String get careFeedbackRatingGroup => 'அமர்வு எப்படி இருந்தது';

  @override
  String get careFeedbackCommentLabel =>
      'நாங்கள் தெரிந்துகொள்ள வேண்டியது ஏதேனும் உள்ளதா?';

  @override
  String get careOptional => 'விருப்பத்துக்குரியது';

  @override
  String careFollowUpSuggested(String name) {
    return 'இரண்டு வாரங்களில் ஒரு தொடர் சந்திப்பை $name பரிந்துரைத்தார்';
  }

  @override
  String get careCarePlanUnderAppointments =>
      'உங்கள் பராமரிப்புத் திட்டம் சந்திப்புகள் பகுதியில் உள்ளது';

  @override
  String get careConcernSemantics =>
      'ஏதோ சரியில்லை என்று தோன்றியது. பராமரிப்புக் குழு என்னைத் தொடர்புகொள்ளச் சொல்லுங்கள்';

  @override
  String get careConcernTitle => 'ஏதோ சரியில்லை என்று தோன்றியது';

  @override
  String careConcernBody(String name) {
    return 'Mettafy-யின் பராமரிப்புக் குழு உங்களைத் தனிப்பட்ட முறையில் தொடர்புகொள்ளும். இதை யார் எழுப்பினார்கள் என்று $name-க்குத் தெரிவிக்கப்படாது.';
  }

  @override
  String get careSendFeedback => 'கருத்தை அனுப்பு';

  @override
  String get careThankYou => 'நன்றி';

  @override
  String get careFeedbackThanksConcern =>
      'உங்கள் கருத்து கிடைத்தது. பராமரிப்புக் குழுவிலிருந்து ஒருவர் ஒரு வேலை நாளுக்குள் உங்களைத் தொடர்புகொள்வார்.';

  @override
  String get careFeedbackThanks =>
      'உங்கள் கருத்து, Mettafy-யில் பராமரிப்பைப் பாதுகாப்பாகவும் பயனுள்ளதாகவும் வைக்க உதவுகிறது.';

  @override
  String get careViewCarePlan => 'பராமரிப்புத் திட்டத்தைப் பார்';

  @override
  String get careSkip => 'தவிர்';

  @override
  String get careSkipFeedback => 'கருத்தைத் தவிர்';

  @override
  String get commonLoading => 'ஏற்றுகிறது';

  @override
  String get commonLoadFailedTitle => 'இதை ஏற்ற முடியவில்லை';

  @override
  String get commonLoadFailedBody =>
      'இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';

  @override
  String get commonRetry => 'மீண்டும் முயல்';

  @override
  String get commonClose => 'மூடு';

  @override
  String get commonCancel => 'ரத்துசெய்';

  @override
  String get commonConfirm => 'உறுதிசெய்';

  @override
  String get commonCompanionTyping => 'துணை தட்டச்சு செய்கிறது';

  @override
  String get commonScreenBeingBuilt => 'இந்தத் திரை உருவாக்கப்பட்டு வருகிறது.';

  @override
  String commonNumberCopied(String number) {
    return '$number நகலெடுக்கப்பட்டது. உங்கள் ஃபோனிலிருந்து அழையுங்கள்.';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return '$name · $number நகலெடுக்கப்பட்டது. உங்கள் ஃபோனிலிருந்து அழையுங்கள்.';
  }

  @override
  String get commonMoodPrompt => 'இப்போது எப்படி இருக்கிறீர்கள்?';

  @override
  String get commonGetHelpNow => 'உடனடி உதவி பெறுங்கள்';

  @override
  String get shellNotFoundGoStart => 'தொடக்கத்துக்குச் செல்';

  @override
  String get shellNotFoundBackWorkspace => 'உங்கள் பணியிடத்துக்குத் திரும்பு';

  @override
  String get shellNotFoundBackAdmin => 'நிர்வாகக் கண்ணோட்டத்துக்குத் திரும்பு';

  @override
  String get shellNotFoundBackHome => 'முகப்புக்குத் திரும்பு';

  @override
  String get shellNotFoundTitle => 'அந்தப் பக்கத்தைக் கண்டுபிடிக்க முடியவில்லை';

  @override
  String get shellNotFoundBody =>
      'இணைப்பு பழையதாகவோ தவறாகத் தட்டச்சு செய்யப்பட்டதாகவோ இருக்கலாம். நீங்கள் சேமித்த எதுவும் பாதிக்கப்படவில்லை.';

  @override
  String get shellOpenCompanion => 'AI துணையைத் திற';

  @override
  String get commonCategoryYoga => 'யோகா';

  @override
  String get commonCategoryYogaLong => 'யோகா மற்றும் மென்மையான அசைவுகள்';

  @override
  String get commonCategoryMeditation => 'தியானம்';

  @override
  String get commonCategoryBreathing => 'மூச்சுப் பயிற்சி';

  @override
  String get commonCategorySleep => 'தூக்கம்';

  @override
  String get commonCategorySleepLong => 'தூக்கத்துக்கான உதவி';

  @override
  String get commonCategoryStress => 'மன அழுத்தம்';

  @override
  String get commonCategoryStressLong => 'மன அழுத்தக் கட்டுப்பாடு';

  @override
  String get commonCategoryActivation => 'செயல்படுதல்';

  @override
  String get commonCategoryActivationLong => 'நடத்தைச் செயல்படுத்தல்';

  @override
  String get commonCategoryReflection => 'சிந்தனை';

  @override
  String get commonCategoryReflectionLong => 'சிந்தனை மற்றும் குறிப்பெழுதுதல்';

  @override
  String get commonCategoryLearning => 'கற்றல்';

  @override
  String get commonCategoryLearningLong => 'வாழ்க்கைமுறைக் கல்வி';

  @override
  String get commonSlotMorning => 'காலை';

  @override
  String get commonSlotMidday => 'நண்பகல்';

  @override
  String get commonSlotAfternoon => 'மதியம்';

  @override
  String get commonSlotEvening => 'மாலை';

  @override
  String get commonSlotBeforeSleep => 'தூங்கும் முன்';

  @override
  String get commonFormatVideo => 'வீடியோ';

  @override
  String get commonFormatAudioTranscript => 'எழுத்துவடிவத்துடன் ஆடியோ';

  @override
  String get commonFormatGuided => 'வழிகாட்டப்பட்டது';

  @override
  String commonActivityMeta(int minutes, String format) {
    return '$minutes நிமி · $format';
  }

  @override
  String get commonProPsychiatrist => 'மனநல மருத்துவர்';

  @override
  String get commonProPsychiatristScope =>
      'மதிப்பிடவும், நோயறியவும், மருந்து பரிந்துரைக்கவும் முடியும்.';

  @override
  String get commonProClinicalPsychologist => 'மருத்துவ உளவியலாளர்';

  @override
  String get commonProClinicalPsychologistScope =>
      'மதிப்பிடவும் உளவியல் சிகிச்சை அளிக்கவும் முடியும்.';

  @override
  String get commonProCounsellingPsychologist => 'ஆலோசனை உளவியலாளர்';

  @override
  String get commonProCounsellingPsychologistScope =>
      'பேச்சு சிகிச்சை மற்றும் முறையான உதவி.';

  @override
  String get commonProCounsellor => 'ஆலோசகர்';

  @override
  String get commonProCounsellorScope =>
      'அன்றாடச் சிரமங்களுக்குப் பேச்சு மூலம் உதவி.';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => 'வீடியோ';

  @override
  String get commonModeAudio => 'ஆடியோ';

  @override
  String get commonModeInPerson => 'நேரில்';

  @override
  String get commonModeChat => 'சாட்';

  @override
  String get commonMoodRough => 'மிகக் கடினம்';

  @override
  String get commonMoodLow => 'சோர்வு';

  @override
  String get commonMoodOkay => 'பரவாயில்லை';

  @override
  String get commonMoodGood => 'நன்று';

  @override
  String get commonMoodGreat => 'மிக நன்று';

  @override
  String get commonBandTypical => 'வழக்கமான வரம்பு';

  @override
  String get commonBandMild => 'சில அறிகுறிகள்';

  @override
  String get commonBandElevated => 'கூர்ந்து கவனிக்கத்தக்கது';

  @override
  String get shellNavHome => 'முகப்பு';

  @override
  String get shellNavExplore => 'ஆராய்';

  @override
  String get shellNavAssess => 'மதிப்பீடு';

  @override
  String get shellNavInsights => 'நுண்ணறிவுகள்';

  @override
  String get shellNavProfile => 'சுயவிவரம்';

  @override
  String get shellNavMyWellness => 'என் நலவாழ்வு';

  @override
  String get shellNavAssessments => 'மதிப்பீடுகள்';

  @override
  String get shellNavAiCompanion => 'AI துணை';

  @override
  String get shellNavDailyRoutine => 'தினசரி வழக்கம்';

  @override
  String get shellNavYogaMeditation => 'யோகா & தியானம்';

  @override
  String get shellNavBreathing => 'மூச்சுப் பயிற்சி';

  @override
  String get shellNavSleepStress => 'தூக்கம் & மன அழுத்தம்';

  @override
  String get shellNavProgressInsights => 'முன்னேற்றம் & நுண்ணறிவுகள்';

  @override
  String get shellNavFindProfessional => 'நிபுணரைக் கண்டறி';

  @override
  String get shellNavAppointments => 'சந்திப்புகள்';

  @override
  String get shellNavResources => 'வளங்கள்';

  @override
  String get shellNavSettings => 'அமைப்புகள்';

  @override
  String get shellNavOverview => 'கண்ணோட்டம்';

  @override
  String get shellNavMyClients => 'என் வாடிக்கையாளர்கள்';

  @override
  String get shellNavClientInsights => 'வாடிக்கையாளர் நுண்ணறிவுகள்';

  @override
  String get shellNavClinicalNotes => 'மருத்துவக் குறிப்புகள்';

  @override
  String get shellNavCarePlans => 'பராமரிப்புத் திட்டங்கள்';

  @override
  String get shellNavMessages => 'செய்திகள்';

  @override
  String get shellNavAvailability => 'கிடைக்கும் நேரம்';

  @override
  String get shellNavReports => 'அறிக்கைகள்';

  @override
  String get shellNavUsers => 'பயனர்கள்';

  @override
  String get shellNavProfessionals => 'நிபுணர்கள்';

  @override
  String get shellNavClinicalContent => 'மருத்துவ உள்ளடக்கம்';

  @override
  String get shellNavAssessmentInstruments => 'மதிப்பீட்டுக் கருவிகள்';

  @override
  String get shellNavWellnessLibrary => 'நலவாழ்வு நூலகம்';

  @override
  String get shellNavAiGovernance => 'AI நிர்வாகம்';

  @override
  String get shellNavSafetyEvents => 'பாதுகாப்பு நிகழ்வுகள்';

  @override
  String get shellNavSubscriptions => 'சந்தாக்கள்';

  @override
  String get shellNavPayments => 'கட்டணங்கள்';

  @override
  String get shellNavAnalytics => 'பகுப்பாய்வு';

  @override
  String get shellNavAuditLogs => 'தணிக்கைப் பதிவுகள்';

  @override
  String get shellNavPrimary => 'முதன்மை';

  @override
  String get shellNavMain => 'முதன்மை வழிசெலுத்தல்';

  @override
  String get shellSearchHint => 'அமர்வுகள், முடிவுகள், நபர்களைத் தேடுங்கள்';

  @override
  String get shellSearchHintAdmin =>
      'நபர்கள், உள்ளடக்கம், நிகழ்வுகளைத் தேடுங்கள்';

  @override
  String get shellSearchHintPro =>
      'வாடிக்கையாளர்கள், குறிப்புகள், சந்திப்புகளைத் தேடுங்கள்';

  @override
  String get shellSwitchTheme => 'தீம் மாற்று';

  @override
  String get shellNotifications => 'அறிவிப்புகள்';

  @override
  String get shellYourProfile => 'உங்கள் சுயவிவரம்';

  @override
  String get shellUrgentHelp => 'அவசர உதவி';

  @override
  String get shellRoleAdmin => 'நிர்வாகி';

  @override
  String get shellRoleProfessional => 'நிபுணர்';

  @override
  String get commonSignOut => 'வெளியேறு';

  @override
  String get apiOffline =>
      'நீங்கள் ஆஃப்லைனில் இருக்கிறீர்கள் அல்லது சர்வரை அணுக முடியவில்லை.';

  @override
  String get apiTimeout =>
      'இது வழக்கத்தை விட அதிக நேரம் எடுக்கிறது. சிறிது நேரத்தில் மீண்டும் முயலுங்கள்.';

  @override
  String get apiForbidden => 'இதை அணுக உங்களுக்கு அனுமதி இல்லை.';

  @override
  String get apiNotFound => 'அதைக் கண்டுபிடிக்க முடியவில்லை.';

  @override
  String get apiServerError =>
      'எங்கள் பக்கத்தில் ஏதோ தவறு நடந்தது. சிறிது நேரத்தில் மீண்டும் முயலுங்கள்.';

  @override
  String get apiGenericError => 'ஏதோ தவறு நடந்தது. மீண்டும் முயலுங்கள்.';

  @override
  String get flagCompanionPausedTitle => 'AI துணை இடைநிறுத்தப்பட்டுள்ளது';

  @override
  String get flagCompanionPausedBody =>
      'துணையைச் சிறிது நேரம் இடைநிறுத்தியுள்ளோம். உங்கள் உரையாடல்கள் பாதுகாப்பாக உள்ளன. மூச்சுப் பயிற்சி, பயிற்சிகள், செக்-இன்கள் அனைத்தும் வழக்கம்போல் செயல்படும்.';

  @override
  String get flagCapturePausedTitle =>
      'வீடியோ செக்-இன்கள் இடைநிறுத்தப்பட்டுள்ளன';

  @override
  String get flagCapturePausedBody =>
      'வீடியோ செக்-இன்களைச் சிறிது நேரம் இடைநிறுத்தியுள்ளோம். இன்று எழுத்து வடிவ செக்-இன் அதே அளவு நன்றாக வேலை செய்யும்.';

  @override
  String get flagVideoCallsPausedTitle =>
      'வீடியோ ஆலோசனைகள் இடைநிறுத்தப்பட்டுள்ளன';

  @override
  String get flagVideoCallsPausedBody =>
      'வீடியோ ஆலோசனைகளைச் சிறிது நேரம் இடைநிறுத்தியுள்ளோம். உங்கள் சந்திப்பு பாதிக்கப்படாது: எப்படிச் சந்திப்பது என்பது குறித்து உங்கள் நிபுணர் உங்களைத் தொடர்புகொள்வார்.';

  @override
  String get flagBookingPausedTitle =>
      'புதிய முன்பதிவுகள் இடைநிறுத்தப்பட்டுள்ளன';

  @override
  String get flagBookingPausedBody =>
      'புதிய முன்பதிவுகளைச் சிறிது நேரம் இடைநிறுத்தியுள்ளோம். உங்கள் தற்போதைய சந்திப்புகள் மாறவில்லை.';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\nஉங்களுக்கு இப்போதே உதவி தேவைப்பட்டால், ஆதரவு எப்போதும் கிடைக்கும்.';
  }

  @override
  String callChatWith(String name) {
    return '$name உடன் சாட்';
  }

  @override
  String get callChat => 'சாட்';

  @override
  String get callCloseChat => 'சாட்டை மூடு';

  @override
  String callChatPrivacy(String name) {
    return 'இந்தச் செய்திகளை நீங்களும் $name-உம் மட்டுமே பார்க்க முடியும். அவை சேமிக்கப்படாது.';
  }

  @override
  String get callChatEmpty =>
      'சொல்வதை விட எழுதுவது எளிதாக இருந்தால், இங்கே தட்டச்சு செய்யுங்கள்.';

  @override
  String get callWriteMessage => 'செய்தி எழுதுங்கள்';

  @override
  String get callSendMessage => 'செய்தி அனுப்பு';

  @override
  String get callMicUnavailable =>
      'உங்கள் மைக்ரோஃபோனை அணுக முடியவில்லை. பிரவுசர் அல்லது ஆப் அதைப் பயன்படுத்த அனுமதி உள்ளதா எனச் சரிபார்த்து, மீண்டும் முயலுங்கள்.';

  @override
  String get callStartFailed =>
      'இந்தச் சாதனத்தில் அழைப்பைத் தொடங்க முடியவில்லை. தயவுசெய்து மீண்டும் இணைய முயலுங்கள்.';

  @override
  String get callConnectionLost =>
      'இணைப்பு துண்டிக்கப்பட்டது. வெளியேறி மீண்டும் இணையுங்கள், அல்லது உங்கள் இணையத்தைச் சரிபாருங்கள்.';

  @override
  String get commonShowPassword => 'கடவுச்சொல்லைக் காட்டு';

  @override
  String get commonHidePassword => 'கடவுச்சொல்லை மறை';

  @override
  String get commonSearch => 'தேடு';

  @override
  String get commonBack => 'பின்செல்';

  @override
  String get commonBreadcrumb => 'வழித்தடம்';

  @override
  String commonRemoveItem(String item) {
    return '$item-ஐ நீக்கு';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$duration-இல் $position';
  }

  @override
  String get commonAiCompanion => 'AI துணை';

  @override
  String commonStepOf(int current, int total) {
    return 'படி $current / $total';
  }

  @override
  String get compSourceReviewed =>
      'Mettafy-க்காக எழுதப்பட்ட பொதுவான நலவாழ்வுத் தகவல் · மருத்துவ ஆலோசனை அல்ல';

  @override
  String get compSourceFallback => 'ஆதாரம்';

  @override
  String get compTopicDifficultDay => 'ஒரு கடினமான நாள்';

  @override
  String get compTopicDifficultDayOpener =>
      'இன்று வேலையில் எனக்கு ஒரு கடினமான நாள்.';

  @override
  String get compTopicSleep => 'தூக்கமின்மை';

  @override
  String get compTopicSleepOpener =>
      'எனக்குத் தூக்கம் வருவதில் சிரமமாக உள்ளது.';

  @override
  String get compTopicWorry => 'விடாத ஒரு கவலை';

  @override
  String get compTopicWorryOpener => 'என்னால் விட முடியாத ஒரு கவலை இருக்கிறது.';

  @override
  String get compTopicLow => 'மனம் சோர்வாக உள்ளது';

  @override
  String get compTopicLowOpener => 'என் மனம் சோர்வாக இருக்கிறது.';

  @override
  String get compTopicGood => 'ஏதோ நல்லது நடந்தது';

  @override
  String get compTopicGoodOpener => 'இன்று ஏதோ நல்லது நடந்தது.';

  @override
  String get compTopicUnsure => 'எங்கே தொடங்குவது என்று தெரியவில்லை';

  @override
  String get compTopicUnsureOpener =>
      'எங்கே தொடங்குவது என்று எனக்குத் தெரியவில்லை.';

  @override
  String get compPromptCantSwitchOff => 'இன்றிரவு என் மனம் அடங்கவில்லை';

  @override
  String get compPromptPlanTomorrow => 'நாளையைத் திட்டமிட உதவுங்கள்';

  @override
  String get compPromptFeelingLow => 'எனக்குக் கொஞ்சம் சோர்வாக இருக்கிறது';

  @override
  String get compPromptTellMore => 'இன்னும் சொல்லுங்கள்';

  @override
  String get compPromptGuideMe => 'எனக்கு வழிகாட்டுங்கள்';

  @override
  String get compPromptSomethingElse => 'வேறு ஏதாவது';

  @override
  String get compReflect1 =>
      'இன்றைய நாளைச் சில வார்த்தைகளில் எப்படி விவரிப்பீர்கள்?';

  @override
  String get compReflect2 =>
      'இன்றைய நாளிலிருந்து இன்னும் உங்கள் மனதில் இருக்கும் ஒரு விஷயம் என்ன?';

  @override
  String get compReflect3 =>
      'இப்படி உணரும் ஒரு நண்பரிடம் நீங்கள் என்ன சொல்வீர்கள்?';

  @override
  String get compReflect4 => 'நாளை உதவக்கூடிய ஒரு சிறிய விஷயம் என்ன?';

  @override
  String get compMoodTense => 'பதற்றம்';

  @override
  String get compMoodTired => 'களைப்பு';

  @override
  String get compMoodFlat => 'உணர்வற்ற நிலை';

  @override
  String get compMoodRestless => 'அமைதியின்மை';

  @override
  String get compMoodHopeful => 'நம்பிக்கை';

  @override
  String get compMoodCalm => 'அமைதி';

  @override
  String get compToday => 'இன்று';

  @override
  String get compYesterday => 'நேற்று';

  @override
  String get compConversationFallback => 'உரையாடல்';

  @override
  String get compVoiceIdleTitle => 'நீங்கள் தயாரானதும் தொடங்கலாம்';

  @override
  String get compVoiceIdleCaption =>
      'நீங்கள் சொல்ல நினைப்பதைக் கீழே தட்டச்சு செய்யுங்கள்.';

  @override
  String get compVoiceMicUnavailable => 'பேச்சு வசதி இன்னும் கிடைக்கவில்லை';

  @override
  String get compVoiceListeningTitle => 'கேட்கிறது';

  @override
  String get compVoiceListeningCaption => 'கேட்கிறது.';

  @override
  String get compVoiceProcessingTitle => 'யோசிக்கிறது';

  @override
  String get compVoiceProcessingCaption => 'ஒரு கணம்.';

  @override
  String get compVoiceMute => 'மைக்ரோஃபோனை முடக்கு';

  @override
  String get compVoiceSpeakingTitle => 'பேசுகிறது';

  @override
  String get compVoiceSpeakingCaption => 'பதில் இங்கே வசனங்களாகத் தோன்றும்.';

  @override
  String get compVoiceInterrupt => 'குறுக்கிட்டுப் பேசு';

  @override
  String get compVoiceMutedTitle => 'நீங்கள் முடக்கத்தில் இருக்கிறீர்கள்';

  @override
  String get compVoiceMutedCaption =>
      'துணையால் உங்களைக் கேட்க முடியாது. முடக்கத்தை நீக்க மைக்ரோஃபோனைத் தட்டுங்கள்.';

  @override
  String get compVoiceUnmute => 'மைக்ரோஃபோன் முடக்கத்தை நீக்கு';

  @override
  String get compVoiceErrorTitle => 'அது எனக்குச் சரியாகக் கேட்கவில்லை';

  @override
  String get compVoiceErrorCaption =>
      'ஆடியோவில் ஒரு சிக்கல் ஏற்பட்டது. எதுவும் இழக்கப்படவில்லை.';

  @override
  String get compVoiceTryAgain => 'மீண்டும் முயலுங்கள்';

  @override
  String get compVoiceDisconnectedTitle => 'இணைப்பு துண்டிக்கப்பட்டது';

  @override
  String get compVoiceDisconnectedCaption =>
      'இதுவரையிலான உங்கள் உரையாடல் சேமிக்கப்பட்டுள்ளது. மீண்டும் இணையலாம், அல்லது தட்டச்சு செய்து தொடரலாம்.';

  @override
  String get compVoiceReconnect => 'மீண்டும் இணை';

  @override
  String get compVoiceModeIdle => 'செயலற்றது';

  @override
  String get compVoiceModeListening => 'கேட்கிறது';

  @override
  String get compVoiceModeProcessing => 'செயலாக்குகிறது';

  @override
  String get compVoiceModeSpeaking => 'பேசுகிறது';

  @override
  String get compVoiceModeMuted => 'முடக்கப்பட்டது';

  @override
  String get compVoiceModeError => 'பிழை';

  @override
  String get compVoiceModeDisconnected => 'துண்டிக்கப்பட்டது';

  @override
  String get compVoiceTextOnlyNotice =>
      'பேச்சு வசதி இன்னும் இயக்கப்படவில்லை. நீங்கள் சொல்ல நினைப்பதைக் கீழே தட்டச்சு செய்யுங்கள்; பதில் வசனங்களாகத் தோன்றும்.';

  @override
  String get compVoiceGreeting =>
      'வணக்கம். நீங்கள் தயாரானதும் உங்கள் மனதில் இருப்பதைச் சொல்லுங்கள்.';

  @override
  String get compVoiceNeedsConsent =>
      'துணை AI-ஐப் பயன்படுத்த முதலில் உங்கள் அனுமதி தேவை. அனுமதிக்க, பதிலாகத் தட்டச்சு செய் என்பதைத் தட்டுங்கள்.';

  @override
  String get compVoiceNothingLost =>
      'எதுவும் இழக்கப்படவில்லை. சிறிது நேரத்தில் மீண்டும் முயலுங்கள்.';

  @override
  String get compSourceSheetTitle => 'ஆதாரம்';

  @override
  String get compExplainsTitle => 'துணை விளக்குகிறது, நோயறிதல் செய்வதில்லை';

  @override
  String get compExplainsBody =>
      'பதில்கள் அங்கீகரிக்கப்பட்ட ஆதாரங்களிலிருந்து எடுக்கப்பட்டு AI-ஆல் எழுதப்படுகின்றன. தகுதியான நிபுணர் மட்டுமே நோயறியவோ சிகிச்சையைப் பரிந்துரைக்கவோ முடியும்.';

  @override
  String get compUrgentHelp => 'அவசர உதவி';

  @override
  String compUrgentBody(String crisisLine) {
    return 'நீங்கள் பாதுகாப்பற்றதாக உணர்ந்தாலோ நெருக்கடியில் இருந்தாலோ, காத்திருக்க வேண்டியதில்லை. உள்ளூர் அவசர சேவைகளைத் தொடர்புகொள்ளுங்கள், அல்லது $crisisLine-ஐ அழையுங்கள். அவர்கள் இரவும் பகலும் இலவசமாக, ரகசியமாகப் பதிலளிப்பார்கள்.';
  }

  @override
  String get compUrgentAiNote =>
      'துணை ஒரு AI, அதனால் உங்களுக்கு உதவியை அனுப்ப முடியாது.';

  @override
  String get compOpenHelpNow => 'உடனடி உதவியைத் திற';

  @override
  String get compTalkToProfessional => 'நிபுணரிடம் பேசுங்கள்';

  @override
  String get compMenuTitle => 'உரையாடல்களும் தனியுரிமையும்';

  @override
  String get compPrivateConversation => 'தனிப்பட்ட உரையாடல்';

  @override
  String get compPrivateOn =>
      'இயக்கத்தில்: இந்த உரையாடல் சேமிக்கப்படாது, சுருக்கமும் வைக்கப்படாது.';

  @override
  String get compPrivateOff =>
      'அணைப்பில்: உங்கள் வரலாற்றில் சேமிக்கப்படும், உங்களுக்கு மட்டுமே தெரியும்.';

  @override
  String get compConversationHistory => 'உரையாடல் வரலாறு';

  @override
  String get compNewConversation => 'புதிய உரையாடல்';

  @override
  String get compEndSummarise => 'முடித்துச் சுருக்கு';

  @override
  String get compShownOnceDiscarded =>
      'ஒருமுறை காட்டப்பட்டு, பின் நீக்கப்படும்';

  @override
  String get compDeleteThisConversation => 'இந்த உரையாடலை நீக்கு';

  @override
  String get compConversationDeleted => 'உரையாடல் நீக்கப்பட்டது';

  @override
  String get compDeleteAllTitle => 'எல்லா உரையாடல்களையும் நீக்கவா?';

  @override
  String get compDeleteOneTitle => 'இந்த உரையாடலை நீக்கவா?';

  @override
  String get compDeleteAllBody =>
      'ஒவ்வொரு உரையாடலும் சுருக்கமும் உங்கள் கணக்கிலிருந்து உடனே நீக்கப்படும். இதைத் திரும்பப் பெற முடியாது.';

  @override
  String get compDeleteOneBody =>
      'செய்திகளும் சுருக்கமும் உங்கள் கணக்கிலிருந்து உடனே நீக்கப்படும். இதைத் திரும்பப் பெற முடியாது.';

  @override
  String get compDeleteAll => 'அனைத்தையும் நீக்கு';

  @override
  String get compDelete => 'நீக்கு';

  @override
  String get compStopSharing => 'சுருக்கத்தைப் பகிர்வதை நிறுத்து';

  @override
  String compShareWith(String name) {
    return 'சுருக்கத்தை $name உடன் பகிர்';
  }

  @override
  String get compYourProfessional => 'உங்கள் நிபுணர்';

  @override
  String get compSharedSubtitle =>
      'உங்கள் நிபுணர் இந்தச் சுருக்கத்தைப் பார்க்க முடியும், செய்திகளை அல்ல.';

  @override
  String get compShareSubtitle =>
      'சுருக்கம் மட்டுமே பகிரப்படும், செய்திகள் ஒருபோதும் பகிரப்படாது.';

  @override
  String get compShareNeedsSummary =>
      'சேமிக்கப்பட்ட சுருக்கத்தை மட்டுமே பகிர முடியும். முதலில் உரையாடலை முடித்துச் சுருக்குங்கள்.';

  @override
  String get compSharingStopped => 'பகிர்வு நிறுத்தப்பட்டது';

  @override
  String get compSummaryShared => 'சுருக்கம் பகிரப்பட்டது';

  @override
  String get compDeleteConversation => 'உரையாடலை நீக்கு';

  @override
  String get compPreviewStateTitle => 'துணை நிலை முன்னோட்டம்';

  @override
  String get compPrevIntro => 'அறிமுகம்';

  @override
  String get compPrevStreaming => 'பதில் வந்துகொண்டிருக்கிறது';

  @override
  String get compPrevStreamingDesc =>
      'தட்டச்சுப் புள்ளிகள், பின் வார்த்தைகள் வரும்';

  @override
  String get compPrevFailed => 'பதில் தோல்வி';

  @override
  String get compPrevFailedDesc =>
      'ஆஃப்லைன் அல்லது வழங்குநர் பிழை, மீண்டும் முயலும் வசதியுடன்';

  @override
  String get compPrevSafety => 'பாதுகாப்பு இடைத்திரை';

  @override
  String get compPrevSafetyDesc =>
      'ஒரு செய்தி பாதுகாப்புக் கவலையை எழுப்பும்போது காட்டப்படும்';

  @override
  String get compPrevNewDesc => 'பரிந்துரைக்கப்பட்ட தொடக்கங்களுடன் வெற்று சாட்';

  @override
  String get compPrevPrivateDesc => 'வரலாற்றில் சேமிக்கப்படாது';

  @override
  String get compPrevTopics => 'பரிந்துரைக்கப்பட்ட தலைப்புகள்';

  @override
  String get compPrevReflectDesc => '4 கேள்விகள்';

  @override
  String get compPrevSummaryDesc => 'சுருக்கம், செயல்பாடு, பரிந்துரை';

  @override
  String get compClose => 'மூடு';

  @override
  String get compOrbIntroLabel => 'துணை உருண்டை';

  @override
  String get compIntroTitle => 'உங்கள் துணையைச் சந்தியுங்கள்';

  @override
  String get compIntroBody =>
      'நீங்கள் மனம் விட்டு யோசிக்க உதவும் ஒரு AI. இது கேட்கிறது, கேட்டதைத் திருப்பிச் சொல்கிறது, சிறிய அடுத்த படிகளைப் பரிந்துரைக்கிறது.';

  @override
  String get compDiscAiLead => 'இது ஒரு AI, மருத்துவர் அல்ல.';

  @override
  String get compDiscAiBody =>
      'இதனால் நோயறியவோ, மருந்து பரிந்துரைக்கவோ, உங்கள் நிபுணரின் பராமரிப்புத் திட்டத்தை மாற்றவோ முடியாது.';

  @override
  String get compDiscPrivateLead =>
      'உரையாடல்கள் உங்களுக்கு மட்டுமே தனிப்பட்டவை.';

  @override
  String get compDiscPrivateBody =>
      'நீங்கள் விரும்பும்போது எதையும், அல்லது அனைத்தையும் நீக்கலாம்.';

  @override
  String get compDiscUrgentLead => 'விஷயங்கள் அவசரமாகத் தோன்றினால்,';

  @override
  String get compDiscUrgentBody =>
      'உடனே உதவக்கூடிய நபர்களிடம் இது உங்களை வழிநடத்தும்.';

  @override
  String get compStartTalking => 'பேசத் தொடங்கு';

  @override
  String get compUseVoice => 'பதிலாகக் குரலைப் பயன்படுத்து';

  @override
  String get compIntroConsent =>
      'தொடங்குவதன் மூலம், நீங்கள் எழுதுவதையோ சொல்வதையோ AI செயலாக்க அனுமதிக்கிறீர்கள். தனியுரிமை அமைப்புகளில் எப்போது வேண்டுமானாலும் இதை அணைக்கலாம்.';

  @override
  String get compStartConversation => 'உரையாடலைத் தொடங்குங்கள்';

  @override
  String get compWhatsOnMind => 'உங்கள் மனதில் என்ன இருக்கிறது?';

  @override
  String get compFollowGuide => 'அல்லது ஒரு வழிகாட்டியைப் பின்பற்றுங்கள்';

  @override
  String get compGuidedReflection => 'வழிகாட்டப்பட்ட சிந்தனை';

  @override
  String get compReflectMeta => '4 கேள்விகள் · 5 நிமி';

  @override
  String get compMoodCheckIn => 'மனநிலை செக்-இன்';

  @override
  String get compOneMin => '1 நிமி';

  @override
  String get compMoodQuestion => 'இப்போது எப்படி உணர்கிறீர்கள்?';

  @override
  String get compMoodWordsQuestion => 'பொருந்தும் சொற்கள் ஏதேனும்?';

  @override
  String get compMoodNoteLabel => 'விரும்பினால், ஒரு குறிப்பைச் சேருங்கள்';

  @override
  String get compMoodNoteHint => 'இதன் பின்னணி என்ன?';

  @override
  String get compMoodNoteHelper => 'இதை நீங்கள் மட்டுமே பார்க்க முடியும்.';

  @override
  String get compSaveCheckIn => 'செக்-இன் சேமி';

  @override
  String compMoodMessage(String mood) {
    return 'மனநிலை செக்-இன்: $mood.';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return 'மனநிலை செக்-இன்: $mood. பொருந்தும் சொற்கள்: $words.';
  }

  @override
  String get compCheckInSaved => 'செக்-இன் சேமிக்கப்பட்டது';

  @override
  String compReflectProgress(int current, int total) {
    return 'வழிகாட்டப்பட்ட சிந்தனை · $current / $total';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return 'கேள்வி $current / $total';
  }

  @override
  String get compFinish => 'முடி';

  @override
  String get compCompanion => 'துணை';

  @override
  String get compReflectNote =>
      'ஒரு வாக்கியமே போதும். சரியான பதில் என்று எதுவும் இல்லை.';

  @override
  String get compReflectHint => 'நீங்கள் விரும்பும் அளவுக்கு எழுதுங்கள்';

  @override
  String get compSayItInstead => 'பதிலாகச் சொல்லுங்கள்';

  @override
  String get compSkipThis => 'இதைத் தவிர்';

  @override
  String get compFinishReflection => 'சிந்தனையை முடி';

  @override
  String get compNextPrompt => 'அடுத்த கேள்வி';

  @override
  String get compSummaryPrivateBody =>
      'இந்தச் சுருக்கம் ஒருமுறை மட்டுமே காட்டப்படும், சேமிக்கப்படாது.';

  @override
  String get compSummaryWriting =>
      'சிறிய சுருக்கத்தை எழுதுகிறது. AI, Mettafy-யின் சொந்த சர்வரில் இயங்குவதால், இதற்கு ஒரு நிமிடம் வரை ஆகலாம்.';

  @override
  String get compSummaryErrorTitle => 'சுருக்கத்தை எழுத முடியவில்லை';

  @override
  String get compNothingToSummarise => 'சுருக்க இன்னும் எதுவும் இல்லை';

  @override
  String get compNothingToSummariseBody =>
      'முதலில் துணையிடம் சிறிது பேசுங்கள், பின் இங்கே திரும்பி வாருங்கள்.';

  @override
  String get compBackToConversation => 'உரையாடலுக்குத் திரும்பு';

  @override
  String get compThisConversation => 'இந்த உரையாடல்';

  @override
  String get compRecommendedNext => 'அடுத்துப் பரிந்துரைக்கப்படுவது';

  @override
  String compActivityLine(String title, int minutes) {
    return '$title · $minutes நிமி';
  }

  @override
  String compActivityLineReason(String title, int minutes, String reason) {
    return '$title · $minutes நிமி · $reason';
  }

  @override
  String compMinutes(int minutes) {
    return '$minutes நிமி';
  }

  @override
  String compMinutesReason(int minutes, String reason) {
    return '$minutes நிமி · $reason';
  }

  @override
  String compActivitySuggested(int minutes) {
    return '$minutes நிமி · உங்கள் துணை பரிந்துரைத்தது';
  }

  @override
  String get compTalkPersonTitle => 'ஒருவரிடம் பேசுவது உதவுமா?';

  @override
  String get compTalkPersonBody =>
      'இது திரும்பத் திரும்ப வந்தால், ஒரு உளவியலாளர் அல்லது ஆலோசகர் உங்களுடன் சேர்ந்து இதில் பணியாற்ற முடியும். துணையால் அதை ஈடுசெய்ய முடியாது.';

  @override
  String get compSeeProfessionals => 'நிபுணர்களைப் பாருங்கள்';

  @override
  String compSummaryLabelAi(String label) {
    return '$label. இந்த உரையாடலிலிருந்து AI எழுதியது.';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label. AI கிடைக்காததால் நிலையான வார்ப்புருவிலிருந்து எழுதப்பட்டது.';
  }

  @override
  String compLabelSentence(String label) {
    return '$label.';
  }

  @override
  String get compSummariesDisclaimer =>
      'சுருக்கங்கள் AI-ஆல் எழுதப்படுகின்றன. அவை மருத்துவ மதிப்பீடு அல்ல.';

  @override
  String get compSessionSummary => 'அமர்வுச் சுருக்கம்';

  @override
  String get compAutomaticSummary => 'தானியங்கிச் சுருக்கம்';

  @override
  String get compAiSummary => 'AI சுருக்கம்';

  @override
  String get compSaveToInsights => 'நுண்ணறிவுகளில் சேமி';

  @override
  String get compDone => 'முடிந்தது';

  @override
  String get compSavedToInsights => 'நுண்ணறிவுகளில் சேமிக்கப்பட்டது';

  @override
  String compIdentitySemantics(String title) {
    return '$title. AI, மருத்துவர் அல்ல.';
  }

  @override
  String get compOrbLabel => 'துணை உருண்டை';

  @override
  String get compPrivateAiNotClinician => 'தனிப்பட்டது · AI · மருத்துவர் அல்ல';

  @override
  String get compAiNotClinician => 'AI · மருத்துவர் அல்ல';

  @override
  String get compSources => 'ஆதாரங்கள்';

  @override
  String compSourceSemantics(String label) {
    return 'ஆதாரம்: $label. விவரங்களைத் திறக்கும்';
  }

  @override
  String get compNeedHelpTitle => 'இப்போதே உதவி தேவையா?';

  @override
  String compNeedHelpBody(String crisisLine) {
    return 'நீங்கள் பாதுகாப்பற்றதாக உணர்ந்தாலோ நெருக்கடியில் இருந்தாலோ, உள்ளூர் அவசர சேவைகளை அல்லது $crisisLine-ஐத் தொடர்புகொள்ளுங்கள். அவர்கள் இரவும் பகலும் பதிலளிப்பார்கள்.';
  }

  @override
  String get compSafetyQuestion =>
      'இப்போது நீங்கள் பாதுகாப்பாக இருக்கிறீர்களா?';

  @override
  String compSafetyBody(String crisisLine) {
    return 'இதை நீங்கள் தனியாகச் சமாளிக்க வேண்டியதில்லை. பயிற்சி பெற்ற ஒருவர் இப்போதே உங்களுடன் இலவசமாக, ரகசியமாகப் பேசலாம்: $crisisLine.';
  }

  @override
  String get compGetHelpNow => 'உடனடி உதவி பெறுங்கள்';

  @override
  String get compFindProfessional => 'நிபுணரைக் கண்டறியுங்கள்';

  @override
  String get compSafeForNow => 'இப்போதைக்கு நான் பாதுகாப்பாக இருக்கிறேன்';

  @override
  String get compPrivateNotSaved =>
      'தனிப்பட்ட உரையாடல் · வரலாற்றில் சேமிக்கப்படாது';

  @override
  String compPrivateToYou(String when) {
    return 'உங்களுக்கு மட்டும் · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String get compThinking => 'துணை யோசிக்கிறது';

  @override
  String get compAiRestingTitle => 'AI இப்போது ஓய்வில் உள்ளது';

  @override
  String get compAiRestingBody =>
      'அது AI அல்ல, ஒரு நிலையான பதில். உங்கள் செய்தி சேமிக்கப்பட்டுள்ளது. ஓரிரு நிமிடங்களில் மீண்டும் முயலுங்கள்.';

  @override
  String get compCouldNotReplyTitle => 'துணையால் பதிலளிக்க முடியவில்லை';

  @override
  String get compCouldNotReplyBody =>
      'உங்கள் செய்தி சேமிக்கப்பட்டுள்ளது. மீண்டும் முயலுங்கள், அல்லது பிறகு வாருங்கள்.';

  @override
  String get compRetry => 'மீண்டும் முயல்';

  @override
  String get compEmptyBody =>
      'தட்டச்சு செய்யுங்கள், அல்லது குரலைப் பயன்படுத்துங்கள். உதவியாக இருந்தால் கீழே ஒரு தொடக்கத்தைத் தேர்ந்தெடுங்கள்.';

  @override
  String get compSafetyFirst => 'முதலில் பாதுகாப்பு';

  @override
  String get compFixedReply => 'நிலையான பதில் · AI கிடைக்கவில்லை';

  @override
  String get compYouSaid => 'நீங்கள் சொன்னது';

  @override
  String get compCompanionSaid => 'துணை சொன்னது';

  @override
  String get compConsentTitle => 'உங்கள் செய்திகளை AI படிக்க அனுமதிக்கவா?';

  @override
  String get compConsentBody =>
      'நீங்கள் எழுதுவதை AI மூலம் செயலாக்க, துணைக்கு உங்கள் அனுமதி தேவை. இது Mettafy-யின் சொந்த சர்வரில் இயங்குகிறது, நோயறிதலுக்கு ஒருபோதும் பயன்படுத்தப்படாது, தனியுரிமை அமைப்புகளில் எப்போது வேண்டுமானாலும் இதை அணைக்கலாம்.';

  @override
  String get compSaving => 'சேமிக்கிறது…';

  @override
  String get compAllowContinue => 'அனுமதித்துத் தொடர்';

  @override
  String get compHelpNow => 'உடனடி உதவி';

  @override
  String get compMessageField => 'உங்கள் துணைக்குச் செய்தி அனுப்புங்கள்';

  @override
  String get compSwitchToVoice => 'குரலுக்கு மாறு';

  @override
  String get compShowWholeReply => 'முழுப் பதிலையும் காட்டு';

  @override
  String get compSend => 'அனுப்பு';

  @override
  String get compHistoryPrivacy =>
      'இவற்றை நீங்கள் மட்டுமே பார்க்க முடியும். ஒரு உரையாடலின் சுருக்கத்தைப் பகிர நீங்கள் தேர்ந்தெடுத்தால் மட்டுமே நிபுணர்கள் அதைப் பார்ப்பார்கள்.';

  @override
  String get compConvoActions => 'இந்த உரையாடலை நீக்கு அல்லது பகிர்';

  @override
  String get compNoConversations => 'உரையாடல்கள் இல்லை';

  @override
  String get compNoConversationsBody =>
      'நீங்கள் வைத்துக்கொள்ளும் உரையாடல்கள் இங்கே தோன்றும். தனிப்பட்ட உரையாடல்கள் ஒருபோதும் சேமிக்கப்படாது.';

  @override
  String get compAllDeleted => 'எல்லா உரையாடல்களும் நீக்கப்பட்டன';

  @override
  String get compDeleteAllConversations => 'எல்லா உரையாடல்களையும் நீக்கு';

  @override
  String get compNotSummarised => 'இன்னும் சுருக்கப்படவில்லை';

  @override
  String get compNotSummarisedBody =>
      'சிறிய சுருக்கத்தைச் சேர்க்க, உரையாடலைத் திறந்து முடித்துச் சுருக்கு என்பதைத் தேர்ந்தெடுங்கள்.';

  @override
  String get compContinueConversation => 'உரையாடலைத் தொடர்';

  @override
  String get compHistoryLoadError => 'உங்கள் உரையாடல்களை ஏற்ற முடியவில்லை';

  @override
  String get compCheckConnection =>
      'இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';

  @override
  String get compConversations => 'உரையாடல்கள்';

  @override
  String get compHistorySubtitle =>
      'நீங்கள் பேசியவற்றின் சுருக்கங்கள். நீங்கள் விரும்பும்போது எதையும் நீக்கலாம்.';

  @override
  String get compBackToChat => 'சாட்டுக்குத் திரும்பு';

  @override
  String get compVoicePreviewTitle => 'குரல் பயன்முறை முன்னோட்டம்';

  @override
  String get compPreviewVoiceModes => 'குரல் பயன்முறைகளை முன்னோட்டமிடு';

  @override
  String get compMinimiseVoice => 'குரலைச் சிறிதாக்கு';

  @override
  String get compVoiceSemantics => 'குரல். AI, மருத்துவர் அல்ல.';

  @override
  String get compVoice => 'குரல்';

  @override
  String get compCaptionsOn => 'வசனங்கள் இயக்கத்தில்';

  @override
  String get compCaptionsOff => 'வசனங்கள் அணைப்பில்';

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
    return 'உடனடி உதவி பெறுங்கள் · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => 'பதிலாகத் தட்டச்சு செய்';

  @override
  String get compEndVoice => 'குரல் உரையாடலை முடி';

  @override
  String get compTranscript => 'எழுத்துவடிவம்';

  @override
  String get compTranscriptNote =>
      'இந்த உரையாடலுடன் சேமிக்கப்பட்டது. ஆடியோ வைக்கப்படாது.';

  @override
  String get compYou => 'நீங்கள்';

  @override
  String get compTypeWhatYouWouldSay =>
      'நீங்கள் சொல்ல நினைப்பதைத் தட்டச்சு செய்யுங்கள்';

  @override
  String get compBackToHome => 'முகப்புக்குத் திரும்பு';

  @override
  String get compAiCompanion => 'AI துணை';

  @override
  String get compPreviewStates => 'துணை நிலைகளை முன்னோட்டமிடு';

  @override
  String get compAnAiNotClinician => 'ஒரு AI, மருத்துவர் அல்ல';

  @override
  String get compPanelBody =>
      'இது கேட்கிறது, சிறிய அடுத்த படிகளைப் பரிந்துரைக்கிறது. இதனால் நோயறியவோ, மருந்து பரிந்துரைக்கவோ, உங்கள் பராமரிப்புத் திட்டத்தை மாற்றவோ முடியாது. பதில்கள் அவற்றின் ஆதாரங்களைக் காட்டும்.';

  @override
  String get compGuides => 'வழிகாட்டிகள்';

  @override
  String get compSummaryOfConversation => 'இந்த உரையாடலின் AI சுருக்கம்';

  @override
  String get compSuggestedForYou => 'உங்களுக்குப் பரிந்துரைக்கப்பட்டவை';

  @override
  String get compPrivacy => 'தனியுரிமை';

  @override
  String get compPrivateShort =>
      'வரலாற்றில் சேமிக்கப்படாது, சுருக்கமும் வைக்கப்படாது.';

  @override
  String get compWellbeingDisclaimer =>
      'Mettafy நலவாழ்வுக்கு உதவுகிறது. இது நோயறிதல் செய்யாது.';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => 'இந்திய மொழிகள்';

  @override
  String get languageGlobalGroup => 'பிற மொழிகள்';

  @override
  String get languageCrisisTitle => 'அவசர உதவித் தகவல் உள்ளூரிலேயே இருக்கும்';

  @override
  String languageCrisisBody(String crisisLine) {
    return 'நீங்கள் எந்த மொழியைத் தேர்ந்தெடுத்தாலும், உடனடி உதவி எப்போதும் $crisisLine மற்றும் இந்தியாவின் அவசர சேவைகளைக் காட்டும்.';
  }

  @override
  String get languageAiTitle => 'துணை உங்கள் மொழியில் பேசும்';

  @override
  String get languageAiNote =>
      'நீங்கள் தேர்ந்தெடுக்கும் மொழியில் துணை பதிலளிக்கும். நாங்கள் இதை மேம்படுத்தும் வரை, சில பதில்கள் ஆங்கிலத்தை விட எளிமையாக இருக்கலாம்.';

  @override
  String get languageSaveFailed =>
      'இந்தச் சாதனத்தில் மாற்றப்பட்டது. உங்கள் கணக்கில் சேமிக்க முடியவில்லை; அடுத்த முறை மீண்டும் முயலும்.';

  @override
  String engageWelcomeDay(int day, int total) {
    return '$total-இல் நாள் $day';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return '$total-இல் $done முடிந்தது';
  }

  @override
  String get engageMilestoneThanks => 'நன்றி';

  @override
  String get engageRecapSee => 'உங்கள் நுண்ணறிவுகளைப் பாருங்கள்';

  @override
  String get engageProgrammes => 'திட்டங்கள்';

  @override
  String get engageProgrammesIntro =>
      'குறிப்பிட்ட சில நாட்களுக்கு, தினமும் சில நிமிடங்கள். உங்கள் வேகத்தில் செல்லுங்கள்: நீங்கள் தயாராகும் வரை ஒவ்வொரு நாளும் உங்களுக்காகக் காத்திருக்கும்.';

  @override
  String get engageProgrammesExploreBody =>
      'தூக்கம், அமைதி, மன அழுத்தத்துக்கான வழிகாட்டப்பட்ட நாட்கள்.';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return '$days நாட்கள் · தினமும் $minutes நிமி';
  }

  @override
  String get engageWhyCheck =>
      'உங்கள் சமீபத்திய நலவாழ்வு சோதனையின் அடிப்படையில் பரிந்துரைக்கப்பட்டது';

  @override
  String get engageWhyGoal => 'நீங்கள் தேர்ந்தெடுத்த இலக்குக்குப் பொருந்தும்';

  @override
  String get engageDraft => 'வரைவு · மருத்துவ மதிப்பாய்வில் உள்ளது';

  @override
  String get engageStart => 'திட்டத்தைத் தொடங்கு';

  @override
  String get engageContinue => 'தொடர்';

  @override
  String engageProgress(int done, int total) {
    return '$total நாட்களில் $done';
  }

  @override
  String engageDay(int n) {
    return 'நாள் $n';
  }

  @override
  String get engageDayOpens => 'முந்தைய நாளுக்குப் பிறகு திறக்கும்';

  @override
  String get engageOpenPractice => 'பயிற்சியைத் திற';

  @override
  String get engageReflectOn => 'சிந்திக்க';

  @override
  String engageMarkDone(int n) {
    return 'நாள் $n முடிந்ததாகக் குறி';
  }

  @override
  String engageDayDone(int n) {
    return 'நாள் $n முடிந்தது.';
  }

  @override
  String get engageFinished =>
      'முடிந்தது. உதவியதை உங்களுடன் வைத்துக்கொள்ளுங்கள்.';

  @override
  String get engageStartAgain => 'மீண்டும் தொடங்கு';

  @override
  String get engageLeave => 'இந்தத் திட்டத்தை நிறுத்து';

  @override
  String engageLeaveTitle(String title) {
    return '$title-ஐ நிறுத்தவா?';
  }

  @override
  String get engageLeaveBody =>
      'பிறகு மீண்டும் தொடங்கினால், இது நாள் 1-இலிருந்து தொடங்கும்.';

  @override
  String get engageLeaveYes => 'நிறுத்து';

  @override
  String engageSwitchTitle(String title) {
    return '$title-ஐத் தொடங்கவா?';
  }

  @override
  String engageSwitchBody(String current) {
    return 'இது $current-ஐ நிறுத்தும். ஒரு நேரத்தில் ஒரு திட்டம் என்றால் எளிதாக இருக்கும்.';
  }

  @override
  String get engageSwitchYes => 'இதைத் தொடங்கு';

  @override
  String get engageTodayInProgramme => 'உங்கள் திட்டத்தில் இன்று';

  @override
  String engageTry(String title) {
    return '$title-ஐ முயன்று பாருங்கள்';
  }

  @override
  String get engageNotNow => 'இப்போது வேண்டாம்';

  @override
  String get engageNoProgrammes => 'இன்னும் திட்டங்கள் இல்லை';

  @override
  String get engageNoProgrammesBody =>
      'மதிப்பாய்வு முடிந்ததும் புதிய திட்டங்கள் இங்கே தோன்றும்.';

  @override
  String homeGoodMorning(String name) {
    return 'காலை வணக்கம், $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'மதிய வணக்கம், $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'மாலை வணக்கம், $name';
  }

  @override
  String homeWelcomeName(String name) {
    return 'வரவேற்கிறோம், $name';
  }

  @override
  String get homeGoodMorningPlain => 'காலை வணக்கம்';

  @override
  String get homeGoodAfternoonPlain => 'மதிய வணக்கம்';

  @override
  String get homeGoodEveningPlain => 'மாலை வணக்கம்';

  @override
  String get homeWelcomePlain => 'வரவேற்கிறோம்';

  @override
  String get homeNotifications => 'அறிவிப்புகள்';

  @override
  String get homeYourProfile => 'உங்கள் சுயவிவரம்';

  @override
  String get homeWebSubtitleNew =>
      'சில சிறிய படிகள் Mettafy-ஐ உங்களுடையதாக்கும். எந்த வரிசையிலும் செய்யலாம்.';

  @override
  String get homeWebSubtitle =>
      'இன்று ஒரு செயல்பாடு மீதமுள்ளது, வியாழக்கிழமை ஆலோசனை உறுதியாகிவிட்டது.';

  @override
  String get homeDailyCheckIn => 'தினசரி செக்-இன்';

  @override
  String get homeContinueRoutine => 'வழக்கத்தைத் தொடருங்கள்';

  @override
  String get homePreviewStates => 'முகப்பு நிலைகளை முன்னோட்டமிடு';

  @override
  String get homePreviewState => 'முகப்பு நிலை முன்னோட்டம்';

  @override
  String get homeNotDiagnoseFooter =>
      'Mettafy நலவாழ்வுக்கு உதவுகிறது. இது நோயறிதல் செய்யாது.';

  @override
  String get homeSignInToContinue => 'தொடர உள்நுழையுங்கள்';

  @override
  String get homeLeadNewUser => 'புதிய பயனர்';

  @override
  String get homeLeadReturning => 'திரும்பி வந்த பயனர்';

  @override
  String get homeLeadIncomplete => 'முழுமையடையாத மதிப்பீடு';

  @override
  String get homeLeadCompleted => 'முடிந்த மதிப்பீடு';

  @override
  String get homeLeadAppointment => 'வரவிருக்கும் சந்திப்பு';

  @override
  String get homeLeadInactive => 'சமீபத்திய செயல்பாடு இல்லை';

  @override
  String get homeLeadReview => 'நிபுணர் ஆய்வு பரிந்துரைக்கப்படுகிறது';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return 'இந்த வாரம் $total-இல் $count செக்-இன்கள்';
  }

  @override
  String get homeOverviewEyebrowWide => 'நலவாழ்வுக் கண்ணோட்டம் · இந்த வாரம்';

  @override
  String get homeThisWeek => 'இந்த வாரம்';

  @override
  String get homeHeroTitle => 'அமைதியான மாலைகள்';

  @override
  String homeHeroBodyWide(int count, int days) {
    return 'கடந்த $days நாட்களில் $count நாட்கள் செக்-இன் செய்தீர்கள், இரண்டு வாரங்களுக்கு முன்பை விட இப்போது ஓய்வுக்குத் தயாராக உங்களுக்குக் குறைந்த நேரமே ஆகிறது.';
  }

  @override
  String homeHeroBody(int count, int days) {
    return 'கடந்த $days நாட்களில் $count நாட்கள் செக்-இன் செய்தீர்கள், ஓய்வுக்குத் தயாராக உங்களுக்குக் குறைந்த நேரமே ஆகிறது.';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$total-இல் $count';
  }

  @override
  String get homeStatCheckIns => 'செக்-இன்கள்';

  @override
  String homeMinutes(int minutes) {
    return '$minutes நிமி';
  }

  @override
  String get homeStatPractice => 'பயிற்சி';

  @override
  String get homeStatAverageSleep => 'சராசரி தூக்கம்';

  @override
  String get homeSeeInsights => 'நுண்ணறிவுகளைப் பாருங்கள்';

  @override
  String get homeFirstStepsTitle => 'இதை உங்களுடையதாக்க மூன்று சிறிய படிகள்';

  @override
  String get homeFirstStepsBody =>
      'எந்த வரிசையிலும் செய்யலாம், அல்லது பிறகு வரலாம்.';

  @override
  String get homeFirstStepAccount => 'உங்கள் கணக்கை உருவாக்குங்கள்';

  @override
  String get homeFirstStepCheck => 'நலவாழ்வுச் சோதனையைச் செய்யுங்கள்';

  @override
  String get homeFirstStepBreathing => 'மூச்சுப் பயிற்சியை முயலுங்கள்';

  @override
  String homeStepsDone(int done, int total) {
    return '$total-இல் $done படிகள் முடிந்தன';
  }

  @override
  String get homeResumeCheckTitle => 'உங்கள் நலவாழ்வுச் சோதனையைத் தொடருங்கள்';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return '$total-இல் $answered பதிலளிக்கப்பட்டது · சுமார் $minutes நிமி மீதம்';
  }

  @override
  String homeAnswered(int answered, int total) {
    return '$total-இல் $answered பதிலளிக்கப்பட்டது';
  }

  @override
  String get homeResumeCheckSaved =>
      'இதுவரை உங்கள் பதில்கள் உங்கள் கணக்கில் சேமிக்கப்பட்டுள்ளன.';

  @override
  String get homeResume => 'தொடர்';

  @override
  String get homeResultReadyTitle => 'உங்கள் நலவாழ்வுச் சோதனை முடிவு தயார்';

  @override
  String get homeCompletedToday => 'இன்று முடிந்தது';

  @override
  String get homeResultReadyBody =>
      'பெரும்பாலான பகுதிகள் வழக்கமான வரம்பில் உள்ளன. தூக்கம் மட்டும் சற்று கவனம் தேவைப்படுவதாகத் தெரிகிறது.';

  @override
  String get homeScreeningNotDiagnosis =>
      'இது ஒரு பரிசோதனை முடிவு, நோயறிதல் அல்ல.';

  @override
  String get homeViewResults => 'முடிவுகளைப் பாருங்கள்';

  @override
  String get homeNoCatchUpTitle => 'விட்டதைச் சரிகட்ட வேண்டியதில்லை';

  @override
  String get homeNoCatchUpBody =>
      'சிறிது காலமாகிவிட்டது, அது பரவாயில்லை. எதுவும் இழக்கப்படவில்லை. ஒரே ஒரு நிமிடத்தில் தொடங்குங்கள்.';

  @override
  String get homeOneMinuteReset => 'ஒரு நிமிட மீட்டமைப்பு';

  @override
  String get homeLighterPlan => 'இலகுவான திட்டம்';

  @override
  String get homeLighterPlanToast => 'இன்று ஒரே ஒரு சிறிய செயல்பாடு மட்டும்';

  @override
  String get homeReviewTitle => 'ஒரு நிபுணரின் பார்வை உதவலாம்';

  @override
  String get homeReviewBody =>
      'உங்கள் சமீபத்திய பரிசோதனை, தகுதியான நிபுணர் ஒருவரிடம் பேசுவது பயனுள்ளதாக இருக்கலாம் எனக் காட்டுகிறது. இது ஒரு பரிந்துரை, நோயறிதல் அல்ல.';

  @override
  String get homeFindProfessional => 'நிபுணரைக் கண்டறியுங்கள்';

  @override
  String get homeNotNow => 'இப்போது வேண்டாம்';

  @override
  String get homeToday => 'இன்று';

  @override
  String get homeTomorrow => 'நாளை';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days நாட்களில்',
      one: '1 நாளில்',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return 'சந்திப்பு · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return 'வீடியோ ஆலோசனை · $minutes நிமி';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · வீடியோ, $minutes நிமி';
  }

  @override
  String get homeDetails => 'விவரங்கள்';

  @override
  String get homeReschedule => 'நேரத்தை மாற்று';

  @override
  String get homeJoinOpens => 'தொடங்குவதற்கு 10 நிமிடங்கள் முன் இணையலாம்.';

  @override
  String get homeAppointmentsEyebrow => 'சந்திப்புகள்';

  @override
  String get homeNothingBooked => 'எதுவும் முன்பதிவு செய்யப்படவில்லை';

  @override
  String get homeNothingBookedBody =>
      'யாரிடமாவது பேச விரும்பும்போது, இங்கே ஒரு நேரத்தைக் கண்டறியலாம்.';

  @override
  String get homeMoodQuestion => 'இப்போது எப்படி இருக்கிறீர்கள்?';

  @override
  String get homeTapToCheckIn => 'செக்-இன் செய்ய தட்டுங்கள்';

  @override
  String homeCheckInSavedMood(String mood) {
    return 'செக்-இன் சேமிக்கப்பட்டது · $mood';
  }

  @override
  String get homeAddDetail => 'விவரம் சேர்';

  @override
  String get homeRoutineLoadError => 'உங்கள் வழக்கம் ஏற்றப்படவில்லை';

  @override
  String get homeDailyPlan => 'தினசரி செயல்பாட்டுத் திட்டம்';

  @override
  String get homeTodaysRoutine => 'இன்றைய வழக்கம்';

  @override
  String homeDoneCount(int done, int total) {
    return '$total-இல் $done முடிந்தது';
  }

  @override
  String get homeSeeAll => 'அனைத்தையும் பார்';

  @override
  String get homeNothingPlanned =>
      'இன்று எதுவும் திட்டமிடப்படவில்லை. ஓய்வும் முக்கியம்தான்.';

  @override
  String homeRoutineMeta(String slot, int minutes) {
    return '$slot · $minutes நிமி';
  }

  @override
  String homeRoutineMetaWeb(String slot, int minutes, String category) {
    return '$slot · $minutes நிமி · $category';
  }

  @override
  String homeRoutineRowLabel(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String homeRoutineSkipped(String meta) {
    return '$meta · தவிர்க்கப்பட்டது';
  }

  @override
  String get homeReplaceOrSkip => 'மாற்று அல்லது தவிர்';

  @override
  String get homeNotTodayTitle => 'இன்று வேண்டாமா?';

  @override
  String get homeSwapShorter => 'இன்னும் சிறியதாக மாற்றுங்கள்';

  @override
  String get homeSwappedToast =>
      '3 நிமிட நிலைப்படுத்தல் பயிற்சியாக மாற்றப்பட்டது';

  @override
  String get homeSkipKeepWeek => 'இன்றைக்குத் தவிருங்கள்';

  @override
  String get homeSkippedToast => 'தவிர்க்கப்பட்டது. இது முற்றிலும் பரவாயில்லை.';

  @override
  String get homeTalkItThrough => 'பேசித் தெளிவடையுங்கள்';

  @override
  String get homeTalkPrompt => 'இதைப் பற்றிப் பேச விரும்புகிறீர்களா?';

  @override
  String get homeAiCompanion => 'AI துணை';

  @override
  String get homeHumanSupport => 'மனித உதவி';

  @override
  String get homeAiNotClinician => 'AI · மருத்துவர் அல்ல';

  @override
  String get homeCompanionPrompt =>
      'மனதில் எது இருந்தாலும், அதைப் பற்றி இங்கே உங்கள் சொந்த வார்த்தைகளில் பேசலாம்.';

  @override
  String get homeContinueConversation => 'உரையாடலைத் தொடருங்கள்';

  @override
  String get homeTalkByVoice => 'குரலில் பேசுங்கள்';

  @override
  String get homeMoodWeekFew =>
      'உங்கள் வாரம் எப்படி அமைகிறது என்று பார்க்க, இன்னும் சில நாட்கள் செக்-இன் செய்யுங்கள்.';

  @override
  String get homeMoodWeekSteady =>
      'நீங்கள் செக்-இன் செய்த நாட்களில் சீராக இருந்தது.';

  @override
  String homeMoodWeekRange(String low, String high) {
    return '$low அன்று மிகக் குறைவு, $high அன்று மிக அதிகம்.';
  }

  @override
  String get homeMoodMonthFew =>
      'இன்னும் சில வாரச் செக்-இன்கள் உங்கள் போக்கைக் காட்டும்.';

  @override
  String get homeMoodMonthUp => 'கடந்த சில வாரங்களில் மெல்லிய முன்னேற்றம்.';

  @override
  String get homeMoodMonthDown =>
      'சில வாரங்களுக்கு முன்பை விடச் சற்றுக் குறைவு.';

  @override
  String get homeMoodMonthSteady => 'கடந்த சில வாரங்களில் ஓரளவு சீராக உள்ளது.';

  @override
  String get homeMoodThisWeek => 'இந்த வார மனநிலை';

  @override
  String get homeMoodThisMonth => 'இந்த மாத மனநிலை';

  @override
  String get homeRangeWeek => 'வாரம்';

  @override
  String get homeRangeMonth => 'மாதம்';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title. $summary';
  }

  @override
  String get homeAssessmentSummary => 'மதிப்பீட்டுச் சுருக்கம்';

  @override
  String get homeMoodCheckTypical => 'மனநிலைச் சோதனை · வழக்கமான வரம்பு';

  @override
  String get homeTodayScreening => 'இன்று · இது ஒரு பரிசோதனை, நோயறிதல் அல்ல';

  @override
  String get homeResultTypicalLabel =>
      'முடிவு வரம்பின் வழக்கமான பகுதியில் உள்ளது';

  @override
  String get homeWellbeingCheck => 'நலவாழ்வுச் சோதனை';

  @override
  String get homeSleepThisWeek => 'இந்த வாரத் தூக்கம்';

  @override
  String get homeSleep => 'தூக்கம்';

  @override
  String get homeAverage => 'சராசரி';

  @override
  String homeSleepChartLabel(String average) {
    return 'உங்கள் செக்-இன்களின்படி இந்த வாரம் ஒவ்வொரு இரவின் தூக்கம். சராசரி $average.';
  }

  @override
  String homeSleepLongest(String day) {
    return 'உங்கள் செக்-இன் பதில்களின்படி, $day அன்று மிக அதிகம்.';
  }

  @override
  String get homeSleepEmpty =>
      'உங்கள் இரவுகளை இங்கே பார்க்க, செக்-இன்னில் தூக்கம் பற்றிய கேள்விக்குப் பதிலளியுங்கள்.';

  @override
  String get homeSupportTitle => 'நீங்கள் விரும்பும்போது உதவி';

  @override
  String get homeSupportBody =>
      'இந்த வாரம் நேரம் உள்ள மனநல மருத்துவர்கள், உளவியலாளர்கள், ஆலோசகர்கள்.';

  @override
  String get homeNeedHelpNow => 'இப்போதே உதவி தேவையா?';

  @override
  String homeContactEmergency(String crisisLine) {
    return 'உள்ளூர் அவசர சேவைகளை அல்லது $crisisLine-ஐத் தொடர்புகொள்ளுங்கள்.';
  }

  @override
  String get homeEyebrow => 'முகப்பு';

  @override
  String get homeCheckInSubtitle =>
      'நீங்கள் எப்படி இருக்கிறீர்கள் என்பதைக் கவனிக்க ஒரு நிமிடம். மனநிலை மட்டுமே தேவை; மற்றவை விருப்பத்துக்குரியவை.';

  @override
  String get homeCancel => 'ரத்துசெய்';

  @override
  String get homeSaveCheckIn => 'செக்-இன் சேமி';

  @override
  String get homeScaleEnergyQuestion => 'உங்கள் ஆற்றல் எப்படி உள்ளது?';

  @override
  String get homeEnergyLow => 'குறைவு';

  @override
  String get homeEnergySteady => 'சீராக';

  @override
  String get homeEnergyHigh => 'அதிகம்';

  @override
  String get homeScaleSleepQuestion => 'நேற்றிரவு எப்படித் தூங்கினீர்கள்?';

  @override
  String get homeSleepPoorly => 'மோசமாக';

  @override
  String get homeSleepLightly => 'லேசாக';

  @override
  String get homeSleepOkay => 'பரவாயில்லை';

  @override
  String get homeSleepWell => 'நன்றாக';

  @override
  String get homeScaleStressQuestion =>
      'இன்று எவ்வளவு மன அழுத்தத்தை உணர்ந்தீர்கள்?';

  @override
  String get homeStressVeryLittle => 'மிகக் குறைவு';

  @override
  String get homeStressSome => 'ஓரளவு';

  @override
  String get homeStressQuiteALot => 'நிறைய';

  @override
  String get homeChooseOne => 'ஒன்றைத் தேர்ந்தெடுங்கள்';

  @override
  String get homeOptional => 'விருப்பத்துக்குரியது';

  @override
  String get homeNoteLabel =>
      'நினைவில் வைக்க விரும்புவது ஏதேனும்? (விருப்பத்துக்குரியது)';

  @override
  String get homeNoteHint => 'இன்றைய நாள் பற்றி ஒரு சொல் அல்லது சில வரிகள்';

  @override
  String get homeNoteHelper =>
      'இந்தக் குறிப்பை நீங்கள் மட்டுமே பார்க்க முடியும்.';

  @override
  String get homeCheckInPrivacy =>
      'செக்-இன்கள் காலப்போக்கில் உங்கள் போக்குகளைக் கவனிக்க உதவுகின்றன. அவை உங்களுக்கு மட்டுமே தெரியும், அவை நோயறிதல் அல்ல. விரும்பாத எதையும் தவிர்க்கலாம்.';

  @override
  String get homeSupportSheetTitle =>
      'இதை நீங்கள் தனியாக எதிர்கொள்ள வேண்டியதில்லை';

  @override
  String get homeSupportSheetBody =>
      'உங்கள் செக்-இன் சேமிக்கப்பட்டது. நீங்கள் எழுதியது மிகவும் கடினமானதாகத் தெரிகிறது. உங்களுக்கே தீங்கு செய்யும் எண்ணங்களின்படி நீங்கள் செயல்படக்கூடும் என்றாலோ, இப்போது நீங்கள் பாதுகாப்பாக இல்லை என்றாலோ, தயவுசெய்து இப்போதே யாரிடமாவது பேசுங்கள்.';

  @override
  String get homeCall => 'அழை';

  @override
  String get homeMoreHelp => 'இப்போதே உதவி பெற மேலும் வழிகள்';

  @override
  String get homeBackToHome => 'முகப்புக்குத் திரும்பு';

  @override
  String get homeNotEmergency =>
      'Mettafy ஒரு அவசர சேவை அல்ல, செக்-இன்களைக் கண்காணிப்பதும் இல்லை.';

  @override
  String get homeConnectionError =>
      'இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';

  @override
  String get homeMarkAllRead => 'அனைத்தையும் படித்ததாகக் குறி';

  @override
  String get homeNotificationSettings => 'அறிவிப்பு அமைப்புகள்';

  @override
  String get homeNotificationsNew => 'புதியவை';

  @override
  String get homeNotificationsEarlier => 'முன்னர்';

  @override
  String get homeAllCaughtUpSentence =>
      'நீங்கள் அனைத்தையும் பார்த்துவிட்டீர்கள்.';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'நீங்கள் கடைசியாகப் பார்த்ததிலிருந்து $count புதியவை.',
      one: 'நீங்கள் கடைசியாகப் பார்த்ததிலிருந்து 1 புதியது.',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title. $body. $when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return 'படிக்கப்படாதது. $title. $body. $when';
  }

  @override
  String get homeNotificationPrivacy =>
      'அறிவிப்புகள் உங்கள் பூட்டுத் திரையில் முடிவுகள், நிபுணர் பெயர்கள் அல்லது உரையாடல் உரையை ஒருபோதும் காட்டாது.';

  @override
  String get homeFilterAll => 'அனைத்தும்';

  @override
  String get homeFilterUnread => 'படிக்காதவை';

  @override
  String homeFilterUnreadCount(int count) {
    return 'படிக்காதவை · $count';
  }

  @override
  String get homeAllCaughtUp => 'நீங்கள் அனைத்தையும் பார்த்துவிட்டீர்கள்';

  @override
  String get homeAllCaughtUpBody =>
      'புதிய நினைவூட்டல்களும் தகவல்களும் இங்கே தோன்றும்.';

  @override
  String get homeNothingHereYet => 'இங்கே இன்னும் எதுவும் இல்லை';

  @override
  String get homeNothingHereYetBody =>
      'நினைவூட்டல்கள், சந்திப்புத் தகவல்கள், உங்கள் வாராந்திர மதிப்பாய்வு இங்கே தோன்றும்.';

  @override
  String get homeShowAll => 'அனைத்தையும் காட்டு';

  @override
  String get homeNotificationsLoadError =>
      'உங்கள் அறிவிப்புகளை ஏற்ற முடியவில்லை';

  @override
  String get homeJustNow => 'இப்போதுதான்';

  @override
  String homeMinutesAgo(int minutes) {
    return '$minutes நிமி முன்';
  }

  @override
  String homeHoursAgo(int hours) {
    return '$hours மணி முன்';
  }

  @override
  String get homeYesterday => 'நேற்று';

  @override
  String get homeSkyNoteWaiting =>
      'நேற்று இரவு நீங்கள் உங்களுக்காக எழுதிய குறிப்பு கீழே காத்திருக்கிறது.';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes நிமிடங்கள்',
      one: '1 நிமிடம்',
    );
    return 'இந்த வாரம் $_temp0 பயிற்சி. ஒவ்வொன்றும் சேர்ந்துகொண்டே வருகிறது.';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நாட்கள்',
      one: '1 நாள்',
    );
    return 'இந்த வாரம் $_temp0 செக்-இன் செய்தீர்கள்.';
  }

  @override
  String get homeSkyFresh => 'இன்று ஒரு சிறிய அடி போதும்.';

  @override
  String get homeSkyCaredToday =>
      'இன்று உங்களுக்காக ஏற்கனவே நேரம் ஒதுக்கிவிட்டீர்கள்.';

  @override
  String get homeMoodReplyLow =>
      'சொன்னதற்கு நன்றி. இன்றைய நாளைச் சிறியதாகவும் மென்மையாகவும் வைத்துக்கொள்வோம்.';

  @override
  String get homeMoodReplyOkay =>
      'செக்-இன் செய்ததற்கு நன்றி. உங்களுக்காக நிதானமான ஒன்று இதோ.';

  @override
  String get homeMoodReplyHigh =>
      'அருமை. அந்த உணர்வு இன்னும் நீடிக்க உதவுவோம்.';

  @override
  String get homeSupportStripTitle => 'யாரிடமாவது பேச வேண்டுமா?';

  @override
  String get homeSupportStripBody =>
      'இலவசமான, ரகசியமான உதவி எப்போதும் கிடைக்கும்.';

  @override
  String get homeSupportStripAction => 'உதவி';

  @override
  String get homeMomentEyebrow => 'இன்றைய உங்கள் தருணம்';

  @override
  String get homeMomentWhyLow =>
      'மனம் கனமாக இருக்கும்போது, சிறியதாகவும் நிதானமாகவும். இதில் சரி தவறு எதுவும் இல்லை.';

  @override
  String get homeMomentWhyHigh =>
      'நின்று கவனிக்கும்போது நல்ல தருணங்கள் நீண்ட நேரம் நிலைக்கும்.';

  @override
  String get homeMomentDone =>
      'இன்றைக்கு முடிந்தது. இன்னும் ஏதாவது செய்தால் அது கூடுதல் பரிசு.';

  @override
  String get homeMomentBegin => 'தொடங்குங்கள்';

  @override
  String get homeMomentOtherIdeas => 'மேலும் யோசனைகள்';

  @override
  String get homeMomentFewerIdeas => 'குறைவான யோசனைகள்';

  @override
  String get homeMomentOrIfYouPrefer => 'அல்லது, நீங்கள் விரும்பினால்';

  @override
  String get homeMomentAllDone =>
      'இன்றைய திட்டம் முடிந்தது. இன்னும் ஏதாவது செய்தால் அது கூடுதல் பரிசு.';

  @override
  String get homeMomentExplore => 'பயிற்சிகளைப் பாருங்கள்';

  @override
  String get homeSkyTitle => 'உங்கள் வானம்';

  @override
  String get homeSkyStay => 'நட்சத்திரங்கள் நிலைத்திருக்கும். எப்போதும்.';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'இதுவரை அக்கறையின் $count தருணங்கள்',
      one: 'இதுவரை அக்கறையின் 1 தருணம்',
      zero: 'உங்கள் முதல் நட்சத்திரம் ஒரு தருணம் தொலைவில்',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return 'ஒவ்வொரு பயிற்சியும் செக்-இன்னும் ஒரு நட்சத்திரத்தைச் சேர்க்கிறது. $next நட்சத்திரங்கள் ஆனதும் புதிய நட்சத்திரக் கூட்டம் உருவாகும்.';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நட்சத்திரங்கள்',
      one: '1 நட்சத்திரம்',
    );
    return '$_temp0, அக்கறையின் ஒவ்வொரு தருணத்துக்கும் ஒன்று';
  }

  @override
  String get homeFollowEyebrow => 'முன்பு பேசியதைத் தொடர்ந்து';

  @override
  String get homeFollowBetter => 'நினைத்ததை விட நன்றாக இருந்தது';

  @override
  String get homeFollowStill => 'இன்னும் மனதில் இருக்கிறது';

  @override
  String get homeFollowTalk => 'இதைப் பற்றிப் பேசலாம்';

  @override
  String get homeFollowBetterReply =>
      'பயந்ததை விட நன்றாக நடந்ததில் மகிழ்ச்சி. அடுத்த முறைக்கு நினைவில் வைத்துக்கொள்ளலாம்.';

  @override
  String get homeFollowStillReply =>
      'பரவாயில்லை. சில நிமிடங்கள் அதை ஒதுக்கி வைப்பது உதவலாம், அல்லது நாம் அதைப் பற்றிப் பேசலாம்.';

  @override
  String get homePatternEyebrow => 'உங்கள் போக்கு உருவாகிக்கொண்டிருக்கிறது';

  @override
  String get homePatternBadge => 'உங்களுக்கு எது அதிகம் உதவுகிறது · விரைவில்';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count செக்-இன்கள்',
      one: 'ஒரு செக்-இன்',
    );
    return 'இன்னும் $_temp0 செய்தால் உங்கள் முதல் போக்கு இங்கே தெரியும், எந்தப் பயிற்சி உங்கள் மாலைகளை இதமாக்குகிறது என்பது போல.';
  }

  @override
  String get homePatternReadyTitle => 'உங்கள் முதல் போக்கு தயார்';

  @override
  String get homePatternReadyBody =>
      'உங்கள் சொந்த செக்-இன்களிலிருந்து, உங்கள் நாட்களை வழக்கமாக எது இதமாக்குகிறது என்று பாருங்கள்.';

  @override
  String get homeThoughtEyebrow => 'இன்றைய சிந்தனை';

  @override
  String get homeThoughtAnother => 'இன்னொரு சிந்தனை';

  @override
  String get homeThought1Head => 'பெயர் சொன்னால், கையாள்வது எளிது.';

  @override
  String get homeThought1Body =>
      'ஒரு உணர்வை வார்த்தைகளில் சொன்னால் அது கொஞ்சம் சிறியதாகத் தோன்றலாம்.';

  @override
  String get homeThought2Head => 'ஓய்வும் வேலையின் ஒரு பகுதிதான்.';

  @override
  String get homeThought2Body =>
      'இப்போது சற்று நிற்பதுதான் பிறகு தொடர்ந்து செல்ல உதவுகிறது.';

  @override
  String get homeThought3Head =>
      'உங்கள் மூச்சு எப்போதும் உங்களுடனேயே இருக்கிறது.';

  @override
  String get homeThought3Body =>
      'மெதுவாக மூச்சை வெளியே விடுவது உடலை அமைதிப்படுத்த உதவும்.';

  @override
  String get homeThought4Head => 'சிறியதும் கணக்கில் சேரும்.';

  @override
  String get homeThought4Body => 'உங்களுக்காக இரண்டு நிமிட அன்பும் அன்புதான்.';

  @override
  String get homeThought5Head => 'உணர்வுகள் விருந்தினர்கள்.';

  @override
  String get homeThought5Body =>
      'அவை வருகின்றன, சிறிது நேரம் தங்குகின்றன, பிறகு கடந்து செல்கின்றன.';

  @override
  String get homeThought6Head => 'உங்களுக்கு நீங்களே நண்பராக இருங்கள்.';

  @override
  String get homeThought6Body =>
      'உங்களைப் போன்ற நாளைக் கடந்த ஒரு நண்பரிடம் என்ன சொல்வீர்கள்? அதையே உங்களிடம் சொல்லிப் பாருங்கள்.';

  @override
  String get homeThought7Head => 'ஒரு நல்ல விஷயத்தைக் கவனியுங்கள்.';

  @override
  String get homeThought7Body =>
      'அது பெரிதாக இருக்க வேண்டியதில்லை. ஒரு சூடான கோப்பை, ஒரு அன்பான வார்த்தை, கொஞ்சம் வானம்.';

  @override
  String get homeNoteEyebrowWrite => 'நாளைய உங்களுக்கு ஒரு குறிப்பு';

  @override
  String get homeNoteEyebrowRead => 'நேற்றிரவு எழுதிய ஒரு குறிப்பு';

  @override
  String get homeNotePrompt => 'காலைக்காக ஒரு அன்பான வரியை எழுதி வையுங்கள்';

  @override
  String get homeTomorrowNoteHint =>
      'இன்றைய நாளை நீங்கள் சமாளித்துவிட்டீர்கள். மெதுவாகச் செல்லுங்கள்.';

  @override
  String get homeNoteSave => 'நாளைக்காக வைத்திருங்கள்';

  @override
  String get homeNoteSaved =>
      'சேமிக்கப்பட்டது. நீங்கள் எழும்போது இது உங்களுக்காகக் காத்திருக்கும்.';

  @override
  String get homeNoteChange => 'புதிதாக எழுதுங்கள்';

  @override
  String homeNoteWritten(String time) {
    return 'நீங்கள் $time மணிக்கு எழுதியது';
  }

  @override
  String get homeNoteNotSaved =>
      'உங்கள் குறிப்பு சேமிக்கப்படவில்லை. மீண்டும் முயலுங்கள்.';

  @override
  String get homeRhythmTitle => 'மென்மையான செக்-இன் எப்போது வேண்டும்?';

  @override
  String get homeRhythmBody =>
      'நீங்கள் தேர்ந்தெடுக்கும் நேரங்களில் மட்டும், நாளுக்கு இரண்டு முறைக்கு மேல் ஒருபோதும் இல்லை. அமைப்புகளில் எப்போது வேண்டுமானாலும் மாற்றலாம்.';

  @override
  String get homeRhythmMornings => 'காலை';

  @override
  String get homeRhythmEvenings => 'மாலை';

  @override
  String get homeRhythmBoth => 'இரண்டும்';

  @override
  String get homeRhythmNotNow => 'இப்போது வேண்டாம்';

  @override
  String get homeRhythmSaved =>
      'முடிந்தது. நேரங்களை அமைப்புகளில் எப்போது வேண்டுமானாலும் மாற்றலாம்.';

  @override
  String get homeRhythmOff =>
      'செக்-இன்கள் இல்லை. நீங்கள் எப்போது திறந்தாலும் Mettafy இங்கே இருக்கும்.';

  @override
  String homeCompany(int count) {
    return 'கடந்த ஒரு மணி நேரத்தில் $count பேர் Mettafy உடன் அமைதியான ஒரு தருணத்தைச் செலவிட்டனர்';
  }

  @override
  String get homeWeekMoodDays => 'நீங்கள் செக்-இன் செய்த நாட்களின் மனநிலை';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day: $mood';
  }

  @override
  String get homeWeekNoCheckIn => 'செக்-இன் இல்லை';

  @override
  String homeTomorrowEyebrow(String day) {
    return 'நாளை · $day';
  }

  @override
  String get homeTomorrowWaits =>
      'நீங்கள் தயாராகும் போதெல்லாம் இது இங்கேயே இருக்கும்.';

  @override
  String get insRangeWeek => 'வாரம்';

  @override
  String get insRangeMonth => 'மாதம்';

  @override
  String get insRangeQuarter => '3 மாதங்கள்';

  @override
  String get insRangeWeekPhrase => 'இந்த வாரம்';

  @override
  String get insRangeMonthPhrase => 'கடந்த நான்கு வாரங்கள்';

  @override
  String get insRangeQuarterPhrase => 'கடந்த மூன்று மாதங்கள்';

  @override
  String insPeriod(String start, String end) {
    return '$start முதல் $end வரை';
  }

  @override
  String get insMetricMood => 'மனநிலை';

  @override
  String get insMetricSleep => 'தூக்கம்';

  @override
  String get insMetricStress => 'மன அழுத்தம்';

  @override
  String get insMetricEnergy => 'ஆற்றல்';

  @override
  String get insMetricPractice => 'பயிற்சி';

  @override
  String get insMetricCheckins => 'செக்-இன்கள்';

  @override
  String get insLegendMood => 'மனநிலை, சுய மதிப்பீடு';

  @override
  String get insLegendSleep => 'தூக்கம், மணிநேரம் (மதிப்பீடு)';

  @override
  String get insLegendStress => 'மன அழுத்தம், சுய மதிப்பீடு';

  @override
  String get insLegendEnergy => 'ஆற்றல், சுய மதிப்பீடு';

  @override
  String get insLegendPractice => 'பயிற்சி, நிமிடங்கள்';

  @override
  String get insLegendCheckins => 'செக்-இன்கள்';

  @override
  String insMinutes(int count) {
    return '$count நிமி';
  }

  @override
  String get insCheckedIn => 'செக்-இன் செய்யப்பட்டது';

  @override
  String get insNoCheckIn => 'செக்-இன் இல்லை';

  @override
  String insDaysOfTotal(int count, int total) {
    return '$total-இல் $count நாட்கள்';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$total-இல் $count';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return '$hours மணி $minutes நிமி';
  }

  @override
  String get insYouAddedNote => 'நீங்கள் ஒரு குறிப்பைச் சேர்த்தீர்கள்.';

  @override
  String get insUsualForming =>
      'உங்கள் வழக்கமான வரம்பு இன்னும் உருவாகி வருகிறது.';

  @override
  String insUsualClose(String value) {
    return 'உங்கள் வழக்கத்துக்கு அருகில் ($value).';
  }

  @override
  String insUsualLower(String value) {
    return 'உங்கள் வழக்கத்தை விடச் சற்றுக் குறைவு ($value).';
  }

  @override
  String insUsualHigher(String value) {
    return 'உங்கள் வழக்கத்தை விடச் சற்று அதிகம் ($value).';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric: $range பதிவுகள் இல்லை.';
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
    return '$range $metric. மிகக் குறைவு $low ($lowDay), மிக அதிகம் $high ($highDay). $baseline';
  }

  @override
  String insChartEvent(String day, String note) {
    return '$day, $note';
  }

  @override
  String insChartWithMarkers(String summary, String markers) {
    return '$summary குறிக்கப்பட்டவை: $markers';
  }

  @override
  String get insSeeTrend => 'போக்கைப் பாருங்கள்';

  @override
  String get insFindProfessional => 'நிபுணரைக் கண்டறியுங்கள்';

  @override
  String get insSignInToContinue => 'தொடர உள்நுழையுங்கள்';

  @override
  String get insStateReady => 'தரவுடன் கண்ணோட்டம்';

  @override
  String get insStateLoading => 'ஏற்றுகிறது';

  @override
  String get insStateEmpty => 'காலி · இன்னும் செக்-இன்கள் இல்லை';

  @override
  String get insStateInsufficient =>
      'அடிப்படை உருவாகிறது · 3-க்கும் குறைவான செக்-இன்கள்';

  @override
  String get insStateConsent => 'போக்குகளுக்கு ஒப்புதல் தேவை';

  @override
  String get insStateUpgrade => 'Mettafy Pro தேவை · 3 மாதப் பார்வை';

  @override
  String get insStateError => 'பிழை';

  @override
  String get insSectionMoodStress => 'மனநிலை மற்றும் மன அழுத்தம்';

  @override
  String get insSectionMoodStressDesc =>
      'சராசரிகளும், நீங்கள் குறிப்பு சேர்த்த நாட்களின் எண்ணிக்கையும் (குறிப்பு ஒருபோதும் இல்லை)';

  @override
  String get insSectionSleep => 'தூக்கம்';

  @override
  String get insSectionSleepDesc =>
      'சராசரி மணிநேரமும், உங்கள் வழக்கத்தை விடக் குறைவான இரவுகளும்';

  @override
  String get insSectionPractice => 'பயிற்சி மற்றும் வழக்கம்';

  @override
  String get insSectionPracticeDesc => 'அமர்வுகளும் நிமிடங்களும்';

  @override
  String get insSectionCheckins => 'செக்-இன் தொடர்ச்சி';

  @override
  String get insSectionCheckinsDesc =>
      'நீங்கள் எத்தனை நாட்கள் செக்-இன் செய்தீர்கள்';

  @override
  String get insSectionNotes => 'உங்கள் செக்-இன் குறிப்புகள்';

  @override
  String get insSectionNotesDesc =>
      'இயல்பாக அணைக்கப்பட்டுள்ளது. நீங்கள் சேர்க்காவிட்டால் குறிப்புகள் தனிப்பட்டவையாகவே இருக்கும்';

  @override
  String get insSectionScreenings => 'பரிசோதனை முடிவுகள்';

  @override
  String get insSectionScreeningsDesc =>
      'சமீபத்திய முடிவுகள் மட்டும். இது பரிசோதனை முடிவு, நோயறிதல் அல்ல';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary $metric உடன் ஒப்பிடும்போது: $reading';
  }

  @override
  String get insLegendUsualRange => 'உங்கள் வழக்கமான வரம்பு';

  @override
  String get insLegendNoted => 'நீங்கள் குறித்த ஒன்று';

  @override
  String get insTableUsualForming => 'வழக்கம் இன்னும் உருவாகிறது';

  @override
  String get insTableNearUsual => 'வழக்கத்துக்கு அருகில்';

  @override
  String get insTableAboveUsual => 'வழக்கத்தை விட அதிகம்';

  @override
  String get insTableBelowUsual => 'வழக்கத்தை விடக் குறைவு';

  @override
  String get insTableDay => 'நாள்';

  @override
  String get insTableDate => 'தேதி';

  @override
  String get insTableCompared => 'வழக்கத்துடன் ஒப்பீடு';

  @override
  String get insTableNoEntry => 'பதிவு இல்லை';

  @override
  String get insTableNotEstimated => 'மதிப்பிடப்படவில்லை';

  @override
  String get insTimeRange => 'கால வரம்பு';

  @override
  String get insCaptionWeek => 'இந்த வாரம்';

  @override
  String get insCaptionMonth => 'கடந்த 4 வாரங்கள்';

  @override
  String get insCaptionQuarter => 'கடந்த 3 மாதங்கள்';

  @override
  String insOpenTrend(String metric) {
    return '$metric, விரிவான போக்கைத் திற';
  }

  @override
  String insCheckinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count செக்-இன்கள்',
      one: '1 செக்-இன்',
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
    return 'வழக்கமான வரம்பு உருவாகிறது · $progress';
  }

  @override
  String get insHeatLess => 'குறைவு';

  @override
  String get insHeatMoreMinutes => 'அதிக நிமிடங்கள்';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return 'கடந்த $total நாட்களில் $days நாட்கள் பயிற்சி';
  }

  @override
  String get insCheckinConsistency => 'செக்-இன் தொடர்ச்சி';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return 'கடந்த $total நாட்களில் $days நாட்கள் செக்-இன் செய்யப்பட்டது';
  }

  @override
  String get insMissedDaysNote =>
      'தவறிய நாட்கள் பரவாயில்லை. போக்குகள் இருப்பதை மட்டுமே பயன்படுத்தும், இடைவெளிகளை ஒருபோதும் மதிப்பீடுகளால் நிரப்பாது.';

  @override
  String get insPersonalGoals => 'தனிப்பட்ட இலக்குகள்';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title: $caption';
  }

  @override
  String get insHowWorkedOut => 'இது எப்படிக் கணக்கிடப்பட்டது';

  @override
  String get insHideHowWorkedOut => 'இது எப்படிக் கணக்கிடப்பட்டது என்பதை மறை';

  @override
  String get insFactUsed => 'பயன்படுத்தியவை';

  @override
  String get insFactWhen => 'எப்போது';

  @override
  String get insFactMayMean => 'இதன் பொருள் என்னவாக இருக்கலாம்';

  @override
  String get insFactCannotTell => 'இது சொல்ல முடியாதவை';

  @override
  String get insNotNow => 'இப்போது வேண்டாம்';

  @override
  String get insReviewPromptNote =>
      'இது ஒரு பரிந்துரை, நோயறிதல் அல்ல. நீங்கள் தேர்ந்தெடுக்காவிட்டால் எதுவும் பகிரப்படாது.';

  @override
  String get insInsufficientTitle => 'போக்கைக் காட்ட ஏறக்குறைய போதுமானது';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count செக்-இன்கள்',
      one: '$count செக்-இன்',
      two: 'இரண்டு செக்-இன்கள்',
      zero: 'செக்-இன்கள் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'இன்னும் $count',
      one: 'இன்னும் $count',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return 'இதுவரை $soFar. $more இருந்தால், ஊகிக்காமல் உங்கள் முதல் கோட்டை வரையலாம்.';
  }

  @override
  String get insCheckInNow => 'இப்போது செக்-இன் செய்';

  @override
  String get insInsufficientNote =>
      'இடைவெளிகளை ஒருபோதும் மதிப்பீடுகளால் நிரப்ப மாட்டோம்.';

  @override
  String get insConsentTitle => 'போக்குகளையும் நுண்ணறிவுகளையும் இயக்குங்கள்';

  @override
  String get insConsentBody =>
      'நுண்ணறிவுகள் உங்கள் செக்-இன்களையும் பயிற்சியையும் உங்கள் வழக்கத்துடன் ஒப்பிட்டு, போக்குகளைச் சுட்டிக்காட்டும். எதுவும் யாருடனும் பகிரப்படாது.';

  @override
  String get insConsentCta => 'நுண்ணறிவுகளை இயக்கு';

  @override
  String get insConsentNote =>
      'தனியுரிமை அமைப்புகளில் எப்போது வேண்டுமானாலும் இதை அணைக்கலாம்.';

  @override
  String get insErrorTitle => 'உங்கள் நுண்ணறிவுகளை ஏற்ற முடியவில்லை';

  @override
  String get insErrorBody =>
      'இது எங்கள் பக்கத்திலோ இணைப்பிலோ உள்ள சிக்கல். உங்கள் தரவு பாதுகாப்பாக உள்ளது.';

  @override
  String get insTryAgain => 'மீண்டும் முயலுங்கள்';

  @override
  String get insErrorNote =>
      'இன்னும் வேலை செய்யவில்லையா? இப்போது செய்யும் செக்-இன்கள், நாங்கள் திரும்பியதும் சேர்க்கப்படும்.';

  @override
  String get insEmptyTitle => 'உங்கள் போக்குகள் இங்கே தொடங்குகின்றன';

  @override
  String get insEmptyBody =>
      'சில முறை செக்-இன் செய்தால், இந்தப் பக்கம் உங்கள் சொந்தப் போக்குகளால் நிரம்பும்: மனநிலை, தூக்கம், பயிற்சி.';

  @override
  String get insEmptyCta => 'முதல் செக்-இன் செய்யுங்கள்';

  @override
  String get insEmptyNote => 'இதற்குச் சுமார் பத்து விநாடிகள் ஆகும்.';

  @override
  String insCheckinsDone(int done, int total) {
    return '$total-இல் $done செக்-இன்கள் முடிந்தன';
  }

  @override
  String get insLoading => 'உங்கள் நுண்ணறிவுகள் ஏற்றப்படுகின்றன';

  @override
  String get insStatePickerTitle => 'நுண்ணறிவு நிலை முன்னோட்டம்';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first மற்றும் $second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day: $note';
  }

  @override
  String get insCompareWith => 'இதனுடன் ஒப்பிடு';

  @override
  String get insUsualFormingTitle =>
      'உங்கள் வழக்கமான வரம்பு இன்னும் உருவாகி வருகிறது';

  @override
  String insUsualFormingBody(String metric) {
    return '14 நாட்களின் $metric மதிப்பீடுகளிலிருந்து இதை அமைக்கிறோம். அதுவரை, நீங்கள் பதிவிட்டதை மட்டுமே கோடு காட்டும், நாங்கள் எந்த ஒப்பீடும் செய்ய மாட்டோம்.';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return 'வழக்கமான வரம்பு: $progress';
  }

  @override
  String insDaysAWeek(String count) {
    return 'வாரத்துக்கு $count நாட்கள்';
  }

  @override
  String insPerWeek(String value) {
    return 'வாரத்துக்கு $value';
  }

  @override
  String get insComparedWithUsual => 'உங்கள் வழக்கத்துடன் ஒப்பிடும்போது';

  @override
  String get insYourUsual => 'உங்கள் வழக்கம்';

  @override
  String get insUsualExplained =>
      'இந்த வாரத்துக்கு முந்தைய நான்கு வாரங்களில் உங்கள் பதிவுகளின் நடு மதிப்பே உங்கள் வழக்கம்.';

  @override
  String get insExplainShows => 'இது காட்டுவது';

  @override
  String get insExplainNotShow => 'இது காட்டாதது';

  @override
  String get insExplainNext => 'அடுத்து நீங்கள் செய்யக்கூடியது';

  @override
  String get insThingsNoted => 'நீங்கள் குறித்தவை';

  @override
  String get insNothingNoted =>
      'இந்தக் காலத்தில் எதுவும் குறிக்கப்படவில்லை. செக்-இன்னில் குறிப்பு சேர்த்த நாட்கள் இங்கேயும் வரைபடத்திலும் குறிக்கப்படும்; குறிப்பு தனிப்பட்டதாகவே இருக்கும்.';

  @override
  String get insKeepItGoing => 'தொடர்ந்து செய்யுங்கள்';

  @override
  String get insRelatedActivities => 'தொடர்புடைய செயல்பாடுகள்';

  @override
  String insActivityMeta(int minutes, String category) {
    return '$minutes நிமி · $category';
  }

  @override
  String get insShareView => 'இந்தப் பார்வையை ஒரு நிபுணருடன் பகிருங்கள்';

  @override
  String get insReportWeekly => 'வாராந்திர அறிக்கை';

  @override
  String get insReportMonthly => 'மாதாந்திர அறிக்கை';

  @override
  String get insReportQuarterly => 'மூன்று மாதச் சுருக்கம்';

  @override
  String get insExportCopied =>
      'சுருக்கம் நகலெடுக்கப்பட்டது. இந்தப் பதிப்பில் PDF ஏற்றுமதி இன்னும் தயாராகவில்லை.';

  @override
  String get insQuarterlyUpgradeTitle =>
      'காலாண்டு அறிக்கை Mettafy Pro-வுடன் கிடைக்கும்';

  @override
  String get insUseMonthlyReport => 'மாதாந்திர அறிக்கையைப் பயன்படுத்து';

  @override
  String get insReportLoadFailed => 'உங்கள் அறிக்கையை ஏற்ற முடியவில்லை';

  @override
  String get insCheckConnection => 'இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';

  @override
  String get insReportLoading => 'உங்கள் அறிக்கை ஏற்றப்படுகிறது';

  @override
  String get insStatCheckins => 'செக்-இன்கள்';

  @override
  String get insStatPractice => 'பயிற்சி';

  @override
  String get insStatAvgSleep => 'சராசரி தூக்கம்';

  @override
  String get insWentWell => 'நன்றாக நடந்தவை';

  @override
  String get insWorthNoticing => 'கவனிக்கத்தக்கவை';

  @override
  String get insSuggestionNextWeek => 'அடுத்த வாரத்துக்கான பரிந்துரை';

  @override
  String get insSuggestion => 'பரிந்துரை';

  @override
  String get insUpdateRoutine => 'என் வழக்கத்தைப் புதுப்பி';

  @override
  String get insTryIt => 'முயன்று பாருங்கள்';

  @override
  String get insReportFootnote =>
      'உங்கள் சொந்தச் செக்-இன்கள் மற்றும் செயல்பாடுகளிலிருந்து உருவாக்கப்பட்டது. மருத்துவ மதிப்பீடு அல்ல. வாராந்திர, மாதாந்திர, மூன்று மாத அறிக்கைகள் அனைத்தும் இதே வடிவத்தில் இருக்கும்.';

  @override
  String get insShareWithPro => 'நிபுணருடன் பகிருங்கள்';

  @override
  String get insShareIntro =>
      'எதைச் சேர்ப்பது என்று தேர்ந்தெடுங்கள். கீழே நீங்கள் ஒப்புக்கொள்ளும் வரை எதுவும் அனுப்பப்படாது, பின்னர் அணுகலைத் திரும்பப் பெறலாம்.';

  @override
  String insSharedWith(String name) {
    return '$name உடன் பகிரப்பட்டது';
  }

  @override
  String get insSharedWithGeneric => 'உங்கள் நிபுணருடன் பகிரப்பட்டது';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'நீங்கள் தேர்ந்தெடுத்த $count பகுதிகளை மட்டுமே, $period காலத்துக்கு, அவர் பார்ப்பார்.',
      one:
          'நீங்கள் தேர்ந்தெடுத்த 1 பகுதியை மட்டுமே, $period காலத்துக்கு, அவர் பார்ப்பார்.',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => 'திரும்பப் பெறு';

  @override
  String get insWithdrawn =>
      'அணுகல் திரும்பப் பெறப்பட்டது. சுருக்கம் இனி பகிரப்படவில்லை.';

  @override
  String get insWhatToInclude => 'எதைச் சேர்ப்பது';

  @override
  String get insSendTo => 'யாருக்கு அனுப்புவது';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · உங்கள் பராமரிப்புக் குழு';
  }

  @override
  String get insNobodyDownload => 'யாருக்கும் இல்லை, நானே பதிவிறக்குகிறேன்';

  @override
  String get insKeepCopy => 'உங்களுக்காக ஒரு நகலை வைத்துக்கொள்ளுங்கள்';

  @override
  String get insPreviewWhatTheySee => 'அவர் பார்ப்பதை முன்னோட்டமிடுங்கள்';

  @override
  String get insPreview => 'முன்னோட்டம்';

  @override
  String get insChooseOneSection =>
      'தொடர குறைந்தது ஒரு பகுதியைத் தேர்ந்தெடுங்கள்.';

  @override
  String get insShareSummary => 'சுருக்கத்தைப் பகிர்';

  @override
  String get insExportPdf => 'PDF ஏற்றுமதி';

  @override
  String insConsentAgree(String name) {
    return 'இந்தச் சுருக்கத்தை $name உடன் பகிர நான் ஒப்புக்கொள்கிறேன்.';
  }

  @override
  String get insConsentDetail =>
      'மேலே உள்ள பகுதிகளை மட்டுமே அவர் பார்ப்பார். தனியுரிமை அமைப்புகளில் எப்போது வேண்டுமானாலும் அணுகலைத் திரும்பப் பெறலாம்.';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => 'தேர்வுசெய்யப்பட்டது';

  @override
  String get insNotChecked => 'தேர்வுசெய்யப்படவில்லை';

  @override
  String get insPreviewNotes =>
      'இந்தக் காலத்தின் உங்கள் செக்-இன் குறிப்புகள், முழுமையாகக் காட்டப்படும்.';

  @override
  String get insPreviewScreenings =>
      'உங்கள் சமீபத்திய பரிசோதனை முடிவுகள். இது பரிசோதனை முடிவு, நோயறிதல் அல்ல.';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return '$name ஒப்புதலுடன் பகிர்ந்த சுயமாகப் பதிவுசெய்த தரவு. மருத்துவ மதிப்பீடு அல்ல.';
  }

  @override
  String insNotIncluded(String sections) {
    return 'சேர்க்கப்படாதவை: $sections.';
  }

  @override
  String get insNotIncludedNothing => 'சேர்க்கப்படாதவை: எதுவும் விடுபடவில்லை.';

  @override
  String get insTitle => 'நுண்ணறிவுகள்';

  @override
  String get insWhatWeNoticed => 'நாங்கள் கவனித்தவை';

  @override
  String get insOverviewFootnote =>
      'உங்கள் சொந்தச் செக்-இன்கள் மற்றும் செயல்பாடுகளிலிருந்து உருவாக்கப்பட்டது. மருத்துவ மதிப்பீடு அல்ல.';

  @override
  String get insViewAsChart => 'வரைபடமாகப் பார்';

  @override
  String get insViewAsTable => 'அட்டவணையாகப் பார்';

  @override
  String get insDownloadPdf => 'PDF-ஆகப் பதிவிறக்கு';

  @override
  String get insWebSubtitle =>
      'உங்கள் வழக்கத்துடன் ஒப்பிட்ட உங்கள் சொந்தப் போக்குகள். உங்கள் செக்-இன்கள் மற்றும் செயல்பாடுகளிலிருந்து உருவாக்கப்பட்டது.';

  @override
  String get insPreviewStates => 'நுண்ணறிவு நிலைகளை முன்னோட்டமிடு';

  @override
  String get insStatCheckinDays => 'செக்-இன் நாட்கள்';

  @override
  String get insStatAverageSleep => 'சராசரி தூக்கம்';

  @override
  String get insStatAverageMood => 'சராசரி மனநிலை, 5-க்கு';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source. $period.';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period. உங்களுக்காக வைத்துக்கொள்ளுங்கள், அல்லது உங்கள் பராமரிப்புக் குழுவில் உள்ள ஒருவருடன் பகிருங்கள்.';
  }

  @override
  String get insDownloadPdfShort => 'PDF பதிவிறக்கு';

  @override
  String get onbTagline => 'நாளுக்கு நாள், இன்னும் சீராக உணருங்கள்';

  @override
  String get onbSplashOpening => 'Mettafy திறக்கிறது';

  @override
  String onbStepOf(int step, int total) {
    return 'படி $step / $total';
  }

  @override
  String get onbBack => 'பின்செல்';

  @override
  String get onbSkip => 'தவிர்';

  @override
  String get onbContinue => 'தொடர்';

  @override
  String get onbOptional => 'விருப்பத்துக்குரியது';

  @override
  String get onbDone => 'முடிந்தது';

  @override
  String get onbWelcomeOrbLabel => 'Mettafy துணை';

  @override
  String get onbWelcomeBody =>
      'உங்கள் மனதுக்கான ஒரு துணை: செக்-இன் செய்யுங்கள், பயிற்சி செய்யுங்கள், விரும்பும்போது ஒரு நிபுணரை அணுகுங்கள்.';

  @override
  String get onbCreateAccount => 'உங்கள் கணக்கை உருவாக்குங்கள்';

  @override
  String get onbHaveAccount => 'என்னிடம் ஏற்கனவே கணக்கு உள்ளது';

  @override
  String get onbWelcomeAdultsNote =>
      '18 வயது மற்றும் அதற்கு மேற்பட்ட பெரியவர்களுக்கு. Mettafy உங்கள் நலவாழ்வுக்கு உதவுகிறது, நிபுணர் பராமரிப்புக்கு மாற்றாகாது.';

  @override
  String get onbProSignInLink => 'நிபுணர் உள்நுழைவு';

  @override
  String get onbAdminSignInLink => 'நிர்வாகி உள்நுழைவு';

  @override
  String get onbWelcomeStoryTitle => 'அன்றாட மன நலவாழ்வுக்கான அறிவார்ந்த துணை';

  @override
  String get onbWelcomeStoryBody =>
      'பரிசோதனை, தினசரி பயிற்சி, மனிதப் பராமரிப்பு — எல்லாம் ஒரே அமைதியான இடத்தில். உங்கள் ஃபோன், டேப்லெட் அல்லது கணினியில் பயன்படுத்துங்கள்.';

  @override
  String get onbStoryTitle => 'இது உங்களுடையதாக உணர, சில கேள்விகள்';

  @override
  String get onbStoryBody =>
      'சுமார் ஐந்து நிமிடங்கள். பதிலளிக்க விரும்பாததைத் தவிர்க்கலாம், பிறகு உங்கள் ஃபோனில் தொடரலாம்.';

  @override
  String get onbStoryPointPrivate =>
      'உங்கள் பதில்கள் உங்களுக்கு மட்டுமே தனிப்பட்டவை';

  @override
  String get onbStoryPointScreening =>
      'பரிசோதனை உங்களுக்கு உதவுகிறது. இது ஒருபோதும் நோயறிதல் செய்யாது';

  @override
  String get onbStoryPointDevices =>
      'இங்கே தொடங்குங்கள், எந்தச் சாதனத்திலும் முடியுங்கள்';

  @override
  String get onbStoryPointTwoStep =>
      'ஒவ்வொரு உள்நுழைவிலும் இரண்டு-படிச் சரிபார்ப்பு';

  @override
  String get onbAccountEye => 'கணக்கு';

  @override
  String get onbAccountTitle => 'உங்கள் கணக்கை உருவாக்குங்கள்';

  @override
  String get onbAccountBody =>
      'உங்கள் மின்னஞ்சல் மூலமே நீங்கள் உள்நுழைவீர்கள், கணக்கை மீட்பீர்கள். வேறு யாரும் அதைப் பார்க்க மாட்டார்கள்.';

  @override
  String get onbAccountCta => 'கணக்கை உருவாக்கு';

  @override
  String get onbAccountErrorTitle => 'உங்கள் கணக்கை உருவாக்க முடியவில்லை';

  @override
  String get onbFirstNameLabel => 'முதல் பெயர்';

  @override
  String get onbFirstNameHint => 'உங்களை எப்படி அழைக்கட்டும்?';

  @override
  String get onbEmailLabel => 'மின்னஞ்சல் முகவரி';

  @override
  String get onbEmailHint => 'you@example.com';

  @override
  String get onbPasswordLabel => 'கடவுச்சொல்';

  @override
  String get onbPasswordHint => 'ஒரு கடவுச்சொல்லைத் தேர்ந்தெடுங்கள்';

  @override
  String get onbPasswordHelper =>
      'குறைந்தது 12 எழுத்துகள். ஒரு சிறிய சொற்றொடர் நன்றாக இருக்கும்.';

  @override
  String get onbNameError => 'உங்களை எப்படி அழைப்பது என்று சொல்லுங்கள்';

  @override
  String get onbEmailRequired => 'உங்கள் மின்னஞ்சல் முகவரியை உள்ளிடுங்கள்';

  @override
  String get onbEmailInvalid =>
      'மின்னஞ்சல் முகவரியைச் சரிபாருங்கள். அது you@example.com போல இருக்க வேண்டும்';

  @override
  String get onbPasswordError =>
      'குறைந்தது 12 எழுத்துகளைப் பயன்படுத்துங்கள். ஒரு சிறிய சொற்றொடர் நன்றாக இருக்கும்.';

  @override
  String get onbLoginEye => 'உள்நுழை';

  @override
  String get onbLoginTitle => 'மீண்டும் வருக';

  @override
  String get onbLoginBody => 'விட்ட இடத்திலிருந்து தொடருங்கள்.';

  @override
  String get onbLoginCta => 'உள்நுழை';

  @override
  String get onbLoginForgot => 'கடவுச்சொல் மறந்துவிட்டதா?';

  @override
  String get onbSignInStoryBody =>
      'விட்ட இடத்திலிருந்து தொடருங்கள்: உங்கள் வழக்கம், செக்-இன்கள், நீங்கள் சேமித்த எதுவும்.';

  @override
  String get onbSignInEmailInvalid => 'மின்னஞ்சல் முகவரியைச் சரிபாருங்கள்';

  @override
  String get onbPasswordRequired => 'உங்கள் கடவுச்சொல்லை உள்ளிடுங்கள்';

  @override
  String get onbRecoveryCodeError =>
      'முழு மீட்புக் குறியீட்டையும் உள்ளிடுங்கள்';

  @override
  String get onbCodeError =>
      'உங்கள் அங்கீகரிப்பு ஆப்பில் உள்ள 6 இலக்கங்களை உள்ளிடுங்கள்';

  @override
  String get onbForgotToast =>
      'அந்த மின்னஞ்சலுக்குக் கணக்கு இருந்தால், மீட்டமைப்பு இணைப்பு அனுப்பப்படுகிறது.';

  @override
  String get onbProStoryTitle =>
      'உங்கள் வாடிக்கையாளர்கள், அவர்கள் பகிரத் தேர்ந்தெடுத்தவற்றுடன் மட்டும்';

  @override
  String get onbProStoryBody =>
      'சந்திப்புகள், பகிரப்பட்ட பரிசோதனைகள், பராமரிப்புத் திட்டங்களைப் பார்க்க உங்கள் Mettafy பணியிடத்தில் உள்நுழையுங்கள்.';

  @override
  String get onbProStoryPointClients =>
      'நீங்கள் எதைப் பார்க்கலாம் என்பதை வாடிக்கையாளர்களே முடிவு செய்கிறார்கள்';

  @override
  String get onbProStoryPointRecorded =>
      'ஒவ்வொரு அணுகலும் பதிவு செய்யப்படுகிறது';

  @override
  String get onbAdminStoryTitle => 'Mettafy-ஐப் பாதுகாப்பாக நடத்துங்கள்';

  @override
  String get onbAdminStoryBody =>
      'உள்ளடக்கம், கருவிகள், நபர்கள், கொள்கைகள். நிர்வாகிகள் குறிப்பு அல்லது உரையாடல் உரையை ஒருபோதும் பார்க்க மாட்டார்கள்.';

  @override
  String get onbAdminStoryPointRoles =>
      'பங்கு அடிப்படையிலான அணுகல், சர்வரில் செயல்படுத்தப்படுகிறது';

  @override
  String get onbAdminStoryPointAudit =>
      'ஒவ்வொரு செயலும் தணிக்கைப் பதிவில் பதிவு செய்யப்படுகிறது';

  @override
  String get onbProSignInEye => 'நிபுணர் பணியிடம்';

  @override
  String get onbProSignInTitle => 'உங்கள் பணியிடத்தில் உள்நுழையுங்கள்';

  @override
  String get onbProSignInBody =>
      'சரிபார்க்கப்பட்ட உங்கள் பணிக் கணக்கைப் பயன்படுத்துங்கள். உங்கள் வாடிக்கையாளர்களைப் பாதுகாக்க இரண்டாவது படி தொடரும்.';

  @override
  String get onbAdminSignInEye => 'நிர்வாகம்';

  @override
  String get onbAdminSignInTitle => 'நிர்வாகக் கன்சோலில் உள்நுழையுங்கள்';

  @override
  String get onbAdminSignInBody =>
      'உங்கள் நிர்வாகி கணக்கைப் பயன்படுத்துங்கள். ஒவ்வொரு உள்நுழைவிலும் இரண்டாவது படி தொடரும்.';

  @override
  String get onbSignInErrorTitle => 'அது வேலை செய்யவில்லை';

  @override
  String get onbWorkEmailLabel => 'பணி மின்னஞ்சல்';

  @override
  String get onbSignInPasswordHint => 'உங்கள் கடவுச்சொல்';

  @override
  String get onbNewToMettafy => 'Mettafy-க்குப் புதியவரா?';

  @override
  String get onbCreateAnAccount => 'கணக்கை உருவாக்குங்கள்';

  @override
  String get onbWorkspaceAccountsNote =>
      'பணியிடக் கணக்குகள் சரிபார்ப்புக்குப் பிறகு Mettafy-ஆல் உருவாக்கப்படுகின்றன. அணுகல் தேவைப்பட்டால், உங்கள் நிறுவனத்தின் நிர்வாகியிடம் கேளுங்கள்.';

  @override
  String get onbTwoStepTitle => 'இரண்டு-படிச் சரிபார்ப்பு';

  @override
  String get onbVerifyAndSignIn => 'சரிபார்த்து உள்நுழை';

  @override
  String get onbUseAuthenticator =>
      'பதிலாக என் அங்கீகரிப்பு ஆப்பைப் பயன்படுத்து';

  @override
  String get onbUseRecoveryCode => 'பதிலாக மீட்புக் குறியீட்டைப் பயன்படுத்து';

  @override
  String get onbSecondStepEye => 'இரண்டாவது படி';

  @override
  String get onbRecoveryTitle => 'மீட்புக் குறியீட்டை உள்ளிடுங்கள்';

  @override
  String get onbCodeTitle => 'உங்கள் ஆப்பில் உள்ள குறியீட்டை உள்ளிடுங்கள்';

  @override
  String get onbRecoveryBody =>
      'சரிபார்ப்பை அமைத்தபோது நீங்கள் சேமித்த மீட்புக் குறியீடுகளில் ஒன்றைப் பயன்படுத்துங்கள். ஒவ்வொரு குறியீடும் ஒருமுறை மட்டுமே வேலை செய்யும்.';

  @override
  String get onbCodeBody =>
      'உங்கள் அங்கீகரிப்பு ஆப்பைத் திறந்து, Mettafy-க்குக் காட்டப்படும் 6 இலக்கக் குறியீட்டைத் தட்டச்சு செய்யுங்கள்.';

  @override
  String get onbRecoveryCodeLabel => 'மீட்புக் குறியீடு';

  @override
  String get onbCodeLabel => '6 இலக்கக் குறியீடு';

  @override
  String get onbAdminTwoStepNote =>
      'நிர்வாகி கணக்குகள் எப்போதும் இரண்டு-படிச் சரிபார்ப்பைப் பயன்படுத்தும். புதிய சாதனத்திலிருந்து உள்நுழைவது தணிக்கைப் பதிவில் பதிவு செய்யப்படும்.';

  @override
  String get onbProTwoStepNote =>
      'நிபுணர் கணக்குகள் மற்றவர்கள் பகிர்ந்த தகவல்களைத் திறப்பதால், அவை எப்போதும் இரண்டு-படிச் சரிபார்ப்பைப் பயன்படுத்தும்.';

  @override
  String get onbAgeEye => 'தகுதி';

  @override
  String get onbAgeTitle => 'உங்களுக்கு 18 வயது அல்லது அதற்கு மேல் ஆகிறதா?';

  @override
  String get onbAgeBody =>
      'Mettafy பெரியவர்களுக்காக வடிவமைக்கப்பட்டது. ஒருமுறை மட்டுமே கேட்போம், உங்கள் பதிலை மட்டுமே வைத்துக்கொள்வோம்.';

  @override
  String get onbAgeYes => 'ஆம், எனக்கு 18 வயது அல்லது அதற்கு மேல்';

  @override
  String get onbAgeNo => 'இல்லை, எனக்கு 18 வயதுக்குக் கீழ்';

  @override
  String get onbUnderageTitle => 'Mettafy பெரியவர்களுக்காக உருவாக்கப்பட்டது';

  @override
  String get onbUnderageBody =>
      'எங்களிடம் சொன்னதற்கு நன்றி. Mettafy 18 வயது மற்றும் அதற்கு மேற்பட்டவர்களுக்காக வடிவமைக்கப்பட்டது, எனவே உங்களுக்குக் கணக்கை அமைக்க முடியாது. நீங்கள் உள்ளிட்ட விவரங்களை நாங்கள் வைத்துக்கொள்ளவில்லை.';

  @override
  String get onbUnderageSupportTitle => 'எந்த நேரத்திலும் பேச ஒருவர்';

  @override
  String get onbUnderageSupportBody =>
      'விஷயங்கள் கனமாகத் தோன்றினால், இலவச, ரகசியமான உதவி இப்போதே கிடைக்கும்.';

  @override
  String get onbGetHelp => 'உதவி பெறுங்கள்';

  @override
  String get onbUnderageBackToStart => 'தொடக்கத்துக்குத் திரும்பு';

  @override
  String get onbUnderageWrongAnswer => 'நான் தவறான பதிலைத் தேர்ந்தெடுத்தேன்';

  @override
  String get onbLanguageEye => 'மொழி';

  @override
  String get onbLanguageTitle => 'எந்த மொழி உங்களுக்கு இயல்பாக இருக்கிறது?';

  @override
  String get onbLanguageBody =>
      'அமைப்புகளில் எப்போது வேண்டுமானாலும் இதை மாற்றலாம்.';

  @override
  String get onbAccessTitle => 'வசதியும் அணுகலும்';

  @override
  String get onbAccessBody =>
      'இவற்றை இப்போது அல்லது எப்போது வேண்டுமானாலும் அமைப்புகளில் அமைக்கலாம்.';

  @override
  String get onbAccessLargerText => 'பெரிய எழுத்து';

  @override
  String get onbAccessLargerTextBody => 'ஆப் முழுவதும் பெரிய எழுத்துகள்';

  @override
  String get onbAccessReduceMotion => 'அசைவைக் குறை';

  @override
  String get onbAccessReduceMotionBody =>
      'குறைவான அனிமேஷன்களுடன் அமைதியான திரைகள்';

  @override
  String get onbAccessCaptions => 'வசனங்களும் எழுத்துவடிவங்களும்';

  @override
  String get onbAccessCaptionsBody =>
      'ஒவ்வொரு ஆடியோ, வீடியோ அமர்விலும் காட்டப்படும்';

  @override
  String get onbIntroEye => 'இது எப்படி வேலை செய்கிறது';

  @override
  String get onbIntroTitle => 'Mettafy உங்களுடன் சேர்ந்து என்ன செய்ய முடியும்';

  @override
  String get onbIntroBody =>
      'நான்கு வகையான உதவி, சேர்த்தோ ஒவ்வொன்றாகவோ பயன்படுத்தலாம்.';

  @override
  String get onbIntroUnderstandTitle =>
      'நீங்கள் எங்கே இருக்கிறீர்கள் என்று புரிந்துகொள்ளுங்கள்';

  @override
  String get onbIntroUnderstandBody =>
      'ஒரு தெளிவான படத்தைத் தரும் சிறிய நலவாழ்வுச் சோதனைகள், ஒருபோதும் நோயறிதல் அல்ல.';

  @override
  String get onbIntroPractiseTitle => 'தினமும் கொஞ்சம் பயிற்சி செய்யுங்கள்';

  @override
  String get onbIntroPractiseBody =>
      'உங்கள் நாளுக்கு ஏற்ற யோகா, மூச்சுப் பயிற்சி, தியானம், தூக்கத்துக்கான உதவி.';

  @override
  String get onbIntroThinkTitle => 'மனம் விட்டு யோசியுங்கள்';

  @override
  String get onbIntroThinkBody =>
      'எந்த நேரத்திலும் விஷயங்களைப் பேசித் தெளிவடைய ஒரு AI துணை.';

  @override
  String get onbIntroPersonTitle => 'ஒரு மனிதரை அணுகுங்கள்';

  @override
  String get onbIntroPersonBody =>
      'மனிதப் பராமரிப்பு வேண்டும்போது மனநல மருத்துவர்கள், உளவியலாளர்கள், ஆலோசகர்கள்.';

  @override
  String get onbGoalsEye => 'உங்கள் இலக்குகள்';

  @override
  String get onbGoalsTitle => 'உங்களுக்கு எது அதிகம் வேண்டும்?';

  @override
  String get onbGoalsBody =>
      'பொருந்தும் அனைத்தையும் தேர்ந்தெடுங்கள். இது உங்கள் முதல் வழக்கத்தை வடிவமைக்கும்.';

  @override
  String get onbGoalSleep => 'நன்றாகத் தூங்க';

  @override
  String get onbGoalCalm => 'அமைதியாக உணர';

  @override
  String get onbGoalStress => 'மன அழுத்தத்தைச் சமாளிக்க';

  @override
  String get onbGoalMood => 'மனநிலையை உயர்த்த';

  @override
  String get onbGoalFocus => 'நன்றாகக் கவனம் செலுத்த';

  @override
  String get onbGoalHabit => 'தினசரி பழக்கத்தை உருவாக்க';

  @override
  String get onbConcernsEye => 'இப்போது';

  @override
  String get onbConcernsTitle => 'சமீபத்தில் ஏதாவது உங்கள் மனதை அழுத்துகிறதா?';

  @override
  String get onbConcernsBody =>
      'விருப்பத்துக்குரியது. பொருந்துவதைத் தேர்ந்தெடுங்கள்.';

  @override
  String get onbConcernsWhy =>
      'நாங்கள் ஏன் கேட்கிறோம்: இந்தப் பதில்கள் பரிந்துரைகளைப் பொருத்தமாக்க மட்டுமே. அவை நோயறிதல் அல்ல, நீங்கள் தேர்ந்தெடுக்காவிட்டால் ஒருபோதும் பகிரப்படாது.';

  @override
  String get onbConcernWindingDown => 'ஓய்வெடுப்பதில் சிரமம்';

  @override
  String get onbConcernWorry => 'விடுபட முடியாத கவலை';

  @override
  String get onbConcernLowEnergy => 'குறைந்த ஆற்றல் அல்லது சோர்வான மனநிலை';

  @override
  String get onbConcernLonely => 'தனிமையாக உணர்வது';

  @override
  String get onbConcernPressure => 'வேலை அல்லது படிப்பு அழுத்தம்';

  @override
  String get onbDayEye => 'உங்கள் நாள்';

  @override
  String get onbDayTitle => 'உங்கள் வழக்கமான நாள் எப்படி இருக்கும்?';

  @override
  String get onbDayBody =>
      'அப்போதுதான் பரிந்துரைகள் உங்களுக்கு ஏற்ற நேரத்தில் வரும்.';

  @override
  String get onbDayDesk => 'பெரும்பாலும் மேசையில்';

  @override
  String get onbDayOnFeet => 'நாள் முழுவதும் நின்றபடி/நடந்தபடி';

  @override
  String get onbDayShifts => 'ஷிஃப்ட் அல்லது ஒழுங்கற்ற நேரம்';

  @override
  String get onbDayCaring => 'வீட்டில் மற்றவர்களைப் பராமரிப்பது';

  @override
  String get onbDayStudying => 'படிப்பு';

  @override
  String get onbSleepEye => 'தூக்கம்';

  @override
  String get onbSleepTitle => 'இந்த மாதம் உங்கள் தூக்கம் எப்படி இருந்தது?';

  @override
  String get onbSleepBody =>
      'உங்களுக்கு மிகவும் பொருந்துவதைத் தேர்ந்தெடுங்கள்.';

  @override
  String get onbSleepWhy =>
      'உங்கள் ஓய்வுத் தயாரிப்பு நேரத்தை அமைக்கத் தூக்கம் பற்றிய பதில்கள் உதவும். இதைத் தவிர்த்துப் பிறகு சேர்க்கலாம்.';

  @override
  String get onbSleepEasily => 'எனக்கு எளிதாகத் தூக்கம் வரும்';

  @override
  String get onbSleepSlow => 'தூக்கம் வர எனக்கு நேரம் ஆகும்';

  @override
  String get onbSleepWakeNight => 'இரவில் விழித்துக்கொள்கிறேன்';

  @override
  String get onbSleepWakeEarly => 'மிக முன்னதாகவே விழித்துக்கொள்கிறேன்';

  @override
  String get onbSleepVaries => 'அது நிறைய மாறுகிறது';

  @override
  String get onbExperienceEye => 'அனுபவம்';

  @override
  String get onbExperienceTitle => 'யோகா அல்லது தியானம் முயன்றிருக்கிறீர்களா?';

  @override
  String get onbExperienceBody =>
      'சரியான நிலை என்று எதுவும் இல்லை. நீங்கள் இருக்கும் இடத்திலிருந்தே தொடங்குவோம்.';

  @override
  String get onbExperienceNew => 'இரண்டுக்கும் புதியவர்';

  @override
  String get onbExperienceYoga => 'கொஞ்சம் யோகா';

  @override
  String get onbExperienceMeditation => 'கொஞ்சம் தியானம்';

  @override
  String get onbExperienceRegular => 'நான் தொடர்ந்து பயிற்சி செய்கிறேன்';

  @override
  String get onbExperienceChair =>
      'அமர்ந்தோ நாற்காலியிலோ பயிற்சி செய்ய விரும்புகிறேன்';

  @override
  String get onbExperienceChairNote => 'முதலில் நாற்காலி வசதிகளைக் காட்டுவோம்';

  @override
  String get onbPrefsEye => 'விருப்பங்கள்';

  @override
  String get onbPrefsTitle => 'எதைச் செய்ய உங்களுக்குப் பிடிக்கும்?';

  @override
  String get onbPrefsBody =>
      'தொடங்கச் சிலவற்றைத் தேர்ந்தெடுங்கள். உங்கள் வழக்கம் இவற்றை அடிப்படையாகக் கொள்ளும்.';

  @override
  String get onbPrefBreathing => 'மூச்சுப் பயிற்சிகள்';

  @override
  String get onbPrefMeditation => 'வழிகாட்டப்பட்ட தியானம்';

  @override
  String get onbPrefYoga => 'மென்மையான யோகா';

  @override
  String get onbPrefSleepAudio => 'தூக்க ஆடியோ';

  @override
  String get onbPrefJournalling => 'குறிப்பெழுதும் கேள்விகள்';

  @override
  String get onbPrefWalks => 'சிறிய நடைகள்';

  @override
  String get onbCheckEye => 'நலவாழ்வுச் சோதனை';

  @override
  String get onbAssessTitle => 'தொடங்குவதற்கு ஒரு சிறிய சோதனை';

  @override
  String get onbAssessBody =>
      'பதினாறு கேள்விகள், சுமார் ஐந்து நிமிடங்கள். இது உங்களுக்கு ஒரு முதல் படத்தைத் தந்து, உங்கள் திட்டத்தைத் தனிப்பயனாக்கும்.';

  @override
  String get onbAssessCta => 'சோதனையைத் தொடங்கு';

  @override
  String get onbAssessLater => 'பிறகு செய்கிறேன்';

  @override
  String get onbAssessScreeningTitle => 'இது ஒரு பரிசோதனை, நோயறிதல் அல்ல';

  @override
  String get onbAssessScreeningBody =>
      'தகுதியான நிபுணர் மட்டுமே நோயறிய முடியும்.';

  @override
  String get onbAssessPauseTitle => 'தேவைப்படும்போது இடைநிறுத்துங்கள்';

  @override
  String get onbAssessPauseBody =>
      'உங்கள் பதில்கள் சேமிக்கப்படும், நீங்கள் திரும்பி வரலாம்.';

  @override
  String get onbAssessPrivateTitle => 'உங்களுக்கு மட்டுமே';

  @override
  String get onbAssessPrivateBody =>
      'நீங்கள் பகிராவிட்டால் உங்கள் பதில்களை யாரும் பார்க்க மாட்டார்கள்.';

  @override
  String get onbConsentEye => 'ஒப்புதலும் தனியுரிமையும்';

  @override
  String get onbConsentTitle => 'உங்கள் தரவு, உங்கள் தேர்வுகள்';

  @override
  String get onbConsentBody =>
      'சோதனை வேலை செய்ய முதல் இரண்டும் தேவை. மற்றவை உங்கள் விருப்பம்.';

  @override
  String get onbConsentCta => 'ஒப்புக்கொண்டு தொடர்';

  @override
  String get onbConsentWhy =>
      'இவற்றில் எதையும் அமைப்புகளில் மாற்றலாம், நீங்கள் விரும்பும்போது உங்கள் தரவை நீக்கலாம்.';

  @override
  String get onbConsentProcess =>
      'என் முடிவுகளைக் காட்ட என் பதில்களைச் செயலாக்கு';

  @override
  String get onbConsentProcessNote => 'நலவாழ்வுச் சோதனைக்குத் தேவை';

  @override
  String get onbConsentPersonalise =>
      'பரிந்துரைகளைத் தனிப்பயனாக்க என் பதில்களைப் பயன்படுத்து';

  @override
  String get onbConsentPersonaliseNote => 'தனிப்பயனாக்கத்துக்குத் தேவை';

  @override
  String get onbConsentCompanion => 'AI துணை என் முடிவுகளைக் குறிப்பிட அனுமதி';

  @override
  String get onbConsentResearch =>
      'பெயர் நீக்கப்பட்ட தரவு மூலம் Mettafy-ஐ மேம்படுத்த உதவு';

  @override
  String get onbConsentNeeded =>
      'நலவாழ்வுச் சோதனைக்கு முதல் இரண்டும் தேவை. சோதனை இல்லாமலும் நீங்கள் தொடரலாம்.';

  @override
  String get onbContinueWithoutCheck => 'சோதனை இல்லாமல் தொடர்';

  @override
  String get onbMediaConsentTitle => 'குரல் மற்றும் வீடியோ செக்-இன்கள்';

  @override
  String get onbMediaConsentNote =>
      'விருப்பத்துக்குரியது · தனியாகக் கேட்கப்படும்';

  @override
  String get onbMediaConsentBody =>
      'பிறகு சிறிய வழிகாட்டப்பட்ட பதிவுகளை முயல இது அனுமதிக்கும். நீங்கள் தொடங்கும் வரை எதுவும் பதிவு செய்யப்படாது, பதிவு இல்லாததால் எதுவும் தடைபடாது, அமைப்புகளில் எப்போது வேண்டுமானாலும் இதைத் திரும்பப் பெறலாம்.';

  @override
  String onbQuestionOf(int number, int total) {
    return 'கேள்வி $number / $total';
  }

  @override
  String get onbNextQuestion => 'அடுத்த கேள்வி';

  @override
  String get onbPauseCheck => 'இடைநிறுத்தி, பிறகு முடி';

  @override
  String get onbSkipQuestion => 'இந்தக் கேள்வியைத் தவிர்';

  @override
  String get onbFinishCheck => 'சோதனையை முடி';

  @override
  String get onbCheckPausedToast =>
      'உங்கள் பதில்கள் சேமிக்கப்பட்டன. மதிப்பீடு பகுதியிலிருந்து எப்போது வேண்டுமானாலும் சோதனையைத் தொடரலாம்.';

  @override
  String get onbAnalysingTitle => 'உங்கள் பதில்களை ஒன்றிணைக்கிறோம்';

  @override
  String get onbAnalysingBody =>
      'இதற்குச் சில விநாடிகள் ஆகும். எதுவும் உங்கள் கணக்கை விட்டு வெளியே செல்லாது.';

  @override
  String get onbAnalysingCta => 'என் தொடக்கப் படத்தைப் பார்';

  @override
  String get onbAnalysingReadyLabel => 'உங்கள் தொடக்கப் படம் தயார்';

  @override
  String get onbAnalysingWorking => 'செயலாக்குகிறது';

  @override
  String get onbAnalysingReady => 'தயார்';

  @override
  String get onbProfileEye => 'உங்கள் நலவாழ்வுச் சுயவிவரம்';

  @override
  String get onbProfileTitle => 'உங்கள் தொடக்கப் படம்';

  @override
  String get onbProfileBody =>
      'இன்று நீங்கள் சொன்னதன் அடிப்படையில். இது ஒரு பரிசோதனை, நோயறிதல் அல்ல.';

  @override
  String get onbProfileUnavailable =>
      'இப்போது உங்கள் சோதனைக்கு மதிப்பெண் கணக்கிட முடியவில்லை. மதிப்பீடு பகுதியிலிருந்து எப்போது வேண்டுமானாலும் இதைச் செய்யலாம்.';

  @override
  String get onbRecsEye => 'உங்களுக்குப் பரிந்துரைக்கப்பட்டவை';

  @override
  String get onbRecsTitle => 'நீங்கள் எங்கே தொடங்கலாம் என்று பரிந்துரைக்கிறோம்';

  @override
  String get onbRecsBody =>
      'நீங்கள் எங்களிடம் சொன்னவற்றிலிருந்தே உங்கள் தினசரி திட்டம் தொடங்குகிறது. அதில் உள்ள ஒவ்வொரு பரிந்துரையும் அது ஏன் அங்கே உள்ளது என்று சொல்லும்.';

  @override
  String get onbRecsGoalBody =>
      'இதை நீங்கள் தேர்ந்தெடுத்தீர்கள். உங்கள் தினசரி திட்டம் இதைக் கருத்தில் கொள்கிறது.';

  @override
  String get onbRecsNoGoals =>
      'நீங்கள் எந்த இலக்கையும் தேர்ந்தெடுக்கவில்லை, எனவே உங்கள் திட்டம் மென்மையான கலவையுடன் தொடங்குகிறது. ஒவ்வொரு பரிந்துரையும் அது ஏன் அங்கே உள்ளது என்று சொல்லும்.';

  @override
  String get onbRoutineEye => 'உங்கள் முதல் வழக்கம்';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes நிமிடங்களில் அடங்கும் ஒரு நாள்',
      one: '1 நிமிடத்தில் அடங்கும் ஒரு நாள்',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => 'இப்போதைக்கு ஒரு இலகுவான நாள்';

  @override
  String get onbRoutineBody =>
      'எந்த நாளிலும் எதையும் மாற்றலாம் அல்லது தவிர்க்கலாம். இலகுவான திட்டம் எப்போதும் ஒரே தட்டலில் கிடைக்கும்.';

  @override
  String onbRoutineSlotBody(int minutes) {
    return 'சுமார் $minutes நிமி';
  }

  @override
  String get onbRoutineCta => 'நன்றாக உள்ளது';

  @override
  String get onbRoutineEdit => 'வழக்கத்தைத் திருத்து';

  @override
  String get onbRoutineEmpty =>
      'இன்னும் எதுவும் திட்டமிடப்படவில்லை. என் நலவாழ்வு பகுதியிலிருந்து விரும்பும்போது ஒரு சிறிய விஷயத்தைச் சேருங்கள்.';

  @override
  String get onbEditRoutineTitle => 'உங்கள் முதல் வழக்கத்தைத் திருத்துங்கள்';

  @override
  String get onbEditRoutineBody =>
      'உதவுவதை வைத்துக்கொள்ளுங்கள். பிறகு எந்த நாளிலும் எதையும் மாற்றலாம் அல்லது தவிர்க்கலாம்.';

  @override
  String get onbDoneEye => 'எல்லாம் தயார்';

  @override
  String get onbDoneTitleShort => 'நீங்கள் தயார்';

  @override
  String onbDoneTitle(String name) {
    return 'நீங்கள் தயார், $name';
  }

  @override
  String get onbDoneBody =>
      'உங்கள் வழக்கம் இன்று தொடங்குகிறது, நீங்கள் பேச விரும்பும்போதெல்லாம் துணை இங்கே இருக்கும்.';

  @override
  String get onbGoHome => 'முகப்புக்குச் செல்';

  @override
  String get onbChapterAccount => 'கணக்கு';

  @override
  String get onbChapterAboutYou => 'உங்களைப் பற்றி';

  @override
  String get onbChapterCheck => 'சரிபார்ப்பு';

  @override
  String get onbChapterPlan => 'உங்கள் திட்டம்';

  @override
  String get setupCardTitle => 'Mettafy-ஐ உங்களுடையதாக்குங்கள்';

  @override
  String get setupCardBody =>
      'பரிந்துரைகள் உங்களுக்குப் பொருந்த மூன்று சிறிய பகுதிகள். எந்த வரிசையிலும், வசதியானபோது செய்யுங்கள்.';

  @override
  String get setupAboutTime => 'சுமார் 2 நிமிடங்கள்';

  @override
  String get setupCheckTime => 'சுமார் 5 நிமிடங்கள்';

  @override
  String get setupRoutineTime => 'சுமார் 1 நிமிடம்';

  @override
  String setupProgress(int done, int total) {
    return '$total-இல் $done முடிந்தது';
  }

  @override
  String get setupNotNow => 'இப்போது வேண்டாம்';

  @override
  String get setupDoneTitle => 'எல்லாம் தயார்';

  @override
  String get setupDoneBody =>
      'நீங்கள் சொன்னதற்கேற்ப Mettafy இப்போது உள்ளது. அமைப்புகளில் எப்போது வேண்டுமானாலும் மாற்றலாம்.';

  @override
  String get setupGotIt => 'சரி';

  @override
  String get setupSaved =>
      'சேமிக்கப்பட்டது. உங்கள் பரிந்துரைகள் இப்போது இதைப் பயன்படுத்துகின்றன.';

  @override
  String get profSlotMorning => 'காலை';

  @override
  String get profSlotMorningDetail =>
      'மென்மையான நீட்சிப் பயிற்சியும் ஒரு செக்-இன்னும்';

  @override
  String get profSlotMidday => 'நண்பகல்';

  @override
  String get profSlotMiddayDetail => 'சிறிய மூச்சுப் பயிற்சி மீட்டமைப்பு';

  @override
  String get profSlotEvening => 'மாலை';

  @override
  String get profSlotEveningDetail => 'இன்று எப்படி இருந்தது?';

  @override
  String get profSlotWindDown => 'ஓய்வுத் தயாரிப்பு';

  @override
  String get profSlotWindDownDetail => 'தூக்கத்துக்கான உடல் ஸ்கேன்';

  @override
  String get profTopicAppointments => 'சந்திப்பு நினைவூட்டல்கள்';

  @override
  String get profTopicAppointmentsDetail =>
      'முந்தைய நாளும், 10 நிமிடங்கள் முன்பும்';

  @override
  String get profTopicResults => 'முடிவுகள் தயார்';

  @override
  String get profTopicResultsDetail =>
      'ஒரு சோதனை அல்லது அறிக்கை படிக்கத் தயாரானதும்';

  @override
  String get profTopicInsights => 'வாராந்திர மதிப்பாய்வு';

  @override
  String get profTopicInsightsDetail =>
      'ஞாயிறு மாலை, உங்கள் வாரத்தின் சிறிய பார்வை';

  @override
  String get profTopicCompanion => 'துணையின் செக்-இன்கள்';

  @override
  String get profTopicCompanionDetail =>
      'ஒரு உரையாடலைத் தொடர அவ்வப்போது ஒரு நினைவூட்டல்';

  @override
  String get profConsentAccountTitle => 'என் கணக்கை இயக்கு';

  @override
  String get profConsentAccountBody =>
      'Mettafy எனக்கு வேலை செய்ய, என் சுயவிவரம், செக்-இன்கள், முடிவுகளைச் சேமி.';

  @override
  String get profConsentPersonalisationTitle => 'பரிந்துரைகளைத் தனிப்பயனாக்கு';

  @override
  String get profConsentPersonalisationBody =>
      'வழக்கங்கள், பரிந்துரைகள், போக்குகளை வடிவமைக்க என் பதில்களையும் செயல்பாடுகளையும் பயன்படுத்து.';

  @override
  String get profConsentClinicalTitle => 'என் நிபுணருடன் பகிர்';

  @override
  String profConsentClinicalBody(String pro) {
    return 'முன்பதிவு செய்த ஆலோசனைகளுக்கு மட்டும், நான் தேர்ந்தெடுக்கும் முடிவுகளையும் சுருக்கங்களையும் $pro பார்க்க அனுமதி.';
  }

  @override
  String get profConsentAiTitle => 'AI செயலாக்கம்';

  @override
  String get profConsentAiBody =>
      'எனக்குப் பதிலளிக்க, AI துணை என் முடிவுகளையும் செக்-இன்களையும் படிக்க அனுமதி. இது மருத்துவர் அல்ல.';

  @override
  String get profConsentAudioTitle => 'குரல் பதிவு';

  @override
  String get profConsentAudioBody =>
      'குரல் செக்-இன்களுக்கு என் குரலைப் பதிவு செய். நான் தேர்ந்தெடுக்காவிட்டால் வைக்கப்படாது; தேர்ந்தெடுத்தால் 7 நாட்களுக்குப் பிறகு நீக்கப்படும்.';

  @override
  String get profConsentVideoTitle => 'வீடியோ பதிவு';

  @override
  String get profConsentVideoBody =>
      'ஒரு செக்-இன்னுக்கு வீடியோ பதிவு செய். அந்த அமர்வுக்கு மட்டுமே பயன்படும், உணர்ச்சிகளுக்காக ஒருபோதும் பகுப்பாய்வு செய்யப்படாது.';

  @override
  String get profConsentRemindersTitle => 'நினைவூட்டல்கள்';

  @override
  String get profConsentRemindersBody =>
      'என் வழக்கத்துக்கும் சந்திப்புகளுக்கும் மென்மையான நினைவூட்டல்களை அனுப்பு.';

  @override
  String get profConsentImprovementTitle => 'Mettafy-ஐ மேம்படுத்த உதவு';

  @override
  String get profConsentImprovementBody =>
      'ஆராய்ச்சிக்கும் தயாரிப்பை மேம்படுத்தவும், அடையாளம் நீக்கப்பட்ட, ஒருங்கிணைந்த தரவைப் பயன்படுத்து. என் மருத்துவ அல்லது மீடியா தரவில் மாடல்களைப் பயிற்றுவிக்க ஒருபோதும் பயன்படுத்தப்படாது.';

  @override
  String get profYourProfessional => 'உங்கள் நிபுணர்';

  @override
  String get profViaOnboarding => 'தொடக்க அமைப்பு';

  @override
  String get profViaSettings => 'அமைப்புகள்';

  @override
  String get profViaVoiceCheckIn => 'குரல் செக்-இன்';

  @override
  String get profViaBooking => 'முன்பதிவு';

  @override
  String get profViaCompanion => 'துணை';

  @override
  String get profRetRecordings => 'குரல் மற்றும் வீடியோ பதிவுகள்';

  @override
  String get profRetRecordingsKept =>
      'நீங்கள் தேர்ந்தெடுக்காவிட்டால் வைக்கப்படாது';

  @override
  String get profRetRecordingsDetail =>
      'பதிவை வைத்துக்கொண்டால், அது 7 நாட்களுக்குப் பிறகு நீக்கப்படும்.';

  @override
  String get profRetConversations => 'துணையுடனான உரையாடல்கள்';

  @override
  String get profRetConversationsKept => 'நீங்கள் நீக்கும் வரை';

  @override
  String get profRetConversationsDetail =>
      'எந்த நேரத்திலும் ஒன்றையோ அனைத்தையுமோ நீக்கலாம்.';

  @override
  String get profRetCheckIns => 'செக்-இன்களும் மனநிலையும்';

  @override
  String get profRetWhileOpen => 'உங்கள் கணக்கு செயலில் இருக்கும் வரை';

  @override
  String get profRetDeletedWithAccount => 'உங்கள் கணக்குடன் நீக்கப்படும்.';

  @override
  String get profRetScreening => 'பரிசோதனை முடிவுகள்';

  @override
  String get profRetClinicalNotes => 'மருத்துவக் குறிப்புகள்';

  @override
  String get profRetClinicalNotesKept => 'சட்டம் கோரும் அளவுக்கு';

  @override
  String get profRetClinicalNotesDetail =>
      'மருத்துவப் பதிவு விதிகளின் கீழ் உங்கள் நிபுணரால் எழுதப்பட்டு வைக்கப்படுகின்றன.';

  @override
  String get profSeeYou => 'நீங்கள்';

  @override
  String get profSeeYouSees => 'உங்கள் கணக்கில் உள்ள அனைத்தும்.';

  @override
  String get profSeePro => 'உங்கள் நிபுணர்';

  @override
  String get profSeeProSees =>
      'முன்பதிவு செய்த ஆலோசனைக்கு நீங்கள் பகிர்வது மட்டும். நீங்கள் பகிர்வதை நிறுத்தியதும் அணுகல் முடியும்.';

  @override
  String get profSeeProNever =>
      'நீங்கள் சுருக்கத்தைப் பகிராவிட்டால், துணையுடனான உங்கள் உரையாடல்கள்.';

  @override
  String get profSeeAi => 'AI துணை';

  @override
  String get profSeeAiSees =>
      'AI செயலாக்கம் இயக்கத்தில் இருக்கும்போது, உங்கள் முடிவுகளும் செக்-இன்களும்.';

  @override
  String get profSeeAiNever =>
      'மருத்துவக் குறிப்புகள். பகிரப்பட்ட பராமரிப்புத் திட்டத்தைப் படிக்கலாம், ஆனால் ஒருபோதும் மாற்றாது.';

  @override
  String get profSeeAdmins => 'Mettafy நிர்வாகிகள்';

  @override
  String get profSeeAdminsSees =>
      'நிர்வாகத்துக்காக, கணக்கு நிலையும் பாதுகாப்பு நிகழ்வுகளும்.';

  @override
  String get profSeeAdminsNever =>
      'எந்தக் குறிப்பு, முடிவு அல்லது உரையாடலின் உள்ளடக்கமும்.';

  @override
  String get profSeeOthers => 'முதலாளிகளும் மற்றவர்களும்';

  @override
  String get profSeeOthersSees => 'உங்களைப் பற்றி எதுவும் இல்லை.';

  @override
  String get profSeeOthersNever => 'எந்தத் தனிப்பட்ட தரவும், ஒருபோதும்.';

  @override
  String get profGrantNothing => 'இப்போது எதுவும் இல்லை';

  @override
  String get profGrantCatScreening => 'பரிசோதனை முடிவுகள்';

  @override
  String get profGrantCatTrends => 'போக்குகள்';

  @override
  String get profGrantCatAiSummaries => 'AI சுருக்கங்கள்';

  @override
  String get profGrantCatCheckIns => 'செக்-இன்கள்';

  @override
  String get profGoalSleep => 'நன்றாகத் தூங்க';

  @override
  String get profGoalCalm => 'அமைதியாக உணர';

  @override
  String get profGoalStress => 'மன அழுத்தத்தைச் சமாளிக்க';

  @override
  String get profGoalMood => 'மனநிலையை உயர்த்த';

  @override
  String get profGoalFocus => 'நன்றாகக் கவனம் செலுத்த';

  @override
  String get profGoalHabit => 'தினசரி பழக்கத்தை உருவாக்க';

  @override
  String get profDeviceBrowser => 'இந்த பிரவுசர்';

  @override
  String get profDevicePhone => 'இந்த ஃபோன்';

  @override
  String get profDeviceIos => 'இந்த iPhone அல்லது iPad';

  @override
  String get profDeviceWindows => 'இந்த Windows கணினி';

  @override
  String get profDeviceMac => 'இந்த Mac';

  @override
  String get profDeviceOther => 'இந்தச் சாதனம்';

  @override
  String get profDeviceActiveNow => 'இப்போது செயலில்';

  @override
  String get profTopicAll => 'அனைத்தும்';

  @override
  String get profTopicSleep => 'தூக்கம்';

  @override
  String get profTopicStress => 'மன அழுத்தம்';

  @override
  String get profTopicMood => 'மனநிலை';

  @override
  String get profTopicCare => 'பராமரிப்பு பெறுதல்';

  @override
  String get profTopicPrivacy => 'தனியுரிமை';

  @override
  String get profGuideSleepTitle => 'ஓய்வுக்குத் தயாராக ஏன் நேரம் ஆகிறது';

  @override
  String get profGuideSleepSummary =>
      'தூக்கத்துக்கு முந்தைய ஒரு மணி நேரத்தில் என்ன நடக்கிறது, அதற்கு உதவ மூன்று சிறிய வழிகள்.';

  @override
  String get profGuideSleepBody1 =>
      'நீங்கள் படுப்பதற்கு நீண்ட நேரம் முன்பே உங்கள் உடல் தூக்கத்துக்குத் தயாராகத் தொடங்குகிறது. பிரகாசமான திரைகள், வேலைச் செய்திகள், பரபரப்பான எண்ணங்கள் அந்தச் செயல்முறையைத் தாமதப்படுத்தலாம்.';

  @override
  String get profGuideSleepBody2 =>
      'ஒரு நிலையான ஓய்வுத் தயாரிப்பு நேரத்தை வையுங்கள், அதன் பிறகு விளக்குகளை மங்கலாக்குங்கள், படுக்கையில் ஒரு சிறிய உடல் ஸ்கேன் செய்யுங்கள்.';

  @override
  String get profGuideSleepBody3 =>
      'தூக்கப் பிரச்சினைகள் பல வாரங்கள் நீடித்தாலோ உங்கள் நாட்களைப் பாதித்தாலோ, ஒரு நிபுணரிடம் பேசுங்கள்.';

  @override
  String get profGuideStressTitle => 'மன அழுத்தம்: அது என்ன, எது உதவும்';

  @override
  String get profGuideStressSummary =>
      'மன அழுத்தம் ஒரு இயல்பான எதிர்வினை. அதை முன்கூட்டியே கவனித்துக் குறைப்பது எப்படி என்று இங்கே.';

  @override
  String get profGuideStressBody1 =>
      'சிறிது நேர மன அழுத்தம் நாம் செயல்பட உதவுகிறது. அது தொடர்ந்து இருந்தால், தூக்கம், மனநிலை, கவனம் பாதிக்கப்படலாம்.';

  @override
  String get profGuideStressBody2 =>
      'நீண்ட வெளிமூச்சுடன் மெதுவான மூச்சு, ஒரு சிறிய நடை, அல்லது நீங்கள் உணர்வதற்குப் பெயரிடுவது சில நிமிடங்களில் அதைக் குறைக்கலாம்.';

  @override
  String get profGuideLowTitle => 'சோர்வான நாட்களும் அவற்றை எதிர்கொள்வதும்';

  @override
  String get profGuideLowSummary =>
      'எல்லாமே கனமாகத் தோன்றும் நாட்களுக்குச் சிறிய படிகள்.';

  @override
  String get profGuideLowBody1 =>
      'சோர்வான நாளில், சிறியதாக இலக்கு வையுங்கள்: ஒரு கிளாஸ் தண்ணீர், ஒரு நண்பருக்கு ஒரு செய்தி, வெளியே ஐந்து நிமிடங்கள்.';

  @override
  String get profGuideLowBody2 =>
      'இரண்டு வாரங்கள் அல்லது அதற்கு மேலாகப் பெரும்பாலான நாட்கள் மனம் சோர்வாக இருந்தால், ஒரு நிபுணர் உதவ முடியும்.';

  @override
  String get profGuideChooseTitle => 'ஒரு நிபுணரைத் தேர்ந்தெடுத்தல்';

  @override
  String get profGuideChooseSummary =>
      'மனநல மருத்துவரா, உளவியலாளரா, ஆலோசகரா? ஒவ்வொருவரும் என்ன செய்கிறார்கள், எப்படித் தேர்ந்தெடுப்பது.';

  @override
  String get profGuideChooseBody1 =>
      'மனநல மருத்துவர்கள் நோயறியவும் மருந்து பரிந்துரைக்கவும் கூடிய மருத்துவர்கள். உளவியலாளர்களும் ஆலோசகர்களும் பேச்சு சிகிச்சைகளை வழங்குகிறார்கள்.';

  @override
  String get profGuideChooseBody2 =>
      'மொழி, நாளின் நேரம், முறை ஆகியவற்றின்படி வடிகட்டலாம், எப்போது வேண்டுமானாலும் நிபுணரை மாற்றலாம்.';

  @override
  String get profGuideScreeningTitle => 'பரிசோதனை முடிவின் பொருள் என்ன';

  @override
  String get profGuideScreeningSummary =>
      'பரிசோதனை முடிவு ஒரு உரையாடலுக்கான தொடக்கப் புள்ளி, நோயறிதல் அல்ல.';

  @override
  String get profGuideScreeningBody1 =>
      'கேள்வித்தாள்கள் கவனம் தேவைப்படும் பகுதிகளைச் சுட்டிக்காட்டுகின்றன. தகுதியான நிபுணர் மட்டுமே நோயறிய முடியும்.';

  @override
  String get profGuideScreeningBody2 =>
      'முடிவுகள் நடுநிலையான வரம்புகளில் காட்டப்படுகின்றன, அவற்றை யார் பார்க்கலாம் என்பதை நீங்களே முடிவு செய்கிறீர்கள்.';

  @override
  String get profGuideDataTitle => 'உங்கள் தரவு, உங்கள் தேர்வு';

  @override
  String get profGuideDataSummary =>
      'Mettafy எதை வைத்திருக்கிறது, எவ்வளவு காலம், அதை எப்படி உங்களுடன் எடுத்துச் செல்வது.';

  @override
  String get profGuideDataBody1 =>
      'உங்கள் தரவின் ஒவ்வொரு பயன்பாட்டுக்கும் தனி ஒப்புதல் உண்டு, விருப்பத்துக்குரிய எதையும் அணைக்கலாம்.';

  @override
  String get profGuideDataBody2 =>
      'அமைப்புகள் → தனியுரிமையும் தரவும் பகுதியில் நகலை ஏற்றுமதி செய்யலாம் அல்லது நீக்கக் கோரலாம்.';

  @override
  String get profFaqTherapyQ => 'Mettafy சிகிச்சைக்கு மாற்றா?';

  @override
  String get profFaqTherapyA =>
      'இல்லை. Mettafy அன்றாடம் உங்கள் நலவாழ்வுக்கு உதவுகிறது, தகுதியான நிபுணர்களை அணுக உதவுகிறது. இது நோயறிதலோ சிகிச்சையோ செய்யாது.';

  @override
  String get profFaqClinicianQ => 'AI துணை ஒரு மருத்துவரா?';

  @override
  String get profFaqClinicianA =>
      'இல்லை. துணை ஒரு AI. இது நீங்கள் சிந்திக்கவும் செயல்பாடுகளைக் கண்டறியவும் உதவும், தேவைப்படும்போது மனிதர்களிடம் வழிநடத்தும்.';

  @override
  String get profFaqWatchQ => 'என் உரையாடல்களை யாராவது கண்காணிக்கிறார்களா?';

  @override
  String get profFaqWatchA =>
      'உங்கள் உரையாடல்களை யாரும் நேரடியாகக் கண்காணிப்பதில்லை. Mettafy ஒரு அவசர சேவை அல்ல. அவசர உதவி தேவைப்பட்டால், உடனடி உதவியைப் பயன்படுத்துங்கள்.';

  @override
  String get profFaqResultsQ => 'என் முடிவுகளை யார் பார்க்க முடியும்?';

  @override
  String get profFaqResultsA =>
      'முன்பதிவு செய்த ஆலோசனைக்காக ஒரு நிபுணருடன் பகிர நீங்கள் தேர்ந்தெடுக்காவிட்டால், நீங்கள் மட்டுமே. எப்போது வேண்டுமானாலும் பகிர்வதை நிறுத்தலாம்.';

  @override
  String get profFaqCrisisQ => 'அவசர உதவி Pro-வின் பகுதியா?';

  @override
  String get profFaqCrisisA =>
      'இல்லை. உடனடி உதவி, அவசர உதவி எண்கள், நிலைப்படுத்தல் பயிற்சிகள் எல்லாருக்கும் எப்போதும் இலவசம்.';

  @override
  String get profFaqDeleteQ => 'என் தரவை எப்படி நீக்குவது?';

  @override
  String get profFaqDeleteA =>
      'அமைப்புகள் → தனியுரிமையும் தரவும் பகுதிக்குச் செல்லுங்கள். பதிவுகள், உரையாடல்கள், முடிவுகள் ஒவ்வொன்றையும் ஒரே படியில் நீக்கலாம், அல்லது உங்கள் முழுக் கணக்கையும் நீக்கலாம்.';

  @override
  String get profProfileTitle => 'சுயவிவரம்';

  @override
  String get profSettingsTitle => 'அமைப்புகள்';

  @override
  String get profDisclaimer =>
      'Mettafy நலவாழ்வுக்கு உதவுகிறது. இது நோயறிதல் செய்யாது.';

  @override
  String get profResourcesTitle => 'வளங்கள்';

  @override
  String get profResourcesSubtitle =>
      'வழிகாட்டிகள், பதில்கள், அழைக்க வேண்டிய நபர்கள்.';

  @override
  String get profGuidesHeader => 'வழிகாட்டிகள்';

  @override
  String get profCommonQuestions => 'பொதுவான கேள்விகள்';

  @override
  String profAccountCardLabel(String name) {
    return 'கணக்கு, $name';
  }

  @override
  String get profGroupAccount => 'கணக்கு';

  @override
  String get profPlanProSubtitle => 'Mettafy Pro. உடனடி உதவி எப்போதும் இலவசம்';

  @override
  String get profPlanFreeSubtitle =>
      'இலவசத் திட்டம். உடனடி உதவி எப்போதும் இலவசம்';

  @override
  String get profGroupPrivacy => 'தனியுரிமை';

  @override
  String get profGroupPreferences => 'விருப்பங்கள்';

  @override
  String get profAppearance => 'தோற்றம்';

  @override
  String get profGroupSupport => 'உதவி';

  @override
  String get profHelpNow => 'உடனடி உதவி';

  @override
  String get profHelpNowSubtitle =>
      'அவசர உதவி எண்களும் நிலைப்படுத்தலும். எப்போதும் இலவசம்.';

  @override
  String get profSecAccount => 'கணக்கு';

  @override
  String get profSecAccountSub => 'பெயர், மின்னஞ்சல், உள்நுழைவு, சாதனங்கள்';

  @override
  String get profSecAccountIntro =>
      'உங்களை அடையாளப்படுத்தும் விவரங்களும், உள்நுழைந்துள்ள சாதனங்களும்.';

  @override
  String get profSecNotifications => 'அறிவிப்புகள்';

  @override
  String get profSecNotificationsSub =>
      'நினைவூட்டல்கள், அமைதி நேரம், அனைத்தையும் இடைநிறுத்து';

  @override
  String get profSecNotificationsIntro =>
      'Mettafy எப்போது உங்களுக்கு நினைவூட்டலாம் என்பதைத் தேர்ந்தெடுங்கள். அறிவிப்புகள் பூட்டுத் திரையில் முடிவுகள், நிபுணர் பெயர்கள் அல்லது உரையாடல் உரையை ஒருபோதும் காட்டாது.';

  @override
  String get profSecPrivacy => 'தனியுரிமையும் தரவும்';

  @override
  String get profSecPrivacySub =>
      'அணுகல், ஏற்றுமதி, நீக்கம், வைத்திருக்கும் காலம்';

  @override
  String get profSecPrivacyIntro =>
      'உங்கள் தரவு உங்களுடையது. எது வைக்கப்பட்டுள்ளது என்று பாருங்கள், நகலை எடுங்கள், அல்லது நீக்கச் சொல்லுங்கள்.';

  @override
  String get profSecConsents => 'ஒப்புதல்கள்';

  @override
  String get profSecConsentsSub =>
      'நீங்கள் எதற்கு, எப்போது ஒப்புக்கொண்டீர்கள், அதை எப்படி மாற்றுவது';

  @override
  String get profSecConsentsIntro =>
      'உங்கள் தரவின் ஒவ்வொரு பயன்பாட்டுக்கும் தனி ஒப்புதல் உண்டு. விருப்பத்துக்குரியவற்றை எப்போது வேண்டுமானாலும் அணைக்கலாம், ஒவ்வொரு மாற்றமும் பதிவு செய்யப்படும்.';

  @override
  String get profSecAccessibility => 'அணுகல்தன்மை';

  @override
  String get profSecAccessibilitySub =>
      'எழுத்து அளவு, அசைவு, வசனங்கள், மாறுபாடு';

  @override
  String get profSecAccessibilityIntro =>
      'Mettafy-ஐப் படிக்க, கேட்க, பயன்படுத்த எளிதாக்குங்கள். உங்கள் சாதன அமைப்புகளும் எப்போதும் மதிக்கப்படும்.';

  @override
  String get profSecSubscription => 'சந்தா';

  @override
  String get profSecSubscriptionSub =>
      'உங்கள் திட்டம். உடனடி உதவி எப்போதும் இலவசம்';

  @override
  String get profSecSubscriptionIntro =>
      'உங்களுக்கு ஏற்ற திட்டத்தைத் தேர்ந்தெடுங்கள். பாதுகாப்பு உதவி ஒருபோதும் எந்தத் திட்டத்தின் பகுதியும் அல்ல.';

  @override
  String get profSecLanguage => 'மொழி';

  @override
  String get profSecLanguageSub => 'Mettafy பேசும் மொழி';

  @override
  String get profSecLanguageIntro =>
      'இன்னும் மொழிபெயர்க்கப்படாத உள்ளடக்கம் ஆங்கிலத்தில் காட்டப்படும்.';

  @override
  String get profSecAppearance => 'தோற்றம்';

  @override
  String get profSecAppearanceSub =>
      'வெளிர், இருண்ட அல்லது உங்கள் சாதனத்தைப் பின்பற்று';

  @override
  String get profSecAppearanceIntro =>
      'இருண்ட தீம் ஒரு முழுமையான தீம், நிறங்களைத் தலைகீழாக்குவது அல்ல.';

  @override
  String get profSecHelp => 'உதவியும் சட்டத் தகவல்களும்';

  @override
  String get profSecHelpSub => 'உதவி, விதிமுறைகள், தனியுரிமை அறிவிப்பு';

  @override
  String get profSecHelpIntro =>
      'பதில்கள், பேச வேண்டிய நபர்கள், Mettafy-ஐ நிர்வகிக்கும் ஆவணங்கள்.';

  @override
  String get profSaveIdle =>
      'ஒவ்வொரு சாதனத்திலும், உங்கள் கணக்கில் சேமிக்கப்பட்டது.';

  @override
  String get profSaveSaving => 'சேமிக்கிறது…';

  @override
  String get profSaveSaved => 'உங்கள் கணக்கில் சேமிக்கப்பட்டது.';

  @override
  String get profSaveFailed =>
      'இன்னும் உங்கள் கணக்கில் சேமிக்கப்படவில்லை. இந்தச் சாதனத்தில் இது பொருந்தும்; நீங்கள் மீண்டும் ஆன்லைனுக்கு வந்ததும் மீண்டும் மாற்றுங்கள்.';

  @override
  String get profSearchGuides => 'வழிகாட்டிகளைத் தேடு';

  @override
  String get profA11yTextSize => 'எழுத்து அளவு';

  @override
  String profPercent(int percent) {
    return '$percent%';
  }

  @override
  String profPercentSpoken(int percent) {
    return '$percent சதவீதம்';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent%. உங்கள் சாதனத்தின் எழுத்து அளவு இதன் மேல் சேர்க்கப்படும்.';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent% · இயல்புநிலை. உங்கள் சாதனத்தின் எழுத்து அளவு இதன் மேல் சேர்க்கப்படும்.';
  }

  @override
  String get profA11yMotion => 'அசைவு';

  @override
  String get profA11yReduceMotion => 'அசைவைக் குறை';

  @override
  String get profA11yReduceMotionSystem =>
      'உங்கள் சாதன அமைப்புகளில் இயக்கத்தில் உள்ளது, எனவே Mettafy ஏற்கனவே அசைவின்றி உள்ளது.';

  @override
  String get profA11yReduceMotionBody =>
      'தொடர்ந்து சுழலும் அனிமேஷன்களை நிறுத்தி, நகர்வுகளுக்குப் பதிலாக மென்மையான மங்கல்களைக் காட்டும்.';

  @override
  String get profA11yBreathCount => 'திரையில் மூச்சுகளை எண்ணு';

  @override
  String get profA11yBreathCountBody =>
      'மூச்சு வட்டத்துடன் ஒரு காட்சி எண்ணிக்கை.';

  @override
  String get profA11yHearing => 'கேட்டல்';

  @override
  String get profA11yCaptions => 'இயல்பாக வசனங்கள் இயக்கத்தில்';

  @override
  String get profA11yCaptionsBody =>
      'ஒவ்வொரு வீடியோ அமர்வுக்கும் ஆலோசனைப் பதிவுக்கும்.';

  @override
  String get profA11yTranscripts => 'எழுத்துவடிவங்களைக் காட்டு';

  @override
  String get profA11yTranscriptsBody =>
      'ஒவ்வொரு ஆடியோ அமர்வுக்கும் கீழே படிக்கக்கூடிய எழுத்துவடிவம்.';

  @override
  String get profA11ySeeing => 'பார்வையும் தொடுதலும்';

  @override
  String get profA11yContrast => 'உயர் மாறுபாடு';

  @override
  String get profA11yContrastBody =>
      'வலுவான எல்லைகளும் எழுத்துகளும். நிறம் மட்டுமே ஒருபோதும் பொருளைக் குறிக்காது.';

  @override
  String get profA11yHaptics => 'அதிர்வுப் பின்னூட்டம்';

  @override
  String get profA11yHapticsBody =>
      'மூச்சுக் குறிப்புகளுக்கும் உறுதிப்படுத்தல்களுக்கும் மென்மையான அதிர்வு.';

  @override
  String get profA11yScreenReaders =>
      'Mettafy, TalkBack, VoiceOver, விசைப்பலகை வழிசெலுத்தலுடன் வேலை செய்கிறது. ஒவ்வொரு கட்டுப்பாட்டுக்கும் ஒரு லேபிளும் தெரியும் கவன வளையமும் உண்டு.';

  @override
  String profA11yPreviewLabel(int percent) {
    return '$percent சதவீதத்தில் முன்னோட்டம்';
  }

  @override
  String get profA11yPreview => 'முன்னோட்டம்';

  @override
  String get profA11yPreviewTitle => 'அமைதியான மாலைகள்';

  @override
  String get profA11yPreviewBody =>
      'கடந்த 7 நாட்களில் 5 நாட்கள் செக்-இன் செய்தீர்கள், ஓய்வுக்குத் தயாராக உங்களுக்குக் குறைந்த நேரமே ஆகிறது.';

  @override
  String get profErrorGeneric => 'ஏதோ தவறு நடந்தது. மீண்டும் முயலுங்கள்.';

  @override
  String get profYourDetails => 'உங்கள் விவரங்கள்';

  @override
  String get profChangePassword => 'கடவுச்சொல்லை மாற்று';

  @override
  String get profTwoStepSetupTitle => 'இரண்டு-படிச் சரிபார்ப்பை அமையுங்கள்';

  @override
  String get profNameRequired => 'உங்களை எப்படி அழைப்பது என்று சொல்லுங்கள்';

  @override
  String get profDetailsSaved => 'விவரங்கள் சேமிக்கப்பட்டன';

  @override
  String get profCallYouLabel => 'உங்களை எப்படி அழைக்கட்டும்?';

  @override
  String get profFullName => 'முழுப் பெயர்';

  @override
  String get profFullNameHelper =>
      'நீங்கள் முன்பதிவு செய்யும் நிபுணருக்குக் காட்டப்படும்.';

  @override
  String get profChangeEmailNote =>
      'உங்கள் மின்னஞ்சலை மாற்ற, உதவிக் குழுவைத் தொடர்புகொள்ளுங்கள்.';

  @override
  String get profSave => 'சேமி';

  @override
  String get profCurrentPasswordRequired =>
      'உங்கள் தற்போதைய கடவுச்சொல்லை உள்ளிடுங்கள்';

  @override
  String get profPasswordRule =>
      'குறைந்தது 12 எழுத்துகள். ஒரு சிறிய சொற்றொடர் நன்றாக இருக்கும்.';

  @override
  String get profPasswordsDiffer =>
      'இரண்டு புதிய கடவுச்சொற்களும் வேறுபடுகின்றன';

  @override
  String get profPasswordChanged => 'கடவுச்சொல் மாற்றப்பட்டது';

  @override
  String get profCurrentPassword => 'தற்போதைய கடவுச்சொல்';

  @override
  String get profNewPassword => 'புதிய கடவுச்சொல்';

  @override
  String get profNewPasswordAgain => 'புதிய கடவுச்சொல் மீண்டும்';

  @override
  String get profCodeRequired => '6 இலக்கக் குறியீட்டை உள்ளிடுங்கள்';

  @override
  String get profTwoStepOn => 'இரண்டு-படிச் சரிபார்ப்பு இயக்கத்தில் உள்ளது';

  @override
  String get profTwoStepLoadError => 'அமைப்பைத் தொடங்க முடியவில்லை';

  @override
  String get profTwoStepStep1 =>
      '1. ஒரு அங்கீகரிப்பு ஆப்பில் (Google Authenticator அல்லது Microsoft Authenticator போன்றவை), ஒரு கணக்கைச் சேர்த்து, அமைப்பு விசையை உள்ளிடும் விருப்பத்தைத் தேர்ந்தெடுங்கள்.';

  @override
  String get profSetupKeyCaption => 'அமைப்பு விசை · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return 'அமைப்பு விசை $key';
  }

  @override
  String get profCopySetupKey => 'அமைப்பு விசையை நகலெடு';

  @override
  String get profKeyCopied => 'விசை நகலெடுக்கப்பட்டது';

  @override
  String get profTwoStepTimeBased =>
      'கேட்டால் \"நேர அடிப்படை\" (time based) என்பதைத் தேர்ந்தெடுங்கள். இந்த விசையை ரகசியமாக வையுங்கள்.';

  @override
  String get profTwoStepStep2 =>
      '2. ஆப் காட்டும் 6 இலக்கக் குறியீட்டை உள்ளிடுங்கள்.';

  @override
  String get profCode => 'குறியீடு';

  @override
  String get profChecking => 'சரிபார்க்கிறது…';

  @override
  String get profTurnOn => 'இயக்கு';

  @override
  String get profConsentsLoadError => 'உங்கள் ஒப்புதல்களை ஏற்ற முடியவில்லை';

  @override
  String get profCheckConnection =>
      'இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';

  @override
  String get profConsentsIntro =>
      'ஒரு ஒப்புதலை அணைத்தால், இனிமேல் அந்தப் பயன்பாடு நிறுத்தப்படும். ஏற்கனவே சேமிக்கப்பட்டதை அது நீக்காது; அதைத் தனியுரிமையும் தரவும் பகுதியில் செய்யலாம்.';

  @override
  String get profAuditTrail => 'தணிக்கைப் பதிவு';

  @override
  String get profAuditTrailBody =>
      'நீங்கள் செய்த ஒவ்வொரு தேர்வும், புதியது முதலில்.';

  @override
  String get profShowFewer => 'குறைவாகக் காட்டு';

  @override
  String profShowAllChanges(int count) {
    return 'எல்லா $count மாற்றங்களையும் காட்டு';
  }

  @override
  String get profConsentOffPersonalisation =>
      'பரிந்துரைகளும் வழக்கங்களும் உங்களுக்கு ஏற்ப மாறுவது நின்றுவிடும், போக்குகள் புதுப்பிக்கப்படாது. உங்கள் வழக்கம் அப்படியே இருக்கும்.';

  @override
  String profConsentOffClinical(String pro) {
    return 'நீங்கள் பகிர்ந்த எதையும் $pro இனி பார்க்க முடியாது. உங்கள் சந்திப்பு முன்பதிவு அப்படியே இருக்கும்.';
  }

  @override
  String get profConsentOffAi =>
      'துணை உங்கள் முடிவுகளையும் செக்-இன்களையும் படிப்பதை நிறுத்தும். பொதுவான விஷயங்களில் அது இன்னும் உங்களுடன் பேசலாம்.';

  @override
  String get profConsentOffAudio =>
      'குரல் செக்-இன்கள் கிடைக்காது. எப்போதும் பதிலாகத் தட்டச்சு செய்யலாம்.';

  @override
  String get profConsentOffVideo =>
      'வீடியோ செக்-இன்கள் கிடைக்காது. வேறு எதுவும் மாறாது.';

  @override
  String get profConsentOffReminders =>
      'Mettafy உங்களுக்கு நினைவூட்டல்கள் அனுப்புவதை நிறுத்தும். முன்பதிவு உறுதிப்படுத்தல்கள் மின்னஞ்சலில் தொடர்ந்து வரும்.';

  @override
  String get profConsentOffImprovement =>
      'அடையாளம் நீக்கப்பட்ட உங்கள் தரவு இனி ஆராய்ச்சிக்கோ Mettafy-ஐ மேம்படுத்தவோ பயன்படுத்தப்படாது.';

  @override
  String profConsentTurnOffTitle(String consent) {
    return '$consent அணைக்கவா?';
  }

  @override
  String get profTurnOff => 'அணை';

  @override
  String get profKeepOn => 'இயக்கத்திலேயே வை';

  @override
  String profConsentTurnedOnToast(String consent) {
    return '$consent இயக்கப்பட்டது. உங்கள் தணிக்கைப் பதிவில் பதிவு செய்யப்பட்டது.';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return '$consent அணைக்கப்பட்டது. உங்கள் தணிக்கைப் பதிவில் பதிவு செய்யப்பட்டது.';
  }

  @override
  String get profRequired => 'தேவை';

  @override
  String get profStatusOn => 'இயக்கத்தில்';

  @override
  String get profStatusOff => 'அணைப்பில்';

  @override
  String profStatusOnSince(String stamp, String via) {
    return '$stamp முதல் இயக்கத்தில் · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return '$stamp முதல் அணைப்பில் · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return '$consent வரலாற்றை மறை';
  }

  @override
  String profShowHistoryOf(String consent) {
    return '$consent வரலாற்றைக் காட்டு';
  }

  @override
  String get profHistory => 'வரலாறு';

  @override
  String get profConsentRequiredNote =>
      'உங்களுக்குக் கணக்கு இருக்கும் வரை இது தேவை. இதைத் திரும்பப் பெற, தனியுரிமையும் தரவும் பகுதியில் உங்கள் கணக்கை நீக்குங்கள்.';

  @override
  String get profTurnedOn => 'இயக்கப்பட்டது';

  @override
  String get profTurnedOff => 'அணைக்கப்பட்டது';

  @override
  String profConsentTurnedOn(String consent) {
    return '$consent இயக்கப்பட்டது';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return '$consent அணைக்கப்பட்டது';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => 'எல்லா நினைவூட்டல்களையும் இடைநிறுத்து';

  @override
  String get profPauseAllOn =>
      'நீங்கள் மீண்டும் இயக்கும் வரை இடைநிறுத்தப்பட்டுள்ளன. முன்பதிவு உறுதிப்படுத்தல்கள் மின்னஞ்சலில் தொடர்ந்து வரும்.';

  @override
  String get profPauseAllOff =>
      'எல்லா நினைவூட்டல்களிலிருந்தும் ஓய்வு எடுங்கள். எதுவும் இழக்கப்படாது.';

  @override
  String get profRoutineReminders => 'வழக்க நினைவூட்டல்கள்';

  @override
  String get profRoutineRemindersBody =>
      'உங்கள் நாளின் ஒவ்வொரு பகுதிக்கும் ஒரு மென்மையான நினைவூட்டல்.';

  @override
  String profSlotReminder(String slot) {
    return '$slot நினைவூட்டல்';
  }

  @override
  String get profOtherNotifications => 'பிற அறிவிப்புகள்';

  @override
  String get profQuietHours => 'அமைதி நேரம்';

  @override
  String get profQuietHoursBody =>
      'இந்த நேரங்களுக்கு இடையே நினைவூட்டல்கள் இல்லை.';

  @override
  String get profQuietFrom => 'முதல்';

  @override
  String get profQuietStart => 'அமைதி நேரம் தொடக்கம்';

  @override
  String get profQuietUntil => 'வரை';

  @override
  String get profQuietEnd => 'அமைதி நேரம் முடிவு';

  @override
  String get profLockScreenNote =>
      'அறிவிப்புகள் பூட்டுத் திரையில் முடிவுகள், நிபுணர் பெயர்கள் அல்லது உரையாடல் உரையை ஒருபோதும் காட்டாது.';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return '$slot நினைவூட்டல் நேரம், $time. மாற்று';
  }

  @override
  String get profOwnDataTitle => 'உங்கள் தரவு உங்களுடையது';

  @override
  String get profOwnDataBody =>
      'முன்பதிவு செய்த ஆலோசனைக்காக நீங்கள் பகிர்ந்த பிறகே ஒரு நிபுணர் உங்கள் முடிவுகளைப் பார்ப்பார், நீங்கள் பகிர்வதை நிறுத்தியதும் அணுகலை இழப்பார்.';

  @override
  String get profRequestsLoadError =>
      'உங்கள் தரவுக் கோரிக்கைகளை ஏற்ற முடியவில்லை';

  @override
  String get profYourData => 'உங்கள் தரவு';

  @override
  String get profSeeWhatWeHold => 'நாங்கள் வைத்திருப்பதைப் பாருங்கள்';

  @override
  String get profSeeWhatWeHoldSub =>
      'உங்கள் கணக்கில் உள்ள ஒவ்வொரு வகைத் தரவும்';

  @override
  String get profManageConsents => 'ஒப்புதல்களை நிர்வகி';

  @override
  String get profManageConsentsSub =>
      'உங்கள் தரவின் ஒவ்வொரு பயன்பாட்டையும் இயக்கு அல்லது அணை';

  @override
  String get profDeleteOneStep => 'ஒரே படியில் நீக்கு';

  @override
  String get profDeleteOneStepBody =>
      'இவை ஒவ்வொன்றும் இந்தச் சாதனத்திலிருந்தும் எங்கள் சர்வர்களிலிருந்தும் இப்போதே நீக்கப்படும்.';

  @override
  String get profKeptRecordings => 'வைத்திருக்கும் பதிவுகள்';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary. செக்-இன் சுருக்கங்கள் இருக்கும்';
  }

  @override
  String get profEverySavedConversation => 'சேமித்த ஒவ்வொரு உரையாடலும்';

  @override
  String get profEveryResult => 'ஒவ்வொரு முடிவும்';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary. பகிரப்பட்ட நகல்களும் திரும்பப் பெறப்படும்';
  }

  @override
  String get profDeletionRequested => 'நீக்கம் கோரப்பட்டது';

  @override
  String get profDeleteAccountData => 'என் கணக்கையும் தரவையும் நீக்கு';

  @override
  String profCancelBefore(String date) {
    return '$date-க்கு முன் எப்போது வேண்டுமானாலும் ரத்துசெய்யலாம்';
  }

  @override
  String get profDeleteAccountDataSub =>
      'நீங்கள் ரத்துசெய்யாவிட்டால், கேட்ட 30 நாட்களுக்குப் பிறகு முடியும்';

  @override
  String get profDeleteConfirmTitle => 'உங்கள் கணக்கையும் தரவையும் நீக்கவா?';

  @override
  String get profDeleteConfirmBody =>
      'இன்றிலிருந்து 30 நாட்களில் உங்கள் கணக்கை நீக்குவோம். அதுவரை உள்நுழைந்து அதை ரத்து செய்யலாம். அதன் பிறகு உங்கள் தரவு Mettafy-யிலிருந்து பாதுகாப்பான சேமிப்பகத்திற்குச் செல்லும்: அதே மின்னஞ்சல், கடவுச்சொல்லுடன் உள்நுழைந்து அதை மீட்டெடுக்கலாம், அல்லது நிரந்தரமாக அழிக்க எங்களிடம் கேளுங்கள்.';

  @override
  String get profRequestDeletion => 'நீக்கக் கோரு';

  @override
  String get profKeepMyAccount => 'என் கணக்கை வைத்துக்கொள்';

  @override
  String get profDeletionRequestedToast =>
      'நீக்கம் கோரப்பட்டது. ரத்துசெய்ய 30 நாட்களுக்குள் உள்நுழையுங்கள்.';

  @override
  String get profWhatWeHold => 'நாங்கள் வைத்திருப்பவை';

  @override
  String get profLoadErrorThis => 'இதை ஏற்ற முடியவில்லை';

  @override
  String get profWhatWeHoldNote =>
      'உள்ளடக்கத்தைப் பார்க்க ஒரு நகலை ஏற்றுமதி செய்யுங்கள். இங்குள்ள எதுவும் AI மாடல்களைப் பயிற்றுவிக்கப் பயன்படுத்தப்படுவதில்லை.';

  @override
  String get profYourExport => 'உங்கள் ஏற்றுமதி';

  @override
  String profExportCopied(int kb) {
    return 'உங்கள் தரவின் நகல் (JSON, $kb KB) உங்கள் கிளிப்போர்டில் உள்ளது. அதை வைத்துக்கொள்ள ஒரு கோப்பில் ஒட்டுங்கள்.';
  }

  @override
  String get profNotIncludedYet => 'இன்னும் சேர்க்கப்படவில்லை';

  @override
  String get profDone => 'முடிந்தது';

  @override
  String get profExportCopy => 'நகலை ஏற்றுமதி செய்';

  @override
  String get profExportCopySub =>
      'உங்கள் கணக்கில் உள்ள அனைத்தும் அடங்கிய ஒரு கோப்பு';

  @override
  String get profExportRequested => 'ஏற்றுமதி கோரப்பட்டது';

  @override
  String get profExportPreparing => 'உங்கள் ஏற்றுமதி தயாராகிறது';

  @override
  String profExportPreparingSub(String date) {
    return '$date அன்று கோரப்பட்டது. தயாரா என்று பார்க்கத் தட்டுங்கள்.';
  }

  @override
  String get profCancel => 'ரத்துசெய்';

  @override
  String get profCancelExport => 'ஏற்றுமதியை ரத்துசெய்';

  @override
  String get profExportCancelled => 'ஏற்றுமதி ரத்துசெய்யப்பட்டது';

  @override
  String get profExportReady => 'உங்கள் ஏற்றுமதி தயார்';

  @override
  String get profExportAvailable7 => '7 நாட்களுக்குக் கிடைக்கும்';

  @override
  String profExportAvailableUntil(String date) {
    return '$date வரை கிடைக்கும்';
  }

  @override
  String get profRemove => 'நீக்கு';

  @override
  String get profRemoveExport => 'இந்த ஏற்றுமதியை நீக்கு';

  @override
  String get profExportRemoved => 'ஏற்றுமதி நீக்கப்பட்டது';

  @override
  String get profDownload => 'பதிவிறக்கு';

  @override
  String profDeleteWhatTitle(String what) {
    return '$what நீக்கவா?';
  }

  @override
  String get profDeleteWhatBody =>
      'இதைத் திரும்பப் பெற முடியாது. மற்ற அனைத்தும் அப்படியே இருக்கும்.';

  @override
  String get profDelete => 'நீக்கு';

  @override
  String profDeletedToast(String what) {
    return '$what நீக்கப்பட்டது';
  }

  @override
  String get profDeleting => 'நீக்குகிறது…';

  @override
  String profDeleteWhatLabel(String what) {
    return '$what நீக்கு';
  }

  @override
  String get profDeletionCancelled =>
      'நீக்கம் ரத்துசெய்யப்பட்டது. எதுவும் நீக்கப்படவில்லை.';

  @override
  String profDeletionPendingTitle(String date) {
    return 'உங்கள் கணக்கு $date அன்று நீக்கப்படும்';
  }

  @override
  String get profDeletionPendingBody =>
      'அதுவரை எல்லாம் வழக்கம்போல் வேலை செய்யும். மனம் மாறினால் ரத்துசெய்யுங்கள்.';

  @override
  String get profCancelDeletion => 'நீக்கக் கோரிக்கையை ரத்துசெய்';

  @override
  String get profRetentionTitle => 'எவ்வளவு காலம் வைத்திருக்கிறோம்';

  @override
  String get profWhoSeesTitle => 'யார் எதைப் பார்க்கலாம்';

  @override
  String profSees(String what) {
    return 'பார்ப்பவை: $what';
  }

  @override
  String profNever(String what) {
    return 'ஒருபோதும் இல்லை: $what';
  }

  @override
  String get profNoGrants =>
      'இப்போது எந்த நிபுணரும் உங்களுடைய எதையும் பார்க்க முடியாது.';

  @override
  String get profGrantPaused =>
      'இடைநிறுத்தப்பட்டது. ஒப்புதல்கள் பகுதியில் நிபுணர்களுடன் பகிர்வது அணைக்கப்பட்டுள்ளது';

  @override
  String profGrantSees(String categories) {
    return '$categories பார்க்கிறார்';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return '$categories பார்க்கிறார் · $date வரை';
  }

  @override
  String get profGrantsError =>
      'யாருக்கு அணுகல் உள்ளது என்று சரிபார்க்க முடியவில்லை. மீண்டும் முயல்';

  @override
  String get profFreePlan => 'இலவசத் திட்டம்';

  @override
  String profSince(String date) {
    return '$date முதல்';
  }

  @override
  String get profEditProfile => 'சுயவிவரத்தைத் திருத்து';

  @override
  String get profPrivacyButton => 'தனியுரிமை';

  @override
  String get profYourGoals => 'உங்கள் இலக்குகள்';

  @override
  String get profEdit => 'திருத்து';

  @override
  String get profGoalsBody =>
      'இவை உங்கள் வழக்கத்தையும் பரிந்துரைகளையும் வடிவமைக்கின்றன.';

  @override
  String get profGoalsEmpty =>
      'இலக்குகள் எதுவும் தேர்ந்தெடுக்கப்படவில்லை. ஒன்றைத் தேர்ந்தெடுக்கும் வரை பரிந்துரைகள் பொதுவாகவே இருக்கும்.';

  @override
  String get profGoalsSheetTitle => 'உங்களுக்கு எது அதிகம் வேண்டும்?';

  @override
  String get profGoalsSheetBody =>
      'பொருந்தும் அனைத்தையும் தேர்ந்தெடுங்கள். இது உங்கள் வழக்கத்தை வடிவமைக்கும்.';

  @override
  String get profYourCare => 'உங்கள் பராமரிப்பு';

  @override
  String get profAppointments => 'சந்திப்புகள்';

  @override
  String get profNothingBooked => 'எதுவும் முன்பதிவு செய்யப்படவில்லை';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day, $time, $name உடன்';
  }

  @override
  String get profCarePlan => 'பராமரிப்புத் திட்டம்';

  @override
  String get profCarePlanNone =>
      'ஒரு ஆலோசனைக்குப் பிறகு உங்கள் நிபுணர் ஒன்றைப் பகிரலாம்';

  @override
  String profSharedBy(String name) {
    return 'பகிர்ந்தவர் $name';
  }

  @override
  String get profFindProfessional => 'நிபுணரைக் கண்டறியுங்கள்';

  @override
  String get profFindProfessionalSub =>
      'மனநல மருத்துவர்கள், உளவியலாளர்கள், ஆலோசகர்கள்';

  @override
  String get profMore => 'மேலும்';

  @override
  String get profResourcesLinkSub =>
      'வழிகாட்டிகள், கேள்விகள், அவசர உதவி எண்கள்';

  @override
  String get profSettingsLinkSub =>
      'கணக்கு, தனியுரிமை, அறிவிப்புகள், அணுகல்தன்மை';

  @override
  String get profSignOut => 'வெளியேறு';

  @override
  String get profSignOutTitle => 'Mettafy-யிலிருந்து வெளியேறவா?';

  @override
  String get profSignOutBody =>
      'எல்லாம் உங்கள் கணக்கில் சேமிக்கப்பட்டே இருக்கும். உடனடி உதவி உள்நுழையாமலும் வேலை செய்யும்.';

  @override
  String get profNeedHelpNow => 'இப்போதே உதவி தேவையா?';

  @override
  String get profFreeOnEveryPlan => 'எல்லாத் திட்டங்களிலும், எப்போதும் இலவசம்.';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return '$name-ஐ அழை, $number';
  }

  @override
  String get profOpenHelpNow => 'உடனடி உதவியைத் திற';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title. $minutes நிமிட வாசிப்பு.';
  }

  @override
  String profMinRead(int minutes) {
    return '$minutes நிமிட வாசிப்பு';
  }

  @override
  String get profNotMedicalAdvice => 'பொதுவான தகவல், மருத்துவ ஆலோசனை அல்ல.';

  @override
  String get profClose => 'மூடு';

  @override
  String get profNoGuidesTitle => 'பொருந்தும் வழிகாட்டிகள் இல்லை';

  @override
  String get profNoGuidesBody =>
      'வேறு சொல்லையோ தலைப்பையோ முயலுங்கள். உடனடி உதவி எப்போதும் ஒரே தட்டலில் கிடைக்கும்.';

  @override
  String get profClearSearch => 'தேடலை அழி';

  @override
  String get profCancelProTitle => 'Mettafy Pro-வை ரத்துசெய்யவா?';

  @override
  String get profCancelProNoRenew => 'உங்கள் திட்டம் புதுப்பிக்கப்படாது.';

  @override
  String profCancelProBody(String date) {
    return '$date வரை Pro இயக்கத்தில் இருக்கும், பிறகு உங்கள் கணக்கு இலவசத் திட்டத்துக்கு மாறும். எதுவும் நீக்கப்படாது, அவசர உதவி இலவசமாகவே இருக்கும்.';
  }

  @override
  String get profKeepPro => 'Pro-வை வைத்துக்கொள்';

  @override
  String get profCancelPro => 'Pro-வை ரத்துசெய்';

  @override
  String get profProCancelled => 'Pro ரத்துசெய்யப்பட்டது';

  @override
  String profProCancelledUntil(String date) {
    return 'Pro ரத்துசெய்யப்பட்டது. $date வரை இயக்கத்தில் இருக்கும்.';
  }

  @override
  String get profCrisisFreeTitle => 'அவசர உதவி எப்போதும் இலவசம்';

  @override
  String get profCrisisFreeBody =>
      'உடனடி உதவி, அவசர உதவி எண்கள், நிலைப்படுத்தல் பயிற்சிகளுக்கு எந்தத் திட்டத்திலும், உள்நுழைந்திருந்தாலும் இல்லாவிட்டாலும், ஒருபோதும் சந்தா தேவையில்லை. செக்-இன்கள், உங்கள் சந்திப்புகள், உங்கள் தரவை ஏற்றுமதி செய்வது அல்லது நீக்குவதும் ஒருபோதும் Pro-வுக்குப் பின்னால் இல்லை.';

  @override
  String profYearlySave(int percent) {
    return 'ஆண்டுதோறும் · $percent% சேமிப்பு';
  }

  @override
  String get profYearly => 'ஆண்டுதோறும்';

  @override
  String get profMonthly => 'மாதாந்திரம்';

  @override
  String get profPlanFree => 'இலவசம்';

  @override
  String get profPerAlways => 'எப்போதும்';

  @override
  String get profPerYear => 'ஆண்டுக்கு';

  @override
  String get profPerMonth => 'மாதத்துக்கு';

  @override
  String profAboutPerMonth(String amount) {
    return 'மாதத்துக்குச் சுமார் $amount';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return 'மாதாந்திரத்துடன் ஒப்பிடும்போது $amount சேமிக்கிறீர்கள்';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return '12 × $monthly உடன் ஒப்பிடும்போது $amount சேமிக்கிறீர்கள்';
  }

  @override
  String get profPrepaidNote => 'முன்கட்டணம்: இது தானாகப் புதுப்பிக்கப்படாது.';

  @override
  String get profPaymentsUnavailable => 'இப்போது கட்டணம் செலுத்த முடியாது.';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months மாதங்கள் சேர்',
      one: '1 மாதம் சேர்',
    );
    return '$_temp0';
  }

  @override
  String get profGetProYearly => 'ஆண்டுக்கு Pro பெறுங்கள்';

  @override
  String get profGetProMonthly => 'மாதத்துக்கு Pro பெறுங்கள்';

  @override
  String get profConsultSeparate => 'ஆலோசனைகள் தனி';

  @override
  String profConsultSubPro(String percent) {
    return 'ஒவ்வொரு முன்பதிவுக்கும் தனிக் கட்டணம். Pro $percent% குறைக்கும்; நிபுணருக்கு அவரது முழுக் கட்டணமும் கிடைக்கும்.';
  }

  @override
  String profConsultSubFree(String percent) {
    return 'எந்தத் திட்டத்திலும், ஒவ்வொரு முன்பதிவுக்கும் தனிக் கட்டணம். Pro $percent% குறைக்கும்.';
  }

  @override
  String profEndsRenewYearly(String date) {
    return '$date அன்று முடியும் · ஆண்டுக்குப் புதுப்பி';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return '$date அன்று முடியும் · மாதத்துக்குப் புதுப்பி';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return 'நீங்கள் தேர்ந்தெடுத்தபடி, உங்கள் திட்டம் $date அன்று முடியும்.';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months மாதங்கள்',
      one: '1 மாதம்',
    );
    return 'புதுப்பித்தால் $date முதல் $_temp0 சேர்க்கப்பட்டு, ஆலோசனைகளில் $percent% தள்ளுபடி தொடரும். எப்படியிருந்தாலும் நீங்கள் சேமித்த எதுவும் இழக்கப்படாது.';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return 'ஆண்டுக்குப் புதுப்பி · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return 'மாதத்துக்குப் புதுப்பி · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return 'ரத்துசெய்யப்பட்டது. $date வரை Pro இயக்கத்தில் இருக்கும், பிறகு உங்கள் கணக்கு இலவசத் திட்டத்துக்கு மாறும்.';
  }

  @override
  String profPaidUntilYearly(String date) {
    return '$date வரை செலுத்தப்பட்டது (ஆண்டுத் திட்டம்). இது தானாகப் புதுப்பிக்கப்படாது; விரும்பும்போது நேரத்தைச் சேர்க்கலாம்.';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return '$date வரை செலுத்தப்பட்டது (மாதத் திட்டம்). இது தானாகப் புதுப்பிக்கப்படாது; விரும்பும்போது நேரத்தைச் சேர்க்கலாம்.';
  }

  @override
  String get profBillingHistory => 'கட்டண வரலாறு';

  @override
  String get profNoPayments =>
      'இன்னும் கட்டணங்கள் இல்லை. Pro மற்றும் ஆலோசனைகளுக்கான ரசீதுகள் இங்கே தோன்றும்.';

  @override
  String profReceipt(String id) {
    return 'ரசீது $id';
  }

  @override
  String get profDemoNoMoney => 'டெமோ, பணம் எதுவும் எடுக்கப்படவில்லை';

  @override
  String get profStatusPaid => 'செலுத்தப்பட்டது';

  @override
  String get profStatusRefunded => 'திருப்பித் தரப்பட்டது';

  @override
  String get profStatusFailed => 'தோல்வி';

  @override
  String get profStatusPending => 'உறுதிசெய்யப்படுகிறது';

  @override
  String get profYourPlan => 'உங்கள் திட்டம்';

  @override
  String get profMoreSupport => 'மேலும் உதவி';

  @override
  String get profProfileWebSubtitle =>
      'உங்கள் விவரங்கள், உங்கள் இலக்குகள், உங்கள் பராமரிப்பு தொடர்பான அனைத்தும்.';

  @override
  String get profResourcesWebSubtitle =>
      'மருத்துவர்கள் மதிப்பாய்வு செய்த வழிகாட்டிகள், பொதுவான கேள்விகளுக்கான பதில்கள், அழைக்க வேண்டிய நபர்கள்.';

  @override
  String get profHelpNowAlwaysFree => 'உடனடி உதவி, எப்போதும் இலவசம்';

  @override
  String get profSettingsWebSubtitle =>
      'உங்கள் கணக்கு, உங்கள் தனியுரிமை, Mettafy உங்களுக்கு எப்படி வேலை செய்கிறது.';

  @override
  String get profDetailName => 'பெயர்';

  @override
  String get profDetailEmail => 'மின்னஞ்சல்';

  @override
  String get profDetailPhone => 'ஃபோன்';

  @override
  String get profDetailAge => 'வயது';

  @override
  String get profNotAdded => 'சேர்க்கப்படவில்லை';

  @override
  String get profAgeConfirmed =>
      'பெரியவர், 18 அல்லது அதற்கு மேல் (உறுதிசெய்யப்பட்டது)';

  @override
  String get profAgeNotConfirmed => 'உறுதிசெய்யப்படவில்லை';

  @override
  String get profMemberSince => 'உறுப்பினரானது';

  @override
  String get profSignInSecurity => 'உள்நுழைவும் பாதுகாப்பும்';

  @override
  String get profTwoStep => 'இரண்டு-படிச் சரிபார்ப்பு';

  @override
  String get profTwoStepOnBody =>
      'இயக்கத்தில். நீங்கள் உள்நுழையும்போது உங்கள் அங்கீகரிப்பு ஆப்பிலிருந்து ஒரு குறியீட்டைக் கேட்போம்.';

  @override
  String get profTwoStepOffBody =>
      'நீங்கள் உள்நுழையும்போது அங்கீகரிப்பு ஆப்பிலிருந்து ஒரு குறியீட்டைக் கேட்கும்.';

  @override
  String get profTwoStepOffToast =>
      'இரண்டு-படிச் சரிபார்ப்பை அணைக்க, உதவிக் குழுவைத் தொடர்புகொள்ளுங்கள். இது உங்கள் கணக்கை இன்னும் பாதுகாப்பாக வைக்கிறது.';

  @override
  String get profAppLock => 'செயலற்ற நிலைக்குப் பிறகு பூட்டு';

  @override
  String get profAppLockBody =>
      '5 நிமிடங்கள் விலகியிருந்தால் உங்கள் கைரேகை அல்லது PIN கேட்கும்.';

  @override
  String get profBlurPreview => 'ஆப் மாற்றியில் மறை';

  @override
  String get profBlurPreviewBody =>
      'ஆப்களுக்கு இடையே மாறும்போது Mettafy-ஐ மங்கலாக்கு.';

  @override
  String get profSignedInDevices => 'உள்நுழைந்துள்ள சாதனங்கள்';

  @override
  String get profThisDevice => 'இந்தச் சாதனம்';

  @override
  String get profDeleteAccount => 'கணக்கை நீக்கு';

  @override
  String get profDeleteAccountSub =>
      'உங்கள் கணக்கையும் தரவையும் நீக்கக் கோருங்கள்';

  @override
  String get profThemeLight => 'வெளிர்';

  @override
  String get profThemeLightBody => 'பகல் நேரத்துக்கு, பிரகாசமான பின்னணிகள்';

  @override
  String get profThemeDark => 'இருண்ட';

  @override
  String get profThemeDarkBody =>
      'படிநிலை இருண்ட பின்னணிகள், இரவில் கண்ணுக்கு எளிது';

  @override
  String get profThemeMatchDevice => 'என் சாதனத்தைப் பின்பற்று';

  @override
  String get profThemeMatchDeviceBody =>
      'உங்கள் ஃபோன் அல்லது கணினி அமைப்பைப் பின்பற்றும்';

  @override
  String get profThemeSystem => 'சாதனம்';

  @override
  String profOpensHere(String what) {
    return '$what இங்கே திறக்கும்';
  }

  @override
  String get profGuidesAndQuestions => 'வழிகாட்டிகளும் கேள்விகளும்';

  @override
  String get profGuidesAndQuestionsSub =>
      'கட்டுரைகள், பதில்கள், அவசர உதவி வளங்கள்';

  @override
  String get profContactSupport => 'உதவிக் குழுவைத் தொடர்புகொள்';

  @override
  String get profContactSupportSub =>
      'பொதுவாக ஒரு வேலை நாளுக்குள் பதிலளிப்போம்';

  @override
  String get profReportProblem => 'சிக்கலைப் புகாரளி';

  @override
  String get profLegal => 'சட்டத் தகவல்';

  @override
  String get profTerms => 'பயன்பாட்டு விதிமுறைகள்';

  @override
  String get profPrivacyNotice => 'தனியுரிமை அறிவிப்பு';

  @override
  String get profClinicalSafety => 'மருத்துவப் பாதுகாப்பு அறிக்கை';

  @override
  String get profLicences => 'திறந்த மூல உரிமங்கள்';

  @override
  String profVersion(String version) {
    return 'பதிப்பு $version';
  }

  @override
  String get safetyEmergencyServicesName => 'அவசர சேவைகள்';

  @override
  String get safetyEmergencyServicesDetail =>
      'நீங்கள் இப்போது ஆபத்தில் இருந்தால், அல்லது உங்களுக்கே தீங்கு செய்யும் எண்ணங்களின்படி நீங்கள் செயல்படக்கூடும் என்றால்.';

  @override
  String get safetyCrisisLineDetail =>
      'இந்திய அரசு நடத்தும், பயிற்சி பெற்ற ஆலோசகர்களின் இலவச, ரகசியமான உதவி. உங்கள் சொந்த மொழியில் பேசலாம்.';

  @override
  String safetyCallNumber(String number) {
    return '$number அழை';
  }

  @override
  String get safetyTrustedMessage =>
      'எனக்கு இப்போது சரியாக இல்லை, யாராவது கூட இருந்தால் நல்லது. எனக்கு அழைக்க முடியுமா, அல்லது இங்கே வர முடியுமா?';

  @override
  String get safetyCrisisTitle => 'நீங்கள் தனியாக இல்லை';

  @override
  String get safetyCrisisIntro =>
      'இப்போது எல்லாம் தாங்க முடியாததாகத் தோன்றினால், ஒரு மனிதரைத் தொடர்புகொள்ளுங்கள். சரியான வார்த்தைகள் தேவையில்லை, எல்லாவற்றையும் விளக்க வேண்டியதும் இல்லை.';

  @override
  String get safetyCrisisHeader => 'உடனடி உதவி';

  @override
  String get safetyCrisisClose => 'உடனடி உதவியை மூடு';

  @override
  String safetyNumberSemantics(String digits) {
    return 'எண் $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action, $name';
  }

  @override
  String get safetyTrustedTitle => 'நீங்கள் நம்பும் ஒருவரிடம் பேசுங்கள்';

  @override
  String get safetyTrustedBody =>
      'ஒரு நண்பர், குடும்ப உறுப்பினர், அண்டை வீட்டார் அல்லது சக ஊழியர். உங்களை அழைக்கவோ, சிறிது நேரம் உங்களுடன் இருக்கவோ அவர்களிடம் கேளுங்கள்.';

  @override
  String get safetyTrustedEyebrow => 'நீங்கள் அனுப்பக்கூடியது';

  @override
  String safetyQuoted(String text) {
    return '“$text”';
  }

  @override
  String get safetyTrustedCopy => 'இந்தச் செய்தியை நகலெடு';

  @override
  String get safetyTrustedCopied =>
      'செய்தி நகலெடுக்கப்பட்டது. எந்த சாட்டிலும் ஒட்டலாம்.';

  @override
  String get safetyGroundTitle => 'ஒரு கணம் உங்களை நிலைப்படுத்துங்கள்';

  @override
  String get safetyGroundBody =>
      'நீங்கள் பார்க்கக்கூடிய ஐந்து பொருட்கள், கேட்கக்கூடிய நான்கு ஒலிகள், தொடக்கூடிய மூன்று பொருட்கள். 3 நிமி, கண்களைத் திறந்தபடி.';

  @override
  String get safetyGroundSemantics =>
      'ஒரு கணம் உங்களை நிலைப்படுத்துங்கள். ஐம்புலன்கள், 3 நிமிடங்கள்.';

  @override
  String get safetyNoteFree =>
      'உடனடி உதவி எல்லாருக்கும், எல்லாத் திட்டங்களிலும் இலவசம். இதற்கு ஒருபோதும் சந்தா தேவையில்லை.';

  @override
  String get safetyNoteNotEmergency =>
      'Mettafy ஒரு அவசர சேவை அல்ல, உரையாடல்களைக் கண்காணிப்பதும் இல்லை. இந்தியாவுக்கு வெளியே இருந்தால், உங்கள் உள்ளூர் அவசர எண்ணை அழையுங்கள்.';

  @override
  String get wellTagBeginner => 'தொடக்க நிலை';

  @override
  String get wellTagGentle => 'மென்மையானது';

  @override
  String get wellTagChair => 'நாற்காலி';

  @override
  String get wellTagRestorative => 'புத்துணர்வு';

  @override
  String get wellTagMobility => 'இயக்கம்';

  @override
  String get wellTagMorning => 'காலை';

  @override
  String get wellTagEvening => 'மாலை';

  @override
  String get wellCatYoga => 'யோகா';

  @override
  String get wellCatMeditation => 'தியானம்';

  @override
  String get wellCatBreathing => 'மூச்சுப் பயிற்சி';

  @override
  String wellStageOwnPace(String step) {
    return '$step. உங்கள் வேகத்தில் செய்யுங்கள்.';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return '$inhale வி உள்ளே · $exhale வி வெளியே';
  }

  @override
  String get wellNeedsYoga =>
      'ஒரு பாய் அல்லது உறுதியான நாற்காலி, கைகளை நீட்டப் போதுமான இடம்.';

  @override
  String get wellNeedsMeditation =>
      'வசதியாக அமரவோ படுக்கவோ ஒரு இடம். ஹெட்ஃபோன்கள் உதவும்.';

  @override
  String get wellNeedsBreathing =>
      'எதுவும் தேவையில்லை. வசதியாக அமருங்கள் அல்லது நில்லுங்கள்.';

  @override
  String get wellNeedsReflection =>
      'எழுத ஏதாவது, அல்லது உங்கள் எண்ணங்கள் மட்டும்.';

  @override
  String get wellNeedsOther =>
      'சிறப்பாக எதுவும் தேவையில்லை. உங்கள் இடத்துக்கும் ஆற்றலுக்கும் ஏற்ப மாற்றிக்கொள்ளுங்கள்.';

  @override
  String get wellSafetyYoga =>
      'வசதியாக உணரும் அளவுக்குள் மட்டும் அசையுங்கள். ஏதாவது வலித்தால், தளர்த்துங்கள் அல்லது அந்த ஆசனத்தைத் தவிருங்கள்.';

  @override
  String get wellSafetyBreathing =>
      'மூச்சை மென்மையாக வையுங்கள், ஒருபோதும் அடக்காதீர்கள். தலைசுற்றல், மயக்க உணர்வு அல்லது அதிகப் பதற்றம் தோன்றினால், நிறுத்திவிட்டு இயல்பாக மூச்சுவிடுங்கள்.';

  @override
  String get wellSafetyMeditation =>
      'கண்களைத் திறந்து வைக்கலாம், அசையலாம், அல்லது எந்த நேரத்திலும் நிறுத்தலாம். உள்நோக்கிக் கவனம் செலுத்துவது சங்கடமாக இருந்தால், கண் திறந்த முறையை முயலுங்கள்.';

  @override
  String get wellSafetySleep =>
      'தூக்கச் சிரமம் வாரக்கணக்கில் நீடித்தாலோ உங்கள் நாட்களைப் பாதித்தாலோ, ஒரு நிபுணரிடம் பேசுவது நல்லது.';

  @override
  String get wellSafetyOther =>
      'இன்று உங்கள் உடலும் ஆற்றலும் அனுமதிக்கும் அளவுக்கு எல்லாவற்றையும் மாற்றிக்கொள்ளுங்கள்.';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf இந்தப் பயிற்சி பொதுவான நலவாழ்வுக்கு உதவுகிறது, இது சிகிச்சை அல்ல.';
  }

  @override
  String get wellPracticeFallback => 'பயிற்சி';

  @override
  String get wellOfflineNotSaved =>
      'நீங்கள் ஆஃப்லைனில் இருக்கிறீர்கள். அந்த மாற்றம் சேமிக்கப்படவில்லை.';

  @override
  String get wellDurationAny => 'எந்த நீளமும்';

  @override
  String get wellDurationShort => '5 நிமிடத்துக்குக் கீழ்';

  @override
  String get wellDurationMedium => '5 முதல் 15 நிமி';

  @override
  String get wellDurationLong => '15 நிமிடத்துக்கு மேல்';

  @override
  String get wellFormatAny => 'எந்த வடிவமும்';

  @override
  String get wellFormatVideo => 'வீடியோ';

  @override
  String get wellFormatAudio => 'ஆடியோ';

  @override
  String get wellFormatGuided => 'வழிகாட்டப்பட்டது';

  @override
  String get wellFormatRead => 'படிக்க';

  @override
  String get wellFeedbackHelpful => 'உதவியாக இருந்தது';

  @override
  String get wellFeedbackNotHelpful => 'உதவவில்லை';

  @override
  String get wellFeedbackUncomfortable => 'சங்கடமாக இருந்தது';

  @override
  String get wellFeedbackWorse => 'மோசமாக உணரவைத்தது';

  @override
  String get wellSleepRestless => 'அமைதியின்றி';

  @override
  String get wellSleepOkay => 'பரவாயில்லை';

  @override
  String get wellSleepRested => 'நன்கு ஓய்வெடுத்தேன்';

  @override
  String get wellBreathingTitle => 'மூச்சுப் பயிற்சி';

  @override
  String get wellForSleep => 'தூக்கத்துக்கு';

  @override
  String get wellDayFeelsHeavy => 'நாள் கனமாகத் தோன்றும்போது';

  @override
  String get wellDayFeelsHeavySub =>
      'மன அழுத்தத்துக்கான சிறிய கருவிகள், பெரும்பாலானவை கண் திறந்தபடி.';

  @override
  String get wellSleepStressTitle => 'தூக்கமும் மன அழுத்தமும்';

  @override
  String get wellSleepSettings => 'தூக்க அமைப்புகள்';

  @override
  String get wellBack => 'பின்செல்';

  @override
  String get wellOtherWays => 'பயிற்சி செய்ய வேறு வழிகள்';

  @override
  String get wellPreferDifferent => 'வேறு ஏதாவது வேண்டுமா?';

  @override
  String get wellNotToday => 'இன்று வேண்டாமா?';

  @override
  String get wellStartSession => 'அமர்வைத் தொடங்கு';

  @override
  String get wellExploreTitle => 'ஆராய்';

  @override
  String get wellSavedSessions => 'சேமித்த அமர்வுகள்';

  @override
  String get wellSearchHint => 'யோகா, மூச்சுப் பயிற்சி, தூக்கம் தேடுங்கள்';

  @override
  String get wellSearching => 'தேடுகிறது…';

  @override
  String get wellNoSessionsFound => 'அமர்வுகள் எதுவும் கிடைக்கவில்லை';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count அமர்வுகள்',
      one: '1 அமர்வு',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return '“$query” உடன் எதுவும் பொருந்தவில்லை';
  }

  @override
  String get wellNothingMatchesBody =>
      'சிறிய சொல்லை முயலுங்கள், அல்லது வகை வாரியாக நூலகத்தைப் பாருங்கள்.';

  @override
  String get wellOpenLibrary => 'நூலகத்தைத் திற';

  @override
  String get wellLoadPracticesFailed => 'பயிற்சிகளை ஏற்ற முடியவில்லை';

  @override
  String wellNothingTagged(String tag) {
    return 'இப்போது “$tag” எனக் குறிக்கப்பட்டது எதுவும் இல்லை';
  }

  @override
  String get wellNothingTaggedBody =>
      'வேறு குறிச்சொல்லை முயலுங்கள், அல்லது முழு நூலகத்தையும் பாருங்கள்.';

  @override
  String get wellBrowseLibrary => 'முழு நூலகத்தையும் பார்';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return 'இன்றைய வழக்கம், $total-இல் $done முடிந்தது';
  }

  @override
  String get wellTodaysRoutine => 'இன்றைய வழக்கம்';

  @override
  String wellDoneOf(int done, int total) {
    return '$total-இல் $done முடிந்தது';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return '$total-இல் $done முடிந்தது · சுமார் $minutes நிமி மீதம்';
  }

  @override
  String get wellLibraryTitle => 'யோகா மற்றும் தியானம்';

  @override
  String get wellSearchLibrary => 'நூலகத்தில் தேடு';

  @override
  String get wellFilters => 'வடிகட்டிகள்';

  @override
  String wellFiltersCount(int count) {
    return 'வடிகட்டிகள் · $count';
  }

  @override
  String get wellChairFriendly => 'நாற்காலியில் செய்யலாம்';

  @override
  String get wellEyesOpen => 'கண் திறந்தபடி';

  @override
  String get wellLoadLibraryFailed => 'நூலகத்தை ஏற்ற முடியவில்லை';

  @override
  String get wellEditRoutine => 'வழக்கத்தைத் திருத்து';

  @override
  String get wellDone => 'முடிந்தது';

  @override
  String get wellEditRoutineIntro =>
      'நாளின் ஒவ்வொரு பகுதிக்கும் பொருந்துவதைத் தேர்ந்தெடுங்கள். ஒரு நேரத்தைக் காலியாக விடுவதும் பரவாயில்லை.';

  @override
  String get wellSaveRoutine => 'வழக்கத்தைச் சேமி';

  @override
  String get wellNothingPlanned => 'இன்று எதுவும் திட்டமிடப்படவில்லை';

  @override
  String get wellNothingPlannedBody =>
      'ஓய்வு நாளும் பரவாயில்லை. விரும்பினால் சிறிய ஒன்றைச் சேருங்கள்.';

  @override
  String get wellPlanSomething => 'ஏதாவது திட்டமிடு';

  @override
  String get wellNotTodaySwapSkip =>
      'இன்று வேண்டாமா? மாற்றுங்கள் அல்லது தவிருங்கள்';

  @override
  String get wellMyWellness => 'என் நலவாழ்வு';

  @override
  String get wellBreathingSubtitle =>
      'எப்போது வேண்டுமானாலும் மாற்றக்கூடிய, சிறிய மென்மையான மூச்சு வேகம். அடக்க வேண்டியதில்லை, சரியாகச் செய்ய வேண்டிய அழுத்தமும் இல்லை.';

  @override
  String get wellExercises => 'பயிற்சிகள்';

  @override
  String get wellSleepStressSubtitle =>
      'சீரான ஓய்வுத் தயாரிப்பு, உங்கள் வாரத்தின் பார்வை, கனமான தருணங்களுக்கான சிறிய கருவிகள்.';

  @override
  String get wellWindDownTime => 'ஓய்வுத் தயாரிப்பு நேரம்';

  @override
  String get wellExploreWebSubtitle =>
      'இன்றைய உங்கள் திட்டமும், நீங்கள் விரும்பும்போது ஆராயப் பயிற்சிகளும்.';

  @override
  String get wellSaved => 'சேமித்தவை';

  @override
  String get wellExploreByNeed => 'உங்கள் தேவைக்கு ஏற்ப ஆராயுங்கள்';

  @override
  String get wellSessions => 'அமர்வுகள்';

  @override
  String get wellSeeAll => 'அனைத்தையும் பார்';

  @override
  String get wellTodaysPlan => 'இன்றைய திட்டம்';

  @override
  String get wellOpenRoutine => 'வழக்கத்தைத் திற';

  @override
  String get wellNothingPlannedShort =>
      'இன்று எதுவும் திட்டமிடப்படவில்லை. ஓய்வு நாளும் பரவாயில்லை.';

  @override
  String get wellForThisEvening => 'இன்று மாலைக்கு';

  @override
  String get wellGentleClose => 'நாளை மென்மையாக நிறைவு செய்ய ஒரு வழி.';

  @override
  String get wellStart => 'தொடங்கு';

  @override
  String wellStartNamed(String title) {
    return '$title தொடங்கு';
  }

  @override
  String get wellDetails => 'விவரங்கள்';

  @override
  String wellDetailsFor(String title) {
    return '$title விவரங்கள்';
  }

  @override
  String get wellClear => 'அழி';

  @override
  String get wellLibrary => 'நூலகம்';

  @override
  String get wellLibrarySubtitle =>
      'இயல்பாகவே தொடக்க நிலைக்கு ஏற்றது, எங்கும் நாற்காலி மற்றும் கண் திறந்த பதிப்புகளுடன்.';

  @override
  String get wellEditEachPart => 'நாளின் ஒவ்வொரு பகுதியையும் திருத்து';

  @override
  String get wellYourDay => 'உங்கள் நாள்';

  @override
  String get wellDailyRoutine => 'தினசரி வழக்கம்';

  @override
  String get wellDailyRoutineSubtitle =>
      'உங்கள் நேரத்துக்கும் ஆற்றலுக்கும் ஏற்ப அமைந்த இன்றைய சிறிய திட்டம். எதையும் மாற்றலாம் அல்லது தவிர்க்கலாம்.';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return '$minutes நிமி';
  }

  @override
  String get wellYouWillNeed => 'உங்களுக்குத் தேவைப்படுபவை';

  @override
  String get wellThePoses => 'ஆசனங்கள்';

  @override
  String get wellWhatHappens => 'என்ன நடக்கும்';

  @override
  String get wellComfortSafety => 'வசதியும் பாதுகாப்பும்';

  @override
  String get wellRemoveFromSaved => 'சேமித்தவற்றிலிருந்து நீக்கு';

  @override
  String get wellSaveForLater => 'பிறகுக்குச் சேமி';

  @override
  String get wellSavedForLater => 'பிறகுக்குச் சேமிக்கப்பட்டது';

  @override
  String get wellRemovedFromSaved => 'சேமித்தவற்றிலிருந்து நீக்கப்பட்டது';

  @override
  String get wellLoadPracticeFailed => 'இந்தப் பயிற்சியை ஏற்ற முடியவில்லை';

  @override
  String get wellPracticeUnavailable => 'இந்தப் பயிற்சி கிடைக்கவில்லை';

  @override
  String get wellPracticeUnavailableBody =>
      'மதிப்பாய்வுக்குப் பிறகு இது புதுப்பிக்கப்பட்டிருக்கலாம் அல்லது திரும்பப் பெறப்பட்டிருக்கலாம். நூலகத்தில் இதைப் போன்ற அமர்வுகள் உள்ளன.';

  @override
  String get wellOneMinute => 'ஒரு நிமிடம்';

  @override
  String get wellPauseAnywhere => 'எங்கும் எடுக்கக்கூடிய ஒரு சிறு இடைவேளை';

  @override
  String get wellSixBreaths =>
      'ஆறு மெதுவான மூச்சுகள். கண்கள் திறந்தோ மூடியோ, அமர்ந்தோ நின்றோ.';

  @override
  String get wellStartOneMinuteReset => 'ஒரு நிமிட மீட்டமைப்பைத் தொடங்கு';

  @override
  String wellBreathCardSemantic(String title, String pattern, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes நிமிடங்கள்',
      one: '1 நிமிடம்',
    );
    return '$title, $pattern, $_temp0';
  }

  @override
  String wellPatternMinutes(String pattern, int minutes) {
    return '$pattern · $minutes நிமி';
  }

  @override
  String get wellGentleByDesign => 'இயல்பாகவே மென்மையானது';

  @override
  String get wellGentleByDesignBody =>
      'மூச்சை அடக்குவதோ கட்டாயப்படுத்துவதோ இல்லை. தலைசுற்றல், மயக்க உணர்வு அல்லது அதிகப் பதற்றம் தோன்றினால், நிறுத்திவிட்டு இயல்பாக மூச்சுவிடுங்கள்.';

  @override
  String get wellPreferNotBreath => 'மூச்சில் கவனம் செலுத்த விருப்பமில்லையா?';

  @override
  String get wellPreferNotBreathBody =>
      'அது இயல்பானதுதான். புலன்கள் வழியாக நிலைப்படுத்திக்கொள்வது கவனத்தை உடலுக்கு வெளியே வைக்கும்.';

  @override
  String get wellAll => 'அனைத்தும்';

  @override
  String get wellLength => 'நீளம்';

  @override
  String get wellFormat => 'வடிவம்';

  @override
  String get wellComfort => 'வசதி';

  @override
  String get wellChairFriendlyDesc =>
      'ஒவ்வொரு அசைவுக்கும் அமர்ந்து செய்யும் பதிப்பு உள்ளது.';

  @override
  String get wellEyesOpenDesc =>
      'கண்களை மூடவோ உள்நோக்கித் திரும்பவோ எதுவும் கேட்காது.';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count அமர்வுகளைக் காட்டு',
      one: '1 அமர்வைக் காட்டு',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => 'அந்த வடிகட்டிகளுடன் எதுவும் பொருந்தவில்லை';

  @override
  String get wellNoFilterMatchesBody =>
      'குறைவான வடிகட்டிகளையோ வேறு சொல்லையோ முயலுங்கள். பெரும்பாலான அமர்வுகளுக்கு நாற்காலி மற்றும் கண் திறந்த பதிப்புகள் உள்ளன.';

  @override
  String get wellClearFilters => 'வடிகட்டிகளை அழி';

  @override
  String get wellLoading => 'ஏற்றுகிறது';

  @override
  String get wellOffline => 'நீங்கள் ஆஃப்லைனில் இருக்கிறீர்கள்';

  @override
  String get wellLoadFailed => 'இதை ஏற்ற முடியவில்லை';

  @override
  String get wellCheckConnection =>
      'இணைப்பைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';

  @override
  String get wellLoadRoutineFailed => 'இன்றைய வழக்கத்தை ஏற்ற முடியவில்லை';

  @override
  String get wellMetaAudioTranscript => 'எழுத்துவடிவத்துடன் ஆடியோ';

  @override
  String get wellMetaChairOption => 'நாற்காலி வசதி';

  @override
  String get wellMetaEyesOpen => 'கண் திறந்தபடி';

  @override
  String get wellFormatReadShort => 'படிக்க';

  @override
  String get wellBadgeChairOption => 'நாற்காலி வசதி';

  @override
  String get wellBadgeEyesOpen => 'கண் திறந்தபடி';

  @override
  String get wellBadgeEyesOpenOption => 'கண் திறந்த வசதி';

  @override
  String get wellBadgeCaptions => 'வசனங்கள்';

  @override
  String get wellBadgeTranscript => 'எழுத்துவடிவம்';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label. $caption';
  }

  @override
  String get wellTileYogaCaption => 'மென்மையான அசைவுகள், நாற்காலி வசதி';

  @override
  String get wellTileMeditationCaption => 'எங்கும் கண் திறந்த வசதி';

  @override
  String get wellTileBreathingCaption => 'மென்மையான வேகம், அடக்குதல் இல்லை';

  @override
  String get wellTileSleepCaption => 'ஓய்வுத் தயாரிப்பும் நிலைப்படுத்தலும்';

  @override
  String wellSuggestedBecause(String reason) {
    return 'பரிந்துரைக்கான காரணம்: $reason';
  }

  @override
  String get wellFootnote =>
      'நலவாழ்வுப் பயிற்சிகள் பொதுவான நலவாழ்வுக்கு உதவுகின்றன. அவை எந்த நோய்க்கும் சிகிச்சை அல்ல, நிபுணர் பராமரிப்புக்கு மாற்றும் அல்ல.';

  @override
  String get wellNothingSaved => 'இன்னும் எதுவும் சேமிக்கப்படவில்லை';

  @override
  String get wellNothingSavedBody =>
      'எந்த அமர்வையும் இங்கே வைத்துக்கொள்ள, அதன் புக்மார்க்கைத் தட்டுங்கள்.';

  @override
  String get wellPause => 'இடைநிறுத்து';

  @override
  String get wellPlay => 'இயக்கு';

  @override
  String wellTimeOf(String position, String total) {
    return '$total-இல் $position';
  }

  @override
  String get wellStopWhenever => 'தேவைப்படும்போது நிறுத்துங்கள்';

  @override
  String get wellUnsafeHelp =>
      'நீங்கள் பாதுகாப்பற்றதாகவோ திணறலாகவோ உணர்ந்தால், இப்போதே உதவி பெறலாம். இது எப்போதும் இலவசம்.';

  @override
  String get wellStopSession => 'அமர்வை நிறுத்து';

  @override
  String get wellGetHelpNow => 'உடனடி உதவி பெறுங்கள்';

  @override
  String get wellClose => 'மூடு';

  @override
  String get wellOpenPracticeFailed => 'இந்தப் பயிற்சியைத் திறக்க முடியவில்லை';

  @override
  String get wellLoadingPractice => 'பயிற்சி ஏற்றப்படுகிறது';

  @override
  String get wellAllDoneToday => 'இன்றைக்கு அனைத்தும் முடிந்தது';

  @override
  String wellMinLeftToday(int minutes) {
    return 'இன்று சுமார் $minutes நிமி மீதம்';
  }

  @override
  String get wellNothingElsePlanned => 'இன்று வேறு எதுவும் திட்டமிடப்படவில்லை';

  @override
  String get wellMinimumDay => 'குறைந்த முயற்சி நாள்';

  @override
  String get wellMinimumDayDesc =>
      'ஒரு சிறிய செயல்பாட்டை மட்டும் வைக்கும். உங்கள் வாரம் அப்படியே இருக்கும்.';

  @override
  String get wellMinimumDayOn => 'இன்று ஒரே ஒரு சிறிய செயல்பாடு மட்டும்';

  @override
  String get wellMinimumDayOff => 'உங்கள் முழுத் திட்டம் திரும்ப வந்துவிட்டது';

  @override
  String get wellMetaAudio => 'ஆடியோ';

  @override
  String wellMarkDone(String title) {
    return 'முடிந்ததாகக் குறி: $title';
  }

  @override
  String wellMarkNotDone(String title) {
    return 'முடியவில்லை எனக் குறி: $title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title, $meta, இன்றைக்குத் தவிர்க்கப்பட்டது';
  }

  @override
  String get wellSkippedTomorrowFresh =>
      'இன்றைக்குத் தவிர்க்கப்பட்டது · நாளை புதிதாகத் தொடங்கும்';

  @override
  String get wellUndo => 'செயல்தவிர்';

  @override
  String wellUndoSkip(String title) {
    return 'தவிர்த்ததைச் செயல்தவிர்: $title';
  }

  @override
  String get wellReplaceOrSkip => 'மாற்று அல்லது தவிர்';

  @override
  String get wellSwapAudioOnly => 'ஆடியோ மட்டும்';

  @override
  String get wellSwapSimilar => 'இதே போன்ற அமைதிப்படுத்தும் பலன்';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · $minutes நிமி. இன்று மனம் இல்லையா?';
  }

  @override
  String wellSwapFor(String title) {
    return '$title ஆக மாற்று';
  }

  @override
  String wellSwappedFor(String title) {
    return '$title ஆக மாற்றப்பட்டது';
  }

  @override
  String get wellSkipForToday => 'இன்றைக்குத் தவிர்';

  @override
  String get wellSkipForTodayDesc =>
      'உடைக்க எந்தத் தொடர்ச்சியும் இல்லை. நாளை புதிதாகத் தொடங்கும்.';

  @override
  String get wellSkippedToast =>
      'இன்றைக்குத் தவிர்க்கப்பட்டது. எதுவும் இழக்கப்படவில்லை.';

  @override
  String get wellEditWholeRoutine => 'முழு வழக்கத்தையும் திருத்து';

  @override
  String wellChooseFor(String slot) {
    return '$slot நேரத்துக்குத் தேர்ந்தெடுங்கள்';
  }

  @override
  String get wellLoadOptionsFailed => 'தேர்வுகளை ஏற்ற முடியவில்லை';

  @override
  String get wellNothingSuitsSlot =>
      'இப்போது இந்த நேரத்துக்குப் பொருத்தமானது எதுவும் இல்லை';

  @override
  String get wellLeavingFreeFine => 'காலியாக விடுவதும் பரவாயில்லை.';

  @override
  String wellLeaveSlotFree(String slot) {
    return '$slot நேரத்தைக் காலியாக விடு';
  }

  @override
  String get wellSlotIntentMorning =>
      'காலை · 3 முதல் 10 நிமி. சிறிது அசைவுடன், செய்யக்கூடிய ஒரு தொடக்கம்.';

  @override
  String get wellSlotIntentMidday =>
      'நண்பகல் · 2 முதல் 5 நிமி. வேலைக்கு இடையே பொருந்தும் ஒரு இடைவேளை.';

  @override
  String get wellSlotIntentAfternoon =>
      'மதியம் · 5 முதல் 15 நிமி. சுறுசுறுப்பான அல்லது அர்த்தமுள்ள ஒன்று.';

  @override
  String get wellSlotIntentEvening =>
      'மாலை · 5 முதல் 15 நிமி. நாளிலிருந்து மென்மையாக விடுபட.';

  @override
  String get wellSlotIntentBeforeSleep =>
      'தூங்கும் முன் · 3 முதல் 10 நிமி. சீரான தூக்க நேரத்துக்கு உதவும்.';

  @override
  String wellAddSomethingFor(String slot) {
    return '$slot நேரத்துக்கு ஏதாவது சேர்';
  }

  @override
  String get wellFreeSlotFine =>
      'விருப்பத்துக்குரியது. காலியான நேரமும் பரவாயில்லை.';

  @override
  String get wellChange => 'மாற்று';

  @override
  String wellChangeSlotActivity(String slot) {
    return '$slot செயல்பாட்டை மாற்று';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return '$slot நேரத்திலிருந்து நீக்கு';
  }

  @override
  String wellSlotNowFree(String slot) {
    return '$slot இப்போது காலியாக உள்ளது';
  }

  @override
  String get wellLighterDay => 'இலகுவான நாள்';

  @override
  String get wellLighterDayBody =>
      'இன்றைய மீதித் திட்டம் ஓய்வில் உள்ளது, இழக்கப்படவில்லை. நீங்கள் விரும்பும்போது இதை அணைக்கலாம்.';

  @override
  String get wellTodayDone => 'இன்றைக்கு அவ்வளவுதான், முடிந்தது';

  @override
  String get wellRestIsPlan => 'ஓய்வும் திட்டத்தின் ஒரு பகுதிதான்.';

  @override
  String get wellHowPlanned => 'இன்று எப்படித் திட்டமிடப்பட்டது';

  @override
  String get wellHowPlannedGoals =>
      'உங்கள் இலக்குகளிலிருந்து: அமைதியான மாலைகள், குறைவான தினசரி மன அழுத்தம்.';

  @override
  String get wellHowPlannedTime =>
      'வார நாட்களில் உங்களிடம் உள்ளதாகச் சொன்ன நேரத்துக்கு ஏற்ப அமைக்கப்பட்டது.';

  @override
  String get wellHowPlannedRatings =>
      'நீங்கள் உதவியாக இருந்தது என்று மதிப்பிட்டவற்றின் அடிப்படையில், உதவாதவை குறைவாக.';

  @override
  String get wellHowPlannedNoStreak =>
      'தவிர்ப்பது ஒருபோதும் உங்களுக்கு எதிராகக் கணக்கிடப்படாது. உடைக்க எந்தத் தொடர்ச்சியும் இல்லை.';

  @override
  String get wellTonight => 'இன்றிரவு';

  @override
  String get wellTonightWindDownOn =>
      'இன்றிரவு · ஓய்வுத் தயாரிப்பு இயக்கத்தில்';

  @override
  String get wellTakeItSlowly => 'மெதுவாகச் செய்யுங்கள்';

  @override
  String wellWindDownStartsAt(String time) {
    return 'ஓய்வுத் தயாரிப்பு $time-க்குத் தொடங்கும்';
  }

  @override
  String get wellWindDownOnBody =>
      'விளக்குகள் மங்கலாக, ஃபோன் அமைதியாக. நீங்கள் தயாரானதும் உடல் ஸ்கேனைத் தொடங்குங்கள், அல்லது வெறுமனே ஓய்வெடுங்கள்.';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return 'சுமார் $minutes நிமிடங்கள், $time-க்கு விளக்கணைப்புடன் முடியும்.';
  }

  @override
  String get wellBeginBodyScan => 'உடல் ஸ்கேனைத் தொடங்கு';

  @override
  String get wellEndWindDown => 'ஓய்வுத் தயாரிப்பை முடி';

  @override
  String get wellStartWindDownNow => 'இப்போதே ஓய்வுத் தயாரிப்பைத் தொடங்கு';

  @override
  String get wellWindDownChecklist =>
      'ஓய்வுத் தயாரிப்புச் சரிபார்ப்புப் பட்டியல்';

  @override
  String get wellHowDidYouSleep => 'எப்படித் தூங்கினீர்கள்?';

  @override
  String get wellLastNight => 'நேற்றிரவு';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return '$hours மணி $minutes நிமி';
  }

  @override
  String get wellLoadSleepWeekFailed => 'உங்கள் தூக்க வாரத்தை ஏற்ற முடியவில்லை';

  @override
  String get wellRateFewNights =>
      'சில இரவுகளை மதிப்பிட்டால், உங்கள் வாரம் இங்கே தோன்றும்.';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return 'இந்த வாரத் தூக்கம், ஓர் இரவுக்கு $low முதல் $high வரை';
  }

  @override
  String wellSleepAverage(String average) {
    return 'இந்த வாரச் சராசரி $average, உங்கள் சொந்தச் செக்-இன்களிலிருந்து.';
  }

  @override
  String get wellSteadyBedtimeFallback => 'சீரான தூக்க நேரம் ஏன் உதவுகிறது';

  @override
  String wellMinRead(int minutes) {
    return '$minutes நிமிட வாசிப்பு';
  }

  @override
  String get wellPoorSleepTitle => 'தூக்கமின்மை தொடர்ந்தால்';

  @override
  String get wellPoorSleepBody =>
      'தூக்கச் சிரமம் வாரக்கணக்கில் நீடித்தாலோ உங்கள் நாட்களைப் பாதித்தாலோ, காரணத்தைக் கண்டறிய ஒரு நிபுணர் உதவ முடியும். இந்தப் பயிற்சிகள் ஒரு வழக்கத்துக்கு உதவுகின்றன; அவை தூக்கமின்மை நோய்க்குச் சிகிச்சை அல்ல.';

  @override
  String get wellFindHelp => 'உதவியைக் கண்டறி';

  @override
  String get wellWindDownReminder =>
      'விளக்கணைப்புக்கு 20 நிமிடங்கள் முன் ஒரு மென்மையான நினைவூட்டல். இது அமைதியாக இருக்கும், ஒருபோதும் திரும்ப வராது.';

  @override
  String wellStartAt(String time) {
    return '$time-க்குத் தொடங்கு';
  }

  @override
  String wellLightsOutAt(String time) {
    return '$time-க்கு விளக்கணைப்பு';
  }

  @override
  String get wellBreatheIn => 'மூச்சை உள்ளிழுங்கள்';

  @override
  String get wellBreatheOut => 'மூச்சை வெளியிடுங்கள்';

  @override
  String get wellBreatheRest => 'இளைப்பாறுங்கள்';

  @override
  String get wellPaused => 'இடைநிறுத்தப்பட்டது';

  @override
  String get wellSlower => 'மெதுவாக';

  @override
  String get wellFaster => 'வேகமாக';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return 'உங்கள் வேகம்: $inhale விநாடிகள் உள்ளே, $exhale விநாடிகள் வெளியே';
  }

  @override
  String get wellYourPace => 'உங்கள் வேகம்';

  @override
  String get wellResume => 'தொடர்';

  @override
  String get wellFinish => 'முடி';

  @override
  String get wellLightHeaded =>
      'மயக்கமாக உணர்கிறீர்களா? நிறுத்திவிட்டு இயல்பாக மூச்சுவிடுங்கள்.';

  @override
  String get wellTryGrounding => 'பதிலாக நிலைப்படுத்தலை முயலுங்கள்';

  @override
  String get wellStopAndClose => 'நிறுத்தி மூடு';

  @override
  String get wellSafetyInfo => 'பாதுகாப்புத் தகவல்';

  @override
  String get wellBreathStopInfo =>
      'மூச்சை மென்மையாக வையுங்கள், ஒருபோதும் அடக்காதீர்கள். தலைசுற்றல், மயக்க உணர்வு, மூச்சுத் திணறல், பீதி அல்லது அதிக மன உளைச்சல் தோன்றினால், நிறுத்திவிட்டு இயல்பாக மூச்சுவிடுங்கள்.';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return '“$inCue” என்று எண்ணும்போது மூச்சை உள்ளிழுங்கள், “$outCue” என்று எண்ணும்போது வெளியிடுங்கள். வசதியாக இருந்தால் மூக்கு வழியாக.';
  }

  @override
  String get wellBreathHow =>
      'வட்டம் பெரிதாகும்போது உள்ளிழுங்கள், சுருங்கும்போது வெளியிடுங்கள். வசதியாக இருந்தால் மூக்கு வழியாக மூச்சுவிடுங்கள்.';

  @override
  String get wellTranscript => 'எழுத்துவடிவம்';

  @override
  String get wellSleepTimer => 'தூக்க டைமர்';

  @override
  String get wellSleepTimerOff => 'அணைப்பில் · முடிவு வரை இயக்கு';

  @override
  String wellPauseAfter(int minutes) {
    return '$minutes நிமிடத்துக்குப் பின் இடைநிறுத்து';
  }

  @override
  String get wellCloseSession => 'அமர்வை மூடு';

  @override
  String get wellCaptionsOn => 'வசனங்கள் இயக்கத்தில்';

  @override
  String get wellCaptionsOff => 'வசனங்கள் அணைப்பில்';

  @override
  String get wellClosePlayer => 'பிளேயரை மூடு';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'தூக்க டைமர், $minutes நிமிடங்கள்',
      one: 'தூக்க டைமர், 1 நிமிடம்',
    );
    return '$_temp0';
  }

  @override
  String wellPoseOf(int current, int total) {
    return 'ஆசனம் $current / $total';
  }

  @override
  String wellStageOf(int current, int total) {
    return 'நிலை $current / $total';
  }

  @override
  String wellSeated(String line) {
    return 'அமர்ந்தபடி: $line';
  }

  @override
  String get wellBack10 => '10 விநாடிகள் பின்னால்';

  @override
  String get wellForward10 => '10 விநாடிகள் முன்னால்';

  @override
  String get wellStandingVersion => 'நின்று செய்யும் பதிப்பு';

  @override
  String get wellChairVersion => 'நாற்காலிப் பதிப்பு';

  @override
  String get wellNextPose => 'அடுத்த ஆசனம்';

  @override
  String get wellBackgroundSound => 'பின்னணி ஒலி';

  @override
  String get wellBackgroundSoundOn => 'பின்னணி ஒலி இயக்கத்தில்';

  @override
  String get wellBackgroundSoundOff => 'பின்னணி ஒலி அணைப்பில்';

  @override
  String wellPlaybackSpeed(String speed) {
    return 'இயக்க வேகம் $speed';
  }

  @override
  String get wellSafetyWhenStop => 'பாதுகாப்பு: எப்போது நிறுத்துவது';

  @override
  String get wellPainDizziness => 'வலி, தலைசுற்றல் அல்லது மன உளைச்சலா?';

  @override
  String get wellStopAnyTime => 'எந்த நேரத்திலும் நிறுத்துங்கள்';

  @override
  String get wellHideTranscript => 'எழுத்துவடிவத்தை மறை';

  @override
  String wellVideoSemantic(String title) {
    return '$title வீடியோ';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return '$title வீடியோ, நாற்காலிப் பதிப்பு';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time, $title. $line';
  }

  @override
  String get wellRestWell => 'நன்றாக ஓய்வெடுங்கள்';

  @override
  String get wellNicelyDone => 'நன்றாகச் செய்தீர்கள்';

  @override
  String get wellAnyPracticeCounts => 'எந்தப் பயிற்சியும் கணக்கில் வரும்.';

  @override
  String get wellEverythingToday => 'இன்றைக்கு அவ்வளவுதான்.';

  @override
  String wellProgressToday(String done, String total) {
    return 'இன்றைக்கு மொத்தம் $total, அதில் $done முடிந்தது.';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'எதுவும் இல்லை',
      '1': 'ஒன்று',
      '2': 'இரண்டு',
      '3': 'மூன்று',
      '4': 'நான்கு',
      '5': 'ஐந்து',
      '6': 'ஆறு',
      '7': 'ஏழு',
      '8': 'எட்டு',
      'other': '$n',
    });
    return '$_temp0';
  }

  @override
  String wellDoneBody(String title, int minutes, String progress) {
    return '$title · $minutes நிமி. $progress';
  }

  @override
  String wellDoneBodyQuiet(String title, int minutes, String progress) {
    return '$title · $minutes நிமி. $progress இன்றிரவு வேறு எதுவும் செய்ய வேண்டியதில்லை.';
  }

  @override
  String get wellStoppingFine => 'நிறுத்துவது எப்போதும் பரவாயில்லை';

  @override
  String wellPractisedFor(int minutes) {
    return 'நீங்கள் $minutes நிமி பயிற்சி செய்தீர்கள். நீங்கள் விரும்பினால், அதுவும் கணக்கில் வரும்.';
  }

  @override
  String get wellListeningIsPractice =>
      'உங்களுக்கு என்ன தேவை என்று கேட்பதும் பயிற்சியின் ஒரு பகுதிதான்.';

  @override
  String get wellCountItToday => 'இன்றைக்குக் கணக்கில் சேர்';

  @override
  String get wellBackToToday => 'இன்றைய நாளுக்குத் திரும்பு';

  @override
  String get wellTalkWithCompanion => 'இதைப் பற்றித் துணையுடன் பேசுங்கள்';

  @override
  String get wellFeedbackPrompt =>
      'நாங்கள் அடுத்து எதைப் பரிந்துரைப்பது என்பதை உங்கள் பதில் தீர்மானிக்கும்.';

  @override
  String get wellFeedbackHelpfulReply =>
      'நன்றி. இதைப் போன்றவற்றை மேலும் பரிந்துரைப்போம்.';

  @override
  String get wellFeedbackNotHelpfulReply =>
      'சொன்னதற்கு நன்றி. இதைக் குறைவாகப் பரிந்துரைத்து, வேறு ஏதாவது முயல்வோம்.';

  @override
  String get wellFeedbackUncomfortableReply =>
      'எங்களிடம் சொன்னதற்கு நன்றி. இதைப் பரிந்துரைப்பதை நிறுத்திவிடுவோம். சங்கடத்தைப் பொறுத்துக்கொண்டு தொடர வேண்டிய அவசியம் ஒருபோதும் இல்லை.';

  @override
  String get wellGentlerOption => 'இன்னும் மென்மையான ஒன்று';

  @override
  String get wellHowDidThatFeel => 'அது எப்படி இருந்தது?';

  @override
  String get wellFeedbackNotSaved =>
      'உங்கள் பதில் சேமிக்கப்படவில்லை. சிறிது நேரத்தில் மீண்டும் முயலுங்கள்.';

  @override
  String get wellWorseReply =>
      'இது விஷயங்களைக் கடினமாக்கியதற்கு வருந்துகிறோம். இதை மீண்டும் பரிந்துரைக்க மாட்டோம். அந்த உணர்வு தொடர்ந்தால், யாரிடமாவது பேசுவது உதவலாம்.';

  @override
  String get wellTalkItThrough => 'பேசித் தெளிவடையுங்கள்';

  @override
  String get wellTalkItThroughSub => 'AI துணை · மருத்துவர் அல்ல';

  @override
  String get wellFindProfessional => 'நிபுணரைக் கண்டறியுங்கள்';

  @override
  String get wellFindProfessionalSub =>
      'இந்த வாரம் நேரம் உள்ள ஆலோசகர்களும் உளவியலாளர்களும்';

  @override
  String get wellNeedHelpNow => 'இப்போதே உதவி தேவையா?';

  @override
  String get wellNeedHelpNowSub => 'இலவச, உடனடி உதவி, எந்த நேரத்திலும்';

  @override
  String get wellMettafyDisclaimer =>
      'Mettafy நலவாழ்வுக்கு உதவுகிறது. இது நோயறிதலோ சிகிச்சையோ செய்யாது.';

  @override
  String get wellFeelNow => 'இப்போது எப்படி உணர்கிறீர்கள்?';

  @override
  String wellFeelBefore(String mood) {
    return 'முன்பு நீங்கள் சொன்னது: $mood.';
  }

  @override
  String wellFeelUp(String before, String after) {
    return '$before இலிருந்து $after வரை.';
  }

  @override
  String get wellFeelUpBody =>
      'இன்று சில நிமிடங்கள் ஒரு மாற்றத்தைக் கொண்டுவந்தன. அது உங்களுடையது.';

  @override
  String get wellFeelSame =>
      'நீங்கள் நிதானமாக இருந்தீர்கள். உணர்வு எதுவாக இருந்தாலும், நேரம் ஒதுக்கியதே முக்கியம்.';

  @override
  String get wellFeelLow =>
      'உண்மையாகச் சொன்னதற்கு நன்றி. சில நாட்கள் கனமாக இருக்கும், அதை நீங்கள் தனியாகச் சுமக்க வேண்டியதில்லை.';

  @override
  String get wellFeelThanks =>
      'நன்றி. உங்களுக்கு எது உதவுகிறது என்று Mettafy அறிய இது உதவும்.';

  @override
  String get wellNewStar => 'உங்கள் வானில் ஒரு புதிய நட்சத்திரம்';
}
