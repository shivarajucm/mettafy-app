// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class L10nMl extends L10n {
  L10nMl([String locale = 'ml']) : super(locale);

  @override
  String get accountRestoreTitle => 'നിങ്ങളുടെ അക്കൗണ്ട് വീണ്ടെടുക്കണോ?';

  @override
  String get accountRestoreBody =>
      'ഈ അക്കൗണ്ട് ഇല്ലാതാക്കിയിരുന്നു. ഇതിലുള്ളതെല്ലാം സുരക്ഷിതമായി സൂക്ഷിച്ചിട്ടുണ്ട്, നിങ്ങൾ വിട്ടുപോയതുപോലെ തന്നെ ഇപ്പോൾ തിരികെ കൊണ്ടുവരാം.';

  @override
  String get accountRestoreAction => 'എന്റെ അക്കൗണ്ട് വീണ്ടെടുക്കുക';

  @override
  String get accountRestoreNotNow => 'ഇപ്പോൾ വേണ്ട';

  @override
  String get accountRestoreDeclined =>
      'നിങ്ങളുടെ അക്കൗണ്ട് ഇല്ലാതാക്കിയ നിലയിൽ തന്നെ തുടരും. എന്നേക്കുമായി മായ്ക്കാൻ ഞങ്ങളെ ബന്ധപ്പെടുക.';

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
  String get assessScaleOftenNotAtAll => 'ഒരിക്കലുമില്ല';

  @override
  String get assessScaleOftenRarely => 'വല്ലപ്പോഴും';

  @override
  String get assessScaleOftenSometimes => 'ചിലപ്പോൾ';

  @override
  String get assessScaleOftenOften => 'പലപ്പോഴും';

  @override
  String get assessScaleOftenMostOfTheTime => 'മിക്കപ്പോഴും';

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
      'മിക്ക ദിവസങ്ങളുടെയും സ്വഭാവം നിശ്ചയിക്കുന്നത് മൂഡാണ്. നല്ല നിമിഷങ്ങളെയും പ്രയാസമുള്ള നിമിഷങ്ങളെയും കുറിച്ച് ഒരുമിച്ച് ചോദിക്കുന്നത്, ഏതെങ്കിലും ഒന്നിനെക്കുറിച്ച് മാത്രം ചോദിക്കുന്നതിനെക്കാൾ നീതിയുക്തമായ ചിത്രം നൽകും.';

  @override
  String get assessWbWhySleep =>
      'ഉറക്കം ഊർജത്തെയും മൂഡിനെയും ശ്രദ്ധയെയും ബാധിക്കുന്നു. ശരിയായ വൈൻഡ്-ഡൗൺ പ്രവർത്തനങ്ങൾ നിർദ്ദേശിക്കാൻ നിങ്ങളുടെ ഉത്തരങ്ങൾ ഞങ്ങളെ സഹായിക്കും.';

  @override
  String get assessWbWhyStress =>
      'വിട്ടുമാറാത്ത സ്ട്രെസ് സാധാരണയായി ഉറക്കത്തിലും മൂഡിലും പ്രകടമാകും. അത് കൂടിവരുന്നുണ്ടോ എന്ന് കാണാൻ ഇത് ഞങ്ങളെ സഹായിക്കുന്നു.';

  @override
  String get assessWbWhyConnection =>
      'മറ്റുള്ളവരുമായി അടുപ്പം തോന്നുന്നത് ക്ഷേമത്തെ സംരക്ഷിക്കുന്ന ഏറ്റവും ശക്തമായ ഘടകങ്ങളിൽ ഒന്നാണ്.';

  @override
  String get assessInsWellbeingTitle => 'ക്ഷേമ പരിശോധന';

  @override
  String get assessStemTwoWeeks => 'കഴിഞ്ഞ രണ്ടാഴ്ചയിൽ';

  @override
  String get assessInsWellbeingSummary =>
      'ദൈനംദിന ജീവിതത്തിലെ നാല് മേഖലകളിലേക്കുള്ള ഒരു വിശാല നോട്ടം: മൂഡ്, ഉറക്കം, സ്ട്രെസ്, ബന്ധങ്ങൾ. ഏതൊക്കെ മേഖലകൾ നന്നായി പോകുന്നു, ഏതിനൊക്കെ കുറച്ച് ശ്രദ്ധ വേണ്ടിവരാം എന്ന് ഓരോന്നിനുമുള്ള നിർദ്ദേശങ്ങളോടെ ഇത് കാണിക്കുന്നു.';

  @override
  String get assessInsWellbeingConcern => 'ഒന്നോ അതിലധികമോ മേഖലകൾ';

  @override
  String get assessInsWellbeingWhy =>
      'ഈ പരിശോധന ദൈനംദിന മേഖലകളിലുടനീളം നോക്കുന്നു, അതുവഴി നിങ്ങൾക്ക് ഇപ്പോൾ ഏറ്റവും പ്രധാനപ്പെട്ടതിൽ നിങ്ങളുടെ പ്ലാനിന് ശ്രദ്ധിക്കാനാകും.';

  @override
  String get assessWbQ1 =>
      'എത്ര തവണ നിങ്ങൾക്ക് സന്തോഷവും നല്ല ഉന്മേഷവും തോന്നി?';

  @override
  String get assessWbQ2 =>
      'എത്ര തവണ നിങ്ങൾക്ക് മനസ്സിടിവോ മന്ദതയോ വിഷാദമോ തോന്നി?';

  @override
  String get assessWbQ3 =>
      'സാധാരണ ചെയ്യാൻ ഇഷ്ടമുള്ള കാര്യങ്ങൾ എത്ര തവണ നിങ്ങൾ ആസ്വദിച്ചു?';

  @override
  String get assessWbQ4 =>
      'വരും ദിവസങ്ങളെക്കുറിച്ച് എത്ര തവണ നിങ്ങൾക്ക് പ്രതീക്ഷ തോന്നി?';

  @override
  String get assessWbQ5 => 'എത്ര തവണ നിങ്ങൾ നന്നായി വിശ്രമിച്ചതുപോലെ ഉണർന്നു?';

  @override
  String get assessWbQ6 =>
      'ഉറങ്ങാനോ ഉറക്കം തുടരാനോ എത്ര തവണ ബുദ്ധിമുട്ടുണ്ടായി?';

  @override
  String get assessWbQ7 =>
      'പകൽ സമയത്ത് എത്ര തവണ നിങ്ങൾക്ക് ഉറക്കംതൂങ്ങലോ തളർച്ചയോ തോന്നി?';

  @override
  String get assessWbQ8 =>
      'എത്ര തവണ നിങ്ങൾ ഏറെക്കുറെ കൃത്യമായ സമയത്ത് ഉറങ്ങാൻ കിടന്നു?';

  @override
  String get assessWbQ9 =>
      'എത്ര തവണ നിങ്ങൾക്ക് പിരിമുറുക്കമോ മനസ്സിനെ ശാന്തമാക്കാൻ കഴിയാത്ത അവസ്ഥയോ തോന്നി?';

  @override
  String get assessWbQ10 =>
      'ദിവസം ആവശ്യപ്പെട്ട കാര്യങ്ങൾ കൈകാര്യം ചെയ്യാൻ കഴിയുമെന്ന് എത്ര തവണ നിങ്ങൾക്ക് തോന്നി?';

  @override
  String get assessWbQ11 =>
      'എത്ര തവണ നിങ്ങൾക്ക് അസ്വസ്ഥതയോ പെട്ടെന്ന് ദേഷ്യമോ തോന്നി?';

  @override
  String get assessWbQ12 =>
      'സ്വന്തമെന്ന് തോന്നുന്ന സമയം എത്ര തവണ നിങ്ങൾക്ക് ലഭിച്ചു?';

  @override
  String get assessWbQ13 =>
      'ചുറ്റുമുള്ള ആളുകളോട് എത്ര തവണ നിങ്ങൾക്ക് അടുപ്പം തോന്നി?';

  @override
  String get assessWbQ14 => 'എത്ര തവണ നിങ്ങൾക്ക് ഏകാന്തതയോ ഒറ്റപ്പെടലോ തോന്നി?';

  @override
  String get assessWbQ15 =>
      'ആവശ്യമുള്ളപ്പോൾ സംസാരിക്കാൻ എത്ര തവണ നിങ്ങൾക്ക് ആരെങ്കിലും ഉണ്ടായിരുന്നു?';

  @override
  String get assessWbQ16 =>
      'സാധാരണയിലും കൂടുതൽ ഒറ്റയ്ക്കിരിക്കാൻ എത്ര തവണ നിങ്ങൾ ആഗ്രഹിച്ചു?';

  @override
  String get assessInsPhq9Title => 'മൂഡ് പരിശോധന';

  @override
  String get assessInsPhq9Summary =>
      'മനസ്സിടിവ്, ക്ഷീണം, താൽപ്പര്യക്കുറവ് എന്നിവ എത്ര തവണ നിങ്ങളെ ബുദ്ധിമുട്ടിച്ചു എന്ന് നോക്കുന്നു. വിശദീകരണത്തോടെ ഒരു പരിധിയും അടുത്തതായി എന്ത് ചെയ്യാമെന്നുള്ള നിർദ്ദേശങ്ങളും ഇത് നൽകുന്നു.';

  @override
  String get assessInsPhq9Concern => 'മനസ്സിടിവ്';

  @override
  String get assessInsPhq9Why =>
      'ഈ ചോദ്യങ്ങൾ വ്യാപകമായി ഉപയോഗിക്കുന്ന ഒരു മൂഡ് സ്ക്രീനിംഗിന്റെ ഭാഗമാണ്. മനസ്സിടിവ് ദൈനംദിന ജീവിതത്തെ എത്രമാത്രം ബാധിക്കുന്നു എന്ന് ഇവ ഒരുമിച്ച് കാണിക്കുന്നു.';

  @override
  String get assessInsPhq9Topic1 =>
      'കാര്യങ്ങൾ ചെയ്യുന്നതിലുള്ള താൽപ്പര്യമോ സന്തോഷമോ';

  @override
  String get assessInsPhq9Topic2 =>
      'മനസ്സിടിവോ പ്രതീക്ഷയില്ലായ്മയോ തോന്നുന്നത്';

  @override
  String get assessInsPhq9Topic3 => 'ഉറക്കം: വളരെ കുറവോ വളരെ കൂടുതലോ';

  @override
  String get assessInsPhq9Topic4 => 'ക്ഷീണം അല്ലെങ്കിൽ ഊർജക്കുറവ്';

  @override
  String get assessInsPhq9Topic5 => 'വിശപ്പ്: വളരെ കുറവോ വളരെ കൂടുതലോ';

  @override
  String get assessInsPhq9Topic6 =>
      'നിങ്ങളെക്കുറിച്ച് തന്നെ നിങ്ങൾക്ക് എന്ത് തോന്നുന്നു';

  @override
  String get assessInsPhq9Topic7 =>
      'ദൈനംദിന കാര്യങ്ങളിൽ ശ്രദ്ധ കേന്ദ്രീകരിക്കുന്നത്';

  @override
  String get assessInsPhq9Topic8 =>
      'പതിവിലും പതുക്കെ ചലിക്കുകയോ സംസാരിക്കുകയോ ചെയ്യുന്നത്, അല്ലെങ്കിൽ അസ്വസ്ഥത തോന്നുന്നത്';

  @override
  String get assessInsPhq9Topic9 =>
      'ഇവിടെ ഇല്ലാതിരിക്കുന്നതാണ് നല്ലതെന്നോ സ്വയം ഉപദ്രവിക്കണമെന്നോ ഉള്ള ചിന്തകൾ';

  @override
  String get assessInsGad7Title => 'ഉത്കണ്ഠ പരിശോധന';

  @override
  String get assessInsGad7Summary =>
      'ആശങ്ക, പരിഭ്രമം, പിരിമുറുക്കം എന്നിവ എത്ര തവണ നിങ്ങളെ ബുദ്ധിമുട്ടിച്ചു എന്ന് നോക്കുന്നു. വിശദീകരണത്തോടെ ഒരു പരിധിയും അടുത്തതായി എന്ത് ചെയ്യാമെന്നുള്ള നിർദ്ദേശങ്ങളും ഇത് നൽകുന്നു.';

  @override
  String get assessInsGad7Concern => 'ആശങ്കയും പരിഭ്രമവും';

  @override
  String get assessInsGad7Why =>
      'ഈ ചോദ്യങ്ങൾ വ്യാപകമായി ഉപയോഗിക്കുന്ന ഒരു ഉത്കണ്ഠ സ്ക്രീനിംഗിന്റെ ഭാഗമാണ്. ആശങ്ക ദൈനംദിന ജീവിതത്തെ എത്രമാത്രം ബാധിക്കുന്നു എന്ന് ഇവ കാണിക്കുന്നു.';

  @override
  String get assessInsGad7Topic1 => 'പരിഭ്രമമോ പിരിമുറുക്കമോ തോന്നുന്നത്';

  @override
  String get assessInsGad7Topic2 =>
      'ആശങ്ക നിർത്താനോ നിയന്ത്രിക്കാനോ കഴിയുന്നത്';

  @override
  String get assessInsGad7Topic3 => 'പല കാര്യങ്ങളെക്കുറിച്ചും ആശങ്കപ്പെടുന്നത്';

  @override
  String get assessInsGad7Topic4 => 'റിലാക്സ് ചെയ്യാനുള്ള ബുദ്ധിമുട്ട്';

  @override
  String get assessInsGad7Topic5 =>
      'അടങ്ങിയിരിക്കാൻ പ്രയാസമാകും വിധം അസ്വസ്ഥത തോന്നുന്നത്';

  @override
  String get assessInsGad7Topic6 => 'പെട്ടെന്ന് അലോസരമോ ദേഷ്യമോ വരുന്നത്';

  @override
  String get assessInsGad7Topic7 =>
      'എന്തോ ഭയങ്കരമായത് സംഭവിക്കാൻ പോകുന്നു എന്ന തോന്നൽ';

  @override
  String get assessInsPss10Title => 'സ്ട്രെസ് പരിശോധന';

  @override
  String get assessStemLastMonth => 'കഴിഞ്ഞ മാസത്തിൽ';

  @override
  String get assessInsPss10Summary =>
      'അടുത്തിടെ ജീവിതം എത്രമാത്രം പ്രവചനാതീതവും നിയന്ത്രണാതീതവും ഭാരമേറിയതുമായി തോന്നി എന്ന് നോക്കുന്നു. ഇത് അനുഭവപ്പെടുന്ന സ്ട്രെസ് അളക്കുന്നു, ഒരു രോഗമല്ല.';

  @override
  String get assessInsPss10Concern => 'സ്ട്രെസ്';

  @override
  String get assessInsPss10Why =>
      'ജീവിതം നിങ്ങൾക്ക് എത്രമാത്രം സ്ട്രെസ് നിറഞ്ഞതായി തോന്നി എന്ന് ഈ ചോദ്യങ്ങൾ അളക്കുന്നു. എത്ര കാര്യങ്ങൾ നടക്കുന്നു എന്നതിൽ നിന്ന് ഇത് വ്യത്യസ്തമാണ്.';

  @override
  String get assessInsPss10Topic1 =>
      'അപ്രതീക്ഷിതമായ എന്തെങ്കിലും കാരണം വിഷമിക്കുന്നത്';

  @override
  String get assessInsPss10Topic2 =>
      'പ്രധാന കാര്യങ്ങൾ നിയന്ത്രിക്കാൻ കഴിയുന്നില്ലെന്ന തോന്നൽ';

  @override
  String get assessInsPss10Topic3 => 'പരിഭ്രമവും സ്ട്രെസും തോന്നുന്നത്';

  @override
  String get assessInsPss10Topic4 =>
      'വ്യക്തിപരമായ പ്രശ്നങ്ങൾ കൈകാര്യം ചെയ്യാനുള്ള ആത്മവിശ്വാസം';

  @override
  String get assessInsPss10Topic5 =>
      'കാര്യങ്ങൾ നിങ്ങൾ ആഗ്രഹിച്ചതുപോലെ നടക്കുന്നു എന്ന തോന്നൽ';

  @override
  String get assessInsPss10Topic6 =>
      'എല്ലാം കൈകാര്യം ചെയ്യാൻ കഴിയുന്നില്ലെന്ന തോന്നൽ';

  @override
  String get assessInsPss10Topic7 => 'അലോസരങ്ങൾ നിയന്ത്രിക്കാൻ കഴിയുന്നത്';

  @override
  String get assessInsPss10Topic8 => 'കാര്യങ്ങൾ നിയന്ത്രണത്തിലാണെന്ന തോന്നൽ';

  @override
  String get assessInsPss10Topic9 =>
      'നിങ്ങളുടെ നിയന്ത്രണത്തിലല്ലാത്ത കാര്യങ്ങൾ കാരണം ദേഷ്യം വരുന്നത്';

  @override
  String get assessInsPss10Topic10 =>
      'പ്രയാസങ്ങൾ താങ്ങാനാവാത്ത വിധം കുന്നുകൂടുന്നത്';

  @override
  String get assessInsIsiTitle => 'ഉറക്ക പരിശോധന';

  @override
  String get assessInsIsiSummary =>
      'ഉറങ്ങുന്നത്, ഉറക്കം തുടരുന്നത്, നേരത്തേ ഉണരുന്നത്, ഉറക്കം നിങ്ങളുടെ ദിവസങ്ങളെ എങ്ങനെ ബാധിക്കുന്നു എന്നിവ നോക്കുന്നു. ഒരു പരിധിയും മെച്ചപ്പെട്ട രാത്രികൾക്കുള്ള നിർദ്ദേശങ്ങളും ഇത് നൽകുന്നു.';

  @override
  String get assessInsIsiConcern => 'ഉറക്ക പ്രശ്നങ്ങൾ';

  @override
  String get assessInsIsiWhy =>
      'ഈ ചോദ്യങ്ങൾ വ്യാപകമായി ഉപയോഗിക്കുന്ന ഒരു ഉറക്ക സ്ക്രീനിംഗിന്റെ ഭാഗമാണ്. ഉറക്കം നിങ്ങളുടെ ദിവസങ്ങളെ എത്രമാത്രം ബാധിക്കുന്നു എന്ന് ഇവ കാണിക്കുന്നു.';

  @override
  String get assessInsIsiTopic1 => 'ഉറങ്ങാനുള്ള ബുദ്ധിമുട്ട്';

  @override
  String get assessInsIsiTopic2 => 'ഉറക്കം തുടരാനുള്ള ബുദ്ധിമുട്ട്';

  @override
  String get assessInsIsiTopic3 => 'വളരെ നേരത്തേ ഉണരുന്നത്';

  @override
  String get assessInsIsiTopic4 => 'ഇപ്പോഴത്തെ ഉറക്കത്തിലുള്ള തൃപ്തി';

  @override
  String get assessInsIsiTopic5 =>
      'ഉറക്ക പ്രശ്നങ്ങൾ മറ്റുള്ളവർക്ക് എത്രമാത്രം ശ്രദ്ധയിൽപ്പെടുന്നു';

  @override
  String get assessInsIsiTopic6 => 'ഉറക്കത്തെക്കുറിച്ചുള്ള ആശങ്കയോ വിഷമമോ';

  @override
  String get assessInsIsiTopic7 =>
      'ഉറക്കം നിങ്ങളുടെ ദൈനംദിന പ്രവർത്തനങ്ങളെ എങ്ങനെ ബാധിക്കുന്നു';

  @override
  String get assessInsBrsTitle => 'അതിജീവനശേഷി പരിശോധന';

  @override
  String get assessStemInGeneral =>
      'പൊതുവായി നിങ്ങളെക്കുറിച്ച് ചിന്തിക്കുമ്പോൾ';

  @override
  String get assessInsBrsSummary =>
      'പ്രയാസമുള്ള സമയങ്ങൾക്ക് ശേഷം നിങ്ങൾ എങ്ങനെ വീണ്ടെടുക്കുന്നു എന്ന് നോക്കുന്നു. ഇത് വളർത്തിയെടുക്കാവുന്ന ഒരു ശക്തിയെയാണ് വിവരിക്കുന്നത്, ഒരു ബലഹീനതയെയല്ല.';

  @override
  String get assessInsBrsConcern =>
      'പ്രയാസമുള്ള സമയങ്ങളിൽ നിന്ന് വീണ്ടെടുക്കുന്നത്';

  @override
  String get assessInsBrsWhy =>
      'തിരിച്ചടികളിൽ നിന്ന് നിങ്ങൾ സാധാരണ എങ്ങനെ വീണ്ടെടുക്കുന്നു എന്ന് അറിയുന്നത്, ഇതിനകം ഫലിക്കുന്ന കാര്യങ്ങളെ അടിസ്ഥാനമാക്കിയുള്ള പരിശീലനങ്ങൾ നിർദ്ദേശിക്കാൻ ഞങ്ങളെ സഹായിക്കുന്നു.';

  @override
  String get assessInsBrsTopic1 =>
      'പ്രയാസമുള്ള സമയങ്ങൾക്ക് ശേഷം വേഗം വീണ്ടെടുക്കുന്നത്';

  @override
  String get assessInsBrsTopic2 =>
      'സ്ട്രെസ് നിറഞ്ഞ സംഭവങ്ങൾ മറികടക്കാൻ ബുദ്ധിമുട്ടുന്നത്';

  @override
  String get assessInsBrsTopic3 =>
      'സ്ട്രെസ് നിറഞ്ഞ ഒരു സംഭവത്തിൽ നിന്ന് വീണ്ടെടുക്കുന്നത്';

  @override
  String get assessInsBrsTopic4 =>
      'മോശമായ എന്തെങ്കിലും സംഭവിക്കുമ്പോൾ പഴയപടിയാകാൻ പ്രയാസപ്പെടുന്നത്';

  @override
  String get assessInsBrsTopic5 => 'പ്രയാസമുള്ള സമയങ്ങൾ കടന്നുപോകുന്നത്';

  @override
  String get assessInsBrsTopic6 =>
      'തിരിച്ചടികൾ മറികടക്കാൻ ഏറെ സമയമെടുക്കുന്നത്';

  @override
  String get assessInsUcla3Title => 'ഏകാന്തത പരിശോധന';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary =>
      'മറ്റുള്ളവരുമായുള്ള അടുപ്പത്തെക്കുറിച്ച് മൂന്ന് ചെറിയ ചോദ്യങ്ങൾ. ഏകാന്തത സാധാരണമാണ്, അത് മാറാനും സാധ്യതയുണ്ട്.';

  @override
  String get assessInsUcla3Concern => 'ഒറ്റപ്പെട്ടതായുള്ള തോന്നൽ';

  @override
  String get assessInsUcla3Why =>
      'ഒറ്റപ്പെട്ടതായുള്ള തോന്നൽ ഉറക്കത്തെയും മൂഡിനെയും സ്ട്രെസിനെയും ബാധിക്കുന്നു. ഇതിന് ശ്രദ്ധ വേണോ എന്ന് അറിയാൻ മൂന്ന് ചോദ്യങ്ങൾ മതി.';

  @override
  String get assessInsUcla3Topic1 => 'കൂട്ടില്ലായ്മ';

  @override
  String get assessInsUcla3Topic2 => 'ഒഴിവാക്കപ്പെട്ടതായി തോന്നുന്നത്';

  @override
  String get assessInsUcla3Topic3 =>
      'മറ്റുള്ളവരിൽ നിന്ന് ഒറ്റപ്പെട്ടതായി തോന്നുന്നത്';

  @override
  String get assessInsWho5Title => 'ക്ഷേമ സൂചിക';

  @override
  String get assessInsWho5ShortTitle => 'ക്ഷേമ സൂചിക';

  @override
  String get assessInsWho5Summary =>
      'പോസിറ്റീവ് ക്ഷേമത്തെക്കുറിച്ച് അഞ്ച് ചെറിയ ചോദ്യങ്ങൾ: മൂഡ്, ശാന്തത, ഊർജം, വിശ്രമം, താൽപ്പര്യം. ഉയർന്ന ഉത്തരങ്ങൾ മെച്ചപ്പെട്ട ക്ഷേമത്തെ സൂചിപ്പിക്കുന്നു.';

  @override
  String get assessInsWho5Concern => 'കുറഞ്ഞ ക്ഷേമം';

  @override
  String get assessInsWho5Why =>
      'പോസിറ്റീവ് ക്ഷേമം അളക്കാൻ വ്യാപകമായി ഉപയോഗിക്കുന്ന ഒരു ചെറിയ അളവുകോലാണിത്.';

  @override
  String get assessInsWho5Topic1 => 'സന്തോഷവും നല്ല ഉന്മേഷവും തോന്നുന്നത്';

  @override
  String get assessInsWho5Topic2 => 'ശാന്തതയും റിലാക്സേഷനും തോന്നുന്നത്';

  @override
  String get assessInsWho5Topic3 => 'സജീവതയും ഊർജസ്വലതയും തോന്നുന്നത്';

  @override
  String get assessInsWho5Topic4 => 'ഉന്മേഷത്തോടെയും വിശ്രമിച്ചും ഉണരുന്നത്';

  @override
  String get assessInsWho5Topic5 =>
      'നിങ്ങൾക്ക് താൽപ്പര്യമുള്ള കാര്യങ്ങൾ നിറഞ്ഞ ദൈനംദിന ജീവിതം';

  @override
  String get assessInsAsrsTitle => 'ശ്രദ്ധ പരിശോധന';

  @override
  String get assessInsAsrsSummary =>
      'ദൈനംദിന ജീവിതത്തിലെ ശ്രദ്ധയും അസ്വസ്ഥതയും നോക്കുന്നു.';

  @override
  String get assessInsAsrsConcern => 'ശ്രദ്ധ';

  @override
  String get assessInsPcptsd5Title => 'ആഘാതവുമായി ബന്ധപ്പെട്ട പരിശോധന';

  @override
  String get assessInsPcptsd5Summary =>
      'പഴയ ഒരു പ്രയാസകരമായ അനുഭവം ഇപ്പോഴും നിങ്ങളെ എങ്ങനെ ബാധിക്കുന്നുണ്ടാകാം എന്ന് നോക്കുന്നു.';

  @override
  String get assessInsPcptsd5Concern => 'ഒരു പ്രയാസകരമായ അനുഭവം';

  @override
  String get assessInsMdqTitle => 'മൂഡ് വ്യതിയാന പരിശോധന';

  @override
  String get assessInsMdqSummary =>
      'അസാധാരണമായി ഉയർന്ന ഊർജമോ മൂഡോ ഉണ്ടായിരുന്ന കാലഘട്ടങ്ങൾ നോക്കുന്നു.';

  @override
  String get assessInsMdqConcern => 'മൂഡ് വ്യതിയാനങ്ങൾ';

  @override
  String get assessAreaWellbeing => 'ക്ഷേമം';

  @override
  String get assessAreaMood => 'മൂഡ്';

  @override
  String get assessAreaAnxiety => 'ഉത്കണ്ഠ';

  @override
  String get assessAreaStress => 'സ്ട്രെസ്';

  @override
  String get assessAreaSleep => 'ഉറക്കം';

  @override
  String get assessAreaResilience => 'അതിജീവനശേഷി';

  @override
  String get assessAreaLoneliness => 'ഏകാന്തത';

  @override
  String get assessAreaFocused => 'പ്രത്യേക പരിശോധനകൾ';

  @override
  String get assessDomainMood => 'മൂഡ്';

  @override
  String get assessDomainSleep => 'ഉറക്കം';

  @override
  String get assessDomainStress => 'സ്ട്രെസ്';

  @override
  String get assessDomainConnection => 'ബന്ധങ്ങൾ';

  @override
  String get assessTimeframeTwoWeeks => 'കഴിഞ്ഞ രണ്ടാഴ്ച';

  @override
  String get assessTimeframeMonth => 'കഴിഞ്ഞ മാസം';

  @override
  String get assessTimeframeSixMonths => 'കഴിഞ്ഞ ആറ് മാസം';

  @override
  String get assessTimeframeGeneral => 'പൊതുവായി';

  @override
  String get assessTimeframeEver => 'എപ്പോഴെങ്കിലും';

  @override
  String get assessBandTypical => 'സാധാരണം';

  @override
  String get assessBandSomewhatElevated => 'അല്പം ഉയർന്നത്';

  @override
  String get assessBandElevated => 'ഉയർന്നത്';

  @override
  String get assessBandTypicalLower => 'സാധാരണം';

  @override
  String get assessBandSomewhatElevatedLower => 'അല്പം ഉയർന്നത്';

  @override
  String get assessBandElevatedLower => 'ഉയർന്നത്';

  @override
  String assessBandSentence(String band) {
    return 'നിങ്ങളുടെ ഫലം പരിധിയുടെ $band ഭാഗത്താണ്';
  }

  @override
  String get assessWhenTwoWeeks => 'കഴിഞ്ഞ രണ്ടാഴ്ച';

  @override
  String get assessWhenMonth => 'കഴിഞ്ഞ മാസം';

  @override
  String get assessWhenGeneral => 'പൊതുവായ അവസ്ഥ';

  @override
  String assessNotDiagnosisNote(String when) {
    return 'ഇതൊരു സ്ക്രീനിംഗ് ഫലമാണ്, രോഗനിർണയമല്ല. ഇത് $when സംബന്ധിച്ച നിങ്ങളുടെ ഉത്തരങ്ങളെ പ്രതിഫലിപ്പിക്കുന്നു, മാറാനും സാധ്യതയുണ്ട്.';
  }

  @override
  String get assessStepTalkTitle => 'സംസാരിച്ച് നോക്കാം';

  @override
  String get assessStepTalkDetail => 'നിങ്ങളുടെ AI കമ്പാനിയനുമായി, ഇപ്പോൾ';

  @override
  String get assessStepProTitle =>
      'ഒരു പ്രൊഫഷണലുമായി സംസാരിക്കുന്നത് പരിഗണിക്കൂ';

  @override
  String get assessStepProDetail => 'ഈ ആഴ്ച ആർക്കൊക്കെ സമയമുണ്ടെന്ന് കാണൂ';

  @override
  String get assessStepRemindTitle => 'രണ്ടാഴ്ചയ്ക്ക് ശേഷം വീണ്ടും പരിശോധിക്കൂ';

  @override
  String get assessStepRemindDetail =>
      'ഞങ്ങൾ ഒരിക്കൽ മാത്രം, ശാന്തമായി ഓർമ്മിപ്പിക്കും';

  @override
  String get assessStepGentlerTitle => 'ഈ ആഴ്ച കുറച്ചുകൂടി ലളിതമായ ദിനചര്യ';

  @override
  String get assessStepGentlerDetail =>
      'ഊർജം കുറഞ്ഞ ദിവസങ്ങൾക്കായി തിരഞ്ഞെടുത്ത ചെറിയ സെഷനുകൾ';

  @override
  String get assessStepRoutineTitle => 'നിങ്ങളുടെ ദിനചര്യ തുടരൂ';

  @override
  String get assessStepRoutineReady => 'ഇന്നത്തെ നിങ്ങളുടെ പ്ലാൻ തയ്യാറാണ്';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return 'ഇന്ന്: $total-ൽ $done പൂർത്തിയായി';
  }

  @override
  String get assessIncompleteHeadline => 'ഈ പരിശോധന ഇതുവരെ പൂർത്തിയായിട്ടില്ല';

  @override
  String assessIncompleteBody(int answered, int total) {
    return '$total ചോദ്യങ്ങളിൽ $answered എണ്ണത്തിന് നിങ്ങൾ ഉത്തരം നൽകി. ഭാഗികമായ ഉത്തരങ്ങളിൽ നിന്നുള്ള ഫലം തെറ്റിദ്ധാരണയുണ്ടാക്കാം, അതിനാൽ ഞങ്ങൾ അത് കാണിക്കുന്നില്ല.';
  }

  @override
  String get assessIncompleteNextLabel => 'നിങ്ങളുടെ ഓപ്ഷനുകൾ';

  @override
  String assessResumeFromQuestion(int number) {
    return 'ചോദ്യം $number മുതൽ തുടരൂ';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ഏകദേശം $count മിനിറ്റ് ബാക്കി',
      one: 'ഏകദേശം ഒരു മിനിറ്റ് ബാക്കി',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => 'വീണ്ടും തുടങ്ങൂ';

  @override
  String get assessStartAgainFresh => 'ആദ്യ ചോദ്യം മുതൽ തുടങ്ങൂ';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'സേവ് ചെയ്ത നിങ്ങളുടെ $count ഉത്തരങ്ങൾ മായ്ക്കും',
      one: 'സേവ് ചെയ്ത നിങ്ങളുടെ ഒരു ഉത്തരം മായ്ക്കും',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline => 'നിങ്ങളുടെ ഉത്തരങ്ങൾ സാധാരണ പരിധിയിലാണ്';

  @override
  String get assessTypicalBody =>
      'ഈ പരിശോധന നടത്തുന്ന മിക്ക ആളുകളുമായി താരതമ്യം ചെയ്യുമ്പോൾ, നിങ്ങളുടെ ഉത്തരങ്ങൾ ഇപ്പോൾ പ്രത്യേകിച്ച് ഒരു ആശങ്കയിലേക്കും വിരൽ ചൂണ്ടുന്നില്ല. കാര്യങ്ങൾ മാറിയാൽ, എപ്പോൾ വേണമെങ്കിലും ഇത് വീണ്ടും ചെയ്യാം.';

  @override
  String get assessNextKeepGoing => 'ഇത് തുടരൂ';

  @override
  String get assessMildHeadline =>
      'നിങ്ങളുടെ ഉത്തരങ്ങൾ അല്പം ഉയർന്ന പരിധിയിലാണ്';

  @override
  String assessMildBody(String concern, String when) {
    return '$when സംബന്ധിച്ച ചില ഉത്തരങ്ങൾ സൂചിപ്പിക്കുന്നത്, $concern ഇടയ്ക്കിടെ നിങ്ങളെ ബുദ്ധിമുട്ടിച്ചിട്ടുണ്ട് എന്നാണ്. ഇത് ശ്രദ്ധിക്കുന്നത് നല്ലതാണ്, ചെറിയ മാറ്റങ്ങൾ പലപ്പോഴും സഹായിക്കും. എന്തുകൊണ്ടെന്ന് ഒരു സ്ക്രീനിംഗിന് പറയാനാവില്ല.';
  }

  @override
  String get assessNextWhatYouCanDo => 'അടുത്തതായി നിങ്ങൾക്ക് ചെയ്യാവുന്നത്';

  @override
  String get assessElevatedHeadline => 'നിങ്ങളുടെ ഉത്തരങ്ങൾ ഉയർന്ന പരിധിയിലാണ്';

  @override
  String assessElevatedBody(String concern, String when) {
    return '$when സംബന്ധിച്ച പല ഉത്തരങ്ങളും സൂചിപ്പിക്കുന്നത്, $concern നിങ്ങളെ ബുദ്ധിമുട്ടിച്ചിട്ടുണ്ട് എന്നാണ്. ഇത് ശ്രദ്ധ അർഹിക്കുന്നു, ഇത് സാധാരണവുമാണ്. എന്തുകൊണ്ടെന്ന് ഒരു സ്ക്രീനിംഗിന് പറയാനാവില്ല.';
  }

  @override
  String get assessReviewHeadline =>
      'ഒരു പ്രൊഫഷണൽ വിലയിരുത്തൽ ശുപാർശ ചെയ്യുന്നു';

  @override
  String get assessReviewBody =>
      'യോഗ്യതയുള്ള ഒരു പ്രൊഫഷണലുമായി ഉടൻ സംസാരിക്കുന്നത് സഹായകരമാകുമെന്ന് നിങ്ങളുടെ ചില ഉത്തരങ്ങൾ സൂചിപ്പിക്കുന്നു. ഇതൊരു രോഗനിർണയമല്ല. സഹായിക്കാൻ പരിശീലനം ലഭിച്ച ഒരാളുമായി കാര്യമായി സംസാരിക്കാനുള്ള ഒരു ഓർമ്മപ്പെടുത്തലാണിത്.';

  @override
  String get assessNextMeantime => 'അതുവരെ';

  @override
  String get assessStepBreathingResetTitle => 'മൂന്ന് മിനിറ്റ് ശ്വസന റീസെറ്റ്';

  @override
  String get assessStepBreathingResetDetail => 'ഇപ്പോഴത്തേക്ക്';

  @override
  String get assessStepSleepTitle => 'ഉറക്ക സഹായം';

  @override
  String get assessStepSleepDetail =>
      'വൈൻഡ്-ഡൗൺ ഓഡിയോയും ലളിതമായ ഉറക്ക ദിനചര്യകളും';

  @override
  String get assessStepStressTitle => 'സ്ട്രെസിനുള്ള ശ്വസനം';

  @override
  String get assessStepStressDetail =>
      'മനസ്സ് ശാന്തമാക്കാൻ സഹായിക്കുന്ന ചെറിയ പരിശീലനങ്ങൾ';

  @override
  String get assessStepTakeMoodCheck => 'മൂഡ് പരിശോധന ചെയ്യൂ';

  @override
  String get assessStepTakeSleepCheck => 'ഉറക്ക പരിശോധന ചെയ്യൂ';

  @override
  String get assessStepTakeStressCheck => 'സ്ട്രെസ് പരിശോധന ചെയ്യൂ';

  @override
  String get assessStepTakeLonelinessCheck => 'ഏകാന്തത പരിശോധന ചെയ്യൂ';

  @override
  String assessStepTakeCheckWhy(String area) {
    return '$area എടുത്തുനിന്നതിനാൽ നിർദ്ദേശിച്ചത്';
  }

  @override
  String get assessAreasReviewBody =>
      'ഒരേസമയം പല മേഖലകളും എടുത്തുനിൽക്കുന്നു. ഇത് മനസ്സിലാക്കാൻ യോഗ്യതയുള്ള ഒരു പ്രൊഫഷണലിന് നിങ്ങളെ സഹായിക്കാനാകും. ഇതൊരു രോഗനിർണയമല്ല. സഹായിക്കാൻ പരിശീലനം ലഭിച്ച ഒരാളുമായി കാര്യമായി സംസാരിക്കാനുള്ള ഒരു ഓർമ്മപ്പെടുത്തലാണിത്.';

  @override
  String get assessAreasTypicalBody =>
      'മൂഡ്, ഉറക്കം, സ്ട്രെസ്, ബന്ധങ്ങൾ എന്നിവയിലുടനീളം നിങ്ങളുടെ ഉത്തരങ്ങൾ ഇപ്പോൾ പ്രത്യേകിച്ച് ഒരു ആശങ്കയിലേക്കും വിരൽ ചൂണ്ടുന്നില്ല. കാര്യങ്ങൾ മാറിയാൽ, എപ്പോൾ വേണമെങ്കിലും ഇത് വീണ്ടും ചെയ്യാം.';

  @override
  String get assessAreasOneHeadline => 'മിക്ക മേഖലകളും സാധാരണ പരിധിയിലാണ്';

  @override
  String assessAreasOneBody(String area) {
    return 'കുറച്ച് ശ്രദ്ധ വേണ്ട മേഖലയായി $area എടുത്തുനിൽക്കുന്നു. എന്തുകൊണ്ടെന്ന് ഒരു സ്ക്രീനിംഗിന് പറയാനാവില്ല, ഇത്തരം കാര്യങ്ങൾ പലപ്പോഴും മാറാറുമുണ്ട്.';
  }

  @override
  String get assessAreasSomeHeadline =>
      'ചില മേഖലകൾക്ക് കുറച്ച് ശ്രദ്ധ വേണ്ടിവരാം';

  @override
  String assessAreasSomeBody(String areas) {
    return '$areas എന്നിവ എടുത്തുനിൽക്കുന്നു. ഇത് സാധാരണമാണ്, ഒന്നിലെ ചെറിയ മാറ്റങ്ങൾ പലപ്പോഴും മറ്റുള്ളവയെയും സഹായിക്കും. എന്തുകൊണ്ടെന്ന് ഒരു സ്ക്രീനിംഗിന് പറയാനാവില്ല.';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first, $last';
  }

  @override
  String get assessListSeparator => ', ';

  @override
  String get assessBadgeCompleted => 'പൂർത്തിയായി';

  @override
  String get assessBadgeIncomplete => 'അപൂർണ്ണം';

  @override
  String get assessBadgeReview => 'വിലയിരുത്തൽ നിർദ്ദേശിക്കുന്നു';

  @override
  String get assessErrorOffline =>
      'നിങ്ങൾ ഓഫ്‌ലൈനാണ്, അല്ലെങ്കിൽ സെർവറിലേക്ക് എത്താനാകുന്നില്ല.';

  @override
  String get assessErrorNoSession => 'ഈ പരിശോധന ഇപ്പോൾ പുരോഗതിയിലില്ല.';

  @override
  String get assessToday => 'ഇന്ന്';

  @override
  String get assessYesterday => 'ഇന്നലെ';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ദിവസം മുമ്പ്',
      one: '1 ദിവസം മുമ്പ്',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ആഴ്ച മുമ്പ്',
      one: '1 ആഴ്ച മുമ്പ്',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count മാസം മുമ്പ്',
      one: '1 മാസം മുമ്പ്',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ചോദ്യങ്ങൾ',
      one: '1 ചോദ്യം',
    );
    return '$_temp0 · $minutes മിനിറ്റ്';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ചോദ്യങ്ങൾ',
      one: '1 ചോദ്യം',
    );
    return '$_temp0 · ഏകദേശം $minutes മിനിറ്റ്';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ചോദ്യങ്ങൾ',
      one: '1 ചോദ്യം',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => 'പുരോഗതിയിൽ';

  @override
  String get assessStatusNotStarted => 'തുടങ്ങിയിട്ടില്ല';

  @override
  String get assessNotDiagnosisShort => 'ഒരു സ്ക്രീനിംഗ് ഫലം, രോഗനിർണയമല്ല.';

  @override
  String get assessOfflineTitle => 'നിങ്ങൾ ഓഫ്‌ലൈനാണ്';

  @override
  String get assessOfflineBody =>
      'നിങ്ങളുടെ ഉത്തരങ്ങൾ ഈ ഉപകരണത്തിൽ സേവ് ചെയ്തിട്ടുണ്ട്, വീണ്ടും ഓൺലൈനാകുമ്പോൾ സിങ്ക് ആകും.';

  @override
  String get assessRetry => 'വീണ്ടും ശ്രമിക്കൂ';

  @override
  String assessAnsweredOf(int done, int total) {
    return '$total-ൽ $done ഉത്തരം നൽകി';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return '$total-ൽ $done ഉത്തരം നൽകി · നിങ്ങളുടെ ഉത്തരങ്ങൾ 7 ദിവസത്തേക്ക് സേവ് ചെയ്തിരിക്കും';
  }

  @override
  String get assessResume => 'തുടരൂ';

  @override
  String assessResumeCheck(String check) {
    return '$check തുടരൂ';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return 'നിർദ്ദേശിച്ചത്: $check. $reason';
  }

  @override
  String get assessSuggestedNext => 'അടുത്തതായി നിർദ്ദേശിക്കുന്നത്';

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
      'ശ്രദ്ധ, ആഘാതവുമായി ബന്ധപ്പെട്ടവ, മറ്റ് പ്രത്യേക സ്ക്രീനിംഗുകൾ എന്നിവ ഒരു പ്രൊഫഷണലുമായുള്ള ആദ്യ സംഭാഷണത്തിന് ശേഷം ലഭ്യമാകും.';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area: പറയാൻ ആവശ്യത്തിന് ഉത്തരങ്ങളില്ല';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area: $band';
  }

  @override
  String get assessDomainNotEnough => 'ആവശ്യത്തിന് ഉത്തരങ്ങളില്ല';

  @override
  String get assessScreeningResultEyebrow => 'സ്ക്രീനിംഗ് ഫലം';

  @override
  String get assessReviewCardTitle => 'ഉടൻ ഒരു പ്രൊഫഷണലുമായി സംസാരിക്കൂ';

  @override
  String get assessReviewCardBody =>
      'ബുക്ക് ചെയ്യുമ്പോൾ ഈ ഫലം പങ്കിടാം, അപ്പോൾ എല്ലാം ആദ്യം മുതൽ വിശദീകരിക്കേണ്ടി വരില്ല.';

  @override
  String get assessFindProfessional => 'ഒരു പ്രൊഫഷണലിനെ കണ്ടെത്തൂ';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return 'ഇപ്പോൾ നിങ്ങൾക്ക് സുരക്ഷിതമല്ലെന്ന് തോന്നുന്നുവെങ്കിൽ, പ്രാദേശിക അടിയന്തര സേവനങ്ങളെ (112) അല്ലെങ്കിൽ $crisisLine ബന്ധപ്പെടൂ.';
  }

  @override
  String get assessGetHelpNow => 'ഇപ്പോൾ സഹായം നേടൂ';

  @override
  String get assessRemindToast =>
      'രണ്ടാഴ്ചയ്ക്ക് ശേഷം ഞങ്ങൾ ഒരിക്കൽ ഓർമ്മിപ്പിക്കും';

  @override
  String get assessStartAgainTitle => 'വീണ്ടും തുടങ്ങണോ?';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'സേവ് ചെയ്ത നിങ്ങളുടെ $count ഉത്തരങ്ങൾ മായ്ക്കപ്പെടും. ഇത് പഴയപടിയാക്കാനാവില്ല.',
      one:
          'സേവ് ചെയ്ത നിങ്ങളുടെ ഒരു ഉത്തരം മായ്ക്കപ്പെടും. ഇത് പഴയപടിയാക്കാനാവില്ല.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => 'എന്റെ ഉത്തരങ്ങൾ നിലനിർത്തൂ';

  @override
  String assessSharedWith(String name) {
    return '$name-മായി പങ്കിട്ടു';
  }

  @override
  String get assessSharedBody =>
      'അവർക്ക് ഈ ഫലവും അതിന്റെ തീയതിയും പതിപ്പും കാണാം. നിങ്ങളുടെ യഥാർത്ഥ ഉത്തരങ്ങൾ കാണില്ല.';

  @override
  String get assessStop => 'നിർത്തൂ';

  @override
  String get assessStopSharing => 'പങ്കിടൽ നിർത്തൂ';

  @override
  String get assessSharingStopped => 'പങ്കിടൽ നിർത്തി';

  @override
  String get assessHowWorkedOut => 'ഇത് എങ്ങനെ കണക്കാക്കുന്നു';

  @override
  String get assessHowWorkedOutBody =>
      'ഓരോ ഉത്തരത്തിനും ഒരു നിശ്ചിത മൂല്യമുണ്ട്. പരീക്ഷിച്ചുറപ്പിച്ച സ്കോറിംഗ് നിയമങ്ങൾ ഉപയോഗിച്ച് ഞങ്ങൾ അവ കൂട്ടുന്നു, ഒരിക്കലും AI ഉപയോഗിക്കില്ല. ആകെത്തുകയെ മൂന്ന് പരിധികളിൽ ഒന്നിൽ ഉൾപ്പെടുത്തുന്നു. ഒരേ ഉത്തരങ്ങൾ എപ്പോഴും ഒരേ ഫലം നൽകും.';

  @override
  String get assessHowCheck => 'പരിശോധന';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check ($code)';
  }

  @override
  String get assessHowInstrumentVersion => 'ഉപകരണ പതിപ്പ്';

  @override
  String get assessHowScoringVersion => 'സ്കോറിംഗ് പതിപ്പ്';

  @override
  String get assessHowWordingVersion => 'വാചക പതിപ്പ്';

  @override
  String get assessHowYourTotal => 'നിങ്ങളുടെ ആകെ സ്കോർ';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score ($min മുതൽ $max വരെ സാധ്യം)';
  }

  @override
  String get assessHowYourScore => 'നിങ്ങളുടെ സ്കോർ';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return 'ശരാശരി $score (സാധ്യമായത് $min മുതൽ $max വരെ)';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent% (ആകെ $score, $max-ൽ)';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return '$max-ൽ $score സ്ക്രീനിംഗ് ചോദ്യങ്ങൾ പൊരുത്തപ്പെട്ടു';
  }

  @override
  String get assessHowSource => 'ഉറവിടം';

  @override
  String get assessHowSkipped => 'ഒഴിവാക്കിയവ';

  @override
  String get assessHowCompleted => 'പൂർത്തിയാക്കിയത്';

  @override
  String get assessHowWorkedOutNote =>
      'രോഗനിർണയത്തിനോ ചികിത്സ തീരുമാനിക്കാനോ ആകെ സ്കോർ മാത്രം ഒരിക്കലും ഉപയോഗിക്കില്ല. യോഗ്യതയുള്ള ഒരു പ്രൊഫഷണലിന് മാത്രമേ, കാര്യമായ ഒരു സംഭാഷണത്തിലൂടെ, അത് ചെയ്യാനാകൂ.';

  @override
  String get assessShareTitle => 'പങ്കിടുക അല്ലെങ്കിൽ ഡൗൺലോഡ് ചെയ്യുക';

  @override
  String assessShareWith(String name) {
    return '$name-മായി പങ്കിടൂ';
  }

  @override
  String get assessYourProfessional => 'നിങ്ങളുടെ പ്രൊഫഷണൽ';

  @override
  String get assessShareBeforeConsultation =>
      'നിങ്ങളുടെ അടുത്ത കൺസൾട്ടേഷന് മുമ്പ്';

  @override
  String assessShareAgreeSemantic(String name) {
    return 'ഈ ഫലവും അതിന്റെ തീയതിയും പതിപ്പും $name-മായി പങ്കിടാൻ ഞാൻ സമ്മതിക്കുന്നു';
  }

  @override
  String assessShareAgree(String name) {
    return 'ഈ ഫലവും അതിന്റെ തീയതിയും പതിപ്പും $name-മായി പങ്കിടാൻ ഞാൻ സമ്മതിക്കുന്നു. എപ്പോൾ വേണമെങ്കിലും എനിക്ക് പങ്കിടൽ നിർത്താം.';
  }

  @override
  String get assessShareResult => 'ഫലം പങ്കിടൂ';

  @override
  String assessShareAlready(String name) {
    return 'ഈ ഫലം $name-മായി പങ്കിട്ടിട്ടുണ്ട്.';
  }

  @override
  String get assessDownloadSummary => 'ഒരു സംഗ്രഹം ഡൗൺലോഡ് ചെയ്യൂ (PDF)';

  @override
  String get assessSummarySaved => 'സംഗ്രഹം നിങ്ങളുടെ ഡൗൺലോഡുകളിൽ സേവ് ചെയ്തു';

  @override
  String get assessShareNote =>
      'നിങ്ങളുടെ യഥാർത്ഥ ഉത്തരങ്ങൾ ഒരിക്കലും പങ്കിടില്ല. സംഗ്രഹത്തിൽ പരിശോധന, തീയതി, പതിപ്പ്, പരിധി എന്നിവയും സ്ക്രീനിംഗ് കുറിപ്പും ഉണ്ടാകും.';

  @override
  String get assessWhyTitle => 'ഇത് എന്തിന് ചോദിക്കുന്നു';

  @override
  String assessWhyTopic(String topic) {
    return 'ഈ ചോദ്യം $topic എന്നതിനെക്കുറിച്ചാണ്.';
  }

  @override
  String get assessWhyPrivacy =>
      'നിങ്ങൾ പങ്കിടാൻ തീരുമാനിക്കാത്തിടത്തോളം നിങ്ങളുടെ ഉത്തരങ്ങൾ നിങ്ങൾക്ക് മാത്രമുള്ളതാണ്. എപ്പോൾ വേണമെങ്കിലും താൽക്കാലികമായി നിർത്താം.';

  @override
  String get assessGotIt => 'മനസ്സിലായി';

  @override
  String get assessLockedTitle => 'ഇത് ഇതുവരെ നിങ്ങൾക്ക് ലഭ്യമല്ല';

  @override
  String get assessLockedBody =>
      'പ്രത്യേക സ്ക്രീനിംഗുകൾ ഒരു പ്രൊഫഷണലുമായുള്ള ആദ്യ സംഭാഷണത്തിന് ശേഷമാണ് ലഭ്യമാകുക, അങ്ങനെ ഫലം നിങ്ങളോടൊപ്പം പരിശോധിക്കാൻ ഒരാൾ ഉണ്ടാകും.';

  @override
  String get assessBackToAssessments => 'വിലയിരുത്തലുകളിലേക്ക് മടങ്ങൂ';

  @override
  String get assessNotFoundTitle => 'ഈ പരിശോധന കണ്ടെത്താനായില്ല';

  @override
  String get assessNotFoundBody =>
      'ഇതിന്റെ പേര് മാറ്റിയിരിക്കാം അല്ലെങ്കിൽ ഇത് നിർത്തലാക്കിയിരിക്കാം. നിങ്ങളുടെ സേവ് ചെയ്ത ഉത്തരങ്ങളും ഫലങ്ങളും സുരക്ഷിതമാണ്.';

  @override
  String get assessFirstResult => 'ഈ പരിശോധനയിലെ നിങ്ങളുടെ ആദ്യ ഫലം.';

  @override
  String assessLastTime(String date, String band) {
    return 'കഴിഞ്ഞ തവണ, $date: $band.';
  }

  @override
  String get assessHistoryLink => 'ചരിത്രം';

  @override
  String get assessConsentScreening =>
      'ഇതൊരു സ്ക്രീനിംഗ് ആണ്, രോഗനിർണയമല്ല എന്ന് ഞാൻ മനസ്സിലാക്കുന്നു';

  @override
  String get assessConsentRequired => 'തുടരാൻ ആവശ്യമാണ്';

  @override
  String get assessConsentProcess =>
      'എന്റെ ഫലം കാണിക്കാൻ എന്റെ ഉത്തരങ്ങൾ പ്രോസസ്സ് ചെയ്യൂ';

  @override
  String assessConsentShare(String name) {
    return 'ഈ ഫലം $name-മായി പങ്കിടൂ';
  }

  @override
  String get assessConsentShareDetail =>
      'ഐച്ഛികം · നിങ്ങളുടെ അടുത്ത കൺസൾട്ടേഷന് മുമ്പ്';

  @override
  String get assessScreeningEyebrow => 'സ്ക്രീനിംഗ്';

  @override
  String assessAboutMinutes(int minutes) {
    return 'ഏകദേശം $minutes മിനിറ്റ്';
  }

  @override
  String get assessSkipAnyQuestion => 'ഏത് ചോദ്യവും ഒഴിവാക്കാം';

  @override
  String get assessBoundaryNote =>
      'സ്ക്രീനിംഗ് ഫലം ഒരു രോഗനിർണയമല്ല. യോഗ്യതയുള്ള ഒരു പ്രൊഫഷണലിന് മാത്രമേ രോഗനിർണയം നടത്താനോ ചികിത്സ നിർദ്ദേശിക്കാനോ കഴിയൂ.';

  @override
  String get assessExpectPrivate =>
      'നിങ്ങൾക്ക് മാത്രം കാണാവുന്നത്. നിങ്ങൾ ഒരു ഫലം പങ്കിടാൻ തീരുമാനിക്കാത്തിടത്തോളം ആരും നിങ്ങളുടെ ഉത്തരങ്ങൾ കാണില്ല.';

  @override
  String get assessExpectPause =>
      'എപ്പോൾ വേണമെങ്കിലും താൽക്കാലികമായി നിർത്താം. ഉത്തരങ്ങൾ 7 ദിവസത്തേക്ക്, ഏത് ഉപകരണത്തിലും സേവ് ചെയ്തിരിക്കും.';

  @override
  String get assessExpectOnScreen =>
      'നിങ്ങളുടെ ഫലം സ്ക്രീനിൽ മാത്രമേ കാണിക്കൂ, ഒരിക്കലും നോട്ടിഫിക്കേഷനിൽ വരില്ല.';

  @override
  String get assessBeforeYouStart => 'തുടങ്ങുന്നതിന് മുമ്പ്';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title. $detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return 'ചോദ്യങ്ങൾ $code-ൽ നിന്നുള്ളതാണ്, ലൈസൻസ് പ്രകാരം ഉപയോഗിക്കുന്നു, ഞങ്ങളുടെ ക്ലിനിക്കൽ ടീം അവലോകനം ചെയ്തിട്ടുണ്ട്.';
  }

  @override
  String get assessSourceOwn =>
      'ചോദ്യങ്ങൾ Mettafy ക്ലിനിക്കൽ ടീം ലളിതമായ ഭാഷയിൽ എഴുതിയതാണ്.';

  @override
  String get assessStartCheck => 'പരിശോധന തുടങ്ങൂ';

  @override
  String get assessTickToContinue =>
      'തുടരാൻ ആദ്യത്തെ രണ്ട് ബോക്സുകളിൽ ടിക്ക് ചെയ്യൂ.';

  @override
  String get assessHistoryNote =>
      'ഇതേ പരിശോധനയിലെ നിങ്ങളുടെ തന്നെ മുൻ ഫലങ്ങളുമായി മാത്രമേ ഫലങ്ങൾ താരതമ്യം ചെയ്യൂ. ഇവയിൽ ഏതും നിങ്ങൾക്ക് ഡിലീറ്റ് ചെയ്യാം.';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · പതിപ്പ് $version';
  }

  @override
  String get assessDeleteTitle => 'ഈ ഫലം ഡിലീറ്റ് ചെയ്യണോ?';

  @override
  String assessDeleteBody(String check, String date) {
    return '$date-ലെ നിങ്ങളുടെ $check നിങ്ങളുടെ ചരിത്രത്തിൽ നിന്നും നിങ്ങൾ പങ്കിട്ട എല്ലാത്തിൽ നിന്നും നീക്കം ചെയ്യപ്പെടും. ഇത് പഴയപടിയാക്കാനാവില്ല.';
  }

  @override
  String get assessKeepIt => 'നിലനിർത്തൂ';

  @override
  String get assessDelete => 'ഡിലീറ്റ് ചെയ്യൂ';

  @override
  String get assessResultDeleted => 'ഫലം ഡിലീറ്റ് ചെയ്തു';

  @override
  String get assessFilterAll => 'എല്ലാം';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge. ഡിലീറ്റ് ചെയ്യാൻ ദീർഘനേരം അമർത്തൂ.';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return '$date-ലെ $check ഡിലീറ്റ് ചെയ്യൂ';
  }

  @override
  String get assessNoResultsTitle => 'ഇതുവരെ ഫലങ്ങളൊന്നുമില്ല';

  @override
  String get assessNoResultsBody =>
      'നിങ്ങളുടെ ആദ്യ പരിശോധനയ്ക്ക് ശേഷം ഫലങ്ങൾ ഇവിടെ കാണാം, കാലക്രമേണ കാര്യങ്ങൾ എങ്ങനെ മാറുന്നു എന്ന് കാണാൻ.';

  @override
  String get assessTakeWellbeingCheck => 'ക്ഷേമ പരിശോധന ചെയ്യൂ';

  @override
  String assessNoResultYetBody(String check) {
    return 'നിങ്ങളുടെ ആദ്യ $check-ന് ശേഷം ഫലം ഇവിടെ കാണാം, കാലക്രമേണ കാര്യങ്ങൾ എങ്ങനെ മാറുന്നു എന്ന് കാണാൻ.';
  }

  @override
  String assessTakeCheck(String check) {
    return '$check ചെയ്യൂ';
  }

  @override
  String get assessNewerInProgress => 'പുതിയൊരു പരിശോധന പുരോഗതിയിലാണ്';

  @override
  String assessQuestionOf(int number, int total) {
    return 'ചോദ്യം $number / $total';
  }

  @override
  String get assessPause => 'നിർത്തിവയ്ക്കൂ';

  @override
  String assessQuestionAbout(String topic) {
    return 'വിഷയം: $topic';
  }

  @override
  String get assessAnswerGroup => 'ഉത്തരം';

  @override
  String get assessSkipQuestion => 'ഈ ചോദ്യം ഒഴിവാക്കൂ';

  @override
  String get assessWhyAsked => 'ഇത് എന്തിനാണ് എന്നോട് ചോദിക്കുന്നത്?';

  @override
  String get assessPreviousQuestion => 'മുമ്പത്തെ ചോദ്യം';

  @override
  String get assessPauseTitle => 'ഇവിടെ നിർത്തിവയ്ക്കണോ?';

  @override
  String get assessPauseNothingSaved =>
      'ഇതുവരെ ഒന്നും സേവ് ചെയ്തിട്ടില്ല. നിങ്ങൾക്ക് ഇഷ്ടമുള്ളപ്പോൾ തുടങ്ങാം.';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'നിങ്ങളുടെ $count ഉത്തരങ്ങൾ 7 ദിവസത്തേക്ക് സേവ് ചെയ്തിരിക്കും. ഏത് ഉപകരണത്തിലും ചോദ്യം $question മുതൽ തുടരാം.',
      one:
          'നിങ്ങളുടെ ഒരു ഉത്തരം 7 ദിവസത്തേക്ക് സേവ് ചെയ്തിരിക്കും. ഏത് ഉപകരണത്തിലും ചോദ്യം $question മുതൽ തുടരാം.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => 'തുടരൂ';

  @override
  String get assessLeave => 'പുറത്തുകടക്കൂ';

  @override
  String get assessSaveAndExit => 'സേവ് ചെയ്ത് പുറത്തുകടക്കൂ';

  @override
  String get assessDiscardAnswers => 'എന്റെ ഉത്തരങ്ങൾ ഉപേക്ഷിക്കൂ';

  @override
  String get assessExpiredTitle => 'സ്വകാര്യത സംരക്ഷിക്കാൻ സൈൻ ഔട്ട് ചെയ്തു';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'നിങ്ങൾ കുറച്ചുനേരം ഇവിടെ ഇല്ലായിരുന്നു. നിങ്ങളുടെ $count ഉത്തരങ്ങൾ സേവ് ചെയ്തിട്ടുണ്ട്, നിങ്ങൾ നേരെ ചോദ്യം $question-ലേക്ക് തിരിച്ചെത്തും.',
      one:
          'നിങ്ങൾ കുറച്ചുനേരം ഇവിടെ ഇല്ലായിരുന്നു. നിങ്ങളുടെ ഒരു ഉത്തരം സേവ് ചെയ്തിട്ടുണ്ട്, നിങ്ങൾ നേരെ ചോദ്യം $question-ലേക്ക് തിരിച്ചെത്തും.',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => 'വീണ്ടും ലോഗിൻ ചെയ്യൂ';

  @override
  String get assessNotNow => 'ഇപ്പോൾ വേണ്ട';

  @override
  String get assessSafetyTitle => 'ഞങ്ങളോട് പറഞ്ഞതിന് നന്ദി';

  @override
  String get assessSafetyBody =>
      'ഇവിടെ ഇല്ലാതിരിക്കുന്നതിനെക്കുറിച്ചോ സ്വയം ഉപദ്രവിക്കുന്നതിനെക്കുറിച്ചോ നിങ്ങൾക്ക് ചിന്തകൾ ഉണ്ടായിട്ടുണ്ടെന്ന് നിങ്ങളുടെ ഒരു ഉത്തരം പറയുന്നു. അത് ചുമക്കാൻ വലിയ ഭാരമാണ്, നിങ്ങൾ അത് ഒറ്റയ്ക്ക് ചുമക്കേണ്ടതില്ല. ഒരാളോട് സംസാരിക്കുന്നത് സഹായിക്കും, ഇപ്പോൾ തന്നെ.';

  @override
  String get assessSafetyTalkNow => 'ഇപ്പോൾ ഒരാളോട് സംസാരിക്കൂ';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return 'സൗജന്യവും രഹസ്യാത്മകവും · $crisisLine';
  }

  @override
  String get assessSafetyBookPro => 'ഒരു പ്രൊഫഷണലിനെ ബുക്ക് ചെയ്യൂ';

  @override
  String get assessSafetyDanger =>
      'നിങ്ങൾ അടിയന്തര അപകടത്തിലാണെങ്കിൽ, പ്രാദേശിക അടിയന്തര സേവനങ്ങളെ (112) ബന്ധപ്പെടൂ.';

  @override
  String get assessSafetyPrivacy =>
      'നിങ്ങളുടെ ഫലത്തിന് ശരിയായ അടുത്ത ഘട്ടം നിർദ്ദേശിക്കാനായി നിങ്ങളുടെ ഉത്തരം ഈ പരിശോധനയിൽ തന്നെ നിലനിൽക്കും. നിങ്ങൾ തീരുമാനിക്കാതെ ഇത് പങ്കിടില്ല.';

  @override
  String get assessSafetyGetSupport => 'ഇപ്പോൾ പിന്തുണ നേടൂ';

  @override
  String get assessSafetyContinue => 'പരിശോധന തുടരൂ';

  @override
  String get assessProcessingLabel => 'നിങ്ങളുടെ ഫലം കണക്കാക്കുന്നു';

  @override
  String get assessProcessingOfflineTitle => 'നിങ്ങളുടെ ഉത്തരങ്ങൾ സേവ് ചെയ്തു';

  @override
  String get assessProcessingTitle => 'നിങ്ങളുടെ ഉത്തരങ്ങൾ പരിശോധിക്കുന്നു';

  @override
  String get assessProcessingOfflineBody =>
      'നിങ്ങൾ ഓഫ്‌ലൈനാണ്. വീണ്ടും ഓൺലൈനായാലുടൻ ഞങ്ങൾ നിങ്ങളുടെ ഫലം കണക്കാക്കും. അത് ഇവിടെ കാണിക്കും, ഒരിക്കലും നോട്ടിഫിക്കേഷനിൽ വരില്ല.';

  @override
  String get assessProcessingBody =>
      'കുറച്ച് സെക്കൻഡുകൾ. നിങ്ങളുടെ ഫലം ഇവിടെ കാണിക്കും, ഒരിക്കലും നോട്ടിഫിക്കേഷനിൽ വരില്ല.';

  @override
  String get assessTryAgain => 'വീണ്ടും ശ്രമിക്കൂ';

  @override
  String get assessShowResult => 'ഫലം കാണിക്കൂ';

  @override
  String get assessPreviewTitle => 'വിലയിരുത്തൽ അവസ്ഥകളുടെ പ്രിവ്യൂ';

  @override
  String get assessPreviewTypical => 'ഫലം · സാധാരണ പരിധി';

  @override
  String get assessPreviewMild => 'ഫലം · അല്പം ഉയർന്നത്';

  @override
  String get assessPreviewElevated => 'ഫലം · ഉയർന്നത്';

  @override
  String get assessPreviewIncomplete => 'ഫലം · അപൂർണ്ണം';

  @override
  String get assessPreviewReview => 'ഫലം · പ്രൊഫഷണൽ വിലയിരുത്തൽ';

  @override
  String get assessPreviewSafety => 'ചോദ്യം · സുരക്ഷാ പ്രതികരണം';

  @override
  String get assessPreviewSafetyDetail => 'പിന്തുണ നൽകുന്ന ഇടക്കാല സ്ക്രീൻ';

  @override
  String get assessPreviewExpired => 'ചോദ്യം · സെഷൻ കാലഹരണപ്പെട്ടു';

  @override
  String get assessPreviewProcessing => 'പ്രോസസ്സ് ചെയ്യുന്നു';

  @override
  String get assessPreviewLocked => 'പ്രത്യേക സ്ക്രീനിംഗ് · ലോക്ക് ചെയ്തു';

  @override
  String get assessPreviewLockedDetail => 'അനുമതി നിഷേധിച്ചു';

  @override
  String get assessCentreIntro =>
      'ഇന്ന് നിങ്ങൾ എവിടെ നിൽക്കുന്നു എന്ന് കാണിക്കുന്ന ചെറിയ സ്ക്രീനിംഗുകൾ. ഇവ ഒരിക്കലും രോഗനിർണയമല്ല.';

  @override
  String get assessByArea => 'മേഖല തിരിച്ച്';

  @override
  String get assessTitle => 'വിലയിരുത്തൽ';

  @override
  String get assessHistoryTitle => 'വിലയിരുത്തൽ ചരിത്രം';

  @override
  String assessSavedToast(int question) {
    return 'സേവ് ചെയ്തു. എപ്പോൾ വേണമെങ്കിലും ചോദ്യം $question മുതൽ തുടരാം.';
  }

  @override
  String get assessLeaveTitle => 'സേവ് ചെയ്യാതെ പുറത്തുകടക്കണോ?';

  @override
  String get assessLeaveBody =>
      'ഈ പരിശോധനയിലെ നിങ്ങളുടെ ഉത്തരങ്ങൾ മായ്ക്കപ്പെടും. ഇത് പഴയപടിയാക്കാനാവില്ല.';

  @override
  String get assessDiscardAndLeave => 'ഉപേക്ഷിച്ച് പുറത്തുകടക്കൂ';

  @override
  String assessSignedInToast(int question) {
    return 'സൈൻ ഇൻ ചെയ്തു. നിങ്ങൾ ചോദ്യം $question-ലേക്ക് തിരിച്ചെത്തി.';
  }

  @override
  String get assessSeeMyResult => 'എന്റെ ഫലം കാണൂ';

  @override
  String get assessNext => 'അടുത്തത്';

  @override
  String get assessByAreaHeader => 'മേഖല തിരിച്ച്';

  @override
  String get assessAssessments => 'വിലയിരുത്തലുകൾ';

  @override
  String get assessLatestResults => 'ഏറ്റവും പുതിയ ഫലങ്ങൾ';

  @override
  String get assessSeeAll => 'എല്ലാം കാണൂ';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge';
  }

  @override
  String get assessBoundaryTitle => 'സ്ക്രീനിംഗ്, രോഗനിർണയമല്ല';

  @override
  String get assessBoundaryScoring =>
      'ഫലങ്ങൾ കണക്കാക്കുന്നത് നിശ്ചിതവും പരീക്ഷിച്ചുറപ്പിച്ചതുമായ സ്കോറിംഗ് നിയമങ്ങൾ ഉപയോഗിച്ചാണ്, ഒരിക്കലും AI ഉപയോഗിച്ചല്ല. നിങ്ങളുടെ തന്നെ മുൻ ഫലങ്ങളുമായി മാത്രമേ താരതമ്യം ചെയ്യൂ.';

  @override
  String get assessFocusedScreenings => 'പ്രത്യേക സ്ക്രീനിംഗുകൾ';

  @override
  String get assessAfterFirstConversation => 'ആദ്യ സംഭാഷണത്തിന് ശേഷം';

  @override
  String get assessTakeItAgain => 'വീണ്ടും ചെയ്യൂ';

  @override
  String get assessHistoryVersionsNote =>
      'ഒരു സ്ക്രീനിംഗ് ഫലം, രോഗനിർണയമല്ല. അംഗീകരിച്ച ഏത് വാചകവും സ്കോറിംഗുമാണ് ഉപയോഗിച്ചതെന്ന് പതിപ്പുകൾ കാണിക്കുന്നു.';

  @override
  String get assessResultCrumb => 'ഫലം';

  @override
  String assessResultEyebrow(String date) {
    return 'സ്ക്രീനിംഗ് ഫലം · $date';
  }

  @override
  String get assessResultFooter =>
      'Mettafy ക്ഷേമത്തെ പിന്തുണയ്ക്കുന്നു. ഇത് രോഗനിർണയം നടത്തുന്നില്ല.';

  @override
  String get assessMeansTitle => 'ഇതിന്റെ അർത്ഥം';

  @override
  String get assessMeans1 =>
      'ഈ പരിശോധന നടത്തുന്ന മിക്ക ആളുകളുമായി താരതമ്യം ചെയ്യുമ്പോൾ നിങ്ങളുടെ ഉത്തരങ്ങൾ എവിടെ നിൽക്കുന്നു എന്ന്.';

  @override
  String assessMeans2(String when) {
    return '$when സംബന്ധിച്ച് കാര്യങ്ങൾ എങ്ങനെയായിരുന്നു എന്ന്.';
  }

  @override
  String get assessMeans3 =>
      'എന്ത് സഹായിച്ചേക്കാം എന്ന് തിരഞ്ഞെടുക്കാനുള്ള ഒരു തുടക്കം.';

  @override
  String get assessNotMeansTitle => 'ഇതിന്റെ അർത്ഥം അല്ലാത്തത്';

  @override
  String get assessNotMeans1 =>
      'ഇതൊരു രോഗനിർണയമല്ല. യോഗ്യതയുള്ള ഒരു പ്രൊഫഷണലിന് മാത്രമേ രോഗനിർണയം നടത്താനാകൂ.';

  @override
  String get assessNotMeans2 =>
      'നിങ്ങൾക്ക് എന്തുകൊണ്ട് ഇങ്ങനെ തോന്നുന്നു എന്ന് ഇതിന് പറയാനാവില്ല.';

  @override
  String get assessNotMeans3 =>
      'ഇത് സ്ഥിരമല്ല. ഫലങ്ങൾ പലപ്പോഴും മാറും, നിങ്ങൾക്ക് ഇത് വീണ്ടും ചെയ്യാം.';

  @override
  String get assessShareCardBody =>
      'അപ്പോൾ നിങ്ങൾക്ക് എല്ലാം ആദ്യം മുതൽ വിശദീകരിക്കേണ്ടി വരില്ല. നിങ്ങളുടെ സമ്മതത്തോടെ മാത്രം, എപ്പോൾ വേണമെങ്കിലും നിർത്താം.';

  @override
  String assessChangeBetter(String date) {
    return '$date-നെക്കാൾ മെച്ചം: ഈ മാറ്റം പ്രാധാന്യമുള്ളത്ര വലുതാണ്.';
  }

  @override
  String assessChangeWorse(String date) {
    return '$date-നെക്കാൾ പ്രയാസം: ഈ മാറ്റം പ്രാധാന്യമുള്ളത്ര വലുതാണ്.';
  }

  @override
  String assessChangeSame(String date) {
    return '$date-ലേതുപോലെ തന്നെ. ചെറിയ ഏറ്റക്കുറച്ചിലുകൾ സാധാരണമാണ്.';
  }

  @override
  String assessRecheckOn(String date) {
    return 'വീണ്ടും പരിശോധിക്കാൻ നല്ല സമയം: $date.';
  }

  @override
  String get assessSuggestStart =>
      'എവിടെ തുടങ്ങണമെന്ന് കാണാനുള്ള ഏറ്റവും വേഗമേറിയ വഴി ഇതായതിനാൽ നിർദ്ദേശിച്ചു.';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return '$date-ലെ നിങ്ങളുടെ ക്ഷേമ പരിശോധനയിൽ $area എടുത്തുനിന്നതിനാൽ നിർദ്ദേശിച്ചു.';
  }

  @override
  String assessSuggestRecheck(String date) {
    return '$date-ലെ പരിശോധനയ്ക്ക് ശേഷം കാര്യങ്ങൾ എങ്ങനെ മാറിയെന്ന് നോക്കാനുള്ള സമയമായതിനാൽ നിർദ്ദേശിച്ചു.';
  }

  @override
  String get assessInsDailyLifeTopic =>
      'ഈ പ്രശ്നങ്ങൾ ജോലി, വീട്ടിലെ ജീവിതം, മറ്റുള്ളവരുമായി ഒത്തുപോകൽ എന്നിവ എത്ര പ്രയാസമാക്കി';

  @override
  String get assessHowDailyLife => 'ദൈനംദിന ജീവിതത്തിലെ സ്വാധീനം';

  @override
  String get assessTrendTitle => 'കാലക്രമേണ നിങ്ങളുടെ ഫലങ്ങൾ';

  @override
  String get assessTrendHigherBetter => 'കൂടുതലാണ് നല്ലത്.';

  @override
  String get assessTrendHigherHarder =>
      'കൂടുതൽ എന്നാൽ കാര്യങ്ങൾ പ്രയാസമായിരുന്നു എന്നർത്ഥം.';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return '$from മുതൽ $to വരെ $count ഫലങ്ങൾ. ഏറ്റവും പുതിയത്: $value.';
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
  String get billPayOnWeb => 'ഇപ്പോൾ വെബ്ബിൽ പണമടയ്ക്കുക.';

  @override
  String get billCheckoutLoadFailed =>
      'Razorpay ചെക്ക്ഔട്ട് ലോഡ് ചെയ്യാനായില്ല. കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get billCrisisAlwaysFree => 'പ്രതിസന്ധി സഹായം എപ്പോഴും സൗജന്യമാണ്.';

  @override
  String get billFewerThan20 => '20-ൽ താഴെ';

  @override
  String get billDemoPaymentLabel => 'ഡെമോ പേയ്മെന്റ് — പണം നീങ്ങുന്നില്ല';

  @override
  String billDemoBody(String amount) {
    return 'പേയ്മെന്റുകൾ ഡെമോ മോഡിലാണ്, അതിനാൽ ഒന്നും ഈടാക്കില്ല. $amount ന്റെ ഈ പേയ്മെന്റ് എങ്ങനെ അവസാനിക്കണമെന്ന് തിരഞ്ഞെടുക്കുക.';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return 'പേയ്മെന്റുകൾ ഡെമോ മോഡിലാണ്, അതിനാൽ ഒന്നും ഈടാക്കില്ല. $description നുള്ള $amount ന്റെ ഈ പേയ്മെന്റ് എങ്ങനെ അവസാനിക്കണമെന്ന് തിരഞ്ഞെടുക്കുക.';
  }

  @override
  String get billDemoSucceeds => 'പേയ്മെന്റ് വിജയിക്കുന്നു';

  @override
  String get billDemoPending => 'പേയ്മെന്റ് ഇപ്പോഴും സ്ഥിരീകരിക്കുന്നു';

  @override
  String get billDemoFails => 'പേയ്മെന്റ് പരാജയപ്പെടുന്നു';

  @override
  String get billWelcomePro => 'Mettafy Pro-ലേക്ക് സ്വാഗതം. നന്ദി.';

  @override
  String get billPendingTitle => 'പേയ്മെന്റ് സ്ഥിരീകരിക്കുന്നു';

  @override
  String get billPendingBody =>
      'ഇതിന് ഒരു മിനിറ്റ് വരെ എടുത്തേക്കാം. പേയ്മെന്റ് സ്ഥിരീകരിച്ചാലുടൻ നിങ്ങളുടെ പ്ലാൻ തുടങ്ങും. നിങ്ങളുടെ അക്കൗണ്ടിൽ നിന്ന് പണം പോയിട്ടും ഒരു മണിക്കൂറിനുള്ളിൽ ഒന്നും മാറിയില്ലെങ്കിൽ, അത് സ്വയം തിരികെ ലഭിക്കും.';

  @override
  String get billLater => 'പിന്നീട്';

  @override
  String get billCheckAgain => 'വീണ്ടും പരിശോധിക്കുക';

  @override
  String get billPaymentFailed =>
      'പേയ്മെന്റ് നടന്നില്ല. നിങ്ങളിൽ നിന്ന് പണം ഈടാക്കിയിട്ടില്ല.';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle => 'ദീർഘകാല ഉൾക്കാഴ്ചകൾ Mettafy Pro-യോടൊപ്പം';

  @override
  String get billUpgradeBody =>
      '3 മാസത്തെ കാഴ്ചയും ത്രൈമാസ റിപ്പോർട്ടും Mettafy Pro-യോടൊപ്പം ലഭിക്കും. ആഴ്ചയും മാസവും സൗജന്യമായി തുടരും.';

  @override
  String get billUpgradeBack => 'കഴിഞ്ഞ മാസം കാണിക്കുക';

  @override
  String get billSeeMettafyPro => 'Mettafy Pro കാണുക';

  @override
  String billSaveWithPro(String amount) {
    return 'Pro-യിലൂടെ $amount ലാഭിക്കൂ';
  }

  @override
  String billPlanCardPro(int pct) {
    return 'ഓരോ കൺസൾട്ടേഷനും $pct% കിഴിവ്';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return 'ഓരോ കൺസൾട്ടേഷനും $pct% കിഴിവ് · $date വരെ പണമടച്ചു';
  }

  @override
  String get billGetMettafyPro => 'Mettafy Pro നേടുക';

  @override
  String billPlanCardFree(int pct) {
    return 'കൺസൾട്ടേഷനുകൾക്ക് $pct% കിഴിവും 3 മാസത്തെ ഉൾക്കാഴ്ചകളും';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return 'കൺസൾട്ടേഷനുകൾക്ക് $pct% കിഴിവും 3 മാസത്തെ ഉൾക്കാഴ്ചകളും · പ്രതിമാസം $price മുതൽ';
  }

  @override
  String billConsultNote(int pct) {
    return 'Pro അംഗങ്ങൾ ഓരോ കൺസൾട്ടേഷനിലും $pct% ലാഭിക്കുന്നു.';
  }

  @override
  String get billSeePro => 'Pro കാണുക';

  @override
  String billSavingsNote(String amount) {
    return 'Pro ഉണ്ടായിരുന്നെങ്കിൽ ഈ വർഷം കൺസൾട്ടേഷനുകളിൽ നിങ്ങൾക്ക് $amount ലാഭിക്കാമായിരുന്നു.';
  }

  @override
  String get billOfferOptedOut =>
      'ഇനി ഓഫറുകൾ കാണിക്കില്ല. Pro എപ്പോഴും ക്രമീകരണങ്ങൾ → സബ്സ്ക്രിപ്ഷൻ എന്നതിൽ ഉണ്ട്.';

  @override
  String billOfferTitle(int pct) {
    return 'ഓരോ കൺസൾട്ടേഷനിലും $pct% ലാഭിക്കൂ';
  }

  @override
  String billOfferBody(int pct) {
    return 'Mettafy Pro ഓരോ ബുക്കിംഗിനും $pct% കിഴിവ് നൽകുകയും 3 മാസത്തെ ഉൾക്കാഴ്ചകൾ തുറക്കുകയും ചെയ്യുന്നു. നിങ്ങളുടെ പ്രൊഫഷണലിന് മുഴുവൻ ഫീസും ലഭിക്കും.';
  }

  @override
  String get billMonthly => 'പ്രതിമാസം';

  @override
  String get billAnnual => 'വാർഷികം';

  @override
  String billPriceMonth(String price) {
    return 'മാസം $price';
  }

  @override
  String billPriceYear(String price) {
    return 'വർഷം $price';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return 'വർഷം $price · പ്രതിമാസം $monthly';
  }

  @override
  String billSavePercent(int pct) {
    return '$pct% ലാഭിക്കൂ';
  }

  @override
  String get billGetPro => 'Pro നേടുക';

  @override
  String get billNotNow => 'ഇപ്പോൾ വേണ്ട';

  @override
  String get billDontShowOffers => 'ഓഫറുകൾ കാണിക്കരുത്';

  @override
  String get billCrisisFreeAnyPlan =>
      'ഏത് പ്ലാനിലും പ്രതിസന്ധി സഹായം എപ്പോഴും സൗജന്യമാണ്.';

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
  String get capQuestionToday => 'ഇന്ന് നിങ്ങൾക്ക് എങ്ങനെയുണ്ടായിരുന്നു?';

  @override
  String get capQuestionLookingForward =>
      'നിങ്ങൾ കാത്തിരിക്കുന്ന ഒരു കാര്യം എന്താണ്?';

  @override
  String get capVoiceCheckInTitle => 'വോയ്‌സ് ചെക്ക്-ഇൻ';

  @override
  String get capVideoConfirmTitle => 'വീഡിയോയും റെക്കോർഡ് ചെയ്യണോ?';

  @override
  String get capVideoConfirmBody =>
      'വീഡിയോ ഈ സെഷനു മാത്രമേ ഉപയോഗിക്കൂ, വികാരങ്ങൾ കണ്ടെത്താൻ ഒരിക്കലും വിശകലനം ചെയ്യില്ല. റെക്കോർഡിംഗുകൾ സൂക്ഷിക്കാൻ നിങ്ങൾ തിരഞ്ഞെടുത്തിട്ടില്ലെങ്കിൽ, പ്രോസസ്സ് ചെയ്തുകഴിഞ്ഞാൽ അത് ഇല്ലാതാക്കും. ഏത് സമയത്തും നിങ്ങൾക്ക് ക്യാമറ ഓഫ് ചെയ്യാം.';

  @override
  String get capVideoConfirmTurnOn => 'വീഡിയോ ഓണാക്കുക';

  @override
  String get capNotNow => 'ഇപ്പോൾ വേണ്ട';

  @override
  String get capMicrophone => 'മൈക്രോഫോൺ';

  @override
  String get capMicrophoneHint => 'കുറച്ച് വാക്കുകൾ പറയൂ';

  @override
  String get capMicGood => 'നിങ്ങളെ കേൾക്കാം';

  @override
  String get capMicCheck => 'ശബ്ദം വളരെ കുറവ്';

  @override
  String get capCamera => 'ക്യാമറ';

  @override
  String get capCameraHint => 'ഈ ചെക്ക്-ഇന്നിന് നിർബന്ധമില്ല';

  @override
  String get capCameraGood => 'പ്രവർത്തിക്കുന്നു';

  @override
  String get capCameraCheck => 'കണ്ടെത്തിയില്ല';

  @override
  String get capQualityChecks => 'ഗുണനിലവാര പരിശോധനകൾ';

  @override
  String get capCheckAgain => 'വീണ്ടും പരിശോധിക്കുക';

  @override
  String get capQualityNote =>
      'ശാന്തമായ മുറിയും സ്ഥിരമായ വെളിച്ചവും സഹായിക്കും. ഈ പരിശോധനയ്ക്കിടെ ഒന്നും റെക്കോർഡ് ചെയ്യുന്നില്ല, ഇവയൊന്നും നിങ്ങളെ തുടരുന്നതിൽ നിന്ന് തടയുകയുമില്ല.';

  @override
  String get capStartWithVoice => 'ശബ്ദത്തോടെ തുടങ്ങുക';

  @override
  String get capUseVideo => 'വീഡിയോയും ഉപയോഗിക്കുക';

  @override
  String get capStepDeviceCheck => 'ഉപകരണ പരിശോധന';

  @override
  String get capDeviceCheckTitle =>
      'നിങ്ങളുടെ മൈക്രോഫോണും ക്യാമറയും പരിശോധിക്കാം';

  @override
  String get capDiscardTitle => 'നിർത്തി ഉപേക്ഷിക്കണോ?';

  @override
  String get capDiscardBody =>
      'ഈ ചെക്ക്-ഇന്നിൽ നിന്ന് ഒന്നും സൂക്ഷിക്കില്ല. എപ്പോൾ വേണമെങ്കിലും വീണ്ടും ശ്രമിക്കാം, അല്ലെങ്കിൽ ഒരു ചോദ്യാവലി ഉപയോഗിക്കാം.';

  @override
  String get capDiscardConfirm => 'നിർത്തി ഉപേക്ഷിക്കുക';

  @override
  String get capKeepRecording => 'റെക്കോർഡിംഗ് തുടരുക';

  @override
  String get capRecordingDiscarded => 'റെക്കോർഡിംഗ് ഉപേക്ഷിച്ചു';

  @override
  String get capNoiseHint =>
      'കുറച്ച് ശബ്ദമുണ്ട്. തുടരാം, അല്ലെങ്കിൽ കൂടുതൽ ശാന്തമായ ഒരിടത്തേക്ക് മാറാം.';

  @override
  String get capFramingHint =>
      'നിങ്ങളുടെ മുഖം ഔട്ട്‌ലൈനിനുള്ളിൽ വരാൻ അൽപ്പം നടുവിലേക്ക് നീങ്ങുക.';

  @override
  String get capCameraOff => 'ക്യാമറ ഓഫാക്കി ശബ്ദത്തോടെ തുടരുക';

  @override
  String get capStartAgain => 'വീണ്ടും തുടങ്ങുക';

  @override
  String get capFinishRecording => 'റെക്കോർഡിംഗ് പൂർത്തിയാക്കുക';

  @override
  String get capFinishQuestion => 'ഈ ചോദ്യം പൂർത്തിയാക്കുക';

  @override
  String get capResumeRecording => 'റെക്കോർഡിംഗ് തുടരുക';

  @override
  String get capPauseRecording => 'റെക്കോർഡിംഗ് താൽക്കാലികമായി നിർത്തുക';

  @override
  String capQuestionOf(int index, int total) {
    return 'ചോദ്യം $index / $total';
  }

  @override
  String get capRecordingTime => 'റെക്കോർഡിംഗ് സമയം';

  @override
  String get capCameraPreviewCaption =>
      'ക്യാമറ പ്രിവ്യൂ. നിങ്ങളുടെ മുഖം ഔട്ട്‌ലൈനിനുള്ളിൽ വയ്ക്കുക';

  @override
  String get capTalkHint =>
      'ഏകദേശം ഒരു മിനിറ്റ് സംസാരിക്കൂ. ശരിയായ ഉത്തരം എന്നൊന്നില്ല.';

  @override
  String get capProcessing => 'പ്രോസസ്സ് ചെയ്യുന്നു';

  @override
  String get capListeningBack => 'കേട്ടുനോക്കുന്നു';

  @override
  String get capProcessingKeep =>
      'ഏകദേശം 20 സെക്കൻഡ്. റെക്കോർഡിംഗ് സൂക്ഷിക്കാൻ നിങ്ങൾ തിരഞ്ഞെടുത്തതിനാൽ, അത് 7 ദിവസം ഉണ്ടാകും.';

  @override
  String get capProcessingDelete =>
      'ഏകദേശം 20 സെക്കൻഡ്. ഇത് പൂർത്തിയാകുന്ന നിമിഷം നിങ്ങളുടെ റെക്കോർഡിംഗ് ഇല്ലാതാക്കും.';

  @override
  String get capSaveFailed => 'ഈ ചെക്ക്-ഇൻ സേവ് ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String get capSimulatedNote =>
      'ഈ പതിപ്പിൽ റെക്കോർഡിംഗ് സിമുലേറ്റ് ചെയ്തതാണ്: ശബ്ദമോ വീഡിയോയോ ഇതുവരെ നിങ്ങളുടെ ഉപകരണം വിട്ടുപോകുന്നില്ല.';

  @override
  String get capBackToAssessments => 'വിലയിരുത്തലുകളിലേക്ക് മടങ്ങുക';

  @override
  String get capBadgeOptional => 'ഐച്ഛികം';

  @override
  String get capBadgeExperimental => 'പരീക്ഷണാത്മകം';

  @override
  String get capExplainLooksAtLead => 'ഇത് എന്താണ് നോക്കുന്നത്.';

  @override
  String get capExplainLooksAtBody =>
      'നിങ്ങളുടെ ശബ്ദത്തിന്റെ വേഗത, ഇടവേളകൾ, ഊർജ്ജം എന്നിവ — നിങ്ങളുടെ തന്നെ മുൻ റെക്കോർഡിംഗുകളുമായി മാത്രം താരതമ്യം ചെയ്യുന്നു.';

  @override
  String get capExplainNeverLead => 'ഇത് ഒരിക്കലും ചെയ്യാത്തത്.';

  @override
  String get capExplainNeverBody =>
      'ഇത് നിങ്ങളുടെ മുഖത്തുനിന്ന് വികാരങ്ങൾ വായിക്കുന്നില്ല, ഒന്നിന്റെയും സാധ്യതയോ രോഗനിർണയമോ ഒരിക്കലും നൽകുന്നുമില്ല.';

  @override
  String get capExplainRecordingLead => 'റെക്കോർഡിംഗിന് എന്ത് സംഭവിക്കുന്നു.';

  @override
  String get capExplainRecordingBody =>
      'നിങ്ങൾ സൂക്ഷിക്കാൻ തിരഞ്ഞെടുക്കുന്നില്ലെങ്കിൽ, പ്രോസസ്സ് ചെയ്തുകഴിഞ്ഞാലുടൻ അത് ഇല്ലാതാക്കും.';

  @override
  String get capConsentVoice =>
      'ഈ ചെക്ക്-ഇന്നിനായി എന്റെ ശബ്ദം റെക്കോർഡ് ചെയ്യുക';

  @override
  String get capConsentVoiceHint => 'തുടരാൻ ആവശ്യമാണ്';

  @override
  String get capConsentVideo => 'വീഡിയോയും റെക്കോർഡ് ചെയ്യുക';

  @override
  String get capConsentVideoHint =>
      'ഐച്ഛികം. സെഷനു മാത്രം ഉപയോഗിക്കുന്നു, വികാരങ്ങൾക്കായി ഒരിക്കലും വിശകലനം ചെയ്യില്ല.';

  @override
  String get capConsentKeep => 'റെക്കോർഡിംഗ് പിന്നീടും സൂക്ഷിക്കുക';

  @override
  String get capConsentKeepOn =>
      'ഓൺ: 7 ദിവസം സൂക്ഷിക്കും, പിന്നെ ഇല്ലാതാക്കും. എപ്പോൾ വേണമെങ്കിലും നേരത്തെ ഇല്ലാതാക്കാം.';

  @override
  String get capConsentKeepOff =>
      'ഓഫ്: പ്രോസസ്സ് ചെയ്തുകഴിഞ്ഞാലുടൻ ഇല്ലാതാക്കും';

  @override
  String capConsentShare(String name) {
    return 'സംഗ്രഹം $name-മായി പങ്കിടുക';
  }

  @override
  String get capConsentShareGeneric =>
      'സംഗ്രഹം നിങ്ങളുടെ പ്രൊഫഷണലുമായി പങ്കിടുക';

  @override
  String get capConsentShareOn =>
      'ഓൺ: അവർ സംഗ്രഹം കാണും, റെക്കോർഡിംഗ് ഒരിക്കലും കാണില്ല';

  @override
  String get capConsentShareOff => 'ഓഫ്: നിങ്ങൾക്ക് മാത്രമേ കാണാനാകൂ';

  @override
  String capNotSaved(String error) {
    return 'സേവ് ചെയ്തില്ല: $error';
  }

  @override
  String get capPrivacyNote =>
      'റെക്കോർഡിംഗുകൾ എൻക്രിപ്റ്റ് ചെയ്തിരിക്കുന്നു, പരസ്യത്തിനായി ഒരിക്കലും ഉപയോഗിക്കില്ല, നിങ്ങൾ ഓണാക്കിയില്ലെങ്കിൽ ഒരു പ്രൊഫഷണലുമായും ഒരിക്കലും പങ്കിടില്ല.';

  @override
  String capStepTitle(int step, int total, String label) {
    return 'ഘട്ടം $step / $total · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return 'ഘട്ടം $step / $total';
  }

  @override
  String get capChecking => 'പരിശോധിക്കുന്നു…';

  @override
  String get capCameraPreview => 'ക്യാമറ പ്രിവ്യൂ';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title: $status';
  }

  @override
  String get capLight => 'വെളിച്ചം';

  @override
  String get capLightGood => 'മുഖത്ത് സ്ഥിരമായ വെളിച്ചം';

  @override
  String get capLightFix =>
      'അൽപ്പം മങ്ങിയതാണ്. കഴിയുമെങ്കിൽ ഒരു ജനലിനോ വിളക്കിനോ അഭിമുഖമായി ഇരിക്കുക.';

  @override
  String get capNoise => 'പശ്ചാത്തല ശബ്ദം';

  @override
  String get capNoiseGood => 'വേണ്ടത്ര ശാന്തം';

  @override
  String get capNoiseFix =>
      'കുറച്ച് ശബ്ദമുണ്ട്. ശാന്തമായ ഒരിടം സഹായിക്കും, പക്ഷേ നിങ്ങൾക്ക് തുടരാം.';

  @override
  String get capFraming => 'ഫ്രെയിമിംഗ്';

  @override
  String get capFramingGood => 'മുഖം ഔട്ട്‌ലൈനിനുള്ളിൽ';

  @override
  String get capFramingFix => 'അൽപ്പം നടുവിലേക്ക് നീങ്ങുക.';

  @override
  String capRecordingClock(String time) {
    return 'റെക്കോർഡ് ചെയ്യുന്നു · $time';
  }

  @override
  String capPausedClock(String time) {
    return 'നിർത്തിവച്ചു · $time';
  }

  @override
  String get capDismiss => 'അടയ്ക്കുക';

  @override
  String get capLoadFailed => 'ഈ ചെക്ക്-ഇൻ ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String get capCheckConnection =>
      'നിങ്ങളുടെ കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get capEmptyTitle => 'ഇതുവരെ ചെക്ക്-ഇന്നുകളൊന്നുമില്ല';

  @override
  String get capEmptyBody =>
      'വോയ്‌സ് ചെക്ക്-ഇന്നുകൾ ഐച്ഛികമാണ്. നിങ്ങൾ ഒന്ന് ചെയ്യുമ്പോൾ, അതിന്റെ സംഗ്രഹം ഇവിടെ കാണാം.';

  @override
  String get capEmptyAction => 'ഒരു ചെക്ക്-ഇൻ തുടങ്ങുക';

  @override
  String get capNoticedEyebrow => 'ഞങ്ങൾ ശ്രദ്ധിച്ചത്';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label: $value. $explain';
  }

  @override
  String get capMeaningEyebrow => 'അതിന്റെ അർത്ഥം എന്താകാം';

  @override
  String get capCertaintyEyebrow => 'ഇത് എത്രത്തോളം ഉറപ്പാണ്';

  @override
  String get capLimitsTitle => 'ഈ ചെക്ക്-ഇന്നിന്റെ പരിമിതികൾ';

  @override
  String get capLimitExperimental =>
      'പരീക്ഷണാത്മകം, ഒരു ക്ലിനിക്കൽ ഉപകരണമായി സാധൂകരിച്ചിട്ടില്ല.';

  @override
  String get capLimitAffectedBy =>
      'പശ്ചാത്തല ശബ്ദം, ജലദോഷം, നിങ്ങൾ സംസാരിക്കുന്ന ഭാഷ എന്നിവ ഇതിനെ ബാധിക്കാം.';

  @override
  String get capLimitNoScore =>
      'ഒരിക്കലും സ്കോറായോ സാധ്യതയായോ കാണിക്കില്ല, ഒരു ഫലം നിർദ്ദേശിക്കാൻ ഇത് മാത്രമായി ഒരിക്കലും ഉപയോഗിക്കില്ല.';

  @override
  String get capNotADiagnosis =>
      'ഇതൊരു രോഗനിർണയമല്ല. യോഗ്യതയുള്ള ഒരു പ്രൊഫഷണലിന് മാത്രമേ രോഗനിർണയം നടത്താനോ ചികിത്സ നിർദ്ദേശിക്കാനോ കഴിയൂ.';

  @override
  String get capTalkSemantics =>
      'നിങ്ങളുടെ AI കമ്പാനിയനുമായി ഇതേക്കുറിച്ച് സംസാരിക്കുക';

  @override
  String get capAiCompanion => 'AI കമ്പാനിയൻ';

  @override
  String get capTalkTitle => 'ഇതേക്കുറിച്ച് സംസാരിക്കാം';

  @override
  String get capTalkSubtitle => 'നിങ്ങളുടെ AI കമ്പാനിയനുമായി';

  @override
  String capRetentionNote(String note) {
    return '$note നിങ്ങൾ ഇല്ലാതാക്കുന്നതുവരെ ഈ സംഗ്രഹം ഇവിടെ ഉണ്ടാകും.';
  }

  @override
  String get capKeptTitle => 'റെക്കോർഡിംഗ് 7 ദിവസം സൂക്ഷിക്കും';

  @override
  String get capKeptBodyAfter7Days =>
      'നിങ്ങൾ ഇത് സൂക്ഷിക്കാൻ തിരഞ്ഞെടുത്തു. 7 ദിവസത്തിനു ശേഷം ഇത് സ്വയം ഇല്ലാതാകും.';

  @override
  String capKeptBodyOn(String date) {
    return 'നിങ്ങൾ ഇത് സൂക്ഷിക്കാൻ തിരഞ്ഞെടുത്തു. $date-ന് ഇത് സ്വയം ഇല്ലാതാകും.';
  }

  @override
  String get capDeleteNow => 'ഇപ്പോൾ ഇല്ലാതാക്കുക';

  @override
  String get capDeleteRecordingTitle => 'റെക്കോർഡിംഗ് ഇല്ലാതാക്കണോ?';

  @override
  String get capDeleteRecordingBody =>
      'സംഗ്രഹം നിലനിൽക്കും. ഓഡിയോയും വീഡിയോയും ഉടൻ നീക്കം ചെയ്യും.';

  @override
  String get capDeleteRecordingConfirm => 'റെക്കോർഡിംഗ് ഇല്ലാതാക്കുക';

  @override
  String get capRecordingDeleted => 'റെക്കോർഡിംഗ് ഇല്ലാതാക്കി';

  @override
  String get capStopSharing => 'പങ്കിടൽ നിർത്തുക';

  @override
  String get capShareWithPro => 'ഒരു പ്രൊഫഷണലുമായി പങ്കിടുക';

  @override
  String get capSharingStopped => 'പങ്കിടൽ നിർത്തി';

  @override
  String get capSummaryShared =>
      'സംഗ്രഹം നിങ്ങളുടെ പ്രൊഫഷണലുമായി പങ്കിട്ടു. റെക്കോർഡിംഗ് ഒരിക്കലും പങ്കിടില്ല.';

  @override
  String get capDeleteCheckIn => 'ഈ ചെക്ക്-ഇൻ ഇല്ലാതാക്കുക';

  @override
  String get capDelete => 'ഇല്ലാതാക്കുക';

  @override
  String get capDeleteCheckInTitle => 'ഈ ചെക്ക്-ഇൻ ഇല്ലാതാക്കണോ?';

  @override
  String get capDeleteCheckInBody =>
      'സംഗ്രഹം നിങ്ങളുടെ അക്കൗണ്ടിൽ നിന്ന് ഉടനെയും ഞങ്ങളുടെ ബാക്കപ്പുകളിൽ നിന്ന് 30 ദിവസത്തിനുള്ളിലും നീക്കം ചെയ്യും. ഇത് പഴയപടിയാക്കാൻ കഴിയില്ല.';

  @override
  String get capDeletePermanently => 'ശാശ്വതമായി ഇല്ലാതാക്കുക';

  @override
  String get capKeepIt => 'സൂക്ഷിക്കുക';

  @override
  String get capDeletedTitle => 'ചെക്ക്-ഇൻ ഇല്ലാതാക്കി';

  @override
  String get capDeletedBody =>
      'സംഗ്രഹം നിങ്ങളുടെ അക്കൗണ്ടിൽ നിന്ന് പോയി, 30 ദിവസത്തിനുള്ളിൽ ഞങ്ങളുടെ ബാക്കപ്പുകളിൽ നിന്നും നീക്കം ചെയ്യും. മറ്റൊന്നും മാറുന്നില്ല: നിങ്ങളുടെ ദിനചര്യയും ഫലങ്ങളും പഴയതുപോലെ തന്നെ.';

  @override
  String get capContinue => 'തുടരുക';

  @override
  String get capUseQuestionnaire => 'പകരം ഒരു ചോദ്യാവലി ഉപയോഗിക്കുക';

  @override
  String get capIntroTitle => 'വോയ്‌സ്, വീഡിയോ ചെക്ക്-ഇൻ';

  @override
  String get capIntroBody =>
      'ഉത്തരങ്ങൾ ടാപ്പ് ചെയ്യുന്നതിനു പകരം ഒരു മിനിറ്റ് സംസാരിക്കൂ. കാര്യങ്ങൾ എങ്ങനെയുണ്ടെന്ന് പറയുന്നതാണ് ചിലർക്ക് എളുപ്പം.';

  @override
  String get capStepConsent => 'സമ്മതം';

  @override
  String get capVoiceNeeded =>
      'ഈ ചെക്ക്-ഇന്നിന് വോയ്‌സ് റെക്കോർഡിംഗ് ആവശ്യമാണ്. ഒരു ചോദ്യാവലിയും അത്രതന്നെ നന്നായി പ്രവർത്തിക്കും.';

  @override
  String get capAgreeContinue => 'സമ്മതിച്ച് തുടരുക';

  @override
  String get capConsentTitle =>
      'എന്ത് റെക്കോർഡ് ചെയ്യണമെന്ന് നിങ്ങൾ തീരുമാനിക്കുന്നു';

  @override
  String get capConsentBody =>
      'ആദ്യത്തെ തിരഞ്ഞെടുപ്പ് മാത്രമേ ആവശ്യമുള്ളൂ. ഇവയിൽ ഏതും പിന്നീട് ക്രമീകരണങ്ങളിൽ മാറ്റാം.';

  @override
  String get capHowItWorks => 'ഇത് എങ്ങനെ പ്രവർത്തിക്കുന്നു';

  @override
  String get capHowStep1 => 'എന്ത് റെക്കോർഡ് ചെയ്യണമെന്നതിന് സമ്മതം നൽകുക';

  @override
  String get capHowStep2 =>
      'മൈക്രോഫോണിന്റെയും ക്യാമറയുടെയും പെട്ടെന്നുള്ള പരിശോധന';

  @override
  String get capHowStep3 =>
      'രണ്ട് ചോദ്യങ്ങൾക്ക് ഉറക്കെ ഉത്തരം നൽകുക, ഓരോന്നിനും ഏകദേശം ഒരു മിനിറ്റ്';

  @override
  String get capHowStep4 =>
      'ഒരു ചെറിയ സംഗ്രഹം വായിക്കുക, എന്നിട്ട് അത് സൂക്ഷിക്കുകയോ ഇല്ലാതാക്കുകയോ ചെയ്യുക';

  @override
  String get capAssessmentsLink => 'വിലയിരുത്തലുകൾ';

  @override
  String get capWhatNext => 'അടുത്തത് എന്ത്';

  @override
  String get careNoTimesSoon => 'അടുത്തൊന്നും സമയമില്ല';

  @override
  String get careScopeCardPsychiatrist =>
      'വിലയിരുത്താനും രോഗനിർണയം നടത്താനും മരുന്ന് കുറിക്കാനും കഴിയും.';

  @override
  String get careScopeCardClinical =>
      'വിലയിരുത്തലും സൈക്കോതെറാപ്പിയും. മരുന്ന് കുറിക്കില്ല.';

  @override
  String get careScopeCardCounsellingPsych =>
      'ജീവിത സമ്മർദ്ദത്തിനും ബന്ധങ്ങൾക്കുമായി ടോക്കിംഗ് തെറാപ്പി. മരുന്ന് കുറിക്കില്ല.';

  @override
  String get careScopeCardCounsellor =>
      'പിന്തുണ നൽകുന്ന കൗൺസിലിംഗ്. രോഗനിർണയം നടത്തുകയോ മരുന്ന് കുറിക്കുകയോ ഇല്ല.';

  @override
  String get careExplainerPsychiatrist =>
      'വിലയിരുത്താനും രോഗനിർണയം നടത്താനും മരുന്ന് കുറിക്കാനും കഴിയുന്ന ഒരു ഡോക്ടർ, തെറാപ്പിയും നൽകിയേക്കാം.';

  @override
  String get careExplainerClinical =>
      'വിലയിരുത്താനും CBT പോലുള്ള ചിട്ടയായ സൈക്കോളജിക്കൽ തെറാപ്പി നൽകാനും പരിശീലനം ലഭിച്ച സൈക്കോളജിസ്റ്റ്. മരുന്ന് കുറിക്കില്ല.';

  @override
  String get careExplainerCounsellingPsych =>
      'ജീവിത സമ്മർദ്ദം, ബന്ധങ്ങൾ, ദുഃഖം, ജീവിതമാറ്റങ്ങൾ എന്നിവയ്ക്കായി ടോക്കിംഗ് തെറാപ്പി നൽകുന്ന സൈക്കോളജിസ്റ്റ്. മരുന്ന് കുറിക്കില്ല, ക്ലിനിക്കൽ വിലയിരുത്തലിനായി മറ്റൊരാളിലേക്ക് റഫർ ചെയ്യും.';

  @override
  String get careExplainerCounsellor =>
      'സംസാരിക്കാൻ ശാന്തവും പ്രായോഗികവുമായ ഒരിടം നൽകുന്നു. ക്ലിനീഷ്യൻ അല്ല: രോഗനിർണയം നടത്തുകയോ മരുന്ന് കുറിക്കുകയോ ഇല്ല, ക്ലിനിക്കൽ വിലയിരുത്തൽ ആവശ്യമെങ്കിൽ റഫർ ചെയ്യും.';

  @override
  String get careCanDoPsychiatrist =>
      'വിലയിരുത്തുക, രോഗനിർണയം നടത്തുക, മരുന്ന് കുറിക്കുക. തെറാപ്പിയും നൽകിയേക്കാം.';

  @override
  String get careCanDoClinical =>
      'വിലയിരുത്തുക, ചിട്ടയായ സൈക്കോളജിക്കൽ തെറാപ്പി നൽകുക.';

  @override
  String get careCanDoCounsellingPsych =>
      'ജീവിത സമ്മർദ്ദം, ബന്ധങ്ങൾ, ദുഃഖം എന്നിവയ്ക്കായി ടോക്കിംഗ് തെറാപ്പി.';

  @override
  String get careCanDoCounsellor =>
      'കേൾക്കുക, പിന്തുണയ്ക്കുക, കാര്യങ്ങൾ ആലോചിച്ചുനോക്കാൻ സഹായിക്കുക.';

  @override
  String get careCannotDoPsychiatrist =>
      'സാധാരണയായി ഒരു തെറാപ്പിസ്റ്റിനെക്കാൾ കുറഞ്ഞതും ചെറുതുമായ ഫോളോ-അപ്പുകളാണ് നൽകുക.';

  @override
  String get careCannotDoClinical => 'മരുന്ന് കുറിക്കില്ല.';

  @override
  String get careCannotDoCounsellingPsych =>
      'മരുന്ന് കുറിക്കില്ല. ക്ലിനിക്കൽ വിലയിരുത്തലിനായി റഫർ ചെയ്യും.';

  @override
  String get careCannotDoCounsellor =>
      'ക്ലിനീഷ്യൻ അല്ല. രോഗനിർണയം നടത്തുകയോ മരുന്ന് കുറിക്കുകയോ ഇല്ല.';

  @override
  String get careGoodWhenPsychiatrist =>
      'ഉറക്കമോ മൂഡോ ആശങ്കയോ ദൈനംദിന ജീവിതത്തെ ബാധിക്കുമ്പോൾ, അല്ലെങ്കിൽ മരുന്നിനെക്കുറിച്ച് സംസാരിക്കണമെങ്കിൽ.';

  @override
  String get careGoodWhenClinical =>
      'പല സെഷനുകളിലൂടെ നിങ്ങളുടെ രീതികൾ മനസ്സിലാക്കാനും കഴിവുകൾ പഠിക്കാനും ആഗ്രഹിക്കുമ്പോൾ.';

  @override
  String get careGoodWhenCounsellingPsych =>
      'ജീവിതത്തിൽ എന്തോ ഭാരമായി തോന്നുകയും സംസാരിക്കാൻ ചിട്ടയായ ഒരിടം വേണമെന്ന് തോന്നുകയും ചെയ്യുമ്പോൾ.';

  @override
  String get careGoodWhenCounsellor =>
      'നിങ്ങൾ കാലുറപ്പിക്കുന്നതുവരെ ആരെങ്കിലും കേൾക്കാൻ വേണമെന്ന് തോന്നുമ്പോൾ.';

  @override
  String get carePluralPsychiatrists => 'സൈക്യാട്രിസ്റ്റുകൾ';

  @override
  String get carePluralClinical => 'ക്ലിനിക്കൽ സൈക്കോളജിസ്റ്റുകൾ';

  @override
  String get carePluralCounsellingPsych => 'കൗൺസിലിംഗ് സൈക്കോളജിസ്റ്റുകൾ';

  @override
  String get carePluralCounsellors => 'കൗൺസിലർമാർ';

  @override
  String get careQualificationMdPsychiatry => 'MD (സൈക്യാട്രി)';

  @override
  String get careVerifiedRecently => 'അടുത്തിടെ';

  @override
  String careTimeRange(String start, String end) {
    return '$start മുതൽ $end വരെ';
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
  String get careToday => 'ഇന്ന്';

  @override
  String get careTomorrow => 'നാളെ';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ദിവസത്തിനുള്ളിൽ',
      one: '1 ദിവസത്തിനുള്ളിൽ',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => '24 മണിക്കൂർ';

  @override
  String get careRefundPeriod => '5 മുതൽ 7 വരെ പ്രവൃത്തി ദിവസങ്ങൾ';

  @override
  String get careWhenToday => 'ഇന്ന്';

  @override
  String get careWhenThisWeek => 'ഈ ആഴ്ച';

  @override
  String get careWhenEvenings => 'വൈകുന്നേരങ്ങൾ';

  @override
  String get careWhenWeekends => 'വാരാന്ത്യങ്ങൾ';

  @override
  String get careFeeAny => 'ഏത് ഫീസും';

  @override
  String careFeeUpTo(String amount) {
    return '$amount വരെ';
  }

  @override
  String get careGenderWoman => 'ഒരു സ്ത്രീ';

  @override
  String get careGenderMan => 'ഒരു പുരുഷൻ';

  @override
  String get careShareResultsLabel => 'എന്റെ ഏറ്റവും പുതിയ സ്ക്രീനിംഗ് ഫലങ്ങൾ';

  @override
  String get careShareResultsDescription =>
      'പൂർത്തിയാക്കിയ പരിശോധനകളിലെ സ്കോറുകളും ബാൻഡുകളും. സ്ക്രീനിംഗ് ഫലങ്ങളാണ്, രോഗനിർണയമല്ല.';

  @override
  String get careShareTrendsLabel => 'എന്റെ നാലാഴ്ചത്തെ പ്രവണതകൾ';

  @override
  String get careShareTrendsDescription =>
      'കഴിഞ്ഞ 28 ദിവസത്തെ മൂഡ്, ഉറക്കം, പരിശീലനം.';

  @override
  String get careShareAiSummaryLabel => 'AI കമ്പാനിയനിൽ നിന്നുള്ള ഒരു സംഗ്രഹം';

  @override
  String get careShareAiSummaryDescription =>
      'നിങ്ങൾക്ക് ആദ്യം വായിക്കാവുന്ന ഒരു ചെറിയ സംഗ്രഹം. സംഭാഷണം ഒരിക്കലും പങ്കിടില്ല.';

  @override
  String get careShareNothing => 'ഒന്നും പങ്കിട്ടിട്ടില്ല';

  @override
  String get careShareResultsShort => 'ഏറ്റവും പുതിയ സ്ക്രീനിംഗ് ഫലങ്ങൾ';

  @override
  String get careShareTrendsShort => 'നാലാഴ്ചത്തെ പ്രവണതകൾ';

  @override
  String get careShareAiSummaryShort => 'AI കമ്പാനിയൻ സംഗ്രഹം';

  @override
  String get careListSeparator => ', ';

  @override
  String get careTabUpcoming => 'വരാനിരിക്കുന്നവ';

  @override
  String get careTabPast => 'കഴിഞ്ഞവ';

  @override
  String get careTabCancelled => 'റദ്ദാക്കിയവ';

  @override
  String get careRatingHelpful => 'സഹായകരം';

  @override
  String get careRatingMixed => 'സമ്മിശ്രം';

  @override
  String get careRatingNotHelpful => 'സഹായകരമല്ല';

  @override
  String careReviewWeekOf(String date) {
    return 'അവലോകനം · $date-ന്റെ ആഴ്ച';
  }

  @override
  String get careYourProfessional => 'നിങ്ങളുടെ പ്രൊഫഷണൽ';

  @override
  String get careProNotFoundTitle => 'ഈ പ്രൊഫഷണലിനെ കണ്ടെത്താൻ കഴിഞ്ഞില്ല';

  @override
  String get careProNotFoundBody =>
      'അവർ ഇപ്പോൾ പുതിയ ബുക്കിംഗുകൾ എടുക്കുന്നുണ്ടാകില്ല. തിരയലിൽ കാണുന്ന എല്ലാവരും പരിശോധിച്ചുറപ്പിച്ചവരും ലഭ്യരുമാണ്.';

  @override
  String get careFindAProfessional => 'ഒരു പ്രൊഫഷണലിനെ കണ്ടെത്തുക';

  @override
  String get careAppointmentsTitle => 'അപ്പോയിന്റ്മെന്റുകൾ';

  @override
  String get careRemindersPrivacyNote =>
      'ഓർമ്മപ്പെടുത്തലുകൾ ഒരിക്കലും ലോക്ക് സ്ക്രീനിൽ പ്രൊഫഷണലിന്റെ പേര് കാണിക്കില്ല.';

  @override
  String get careAppointmentTitle => 'അപ്പോയിന്റ്മെന്റ്';

  @override
  String get careAppointmentNotFoundTitle =>
      'ഈ അപ്പോയിന്റ്മെന്റ് കണ്ടെത്താൻ കഴിഞ്ഞില്ല';

  @override
  String get careAppointmentNotFoundBody =>
      'ഇത് മാറ്റുകയോ നീക്കം ചെയ്യുകയോ ചെയ്തിരിക്കാം.';

  @override
  String get careAllAppointments => 'എല്ലാ അപ്പോയിന്റ്മെന്റുകളും';

  @override
  String get careBookingTitle => 'ബുക്കിംഗ്';

  @override
  String get careBookingClosePending => 'അടയ്ക്കുക, ബുക്കിംഗ് പെൻഡിംഗിൽ തുടരും';

  @override
  String get careBookingBackToReview => 'അവലോകനത്തിലേക്ക് മടങ്ങുക';

  @override
  String get careViewAppointment => 'അപ്പോയിന്റ്മെന്റ് കാണുക';

  @override
  String get careBackToHome => 'ഹോമിലേക്ക് മടങ്ങുക';

  @override
  String get careYourAppointments => 'നിങ്ങളുടെ അപ്പോയിന്റ്മെന്റുകൾ';

  @override
  String get careFilters => 'ഫിൽട്ടറുകൾ';

  @override
  String careFiltersOn(int count) {
    return 'ഫിൽട്ടറുകൾ, $count എണ്ണം ഓൺ';
  }

  @override
  String get careNoMatches => 'പൊരുത്തങ്ങളില്ല';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'പരിശോധിച്ചുറപ്പിച്ച $count പ്രൊഫഷണലുകൾ',
      one: 'പരിശോധിച്ചുറപ്പിച്ച 1 പ്രൊഫഷണൽ',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote =>
      'ബുക്ക് ചെയ്യാൻ കഴിയുന്നതിന് മുമ്പ് ഓരോ പ്രൊഫഷണലിന്റെയും രജിസ്ട്രേഷൻ Mettafy പരിശോധിക്കുന്നു.';

  @override
  String get careRemoveFromSaved => 'സേവ് ചെയ്തതിൽ നിന്ന് നീക്കുക';

  @override
  String get careSaveProfile => 'പ്രൊഫൈൽ സേവ് ചെയ്യുക';

  @override
  String get careSavedToList => 'നിങ്ങളുടെ ലിസ്റ്റിൽ സേവ് ചെയ്തു';

  @override
  String get careRemovedFromSaved => 'സേവ് ചെയ്തതിൽ നിന്ന് നീക്കി';

  @override
  String get careSeeAllAvailability => 'എല്ലാ ലഭ്യതയും കാണുക';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return 'നിങ്ങളുടെ കെയർ പ്ലാൻ, $name എഴുതിയത്. $date-ന് അപ്ഡേറ്റ് ചെയ്തു';
  }

  @override
  String get careYourCarePlan => 'നിങ്ങളുടെ കെയർ പ്ലാൻ';

  @override
  String careWrittenByUpdated(String name, String date) {
    return '$name എഴുതിയത് · $date-ന് അപ്ഡേറ്റ് ചെയ്തു';
  }

  @override
  String get careOfflineTitle => 'നിങ്ങൾ ഓഫ്‌ലൈനാണ്';

  @override
  String get careLoadFailedTitle => 'ഇത് ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String get careCheckConnection =>
      'നിങ്ങളുടെ കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get careAppointmentMissingTitle =>
      'ആ അപ്പോയിന്റ്മെന്റ് കണ്ടെത്താൻ കഴിഞ്ഞില്ല';

  @override
  String get careAppointmentMissingBody =>
      'ഇത് റദ്ദാക്കുകയോ മാറ്റുകയോ ചെയ്തിരിക്കാം.';

  @override
  String get careSearchHint => 'പേര്, ഭാഷ അല്ലെങ്കിൽ പ്രശ്നം';

  @override
  String get careSearchLabel => 'പേര്, ഭാഷ അല്ലെങ്കിൽ പ്രശ്നം വഴി തിരയുക';

  @override
  String get careTypeOfProfessional => 'പ്രൊഫഷണലിന്റെ തരം';

  @override
  String get careKindAll => 'എല്ലാം';

  @override
  String get careClearFilters => 'ഫിൽട്ടറുകൾ മായ്ക്കുക';

  @override
  String get careClear => 'മായ്ക്കുക';

  @override
  String get careCredentialsVerified => 'യോഗ്യതകൾ പരിശോധിച്ചുറപ്പിച്ചു';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name, $kind. $scope അടുത്തത്: $next. $languages. $fee';
  }

  @override
  String careKindQualification(String kind, String qualification) {
    return '$kind · $qualification';
  }

  @override
  String careNextSlot(String time) {
    return 'അടുത്തത്: $time';
  }

  @override
  String get careKindGuideCardSemantics =>
      'ആരെ കാണണമെന്ന് ഉറപ്പില്ലേ? ഓരോ തരം പ്രൊഫഷണലിനും ചെയ്യാനാവുന്നതും ആവാത്തതും';

  @override
  String get careNotSureWhoToSee => 'ആരെ കാണണമെന്ന് ഉറപ്പില്ലേ?';

  @override
  String get careKindGuideCardBody =>
      'ഓരോ തരം പ്രൊഫഷണലിനും ചെയ്യാനാവുന്നതും ആവാത്തതും';

  @override
  String get careKindGuideTitle => 'എനിക്ക് അനുയോജ്യമായ പ്രൊഫഷണൽ ആര്?';

  @override
  String get careKindGuideIntro =>
      'ഇവരിൽ ആരെ കണ്ടാലും നല്ല ആദ്യപടിയാണ്. ഉറപ്പില്ലെങ്കിൽ, ഒരു കൗൺസിലറിനോ സൈക്കോളജിസ്റ്റിനോ തീരുമാനിക്കാൻ സഹായിക്കാനും റഫർ ചെയ്യാനും കഴിയും.';

  @override
  String get careClinician => 'ക്ലിനീഷ്യൻ';

  @override
  String get careNotAClinician => 'ക്ലിനീഷ്യൻ അല്ല';

  @override
  String careSeeKind(String kinds) {
    return '$kinds കാണുക';
  }

  @override
  String get careNeedHelpNowLead => 'ഇപ്പോൾ തന്നെ സഹായം വേണോ? ';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return 'ഇപ്പോൾ സഹായം ഉപയോഗിക്കുക, അല്ലെങ്കിൽ $crisisLine-ൽ വിളിക്കുക. ഇത് സൗജന്യമാണ്, എപ്പോഴും ലഭ്യമാണ്.';
  }

  @override
  String get careFilterProfessional => 'പ്രൊഫഷണൽ';

  @override
  String get careFilterConsultationType => 'കൺസൾട്ടേഷൻ തരം';

  @override
  String get careFilterLanguage => 'ഭാഷ';

  @override
  String get careFilterWhen => 'എപ്പോൾ';

  @override
  String get careFilterFee => 'ഓരോ സെഷനും ഫീസ്';

  @override
  String get careFilterPreferToSee => 'ഞാൻ കാണാൻ ആഗ്രഹിക്കുന്നത്';

  @override
  String get careNoPreference => 'മുൻഗണനയില്ല';

  @override
  String get careClearAll => 'എല്ലാം മായ്ക്കുക';

  @override
  String get careNoMatchesYet => 'ഇതുവരെ പൊരുത്തങ്ങളില്ല';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പ്രൊഫഷണലുകളെ കാണിക്കുക',
      one: '1 പ്രൊഫഷണലിനെ കാണിക്കുക',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return '“$query” എന്നതിന് പൊരുത്തങ്ങളില്ല. ഒരു പേരോ ഭാഷയോ ഉറക്കം പോലുള്ള ഒരു പ്രശ്നമോ നൽകി നോക്കൂ.';
  }

  @override
  String careNoResultsFilters(String filters) {
    return '$filters ഒരുമിച്ച് ഈ ആഴ്ച ആരെയും കണ്ടെത്തിയില്ല. ഒരു ഫിൽട്ടർ വിശാലമാക്കുന്നത് സാധാരണ സഹായിക്കും.';
  }

  @override
  String get careNoResultsTitle =>
      'ഈ ഫിൽട്ടറുകൾ എല്ലാം ആർക്കും പൊരുത്തപ്പെടുന്നില്ല';

  @override
  String get careClearSearch => 'തിരയൽ മായ്ക്കുക';

  @override
  String careRemoveFilter(String filter) {
    return '“$filter” നീക്കുക';
  }

  @override
  String get careClearAllFilters => 'എല്ലാ ഫിൽട്ടറുകളും മായ്ക്കുക';

  @override
  String careListAnd(String items, String last) {
    return '$items, $last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count റിവ്യൂകളിൽ നിന്ന്',
      one: '1 റിവ്യൂവിൽ നിന്ന്',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years വർഷത്തെ',
      one: '1 വർഷത്തെ',
    );
    return '$_temp0 $rating · $_temp1 പ്രാക്ടീസ്';
  }

  @override
  String careWhatKindDoes(String kind) {
    return 'ഒരു $kind ചെയ്യുന്നത്';
  }

  @override
  String get careCompareKinds => 'പ്രൊഫഷണലുകളുടെ തരങ്ങൾ താരതമ്യം ചെയ്യുക';

  @override
  String get careCredentials => 'യോഗ്യതകൾ';

  @override
  String get careQualification => 'യോഗ്യത';

  @override
  String get careRegistration => 'രജിസ്ട്രേഷൻ';

  @override
  String get careVerifiedByMettafy => 'Mettafy പരിശോധിച്ചുറപ്പിച്ചത്';

  @override
  String get careExperience => 'അനുഭവപരിചയം';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count വർഷം',
      one: '1 വർഷം',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => 'ഭാഷകൾ';

  @override
  String get careBasedIn => 'സ്ഥലം';

  @override
  String careBasedInValue(String city) {
    return '$city · ഇന്ത്യയിലുടനീളമുള്ളവരെ ഓൺലൈനായി കാണുന്നു';
  }

  @override
  String get careConsultations => 'കൺസൾട്ടേഷനുകൾ';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · $minutes മിനിറ്റ്';
  }

  @override
  String careFreeCancelBefore(String window) {
    return 'തുടങ്ങുന്നതിന് $window മുമ്പ് വരെ സൗജന്യമായി റദ്ദാക്കുകയോ സമയം മാറ്റുകയോ ചെയ്യാം.';
  }

  @override
  String get careAbout => 'കുറിച്ച്';

  @override
  String get careNextAvailable => 'അടുത്ത ലഭ്യമായ സമയം';

  @override
  String get careNoOpenTimesThreeWeeks =>
      'അടുത്ത മൂന്ന് ആഴ്ചയിൽ ഒഴിവുള്ള സമയങ്ങളില്ല.';

  @override
  String get careWhatPeopleSay => 'ആളുകൾ പറയുന്നത്';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count റിവ്യൂകളിൽ നിന്ന്',
      one: '1 റിവ്യൂവിൽ നിന്ന്',
    );
    return '$_temp0 5-ൽ $rating റേറ്റിംഗ്';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote =>
      'സെഷൻ പൂർത്തിയാക്കിയവരിൽ നിന്നാണ് റിവ്യൂകൾ. പേരുകൾ ഒരിക്കലും കാണിക്കില്ല.';

  @override
  String careQuoted(String text) {
    return '“$text”';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return 'ബുക്കിംഗ് · $total-ൽ $step-ാം ഘട്ടം';
  }

  @override
  String careStepOf(int step, int total) {
    return '$total-ൽ $step-ാം ഘട്ടം';
  }

  @override
  String get careMorning => 'രാവിലെ';

  @override
  String get careAfternoon => 'ഉച്ചതിരിഞ്ഞ്';

  @override
  String get careEvening => 'വൈകുന്നേരം';

  @override
  String get carePreviousWeek => 'കഴിഞ്ഞ ആഴ്ച';

  @override
  String get careNextWeek => 'അടുത്ത ആഴ്ച';

  @override
  String get careDotMeansOpen =>
      'ഒരു കുത്ത് ഉണ്ടെങ്കിൽ ആ ദിവസം ഒഴിവുള്ള സമയങ്ങളുണ്ട്.';

  @override
  String careSlotJustBooked(String time) {
    return '$time ഇപ്പോൾ മറ്റൊരാൾ ബുക്ക് ചെയ്തു';
  }

  @override
  String get careSlotJustBookedBody =>
      'നിങ്ങളിൽ നിന്ന് പണം ഈടാക്കിയിട്ടില്ല. താഴെ നിന്ന് മറ്റൊരു സമയം തിരഞ്ഞെടുക്കുക.';

  @override
  String get careDismiss => 'ഒഴിവാക്കുക';

  @override
  String get careThatDidntWork => 'അത് നടന്നില്ല';

  @override
  String careNoTimesLeftOn(String weekday) {
    return '$weekday ഒഴിവുള്ള സമയങ്ങളില്ല';
  }

  @override
  String get carePickDayWithDot =>
      'കുത്തുള്ള ഒരു ദിവസം തിരഞ്ഞെടുക്കുക, അല്ലെങ്കിൽ അടുത്ത ആഴ്ച നോക്കുക.';

  @override
  String get careTimesInIst =>
      'സമയങ്ങൾ നിങ്ങളുടെ സമയ മേഖലയായ ഇന്ത്യൻ സ്റ്റാൻഡേർഡ് ടൈമിലാണ്.';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time, ബുക്ക് ചെയ്തു';
  }

  @override
  String get careShareBeforeSession => 'സെഷന് മുമ്പ് പങ്കിടുക';

  @override
  String careShareConsentNote(String name) {
    return '$name-ന് എന്ത് കാണാമെന്ന് നിങ്ങളാണ് തീരുമാനിക്കുന്നത്, എപ്പോൾ വേണമെങ്കിലും പങ്കിടൽ നിർത്താം. Mettafy-യിൽ നിന്ന് മറ്റൊന്നും പങ്കിടില്ല.';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => 'കൺസൾട്ടേഷൻ ഫീസ്';

  @override
  String get careProSaving => 'Pro ലാഭം';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => 'നികുതികളും ചാർജുകളും';

  @override
  String get careIncluded => 'ഉൾപ്പെടുത്തിയിട്ടുണ്ട്';

  @override
  String get careYouPay => 'നിങ്ങൾ അടയ്ക്കേണ്ടത്';

  @override
  String get careProSavingNote =>
      'ലാഭത്തുക Mettafy വഹിക്കുന്നു: നിങ്ങളുടെ പ്രൊഫഷണലിന് മുഴുവൻ ഫീസും ലഭിക്കും.';

  @override
  String get carePaymentPending => 'പേയ്മെന്റ് പെൻഡിംഗ്';

  @override
  String get careStatusCancelled => 'റദ്ദാക്കി';

  @override
  String get careStatusCompleted => 'പൂർത്തിയായി';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · $minutes മിനിറ്റ് · $name';
  }

  @override
  String get careCheckPayment => 'പേയ്മെന്റ് പരിശോധിക്കുക';

  @override
  String get careJoinNow => 'ഇപ്പോൾ ജോയിൻ ചെയ്യുക';

  @override
  String careJoinOpensBefore(int minutes) {
    return '$minutes മിനിറ്റ് മുമ്പ് ജോയിൻ ചെയ്യാം';
  }

  @override
  String get careDetails => 'വിശദാംശങ്ങൾ';

  @override
  String get careBookAgain => 'വീണ്ടും ബുക്ക് ചെയ്യുക';

  @override
  String get careGiveFeedback => 'ഫീഡ്ബാക്ക് നൽകുക';

  @override
  String get careBookAnotherTime => 'മറ്റൊരു സമയം ബുക്ക് ചെയ്യുക';

  @override
  String get careEmptyUpcomingTitle => 'ഇതുവരെ ഒന്നും ബുക്ക് ചെയ്തിട്ടില്ല';

  @override
  String get careEmptyUpcomingBody =>
      'നിങ്ങൾ ഒരു കൺസൾട്ടേഷൻ ബുക്ക് ചെയ്യുമ്പോൾ അത് ഇവിടെ കാണാം, തുടങ്ങുന്നതിന് മുമ്പ് ഒരു ഓർമ്മപ്പെടുത്തലും ലഭിക്കും.';

  @override
  String get careEmptyPastTitle => 'കഴിഞ്ഞ കൺസൾട്ടേഷനുകളില്ല';

  @override
  String get careEmptyPastBody => 'നിങ്ങൾ പങ്കെടുത്ത സെഷനുകൾ ഇവിടെ കാണാം.';

  @override
  String get careEmptyCancelledTitle => 'ഒന്നും റദ്ദാക്കിയിട്ടില്ല';

  @override
  String get careEmptyCancelledBody =>
      'റദ്ദാക്കിയ അപ്പോയിന്റ്മെന്റുകളും അവയുടെ റീഫണ്ടുകളും ഇവിടെ കാണാം.';

  @override
  String get careChooseTimeToContinue => 'തുടരാൻ ഒരു സമയം തിരഞ്ഞെടുക്കുക';

  @override
  String get careConfirmNewTime => 'പുതിയ സമയം ഉറപ്പിക്കുക';

  @override
  String carePayAndConfirm(String amount) {
    return '$amount അടച്ച് ഉറപ്പിക്കുക';
  }

  @override
  String get careContinue => 'തുടരുക';

  @override
  String get carePayOnWeb => 'ഇപ്പോൾ വെബിൽ പണമടയ്ക്കുക.';

  @override
  String get carePaymentsUnavailable =>
      'പേയ്മെന്റുകൾ ഇപ്പോൾ ലഭ്യമല്ല. പണമൊന്നും ഈടാക്കിയിട്ടില്ല.';

  @override
  String careMoveAppointmentWith(String name) {
    return '$name-മായുള്ള അപ്പോയിന്റ്മെന്റ് മാറ്റുക';
  }

  @override
  String careChooseTimeWith(String name) {
    return '$name-മായി ഒരു സമയം തിരഞ്ഞെടുക്കുക';
  }

  @override
  String careCurrently(String when) {
    return 'ഇപ്പോൾ $when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return 'തുടങ്ങുന്നതിന് $window മുമ്പ് വരെ സൗജന്യമായി മാറ്റാം.';
  }

  @override
  String careWhatShouldSee(String name) {
    return '$name എന്ത് കാണണമെന്നാണ് നിങ്ങൾ ആഗ്രഹിക്കുന്നത്?';
  }

  @override
  String careShareStepIntro(String name) {
    return 'നിങ്ങൾ ഇവിടെ ഓൺ ചെയ്യുന്നത് മാത്രമേ $name കാണൂ, അതും ഈ കൺസൾട്ടേഷന് മാത്രം. പങ്കിടൽ ഐച്ഛികമാണ്; രണ്ടായാലും സെഷൻ നടക്കും.';
  }

  @override
  String get careNeverShared => 'ഒരിക്കലും പങ്കിടില്ല';

  @override
  String get careNeverSharedAi => 'AI കമ്പാനിയനുമായുള്ള നിങ്ങളുടെ സംഭാഷണങ്ങൾ';

  @override
  String get careNeverSharedJournal =>
      'ജേണൽ എൻട്രികളും വോയ്സ് റെക്കോർഡിംഗുകളും';

  @override
  String get careNeverSharedOther =>
      'മറ്റ് അപ്പോയിന്റ്മെന്റുകളിൽ നിന്നുള്ള ഒന്നും';

  @override
  String get careNoteLabel => 'എന്തിനെക്കുറിച്ചെങ്കിലും സംസാരിക്കണോ? (ഐച്ഛികം)';

  @override
  String get careNoteHint =>
      'ഉദാഹരണത്തിന്: ഒരു ഡെഡ്‌ലൈൻ കഴിഞ്ഞതുമുതൽ ഉറക്കം കൂടുതൽ ബുദ്ധിമുട്ടാണ്';

  @override
  String get careNoteHelper =>
      'നിങ്ങൾക്ക് മാത്രം. ഓർമ്മിക്കാനായി നിങ്ങളുടെ അപ്പോയിന്റ്മെന്റിൽ കാണിക്കും.';

  @override
  String get careCheckNewTime => 'പുതിയ സമയം പരിശോധിക്കുക';

  @override
  String get careReviewAndPay => 'പരിശോധിച്ച് പണമടയ്ക്കുക';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · $minutes മിനിറ്റ്';
  }

  @override
  String careMovingFrom(String when) {
    return '$when-ൽ നിന്ന് മാറ്റുന്നു';
  }

  @override
  String careSharingWith(String name) {
    return '$name-മായി പങ്കിടുന്നു';
  }

  @override
  String get careChange => 'മാറ്റുക';

  @override
  String careProEndsBeforeSession(String date) {
    return 'നിങ്ങളുടെ Pro പ്ലാൻ ഈ സെഷന് മുമ്പ്, $date-ന് അവസാനിക്കും. ഇപ്പോൾ പണമടയ്ക്കുന്നതിനാൽ ഡിസ്കൗണ്ട് ബാധകമാണ്.';
  }

  @override
  String get carePayWith => 'പണമടയ്ക്കാൻ';

  @override
  String get careRazorpayCheckout => 'Razorpay സുരക്ഷിത ചെക്ക്ഔട്ട്';

  @override
  String get carePayDemoNote =>
      'പേയ്മെന്റുകൾ ഡെമോ മോഡിലാണ്. പേയ്മെന്റ് എങ്ങനെ അവസാനിക്കണമെന്ന് നിങ്ങൾ തിരഞ്ഞെടുക്കുക; പണമൊന്നും ഈടാക്കില്ല.';

  @override
  String get carePayWebOnlyNote =>
      'ഇപ്പോൾ വെബിൽ പണമടയ്ക്കുക. Mettafy-യുടെ ബ്രൗസർ പതിപ്പിലാണ് Razorpay ചെക്ക്ഔട്ട് തുറക്കുക.';

  @override
  String get carePayRazorpayNote =>
      'കാർഡ്, UPI, നെറ്റ് ബാങ്കിംഗ് അല്ലെങ്കിൽ വാലറ്റ്. പേയ്മെന്റ് വിവരങ്ങൾ Razorpay-യിലാണ് നൽകുന്നത്, ഒരിക്കലും Mettafy-യിൽ അല്ല.';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return 'നിങ്ങൾ പണമടയ്ക്കുമ്പോൾ $minutes മിനിറ്റ് നിങ്ങളുടെ സ്ലോട്ട് മാറ്റിവെക്കും.';
  }

  @override
  String get careAddedToCalendar =>
      'നിങ്ങളുടെ കലണ്ടറിൽ ചേർത്തു. ഇവന്റിന്റെ പേര് “അപ്പോയിന്റ്മെന്റ്” എന്ന് മാത്രമാണ്.';

  @override
  String get careTryAnotherMethod => 'മറ്റൊരു രീതി പരീക്ഷിക്കുക';

  @override
  String get careTryAgain => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get carePaymentFailedTitle => 'പേയ്മെന്റ് നടന്നില്ല';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return 'നിങ്ങളിൽ നിന്ന് പണം ഈടാക്കിയിട്ടില്ല. $name-മായുള്ള നിങ്ങളുടെ സ്ലോട്ട് $minutes മിനിറ്റ് കൂടി മാറ്റിവെച്ചിരിക്കുന്നു.';
  }

  @override
  String get carePaymentConfirmingTitle => 'പേയ്മെന്റ് ഉറപ്പാക്കുന്നു';

  @override
  String get carePaymentConfirmingBody =>
      'ഇതിന് ഒരു മിനിറ്റ് വരെ എടുത്തേക്കാം. ദയവായി ഈ സ്ക്രീൻ തുറന്നുവെക്കുക; നിങ്ങളുടെ സ്ലോട്ട് മാറ്റിവെച്ചിരിക്കുന്നു.';

  @override
  String get careCheckStatus => 'നില പരിശോധിക്കുക';

  @override
  String get careNeedHelpWithPayment => 'പേയ്മെന്റിൽ സഹായം വേണോ?';

  @override
  String get careHelpWithPayment => 'പേയ്മെന്റ് സഹായം';

  @override
  String get careHelpWithPaymentBody =>
      'നിങ്ങളുടെ അക്കൗണ്ടിൽ നിന്ന് പണം പോയിട്ടും ഒരു മണിക്കൂറിനുള്ളിൽ ബുക്കിംഗ് ഉറപ്പായില്ലെങ്കിൽ, അത് സ്വയമേവ റീഫണ്ട് ചെയ്യും. പണമടച്ച സമയം സഹിതം ക്രമീകരണങ്ങളിൽ നിന്ന് സപ്പോർട്ടിന് എഴുതാനും കഴിയും.';

  @override
  String careMovedTo(String weekday, String time) {
    return '$weekday, $time-ലേക്ക് മാറ്റി';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when. $name-നെ അറിയിച്ചിട്ടുണ്ട്. നിങ്ങൾ പങ്കിടാൻ തിരഞ്ഞെടുത്തതെല്ലാം അതേപടി തുടരും.';
  }

  @override
  String get careAddToCalendar => 'കലണ്ടറിൽ ചേർക്കുക';

  @override
  String get careYouAreBooked => 'ബുക്കിംഗ് പൂർത്തിയായി';

  @override
  String get careBookedBody =>
      'വിശദാംശങ്ങൾ നിങ്ങളുടെ ഇമെയിലിലേക്ക് അയച്ചിട്ടുണ്ട്. അപ്പോയിന്റ്മെന്റിനെക്കുറിച്ച് ഒന്നും നിങ്ങളുടെ ലോക്ക് സ്ക്രീനിൽ കാണിക്കില്ല.';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · $minutes മിനിറ്റ്';
  }

  @override
  String careSharingSummary(String items) {
    return 'പങ്കിടുന്നത്: $items';
  }

  @override
  String get careStatusConfirmed => 'ഉറപ്പായി';

  @override
  String get carePaymentHeldBody =>
      'നിങ്ങളുടെ സ്ലോട്ട് മാറ്റിവെച്ചിരിക്കുന്നു. ഇതിന് ഒരു മിനിറ്റ് വരെ എടുത്തേക്കാം; ഉറപ്പായാൽ ഞങ്ങൾ അറിയിക്കും.';

  @override
  String get carePaymentReceived =>
      'പേയ്മെന്റ് ലഭിച്ചു. ബുക്കിംഗ് പൂർത്തിയായി.';

  @override
  String get carePaymentStillConfirming =>
      'ഇപ്പോഴും ഉറപ്പാക്കുന്നു. ഞങ്ങൾ അറിയിക്കും.';

  @override
  String careRangeMode(String range, String mode) {
    return '$range · $mode';
  }

  @override
  String careKindLanguages(String kind, String languages) {
    return '$kind · $languages';
  }

  @override
  String get careJoinAfterPayment => 'പേയ്മെന്റ് ഉറപ്പായ ശേഷം ജോയിൻ ചെയ്യാം';

  @override
  String get careJoinConsultation => 'കൺസൾട്ടേഷനിൽ ജോയിൻ ചെയ്യുക';

  @override
  String careJoinOpensAt(String time) {
    return '$time-ന് ജോയിൻ ചെയ്യാം';
  }

  @override
  String get careTestCameraMic => 'ക്യാമറയും മൈക്രോഫോണും പരിശോധിക്കുക';

  @override
  String get careBeforeYouJoin => 'ജോയിൻ ചെയ്യുന്നതിന് മുമ്പ്';

  @override
  String get careNoteWhatToTalkAbout =>
      'എന്തിനെക്കുറിച്ച് സംസാരിക്കണമെന്ന് കുറിച്ചുവെക്കുക';

  @override
  String careYourNoteValue(String note) {
    return 'നിങ്ങളുടെ കുറിപ്പ്: $note';
  }

  @override
  String get careHowToPrepare => 'എങ്ങനെ തയ്യാറെടുക്കാം';

  @override
  String get careReschedule => 'സമയം മാറ്റുക';

  @override
  String get careCancel => 'റദ്ദാക്കുക';

  @override
  String get careCancelAppointment => 'അപ്പോയിന്റ്മെന്റ് റദ്ദാക്കുക';

  @override
  String careFreeCancelUntil(String when) {
    return '$when വരെ സൗജന്യമായി റദ്ദാക്കുകയോ സമയം മാറ്റുകയോ ചെയ്യാം. അതിനുശേഷം ഫീസ് തിരികെ നൽകില്ല.';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return 'തുടങ്ങാൻ $window-ൽ താഴെ മാത്രമേയുള്ളൂ, അതിനാൽ റദ്ദാക്കിയാൽ ഫീസ് തിരികെ ലഭിക്കില്ല. എങ്കിലും ഒരു തവണ സമയം മാറ്റാം.';
  }

  @override
  String get careLockScreenNote =>
      'ഈ അപ്പോയിന്റ്മെന്റിനെക്കുറിച്ച് ഒന്നും നിങ്ങളുടെ ലോക്ക് സ്ക്രീനിൽ കാണിക്കില്ല. ഓർമ്മപ്പെടുത്തലുകളിൽ “നിങ്ങൾക്ക് ഒരു അപ്പോയിന്റ്മെന്റ് ഉണ്ട്” എന്ന് മാത്രമേ കാണൂ.';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · $minutes മിനിറ്റ്';
  }

  @override
  String get careHowWasIt => 'എങ്ങനെയുണ്ടായിരുന്നു?';

  @override
  String get careThanksForFeedback => 'നിങ്ങളുടെ ഫീഡ്ബാക്കിന് നന്ദി';

  @override
  String get careBookFollowUp => 'ഒരു ഫോളോ-അപ്പ് ബുക്ക് ചെയ്യുക';

  @override
  String get careWhatYouShared => 'നിങ്ങൾ പങ്കിട്ടത്';

  @override
  String get careNothingIsShared => 'ഒന്നും പങ്കിടുന്നില്ല';

  @override
  String careStillShared(String items) {
    return 'ഇപ്പോഴും പങ്കിടുന്നത്: $items';
  }

  @override
  String get careStop => 'നിർത്തുക';

  @override
  String careNoLongerSees(String name) {
    return 'നിങ്ങൾ പങ്കിട്ടത് $name-ന് ഇനി കാണാനാകില്ല.';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return '$name-ൽ നിന്നുള്ള നിങ്ങളുടെ കെയർ പ്ലാൻ';
  }

  @override
  String get careCancelledTitle => 'നിങ്ങളുടെ അപ്പോയിന്റ്മെന്റ് റദ്ദാക്കി';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$name-മായി $when. നിങ്ങളുടെ $amount റീഫണ്ട് $period-നുള്ളിൽ യഥാർത്ഥ പേയ്മെന്റ് രീതിയിലേക്ക് എത്തും.';
  }

  @override
  String get careTipQuietPlace =>
      'ശാന്തവും സ്വകാര്യവുമായ ഒരിടം കണ്ടെത്തുക, കഴിയുമെങ്കിൽ ഹെഡ്ഫോൺ ഉപയോഗിക്കുക.';

  @override
  String get careTipWifi =>
      'കഴിയുമെങ്കിൽ Wi-Fi-യിൽ ജോയിൻ ചെയ്യുക. ദുർബലമായ കണക്ഷനിൽ ഓഡിയോ മാത്രം മതിയാകും.';

  @override
  String get careTipJotDown =>
      'ഏറ്റവും സംസാരിക്കണമെന്നുള്ള രണ്ടോ മൂന്നോ കാര്യങ്ങൾ കുറിച്ചുവെക്കുക.';

  @override
  String get careTipMedicines =>
      'ആവശ്യമെങ്കിൽ, നിങ്ങൾ കഴിക്കുന്ന മരുന്നുകളുടെ ഒരു ലിസ്റ്റ് കയ്യിൽ വെക്കുക.';

  @override
  String careNothingPreparedOk(String name) {
    return 'ഒന്നും തയ്യാറാക്കാതെ വന്നാലും കുഴപ്പമില്ല. $name സംഭാഷണം നയിക്കും.';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text. $action';
  }

  @override
  String careWhatCanSee(String name) {
    return '$name-ന് കാണാവുന്നത്';
  }

  @override
  String careManageSharingBody(String name) {
    return 'നിങ്ങൾ ഒരു ഇനം ഓഫ് ചെയ്താലുടൻ $name-ന് ആക്സസ് നഷ്ടപ്പെടും. അവർ എഴുതുന്ന ക്ലിനിക്കൽ കുറിപ്പുകൾ അവരുടേതാണ്; നിങ്ങൾ പങ്കിടുന്നത് നിങ്ങളുടേതായി തുടരും.';
  }

  @override
  String get careDone => 'പൂർത്തിയായി';

  @override
  String get careStopSharingEverything => 'എല്ലാം പങ്കിടുന്നത് നിർത്തുക';

  @override
  String get careStarterSleep => 'ഈയിടെ ഉറക്കം കൂടുതൽ ബുദ്ധിമുട്ടാണ്';

  @override
  String get careStarterWorry => 'ജോലി കഴിഞ്ഞുള്ള ആശങ്ക';

  @override
  String get careStarterMedication => 'മരുന്നിനെക്കുറിച്ചുള്ള ചോദ്യങ്ങൾ';

  @override
  String get careStarterScreening => 'സ്ക്രീനിംഗ് ഫലം എന്താണ് അർത്ഥമാക്കുന്നത്';

  @override
  String get careWhatToTalkAbout =>
      'എന്തിനെക്കുറിച്ചാണ് സംസാരിക്കാൻ ആഗ്രഹിക്കുന്നത്?';

  @override
  String get careNotePrivate =>
      'ഈ കുറിപ്പ് നിങ്ങൾക്ക് മാത്രമുള്ളതാണ്. വേണമെങ്കിൽ സെഷനിൽ ഇത് പറയാം.';

  @override
  String get careYourNote => 'നിങ്ങളുടെ കുറിപ്പ്';

  @override
  String get careNoteFewWords => 'കുറച്ച് വാക്കുകൾ മതി';

  @override
  String get careSaveNote => 'കുറിപ്പ് സേവ് ചെയ്യുക';

  @override
  String get careNoteSaved => 'കുറിപ്പ് സേവ് ചെയ്തു';

  @override
  String get careCancelThisTitle => 'ഈ അപ്പോയിന്റ്മെന്റ് റദ്ദാക്കണോ?';

  @override
  String careCancelRefundBody(String amount) {
    return 'നിങ്ങൾ സൗജന്യ റദ്ദാക്കൽ കാലയളവിലാണ്, അതിനാൽ $amount നിങ്ങളുടെ യഥാർത്ഥ പേയ്മെന്റ് രീതിയിലേക്ക് തിരികെ നൽകും.';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return 'തുടങ്ങാൻ $window-ൽ താഴെ മാത്രമേയുള്ളൂ, അതിനാൽ ഫീസ് തിരികെ നൽകില്ല. ഒരു തവണ സമയം മാറ്റുന്നത് ഇപ്പോഴും സൗജന്യമാണ്.';
  }

  @override
  String get careKeepAppointment => 'അപ്പോയിന്റ്മെന്റ് നിലനിർത്തുക';

  @override
  String get careRescheduleInstead => 'പകരം സമയം മാറ്റുക';

  @override
  String get careCancelFailed =>
      'ഇത് റദ്ദാക്കാൻ കഴിഞ്ഞില്ല. അൽപ്പസമയത്തിന് ശേഷം വീണ്ടും ശ്രമിക്കുക.';

  @override
  String careCancelDone(String name) {
    return 'അപ്പോയിന്റ്മെന്റ് റദ്ദാക്കി. $name-നെ അറിയിച്ചിട്ടുണ്ട്.';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return 'ഓരോ കൺസൾട്ടേഷനും $minutes മിനിറ്റ് മുമ്പ് ജോയിൻ ചെയ്യാം. ഓരോ പ്രൊഫഷണലിനും എന്ത് കാണാമെന്ന് നിങ്ങൾ തീരുമാനിക്കുന്നു.';
  }

  @override
  String get careCarePlan => 'കെയർ പ്ലാൻ';

  @override
  String get careAppointmentNotFoundBodyWeb =>
      'ഇത് മാറ്റുകയോ നീക്കം ചെയ്യുകയോ ചെയ്തിരിക്കാം. നിങ്ങളുടെ മറ്റ് അപ്പോയിന്റ്മെന്റുകൾ താഴെയുണ്ട്.';

  @override
  String get careBook => 'ബുക്ക് ചെയ്യുക';

  @override
  String get careBackToProfile => 'പ്രൊഫൈലിലേക്ക് മടങ്ങുക';

  @override
  String get careBack => 'തിരികെ';

  @override
  String get careYourBooking => 'നിങ്ങളുടെ ബുക്കിംഗ്';

  @override
  String get careSummaryWhen => 'എപ്പോൾ';

  @override
  String get careNotChosenYet => 'ഇതുവരെ തിരഞ്ഞെടുത്തിട്ടില്ല';

  @override
  String get careSummaryConsultation => 'കൺസൾട്ടേഷൻ';

  @override
  String get careSummarySharing => 'പങ്കിടൽ';

  @override
  String get careFindWebSubtitle =>
      'സൈക്യാട്രിസ്റ്റുകൾ, സൈക്കോളജിസ്റ്റുകൾ, കൗൺസിലർമാർ, എല്ലാവരും പരിശോധിച്ചുറപ്പിച്ചവർ. ഓരോ പ്രൊഫൈലിലും ആ പ്രൊഫഷണലിന് ചെയ്യാനാവുന്നതും ആവാത്തതും പറയുന്നു.';

  @override
  String careFiltersCount(int count) {
    return 'ഫിൽട്ടറുകൾ · $count';
  }

  @override
  String carePreviewOf(String name) {
    return '$name-ന്റെ പ്രിവ്യൂ';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · $minutes മിനിറ്റ്';
  }

  @override
  String get careViewFullProfile => 'പൂർണ്ണ പ്രൊഫൈൽ കാണുക';

  @override
  String get careNoPlanTitle => 'ഇതുവരെ കെയർ പ്ലാൻ ഇല്ല';

  @override
  String get careNoPlanBody =>
      'ഒരു കൺസൾട്ടേഷന് ശേഷം, ഒരു സൈക്യാട്രിസ്റ്റോ സൈക്കോളജിസ്റ്റോ ഇവിടെ നിങ്ങളുമായി ഒരു പ്ലാൻ പങ്കിട്ടേക്കാം.';

  @override
  String carePlanWebSubtitle(String name) {
    return '$name എഴുതിയത്. വായിക്കാൻ മാത്രം: ഇത് പാലിക്കാൻ Mettafy സഹായിക്കുന്നു, ഒരിക്കലും മാറ്റില്ല.';
  }

  @override
  String get careWrittenByClinician => 'നിങ്ങളുടെ ക്ലിനീഷ്യൻ എഴുതിയത്';

  @override
  String get careReadOnly => 'വായിക്കാൻ മാത്രം';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · $date-ന് അപ്ഡേറ്റ് ചെയ്തു';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return '$name-ന് മാത്രമേ ഈ പ്ലാൻ മാറ്റാനാകൂ. Mettafy-ക്കും AI കമ്പാനിയനും ഇതിനെക്കുറിച്ച് ഓർമ്മിപ്പിക്കാം, പക്ഷേ ഒരിക്കലും മാറ്റില്ല.';
  }

  @override
  String get careThePlan => 'പ്ലാൻ';

  @override
  String careInAuthorsWords(String name) {
    return '$name-ന്റെ വാക്കുകളിൽ';
  }

  @override
  String get careGoalsFourWeeks => 'അടുത്ത നാലാഴ്ചത്തെ ലക്ഷ്യങ്ങൾ';

  @override
  String get careFollowUpTasks => 'ഫോളോ-അപ്പ് ടാസ്ക്കുകൾ';

  @override
  String careTasksDoneOf(int done, int total) {
    return 'നിങ്ങളുടെ $total-ൽ $done എണ്ണം പൂർത്തിയായി';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {
      'true': ', പൂർത്തിയായി',
      'other': '',
    });
    return '$title, നിങ്ങൾക്ക്, $due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return 'നിങ്ങൾ · $due';
  }

  @override
  String careOpenTask(String title) {
    return '$title തുറക്കുക';
  }

  @override
  String careTaskTheirsSemantics(String title, String name, String due) {
    return '$title, $name-ന്, $due';
  }

  @override
  String careTaskNameDue(String name, String due) {
    return '$name · $due';
  }

  @override
  String get careTickingNote =>
      'ഒരു ടാസ്ക്ക് ടിക്ക് ചെയ്യുന്നത് നിങ്ങളുടെ പുരോഗതി രേഖപ്പെടുത്തുന്നു. ഇത് പ്ലാൻ മാറ്റുന്നില്ല.';

  @override
  String get careNextReview => 'അടുത്ത അവലോകനം';

  @override
  String careReviewNotBooked(String when) {
    return '$when · ഇതുവരെ ബുക്ക് ചെയ്തിട്ടില്ല';
  }

  @override
  String careBookedFor(String when) {
    return '$when-ന് ബുക്ക് ചെയ്തു';
  }

  @override
  String get careFindATime => 'ഒരു സമയം കണ്ടെത്തുക';

  @override
  String get careBetweenSessions => 'സെഷനുകൾക്കിടയിൽ';

  @override
  String get careHelpNow => 'ഇപ്പോൾ സഹായം';

  @override
  String get careQuestionsAboutPlan =>
      'പ്ലാനിനെക്കുറിച്ച് ചോദ്യങ്ങളുണ്ടോ? അടുത്ത കൺസൾട്ടേഷനിൽ ചോദിക്കൂ.';

  @override
  String get careLeaveConsultationTitle => 'കൺസൾട്ടേഷനിൽ നിന്ന് പുറത്തുപോകണോ?';

  @override
  String careLeaveConsultationBody(String time) {
    return '$time വരെ നിങ്ങളുടെ അപ്പോയിന്റ്മെന്റിൽ നിന്ന് വീണ്ടും ജോയിൻ ചെയ്യാം.';
  }

  @override
  String get careStay => 'തുടരുക';

  @override
  String get careLeave => 'പുറത്തുപോകുക';

  @override
  String get careYourCameraPreview => 'നിങ്ങളുടെ ക്യാമറ പ്രിവ്യൂ';

  @override
  String get careCameraNotAvailable => 'ക്യാമറ ലഭ്യമല്ല';

  @override
  String get careStartingCamera => 'നിങ്ങളുടെ ക്യാമറ ഓണാക്കുന്നു…';

  @override
  String get careCameraIsOff => 'ക്യാമറ ഓഫാണ്';

  @override
  String get careCouldntConnect => 'നിങ്ങളെ കണക്റ്റ് ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String get careCameraNotWorkingTitle =>
      'നിങ്ങളുടെ ക്യാമറ പ്രവർത്തിക്കുന്നില്ല';

  @override
  String careCameraNotWorkingBody(String name) {
    return 'അത് ശരിയാക്കുന്നതുവരെ ഓഡിയോ മാത്രമായി ജോയിൻ ചെയ്യാം. നിങ്ങൾ ഓഡിയോയിലാണെന്ന് $name-നെ അറിയിക്കും.';
  }

  @override
  String get careCheckCameraMic =>
      'നിങ്ങളുടെ ക്യാമറയും മൈക്രോഫോണും പരിശോധിക്കുക';

  @override
  String get careReadyToJoin => 'ജോയിൻ ചെയ്യാൻ തയ്യാറാണോ?';

  @override
  String get careDeviceCheckNote =>
      'ഒന്നും റെക്കോർഡ് ചെയ്യുകയോ അയയ്ക്കുകയോ ഇല്ല. ഇത് നിങ്ങളുടെ ഉപകരണങ്ങൾ മാത്രം പരിശോധിക്കുന്നു.';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$name-മായി $when. സെഷനുകൾ ഒരിക്കലും റെക്കോർഡ് ചെയ്യില്ല.';
  }

  @override
  String get careMicPickingUp => 'മൈക്രോഫോൺ ശബ്ദം പിടിക്കുന്നുണ്ട്';

  @override
  String get careMicIsOff => 'മൈക്രോഫോൺ ഓഫാണ്';

  @override
  String get careMuteMic => 'മൈക്രോഫോൺ മ്യൂട്ട് ചെയ്യുക';

  @override
  String get careUnmuteMic => 'മൈക്രോഫോൺ അൺമ്യൂട്ട് ചെയ്യുക';

  @override
  String get careTurnCameraOff => 'ക്യാമറ ഓഫാക്കുക';

  @override
  String get careTurnCameraOn => 'ക്യാമറ ഓണാക്കുക';

  @override
  String get careJoinWithAudio => 'ഓഡിയോയിൽ ജോയിൻ ചെയ്യുക';

  @override
  String get careTestCameraAgain => 'ക്യാമറ വീണ്ടും പരിശോധിക്കുക';

  @override
  String get careEverythingWorks => 'എല്ലാം പ്രവർത്തിക്കുന്നു';

  @override
  String get careMyCameraNotWorking => 'എന്റെ ക്യാമറ പ്രവർത്തിക്കുന്നില്ല';

  @override
  String get careClose => 'അടയ്ക്കുക';

  @override
  String get careDeviceCheck => 'ഉപകരണ പരിശോധന';

  @override
  String get careVideoConsultation => 'വീഡിയോ കൺസൾട്ടേഷൻ';

  @override
  String get careNetGood => 'നല്ല കണക്ഷൻ';

  @override
  String get careNetWeak => 'ദുർബലമായ കണക്ഷൻ';

  @override
  String get careNetReconnecting => 'വീണ്ടും കണക്റ്റ് ചെയ്യുന്നു';

  @override
  String carePrivateSessionElapsed(String clock) {
    return 'സ്വകാര്യ സെഷൻ, $clock കഴിഞ്ഞു';
  }

  @override
  String get carePrivateSession => 'സ്വകാര്യ സെഷൻ';

  @override
  String carePrivateClock(String clock) {
    return 'സ്വകാര്യം · $clock';
  }

  @override
  String get carePrivate => 'സ്വകാര്യം';

  @override
  String careNetSemantics(String status) {
    return '$status. കണക്ഷൻ വിശദാംശങ്ങൾ';
  }

  @override
  String careVideoOf(String name) {
    return '$name-ന്റെ വീഡിയോ';
  }

  @override
  String carePeerLeft(String name) {
    return '$name കോളിൽ നിന്ന് പുറത്തുപോയി';
  }

  @override
  String carePeerTold(String name) {
    return 'നിങ്ങൾ ഇവിടെയുണ്ടെന്ന് $name-നെ അറിയിച്ചു';
  }

  @override
  String get careConnecting => 'കണക്റ്റ് ചെയ്യുന്നു…';

  @override
  String carePeerMutedCamOff(String name) {
    return '$name മ്യൂട്ടിലാണ് · ക്യാമറ ഓഫ്';
  }

  @override
  String get careCameraOff => 'ക്യാമറ ഓഫ്';

  @override
  String careStayHereRejoin(String name, String time) {
    return 'ഇവിടെ തുടരുക: $time വരെ $name-ന് വീണ്ടും ജോയിൻ ചെയ്യാം.';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return 'നിങ്ങൾ വെയിറ്റിംഗ് റൂമിലാണ്. $time-ന് $name നിങ്ങളെ പ്രവേശിപ്പിക്കും.';
  }

  @override
  String get careYourCameraIsOff => 'നിങ്ങളുടെ ക്യാമറ ഓഫാണ്';

  @override
  String get careYou => 'നിങ്ങൾ';

  @override
  String get careYouAreMuted => 'നിങ്ങൾ മ്യൂട്ടിലാണ്';

  @override
  String get careCloseChat => 'ചാറ്റ് അടയ്ക്കുക';

  @override
  String get careOpenChat => 'ചാറ്റ് തുറക്കുക';

  @override
  String get careLeaveConsultation => 'കൺസൾട്ടേഷൻ വിടുക';

  @override
  String get careLeaveWaitingRoom => 'വെയിറ്റിംഗ് റൂം വിടുക';

  @override
  String get careSlowConnectionTitle => 'കണക്ഷൻ മന്ദഗതിയിലാണ്';

  @override
  String get careSlowConnectionBody =>
      'വീഡിയോ നിന്നുപോയേക്കാം. ദുർബലമായ കണക്ഷനിൽ ഓഡിയോ മാത്രം നന്നായി പ്രവർത്തിക്കും.';

  @override
  String get careAudioOnly => 'ഓഡിയോ മാത്രം';

  @override
  String get careOnAudio => 'ഓഡിയോയിൽ';

  @override
  String get careConnectionProblem => 'കണക്ഷൻ പ്രശ്നം';

  @override
  String careChatNotReady(String name) {
    return '$name ജോയിൻ ചെയ്ത് അൽപ്പസമയത്തിന് ശേഷം ചാറ്റ് കണക്റ്റ് ആകും. കുറച്ച് കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';
  }

  @override
  String get careConnection => 'കണക്ഷൻ';

  @override
  String get careNetGoodBody =>
      'നിങ്ങളുടെ കണക്ഷൻ നല്ലതാണ്. വീഡിയോയും ഓഡിയോയും വ്യക്തമായിരിക്കണം.';

  @override
  String get careNetWeakBody =>
      'നിങ്ങളുടെ കണക്ഷൻ മന്ദഗതിയിലാണ്. വീഡിയോ നിന്നുപോയേക്കാം; ഓഡിയോ മാത്രത്തിലേക്ക് മാറുന്നത് സാധാരണ സഹായിക്കും.';

  @override
  String get careNetReconnectingBody =>
      'ഒരു നിമിഷം കണക്ഷൻ നഷ്ടപ്പെട്ടു, വീണ്ടും കണക്റ്റ് ചെയ്യുന്നു.';

  @override
  String get careSwitchToAudio => 'ഓഡിയോ മാത്രത്തിലേക്ക് മാറുക';

  @override
  String get careTurnVideoOn => 'വീഡിയോ വീണ്ടും ഓണാക്കുക';

  @override
  String get careReconnectingEllipsis => 'വീണ്ടും കണക്റ്റ് ചെയ്യുന്നു…';

  @override
  String get careReconnectingBody =>
      'നിങ്ങൾ ഇപ്പോഴും സെഷനിലുണ്ട്. ഇതിന് സാധാരണ കുറച്ച് സെക്കൻഡുകൾ മതി; നഷ്ടപ്പെടുന്ന സമയം കണക്കാക്കില്ല.';

  @override
  String get careLeaveInstead => 'പകരം പുറത്തുപോകുക';

  @override
  String careFeedbackTitle(String name) {
    return '$name-മായുള്ള നിങ്ങളുടെ സെഷൻ എങ്ങനെയുണ്ടായിരുന്നു?';
  }

  @override
  String careFeedbackIntro(String name) {
    return 'നിങ്ങളുടെ ഉത്തരം Mettafy-ക്കാണ് പോകുന്നത്, പേര് സഹിതം $name-ന് അല്ല.';
  }

  @override
  String get careFeedbackRatingGroup => 'സെഷൻ എങ്ങനെയുണ്ടായിരുന്നു';

  @override
  String get careFeedbackCommentLabel => 'ഞങ്ങൾ അറിയേണ്ട എന്തെങ്കിലും ഉണ്ടോ?';

  @override
  String get careOptional => 'ഐച്ഛികം';

  @override
  String careFollowUpSuggested(String name) {
    return 'രണ്ടാഴ്ചയ്ക്കുള്ളിൽ ഒരു ഫോളോ-അപ്പ് $name നിർദ്ദേശിച്ചു';
  }

  @override
  String get careCarePlanUnderAppointments =>
      'നിങ്ങളുടെ കെയർ പ്ലാൻ അപ്പോയിന്റ്മെന്റുകൾക്ക് കീഴിലുണ്ട്';

  @override
  String get careConcernSemantics =>
      'എന്തോ ശരിയല്ലെന്ന് തോന്നി. എന്നെ ബന്ധപ്പെടാൻ കെയർ ടീമിനോട് ആവശ്യപ്പെടുക';

  @override
  String get careConcernTitle => 'എന്തോ ശരിയല്ലെന്ന് തോന്നി';

  @override
  String careConcernBody(String name) {
    return 'Mettafy-യുടെ കെയർ ടീം നിങ്ങളെ സ്വകാര്യമായി ബന്ധപ്പെടും. ആരാണ് ഇത് ഉന്നയിച്ചതെന്ന് $name-നെ അറിയിക്കില്ല.';
  }

  @override
  String get careSendFeedback => 'ഫീഡ്ബാക്ക് അയയ്ക്കുക';

  @override
  String get careThankYou => 'നന്ദി';

  @override
  String get careFeedbackThanksConcern =>
      'നിങ്ങളുടെ ഫീഡ്ബാക്ക് ലഭിച്ചു. ഒരു പ്രവൃത്തി ദിവസത്തിനുള്ളിൽ കെയർ ടീമിൽ നിന്ന് ആരെങ്കിലും നിങ്ങളെ ബന്ധപ്പെടും.';

  @override
  String get careFeedbackThanks =>
      'Mettafy-യിലെ പരിചരണം സുരക്ഷിതവും ഉപകാരപ്രദവുമായി നിലനിർത്താൻ നിങ്ങളുടെ ഫീഡ്ബാക്ക് സഹായിക്കുന്നു.';

  @override
  String get careViewCarePlan => 'കെയർ പ്ലാൻ കാണുക';

  @override
  String get careSkip => 'ഒഴിവാക്കുക';

  @override
  String get careSkipFeedback => 'ഫീഡ്ബാക്ക് ഒഴിവാക്കുക';

  @override
  String get commonLoading => 'ലോഡ് ചെയ്യുന്നു';

  @override
  String get commonLoadFailedTitle => 'ഇത് ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String get commonLoadFailedBody =>
      'നിങ്ങളുടെ കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get commonRetry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get commonClose => 'അടയ്ക്കുക';

  @override
  String get commonCancel => 'റദ്ദാക്കുക';

  @override
  String get commonConfirm => 'സ്ഥിരീകരിക്കുക';

  @override
  String get commonCompanionTyping => 'കമ്പാനിയൻ ടൈപ്പ് ചെയ്യുന്നു';

  @override
  String get commonScreenBeingBuilt => 'ഈ സ്ക്രീൻ തയ്യാറായിക്കൊണ്ടിരിക്കുന്നു.';

  @override
  String commonNumberCopied(String number) {
    return '$number കോപ്പി ചെയ്തു. നിങ്ങളുടെ ഫോണിൽ നിന്ന് വിളിക്കുക.';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return '$name · $number കോപ്പി ചെയ്തു. നിങ്ങളുടെ ഫോണിൽ നിന്ന് വിളിക്കുക.';
  }

  @override
  String get commonMoodPrompt => 'ഇപ്പോൾ നിങ്ങൾക്ക് എങ്ങനെയുണ്ട്?';

  @override
  String get commonGetHelpNow => 'ഇപ്പോൾ സഹായം നേടുക';

  @override
  String get shellNotFoundGoStart => 'തുടക്കത്തിലേക്ക് പോകുക';

  @override
  String get shellNotFoundBackWorkspace =>
      'നിങ്ങളുടെ വർക്ക്‌സ്‌പേസിലേക്ക് മടങ്ങുക';

  @override
  String get shellNotFoundBackAdmin => 'അഡ്മിൻ അവലോകനത്തിലേക്ക് മടങ്ങുക';

  @override
  String get shellNotFoundBackHome => 'ഹോമിലേക്ക് മടങ്ങുക';

  @override
  String get shellNotFoundTitle => 'ആ പേജ് കണ്ടെത്താൻ കഴിഞ്ഞില്ല';

  @override
  String get shellNotFoundBody =>
      'ലിങ്ക് പഴയതോ തെറ്റായി ടൈപ്പ് ചെയ്തതോ ആകാം. നിങ്ങൾ സേവ് ചെയ്തതൊന്നും ബാധിക്കപ്പെട്ടിട്ടില്ല.';

  @override
  String get shellOpenCompanion => 'AI കമ്പാനിയൻ തുറക്കുക';

  @override
  String get commonCategoryYoga => 'യോഗ';

  @override
  String get commonCategoryYogaLong => 'യോഗയും ലഘുവായ ചലനങ്ങളും';

  @override
  String get commonCategoryMeditation => 'ധ്യാനം';

  @override
  String get commonCategoryBreathing => 'ശ്വസനം';

  @override
  String get commonCategorySleep => 'ഉറക്കം';

  @override
  String get commonCategorySleepLong => 'ഉറക്കത്തിനുള്ള പിന്തുണ';

  @override
  String get commonCategoryStress => 'സ്ട്രെസ്';

  @override
  String get commonCategoryStressLong => 'സ്ട്രെസ് നിയന്ത്രണം';

  @override
  String get commonCategoryActivation => 'ആക്ടിവേഷൻ';

  @override
  String get commonCategoryActivationLong => 'ബിഹേവിയറൽ ആക്ടിവേഷൻ';

  @override
  String get commonCategoryReflection => 'ആത്മവിചിന്തനം';

  @override
  String get commonCategoryReflectionLong => 'ആത്മവിചിന്തനവും ജേണലിംഗും';

  @override
  String get commonCategoryLearning => 'പഠനം';

  @override
  String get commonCategoryLearningLong => 'ജീവിതശൈലി പഠനം';

  @override
  String get commonSlotMorning => 'രാവിലെ';

  @override
  String get commonSlotMidday => 'ഉച്ചയ്ക്ക്';

  @override
  String get commonSlotAfternoon => 'ഉച്ചകഴിഞ്ഞ്';

  @override
  String get commonSlotEvening => 'വൈകുന്നേരം';

  @override
  String get commonSlotBeforeSleep => 'ഉറങ്ങുന്നതിന് മുമ്പ്';

  @override
  String get commonFormatVideo => 'വീഡിയോ';

  @override
  String get commonFormatAudioTranscript => 'ട്രാൻസ്ക്രിപ്റ്റോടുകൂടിയ ഓഡിയോ';

  @override
  String get commonFormatGuided => 'ഗൈഡഡ്';

  @override
  String commonActivityMeta(int minutes, String format) {
    return '$minutes മിനിറ്റ് · $format';
  }

  @override
  String get commonProPsychiatrist => 'സൈക്യാട്രിസ്റ്റ്';

  @override
  String get commonProPsychiatristScope =>
      'വിലയിരുത്താനും രോഗനിർണയം നടത്താനും മരുന്ന് കുറിക്കാനും കഴിയും.';

  @override
  String get commonProClinicalPsychologist => 'ക്ലിനിക്കൽ സൈക്കോളജിസ്റ്റ്';

  @override
  String get commonProClinicalPsychologistScope =>
      'വിലയിരുത്താനും സൈക്കോളജിക്കൽ തെറാപ്പി നൽകാനും കഴിയും.';

  @override
  String get commonProCounsellingPsychologist => 'കൗൺസലിംഗ് സൈക്കോളജിസ്റ്റ്';

  @override
  String get commonProCounsellingPsychologistScope =>
      'സംസാര തെറാപ്പിയും ചിട്ടയായ പിന്തുണയും.';

  @override
  String get commonProCounsellor => 'കൗൺസലർ';

  @override
  String get commonProCounsellorScope =>
      'ദൈനംദിന ബുദ്ധിമുട്ടുകൾക്ക് സംസാരത്തിലൂടെയുള്ള പിന്തുണ.';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => 'വീഡിയോ';

  @override
  String get commonModeAudio => 'ഓഡിയോ';

  @override
  String get commonModeInPerson => 'നേരിട്ട്';

  @override
  String get commonModeChat => 'ചാറ്റ്';

  @override
  String get commonMoodRough => 'വളരെ മോശം';

  @override
  String get commonMoodLow => 'താഴ്ന്ന';

  @override
  String get commonMoodOkay => 'കുഴപ്പമില്ല';

  @override
  String get commonMoodGood => 'നല്ലത്';

  @override
  String get commonMoodGreat => 'വളരെ നല്ലത്';

  @override
  String get commonBandTypical => 'സാധാരണ പരിധി';

  @override
  String get commonBandMild => 'ചില സൂചനകൾ';

  @override
  String get commonBandElevated => 'കൂടുതൽ ശ്രദ്ധിക്കേണ്ടതാണ്';

  @override
  String get shellNavHome => 'ഹോം';

  @override
  String get shellNavExplore => 'കണ്ടെത്തുക';

  @override
  String get shellNavAssess => 'വിലയിരുത്തൽ';

  @override
  String get shellNavInsights => 'ഉൾക്കാഴ്ചകൾ';

  @override
  String get shellNavProfile => 'പ്രൊഫൈൽ';

  @override
  String get shellNavMyWellness => 'എന്റെ ക്ഷേമം';

  @override
  String get shellNavAssessments => 'വിലയിരുത്തലുകൾ';

  @override
  String get shellNavAiCompanion => 'AI കമ്പാനിയൻ';

  @override
  String get shellNavDailyRoutine => 'ദിനചര്യ';

  @override
  String get shellNavYogaMeditation => 'യോഗയും ധ്യാനവും';

  @override
  String get shellNavBreathing => 'ശ്വസനം';

  @override
  String get shellNavSleepStress => 'ഉറക്കവും സ്ട്രെസും';

  @override
  String get shellNavProgressInsights => 'പുരോഗതിയും ഉൾക്കാഴ്ചകളും';

  @override
  String get shellNavFindProfessional => 'പ്രൊഫഷണലിനെ കണ്ടെത്തുക';

  @override
  String get shellNavAppointments => 'അപ്പോയിന്റ്മെന്റുകൾ';

  @override
  String get shellNavResources => 'വിഭവങ്ങൾ';

  @override
  String get shellNavSettings => 'ക്രമീകരണങ്ങൾ';

  @override
  String get shellNavOverview => 'അവലോകനം';

  @override
  String get shellNavMyClients => 'എന്റെ ക്ലയന്റുകൾ';

  @override
  String get shellNavClientInsights => 'ക്ലയന്റ് ഉൾക്കാഴ്ചകൾ';

  @override
  String get shellNavClinicalNotes => 'ക്ലിനിക്കൽ കുറിപ്പുകൾ';

  @override
  String get shellNavCarePlans => 'കെയർ പ്ലാനുകൾ';

  @override
  String get shellNavMessages => 'സന്ദേശങ്ങൾ';

  @override
  String get shellNavAvailability => 'ലഭ്യത';

  @override
  String get shellNavReports => 'റിപ്പോർട്ടുകൾ';

  @override
  String get shellNavUsers => 'ഉപയോക്താക്കൾ';

  @override
  String get shellNavProfessionals => 'പ്രൊഫഷണലുകൾ';

  @override
  String get shellNavClinicalContent => 'ക്ലിനിക്കൽ ഉള്ളടക്കം';

  @override
  String get shellNavAssessmentInstruments => 'വിലയിരുത്തൽ ഉപകരണങ്ങൾ';

  @override
  String get shellNavWellnessLibrary => 'ക്ഷേമ ലൈബ്രറി';

  @override
  String get shellNavAiGovernance => 'AI ഭരണനിർവഹണം';

  @override
  String get shellNavSafetyEvents => 'സുരക്ഷാ സംഭവങ്ങൾ';

  @override
  String get shellNavSubscriptions => 'സബ്സ്ക്രിപ്ഷനുകൾ';

  @override
  String get shellNavPayments => 'പേയ്‌മെന്റുകൾ';

  @override
  String get shellNavAnalytics => 'അനലിറ്റിക്സ്';

  @override
  String get shellNavAuditLogs => 'ഓഡിറ്റ് ലോഗുകൾ';

  @override
  String get shellNavPrimary => 'പ്രധാനം';

  @override
  String get shellNavMain => 'മുഖ്യ നാവിഗേഷൻ';

  @override
  String get shellSearchHint => 'സെഷനുകൾ, ഫലങ്ങൾ, ആളുകൾ എന്നിവ തിരയുക';

  @override
  String get shellSearchHintAdmin => 'ആളുകൾ, ഉള്ളടക്കം, സംഭവങ്ങൾ എന്നിവ തിരയുക';

  @override
  String get shellSearchHintPro =>
      'ക്ലയന്റുകൾ, കുറിപ്പുകൾ, അപ്പോയിന്റ്മെന്റുകൾ എന്നിവ തിരയുക';

  @override
  String get shellSwitchTheme => 'തീം മാറ്റുക';

  @override
  String get shellNotifications => 'അറിയിപ്പുകൾ';

  @override
  String get shellYourProfile => 'നിങ്ങളുടെ പ്രൊഫൈൽ';

  @override
  String get shellUrgentHelp => 'അടിയന്തര സഹായം';

  @override
  String get shellRoleAdmin => 'അഡ്മിൻ';

  @override
  String get shellRoleProfessional => 'പ്രൊഫഷണൽ';

  @override
  String get commonSignOut => 'സൈൻ ഔട്ട്';

  @override
  String get apiOffline =>
      'നിങ്ങൾ ഓഫ്‌ലൈനാണ്, അല്ലെങ്കിൽ സെർവറുമായി ബന്ധപ്പെടാൻ കഴിയുന്നില്ല.';

  @override
  String get apiTimeout =>
      'ഇതിന് പതിവിലും കൂടുതൽ സമയമെടുക്കുന്നു. അൽപ്പസമയം കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get apiForbidden => 'നിങ്ങൾക്ക് ഇതിലേക്ക് ആക്സസ് ഇല്ല.';

  @override
  String get apiNotFound => 'അത് കണ്ടെത്താൻ കഴിഞ്ഞില്ല.';

  @override
  String get apiServerError =>
      'ഞങ്ങളുടെ ഭാഗത്ത് എന്തോ പിശക് സംഭവിച്ചു. അൽപ്പസമയം കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get apiGenericError => 'എന്തോ പിശക് സംഭവിച്ചു. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get flagCompanionPausedTitle =>
      'AI കമ്പാനിയൻ താൽക്കാലികമായി നിർത്തിയിരിക്കുന്നു';

  @override
  String get flagCompanionPausedBody =>
      'കുറച്ച് സമയത്തേക്ക് ഞങ്ങൾ കമ്പാനിയൻ നിർത്തിവെച്ചിരിക്കുന്നു. നിങ്ങളുടെ സംഭാഷണങ്ങൾ സുരക്ഷിതമാണ്. ശ്വസനം, പരിശീലനങ്ങൾ, ചെക്ക്-ഇനുകൾ എന്നിവയെല്ലാം ഇപ്പോഴും പ്രവർത്തിക്കുന്നു.';

  @override
  String get flagCapturePausedTitle =>
      'വീഡിയോ ചെക്ക്-ഇനുകൾ താൽക്കാലികമായി നിർത്തിയിരിക്കുന്നു';

  @override
  String get flagCapturePausedBody =>
      'കുറച്ച് സമയത്തേക്ക് ഞങ്ങൾ വീഡിയോ ചെക്ക്-ഇനുകൾ നിർത്തിവെച്ചിരിക്കുന്നു. ഇന്ന് എഴുതിയുള്ള ചെക്ക്-ഇനും അതുപോലെ തന്നെ ഫലപ്രദമാണ്.';

  @override
  String get flagVideoCallsPausedTitle =>
      'വീഡിയോ കൺസൾട്ടേഷനുകൾ താൽക്കാലികമായി നിർത്തിയിരിക്കുന്നു';

  @override
  String get flagVideoCallsPausedBody =>
      'കുറച്ച് സമയത്തേക്ക് ഞങ്ങൾ വീഡിയോ കൺസൾട്ടേഷനുകൾ നിർത്തിവെച്ചിരിക്കുന്നു. നിങ്ങളുടെ അപ്പോയിന്റ്മെന്റിനെ ഇത് ബാധിക്കില്ല: എങ്ങനെ കാണാമെന്ന് നിങ്ങളുടെ പ്രൊഫഷണൽ നിങ്ങളെ അറിയിക്കും.';

  @override
  String get flagBookingPausedTitle =>
      'പുതിയ ബുക്കിംഗുകൾ താൽക്കാലികമായി നിർത്തിയിരിക്കുന്നു';

  @override
  String get flagBookingPausedBody =>
      'കുറച്ച് സമയത്തേക്ക് ഞങ്ങൾ പുതിയ ബുക്കിംഗുകൾ നിർത്തിവെച്ചിരിക്കുന്നു. നിങ്ങളുടെ നിലവിലുള്ള അപ്പോയിന്റ്മെന്റുകൾക്ക് മാറ്റമില്ല.';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\nനിങ്ങൾക്ക് ഇപ്പോൾ സഹായം ആവശ്യമുണ്ടെങ്കിൽ, പിന്തുണ എപ്പോഴും ലഭ്യമാണ്.';
  }

  @override
  String callChatWith(String name) {
    return '$name-മായി ചാറ്റ് ചെയ്യുക';
  }

  @override
  String get callChat => 'ചാറ്റ്';

  @override
  String get callCloseChat => 'ചാറ്റ് അടയ്ക്കുക';

  @override
  String callChatPrivacy(String name) {
    return 'നിങ്ങൾക്കും $name-നും മാത്രമേ ഈ സന്ദേശങ്ങൾ കാണാനാകൂ. ഇവ സേവ് ചെയ്യപ്പെടുന്നില്ല.';
  }

  @override
  String get callChatEmpty =>
      'പറയുന്നതിനേക്കാൾ എഴുതാൻ എളുപ്പമുള്ളത് എന്തെങ്കിലുമുണ്ടെങ്കിൽ ഇവിടെ ടൈപ്പ് ചെയ്യുക.';

  @override
  String get callWriteMessage => 'ഒരു സന്ദേശം എഴുതുക';

  @override
  String get callSendMessage => 'സന്ദേശം അയയ്ക്കുക';

  @override
  String get callMicUnavailable =>
      'നിങ്ങളുടെ മൈക്രോഫോണിലേക്ക് എത്താൻ കഴിയുന്നില്ല. ബ്രൗസറിനോ ആപ്പിനോ അത് ഉപയോഗിക്കാൻ അനുമതിയുണ്ടോ എന്ന് പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get callStartFailed =>
      'ഈ ഉപകരണത്തിൽ കോൾ ആരംഭിക്കാൻ കഴിഞ്ഞില്ല. ദയവായി വീണ്ടും ചേരാൻ ശ്രമിക്കുക.';

  @override
  String get callConnectionLost =>
      'കണക്ഷൻ നഷ്ടപ്പെട്ടു. പുറത്തുകടന്ന് വീണ്ടും ചേരുക, അല്ലെങ്കിൽ നിങ്ങളുടെ ഇന്റർനെറ്റ് പരിശോധിക്കുക.';

  @override
  String get commonShowPassword => 'പാസ്‌വേഡ് കാണിക്കുക';

  @override
  String get commonHidePassword => 'പാസ്‌വേഡ് മറയ്ക്കുക';

  @override
  String get commonSearch => 'തിരയുക';

  @override
  String get commonBack => 'പിന്നിലേക്ക്';

  @override
  String get commonBreadcrumb => 'ബ്രെഡ്ക്രംബ്';

  @override
  String commonRemoveItem(String item) {
    return '$item നീക്കം ചെയ്യുക';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$duration-ൽ $position';
  }

  @override
  String get commonAiCompanion => 'AI കമ്പാനിയൻ';

  @override
  String commonStepOf(int current, int total) {
    return 'ഘട്ടം $current / $total';
  }

  @override
  String get compSourceReviewed =>
      'Mettafy-ക്കായി എഴുതിയ പൊതുവായ ക്ഷേമ വിവരങ്ങൾ · വൈദ്യോപദേശമല്ല';

  @override
  String get compSourceFallback => 'ഉറവിടം';

  @override
  String get compTopicDifficultDay => 'ഒരു പ്രയാസമുള്ള ദിവസം';

  @override
  String get compTopicDifficultDayOpener =>
      'ജോലിയിൽ എനിക്ക് ഇന്ന് ഒരു പ്രയാസമുള്ള ദിവസമായിരുന്നു.';

  @override
  String get compTopicSleep => 'ഉറങ്ങാൻ ബുദ്ധിമുട്ട്';

  @override
  String get compTopicSleepOpener => 'എനിക്ക് ഉറങ്ങാൻ ബുദ്ധിമുട്ടുണ്ട്.';

  @override
  String get compTopicWorry => 'വിട്ടുമാറാത്ത ഒരു ആശങ്ക';

  @override
  String get compTopicWorryOpener => 'എനിക്ക് വിട്ടുമാറാത്ത ഒരു ആശങ്കയുണ്ട്.';

  @override
  String get compTopicLow => 'മനസ്സ് തളർന്നിരിക്കുന്നു';

  @override
  String get compTopicLowOpener => 'എന്റെ മനസ്സ് തളർന്നിരിക്കുന്നു.';

  @override
  String get compTopicGood => 'നല്ലതെന്തോ സംഭവിച്ചു';

  @override
  String get compTopicGoodOpener => 'ഇന്ന് നല്ലതെന്തോ സംഭവിച്ചു.';

  @override
  String get compTopicUnsure => 'എവിടെ തുടങ്ങണമെന്ന് അറിയില്ല';

  @override
  String get compTopicUnsureOpener => 'എവിടെ തുടങ്ങണമെന്ന് എനിക്കറിയില്ല.';

  @override
  String get compPromptCantSwitchOff => 'ഇന്ന് രാത്രി മനസ്സ് ശാന്തമാകുന്നില്ല';

  @override
  String get compPromptPlanTomorrow => 'നാളത്തേക്ക് പ്ലാൻ ചെയ്യാൻ സഹായിക്കൂ';

  @override
  String get compPromptFeelingLow => 'എനിക്ക് അൽപ്പം വിഷമം തോന്നുന്നു';

  @override
  String get compPromptTellMore => 'കൂടുതൽ പറയൂ';

  @override
  String get compPromptGuideMe => 'എന്നെ അതിലൂടെ നയിക്കൂ';

  @override
  String get compPromptSomethingElse => 'മറ്റെന്തെങ്കിലും';

  @override
  String get compReflect1 =>
      'ഇന്നത്തെ ദിവസത്തെ കുറച്ച് വാക്കുകളിൽ എങ്ങനെ വിവരിക്കും?';

  @override
  String get compReflect2 =>
      'ഇന്നത്തെ ഏത് കാര്യമാണ് ഇപ്പോഴും നിങ്ങളുടെ മനസ്സിലുള്ളത്?';

  @override
  String get compReflect3 =>
      'ഇങ്ങനെ തോന്നുന്ന ഒരു സുഹൃത്തിനോട് നിങ്ങൾ എന്ത് പറയും?';

  @override
  String get compReflect4 =>
      'നാളെ സഹായിച്ചേക്കാവുന്ന ഒരു ചെറിയ കാര്യം എന്താണ്?';

  @override
  String get compMoodTense => 'പിരിമുറുക്കം';

  @override
  String get compMoodTired => 'ക്ഷീണം';

  @override
  String get compMoodFlat => 'നിർവികാരം';

  @override
  String get compMoodRestless => 'അസ്വസ്ഥത';

  @override
  String get compMoodHopeful => 'പ്രതീക്ഷ';

  @override
  String get compMoodCalm => 'ശാന്തം';

  @override
  String get compToday => 'ഇന്ന്';

  @override
  String get compYesterday => 'ഇന്നലെ';

  @override
  String get compConversationFallback => 'സംഭാഷണം';

  @override
  String get compVoiceIdleTitle => 'നിങ്ങൾ തയ്യാറാകുമ്പോൾ തുടങ്ങാം';

  @override
  String get compVoiceIdleCaption =>
      'നിങ്ങൾ പറയാനുദ്ദേശിക്കുന്നത് താഴെ ടൈപ്പ് ചെയ്യുക.';

  @override
  String get compVoiceMicUnavailable => 'സംസാരം ഇതുവരെ ലഭ്യമല്ല';

  @override
  String get compVoiceListeningTitle => 'കേൾക്കുന്നു';

  @override
  String get compVoiceListeningCaption => 'കേൾക്കുന്നു.';

  @override
  String get compVoiceProcessingTitle => 'ആലോചിക്കുന്നു';

  @override
  String get compVoiceProcessingCaption => 'ഒരു നിമിഷം.';

  @override
  String get compVoiceMute => 'മൈക്രോഫോൺ മ്യൂട്ട് ചെയ്യുക';

  @override
  String get compVoiceSpeakingTitle => 'സംസാരിക്കുന്നു';

  @override
  String get compVoiceSpeakingCaption =>
      'മറുപടി ഇവിടെ അടിക്കുറിപ്പുകളായി കാണാം.';

  @override
  String get compVoiceInterrupt => 'ഇടയ്ക്ക് കയറി സംസാരിക്കുക';

  @override
  String get compVoiceMutedTitle => 'നിങ്ങൾ മ്യൂട്ടിലാണ്';

  @override
  String get compVoiceMutedCaption =>
      'കമ്പാനിയന് നിങ്ങളെ കേൾക്കാൻ കഴിയില്ല. അൺമ്യൂട്ട് ചെയ്യാൻ മൈക്രോഫോണിൽ ടാപ്പ് ചെയ്യുക.';

  @override
  String get compVoiceUnmute => 'മൈക്രോഫോൺ അൺമ്യൂട്ട് ചെയ്യുക';

  @override
  String get compVoiceErrorTitle => 'എനിക്ക് അത് മനസ്സിലായില്ല';

  @override
  String get compVoiceErrorCaption =>
      'ഓഡിയോയിൽ ഒരു പ്രശ്നമുണ്ടായി. ഒന്നും നഷ്ടപ്പെട്ടിട്ടില്ല.';

  @override
  String get compVoiceTryAgain => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get compVoiceDisconnectedTitle => 'കണക്ഷൻ നഷ്ടപ്പെട്ടു';

  @override
  String get compVoiceDisconnectedCaption =>
      'ഇതുവരെയുള്ള സംഭാഷണം സേവ് ചെയ്തിട്ടുണ്ട്. വീണ്ടും കണക്റ്റ് ചെയ്യാം, അല്ലെങ്കിൽ ടൈപ്പ് ചെയ്ത് തുടരാം.';

  @override
  String get compVoiceReconnect => 'വീണ്ടും കണക്റ്റ് ചെയ്യുക';

  @override
  String get compVoiceModeIdle => 'നിഷ്ക്രിയം';

  @override
  String get compVoiceModeListening => 'കേൾക്കുന്നു';

  @override
  String get compVoiceModeProcessing => 'പ്രോസസ്സ് ചെയ്യുന്നു';

  @override
  String get compVoiceModeSpeaking => 'സംസാരിക്കുന്നു';

  @override
  String get compVoiceModeMuted => 'മ്യൂട്ട് ചെയ്തു';

  @override
  String get compVoiceModeError => 'പിശക്';

  @override
  String get compVoiceModeDisconnected => 'വിച്ഛേദിച്ചു';

  @override
  String get compVoiceTextOnlyNotice =>
      'സംസാരം ഇതുവരെ ഓണാക്കിയിട്ടില്ല. നിങ്ങൾ പറയാനുദ്ദേശിക്കുന്നത് താഴെ ടൈപ്പ് ചെയ്യുക; മറുപടി അടിക്കുറിപ്പുകളായി കാണാം.';

  @override
  String get compVoiceGreeting =>
      'ഹായ്. നിങ്ങൾ തയ്യാറാകുമ്പോൾ മനസ്സിലുള്ളത് എന്നോട് പറയൂ.';

  @override
  String get compVoiceNeedsConsent =>
      'AI ഉപയോഗിക്കാൻ കമ്പാനിയന് ആദ്യം നിങ്ങളുടെ അനുമതി വേണം. അനുവദിക്കാൻ പകരം ടൈപ്പ് ചെയ്യുക എന്നതിൽ ടാപ്പ് ചെയ്യുക.';

  @override
  String get compVoiceNothingLost =>
      'ഒന്നും നഷ്ടപ്പെട്ടിട്ടില്ല. അൽപ്പസമയം കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get compSourceSheetTitle => 'ഉറവിടം';

  @override
  String get compExplainsTitle =>
      'കമ്പാനിയൻ വിശദീകരിക്കുന്നു, രോഗനിർണയം നടത്തുന്നില്ല';

  @override
  String get compExplainsBody =>
      'അംഗീകൃത ഉറവിടങ്ങളിൽ നിന്ന് എടുത്ത് AI എഴുതുന്നതാണ് ഉത്തരങ്ങൾ. യോഗ്യതയുള്ള ഒരു പ്രൊഫഷണലിന് മാത്രമേ രോഗനിർണയം നടത്താനോ ചികിത്സ നിർദ്ദേശിക്കാനോ കഴിയൂ.';

  @override
  String get compUrgentHelp => 'അടിയന്തര സഹായം';

  @override
  String compUrgentBody(String crisisLine) {
    return 'നിങ്ങൾക്ക് സുരക്ഷിതമല്ലെന്നോ പ്രതിസന്ധിയിലാണെന്നോ തോന്നുന്നുവെങ്കിൽ, കാത്തിരിക്കേണ്ടതില്ല. പ്രാദേശിക അടിയന്തര സേവനങ്ങളെ ബന്ധപ്പെടുക, അല്ലെങ്കിൽ $crisisLine വിളിക്കുക. അവർ രാവും പകലും സൗജന്യമായും രഹസ്യമായും മറുപടി നൽകുന്നു.';
  }

  @override
  String get compUrgentAiNote =>
      'കമ്പാനിയൻ ഒരു AI ആണ്, നിങ്ങളുടെ അടുത്തേക്ക് സഹായം അയയ്ക്കാൻ അതിന് കഴിയില്ല.';

  @override
  String get compOpenHelpNow => 'ഇപ്പോൾ സഹായം തുറക്കുക';

  @override
  String get compTalkToProfessional => 'ഒരു പ്രൊഫഷണലുമായി സംസാരിക്കുക';

  @override
  String get compMenuTitle => 'സംഭാഷണങ്ങളും സ്വകാര്യതയും';

  @override
  String get compPrivateConversation => 'സ്വകാര്യ സംഭാഷണം';

  @override
  String get compPrivateOn =>
      'ഓൺ: ഈ സംഭാഷണം സേവ് ചെയ്യില്ല, സംഗ്രഹവും സൂക്ഷിക്കില്ല.';

  @override
  String get compPrivateOff =>
      'ഓഫ്: നിങ്ങളുടെ ചരിത്രത്തിൽ സേവ് ചെയ്യും, നിങ്ങൾക്ക് മാത്രം കാണാം.';

  @override
  String get compConversationHistory => 'സംഭാഷണ ചരിത്രം';

  @override
  String get compNewConversation => 'പുതിയ സംഭാഷണം';

  @override
  String get compEndSummarise => 'അവസാനിപ്പിച്ച് സംഗ്രഹിക്കുക';

  @override
  String get compShownOnceDiscarded =>
      'ഒരിക്കൽ കാണിക്കും, തുടർന്ന് നീക്കം ചെയ്യും';

  @override
  String get compDeleteThisConversation => 'ഈ സംഭാഷണം ഡിലീറ്റ് ചെയ്യുക';

  @override
  String get compConversationDeleted => 'സംഭാഷണം ഡിലീറ്റ് ചെയ്തു';

  @override
  String get compDeleteAllTitle => 'എല്ലാ സംഭാഷണങ്ങളും ഡിലീറ്റ് ചെയ്യണോ?';

  @override
  String get compDeleteOneTitle => 'ഈ സംഭാഷണം ഡിലീറ്റ് ചെയ്യണോ?';

  @override
  String get compDeleteAllBody =>
      'എല്ലാ സംഭാഷണങ്ങളും സംഗ്രഹങ്ങളും നിങ്ങളുടെ അക്കൗണ്ടിൽ നിന്ന് ഉടൻ നീക്കം ചെയ്യും. ഇത് പഴയപടിയാക്കാൻ കഴിയില്ല.';

  @override
  String get compDeleteOneBody =>
      'സന്ദേശങ്ങളും സംഗ്രഹവും നിങ്ങളുടെ അക്കൗണ്ടിൽ നിന്ന് ഉടൻ നീക്കം ചെയ്യും. ഇത് പഴയപടിയാക്കാൻ കഴിയില്ല.';

  @override
  String get compDeleteAll => 'എല്ലാം ഡിലീറ്റ് ചെയ്യുക';

  @override
  String get compDelete => 'ഡിലീറ്റ് ചെയ്യുക';

  @override
  String get compStopSharing => 'സംഗ്രഹം പങ്കിടുന്നത് നിർത്തുക';

  @override
  String compShareWith(String name) {
    return '$name-മായി സംഗ്രഹം പങ്കിടുക';
  }

  @override
  String get compYourProfessional => 'നിങ്ങളുടെ പ്രൊഫഷണൽ';

  @override
  String get compSharedSubtitle =>
      'നിങ്ങളുടെ പ്രൊഫഷണലിന് ഈ സംഗ്രഹം കാണാം, സന്ദേശങ്ങൾ കാണാനാകില്ല.';

  @override
  String get compShareSubtitle =>
      'സംഗ്രഹം മാത്രമേ പങ്കിടൂ, സന്ദേശങ്ങൾ ഒരിക്കലും പങ്കിടില്ല.';

  @override
  String get compShareNeedsSummary =>
      'സേവ് ചെയ്ത സംഗ്രഹം മാത്രമേ പങ്കിടാനാകൂ. ആദ്യം സംഭാഷണം അവസാനിപ്പിച്ച് സംഗ്രഹിക്കുക.';

  @override
  String get compSharingStopped => 'പങ്കിടൽ നിർത്തി';

  @override
  String get compSummaryShared => 'സംഗ്രഹം പങ്കിട്ടു';

  @override
  String get compDeleteConversation => 'സംഭാഷണം ഡിലീറ്റ് ചെയ്യുക';

  @override
  String get compPreviewStateTitle => 'കമ്പാനിയൻ അവസ്ഥയുടെ പ്രിവ്യൂ';

  @override
  String get compPrevIntro => 'ആമുഖം';

  @override
  String get compPrevStreaming => 'മറുപടി വരുന്നു';

  @override
  String get compPrevStreamingDesc =>
      'ടൈപ്പിംഗ് ഡോട്ടുകൾ, തുടർന്ന് വാക്കുകൾ വരുന്നു';

  @override
  String get compPrevFailed => 'മറുപടി പരാജയപ്പെട്ടു';

  @override
  String get compPrevFailedDesc =>
      'ഓഫ്‌ലൈൻ അല്ലെങ്കിൽ പ്രൊവൈഡർ പിശക്, വീണ്ടും ശ്രമിക്കാനുള്ള ഓപ്ഷനോടെ';

  @override
  String get compPrevSafety => 'സുരക്ഷാ ഇടക്കുറിപ്പ്';

  @override
  String get compPrevSafetyDesc =>
      'ഒരു സന്ദേശം സുരക്ഷാ ആശങ്ക ഉയർത്തുമ്പോൾ കാണിക്കുന്നത്';

  @override
  String get compPrevNewDesc =>
      'നിർദ്ദേശിച്ച പ്രോംപ്റ്റുകളോടുകൂടിയ ശൂന്യമായ ചാറ്റ്';

  @override
  String get compPrevPrivateDesc => 'ചരിത്രത്തിൽ സേവ് ചെയ്യില്ല';

  @override
  String get compPrevTopics => 'നിർദ്ദേശിച്ച വിഷയങ്ങൾ';

  @override
  String get compPrevReflectDesc => '4 പ്രോംപ്റ്റുകൾ';

  @override
  String get compPrevSummaryDesc => 'സംഗ്രഹം, പ്രവർത്തനം, റഫറൽ';

  @override
  String get compClose => 'അടയ്ക്കുക';

  @override
  String get compOrbIntroLabel => 'കമ്പാനിയൻ ഓർബ്';

  @override
  String get compIntroTitle => 'നിങ്ങളുടെ കമ്പാനിയനെ പരിചയപ്പെടൂ';

  @override
  String get compIntroBody =>
      'ഉറക്കെ ചിന്തിക്കാൻ കൂട്ടായി ഒരു AI. അത് കേൾക്കുന്നു, കേട്ടത് നിങ്ങളിലേക്ക് പ്രതിഫലിപ്പിക്കുന്നു, ചെറിയ അടുത്ത ചുവടുകൾ നിർദ്ദേശിക്കുന്നു.';

  @override
  String get compDiscAiLead => 'ഇതൊരു AI ആണ്, ക്ലിനിഷ്യനല്ല.';

  @override
  String get compDiscAiBody =>
      'ഇതിന് രോഗനിർണയം നടത്താനോ മരുന്ന് കുറിക്കാനോ നിങ്ങളുടെ പ്രൊഫഷണലിന്റെ കെയർ പ്ലാൻ മാറ്റാനോ കഴിയില്ല.';

  @override
  String get compDiscPrivateLead =>
      'സംഭാഷണങ്ങൾ നിങ്ങൾക്ക് മാത്രം സ്വകാര്യമാണ്.';

  @override
  String get compDiscPrivateBody =>
      'ഇഷ്ടമുള്ളപ്പോൾ ഏതെങ്കിലുമോ എല്ലാമോ ഡിലീറ്റ് ചെയ്യാം.';

  @override
  String get compDiscUrgentLead => 'കാര്യങ്ങൾ അടിയന്തരമായി തോന്നുന്നുവെങ്കിൽ,';

  @override
  String get compDiscUrgentBody =>
      'ഉടൻ സഹായിക്കാൻ കഴിയുന്ന ആളുകളിലേക്ക് അത് നിങ്ങളെ നയിക്കും.';

  @override
  String get compStartTalking => 'സംസാരിച്ചു തുടങ്ങുക';

  @override
  String get compUseVoice => 'പകരം ശബ്ദം ഉപയോഗിക്കുക';

  @override
  String get compIntroConsent =>
      'തുടങ്ങുന്നതിലൂടെ, നിങ്ങൾ എഴുതുന്നതോ പറയുന്നതോ പ്രോസസ്സ് ചെയ്യാൻ AI-യെ നിങ്ങൾ അനുവദിക്കുന്നു. സ്വകാര്യതയിൽ ഏത് സമയത്തും ഇത് ഓഫാക്കാം.';

  @override
  String get compStartConversation => 'ഒരു സംഭാഷണം തുടങ്ങുക';

  @override
  String get compWhatsOnMind => 'നിങ്ങളുടെ മനസ്സിൽ എന്താണ്?';

  @override
  String get compFollowGuide => 'അല്ലെങ്കിൽ ഒരു ഗൈഡ് പിന്തുടരുക';

  @override
  String get compGuidedReflection => 'ഗൈഡഡ് ആത്മവിചിന്തനം';

  @override
  String get compReflectMeta => '4 പ്രോംപ്റ്റുകൾ · 5 മിനിറ്റ്';

  @override
  String get compMoodCheckIn => 'മൂഡ് ചെക്ക്-ഇൻ';

  @override
  String get compOneMin => '1 മിനിറ്റ്';

  @override
  String get compMoodQuestion => 'ഇപ്പോൾ നിങ്ങൾക്ക് എങ്ങനെ തോന്നുന്നു?';

  @override
  String get compMoodWordsQuestion => 'യോജിക്കുന്ന വാക്കുകൾ ഏതെങ്കിലും?';

  @override
  String get compMoodNoteLabel => 'വേണമെങ്കിൽ ഒരു കുറിപ്പ് ചേർക്കുക';

  @override
  String get compMoodNoteHint => 'ഇതിന് പിന്നിൽ എന്താണ്?';

  @override
  String get compMoodNoteHelper => 'നിങ്ങൾക്ക് മാത്രമേ ഇത് കാണാനാകൂ.';

  @override
  String get compSaveCheckIn => 'ചെക്ക്-ഇൻ സേവ് ചെയ്യുക';

  @override
  String compMoodMessage(String mood) {
    return 'മൂഡ് ചെക്ക്-ഇൻ: $mood.';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return 'മൂഡ് ചെക്ക്-ഇൻ: $mood. യോജിക്കുന്ന വാക്കുകൾ: $words.';
  }

  @override
  String get compCheckInSaved => 'ചെക്ക്-ഇൻ സേവ് ചെയ്തു';

  @override
  String compReflectProgress(int current, int total) {
    return 'ഗൈഡഡ് ആത്മവിചിന്തനം · $current / $total';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return 'പ്രോംപ്റ്റ് $current / $total';
  }

  @override
  String get compFinish => 'പൂർത്തിയാക്കുക';

  @override
  String get compCompanion => 'കമ്പാനിയൻ';

  @override
  String get compReflectNote =>
      'ഒരു വാക്യം ധാരാളം. ശരിയായ ഉത്തരം എന്നൊന്നില്ല.';

  @override
  String get compReflectHint => 'ഇഷ്ടമുള്ളത്ര കൂടുതലോ കുറവോ എഴുതുക';

  @override
  String get compSayItInstead => 'പകരം പറയുക';

  @override
  String get compSkipThis => 'ഇത് ഒഴിവാക്കുക';

  @override
  String get compFinishReflection => 'ആത്മവിചിന്തനം പൂർത്തിയാക്കുക';

  @override
  String get compNextPrompt => 'അടുത്ത പ്രോംപ്റ്റ്';

  @override
  String get compSummaryPrivateBody =>
      'ഈ സംഗ്രഹം ഒരിക്കൽ മാത്രം കാണിക്കും, സേവ് ചെയ്യില്ല.';

  @override
  String get compSummaryWriting =>
      'ഒരു ചെറിയ സംഗ്രഹം എഴുതുന്നു. AI പ്രവർത്തിക്കുന്നത് Mettafy-യുടെ സ്വന്തം സെർവറിലാണ്, അതിനാൽ ഇതിന് ഒരു മിനിറ്റ് വരെ എടുത്തേക്കാം.';

  @override
  String get compSummaryErrorTitle => 'സംഗ്രഹം എഴുതാൻ കഴിഞ്ഞില്ല';

  @override
  String get compNothingToSummarise => 'സംഗ്രഹിക്കാൻ ഇതുവരെ ഒന്നുമില്ല';

  @override
  String get compNothingToSummariseBody =>
      'ആദ്യം കമ്പാനിയനോട് അൽപ്പം സംസാരിക്കൂ, എന്നിട്ട് ഇവിടേക്ക് തിരിച്ചുവരൂ.';

  @override
  String get compBackToConversation => 'സംഭാഷണത്തിലേക്ക് മടങ്ങുക';

  @override
  String get compThisConversation => 'ഈ സംഭാഷണം';

  @override
  String get compRecommendedNext => 'അടുത്തതായി നിർദ്ദേശിക്കുന്നത്';

  @override
  String compActivityLine(String title, int minutes) {
    return '$title · $minutes മിനിറ്റ്';
  }

  @override
  String compActivityLineReason(String title, int minutes, String reason) {
    return '$title · $minutes മിനിറ്റ് · $reason';
  }

  @override
  String compMinutes(int minutes) {
    return '$minutes മിനിറ്റ്';
  }

  @override
  String compMinutesReason(int minutes, String reason) {
    return '$minutes മിനിറ്റ് · $reason';
  }

  @override
  String compActivitySuggested(int minutes) {
    return '$minutes മിനിറ്റ് · നിങ്ങളുടെ കമ്പാനിയൻ നിർദ്ദേശിച്ചത്';
  }

  @override
  String get compTalkPersonTitle => 'ഒരാളോട് സംസാരിക്കുന്നത് സഹായിക്കുമോ?';

  @override
  String get compTalkPersonBody =>
      'ഇത് വീണ്ടും വീണ്ടും വരുന്നുണ്ടെങ്കിൽ, ഒരു സൈക്കോളജിസ്റ്റിനോ കൗൺസലർക്കോ നിങ്ങളോടൊപ്പം അതിൽ പ്രവർത്തിക്കാൻ കഴിയും. കമ്പാനിയന് അതിന് പകരമാകാൻ കഴിയില്ല.';

  @override
  String get compSeeProfessionals => 'പ്രൊഫഷണലുകളെ കാണുക';

  @override
  String compSummaryLabelAi(String label) {
    return '$label. ഈ സംഭാഷണത്തിൽ നിന്ന് AI എഴുതിയത്.';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label. AI ലഭ്യമല്ലാതിരുന്നതിനാൽ ഒരു നിശ്ചിത ടെംപ്ലേറ്റിൽ നിന്ന് എഴുതിയത്.';
  }

  @override
  String compLabelSentence(String label) {
    return '$label.';
  }

  @override
  String get compSummariesDisclaimer =>
      'സംഗ്രഹങ്ങൾ AI എഴുതുന്നതാണ്. അവ ക്ലിനിക്കൽ വിലയിരുത്തലല്ല.';

  @override
  String get compSessionSummary => 'സെഷൻ സംഗ്രഹം';

  @override
  String get compAutomaticSummary => 'സ്വയമേവയുള്ള സംഗ്രഹം';

  @override
  String get compAiSummary => 'AI സംഗ്രഹം';

  @override
  String get compSaveToInsights => 'ഉൾക്കാഴ്ചകളിൽ സേവ് ചെയ്യുക';

  @override
  String get compDone => 'കഴിഞ്ഞു';

  @override
  String get compSavedToInsights => 'ഉൾക്കാഴ്ചകളിൽ സേവ് ചെയ്തു';

  @override
  String compIdentitySemantics(String title) {
    return '$title. AI, ക്ലിനിഷ്യനല്ല.';
  }

  @override
  String get compOrbLabel => 'കമ്പാനിയൻ ഓർബ്';

  @override
  String get compPrivateAiNotClinician => 'സ്വകാര്യം · AI · ക്ലിനിഷ്യനല്ല';

  @override
  String get compAiNotClinician => 'AI · ക്ലിനിഷ്യനല്ല';

  @override
  String get compSources => 'ഉറവിടങ്ങൾ';

  @override
  String compSourceSemantics(String label) {
    return 'ഉറവിടം: $label. വിശദാംശങ്ങൾ തുറക്കുന്നു';
  }

  @override
  String get compNeedHelpTitle => 'ഇപ്പോൾ സഹായം വേണോ?';

  @override
  String compNeedHelpBody(String crisisLine) {
    return 'നിങ്ങൾക്ക് സുരക്ഷിതമല്ലെന്നോ പ്രതിസന്ധിയിലാണെന്നോ തോന്നുന്നുവെങ്കിൽ, പ്രാദേശിക അടിയന്തര സേവനങ്ങളെയോ $crisisLine-നെയോ ബന്ധപ്പെടുക. അവർ രാവും പകലും മറുപടി നൽകുന്നു.';
  }

  @override
  String get compSafetyQuestion => 'നിങ്ങൾ ഇപ്പോൾ സുരക്ഷിതരാണോ?';

  @override
  String compSafetyBody(String crisisLine) {
    return 'ഇത് നിങ്ങൾ ഒറ്റയ്ക്ക് നേരിടേണ്ടതില്ല. പരിശീലനം ലഭിച്ച ഒരാൾക്ക് ഇപ്പോൾ തന്നെ സൗജന്യമായും രഹസ്യമായും നിങ്ങളോട് സംസാരിക്കാനാകും: $crisisLine.';
  }

  @override
  String get compGetHelpNow => 'ഇപ്പോൾ സഹായം നേടുക';

  @override
  String get compFindProfessional => 'പ്രൊഫഷണലിനെ കണ്ടെത്തുക';

  @override
  String get compSafeForNow => 'തൽക്കാലം എനിക്ക് അപകടമൊന്നുമില്ല';

  @override
  String get compPrivateNotSaved =>
      'സ്വകാര്യ സംഭാഷണം · ചരിത്രത്തിൽ സേവ് ചെയ്യില്ല';

  @override
  String compPrivateToYou(String when) {
    return 'നിങ്ങൾക്ക് മാത്രം · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String get compThinking => 'കമ്പാനിയൻ ആലോചിക്കുന്നു';

  @override
  String get compAiRestingTitle => 'AI ഇപ്പോൾ വിശ്രമത്തിലാണ്';

  @override
  String get compAiRestingBody =>
      'അത് AI-യുടെ മറുപടിയല്ല, ഒരു നിശ്ചിത മറുപടിയായിരുന്നു. നിങ്ങളുടെ സന്ദേശം സേവ് ചെയ്തിട്ടുണ്ട്. ഒന്നോ രണ്ടോ മിനിറ്റ് കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get compCouldNotReplyTitle => 'കമ്പാനിയന് മറുപടി നൽകാൻ കഴിഞ്ഞില്ല';

  @override
  String get compCouldNotReplyBody =>
      'നിങ്ങളുടെ സന്ദേശം സേവ് ചെയ്തിട്ടുണ്ട്. വീണ്ടും ശ്രമിക്കുക, അല്ലെങ്കിൽ പിന്നീട് വരിക.';

  @override
  String get compRetry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get compEmptyBody =>
      'ടൈപ്പ് ചെയ്യുക, അല്ലെങ്കിൽ ശബ്ദം ഉപയോഗിക്കുക. സഹായകരമെങ്കിൽ താഴെ നിന്ന് ഒരു തുടക്കം തിരഞ്ഞെടുക്കുക.';

  @override
  String get compSafetyFirst => 'സുരക്ഷ ആദ്യം';

  @override
  String get compFixedReply => 'നിശ്ചിത മറുപടി · AI ലഭ്യമായിരുന്നില്ല';

  @override
  String get compYouSaid => 'നിങ്ങൾ പറഞ്ഞത്';

  @override
  String get compCompanionSaid => 'കമ്പാനിയൻ പറഞ്ഞത്';

  @override
  String get compConsentTitle =>
      'നിങ്ങളുടെ സന്ദേശങ്ങൾ വായിക്കാൻ AI-യെ അനുവദിക്കണോ?';

  @override
  String get compConsentBody =>
      'നിങ്ങൾ എഴുതുന്നത് AI ഉപയോഗിച്ച് പ്രോസസ്സ് ചെയ്യാൻ കമ്പാനിയന് നിങ്ങളുടെ അനുമതി വേണം. ഇത് Mettafy-യുടെ സ്വന്തം സെർവറിലാണ് പ്രവർത്തിക്കുന്നത്, രോഗനിർണയത്തിന് ഒരിക്കലും ഉപയോഗിക്കില്ല, സ്വകാര്യതയിൽ ഏത് സമയത്തും നിങ്ങൾക്ക് ഇത് ഓഫാക്കാം.';

  @override
  String get compSaving => 'സേവ് ചെയ്യുന്നു…';

  @override
  String get compAllowContinue => 'അനുവദിച്ച് തുടരുക';

  @override
  String get compHelpNow => 'ഇപ്പോൾ സഹായം';

  @override
  String get compMessageField => 'നിങ്ങളുടെ കമ്പാനിയന് സന്ദേശം അയയ്ക്കുക';

  @override
  String get compSwitchToVoice => 'ശബ്ദത്തിലേക്ക് മാറുക';

  @override
  String get compShowWholeReply => 'മുഴുവൻ മറുപടിയും കാണിക്കുക';

  @override
  String get compSend => 'അയയ്ക്കുക';

  @override
  String get compHistoryPrivacy =>
      'നിങ്ങൾക്ക് മാത്രമേ ഇവ കാണാനാകൂ. നിങ്ങൾ ഒരു സംഭാഷണത്തിന്റെ സംഗ്രഹം പങ്കിടാൻ തീരുമാനിച്ചാൽ മാത്രമേ പ്രൊഫഷണലുകൾ അത് കാണൂ.';

  @override
  String get compConvoActions =>
      'ഈ സംഭാഷണം ഡിലീറ്റ് ചെയ്യുക അല്ലെങ്കിൽ പങ്കിടുക';

  @override
  String get compNoConversations => 'സംഭാഷണങ്ങളൊന്നുമില്ല';

  @override
  String get compNoConversationsBody =>
      'നിങ്ങൾ സൂക്ഷിക്കുന്ന സംഭാഷണങ്ങൾ ഇവിടെ കാണാം. സ്വകാര്യ സംഭാഷണങ്ങൾ ഒരിക്കലും സേവ് ചെയ്യില്ല.';

  @override
  String get compAllDeleted => 'എല്ലാ സംഭാഷണങ്ങളും ഡിലീറ്റ് ചെയ്തു';

  @override
  String get compDeleteAllConversations =>
      'എല്ലാ സംഭാഷണങ്ങളും ഡിലീറ്റ് ചെയ്യുക';

  @override
  String get compNotSummarised => 'ഇതുവരെ സംഗ്രഹിച്ചിട്ടില്ല';

  @override
  String get compNotSummarisedBody =>
      'ഒരു ചെറിയ സംഗ്രഹം ചേർക്കാൻ സംഭാഷണം തുറന്ന് അവസാനിപ്പിച്ച് സംഗ്രഹിക്കുക തിരഞ്ഞെടുക്കുക.';

  @override
  String get compContinueConversation => 'സംഭാഷണം തുടരുക';

  @override
  String get compHistoryLoadError =>
      'നിങ്ങളുടെ സംഭാഷണങ്ങൾ ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String get compCheckConnection =>
      'നിങ്ങളുടെ കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get compConversations => 'സംഭാഷണങ്ങൾ';

  @override
  String get compHistorySubtitle =>
      'നിങ്ങൾ സംസാരിച്ചതിന്റെ സംഗ്രഹങ്ങൾ. ഇഷ്ടമുള്ളപ്പോൾ ഏതും ഡിലീറ്റ് ചെയ്യാം.';

  @override
  String get compBackToChat => 'ചാറ്റിലേക്ക് മടങ്ങുക';

  @override
  String get compVoicePreviewTitle => 'വോയ്സ് മോഡ് പ്രിവ്യൂ';

  @override
  String get compPreviewVoiceModes => 'വോയ്സ് മോഡുകളുടെ പ്രിവ്യൂ';

  @override
  String get compMinimiseVoice => 'വോയ്സ് ചെറുതാക്കുക';

  @override
  String get compVoiceSemantics => 'വോയ്സ്. AI, ക്ലിനിഷ്യനല്ല.';

  @override
  String get compVoice => 'വോയ്സ്';

  @override
  String get compCaptionsOn => 'അടിക്കുറിപ്പുകൾ ഓൺ';

  @override
  String get compCaptionsOff => 'അടിക്കുറിപ്പുകൾ ഓഫ്';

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
    return 'ഇപ്പോൾ സഹായം നേടുക · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => 'പകരം ടൈപ്പ് ചെയ്യുക';

  @override
  String get compEndVoice => 'വോയ്സ് സംഭാഷണം അവസാനിപ്പിക്കുക';

  @override
  String get compTranscript => 'ട്രാൻസ്ക്രിപ്റ്റ്';

  @override
  String get compTranscriptNote =>
      'ഈ സംഭാഷണത്തോടൊപ്പം സേവ് ചെയ്തു. ഓഡിയോ സൂക്ഷിക്കുന്നില്ല.';

  @override
  String get compYou => 'നിങ്ങൾ';

  @override
  String get compTypeWhatYouWouldSay =>
      'നിങ്ങൾ പറയാനുദ്ദേശിക്കുന്നത് ടൈപ്പ് ചെയ്യുക';

  @override
  String get compBackToHome => 'ഹോമിലേക്ക് മടങ്ങുക';

  @override
  String get compAiCompanion => 'AI കമ്പാനിയൻ';

  @override
  String get compPreviewStates => 'കമ്പാനിയൻ അവസ്ഥകളുടെ പ്രിവ്യൂ';

  @override
  String get compAnAiNotClinician => 'ഒരു AI, ക്ലിനിഷ്യനല്ല';

  @override
  String get compPanelBody =>
      'ഇത് കേൾക്കുകയും ചെറിയ അടുത്ത ചുവടുകൾ നിർദ്ദേശിക്കുകയും ചെയ്യുന്നു. ഇതിന് രോഗനിർണയം നടത്താനോ മരുന്ന് കുറിക്കാനോ നിങ്ങളുടെ കെയർ പ്ലാൻ മാറ്റാനോ കഴിയില്ല. ഉത്തരങ്ങൾ അവയുടെ ഉറവിടങ്ങൾ കാണിക്കുന്നു.';

  @override
  String get compGuides => 'ഗൈഡുകൾ';

  @override
  String get compSummaryOfConversation => 'ഈ സംഭാഷണത്തിന്റെ AI സംഗ്രഹം';

  @override
  String get compSuggestedForYou => 'നിങ്ങൾക്കായി നിർദ്ദേശിച്ചത്';

  @override
  String get compPrivacy => 'സ്വകാര്യത';

  @override
  String get compPrivateShort =>
      'ചരിത്രത്തിൽ സേവ് ചെയ്യില്ല, സംഗ്രഹം സൂക്ഷിക്കില്ല.';

  @override
  String get compWellbeingDisclaimer =>
      'Mettafy ക്ഷേമത്തിന് പിന്തുണ നൽകുന്നു. ഇത് രോഗനിർണയം നടത്തുന്നില്ല.';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => 'ഇന്ത്യൻ ഭാഷകൾ';

  @override
  String get languageGlobalGroup => 'മറ്റ് ഭാഷകൾ';

  @override
  String get languageCrisisTitle => 'പ്രതിസന്ധി വിവരങ്ങൾ പ്രാദേശികമായി തുടരും';

  @override
  String languageCrisisBody(String crisisLine) {
    return 'നിങ്ങൾ ഏത് ഭാഷ തിരഞ്ഞെടുത്താലും, ഇപ്പോൾ സഹായം എന്നതിൽ $crisisLine-ഉം ഇന്ത്യയിലെ അടിയന്തര സേവനങ്ങളും എപ്പോഴും കാണിക്കും.';
  }

  @override
  String get languageAiTitle => 'കമ്പാനിയൻ നിങ്ങളുടെ ഭാഷ സംസാരിക്കും';

  @override
  String get languageAiNote =>
      'നിങ്ങൾ തിരഞ്ഞെടുക്കുന്ന ഭാഷയിലാണ് കമ്പാനിയൻ മറുപടി നൽകുക. ഞങ്ങൾ ഇത് മെച്ചപ്പെടുത്തുന്നതുവരെ ചില ഉത്തരങ്ങൾ ഇംഗ്ലീഷിലേതിനേക്കാൾ ലളിതമായേക്കാം.';

  @override
  String get languageSaveFailed =>
      'ഈ ഉപകരണത്തിൽ മാറ്റി. നിങ്ങളുടെ അക്കൗണ്ടിൽ സേവ് ചെയ്യാൻ കഴിഞ്ഞില്ല; അടുത്ത തവണ വീണ്ടും ശ്രമിക്കും.';

  @override
  String engageWelcomeDay(int day, int total) {
    return '$total-ൽ ദിവസം $day';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return '$total-ൽ $done പൂർത്തിയായി';
  }

  @override
  String get engageMilestoneThanks => 'നന്ദി';

  @override
  String get engageRecapSee => 'നിങ്ങളുടെ ഉൾക്കാഴ്ചകൾ കാണുക';

  @override
  String get engageProgrammes => 'പ്രോഗ്രാമുകൾ';

  @override
  String get engageProgrammesIntro =>
      'നിശ്ചിത ദിവസങ്ങളിലേക്ക്, ദിവസവും കുറച്ച് മിനിറ്റുകൾ. നിങ്ങളുടെ വേഗത്തിൽ പോകുക: നിങ്ങൾ തയ്യാറാകുന്നത് വരെ ഓരോ ദിവസവും നിങ്ങൾക്കായി കാത്തിരിക്കും.';

  @override
  String get engageProgrammesExploreBody =>
      'ഉറക്കം, ശാന്തത, സമ്മർദ്ദം എന്നിവയ്ക്കായി മാർഗ്ഗനിർദ്ദേശമുള്ള ദിവസങ്ങൾ.';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return '$days ദിവസം · ദിവസവും $minutes മിനിറ്റ്';
  }

  @override
  String get engageWhyCheck =>
      'നിങ്ങളുടെ സമീപകാല ക്ഷേമ പരിശോധന അടിസ്ഥാനമാക്കി നിർദ്ദേശിച്ചത്';

  @override
  String get engageWhyGoal => 'നിങ്ങൾ തിരഞ്ഞെടുത്ത ലക്ഷ്യത്തിന് ചേരുന്നു';

  @override
  String get engageDraft => 'ഡ്രാഫ്റ്റ് · ക്ലിനിക്കൽ അവലോകനത്തിലാണ്';

  @override
  String get engageStart => 'പ്രോഗ്രാം തുടങ്ങുക';

  @override
  String get engageContinue => 'തുടരുക';

  @override
  String engageProgress(int done, int total) {
    return '$total-ൽ $done ദിവസം';
  }

  @override
  String engageDay(int n) {
    return 'ദിവസം $n';
  }

  @override
  String get engageDayOpens => 'മുൻ ദിവസത്തിന് ശേഷം തുറക്കും';

  @override
  String get engageOpenPractice => 'പരിശീലനം തുറക്കുക';

  @override
  String get engageReflectOn => 'ചിന്തിക്കാൻ';

  @override
  String engageMarkDone(int n) {
    return 'ദിവസം $n പൂർത്തിയായി എന്ന് അടയാളപ്പെടുത്തുക';
  }

  @override
  String engageDayDone(int n) {
    return 'ദിവസം $n പൂർത്തിയായി.';
  }

  @override
  String get engageFinished => 'പൂർത്തിയായി. സഹായിച്ചതെല്ലാം കൂടെ വയ്ക്കുക.';

  @override
  String get engageStartAgain => 'വീണ്ടും തുടങ്ങുക';

  @override
  String get engageLeave => 'ഈ പ്രോഗ്രാം നിർത്തുക';

  @override
  String engageLeaveTitle(String title) {
    return '$title നിർത്തണോ?';
  }

  @override
  String get engageLeaveBody =>
      'പിന്നീട് വീണ്ടും തുടങ്ങിയാൽ, ഇത് ദിവസം 1 മുതൽ ആരംഭിക്കും.';

  @override
  String get engageLeaveYes => 'നിർത്തുക';

  @override
  String engageSwitchTitle(String title) {
    return '$title തുടങ്ങണോ?';
  }

  @override
  String engageSwitchBody(String current) {
    return 'ഇത് $current നിർത്തും. ഒരു സമയം ഒരു പ്രോഗ്രാം മാത്രമാകുമ്പോൾ കാര്യങ്ങൾ ലഘുവായിരിക്കും.';
  }

  @override
  String get engageSwitchYes => 'ഇത് തുടങ്ങുക';

  @override
  String get engageTodayInProgramme => 'നിങ്ങളുടെ പ്രോഗ്രാമിൽ ഇന്ന്';

  @override
  String engageTry(String title) {
    return '$title പരീക്ഷിക്കുക';
  }

  @override
  String get engageNotNow => 'ഇപ്പോൾ വേണ്ട';

  @override
  String get engageNoProgrammes => 'ഇതുവരെ പ്രോഗ്രാമുകളൊന്നുമില്ല';

  @override
  String get engageNoProgrammesBody =>
      'അവലോകനം കഴിഞ്ഞാൽ പുതിയ പ്രോഗ്രാമുകൾ ഇവിടെ കാണാം.';

  @override
  String homeGoodMorning(String name) {
    return 'സുപ്രഭാതം, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'ശുഭ ഉച്ചതിരിഞ്ഞ്, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'ശുഭസായാഹ്നം, $name';
  }

  @override
  String homeWelcomeName(String name) {
    return 'സ്വാഗതം, $name';
  }

  @override
  String get homeGoodMorningPlain => 'സുപ്രഭാതം';

  @override
  String get homeGoodAfternoonPlain => 'ശുഭ ഉച്ചതിരിഞ്ഞ്';

  @override
  String get homeGoodEveningPlain => 'ശുഭസായാഹ്നം';

  @override
  String get homeWelcomePlain => 'സ്വാഗതം';

  @override
  String get homeNotifications => 'അറിയിപ്പുകൾ';

  @override
  String get homeYourProfile => 'നിങ്ങളുടെ പ്രൊഫൈൽ';

  @override
  String get homeWebSubtitleNew =>
      'ചെറിയ ചുവടുകൾ Mettafy-യെ നിങ്ങളുടേതാക്കും. ഏത് ക്രമത്തിലും ചെയ്യാം.';

  @override
  String get homeWebSubtitle =>
      'ഇന്ന് ഒരു പ്രവർത്തനം കൂടി ബാക്കി, വ്യാഴാഴ്ചത്തെ കൺസൾട്ടേഷൻ ഉറപ്പായി.';

  @override
  String get homeDailyCheckIn => 'ദിവസേനയുള്ള ചെക്ക്-ഇൻ';

  @override
  String get homeContinueRoutine => 'ദിനചര്യ തുടരുക';

  @override
  String get homePreviewStates => 'ഹോം അവസ്ഥകൾ പ്രിവ്യൂ ചെയ്യുക';

  @override
  String get homePreviewState => 'ഹോം അവസ്ഥ പ്രിവ്യൂ';

  @override
  String get homeNotDiagnoseFooter =>
      'Mettafy ക്ഷേമത്തിന് പിന്തുണ നൽകുന്നു. ഇത് രോഗനിർണയം നടത്തുന്നില്ല.';

  @override
  String get homeSignInToContinue => 'തുടരാൻ സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get homeLeadNewUser => 'പുതിയ ഉപയോക്താവ്';

  @override
  String get homeLeadReturning => 'തിരികെ വരുന്ന ഉപയോക്താവ്';

  @override
  String get homeLeadIncomplete => 'പൂർത്തിയാകാത്ത വിലയിരുത്തൽ';

  @override
  String get homeLeadCompleted => 'പൂർത്തിയായ വിലയിരുത്തൽ';

  @override
  String get homeLeadAppointment => 'വരാനിരിക്കുന്ന അപ്പോയിന്റ്മെന്റ്';

  @override
  String get homeLeadInactive => 'സമീപകാല പ്രവർത്തനമില്ല';

  @override
  String get homeLeadReview => 'പ്രൊഫഷണൽ അവലോകനം നിർദ്ദേശിക്കുന്നു';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return 'ഈ ആഴ്ച $total-ൽ $count ചെക്ക്-ഇനുകൾ';
  }

  @override
  String get homeOverviewEyebrowWide => 'ക്ഷേമ അവലോകനം · ഈ ആഴ്ച';

  @override
  String get homeThisWeek => 'ഈ ആഴ്ച';

  @override
  String get homeHeroTitle => 'കൂടുതൽ ശാന്തമായ സന്ധ്യകൾ';

  @override
  String homeHeroBodyWide(int count, int days) {
    return 'കഴിഞ്ഞ $days ദിവസങ്ങളിൽ $count ദിവസം നിങ്ങൾ ചെക്ക്-ഇൻ ചെയ്തു, രണ്ടാഴ്ച മുമ്പത്തേക്കാൾ കുറഞ്ഞ സമയം കൊണ്ട് ഇപ്പോൾ നിങ്ങൾ ശാന്തമാകുന്നു.';
  }

  @override
  String homeHeroBody(int count, int days) {
    return 'കഴിഞ്ഞ $days ദിവസങ്ങളിൽ $count ദിവസം നിങ്ങൾ ചെക്ക്-ഇൻ ചെയ്തു, ശാന്തമാകാൻ ഇപ്പോൾ കുറഞ്ഞ സമയം മതി.';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$total-ൽ $count';
  }

  @override
  String get homeStatCheckIns => 'ചെക്ക്-ഇനുകൾ';

  @override
  String homeMinutes(int minutes) {
    return '$minutes മിനിറ്റ്';
  }

  @override
  String get homeStatPractice => 'പരിശീലനം';

  @override
  String get homeStatAverageSleep => 'ശരാശരി ഉറക്കം';

  @override
  String get homeSeeInsights => 'ഉൾക്കാഴ്ചകൾ കാണുക';

  @override
  String get homeFirstStepsTitle => 'ഇത് നിങ്ങളുടേതാക്കാൻ മൂന്ന് ചെറിയ ചുവടുകൾ';

  @override
  String get homeFirstStepsBody =>
      'ഏത് ക്രമത്തിലും ചെയ്യാം, അല്ലെങ്കിൽ പിന്നീട് വരാം.';

  @override
  String get homeFirstStepAccount => 'നിങ്ങളുടെ അക്കൗണ്ട് സൃഷ്ടിക്കുക';

  @override
  String get homeFirstStepCheck => 'ക്ഷേമ പരിശോധന ചെയ്യുക';

  @override
  String get homeFirstStepBreathing => 'ഒരു ശ്വസന റീസെറ്റ് പരീക്ഷിക്കുക';

  @override
  String homeStepsDone(int done, int total) {
    return '$total-ൽ $done ചുവടുകൾ പൂർത്തിയായി';
  }

  @override
  String get homeResumeCheckTitle => 'നിങ്ങളുടെ ക്ഷേമ പരിശോധന തുടരുക';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return '$total-ൽ $answered എണ്ണത്തിന് ഉത്തരം നൽകി · ഏകദേശം $minutes മിനിറ്റ് ബാക്കി';
  }

  @override
  String homeAnswered(int answered, int total) {
    return '$total-ൽ $answered എണ്ണത്തിന് ഉത്തരം നൽകി';
  }

  @override
  String get homeResumeCheckSaved =>
      'ഇതുവരെയുള്ള നിങ്ങളുടെ ഉത്തരങ്ങൾ അക്കൗണ്ടിൽ സേവ് ചെയ്തിട്ടുണ്ട്.';

  @override
  String get homeResume => 'തുടരുക';

  @override
  String get homeResultReadyTitle => 'നിങ്ങളുടെ ക്ഷേമ പരിശോധനാ ഫലം തയ്യാർ';

  @override
  String get homeCompletedToday => 'ഇന്ന് പൂർത്തിയാക്കി';

  @override
  String get homeResultReadyBody =>
      'മിക്ക മേഖലകളും സാധാരണ പരിധിയിലാണ്. ഉറക്കമാണ് കുറച്ച് ശ്രദ്ധ അർഹിക്കുന്നതായി കാണുന്നത്.';

  @override
  String get homeScreeningNotDiagnosis =>
      'ഇതൊരു സ്ക്രീനിംഗ് ഫലമാണ്, രോഗനിർണയമല്ല.';

  @override
  String get homeViewResults => 'ഫലങ്ങൾ കാണുക';

  @override
  String get homeNoCatchUpTitle => 'ഒന്നും നികത്തേണ്ടതില്ല';

  @override
  String get homeNoCatchUpBody =>
      'കുറച്ച് നാളായി, അത് സാരമില്ല. ഒന്നും നഷ്ടപ്പെട്ടിട്ടില്ല. ഒരു മിനിറ്റിൽ നിന്ന് തുടങ്ങാം.';

  @override
  String get homeOneMinuteReset => 'ഒരു മിനിറ്റ് റീസെറ്റ്';

  @override
  String get homeLighterPlan => 'ലഘുവായ പ്ലാൻ';

  @override
  String get homeLighterPlanToast => 'ഇന്ന് ഒരു ചെറിയ പ്രവർത്തനം മാത്രം';

  @override
  String get homeReviewTitle => 'ഒരു പ്രൊഫഷണലിന്റെ അഭിപ്രായം സഹായിച്ചേക്കാം';

  @override
  String get homeReviewBody =>
      'യോഗ്യതയുള്ള ഒരു പ്രൊഫഷണലുമായി കാര്യങ്ങൾ സംസാരിക്കുന്നത് നല്ലതായിരിക്കാമെന്ന് നിങ്ങളുടെ സമീപകാല സ്ക്രീനിംഗ് സൂചിപ്പിക്കുന്നു. ഇതൊരു നിർദ്ദേശമാണ്, രോഗനിർണയമല്ല.';

  @override
  String get homeFindProfessional => 'ഒരു പ്രൊഫഷണലിനെ കണ്ടെത്തുക';

  @override
  String get homeNotNow => 'ഇപ്പോൾ വേണ്ട';

  @override
  String get homeToday => 'ഇന്ന്';

  @override
  String get homeTomorrow => 'നാളെ';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days ദിവസത്തിനുള്ളിൽ',
      one: '1 ദിവസത്തിനുള്ളിൽ',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return 'അപ്പോയിന്റ്മെന്റ് · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return 'വീഡിയോ കൺസൾട്ടേഷൻ · $minutes മിനിറ്റ്';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · വീഡിയോ, $minutes മിനിറ്റ്';
  }

  @override
  String get homeDetails => 'വിശദാംശങ്ങൾ';

  @override
  String get homeReschedule => 'സമയം മാറ്റുക';

  @override
  String get homeJoinOpens =>
      'തുടങ്ങുന്നതിന് 10 മിനിറ്റ് മുമ്പ് ജോയിൻ ചെയ്യാം.';

  @override
  String get homeAppointmentsEyebrow => 'അപ്പോയിന്റ്മെന്റുകൾ';

  @override
  String get homeNothingBooked => 'ഒന്നും ബുക്ക് ചെയ്തിട്ടില്ല';

  @override
  String get homeNothingBookedBody =>
      'ആരോടെങ്കിലും സംസാരിക്കണമെന്ന് തോന്നുമ്പോൾ, ഇവിടെ സമയം കണ്ടെത്താം.';

  @override
  String get homeMoodQuestion => 'ഇപ്പോൾ നിങ്ങൾക്ക് എങ്ങനെയുണ്ട്?';

  @override
  String get homeTapToCheckIn => 'ചെക്ക്-ഇൻ ചെയ്യാൻ ടാപ്പ് ചെയ്യുക';

  @override
  String homeCheckInSavedMood(String mood) {
    return 'ചെക്ക്-ഇൻ സേവ് ചെയ്തു · $mood';
  }

  @override
  String get homeAddDetail => 'വിശദാംശം ചേർക്കുക';

  @override
  String get homeRoutineLoadError => 'നിങ്ങളുടെ ദിനചര്യ ലോഡ് ആയില്ല';

  @override
  String get homeDailyPlan => 'ദിവസേനയുള്ള പ്രവർത്തന പ്ലാൻ';

  @override
  String get homeTodaysRoutine => 'ഇന്നത്തെ ദിനചര്യ';

  @override
  String homeDoneCount(int done, int total) {
    return '$total-ൽ $done പൂർത്തിയായി';
  }

  @override
  String get homeSeeAll => 'എല്ലാം കാണുക';

  @override
  String get homeNothingPlanned =>
      'ഇന്നത്തേക്ക് ഒന്നും പ്ലാൻ ചെയ്തിട്ടില്ല. വിശ്രമവും പ്രധാനമാണ്.';

  @override
  String homeRoutineMeta(String slot, int minutes) {
    return '$slot · $minutes മിനിറ്റ്';
  }

  @override
  String homeRoutineMetaWeb(String slot, int minutes, String category) {
    return '$slot · $minutes മിനിറ്റ് · $category';
  }

  @override
  String homeRoutineRowLabel(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String homeRoutineSkipped(String meta) {
    return '$meta · ഒഴിവാക്കി';
  }

  @override
  String get homeReplaceOrSkip => 'മാറ്റുക അല്ലെങ്കിൽ ഒഴിവാക്കുക';

  @override
  String get homeNotTodayTitle => 'ഇന്ന് വേണ്ടേ?';

  @override
  String get homeSwapShorter => 'ഇതിലും ചെറിയ ഒന്നിലേക്ക് മാറ്റുക';

  @override
  String get homeSwappedToast => '3 മിനിറ്റ് ഗ്രൗണ്ടിംഗിലേക്ക് മാറ്റി';

  @override
  String get homeSkipKeepWeek => 'ഇന്നത്തേക്ക് ഒഴിവാക്കുക';

  @override
  String get homeSkippedToast => 'ഒഴിവാക്കി. അത് തികച്ചും കുഴപ്പമില്ല.';

  @override
  String get homeTalkItThrough => 'സംസാരിച്ച് നോക്കാം';

  @override
  String get homeTalkPrompt => 'ഇതിനെക്കുറിച്ച് സംസാരിക്കണോ?';

  @override
  String get homeAiCompanion => 'AI കമ്പാനിയൻ';

  @override
  String get homeHumanSupport => 'മനുഷ്യ പിന്തുണ';

  @override
  String get homeAiNotClinician => 'AI · ക്ലിനീഷ്യൻ അല്ല';

  @override
  String get homeCompanionPrompt =>
      'മനസ്സിൽ എന്തുണ്ടെങ്കിലും, ഇവിടെ നിങ്ങളുടെ സ്വന്തം വാക്കുകളിൽ അതിനെക്കുറിച്ച് സംസാരിക്കാം.';

  @override
  String get homeContinueConversation => 'സംഭാഷണം തുടരുക';

  @override
  String get homeTalkByVoice => 'ശബ്ദത്തിലൂടെ സംസാരിക്കുക';

  @override
  String get homeMoodWeekFew =>
      'നിങ്ങളുടെ ആഴ്ചയുടെ ചിത്രം കാണാൻ കുറച്ച് ദിവസം കൂടി ചെക്ക്-ഇൻ ചെയ്യുക.';

  @override
  String get homeMoodWeekSteady => 'ചെക്ക്-ഇൻ ചെയ്ത ദിവസങ്ങളിലെല്ലാം സ്ഥിരത.';

  @override
  String homeMoodWeekRange(String low, String high) {
    return 'ഏറ്റവും താഴ്ന്നത് $low, ഏറ്റവും ഉയർന്നത് $high.';
  }

  @override
  String get homeMoodMonthFew =>
      'കുറച്ച് ആഴ്ചകൾ കൂടി ചെക്ക്-ഇൻ ചെയ്താൽ നിങ്ങളുടെ പ്രവണത കാണാം.';

  @override
  String get homeMoodMonthUp => 'കഴിഞ്ഞ കുറച്ച് ആഴ്ചകളായി നേരിയ മുന്നേറ്റം.';

  @override
  String get homeMoodMonthDown => 'കുറച്ച് ആഴ്ചകൾ മുമ്പത്തേക്കാൾ അൽപ്പം താഴെ.';

  @override
  String get homeMoodMonthSteady =>
      'കഴിഞ്ഞ കുറച്ച് ആഴ്ചകളായി ഏറെക്കുറെ സ്ഥിരം.';

  @override
  String get homeMoodThisWeek => 'ഈ ആഴ്ചയിലെ മൂഡ്';

  @override
  String get homeMoodThisMonth => 'ഈ മാസത്തെ മൂഡ്';

  @override
  String get homeRangeWeek => 'ആഴ്ച';

  @override
  String get homeRangeMonth => 'മാസം';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title. $summary';
  }

  @override
  String get homeAssessmentSummary => 'വിലയിരുത്തൽ സംഗ്രഹം';

  @override
  String get homeMoodCheckTypical => 'മൂഡ് പരിശോധന · സാധാരണ പരിധി';

  @override
  String get homeTodayScreening => 'ഇന്ന് · ഒരു സ്ക്രീനിംഗ്, രോഗനിർണയമല്ല';

  @override
  String get homeResultTypicalLabel => 'ഫലം പരിധിയുടെ സാധാരണ ഭാഗത്താണ്';

  @override
  String get homeWellbeingCheck => 'ക്ഷേമ പരിശോധന';

  @override
  String get homeSleepThisWeek => 'ഈ ആഴ്ചയിലെ ഉറക്കം';

  @override
  String get homeSleep => 'ഉറക്കം';

  @override
  String get homeAverage => 'ശരാശരി';

  @override
  String homeSleepChartLabel(String average) {
    return 'നിങ്ങളുടെ ചെക്ക്-ഇനുകളിൽ നിന്ന്, ഈ ആഴ്ചയിലെ ഓരോ രാത്രിയിലെയും ഉറക്കം. ശരാശരി $average.';
  }

  @override
  String homeSleepLongest(String day) {
    return 'ഏറ്റവും കൂടുതൽ $day, നിങ്ങളുടെ ചെക്ക്-ഇൻ ഉത്തരങ്ങൾ പ്രകാരം.';
  }

  @override
  String get homeSleepEmpty =>
      'നിങ്ങളുടെ രാത്രികൾ ഇവിടെ കാണാൻ ചെക്ക്-ഇനിലെ ഉറക്ക ചോദ്യത്തിന് ഉത്തരം നൽകുക.';

  @override
  String get homeSupportTitle => 'പിന്തുണ, നിങ്ങൾക്ക് വേണ്ടപ്പോൾ';

  @override
  String get homeSupportBody =>
      'ഈ ആഴ്ച സമയമുള്ള സൈക്യാട്രിസ്റ്റുകൾ, സൈക്കോളജിസ്റ്റുകൾ, കൗൺസിലർമാർ.';

  @override
  String get homeNeedHelpNow => 'ഇപ്പോൾ തന്നെ സഹായം വേണോ?';

  @override
  String homeContactEmergency(String crisisLine) {
    return 'പ്രാദേശിക അടിയന്തര സേവനങ്ങളെയോ $crisisLine-നെയോ ബന്ധപ്പെടുക.';
  }

  @override
  String get homeEyebrow => 'ഹോം';

  @override
  String get homeCheckInSubtitle =>
      'നിങ്ങൾക്ക് എങ്ങനെയുണ്ടെന്ന് ശ്രദ്ധിക്കാൻ ഒരു മിനിറ്റ്. മൂഡ് മാത്രം മതി; ബാക്കിയെല്ലാം ഐച്ഛികമാണ്.';

  @override
  String get homeCancel => 'റദ്ദാക്കുക';

  @override
  String get homeSaveCheckIn => 'ചെക്ക്-ഇൻ സേവ് ചെയ്യുക';

  @override
  String get homeScaleEnergyQuestion => 'നിങ്ങളുടെ ഊർജ്ജം എങ്ങനെയുണ്ട്?';

  @override
  String get homeEnergyLow => 'കുറവ്';

  @override
  String get homeEnergySteady => 'സ്ഥിരം';

  @override
  String get homeEnergyHigh => 'കൂടുതൽ';

  @override
  String get homeScaleSleepQuestion => 'ഇന്നലെ രാത്രി എങ്ങനെ ഉറങ്ങി?';

  @override
  String get homeSleepPoorly => 'മോശമായി';

  @override
  String get homeSleepLightly => 'നേരിയ ഉറക്കം';

  @override
  String get homeSleepOkay => 'കുഴപ്പമില്ല';

  @override
  String get homeSleepWell => 'നന്നായി';

  @override
  String get homeScaleStressQuestion =>
      'ഇന്ന് എത്രത്തോളം സമ്മർദ്ദം അനുഭവപ്പെട്ടു?';

  @override
  String get homeStressVeryLittle => 'വളരെ കുറച്ച്';

  @override
  String get homeStressSome => 'കുറച്ച്';

  @override
  String get homeStressQuiteALot => 'വളരെയധികം';

  @override
  String get homeChooseOne => 'ഒന്ന് തിരഞ്ഞെടുക്കുക';

  @override
  String get homeOptional => 'ഐച്ഛികം';

  @override
  String get homeNoteLabel => 'ഓർത്തുവെക്കാൻ എന്തെങ്കിലും? (ഐച്ഛികം)';

  @override
  String get homeNoteHint => 'ഇന്നത്തെക്കുറിച്ച് ഒരു വാക്കോ കുറച്ച് വരികളോ';

  @override
  String get homeNoteHelper => 'ഈ കുറിപ്പ് നിങ്ങൾക്ക് മാത്രമേ കാണാനാകൂ.';

  @override
  String get homeCheckInPrivacy =>
      'കാലക്രമേണയുള്ള രീതികൾ ശ്രദ്ധിക്കാൻ ചെക്ക്-ഇനുകൾ സഹായിക്കുന്നു. അവ നിങ്ങൾക്ക് മാത്രം കാണാവുന്നതാണ്, രോഗനിർണയമല്ല. വേണ്ടാത്തതെന്തും ഒഴിവാക്കാം.';

  @override
  String get homeSupportSheetTitle => 'ഇത് നിങ്ങൾ ഒറ്റയ്ക്ക് നേരിടേണ്ടതില്ല';

  @override
  String get homeSupportSheetBody =>
      'നിങ്ങളുടെ ചെക്ക്-ഇൻ സേവ് ചെയ്തു. നിങ്ങൾ എഴുതിയത് വളരെ ബുദ്ധിമുട്ടുള്ളതായി തോന്നുന്നു. സ്വയം ഉപദ്രവിക്കാനുള്ള ചിന്തകളിൽ നിങ്ങൾ പ്രവർത്തിച്ചേക്കാമെങ്കിൽ, അല്ലെങ്കിൽ ഇപ്പോൾ നിങ്ങൾ സുരക്ഷിതരല്ലെങ്കിൽ, ദയവായി ഇപ്പോൾ തന്നെ ആരോടെങ്കിലും സംസാരിക്കുക.';

  @override
  String get homeCall => 'വിളിക്കുക';

  @override
  String get homeMoreHelp => 'ഇപ്പോൾ സഹായം നേടാനുള്ള കൂടുതൽ വഴികൾ';

  @override
  String get homeBackToHome => 'ഹോമിലേക്ക് മടങ്ങുക';

  @override
  String get homeNotEmergency =>
      'Mettafy ഒരു അടിയന്തര സേവനമല്ല, ചെക്ക്-ഇനുകൾ നിരീക്ഷിക്കുന്നുമില്ല.';

  @override
  String get homeConnectionError =>
      'നിങ്ങളുടെ കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get homeMarkAllRead => 'എല്ലാം വായിച്ചതായി അടയാളപ്പെടുത്തുക';

  @override
  String get homeNotificationSettings => 'അറിയിപ്പ് ക്രമീകരണങ്ങൾ';

  @override
  String get homeNotificationsNew => 'പുതിയത്';

  @override
  String get homeNotificationsEarlier => 'മുമ്പുള്ളവ';

  @override
  String get homeAllCaughtUpSentence => 'നിങ്ങൾ എല്ലാം കണ്ടുകഴിഞ്ഞു.';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'നിങ്ങൾ അവസാനം നോക്കിയതിന് ശേഷം $count പുതിയവ.',
      one: 'നിങ്ങൾ അവസാനം നോക്കിയതിന് ശേഷം 1 പുതിയത്.',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title. $body. $when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return 'വായിക്കാത്തത്. $title. $body. $when';
  }

  @override
  String get homeNotificationPrivacy =>
      'അറിയിപ്പുകൾ ഒരിക്കലും ഫലങ്ങളോ പ്രൊഫഷണലുകളുടെ പേരുകളോ സംഭാഷണ വാചകങ്ങളോ ലോക്ക് സ്ക്രീനിൽ കാണിക്കില്ല.';

  @override
  String get homeFilterAll => 'എല്ലാം';

  @override
  String get homeFilterUnread => 'വായിക്കാത്തവ';

  @override
  String homeFilterUnreadCount(int count) {
    return 'വായിക്കാത്തവ · $count';
  }

  @override
  String get homeAllCaughtUp => 'നിങ്ങൾ എല്ലാം കണ്ടുകഴിഞ്ഞു';

  @override
  String get homeAllCaughtUpBody =>
      'പുതിയ ഓർമ്മപ്പെടുത്തലുകളും അപ്ഡേറ്റുകളും ഇവിടെ കാണാം.';

  @override
  String get homeNothingHereYet => 'ഇവിടെ ഇതുവരെ ഒന്നുമില്ല';

  @override
  String get homeNothingHereYetBody =>
      'ഓർമ്മപ്പെടുത്തലുകളും അപ്പോയിന്റ്മെന്റ് അപ്ഡേറ്റുകളും പ്രതിവാര അവലോകനവും ഇവിടെ കാണാം.';

  @override
  String get homeShowAll => 'എല്ലാം കാണിക്കുക';

  @override
  String get homeNotificationsLoadError =>
      'നിങ്ങളുടെ അറിയിപ്പുകൾ ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String get homeJustNow => 'ഇപ്പോൾ';

  @override
  String homeMinutesAgo(int minutes) {
    return '$minutes മിനിറ്റ് മുമ്പ്';
  }

  @override
  String homeHoursAgo(int hours) {
    return '$hours മണിക്കൂർ മുമ്പ്';
  }

  @override
  String get homeYesterday => 'ഇന്നലെ';

  @override
  String get homeSkyNoteWaiting =>
      'ഇന്നലെ രാത്രി നിങ്ങൾ നിങ്ങൾക്കായി എഴുതിയ കുറിപ്പ് താഴെ കാത്തിരിക്കുന്നു.';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes മിനിറ്റ്',
      one: '1 മിനിറ്റ്',
    );
    return 'ഈ ആഴ്ച $_temp0 പരിശീലനം. ഓരോന്നും കൂടിക്കൂടി വരുന്നു.';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ദിവസം',
      one: '1 ദിവസം',
    );
    return 'ഈ ആഴ്ച നിങ്ങൾ $_temp0 ചെക്ക്-ഇൻ ചെയ്തു.';
  }

  @override
  String get homeSkyFresh => 'ഇന്ന് ഒരു ചെറിയ ചുവട് മതി.';

  @override
  String get homeSkyCaredToday =>
      'ഇന്ന് നിങ്ങൾ നിങ്ങൾക്കായി സമയം കണ്ടെത്തിക്കഴിഞ്ഞു.';

  @override
  String get homeMoodReplyLow =>
      'പറഞ്ഞതിന് നന്ദി. ഇന്നത്തെ ദിവസം ചെറുതും മൃദുവുമായി വയ്ക്കാം.';

  @override
  String get homeMoodReplyOkay =>
      'ചെക്ക്-ഇൻ ചെയ്തതിന് നന്ദി. നിങ്ങൾക്കായി ശാന്തമായ ഒന്ന് ഇതാ.';

  @override
  String get homeMoodReplyHigh =>
      'നല്ല കാര്യം. ആ തോന്നൽ കുറച്ചുകൂടി നീണ്ടുനിൽക്കാൻ സഹായിക്കാം.';

  @override
  String get homeSupportStripTitle => 'ആരോടെങ്കിലും സംസാരിക്കണോ?';

  @override
  String get homeSupportStripBody =>
      'സൗജന്യവും രഹസ്യാത്മകവുമായ പിന്തുണ എപ്പോഴും ലഭ്യമാണ്.';

  @override
  String get homeSupportStripAction => 'പിന്തുണ';

  @override
  String get homeMomentEyebrow => 'ഇന്നത്തെ നിങ്ങളുടെ നിമിഷം';

  @override
  String get homeMomentWhyLow =>
      'മനസ്സ് ഭാരമുള്ളപ്പോൾ, ചെറുതും സ്ഥിരവുമായി. ഇതിൽ ശരിയും തെറ്റുമില്ല.';

  @override
  String get homeMomentWhyHigh =>
      'നിന്ന് ശ്രദ്ധിക്കുമ്പോൾ നല്ല നിമിഷങ്ങൾ കൂടുതൽ നേരം നിലനിൽക്കും.';

  @override
  String get homeMomentDone =>
      'ഇന്നത്തേത് കഴിഞ്ഞു. ഇനി എന്തുചെയ്താലും അത് ബോണസ്.';

  @override
  String get homeMomentBegin => 'തുടങ്ങാം';

  @override
  String get homeMomentOtherIdeas => 'മറ്റ് ആശയങ്ങൾ';

  @override
  String get homeMomentFewerIdeas => 'കുറച്ച് ആശയങ്ങൾ';

  @override
  String get homeMomentOrIfYouPrefer => 'അല്ലെങ്കിൽ, നിങ്ങൾക്ക് ഇഷ്ടമെങ്കിൽ';

  @override
  String get homeMomentAllDone =>
      'ഇന്നത്തെ പ്ലാൻ പൂർത്തിയായി. ഇനി എന്തുചെയ്താലും അത് ബോണസ്.';

  @override
  String get homeMomentExplore => 'പരിശീലനങ്ങൾ കാണുക';

  @override
  String get homeSkyTitle => 'നിങ്ങളുടെ ആകാശം';

  @override
  String get homeSkyStay => 'നക്ഷത്രങ്ങൾ നിലനിൽക്കും. എന്നും.';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ഇതുവരെ കരുതലിന്റെ $count നിമിഷങ്ങൾ',
      one: 'ഇതുവരെ കരുതലിന്റെ 1 നിമിഷം',
      zero: 'നിങ്ങളുടെ ആദ്യ നക്ഷത്രം ഒരു നിമിഷം അകലെ',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return 'ഓരോ പരിശീലനവും ചെക്ക്-ഇന്നും ഒരു നക്ഷത്രം ചേർക്കുന്നു. $next നക്ഷത്രങ്ങളാകുമ്പോൾ പുതിയൊരു നക്ഷത്രക്കൂട്ടം രൂപപ്പെടും.';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count നക്ഷത്രങ്ങൾ',
      one: '1 നക്ഷത്രം',
    );
    return '$_temp0, കരുതലിന്റെ ഓരോ നിമിഷത്തിനും ഒന്ന്';
  }

  @override
  String get homeFollowEyebrow => 'കഴിഞ്ഞ തവണ പറഞ്ഞതിന്റെ തുടർച്ച';

  @override
  String get homeFollowBetter => 'വിചാരിച്ചതിലും നന്നായി';

  @override
  String get homeFollowStill => 'ഇപ്പോഴും മനസ്സിലുണ്ട്';

  @override
  String get homeFollowTalk => 'ഇതേക്കുറിച്ച് സംസാരിക്കാം';

  @override
  String get homeFollowBetterReply =>
      'പേടിച്ചതിലും നന്നായി നടന്നതിൽ സന്തോഷം. അടുത്ത തവണ ഓർക്കാവുന്ന കാര്യം.';

  @override
  String get homeFollowStillReply =>
      'സാരമില്ല. കുറച്ച് മിനിറ്റ് അത് മാറ്റിവയ്ക്കുന്നത് സഹായിച്ചേക്കാം, അല്ലെങ്കിൽ നമുക്ക് അതേക്കുറിച്ച് സംസാരിക്കാം.';

  @override
  String get homePatternEyebrow => 'നിങ്ങളുടെ പാറ്റേൺ രൂപപ്പെടുന്നു';

  @override
  String get homePatternBadge =>
      'നിങ്ങളെ ഏറ്റവും സഹായിക്കുന്നത് എന്ത് · ഉടൻ വരുന്നു';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ചെക്ക്-ഇന്നുകൾ കൂടി',
      one: 'ഒരു ചെക്ക്-ഇൻ കൂടി',
    );
    return '$_temp0 കഴിഞ്ഞാൽ നിങ്ങളുടെ ആദ്യ പാറ്റേൺ ഇവിടെ കാണാം, ഏത് പരിശീലനമാണ് നിങ്ങളുടെ സന്ധ്യകൾക്ക് ഉണർവ് നൽകുന്നത് എന്നതുപോലെ.';
  }

  @override
  String get homePatternReadyTitle => 'നിങ്ങളുടെ ആദ്യ പാറ്റേൺ തയ്യാർ';

  @override
  String get homePatternReadyBody =>
      'നിങ്ങളുടെ സ്വന്തം ചെക്ക്-ഇന്നുകളിൽ നിന്ന്, സാധാരണയായി നിങ്ങളുടെ ദിവസങ്ങൾക്ക് ഉണർവ് നൽകുന്നത് എന്താണെന്ന് കാണൂ.';

  @override
  String get homeThoughtEyebrow => 'ഇന്നത്തെ ചിന്ത';

  @override
  String get homeThoughtAnother => 'മറ്റൊരു ചിന്ത';

  @override
  String get homeThought1Head => 'പേര് നൽകിയാൽ, കൈകാര്യം എളുപ്പം.';

  @override
  String get homeThought1Body =>
      'ഒരു വികാരത്തെ വാക്കുകളിലാക്കുമ്പോൾ അത് അൽപ്പം ചെറുതായി തോന്നാം.';

  @override
  String get homeThought2Head => 'വിശ്രമവും ജോലിയുടെ ഭാഗമാണ്.';

  @override
  String get homeThought2Body =>
      'ഇപ്പോൾ ഒന്ന് നിൽക്കുന്നതാണ് പിന്നീട് മുന്നോട്ട് പോകാനുള്ള വഴി.';

  @override
  String get homeThought3Head =>
      'നിങ്ങളുടെ ശ്വാസം എപ്പോഴും നിങ്ങളോടൊപ്പമുണ്ട്.';

  @override
  String get homeThought3Body =>
      'പതിയെ ശ്വാസം പുറത്തുവിടുന്നത് ശരീരത്തെ ശാന്തമാക്കാൻ സഹായിക്കും.';

  @override
  String get homeThought4Head => 'ചെറുതും പ്രധാനമാണ്.';

  @override
  String get homeThought4Body =>
      'നിങ്ങൾക്കായുള്ള രണ്ട് മിനിറ്റ് കരുതലും കരുതൽ തന്നെ.';

  @override
  String get homeThought5Head => 'വികാരങ്ങൾ അതിഥികളാണ്.';

  @override
  String get homeThought5Body =>
      'അവ വരുന്നു, കുറച്ചുനേരം തങ്ങുന്നു, പിന്നെ കടന്നുപോകുന്നു.';

  @override
  String get homeThought6Head => 'നിങ്ങൾക്ക് നിങ്ങൾ തന്നെ ഒരു സുഹൃത്താകൂ.';

  @override
  String get homeThought6Body =>
      'നിങ്ങളുടേതുപോലൊരു ദിവസം കടന്ന സുഹൃത്തിനോട് നിങ്ങൾ എന്ത് പറയും? അത് നിങ്ങളോട് തന്നെ പറഞ്ഞുനോക്കൂ.';

  @override
  String get homeThought7Head => 'ഒരു നല്ല കാര്യം ശ്രദ്ധിക്കൂ.';

  @override
  String get homeThought7Body =>
      'അത് വലുതാകണമെന്നില്ല. ഒരു ചൂടുള്ള കപ്പ്, ഒരു നല്ല വാക്ക്, ഇത്തിരി ആകാശം.';

  @override
  String get homeNoteEyebrowWrite => 'നാളത്തെ നിങ്ങൾക്കായി ഒരു കുറിപ്പ്';

  @override
  String get homeNoteEyebrowRead => 'ഇന്നലെ രാത്രിയിലെ ഒരു കുറിപ്പ്';

  @override
  String get homeNotePrompt => 'രാവിലത്തേക്ക് സ്നേഹമുള്ള ഒരു വരി എഴുതിവയ്ക്കൂ';

  @override
  String get homeTomorrowNoteHint =>
      'ഇന്നത്തെ ദിവസം നിങ്ങൾ കൈകാര്യം ചെയ്തു. പതിയെ പോകാം.';

  @override
  String get homeNoteSave => 'നാളത്തേക്ക് സൂക്ഷിക്കുക';

  @override
  String get homeNoteSaved =>
      'സേവ് ചെയ്തു. നിങ്ങൾ ഉണരുമ്പോൾ ഇത് കാത്തിരിക്കും.';

  @override
  String get homeNoteChange => 'പുതിയത് എഴുതുക';

  @override
  String homeNoteWritten(String time) {
    return 'നിങ്ങൾ $time-ന് എഴുതിയത്';
  }

  @override
  String get homeNoteNotSaved =>
      'നിങ്ങളുടെ കുറിപ്പ് സേവ് ആയില്ല. ദയവായി വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String get homeRhythmTitle => 'മൃദുവായ ഒരു ചെക്ക്-ഇൻ എപ്പോൾ വേണം?';

  @override
  String get homeRhythmBody =>
      'നിങ്ങൾ തിരഞ്ഞെടുക്കുന്ന സമയങ്ങളിൽ മാത്രം, ദിവസം രണ്ടുതവണയിൽ കൂടുതൽ ഒരിക്കലുമില്ല. ക്രമീകരണങ്ങളിൽ എപ്പോൾ വേണമെങ്കിലും മാറ്റാം.';

  @override
  String get homeRhythmMornings => 'രാവിലെ';

  @override
  String get homeRhythmEvenings => 'വൈകുന്നേരം';

  @override
  String get homeRhythmBoth => 'രണ്ടും';

  @override
  String get homeRhythmNotNow => 'ഇപ്പോൾ വേണ്ട';

  @override
  String get homeRhythmSaved =>
      'ശരി. സമയങ്ങൾ ക്രമീകരണങ്ങളിൽ എപ്പോൾ വേണമെങ്കിലും മാറ്റാം.';

  @override
  String get homeRhythmOff =>
      'ചെക്ക്-ഇന്നുകളില്ല. നിങ്ങൾ എപ്പോൾ തുറന്നാലും Mettafy ഇവിടെയുണ്ട്.';

  @override
  String homeCompany(int count) {
    return 'കഴിഞ്ഞ ഒരു മണിക്കൂറിൽ $count പേർ Mettafy-യോടൊപ്പം ശാന്തമായ ഒരു നിമിഷം ചെലവഴിച്ചു';
  }

  @override
  String get homeWeekMoodDays => 'നിങ്ങൾ ചെക്ക്-ഇൻ ചെയ്ത ദിവസങ്ങളിലെ മൂഡ്';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day: $mood';
  }

  @override
  String get homeWeekNoCheckIn => 'ചെക്ക്-ഇൻ ഇല്ല';

  @override
  String homeTomorrowEyebrow(String day) {
    return 'നാളെ · $day';
  }

  @override
  String get homeTomorrowWaits =>
      'നിങ്ങൾ തയ്യാറാകുമ്പോൾ ഇത് ഇവിടെത്തന്നെ ഉണ്ടാകും.';

  @override
  String get insRangeWeek => 'ആഴ്ച';

  @override
  String get insRangeMonth => 'മാസം';

  @override
  String get insRangeQuarter => '3 മാസം';

  @override
  String get insRangeWeekPhrase => 'ഈ ആഴ്ച';

  @override
  String get insRangeMonthPhrase => 'കഴിഞ്ഞ നാലാഴ്ച';

  @override
  String get insRangeQuarterPhrase => 'കഴിഞ്ഞ മൂന്ന് മാസം';

  @override
  String insPeriod(String start, String end) {
    return '$start മുതൽ $end വരെ';
  }

  @override
  String get insMetricMood => 'മൂഡ്';

  @override
  String get insMetricSleep => 'ഉറക്കം';

  @override
  String get insMetricStress => 'സ്ട്രെസ്';

  @override
  String get insMetricEnergy => 'ഊർജം';

  @override
  String get insMetricPractice => 'പരിശീലനം';

  @override
  String get insMetricCheckins => 'ചെക്ക്-ഇനുകൾ';

  @override
  String get insLegendMood => 'മൂഡ്, സ്വയം രേഖപ്പെടുത്തിയത്';

  @override
  String get insLegendSleep => 'ഉറക്കം, മണിക്കൂർ (ഏകദേശം)';

  @override
  String get insLegendStress => 'സ്ട്രെസ്, സ്വയം രേഖപ്പെടുത്തിയത്';

  @override
  String get insLegendEnergy => 'ഊർജം, സ്വയം രേഖപ്പെടുത്തിയത്';

  @override
  String get insLegendPractice => 'പരിശീലനം, മിനിറ്റ്';

  @override
  String get insLegendCheckins => 'ചെക്ക്-ഇനുകൾ';

  @override
  String insMinutes(int count) {
    return '$count മിനിറ്റ്';
  }

  @override
  String get insCheckedIn => 'ചെക്ക്-ഇൻ ചെയ്തു';

  @override
  String get insNoCheckIn => 'ചെക്ക്-ഇൻ ഇല്ല';

  @override
  String insDaysOfTotal(int count, int total) {
    return '$total-ൽ $count ദിവസം';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$total-ൽ $count';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return '$hours മ $minutes മി';
  }

  @override
  String get insYouAddedNote => 'നിങ്ങൾ ഒരു കുറിപ്പ് ചേർത്തു.';

  @override
  String get insUsualForming =>
      'നിങ്ങളുടെ സാധാരണ പരിധി ഇപ്പോഴും രൂപപ്പെട്ടുകൊണ്ടിരിക്കുന്നു.';

  @override
  String insUsualClose(String value) {
    return 'നിങ്ങളുടെ സാധാരണ നിലയ്ക്ക് അടുത്ത് ($value).';
  }

  @override
  String insUsualLower(String value) {
    return 'നിങ്ങളുടെ സാധാരണ നിലയേക്കാൾ അല്പം കുറവ് ($value).';
  }

  @override
  String insUsualHigher(String value) {
    return 'നിങ്ങളുടെ സാധാരണ നിലയേക്കാൾ അല്പം കൂടുതൽ ($value).';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric: $range എൻട്രികളൊന്നുമില്ല.';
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
    return '$range $metric. ഏറ്റവും കുറവ് $low, $lowDay-ന്; ഏറ്റവും കൂടുതൽ $high, $highDay-ന്. $baseline';
  }

  @override
  String insChartEvent(String day, String note) {
    return '$day, $note';
  }

  @override
  String insChartWithMarkers(String summary, String markers) {
    return '$summary അടയാളപ്പെടുത്തിയവ: $markers';
  }

  @override
  String get insSeeTrend => 'ട്രെൻഡ് കാണൂ';

  @override
  String get insFindProfessional => 'ഒരു പ്രൊഫഷണലിനെ കണ്ടെത്തൂ';

  @override
  String get insSignInToContinue => 'തുടരാൻ സൈൻ ഇൻ ചെയ്യൂ';

  @override
  String get insStateReady => 'ഡാറ്റയോടുകൂടിയ അവലോകനം';

  @override
  String get insStateLoading => 'ലോഡ് ചെയ്യുന്നു';

  @override
  String get insStateEmpty => 'ശൂന്യം · ഇതുവരെ ചെക്ക്-ഇനുകളില്ല';

  @override
  String get insStateInsufficient =>
      'അടിസ്ഥാനം രൂപപ്പെടുന്നു · 3-ൽ കുറവ് ചെക്ക്-ഇനുകൾ';

  @override
  String get insStateConsent => 'ട്രെൻഡുകൾക്ക് സമ്മതം ആവശ്യമാണ്';

  @override
  String get insStateUpgrade => 'Mettafy Pro ആവശ്യമാണ് · 3 മാസത്തെ കാഴ്ച';

  @override
  String get insStateError => 'പിശക്';

  @override
  String get insSectionMoodStress => 'മൂഡും സ്ട്രെസും';

  @override
  String get insSectionMoodStressDesc =>
      'ശരാശരികളും നിങ്ങൾ കുറിപ്പ് ചേർത്ത ദിവസങ്ങളുടെ എണ്ണവും (കുറിപ്പ് ഒരിക്കലും ഉൾപ്പെടുത്തില്ല)';

  @override
  String get insSectionSleep => 'ഉറക്കം';

  @override
  String get insSectionSleepDesc =>
      'ശരാശരി മണിക്കൂറുകളും നിങ്ങളുടെ സാധാരണ നിലയേക്കാൾ കുറഞ്ഞ രാത്രികളും';

  @override
  String get insSectionPractice => 'പരിശീലനവും ദിനചര്യയും';

  @override
  String get insSectionPracticeDesc => 'സെഷനുകളും മിനിറ്റുകളും';

  @override
  String get insSectionCheckins => 'ചെക്ക്-ഇൻ സ്ഥിരത';

  @override
  String get insSectionCheckinsDesc => 'എത്ര ദിവസം നിങ്ങൾ ചെക്ക്-ഇൻ ചെയ്തു';

  @override
  String get insSectionNotes => 'നിങ്ങളുടെ ചെക്ക്-ഇൻ കുറിപ്പുകൾ';

  @override
  String get insSectionNotesDesc =>
      'സ്ഥിരമായി ഓഫാണ്. നിങ്ങൾ ഉൾപ്പെടുത്താത്തിടത്തോളം കുറിപ്പുകൾ സ്വകാര്യമായിരിക്കും';

  @override
  String get insSectionScreenings => 'സ്ക്രീനിംഗ് ഫലങ്ങൾ';

  @override
  String get insSectionScreeningsDesc =>
      'ഏറ്റവും പുതിയ ഫലങ്ങൾ മാത്രം. ഒരു സ്ക്രീനിംഗ് ഫലം, രോഗനിർണയമല്ല';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary $metric-മായി താരതമ്യം ചെയ്യുമ്പോൾ: $reading';
  }

  @override
  String get insLegendUsualRange => 'നിങ്ങളുടെ സാധാരണ പരിധി';

  @override
  String get insLegendNoted => 'നിങ്ങൾ കുറിച്ച കാര്യം';

  @override
  String get insTableUsualForming => 'സാധാരണ നില രൂപപ്പെടുന്നു';

  @override
  String get insTableNearUsual => 'സാധാരണ നിലയ്ക്ക് അടുത്ത്';

  @override
  String get insTableAboveUsual => 'സാധാരണ നിലയ്ക്ക് മുകളിൽ';

  @override
  String get insTableBelowUsual => 'സാധാരണ നിലയ്ക്ക് താഴെ';

  @override
  String get insTableDay => 'ദിവസം';

  @override
  String get insTableDate => 'തീയതി';

  @override
  String get insTableCompared => 'സാധാരണ നിലയുമായി താരതമ്യം';

  @override
  String get insTableNoEntry => 'എൻട്രി ഇല്ല';

  @override
  String get insTableNotEstimated => 'കണക്കാക്കിയിട്ടില്ല';

  @override
  String get insTimeRange => 'സമയ പരിധി';

  @override
  String get insCaptionWeek => 'ഈ ആഴ്ച';

  @override
  String get insCaptionMonth => 'കഴിഞ്ഞ 4 ആഴ്ച';

  @override
  String get insCaptionQuarter => 'കഴിഞ്ഞ 3 മാസം';

  @override
  String insOpenTrend(String metric) {
    return '$metric, വിശദമായ ട്രെൻഡ് തുറക്കൂ';
  }

  @override
  String insCheckinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ചെക്ക്-ഇനുകൾ',
      one: '1 ചെക്ക്-ഇൻ',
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
    return 'സാധാരണ പരിധി രൂപപ്പെടുന്നു · $progress';
  }

  @override
  String get insHeatLess => 'കുറവ്';

  @override
  String get insHeatMoreMinutes => 'കൂടുതൽ മിനിറ്റുകൾ';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return 'കഴിഞ്ഞ $total ദിവസങ്ങളിൽ $days ദിവസം പരിശീലനം';
  }

  @override
  String get insCheckinConsistency => 'ചെക്ക്-ഇൻ സ്ഥിരത';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return 'കഴിഞ്ഞ $total ദിവസങ്ങളിൽ $days ദിവസം ചെക്ക്-ഇൻ ചെയ്തു';
  }

  @override
  String get insMissedDaysNote =>
      'ചില ദിവസങ്ങൾ വിട്ടുപോകുന്നത് കുഴപ്പമില്ല. ലഭ്യമായ ഡാറ്റ മാത്രമേ ട്രെൻഡുകൾ ഉപയോഗിക്കൂ, വിടവുകൾ ഒരിക്കലും ഊഹക്കണക്കുകൾ കൊണ്ട് നികത്തില്ല.';

  @override
  String get insPersonalGoals => 'വ്യക്തിഗത ലക്ഷ്യങ്ങൾ';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title: $caption';
  }

  @override
  String get insHowWorkedOut => 'ഇത് എങ്ങനെ കണക്കാക്കി';

  @override
  String get insHideHowWorkedOut => 'ഇത് എങ്ങനെ കണക്കാക്കി എന്നത് മറയ്ക്കൂ';

  @override
  String get insFactUsed => 'ഉപയോഗിച്ചത്';

  @override
  String get insFactWhen => 'എപ്പോൾ';

  @override
  String get insFactMayMean => 'ഇതിന്റെ അർത്ഥം ആകാവുന്നത്';

  @override
  String get insFactCannotTell => 'ഇതിന് പറയാനാവാത്തത്';

  @override
  String get insNotNow => 'ഇപ്പോൾ വേണ്ട';

  @override
  String get insReviewPromptNote =>
      'ഒരു നിർദ്ദേശം മാത്രം, രോഗനിർണയമല്ല. നിങ്ങൾ തീരുമാനിക്കാതെ ഒന്നും പങ്കിടില്ല.';

  @override
  String get insInsufficientTitle => 'ഒരു ട്രെൻഡിന് ഏകദേശം മതിയാകാറായി';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ചെക്ക്-ഇനുകൾ',
      two: 'രണ്ട് ചെക്ക്-ഇനുകൾ',
      one: 'ഒരു ചെക്ക്-ഇൻ',
      zero: 'ചെക്ക്-ഇനുകളൊന്നുമില്ല',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count എണ്ണം കൂടി',
      one: 'ഒന്നുകൂടി',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return 'ഇതുവരെ: $soFar. $more കഴിഞ്ഞാൽ, ഊഹിക്കാതെ തന്നെ നിങ്ങളുടെ ആദ്യ രേഖ വരയ്ക്കാം.';
  }

  @override
  String get insCheckInNow => 'ഇപ്പോൾ ചെക്ക്-ഇൻ ചെയ്യൂ';

  @override
  String get insInsufficientNote =>
      'വിടവുകൾ ഞങ്ങൾ ഒരിക്കലും ഊഹക്കണക്കുകൾ കൊണ്ട് നികത്തില്ല.';

  @override
  String get insConsentTitle => 'ട്രെൻഡുകളും ഉൾക്കാഴ്ചകളും ഓണാക്കൂ';

  @override
  String get insConsentBody =>
      'ഉൾക്കാഴ്ചകൾ നിങ്ങളുടെ ചെക്ക്-ഇനുകളും പരിശീലനവും നിങ്ങളുടെ സാധാരണ നിലയുമായി താരതമ്യം ചെയ്ത് പാറ്റേണുകൾ ചൂണ്ടിക്കാണിക്കുന്നു. ഒന്നും ആരുമായും പങ്കിടില്ല.';

  @override
  String get insConsentCta => 'ഉൾക്കാഴ്ചകൾ ഓണാക്കൂ';

  @override
  String get insConsentNote =>
      'സ്വകാര്യതാ ക്രമീകരണങ്ങളിൽ എപ്പോൾ വേണമെങ്കിലും ഇത് ഓഫാക്കാം.';

  @override
  String get insErrorTitle => 'നിങ്ങളുടെ ഉൾക്കാഴ്ചകൾ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get insErrorBody =>
      'ഇത് ഞങ്ങളുടെ ഭാഗത്തോ കണക്ഷനിലോ ഉള്ള പ്രശ്നമാണ്. നിങ്ങളുടെ ഡാറ്റ സുരക്ഷിതമാണ്.';

  @override
  String get insTryAgain => 'വീണ്ടും ശ്രമിക്കൂ';

  @override
  String get insErrorNote =>
      'ഇപ്പോഴും ശരിയാകുന്നില്ലേ? ഇപ്പോൾ ചെയ്യുന്ന ചെക്ക്-ഇനുകൾ ഞങ്ങൾ തിരിച്ചെത്തുമ്പോൾ ചേർക്കും.';

  @override
  String get insEmptyTitle => 'നിങ്ങളുടെ ട്രെൻഡുകൾ ഇവിടെ തുടങ്ങുന്നു';

  @override
  String get insEmptyBody =>
      'കുറച്ച് തവണ ചെക്ക്-ഇൻ ചെയ്താൽ ഈ പേജ് നിങ്ങളുടെ സ്വന്തം പാറ്റേണുകൾ കൊണ്ട് നിറയും: മൂഡ്, ഉറക്കം, പരിശീലനം.';

  @override
  String get insEmptyCta => 'ആദ്യ ചെക്ക്-ഇൻ ചെയ്യൂ';

  @override
  String get insEmptyNote => 'ഏകദേശം പത്ത് സെക്കൻഡ് മതി.';

  @override
  String insCheckinsDone(int done, int total) {
    return '$total-ൽ $done ചെക്ക്-ഇനുകൾ പൂർത്തിയായി';
  }

  @override
  String get insLoading => 'നിങ്ങളുടെ ഉൾക്കാഴ്ചകൾ ലോഡ് ചെയ്യുന്നു';

  @override
  String get insStatePickerTitle => 'ഉൾക്കാഴ്ചകളുടെ അവസ്ഥ പ്രിവ്യൂ';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first, $second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day: $note';
  }

  @override
  String get insCompareWith => 'താരതമ്യം ചെയ്യൂ';

  @override
  String get insUsualFormingTitle =>
      'നിങ്ങളുടെ സാധാരണ പരിധി ഇപ്പോഴും രൂപപ്പെട്ടുകൊണ്ടിരിക്കുന്നു';

  @override
  String insUsualFormingBody(String metric) {
    return '14 ദിവസത്തെ $metric റേറ്റിംഗുകളിൽ നിന്നാണ് ഞങ്ങൾ ഇത് നിശ്ചയിക്കുന്നത്. അതുവരെ നിങ്ങൾ നൽകിയത് മാത്രമേ രേഖ കാണിക്കൂ, താരതമ്യങ്ങളൊന്നും ചെയ്യില്ല.';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return 'സാധാരണ പരിധി: $progress';
  }

  @override
  String insDaysAWeek(String count) {
    return 'ആഴ്ചയിൽ $count ദിവസം';
  }

  @override
  String insPerWeek(String value) {
    return 'ആഴ്ചയിൽ $value';
  }

  @override
  String get insComparedWithUsual => 'നിങ്ങളുടെ സാധാരണ നിലയുമായി താരതമ്യം';

  @override
  String get insYourUsual => 'നിങ്ങളുടെ സാധാരണ നില';

  @override
  String get insUsualExplained =>
      'ഈ ആഴ്ചയ്ക്ക് മുമ്പുള്ള നാലാഴ്ചയിലെ നിങ്ങളുടെ എൻട്രികളുടെ മധ്യമൂല്യമാണ് നിങ്ങളുടെ സാധാരണ നില.';

  @override
  String get insExplainShows => 'ഇത് കാണിക്കുന്നത്';

  @override
  String get insExplainNotShow => 'ഇത് കാണിക്കാത്തത്';

  @override
  String get insExplainNext => 'അടുത്തതായി നിങ്ങൾക്ക് ചെയ്യാവുന്നത്';

  @override
  String get insThingsNoted => 'നിങ്ങൾ കുറിച്ച കാര്യങ്ങൾ';

  @override
  String get insNothingNoted =>
      'ഈ കാലയളവിൽ ഒന്നും കുറിച്ചിട്ടില്ല. ചെക്ക്-ഇനിൽ കുറിപ്പ് ചേർത്ത ദിവസങ്ങൾ ഇവിടെയും ചാർട്ടിലും അടയാളപ്പെടുത്തും; കുറിപ്പ് സ്വകാര്യമായി തുടരും.';

  @override
  String get insKeepItGoing => 'ഇത് തുടരൂ';

  @override
  String get insRelatedActivities => 'ബന്ധപ്പെട്ട പ്രവർത്തനങ്ങൾ';

  @override
  String insActivityMeta(int minutes, String category) {
    return '$minutes മിനിറ്റ് · $category';
  }

  @override
  String get insShareView => 'ഈ കാഴ്ച ഒരു പ്രൊഫഷണലുമായി പങ്കിടൂ';

  @override
  String get insReportWeekly => 'പ്രതിവാര റിപ്പോർട്ട്';

  @override
  String get insReportMonthly => 'പ്രതിമാസ റിപ്പോർട്ട്';

  @override
  String get insReportQuarterly => 'മൂന്ന് മാസത്തെ സംഗ്രഹം';

  @override
  String get insExportCopied =>
      'സംഗ്രഹം കോപ്പി ചെയ്തു. PDF എക്സ്പോർട്ട് ഈ പതിപ്പിൽ ഇതുവരെ തയ്യാറായിട്ടില്ല.';

  @override
  String get insQuarterlyUpgradeTitle =>
      'ത്രൈമാസ റിപ്പോർട്ട് Mettafy Pro-യോടൊപ്പം ലഭിക്കും';

  @override
  String get insUseMonthlyReport => 'പ്രതിമാസ റിപ്പോർട്ട് ഉപയോഗിക്കൂ';

  @override
  String get insReportLoadFailed => 'നിങ്ങളുടെ റിപ്പോർട്ട് ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get insCheckConnection =>
      'നിങ്ങളുടെ കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കൂ.';

  @override
  String get insReportLoading => 'നിങ്ങളുടെ റിപ്പോർട്ട് ലോഡ് ചെയ്യുന്നു';

  @override
  String get insStatCheckins => 'ചെക്ക്-ഇനുകൾ';

  @override
  String get insStatPractice => 'പരിശീലനം';

  @override
  String get insStatAvgSleep => 'ശരാശരി ഉറക്കം';

  @override
  String get insWentWell => 'നന്നായി പോയത്';

  @override
  String get insWorthNoticing => 'ശ്രദ്ധിക്കേണ്ടത്';

  @override
  String get insSuggestionNextWeek => 'അടുത്ത ആഴ്ചത്തേക്കുള്ള നിർദ്ദേശം';

  @override
  String get insSuggestion => 'നിർദ്ദേശം';

  @override
  String get insUpdateRoutine => 'എന്റെ ദിനചര്യ പുതുക്കൂ';

  @override
  String get insTryIt => 'പരീക്ഷിക്കൂ';

  @override
  String get insReportFootnote =>
      'നിങ്ങളുടെ സ്വന്തം ചെക്ക്-ഇനുകളിൽ നിന്നും പ്രവർത്തനങ്ങളിൽ നിന്നും തയ്യാറാക്കിയത്. ക്ലിനിക്കൽ വിലയിരുത്തലല്ല. പ്രതിവാര, പ്രതിമാസ, മൂന്ന് മാസ റിപ്പോർട്ടുകൾ ഒരേ ഫോർമാറ്റിലാണ്.';

  @override
  String get insShareWithPro => 'ഒരു പ്രൊഫഷണലുമായി പങ്കിടൂ';

  @override
  String get insShareIntro =>
      'എന്തൊക്കെ ഉൾപ്പെടുത്തണമെന്ന് തിരഞ്ഞെടുക്കൂ. താഴെ നിങ്ങൾ സമ്മതിക്കുന്നതുവരെ ഒന്നും അയയ്ക്കില്ല, പിന്നീട് ആക്സസ് പിൻവലിക്കാനും കഴിയും.';

  @override
  String insSharedWith(String name) {
    return '$name-മായി പങ്കിട്ടു';
  }

  @override
  String get insSharedWithGeneric => 'നിങ്ങളുടെ പ്രൊഫഷണലുമായി പങ്കിട്ടു';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$period കാലയളവിലെ, നിങ്ങൾ തിരഞ്ഞെടുത്ത $count വിഭാഗങ്ങൾ മാത്രമേ അവർ കാണൂ.',
      one: '$period കാലയളവിലെ, നിങ്ങൾ തിരഞ്ഞെടുത്ത 1 വിഭാഗം മാത്രമേ അവർ കാണൂ.',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => 'പിൻവലിക്കൂ';

  @override
  String get insWithdrawn =>
      'ആക്സസ് പിൻവലിച്ചു. സംഗ്രഹം ഇപ്പോൾ പങ്കിടുന്നില്ല.';

  @override
  String get insWhatToInclude => 'എന്തൊക്കെ ഉൾപ്പെടുത്തണം';

  @override
  String get insSendTo => 'ആർക്ക് അയയ്ക്കണം';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · നിങ്ങളുടെ കെയർ ടീം';
  }

  @override
  String get insNobodyDownload => 'ആർക്കുമില്ല, ഞാൻ ഡൗൺലോഡ് ചെയ്യാം';

  @override
  String get insKeepCopy => 'നിങ്ങൾക്കായി ഒരു കോപ്പി സൂക്ഷിക്കൂ';

  @override
  String get insPreviewWhatTheySee => 'അവർ കാണുന്നത് പ്രിവ്യൂ ചെയ്യൂ';

  @override
  String get insPreview => 'പ്രിവ്യൂ';

  @override
  String get insChooseOneSection => 'തുടരാൻ ഒരു വിഭാഗമെങ്കിലും തിരഞ്ഞെടുക്കൂ.';

  @override
  String get insShareSummary => 'സംഗ്രഹം പങ്കിടൂ';

  @override
  String get insExportPdf => 'PDF എക്സ്പോർട്ട് ചെയ്യൂ';

  @override
  String insConsentAgree(String name) {
    return 'ഈ സംഗ്രഹം $name-മായി പങ്കിടാൻ ഞാൻ സമ്മതിക്കുന്നു.';
  }

  @override
  String get insConsentDetail =>
      'മുകളിലുള്ള വിഭാഗങ്ങൾ മാത്രമേ അവർ കാണൂ. സ്വകാര്യതാ ക്രമീകരണങ്ങളിൽ എപ്പോൾ വേണമെങ്കിലും എനിക്ക് ആക്സസ് പിൻവലിക്കാം.';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => 'ടിക്ക് ചെയ്തു';

  @override
  String get insNotChecked => 'ടിക്ക് ചെയ്തിട്ടില്ല';

  @override
  String get insPreviewNotes =>
      'ഈ കാലയളവിലെ നിങ്ങളുടെ ചെക്ക്-ഇൻ കുറിപ്പുകൾ, പൂർണ്ണമായി.';

  @override
  String get insPreviewScreenings =>
      'നിങ്ങളുടെ ഏറ്റവും പുതിയ സ്ക്രീനിംഗ് ഫലങ്ങൾ. ഒരു സ്ക്രീനിംഗ് ഫലം, രോഗനിർണയമല്ല.';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return '$name സമ്മതത്തോടെ പങ്കിട്ട, സ്വയം രേഖപ്പെടുത്തിയ ഡാറ്റ. ക്ലിനിക്കൽ വിലയിരുത്തലല്ല.';
  }

  @override
  String insNotIncluded(String sections) {
    return 'ഉൾപ്പെടുത്താത്തവ: $sections.';
  }

  @override
  String get insNotIncludedNothing =>
      'ഉൾപ്പെടുത്താത്തവ: ഒന്നും ഒഴിവാക്കിയിട്ടില്ല.';

  @override
  String get insTitle => 'ഉൾക്കാഴ്ചകൾ';

  @override
  String get insWhatWeNoticed => 'ഞങ്ങൾ ശ്രദ്ധിച്ചത്';

  @override
  String get insOverviewFootnote =>
      'നിങ്ങളുടെ സ്വന്തം ചെക്ക്-ഇനുകളിൽ നിന്നും പ്രവർത്തനങ്ങളിൽ നിന്നും തയ്യാറാക്കിയത്. ക്ലിനിക്കൽ വിലയിരുത്തലല്ല.';

  @override
  String get insViewAsChart => 'ചാർട്ടായി കാണൂ';

  @override
  String get insViewAsTable => 'പട്ടികയായി കാണൂ';

  @override
  String get insDownloadPdf => 'PDF ആയി ഡൗൺലോഡ് ചെയ്യൂ';

  @override
  String get insWebSubtitle =>
      'നിങ്ങളുടെ സ്വന്തം പാറ്റേണുകൾ, നിങ്ങളുടെ സാധാരണ നിലയുമായി താരതമ്യം ചെയ്ത്. നിങ്ങളുടെ ചെക്ക്-ഇനുകളിൽ നിന്നും പ്രവർത്തനങ്ങളിൽ നിന്നും തയ്യാറാക്കിയത്.';

  @override
  String get insPreviewStates => 'ഉൾക്കാഴ്ചകളുടെ അവസ്ഥകൾ പ്രിവ്യൂ ചെയ്യൂ';

  @override
  String get insStatCheckinDays => 'ചെക്ക്-ഇൻ ദിവസങ്ങൾ';

  @override
  String get insStatAverageSleep => 'ശരാശരി ഉറക്കം';

  @override
  String get insStatAverageMood => 'ശരാശരി മൂഡ്, 5-ൽ';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source. $period.';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period. നിങ്ങൾക്കായി സൂക്ഷിക്കൂ, അല്ലെങ്കിൽ നിങ്ങളുടെ കെയർ ടീമിലെ ആരുമായെങ്കിലും പങ്കിടൂ.';
  }

  @override
  String get insDownloadPdfShort => 'PDF ഡൗൺലോഡ് ചെയ്യൂ';

  @override
  String get onbTagline => 'ഓരോ ദിവസവും കൂടുതൽ സ്ഥിരതയോടെ';

  @override
  String get onbSplashOpening => 'Mettafy തുറക്കുന്നു';

  @override
  String onbStepOf(int step, int total) {
    return 'ഘട്ടം $step / $total';
  }

  @override
  String get onbBack => 'പിന്നിലേക്ക്';

  @override
  String get onbSkip => 'ഒഴിവാക്കുക';

  @override
  String get onbContinue => 'തുടരുക';

  @override
  String get onbOptional => 'ഐച്ഛികം';

  @override
  String get onbDone => 'കഴിഞ്ഞു';

  @override
  String get onbWelcomeOrbLabel => 'Mettafy കമ്പാനിയൻ';

  @override
  String get onbWelcomeBody =>
      'നിങ്ങളുടെ മനസ്സിനൊരു കമ്പാനിയൻ: ചെക്ക്-ഇൻ ചെയ്യാം, പരിശീലിക്കാം, വേണമെന്ന് തോന്നുമ്പോൾ ഒരു പ്രൊഫഷണലിനെ ബന്ധപ്പെടാം.';

  @override
  String get onbCreateAccount => 'നിങ്ങളുടെ അക്കൗണ്ട് സൃഷ്ടിക്കുക';

  @override
  String get onbHaveAccount => 'എനിക്ക് ഇതിനകം ഒരു അക്കൗണ്ടുണ്ട്';

  @override
  String get onbWelcomeAdultsNote =>
      '18 വയസ്സും അതിൽ കൂടുതലുമുള്ള മുതിർന്നവർക്ക്. Mettafy നിങ്ങളുടെ ക്ഷേമത്തിന് പിന്തുണ നൽകുന്നു, പ്രൊഫഷണൽ പരിചരണത്തിന് പകരമല്ല.';

  @override
  String get onbProSignInLink => 'പ്രൊഫഷണൽ സൈൻ-ഇൻ';

  @override
  String get onbAdminSignInLink => 'അഡ്മിൻ സൈൻ-ഇൻ';

  @override
  String get onbWelcomeStoryTitle =>
      'ദൈനംദിന മാനസിക ക്ഷേമത്തിനായി ബുദ്ധിയുള്ള ഒരു കമ്പാനിയൻ';

  @override
  String get onbWelcomeStoryBody =>
      'സ്ക്രീനിംഗ്, ദൈനംദിന പരിശീലനം, മനുഷ്യ പരിചരണം, എല്ലാം ശാന്തമായ ഒരിടത്ത്. ഫോണിലോ ടാബ്‌ലെറ്റിലോ കമ്പ്യൂട്ടറിലോ ഉപയോഗിക്കാം.';

  @override
  String get onbStoryTitle => 'ഇത് നിങ്ങളുടേതായി തോന്നാൻ, കുറച്ച് ചോദ്യങ്ങൾ';

  @override
  String get onbStoryBody =>
      'ഏകദേശം അഞ്ച് മിനിറ്റ്. ഉത്തരം നൽകാൻ താൽപ്പര്യമില്ലാത്തത് ഒഴിവാക്കാം, പിന്നീട് ഫോണിൽ തുടരാം.';

  @override
  String get onbStoryPointPrivate =>
      'നിങ്ങളുടെ ഉത്തരങ്ങൾ നിങ്ങൾക്ക് മാത്രം സ്വകാര്യമാണ്';

  @override
  String get onbStoryPointScreening =>
      'സ്ക്രീനിംഗ് നിങ്ങളെ പിന്തുണയ്ക്കുന്നു. അത് ഒരിക്കലും രോഗനിർണയം നടത്തുന്നില്ല';

  @override
  String get onbStoryPointDevices =>
      'ഇവിടെ തുടങ്ങുക, ഏത് ഉപകരണത്തിലും പൂർത്തിയാക്കുക';

  @override
  String get onbStoryPointTwoStep =>
      'ഓരോ സൈൻ-ഇന്നിലും ടു-സ്റ്റെപ്പ് വെരിഫിക്കേഷൻ';

  @override
  String get onbAccountEye => 'അക്കൗണ്ട്';

  @override
  String get onbAccountTitle => 'നിങ്ങളുടെ അക്കൗണ്ട് സൃഷ്ടിക്കുക';

  @override
  String get onbAccountBody =>
      'സൈൻ ഇൻ ചെയ്യാനും അക്കൗണ്ട് വീണ്ടെടുക്കാനും നിങ്ങളുടെ ഇമെയിലാണ് ഉപയോഗിക്കുന്നത്. മറ്റാരും അത് കാണില്ല.';

  @override
  String get onbAccountCta => 'അക്കൗണ്ട് സൃഷ്ടിക്കുക';

  @override
  String get onbAccountErrorTitle =>
      'നിങ്ങളുടെ അക്കൗണ്ട് സൃഷ്ടിക്കാൻ കഴിഞ്ഞില്ല';

  @override
  String get onbFirstNameLabel => 'പേര്';

  @override
  String get onbFirstNameHint => 'ഞങ്ങൾ നിങ്ങളെ എന്ത് വിളിക്കണം?';

  @override
  String get onbEmailLabel => 'ഇമെയിൽ വിലാസം';

  @override
  String get onbEmailHint => 'you@example.com';

  @override
  String get onbPasswordLabel => 'പാസ്‌വേഡ്';

  @override
  String get onbPasswordHint => 'ഒരു പാസ്‌വേഡ് തിരഞ്ഞെടുക്കുക';

  @override
  String get onbPasswordHelper =>
      'കുറഞ്ഞത് 12 അക്ഷരങ്ങൾ. ഒരു ചെറിയ വാചകം നന്നായിരിക്കും.';

  @override
  String get onbNameError => 'നിങ്ങളെ എന്ത് വിളിക്കണമെന്ന് പറയൂ';

  @override
  String get onbEmailRequired => 'നിങ്ങളുടെ ഇമെയിൽ വിലാസം നൽകുക';

  @override
  String get onbEmailInvalid =>
      'ഇമെയിൽ വിലാസം പരിശോധിക്കുക. അത് you@example.com പോലെ ആയിരിക്കണം';

  @override
  String get onbPasswordError =>
      'കുറഞ്ഞത് 12 അക്ഷരങ്ങൾ ഉപയോഗിക്കുക. ഒരു ചെറിയ വാചകം നന്നായിരിക്കും.';

  @override
  String get onbLoginEye => 'ലോഗിൻ';

  @override
  String get onbLoginTitle => 'തിരികെ സ്വാഗതം';

  @override
  String get onbLoginBody => 'നിർത്തിയിടത്ത് നിന്ന് തുടരൂ.';

  @override
  String get onbLoginCta => 'ലോഗിൻ ചെയ്യുക';

  @override
  String get onbLoginForgot => 'പാസ്‌വേഡ് മറന്നോ?';

  @override
  String get onbSignInStoryBody =>
      'നിർത്തിയിടത്ത് നിന്ന് തുടരൂ: നിങ്ങളുടെ ദിനചര്യ, ചെക്ക്-ഇനുകൾ, നിങ്ങൾ സേവ് ചെയ്ത എല്ലാം.';

  @override
  String get onbSignInEmailInvalid => 'ഇമെയിൽ വിലാസം പരിശോധിക്കുക';

  @override
  String get onbPasswordRequired => 'നിങ്ങളുടെ പാസ്‌വേഡ് നൽകുക';

  @override
  String get onbRecoveryCodeError => 'പൂർണ്ണമായ റിക്കവറി കോഡ് നൽകുക';

  @override
  String get onbCodeError =>
      'നിങ്ങളുടെ ഓതന്റിക്കേറ്റർ ആപ്പിലെ 6 അക്കങ്ങൾ നൽകുക';

  @override
  String get onbForgotToast =>
      'ആ ഇമെയിലിന് ഒരു അക്കൗണ്ട് ഉണ്ടെങ്കിൽ, റീസെറ്റ് ലിങ്ക് അയച്ചിട്ടുണ്ട്.';

  @override
  String get onbProStoryTitle =>
      'നിങ്ങളുടെ ക്ലയന്റുകൾ, അവർ പങ്കിടാൻ തിരഞ്ഞെടുത്തത് മാത്രം';

  @override
  String get onbProStoryBody =>
      'അപ്പോയിന്റ്മെന്റുകൾ, പങ്കിട്ട സ്ക്രീനിംഗുകൾ, കെയർ പ്ലാനുകൾ എന്നിവ കാണാൻ നിങ്ങളുടെ Mettafy വർക്ക്‌സ്‌പേസിൽ സൈൻ ഇൻ ചെയ്യുക.';

  @override
  String get onbProStoryPointClients =>
      'നിങ്ങൾക്ക് എന്ത് കാണാമെന്ന് ക്ലയന്റുകൾ തീരുമാനിക്കുന്നു';

  @override
  String get onbProStoryPointRecorded => 'ഓരോ ആക്സസും രേഖപ്പെടുത്തുന്നു';

  @override
  String get onbAdminStoryTitle => 'Mettafy സുരക്ഷിതമായി നടത്തുക';

  @override
  String get onbAdminStoryBody =>
      'ഉള്ളടക്കം, ഉപകരണങ്ങൾ, ആളുകൾ, നയങ്ങൾ. അഡ്മിനുകൾ ഒരിക്കലും കുറിപ്പുകളുടെയോ സംഭാഷണങ്ങളുടെയോ ഉള്ളടക്കം കാണില്ല.';

  @override
  String get onbAdminStoryPointRoles =>
      'റോൾ അടിസ്ഥാനമാക്കിയുള്ള ആക്സസ്, സെർവറിൽ നടപ്പാക്കുന്നു';

  @override
  String get onbAdminStoryPointAudit =>
      'ഓരോ പ്രവർത്തനവും ഓഡിറ്റ് ലോഗിൽ രേഖപ്പെടുത്തുന്നു';

  @override
  String get onbProSignInEye => 'പ്രൊഫഷണൽ വർക്ക്‌സ്‌പേസ്';

  @override
  String get onbProSignInTitle => 'നിങ്ങളുടെ വർക്ക്‌സ്‌പേസിൽ സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get onbProSignInBody =>
      'നിങ്ങളുടെ വെരിഫൈ ചെയ്ത വർക്ക് അക്കൗണ്ട് ഉപയോഗിക്കുക. ക്ലയന്റുകളെ സുരക്ഷിതരാക്കാൻ ഒരു രണ്ടാം ഘട്ടം കൂടിയുണ്ട്.';

  @override
  String get onbAdminSignInEye => 'അഡ്മിനിസ്ട്രേഷൻ';

  @override
  String get onbAdminSignInTitle => 'അഡ്മിൻ കൺസോളിൽ സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get onbAdminSignInBody =>
      'നിങ്ങളുടെ അഡ്മിനിസ്ട്രേറ്റർ അക്കൗണ്ട് ഉപയോഗിക്കുക. ഓരോ സൈൻ-ഇന്നിലും ഒരു രണ്ടാം ഘട്ടം കൂടിയുണ്ട്.';

  @override
  String get onbSignInErrorTitle => 'അത് ശരിയായില്ല';

  @override
  String get onbWorkEmailLabel => 'വർക്ക് ഇമെയിൽ';

  @override
  String get onbSignInPasswordHint => 'നിങ്ങളുടെ പാസ്‌വേഡ്';

  @override
  String get onbNewToMettafy => 'Mettafy-യിൽ പുതിയതാണോ?';

  @override
  String get onbCreateAnAccount => 'ഒരു അക്കൗണ്ട് സൃഷ്ടിക്കുക';

  @override
  String get onbWorkspaceAccountsNote =>
      'വെരിഫിക്കേഷന് ശേഷം Mettafy ആണ് വർക്ക്‌സ്‌പേസ് അക്കൗണ്ടുകൾ സൃഷ്ടിക്കുന്നത്. ആക്സസ് വേണമെങ്കിൽ, നിങ്ങളുടെ സ്ഥാപനത്തിന്റെ അഡ്മിനിസ്ട്രേറ്ററോട് ചോദിക്കുക.';

  @override
  String get onbTwoStepTitle => 'ടു-സ്റ്റെപ്പ് വെരിഫിക്കേഷൻ';

  @override
  String get onbVerifyAndSignIn => 'വെരിഫൈ ചെയ്ത് സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get onbUseAuthenticator =>
      'പകരം എന്റെ ഓതന്റിക്കേറ്റർ ആപ്പ് ഉപയോഗിക്കുക';

  @override
  String get onbUseRecoveryCode => 'പകരം ഒരു റിക്കവറി കോഡ് ഉപയോഗിക്കുക';

  @override
  String get onbSecondStepEye => 'രണ്ടാം ഘട്ടം';

  @override
  String get onbRecoveryTitle => 'ഒരു റിക്കവറി കോഡ് നൽകുക';

  @override
  String get onbCodeTitle => 'നിങ്ങളുടെ ആപ്പിലെ കോഡ് നൽകുക';

  @override
  String get onbRecoveryBody =>
      'വെരിഫിക്കേഷൻ സജ്ജീകരിച്ചപ്പോൾ നിങ്ങൾ സേവ് ചെയ്ത റിക്കവറി കോഡുകളിൽ ഒന്ന് ഉപയോഗിക്കുക. ഓരോ കോഡും ഒരിക്കൽ മാത്രം പ്രവർത്തിക്കും.';

  @override
  String get onbCodeBody =>
      'നിങ്ങളുടെ ഓതന്റിക്കേറ്റർ ആപ്പ് തുറന്ന് Mettafy-ക്കായി കാണിക്കുന്ന 6 അക്ക കോഡ് ടൈപ്പ് ചെയ്യുക.';

  @override
  String get onbRecoveryCodeLabel => 'റിക്കവറി കോഡ്';

  @override
  String get onbCodeLabel => '6 അക്ക കോഡ്';

  @override
  String get onbAdminTwoStepNote =>
      'അഡ്മിൻ അക്കൗണ്ടുകൾ എപ്പോഴും ടു-സ്റ്റെപ്പ് വെരിഫിക്കേഷൻ ഉപയോഗിക്കുന്നു. ഒരു പുതിയ ഉപകരണത്തിൽ നിന്നുള്ള സൈൻ-ഇൻ ഓഡിറ്റ് ലോഗിൽ രേഖപ്പെടുത്തും.';

  @override
  String get onbProTwoStepNote =>
      'പ്രൊഫഷണൽ അക്കൗണ്ടുകൾ മറ്റുള്ളവർ പങ്കിട്ട വിവരങ്ങൾ തുറക്കുന്നതിനാൽ, അവ എപ്പോഴും ടു-സ്റ്റെപ്പ് വെരിഫിക്കേഷൻ ഉപയോഗിക്കുന്നു.';

  @override
  String get onbAgeEye => 'യോഗ്യത';

  @override
  String get onbAgeTitle => 'നിങ്ങൾക്ക് 18 വയസ്സോ അതിൽ കൂടുതലോ ഉണ്ടോ?';

  @override
  String get onbAgeBody =>
      'Mettafy മുതിർന്നവർക്കായി രൂപകൽപ്പന ചെയ്തതാണ്. ഞങ്ങൾ ഒരിക്കൽ ചോദിക്കും, നിങ്ങളുടെ ഉത്തരം മാത്രം സൂക്ഷിക്കും.';

  @override
  String get onbAgeYes => 'അതെ, എനിക്ക് 18 വയസ്സോ അതിൽ കൂടുതലോ ഉണ്ട്';

  @override
  String get onbAgeNo => 'ഇല്ല, എനിക്ക് 18 വയസ്സിൽ താഴെയാണ്';

  @override
  String get onbUnderageTitle => 'Mettafy മുതിർന്നവർക്കായി നിർമ്മിച്ചതാണ്';

  @override
  String get onbUnderageBody =>
      'ഞങ്ങളോട് പറഞ്ഞതിന് നന്ദി. Mettafy 18 വയസ്സും അതിൽ കൂടുതലുമുള്ളവർക്കായി രൂപകൽപ്പന ചെയ്തതാണ്, അതിനാൽ നിങ്ങൾക്കായി ഒരു അക്കൗണ്ട് സജ്ജീകരിക്കാൻ കഴിയില്ല. നിങ്ങൾ നൽകിയ വിവരങ്ങൾ ഞങ്ങൾ സൂക്ഷിച്ചിട്ടില്ല.';

  @override
  String get onbUnderageSupportTitle => 'ഏത് സമയത്തും സംസാരിക്കാൻ ഒരാൾ';

  @override
  String get onbUnderageSupportBody =>
      'കാര്യങ്ങൾ ഭാരമായി തോന്നുന്നുവെങ്കിൽ, സൗജന്യവും രഹസ്യാത്മകവുമായ പിന്തുണ ഇപ്പോൾ ലഭ്യമാണ്.';

  @override
  String get onbGetHelp => 'സഹായം നേടുക';

  @override
  String get onbUnderageBackToStart => 'തുടക്കത്തിലേക്ക് മടങ്ങുക';

  @override
  String get onbUnderageWrongAnswer => 'ഞാൻ തെറ്റായ ഉത്തരം തിരഞ്ഞെടുത്തു';

  @override
  String get onbLanguageEye => 'ഭാഷ';

  @override
  String get onbLanguageTitle => 'ഏത് ഭാഷയാണ് നിങ്ങൾക്ക് ഏറ്റവും സ്വാഭാവികം?';

  @override
  String get onbLanguageBody => 'ക്രമീകരണങ്ങളിൽ ഏത് സമയത്തും ഇത് മാറ്റാം.';

  @override
  String get onbAccessTitle => 'സൗകര്യവും പ്രവേശനക്ഷമതയും';

  @override
  String get onbAccessBody =>
      'ഇവ ഇപ്പോഴോ ഏത് സമയത്തും ക്രമീകരണങ്ങളിലോ സജ്ജമാക്കാം.';

  @override
  String get onbAccessLargerText => 'വലിയ അക്ഷരങ്ങൾ';

  @override
  String get onbAccessLargerTextBody => 'ആപ്പിലുടനീളം വലിയ അക്ഷരങ്ങൾ';

  @override
  String get onbAccessReduceMotion => 'ചലനം കുറയ്ക്കുക';

  @override
  String get onbAccessReduceMotionBody =>
      'കുറഞ്ഞ ആനിമേഷനുകളോടെ ശാന്തമായ സ്ക്രീനുകൾ';

  @override
  String get onbAccessCaptions => 'അടിക്കുറിപ്പുകളും ട്രാൻസ്ക്രിപ്റ്റുകളും';

  @override
  String get onbAccessCaptionsBody =>
      'എല്ലാ ഓഡിയോ, വീഡിയോ സെഷനുകളിലും കാണിക്കും';

  @override
  String get onbIntroEye => 'ഇത് എങ്ങനെ പ്രവർത്തിക്കുന്നു';

  @override
  String get onbIntroTitle =>
      'Mettafy-ക്ക് നിങ്ങളോടൊപ്പം എന്തെല്ലാം ചെയ്യാനാകും';

  @override
  String get onbIntroBody =>
      'നാല് തരം പിന്തുണ, ഒരുമിച്ചോ ഓരോന്നായോ ഉപയോഗിക്കാം.';

  @override
  String get onbIntroUnderstandTitle => 'നിങ്ങൾ എവിടെയാണെന്ന് മനസ്സിലാക്കുക';

  @override
  String get onbIntroUnderstandBody =>
      'ഒരു ചിത്രം നൽകുന്ന ചെറിയ ക്ഷേമ പരിശോധനകൾ, ഒരിക്കലും രോഗനിർണയമല്ല.';

  @override
  String get onbIntroPractiseTitle => 'ദിവസവും അൽപ്പം പരിശീലിക്കുക';

  @override
  String get onbIntroPractiseBody =>
      'നിങ്ങളുടെ ദിവസത്തിന് അനുയോജ്യമായ യോഗ, ശ്വസനം, ധ്യാനം, ഉറക്ക പിന്തുണ.';

  @override
  String get onbIntroThinkTitle => 'ഉറക്കെ ചിന്തിക്കുക';

  @override
  String get onbIntroThinkBody =>
      'ഏത് സമയത്തും കാര്യങ്ങൾ സംസാരിക്കാൻ ഒരു AI കമ്പാനിയൻ.';

  @override
  String get onbIntroPersonTitle => 'ഒരാളെ ബന്ധപ്പെടുക';

  @override
  String get onbIntroPersonBody =>
      'മനുഷ്യ പരിചരണം വേണമെന്ന് തോന്നുമ്പോൾ സൈക്യാട്രിസ്റ്റുകൾ, സൈക്കോളജിസ്റ്റുകൾ, കൗൺസലർമാർ.';

  @override
  String get onbGoalsEye => 'നിങ്ങളുടെ ലക്ഷ്യങ്ങൾ';

  @override
  String get onbGoalsTitle => 'നിങ്ങൾക്ക് എന്താണ് കൂടുതൽ വേണ്ടത്?';

  @override
  String get onbGoalsBody =>
      'യോജിക്കുന്നവയെല്ലാം തിരഞ്ഞെടുക്കുക. ഇത് നിങ്ങളുടെ ആദ്യ ദിനചര്യ രൂപപ്പെടുത്തും.';

  @override
  String get onbGoalSleep => 'നന്നായി ഉറങ്ങുക';

  @override
  String get onbGoalCalm => 'കൂടുതൽ ശാന്തത';

  @override
  String get onbGoalStress => 'സ്ട്രെസ് കൈകാര്യം ചെയ്യുക';

  @override
  String get onbGoalMood => 'മൂഡ് മെച്ചപ്പെടുത്തുക';

  @override
  String get onbGoalFocus => 'മെച്ചപ്പെട്ട ശ്രദ്ധ';

  @override
  String get onbGoalHabit => 'ഒരു ദൈനംദിന ശീലം വളർത്തുക';

  @override
  String get onbConcernsEye => 'ഇപ്പോൾ';

  @override
  String get onbConcernsTitle =>
      'ഈയിടെയായി എന്തെങ്കിലും നിങ്ങളെ അലട്ടുന്നുണ്ടോ?';

  @override
  String get onbConcernsBody => 'ഐച്ഛികം. ബാധകമായവ തിരഞ്ഞെടുക്കുക.';

  @override
  String get onbConcernsWhy =>
      'ഞങ്ങൾ ചോദിക്കുന്നതിന്റെ കാരണം: ഈ ഉത്തരങ്ങൾ നിർദ്ദേശങ്ങൾ ക്രമീകരിക്കാൻ മാത്രമാണ്. അവ രോഗനിർണയമല്ല, നിങ്ങൾ തിരഞ്ഞെടുക്കാതെ ഒരിക്കലും പങ്കിടില്ല.';

  @override
  String get onbConcernWindingDown => 'മനസ്സ് ശാന്തമാക്കാൻ ബുദ്ധിമുട്ട്';

  @override
  String get onbConcernWorry => 'വിട്ടുമാറാൻ പ്രയാസമുള്ള ആശങ്ക';

  @override
  String get onbConcernLowEnergy => 'കുറഞ്ഞ ഊർജ്ജം അല്ലെങ്കിൽ മൂഡ്';

  @override
  String get onbConcernLonely => 'ഏകാന്തത തോന്നുന്നു';

  @override
  String get onbConcernPressure => 'ജോലിയിലോ പഠനത്തിലോ സമ്മർദ്ദം';

  @override
  String get onbDayEye => 'നിങ്ങളുടെ ദിവസം';

  @override
  String get onbDayTitle => 'ഒരു സാധാരണ ദിവസം എങ്ങനെയാണ്?';

  @override
  String get onbDayBody =>
      'അങ്ങനെ നിർദ്ദേശങ്ങൾ നിങ്ങൾക്ക് അനുയോജ്യമായ സമയത്ത് എത്തും.';

  @override
  String get onbDayDesk => 'കൂടുതലും ഡെസ്കിൽ';

  @override
  String get onbDayOnFeet => 'ദിവസത്തിന്റെ ഭൂരിഭാഗവും നിന്നുകൊണ്ട്';

  @override
  String get onbDayShifts => 'ഷിഫ്റ്റുകൾ അല്ലെങ്കിൽ ക്രമരഹിതമായ സമയം';

  @override
  String get onbDayCaring => 'വീട്ടിൽ മറ്റുള്ളവരെ പരിചരിക്കുന്നു';

  @override
  String get onbDayStudying => 'പഠിക്കുന്നു';

  @override
  String get onbSleepEye => 'ഉറക്കം';

  @override
  String get onbSleepTitle => 'ഈ മാസം നിങ്ങളുടെ ഉറക്കം എങ്ങനെയായിരുന്നു?';

  @override
  String get onbSleepBody =>
      'നിങ്ങളോട് ഏറ്റവും യോജിക്കുന്ന ഒന്ന് തിരഞ്ഞെടുക്കുക.';

  @override
  String get onbSleepWhy =>
      'ഉറക്കത്തെക്കുറിച്ചുള്ള ഉത്തരങ്ങൾ നിങ്ങളുടെ വിശ്രമ സമയം ക്രമീകരിക്കാൻ സഹായിക്കും. ഇത് ഒഴിവാക്കി പിന്നീട് ചേർക്കാം.';

  @override
  String get onbSleepEasily => 'എനിക്ക് എളുപ്പത്തിൽ ഉറക്കം വരും';

  @override
  String get onbSleepSlow => 'ഉറക്കം വരാൻ കുറച്ച് സമയമെടുക്കും';

  @override
  String get onbSleepWakeNight => 'രാത്രിയിൽ ഞാൻ ഉണരാറുണ്ട്';

  @override
  String get onbSleepWakeEarly => 'ഞാൻ വളരെ നേരത്തെ ഉണരും';

  @override
  String get onbSleepVaries => 'ഇത് ഒരുപാട് മാറിക്കൊണ്ടിരിക്കും';

  @override
  String get onbExperienceEye => 'അനുഭവം';

  @override
  String get onbExperienceTitle => 'നിങ്ങൾ യോഗയോ ധ്യാനമോ പരീക്ഷിച്ചിട്ടുണ്ടോ?';

  @override
  String get onbExperienceBody =>
      'ശരിയായ നിലവാരം എന്നൊന്നില്ല. നിങ്ങൾ എവിടെയാണോ അവിടെ നിന്ന് ഞങ്ങൾ തുടങ്ങും.';

  @override
  String get onbExperienceNew => 'രണ്ടും പുതിയതാണ്';

  @override
  String get onbExperienceYoga => 'കുറച്ച് യോഗ';

  @override
  String get onbExperienceMeditation => 'കുറച്ച് ധ്യാനം';

  @override
  String get onbExperienceRegular => 'ഞാൻ പതിവായി പരിശീലിക്കുന്നു';

  @override
  String get onbExperienceChair =>
      'ഇരുന്നോ കസേരയിലോ ഉള്ള പരിശീലനമാണ് എനിക്കിഷ്ടം';

  @override
  String get onbExperienceChairNote => 'ഞങ്ങൾ ആദ്യം കസേര ഓപ്ഷനുകൾ നൽകും';

  @override
  String get onbPrefsEye => 'മുൻഗണനകൾ';

  @override
  String get onbPrefsTitle => 'എന്ത് ചെയ്യാനാണ് നിങ്ങൾക്ക് ഇഷ്ടം?';

  @override
  String get onbPrefsBody =>
      'തുടങ്ങാൻ കുറച്ചെണ്ണം തിരഞ്ഞെടുക്കുക. നിങ്ങളുടെ ദിനചര്യ ഇവയെ ആശ്രയിക്കും.';

  @override
  String get onbPrefBreathing => 'ശ്വസന വ്യായാമങ്ങൾ';

  @override
  String get onbPrefMeditation => 'ഗൈഡഡ് ധ്യാനം';

  @override
  String get onbPrefYoga => 'ലഘുവായ യോഗ';

  @override
  String get onbPrefSleepAudio => 'ഉറക്കത്തിനുള്ള ഓഡിയോ';

  @override
  String get onbPrefJournalling => 'ജേണലിംഗ് പ്രോംപ്റ്റുകൾ';

  @override
  String get onbPrefWalks => 'ചെറിയ നടത്തങ്ങൾ';

  @override
  String get onbCheckEye => 'ക്ഷേമ പരിശോധന';

  @override
  String get onbAssessTitle => 'തുടങ്ങാൻ ഒരു ചെറിയ പരിശോധന';

  @override
  String get onbAssessBody =>
      'പതിനാറ് ചോദ്യങ്ങൾ, ഏകദേശം അഞ്ച് മിനിറ്റ്. ഇത് നിങ്ങൾക്ക് ഒരു ആദ്യ ചിത്രം നൽകുകയും നിങ്ങളുടെ പ്ലാൻ വ്യക്തിഗതമാക്കുകയും ചെയ്യും.';

  @override
  String get onbAssessCta => 'പരിശോധന തുടങ്ങുക';

  @override
  String get onbAssessLater => 'ഇത് പിന്നീട് ചെയ്യാം';

  @override
  String get onbAssessScreeningTitle => 'ഒരു സ്ക്രീനിംഗ്, രോഗനിർണയമല്ല';

  @override
  String get onbAssessScreeningBody =>
      'യോഗ്യതയുള്ള ഒരു പ്രൊഫഷണലിന് മാത്രമേ രോഗനിർണയം നടത്താൻ കഴിയൂ.';

  @override
  String get onbAssessPauseTitle => 'ആവശ്യമുള്ളപ്പോൾ നിർത്താം';

  @override
  String get onbAssessPauseBody =>
      'നിങ്ങളുടെ ഉത്തരങ്ങൾ സേവ് ചെയ്യും, നിങ്ങൾക്ക് തിരിച്ചുവരാം.';

  @override
  String get onbAssessPrivateTitle => 'നിങ്ങൾക്ക് മാത്രം സ്വകാര്യം';

  @override
  String get onbAssessPrivateBody =>
      'നിങ്ങൾ പങ്കിടാതെ ആരും നിങ്ങളുടെ ഉത്തരങ്ങൾ കാണില്ല.';

  @override
  String get onbConsentEye => 'സമ്മതവും സ്വകാര്യതയും';

  @override
  String get onbConsentTitle => 'നിങ്ങളുടെ ഡാറ്റ, നിങ്ങളുടെ തീരുമാനങ്ങൾ';

  @override
  String get onbConsentBody =>
      'പരിശോധന പ്രവർത്തിക്കാൻ ആദ്യത്തെ രണ്ടെണ്ണം ആവശ്യമാണ്. ബാക്കിയുള്ളവ നിങ്ങളുടെ ഇഷ്ടം.';

  @override
  String get onbConsentCta => 'സമ്മതിച്ച് തുടരുക';

  @override
  String get onbConsentWhy =>
      'ക്രമീകരണങ്ങളിൽ ഇവയിൽ ഏതും മാറ്റാം, ഇഷ്ടമുള്ളപ്പോൾ നിങ്ങളുടെ ഡാറ്റ ഡിലീറ്റ് ചെയ്യാം.';

  @override
  String get onbConsentProcess =>
      'എന്റെ ഫലങ്ങൾ കാണിക്കാൻ എന്റെ ഉത്തരങ്ങൾ പ്രോസസ്സ് ചെയ്യുക';

  @override
  String get onbConsentProcessNote => 'ക്ഷേമ പരിശോധനയ്ക്ക് ആവശ്യമാണ്';

  @override
  String get onbConsentPersonalise =>
      'നിർദ്ദേശങ്ങൾ വ്യക്തിഗതമാക്കാൻ എന്റെ ഉത്തരങ്ങൾ ഉപയോഗിക്കുക';

  @override
  String get onbConsentPersonaliseNote => 'വ്യക്തിഗതമാക്കലിന് ആവശ്യമാണ്';

  @override
  String get onbConsentCompanion =>
      'AI കമ്പാനിയന് എന്റെ ഫലങ്ങൾ പരാമർശിക്കാൻ അനുവദിക്കുക';

  @override
  String get onbConsentResearch =>
      'അജ്ഞാതമാക്കിയ ഡാറ്റ ഉപയോഗിച്ച് Mettafy മെച്ചപ്പെടുത്താൻ സഹായിക്കുക';

  @override
  String get onbConsentNeeded =>
      'ക്ഷേമ പരിശോധനയ്ക്ക് ആദ്യത്തെ രണ്ടെണ്ണം വേണം. പരിശോധന ഇല്ലാതെയും നിങ്ങൾക്ക് തുടരാം.';

  @override
  String get onbContinueWithoutCheck => 'പരിശോധന ഇല്ലാതെ തുടരുക';

  @override
  String get onbMediaConsentTitle => 'വോയ്സ്, വീഡിയോ ചെക്ക്-ഇനുകൾ';

  @override
  String get onbMediaConsentNote => 'ഐച്ഛികം · പ്രത്യേകം ചോദിക്കും';

  @override
  String get onbMediaConsentBody =>
      'പിന്നീട് ചെറിയ ഗൈഡഡ് റെക്കോർഡിംഗുകൾ പരീക്ഷിക്കാൻ ഇത് അനുവദിക്കുന്നു. നിങ്ങൾ ഒന്ന് തുടങ്ങുന്നതുവരെ ഒന്നും റെക്കോർഡ് ചെയ്യില്ല, റെക്കോർഡിംഗ് ഇല്ലാത്തതുകൊണ്ട് ഒന്നും തടയപ്പെടില്ല, ക്രമീകരണങ്ങളിൽ ഏത് സമയത്തും ഇത് പിൻവലിക്കാം.';

  @override
  String onbQuestionOf(int number, int total) {
    return 'ചോദ്യം $number / $total';
  }

  @override
  String get onbNextQuestion => 'അടുത്ത ചോദ്യം';

  @override
  String get onbPauseCheck => 'നിർത്തി പിന്നീട് പൂർത്തിയാക്കുക';

  @override
  String get onbSkipQuestion => 'ഈ ചോദ്യം ഒഴിവാക്കുക';

  @override
  String get onbFinishCheck => 'പരിശോധന പൂർത്തിയാക്കുക';

  @override
  String get onbCheckPausedToast =>
      'നിങ്ങളുടെ ഉത്തരങ്ങൾ സേവ് ചെയ്തു. വിലയിരുത്തലിൽ നിന്ന് ഏത് സമയത്തും പരിശോധന തുടരാം.';

  @override
  String get onbAnalysingTitle => 'നിങ്ങളുടെ ഉത്തരങ്ങൾ ഒരുമിച്ച് ചേർക്കുന്നു';

  @override
  String get onbAnalysingBody =>
      'ഇതിന് കുറച്ച് സെക്കൻഡുകൾ എടുക്കും. ഒന്നും നിങ്ങളുടെ അക്കൗണ്ടിന് പുറത്ത് പോകുന്നില്ല.';

  @override
  String get onbAnalysingCta => 'എന്റെ തുടക്ക ചിത്രം കാണുക';

  @override
  String get onbAnalysingReadyLabel => 'നിങ്ങളുടെ തുടക്ക ചിത്രം തയ്യാറാണ്';

  @override
  String get onbAnalysingWorking => 'പ്രവർത്തിക്കുന്നു';

  @override
  String get onbAnalysingReady => 'തയ്യാർ';

  @override
  String get onbProfileEye => 'നിങ്ങളുടെ ക്ഷേമ പ്രൊഫൈൽ';

  @override
  String get onbProfileTitle => 'നിങ്ങളുടെ തുടക്ക ചിത്രം';

  @override
  String get onbProfileBody =>
      'ഇന്ന് നിങ്ങൾ ഞങ്ങളോട് പറഞ്ഞതിനെ അടിസ്ഥാനമാക്കി. ഇതൊരു സ്ക്രീനിംഗ് ആണ്, രോഗനിർണയമല്ല.';

  @override
  String get onbProfileUnavailable =>
      'ഇപ്പോൾ നിങ്ങളുടെ പരിശോധനയുടെ സ്കോർ കണക്കാക്കാനായില്ല. വിലയിരുത്തലിൽ നിന്ന് ഏത് സമയത്തും ഇത് ചെയ്യാം.';

  @override
  String get onbRecsEye => 'നിങ്ങൾക്കായി നിർദ്ദേശിക്കുന്നത്';

  @override
  String get onbRecsTitle =>
      'നിങ്ങൾ എവിടെ തുടങ്ങണമെന്ന് ഞങ്ങൾ നിർദ്ദേശിക്കുന്നു';

  @override
  String get onbRecsBody =>
      'നിങ്ങൾ ഞങ്ങളോട് പറഞ്ഞതിൽ നിന്നാണ് നിങ്ങളുടെ ദിവസേനയുള്ള പ്ലാൻ തുടങ്ങുന്നത്. അതിലെ ഓരോ നിർദ്ദേശവും അത് എന്തുകൊണ്ട് അവിടെയുണ്ടെന്ന് പറയുന്നു.';

  @override
  String get onbRecsGoalBody =>
      'നിങ്ങൾ ഇത് തിരഞ്ഞെടുത്തു. നിങ്ങളുടെ ദിവസേനയുള്ള പ്ലാൻ ഇത് കണക്കിലെടുക്കുന്നു.';

  @override
  String get onbRecsNoGoals =>
      'നിങ്ങൾ ലക്ഷ്യമൊന്നും തിരഞ്ഞെടുത്തില്ല, അതിനാൽ നിങ്ങളുടെ പ്ലാൻ ഒരു ലഘുവായ മിശ്രണത്തോടെ തുടങ്ങുന്നു. എങ്കിലും ഓരോ നിർദ്ദേശവും അത് എന്തുകൊണ്ട് അവിടെയുണ്ടെന്ന് പറയുന്നു.';

  @override
  String get onbRoutineEye => 'നിങ്ങളുടെ ആദ്യ ദിനചര്യ';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes മിനിറ്റിൽ ഒതുങ്ങുന്ന ഒരു ദിവസം',
      one: '1 മിനിറ്റിൽ ഒതുങ്ങുന്ന ഒരു ദിവസം',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => 'തൽക്കാലം, ഒരു ലഘുവായ ദിവസം';

  @override
  String get onbRoutineBody =>
      'ഏത് ദിവസവും എന്തും മാറ്റുകയോ ഒഴിവാക്കുകയോ ചെയ്യാം. ഒരു ലഘുവായ പ്ലാൻ എപ്പോഴും ഒരു ടാപ്പ് അകലെയാണ്.';

  @override
  String onbRoutineSlotBody(int minutes) {
    return 'ഏകദേശം $minutes മിനിറ്റ്';
  }

  @override
  String get onbRoutineCta => 'നന്നായിട്ടുണ്ട്';

  @override
  String get onbRoutineEdit => 'ദിനചര്യ എഡിറ്റ് ചെയ്യുക';

  @override
  String get onbRoutineEmpty =>
      'ഇതുവരെ ഒന്നും പ്ലാൻ ചെയ്തിട്ടില്ല. എന്റെ ക്ഷേമം എന്നതിൽ നിന്ന് ഇഷ്ടമുള്ളപ്പോൾ ഒരു ചെറിയ കാര്യം ചേർക്കുക.';

  @override
  String get onbEditRoutineTitle => 'നിങ്ങളുടെ ആദ്യ ദിനചര്യ എഡിറ്റ് ചെയ്യുക';

  @override
  String get onbEditRoutineBody =>
      'സഹായിക്കുന്നവ നിലനിർത്തുക. പിന്നീട് ഏത് ദിവസവും എന്തും മാറ്റുകയോ ഒഴിവാക്കുകയോ ചെയ്യാം.';

  @override
  String get onbDoneEye => 'എല്ലാം തയ്യാർ';

  @override
  String get onbDoneTitleShort => 'നിങ്ങൾ തയ്യാറാണ്';

  @override
  String onbDoneTitle(String name) {
    return 'നിങ്ങൾ തയ്യാറാണ്, $name';
  }

  @override
  String get onbDoneBody =>
      'നിങ്ങളുടെ ദിനചര്യ ഇന്ന് തുടങ്ങുന്നു, സംസാരിക്കണമെന്ന് തോന്നുമ്പോഴെല്ലാം കമ്പാനിയൻ ഇവിടെയുണ്ട്.';

  @override
  String get onbGoHome => 'ഹോമിലേക്ക് പോകുക';

  @override
  String get onbChapterAccount => 'അക്കൗണ്ട്';

  @override
  String get onbChapterAboutYou => 'നിങ്ങളെക്കുറിച്ച്';

  @override
  String get onbChapterCheck => 'പരിശോധന';

  @override
  String get onbChapterPlan => 'നിങ്ങളുടെ പദ്ധതി';

  @override
  String get setupCardTitle => 'Mettafy നിങ്ങളുടേതാക്കൂ';

  @override
  String get setupCardBody =>
      'നിർദ്ദേശങ്ങൾ നിങ്ങൾക്ക് ചേരാൻ മൂന്ന് ചെറിയ ഭാഗങ്ങൾ. ഏത് ക്രമത്തിലും, സൗകര്യം പോലെ ചെയ്യാം.';

  @override
  String get setupAboutTime => 'ഏകദേശം 2 മിനിറ്റ്';

  @override
  String get setupCheckTime => 'ഏകദേശം 5 മിനിറ്റ്';

  @override
  String get setupRoutineTime => 'ഏകദേശം 1 മിനിറ്റ്';

  @override
  String setupProgress(int done, int total) {
    return '$total-ൽ $done പൂർത്തിയായി';
  }

  @override
  String get setupNotNow => 'ഇപ്പോൾ വേണ്ട';

  @override
  String get setupDoneTitle => 'എല്ലാം തയ്യാർ';

  @override
  String get setupDoneBody =>
      'നിങ്ങൾ പറഞ്ഞതിനനുസരിച്ച് Mettafy ഇപ്പോൾ ഒരുങ്ങി. ക്രമീകരണങ്ങളിൽ എപ്പോൾ വേണമെങ്കിലും മാറ്റാം.';

  @override
  String get setupGotIt => 'ശരി';

  @override
  String get setupSaved =>
      'സേവ് ചെയ്തു. നിങ്ങളുടെ നിർദ്ദേശങ്ങൾ ഇപ്പോൾ ഇത് ഉപയോഗിക്കുന്നു.';

  @override
  String get profSlotMorning => 'രാവിലെ';

  @override
  String get profSlotMorningDetail => 'ലഘുവായ സ്ട്രെച്ചും ഒരു ചെക്ക്-ഇന്നും';

  @override
  String get profSlotMidday => 'ഉച്ച';

  @override
  String get profSlotMiddayDetail => 'ചെറിയൊരു ശ്വസന റീസെറ്റ്';

  @override
  String get profSlotEvening => 'വൈകുന്നേരം';

  @override
  String get profSlotEveningDetail => 'ഇന്ന് എങ്ങനെയുണ്ടായിരുന്നു?';

  @override
  String get profSlotWindDown => 'വിശ്രമ സമയം';

  @override
  String get profSlotWindDownDetail => 'ഉറക്കത്തിനായി ബോഡി സ്കാൻ';

  @override
  String get profTopicAppointments => 'അപ്പോയിന്റ്മെന്റ് ഓർമ്മപ്പെടുത്തലുകൾ';

  @override
  String get profTopicAppointmentsDetail => 'തലേദിവസവും 10 മിനിറ്റ് മുമ്പും';

  @override
  String get profTopicResults => 'ഫലങ്ങൾ തയ്യാർ';

  @override
  String get profTopicResultsDetail =>
      'ഒരു പരിശോധനയോ റിപ്പോർട്ടോ വായിക്കാൻ തയ്യാറാകുമ്പോൾ';

  @override
  String get profTopicInsights => 'പ്രതിവാര അവലോകനം';

  @override
  String get profTopicInsightsDetail =>
      'ഞായറാഴ്ച വൈകുന്നേരം, നിങ്ങളുടെ ആഴ്ചയിലേക്ക് ഒരു ചെറിയ നോട്ടം';

  @override
  String get profTopicCompanion => 'കമ്പാനിയൻ ചെക്ക്-ഇന്നുകൾ';

  @override
  String get profTopicCompanionDetail =>
      'ഒരു സംഭാഷണം തുടരാൻ ഇടയ്ക്കൊരു ഓർമ്മപ്പെടുത്തൽ';

  @override
  String get profConsentAccountTitle => 'എന്റെ അക്കൗണ്ട് പ്രവർത്തിപ്പിക്കുക';

  @override
  String get profConsentAccountBody =>
      'Mettafy എനിക്കായി പ്രവർത്തിക്കാൻ എന്റെ പ്രൊഫൈലും ചെക്ക്-ഇന്നുകളും ഫലങ്ങളും സൂക്ഷിക്കുക.';

  @override
  String get profConsentPersonalisationTitle => 'നിർദ്ദേശങ്ങൾ വ്യക്തിഗതമാക്കുക';

  @override
  String get profConsentPersonalisationBody =>
      'ദിനചര്യകളും നിർദ്ദേശങ്ങളും ട്രെൻഡുകളും രൂപപ്പെടുത്താൻ എന്റെ ഉത്തരങ്ങളും പ്രവർത്തനങ്ങളും ഉപയോഗിക്കുക.';

  @override
  String get profConsentClinicalTitle => 'എന്റെ പ്രൊഫഷണലുമായി പങ്കിടുക';

  @override
  String profConsentClinicalBody(String pro) {
    return 'ബുക്ക് ചെയ്ത കൺസൾട്ടേഷനുകൾക്ക് മാത്രം, ഞാൻ തിരഞ്ഞെടുക്കുന്ന ഫലങ്ങളും സംഗ്രഹങ്ങളും $pro കാണട്ടെ.';
  }

  @override
  String get profConsentAiTitle => 'AI പ്രോസസ്സിംഗ്';

  @override
  String get profConsentAiBody =>
      'എനിക്ക് മറുപടി നൽകാൻ AI കമ്പാനിയൻ എന്റെ ഫലങ്ങളും ചെക്ക്-ഇന്നുകളും വായിക്കട്ടെ. അതൊരു ക്ലിനീഷ്യനല്ല.';

  @override
  String get profConsentAudioTitle => 'ശബ്ദ റെക്കോർഡിംഗ്';

  @override
  String get profConsentAudioBody =>
      'വോയ്സ് ചെക്ക്-ഇന്നുകൾക്കായി എന്റെ ശബ്ദം റെക്കോർഡ് ചെയ്യുക. ഞാൻ തിരഞ്ഞെടുത്താലല്ലാതെ സൂക്ഷിക്കില്ല, സൂക്ഷിച്ചാൽ 7 ദിവസത്തിനു ശേഷം ഇല്ലാതാക്കും.';

  @override
  String get profConsentVideoTitle => 'വീഡിയോ റെക്കോർഡിംഗ്';

  @override
  String get profConsentVideoBody =>
      'ഒരു ചെക്ക്-ഇന്നിനായി വീഡിയോ റെക്കോർഡ് ചെയ്യുക. ആ സെഷനു മാത്രം ഉപയോഗിക്കും, വികാരങ്ങൾ കണ്ടെത്താൻ ഒരിക്കലും വിശകലനം ചെയ്യില്ല.';

  @override
  String get profConsentRemindersTitle => 'ഓർമ്മപ്പെടുത്തലുകൾ';

  @override
  String get profConsentRemindersBody =>
      'എന്റെ ദിനചര്യയ്ക്കും അപ്പോയിന്റ്മെന്റുകൾക്കുമായി മൃദുവായ ഓർമ്മപ്പെടുത്തലുകൾ അയയ്ക്കുക.';

  @override
  String get profConsentImprovementTitle =>
      'Mettafy മെച്ചപ്പെടുത്താൻ സഹായിക്കുക';

  @override
  String get profConsentImprovementBody =>
      'ഗവേഷണത്തിനും ഉൽപ്പന്നം മെച്ചപ്പെടുത്താനും വ്യക്തിയെ തിരിച്ചറിയാനാകാത്ത, സമാഹരിച്ച ഡാറ്റ ഉപയോഗിക്കുക. എന്റെ ക്ലിനിക്കൽ ഡാറ്റയോ മീഡിയ ഡാറ്റയോ മോഡലുകളെ പരിശീലിപ്പിക്കാൻ ഒരിക്കലും ഉപയോഗിക്കില്ല.';

  @override
  String get profYourProfessional => 'നിങ്ങളുടെ പ്രൊഫഷണൽ';

  @override
  String get profViaOnboarding => 'ഓൺബോർഡിംഗ്';

  @override
  String get profViaSettings => 'ക്രമീകരണങ്ങൾ';

  @override
  String get profViaVoiceCheckIn => 'വോയ്സ് ചെക്ക്-ഇൻ';

  @override
  String get profViaBooking => 'ബുക്കിംഗ്';

  @override
  String get profViaCompanion => 'കമ്പാനിയൻ';

  @override
  String get profRetRecordings => 'ശബ്ദ, വീഡിയോ റെക്കോർഡിംഗുകൾ';

  @override
  String get profRetRecordingsKept =>
      'നിങ്ങൾ തിരഞ്ഞെടുത്താലല്ലാതെ സൂക്ഷിക്കില്ല';

  @override
  String get profRetRecordingsDetail =>
      'ഒരു റെക്കോർഡിംഗ് സൂക്ഷിച്ചാൽ, 7 ദിവസത്തിനു ശേഷം അത് ഇല്ലാതാക്കും.';

  @override
  String get profRetConversations => 'കമ്പാനിയൻ സംഭാഷണങ്ങൾ';

  @override
  String get profRetConversationsKept => 'നിങ്ങൾ ഇല്ലാതാക്കുന്നതുവരെ';

  @override
  String get profRetConversationsDetail =>
      'എപ്പോൾ വേണമെങ്കിലും ഒന്നോ എല്ലാമോ ഇല്ലാതാക്കാം.';

  @override
  String get profRetCheckIns => 'ചെക്ക്-ഇന്നുകളും മൂഡും';

  @override
  String get profRetWhileOpen => 'നിങ്ങളുടെ അക്കൗണ്ട് നിലനിൽക്കുന്നിടത്തോളം';

  @override
  String get profRetDeletedWithAccount =>
      'നിങ്ങളുടെ അക്കൗണ്ടിനൊപ്പം ഇല്ലാതാക്കും.';

  @override
  String get profRetScreening => 'സ്ക്രീനിംഗ് ഫലങ്ങൾ';

  @override
  String get profRetClinicalNotes => 'ക്ലിനിക്കൽ കുറിപ്പുകൾ';

  @override
  String get profRetClinicalNotesKept => 'നിയമം ആവശ്യപ്പെടുന്നിടത്തോളം';

  @override
  String get profRetClinicalNotesDetail =>
      'മെഡിക്കൽ രേഖ നിയമങ്ങൾ പ്രകാരം നിങ്ങളുടെ പ്രൊഫഷണൽ എഴുതി സൂക്ഷിക്കുന്നു.';

  @override
  String get profSeeYou => 'നിങ്ങൾ';

  @override
  String get profSeeYouSees => 'നിങ്ങളുടെ അക്കൗണ്ടിലെ എല്ലാം.';

  @override
  String get profSeePro => 'നിങ്ങളുടെ പ്രൊഫഷണൽ';

  @override
  String get profSeeProSees =>
      'ബുക്ക് ചെയ്ത കൺസൾട്ടേഷനായി നിങ്ങൾ പങ്കിടുന്നത് മാത്രം. പങ്കിടൽ നിർത്തുമ്പോൾ ആക്സസ് അവസാനിക്കും.';

  @override
  String get profSeeProNever =>
      'നിങ്ങളുടെ കമ്പാനിയൻ സംഭാഷണങ്ങൾ, നിങ്ങൾ ഒരു സംഗ്രഹം പങ്കിട്ടില്ലെങ്കിൽ.';

  @override
  String get profSeeAi => 'AI കമ്പാനിയൻ';

  @override
  String get profSeeAiSees =>
      'AI പ്രോസസ്സിംഗ് ഓണായിരിക്കുമ്പോൾ, നിങ്ങളുടെ ഫലങ്ങളും ചെക്ക്-ഇന്നുകളും.';

  @override
  String get profSeeAiNever =>
      'ക്ലിനിക്കൽ കുറിപ്പുകൾ. പങ്കിട്ട കെയർ പ്ലാൻ വായിക്കാം, പക്ഷേ ഒരിക്കലും മാറ്റില്ല.';

  @override
  String get profSeeAdmins => 'Mettafy അഡ്മിനിസ്ട്രേറ്റർമാർ';

  @override
  String get profSeeAdminsSees =>
      'മേൽനോട്ടത്തിനായി, അക്കൗണ്ട് നിലയും സുരക്ഷാ സംഭവങ്ങളും.';

  @override
  String get profSeeAdminsNever =>
      'ഏതെങ്കിലും കുറിപ്പിന്റെയോ ഫലത്തിന്റെയോ സംഭാഷണത്തിന്റെയോ ഉള്ളടക്കം.';

  @override
  String get profSeeOthers => 'തൊഴിലുടമകളും മറ്റുള്ളവരും';

  @override
  String get profSeeOthersSees => 'നിങ്ങളെക്കുറിച്ച് ഒന്നും ഇല്ല.';

  @override
  String get profSeeOthersNever => 'വ്യക്തിഗത ഡാറ്റ ഒന്നും, ഒരിക്കലും.';

  @override
  String get profGrantNothing => 'ഇപ്പോൾ ഒന്നുമില്ല';

  @override
  String get profGrantCatScreening => 'സ്ക്രീനിംഗ് ഫലങ്ങൾ';

  @override
  String get profGrantCatTrends => 'ട്രെൻഡുകൾ';

  @override
  String get profGrantCatAiSummaries => 'AI സംഗ്രഹങ്ങൾ';

  @override
  String get profGrantCatCheckIns => 'ചെക്ക്-ഇന്നുകൾ';

  @override
  String get profGoalSleep => 'നന്നായി ഉറങ്ങുക';

  @override
  String get profGoalCalm => 'കൂടുതൽ ശാന്തമാകുക';

  @override
  String get profGoalStress => 'സമ്മർദ്ദം കൈകാര്യം ചെയ്യുക';

  @override
  String get profGoalMood => 'മൂഡ് മെച്ചപ്പെടുത്തുക';

  @override
  String get profGoalFocus => 'നന്നായി ശ്രദ്ധിക്കുക';

  @override
  String get profGoalHabit => 'ദിവസേനയുള്ള ശീലം വളർത്തുക';

  @override
  String get profDeviceBrowser => 'ഈ ബ്രൗസർ';

  @override
  String get profDevicePhone => 'ഈ ഫോൺ';

  @override
  String get profDeviceIos => 'ഈ iPhone അല്ലെങ്കിൽ iPad';

  @override
  String get profDeviceWindows => 'ഈ Windows കമ്പ്യൂട്ടർ';

  @override
  String get profDeviceMac => 'ഈ Mac';

  @override
  String get profDeviceOther => 'ഈ ഉപകരണം';

  @override
  String get profDeviceActiveNow => 'ഇപ്പോൾ സജീവം';

  @override
  String get profTopicAll => 'എല്ലാം';

  @override
  String get profTopicSleep => 'ഉറക്കം';

  @override
  String get profTopicStress => 'സമ്മർദ്ദം';

  @override
  String get profTopicMood => 'മൂഡ്';

  @override
  String get profTopicCare => 'പരിചരണം നേടൽ';

  @override
  String get profTopicPrivacy => 'സ്വകാര്യത';

  @override
  String get profGuideSleepTitle =>
      'മനസ്സ് ശാന്തമാകാൻ സമയമെടുക്കുന്നത് എന്തുകൊണ്ട്';

  @override
  String get profGuideSleepSummary =>
      'ഉറക്കത്തിനു മുമ്പുള്ള ഒരു മണിക്കൂറിൽ എന്ത് സംഭവിക്കുന്നു, അതിനെ സഹായിക്കാൻ മൂന്ന് ചെറിയ വഴികളും.';

  @override
  String get profGuideSleepBody1 =>
      'നിങ്ങൾ കിടക്കുന്നതിനു വളരെ മുമ്പേ ശരീരം ഉറക്കത്തിനായി തയ്യാറെടുക്കാൻ തുടങ്ങും. തെളിച്ചമുള്ള സ്ക്രീനുകളും ജോലി സന്ദേശങ്ങളും തിരക്കുള്ള ചിന്തകളും ആ പ്രക്രിയയെ വൈകിപ്പിക്കാം.';

  @override
  String get profGuideSleepBody2 =>
      'വിശ്രമിക്കാൻ ഒരു നിശ്ചിത സമയം വയ്ക്കുക, അതിനു ശേഷം ലൈറ്റുകൾ മങ്ങിക്കുക, കിടക്കയിൽ എത്തിയാൽ ചെറിയൊരു ബോഡി സ്കാൻ ചെയ്യുക.';

  @override
  String get profGuideSleepBody3 =>
      'ഉറക്ക പ്രശ്നങ്ങൾ ഏതാനും ആഴ്ചകൾ നീണ്ടുനിൽക്കുകയോ ദിവസങ്ങളെ ബാധിക്കുകയോ ചെയ്താൽ, ഒരു പ്രൊഫഷണലുമായി സംസാരിക്കുക.';

  @override
  String get profGuideStressTitle => 'സമ്മർദ്ദം: അതെന്താണ്, എന്ത് സഹായിക്കും';

  @override
  String get profGuideStressSummary =>
      'സമ്മർദ്ദം ഒരു സാധാരണ പ്രതികരണമാണ്. അത് നേരത്തെ ശ്രദ്ധിക്കാനും കുറയ്ക്കാനും ഇതാ വഴികൾ.';

  @override
  String get profGuideStressBody1 =>
      'ചെറിയ സമയത്തെ സമ്മർദ്ദം പ്രവർത്തിക്കാൻ നമ്മെ സഹായിക്കും. അത് തുടർച്ചയായി നിലനിന്നാൽ ഉറക്കവും മൂഡും ശ്രദ്ധയും ബാധിക്കപ്പെടാം.';

  @override
  String get profGuideStressBody2 =>
      'ദീർഘമായി ശ്വാസം വിടുന്ന പതുക്കെയുള്ള ശ്വസനം, ചെറിയൊരു നടത്തം, അല്ലെങ്കിൽ തോന്നുന്നതിന് പേര് നൽകൽ എന്നിവ മിനിറ്റുകൾക്കുള്ളിൽ അത് കുറയ്ക്കും.';

  @override
  String get profGuideLowTitle =>
      'മനസ്സ് തളർന്ന ദിവസങ്ങളും അവയെ നേരിടാനുള്ള വഴികളും';

  @override
  String get profGuideLowSummary =>
      'എല്ലാം ഭാരമായി തോന്നുന്ന ദിവസങ്ങൾക്കായി ചെറിയ ചുവടുകൾ.';

  @override
  String get profGuideLowBody1 =>
      'മനസ്സ് തളർന്ന ദിവസം, ചെറുതായി ലക്ഷ്യമിടുക: ഒരു ഗ്ലാസ് വെള്ളം, ഒരു സുഹൃത്തിന് ഒരു സന്ദേശം, പുറത്ത് അഞ്ച് മിനിറ്റ്.';

  @override
  String get profGuideLowBody2 =>
      'രണ്ടാഴ്ചയോ അതിലധികമോ മിക്ക ദിവസങ്ങളിലും മൂഡ് താഴ്ന്നിരിക്കുന്നുവെങ്കിൽ, ഒരു പ്രൊഫഷണലിന് സഹായിക്കാനാകും.';

  @override
  String get profGuideChooseTitle => 'ഒരു പ്രൊഫഷണലിനെ തിരഞ്ഞെടുക്കൽ';

  @override
  String get profGuideChooseSummary =>
      'സൈക്യാട്രിസ്റ്റ്, സൈക്കോളജിസ്റ്റ്, അതോ കൗൺസലർ? ഓരോരുത്തരും എന്ത് ചെയ്യുന്നു, എങ്ങനെ തിരഞ്ഞെടുക്കാം.';

  @override
  String get profGuideChooseBody1 =>
      'സൈക്യാട്രിസ്റ്റുകൾ രോഗനിർണ്ണയം നടത്താനും മരുന്ന് കുറിക്കാനും കഴിയുന്ന ഡോക്ടർമാരാണ്. സൈക്കോളജിസ്റ്റുകളും കൗൺസലർമാരും സംസാര ചികിത്സകൾ നൽകുന്നു.';

  @override
  String get profGuideChooseBody2 =>
      'ഭാഷ, സമയം, രീതി എന്നിവ അനുസരിച്ച് ഫിൽട്ടർ ചെയ്യാം, എപ്പോൾ വേണമെങ്കിലും പ്രൊഫഷണലിനെ മാറ്റാം.';

  @override
  String get profGuideScreeningTitle =>
      'ഒരു സ്ക്രീനിംഗ് ഫലം എന്താണ് അർത്ഥമാക്കുന്നത്';

  @override
  String get profGuideScreeningSummary =>
      'സ്ക്രീനിംഗ് ഫലം ഒരു സംഭാഷണത്തിന്റെ തുടക്കമാണ്, രോഗനിർണ്ണയമല്ല.';

  @override
  String get profGuideScreeningBody1 =>
      'ചോദ്യാവലികൾ ശ്രദ്ധ വേണ്ട മേഖലകൾ ചൂണ്ടിക്കാണിക്കുന്നു. യോഗ്യതയുള്ള ഒരു പ്രൊഫഷണലിന് മാത്രമേ രോഗനിർണ്ണയം നടത്താനാകൂ.';

  @override
  String get profGuideScreeningBody2 =>
      'ഫലങ്ങൾ നിഷ്പക്ഷമായ തട്ടുകളായി കാണിക്കുന്നു, ആര് കാണണമെന്ന് നിങ്ങൾ തീരുമാനിക്കും.';

  @override
  String get profGuideDataTitle => 'നിങ്ങളുടെ ഡാറ്റ, നിങ്ങളുടെ തീരുമാനം';

  @override
  String get profGuideDataSummary =>
      'Mettafy എന്ത് സൂക്ഷിക്കുന്നു, എത്ര കാലം, അത് എങ്ങനെ കൂടെ കൊണ്ടുപോകാം.';

  @override
  String get profGuideDataBody1 =>
      'നിങ്ങളുടെ ഡാറ്റയുടെ ഓരോ ഉപയോഗത്തിനും പ്രത്യേക സമ്മതമുണ്ട്, ഐച്ഛികമായ ഏതും നിങ്ങൾക്ക് ഓഫ് ചെയ്യാം.';

  @override
  String get profGuideDataBody2 =>
      'ക്രമീകരണങ്ങൾ, സ്വകാര്യതയും ഡാറ്റയും എന്നതിൽ ഒരു പകർപ്പ് എക്സ്പോർട്ട് ചെയ്യുകയോ ഇല്ലാതാക്കാൻ അഭ്യർത്ഥിക്കുകയോ ചെയ്യാം.';

  @override
  String get profFaqTherapyQ => 'Mettafy തെറാപ്പിക്ക് പകരമാണോ?';

  @override
  String get profFaqTherapyA =>
      'അല്ല. Mettafy നിങ്ങളുടെ ദൈനംദിന ക്ഷേമത്തെ പിന്തുണയ്ക്കുകയും യോഗ്യതയുള്ള പ്രൊഫഷണലുകളിലേക്ക് എത്താൻ സഹായിക്കുകയും ചെയ്യുന്നു. ഇത് രോഗനിർണ്ണയമോ ചികിത്സയോ നടത്തുന്നില്ല.';

  @override
  String get profFaqClinicianQ => 'AI കമ്പാനിയൻ ഒരു ക്ലിനീഷ്യനാണോ?';

  @override
  String get profFaqClinicianA =>
      'അല്ല. കമ്പാനിയൻ ഒരു AI ആണ്. ചിന്തിക്കാനും പ്രവർത്തനങ്ങൾ കണ്ടെത്താനും അത് സഹായിക്കും, ആവശ്യമുള്ളപ്പോൾ ആളുകളിലേക്ക് നിങ്ങളെ നയിക്കും.';

  @override
  String get profFaqWatchQ =>
      'ആരെങ്കിലും എന്റെ സംഭാഷണങ്ങൾ നിരീക്ഷിക്കുന്നുണ്ടോ?';

  @override
  String get profFaqWatchA =>
      'ആരും നിങ്ങളുടെ സംഭാഷണങ്ങൾ തത്സമയം നിരീക്ഷിക്കുന്നില്ല. Mettafy ഒരു അടിയന്തര സേവനമല്ല. അടിയന്തര സഹായം വേണമെങ്കിൽ, ഇപ്പോൾ സഹായം ഉപയോഗിക്കുക.';

  @override
  String get profFaqResultsQ => 'എന്റെ ഫലങ്ങൾ ആർക്ക് കാണാം?';

  @override
  String get profFaqResultsA =>
      'നിങ്ങൾക്ക് മാത്രം, ബുക്ക് ചെയ്ത കൺസൾട്ടേഷനായി ഒരു പ്രൊഫഷണലുമായി പങ്കിടാൻ നിങ്ങൾ തീരുമാനിച്ചില്ലെങ്കിൽ. എപ്പോൾ വേണമെങ്കിലും പങ്കിടൽ നിർത്താം.';

  @override
  String get profFaqCrisisQ => 'പ്രതിസന്ധി പിന്തുണ Pro-യുടെ ഭാഗമാണോ?';

  @override
  String get profFaqCrisisA =>
      'അല്ല. ഇപ്പോൾ സഹായം, ക്രൈസിസ് ലൈനുകൾ, ഗ്രൗണ്ടിംഗ് വ്യായാമങ്ങൾ എന്നിവ എല്ലാവർക്കും എപ്പോഴും സൗജന്യമാണ്.';

  @override
  String get profFaqDeleteQ => 'എന്റെ ഡാറ്റ എങ്ങനെ ഇല്ലാതാക്കാം?';

  @override
  String get profFaqDeleteA =>
      'ക്രമീകരണങ്ങൾ, സ്വകാര്യതയും ഡാറ്റയും എന്നതിലേക്ക് പോകുക. റെക്കോർഡിംഗുകൾ, സംഭാഷണങ്ങൾ, ഫലങ്ങൾ എന്നിവ ഓരോന്നും ഒറ്റ ഘട്ടത്തിൽ ഇല്ലാതാക്കാം, അല്ലെങ്കിൽ മുഴുവൻ അക്കൗണ്ടും ഇല്ലാതാക്കാം.';

  @override
  String get profProfileTitle => 'പ്രൊഫൈൽ';

  @override
  String get profSettingsTitle => 'ക്രമീകരണങ്ങൾ';

  @override
  String get profDisclaimer =>
      'Mettafy ക്ഷേമത്തെ പിന്തുണയ്ക്കുന്നു. ഇത് രോഗനിർണ്ണയം നടത്തുന്നില്ല.';

  @override
  String get profResourcesTitle => 'വിഭവങ്ങൾ';

  @override
  String get profResourcesSubtitle => 'ഗൈഡുകൾ, ഉത്തരങ്ങൾ, വിളിക്കാവുന്ന ആളുകൾ.';

  @override
  String get profGuidesHeader => 'ഗൈഡുകൾ';

  @override
  String get profCommonQuestions => 'പതിവ് ചോദ്യങ്ങൾ';

  @override
  String profAccountCardLabel(String name) {
    return 'അക്കൗണ്ട്, $name';
  }

  @override
  String get profGroupAccount => 'അക്കൗണ്ട്';

  @override
  String get profPlanProSubtitle =>
      'Mettafy Pro. ഇപ്പോൾ സഹായം എപ്പോഴും സൗജന്യം';

  @override
  String get profPlanFreeSubtitle =>
      'സൗജന്യ പ്ലാൻ. ഇപ്പോൾ സഹായം എപ്പോഴും സൗജന്യം';

  @override
  String get profGroupPrivacy => 'സ്വകാര്യത';

  @override
  String get profGroupPreferences => 'മുൻഗണനകൾ';

  @override
  String get profAppearance => 'രൂപം';

  @override
  String get profGroupSupport => 'പിന്തുണ';

  @override
  String get profHelpNow => 'ഇപ്പോൾ സഹായം';

  @override
  String get profHelpNowSubtitle =>
      'ക്രൈസിസ് ലൈനുകളും ഗ്രൗണ്ടിംഗും. എപ്പോഴും സൗജന്യം.';

  @override
  String get profSecAccount => 'അക്കൗണ്ട്';

  @override
  String get profSecAccountSub => 'പേര്, ഇമെയിൽ, സൈൻ-ഇൻ, ഉപകരണങ്ങൾ';

  @override
  String get profSecAccountIntro =>
      'നിങ്ങളെ തിരിച്ചറിയുന്ന വിവരങ്ങളും സൈൻ ഇൻ ചെയ്ത ഉപകരണങ്ങളും.';

  @override
  String get profSecNotifications => 'അറിയിപ്പുകൾ';

  @override
  String get profSecNotificationsSub =>
      'ഓർമ്മപ്പെടുത്തലുകൾ, നിശ്ശബ്ദ സമയം, എല്ലാം നിർത്തുക';

  @override
  String get profSecNotificationsIntro =>
      'Mettafy എപ്പോൾ നിങ്ങളെ ഓർമ്മിപ്പിക്കാമെന്ന് തിരഞ്ഞെടുക്കുക. ലോക്ക് സ്ക്രീനിൽ അറിയിപ്പുകൾ ഒരിക്കലും ഫലങ്ങളോ പ്രൊഫഷണലുകളുടെ പേരുകളോ സംഭാഷണ വാചകമോ കാണിക്കില്ല.';

  @override
  String get profSecPrivacy => 'സ്വകാര്യതയും ഡാറ്റയും';

  @override
  String get profSecPrivacySub =>
      'ആക്സസ്, എക്സ്പോർട്ട്, ഇല്ലാതാക്കൽ, സൂക്ഷിക്കൽ';

  @override
  String get profSecPrivacyIntro =>
      'നിങ്ങളുടെ ഡാറ്റ നിങ്ങളുടേതാണ്. എന്ത് സൂക്ഷിച്ചിരിക്കുന്നുവെന്ന് കാണുക, ഒരു പകർപ്പ് എടുക്കുക, അല്ലെങ്കിൽ ഇല്ലാതാക്കാൻ ഞങ്ങളോട് ആവശ്യപ്പെടുക.';

  @override
  String get profSecConsents => 'സമ്മതങ്ങൾ';

  @override
  String get profSecConsentsSub =>
      'നിങ്ങൾ എന്തിന് സമ്മതിച്ചു, എപ്പോൾ, അത് എങ്ങനെ മാറ്റാം';

  @override
  String get profSecConsentsIntro =>
      'നിങ്ങളുടെ ഡാറ്റയുടെ ഓരോ ഉപയോഗത്തിനും പ്രത്യേക സമ്മതമുണ്ട്. ഐച്ഛികമായവ എപ്പോൾ വേണമെങ്കിലും ഓഫ് ചെയ്യാം, ഓരോ മാറ്റവും രേഖപ്പെടുത്തും.';

  @override
  String get profSecAccessibility => 'പ്രവേശനക്ഷമത';

  @override
  String get profSecAccessibilitySub =>
      'ടെക്സ്റ്റ് വലുപ്പം, ചലനം, അടിക്കുറിപ്പുകൾ, കോൺട്രാസ്റ്റ്';

  @override
  String get profSecAccessibilityIntro =>
      'Mettafy വായിക്കാനും കേൾക്കാനും ഉപയോഗിക്കാനും എളുപ്പമാക്കുക. നിങ്ങളുടെ ഉപകരണ ക്രമീകരണങ്ങളും എപ്പോഴും പാലിക്കും.';

  @override
  String get profSecSubscription => 'സബ്സ്ക്രിപ്ഷൻ';

  @override
  String get profSecSubscriptionSub =>
      'നിങ്ങളുടെ പ്ലാൻ. ഇപ്പോൾ സഹായം എപ്പോഴും സൗജന്യം';

  @override
  String get profSecSubscriptionIntro =>
      'നിങ്ങൾക്ക് അനുയോജ്യമായ പ്ലാൻ തിരഞ്ഞെടുക്കുക. സുരക്ഷാ പിന്തുണ ഒരിക്കലും ഒരു പ്ലാനിന്റെ ഭാഗമല്ല.';

  @override
  String get profSecLanguage => 'ഭാഷ';

  @override
  String get profSecLanguageSub => 'Mettafy സംസാരിക്കുന്ന ഭാഷ';

  @override
  String get profSecLanguageIntro =>
      'ഇതുവരെ വിവർത്തനം ചെയ്യാത്ത ഉള്ളടക്കം ഇംഗ്ലീഷിൽ കാണിക്കും.';

  @override
  String get profSecAppearance => 'രൂപം';

  @override
  String get profSecAppearanceSub => 'ലൈറ്റ്, ഡാർക്ക്, അല്ലെങ്കിൽ ഉപകരണം പോലെ';

  @override
  String get profSecAppearanceIntro =>
      'ഡാർക്ക് ഒരു പൂർണ്ണ തീം ആണ്, നിറങ്ങൾ മറിച്ചിടലല്ല.';

  @override
  String get profSecHelp => 'സഹായവും നിയമപരവും';

  @override
  String get profSecHelpSub => 'പിന്തുണ, നിബന്ധനകൾ, സ്വകാര്യതാ അറിയിപ്പ്';

  @override
  String get profSecHelpIntro =>
      'ഉത്തരങ്ങൾ, സംസാരിക്കാൻ ആളുകൾ, Mettafy-യെ നിയന്ത്രിക്കുന്ന രേഖകൾ.';

  @override
  String get profSaveIdle =>
      'എല്ലാ ഉപകരണങ്ങളിലും, നിങ്ങളുടെ അക്കൗണ്ടിൽ സേവ് ചെയ്തു.';

  @override
  String get profSaveSaving => 'സേവ് ചെയ്യുന്നു…';

  @override
  String get profSaveSaved => 'നിങ്ങളുടെ അക്കൗണ്ടിൽ സേവ് ചെയ്തു.';

  @override
  String get profSaveFailed =>
      'ഇതുവരെ അക്കൗണ്ടിൽ സേവ് ചെയ്തിട്ടില്ല. ഈ ഉപകരണത്തിൽ ഇത് ബാധകമാണ്; ഓൺലൈനിൽ തിരിച്ചെത്തുമ്പോൾ വീണ്ടും മാറ്റുക.';

  @override
  String get profSearchGuides => 'ഗൈഡുകൾ തിരയുക';

  @override
  String get profA11yTextSize => 'ടെക്സ്റ്റ് വലുപ്പം';

  @override
  String profPercent(int percent) {
    return '$percent%';
  }

  @override
  String profPercentSpoken(int percent) {
    return '$percent ശതമാനം';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent%. നിങ്ങളുടെ ഉപകരണത്തിലെ ടെക്സ്റ്റ് വലുപ്പം ഇതിനു മുകളിൽ ചേർക്കും.';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent% · ഡിഫോൾട്ട്. നിങ്ങളുടെ ഉപകരണത്തിലെ ടെക്സ്റ്റ് വലുപ്പം ഇതിനു മുകളിൽ ചേർക്കും.';
  }

  @override
  String get profA11yMotion => 'ചലനം';

  @override
  String get profA11yReduceMotion => 'ചലനം കുറയ്ക്കുക';

  @override
  String get profA11yReduceMotionSystem =>
      'നിങ്ങളുടെ ഉപകരണ ക്രമീകരണങ്ങളിൽ ഓണാണ്, അതിനാൽ Mettafy ഇതിനകം നിശ്ചലമായി നിൽക്കുന്നു.';

  @override
  String get profA11yReduceMotionBody =>
      'ആവർത്തിക്കുന്ന ആനിമേഷനുകൾ നിർത്തുകയും സ്ലൈഡുകൾക്ക് പകരം മൃദുവായ ഫേഡുകൾ ഉപയോഗിക്കുകയും ചെയ്യുന്നു.';

  @override
  String get profA11yBreathCount => 'ശ്വാസങ്ങൾ സ്ക്രീനിൽ എണ്ണുക';

  @override
  String get profA11yBreathCountBody =>
      'ശ്വസന വൃത്തത്തിനൊപ്പം ദൃശ്യമായ ഒരു എണ്ണം.';

  @override
  String get profA11yHearing => 'കേൾവി';

  @override
  String get profA11yCaptions => 'അടിക്കുറിപ്പുകൾ ഡിഫോൾട്ടായി ഓൺ';

  @override
  String get profA11yCaptionsBody =>
      'എല്ലാ വീഡിയോ സെഷനുകൾക്കും കൺസൾട്ടേഷൻ റെക്കോർഡിംഗുകൾക്കും.';

  @override
  String get profA11yTranscripts => 'ട്രാൻസ്ക്രിപ്റ്റുകൾ കാണിക്കുക';

  @override
  String get profA11yTranscriptsBody =>
      'എല്ലാ ഓഡിയോ സെഷനു താഴെയും വായിക്കാവുന്ന ട്രാൻസ്ക്രിപ്റ്റ്.';

  @override
  String get profA11ySeeing => 'കാഴ്ചയും സ്പർശവും';

  @override
  String get profA11yContrast => 'ഉയർന്ന കോൺട്രാസ്റ്റ്';

  @override
  String get profA11yContrastBody =>
      'കൂടുതൽ വ്യക്തമായ ബോർഡറുകളും ടെക്സ്റ്റും. നിറം മാത്രമായി ഒരിക്കലും അർത്ഥം നൽകുന്നില്ല.';

  @override
  String get profA11yHaptics => 'ഹാപ്റ്റിക്സ്';

  @override
  String get profA11yHapticsBody =>
      'ശ്വസന സൂചനകൾക്കും സ്ഥിരീകരണങ്ങൾക്കും മൃദുവായ വൈബ്രേഷൻ.';

  @override
  String get profA11yScreenReaders =>
      'Mettafy TalkBack, VoiceOver, കീബോർഡ് നാവിഗേഷൻ എന്നിവയുമായി പ്രവർത്തിക്കുന്നു. ഓരോ നിയന്ത്രണത്തിനും ഒരു ലേബലും ദൃശ്യമായ ഫോക്കസ് റിംഗും ഉണ്ട്.';

  @override
  String profA11yPreviewLabel(int percent) {
    return '$percent ശതമാനത്തിൽ പ്രിവ്യൂ';
  }

  @override
  String get profA11yPreview => 'പ്രിവ്യൂ';

  @override
  String get profA11yPreviewTitle => 'കൂടുതൽ ശാന്തമായ സന്ധ്യകൾ';

  @override
  String get profA11yPreviewBody =>
      'കഴിഞ്ഞ 7 ദിവസങ്ങളിൽ 5 ദിവസം നിങ്ങൾ ചെക്ക്-ഇൻ ചെയ്തു, വിശ്രമത്തിലേക്ക് എത്താൻ ഇപ്പോൾ കുറച്ച് സമയമേ എടുക്കുന്നുള്ളൂ.';

  @override
  String get profErrorGeneric => 'എന്തോ കുഴപ്പം സംഭവിച്ചു. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get profYourDetails => 'നിങ്ങളുടെ വിവരങ്ങൾ';

  @override
  String get profChangePassword => 'പാസ്‌വേഡ് മാറ്റുക';

  @override
  String get profTwoStepSetupTitle => 'ടൂ-സ്റ്റെപ്പ് വെരിഫിക്കേഷൻ സജ്ജമാക്കുക';

  @override
  String get profNameRequired => 'ഞങ്ങൾ നിങ്ങളെ എന്ത് വിളിക്കണമെന്ന് പറയൂ';

  @override
  String get profDetailsSaved => 'വിവരങ്ങൾ സേവ് ചെയ്തു';

  @override
  String get profCallYouLabel => 'ഞങ്ങൾ നിങ്ങളെ എന്ത് വിളിക്കണം?';

  @override
  String get profFullName => 'മുഴുവൻ പേര്';

  @override
  String get profFullNameHelper =>
      'നിങ്ങൾ ബുക്ക് ചെയ്യുന്ന പ്രൊഫഷണലിന് കാണിക്കും.';

  @override
  String get profChangeEmailNote =>
      'ഇമെയിൽ മാറ്റാൻ, സപ്പോർട്ടുമായി ബന്ധപ്പെടുക.';

  @override
  String get profSave => 'സേവ് ചെയ്യുക';

  @override
  String get profCurrentPasswordRequired => 'നിലവിലെ പാസ്‌വേഡ് നൽകുക';

  @override
  String get profPasswordRule =>
      'കുറഞ്ഞത് 12 അക്ഷരങ്ങൾ. ഒരു ചെറിയ വാചകം നന്നായി പ്രവർത്തിക്കും.';

  @override
  String get profPasswordsDiffer => 'രണ്ട് പുതിയ പാസ്‌വേഡുകളും വ്യത്യസ്തമാണ്';

  @override
  String get profPasswordChanged => 'പാസ്‌വേഡ് മാറ്റി';

  @override
  String get profCurrentPassword => 'നിലവിലെ പാസ്‌വേഡ്';

  @override
  String get profNewPassword => 'പുതിയ പാസ്‌വേഡ്';

  @override
  String get profNewPasswordAgain => 'പുതിയ പാസ്‌വേഡ് വീണ്ടും';

  @override
  String get profCodeRequired => '6 അക്ക കോഡ് നൽകുക';

  @override
  String get profTwoStepOn => 'ടൂ-സ്റ്റെപ്പ് വെരിഫിക്കേഷൻ ഓണാണ്';

  @override
  String get profTwoStepLoadError => 'സജ്ജീകരണം തുടങ്ങാനായില്ല';

  @override
  String get profTwoStepStep1 =>
      '1. ഒരു ഓതന്റിക്കേറ്റർ ആപ്പിൽ (Google Authenticator അല്ലെങ്കിൽ Microsoft Authenticator പോലുള്ളവ), ഒരു അക്കൗണ്ട് ചേർത്ത് സെറ്റപ്പ് കീ നൽകാനുള്ള ഓപ്ഷൻ തിരഞ്ഞെടുക്കുക.';

  @override
  String get profSetupKeyCaption => 'സെറ്റപ്പ് കീ · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return 'സെറ്റപ്പ് കീ $key';
  }

  @override
  String get profCopySetupKey => 'സെറ്റപ്പ് കീ പകർത്തുക';

  @override
  String get profKeyCopied => 'കീ പകർത്തി';

  @override
  String get profTwoStepTimeBased =>
      'ചോദിച്ചാൽ \"time based\" തിരഞ്ഞെടുക്കുക. ഈ കീ സ്വകാര്യമായി സൂക്ഷിക്കുക.';

  @override
  String get profTwoStepStep2 => '2. ആപ്പ് കാണിക്കുന്ന 6 അക്ക കോഡ് നൽകുക.';

  @override
  String get profCode => 'കോഡ്';

  @override
  String get profChecking => 'പരിശോധിക്കുന്നു…';

  @override
  String get profTurnOn => 'ഓൺ ചെയ്യുക';

  @override
  String get profConsentsLoadError => 'നിങ്ങളുടെ സമ്മതങ്ങൾ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get profCheckConnection => 'കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get profConsentsIntro =>
      'ഒരു സമ്മതം ഓഫ് ചെയ്യുന്നത് ഇനിമുതൽ ആ ഉപയോഗം നിർത്തും. ഇതിനകം സൂക്ഷിച്ചവ ഇല്ലാതാക്കില്ല; അത് സ്വകാര്യതയും ഡാറ്റയും എന്നതിൽ ചെയ്യാം.';

  @override
  String get profAuditTrail => 'ഓഡിറ്റ് ട്രെയിൽ';

  @override
  String get profAuditTrailBody =>
      'നിങ്ങൾ എടുത്ത എല്ലാ തീരുമാനങ്ങളും, പുതിയത് ആദ്യം.';

  @override
  String get profShowFewer => 'കുറച്ച് കാണിക്കുക';

  @override
  String profShowAllChanges(int count) {
    return 'എല്ലാ $count മാറ്റങ്ങളും കാണിക്കുക';
  }

  @override
  String get profConsentOffPersonalisation =>
      'നിർദ്ദേശങ്ങളും ദിനചര്യകളും നിങ്ങൾക്കനുസരിച്ച് മാറുന്നത് നിൽക്കും, ട്രെൻഡുകൾ അപ്ഡേറ്റ് ആകില്ല. നിങ്ങളുടെ ദിനചര്യ അതുപോലെ തുടരും.';

  @override
  String profConsentOffClinical(String pro) {
    return 'നിങ്ങൾ പങ്കിട്ടതൊന്നും $pro ഇനി കാണില്ല. നിങ്ങളുടെ അപ്പോയിന്റ്മെന്റ് ബുക്ക് ചെയ്തതായി തുടരും.';
  }

  @override
  String get profConsentOffAi =>
      'കമ്പാനിയൻ നിങ്ങളുടെ ഫലങ്ങളും ചെക്ക്-ഇന്നുകളും വായിക്കുന്നത് നിർത്തും. പൊതുവായ കാര്യങ്ങൾ അപ്പോഴും നിങ്ങളോട് സംസാരിക്കാം.';

  @override
  String get profConsentOffAudio =>
      'വോയ്സ് ചെക്ക്-ഇന്നുകൾ ലഭ്യമാകില്ല. എപ്പോഴും ടൈപ്പ് ചെയ്യാം.';

  @override
  String get profConsentOffVideo =>
      'വീഡിയോ ചെക്ക്-ഇന്നുകൾ ലഭ്യമാകില്ല. മറ്റൊന്നും മാറില്ല.';

  @override
  String get profConsentOffReminders =>
      'Mettafy ഓർമ്മപ്പെടുത്തലുകൾ അയയ്ക്കുന്നത് നിർത്തും. ബുക്കിംഗ് സ്ഥിരീകരണങ്ങൾ അപ്പോഴും ഇമെയിലിൽ വരും.';

  @override
  String get profConsentOffImprovement =>
      'തിരിച്ചറിയാനാകാത്ത നിങ്ങളുടെ ഡാറ്റ ഇനി ഗവേഷണത്തിനോ Mettafy മെച്ചപ്പെടുത്താനോ ഉപയോഗിക്കില്ല.';

  @override
  String profConsentTurnOffTitle(String consent) {
    return '$consent ഓഫ് ചെയ്യണോ?';
  }

  @override
  String get profTurnOff => 'ഓഫ് ചെയ്യുക';

  @override
  String get profKeepOn => 'ഓണായി വയ്ക്കുക';

  @override
  String profConsentTurnedOnToast(String consent) {
    return '$consent ഓൺ ചെയ്തു. നിങ്ങളുടെ ഓഡിറ്റ് ട്രെയിലിൽ രേഖപ്പെടുത്തി.';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return '$consent ഓഫ് ചെയ്തു. നിങ്ങളുടെ ഓഡിറ്റ് ട്രെയിലിൽ രേഖപ്പെടുത്തി.';
  }

  @override
  String get profRequired => 'ആവശ്യമാണ്';

  @override
  String get profStatusOn => 'ഓൺ';

  @override
  String get profStatusOff => 'ഓഫ്';

  @override
  String profStatusOnSince(String stamp, String via) {
    return '$stamp മുതൽ ഓൺ · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return '$stamp മുതൽ ഓഫ് · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return '$consent ന്റെ ചരിത്രം മറയ്ക്കുക';
  }

  @override
  String profShowHistoryOf(String consent) {
    return '$consent ന്റെ ചരിത്രം കാണിക്കുക';
  }

  @override
  String get profHistory => 'ചരിത്രം';

  @override
  String get profConsentRequiredNote =>
      'അക്കൗണ്ട് ഉള്ളിടത്തോളം ആവശ്യമാണ്. ഇത് പിൻവലിക്കാൻ, സ്വകാര്യതയും ഡാറ്റയും എന്നതിൽ അക്കൗണ്ട് ഇല്ലാതാക്കുക.';

  @override
  String get profTurnedOn => 'ഓൺ ചെയ്തു';

  @override
  String get profTurnedOff => 'ഓഫ് ചെയ്തു';

  @override
  String profConsentTurnedOn(String consent) {
    return '$consent ഓൺ ചെയ്തു';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return '$consent ഓഫ് ചെയ്തു';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => 'എല്ലാ ഓർമ്മപ്പെടുത്തലുകളും നിർത്തുക';

  @override
  String get profPauseAllOn =>
      'നിങ്ങൾ വീണ്ടും ഓൺ ചെയ്യുന്നതുവരെ നിർത്തിവച്ചിരിക്കുന്നു. ബുക്കിംഗ് സ്ഥിരീകരണങ്ങൾ അപ്പോഴും ഇമെയിലിൽ വരും.';

  @override
  String get profPauseAllOff =>
      'എല്ലാ ഓർമ്മപ്പെടുത്തലുകളിൽ നിന്നും ഒരു ഇടവേള എടുക്കുക. ഒന്നും നഷ്ടപ്പെടില്ല.';

  @override
  String get profRoutineReminders => 'ദിനചര്യ ഓർമ്മപ്പെടുത്തലുകൾ';

  @override
  String get profRoutineRemindersBody =>
      'ദിവസത്തിന്റെ ഓരോ ഭാഗത്തിനും ഒരു മൃദുവായ ഓർമ്മപ്പെടുത്തൽ.';

  @override
  String profSlotReminder(String slot) {
    return '$slot ഓർമ്മപ്പെടുത്തൽ';
  }

  @override
  String get profOtherNotifications => 'മറ്റ് അറിയിപ്പുകൾ';

  @override
  String get profQuietHours => 'നിശ്ശബ്ദ സമയം';

  @override
  String get profQuietHoursBody => 'ഈ സമയങ്ങൾക്കിടയിൽ ഓർമ്മപ്പെടുത്തലുകളില്ല.';

  @override
  String get profQuietFrom => 'മുതൽ';

  @override
  String get profQuietStart => 'നിശ്ശബ്ദ സമയം തുടങ്ങുന്നത്';

  @override
  String get profQuietUntil => 'വരെ';

  @override
  String get profQuietEnd => 'നിശ്ശബ്ദ സമയം അവസാനിക്കുന്നത്';

  @override
  String get profLockScreenNote =>
      'ലോക്ക് സ്ക്രീനിൽ അറിയിപ്പുകൾ ഒരിക്കലും ഫലങ്ങളോ പ്രൊഫഷണലുകളുടെ പേരുകളോ സംഭാഷണ വാചകമോ കാണിക്കില്ല.';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return '$slot ഓർമ്മപ്പെടുത്തൽ സമയം, $time. മാറ്റുക';
  }

  @override
  String get profOwnDataTitle => 'നിങ്ങളുടെ ഡാറ്റ നിങ്ങളുടേതാണ്';

  @override
  String get profOwnDataBody =>
      'ബുക്ക് ചെയ്ത കൺസൾട്ടേഷനായി നിങ്ങൾ പങ്കിട്ടതിനു ശേഷം മാത്രമേ ഒരു പ്രൊഫഷണൽ നിങ്ങളുടെ ഫലങ്ങൾ കാണൂ, പങ്കിടൽ നിർത്തുമ്പോൾ ആക്സസ് നഷ്ടമാകും.';

  @override
  String get profRequestsLoadError =>
      'നിങ്ങളുടെ ഡാറ്റ അഭ്യർത്ഥനകൾ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get profYourData => 'നിങ്ങളുടെ ഡാറ്റ';

  @override
  String get profSeeWhatWeHold => 'ഞങ്ങൾ സൂക്ഷിക്കുന്നത് കാണുക';

  @override
  String get profSeeWhatWeHoldSub =>
      'നിങ്ങളുടെ അക്കൗണ്ടിലെ എല്ലാത്തരം ഡാറ്റയും';

  @override
  String get profManageConsents => 'സമ്മതങ്ങൾ നിയന്ത്രിക്കുക';

  @override
  String get profManageConsentsSub =>
      'നിങ്ങളുടെ ഡാറ്റയുടെ ഓരോ ഉപയോഗവും ഓൺ അല്ലെങ്കിൽ ഓഫ് ചെയ്യുക';

  @override
  String get profDeleteOneStep => 'ഒറ്റ ഘട്ടത്തിൽ ഇല്ലാതാക്കുക';

  @override
  String get profDeleteOneStepBody =>
      'ഇവ ഓരോന്നും ഈ ഉപകരണത്തിൽ നിന്നും ഞങ്ങളുടെ സെർവറുകളിൽ നിന്നും ഉടൻ ഇല്ലാതാക്കും.';

  @override
  String get profKeptRecordings => 'സൂക്ഷിച്ച റെക്കോർഡിംഗുകൾ';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary. ചെക്ക്-ഇൻ സംഗ്രഹങ്ങൾ നിലനിൽക്കും';
  }

  @override
  String get profEverySavedConversation => 'സേവ് ചെയ്ത എല്ലാ സംഭാഷണങ്ങളും';

  @override
  String get profEveryResult => 'എല്ലാ ഫലങ്ങളും';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary. പങ്കിട്ട പകർപ്പുകളും പിൻവലിക്കും';
  }

  @override
  String get profDeletionRequested => 'ഇല്ലാതാക്കാൻ അഭ്യർത്ഥിച്ചു';

  @override
  String get profDeleteAccountData => 'എന്റെ അക്കൗണ്ടും ഡാറ്റയും ഇല്ലാതാക്കുക';

  @override
  String profCancelBefore(String date) {
    return '$date ന് മുമ്പ് എപ്പോൾ വേണമെങ്കിലും റദ്ദാക്കാം';
  }

  @override
  String get profDeleteAccountDataSub =>
      'നിങ്ങൾ റദ്ദാക്കിയില്ലെങ്കിൽ, ആവശ്യപ്പെട്ട് 30 ദിവസത്തിനു ശേഷം പൂർത്തിയാകും';

  @override
  String get profDeleteConfirmTitle =>
      'നിങ്ങളുടെ അക്കൗണ്ടും ഡാറ്റയും ഇല്ലാതാക്കണോ?';

  @override
  String get profDeleteConfirmBody =>
      'ഇന്നുമുതൽ 30 ദിവസത്തിനുശേഷം ഞങ്ങൾ നിങ്ങളുടെ അക്കൗണ്ട് ഇല്ലാതാക്കും. അതുവരെ സൈൻ ഇൻ ചെയ്ത് അത് റദ്ദാക്കാം. അതിനുശേഷം നിങ്ങളുടെ ഡാറ്റ Mettafy-യിൽ നിന്ന് സുരക്ഷിത സംഭരണത്തിലേക്ക് മാറും: അതേ ഇമെയിലും പാസ്‌വേഡും ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്ത് അത് വീണ്ടെടുക്കാം, അല്ലെങ്കിൽ എന്നേക്കുമായി മായ്ക്കാൻ ഞങ്ങളോട് ആവശ്യപ്പെടാം.';

  @override
  String get profRequestDeletion => 'ഇല്ലാതാക്കാൻ അഭ്യർത്ഥിക്കുക';

  @override
  String get profKeepMyAccount => 'എന്റെ അക്കൗണ്ട് നിലനിർത്തുക';

  @override
  String get profDeletionRequestedToast =>
      'ഇല്ലാതാക്കാൻ അഭ്യർത്ഥിച്ചു. റദ്ദാക്കാൻ 30 ദിവസത്തിനുള്ളിൽ സൈൻ ഇൻ ചെയ്യുക.';

  @override
  String get profWhatWeHold => 'ഞങ്ങൾ സൂക്ഷിക്കുന്നത്';

  @override
  String get profLoadErrorThis => 'ഇത് ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get profWhatWeHoldNote =>
      'ഉള്ളടക്കം കാണാൻ ഒരു പകർപ്പ് എക്സ്പോർട്ട് ചെയ്യുക. ഇവിടെയുള്ള ഒന്നും AI മോഡലുകളെ പരിശീലിപ്പിക്കാൻ ഉപയോഗിക്കുന്നില്ല.';

  @override
  String get profYourExport => 'നിങ്ങളുടെ എക്സ്പോർട്ട്';

  @override
  String profExportCopied(int kb) {
    return 'നിങ്ങളുടെ ഡാറ്റയുടെ ഒരു പകർപ്പ് (JSON, $kb KB) ക്ലിപ്പ്ബോർഡിലുണ്ട്. സൂക്ഷിക്കാൻ അത് ഒരു ഫയലിൽ പേസ്റ്റ് ചെയ്യുക.';
  }

  @override
  String get profNotIncludedYet => 'ഇതുവരെ ഉൾപ്പെടുത്തിയിട്ടില്ല';

  @override
  String get profDone => 'പൂർത്തിയായി';

  @override
  String get profExportCopy => 'ഒരു പകർപ്പ് എക്സ്പോർട്ട് ചെയ്യുക';

  @override
  String get profExportCopySub =>
      'നിങ്ങളുടെ അക്കൗണ്ടിലെ എല്ലാം അടങ്ങിയ ഒരു ഫയൽ';

  @override
  String get profExportRequested => 'എക്സ്പോർട്ട് അഭ്യർത്ഥിച്ചു';

  @override
  String get profExportPreparing => 'നിങ്ങളുടെ എക്സ്പോർട്ട് തയ്യാറാക്കുന്നു';

  @override
  String profExportPreparingSub(String date) {
    return '$date ന് അഭ്യർത്ഥിച്ചു. തയ്യാറായോ എന്നറിയാൻ ടാപ്പ് ചെയ്യുക.';
  }

  @override
  String get profCancel => 'റദ്ദാക്കുക';

  @override
  String get profCancelExport => 'എക്സ്പോർട്ട് റദ്ദാക്കുക';

  @override
  String get profExportCancelled => 'എക്സ്പോർട്ട് റദ്ദാക്കി';

  @override
  String get profExportReady => 'നിങ്ങളുടെ എക്സ്പോർട്ട് തയ്യാറാണ്';

  @override
  String get profExportAvailable7 => '7 ദിവസത്തേക്ക് ലഭ്യമാണ്';

  @override
  String profExportAvailableUntil(String date) {
    return '$date വരെ ലഭ്യമാണ്';
  }

  @override
  String get profRemove => 'നീക്കം ചെയ്യുക';

  @override
  String get profRemoveExport => 'ഈ എക്സ്പോർട്ട് നീക്കം ചെയ്യുക';

  @override
  String get profExportRemoved => 'എക്സ്പോർട്ട് നീക്കം ചെയ്തു';

  @override
  String get profDownload => 'ഡൗൺലോഡ് ചെയ്യുക';

  @override
  String profDeleteWhatTitle(String what) {
    return '$what ഇല്ലാതാക്കണോ?';
  }

  @override
  String get profDeleteWhatBody =>
      'ഇത് പഴയപടിയാക്കാനാവില്ല. മറ്റെല്ലാം അതുപോലെ തുടരും.';

  @override
  String get profDelete => 'ഇല്ലാതാക്കുക';

  @override
  String profDeletedToast(String what) {
    return '$what ഇല്ലാതാക്കി';
  }

  @override
  String get profDeleting => 'ഇല്ലാതാക്കുന്നു…';

  @override
  String profDeleteWhatLabel(String what) {
    return '$what ഇല്ലാതാക്കുക';
  }

  @override
  String get profDeletionCancelled =>
      'ഇല്ലാതാക്കൽ റദ്ദാക്കി. ഒന്നും നീക്കം ചെയ്തിട്ടില്ല.';

  @override
  String profDeletionPendingTitle(String date) {
    return 'നിങ്ങളുടെ അക്കൗണ്ട് $date ന് ഇല്ലാതാക്കും';
  }

  @override
  String get profDeletionPendingBody =>
      'അതുവരെ എല്ലാം പതിവുപോലെ പ്രവർത്തിക്കും. മനസ്സ് മാറിയാൽ റദ്ദാക്കുക.';

  @override
  String get profCancelDeletion => 'ഇല്ലാതാക്കൽ അഭ്യർത്ഥന റദ്ദാക്കുക';

  @override
  String get profRetentionTitle => 'ഞങ്ങൾ എത്ര കാലം സൂക്ഷിക്കുന്നു';

  @override
  String get profWhoSeesTitle => 'ആർക്ക് എന്ത് കാണാം';

  @override
  String profSees(String what) {
    return 'കാണുന്നത്: $what';
  }

  @override
  String profNever(String what) {
    return 'ഒരിക്കലും ഇല്ല: $what';
  }

  @override
  String get profNoGrants =>
      'ഇപ്പോൾ ഒരു പ്രൊഫഷണലിനും നിങ്ങളുടെ ഒന്നും കാണാനാകില്ല.';

  @override
  String get profGrantPaused =>
      'നിർത്തിവച്ചു. സമ്മതങ്ങളിൽ പ്രൊഫഷണലുകളുമായുള്ള പങ്കിടൽ ഓഫാണ്';

  @override
  String profGrantSees(String categories) {
    return '$categories കാണുന്നു';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return '$categories കാണുന്നു · $date വരെ';
  }

  @override
  String get profGrantsError =>
      'ആർക്ക് ആക്സസ് ഉണ്ടെന്ന് പരിശോധിക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക';

  @override
  String get profFreePlan => 'സൗജന്യ പ്ലാൻ';

  @override
  String profSince(String date) {
    return '$date മുതൽ';
  }

  @override
  String get profEditProfile => 'പ്രൊഫൈൽ എഡിറ്റ് ചെയ്യുക';

  @override
  String get profPrivacyButton => 'സ്വകാര്യത';

  @override
  String get profYourGoals => 'നിങ്ങളുടെ ലക്ഷ്യങ്ങൾ';

  @override
  String get profEdit => 'എഡിറ്റ്';

  @override
  String get profGoalsBody =>
      'ഇവ നിങ്ങളുടെ ദിനചര്യയും നിർദ്ദേശങ്ങളും രൂപപ്പെടുത്തുന്നു.';

  @override
  String get profGoalsEmpty =>
      'ലക്ഷ്യങ്ങളൊന്നും തിരഞ്ഞെടുത്തിട്ടില്ല. ഒന്ന് തിരഞ്ഞെടുക്കുന്നതുവരെ നിർദ്ദേശങ്ങൾ പൊതുവായിരിക്കും.';

  @override
  String get profGoalsSheetTitle => 'നിങ്ങൾക്ക് എന്താണ് കൂടുതൽ വേണ്ടത്?';

  @override
  String get profGoalsSheetBody =>
      'യോജിക്കുന്നത്ര തിരഞ്ഞെടുക്കുക. ഇത് നിങ്ങളുടെ ദിനചര്യ രൂപപ്പെടുത്തും.';

  @override
  String get profYourCare => 'നിങ്ങളുടെ പരിചരണം';

  @override
  String get profAppointments => 'അപ്പോയിന്റ്മെന്റുകൾ';

  @override
  String get profNothingBooked => 'ഒന്നും ബുക്ക് ചെയ്തിട്ടില്ല';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day, $time, $name യുമായി';
  }

  @override
  String get profCarePlan => 'കെയർ പ്ലാൻ';

  @override
  String get profCarePlanNone =>
      'ഒരു കൺസൾട്ടേഷനു ശേഷം നിങ്ങളുടെ പ്രൊഫഷണലിന് ഒന്ന് പങ്കിടാം';

  @override
  String profSharedBy(String name) {
    return '$name പങ്കിട്ടത്';
  }

  @override
  String get profFindProfessional => 'ഒരു പ്രൊഫഷണലിനെ കണ്ടെത്തുക';

  @override
  String get profFindProfessionalSub =>
      'സൈക്യാട്രിസ്റ്റുകൾ, സൈക്കോളജിസ്റ്റുകൾ, കൗൺസലർമാർ';

  @override
  String get profMore => 'കൂടുതൽ';

  @override
  String get profResourcesLinkSub => 'ഗൈഡുകൾ, ചോദ്യങ്ങൾ, ക്രൈസിസ് ലൈനുകൾ';

  @override
  String get profSettingsLinkSub =>
      'അക്കൗണ്ട്, സ്വകാര്യത, അറിയിപ്പുകൾ, പ്രവേശനക്ഷമത';

  @override
  String get profSignOut => 'സൈൻ ഔട്ട്';

  @override
  String get profSignOutTitle => 'Mettafy-യിൽ നിന്ന് സൈൻ ഔട്ട് ചെയ്യണോ?';

  @override
  String get profSignOutBody =>
      'എല്ലാം നിങ്ങളുടെ അക്കൗണ്ടിൽ സേവ് ചെയ്തിരിക്കും. സൈൻ ഇൻ ചെയ്യാതെയും ഇപ്പോൾ സഹായം പ്രവർത്തിക്കും.';

  @override
  String get profNeedHelpNow => 'ഇപ്പോൾത്തന്നെ സഹായം വേണോ?';

  @override
  String get profFreeOnEveryPlan => 'എല്ലാ പ്ലാനിലും, എപ്പോഴും സൗജന്യം.';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return '$name നെ വിളിക്കുക, $number';
  }

  @override
  String get profOpenHelpNow => 'ഇപ്പോൾ സഹായം തുറക്കുക';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title. $minutes മിനിറ്റ് വായന.';
  }

  @override
  String profMinRead(int minutes) {
    return '$minutes മിനിറ്റ് വായന';
  }

  @override
  String get profNotMedicalAdvice => 'പൊതുവായ വിവരങ്ങൾ, വൈദ്യോപദേശമല്ല.';

  @override
  String get profClose => 'അടയ്ക്കുക';

  @override
  String get profNoGuidesTitle => 'അതിനു യോജിക്കുന്ന ഗൈഡുകളില്ല';

  @override
  String get profNoGuidesBody =>
      'മറ്റൊരു വാക്കോ വിഷയമോ ശ്രമിക്കുക. ഇപ്പോൾ സഹായം എപ്പോഴും ഒരു ടാപ്പ് അകലെയുണ്ട്.';

  @override
  String get profClearSearch => 'തിരയൽ മായ്ക്കുക';

  @override
  String get profCancelProTitle => 'Mettafy Pro റദ്ദാക്കണോ?';

  @override
  String get profCancelProNoRenew => 'നിങ്ങളുടെ പ്ലാൻ പുതുക്കില്ല.';

  @override
  String profCancelProBody(String date) {
    return '$date വരെ Pro ഓണായിരിക്കും, തുടർന്ന് നിങ്ങളുടെ അക്കൗണ്ട് സൗജന്യ പ്ലാനിലേക്ക് മാറും. ഒന്നും ഇല്ലാതാക്കില്ല, പ്രതിസന്ധി സഹായം സൗജന്യമായി തുടരും.';
  }

  @override
  String get profKeepPro => 'Pro നിലനിർത്തുക';

  @override
  String get profCancelPro => 'Pro റദ്ദാക്കുക';

  @override
  String get profProCancelled => 'Pro റദ്ദാക്കി';

  @override
  String profProCancelledUntil(String date) {
    return 'Pro റദ്ദാക്കി. $date വരെ അത് ഓണായിരിക്കും.';
  }

  @override
  String get profCrisisFreeTitle => 'പ്രതിസന്ധി സഹായം എപ്പോഴും സൗജന്യമാണ്';

  @override
  String get profCrisisFreeBody =>
      'ഇപ്പോൾ സഹായം, ക്രൈസിസ് ലൈനുകൾ, ഗ്രൗണ്ടിംഗ് വ്യായാമങ്ങൾ എന്നിവയ്ക്ക് ഏത് പ്ലാനിലും, സൈൻ ഇൻ ചെയ്താലും ഇല്ലെങ്കിലും, ഒരിക്കലും സബ്സ്ക്രിപ്ഷൻ ആവശ്യമില്ല. ചെക്ക്-ഇന്നുകൾ, നിങ്ങളുടെ അപ്പോയിന്റ്മെന്റുകൾ, ഡാറ്റ എക്സ്പോർട്ട് ചെയ്യലും ഇല്ലാതാക്കലും എന്നിവയും ഒരിക്കലും Pro-യ്ക്ക് പിന്നിലല്ല.';

  @override
  String profYearlySave(int percent) {
    return 'വാർഷികം · $percent% ലാഭിക്കൂ';
  }

  @override
  String get profYearly => 'വാർഷികം';

  @override
  String get profMonthly => 'പ്രതിമാസം';

  @override
  String get profPlanFree => 'സൗജന്യം';

  @override
  String get profPerAlways => 'എപ്പോഴും';

  @override
  String get profPerYear => 'ഒരു വർഷത്തേക്ക്';

  @override
  String get profPerMonth => 'ഒരു മാസത്തേക്ക്';

  @override
  String profAboutPerMonth(String amount) {
    return 'മാസം ഏകദേശം $amount';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return 'പ്രതിമാസ പ്ലാനിനെ അപേക്ഷിച്ച് നിങ്ങൾ $amount ലാഭിക്കുന്നു';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return '12 × $monthly നെ അപേക്ഷിച്ച് നിങ്ങൾ $amount ലാഭിക്കുന്നു';
  }

  @override
  String get profPrepaidNote => 'പ്രീപെയ്ഡ്: ഇത് സ്വയം പുതുക്കില്ല.';

  @override
  String get profPaymentsUnavailable => 'പേയ്മെന്റുകൾ ഇപ്പോൾ ലഭ്യമല്ല.';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months മാസം ചേർക്കുക',
      one: '1 മാസം ചേർക്കുക',
    );
    return '$_temp0';
  }

  @override
  String get profGetProYearly => 'Pro വാർഷികം നേടുക';

  @override
  String get profGetProMonthly => 'Pro പ്രതിമാസം നേടുക';

  @override
  String get profConsultSeparate => 'കൺസൾട്ടേഷനുകൾ പ്രത്യേകമാണ്';

  @override
  String profConsultSubPro(String percent) {
    return 'ഓരോ ബുക്കിംഗിനും പണമടയ്ക്കുക. Pro $percent% കിഴിവ് നൽകുന്നു; പ്രൊഫഷണലിന് മുഴുവൻ ഫീസും ലഭിക്കും.';
  }

  @override
  String profConsultSubFree(String percent) {
    return 'ഏത് പ്ലാനിലും, ഓരോ ബുക്കിംഗിനും പണമടയ്ക്കുക. Pro $percent% കിഴിവ് നൽകുന്നു.';
  }

  @override
  String profEndsRenewYearly(String date) {
    return '$date ന് അവസാനിക്കും · വാർഷികമായി പുതുക്കുക';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return '$date ന് അവസാനിക്കും · പ്രതിമാസമായി പുതുക്കുക';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return 'നിങ്ങൾ തിരഞ്ഞെടുത്തതുപോലെ, നിങ്ങളുടെ പ്ലാൻ $date ന് അവസാനിക്കും.';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months മാസം',
      one: '1 മാസം',
    );
    return 'പുതുക്കുമ്പോൾ $date മുതൽ $_temp0 ചേർക്കുകയും കൺസൾട്ടേഷനുകൾക്ക് $percent% കിഴിവ് തുടരുകയും ചെയ്യും. ഏത് സാഹചര്യത്തിലും നിങ്ങൾ സേവ് ചെയ്തതൊന്നും നഷ്ടപ്പെടില്ല.';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return 'വാർഷികമായി പുതുക്കുക · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return 'പ്രതിമാസമായി പുതുക്കുക · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return 'റദ്ദാക്കി. $date വരെ Pro ഓണായിരിക്കും, തുടർന്ന് നിങ്ങളുടെ അക്കൗണ്ട് സൗജന്യ പ്ലാനിലേക്ക് മാറും.';
  }

  @override
  String profPaidUntilYearly(String date) {
    return '$date വരെ പണമടച്ചു (വാർഷിക പ്ലാൻ). ഇത് സ്വയം പുതുക്കില്ല; എപ്പോൾ വേണമെങ്കിലും സമയം ചേർക്കാം.';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return '$date വരെ പണമടച്ചു (പ്രതിമാസ പ്ലാൻ). ഇത് സ്വയം പുതുക്കില്ല; എപ്പോൾ വേണമെങ്കിലും സമയം ചേർക്കാം.';
  }

  @override
  String get profBillingHistory => 'ബില്ലിംഗ് ചരിത്രം';

  @override
  String get profNoPayments =>
      'ഇതുവരെ പേയ്മെന്റുകളില്ല. Pro-യുടെയും കൺസൾട്ടേഷനുകളുടെയും രസീതുകൾ ഇവിടെ കാണാം.';

  @override
  String profReceipt(String id) {
    return 'രസീത് $id';
  }

  @override
  String get profDemoNoMoney => 'ഡെമോ, പണം നീങ്ങിയിട്ടില്ല';

  @override
  String get profStatusPaid => 'പണമടച്ചു';

  @override
  String get profStatusRefunded => 'റീഫണ്ട് ചെയ്തു';

  @override
  String get profStatusFailed => 'പരാജയപ്പെട്ടു';

  @override
  String get profStatusPending => 'സ്ഥിരീകരിക്കുന്നു';

  @override
  String get profYourPlan => 'നിങ്ങളുടെ പ്ലാൻ';

  @override
  String get profMoreSupport => 'കൂടുതൽ പിന്തുണ';

  @override
  String get profProfileWebSubtitle =>
      'നിങ്ങളുടെ വിവരങ്ങൾ, ലക്ഷ്യങ്ങൾ, പരിചരണവുമായി ബന്ധപ്പെട്ട എല്ലാം.';

  @override
  String get profResourcesWebSubtitle =>
      'ക്ലിനീഷ്യന്മാർ അവലോകനം ചെയ്ത ഗൈഡുകൾ, പതിവ് ചോദ്യങ്ങൾക്കുള്ള ഉത്തരങ്ങൾ, വിളിക്കാവുന്ന ആളുകൾ.';

  @override
  String get profHelpNowAlwaysFree => 'ഇപ്പോൾ സഹായം, എപ്പോഴും സൗജന്യം';

  @override
  String get profSettingsWebSubtitle =>
      'നിങ്ങളുടെ അക്കൗണ്ട്, സ്വകാര്യത, Mettafy നിങ്ങൾക്കായി എങ്ങനെ പ്രവർത്തിക്കുന്നു എന്നിവ.';

  @override
  String get profDetailName => 'പേര്';

  @override
  String get profDetailEmail => 'ഇമെയിൽ';

  @override
  String get profDetailPhone => 'ഫോൺ';

  @override
  String get profDetailAge => 'പ്രായം';

  @override
  String get profNotAdded => 'ചേർത്തിട്ടില്ല';

  @override
  String get profAgeConfirmed =>
      'പ്രായപൂർത്തിയായ വ്യക്തി, 18 അല്ലെങ്കിൽ അതിൽ കൂടുതൽ (സ്ഥിരീകരിച്ചു)';

  @override
  String get profAgeNotConfirmed => 'സ്ഥിരീകരിച്ചിട്ടില്ല';

  @override
  String get profMemberSince => 'അംഗമായത്';

  @override
  String get profSignInSecurity => 'സൈൻ-ഇന്നും സുരക്ഷയും';

  @override
  String get profTwoStep => 'ടൂ-സ്റ്റെപ്പ് വെരിഫിക്കേഷൻ';

  @override
  String get profTwoStepOnBody =>
      'ഓൺ. സൈൻ ഇൻ ചെയ്യുമ്പോൾ നിങ്ങളുടെ ഓതന്റിക്കേറ്റർ ആപ്പിൽ നിന്നുള്ള കോഡ് ഞങ്ങൾ ചോദിക്കും.';

  @override
  String get profTwoStepOffBody =>
      'സൈൻ ഇൻ ചെയ്യുമ്പോൾ ഒരു ഓതന്റിക്കേറ്റർ ആപ്പിൽ നിന്നുള്ള കോഡ് ചോദിക്കുക.';

  @override
  String get profTwoStepOffToast =>
      'ടൂ-സ്റ്റെപ്പ് ഓഫ് ചെയ്യാൻ, സപ്പോർട്ടുമായി ബന്ധപ്പെടുക. ഇത് നിങ്ങളുടെ അക്കൗണ്ട് കൂടുതൽ സുരക്ഷിതമാക്കുന്നു.';

  @override
  String get profAppLock => 'ഉപയോഗിക്കാതിരുന്നാൽ ലോക്ക് ചെയ്യുക';

  @override
  String get profAppLockBody =>
      '5 മിനിറ്റ് മാറിനിന്നാൽ വിരലടയാളമോ PIN-ഓ ചോദിക്കുക.';

  @override
  String get profBlurPreview => 'ആപ്പ് സ്വിച്ചറിൽ മറയ്ക്കുക';

  @override
  String get profBlurPreviewBody =>
      'ആപ്പുകൾക്കിടയിൽ മാറുമ്പോൾ Mettafy മങ്ങിക്കുക.';

  @override
  String get profSignedInDevices => 'സൈൻ ഇൻ ചെയ്ത ഉപകരണങ്ങൾ';

  @override
  String get profThisDevice => 'ഈ ഉപകരണം';

  @override
  String get profDeleteAccount => 'അക്കൗണ്ട് ഇല്ലാതാക്കുക';

  @override
  String get profDeleteAccountSub =>
      'നിങ്ങളുടെ അക്കൗണ്ടും ഡാറ്റയും ഇല്ലാതാക്കാൻ അഭ്യർത്ഥിക്കുക';

  @override
  String get profThemeLight => 'ലൈറ്റ്';

  @override
  String get profThemeLightBody => 'പകൽ സമയത്തിന്, തെളിച്ചമുള്ള പ്രതലങ്ങൾ';

  @override
  String get profThemeDark => 'ഡാർക്ക്';

  @override
  String get profThemeDarkBody =>
      'പടിപടിയായ ഇരുണ്ട പ്രതലങ്ങൾ, രാത്രിയിൽ കണ്ണിന് എളുപ്പം';

  @override
  String get profThemeMatchDevice => 'എന്റെ ഉപകരണം പോലെ';

  @override
  String get profThemeMatchDeviceBody =>
      'നിങ്ങളുടെ ഫോണിന്റെയോ കമ്പ്യൂട്ടറിന്റെയോ ക്രമീകരണം പിന്തുടരുന്നു';

  @override
  String get profThemeSystem => 'സിസ്റ്റം';

  @override
  String profOpensHere(String what) {
    return '$what ഇവിടെ തുറക്കും';
  }

  @override
  String get profGuidesAndQuestions => 'ഗൈഡുകളും ചോദ്യങ്ങളും';

  @override
  String get profGuidesAndQuestionsSub =>
      'ലേഖനങ്ങൾ, ഉത്തരങ്ങൾ, ക്രൈസിസ് വിഭവങ്ങൾ';

  @override
  String get profContactSupport => 'സപ്പോർട്ടുമായി ബന്ധപ്പെടുക';

  @override
  String get profContactSupportSub =>
      'സാധാരണയായി ഒരു പ്രവൃത്തി ദിവസത്തിനുള്ളിൽ മറുപടി നൽകും';

  @override
  String get profReportProblem => 'ഒരു പ്രശ്നം റിപ്പോർട്ട് ചെയ്യുക';

  @override
  String get profLegal => 'നിയമപരം';

  @override
  String get profTerms => 'ഉപയോഗ നിബന്ധനകൾ';

  @override
  String get profPrivacyNotice => 'സ്വകാര്യതാ അറിയിപ്പ്';

  @override
  String get profClinicalSafety => 'ക്ലിനിക്കൽ സുരക്ഷാ പ്രസ്താവന';

  @override
  String get profLicences => 'ഓപ്പൺ സോഴ്സ് ലൈസൻസുകൾ';

  @override
  String profVersion(String version) {
    return 'പതിപ്പ് $version';
  }

  @override
  String get safetyEmergencyServicesName => 'അടിയന്തര സേവനങ്ങൾ';

  @override
  String get safetyEmergencyServicesDetail =>
      'നിങ്ങൾ ഇപ്പോൾ അപകടത്തിലാണെങ്കിൽ, അല്ലെങ്കിൽ സ്വയം ഉപദ്രവിക്കാനുള്ള ചിന്തകൾ പ്രവൃത്തിയിലാക്കിയേക്കുമെന്ന് തോന്നുന്നുവെങ്കിൽ.';

  @override
  String get safetyCrisisLineDetail =>
      'പരിശീലനം ലഭിച്ച കൗൺസലർമാരിൽ നിന്നുള്ള സൗജന്യവും രഹസ്യാത്മകവുമായ പിന്തുണ, ഇന്ത്യാ ഗവൺമെന്റ് നടത്തുന്നത്. നിങ്ങളുടെ സ്വന്തം ഭാഷയിൽ സംസാരിക്കാം.';

  @override
  String safetyCallNumber(String number) {
    return '$number വിളിക്കുക';
  }

  @override
  String get safetyTrustedMessage =>
      'എനിക്ക് ഇപ്പോൾ ഒട്ടും സുഖമില്ല, ആരെങ്കിലും കൂടെയുണ്ടായിരുന്നെങ്കിൽ എന്ന് തോന്നുന്നു. എന്നെ ഒന്ന് വിളിക്കാമോ, അല്ലെങ്കിൽ ഇങ്ങോട്ട് വരാമോ?';

  @override
  String get safetyCrisisTitle => 'നിങ്ങൾ ഒറ്റയ്ക്കല്ല';

  @override
  String get safetyCrisisIntro =>
      'ഇപ്പോൾ കാര്യങ്ങൾ താങ്ങാവുന്നതിലും അധികമായി തോന്നുന്നുവെങ്കിൽ, ഒരാളെ ബന്ധപ്പെടുക. ശരിയായ വാക്കുകൾ വേണമെന്നില്ല, എല്ലാം വിശദീകരിക്കേണ്ടതുമില്ല.';

  @override
  String get safetyCrisisHeader => 'ഇപ്പോൾ സഹായം';

  @override
  String get safetyCrisisClose => 'ഇപ്പോൾ സഹായം അടയ്ക്കുക';

  @override
  String safetyNumberSemantics(String digits) {
    return 'നമ്പർ $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action, $name';
  }

  @override
  String get safetyTrustedTitle => 'നിങ്ങൾ വിശ്വസിക്കുന്ന ഒരാളോട് സംസാരിക്കുക';

  @override
  String get safetyTrustedBody =>
      'ഒരു സുഹൃത്ത്, കുടുംബാംഗം, അയൽക്കാരൻ അല്ലെങ്കിൽ സഹപ്രവർത്തകൻ. നിങ്ങളെ വിളിക്കാനോ കുറച്ചുനേരം നിങ്ങളുടെ കൂടെ നിൽക്കാനോ അവരോട് ആവശ്യപ്പെടുക.';

  @override
  String get safetyTrustedEyebrow => 'നിങ്ങൾക്ക് അയയ്ക്കാവുന്നത്';

  @override
  String safetyQuoted(String text) {
    return '“$text”';
  }

  @override
  String get safetyTrustedCopy => 'ഈ സന്ദേശം കോപ്പി ചെയ്യുക';

  @override
  String get safetyTrustedCopied =>
      'സന്ദേശം കോപ്പി ചെയ്തു. ഏത് ചാറ്റിലും പേസ്റ്റ് ചെയ്യാം.';

  @override
  String get safetyGroundTitle => 'ഒരു നിമിഷം സ്വയം നിലയുറപ്പിക്കുക';

  @override
  String get safetyGroundBody =>
      'നിങ്ങൾക്ക് കാണാവുന്ന അഞ്ച് കാര്യങ്ങൾ, കേൾക്കാവുന്ന നാല്, തൊടാവുന്ന മൂന്ന്. 3 മിനിറ്റ്, കണ്ണുകൾ തുറന്ന്.';

  @override
  String get safetyGroundSemantics =>
      'ഒരു നിമിഷം സ്വയം നിലയുറപ്പിക്കുക. പഞ്ചേന്ദ്രിയങ്ങൾ, 3 മിനിറ്റ്.';

  @override
  String get safetyNoteFree =>
      'ഇപ്പോൾ സഹായം എല്ലാവർക്കും, എല്ലാ പ്ലാനിലും സൗജന്യമാണ്. ഇതിന് ഒരിക്കലും സബ്സ്ക്രിപ്ഷൻ ആവശ്യമില്ല.';

  @override
  String get safetyNoteNotEmergency =>
      'Mettafy ഒരു അടിയന്തര സേവനമല്ല, സംഭാഷണങ്ങൾ നിരീക്ഷിക്കുന്നുമില്ല. ഇന്ത്യയ്ക്ക് പുറത്താണെങ്കിൽ, നിങ്ങളുടെ പ്രാദേശിക അടിയന്തര നമ്പറിൽ വിളിക്കുക.';

  @override
  String get wellTagBeginner => 'തുടക്കക്കാർക്ക്';

  @override
  String get wellTagGentle => 'സൗമ്യം';

  @override
  String get wellTagChair => 'കസേര';

  @override
  String get wellTagRestorative => 'ഉന്മേഷദായകം';

  @override
  String get wellTagMobility => 'ചലനക്ഷമത';

  @override
  String get wellTagMorning => 'രാവിലെ';

  @override
  String get wellTagEvening => 'വൈകുന്നേരം';

  @override
  String get wellCatYoga => 'യോഗ';

  @override
  String get wellCatMeditation => 'ധ്യാനം';

  @override
  String get wellCatBreathing => 'ശ്വസനം';

  @override
  String wellStageOwnPace(String step) {
    return '$step. നിങ്ങളുടെ സ്വന്തം വേഗതയിൽ ചെയ്യുക.';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return '$inhale സെ. ശ്വാസമെടുക്കുക · $exhale സെ. പുറത്തുവിടുക';
  }

  @override
  String get wellNeedsYoga =>
      'ഒരു മാറ്റ് അല്ലെങ്കിൽ ഉറപ്പുള്ള കസേര, കൈകൾ നീട്ടാൻ വേണ്ടത്ര സ്ഥലവും.';

  @override
  String get wellNeedsMeditation =>
      'സുഖമായി ഇരിക്കാനോ കിടക്കാനോ കഴിയുന്ന ഒരിടം. ഹെഡ്‌ഫോണുകൾ സഹായിക്കും.';

  @override
  String get wellNeedsBreathing =>
      'ഒന്നും വേണ്ട. സുഖകരമായ രീതിയിൽ ഇരിക്കുകയോ നിൽക്കുകയോ ചെയ്യുക.';

  @override
  String get wellNeedsReflection =>
      'എഴുതാൻ എന്തെങ്കിലും, അല്ലെങ്കിൽ നിങ്ങളുടെ ചിന്തകൾ മാത്രം.';

  @override
  String get wellNeedsOther =>
      'പ്രത്യേകിച്ച് ഒന്നും വേണ്ട. നിങ്ങളുടെ സ്ഥലത്തിനും ഊർജ്ജത്തിനും അനുസരിച്ച് മാറ്റുക.';

  @override
  String get wellSafetyYoga =>
      'സുഖകരമെന്ന് തോന്നുന്ന പരിധിക്കുള്ളിൽ ചലിക്കുക. എന്തെങ്കിലും വേദനിച്ചാൽ, അയവ് വരുത്തുകയോ ആ പോസ് ഒഴിവാക്കുകയോ ചെയ്യുക.';

  @override
  String get wellSafetyBreathing =>
      'ശ്വാസം സൗമ്യമായി നിലനിർത്തുക, ഒരിക്കലും പിടിച്ചുവയ്ക്കരുത്. തലകറക്കമോ തലയ്ക്ക് ഭാരക്കുറവോ കൂടുതൽ ഉത്കണ്ഠയോ തോന്നിയാൽ, നിർത്തി സാധാരണപോലെ ശ്വസിക്കുക.';

  @override
  String get wellSafetyMeditation =>
      'നിങ്ങൾക്ക് കണ്ണുകൾ തുറന്നുവയ്ക്കാം, ചലിക്കാം, അല്ലെങ്കിൽ ഏത് സമയത്തും നിർത്താം. ഉള്ളിലേക്ക് ശ്രദ്ധിക്കുന്നത് അസ്വസ്ഥത തോന്നിക്കുന്നുവെങ്കിൽ, കണ്ണുതുറന്നുള്ള ഒരു രീതി പരീക്ഷിക്കുക.';

  @override
  String get wellSafetySleep =>
      'ഉറക്കപ്രശ്നം ആഴ്ചകളോളം നീണ്ടുനിൽക്കുകയോ നിങ്ങളുടെ ദിവസങ്ങളെ ബാധിക്കുകയോ ചെയ്യുന്നുവെങ്കിൽ, ഒരു പ്രൊഫഷണലുമായി സംസാരിക്കുന്നത് നല്ലതാണ്.';

  @override
  String get wellSafetyOther =>
      'ഇന്ന് നിങ്ങളുടെ ശരീരവും ഊർജ്ജവും അനുവദിക്കുന്നതിനനുസരിച്ച് എല്ലാം ക്രമീകരിക്കുക.';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf ഈ പരിശീലനം പൊതുവായ ക്ഷേമത്തെ പിന്തുണയ്ക്കുന്നു, ഇതൊരു ചികിത്സയല്ല.';
  }

  @override
  String get wellPracticeFallback => 'പരിശീലനം';

  @override
  String get wellOfflineNotSaved =>
      'നിങ്ങൾ ഓഫ്‌ലൈനാണ്. ആ മാറ്റം സേവ് ചെയ്തില്ല.';

  @override
  String get wellDurationAny => 'ഏത് ദൈർഘ്യവും';

  @override
  String get wellDurationShort => '5 മിനിറ്റിൽ താഴെ';

  @override
  String get wellDurationMedium => '5 മുതൽ 15 മിനിറ്റ് വരെ';

  @override
  String get wellDurationLong => '15 മിനിറ്റിൽ കൂടുതൽ';

  @override
  String get wellFormatAny => 'ഏത് ഫോർമാറ്റും';

  @override
  String get wellFormatVideo => 'വീഡിയോ';

  @override
  String get wellFormatAudio => 'ഓഡിയോ';

  @override
  String get wellFormatGuided => 'ഗൈഡഡ്';

  @override
  String get wellFormatRead => 'വായിക്കാൻ';

  @override
  String get wellFeedbackHelpful => 'സഹായകരം';

  @override
  String get wellFeedbackNotHelpful => 'സഹായകരമല്ല';

  @override
  String get wellFeedbackUncomfortable => 'അസ്വസ്ഥത തോന്നി';

  @override
  String get wellFeedbackWorse => 'കൂടുതൽ മോശമായി തോന്നി';

  @override
  String get wellSleepRestless => 'അസ്വസ്ഥം';

  @override
  String get wellSleepOkay => 'കുഴപ്പമില്ല';

  @override
  String get wellSleepRested => 'നന്നായി വിശ്രമിച്ചു';

  @override
  String get wellBreathingTitle => 'ശ്വസനം';

  @override
  String get wellForSleep => 'ഉറക്കത്തിന്';

  @override
  String get wellDayFeelsHeavy => 'ദിവസം ഭാരമായി തോന്നുമ്പോൾ';

  @override
  String get wellDayFeelsHeavySub =>
      'ചെറിയ സ്ട്രെസ് ടൂളുകൾ, മിക്കതും കണ്ണുതുറന്ന്.';

  @override
  String get wellSleepStressTitle => 'ഉറക്കവും സ്ട്രെസും';

  @override
  String get wellSleepSettings => 'ഉറക്ക ക്രമീകരണങ്ങൾ';

  @override
  String get wellBack => 'തിരികെ';

  @override
  String get wellOtherWays => 'പരിശീലിക്കാനുള്ള മറ്റ് വഴികൾ';

  @override
  String get wellPreferDifferent => 'മറ്റെന്തെങ്കിലും വേണോ?';

  @override
  String get wellNotToday => 'ഇന്ന് വേണ്ടേ?';

  @override
  String get wellStartSession => 'സെഷൻ തുടങ്ങുക';

  @override
  String get wellExploreTitle => 'എക്സ്പ്ലോർ';

  @override
  String get wellSavedSessions => 'സേവ് ചെയ്ത സെഷനുകൾ';

  @override
  String get wellSearchHint => 'യോഗ, ശ്വസനം, ഉറക്കം തിരയുക';

  @override
  String get wellSearching => 'തിരയുന്നു…';

  @override
  String get wellNoSessionsFound => 'സെഷനുകളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count സെഷനുകൾ',
      one: '1 സെഷൻ',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return '“$query” എന്നതിന് ഫലങ്ങളൊന്നുമില്ല';
  }

  @override
  String get wellNothingMatchesBody =>
      'ഒരു ചെറിയ വാക്ക് പരീക്ഷിക്കുക, അല്ലെങ്കിൽ വിഭാഗം അനുസരിച്ച് ലൈബ്രറി നോക്കുക.';

  @override
  String get wellOpenLibrary => 'ലൈബ്രറി തുറക്കുക';

  @override
  String get wellLoadPracticesFailed => 'പരിശീലനങ്ങൾ ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String wellNothingTagged(String tag) {
    return 'ഇപ്പോൾ “$tag” ടാഗുള്ളതൊന്നുമില്ല';
  }

  @override
  String get wellNothingTaggedBody =>
      'മറ്റൊരു ടാഗ് പരീക്ഷിക്കുക, അല്ലെങ്കിൽ മുഴുവൻ ലൈബ്രറിയും നോക്കുക.';

  @override
  String get wellBrowseLibrary => 'മുഴുവൻ ലൈബ്രറിയും നോക്കുക';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return 'ഇന്നത്തെ ദിനചര്യ, $total-ൽ $done പൂർത്തിയായി';
  }

  @override
  String get wellTodaysRoutine => 'ഇന്നത്തെ ദിനചര്യ';

  @override
  String wellDoneOf(int done, int total) {
    return '$total-ൽ $done പൂർത്തിയായി';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return '$total-ൽ $done പൂർത്തിയായി · ഏകദേശം $minutes മിനിറ്റ് ബാക്കി';
  }

  @override
  String get wellLibraryTitle => 'യോഗയും ധ്യാനവും';

  @override
  String get wellSearchLibrary => 'ലൈബ്രറിയിൽ തിരയുക';

  @override
  String get wellFilters => 'ഫിൽട്ടറുകൾ';

  @override
  String wellFiltersCount(int count) {
    return 'ഫിൽട്ടറുകൾ · $count';
  }

  @override
  String get wellChairFriendly => 'കസേരയിൽ ചെയ്യാവുന്നത്';

  @override
  String get wellEyesOpen => 'കണ്ണുതുറന്ന്';

  @override
  String get wellLoadLibraryFailed => 'ലൈബ്രറി ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String get wellEditRoutine => 'ദിനചര്യ എഡിറ്റ് ചെയ്യുക';

  @override
  String get wellDone => 'പൂർത്തിയായി';

  @override
  String get wellEditRoutineIntro =>
      'ദിവസത്തിന്റെ ഓരോ ഭാഗത്തിനും യോജിച്ചത് തിരഞ്ഞെടുക്കുക. ഒരു സമയം ഒഴിച്ചിടുന്നതും കുഴപ്പമില്ല.';

  @override
  String get wellSaveRoutine => 'ദിനചര്യ സേവ് ചെയ്യുക';

  @override
  String get wellNothingPlanned => 'ഇന്ന് ഒന്നും പ്ലാൻ ചെയ്തിട്ടില്ല';

  @override
  String get wellNothingPlannedBody =>
      'ഒഴിവുള്ള ഒരു ദിവസം കുഴപ്പമില്ല. വേണമെങ്കിൽ ചെറിയ എന്തെങ്കിലും ചേർക്കാം.';

  @override
  String get wellPlanSomething => 'എന്തെങ്കിലും പ്ലാൻ ചെയ്യുക';

  @override
  String get wellNotTodaySwapSkip =>
      'ഇന്ന് വേണ്ടേ? മാറ്റുക അല്ലെങ്കിൽ ഒഴിവാക്കുക';

  @override
  String get wellMyWellness => 'എന്റെ ക്ഷേമം';

  @override
  String get wellBreathingSubtitle =>
      'ഏത് സമയത്തും മാറ്റാവുന്ന ചെറുതും സൗമ്യവുമായ താളം. പിടിച്ചുവയ്ക്കാൻ ഒന്നുമില്ല, ശരിയാക്കാനും ഒന്നുമില്ല.';

  @override
  String get wellExercises => 'വ്യായാമങ്ങൾ';

  @override
  String get wellSleepStressSubtitle =>
      'ശാന്തമായ ഒരു വിൻഡ്-ഡൗൺ, നിങ്ങളുടെ ആഴ്ചയിലേക്ക് ഒരു നോട്ടം, ഭാരമേറിയ നിമിഷങ്ങൾക്കുള്ള ചെറിയ ടൂളുകൾ.';

  @override
  String get wellWindDownTime => 'വിൻഡ്-ഡൗൺ സമയം';

  @override
  String get wellExploreWebSubtitle =>
      'ഇന്നത്തേക്കുള്ള നിങ്ങളുടെ പ്ലാൻ, വേണ്ടപ്പോൾ പരീക്ഷിക്കാൻ പരിശീലനങ്ങളും.';

  @override
  String get wellSaved => 'സേവ് ചെയ്തവ';

  @override
  String get wellExploreByNeed => 'നിങ്ങൾക്ക് വേണ്ടതനുസരിച്ച് കണ്ടെത്തുക';

  @override
  String get wellSessions => 'സെഷനുകൾ';

  @override
  String get wellSeeAll => 'എല്ലാം കാണുക';

  @override
  String get wellTodaysPlan => 'ഇന്നത്തെ പ്ലാൻ';

  @override
  String get wellOpenRoutine => 'ദിനചര്യ തുറക്കുക';

  @override
  String get wellNothingPlannedShort =>
      'ഇന്ന് ഒന്നും പ്ലാൻ ചെയ്തിട്ടില്ല. ഒഴിവുള്ള ദിവസം കുഴപ്പമില്ല.';

  @override
  String get wellForThisEvening => 'ഇന്ന് വൈകുന്നേരത്തേക്ക്';

  @override
  String get wellGentleClose => 'ദിവസം അവസാനിപ്പിക്കാൻ ഒരു സൗമ്യമായ വഴി.';

  @override
  String get wellStart => 'തുടങ്ങുക';

  @override
  String wellStartNamed(String title) {
    return '$title തുടങ്ങുക';
  }

  @override
  String get wellDetails => 'വിശദാംശങ്ങൾ';

  @override
  String wellDetailsFor(String title) {
    return '$title-ന്റെ വിശദാംശങ്ങൾ';
  }

  @override
  String get wellClear => 'മായ്ക്കുക';

  @override
  String get wellLibrary => 'ലൈബ്രറി';

  @override
  String get wellLibrarySubtitle =>
      'സ്വതവേ തുടക്കക്കാർക്ക് അനുയോജ്യം, എല്ലായിടത്തും കസേരയിലും കണ്ണുതുറന്നും ചെയ്യാവുന്ന പതിപ്പുകളോടെ.';

  @override
  String get wellEditEachPart => 'ദിവസത്തിന്റെ ഓരോ ഭാഗവും എഡിറ്റ് ചെയ്യുക';

  @override
  String get wellYourDay => 'നിങ്ങളുടെ ദിവസം';

  @override
  String get wellDailyRoutine => 'ദിനചര്യ';

  @override
  String get wellDailyRoutineSubtitle =>
      'നിങ്ങളുടെ സമയത്തിനും ഊർജ്ജത്തിനും അനുസരിച്ച് തയ്യാറാക്കിയ ഇന്നത്തെ ഒരു ചെറിയ പ്ലാൻ. എന്തും മാറ്റുകയോ ഒഴിവാക്കുകയോ ചെയ്യാം.';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return '$minutes മിനിറ്റ്';
  }

  @override
  String get wellYouWillNeed => 'നിങ്ങൾക്ക് വേണ്ടത്';

  @override
  String get wellThePoses => 'പോസുകൾ';

  @override
  String get wellWhatHappens => 'എന്ത് സംഭവിക്കുന്നു';

  @override
  String get wellComfortSafety => 'സുഖവും സുരക്ഷയും';

  @override
  String get wellRemoveFromSaved => 'സേവ് ചെയ്തവയിൽ നിന്ന് നീക്കുക';

  @override
  String get wellSaveForLater => 'പിന്നീടത്തേക്ക് സേവ് ചെയ്യുക';

  @override
  String get wellSavedForLater => 'പിന്നീടത്തേക്ക് സേവ് ചെയ്തു';

  @override
  String get wellRemovedFromSaved => 'സേവ് ചെയ്തവയിൽ നിന്ന് നീക്കി';

  @override
  String get wellLoadPracticeFailed => 'ഈ പരിശീലനം ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String get wellPracticeUnavailable => 'ഈ പരിശീലനം ലഭ്യമല്ല';

  @override
  String get wellPracticeUnavailableBody =>
      'അവലോകനത്തിനു ശേഷം ഇത് അപ്ഡേറ്റ് ചെയ്യുകയോ പിൻവലിക്കുകയോ ചെയ്തിരിക്കാം. ലൈബ്രറിയിൽ സമാനമായ സെഷനുകളുണ്ട്.';

  @override
  String get wellOneMinute => 'ഒരു മിനിറ്റ്';

  @override
  String get wellPauseAnywhere => 'എവിടെയും എടുക്കാവുന്ന ഒരു ഇടവേള';

  @override
  String get wellSixBreaths =>
      'ആറ് സാവധാന ശ്വാസങ്ങൾ. കണ്ണുതുറന്നോ അടച്ചോ, ഇരുന്നോ നിന്നോ.';

  @override
  String get wellStartOneMinuteReset => 'ഒരു മിനിറ്റ് റീസെറ്റ് തുടങ്ങുക';

  @override
  String wellBreathCardSemantic(String title, String pattern, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes മിനിറ്റ്',
      one: '1 മിനിറ്റ്',
    );
    return '$title, $pattern, $_temp0';
  }

  @override
  String wellPatternMinutes(String pattern, int minutes) {
    return '$pattern · $minutes മിനിറ്റ്';
  }

  @override
  String get wellGentleByDesign => 'സൗമ്യമായി രൂപകൽപ്പന ചെയ്തത്';

  @override
  String get wellGentleByDesignBody =>
      'ശ്വാസം പിടിച്ചുവയ്ക്കലില്ല, ബലം പ്രയോഗിക്കുന്ന ഒന്നുമില്ല. തലകറക്കമോ തലയ്ക്ക് ഭാരക്കുറവോ കൂടുതൽ ഉത്കണ്ഠയോ തോന്നിയാൽ, നിർത്തി സാധാരണപോലെ ശ്വസിക്കുക.';

  @override
  String get wellPreferNotBreath => 'ശ്വാസത്തിൽ ശ്രദ്ധിക്കാൻ താൽപ്പര്യമില്ലേ?';

  @override
  String get wellPreferNotBreathBody =>
      'അത് സാധാരണമാണ്. ഇന്ദ്രിയങ്ങളിലൂടെയുള്ള ഗ്രൗണ്ടിംഗ് ശ്രദ്ധയെ ശരീരത്തിന് പുറത്ത് നിർത്തുന്നു.';

  @override
  String get wellAll => 'എല്ലാം';

  @override
  String get wellLength => 'ദൈർഘ്യം';

  @override
  String get wellFormat => 'ഫോർമാറ്റ്';

  @override
  String get wellComfort => 'സൗകര്യം';

  @override
  String get wellChairFriendlyDesc =>
      'ഓരോ ചലനത്തിനും ഇരുന്ന് ചെയ്യാവുന്ന ഒരു പതിപ്പുണ്ട്.';

  @override
  String get wellEyesOpenDesc =>
      'കണ്ണുകൾ അടയ്ക്കാനോ ഉള്ളിലേക്ക് തിരിയാനോ ഒന്നും ആവശ്യപ്പെടുന്നില്ല.';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count സെഷനുകൾ കാണിക്കുക',
      one: '1 സെഷൻ കാണിക്കുക',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => 'ആ ഫിൽട്ടറുകൾക്ക് യോജിക്കുന്നതൊന്നുമില്ല';

  @override
  String get wellNoFilterMatchesBody =>
      'കുറച്ച് ഫിൽട്ടറുകളോ മറ്റൊരു വാക്കോ പരീക്ഷിക്കുക. മിക്ക സെഷനുകൾക്കും കസേരയിലും കണ്ണുതുറന്നും ചെയ്യാവുന്ന പതിപ്പുകളുണ്ട്.';

  @override
  String get wellClearFilters => 'ഫിൽട്ടറുകൾ മായ്ക്കുക';

  @override
  String get wellLoading => 'ലോഡ് ചെയ്യുന്നു';

  @override
  String get wellOffline => 'നിങ്ങൾ ഓഫ്‌ലൈനാണ്';

  @override
  String get wellLoadFailed => 'ഇത് ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String get wellCheckConnection =>
      'നിങ്ങളുടെ കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get wellLoadRoutineFailed =>
      'ഇന്നത്തെ ദിനചര്യ ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String get wellMetaAudioTranscript => 'ട്രാൻസ്ക്രിപ്റ്റോടുകൂടിയ ഓഡിയോ';

  @override
  String get wellMetaChairOption => 'കസേര ഓപ്ഷൻ';

  @override
  String get wellMetaEyesOpen => 'കണ്ണുതുറന്ന്';

  @override
  String get wellFormatReadShort => 'വായന';

  @override
  String get wellBadgeChairOption => 'കസേര ഓപ്ഷൻ';

  @override
  String get wellBadgeEyesOpen => 'കണ്ണുതുറന്ന്';

  @override
  String get wellBadgeEyesOpenOption => 'കണ്ണുതുറന്നുള്ള ഓപ്ഷൻ';

  @override
  String get wellBadgeCaptions => 'അടിക്കുറിപ്പുകൾ';

  @override
  String get wellBadgeTranscript => 'ട്രാൻസ്ക്രിപ്റ്റ്';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label. $caption';
  }

  @override
  String get wellTileYogaCaption => 'സൗമ്യമായ ചലനം, കസേര ഓപ്ഷനുകൾ';

  @override
  String get wellTileMeditationCaption =>
      'എല്ലായിടത്തും കണ്ണുതുറന്നുള്ള ഓപ്ഷനുകൾ';

  @override
  String get wellTileBreathingCaption => 'സൗമ്യമായ താളം, പിടിച്ചുവയ്ക്കലില്ല';

  @override
  String get wellTileSleepCaption => 'വിൻഡ്-ഡൗണും ഗ്രൗണ്ടിംഗും';

  @override
  String wellSuggestedBecause(String reason) {
    return 'നിർദ്ദേശിക്കാൻ കാരണം: $reason';
  }

  @override
  String get wellFootnote =>
      'വെൽനസ് പരിശീലനങ്ങൾ പൊതുവായ ക്ഷേമത്തെ പിന്തുണയ്ക്കുന്നു. അവ ഒരു രോഗാവസ്ഥയും ചികിത്സിക്കുകയോ പ്രൊഫഷണൽ പരിചരണത്തിന് പകരമാവുകയോ ചെയ്യുന്നില്ല.';

  @override
  String get wellNothingSaved => 'ഇതുവരെ ഒന്നും സേവ് ചെയ്തിട്ടില്ല';

  @override
  String get wellNothingSavedBody =>
      'ഏത് സെഷനും ഇവിടെ സൂക്ഷിക്കാൻ അതിലെ ബുക്ക്മാർക്കിൽ ടാപ്പ് ചെയ്യുക.';

  @override
  String get wellPause => 'താൽക്കാലികമായി നിർത്തുക';

  @override
  String get wellPlay => 'പ്ലേ ചെയ്യുക';

  @override
  String wellTimeOf(String position, String total) {
    return '$total-ൽ $position';
  }

  @override
  String get wellStopWhenever => 'ആവശ്യമുള്ളപ്പോൾ നിർത്താം';

  @override
  String get wellUnsafeHelp =>
      'നിങ്ങൾക്ക് സുരക്ഷിതമല്ലെന്നോ താങ്ങാനാവുന്നില്ലെന്നോ തോന്നുന്നുവെങ്കിൽ, ഇപ്പോൾ തന്നെ സഹായം ലഭിക്കും. അത് എപ്പോഴും സൗജന്യമാണ്.';

  @override
  String get wellStopSession => 'സെഷൻ നിർത്തുക';

  @override
  String get wellGetHelpNow => 'ഇപ്പോൾ സഹായം നേടുക';

  @override
  String get wellClose => 'അടയ്ക്കുക';

  @override
  String get wellOpenPracticeFailed => 'ഈ പരിശീലനം തുറക്കാൻ കഴിഞ്ഞില്ല';

  @override
  String get wellLoadingPractice => 'പരിശീലനം ലോഡ് ചെയ്യുന്നു';

  @override
  String get wellAllDoneToday => 'ഇന്നത്തേക്ക് എല്ലാം പൂർത്തിയായി';

  @override
  String wellMinLeftToday(int minutes) {
    return 'ഇന്ന് ഏകദേശം $minutes മിനിറ്റ് ബാക്കി';
  }

  @override
  String get wellNothingElsePlanned => 'ഇന്ന് മറ്റൊന്നും പ്ലാൻ ചെയ്തിട്ടില്ല';

  @override
  String get wellMinimumDay => 'കുറഞ്ഞ പ്രയത്നമുള്ള ദിവസം';

  @override
  String get wellMinimumDayDesc =>
      'ഒരു ചെറിയ പ്രവർത്തനം മാത്രം നിലനിർത്തുന്നു. നിങ്ങളുടെ ആഴ്ചയ്ക്ക് മാറ്റമില്ല.';

  @override
  String get wellMinimumDayOn => 'ഇന്ന് ഒരു ചെറിയ പ്രവർത്തനം മാത്രം';

  @override
  String get wellMinimumDayOff => 'നിങ്ങളുടെ മുഴുവൻ പ്ലാനും തിരിച്ചെത്തി';

  @override
  String get wellMetaAudio => 'ഓഡിയോ';

  @override
  String wellMarkDone(String title) {
    return 'പൂർത്തിയായതായി അടയാളപ്പെടുത്തുക: $title';
  }

  @override
  String wellMarkNotDone(String title) {
    return 'പൂർത്തിയായിട്ടില്ലെന്ന് അടയാളപ്പെടുത്തുക: $title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title, $meta, ഇന്നത്തേക്ക് ഒഴിവാക്കി';
  }

  @override
  String get wellSkippedTomorrowFresh =>
      'ഇന്നത്തേക്ക് ഒഴിവാക്കി · നാളെ പുതിയ തുടക്കം';

  @override
  String get wellUndo => 'പഴയപടിയാക്കുക';

  @override
  String wellUndoSkip(String title) {
    return 'ഒഴിവാക്കൽ പഴയപടിയാക്കുക: $title';
  }

  @override
  String get wellReplaceOrSkip => 'മാറ്റുക അല്ലെങ്കിൽ ഒഴിവാക്കുക';

  @override
  String get wellSwapAudioOnly => 'ഓഡിയോ മാത്രം';

  @override
  String get wellSwapSimilar => 'സമാനമായ ശാന്തമാക്കുന്ന ഫലം';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · $minutes മിനിറ്റ്. ഇന്ന് തോന്നുന്നില്ലേ?';
  }

  @override
  String wellSwapFor(String title) {
    return '$title ആക്കി മാറ്റുക';
  }

  @override
  String wellSwappedFor(String title) {
    return '$title ആക്കി മാറ്റി';
  }

  @override
  String get wellSkipForToday => 'ഇന്നത്തേക്ക് ഒഴിവാക്കുക';

  @override
  String get wellSkipForTodayDesc =>
      'മുറിയാൻ സ്ട്രീക്ക് ഇല്ല. നാളെ പുതിയ തുടക്കം.';

  @override
  String get wellSkippedToast =>
      'ഇന്നത്തേക്ക് ഒഴിവാക്കി. ഒന്നും നഷ്ടമാകുന്നില്ല.';

  @override
  String get wellEditWholeRoutine => 'മുഴുവൻ ദിനചര്യയും എഡിറ്റ് ചെയ്യുക';

  @override
  String wellChooseFor(String slot) {
    return '$slot-ലേക്ക് തിരഞ്ഞെടുക്കുക';
  }

  @override
  String get wellLoadOptionsFailed => 'ഓപ്ഷനുകൾ ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String get wellNothingSuitsSlot => 'ഇപ്പോൾ ഈ സമയത്തിന് യോജിച്ചതൊന്നുമില്ല';

  @override
  String get wellLeavingFreeFine => 'ഒഴിച്ചിടുന്നതും കുഴപ്പമില്ല.';

  @override
  String wellLeaveSlotFree(String slot) {
    return '$slot ഒഴിച്ചിടുക';
  }

  @override
  String get wellSlotIntentMorning =>
      'രാവിലെ · 3 മുതൽ 10 മിനിറ്റ് വരെ. കുറച്ച് ചലനത്തോടെ എളുപ്പമുള്ള ഒരു തുടക്കം.';

  @override
  String get wellSlotIntentMidday =>
      'ഉച്ചയ്ക്ക് · 2 മുതൽ 5 മിനിറ്റ് വരെ. ജോലിക്കിടയിൽ ഒതുങ്ങുന്ന ഒരു ഇടവേള.';

  @override
  String get wellSlotIntentAfternoon =>
      'ഉച്ചകഴിഞ്ഞ് · 5 മുതൽ 15 മിനിറ്റ് വരെ. സജീവമോ അർത്ഥവത്തോ ആയ എന്തെങ്കിലും.';

  @override
  String get wellSlotIntentEvening =>
      'വൈകുന്നേരം · 5 മുതൽ 15 മിനിറ്റ് വരെ. ദിവസത്തിൽ നിന്ന് സൗമ്യമായ ഒരു മാറ്റം.';

  @override
  String get wellSlotIntentBeforeSleep =>
      'ഉറങ്ങുന്നതിനു മുമ്പ് · 3 മുതൽ 10 മിനിറ്റ് വരെ. സ്ഥിരമായ ഉറക്കസമയത്തെ പിന്തുണയ്ക്കുന്നു.';

  @override
  String wellAddSomethingFor(String slot) {
    return '$slot-ലേക്ക് എന്തെങ്കിലും ചേർക്കുക';
  }

  @override
  String get wellFreeSlotFine => 'ഐച്ഛികം. ഒഴിവുള്ള സമയം കുഴപ്പമില്ല.';

  @override
  String get wellChange => 'മാറ്റുക';

  @override
  String wellChangeSlotActivity(String slot) {
    return '$slot പ്രവർത്തനം മാറ്റുക';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return '$slot-ൽ നിന്ന് നീക്കുക';
  }

  @override
  String wellSlotNowFree(String slot) {
    return '$slot ഇപ്പോൾ ഒഴിവാണ്';
  }

  @override
  String get wellLighterDay => 'ഭാരം കുറഞ്ഞ ഒരു ദിവസം';

  @override
  String get wellLighterDayBody =>
      'ഇന്നത്തെ പ്ലാനിന്റെ ബാക്കി ഭാഗം വിശ്രമത്തിലാണ്, നഷ്ടമായിട്ടില്ല. എപ്പോൾ വേണമെങ്കിലും ഇത് ഓഫ് ചെയ്യാം.';

  @override
  String get wellTodayDone => 'ഇന്നത്തേത് പൂർത്തിയായി';

  @override
  String get wellRestIsPlan => 'വിശ്രമവും പ്ലാനിന്റെ ഭാഗമാണ്.';

  @override
  String get wellHowPlanned => 'ഇന്നത്തെ പ്ലാൻ തയ്യാറാക്കിയത് എങ്ങനെ';

  @override
  String get wellHowPlannedGoals =>
      'നിങ്ങളുടെ ലക്ഷ്യങ്ങളിൽ നിന്ന്: കൂടുതൽ ശാന്തമായ വൈകുന്നേരങ്ങളും കുറഞ്ഞ ദൈനംദിന സ്ട്രെസും.';

  @override
  String get wellHowPlannedTime =>
      'പ്രവൃത്തിദിവസങ്ങളിൽ നിങ്ങൾക്കുണ്ടെന്ന് പറഞ്ഞ സമയത്തിനനുസരിച്ച്.';

  @override
  String get wellHowPlannedRatings =>
      'നിങ്ങൾ സഹായകരമെന്ന് റേറ്റ് ചെയ്തവയ്ക്കനുസരിച്ച്, അല്ലാത്തവ കുറച്ചും.';

  @override
  String get wellHowPlannedNoStreak =>
      'ഒഴിവാക്കുന്നത് ഒരിക്കലും നിങ്ങൾക്കെതിരെ കണക്കാക്കില്ല. മുറിയാൻ സ്ട്രീക്ക് ഇല്ല.';

  @override
  String get wellTonight => 'ഇന്ന് രാത്രി';

  @override
  String get wellTonightWindDownOn => 'ഇന്ന് രാത്രി · വിൻഡ്-ഡൗൺ ഓൺ';

  @override
  String get wellTakeItSlowly => 'സാവധാനം ചെയ്യുക';

  @override
  String wellWindDownStartsAt(String time) {
    return 'വിൻഡ്-ഡൗൺ $time-ന് തുടങ്ങും';
  }

  @override
  String get wellWindDownOnBody =>
      'വെളിച്ചം കുറയ്ക്കുക, ഫോൺ നിശ്ശബ്ദമാക്കുക. തയ്യാറാകുമ്പോൾ ബോഡി സ്കാൻ തുടങ്ങാം, അല്ലെങ്കിൽ വെറുതെ വിശ്രമിക്കാം.';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return 'ഏകദേശം $minutes മിനിറ്റ്, $time-ന് ലൈറ്റ് ഓഫ് ചെയ്യുന്നതോടെ അവസാനിക്കും.';
  }

  @override
  String get wellBeginBodyScan => 'ബോഡി സ്കാൻ തുടങ്ങുക';

  @override
  String get wellEndWindDown => 'വിൻഡ്-ഡൗൺ അവസാനിപ്പിക്കുക';

  @override
  String get wellStartWindDownNow => 'ഇപ്പോൾ വിൻഡ്-ഡൗൺ തുടങ്ങുക';

  @override
  String get wellWindDownChecklist => 'വിൻഡ്-ഡൗൺ ചെക്ക്‌ലിസ്റ്റ്';

  @override
  String get wellHowDidYouSleep => 'നിങ്ങൾ എങ്ങനെ ഉറങ്ങി?';

  @override
  String get wellLastNight => 'ഇന്നലെ രാത്രി';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return '$hours മ $minutes മി';
  }

  @override
  String get wellLoadSleepWeekFailed =>
      'നിങ്ങളുടെ ഉറക്ക ആഴ്ച ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String get wellRateFewNights =>
      'കുറച്ച് രാത്രികൾ റേറ്റ് ചെയ്യൂ, നിങ്ങളുടെ ആഴ്ച ഇവിടെ കാണാം.';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return 'ഈ ആഴ്ചയിലെ ഉറക്കം, ഒരു രാത്രി $low-നും $high-നും ഇടയിൽ';
  }

  @override
  String wellSleepAverage(String average) {
    return 'ഈ ആഴ്ചയിലെ ശരാശരി $average, നിങ്ങളുടെ സ്വന്തം ചെക്ക്-ഇന്നുകളിൽ നിന്ന്.';
  }

  @override
  String get wellSteadyBedtimeFallback =>
      'സ്ഥിരമായ ഉറക്കസമയം എന്തുകൊണ്ട് സഹായിക്കുന്നു';

  @override
  String wellMinRead(int minutes) {
    return '$minutes മിനിറ്റ് വായന';
  }

  @override
  String get wellPoorSleepTitle => 'മോശം ഉറക്കം തുടരുന്നുവെങ്കിൽ';

  @override
  String get wellPoorSleepBody =>
      'ഉറക്കപ്രശ്നം ആഴ്ചകളോളം നീളുകയോ നിങ്ങളുടെ ദിവസങ്ങളെ ബാധിക്കുകയോ ചെയ്യുമ്പോൾ, കാരണം കണ്ടെത്താൻ ഒരു പ്രൊഫഷണലിന് സഹായിക്കാനാകും. ഈ പരിശീലനങ്ങൾ ഒരു ദിനചര്യയെ പിന്തുണയ്ക്കുന്നു; അവ ഉറക്കമില്ലായ്മ ചികിത്സിക്കുന്നില്ല.';

  @override
  String get wellFindHelp => 'സഹായം കണ്ടെത്തുക';

  @override
  String get wellWindDownReminder =>
      'ലൈറ്റ് ഓഫ് ചെയ്യുന്നതിന് 20 മിനിറ്റ് മുമ്പ് ഒരു സൗമ്യമായ ഓർമ്മപ്പെടുത്തൽ. ഇത് നിശ്ശബ്ദമായിരിക്കും, ഒരിക്കലും ആവർത്തിക്കില്ല.';

  @override
  String wellStartAt(String time) {
    return '$time-ന് തുടങ്ങുക';
  }

  @override
  String wellLightsOutAt(String time) {
    return '$time-ന് ലൈറ്റ് ഓഫ്';
  }

  @override
  String get wellBreatheIn => 'ശ്വാസമെടുക്കുക';

  @override
  String get wellBreatheOut => 'ശ്വാസം വിടുക';

  @override
  String get wellBreatheRest => 'വിശ്രമം';

  @override
  String get wellPaused => 'നിർത്തിവച്ചു';

  @override
  String get wellSlower => 'കൂടുതൽ സാവധാനം';

  @override
  String get wellFaster => 'കൂടുതൽ വേഗം';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return 'നിങ്ങളുടെ വേഗത: $inhale സെക്കൻഡ് ശ്വാസമെടുക്കുക, $exhale സെക്കൻഡ് ശ്വാസം വിടുക';
  }

  @override
  String get wellYourPace => 'നിങ്ങളുടെ വേഗത';

  @override
  String get wellResume => 'തുടരുക';

  @override
  String get wellFinish => 'പൂർത്തിയാക്കുക';

  @override
  String get wellLightHeaded =>
      'തലയ്ക്ക് ഭാരക്കുറവ് തോന്നുന്നുണ്ടോ? നിർത്തി സാധാരണപോലെ ശ്വസിക്കുക.';

  @override
  String get wellTryGrounding => 'പകരം ഗ്രൗണ്ടിംഗ് പരീക്ഷിക്കുക';

  @override
  String get wellStopAndClose => 'നിർത്തി അടയ്ക്കുക';

  @override
  String get wellSafetyInfo => 'സുരക്ഷാ വിവരങ്ങൾ';

  @override
  String get wellBreathStopInfo =>
      'ശ്വാസം സൗമ്യമായി നിലനിർത്തുക, ഒരിക്കലും പിടിച്ചുവയ്ക്കരുത്. തലകറക്കം, തലയ്ക്ക് ഭാരക്കുറവ്, ശ്വാസംമുട്ടൽ, പരിഭ്രാന്തി അല്ലെങ്കിൽ കൂടുതൽ വിഷമം തോന്നിയാൽ, നിർത്തി സാധാരണപോലെ ശ്വസിക്കുക.';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return '“$inCue” എന്ന് കാണുമ്പോൾ എണ്ണത്തിനൊപ്പം ശ്വാസമെടുക്കുക, “$outCue” എന്ന് കാണുമ്പോൾ ശ്വാസം വിടുക. സുഖകരമാണെങ്കിൽ മൂക്കിലൂടെ.';
  }

  @override
  String get wellBreathHow =>
      'വലുതാകുമ്പോൾ ശ്വാസമെടുക്കുക, ചുരുങ്ങുമ്പോൾ വിടുക. സുഖകരമാണെങ്കിൽ മൂക്കിലൂടെ ശ്വസിക്കുക.';

  @override
  String get wellTranscript => 'ട്രാൻസ്ക്രിപ്റ്റ്';

  @override
  String get wellSleepTimer => 'സ്ലീപ്പ് ടൈമർ';

  @override
  String get wellSleepTimerOff => 'ഓഫ് · അവസാനം വരെ പ്ലേ ചെയ്യുക';

  @override
  String wellPauseAfter(int minutes) {
    return '$minutes മിനിറ്റിനു ശേഷം നിർത്തുക';
  }

  @override
  String get wellCloseSession => 'സെഷൻ അടയ്ക്കുക';

  @override
  String get wellCaptionsOn => 'അടിക്കുറിപ്പുകൾ ഓൺ';

  @override
  String get wellCaptionsOff => 'അടിക്കുറിപ്പുകൾ ഓഫ്';

  @override
  String get wellClosePlayer => 'പ്ലെയർ അടയ്ക്കുക';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'സ്ലീപ്പ് ടൈമർ, $minutes മിനിറ്റ്',
      one: 'സ്ലീപ്പ് ടൈമർ, 1 മിനിറ്റ്',
    );
    return '$_temp0';
  }

  @override
  String wellPoseOf(int current, int total) {
    return 'പോസ് $current / $total';
  }

  @override
  String wellStageOf(int current, int total) {
    return 'ഘട്ടം $current / $total';
  }

  @override
  String wellSeated(String line) {
    return 'ഇരുന്ന്: $line';
  }

  @override
  String get wellBack10 => '10 സെക്കൻഡ് പിന്നോട്ട്';

  @override
  String get wellForward10 => '10 സെക്കൻഡ് മുന്നോട്ട്';

  @override
  String get wellStandingVersion => 'നിന്നുകൊണ്ടുള്ള പതിപ്പ്';

  @override
  String get wellChairVersion => 'കസേര പതിപ്പ്';

  @override
  String get wellNextPose => 'അടുത്ത പോസ്';

  @override
  String get wellBackgroundSound => 'പശ്ചാത്തല ശബ്ദം';

  @override
  String get wellBackgroundSoundOn => 'പശ്ചാത്തല ശബ്ദം ഓൺ';

  @override
  String get wellBackgroundSoundOff => 'പശ്ചാത്തല ശബ്ദം ഓഫ്';

  @override
  String wellPlaybackSpeed(String speed) {
    return 'പ്ലേബാക്ക് വേഗത $speed';
  }

  @override
  String get wellSafetyWhenStop => 'സുരക്ഷ: എപ്പോൾ നിർത്തണം';

  @override
  String get wellPainDizziness => 'വേദനയോ തലകറക്കമോ വിഷമമോ?';

  @override
  String get wellStopAnyTime => 'ഏത് സമയത്തും നിർത്താം';

  @override
  String get wellHideTranscript => 'ട്രാൻസ്ക്രിപ്റ്റ് മറയ്ക്കുക';

  @override
  String wellVideoSemantic(String title) {
    return '$title വീഡിയോ';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return '$title വീഡിയോ, കസേര പതിപ്പ്';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time, $title. $line';
  }

  @override
  String get wellRestWell => 'നന്നായി വിശ്രമിക്കൂ';

  @override
  String get wellNicelyDone => 'നന്നായി ചെയ്തു';

  @override
  String get wellAnyPracticeCounts => 'ഏത് പരിശീലനവും കണക്കിലെടുക്കും.';

  @override
  String get wellEverythingToday => 'ഇന്നത്തേക്ക് എല്ലാം അത്രയേയുള്ളൂ.';

  @override
  String wellProgressToday(String done, String total) {
    return 'ഇന്നത്തെ $total എണ്ണത്തിൽ $done എണ്ണം ആയി.';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'ഒന്നും',
      '1': 'ഒന്ന്',
      '2': 'രണ്ട്',
      '3': 'മൂന്ന്',
      '4': 'നാല്',
      '5': 'അഞ്ച്',
      '6': 'ആറ്',
      '7': 'ഏഴ്',
      '8': 'എട്ട്',
      'other': '$n',
    });
    return '$_temp0';
  }

  @override
  String wellDoneBody(String title, int minutes, String progress) {
    return '$title · $minutes മിനിറ്റ്. $progress';
  }

  @override
  String wellDoneBodyQuiet(String title, int minutes, String progress) {
    return '$title · $minutes മിനിറ്റ്. $progress ഇന്ന് രാത്രി ഇനി ഒന്നും ചെയ്യാനില്ല.';
  }

  @override
  String get wellStoppingFine => 'നിർത്തുന്നത് എപ്പോഴും കുഴപ്പമില്ല';

  @override
  String wellPractisedFor(int minutes) {
    return 'നിങ്ങൾ $minutes മിനിറ്റ് പരിശീലിച്ചു. നിങ്ങൾക്ക് വേണമെങ്കിൽ അതും കണക്കിലെടുക്കും.';
  }

  @override
  String get wellListeningIsPractice =>
      'നിങ്ങൾക്ക് എന്താണ് വേണ്ടതെന്ന് ശ്രദ്ധിക്കുന്നതും പരിശീലനത്തിന്റെ ഭാഗമാണ്.';

  @override
  String get wellCountItToday => 'ഇന്നത്തേക്ക് കണക്കാക്കുക';

  @override
  String get wellBackToToday => 'ഇന്നത്തേതിലേക്ക് മടങ്ങുക';

  @override
  String get wellTalkWithCompanion =>
      'കമ്പാനിയനുമായി ഇതേക്കുറിച്ച് സംസാരിക്കുക';

  @override
  String get wellFeedbackPrompt =>
      'നിങ്ങളുടെ ഉത്തരം അനുസരിച്ചാണ് ഞങ്ങൾ അടുത്തത് നിർദ്ദേശിക്കുന്നത്.';

  @override
  String get wellFeedbackHelpfulReply =>
      'നന്ദി. ഇതുപോലുള്ളവ ഞങ്ങൾ കൂടുതൽ നിർദ്ദേശിക്കാം.';

  @override
  String get wellFeedbackNotHelpfulReply =>
      'പറഞ്ഞതിന് നന്ദി. ഇത് കുറച്ചുമാത്രം നിർദ്ദേശിക്കുകയും മറ്റെന്തെങ്കിലും പരീക്ഷിക്കുകയും ചെയ്യാം.';

  @override
  String get wellFeedbackUncomfortableReply =>
      'ഞങ്ങളോട് പറഞ്ഞതിന് നന്ദി. ഇത് ഇനി നിർദ്ദേശിക്കില്ല. അസ്വസ്ഥത സഹിച്ച് മുന്നോട്ട് പോകേണ്ട ആവശ്യം ഒരിക്കലുമില്ല.';

  @override
  String get wellGentlerOption => 'കൂടുതൽ സൗമ്യമായ ഒരു ഓപ്ഷൻ';

  @override
  String get wellHowDidThatFeel => 'അത് എങ്ങനെ തോന്നി?';

  @override
  String get wellFeedbackNotSaved =>
      'നിങ്ങളുടെ ഉത്തരം സേവ് ആയില്ല. അൽപ്പസമയത്തിനു ശേഷം വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get wellWorseReply =>
      'ഇത് കാര്യങ്ങൾ കൂടുതൽ ബുദ്ധിമുട്ടാക്കിയതിൽ ഞങ്ങൾ ഖേദിക്കുന്നു. ഇത് ഇനി നിർദ്ദേശിക്കില്ല. ആ തോന്നൽ മാറുന്നില്ലെങ്കിൽ, ആരോടെങ്കിലും സംസാരിക്കുന്നത് സഹായിച്ചേക്കാം.';

  @override
  String get wellTalkItThrough => 'ഇതേക്കുറിച്ച് സംസാരിക്കാം';

  @override
  String get wellTalkItThroughSub => 'AI കമ്പാനിയൻ · ക്ലിനിഷ്യനല്ല';

  @override
  String get wellFindProfessional => 'ഒരു പ്രൊഫഷണലിനെ കണ്ടെത്തുക';

  @override
  String get wellFindProfessionalSub =>
      'ഈ ആഴ്ച സമയമുള്ള കൗൺസിലർമാരും സൈക്കോളജിസ്റ്റുകളും';

  @override
  String get wellNeedHelpNow => 'ഇപ്പോൾ തന്നെ സഹായം വേണോ?';

  @override
  String get wellNeedHelpNowSub =>
      'സൗജന്യവും ഉടനടിയുള്ളതുമായ പിന്തുണ, ഏത് സമയത്തും';

  @override
  String get wellMettafyDisclaimer =>
      'Mettafy ക്ഷേമത്തെ പിന്തുണയ്ക്കുന്നു. ഇത് രോഗനിർണയം നടത്തുകയോ ചികിത്സിക്കുകയോ ചെയ്യുന്നില്ല.';

  @override
  String get wellFeelNow => 'ഇപ്പോൾ എങ്ങനെ തോന്നുന്നു?';

  @override
  String wellFeelBefore(String mood) {
    return 'മുമ്പ് നിങ്ങൾ പറഞ്ഞത്: $mood.';
  }

  @override
  String wellFeelUp(String before, String after) {
    return '$before-ൽ നിന്ന് $after-ലേക്ക്.';
  }

  @override
  String get wellFeelUpBody =>
      'ഇന്ന് കുറച്ച് മിനിറ്റുകൾ ഒരു മാറ്റം കൊണ്ടുവന്നു. അത് നിങ്ങളുടേതാണ്.';

  @override
  String get wellFeelSame =>
      'നിങ്ങൾ സ്ഥിരമായി നിന്നു. തോന്നൽ എന്തായാലും, സമയം കണ്ടെത്തിയതാണ് പ്രധാനം.';

  @override
  String get wellFeelLow =>
      'സത്യസന്ധമായി പറഞ്ഞതിന് നന്ദി. ചില ദിവസങ്ങൾ ഭാരമുള്ളതാണ്, അത് നിങ്ങൾ ഒറ്റയ്ക്ക് ചുമക്കേണ്ടതില്ല.';

  @override
  String get wellFeelThanks =>
      'നന്ദി. നിങ്ങൾക്ക് എന്താണ് ഫലിക്കുന്നതെന്ന് Mettafy-ക്ക് മനസ്സിലാക്കാൻ ഇത് സഹായിക്കും.';

  @override
  String get wellNewStar => 'നിങ്ങളുടെ ആകാശത്ത് ഒരു പുതിയ നക്ഷത്രം';
}
