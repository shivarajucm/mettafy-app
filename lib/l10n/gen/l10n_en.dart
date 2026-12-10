// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class L10nEn extends L10n {
  L10nEn([String locale = 'en']) : super(locale);

  @override
  String get accountRestoreTitle => 'Restore your account?';

  @override
  String get accountRestoreBody =>
      'This account was deleted. Everything in it is kept safely and can come back now, just as you left it.';

  @override
  String get accountRestoreAction => 'Restore my account';

  @override
  String get accountRestoreNotNow => 'Not now';

  @override
  String get accountRestoreDeclined =>
      'Your account stays deleted. To have it erased for good, contact us.';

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
  String get assessScaleOftenNotAtAll => 'Not at all';

  @override
  String get assessScaleOftenRarely => 'Rarely';

  @override
  String get assessScaleOftenSometimes => 'Sometimes';

  @override
  String get assessScaleOftenOften => 'Often';

  @override
  String get assessScaleOftenMostOfTheTime => 'Most of the time';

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
      'Mood sets the tone for most days. Asking about good and harder moments together gives a fairer picture than either alone.';

  @override
  String get assessWbWhySleep =>
      'Sleep affects energy, mood and concentration. Your answers help us suggest the right wind-down activities.';

  @override
  String get assessWbWhyStress =>
      'Stress that does not switch off tends to show up in sleep and mood. This helps us see whether it is building up.';

  @override
  String get assessWbWhyConnection =>
      'Feeling connected to others is one of the strongest protectors of wellbeing.';

  @override
  String get assessInsWellbeingTitle => 'Wellbeing check';

  @override
  String get assessStemTwoWeeks => 'Over the last two weeks';

  @override
  String get assessInsWellbeingSummary =>
      'A broad look at four everyday areas: mood, sleep, stress and connection. It shows which areas are going well and which might be worth some attention, with suggestions for each.';

  @override
  String get assessInsWellbeingConcern => 'one or more areas';

  @override
  String get assessInsWellbeingWhy =>
      'This check looks across everyday areas so your plan can focus on what matters most to you right now.';

  @override
  String get assessWbQ1 =>
      'How often have you felt cheerful and in good spirits?';

  @override
  String get assessWbQ2 => 'How often have you felt low, flat or down?';

  @override
  String get assessWbQ3 =>
      'How often have you enjoyed the things you usually like doing?';

  @override
  String get assessWbQ4 =>
      'How often have you felt hopeful about the days ahead?';

  @override
  String get assessWbQ5 => 'How often have you woken up feeling rested?';

  @override
  String get assessWbQ6 =>
      'How often has it been hard to fall asleep or stay asleep?';

  @override
  String get assessWbQ7 =>
      'How often have you felt sleepy or drained during the day?';

  @override
  String get assessWbQ8 => 'How often have you kept a fairly regular bedtime?';

  @override
  String get assessWbQ9 =>
      'How often have you felt on edge or unable to switch off?';

  @override
  String get assessWbQ10 =>
      'How often have you felt able to handle what the day asked of you?';

  @override
  String get assessWbQ11 =>
      'How often have you felt irritable or short-tempered?';

  @override
  String get assessWbQ12 =>
      'How often have you had time that felt like your own?';

  @override
  String get assessWbQ13 =>
      'How often have you felt close to the people around you?';

  @override
  String get assessWbQ14 => 'How often have you felt lonely or left out?';

  @override
  String get assessWbQ15 =>
      'How often have you had someone to talk to when you needed it?';

  @override
  String get assessWbQ16 =>
      'How often have you wanted to keep to yourself more than usual?';

  @override
  String get assessInsPhq9Title => 'Mood check';

  @override
  String get assessInsPhq9Summary =>
      'Looks at how often low mood, tiredness and loss of interest have been getting in your way. It gives you a range, with an explanation, and suggestions for what to do next.';

  @override
  String get assessInsPhq9Concern => 'low mood';

  @override
  String get assessInsPhq9Why =>
      'These questions are part of a widely used mood screening. Together they show how much low mood has been affecting everyday life.';

  @override
  String get assessInsPhq9Topic1 => 'Interest or pleasure in doing things';

  @override
  String get assessInsPhq9Topic2 => 'Feeling low or without hope';

  @override
  String get assessInsPhq9Topic3 => 'Sleep: too little or too much';

  @override
  String get assessInsPhq9Topic4 => 'Tiredness or having little energy';

  @override
  String get assessInsPhq9Topic5 => 'Appetite: too little or too much';

  @override
  String get assessInsPhq9Topic6 => 'How you have been feeling about yourself';

  @override
  String get assessInsPhq9Topic7 => 'Concentrating on everyday things';

  @override
  String get assessInsPhq9Topic8 =>
      'Moving or speaking more slowly, or feeling restless';

  @override
  String get assessInsPhq9Topic9 =>
      'Thoughts of being better off not here, or of hurting yourself';

  @override
  String get assessInsGad7Title => 'Anxiety check';

  @override
  String get assessInsGad7Summary =>
      'Looks at how often worry, nervousness and feeling on edge have been getting in your way. It gives you a range, with an explanation, and suggestions for what to do next.';

  @override
  String get assessInsGad7Concern => 'worry and nervousness';

  @override
  String get assessInsGad7Why =>
      'These questions are part of a widely used anxiety screening. They show how much worry has been affecting everyday life.';

  @override
  String get assessInsGad7Topic1 => 'Feeling nervous or on edge';

  @override
  String get assessInsGad7Topic2 => 'Being able to stop or control worrying';

  @override
  String get assessInsGad7Topic3 => 'Worrying about many different things';

  @override
  String get assessInsGad7Topic4 => 'Trouble relaxing';

  @override
  String get assessInsGad7Topic5 =>
      'Feeling so restless it is hard to sit still';

  @override
  String get assessInsGad7Topic6 => 'Becoming easily annoyed or irritable';

  @override
  String get assessInsGad7Topic7 =>
      'Feeling as if something awful might happen';

  @override
  String get assessInsPss10Title => 'Stress check';

  @override
  String get assessStemLastMonth => 'In the last month';

  @override
  String get assessInsPss10Summary =>
      'Looks at how unpredictable, uncontrollable and overloaded life has felt lately. It measures perceived stress, not an illness.';

  @override
  String get assessInsPss10Concern => 'stress';

  @override
  String get assessInsPss10Why =>
      'These questions measure how stressful life has felt to you, which is different from how much is going on.';

  @override
  String get assessInsPss10Topic1 => 'Being upset by something unexpected';

  @override
  String get assessInsPss10Topic2 =>
      'Feeling unable to control important things';

  @override
  String get assessInsPss10Topic3 => 'Feeling nervous and stressed';

  @override
  String get assessInsPss10Topic4 =>
      'Feeling confident handling personal problems';

  @override
  String get assessInsPss10Topic5 => 'Feeling things were going your way';

  @override
  String get assessInsPss10Topic6 => 'Feeling unable to cope with everything';

  @override
  String get assessInsPss10Topic7 => 'Being able to control irritations';

  @override
  String get assessInsPss10Topic8 => 'Feeling on top of things';

  @override
  String get assessInsPss10Topic9 =>
      'Being angered by things outside your control';

  @override
  String get assessInsPss10Topic10 => 'Difficulties piling up too high';

  @override
  String get assessInsIsiTitle => 'Sleep check';

  @override
  String get assessInsIsiSummary =>
      'Looks at falling asleep, staying asleep, waking early and how sleep affects your days. It gives you a range and suggestions for better nights.';

  @override
  String get assessInsIsiConcern => 'sleep difficulties';

  @override
  String get assessInsIsiWhy =>
      'These questions are part of a widely used sleep screening. They show how much sleep has been affecting your days.';

  @override
  String get assessInsIsiTopic1 => 'Difficulty falling asleep';

  @override
  String get assessInsIsiTopic2 => 'Difficulty staying asleep';

  @override
  String get assessInsIsiTopic3 => 'Waking up too early';

  @override
  String get assessInsIsiTopic4 => 'Satisfaction with your current sleep';

  @override
  String get assessInsIsiTopic5 =>
      'How noticeable sleep problems are to others';

  @override
  String get assessInsIsiTopic6 => 'Worry or distress about your sleep';

  @override
  String get assessInsIsiTopic7 =>
      'How sleep affects your day-to-day functioning';

  @override
  String get assessInsBrsTitle => 'Resilience check';

  @override
  String get assessStemInGeneral => 'Thinking about yourself in general';

  @override
  String get assessInsBrsSummary =>
      'Looks at how you tend to bounce back after hard times. It describes a strength you can build, not a weakness.';

  @override
  String get assessInsBrsConcern => 'bouncing back from hard times';

  @override
  String get assessInsBrsWhy =>
      'Knowing how you usually recover from setbacks helps us suggest practices that build on what already works.';

  @override
  String get assessInsBrsTopic1 => 'Bouncing back quickly after hard times';

  @override
  String get assessInsBrsTopic2 =>
      'Having a hard time getting through stressful events';

  @override
  String get assessInsBrsTopic3 => 'Recovering from a stressful event';

  @override
  String get assessInsBrsTopic4 =>
      'Finding it hard to snap back when something bad happens';

  @override
  String get assessInsBrsTopic5 => 'Coming through difficult times';

  @override
  String get assessInsBrsTopic6 => 'Taking a long time to get over setbacks';

  @override
  String get assessInsUcla3Title => 'Loneliness check';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary =>
      'Three short questions about feeling connected to others. Loneliness is common and it can change.';

  @override
  String get assessInsUcla3Concern => 'feeling disconnected';

  @override
  String get assessInsUcla3Why =>
      'Feeling disconnected affects sleep, mood and stress. Three questions are enough to see whether it is worth attention.';

  @override
  String get assessInsUcla3Topic1 => 'Lacking companionship';

  @override
  String get assessInsUcla3Topic2 => 'Feeling left out';

  @override
  String get assessInsUcla3Topic3 => 'Feeling isolated from others';

  @override
  String get assessInsWho5Title => 'Wellbeing index';

  @override
  String get assessInsWho5ShortTitle => 'Wellbeing index';

  @override
  String get assessInsWho5Summary =>
      'Five short questions about positive wellbeing: mood, calm, energy, rest and interest. Higher answers mean better wellbeing.';

  @override
  String get assessInsWho5Concern => 'low wellbeing';

  @override
  String get assessInsWho5Why =>
      'This is a brief, widely used measure of positive wellbeing.';

  @override
  String get assessInsWho5Topic1 => 'Feeling cheerful and in good spirits';

  @override
  String get assessInsWho5Topic2 => 'Feeling calm and relaxed';

  @override
  String get assessInsWho5Topic3 => 'Feeling active and vigorous';

  @override
  String get assessInsWho5Topic4 => 'Waking up fresh and rested';

  @override
  String get assessInsWho5Topic5 =>
      'Daily life filled with things that interest you';

  @override
  String get assessInsAsrsTitle => 'Attention check';

  @override
  String get assessInsAsrsSummary =>
      'Looks at attention and restlessness in everyday life.';

  @override
  String get assessInsAsrsConcern => 'attention';

  @override
  String get assessInsPcptsd5Title => 'Trauma-related check';

  @override
  String get assessInsPcptsd5Summary =>
      'Looks at how a difficult past experience may still be affecting you.';

  @override
  String get assessInsPcptsd5Concern => 'a difficult experience';

  @override
  String get assessInsMdqTitle => 'Mood swings check';

  @override
  String get assessInsMdqSummary =>
      'Looks at periods of unusually high energy or mood.';

  @override
  String get assessInsMdqConcern => 'mood swings';

  @override
  String get assessAreaWellbeing => 'Wellbeing';

  @override
  String get assessAreaMood => 'Mood';

  @override
  String get assessAreaAnxiety => 'Anxiety';

  @override
  String get assessAreaStress => 'Stress';

  @override
  String get assessAreaSleep => 'Sleep';

  @override
  String get assessAreaResilience => 'Resilience';

  @override
  String get assessAreaLoneliness => 'Loneliness';

  @override
  String get assessAreaFocused => 'Focused';

  @override
  String get assessDomainMood => 'Mood';

  @override
  String get assessDomainSleep => 'Sleep';

  @override
  String get assessDomainStress => 'Stress';

  @override
  String get assessDomainConnection => 'Connection';

  @override
  String get assessTimeframeTwoWeeks => 'Past two weeks';

  @override
  String get assessTimeframeMonth => 'Past month';

  @override
  String get assessTimeframeSixMonths => 'Past six months';

  @override
  String get assessTimeframeGeneral => 'In general';

  @override
  String get assessTimeframeEver => 'Ever';

  @override
  String get assessBandTypical => 'Typical';

  @override
  String get assessBandSomewhatElevated => 'Somewhat elevated';

  @override
  String get assessBandElevated => 'Elevated';

  @override
  String get assessBandTypicalLower => 'typical';

  @override
  String get assessBandSomewhatElevatedLower => 'somewhat elevated';

  @override
  String get assessBandElevatedLower => 'elevated';

  @override
  String assessBandSentence(String band) {
    return 'Your result sits in the $band part of the range';
  }

  @override
  String get assessWhenTwoWeeks => 'the past two weeks';

  @override
  String get assessWhenMonth => 'the past month';

  @override
  String get assessWhenGeneral => 'how things are in general';

  @override
  String assessNotDiagnosisNote(String when) {
    return 'This is a screening result, not a diagnosis. It reflects your answers about $when and can change.';
  }

  @override
  String get assessStepTalkTitle => 'Talk it through';

  @override
  String get assessStepTalkDetail => 'With your AI companion, now';

  @override
  String get assessStepProTitle => 'Consider talking to a professional';

  @override
  String get assessStepProDetail => 'See who has time this week';

  @override
  String get assessStepRemindTitle => 'Check again in two weeks';

  @override
  String get assessStepRemindDetail => 'We will remind you once, quietly';

  @override
  String get assessStepGentlerTitle => 'A gentler routine this week';

  @override
  String get assessStepGentlerDetail =>
      'Shorter sessions, chosen for low-energy days';

  @override
  String get assessStepRoutineTitle => 'Carry on with your routine';

  @override
  String get assessStepRoutineReady => 'Your plan for today is ready';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return 'Today: $done of $total done';
  }

  @override
  String get assessIncompleteHeadline => 'This check is not finished yet';

  @override
  String assessIncompleteBody(int answered, int total) {
    return 'You have answered $answered of $total questions. We do not show a result from partial answers, because it could be misleading.';
  }

  @override
  String get assessIncompleteNextLabel => 'Your options';

  @override
  String assessResumeFromQuestion(int number) {
    return 'Resume from question $number';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'About $count minutes left',
      one: 'About one minute left',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => 'Start again';

  @override
  String get assessStartAgainFresh => 'Begin from the first question';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Clears your $count saved answers',
      one: 'Clears your one saved answer',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline => 'Your answers are in a typical range';

  @override
  String get assessTypicalBody =>
      'Compared with most people who take this check, your answers do not point to a particular concern right now. If things change, you can retake it at any time.';

  @override
  String get assessNextKeepGoing => 'Keep it going';

  @override
  String get assessMildHeadline =>
      'Your answers are in a somewhat elevated range';

  @override
  String assessMildBody(String concern, String when) {
    return 'Some answers suggest $concern has been getting in the way at times over $when. It is worth keeping an eye on, and small changes often help. A screening cannot tell you why.';
  }

  @override
  String get assessNextWhatYouCanDo => 'What you can do next';

  @override
  String get assessElevatedHeadline => 'Your answers are in an elevated range';

  @override
  String assessElevatedBody(String concern, String when) {
    return 'Several answers suggest $concern has been getting in the way over $when. That is worth paying attention to, and it is common. A screening cannot tell you why.';
  }

  @override
  String get assessReviewHeadline => 'A professional review is recommended';

  @override
  String get assessReviewBody =>
      'Some of your answers suggest it would help to talk with a qualified professional soon. This is not a diagnosis. It is a prompt to have a proper conversation with someone trained to help.';

  @override
  String get assessNextMeantime => 'In the meantime';

  @override
  String get assessStepBreathingResetTitle => 'A three-minute breathing reset';

  @override
  String get assessStepBreathingResetDetail => 'For right now';

  @override
  String get assessStepSleepTitle => 'Sleep support';

  @override
  String get assessStepSleepDetail =>
      'Wind-down audio and gentle sleep routines';

  @override
  String get assessStepStressTitle => 'Breathing for stress';

  @override
  String get assessStepStressDetail =>
      'Short practices that help you switch off';

  @override
  String get assessStepTakeMoodCheck => 'Take the mood check';

  @override
  String get assessStepTakeSleepCheck => 'Take the sleep check';

  @override
  String get assessStepTakeStressCheck => 'Take the stress check';

  @override
  String get assessStepTakeLonelinessCheck => 'Take the loneliness check';

  @override
  String assessStepTakeCheckWhy(String area) {
    return 'Suggested because $area stood out';
  }

  @override
  String get assessAreasReviewBody =>
      'Several areas stand out at once. A qualified professional can help you make sense of it. This is not a diagnosis. It is a prompt to have a proper conversation with someone trained to help.';

  @override
  String get assessAreasTypicalBody =>
      'Across mood, sleep, stress and connection, your answers do not point to a particular concern right now. If things change, you can retake it at any time.';

  @override
  String get assessAreasOneHeadline => 'Most areas sit in a typical range';

  @override
  String assessAreasOneBody(String area) {
    return '$area stands out as the one worth some attention. A screening cannot tell you why, and things like this often change.';
  }

  @override
  String get assessAreasSomeHeadline => 'A few areas could use some attention';

  @override
  String assessAreasSomeBody(String areas) {
    return '$areas stand out. That is common, and small changes in one often help the others. A screening cannot tell you why.';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first and $last';
  }

  @override
  String get assessListSeparator => ', ';

  @override
  String get assessBadgeCompleted => 'Completed';

  @override
  String get assessBadgeIncomplete => 'Incomplete';

  @override
  String get assessBadgeReview => 'Review suggested';

  @override
  String get assessErrorOffline =>
      'You\'re offline or the server can\'t be reached.';

  @override
  String get assessErrorNoSession => 'This check is no longer in progress.';

  @override
  String get assessToday => 'Today';

  @override
  String get assessYesterday => 'Yesterday';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks ago',
      one: '1 week ago',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months ago',
      one: '1 month ago',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions',
      one: '1 question',
    );
    return '$_temp0 · $minutes min';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions',
      one: '1 question',
    );
    return '$_temp0 · about $minutes min';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions',
      one: '1 question',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => 'In progress';

  @override
  String get assessStatusNotStarted => 'Not started';

  @override
  String get assessNotDiagnosisShort => 'A screening result, not a diagnosis.';

  @override
  String get assessOfflineTitle => 'You are offline';

  @override
  String get assessOfflineBody =>
      'Your answers are saved on this device and sync when you are back online.';

  @override
  String get assessRetry => 'Retry';

  @override
  String assessAnsweredOf(int done, int total) {
    return '$done of $total answered';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return '$done of $total answered · your answers are saved for 7 days';
  }

  @override
  String get assessResume => 'Resume';

  @override
  String assessResumeCheck(String check) {
    return 'Resume $check';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return 'Suggested: $check. $reason';
  }

  @override
  String get assessSuggestedNext => 'SUGGESTED NEXT';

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
      'Attention, trauma-related and other focused screenings open after a first conversation with a professional.';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area: not enough answers to say';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area: $band';
  }

  @override
  String get assessDomainNotEnough => 'Not enough answers';

  @override
  String get assessScreeningResultEyebrow => 'SCREENING RESULT';

  @override
  String get assessReviewCardTitle => 'Talk to a professional soon';

  @override
  String get assessReviewCardBody =>
      'You can share this result when you book, so you do not have to explain it from the start.';

  @override
  String get assessFindProfessional => 'Find a professional';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return 'If you feel unsafe right now, contact local emergency services (112) or $crisisLine.';
  }

  @override
  String get assessGetHelpNow => 'Get help now';

  @override
  String get assessRemindToast => 'We will remind you once, in two weeks';

  @override
  String get assessStartAgainTitle => 'Start again?';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Your $count saved answers will be cleared. This cannot be undone.',
      one: 'Your one saved answer will be cleared. This cannot be undone.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => 'Keep my answers';

  @override
  String assessSharedWith(String name) {
    return 'Shared with $name';
  }

  @override
  String get assessSharedBody =>
      'They see this result, its date and version. Not your raw answers.';

  @override
  String get assessStop => 'Stop';

  @override
  String get assessStopSharing => 'Stop sharing';

  @override
  String get assessSharingStopped => 'Sharing stopped';

  @override
  String get assessHowWorkedOut => 'How this is worked out';

  @override
  String get assessHowWorkedOutBody =>
      'Each answer has a fixed value. We add them up using tested scoring rules, never AI, and place the total in one of three ranges. The same answers always give the same result.';

  @override
  String get assessHowCheck => 'Check';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check ($code)';
  }

  @override
  String get assessHowInstrumentVersion => 'Instrument version';

  @override
  String get assessHowScoringVersion => 'Scoring version';

  @override
  String get assessHowWordingVersion => 'Wording version';

  @override
  String get assessHowYourTotal => 'Your total';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score (possible $min to $max)';
  }

  @override
  String get assessHowYourScore => 'Your score';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return '$score average (possible $min to $max)';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent% (total $score of $max)';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return '$score of $max screening questions met';
  }

  @override
  String get assessHowSource => 'Source';

  @override
  String get assessHowSkipped => 'Skipped';

  @override
  String get assessHowCompleted => 'Completed';

  @override
  String get assessHowWorkedOutNote =>
      'A total on its own is never used to diagnose or to decide treatment. Only a qualified professional can do that, with a proper conversation.';

  @override
  String get assessShareTitle => 'Share or download';

  @override
  String assessShareWith(String name) {
    return 'Share with $name';
  }

  @override
  String get assessYourProfessional => 'your professional';

  @override
  String get assessShareBeforeConsultation => 'Before your next consultation';

  @override
  String assessShareAgreeSemantic(String name) {
    return 'I agree to share this result, its date and version with $name';
  }

  @override
  String assessShareAgree(String name) {
    return 'I agree to share this result, its date and version with $name. I can stop sharing at any time.';
  }

  @override
  String get assessShareResult => 'Share result';

  @override
  String assessShareAlready(String name) {
    return 'This result is shared with $name.';
  }

  @override
  String get assessDownloadSummary => 'Download a summary (PDF)';

  @override
  String get assessSummarySaved => 'Summary saved to your downloads';

  @override
  String get assessShareNote =>
      'Your raw answers are never shared. A summary includes the check, date, version and range, with the screening note.';

  @override
  String get assessWhyTitle => 'Why we ask this';

  @override
  String assessWhyTopic(String topic) {
    return 'This question is about $topic.';
  }

  @override
  String get assessWhyPrivacy =>
      'Your answers are private to you unless you choose to share them. You can pause at any time.';

  @override
  String get assessGotIt => 'Got it';

  @override
  String get assessLockedTitle => 'This is not available to you yet';

  @override
  String get assessLockedBody =>
      'Focused screenings open after a first conversation with a professional, so someone can go through the result with you.';

  @override
  String get assessBackToAssessments => 'Back to assessments';

  @override
  String get assessNotFoundTitle => 'We could not find this check';

  @override
  String get assessNotFoundBody =>
      'It may have been renamed or retired. Your saved answers and results are safe.';

  @override
  String get assessFirstResult => 'Your first result for this check.';

  @override
  String assessLastTime(String date, String band) {
    return 'Last time, $date: $band.';
  }

  @override
  String get assessHistoryLink => 'History';

  @override
  String get assessConsentScreening =>
      'I understand this is a screening, not a diagnosis';

  @override
  String get assessConsentRequired => 'Needed to continue';

  @override
  String get assessConsentProcess => 'Process my answers to show my result';

  @override
  String assessConsentShare(String name) {
    return 'Share this result with $name';
  }

  @override
  String get assessConsentShareDetail =>
      'Optional · before your next consultation';

  @override
  String get assessScreeningEyebrow => 'SCREENING';

  @override
  String assessAboutMinutes(int minutes) {
    return 'About $minutes min';
  }

  @override
  String get assessSkipAnyQuestion => 'Skip any question';

  @override
  String get assessBoundaryNote =>
      'A screening result is not a diagnosis. Only a qualified professional can diagnose or recommend treatment.';

  @override
  String get assessExpectPrivate =>
      'Private to you. Nobody sees your answers unless you choose to share a result.';

  @override
  String get assessExpectPause =>
      'Pause at any time. Answers are saved for 7 days, on any device.';

  @override
  String get assessExpectOnScreen =>
      'Your result appears on screen, never in a notification.';

  @override
  String get assessBeforeYouStart => 'Before you start';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title. $detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return 'Questions come from $code, used under licence and reviewed by our clinical team.';
  }

  @override
  String get assessSourceOwn =>
      'Questions were written in plain language by the Mettafy clinical team.';

  @override
  String get assessStartCheck => 'Start the check';

  @override
  String get assessTickToContinue => 'Tick the first two boxes to continue.';

  @override
  String get assessHistoryNote =>
      'Results are compared only with your own earlier results from the same check. You can delete any of them.';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · version $version';
  }

  @override
  String get assessDeleteTitle => 'Delete this result?';

  @override
  String assessDeleteBody(String check, String date) {
    return 'Your $check from $date will be removed from your history and from anything you have shared. This cannot be undone.';
  }

  @override
  String get assessKeepIt => 'Keep it';

  @override
  String get assessDelete => 'Delete';

  @override
  String get assessResultDeleted => 'Result deleted';

  @override
  String get assessFilterAll => 'All';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge. Long press to delete.';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return 'Delete $check from $date';
  }

  @override
  String get assessNoResultsTitle => 'No results yet';

  @override
  String get assessNoResultsBody =>
      'After your first check, results appear here so you can see how things change over time.';

  @override
  String get assessTakeWellbeingCheck => 'Take the wellbeing check';

  @override
  String assessNoResultYetBody(String check) {
    return 'After your first $check, your result appears here so you can see how things change over time.';
  }

  @override
  String assessTakeCheck(String check) {
    return 'Take the $check';
  }

  @override
  String get assessNewerInProgress => 'A newer check is in progress';

  @override
  String assessQuestionOf(int number, int total) {
    return 'Question $number of $total';
  }

  @override
  String get assessPause => 'Pause';

  @override
  String assessQuestionAbout(String topic) {
    return 'About: $topic';
  }

  @override
  String get assessAnswerGroup => 'Answer';

  @override
  String get assessSkipQuestion => 'Skip this question';

  @override
  String get assessWhyAsked => 'Why am I being asked this?';

  @override
  String get assessPreviousQuestion => 'Previous question';

  @override
  String get assessPauseTitle => 'Pause here?';

  @override
  String get assessPauseNothingSaved =>
      'Nothing is saved yet. You can start whenever you like.';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Your $count answers are saved for 7 days. You can pick up from question $question on any device.',
      one:
          'Your one answer is saved for 7 days. You can pick up from question $question on any device.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => 'Keep going';

  @override
  String get assessLeave => 'Leave';

  @override
  String get assessSaveAndExit => 'Save and exit';

  @override
  String get assessDiscardAnswers => 'Discard my answers';

  @override
  String get assessExpiredTitle => 'Signed out to keep things private';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'You were away for a while. Your $count answers are saved, and you will come straight back to question $question.',
      one:
          'You were away for a while. Your one answer is saved, and you will come straight back to question $question.',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => 'Log in again';

  @override
  String get assessNotNow => 'Not now';

  @override
  String get assessSafetyTitle => 'Thank you for telling us';

  @override
  String get assessSafetyBody =>
      'One of your answers says you have had thoughts of not being here, or of hurting yourself. That is a lot to carry, and you do not have to carry it alone. Talking to someone can help, right now.';

  @override
  String get assessSafetyTalkNow => 'Talk to someone now';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return 'Free and confidential · $crisisLine';
  }

  @override
  String get assessSafetyBookPro => 'Book a professional';

  @override
  String get assessSafetyDanger =>
      'If you are in immediate danger, contact local emergency services (112).';

  @override
  String get assessSafetyPrivacy =>
      'Your answer stays with this check so your result can suggest the right next step. It is not shared unless you choose.';

  @override
  String get assessSafetyGetSupport => 'Get support now';

  @override
  String get assessSafetyContinue => 'Continue the check';

  @override
  String get assessProcessingLabel => 'Working out your result';

  @override
  String get assessProcessingOfflineTitle => 'Your answers are saved';

  @override
  String get assessProcessingTitle => 'Looking at your answers';

  @override
  String get assessProcessingOfflineBody =>
      'You are offline. We will work out your result as soon as you are back online. It appears here and never in a notification.';

  @override
  String get assessProcessingBody =>
      'A few seconds. Your result appears here and never in a notification.';

  @override
  String get assessTryAgain => 'Try again';

  @override
  String get assessShowResult => 'Show result';

  @override
  String get assessPreviewTitle => 'Preview assessment states';

  @override
  String get assessPreviewTypical => 'Result · typical range';

  @override
  String get assessPreviewMild => 'Result · somewhat elevated';

  @override
  String get assessPreviewElevated => 'Result · elevated';

  @override
  String get assessPreviewIncomplete => 'Result · incomplete';

  @override
  String get assessPreviewReview => 'Result · professional review';

  @override
  String get assessPreviewSafety => 'Question · safety response';

  @override
  String get assessPreviewSafetyDetail => 'Supportive interstitial';

  @override
  String get assessPreviewExpired => 'Question · session expired';

  @override
  String get assessPreviewProcessing => 'Processing';

  @override
  String get assessPreviewLocked => 'Focused screening · locked';

  @override
  String get assessPreviewLockedDetail => 'Permission denied';

  @override
  String get assessCentreIntro =>
      'Short screenings that show where you are today. They are never a diagnosis.';

  @override
  String get assessByArea => 'BY AREA';

  @override
  String get assessTitle => 'Assess';

  @override
  String get assessHistoryTitle => 'Assessment history';

  @override
  String assessSavedToast(int question) {
    return 'Saved. Pick up from question $question any time.';
  }

  @override
  String get assessLeaveTitle => 'Leave without saving?';

  @override
  String get assessLeaveBody =>
      'Your answers to this check will be cleared. This cannot be undone.';

  @override
  String get assessDiscardAndLeave => 'Discard and leave';

  @override
  String assessSignedInToast(int question) {
    return 'Signed in. You are back at question $question.';
  }

  @override
  String get assessSeeMyResult => 'See my result';

  @override
  String get assessNext => 'Next';

  @override
  String get assessByAreaHeader => 'By area';

  @override
  String get assessAssessments => 'Assessments';

  @override
  String get assessLatestResults => 'Latest results';

  @override
  String get assessSeeAll => 'See all';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge';
  }

  @override
  String get assessBoundaryTitle => 'Screening, not diagnosis';

  @override
  String get assessBoundaryScoring =>
      'Results are worked out by fixed, tested scoring rules, never by AI, and compared only with your own earlier results.';

  @override
  String get assessFocusedScreenings => 'Focused screenings';

  @override
  String get assessAfterFirstConversation => 'After a first conversation';

  @override
  String get assessTakeItAgain => 'Take it again';

  @override
  String get assessHistoryVersionsNote =>
      'A screening result, not a diagnosis. Versions show which approved wording and scoring were used.';

  @override
  String get assessResultCrumb => 'Result';

  @override
  String assessResultEyebrow(String date) {
    return 'Screening result · $date';
  }

  @override
  String get assessResultFooter =>
      'Mettafy supports wellbeing. It does not diagnose.';

  @override
  String get assessMeansTitle => 'What it means';

  @override
  String get assessMeans1 =>
      'Where your answers sit compared with most people who take this check.';

  @override
  String assessMeans2(String when) {
    return 'How things have been over $when.';
  }

  @override
  String get assessMeans3 => 'A starting point for choosing what might help.';

  @override
  String get assessNotMeansTitle => 'What it does not mean';

  @override
  String get assessNotMeans1 =>
      'It is not a diagnosis. Only a qualified professional can diagnose.';

  @override
  String get assessNotMeans2 => 'It cannot tell you why you feel this way.';

  @override
  String get assessNotMeans3 =>
      'It is not fixed. Results often change, and you can retake it.';

  @override
  String get assessShareCardBody =>
      'So you do not have to explain it from the start. Only with your consent, and you can stop at any time.';

  @override
  String assessChangeBetter(String date) {
    return 'Better than on $date: a change big enough to matter.';
  }

  @override
  String assessChangeWorse(String date) {
    return 'Harder than on $date: a change big enough to matter.';
  }

  @override
  String assessChangeSame(String date) {
    return 'About the same as on $date. Small ups and downs are normal.';
  }

  @override
  String assessRecheckOn(String date) {
    return 'A good time to check again: $date.';
  }

  @override
  String get assessSuggestStart =>
      'Suggested because it is the quickest way to see where to start.';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return 'Suggested because $area stood out in your wellbeing check on $date.';
  }

  @override
  String assessSuggestRecheck(String date) {
    return 'Suggested because it is time to see how things have moved since your check on $date.';
  }

  @override
  String get assessInsDailyLifeTopic =>
      'How difficult these problems have made work, home life or getting along with others';

  @override
  String get assessHowDailyLife => 'Effect on daily life';

  @override
  String get assessTrendTitle => 'Your results over time';

  @override
  String get assessTrendHigherBetter => 'Higher is better.';

  @override
  String get assessTrendHigherHarder => 'Higher means things have been harder.';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return '$count results from $from to $to. Latest: $value.';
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
  String get billPayOnWeb => 'Pay on the web for now.';

  @override
  String get billCheckoutLoadFailed =>
      'Razorpay\'s checkout couldn\'t load. Check your connection and try again.';

  @override
  String get billCrisisAlwaysFree => 'Crisis help is always free.';

  @override
  String get billFewerThan20 => 'fewer than 20';

  @override
  String get billDemoPaymentLabel => 'Demo payment — no money moves';

  @override
  String billDemoBody(String amount) {
    return 'Payments are in demo mode, so nothing is charged. Choose how this payment of $amount should end.';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return 'Payments are in demo mode, so nothing is charged. Choose how this payment of $amount for $description should end.';
  }

  @override
  String get billDemoSucceeds => 'Payment succeeds';

  @override
  String get billDemoPending => 'Payment is still being confirmed';

  @override
  String get billDemoFails => 'Payment fails';

  @override
  String get billWelcomePro => 'Welcome to Mettafy Pro. Thank you.';

  @override
  String get billPendingTitle => 'Payment is being confirmed';

  @override
  String get billPendingBody =>
      'This can take up to a minute. Your plan starts as soon as the payment is confirmed. If money left your account and nothing changes within an hour, it is returned automatically.';

  @override
  String get billLater => 'Later';

  @override
  String get billCheckAgain => 'Check again';

  @override
  String get billPaymentFailed =>
      'The payment did not go through. You have not been charged.';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle => 'Long-term insights come with Mettafy Pro';

  @override
  String get billUpgradeBody =>
      'The 3-month view and quarterly report come with Mettafy Pro. Week and month stay free.';

  @override
  String get billUpgradeBack => 'Show the last month';

  @override
  String get billSeeMettafyPro => 'See Mettafy Pro';

  @override
  String billSaveWithPro(String amount) {
    return 'Save $amount with Pro';
  }

  @override
  String billPlanCardPro(int pct) {
    return '$pct% off every consultation';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return '$pct% off every consultation · Paid until $date';
  }

  @override
  String get billGetMettafyPro => 'Get Mettafy Pro';

  @override
  String billPlanCardFree(int pct) {
    return '$pct% off consultations and 3-month insights';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return '$pct% off consultations and 3-month insights · from $price/month';
  }

  @override
  String billConsultNote(int pct) {
    return 'Pro members save $pct% on every consultation.';
  }

  @override
  String get billSeePro => 'See Pro';

  @override
  String billSavingsNote(String amount) {
    return 'With Pro you’d have saved $amount on your consultations this year.';
  }

  @override
  String get billOfferOptedOut =>
      'We won’t show offers again. Pro is always in Settings → Subscription.';

  @override
  String billOfferTitle(int pct) {
    return 'Save $pct% on every consultation';
  }

  @override
  String billOfferBody(int pct) {
    return 'Mettafy Pro takes $pct% off every booking and unlocks 3-month insights. Your professional still earns their full fee.';
  }

  @override
  String get billMonthly => 'Monthly';

  @override
  String get billAnnual => 'Annual';

  @override
  String billPriceMonth(String price) {
    return '$price a month';
  }

  @override
  String billPriceYear(String price) {
    return '$price a year';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return '$price a year · $monthly/month';
  }

  @override
  String billSavePercent(int pct) {
    return 'Save $pct%';
  }

  @override
  String get billGetPro => 'Get Pro';

  @override
  String get billNotNow => 'Not now';

  @override
  String get billDontShowOffers => 'Don’t show offers';

  @override
  String get billCrisisFreeAnyPlan =>
      'Crisis help is always free, on any plan.';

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
  String get capQuestionToday => 'How has today been for you?';

  @override
  String get capQuestionLookingForward =>
      'What is one thing you are looking forward to?';

  @override
  String get capVoiceCheckInTitle => 'Voice check-in';

  @override
  String get capVideoConfirmTitle => 'Record video as well?';

  @override
  String get capVideoConfirmBody =>
      'Video is used for this session only and never analysed for emotion. It is deleted once processed unless you chose to keep recordings. You can turn the camera off at any point.';

  @override
  String get capVideoConfirmTurnOn => 'Turn on video';

  @override
  String get capNotNow => 'Not now';

  @override
  String get capMicrophone => 'Microphone';

  @override
  String get capMicrophoneHint => 'Say a few words';

  @override
  String get capMicGood => 'We can hear you';

  @override
  String get capMicCheck => 'Too quiet';

  @override
  String get capCamera => 'Camera';

  @override
  String get capCameraHint => 'Optional for this check-in';

  @override
  String get capCameraGood => 'Working';

  @override
  String get capCameraCheck => 'Not found';

  @override
  String get capQualityChecks => 'Quality checks';

  @override
  String get capCheckAgain => 'Check again';

  @override
  String get capQualityNote =>
      'A quiet room and steady light help. Nothing is recorded during this check, and none of these will stop you carrying on.';

  @override
  String get capStartWithVoice => 'Start with voice';

  @override
  String get capUseVideo => 'Use video as well';

  @override
  String get capStepDeviceCheck => 'Device check';

  @override
  String get capDeviceCheckTitle => 'Let’s check your microphone and camera';

  @override
  String get capDiscardTitle => 'Stop and discard?';

  @override
  String get capDiscardBody =>
      'Nothing from this check-in is kept. You can try again whenever you like, or use a questionnaire.';

  @override
  String get capDiscardConfirm => 'Stop and discard';

  @override
  String get capKeepRecording => 'Keep recording';

  @override
  String get capRecordingDiscarded => 'Recording discarded';

  @override
  String get capNoiseHint =>
      'It is a little noisy. Carry on, or move somewhere quieter.';

  @override
  String get capFramingHint =>
      'Move a little to the centre so your face is inside the outline.';

  @override
  String get capCameraOff => 'Turn camera off and continue with voice';

  @override
  String get capStartAgain => 'Start again';

  @override
  String get capFinishRecording => 'Finish recording';

  @override
  String get capFinishQuestion => 'Finish this question';

  @override
  String get capResumeRecording => 'Resume recording';

  @override
  String get capPauseRecording => 'Pause recording';

  @override
  String capQuestionOf(int index, int total) {
    return 'Question $index of $total';
  }

  @override
  String get capRecordingTime => 'Recording time';

  @override
  String get capCameraPreviewCaption =>
      'Camera preview. Keep your face inside the outline';

  @override
  String get capTalkHint =>
      'Talk for about a minute. There is no right answer.';

  @override
  String get capProcessing => 'Processing';

  @override
  String get capListeningBack => 'Listening back';

  @override
  String get capProcessingKeep =>
      'About 20 seconds. You chose to keep the recording, so it stays for 7 days.';

  @override
  String get capProcessingDelete =>
      'About 20 seconds. Your recording is deleted the moment this finishes.';

  @override
  String get capSaveFailed => 'We could not save this check-in';

  @override
  String get capSimulatedNote =>
      'Recording is simulated in this version: no sound or video leaves your device yet.';

  @override
  String get capBackToAssessments => 'Back to assessments';

  @override
  String get capBadgeOptional => 'Optional';

  @override
  String get capBadgeExperimental => 'Experimental';

  @override
  String get capExplainLooksAtLead => 'What it looks at.';

  @override
  String get capExplainLooksAtBody =>
      'The pace, pauses and energy of your voice, compared only with your own earlier recordings.';

  @override
  String get capExplainNeverLead => 'What it never does.';

  @override
  String get capExplainNeverBody =>
      'It does not read emotions from your face, and it never gives a probability or a diagnosis of anything.';

  @override
  String get capExplainRecordingLead => 'What happens to the recording.';

  @override
  String get capExplainRecordingBody =>
      'It is deleted as soon as it has been processed, unless you choose to keep it.';

  @override
  String get capConsentVoice => 'Record my voice for this check-in';

  @override
  String get capConsentVoiceHint => 'Needed to continue';

  @override
  String get capConsentVideo => 'Record video as well';

  @override
  String get capConsentVideoHint =>
      'Optional. Used for the session only, never analysed for emotion.';

  @override
  String get capConsentKeep => 'Keep the recording afterwards';

  @override
  String get capConsentKeepOn =>
      'On: kept for 7 days, then deleted. Delete it sooner any time.';

  @override
  String get capConsentKeepOff => 'Off: deleted as soon as it is processed';

  @override
  String capConsentShare(String name) {
    return 'Share the summary with $name';
  }

  @override
  String get capConsentShareGeneric =>
      'Share the summary with your professional';

  @override
  String get capConsentShareOn =>
      'On: they see the summary, never the recording';

  @override
  String get capConsentShareOff => 'Off: only you can see it';

  @override
  String capNotSaved(String error) {
    return 'Not saved: $error';
  }

  @override
  String get capPrivacyNote =>
      'Recordings are encrypted, never used for advertising, and never shared with a professional unless you turn that on.';

  @override
  String capStepTitle(int step, int total, String label) {
    return 'Step $step of $total · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get capChecking => 'Checking…';

  @override
  String get capCameraPreview => 'Camera preview';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title: $status';
  }

  @override
  String get capLight => 'Light';

  @override
  String get capLightGood => 'Steady light on your face';

  @override
  String get capLightFix => 'A little dim. Face a window or a lamp if you can.';

  @override
  String get capNoise => 'Background noise';

  @override
  String get capNoiseGood => 'Quiet enough';

  @override
  String get capNoiseFix =>
      'Some noise. A quieter spot helps, but you can carry on.';

  @override
  String get capFraming => 'Framing';

  @override
  String get capFramingGood => 'Face inside the outline';

  @override
  String get capFramingFix => 'Move a little to the centre.';

  @override
  String capRecordingClock(String time) {
    return 'Recording · $time';
  }

  @override
  String capPausedClock(String time) {
    return 'Paused · $time';
  }

  @override
  String get capDismiss => 'Dismiss';

  @override
  String get capLoadFailed => 'We could not load this check-in';

  @override
  String get capCheckConnection => 'Check your connection and try again.';

  @override
  String get capEmptyTitle => 'No check-ins yet';

  @override
  String get capEmptyBody =>
      'Voice check-ins are optional. When you do one, its summary appears here.';

  @override
  String get capEmptyAction => 'Start a check-in';

  @override
  String get capNoticedEyebrow => 'What we noticed';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label: $value. $explain';
  }

  @override
  String get capMeaningEyebrow => 'What that can mean';

  @override
  String get capCertaintyEyebrow => 'How sure this is';

  @override
  String get capLimitsTitle => 'Limits of this check-in';

  @override
  String get capLimitExperimental =>
      'Experimental, and not validated as a clinical tool.';

  @override
  String get capLimitAffectedBy =>
      'Affected by background noise, a cold, and the language you speak.';

  @override
  String get capLimitNoScore =>
      'Never shown as a score or a probability, and never used alone to suggest a result.';

  @override
  String get capNotADiagnosis =>
      'This is not a diagnosis. Only a qualified professional can diagnose or recommend treatment.';

  @override
  String get capTalkSemantics => 'Talk it through with your AI companion';

  @override
  String get capAiCompanion => 'AI companion';

  @override
  String get capTalkTitle => 'Talk it through';

  @override
  String get capTalkSubtitle => 'With your AI companion';

  @override
  String capRetentionNote(String note) {
    return '$note This summary stays until you delete it.';
  }

  @override
  String get capKeptTitle => 'Recording kept for 7 days';

  @override
  String get capKeptBodyAfter7Days =>
      'You chose to keep it. It is deleted automatically after 7 days.';

  @override
  String capKeptBodyOn(String date) {
    return 'You chose to keep it. It is deleted automatically on $date.';
  }

  @override
  String get capDeleteNow => 'Delete now';

  @override
  String get capDeleteRecordingTitle => 'Delete the recording?';

  @override
  String get capDeleteRecordingBody =>
      'The summary stays. The audio and any video are removed straight away.';

  @override
  String get capDeleteRecordingConfirm => 'Delete recording';

  @override
  String get capRecordingDeleted => 'Recording deleted';

  @override
  String get capStopSharing => 'Stop sharing';

  @override
  String get capShareWithPro => 'Share with a professional';

  @override
  String get capSharingStopped => 'Sharing stopped';

  @override
  String get capSummaryShared =>
      'Summary shared with your professional. The recording is never shared.';

  @override
  String get capDeleteCheckIn => 'Delete this check-in';

  @override
  String get capDelete => 'Delete';

  @override
  String get capDeleteCheckInTitle => 'Delete this check-in?';

  @override
  String get capDeleteCheckInBody =>
      'The summary is removed from your account straight away and from our backups within 30 days. This cannot be undone.';

  @override
  String get capDeletePermanently => 'Delete permanently';

  @override
  String get capKeepIt => 'Keep it';

  @override
  String get capDeletedTitle => 'Check-in deleted';

  @override
  String get capDeletedBody =>
      'The summary is gone from your account, and leaves our backups within 30 days. Nothing else changes: your routine and results are as they were.';

  @override
  String get capContinue => 'Continue';

  @override
  String get capUseQuestionnaire => 'Use a questionnaire instead';

  @override
  String get capIntroTitle => 'Voice and video check-in';

  @override
  String get capIntroBody =>
      'Talk for a minute instead of tapping answers. Some people find it easier to say how things are.';

  @override
  String get capStepConsent => 'Consent';

  @override
  String get capVoiceNeeded =>
      'Voice recording is needed for this check-in. A questionnaire works just as well.';

  @override
  String get capAgreeContinue => 'Agree and continue';

  @override
  String get capConsentTitle => 'You decide what is recorded';

  @override
  String get capConsentBody =>
      'Only the first choice is needed. Change any of them later in Settings.';

  @override
  String get capHowItWorks => 'How it works';

  @override
  String get capHowStep1 => 'Consent to what is recorded';

  @override
  String get capHowStep2 => 'Quick microphone and camera check';

  @override
  String get capHowStep3 =>
      'Answer two questions out loud, about a minute each';

  @override
  String get capHowStep4 => 'Read a short summary, then keep or delete it';

  @override
  String get capAssessmentsLink => 'Assessments';

  @override
  String get capWhatNext => 'What next';

  @override
  String get careNoTimesSoon => 'No times soon';

  @override
  String get careScopeCardPsychiatrist =>
      'Can assess, diagnose and prescribe medication.';

  @override
  String get careScopeCardClinical =>
      'Assessment and psychotherapy. Does not prescribe.';

  @override
  String get careScopeCardCounsellingPsych =>
      'Talking therapy for life stress and relationships. Does not prescribe.';

  @override
  String get careScopeCardCounsellor =>
      'Supportive counselling. Does not diagnose or prescribe.';

  @override
  String get careExplainerPsychiatrist =>
      'A medical doctor who can assess, diagnose and prescribe medication, and may also offer therapy.';

  @override
  String get careExplainerClinical =>
      'A psychologist trained to assess and provide structured psychological therapy, such as CBT. Does not prescribe medication.';

  @override
  String get careExplainerCounsellingPsych =>
      'A psychologist offering talking therapy for life stress, relationships, grief and transitions. Does not prescribe, and refers on for clinical assessment.';

  @override
  String get careExplainerCounsellor =>
      'Offers a calm, practical space to talk. Not a clinician: does not diagnose or prescribe, and refers on when a clinical assessment is needed.';

  @override
  String get careCanDoPsychiatrist =>
      'Assess, diagnose and prescribe medication. May also offer therapy.';

  @override
  String get careCanDoClinical =>
      'Assess and provide structured psychological therapy.';

  @override
  String get careCanDoCounsellingPsych =>
      'Talking therapy for life stress, relationships and grief.';

  @override
  String get careCanDoCounsellor =>
      'Listen, support and help you think things through.';

  @override
  String get careCannotDoPsychiatrist =>
      'Usually offers fewer, shorter follow-ups than a therapist.';

  @override
  String get careCannotDoClinical => 'Does not prescribe medication.';

  @override
  String get careCannotDoCounsellingPsych =>
      'Does not prescribe. Refers on for clinical assessment.';

  @override
  String get careCannotDoCounsellor =>
      'Not a clinician. Does not diagnose or prescribe.';

  @override
  String get careGoodWhenPsychiatrist =>
      'Sleep, mood or worry is affecting daily life, or you want to talk about medication.';

  @override
  String get careGoodWhenClinical =>
      'You want to understand patterns and learn skills over several sessions.';

  @override
  String get careGoodWhenCounsellingPsych =>
      'Something in life feels heavy and you want a structured space to talk.';

  @override
  String get careGoodWhenCounsellor =>
      'You would like someone to listen while you find your footing.';

  @override
  String get carePluralPsychiatrists => 'Psychiatrists';

  @override
  String get carePluralClinical => 'Clinical psychologists';

  @override
  String get carePluralCounsellingPsych => 'Counselling psychologists';

  @override
  String get carePluralCounsellors => 'Counsellors';

  @override
  String get careQualificationMdPsychiatry => 'MD (Psychiatry)';

  @override
  String get careVerifiedRecently => 'recently';

  @override
  String careTimeRange(String start, String end) {
    return '$start to $end';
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
  String get careToday => 'Today';

  @override
  String get careTomorrow => 'Tomorrow';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count days',
      one: 'In 1 day',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => '24 hours';

  @override
  String get careRefundPeriod => '5 to 7 working days';

  @override
  String get careWhenToday => 'Today';

  @override
  String get careWhenThisWeek => 'This week';

  @override
  String get careWhenEvenings => 'Evenings';

  @override
  String get careWhenWeekends => 'Weekends';

  @override
  String get careFeeAny => 'Any fee';

  @override
  String careFeeUpTo(String amount) {
    return 'Up to $amount';
  }

  @override
  String get careGenderWoman => 'A woman';

  @override
  String get careGenderMan => 'A man';

  @override
  String get careShareResultsLabel => 'My latest screening results';

  @override
  String get careShareResultsDescription =>
      'Scores and bands from completed checks. Screening results, not a diagnosis.';

  @override
  String get careShareTrendsLabel => 'My four-week trends';

  @override
  String get careShareTrendsDescription =>
      'Mood, sleep and practice over the last 28 days.';

  @override
  String get careShareAiSummaryLabel => 'A summary from the AI companion';

  @override
  String get careShareAiSummaryDescription =>
      'A short summary you can read first. Never the conversation itself.';

  @override
  String get careShareNothing => 'Nothing shared';

  @override
  String get careShareResultsShort => 'latest screening results';

  @override
  String get careShareTrendsShort => 'four-week trends';

  @override
  String get careShareAiSummaryShort => 'AI companion summary';

  @override
  String get careListSeparator => ', ';

  @override
  String get careTabUpcoming => 'Upcoming';

  @override
  String get careTabPast => 'Past';

  @override
  String get careTabCancelled => 'Cancelled';

  @override
  String get careRatingHelpful => 'Helpful';

  @override
  String get careRatingMixed => 'Mixed';

  @override
  String get careRatingNotHelpful => 'Not helpful';

  @override
  String careReviewWeekOf(String date) {
    return 'Review · week of $date';
  }

  @override
  String get careYourProfessional => 'Your professional';

  @override
  String get careProNotFoundTitle => 'We could not find this professional';

  @override
  String get careProNotFoundBody =>
      'They may no longer be taking new bookings. Everyone listed in search is verified and available.';

  @override
  String get careFindAProfessional => 'Find a professional';

  @override
  String get careAppointmentsTitle => 'Appointments';

  @override
  String get careRemindersPrivacyNote =>
      'Reminders never show a professional’s name on your lock screen.';

  @override
  String get careAppointmentTitle => 'Appointment';

  @override
  String get careAppointmentNotFoundTitle =>
      'We could not find this appointment';

  @override
  String get careAppointmentNotFoundBody =>
      'It may have been moved or removed.';

  @override
  String get careAllAppointments => 'All appointments';

  @override
  String get careBookingTitle => 'Booking';

  @override
  String get careBookingClosePending => 'Close, booking stays pending';

  @override
  String get careBookingBackToReview => 'Back to review';

  @override
  String get careViewAppointment => 'View appointment';

  @override
  String get careBackToHome => 'Back to Home';

  @override
  String get careYourAppointments => 'Your appointments';

  @override
  String get careFilters => 'Filters';

  @override
  String careFiltersOn(int count) {
    return 'Filters, $count on';
  }

  @override
  String get careNoMatches => 'No matches';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verified professionals',
      one: '1 verified professional',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote =>
      'Every professional’s registration is checked by Mettafy before they can be booked.';

  @override
  String get careRemoveFromSaved => 'Remove from saved';

  @override
  String get careSaveProfile => 'Save profile';

  @override
  String get careSavedToList => 'Saved to your list';

  @override
  String get careRemovedFromSaved => 'Removed from saved';

  @override
  String get careSeeAllAvailability => 'See all availability';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return 'Your care plan, written by $name. Updated $date';
  }

  @override
  String get careYourCarePlan => 'Your care plan';

  @override
  String careWrittenByUpdated(String name, String date) {
    return 'Written by $name · updated $date';
  }

  @override
  String get careOfflineTitle => 'You’re offline';

  @override
  String get careLoadFailedTitle => 'We could not load this';

  @override
  String get careCheckConnection => 'Check your connection and try again.';

  @override
  String get careAppointmentMissingTitle => 'We couldn’t find that appointment';

  @override
  String get careAppointmentMissingBody =>
      'It may have been cancelled or moved.';

  @override
  String get careSearchHint => 'Name, language or concern';

  @override
  String get careSearchLabel => 'Search by name, language or concern';

  @override
  String get careTypeOfProfessional => 'Type of professional';

  @override
  String get careKindAll => 'All';

  @override
  String get careClearFilters => 'Clear filters';

  @override
  String get careClear => 'Clear';

  @override
  String get careCredentialsVerified => 'Credentials verified';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name, $kind. $scope Next: $next. $languages. $fee';
  }

  @override
  String careKindQualification(String kind, String qualification) {
    return '$kind · $qualification';
  }

  @override
  String careNextSlot(String time) {
    return 'Next: $time';
  }

  @override
  String get careKindGuideCardSemantics =>
      'Not sure who to see? What each kind of professional can and cannot do';

  @override
  String get careNotSureWhoToSee => 'Not sure who to see?';

  @override
  String get careKindGuideCardBody =>
      'What each kind of professional can and cannot do';

  @override
  String get careKindGuideTitle => 'Which professional is right for me?';

  @override
  String get careKindGuideIntro =>
      'Any of them is a good first step. If you are unsure, a counsellor or psychologist can help you decide and refer you on.';

  @override
  String get careClinician => 'Clinician';

  @override
  String get careNotAClinician => 'Not a clinician';

  @override
  String careSeeKind(String kinds) {
    return 'See $kinds';
  }

  @override
  String get careNeedHelpNowLead => 'Need help right now? ';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return 'Use Help now, or call $crisisLine. It is free and always available.';
  }

  @override
  String get careFilterProfessional => 'Professional';

  @override
  String get careFilterConsultationType => 'Consultation type';

  @override
  String get careFilterLanguage => 'Language';

  @override
  String get careFilterWhen => 'When';

  @override
  String get careFilterFee => 'Fee per session';

  @override
  String get careFilterPreferToSee => 'I would prefer to see';

  @override
  String get careNoPreference => 'No preference';

  @override
  String get careClearAll => 'Clear all';

  @override
  String get careNoMatchesYet => 'No matches yet';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count professionals',
      one: 'Show 1 professional',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return 'Nothing matches “$query”. Try a name, a language or a concern such as sleep.';
  }

  @override
  String careNoResultsFilters(String filters) {
    return '$filters together returned no one this week. Widening one filter usually helps.';
  }

  @override
  String get careNoResultsTitle => 'No one matches all of these filters';

  @override
  String get careClearSearch => 'Clear search';

  @override
  String careRemoveFilter(String filter) {
    return 'Remove “$filter”';
  }

  @override
  String get careClearAllFilters => 'Clear all filters';

  @override
  String careListAnd(String items, String last) {
    return '$items and $last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years years',
      one: '1 year',
    );
    return '$rating from $_temp0 · $_temp1 in practice';
  }

  @override
  String careWhatKindDoes(String kind) {
    return 'What a $kind does';
  }

  @override
  String get careCompareKinds => 'Compare kinds of professional';

  @override
  String get careCredentials => 'Credentials';

  @override
  String get careQualification => 'Qualification';

  @override
  String get careRegistration => 'Registration';

  @override
  String get careVerifiedByMettafy => 'Verified by Mettafy';

  @override
  String get careExperience => 'Experience';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count years',
      one: '1 year',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => 'Languages';

  @override
  String get careBasedIn => 'Based in';

  @override
  String careBasedInValue(String city) {
    return '$city · sees people across India online';
  }

  @override
  String get careConsultations => 'Consultations';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · $minutes min';
  }

  @override
  String careFreeCancelBefore(String window) {
    return 'Free to cancel or reschedule until $window before the start.';
  }

  @override
  String get careAbout => 'About';

  @override
  String get careNextAvailable => 'Next available';

  @override
  String get careNoOpenTimesThreeWeeks =>
      'No open times in the next three weeks.';

  @override
  String get careWhatPeopleSay => 'What people say';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return 'Rated $rating out of 5 from $_temp0';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote =>
      'Reviews come from people who completed a session. Names are never shown.';

  @override
  String careQuoted(String text) {
    return '“$text”';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return 'Booking · step $step of $total';
  }

  @override
  String careStepOf(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get careMorning => 'Morning';

  @override
  String get careAfternoon => 'Afternoon';

  @override
  String get careEvening => 'Evening';

  @override
  String get carePreviousWeek => 'Previous week';

  @override
  String get careNextWeek => 'Next week';

  @override
  String get careDotMeansOpen => 'A dot means there are open times that day.';

  @override
  String careSlotJustBooked(String time) {
    return '$time was just booked by someone else';
  }

  @override
  String get careSlotJustBookedBody =>
      'You have not been charged. Choose another time below.';

  @override
  String get careDismiss => 'Dismiss';

  @override
  String get careThatDidntWork => 'That didn’t work';

  @override
  String careNoTimesLeftOn(String weekday) {
    return 'No times left on $weekday';
  }

  @override
  String get carePickDayWithDot => 'Pick a day with a dot, or try next week.';

  @override
  String get careTimesInIst =>
      'Times shown in your time zone, India Standard Time.';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time, booked';
  }

  @override
  String get careShareBeforeSession => 'Share before the session';

  @override
  String careShareConsentNote(String name) {
    return 'You choose what $name can see, and can stop sharing at any time. Nothing else from Mettafy is shared.';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => 'Consultation fee';

  @override
  String get careProSaving => 'Pro saving';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => 'Taxes and charges';

  @override
  String get careIncluded => 'Included';

  @override
  String get careYouPay => 'You pay';

  @override
  String get careProSavingNote =>
      'Mettafy covers the saving: your professional still earns their full fee.';

  @override
  String get carePaymentPending => 'Payment pending';

  @override
  String get careStatusCancelled => 'Cancelled';

  @override
  String get careStatusCompleted => 'Completed';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · $minutes min · $name';
  }

  @override
  String get careCheckPayment => 'Check payment';

  @override
  String get careJoinNow => 'Join now';

  @override
  String careJoinOpensBefore(int minutes) {
    return 'Join opens $minutes min before';
  }

  @override
  String get careDetails => 'Details';

  @override
  String get careBookAgain => 'Book again';

  @override
  String get careGiveFeedback => 'Give feedback';

  @override
  String get careBookAnotherTime => 'Book another time';

  @override
  String get careEmptyUpcomingTitle => 'Nothing booked yet';

  @override
  String get careEmptyUpcomingBody =>
      'When you book a consultation it appears here, with a reminder before it starts.';

  @override
  String get careEmptyPastTitle => 'No past consultations';

  @override
  String get careEmptyPastBody => 'Sessions you have had will be listed here.';

  @override
  String get careEmptyCancelledTitle => 'Nothing cancelled';

  @override
  String get careEmptyCancelledBody =>
      'Cancelled appointments and their refunds show here.';

  @override
  String get careChooseTimeToContinue => 'Choose a time to continue';

  @override
  String get careConfirmNewTime => 'Confirm new time';

  @override
  String carePayAndConfirm(String amount) {
    return 'Pay $amount and confirm';
  }

  @override
  String get careContinue => 'Continue';

  @override
  String get carePayOnWeb => 'Pay on the web for now.';

  @override
  String get carePaymentsUnavailable =>
      'Payments are not available right now. Nothing has been charged.';

  @override
  String careMoveAppointmentWith(String name) {
    return 'Move your appointment with $name';
  }

  @override
  String careChooseTimeWith(String name) {
    return 'Choose a time with $name';
  }

  @override
  String careCurrently(String when) {
    return 'Currently $when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return 'Moving is free until $window before the start.';
  }

  @override
  String careWhatShouldSee(String name) {
    return 'What would you like $name to see?';
  }

  @override
  String careShareStepIntro(String name) {
    return '$name sees only what you turn on here, and only for this consultation. Sharing is optional; the session works either way.';
  }

  @override
  String get careNeverShared => 'Never shared';

  @override
  String get careNeverSharedAi => 'Your conversations with the AI companion';

  @override
  String get careNeverSharedJournal => 'Journal entries and voice recordings';

  @override
  String get careNeverSharedOther => 'Anything from other appointments';

  @override
  String get careNoteLabel =>
      'Anything you would like to talk about? (optional)';

  @override
  String get careNoteHint =>
      'For example: sleep has been harder since a deadline';

  @override
  String get careNoteHelper =>
      'Private to you. Shown on your appointment so you remember.';

  @override
  String get careCheckNewTime => 'Check the new time';

  @override
  String get careReviewAndPay => 'Review and pay';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · $minutes min';
  }

  @override
  String careMovingFrom(String when) {
    return 'Moving from $when';
  }

  @override
  String careSharingWith(String name) {
    return 'Sharing with $name';
  }

  @override
  String get careChange => 'Change';

  @override
  String careProEndsBeforeSession(String date) {
    return 'Your Pro plan ends on $date, before this session. The discount applies because you\'re paying now.';
  }

  @override
  String get carePayWith => 'Pay with';

  @override
  String get careRazorpayCheckout => 'Razorpay secure checkout';

  @override
  String get carePayDemoNote =>
      'Payments are in demo mode. You choose how the payment ends; nothing is charged.';

  @override
  String get carePayWebOnlyNote =>
      'Pay on the web for now. Razorpay checkout opens in the browser version of Mettafy.';

  @override
  String get carePayRazorpayNote =>
      'Card, UPI, net banking or wallet. You enter payment details on Razorpay, never in Mettafy.';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return 'Your slot is held for $minutes minutes while you pay.';
  }

  @override
  String get careAddedToCalendar =>
      'Added to your calendar. The event is titled just “Appointment”.';

  @override
  String get careTryAnotherMethod => 'Try another method';

  @override
  String get careTryAgain => 'Try again';

  @override
  String get carePaymentFailedTitle => 'The payment did not go through';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return 'You have not been charged. Your slot with $name is held for $minutes more minutes.';
  }

  @override
  String get carePaymentConfirmingTitle => 'Payment is being confirmed';

  @override
  String get carePaymentConfirmingBody =>
      'This can take up to a minute. Please keep this screen open; your slot is being held.';

  @override
  String get careCheckStatus => 'Check status';

  @override
  String get careNeedHelpWithPayment => 'Need help with payment?';

  @override
  String get careHelpWithPayment => 'Help with payment';

  @override
  String get careHelpWithPaymentBody =>
      'If money has left your account but the booking is not confirmed within an hour, it is refunded automatically. You can also write to support from Settings, with the time you paid.';

  @override
  String careMovedTo(String weekday, String time) {
    return 'Moved to $weekday, $time';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when. $name has been told. Everything you chose to share stays the same.';
  }

  @override
  String get careAddToCalendar => 'Add to calendar';

  @override
  String get careYouAreBooked => 'You are booked';

  @override
  String get careBookedBody =>
      'We have sent the details to your email. Nothing about the appointment will show on your lock screen.';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · $minutes min';
  }

  @override
  String careSharingSummary(String items) {
    return 'Sharing: $items';
  }

  @override
  String get careStatusConfirmed => 'Confirmed';

  @override
  String get carePaymentHeldBody =>
      'Your slot is being held. This can take up to a minute; we will let you know when it is confirmed.';

  @override
  String get carePaymentReceived => 'Payment received. You are booked.';

  @override
  String get carePaymentStillConfirming =>
      'Still being confirmed. We will let you know.';

  @override
  String careRangeMode(String range, String mode) {
    return '$range · $mode';
  }

  @override
  String careKindLanguages(String kind, String languages) {
    return '$kind · $languages';
  }

  @override
  String get careJoinAfterPayment => 'Join opens once payment is confirmed';

  @override
  String get careJoinConsultation => 'Join consultation';

  @override
  String careJoinOpensAt(String time) {
    return 'Join opens at $time';
  }

  @override
  String get careTestCameraMic => 'Test camera and microphone';

  @override
  String get careBeforeYouJoin => 'Before you join';

  @override
  String get careNoteWhatToTalkAbout => 'Note what you want to talk about';

  @override
  String careYourNoteValue(String note) {
    return 'Your note: $note';
  }

  @override
  String get careHowToPrepare => 'How to prepare';

  @override
  String get careReschedule => 'Reschedule';

  @override
  String get careCancel => 'Cancel';

  @override
  String get careCancelAppointment => 'Cancel appointment';

  @override
  String careFreeCancelUntil(String when) {
    return 'Free to cancel or reschedule until $when. After that the fee is not refunded.';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return 'This is within $window of the start, so the fee is not refunded if you cancel. You can still reschedule once.';
  }

  @override
  String get careLockScreenNote =>
      'Nothing about this appointment shows on your lock screen. Reminders say only “You have an appointment”.';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · $minutes min';
  }

  @override
  String get careHowWasIt => 'How was it?';

  @override
  String get careThanksForFeedback => 'Thanks for your feedback';

  @override
  String get careBookFollowUp => 'Book a follow-up';

  @override
  String get careWhatYouShared => 'What you shared';

  @override
  String get careNothingIsShared => 'Nothing is shared';

  @override
  String careStillShared(String items) {
    return 'Still shared: $items';
  }

  @override
  String get careStop => 'Stop';

  @override
  String careNoLongerSees(String name) {
    return '$name can no longer see what you shared.';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return 'Your care plan from $name';
  }

  @override
  String get careCancelledTitle => 'Your appointment is cancelled';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$when with $name. Your refund of $amount will reach your original payment method in $period.';
  }

  @override
  String get careTipQuietPlace =>
      'Find a quiet, private place and use headphones if you can.';

  @override
  String get careTipWifi =>
      'Join on Wi-Fi if possible. Audio-only works on a weak connection.';

  @override
  String get careTipJotDown =>
      'Jot down two or three things you most want to talk about.';

  @override
  String get careTipMedicines =>
      'Have a list of any medicines you take, if relevant.';

  @override
  String careNothingPreparedOk(String name) {
    return 'It is fine to arrive with nothing prepared. $name will guide the conversation.';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text. $action';
  }

  @override
  String careWhatCanSee(String name) {
    return 'What $name can see';
  }

  @override
  String careManageSharingBody(String name) {
    return '$name loses access as soon as you turn an item off. Clinical notes they write are theirs; what you share stays yours.';
  }

  @override
  String get careDone => 'Done';

  @override
  String get careStopSharingEverything => 'Stop sharing everything';

  @override
  String get careStarterSleep => 'Sleep has been harder lately';

  @override
  String get careStarterWorry => 'Worry after work';

  @override
  String get careStarterMedication => 'Questions about medication';

  @override
  String get careStarterScreening => 'What the screening result means';

  @override
  String get careWhatToTalkAbout => 'What would you like to talk about?';

  @override
  String get careNotePrivate =>
      'This note is private to you. Bring it up in the session if you want to.';

  @override
  String get careYourNote => 'Your note';

  @override
  String get careNoteFewWords => 'A few words is enough';

  @override
  String get careSaveNote => 'Save note';

  @override
  String get careNoteSaved => 'Note saved';

  @override
  String get careCancelThisTitle => 'Cancel this appointment?';

  @override
  String careCancelRefundBody(String amount) {
    return 'You are within the free cancellation period, so $amount will be refunded to your original payment method.';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return 'This is less than $window before the start, so the fee is not refunded. Rescheduling once is still free.';
  }

  @override
  String get careKeepAppointment => 'Keep my appointment';

  @override
  String get careRescheduleInstead => 'Reschedule instead';

  @override
  String get careCancelFailed =>
      'We could not cancel this. Try again in a moment.';

  @override
  String careCancelDone(String name) {
    return 'Appointment cancelled. $name has been told.';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return 'Join opens $minutes minutes before each consultation. You decide what each professional can see.';
  }

  @override
  String get careCarePlan => 'Care plan';

  @override
  String get careAppointmentNotFoundBodyWeb =>
      'It may have been moved or removed. Your other appointments are below.';

  @override
  String get careBook => 'Book';

  @override
  String get careBackToProfile => 'Back to profile';

  @override
  String get careBack => 'Back';

  @override
  String get careYourBooking => 'Your booking';

  @override
  String get careSummaryWhen => 'When';

  @override
  String get careNotChosenYet => 'Not chosen yet';

  @override
  String get careSummaryConsultation => 'Consultation';

  @override
  String get careSummarySharing => 'Sharing';

  @override
  String get careFindWebSubtitle =>
      'Psychiatrists, psychologists and counsellors, each verified. Every profile says what that professional can and cannot do.';

  @override
  String careFiltersCount(int count) {
    return 'Filters · $count';
  }

  @override
  String carePreviewOf(String name) {
    return 'Preview of $name';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · $minutes min';
  }

  @override
  String get careViewFullProfile => 'View full profile';

  @override
  String get careNoPlanTitle => 'No care plan yet';

  @override
  String get careNoPlanBody =>
      'After a consultation, a psychiatrist or psychologist may share a plan with you here.';

  @override
  String carePlanWebSubtitle(String name) {
    return 'Written by $name. Read only: Mettafy helps you keep to it, and never changes it.';
  }

  @override
  String get careWrittenByClinician => 'Written by your clinician';

  @override
  String get careReadOnly => 'Read only';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · updated $date';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return 'Only $name can change this plan. Mettafy and the AI companion can remind you about it, but never change it.';
  }

  @override
  String get careThePlan => 'The plan';

  @override
  String careInAuthorsWords(String name) {
    return 'In $name’s words';
  }

  @override
  String get careGoalsFourWeeks => 'Goals for the next four weeks';

  @override
  String get careFollowUpTasks => 'Follow-up tasks';

  @override
  String careTasksDoneOf(int done, int total) {
    return '$done of $total yours done';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {
      'true': ', done',
      'other': '',
    });
    return '$title, for you, $due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return 'You · $due';
  }

  @override
  String careOpenTask(String title) {
    return 'Open $title';
  }

  @override
  String careTaskTheirsSemantics(String title, String name, String due) {
    return '$title, for $name, $due';
  }

  @override
  String careTaskNameDue(String name, String due) {
    return '$name · $due';
  }

  @override
  String get careTickingNote =>
      'Ticking a task tracks your progress. It does not change the plan.';

  @override
  String get careNextReview => 'Next review';

  @override
  String careReviewNotBooked(String when) {
    return '$when · not booked yet';
  }

  @override
  String careBookedFor(String when) {
    return 'Booked for $when';
  }

  @override
  String get careFindATime => 'Find a time';

  @override
  String get careBetweenSessions => 'Between sessions';

  @override
  String get careHelpNow => 'Help now';

  @override
  String get careQuestionsAboutPlan =>
      'Questions about the plan? Bring them to your next consultation.';

  @override
  String get careLeaveConsultationTitle => 'Leave the consultation?';

  @override
  String careLeaveConsultationBody(String time) {
    return 'You can rejoin from your appointment until $time.';
  }

  @override
  String get careStay => 'Stay';

  @override
  String get careLeave => 'Leave';

  @override
  String get careYourCameraPreview => 'Your camera preview';

  @override
  String get careCameraNotAvailable => 'Camera not available';

  @override
  String get careStartingCamera => 'Starting your camera…';

  @override
  String get careCameraIsOff => 'Camera is off';

  @override
  String get careCouldntConnect => 'We couldn’t connect you';

  @override
  String get careCameraNotWorkingTitle => 'Your camera is not working';

  @override
  String careCameraNotWorkingBody(String name) {
    return 'You can join with audio only while you sort it out. $name will be told you are on audio.';
  }

  @override
  String get careCheckCameraMic => 'Check your camera and microphone';

  @override
  String get careReadyToJoin => 'Ready to join?';

  @override
  String get careDeviceCheckNote =>
      'Nothing is recorded or sent. This only checks your devices.';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$when with $name. Sessions are never recorded.';
  }

  @override
  String get careMicPickingUp => 'Microphone is picking up sound';

  @override
  String get careMicIsOff => 'Microphone is off';

  @override
  String get careMuteMic => 'Mute microphone';

  @override
  String get careUnmuteMic => 'Unmute microphone';

  @override
  String get careTurnCameraOff => 'Turn camera off';

  @override
  String get careTurnCameraOn => 'Turn camera on';

  @override
  String get careJoinWithAudio => 'Join with audio';

  @override
  String get careTestCameraAgain => 'Test camera again';

  @override
  String get careEverythingWorks => 'Everything works';

  @override
  String get careMyCameraNotWorking => 'My camera is not working';

  @override
  String get careClose => 'Close';

  @override
  String get careDeviceCheck => 'Device check';

  @override
  String get careVideoConsultation => 'Video consultation';

  @override
  String get careNetGood => 'Good connection';

  @override
  String get careNetWeak => 'Weak connection';

  @override
  String get careNetReconnecting => 'Reconnecting';

  @override
  String carePrivateSessionElapsed(String clock) {
    return 'Private session, $clock elapsed';
  }

  @override
  String get carePrivateSession => 'Private session';

  @override
  String carePrivateClock(String clock) {
    return 'Private · $clock';
  }

  @override
  String get carePrivate => 'Private';

  @override
  String careNetSemantics(String status) {
    return '$status. Connection details';
  }

  @override
  String careVideoOf(String name) {
    return 'Video of $name';
  }

  @override
  String carePeerLeft(String name) {
    return '$name has left the call';
  }

  @override
  String carePeerTold(String name) {
    return '$name has been told you are here';
  }

  @override
  String get careConnecting => 'Connecting…';

  @override
  String carePeerMutedCamOff(String name) {
    return '$name is muted · camera off';
  }

  @override
  String get careCameraOff => 'Camera off';

  @override
  String careStayHereRejoin(String name, String time) {
    return 'Stay here: $name can rejoin until $time.';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return 'You are in the waiting room. $name will let you in at $time.';
  }

  @override
  String get careYourCameraIsOff => 'Your camera is off';

  @override
  String get careYou => 'You';

  @override
  String get careYouAreMuted => 'You are muted';

  @override
  String get careCloseChat => 'Close chat';

  @override
  String get careOpenChat => 'Open chat';

  @override
  String get careLeaveConsultation => 'Leave consultation';

  @override
  String get careLeaveWaitingRoom => 'Leave the waiting room';

  @override
  String get careSlowConnectionTitle => 'The connection is slow';

  @override
  String get careSlowConnectionBody =>
      'Video may pause. Audio-only works well on a weak connection.';

  @override
  String get careAudioOnly => 'Audio only';

  @override
  String get careOnAudio => 'On audio';

  @override
  String get careConnectionProblem => 'Connection problem';

  @override
  String careChatNotReady(String name) {
    return 'Chat connects a moment after $name joins. Try again shortly.';
  }

  @override
  String get careConnection => 'Connection';

  @override
  String get careNetGoodBody =>
      'Your connection is good. Video and audio should be clear.';

  @override
  String get careNetWeakBody =>
      'Your connection is slow. Video may pause; switching to audio only usually helps.';

  @override
  String get careNetReconnectingBody =>
      'We lost the connection for a moment and are reconnecting.';

  @override
  String get careSwitchToAudio => 'Switch to audio only';

  @override
  String get careTurnVideoOn => 'Turn video back on';

  @override
  String get careReconnectingEllipsis => 'Reconnecting…';

  @override
  String get careReconnectingBody =>
      'You are still in the session. This usually takes a few seconds; the time you lose is not counted.';

  @override
  String get careLeaveInstead => 'Leave instead';

  @override
  String careFeedbackTitle(String name) {
    return 'How was your session with $name?';
  }

  @override
  String careFeedbackIntro(String name) {
    return 'Your answer goes to Mettafy, not to $name by name.';
  }

  @override
  String get careFeedbackRatingGroup => 'How was the session';

  @override
  String get careFeedbackCommentLabel => 'Anything you would like us to know?';

  @override
  String get careOptional => 'Optional';

  @override
  String careFollowUpSuggested(String name) {
    return '$name suggested a follow-up in two weeks';
  }

  @override
  String get careCarePlanUnderAppointments =>
      'Your care plan is under Appointments';

  @override
  String get careConcernSemantics =>
      'Something felt wrong. Ask the care team to contact me';

  @override
  String get careConcernTitle => 'Something felt wrong';

  @override
  String careConcernBody(String name) {
    return 'Mettafy’s care team will contact you privately. $name is not told who raised it.';
  }

  @override
  String get careSendFeedback => 'Send feedback';

  @override
  String get careThankYou => 'Thank you';

  @override
  String get careFeedbackThanksConcern =>
      'We have your feedback. Someone from the care team will contact you within one working day.';

  @override
  String get careFeedbackThanks =>
      'Your feedback helps keep care on Mettafy safe and useful.';

  @override
  String get careViewCarePlan => 'View care plan';

  @override
  String get careSkip => 'Skip';

  @override
  String get careSkipFeedback => 'Skip feedback';

  @override
  String get commonLoading => 'Loading';

  @override
  String get commonLoadFailedTitle => 'We could not load this';

  @override
  String get commonLoadFailedBody => 'Check your connection and try again.';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonClose => 'Close';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonCompanionTyping => 'Companion is typing';

  @override
  String get commonScreenBeingBuilt => 'This screen is being built.';

  @override
  String commonNumberCopied(String number) {
    return '$number copied. Call it from your phone.';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return '$name · $number copied. Call it from your phone.';
  }

  @override
  String get commonMoodPrompt => 'How are you right now?';

  @override
  String get commonGetHelpNow => 'Get help now';

  @override
  String get shellNotFoundGoStart => 'Go to the start';

  @override
  String get shellNotFoundBackWorkspace => 'Back to your workspace';

  @override
  String get shellNotFoundBackAdmin => 'Back to the admin overview';

  @override
  String get shellNotFoundBackHome => 'Back to home';

  @override
  String get shellNotFoundTitle => 'We couldn’t find that page';

  @override
  String get shellNotFoundBody =>
      'The link may be old or mistyped. Nothing you’ve saved is affected.';

  @override
  String get shellOpenCompanion => 'Open the AI companion';

  @override
  String get commonCategoryYoga => 'Yoga';

  @override
  String get commonCategoryYogaLong => 'Yoga and gentle movement';

  @override
  String get commonCategoryMeditation => 'Meditation';

  @override
  String get commonCategoryBreathing => 'Breathing';

  @override
  String get commonCategorySleep => 'Sleep';

  @override
  String get commonCategorySleepLong => 'Sleep support';

  @override
  String get commonCategoryStress => 'Stress';

  @override
  String get commonCategoryStressLong => 'Stress regulation';

  @override
  String get commonCategoryActivation => 'Activation';

  @override
  String get commonCategoryActivationLong => 'Behavioural activation';

  @override
  String get commonCategoryReflection => 'Reflection';

  @override
  String get commonCategoryReflectionLong => 'Reflection and journaling';

  @override
  String get commonCategoryLearning => 'Learning';

  @override
  String get commonCategoryLearningLong => 'Lifestyle education';

  @override
  String get commonSlotMorning => 'Morning';

  @override
  String get commonSlotMidday => 'Midday';

  @override
  String get commonSlotAfternoon => 'Afternoon';

  @override
  String get commonSlotEvening => 'Evening';

  @override
  String get commonSlotBeforeSleep => 'Before sleep';

  @override
  String get commonFormatVideo => 'Video';

  @override
  String get commonFormatAudioTranscript => 'Audio with transcript';

  @override
  String get commonFormatGuided => 'Guided';

  @override
  String commonActivityMeta(int minutes, String format) {
    return '$minutes min · $format';
  }

  @override
  String get commonProPsychiatrist => 'Psychiatrist';

  @override
  String get commonProPsychiatristScope =>
      'Can assess, diagnose and prescribe.';

  @override
  String get commonProClinicalPsychologist => 'Clinical psychologist';

  @override
  String get commonProClinicalPsychologistScope =>
      'Can assess and provide psychological therapy.';

  @override
  String get commonProCounsellingPsychologist => 'Counselling psychologist';

  @override
  String get commonProCounsellingPsychologistScope =>
      'Talking therapy and structured support.';

  @override
  String get commonProCounsellor => 'Counsellor';

  @override
  String get commonProCounsellorScope =>
      'Talking support for everyday difficulties.';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => 'Video';

  @override
  String get commonModeAudio => 'Audio';

  @override
  String get commonModeInPerson => 'In person';

  @override
  String get commonModeChat => 'Chat';

  @override
  String get commonMoodRough => 'Rough';

  @override
  String get commonMoodLow => 'Low';

  @override
  String get commonMoodOkay => 'Okay';

  @override
  String get commonMoodGood => 'Good';

  @override
  String get commonMoodGreat => 'Great';

  @override
  String get commonBandTypical => 'Typical range';

  @override
  String get commonBandMild => 'Some signs';

  @override
  String get commonBandElevated => 'Worth a closer look';

  @override
  String get shellNavHome => 'Home';

  @override
  String get shellNavExplore => 'Explore';

  @override
  String get shellNavAssess => 'Assess';

  @override
  String get shellNavInsights => 'Insights';

  @override
  String get shellNavProfile => 'Profile';

  @override
  String get shellNavMyWellness => 'My Wellness';

  @override
  String get shellNavAssessments => 'Assessments';

  @override
  String get shellNavAiCompanion => 'AI Companion';

  @override
  String get shellNavDailyRoutine => 'Daily Routine';

  @override
  String get shellNavYogaMeditation => 'Yoga & Meditation';

  @override
  String get shellNavBreathing => 'Breathing';

  @override
  String get shellNavSleepStress => 'Sleep & Stress';

  @override
  String get shellNavProgressInsights => 'Progress & Insights';

  @override
  String get shellNavFindProfessional => 'Find a Professional';

  @override
  String get shellNavAppointments => 'Appointments';

  @override
  String get shellNavResources => 'Resources';

  @override
  String get shellNavSettings => 'Settings';

  @override
  String get shellNavOverview => 'Overview';

  @override
  String get shellNavMyClients => 'My Clients';

  @override
  String get shellNavClientInsights => 'Client Insights';

  @override
  String get shellNavClinicalNotes => 'Clinical Notes';

  @override
  String get shellNavCarePlans => 'Care Plans';

  @override
  String get shellNavMessages => 'Messages';

  @override
  String get shellNavAvailability => 'Availability';

  @override
  String get shellNavReports => 'Reports';

  @override
  String get shellNavUsers => 'Users';

  @override
  String get shellNavProfessionals => 'Professionals';

  @override
  String get shellNavClinicalContent => 'Clinical Content';

  @override
  String get shellNavAssessmentInstruments => 'Assessment Instruments';

  @override
  String get shellNavWellnessLibrary => 'Wellness Library';

  @override
  String get shellNavAiGovernance => 'AI Governance';

  @override
  String get shellNavSafetyEvents => 'Safety Events';

  @override
  String get shellNavSubscriptions => 'Subscriptions';

  @override
  String get shellNavPayments => 'Payments';

  @override
  String get shellNavAnalytics => 'Analytics';

  @override
  String get shellNavAuditLogs => 'Audit Logs';

  @override
  String get shellNavPrimary => 'Primary';

  @override
  String get shellNavMain => 'Main';

  @override
  String get shellSearchHint => 'Search sessions, results, people';

  @override
  String get shellSearchHintAdmin => 'Search people, content, events';

  @override
  String get shellSearchHintPro => 'Search clients, notes, appointments';

  @override
  String get shellSwitchTheme => 'Switch theme';

  @override
  String get shellNotifications => 'Notifications';

  @override
  String get shellYourProfile => 'Your profile';

  @override
  String get shellUrgentHelp => 'Urgent help';

  @override
  String get shellRoleAdmin => 'Admin';

  @override
  String get shellRoleProfessional => 'Professional';

  @override
  String get commonSignOut => 'Sign out';

  @override
  String get apiOffline => 'You\'re offline or the server can\'t be reached.';

  @override
  String get apiTimeout =>
      'This is taking longer than usual. Try again in a moment.';

  @override
  String get apiForbidden => 'You don\'t have access to this.';

  @override
  String get apiNotFound => 'We couldn\'t find that.';

  @override
  String get apiServerError =>
      'Something went wrong on our side. Try again in a moment.';

  @override
  String get apiGenericError => 'Something went wrong. Try again.';

  @override
  String get flagCompanionPausedTitle => 'The AI companion is paused';

  @override
  String get flagCompanionPausedBody =>
      'We’ve paused the companion for a short while. Your conversations are safe. Breathing, practices and check-ins all still work.';

  @override
  String get flagCapturePausedTitle => 'Video check-ins are paused';

  @override
  String get flagCapturePausedBody =>
      'We’ve paused video check-ins for a short while. A written check-in works just as well today.';

  @override
  String get flagVideoCallsPausedTitle => 'Video consultations are paused';

  @override
  String get flagVideoCallsPausedBody =>
      'We’ve paused video consultations for a short while. Your appointment isn’t affected: your professional will be in touch about how to meet.';

  @override
  String get flagBookingPausedTitle => 'New bookings are paused';

  @override
  String get flagBookingPausedBody =>
      'We’ve paused new bookings for a short while. Your existing appointments are unchanged.';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\nIf you need help right now, support is always available.';
  }

  @override
  String callChatWith(String name) {
    return 'Chat with $name';
  }

  @override
  String get callChat => 'Chat';

  @override
  String get callCloseChat => 'Close chat';

  @override
  String callChatPrivacy(String name) {
    return 'Only you and $name see these messages. They are not saved.';
  }

  @override
  String get callChatEmpty =>
      'Type here if something is easier to write than to say.';

  @override
  String get callWriteMessage => 'Write a message';

  @override
  String get callSendMessage => 'Send message';

  @override
  String get callMicUnavailable =>
      'We can’t reach your microphone. Check that the browser or app may use it, then try again.';

  @override
  String get callStartFailed =>
      'We couldn’t start the call on this device. Please try joining again.';

  @override
  String get callConnectionLost =>
      'We lost the connection. Leave and join again, or check your internet.';

  @override
  String get commonShowPassword => 'Show password';

  @override
  String get commonHidePassword => 'Hide password';

  @override
  String get commonSearch => 'Search';

  @override
  String get commonBack => 'Back';

  @override
  String get commonBreadcrumb => 'Breadcrumb';

  @override
  String commonRemoveItem(String item) {
    return 'Remove $item';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$position of $duration';
  }

  @override
  String get commonAiCompanion => 'AI companion';

  @override
  String commonStepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get compSourceReviewed =>
      'General wellbeing information written for Mettafy · not medical advice';

  @override
  String get compSourceFallback => 'Source';

  @override
  String get compTopicDifficultDay => 'A difficult day';

  @override
  String get compTopicDifficultDayOpener => 'I had a difficult day at work.';

  @override
  String get compTopicSleep => 'Trouble sleeping';

  @override
  String get compTopicSleepOpener => 'I am having trouble sleeping.';

  @override
  String get compTopicWorry => 'A worry I cannot shake';

  @override
  String get compTopicWorryOpener => 'There is a worry I cannot shake.';

  @override
  String get compTopicLow => 'Feeling low';

  @override
  String get compTopicLowOpener => 'I am feeling low.';

  @override
  String get compTopicGood => 'Something good happened';

  @override
  String get compTopicGoodOpener => 'Something good happened today.';

  @override
  String get compTopicUnsure => 'I do not know where to start';

  @override
  String get compTopicUnsureOpener => 'I do not know where to start.';

  @override
  String get compPromptCantSwitchOff => 'I can’t switch off tonight';

  @override
  String get compPromptPlanTomorrow => 'Help me plan tomorrow';

  @override
  String get compPromptFeelingLow => 'I feel a bit low';

  @override
  String get compPromptTellMore => 'Tell me more';

  @override
  String get compPromptGuideMe => 'Guide me through it';

  @override
  String get compPromptSomethingElse => 'Something else';

  @override
  String get compReflect1 => 'How would you describe today in a few words?';

  @override
  String get compReflect2 =>
      'What is one thing from today that is still with you?';

  @override
  String get compReflect3 =>
      'What would you say to a friend who felt this way?';

  @override
  String get compReflect4 =>
      'What is one small thing that might help tomorrow?';

  @override
  String get compMoodTense => 'Tense';

  @override
  String get compMoodTired => 'Tired';

  @override
  String get compMoodFlat => 'Flat';

  @override
  String get compMoodRestless => 'Restless';

  @override
  String get compMoodHopeful => 'Hopeful';

  @override
  String get compMoodCalm => 'Calm';

  @override
  String get compToday => 'Today';

  @override
  String get compYesterday => 'Yesterday';

  @override
  String get compConversationFallback => 'Conversation';

  @override
  String get compVoiceIdleTitle => 'Ready when you are';

  @override
  String get compVoiceIdleCaption => 'Type what you would say below.';

  @override
  String get compVoiceMicUnavailable => 'Speech is not available yet';

  @override
  String get compVoiceListeningTitle => 'Listening';

  @override
  String get compVoiceListeningCaption => 'Listening.';

  @override
  String get compVoiceProcessingTitle => 'Thinking';

  @override
  String get compVoiceProcessingCaption => 'One moment.';

  @override
  String get compVoiceMute => 'Mute microphone';

  @override
  String get compVoiceSpeakingTitle => 'Speaking';

  @override
  String get compVoiceSpeakingCaption => 'The reply appears here as captions.';

  @override
  String get compVoiceInterrupt => 'Interrupt and speak';

  @override
  String get compVoiceMutedTitle => 'You are muted';

  @override
  String get compVoiceMutedCaption =>
      'The companion cannot hear you. Tap the microphone to unmute.';

  @override
  String get compVoiceUnmute => 'Unmute microphone';

  @override
  String get compVoiceErrorTitle => 'I did not catch that';

  @override
  String get compVoiceErrorCaption =>
      'There was a problem with the audio. Nothing was lost.';

  @override
  String get compVoiceTryAgain => 'Try again';

  @override
  String get compVoiceDisconnectedTitle => 'Connection lost';

  @override
  String get compVoiceDisconnectedCaption =>
      'Your conversation so far is saved. You can reconnect or carry on by typing.';

  @override
  String get compVoiceReconnect => 'Reconnect';

  @override
  String get compVoiceModeIdle => 'Idle';

  @override
  String get compVoiceModeListening => 'Listening';

  @override
  String get compVoiceModeProcessing => 'Processing';

  @override
  String get compVoiceModeSpeaking => 'Speaking';

  @override
  String get compVoiceModeMuted => 'Muted';

  @override
  String get compVoiceModeError => 'Error';

  @override
  String get compVoiceModeDisconnected => 'Disconnected';

  @override
  String get compVoiceTextOnlyNotice =>
      'Speech is not switched on yet. Type what you would say below; the reply appears as captions.';

  @override
  String get compVoiceGreeting =>
      'Hi. Tell me what is on your mind whenever you are ready.';

  @override
  String get compVoiceNeedsConsent =>
      'The companion needs your permission to use AI first. Tap Type instead to allow it.';

  @override
  String get compVoiceNothingLost => 'Nothing was lost. Try again in a moment.';

  @override
  String get compSourceSheetTitle => 'Source';

  @override
  String get compExplainsTitle =>
      'The companion explains, it does not diagnose';

  @override
  String get compExplainsBody =>
      'Answers are drawn from approved sources and written by AI. Only a qualified professional can diagnose or recommend treatment.';

  @override
  String get compUrgentHelp => 'Urgent help';

  @override
  String compUrgentBody(String crisisLine) {
    return 'If you feel unsafe or in crisis, you do not have to wait. Contact local emergency services, or call $crisisLine. They answer day and night, free and confidential.';
  }

  @override
  String get compUrgentAiNote =>
      'The companion is an AI and cannot send help to you.';

  @override
  String get compOpenHelpNow => 'Open Help now';

  @override
  String get compTalkToProfessional => 'Talk to a professional';

  @override
  String get compMenuTitle => 'Conversations and privacy';

  @override
  String get compPrivateConversation => 'Private conversation';

  @override
  String get compPrivateOn =>
      'On: this conversation is not saved and no summary is kept.';

  @override
  String get compPrivateOff =>
      'Off: saved to your history, visible only to you.';

  @override
  String get compConversationHistory => 'Conversation history';

  @override
  String get compNewConversation => 'New conversation';

  @override
  String get compEndSummarise => 'End and summarise';

  @override
  String get compShownOnceDiscarded => 'Shown once, then discarded';

  @override
  String get compDeleteThisConversation => 'Delete this conversation';

  @override
  String get compConversationDeleted => 'Conversation deleted';

  @override
  String get compDeleteAllTitle => 'Delete all conversations?';

  @override
  String get compDeleteOneTitle => 'Delete this conversation?';

  @override
  String get compDeleteAllBody =>
      'Every conversation and summary is removed from your account straight away. This cannot be undone.';

  @override
  String get compDeleteOneBody =>
      'The messages and any summary are removed from your account straight away. This cannot be undone.';

  @override
  String get compDeleteAll => 'Delete all';

  @override
  String get compDelete => 'Delete';

  @override
  String get compStopSharing => 'Stop sharing the summary';

  @override
  String compShareWith(String name) {
    return 'Share the summary with $name';
  }

  @override
  String get compYourProfessional => 'your professional';

  @override
  String get compSharedSubtitle =>
      'Your professional can see this summary, not the messages.';

  @override
  String get compShareSubtitle =>
      'Only the summary is shared, never the messages.';

  @override
  String get compShareNeedsSummary =>
      'Only a saved summary can be shared. End and summarise the conversation first.';

  @override
  String get compSharingStopped => 'Sharing stopped';

  @override
  String get compSummaryShared => 'Summary shared';

  @override
  String get compDeleteConversation => 'Delete conversation';

  @override
  String get compPreviewStateTitle => 'Preview companion state';

  @override
  String get compPrevIntro => 'Introduction';

  @override
  String get compPrevStreaming => 'Streaming reply';

  @override
  String get compPrevStreamingDesc => 'Typing dots, then words arrive';

  @override
  String get compPrevFailed => 'Reply failed';

  @override
  String get compPrevFailedDesc => 'Offline or provider error, with retry';

  @override
  String get compPrevSafety => 'Safety interstitial';

  @override
  String get compPrevSafetyDesc =>
      'Shown when a message raises a safety concern';

  @override
  String get compPrevNewDesc => 'Empty chat with suggested prompts';

  @override
  String get compPrevPrivateDesc => 'Not saved to history';

  @override
  String get compPrevTopics => 'Suggested topics';

  @override
  String get compPrevReflectDesc => '4 prompts';

  @override
  String get compPrevSummaryDesc => 'Summary, activity, referral';

  @override
  String get compClose => 'Close';

  @override
  String get compOrbIntroLabel => 'The companion orb';

  @override
  String get compIntroTitle => 'Meet your companion';

  @override
  String get compIntroBody =>
      'An AI you can think out loud with. It listens, reflects back what it hears and suggests small next steps.';

  @override
  String get compDiscAiLead => 'It is an AI, not a clinician.';

  @override
  String get compDiscAiBody =>
      'It cannot diagnose, prescribe or change a care plan from your professional.';

  @override
  String get compDiscPrivateLead => 'Conversations are private to you.';

  @override
  String get compDiscPrivateBody =>
      'Delete any of them, or all of them, whenever you like.';

  @override
  String get compDiscUrgentLead => 'If things feel urgent,';

  @override
  String get compDiscUrgentBody =>
      'it will point you to people who can help straight away.';

  @override
  String get compStartTalking => 'Start talking';

  @override
  String get compUseVoice => 'Use voice instead';

  @override
  String get compIntroConsent =>
      'Starting means you allow the AI to process what you write or say. You can turn this off in Privacy at any time.';

  @override
  String get compStartConversation => 'Start a conversation';

  @override
  String get compWhatsOnMind => 'What is on your mind?';

  @override
  String get compFollowGuide => 'Or follow a guide';

  @override
  String get compGuidedReflection => 'Guided reflection';

  @override
  String get compReflectMeta => '4 prompts · 5 min';

  @override
  String get compMoodCheckIn => 'Mood check-in';

  @override
  String get compOneMin => '1 min';

  @override
  String get compMoodQuestion => 'How are you feeling right now?';

  @override
  String get compMoodWordsQuestion => 'Any words that fit?';

  @override
  String get compMoodNoteLabel => 'Add a note, if you like';

  @override
  String get compMoodNoteHint => 'What is behind it?';

  @override
  String get compMoodNoteHelper => 'Only you can see this.';

  @override
  String get compSaveCheckIn => 'Save check-in';

  @override
  String compMoodMessage(String mood) {
    return 'Mood check-in: $mood.';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return 'Mood check-in: $mood. Words that fit: $words.';
  }

  @override
  String get compCheckInSaved => 'Check-in saved';

  @override
  String compReflectProgress(int current, int total) {
    return 'Guided reflection · $current of $total';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return 'Prompt $current of $total';
  }

  @override
  String get compFinish => 'Finish';

  @override
  String get compCompanion => 'Companion';

  @override
  String get compReflectNote =>
      'A sentence is plenty. There is no right answer.';

  @override
  String get compReflectHint => 'Write as much or as little as you like';

  @override
  String get compSayItInstead => 'Say it instead';

  @override
  String get compSkipThis => 'Skip this one';

  @override
  String get compFinishReflection => 'Finish reflection';

  @override
  String get compNextPrompt => 'Next prompt';

  @override
  String get compSummaryPrivateBody =>
      'This summary is shown once and is not saved.';

  @override
  String get compSummaryWriting =>
      'Writing a short summary. The AI runs on Mettafy\'s own server, so this can take up to a minute.';

  @override
  String get compSummaryErrorTitle => 'We could not write the summary';

  @override
  String get compNothingToSummarise => 'Nothing to summarise yet';

  @override
  String get compNothingToSummariseBody =>
      'Say a little to the companion first, then come back here.';

  @override
  String get compBackToConversation => 'Back to the conversation';

  @override
  String get compThisConversation => 'This conversation';

  @override
  String get compRecommendedNext => 'Recommended next';

  @override
  String compActivityLine(String title, int minutes) {
    return '$title · $minutes min';
  }

  @override
  String compActivityLineReason(String title, int minutes, String reason) {
    return '$title · $minutes min · $reason';
  }

  @override
  String compMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String compMinutesReason(int minutes, String reason) {
    return '$minutes min · $reason';
  }

  @override
  String compActivitySuggested(int minutes) {
    return '$minutes min · suggested by your companion';
  }

  @override
  String get compTalkPersonTitle => 'Would talking to a person help?';

  @override
  String get compTalkPersonBody =>
      'If this keeps coming back, a psychologist or counsellor can work on it with you. The companion cannot replace that.';

  @override
  String get compSeeProfessionals => 'See professionals';

  @override
  String compSummaryLabelAi(String label) {
    return '$label. Written by AI from this conversation.';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label. Written from a fixed template because the AI was unavailable.';
  }

  @override
  String compLabelSentence(String label) {
    return '$label.';
  }

  @override
  String get compSummariesDisclaimer =>
      'Summaries are written by AI. They are not a clinical assessment.';

  @override
  String get compSessionSummary => 'Session summary';

  @override
  String get compAutomaticSummary => 'Automatic summary';

  @override
  String get compAiSummary => 'AI summary';

  @override
  String get compSaveToInsights => 'Save to insights';

  @override
  String get compDone => 'Done';

  @override
  String get compSavedToInsights => 'Saved to insights';

  @override
  String compIdentitySemantics(String title) {
    return '$title. AI, not a clinician.';
  }

  @override
  String get compOrbLabel => 'Companion orb';

  @override
  String get compPrivateAiNotClinician => 'Private · AI · not a clinician';

  @override
  String get compAiNotClinician => 'AI · not a clinician';

  @override
  String get compSources => 'Sources';

  @override
  String compSourceSemantics(String label) {
    return 'Source: $label. Opens details';
  }

  @override
  String get compNeedHelpTitle => 'Need help right now?';

  @override
  String compNeedHelpBody(String crisisLine) {
    return 'If you feel unsafe or in crisis, contact local emergency services or $crisisLine. They answer day and night.';
  }

  @override
  String get compSafetyQuestion => 'Are you safe right now?';

  @override
  String compSafetyBody(String crisisLine) {
    return 'You do not have to handle this alone. A trained person can talk with you now, free and confidential: $crisisLine.';
  }

  @override
  String get compGetHelpNow => 'Get help now';

  @override
  String get compFindProfessional => 'Find a professional';

  @override
  String get compSafeForNow => 'I am safe for now';

  @override
  String get compPrivateNotSaved =>
      'Private conversation · not saved to history';

  @override
  String compPrivateToYou(String when) {
    return 'Private to you · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String get compThinking => 'Companion is thinking';

  @override
  String get compAiRestingTitle => 'The AI is resting right now';

  @override
  String get compAiRestingBody =>
      'That was a fixed reply, not the AI. Your message is saved. Try again in a minute or two.';

  @override
  String get compCouldNotReplyTitle => 'The companion could not reply';

  @override
  String get compCouldNotReplyBody =>
      'Your message is saved. Try again, or come back later.';

  @override
  String get compRetry => 'Retry';

  @override
  String get compEmptyBody =>
      'Type, or use voice. Pick a starting point below if it helps.';

  @override
  String get compSafetyFirst => 'Safety first';

  @override
  String get compFixedReply => 'Fixed reply · the AI was unavailable';

  @override
  String get compYouSaid => 'You said';

  @override
  String get compCompanionSaid => 'Companion said';

  @override
  String get compConsentTitle => 'Allow the AI to read your messages?';

  @override
  String get compConsentBody =>
      'The companion needs your permission to process what you write with AI. It runs on Mettafy’s own server, is never used to diagnose, and you can turn it off in Privacy at any time.';

  @override
  String get compSaving => 'Saving…';

  @override
  String get compAllowContinue => 'Allow and continue';

  @override
  String get compHelpNow => 'Help now';

  @override
  String get compMessageField => 'Message your companion';

  @override
  String get compSwitchToVoice => 'Switch to voice';

  @override
  String get compShowWholeReply => 'Show the whole reply';

  @override
  String get compSend => 'Send';

  @override
  String get compHistoryPrivacy =>
      'Only you can see these. Professionals see a conversation only if you choose to share its summary.';

  @override
  String get compConvoActions => 'Delete or share this conversation';

  @override
  String get compNoConversations => 'No conversations';

  @override
  String get compNoConversationsBody =>
      'Conversations you keep appear here. Private conversations are never saved.';

  @override
  String get compAllDeleted => 'All conversations deleted';

  @override
  String get compDeleteAllConversations => 'Delete all conversations';

  @override
  String get compNotSummarised => 'Not summarised yet';

  @override
  String get compNotSummarisedBody =>
      'Open the conversation and choose End and summarise to add a short summary.';

  @override
  String get compContinueConversation => 'Continue conversation';

  @override
  String get compHistoryLoadError => 'We could not load your conversations';

  @override
  String get compCheckConnection => 'Check your connection and try again.';

  @override
  String get compConversations => 'Conversations';

  @override
  String get compHistorySubtitle =>
      'Summaries of what you talked about. Delete any of them whenever you like.';

  @override
  String get compBackToChat => 'Back to chat';

  @override
  String get compVoicePreviewTitle => 'Preview voice mode';

  @override
  String get compPreviewVoiceModes => 'Preview voice modes';

  @override
  String get compMinimiseVoice => 'Minimise voice';

  @override
  String get compVoiceSemantics => 'Voice. AI, not a clinician.';

  @override
  String get compVoice => 'Voice';

  @override
  String get compCaptionsOn => 'Captions on';

  @override
  String get compCaptionsOff => 'Captions off';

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
    return 'Get help now · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => 'Type instead';

  @override
  String get compEndVoice => 'End voice conversation';

  @override
  String get compTranscript => 'Transcript';

  @override
  String get compTranscriptNote =>
      'Saved with this conversation. Audio is not kept.';

  @override
  String get compYou => 'You';

  @override
  String get compTypeWhatYouWouldSay => 'Type what you would say';

  @override
  String get compBackToHome => 'Back to Home';

  @override
  String get compAiCompanion => 'AI companion';

  @override
  String get compPreviewStates => 'Preview companion states';

  @override
  String get compAnAiNotClinician => 'An AI, not a clinician';

  @override
  String get compPanelBody =>
      'It listens and suggests small next steps. It cannot diagnose, prescribe or change your care plan. Answers show their sources.';

  @override
  String get compGuides => 'Guides';

  @override
  String get compSummaryOfConversation => 'AI summary of this conversation';

  @override
  String get compSuggestedForYou => 'Suggested for you';

  @override
  String get compPrivacy => 'Privacy';

  @override
  String get compPrivateShort => 'Not saved to history, no summary kept.';

  @override
  String get compWellbeingDisclaimer =>
      'Mettafy supports wellbeing. It does not diagnose.';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => 'Indian languages';

  @override
  String get languageGlobalGroup => 'Other languages';

  @override
  String get languageCrisisTitle => 'Crisis information stays local';

  @override
  String languageCrisisBody(String crisisLine) {
    return 'Help now always shows $crisisLine and emergency services for India, whatever language you choose.';
  }

  @override
  String get languageAiTitle => 'The companion speaks your language';

  @override
  String get languageAiNote =>
      'The companion replies in the language you choose. Some answers may be simpler than in English while we improve it.';

  @override
  String get languageSaveFailed =>
      'Changed on this device. We couldn\'t save it to your account; it will try again next time.';

  @override
  String engageWelcomeDay(int day, int total) {
    return 'Day $day of $total';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return '$done of $total done';
  }

  @override
  String get engageMilestoneThanks => 'Thank you';

  @override
  String get engageRecapSee => 'See your insights';

  @override
  String get engageProgrammes => 'Programmes';

  @override
  String get engageProgrammesIntro =>
      'A few minutes a day for a set number of days. Go at your own pace: each day waits for you until you are ready.';

  @override
  String get engageProgrammesExploreBody =>
      'Guided days for sleep, calm and stress.';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return '$days days · $minutes min a day';
  }

  @override
  String get engageWhyCheck => 'Suggested from your recent check';

  @override
  String get engageWhyGoal => 'Fits a goal you chose';

  @override
  String get engageDraft => 'Draft · under clinical review';

  @override
  String get engageStart => 'Start programme';

  @override
  String get engageContinue => 'Continue';

  @override
  String engageProgress(int done, int total) {
    return '$done of $total days';
  }

  @override
  String engageDay(int n) {
    return 'Day $n';
  }

  @override
  String get engageDayOpens => 'Opens after the day before';

  @override
  String get engageOpenPractice => 'Open the practice';

  @override
  String get engageReflectOn => 'To reflect on';

  @override
  String engageMarkDone(int n) {
    return 'Mark day $n done';
  }

  @override
  String engageDayDone(int n) {
    return 'Day $n done.';
  }

  @override
  String get engageFinished => 'Finished. Keep whatever helped.';

  @override
  String get engageStartAgain => 'Start again';

  @override
  String get engageLeave => 'Stop this programme';

  @override
  String engageLeaveTitle(String title) {
    return 'Stop $title?';
  }

  @override
  String get engageLeaveBody =>
      'If you start it again later, it begins from day 1.';

  @override
  String get engageLeaveYes => 'Stop';

  @override
  String engageSwitchTitle(String title) {
    return 'Start $title?';
  }

  @override
  String engageSwitchBody(String current) {
    return 'This stops $current. One programme at a time keeps it light.';
  }

  @override
  String get engageSwitchYes => 'Start this one';

  @override
  String get engageTodayInProgramme => 'Today in your programme';

  @override
  String engageTry(String title) {
    return 'Try $title';
  }

  @override
  String get engageNotNow => 'Not now';

  @override
  String get engageNoProgrammes => 'No programmes yet';

  @override
  String get engageNoProgrammesBody =>
      'New programmes appear here once they have been reviewed.';

  @override
  String homeGoodMorning(String name) {
    return 'Good morning, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'Good afternoon, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'Good evening, $name';
  }

  @override
  String homeWelcomeName(String name) {
    return 'Welcome, $name';
  }

  @override
  String get homeGoodMorningPlain => 'Good morning';

  @override
  String get homeGoodAfternoonPlain => 'Good afternoon';

  @override
  String get homeGoodEveningPlain => 'Good evening';

  @override
  String get homeWelcomePlain => 'Welcome';

  @override
  String get homeNotifications => 'Notifications';

  @override
  String get homeYourProfile => 'Your profile';

  @override
  String get homeWebSubtitleNew =>
      'A few small steps make Mettafy yours. Take them in any order.';

  @override
  String get homeWebSubtitle =>
      'One activity left today, and Thursday’s consultation is confirmed.';

  @override
  String get homeDailyCheckIn => 'Daily check-in';

  @override
  String get homeContinueRoutine => 'Continue routine';

  @override
  String get homePreviewStates => 'Preview home states';

  @override
  String get homePreviewState => 'Preview home state';

  @override
  String get homeNotDiagnoseFooter =>
      'Mettafy supports wellbeing. It does not diagnose.';

  @override
  String get homeSignInToContinue => 'Sign in to continue';

  @override
  String get homeLeadNewUser => 'New User';

  @override
  String get homeLeadReturning => 'Returning User';

  @override
  String get homeLeadIncomplete => 'Incomplete Assessment';

  @override
  String get homeLeadCompleted => 'Completed Assessment';

  @override
  String get homeLeadAppointment => 'Upcoming Appointment';

  @override
  String get homeLeadInactive => 'No Recent Activity';

  @override
  String get homeLeadReview => 'Professional Review Recommended';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return '$count of $total check-ins this week';
  }

  @override
  String get homeOverviewEyebrowWide => 'Wellness overview · this week';

  @override
  String get homeThisWeek => 'This week';

  @override
  String get homeHeroTitle => 'Steadier evenings';

  @override
  String homeHeroBodyWide(int count, int days) {
    return 'You checked in on $count of the last $days days, and winding down is taking you less time than a fortnight ago.';
  }

  @override
  String homeHeroBody(int count, int days) {
    return 'You checked in on $count of the last $days days, and winding down is taking you less time.';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$count of $total';
  }

  @override
  String get homeStatCheckIns => 'Check-ins';

  @override
  String homeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get homeStatPractice => 'Practice';

  @override
  String get homeStatAverageSleep => 'Average sleep';

  @override
  String get homeSeeInsights => 'See insights';

  @override
  String get homeFirstStepsTitle => 'Three small steps to make this yours';

  @override
  String get homeFirstStepsBody =>
      'Take them in any order, or come back later.';

  @override
  String get homeFirstStepAccount => 'Create your account';

  @override
  String get homeFirstStepCheck => 'Take the wellbeing check';

  @override
  String get homeFirstStepBreathing => 'Try a breathing reset';

  @override
  String homeStepsDone(int done, int total) {
    return '$done of $total steps done';
  }

  @override
  String get homeResumeCheckTitle => 'Pick up your wellbeing check';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return '$answered of $total answered · about $minutes min left';
  }

  @override
  String homeAnswered(int answered, int total) {
    return '$answered of $total answered';
  }

  @override
  String get homeResumeCheckSaved =>
      'Your answers so far are saved on your account.';

  @override
  String get homeResume => 'Resume';

  @override
  String get homeResultReadyTitle => 'Your wellbeing check is ready';

  @override
  String get homeCompletedToday => 'Completed today';

  @override
  String get homeResultReadyBody =>
      'Most areas sit in a typical range. Sleep stands out as the one worth some attention.';

  @override
  String get homeScreeningNotDiagnosis =>
      'A screening result, not a diagnosis.';

  @override
  String get homeViewResults => 'View results';

  @override
  String get homeNoCatchUpTitle => 'No catching up needed';

  @override
  String get homeNoCatchUpBody =>
      'It has been a little while, and that is fine. Nothing was lost. Start with a single minute.';

  @override
  String get homeOneMinuteReset => 'One-minute reset';

  @override
  String get homeLighterPlan => 'Lighter plan';

  @override
  String get homeLighterPlanToast => 'Today is down to one short activity';

  @override
  String get homeReviewTitle => 'A professional view could help';

  @override
  String get homeReviewBody =>
      'Your recent screening suggests it may be worth talking things through with a qualified professional. This is a suggestion, not a diagnosis.';

  @override
  String get homeFindProfessional => 'Find a professional';

  @override
  String get homeNotNow => 'Not now';

  @override
  String get homeToday => 'Today';

  @override
  String get homeTomorrow => 'Tomorrow';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'In $days days',
      one: 'In 1 day',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return 'Appointment · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return 'Video consultation · $minutes min';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · Video, $minutes min';
  }

  @override
  String get homeDetails => 'Details';

  @override
  String get homeReschedule => 'Reschedule';

  @override
  String get homeJoinOpens => 'Join opens 10 minutes before the start.';

  @override
  String get homeAppointmentsEyebrow => 'Appointments';

  @override
  String get homeNothingBooked => 'Nothing booked';

  @override
  String get homeNothingBookedBody =>
      'When you want to talk to someone, you can find a time here.';

  @override
  String get homeMoodQuestion => 'How are you right now?';

  @override
  String get homeTapToCheckIn => 'Tap to check in';

  @override
  String homeCheckInSavedMood(String mood) {
    return 'Check-in saved · $mood';
  }

  @override
  String get homeAddDetail => 'Add detail';

  @override
  String get homeRoutineLoadError => 'Your routine didn’t load';

  @override
  String get homeDailyPlan => 'Daily activity plan';

  @override
  String get homeTodaysRoutine => 'Today’s routine';

  @override
  String homeDoneCount(int done, int total) {
    return '$done of $total done';
  }

  @override
  String get homeSeeAll => 'See all';

  @override
  String get homeNothingPlanned =>
      'Nothing planned for today. Rest counts too.';

  @override
  String homeRoutineMeta(String slot, int minutes) {
    return '$slot · $minutes min';
  }

  @override
  String homeRoutineMetaWeb(String slot, int minutes, String category) {
    return '$slot · $minutes min · $category';
  }

  @override
  String homeRoutineRowLabel(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String homeRoutineSkipped(String meta) {
    return '$meta · skipped';
  }

  @override
  String get homeReplaceOrSkip => 'Replace or skip';

  @override
  String get homeNotTodayTitle => 'Not today?';

  @override
  String get homeSwapShorter => 'Swap for something shorter';

  @override
  String get homeSwappedToast => 'Swapped for a 3-minute grounding';

  @override
  String get homeSkipKeepWeek => 'Skip for today';

  @override
  String get homeSkippedToast => 'Skipped. That is completely fine.';

  @override
  String get homeTalkItThrough => 'Talk it through';

  @override
  String get homeTalkPrompt => 'Want to talk it through?';

  @override
  String get homeAiCompanion => 'AI companion';

  @override
  String get homeHumanSupport => 'Human support';

  @override
  String get homeAiNotClinician => 'AI · not a clinician';

  @override
  String get homeCompanionPrompt =>
      'Whatever is on your mind, you can talk it through here, in your own words.';

  @override
  String get homeContinueConversation => 'Continue the conversation';

  @override
  String get homeTalkByVoice => 'Talk by voice';

  @override
  String get homeMoodWeekFew =>
      'Check in on a few more days to see your week take shape.';

  @override
  String get homeMoodWeekSteady => 'Steady across the days you checked in.';

  @override
  String homeMoodWeekRange(String low, String high) {
    return 'Lowest on $low, highest on $high.';
  }

  @override
  String get homeMoodMonthFew =>
      'A few more weeks of check-ins will show your trend.';

  @override
  String get homeMoodMonthUp =>
      'A gentle upward drift over the last few weeks.';

  @override
  String get homeMoodMonthDown => 'A little lower than a few weeks ago.';

  @override
  String get homeMoodMonthSteady => 'Fairly steady over the last few weeks.';

  @override
  String get homeMoodThisWeek => 'Mood this week';

  @override
  String get homeMoodThisMonth => 'Mood this month';

  @override
  String get homeRangeWeek => 'Week';

  @override
  String get homeRangeMonth => 'Month';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title. $summary';
  }

  @override
  String get homeAssessmentSummary => 'Assessment summary';

  @override
  String get homeMoodCheckTypical => 'Mood check · typical range';

  @override
  String get homeTodayScreening => 'Today · a screening, not a diagnosis';

  @override
  String get homeResultTypicalLabel =>
      'Result in the typical part of the range';

  @override
  String get homeWellbeingCheck => 'Wellbeing check';

  @override
  String get homeSleepThisWeek => 'Sleep this week';

  @override
  String get homeSleep => 'Sleep';

  @override
  String get homeAverage => 'average';

  @override
  String homeSleepChartLabel(String average) {
    return 'Sleep each night this week, from your check-ins. Average $average.';
  }

  @override
  String homeSleepLongest(String day) {
    return 'Longest on $day, from your check-in answers.';
  }

  @override
  String get homeSleepEmpty =>
      'Answer the sleep question in your check-in to see your nights here.';

  @override
  String get homeSupportTitle => 'Support, when you want it';

  @override
  String get homeSupportBody =>
      'Psychiatrists, psychologists and counsellors with time this week.';

  @override
  String get homeNeedHelpNow => 'Need help right now?';

  @override
  String homeContactEmergency(String crisisLine) {
    return 'Contact local emergency services or $crisisLine.';
  }

  @override
  String get homeEyebrow => 'Home';

  @override
  String get homeCheckInSubtitle =>
      'A minute to notice how you are. Only the mood is needed; everything else is optional.';

  @override
  String get homeCancel => 'Cancel';

  @override
  String get homeSaveCheckIn => 'Save check-in';

  @override
  String get homeScaleEnergyQuestion => 'How is your energy?';

  @override
  String get homeEnergyLow => 'Low';

  @override
  String get homeEnergySteady => 'Steady';

  @override
  String get homeEnergyHigh => 'High';

  @override
  String get homeScaleSleepQuestion => 'How did you sleep last night?';

  @override
  String get homeSleepPoorly => 'Poorly';

  @override
  String get homeSleepLightly => 'Lightly';

  @override
  String get homeSleepOkay => 'Okay';

  @override
  String get homeSleepWell => 'Well';

  @override
  String get homeScaleStressQuestion => 'How much stress have you felt today?';

  @override
  String get homeStressVeryLittle => 'Very little';

  @override
  String get homeStressSome => 'Some';

  @override
  String get homeStressQuiteALot => 'Quite a lot';

  @override
  String get homeChooseOne => 'Choose one';

  @override
  String get homeOptional => 'Optional';

  @override
  String get homeNoteLabel => 'Anything you want to remember? (optional)';

  @override
  String get homeNoteHint => 'A word or a few lines about today';

  @override
  String get homeNoteHelper => 'Only you can see this note.';

  @override
  String get homeCheckInPrivacy =>
      'Check-ins help you notice patterns over time. They are private to you and are not a diagnosis. Skip anything you like.';

  @override
  String get homeSupportSheetTitle => 'You don’t have to face this alone';

  @override
  String get homeSupportSheetBody =>
      'Your check-in is saved. What you wrote sounds really hard. If you might act on thoughts of harming yourself, or you are not safe right now, please talk to someone now.';

  @override
  String get homeCall => 'Call';

  @override
  String get homeMoreHelp => 'More ways to get help now';

  @override
  String get homeBackToHome => 'Back to Home';

  @override
  String get homeNotEmergency =>
      'Mettafy is not an emergency service and does not monitor check-ins.';

  @override
  String get homeConnectionError => 'Check your connection and try again.';

  @override
  String get homeMarkAllRead => 'Mark all as read';

  @override
  String get homeNotificationSettings => 'Notification settings';

  @override
  String get homeNotificationsNew => 'New';

  @override
  String get homeNotificationsEarlier => 'Earlier';

  @override
  String get homeAllCaughtUpSentence => 'You are all caught up.';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new since you last looked.',
      one: '1 new since you last looked.',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title. $body. $when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return 'Unread. $title. $body. $when';
  }

  @override
  String get homeNotificationPrivacy =>
      'Notifications never show results, professional names or conversation text on your lock screen.';

  @override
  String get homeFilterAll => 'All';

  @override
  String get homeFilterUnread => 'Unread';

  @override
  String homeFilterUnreadCount(int count) {
    return 'Unread · $count';
  }

  @override
  String get homeAllCaughtUp => 'You are all caught up';

  @override
  String get homeAllCaughtUpBody =>
      'New reminders and updates will appear here.';

  @override
  String get homeNothingHereYet => 'Nothing here yet';

  @override
  String get homeNothingHereYetBody =>
      'Reminders, appointment updates and your weekly review will appear here.';

  @override
  String get homeShowAll => 'Show all';

  @override
  String get homeNotificationsLoadError =>
      'We could not load your notifications';

  @override
  String get homeJustNow => 'Just now';

  @override
  String homeMinutesAgo(int minutes) {
    return '$minutes min ago';
  }

  @override
  String homeHoursAgo(int hours) {
    return '$hours h ago';
  }

  @override
  String get homeYesterday => 'Yesterday';

  @override
  String get homeSkyNoteWaiting =>
      'A note from last night\'s you is waiting below.';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '1 minute',
    );
    return '$_temp0 of practice this week. It all adds up.';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return 'You checked in on $_temp0 this week.';
  }

  @override
  String get homeSkyFresh => 'One small step is enough today.';

  @override
  String get homeSkyCaredToday =>
      'You have already made time for yourself today.';

  @override
  String get homeMoodReplyLow =>
      'Thank you for telling me. Let\'s keep today small and kind.';

  @override
  String get homeMoodReplyOkay =>
      'Thanks for checking in. Here\'s something steady for you.';

  @override
  String get homeMoodReplyHigh => 'Lovely. Let\'s help that feeling last.';

  @override
  String get homeSupportStripTitle => 'Want to talk to someone?';

  @override
  String get homeSupportStripBody =>
      'Free, confidential support is there any time.';

  @override
  String get homeSupportStripAction => 'Support';

  @override
  String get homeMomentEyebrow => 'Your moment for today';

  @override
  String get homeMomentWhyLow =>
      'Small and steady, for when things feel heavy. Nothing to get right.';

  @override
  String get homeMomentWhyHigh =>
      'Good moments last longer when you stop to notice them.';

  @override
  String get homeMomentDone => 'Done today. Anything more is a bonus.';

  @override
  String get homeMomentBegin => 'Begin';

  @override
  String get homeMomentOtherIdeas => 'Other ideas';

  @override
  String get homeMomentFewerIdeas => 'Fewer ideas';

  @override
  String get homeMomentOrIfYouPrefer => 'Or, if you prefer';

  @override
  String get homeMomentAllDone =>
      'Today\'s plan is done. Anything more is a bonus.';

  @override
  String get homeMomentExplore => 'Explore practices';

  @override
  String get homeSkyTitle => 'Your sky';

  @override
  String get homeSkyStay => 'Stars stay. Always.';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count moments of care so far',
      one: '1 moment of care so far',
      zero: 'Your first star is one moment away',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return 'Every practice and check-in adds a star. A new constellation forms at $next.';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stars',
      one: '1 star',
    );
    return '$_temp0, one for each moment of care';
  }

  @override
  String get homeFollowEyebrow => 'Picking up where you left off';

  @override
  String get homeFollowBetter => 'Better than I thought';

  @override
  String get homeFollowStill => 'Still on my mind';

  @override
  String get homeFollowTalk => 'Talk it through';

  @override
  String get homeFollowBetterReply =>
      'Glad it went better than you feared. Worth remembering next time.';

  @override
  String get homeFollowStillReply =>
      'That\'s okay. Putting it down for a few minutes can help, or we can talk it through.';

  @override
  String get homePatternEyebrow => 'Your pattern is taking shape';

  @override
  String get homePatternBadge => 'What helps you most · coming soon';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more check-ins',
      one: 'One more check-in',
    );
    return '$_temp0 and your first pattern appears here, like which practice lifts your evenings.';
  }

  @override
  String get homePatternReadyTitle => 'Your first pattern is ready';

  @override
  String get homePatternReadyBody =>
      'See what tends to lift your days, from your own check-ins.';

  @override
  String get homeThoughtEyebrow => 'Today\'s thought';

  @override
  String get homeThoughtAnother => 'Another thought';

  @override
  String get homeThought1Head => 'Name it to tame it.';

  @override
  String get homeThought1Body =>
      'Putting a feeling into words can make it feel a little smaller.';

  @override
  String get homeThought2Head => 'Rest is part of the work.';

  @override
  String get homeThought2Body => 'A pause now is how you keep going later.';

  @override
  String get homeThought3Head => 'Your breath is always with you.';

  @override
  String get homeThought3Body => 'A slow out-breath helps your body settle.';

  @override
  String get homeThought4Head => 'Small counts.';

  @override
  String get homeThought4Body =>
      'Two minutes of something kind is still something kind.';

  @override
  String get homeThought5Head => 'Feelings are visitors.';

  @override
  String get homeThought5Body =>
      'They arrive, they stay a while, and they move on.';

  @override
  String get homeThought6Head => 'Be a friend to yourself.';

  @override
  String get homeThought6Body =>
      'What would you say to a friend who had your day? Try saying it to you.';

  @override
  String get homeThought7Head => 'Notice one good thing.';

  @override
  String get homeThought7Body =>
      'It doesn\'t have to be big. A warm cup, a kind word, a bit of sky.';

  @override
  String get homeNoteEyebrowWrite => 'A note to tomorrow-you';

  @override
  String get homeNoteEyebrowRead => 'A note from last night';

  @override
  String get homeNotePrompt => 'Leave one kind line for the morning';

  @override
  String get homeTomorrowNoteHint => 'You handled today. Go slow.';

  @override
  String get homeNoteSave => 'Keep it for tomorrow';

  @override
  String get homeNoteSaved =>
      'Saved. It will be waiting for you when you wake up.';

  @override
  String get homeNoteChange => 'Write a new one';

  @override
  String homeNoteWritten(String time) {
    return 'Written by you at $time';
  }

  @override
  String get homeNoteNotSaved => 'Your note wasn\'t saved. Please try again.';

  @override
  String get homeRhythmTitle => 'When would you like a gentle check-in?';

  @override
  String get homeRhythmBody =>
      'Only at times you pick, never more than twice a day. You can change it any time in Settings.';

  @override
  String get homeRhythmMornings => 'Mornings';

  @override
  String get homeRhythmEvenings => 'Evenings';

  @override
  String get homeRhythmBoth => 'Both';

  @override
  String get homeRhythmNotNow => 'Not now';

  @override
  String get homeRhythmSaved =>
      'Done. You can change the times any time in Settings.';

  @override
  String get homeRhythmOff =>
      'No check-ins. Mettafy is here whenever you open it.';

  @override
  String homeCompany(int count) {
    return '$count people took a calm moment with Mettafy in the last hour';
  }

  @override
  String get homeWeekMoodDays => 'Mood on the days you checked in';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day: $mood';
  }

  @override
  String get homeWeekNoCheckIn => 'no check-in';

  @override
  String homeTomorrowEyebrow(String day) {
    return 'Tomorrow · $day';
  }

  @override
  String get homeTomorrowWaits => 'It will be here whenever you are ready.';

  @override
  String get insRangeWeek => 'Week';

  @override
  String get insRangeMonth => 'Month';

  @override
  String get insRangeQuarter => '3 months';

  @override
  String get insRangeWeekPhrase => 'this week';

  @override
  String get insRangeMonthPhrase => 'the last four weeks';

  @override
  String get insRangeQuarterPhrase => 'the last three months';

  @override
  String insPeriod(String start, String end) {
    return '$start to $end';
  }

  @override
  String get insMetricMood => 'Mood';

  @override
  String get insMetricSleep => 'Sleep';

  @override
  String get insMetricStress => 'Stress';

  @override
  String get insMetricEnergy => 'Energy';

  @override
  String get insMetricPractice => 'Practice';

  @override
  String get insMetricCheckins => 'Check-ins';

  @override
  String get insLegendMood => 'Mood, self-rated';

  @override
  String get insLegendSleep => 'Sleep, hours (estimated)';

  @override
  String get insLegendStress => 'Stress, self-rated';

  @override
  String get insLegendEnergy => 'Energy, self-rated';

  @override
  String get insLegendPractice => 'Practice, minutes';

  @override
  String get insLegendCheckins => 'Check-ins';

  @override
  String insMinutes(int count) {
    return '$count min';
  }

  @override
  String get insCheckedIn => 'Checked in';

  @override
  String get insNoCheckIn => 'No check-in';

  @override
  String insDaysOfTotal(int count, int total) {
    return '$count of $total days';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$count of $total';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return '$hours h $minutes m';
  }

  @override
  String get insYouAddedNote => 'You added a note.';

  @override
  String get insUsualForming => 'Your usual range is still forming.';

  @override
  String insUsualClose(String value) {
    return 'Close to your usual ($value).';
  }

  @override
  String insUsualLower(String value) {
    return 'A little lower than your usual ($value).';
  }

  @override
  String insUsualHigher(String value) {
    return 'A little higher than your usual ($value).';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric: no entries for $range.';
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
    return '$metric over $range. Lowest $low on $lowDay, highest $high on $highDay. $baseline';
  }

  @override
  String insChartEvent(String day, String note) {
    return '$day, $note';
  }

  @override
  String insChartWithMarkers(String summary, String markers) {
    return '$summary Marked: $markers';
  }

  @override
  String get insSeeTrend => 'See the trend';

  @override
  String get insFindProfessional => 'Find a professional';

  @override
  String get insSignInToContinue => 'Sign in to continue';

  @override
  String get insStateReady => 'Overview with data';

  @override
  String get insStateLoading => 'Loading';

  @override
  String get insStateEmpty => 'Empty · no check-ins yet';

  @override
  String get insStateInsufficient =>
      'Building baseline · fewer than 3 check-ins';

  @override
  String get insStateConsent => 'Trends consent needed';

  @override
  String get insStateUpgrade => 'Needs Mettafy Pro · 3-month view';

  @override
  String get insStateError => 'Error';

  @override
  String get insSectionMoodStress => 'Mood and stress';

  @override
  String get insSectionMoodStressDesc =>
      'Averages and how many days you added a note (never the note itself)';

  @override
  String get insSectionSleep => 'Sleep';

  @override
  String get insSectionSleepDesc => 'Average hours and nights below your usual';

  @override
  String get insSectionPractice => 'Practice and routine';

  @override
  String get insSectionPracticeDesc => 'Sessions and minutes';

  @override
  String get insSectionCheckins => 'Check-in consistency';

  @override
  String get insSectionCheckinsDesc => 'How many days you checked in';

  @override
  String get insSectionNotes => 'Your check-in notes';

  @override
  String get insSectionNotesDesc =>
      'Off by default. Notes stay private unless you include them';

  @override
  String get insSectionScreenings => 'Screening results';

  @override
  String get insSectionScreeningsDesc =>
      'Latest results only. A screening result, not a diagnosis';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary Compared with $metric: $reading';
  }

  @override
  String get insLegendUsualRange => 'Your usual range';

  @override
  String get insLegendNoted => 'Something you noted';

  @override
  String get insTableUsualForming => 'Usual still forming';

  @override
  String get insTableNearUsual => 'Near your usual';

  @override
  String get insTableAboveUsual => 'Above your usual';

  @override
  String get insTableBelowUsual => 'Below your usual';

  @override
  String get insTableDay => 'Day';

  @override
  String get insTableDate => 'Date';

  @override
  String get insTableCompared => 'Compared with usual';

  @override
  String get insTableNoEntry => 'No entry';

  @override
  String get insTableNotEstimated => 'Not estimated';

  @override
  String get insTimeRange => 'Time range';

  @override
  String get insCaptionWeek => 'This week';

  @override
  String get insCaptionMonth => 'Last 4 weeks';

  @override
  String get insCaptionQuarter => 'Last 3 months';

  @override
  String insOpenTrend(String metric) {
    return '$metric, open the detailed trend';
  }

  @override
  String insCheckinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count check-ins',
      one: '1 check-in',
    );
    return '$_temp0';
  }

  @override
  String insTwoSentences(String first, String second) {
    return '$first $second';
  }

  @override
  String get insOutOfFive => 'of 5';

  @override
  String insUsualFormingProgress(String progress) {
    return 'Usual range forming · $progress';
  }

  @override
  String get insHeatLess => 'Less';

  @override
  String get insHeatMoreMinutes => 'More minutes';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return 'Practice on $days of the last $total days';
  }

  @override
  String get insCheckinConsistency => 'Check-in consistency';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return 'Checked in on $days of the last $total days';
  }

  @override
  String get insMissedDaysNote =>
      'Missed days are fine. Trends use what is there and never fill gaps with estimates.';

  @override
  String get insPersonalGoals => 'Personal goals';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title: $caption';
  }

  @override
  String get insHowWorkedOut => 'How this was worked out';

  @override
  String get insHideHowWorkedOut => 'Hide how this was worked out';

  @override
  String get insFactUsed => 'What it used';

  @override
  String get insFactWhen => 'When';

  @override
  String get insFactMayMean => 'What it may mean';

  @override
  String get insFactCannotTell => 'What it cannot tell you';

  @override
  String get insNotNow => 'Not now';

  @override
  String get insReviewPromptNote =>
      'A suggestion, not a diagnosis. Nothing is shared unless you choose to.';

  @override
  String get insInsufficientTitle => 'Nearly enough for a trend';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count check-ins',
      two: 'Two check-ins',
      one: 'One check-in',
      zero: 'No check-ins',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more',
      one: 'One more',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return '$soFar so far. $more and we can draw your first line without guessing.';
  }

  @override
  String get insCheckInNow => 'Check in now';

  @override
  String get insInsufficientNote => 'We never fill gaps with estimates.';

  @override
  String get insConsentTitle => 'Turn on trends and insights';

  @override
  String get insConsentBody =>
      'Insights compare your own check-ins and practice with your usual, and point out patterns. Nothing is shared with anyone.';

  @override
  String get insConsentCta => 'Turn on insights';

  @override
  String get insConsentNote =>
      'You can turn this off at any time in Privacy settings.';

  @override
  String get insErrorTitle => 'We could not load your insights';

  @override
  String get insErrorBody =>
      'This is a problem on our side or with the connection. Your data is safe.';

  @override
  String get insTryAgain => 'Try again';

  @override
  String get insErrorNote =>
      'Still not working? Check-ins you make now will be added once we are back.';

  @override
  String get insEmptyTitle => 'Your trends start here';

  @override
  String get insEmptyBody =>
      'Check in a few times and this page fills with your own patterns: mood, sleep and practice.';

  @override
  String get insEmptyCta => 'Do a first check-in';

  @override
  String get insEmptyNote => 'It takes about ten seconds.';

  @override
  String insCheckinsDone(int done, int total) {
    return '$done of $total check-ins done';
  }

  @override
  String get insLoading => 'Loading your insights';

  @override
  String get insStatePickerTitle => 'Preview insights state';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first and $second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day: $note';
  }

  @override
  String get insCompareWith => 'Compare with';

  @override
  String get insUsualFormingTitle => 'Your usual range is still forming';

  @override
  String insUsualFormingBody(String metric) {
    return 'We set it from 14 days of $metric ratings. Until then the line shows only what you entered, and we make no comparisons.';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return 'Usual range: $progress';
  }

  @override
  String insDaysAWeek(String count) {
    return '$count days a week';
  }

  @override
  String insPerWeek(String value) {
    return '$value a week';
  }

  @override
  String get insComparedWithUsual => 'Compared with your usual';

  @override
  String get insYourUsual => 'Your usual';

  @override
  String get insUsualExplained =>
      'Your usual is the middle of your own entries over the four weeks before this week.';

  @override
  String get insExplainShows => 'What this shows';

  @override
  String get insExplainNotShow => 'What it does not show';

  @override
  String get insExplainNext => 'What you could do next';

  @override
  String get insThingsNoted => 'Things you noted';

  @override
  String get insNothingNoted =>
      'Nothing noted in this period. Days you add a note to a check-in are marked here and on the chart; the note itself stays private.';

  @override
  String get insKeepItGoing => 'Keep it going';

  @override
  String get insRelatedActivities => 'Related activities';

  @override
  String insActivityMeta(int minutes, String category) {
    return '$minutes min · $category';
  }

  @override
  String get insShareView => 'Share this view with a professional';

  @override
  String get insReportWeekly => 'Weekly report';

  @override
  String get insReportMonthly => 'Monthly report';

  @override
  String get insReportQuarterly => 'Three-month summary';

  @override
  String get insExportCopied =>
      'Summary copied. PDF export is not ready in this version yet.';

  @override
  String get insQuarterlyUpgradeTitle =>
      'The quarterly report comes with Mettafy Pro';

  @override
  String get insUseMonthlyReport => 'Use the monthly report';

  @override
  String get insReportLoadFailed => 'We could not load your report';

  @override
  String get insCheckConnection => 'Check your connection and try again.';

  @override
  String get insReportLoading => 'Loading your report';

  @override
  String get insStatCheckins => 'Check-ins';

  @override
  String get insStatPractice => 'Practice';

  @override
  String get insStatAvgSleep => 'Avg sleep';

  @override
  String get insWentWell => 'What went well';

  @override
  String get insWorthNoticing => 'Worth noticing';

  @override
  String get insSuggestionNextWeek => 'SUGGESTION FOR NEXT WEEK';

  @override
  String get insSuggestion => 'SUGGESTION';

  @override
  String get insUpdateRoutine => 'Update my routine';

  @override
  String get insTryIt => 'Try it';

  @override
  String get insReportFootnote =>
      'Built from your own check-ins and activity. Not a clinical assessment. Weekly, monthly and three-month reports follow the same format.';

  @override
  String get insShareWithPro => 'Share with a professional';

  @override
  String get insShareIntro =>
      'Choose what goes in. Nothing is sent until you agree below, and you can withdraw access later.';

  @override
  String insSharedWith(String name) {
    return 'Shared with $name';
  }

  @override
  String get insSharedWithGeneric => 'Shared with your professional';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'They see only the $count sections you chose, for $period.',
      one: 'They see only the 1 section you chose, for $period.',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => 'Withdraw';

  @override
  String get insWithdrawn =>
      'Access withdrawn. The summary is no longer shared.';

  @override
  String get insWhatToInclude => 'What to include';

  @override
  String get insSendTo => 'Send to';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · your care team';
  }

  @override
  String get insNobodyDownload => 'Nobody, I will download it';

  @override
  String get insKeepCopy => 'Keep a copy for yourself';

  @override
  String get insPreviewWhatTheySee => 'Preview what they will see';

  @override
  String get insPreview => 'Preview';

  @override
  String get insChooseOneSection => 'Choose at least one section to continue.';

  @override
  String get insShareSummary => 'Share summary';

  @override
  String get insExportPdf => 'Export PDF';

  @override
  String insConsentAgree(String name) {
    return 'I agree to share this summary with $name.';
  }

  @override
  String get insConsentDetail =>
      'They will see only the sections above. I can withdraw access at any time in Privacy settings.';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => 'Checked';

  @override
  String get insNotChecked => 'Not checked';

  @override
  String get insPreviewNotes =>
      'Your check-in notes from this period, shown in full.';

  @override
  String get insPreviewScreenings =>
      'Your latest screening results. A screening result, not a diagnosis.';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return 'Self-reported data shared by $name with consent. Not a clinical assessment.';
  }

  @override
  String insNotIncluded(String sections) {
    return 'Not included: $sections.';
  }

  @override
  String get insNotIncludedNothing => 'Not included: nothing left out.';

  @override
  String get insTitle => 'Insights';

  @override
  String get insWhatWeNoticed => 'What we noticed';

  @override
  String get insOverviewFootnote =>
      'Built from your own check-ins and activity. Not a clinical assessment.';

  @override
  String get insViewAsChart => 'View as chart';

  @override
  String get insViewAsTable => 'View as table';

  @override
  String get insDownloadPdf => 'Download as PDF';

  @override
  String get insWebSubtitle =>
      'Your own patterns, compared with your usual. Built from your check-ins and activity.';

  @override
  String get insPreviewStates => 'Preview insights states';

  @override
  String get insStatCheckinDays => 'Check-in days';

  @override
  String get insStatAverageSleep => 'Average sleep';

  @override
  String get insStatAverageMood => 'Average mood, out of 5';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source. $period.';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period. Keep it for yourself or share it with someone in your care team.';
  }

  @override
  String get insDownloadPdfShort => 'Download PDF';

  @override
  String get onbTagline => 'Feel steadier, one day at a time';

  @override
  String get onbSplashOpening => 'Mettafy is opening';

  @override
  String onbStepOf(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get onbBack => 'Back';

  @override
  String get onbSkip => 'Skip';

  @override
  String get onbContinue => 'Continue';

  @override
  String get onbOptional => 'Optional';

  @override
  String get onbDone => 'Done';

  @override
  String get onbWelcomeOrbLabel => 'The Mettafy companion';

  @override
  String get onbWelcomeBody =>
      'A companion for your mind: check in, practise, and reach a professional when you want one.';

  @override
  String get onbCreateAccount => 'Create your account';

  @override
  String get onbHaveAccount => 'I already have an account';

  @override
  String get onbWelcomeAdultsNote =>
      'For adults aged 18 and over. Mettafy supports your wellbeing and does not replace professional care.';

  @override
  String get onbProSignInLink => 'Professional sign-in';

  @override
  String get onbAdminSignInLink => 'Admin sign-in';

  @override
  String get onbWelcomeStoryTitle =>
      'An intelligent companion for everyday mental wellbeing';

  @override
  String get onbWelcomeStoryBody =>
      'Screening, daily practice and human care, in one calm place. Use it on your phone, tablet or computer.';

  @override
  String get onbStoryTitle => 'A few questions, so this feels like yours';

  @override
  String get onbStoryBody =>
      'About five minutes. Skip anything you would rather not answer, and pick it up later on your phone.';

  @override
  String get onbStoryPointPrivate => 'Your answers are private to you';

  @override
  String get onbStoryPointScreening =>
      'Screening supports you. It never diagnoses';

  @override
  String get onbStoryPointDevices => 'Start here, finish on any device';

  @override
  String get onbStoryPointTwoStep => 'Two-step verification on every sign-in';

  @override
  String get onbAccountEye => 'Account';

  @override
  String get onbAccountTitle => 'Create your account';

  @override
  String get onbAccountBody =>
      'Your email is how you sign in and recover your account. Nobody else sees it.';

  @override
  String get onbAccountCta => 'Create account';

  @override
  String get onbAccountErrorTitle => 'We couldn\'t create your account';

  @override
  String get onbFirstNameLabel => 'First name';

  @override
  String get onbFirstNameHint => 'What should we call you?';

  @override
  String get onbEmailLabel => 'Email address';

  @override
  String get onbEmailHint => 'you@example.com';

  @override
  String get onbPasswordLabel => 'Password';

  @override
  String get onbPasswordHint => 'Choose a password';

  @override
  String get onbPasswordHelper =>
      'At least 12 characters. A short phrase works well.';

  @override
  String get onbNameError => 'Tell us what to call you';

  @override
  String get onbEmailRequired => 'Enter your email address';

  @override
  String get onbEmailInvalid =>
      'Check the email address. It should look like you@example.com';

  @override
  String get onbPasswordError =>
      'Use at least 12 characters. A short phrase works well.';

  @override
  String get onbLoginEye => 'Log in';

  @override
  String get onbLoginTitle => 'Welcome back';

  @override
  String get onbLoginBody => 'Pick up where you left off.';

  @override
  String get onbLoginCta => 'Log in';

  @override
  String get onbLoginForgot => 'Forgot your password?';

  @override
  String get onbSignInStoryBody =>
      'Pick up where you left off: your routine, your check-ins and anything you have saved.';

  @override
  String get onbSignInEmailInvalid => 'Check the email address';

  @override
  String get onbPasswordRequired => 'Enter your password';

  @override
  String get onbRecoveryCodeError => 'Enter the full recovery code';

  @override
  String get onbCodeError => 'Enter the 6 digits from your authenticator app';

  @override
  String get onbForgotToast =>
      'If that email has an account, a reset link is on its way.';

  @override
  String get onbProStoryTitle =>
      'Your clients, with only what they chose to share';

  @override
  String get onbProStoryBody =>
      'Sign in to your Mettafy workspace to see appointments, shared screenings and care plans.';

  @override
  String get onbProStoryPointClients => 'Clients decide what you can see';

  @override
  String get onbProStoryPointRecorded => 'Every access is recorded';

  @override
  String get onbAdminStoryTitle => 'Run Mettafy safely';

  @override
  String get onbAdminStoryBody =>
      'Content, instruments, people and policies. Admins never see note or conversation text.';

  @override
  String get onbAdminStoryPointRoles =>
      'Role-based access, enforced on the server';

  @override
  String get onbAdminStoryPointAudit =>
      'Every action is recorded in the audit log';

  @override
  String get onbProSignInEye => 'Professional workspace';

  @override
  String get onbProSignInTitle => 'Sign in to your workspace';

  @override
  String get onbProSignInBody =>
      'Use your verified work account. A second step follows to keep your clients safe.';

  @override
  String get onbAdminSignInEye => 'Administration';

  @override
  String get onbAdminSignInTitle => 'Sign in to the admin console';

  @override
  String get onbAdminSignInBody =>
      'Use your administrator account. A second step follows on every sign-in.';

  @override
  String get onbSignInErrorTitle => 'That didn\'t work';

  @override
  String get onbWorkEmailLabel => 'Work email';

  @override
  String get onbSignInPasswordHint => 'Your password';

  @override
  String get onbNewToMettafy => 'New to Mettafy?';

  @override
  String get onbCreateAnAccount => 'Create an account';

  @override
  String get onbWorkspaceAccountsNote =>
      'Workspace accounts are created by Mettafy after verification. If you need access, ask your organisation’s administrator.';

  @override
  String get onbTwoStepTitle => 'Two-step verification';

  @override
  String get onbVerifyAndSignIn => 'Verify and sign in';

  @override
  String get onbUseAuthenticator => 'Use my authenticator app instead';

  @override
  String get onbUseRecoveryCode => 'Use a recovery code instead';

  @override
  String get onbSecondStepEye => 'Second step';

  @override
  String get onbRecoveryTitle => 'Enter a recovery code';

  @override
  String get onbCodeTitle => 'Enter the code from your app';

  @override
  String get onbRecoveryBody =>
      'Use one of the recovery codes you saved when you set up verification. Each code works once.';

  @override
  String get onbCodeBody =>
      'Open your authenticator app and type the 6-digit code shown for Mettafy.';

  @override
  String get onbRecoveryCodeLabel => 'Recovery code';

  @override
  String get onbCodeLabel => '6-digit code';

  @override
  String get onbAdminTwoStepNote =>
      'Admin accounts always use two-step verification. Signing in from a new device is recorded in the audit log.';

  @override
  String get onbProTwoStepNote =>
      'Professional accounts always use two-step verification, because they open other people’s shared information.';

  @override
  String get onbAgeEye => 'Eligibility';

  @override
  String get onbAgeTitle => 'Are you 18 or older?';

  @override
  String get onbAgeBody =>
      'Mettafy is designed for adults. We ask once and keep only your answer.';

  @override
  String get onbAgeYes => 'Yes, I am 18 or older';

  @override
  String get onbAgeNo => 'No, I am under 18';

  @override
  String get onbUnderageTitle => 'Mettafy is made for adults';

  @override
  String get onbUnderageBody =>
      'Thank you for telling us. Mettafy is designed for people aged 18 and over, so we cannot set up an account for you. We have not kept the details you entered.';

  @override
  String get onbUnderageSupportTitle => 'Someone to talk to, any time';

  @override
  String get onbUnderageSupportBody =>
      'If things feel heavy, free and confidential support is available now.';

  @override
  String get onbGetHelp => 'Get help';

  @override
  String get onbUnderageBackToStart => 'Back to the start';

  @override
  String get onbUnderageWrongAnswer => 'I chose the wrong answer';

  @override
  String get onbLanguageEye => 'Language';

  @override
  String get onbLanguageTitle => 'Which language feels most natural?';

  @override
  String get onbLanguageBody => 'You can change this at any time in Settings.';

  @override
  String get onbAccessTitle => 'Comfort and access';

  @override
  String get onbAccessBody => 'Set these now or any time in Settings.';

  @override
  String get onbAccessLargerText => 'Larger text';

  @override
  String get onbAccessLargerTextBody => 'Bigger type across the app';

  @override
  String get onbAccessReduceMotion => 'Reduce motion';

  @override
  String get onbAccessReduceMotionBody =>
      'Calmer screens with fewer animations';

  @override
  String get onbAccessCaptions => 'Captions and transcripts';

  @override
  String get onbAccessCaptionsBody => 'Shown on every audio and video session';

  @override
  String get onbIntroEye => 'How it works';

  @override
  String get onbIntroTitle => 'What Mettafy can do with you';

  @override
  String get onbIntroBody =>
      'Four kinds of support, used together or one at a time.';

  @override
  String get onbIntroUnderstandTitle => 'Understand where you are';

  @override
  String get onbIntroUnderstandBody =>
      'Short wellbeing checks that give you a picture, never a diagnosis.';

  @override
  String get onbIntroPractiseTitle => 'Practise a little each day';

  @override
  String get onbIntroPractiseBody =>
      'Yoga, breathing, meditation and sleep support sized to your day.';

  @override
  String get onbIntroThinkTitle => 'Think out loud';

  @override
  String get onbIntroThinkBody =>
      'An AI companion to talk things through at any hour.';

  @override
  String get onbIntroPersonTitle => 'Reach a person';

  @override
  String get onbIntroPersonBody =>
      'Psychiatrists, psychologists and counsellors when you want human care.';

  @override
  String get onbGoalsEye => 'Your goals';

  @override
  String get onbGoalsTitle => 'What would you like more of?';

  @override
  String get onbGoalsBody =>
      'Choose as many as fit. This shapes your first routine.';

  @override
  String get onbGoalSleep => 'Sleep better';

  @override
  String get onbGoalCalm => 'Feel calmer';

  @override
  String get onbGoalStress => 'Handle stress';

  @override
  String get onbGoalMood => 'Lift my mood';

  @override
  String get onbGoalFocus => 'Focus better';

  @override
  String get onbGoalHabit => 'Build a daily habit';

  @override
  String get onbConcernsEye => 'Right now';

  @override
  String get onbConcernsTitle => 'Is anything weighing on you lately?';

  @override
  String get onbConcernsBody => 'Optional. Choose what applies.';

  @override
  String get onbConcernsWhy =>
      'Why we ask: these answers only tailor suggestions. They are not a diagnosis and are never shared unless you choose to.';

  @override
  String get onbConcernWindingDown => 'Trouble winding down';

  @override
  String get onbConcernWorry => 'Worry that is hard to switch off';

  @override
  String get onbConcernLowEnergy => 'Low energy or mood';

  @override
  String get onbConcernLonely => 'Feeling lonely';

  @override
  String get onbConcernPressure => 'Work or study pressure';

  @override
  String get onbDayEye => 'Your day';

  @override
  String get onbDayTitle => 'What does a usual day look like?';

  @override
  String get onbDayBody => 'So suggestions arrive at moments that suit you.';

  @override
  String get onbDayDesk => 'Mostly at a desk';

  @override
  String get onbDayOnFeet => 'On my feet most of the day';

  @override
  String get onbDayShifts => 'Shifts or irregular hours';

  @override
  String get onbDayCaring => 'Caring for others at home';

  @override
  String get onbDayStudying => 'Studying';

  @override
  String get onbSleepEye => 'Sleep';

  @override
  String get onbSleepTitle => 'How has your sleep been this month?';

  @override
  String get onbSleepBody => 'Choose the one that sounds most like you.';

  @override
  String get onbSleepWhy =>
      'Sleep answers help us time your wind-down. You can skip this and add it later.';

  @override
  String get onbSleepEasily => 'I fall asleep easily';

  @override
  String get onbSleepSlow => 'It takes me a while to fall asleep';

  @override
  String get onbSleepWakeNight => 'I wake during the night';

  @override
  String get onbSleepWakeEarly => 'I wake too early';

  @override
  String get onbSleepVaries => 'It changes a lot';

  @override
  String get onbExperienceEye => 'Experience';

  @override
  String get onbExperienceTitle => 'Have you tried yoga or meditation?';

  @override
  String get onbExperienceBody =>
      'There is no right level. We will meet you where you are.';

  @override
  String get onbExperienceNew => 'New to both';

  @override
  String get onbExperienceYoga => 'Some yoga';

  @override
  String get onbExperienceMeditation => 'Some meditation';

  @override
  String get onbExperienceRegular => 'I practise regularly';

  @override
  String get onbExperienceChair => 'I prefer seated or chair practice';

  @override
  String get onbExperienceChairNote => 'We will offer chair options first';

  @override
  String get onbPrefsEye => 'Preferences';

  @override
  String get onbPrefsTitle => 'What would you enjoy doing?';

  @override
  String get onbPrefsBody =>
      'Pick a few to start. Your routine will lean on these.';

  @override
  String get onbPrefBreathing => 'Breathing exercises';

  @override
  String get onbPrefMeditation => 'Guided meditation';

  @override
  String get onbPrefYoga => 'Gentle yoga';

  @override
  String get onbPrefSleepAudio => 'Sleep audio';

  @override
  String get onbPrefJournalling => 'Journalling prompts';

  @override
  String get onbPrefWalks => 'Short walks';

  @override
  String get onbCheckEye => 'Wellbeing check';

  @override
  String get onbAssessTitle => 'A short check to start from';

  @override
  String get onbAssessBody =>
      'Sixteen questions, about five minutes. It gives you a first picture and personalises your plan.';

  @override
  String get onbAssessCta => 'Start the check';

  @override
  String get onbAssessLater => 'Do this later';

  @override
  String get onbAssessScreeningTitle => 'A screening, not a diagnosis';

  @override
  String get onbAssessScreeningBody =>
      'Only a qualified professional can diagnose.';

  @override
  String get onbAssessPauseTitle => 'Pause whenever you need';

  @override
  String get onbAssessPauseBody =>
      'Your answers are saved and you can come back.';

  @override
  String get onbAssessPrivateTitle => 'Private to you';

  @override
  String get onbAssessPrivateBody =>
      'Nobody sees your answers unless you share them.';

  @override
  String get onbConsentEye => 'Consent and privacy';

  @override
  String get onbConsentTitle => 'Your data, your choices';

  @override
  String get onbConsentBody =>
      'The first two are needed for the check to work. The rest are up to you.';

  @override
  String get onbConsentCta => 'Agree and continue';

  @override
  String get onbConsentWhy =>
      'You can change any of these in Settings and delete your data whenever you like.';

  @override
  String get onbConsentProcess => 'Process my answers to show my results';

  @override
  String get onbConsentProcessNote => 'Needed for the wellbeing check';

  @override
  String get onbConsentPersonalise =>
      'Use my answers to personalise suggestions';

  @override
  String get onbConsentPersonaliseNote => 'Needed for personalisation';

  @override
  String get onbConsentCompanion => 'Let the AI companion refer to my results';

  @override
  String get onbConsentResearch => 'Help improve Mettafy with anonymised data';

  @override
  String get onbConsentNeeded =>
      'The wellbeing check needs the first two. You can still carry on without the check.';

  @override
  String get onbContinueWithoutCheck => 'Continue without the check';

  @override
  String get onbMediaConsentTitle => 'Voice and video check-ins';

  @override
  String get onbMediaConsentNote => 'Optional · asked separately';

  @override
  String get onbMediaConsentBody =>
      'Lets you try short guided recordings later. Nothing is recorded until you start one, a missing recording never holds anything back, and you can withdraw this at any time in Settings.';

  @override
  String onbQuestionOf(int number, int total) {
    return 'Question $number of $total';
  }

  @override
  String get onbNextQuestion => 'Next question';

  @override
  String get onbPauseCheck => 'Pause and finish later';

  @override
  String get onbSkipQuestion => 'Skip this question';

  @override
  String get onbFinishCheck => 'Finish the check';

  @override
  String get onbCheckPausedToast =>
      'Your answers are saved. Pick up the check any time from Assess.';

  @override
  String get onbAnalysingTitle => 'Putting your answers together';

  @override
  String get onbAnalysingBody =>
      'This takes a few seconds. Nothing leaves your account.';

  @override
  String get onbAnalysingCta => 'See my starting picture';

  @override
  String get onbAnalysingReadyLabel => 'Your starting picture is ready';

  @override
  String get onbAnalysingWorking => 'Working';

  @override
  String get onbAnalysingReady => 'Ready';

  @override
  String get onbProfileEye => 'Your wellbeing profile';

  @override
  String get onbProfileTitle => 'Your starting picture';

  @override
  String get onbProfileBody =>
      'Based on what you told us today. This is a screening, not a diagnosis.';

  @override
  String get onbProfileUnavailable =>
      'We could not score your check just now. You can take it any time from Assess.';

  @override
  String get onbRecsEye => 'Recommended for you';

  @override
  String get onbRecsTitle => 'Where we suggest you begin';

  @override
  String get onbRecsBody =>
      'Your daily plan starts from what you told us. Each suggestion in it says why it is there.';

  @override
  String get onbRecsGoalBody =>
      'You chose this. Your daily plan takes it into account.';

  @override
  String get onbRecsNoGoals =>
      'You did not pick a goal, so your plan starts with a gentle mix. Each suggestion still says why it is there.';

  @override
  String get onbRoutineEye => 'Your first routine';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'A day that fits in $minutes minutes',
      one: 'A day that fits in 1 minute',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => 'A lighter day, for now';

  @override
  String get onbRoutineBody =>
      'Swap or skip anything, any day. A lighter plan is always one tap away.';

  @override
  String onbRoutineSlotBody(int minutes) {
    return 'About $minutes min';
  }

  @override
  String get onbRoutineCta => 'Looks good';

  @override
  String get onbRoutineEdit => 'Edit routine';

  @override
  String get onbRoutineEmpty =>
      'Nothing planned yet. Add one small thing whenever you like from My Wellness.';

  @override
  String get onbEditRoutineTitle => 'Edit your first routine';

  @override
  String get onbEditRoutineBody =>
      'Keep what helps. You can swap or skip anything later, any day.';

  @override
  String get onbDoneEye => 'All set';

  @override
  String get onbDoneTitleShort => 'You are ready';

  @override
  String onbDoneTitle(String name) {
    return 'You are ready, $name';
  }

  @override
  String get onbDoneBody =>
      'Your routine starts today, and the companion is here whenever you want to talk.';

  @override
  String get onbGoHome => 'Go to Home';

  @override
  String get onbChapterAccount => 'Account';

  @override
  String get onbChapterAboutYou => 'About you';

  @override
  String get onbChapterCheck => 'Check-in';

  @override
  String get onbChapterPlan => 'Your plan';

  @override
  String get setupCardTitle => 'Make Mettafy yours';

  @override
  String get setupCardBody =>
      'Three short parts so your suggestions fit you. Do them in any order, whenever suits you.';

  @override
  String get setupAboutTime => 'About 2 minutes';

  @override
  String get setupCheckTime => 'About 5 minutes';

  @override
  String get setupRoutineTime => 'About 1 minute';

  @override
  String setupProgress(int done, int total) {
    return '$done of $total done';
  }

  @override
  String get setupNotNow => 'Not now';

  @override
  String get setupDoneTitle => 'You\'re all set';

  @override
  String get setupDoneBody =>
      'Mettafy now fits what you told it. You can change any of it in Settings.';

  @override
  String get setupGotIt => 'Got it';

  @override
  String get setupSaved => 'Saved. Your suggestions now use this.';

  @override
  String get profSlotMorning => 'Morning';

  @override
  String get profSlotMorningDetail => 'Gentle stretch and a check-in';

  @override
  String get profSlotMidday => 'Midday';

  @override
  String get profSlotMiddayDetail => 'A short breathing reset';

  @override
  String get profSlotEvening => 'Evening';

  @override
  String get profSlotEveningDetail => 'How was today?';

  @override
  String get profSlotWindDown => 'Wind-down';

  @override
  String get profSlotWindDownDetail => 'Body scan for sleep';

  @override
  String get profTopicAppointments => 'Appointment reminders';

  @override
  String get profTopicAppointmentsDetail =>
      'The day before and 10 minutes before';

  @override
  String get profTopicResults => 'Results ready';

  @override
  String get profTopicResultsDetail =>
      'When a check or report is ready to read';

  @override
  String get profTopicInsights => 'Weekly review';

  @override
  String get profTopicInsightsDetail =>
      'Sunday evening, a short look at your week';

  @override
  String get profTopicCompanion => 'Companion check-ins';

  @override
  String get profTopicCompanionDetail =>
      'An occasional nudge to pick up a conversation';

  @override
  String get profConsentAccountTitle => 'Run my account';

  @override
  String get profConsentAccountBody =>
      'Store my profile, check-ins and results so Mettafy works for me.';

  @override
  String get profConsentPersonalisationTitle => 'Personalise suggestions';

  @override
  String get profConsentPersonalisationBody =>
      'Use my answers and activity to shape routines, suggestions and trends.';

  @override
  String get profConsentClinicalTitle => 'Share with my professional';

  @override
  String profConsentClinicalBody(String pro) {
    return 'Let $pro see the results and summaries I choose, for booked consultations only.';
  }

  @override
  String get profConsentAiTitle => 'AI processing';

  @override
  String get profConsentAiBody =>
      'Let the AI companion read my results and check-ins to answer me. It is not a clinician.';

  @override
  String get profConsentAudioTitle => 'Voice recording';

  @override
  String get profConsentAudioBody =>
      'Record my voice for voice check-ins. Not kept unless I choose, then deleted after 7 days.';

  @override
  String get profConsentVideoTitle => 'Video recording';

  @override
  String get profConsentVideoBody =>
      'Record video for a check-in. Used for that session only, never analysed for emotion.';

  @override
  String get profConsentRemindersTitle => 'Reminders';

  @override
  String get profConsentRemindersBody =>
      'Send me gentle reminders for my routine and appointments.';

  @override
  String get profConsentImprovementTitle => 'Help improve Mettafy';

  @override
  String get profConsentImprovementBody =>
      'Use de-identified, aggregated data for research and to improve the product. Never used to train models on my clinical or media data.';

  @override
  String get profYourProfessional => 'your professional';

  @override
  String get profViaOnboarding => 'Onboarding';

  @override
  String get profViaSettings => 'Settings';

  @override
  String get profViaVoiceCheckIn => 'Voice check-in';

  @override
  String get profViaBooking => 'Booking';

  @override
  String get profViaCompanion => 'Companion';

  @override
  String get profRetRecordings => 'Voice and video recordings';

  @override
  String get profRetRecordingsKept => 'Not kept unless you choose';

  @override
  String get profRetRecordingsDetail =>
      'If you keep a recording, it is deleted after 7 days.';

  @override
  String get profRetConversations => 'Companion conversations';

  @override
  String get profRetConversationsKept => 'Until you delete them';

  @override
  String get profRetConversationsDetail => 'Delete one or all at any time.';

  @override
  String get profRetCheckIns => 'Check-ins and mood';

  @override
  String get profRetWhileOpen => 'While your account is open';

  @override
  String get profRetDeletedWithAccount => 'Deleted with your account.';

  @override
  String get profRetScreening => 'Screening results';

  @override
  String get profRetClinicalNotes => 'Clinical notes';

  @override
  String get profRetClinicalNotesKept => 'As the law requires';

  @override
  String get profRetClinicalNotesDetail =>
      'Written and held by your professional under medical record rules.';

  @override
  String get profSeeYou => 'You';

  @override
  String get profSeeYouSees => 'Everything in your account.';

  @override
  String get profSeePro => 'Your professional';

  @override
  String get profSeeProSees =>
      'Only what you share for a booked consultation. Access ends when you stop sharing.';

  @override
  String get profSeeProNever =>
      'Your companion conversations, unless you share a summary.';

  @override
  String get profSeeAi => 'AI companion';

  @override
  String get profSeeAiSees =>
      'Your results and check-ins, while AI processing is on.';

  @override
  String get profSeeAiNever =>
      'Clinical notes. It can read a shared care plan but never change it.';

  @override
  String get profSeeAdmins => 'Mettafy administrators';

  @override
  String get profSeeAdminsSees =>
      'Account status and safety events, for governance.';

  @override
  String get profSeeAdminsNever =>
      'The body of any note, result or conversation.';

  @override
  String get profSeeOthers => 'Employers and others';

  @override
  String get profSeeOthersSees => 'Nothing about you.';

  @override
  String get profSeeOthersNever => 'Any individual data, ever.';

  @override
  String get profGrantNothing => 'Nothing right now';

  @override
  String get profGrantCatScreening => 'screening results';

  @override
  String get profGrantCatTrends => 'trends';

  @override
  String get profGrantCatAiSummaries => 'AI summaries';

  @override
  String get profGrantCatCheckIns => 'check-ins';

  @override
  String get profGoalSleep => 'Sleep better';

  @override
  String get profGoalCalm => 'Feel calmer';

  @override
  String get profGoalStress => 'Handle stress';

  @override
  String get profGoalMood => 'Lift my mood';

  @override
  String get profGoalFocus => 'Focus better';

  @override
  String get profGoalHabit => 'Build a daily habit';

  @override
  String get profDeviceBrowser => 'This browser';

  @override
  String get profDevicePhone => 'This phone';

  @override
  String get profDeviceIos => 'This iPhone or iPad';

  @override
  String get profDeviceWindows => 'This Windows computer';

  @override
  String get profDeviceMac => 'This Mac';

  @override
  String get profDeviceOther => 'This device';

  @override
  String get profDeviceActiveNow => 'Active now';

  @override
  String get profTopicAll => 'All';

  @override
  String get profTopicSleep => 'Sleep';

  @override
  String get profTopicStress => 'Stress';

  @override
  String get profTopicMood => 'Mood';

  @override
  String get profTopicCare => 'Getting care';

  @override
  String get profTopicPrivacy => 'Privacy';

  @override
  String get profGuideSleepTitle => 'Why winding down takes time';

  @override
  String get profGuideSleepSummary =>
      'What happens in the hour before sleep, and three small ways to help it along.';

  @override
  String get profGuideSleepBody1 =>
      'Your body starts preparing for sleep well before you lie down. Bright screens, work messages and busy thoughts can push that process later.';

  @override
  String get profGuideSleepBody2 =>
      'Try a fixed wind-down time, dim lights after it, and a short body scan once you are in bed.';

  @override
  String get profGuideSleepBody3 =>
      'If sleep problems last for several weeks or affect your days, talk to a professional.';

  @override
  String get profGuideStressTitle => 'Stress: what it is and what helps';

  @override
  String get profGuideStressSummary =>
      'Stress is a normal response. Here is how to notice it early and bring it down.';

  @override
  String get profGuideStressBody1 =>
      'Short bursts of stress help us act. When it stays switched on, sleep, mood and focus can suffer.';

  @override
  String get profGuideStressBody2 =>
      'Slow breathing with a longer out-breath, a short walk or naming what you feel can lower it in minutes.';

  @override
  String get profGuideLowTitle => 'Low days and how to meet them';

  @override
  String get profGuideLowSummary =>
      'Small steps for days when everything feels heavy.';

  @override
  String get profGuideLowBody1 =>
      'On a low day, aim small: one glass of water, one message to a friend, five minutes outside.';

  @override
  String get profGuideLowBody2 =>
      'If low mood lasts most days for two weeks or more, a professional can help.';

  @override
  String get profGuideChooseTitle => 'Choosing a professional';

  @override
  String get profGuideChooseSummary =>
      'Psychiatrist, psychologist or counsellor? What each does and how to choose.';

  @override
  String get profGuideChooseBody1 =>
      'Psychiatrists are medical doctors who can diagnose and prescribe. Psychologists and counsellors offer talking therapies.';

  @override
  String get profGuideChooseBody2 =>
      'You can filter by language, time of day and mode, and change professionals at any time.';

  @override
  String get profGuideScreeningTitle => 'What a screening result means';

  @override
  String get profGuideScreeningSummary =>
      'A screening result is a starting point for a conversation, not a diagnosis.';

  @override
  String get profGuideScreeningBody1 =>
      'Questionnaires point to areas worth attention. Only a qualified professional can make a diagnosis.';

  @override
  String get profGuideScreeningBody2 =>
      'Results are shown in neutral bands and you decide who sees them.';

  @override
  String get profGuideDataTitle => 'Your data, your choice';

  @override
  String get profGuideDataSummary =>
      'What Mettafy keeps, for how long, and how to take it with you.';

  @override
  String get profGuideDataBody1 =>
      'Each use of your data has its own consent, and you can turn any optional one off.';

  @override
  String get profGuideDataBody2 =>
      'Export a copy or request deletion in Settings, Privacy and data.';

  @override
  String get profFaqTherapyQ => 'Is Mettafy a replacement for therapy?';

  @override
  String get profFaqTherapyA =>
      'No. Mettafy supports your wellbeing day to day and helps you reach qualified professionals. It does not diagnose or treat.';

  @override
  String get profFaqClinicianQ => 'Is the AI companion a clinician?';

  @override
  String get profFaqClinicianA =>
      'No. The companion is an AI. It can help you reflect and find activities, and it will point you to people when that would help.';

  @override
  String get profFaqWatchQ => 'Does anyone watch my conversations?';

  @override
  String get profFaqWatchA =>
      'No one monitors your conversations in real time. Mettafy is not an emergency service. If you need urgent help, use Help now.';

  @override
  String get profFaqResultsQ => 'Who can see my results?';

  @override
  String get profFaqResultsA =>
      'Only you, unless you choose to share them with a professional for a booked consultation. You can stop sharing at any time.';

  @override
  String get profFaqCrisisQ => 'Is crisis support part of Pro?';

  @override
  String get profFaqCrisisA =>
      'No. Help now, crisis lines and grounding exercises are free for everyone, always.';

  @override
  String get profFaqDeleteQ => 'How do I delete my data?';

  @override
  String get profFaqDeleteA =>
      'Go to Settings, Privacy and data. Recordings, conversations and results can each be deleted in one step, or you can delete your whole account.';

  @override
  String get profProfileTitle => 'Profile';

  @override
  String get profSettingsTitle => 'Settings';

  @override
  String get profDisclaimer =>
      'Mettafy supports wellbeing. It does not diagnose.';

  @override
  String get profResourcesTitle => 'Resources';

  @override
  String get profResourcesSubtitle => 'Guides, answers and people to call.';

  @override
  String get profGuidesHeader => 'Guides';

  @override
  String get profCommonQuestions => 'Common questions';

  @override
  String profAccountCardLabel(String name) {
    return 'Account, $name';
  }

  @override
  String get profGroupAccount => 'Account';

  @override
  String get profPlanProSubtitle => 'Mettafy Pro. Help now is always free';

  @override
  String get profPlanFreeSubtitle => 'Free plan. Help now is always free';

  @override
  String get profGroupPrivacy => 'Privacy';

  @override
  String get profGroupPreferences => 'Preferences';

  @override
  String get profAppearance => 'Appearance';

  @override
  String get profGroupSupport => 'Support';

  @override
  String get profHelpNow => 'Help now';

  @override
  String get profHelpNowSubtitle => 'Crisis lines and grounding. Always free.';

  @override
  String get profSecAccount => 'Account';

  @override
  String get profSecAccountSub => 'Name, email, sign-in and devices';

  @override
  String get profSecAccountIntro =>
      'The details that identify you, and the devices signed in.';

  @override
  String get profSecNotifications => 'Notifications';

  @override
  String get profSecNotificationsSub => 'Reminders, quiet hours, pause all';

  @override
  String get profSecNotificationsIntro =>
      'Choose when Mettafy may nudge you. Notifications never show results, professional names or conversation text on the lock screen.';

  @override
  String get profSecPrivacy => 'Privacy and data';

  @override
  String get profSecPrivacySub => 'Access, export, delete and retention';

  @override
  String get profSecPrivacyIntro =>
      'You own your data. See what is held, take a copy, or ask us to delete it.';

  @override
  String get profSecConsents => 'Consents';

  @override
  String get profSecConsentsSub =>
      'What you agreed to, when, and how to change it';

  @override
  String get profSecConsentsIntro =>
      'Each use of your data has its own consent. Optional ones can be turned off at any time, and every change is recorded.';

  @override
  String get profSecAccessibility => 'Accessibility';

  @override
  String get profSecAccessibilitySub => 'Text size, motion, captions, contrast';

  @override
  String get profSecAccessibilityIntro =>
      'Make Mettafy easier to read, hear and use. Your device settings are always respected too.';

  @override
  String get profSecSubscription => 'Subscription';

  @override
  String get profSecSubscriptionSub => 'Your plan. Help now is always free';

  @override
  String get profSecSubscriptionIntro =>
      'Choose the plan that suits you. Safety support is never part of a plan.';

  @override
  String get profSecLanguage => 'Language';

  @override
  String get profSecLanguageSub => 'The language Mettafy speaks';

  @override
  String get profSecLanguageIntro =>
      'Content not yet translated is shown in English.';

  @override
  String get profSecAppearance => 'Appearance';

  @override
  String get profSecAppearanceSub => 'Light, dark or match your device';

  @override
  String get profSecAppearanceIntro =>
      'Dark is a full theme, not an inversion.';

  @override
  String get profSecHelp => 'Help and legal';

  @override
  String get profSecHelpSub => 'Support, terms and privacy notice';

  @override
  String get profSecHelpIntro =>
      'Answers, people to talk to, and the documents that govern Mettafy.';

  @override
  String get profSaveIdle => 'Saved to your account, on every device.';

  @override
  String get profSaveSaving => 'Saving…';

  @override
  String get profSaveSaved => 'Saved to your account.';

  @override
  String get profSaveFailed =>
      'Not saved to your account yet. It still applies on this device; change it again when you are back online.';

  @override
  String get profSearchGuides => 'Search guides';

  @override
  String get profA11yTextSize => 'Text size';

  @override
  String profPercent(int percent) {
    return '$percent%';
  }

  @override
  String profPercentSpoken(int percent) {
    return '$percent percent';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent%. Your device text size is added on top.';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent% · default. Your device text size is added on top.';
  }

  @override
  String get profA11yMotion => 'Motion';

  @override
  String get profA11yReduceMotion => 'Reduce motion';

  @override
  String get profA11yReduceMotionSystem =>
      'On in your device settings, so Mettafy already keeps still.';

  @override
  String get profA11yReduceMotionBody =>
      'Stops looping animations and swaps slides for gentle fades.';

  @override
  String get profA11yBreathCount => 'Count breaths on screen';

  @override
  String get profA11yBreathCountBody =>
      'A visual count alongside the breathing circle.';

  @override
  String get profA11yHearing => 'Hearing';

  @override
  String get profA11yCaptions => 'Captions on by default';

  @override
  String get profA11yCaptionsBody =>
      'For every video session and consultation recording.';

  @override
  String get profA11yTranscripts => 'Show transcripts';

  @override
  String get profA11yTranscriptsBody =>
      'A readable transcript under every audio session.';

  @override
  String get profA11ySeeing => 'Seeing and touch';

  @override
  String get profA11yContrast => 'High contrast';

  @override
  String get profA11yContrastBody =>
      'Stronger borders and text. Colour never carries meaning on its own.';

  @override
  String get profA11yHaptics => 'Haptics';

  @override
  String get profA11yHapticsBody =>
      'Gentle vibration for breathing cues and confirmations.';

  @override
  String get profA11yScreenReaders =>
      'Mettafy works with TalkBack, VoiceOver and keyboard navigation. Every control has a label and a visible focus ring.';

  @override
  String profA11yPreviewLabel(int percent) {
    return 'Preview at $percent percent';
  }

  @override
  String get profA11yPreview => 'PREVIEW';

  @override
  String get profA11yPreviewTitle => 'Steadier evenings';

  @override
  String get profA11yPreviewBody =>
      'You checked in on 5 of the last 7 days, and winding down is taking you less time.';

  @override
  String get profErrorGeneric => 'Something went wrong. Try again.';

  @override
  String get profYourDetails => 'Your details';

  @override
  String get profChangePassword => 'Change password';

  @override
  String get profTwoStepSetupTitle => 'Set up two-step verification';

  @override
  String get profNameRequired => 'Tell us what to call you';

  @override
  String get profDetailsSaved => 'Details saved';

  @override
  String get profCallYouLabel => 'What should we call you?';

  @override
  String get profFullName => 'Full name';

  @override
  String get profFullNameHelper => 'Shown to a professional you book with.';

  @override
  String get profChangeEmailNote => 'To change your email, contact support.';

  @override
  String get profSave => 'Save';

  @override
  String get profCurrentPasswordRequired => 'Enter your current password';

  @override
  String get profPasswordRule =>
      'At least 12 characters. A short phrase works well.';

  @override
  String get profPasswordsDiffer => 'The two new passwords are different';

  @override
  String get profPasswordChanged => 'Password changed';

  @override
  String get profCurrentPassword => 'Current password';

  @override
  String get profNewPassword => 'New password';

  @override
  String get profNewPasswordAgain => 'New password again';

  @override
  String get profCodeRequired => 'Enter the 6-digit code';

  @override
  String get profTwoStepOn => 'Two-step verification is on';

  @override
  String get profTwoStepLoadError => 'We could not start setup';

  @override
  String get profTwoStepStep1 =>
      '1. In an authenticator app (such as Google Authenticator or Microsoft Authenticator), add an account and choose to enter a setup key.';

  @override
  String get profSetupKeyCaption => 'Setup key · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return 'Setup key $key';
  }

  @override
  String get profCopySetupKey => 'Copy setup key';

  @override
  String get profKeyCopied => 'Key copied';

  @override
  String get profTwoStepTimeBased =>
      'Choose \"time based\" if asked. Keep this key private.';

  @override
  String get profTwoStepStep2 => '2. Enter the 6-digit code the app shows.';

  @override
  String get profCode => 'Code';

  @override
  String get profChecking => 'Checking…';

  @override
  String get profTurnOn => 'Turn on';

  @override
  String get profConsentsLoadError => 'We could not load your consents';

  @override
  String get profCheckConnection => 'Check your connection and try again.';

  @override
  String get profConsentsIntro =>
      'Turning a consent off stops that use from now on. It does not delete what is already stored; you can do that in Privacy and data.';

  @override
  String get profAuditTrail => 'Audit trail';

  @override
  String get profAuditTrailBody => 'Every choice you have made, newest first.';

  @override
  String get profShowFewer => 'Show fewer';

  @override
  String profShowAllChanges(int count) {
    return 'Show all $count changes';
  }

  @override
  String get profConsentOffPersonalisation =>
      'Suggestions and routines will stop adapting to you, and trends stop updating. Your routine stays as it is.';

  @override
  String profConsentOffClinical(String pro) {
    return '$pro will no longer see anything you shared. Your appointment stays booked.';
  }

  @override
  String get profConsentOffAi =>
      'The companion will stop reading your results and check-ins. It can still talk with you in general terms.';

  @override
  String get profConsentOffAudio =>
      'Voice check-ins will be unavailable. You can always type instead.';

  @override
  String get profConsentOffVideo =>
      'Video check-ins will be unavailable. Nothing else changes.';

  @override
  String get profConsentOffReminders =>
      'Mettafy will stop sending you reminders. Booking confirmations still arrive by email.';

  @override
  String get profConsentOffImprovement =>
      'Your de-identified data will no longer be used for research or to improve Mettafy.';

  @override
  String profConsentTurnOffTitle(String consent) {
    return 'Turn off $consent?';
  }

  @override
  String get profTurnOff => 'Turn off';

  @override
  String get profKeepOn => 'Keep on';

  @override
  String profConsentTurnedOnToast(String consent) {
    return '$consent turned on. Recorded in your audit trail.';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return '$consent turned off. Recorded in your audit trail.';
  }

  @override
  String get profRequired => 'Required';

  @override
  String get profStatusOn => 'On';

  @override
  String get profStatusOff => 'Off';

  @override
  String profStatusOnSince(String stamp, String via) {
    return 'On since $stamp · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return 'Off since $stamp · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return 'Hide history of $consent';
  }

  @override
  String profShowHistoryOf(String consent) {
    return 'Show history of $consent';
  }

  @override
  String get profHistory => 'History';

  @override
  String get profConsentRequiredNote =>
      'Needed while you have an account. To withdraw it, delete your account in Privacy and data.';

  @override
  String get profTurnedOn => 'Turned on';

  @override
  String get profTurnedOff => 'Turned off';

  @override
  String profConsentTurnedOn(String consent) {
    return '$consent turned on';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return '$consent turned off';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => 'Pause all reminders';

  @override
  String get profPauseAllOn =>
      'Paused until you turn them back on. Booking confirmations still arrive by email.';

  @override
  String get profPauseAllOff =>
      'Take a break from every nudge. Nothing is lost.';

  @override
  String get profRoutineReminders => 'Routine reminders';

  @override
  String get profRoutineRemindersBody =>
      'One gentle nudge per part of your day.';

  @override
  String profSlotReminder(String slot) {
    return '$slot reminder';
  }

  @override
  String get profOtherNotifications => 'Other notifications';

  @override
  String get profQuietHours => 'Quiet hours';

  @override
  String get profQuietHoursBody => 'No reminders between these times.';

  @override
  String get profQuietFrom => 'From';

  @override
  String get profQuietStart => 'Quiet hours start';

  @override
  String get profQuietUntil => 'Until';

  @override
  String get profQuietEnd => 'Quiet hours end';

  @override
  String get profLockScreenNote =>
      'Notifications never show results, professional names or conversation text on the lock screen.';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return '$slot reminder time, $time. Change';
  }

  @override
  String get profOwnDataTitle => 'You own your data';

  @override
  String get profOwnDataBody =>
      'A professional sees your results only after you share them for a booked consultation, and loses access when you stop sharing.';

  @override
  String get profRequestsLoadError => 'We could not load your data requests';

  @override
  String get profYourData => 'Your data';

  @override
  String get profSeeWhatWeHold => 'See what we hold';

  @override
  String get profSeeWhatWeHoldSub => 'Every type of data in your account';

  @override
  String get profManageConsents => 'Manage consents';

  @override
  String get profManageConsentsSub => 'Turn each use of your data on or off';

  @override
  String get profDeleteOneStep => 'Delete in one step';

  @override
  String get profDeleteOneStepBody =>
      'Each of these deletes now, from this device and our servers.';

  @override
  String get profKeptRecordings => 'Kept recordings';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary. Check-in summaries stay';
  }

  @override
  String get profEverySavedConversation => 'Every saved conversation';

  @override
  String get profEveryResult => 'Every result';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary. Shared copies are withdrawn too';
  }

  @override
  String get profDeletionRequested => 'Deletion requested';

  @override
  String get profDeleteAccountData => 'Delete my account and data';

  @override
  String profCancelBefore(String date) {
    return 'Cancel any time before $date';
  }

  @override
  String get profDeleteAccountDataSub =>
      'Completes 30 days after you ask, unless you cancel';

  @override
  String get profDeleteConfirmTitle => 'Delete your account and data?';

  @override
  String get profDeleteConfirmBody =>
      'We will delete your account 30 days from today. Until then you can sign in and cancel. After that your data leaves Mettafy for secure storage: sign in with the same email and password to restore it, or ask us to erase it for good.';

  @override
  String get profRequestDeletion => 'Request deletion';

  @override
  String get profKeepMyAccount => 'Keep my account';

  @override
  String get profDeletionRequestedToast =>
      'Deletion requested. Sign in within 30 days to cancel.';

  @override
  String get profWhatWeHold => 'What we hold';

  @override
  String get profLoadErrorThis => 'We could not load this';

  @override
  String get profWhatWeHoldNote =>
      'Export a copy to see the contents. Nothing here is used to train AI models.';

  @override
  String get profYourExport => 'Your export';

  @override
  String profExportCopied(int kb) {
    return 'A copy of your data (JSON, $kb KB) is on your clipboard. Paste it into a file to keep it.';
  }

  @override
  String get profNotIncludedYet => 'Not included yet';

  @override
  String get profDone => 'Done';

  @override
  String get profExportCopy => 'Export a copy';

  @override
  String get profExportCopySub => 'A file with everything in your account';

  @override
  String get profExportRequested => 'Export requested';

  @override
  String get profExportPreparing => 'Preparing your export';

  @override
  String profExportPreparingSub(String date) {
    return 'Requested $date. Tap to check if it is ready.';
  }

  @override
  String get profCancel => 'Cancel';

  @override
  String get profCancelExport => 'Cancel export';

  @override
  String get profExportCancelled => 'Export cancelled';

  @override
  String get profExportReady => 'Your export is ready';

  @override
  String get profExportAvailable7 => 'Available for 7 days';

  @override
  String profExportAvailableUntil(String date) {
    return 'Available until $date';
  }

  @override
  String get profRemove => 'Remove';

  @override
  String get profRemoveExport => 'Remove this export';

  @override
  String get profExportRemoved => 'Export removed';

  @override
  String get profDownload => 'Download';

  @override
  String profDeleteWhatTitle(String what) {
    return 'Delete $what?';
  }

  @override
  String get profDeleteWhatBody =>
      'This cannot be undone. Everything else stays as it is.';

  @override
  String get profDelete => 'Delete';

  @override
  String profDeletedToast(String what) {
    return '$what deleted';
  }

  @override
  String get profDeleting => 'Deleting…';

  @override
  String profDeleteWhatLabel(String what) {
    return 'Delete $what';
  }

  @override
  String get profDeletionCancelled =>
      'Deletion cancelled. Nothing was removed.';

  @override
  String profDeletionPendingTitle(String date) {
    return 'Your account will be deleted on $date';
  }

  @override
  String get profDeletionPendingBody =>
      'Until then everything works as usual. Cancel if you change your mind.';

  @override
  String get profCancelDeletion => 'Cancel deletion request';

  @override
  String get profRetentionTitle => 'How long we keep things';

  @override
  String get profWhoSeesTitle => 'Who can see what';

  @override
  String profSees(String what) {
    return 'Sees: $what';
  }

  @override
  String profNever(String what) {
    return 'Never: $what';
  }

  @override
  String get profNoGrants =>
      'Right now no professional can see anything of yours.';

  @override
  String get profGrantPaused =>
      'Paused. Sharing with professionals is off in Consents';

  @override
  String profGrantSees(String categories) {
    return 'Sees $categories';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return 'Sees $categories · until $date';
  }

  @override
  String get profGrantsError => 'Could not check who has access. Retry';

  @override
  String get profFreePlan => 'Free plan';

  @override
  String profSince(String date) {
    return 'Since $date';
  }

  @override
  String get profEditProfile => 'Edit profile';

  @override
  String get profPrivacyButton => 'Privacy';

  @override
  String get profYourGoals => 'Your goals';

  @override
  String get profEdit => 'Edit';

  @override
  String get profGoalsBody => 'These shape your routine and suggestions.';

  @override
  String get profGoalsEmpty =>
      'No goals chosen. Suggestions stay general until you pick one.';

  @override
  String get profGoalsSheetTitle => 'What would you like more of?';

  @override
  String get profGoalsSheetBody =>
      'Choose as many as fit. This shapes your routine.';

  @override
  String get profYourCare => 'Your care';

  @override
  String get profAppointments => 'Appointments';

  @override
  String get profNothingBooked => 'Nothing booked';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day, $time with $name';
  }

  @override
  String get profCarePlan => 'Care plan';

  @override
  String get profCarePlanNone =>
      'Your professional can share one after a consultation';

  @override
  String profSharedBy(String name) {
    return 'Shared by $name';
  }

  @override
  String get profFindProfessional => 'Find a professional';

  @override
  String get profFindProfessionalSub =>
      'Psychiatrists, psychologists and counsellors';

  @override
  String get profMore => 'More';

  @override
  String get profResourcesLinkSub => 'Guides, questions and crisis lines';

  @override
  String get profSettingsLinkSub =>
      'Account, privacy, notifications, accessibility';

  @override
  String get profSignOut => 'Sign out';

  @override
  String get profSignOutTitle => 'Sign out of Mettafy?';

  @override
  String get profSignOutBody =>
      'Everything stays saved in your account. Help now works without signing in.';

  @override
  String get profNeedHelpNow => 'Need help right now?';

  @override
  String get profFreeOnEveryPlan => 'Free on every plan, always.';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return 'Call $name, $number';
  }

  @override
  String get profOpenHelpNow => 'Open Help now';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title. $minutes minute read.';
  }

  @override
  String profMinRead(int minutes) {
    return '$minutes min read';
  }

  @override
  String get profNotMedicalAdvice => 'General information, not medical advice.';

  @override
  String get profClose => 'Close';

  @override
  String get profNoGuidesTitle => 'No guides match that';

  @override
  String get profNoGuidesBody =>
      'Try a different word or topic. Help now is always one tap away.';

  @override
  String get profClearSearch => 'Clear search';

  @override
  String get profCancelProTitle => 'Cancel Mettafy Pro?';

  @override
  String get profCancelProNoRenew => 'Your plan will not renew.';

  @override
  String profCancelProBody(String date) {
    return 'Pro stays on until $date, then your account moves to Free. Nothing is deleted, and crisis help stays free.';
  }

  @override
  String get profKeepPro => 'Keep Pro';

  @override
  String get profCancelPro => 'Cancel Pro';

  @override
  String get profProCancelled => 'Pro cancelled';

  @override
  String profProCancelledUntil(String date) {
    return 'Pro cancelled. It stays on until $date.';
  }

  @override
  String get profCrisisFreeTitle => 'Crisis help is always free';

  @override
  String get profCrisisFreeBody =>
      'Help now, crisis lines and grounding exercises never need a subscription, on any plan, signed in or not. Check-ins, your appointments and exporting or deleting your data are never behind Pro either.';

  @override
  String profYearlySave(int percent) {
    return 'Yearly · save $percent%';
  }

  @override
  String get profYearly => 'Yearly';

  @override
  String get profMonthly => 'Monthly';

  @override
  String get profPlanFree => 'Free';

  @override
  String get profPerAlways => 'always';

  @override
  String get profPerYear => 'a year';

  @override
  String get profPerMonth => 'a month';

  @override
  String profAboutPerMonth(String amount) {
    return 'About $amount a month';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return 'You save $amount compared with monthly';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return 'You save $amount compared with 12 × $monthly';
  }

  @override
  String get profPrepaidNote => 'Prepaid: it does not renew by itself.';

  @override
  String get profPaymentsUnavailable => 'Payments are not available right now.';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months months',
      one: '1 month',
    );
    return 'Add $_temp0';
  }

  @override
  String get profGetProYearly => 'Get Pro yearly';

  @override
  String get profGetProMonthly => 'Get Pro monthly';

  @override
  String get profConsultSeparate => 'Consultations are separate';

  @override
  String profConsultSubPro(String percent) {
    return 'Paid per booking. Pro takes $percent% off; the professional still earns their full fee.';
  }

  @override
  String profConsultSubFree(String percent) {
    return 'Paid per booking, on any plan. Pro takes $percent% off.';
  }

  @override
  String profEndsRenewYearly(String date) {
    return 'Ends on $date · Renew yearly';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return 'Ends on $date · Renew monthly';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return 'Your plan ends on $date, as you chose.';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months months',
      one: '1 month',
    );
    return 'Renewing adds $_temp0 from $date and keeps $percent% off consultations. Nothing you\'ve saved is lost either way.';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return 'Renew yearly · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return 'Renew monthly · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return 'Cancelled. Pro stays on until $date, then your account moves to Free.';
  }

  @override
  String profPaidUntilYearly(String date) {
    return 'Paid until $date (yearly plan). It does not renew by itself; add time whenever you like.';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return 'Paid until $date (monthly plan). It does not renew by itself; add time whenever you like.';
  }

  @override
  String get profBillingHistory => 'Billing history';

  @override
  String get profNoPayments =>
      'No payments yet. Receipts for Pro and consultations appear here.';

  @override
  String profReceipt(String id) {
    return 'Receipt $id';
  }

  @override
  String get profDemoNoMoney => 'demo, no money moved';

  @override
  String get profStatusPaid => 'Paid';

  @override
  String get profStatusRefunded => 'Refunded';

  @override
  String get profStatusFailed => 'Failed';

  @override
  String get profStatusPending => 'Being confirmed';

  @override
  String get profYourPlan => 'Your plan';

  @override
  String get profMoreSupport => 'More support';

  @override
  String get profProfileWebSubtitle =>
      'Your details, your goals and everything around your care.';

  @override
  String get profResourcesWebSubtitle =>
      'Guides reviewed by clinicians, answers to common questions, and people to call.';

  @override
  String get profHelpNowAlwaysFree => 'Help now, always free';

  @override
  String get profSettingsWebSubtitle =>
      'Your account, your privacy, and how Mettafy works for you.';

  @override
  String get profDetailName => 'Name';

  @override
  String get profDetailEmail => 'Email';

  @override
  String get profDetailPhone => 'Phone';

  @override
  String get profDetailAge => 'Age';

  @override
  String get profNotAdded => 'Not added';

  @override
  String get profAgeConfirmed => 'Adult, 18 or over (confirmed)';

  @override
  String get profAgeNotConfirmed => 'Not confirmed';

  @override
  String get profMemberSince => 'Member since';

  @override
  String get profSignInSecurity => 'Sign-in and security';

  @override
  String get profTwoStep => 'Two-step verification';

  @override
  String get profTwoStepOnBody =>
      'On. We ask for a code from your authenticator app when you sign in.';

  @override
  String get profTwoStepOffBody =>
      'Ask for a code from an authenticator app when you sign in.';

  @override
  String get profTwoStepOffToast =>
      'To turn two-step off, contact support. It keeps your account safer.';

  @override
  String get profAppLock => 'Lock after inactivity';

  @override
  String get profAppLockBody =>
      'Ask for your fingerprint or PIN after 5 minutes away.';

  @override
  String get profBlurPreview => 'Hide in app switcher';

  @override
  String get profBlurPreviewBody =>
      'Blur Mettafy when you switch between apps.';

  @override
  String get profSignedInDevices => 'Signed-in devices';

  @override
  String get profThisDevice => 'This device';

  @override
  String get profDeleteAccount => 'Delete account';

  @override
  String get profDeleteAccountSub =>
      'Request deletion of your account and data';

  @override
  String get profThemeLight => 'Light';

  @override
  String get profThemeLightBody => 'Bright surfaces, for daytime';

  @override
  String get profThemeDark => 'Dark';

  @override
  String get profThemeDarkBody => 'Stepped dark surfaces, easier at night';

  @override
  String get profThemeMatchDevice => 'Match my device';

  @override
  String get profThemeMatchDeviceBody =>
      'Follows your phone or computer setting';

  @override
  String get profThemeSystem => 'System';

  @override
  String profOpensHere(String what) {
    return '$what opens here';
  }

  @override
  String get profGuidesAndQuestions => 'Guides and questions';

  @override
  String get profGuidesAndQuestionsSub =>
      'Articles, answers and crisis resources';

  @override
  String get profContactSupport => 'Contact support';

  @override
  String get profContactSupportSub => 'We usually reply within one working day';

  @override
  String get profReportProblem => 'Report a problem';

  @override
  String get profLegal => 'Legal';

  @override
  String get profTerms => 'Terms of use';

  @override
  String get profPrivacyNotice => 'Privacy notice';

  @override
  String get profClinicalSafety => 'Clinical safety statement';

  @override
  String get profLicences => 'Open-source licences';

  @override
  String profVersion(String version) {
    return 'Version $version';
  }

  @override
  String get safetyEmergencyServicesName => 'Emergency services';

  @override
  String get safetyEmergencyServicesDetail =>
      'If you are in danger now, or might act on thoughts of harming yourself.';

  @override
  String get safetyCrisisLineDetail =>
      'Free, confidential support from trained counsellors, run by the Government of India. Talk in your own language.';

  @override
  String safetyCallNumber(String number) {
    return 'Call $number';
  }

  @override
  String get safetyTrustedMessage =>
      'I am not okay right now and I could use some company. Can you call me or come over?';

  @override
  String get safetyCrisisTitle => 'You are not alone';

  @override
  String get safetyCrisisIntro =>
      'If things feel like too much right now, reach out to a person. You do not need the right words, and you do not have to explain everything.';

  @override
  String get safetyCrisisHeader => 'Help now';

  @override
  String get safetyCrisisClose => 'Close help now';

  @override
  String safetyNumberSemantics(String digits) {
    return 'Number $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action, $name';
  }

  @override
  String get safetyTrustedTitle => 'Talk to someone you trust';

  @override
  String get safetyTrustedBody =>
      'A friend, a family member, a neighbour or a colleague. Ask them to call you or to stay with you for a while.';

  @override
  String get safetyTrustedEyebrow => 'YOU COULD SEND';

  @override
  String safetyQuoted(String text) {
    return '“$text”';
  }

  @override
  String get safetyTrustedCopy => 'Copy this message';

  @override
  String get safetyTrustedCopied => 'Message copied. Paste it into any chat.';

  @override
  String get safetyGroundTitle => 'Ground yourself for a moment';

  @override
  String get safetyGroundBody =>
      'Five things you can see, four you can hear, three you can touch. 3 min, eyes open.';

  @override
  String get safetyGroundSemantics =>
      'Ground yourself for a moment. Five senses, 3 minutes.';

  @override
  String get safetyNoteFree =>
      'Help now is free for everyone, on every plan. It never needs a subscription.';

  @override
  String get safetyNoteNotEmergency =>
      'Mettafy is not an emergency service and does not monitor conversations. Outside India, call your local emergency number.';

  @override
  String get wellTagBeginner => 'Beginner';

  @override
  String get wellTagGentle => 'Gentle';

  @override
  String get wellTagChair => 'Chair';

  @override
  String get wellTagRestorative => 'Restorative';

  @override
  String get wellTagMobility => 'Mobility';

  @override
  String get wellTagMorning => 'Morning';

  @override
  String get wellTagEvening => 'Evening';

  @override
  String get wellCatYoga => 'Yoga';

  @override
  String get wellCatMeditation => 'Meditation';

  @override
  String get wellCatBreathing => 'Breathing';

  @override
  String wellStageOwnPace(String step) {
    return '$step. Go at your own pace.';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return '$inhale s in · $exhale s out';
  }

  @override
  String get wellNeedsYoga =>
      'A mat or a sturdy chair, and enough room to stretch your arms.';

  @override
  String get wellNeedsMeditation =>
      'Somewhere you can sit or lie comfortably. Headphones help.';

  @override
  String get wellNeedsBreathing =>
      'Nothing. Sit or stand however is comfortable.';

  @override
  String get wellNeedsReflection =>
      'Something to write on, or just your thoughts.';

  @override
  String get wellNeedsOther =>
      'Nothing special. Adjust it to your space and energy.';

  @override
  String get wellSafetyYoga =>
      'Move within a range that feels comfortable. If anything hurts, ease off or skip that pose.';

  @override
  String get wellSafetyBreathing =>
      'Keep the breath gentle and never hold it. If you feel dizzy, light-headed or more anxious, stop and breathe normally.';

  @override
  String get wellSafetyMeditation =>
      'You can keep your eyes open, move, or stop at any point. If focusing inward feels uncomfortable, try an eyes-open option.';

  @override
  String get wellSafetySleep =>
      'If sleep difficulty lasts for weeks or affects your days, it is worth talking to a professional.';

  @override
  String get wellSafetyOther =>
      'Adjust everything to what your body and energy allow today.';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf This practice supports general wellbeing and is not a treatment.';
  }

  @override
  String get wellPracticeFallback => 'Practice';

  @override
  String get wellOfflineNotSaved =>
      'You are offline. That change was not saved.';

  @override
  String get wellDurationAny => 'Any length';

  @override
  String get wellDurationShort => 'Under 5 min';

  @override
  String get wellDurationMedium => '5 to 15 min';

  @override
  String get wellDurationLong => 'Over 15 min';

  @override
  String get wellFormatAny => 'Any format';

  @override
  String get wellFormatVideo => 'Video';

  @override
  String get wellFormatAudio => 'Audio';

  @override
  String get wellFormatGuided => 'Guided';

  @override
  String get wellFormatRead => 'To read';

  @override
  String get wellFeedbackHelpful => 'Helpful';

  @override
  String get wellFeedbackNotHelpful => 'Not helpful';

  @override
  String get wellFeedbackUncomfortable => 'Uncomfortable';

  @override
  String get wellFeedbackWorse => 'Made me feel worse';

  @override
  String get wellSleepRestless => 'Restless';

  @override
  String get wellSleepOkay => 'Okay';

  @override
  String get wellSleepRested => 'Rested';

  @override
  String get wellBreathingTitle => 'Breathing';

  @override
  String get wellForSleep => 'For sleep';

  @override
  String get wellDayFeelsHeavy => 'When the day feels heavy';

  @override
  String get wellDayFeelsHeavySub => 'Short stress tools, most with eyes open.';

  @override
  String get wellSleepStressTitle => 'Sleep and stress';

  @override
  String get wellSleepSettings => 'Sleep settings';

  @override
  String get wellBack => 'Back';

  @override
  String get wellOtherWays => 'Other ways to practise';

  @override
  String get wellPreferDifferent => 'Prefer something different?';

  @override
  String get wellNotToday => 'Not today?';

  @override
  String get wellStartSession => 'Start session';

  @override
  String get wellExploreTitle => 'Explore';

  @override
  String get wellSavedSessions => 'Saved sessions';

  @override
  String get wellSearchHint => 'Search yoga, breathing, sleep';

  @override
  String get wellSearching => 'Searching…';

  @override
  String get wellNoSessionsFound => 'No sessions found';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions',
      one: '1 session',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return 'Nothing matches “$query”';
  }

  @override
  String get wellNothingMatchesBody =>
      'Try a shorter word, or browse the library by category.';

  @override
  String get wellOpenLibrary => 'Open the library';

  @override
  String get wellLoadPracticesFailed => 'We could not load the practices';

  @override
  String wellNothingTagged(String tag) {
    return 'Nothing tagged “$tag” right now';
  }

  @override
  String get wellNothingTaggedBody =>
      'Try another tag, or browse the full library.';

  @override
  String get wellBrowseLibrary => 'Browse the full library';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return 'Today’s routine, $done of $total done';
  }

  @override
  String get wellTodaysRoutine => 'Today’s routine';

  @override
  String wellDoneOf(int done, int total) {
    return '$done of $total done';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return '$done of $total done · about $minutes min left';
  }

  @override
  String get wellLibraryTitle => 'Yoga and meditation';

  @override
  String get wellSearchLibrary => 'Search the library';

  @override
  String get wellFilters => 'Filters';

  @override
  String wellFiltersCount(int count) {
    return 'Filters · $count';
  }

  @override
  String get wellChairFriendly => 'Chair-friendly';

  @override
  String get wellEyesOpen => 'Eyes-open';

  @override
  String get wellLoadLibraryFailed => 'We could not load the library';

  @override
  String get wellEditRoutine => 'Edit routine';

  @override
  String get wellDone => 'Done';

  @override
  String get wellEditRoutineIntro =>
      'Choose what fits each part of the day. Leaving a slot free is fine.';

  @override
  String get wellSaveRoutine => 'Save routine';

  @override
  String get wellNothingPlanned => 'Nothing planned today';

  @override
  String get wellNothingPlannedBody =>
      'A free day is fine. Add something small if you would like to.';

  @override
  String get wellPlanSomething => 'Plan something';

  @override
  String get wellNotTodaySwapSkip => 'Not today? Swap or skip';

  @override
  String get wellMyWellness => 'My Wellness';

  @override
  String get wellBreathingSubtitle =>
      'Short, gentle pacing you can change at any time. Nothing to hold, nothing to get right.';

  @override
  String get wellExercises => 'Exercises';

  @override
  String get wellSleepStressSubtitle =>
      'A steady wind-down, a look at your week, and short tools for heavier moments.';

  @override
  String get wellWindDownTime => 'Wind-down time';

  @override
  String get wellExploreWebSubtitle =>
      'Your plan for today, and practices to explore when you want them.';

  @override
  String get wellSaved => 'Saved';

  @override
  String get wellExploreByNeed => 'Explore by what you need';

  @override
  String get wellSessions => 'Sessions';

  @override
  String get wellSeeAll => 'See all';

  @override
  String get wellTodaysPlan => 'Today’s plan';

  @override
  String get wellOpenRoutine => 'Open routine';

  @override
  String get wellNothingPlannedShort =>
      'Nothing planned today. A free day is fine.';

  @override
  String get wellForThisEvening => 'For this evening';

  @override
  String get wellGentleClose => 'A gentle way to close the day.';

  @override
  String get wellStart => 'Start';

  @override
  String wellStartNamed(String title) {
    return 'Start $title';
  }

  @override
  String get wellDetails => 'Details';

  @override
  String wellDetailsFor(String title) {
    return 'Details for $title';
  }

  @override
  String get wellClear => 'Clear';

  @override
  String get wellLibrary => 'Library';

  @override
  String get wellLibrarySubtitle =>
      'Beginner-friendly by default, with chair-based and eyes-open versions throughout.';

  @override
  String get wellEditEachPart => 'Edit each part of the day';

  @override
  String get wellYourDay => 'Your day';

  @override
  String get wellDailyRoutine => 'Daily routine';

  @override
  String get wellDailyRoutineSubtitle =>
      'A short plan for today, built around your time and energy. Swap or skip anything.';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get wellYouWillNeed => 'You will need';

  @override
  String get wellThePoses => 'The poses';

  @override
  String get wellWhatHappens => 'What happens';

  @override
  String get wellComfortSafety => 'Comfort and safety';

  @override
  String get wellRemoveFromSaved => 'Remove from saved';

  @override
  String get wellSaveForLater => 'Save for later';

  @override
  String get wellSavedForLater => 'Saved for later';

  @override
  String get wellRemovedFromSaved => 'Removed from saved';

  @override
  String get wellLoadPracticeFailed => 'We could not load this practice';

  @override
  String get wellPracticeUnavailable => 'This practice is not available';

  @override
  String get wellPracticeUnavailableBody =>
      'It may have been updated or withdrawn after review. The library has similar sessions.';

  @override
  String get wellOneMinute => 'One minute';

  @override
  String get wellPauseAnywhere => 'A pause you can take anywhere';

  @override
  String get wellSixBreaths =>
      'Six slow breaths. Eyes open or closed, sitting or standing.';

  @override
  String get wellStartOneMinuteReset => 'Start one-minute reset';

  @override
  String wellBreathCardSemantic(String title, String pattern, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '1 minute',
    );
    return '$title, $pattern, $_temp0';
  }

  @override
  String wellPatternMinutes(String pattern, int minutes) {
    return '$pattern · $minutes min';
  }

  @override
  String get wellGentleByDesign => 'Gentle by design';

  @override
  String get wellGentleByDesignBody =>
      'No breath holding and nothing forceful. If you feel dizzy, light-headed or more anxious, stop and breathe normally.';

  @override
  String get wellPreferNotBreath => 'Prefer not to focus on the breath?';

  @override
  String get wellPreferNotBreathBody =>
      'That is common. Grounding through your senses keeps attention outside the body.';

  @override
  String get wellAll => 'All';

  @override
  String get wellLength => 'Length';

  @override
  String get wellFormat => 'Format';

  @override
  String get wellComfort => 'Comfort';

  @override
  String get wellChairFriendlyDesc => 'Every movement has a seated version.';

  @override
  String get wellEyesOpenDesc =>
      'Nothing asks you to close your eyes or turn inward.';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count sessions',
      one: 'Show 1 session',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => 'Nothing matches those filters';

  @override
  String get wellNoFilterMatchesBody =>
      'Try fewer filters or a different word. Chair-based and eyes-open versions exist for most sessions.';

  @override
  String get wellClearFilters => 'Clear filters';

  @override
  String get wellLoading => 'Loading';

  @override
  String get wellOffline => 'You are offline';

  @override
  String get wellLoadFailed => 'We could not load this';

  @override
  String get wellCheckConnection => 'Check your connection and try again.';

  @override
  String get wellLoadRoutineFailed => 'We could not load today’s routine';

  @override
  String get wellMetaAudioTranscript => 'audio with transcript';

  @override
  String get wellMetaChairOption => 'chair option';

  @override
  String get wellMetaEyesOpen => 'eyes open';

  @override
  String get wellFormatReadShort => 'Read';

  @override
  String get wellBadgeChairOption => 'Chair option';

  @override
  String get wellBadgeEyesOpen => 'Eyes open';

  @override
  String get wellBadgeEyesOpenOption => 'Eyes-open option';

  @override
  String get wellBadgeCaptions => 'Captions';

  @override
  String get wellBadgeTranscript => 'Transcript';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label. $caption';
  }

  @override
  String get wellTileYogaCaption => 'Gentle movement, chair options';

  @override
  String get wellTileMeditationCaption => 'Eyes-open options throughout';

  @override
  String get wellTileBreathingCaption => 'Gentle pacing, no holding';

  @override
  String get wellTileSleepCaption => 'Wind-down and grounding';

  @override
  String wellSuggestedBecause(String reason) {
    return 'Suggested because: $reason';
  }

  @override
  String get wellFootnote =>
      'Wellness practices support general wellbeing. They do not treat any condition or replace professional care.';

  @override
  String get wellNothingSaved => 'Nothing saved yet';

  @override
  String get wellNothingSavedBody =>
      'Tap the bookmark on any session to keep it here.';

  @override
  String get wellPause => 'Pause';

  @override
  String get wellPlay => 'Play';

  @override
  String wellTimeOf(String position, String total) {
    return '$position of $total';
  }

  @override
  String get wellStopWhenever => 'Stop whenever you need to';

  @override
  String get wellUnsafeHelp =>
      'If you feel unsafe or overwhelmed, you can get help right now. It is always free.';

  @override
  String get wellStopSession => 'Stop the session';

  @override
  String get wellGetHelpNow => 'Get help now';

  @override
  String get wellClose => 'Close';

  @override
  String get wellOpenPracticeFailed => 'We could not open this practice';

  @override
  String get wellLoadingPractice => 'Loading the practice';

  @override
  String get wellAllDoneToday => 'All done for today';

  @override
  String wellMinLeftToday(int minutes) {
    return 'About $minutes min left today';
  }

  @override
  String get wellNothingElsePlanned => 'Nothing else planned today';

  @override
  String get wellMinimumDay => 'Minimum-effort day';

  @override
  String get wellMinimumDayDesc =>
      'Keeps one short activity. Your week stays intact.';

  @override
  String get wellMinimumDayOn => 'Today is down to one short activity';

  @override
  String get wellMinimumDayOff => 'Your full plan is back';

  @override
  String get wellMetaAudio => 'audio';

  @override
  String wellMarkDone(String title) {
    return 'Mark done: $title';
  }

  @override
  String wellMarkNotDone(String title) {
    return 'Mark not done: $title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title, $meta, skipped for today';
  }

  @override
  String get wellSkippedTomorrowFresh =>
      'Skipped for today · tomorrow starts fresh';

  @override
  String get wellUndo => 'Undo';

  @override
  String wellUndoSkip(String title) {
    return 'Undo skip: $title';
  }

  @override
  String get wellReplaceOrSkip => 'Replace or skip';

  @override
  String get wellSwapAudioOnly => 'audio only';

  @override
  String get wellSwapSimilar => 'similar calming effect';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · $minutes min. Not feeling it today?';
  }

  @override
  String wellSwapFor(String title) {
    return 'Swap for $title';
  }

  @override
  String wellSwappedFor(String title) {
    return 'Swapped for $title';
  }

  @override
  String get wellSkipForToday => 'Skip for today';

  @override
  String get wellSkipForTodayDesc =>
      'No streak to break. Tomorrow starts fresh.';

  @override
  String get wellSkippedToast => 'Skipped for today. Nothing is lost.';

  @override
  String get wellEditWholeRoutine => 'Edit the whole routine';

  @override
  String wellChooseFor(String slot) {
    return 'Choose for $slot';
  }

  @override
  String get wellLoadOptionsFailed => 'We could not load the options';

  @override
  String get wellNothingSuitsSlot => 'Nothing suits this slot right now';

  @override
  String get wellLeavingFreeFine => 'Leaving it free is fine.';

  @override
  String wellLeaveSlotFree(String slot) {
    return 'Leave $slot free';
  }

  @override
  String get wellSlotIntentMorning =>
      'Morning · 3 to 10 min. An achievable start with some movement.';

  @override
  String get wellSlotIntentMidday =>
      'Midday · 2 to 5 min. A pause that fits around work.';

  @override
  String get wellSlotIntentAfternoon =>
      'Afternoon · 5 to 15 min. Something active or meaningful.';

  @override
  String get wellSlotIntentEvening =>
      'Evening · 5 to 15 min. A gentle transition out of the day.';

  @override
  String get wellSlotIntentBeforeSleep =>
      'Before sleep · 3 to 10 min. Supports a steady bedtime.';

  @override
  String wellAddSomethingFor(String slot) {
    return 'Add something for $slot';
  }

  @override
  String get wellFreeSlotFine => 'Optional. A free slot is fine.';

  @override
  String get wellChange => 'Change';

  @override
  String wellChangeSlotActivity(String slot) {
    return 'Change $slot activity';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return 'Remove from $slot';
  }

  @override
  String wellSlotNowFree(String slot) {
    return '$slot is now free';
  }

  @override
  String get wellLighterDay => 'A lighter day';

  @override
  String get wellLighterDayBody =>
      'The rest of today’s plan is resting, not lost. Switch it off whenever you like.';

  @override
  String get wellTodayDone => 'That is today, done';

  @override
  String get wellRestIsPlan => 'Rest is part of the plan too.';

  @override
  String get wellHowPlanned => 'How today was planned';

  @override
  String get wellHowPlannedGoals =>
      'From your goals: steadier evenings and less daily stress.';

  @override
  String get wellHowPlannedTime =>
      'Sized to the time you said you have on weekdays.';

  @override
  String get wellHowPlannedRatings =>
      'Shaped by what you rated helpful, and less of what was not.';

  @override
  String get wellHowPlannedNoStreak =>
      'Skipping never counts against you. There is no streak to break.';

  @override
  String get wellTonight => 'Tonight';

  @override
  String get wellTonightWindDownOn => 'Tonight · wind-down on';

  @override
  String get wellTakeItSlowly => 'Take it slowly';

  @override
  String wellWindDownStartsAt(String time) {
    return 'Wind-down starts at $time';
  }

  @override
  String get wellWindDownOnBody =>
      'Lights low, phone quiet. Start the body scan whenever you are ready, or simply rest.';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return 'About $minutes minutes, ending with lights out at $time.';
  }

  @override
  String get wellBeginBodyScan => 'Begin body scan';

  @override
  String get wellEndWindDown => 'End wind-down';

  @override
  String get wellStartWindDownNow => 'Start wind-down now';

  @override
  String get wellWindDownChecklist => 'Wind-down checklist';

  @override
  String get wellHowDidYouSleep => 'How did you sleep?';

  @override
  String get wellLastNight => 'Last night';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return '$hours h $minutes m';
  }

  @override
  String get wellLoadSleepWeekFailed => 'We could not load your sleep week';

  @override
  String get wellRateFewNights =>
      'Rate a few nights and your week appears here.';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return 'Sleep this week, between $low and $high a night';
  }

  @override
  String wellSleepAverage(String average) {
    return 'Average this week $average, from your own check-ins.';
  }

  @override
  String get wellSteadyBedtimeFallback => 'Why a steady bedtime helps';

  @override
  String wellMinRead(int minutes) {
    return '$minutes min read';
  }

  @override
  String get wellPoorSleepTitle => 'If poor sleep keeps going';

  @override
  String get wellPoorSleepBody =>
      'When sleep difficulty lasts for weeks or affects your days, a professional can help look at why. These practices support a routine; they do not treat insomnia.';

  @override
  String get wellFindHelp => 'Find help';

  @override
  String get wellWindDownReminder =>
      'A gentle reminder 20 minutes before lights out. It stays quiet and never repeats.';

  @override
  String wellStartAt(String time) {
    return 'Start at $time';
  }

  @override
  String wellLightsOutAt(String time) {
    return 'Lights out at $time';
  }

  @override
  String get wellBreatheIn => 'Breathe in';

  @override
  String get wellBreatheOut => 'Breathe out';

  @override
  String get wellBreatheRest => 'Rest';

  @override
  String get wellPaused => 'Paused';

  @override
  String get wellSlower => 'Slower';

  @override
  String get wellFaster => 'Faster';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return 'Your pace: $inhale seconds in, $exhale seconds out';
  }

  @override
  String get wellYourPace => 'Your pace';

  @override
  String get wellResume => 'Resume';

  @override
  String get wellFinish => 'Finish';

  @override
  String get wellLightHeaded =>
      'Feeling light-headed? Stop and breathe normally.';

  @override
  String get wellTryGrounding => 'Try grounding instead';

  @override
  String get wellStopAndClose => 'Stop and close';

  @override
  String get wellSafetyInfo => 'Safety information';

  @override
  String get wellBreathStopInfo =>
      'Keep the breath gentle and never hold it. If you feel dizzy, light-headed, short of breath, panicky or more distressed, stop and breathe normally.';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return 'Breathe in while the count runs on “$inCue”, and out on “$outCue”. Through your nose if that is comfortable.';
  }

  @override
  String get wellBreathHow =>
      'In as it grows, out as it shrinks. Breathe through your nose if that is comfortable.';

  @override
  String get wellTranscript => 'Transcript';

  @override
  String get wellSleepTimer => 'Sleep timer';

  @override
  String get wellSleepTimerOff => 'Off · play to the end';

  @override
  String wellPauseAfter(int minutes) {
    return 'Pause after $minutes min';
  }

  @override
  String get wellCloseSession => 'Close session';

  @override
  String get wellCaptionsOn => 'Captions on';

  @override
  String get wellCaptionsOff => 'Captions off';

  @override
  String get wellClosePlayer => 'Close player';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Sleep timer, $minutes minutes',
      one: 'Sleep timer, 1 minute',
    );
    return '$_temp0';
  }

  @override
  String wellPoseOf(int current, int total) {
    return 'Pose $current of $total';
  }

  @override
  String wellStageOf(int current, int total) {
    return 'Stage $current of $total';
  }

  @override
  String wellSeated(String line) {
    return 'Seated: $line';
  }

  @override
  String get wellBack10 => 'Back 10 seconds';

  @override
  String get wellForward10 => 'Forward 10 seconds';

  @override
  String get wellStandingVersion => 'Standing version';

  @override
  String get wellChairVersion => 'Chair version';

  @override
  String get wellNextPose => 'Next pose';

  @override
  String get wellBackgroundSound => 'Background sound';

  @override
  String get wellBackgroundSoundOn => 'Background sound on';

  @override
  String get wellBackgroundSoundOff => 'Background sound off';

  @override
  String wellPlaybackSpeed(String speed) {
    return 'Playback speed $speed';
  }

  @override
  String get wellSafetyWhenStop => 'Safety: when to stop';

  @override
  String get wellPainDizziness => 'Pain, dizziness or distress?';

  @override
  String get wellStopAnyTime => 'Stop at any time';

  @override
  String get wellHideTranscript => 'Hide transcript';

  @override
  String wellVideoSemantic(String title) {
    return '$title video';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return '$title video, chair version';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time, $title. $line';
  }

  @override
  String get wellRestWell => 'Rest well';

  @override
  String get wellNicelyDone => 'Nicely done';

  @override
  String get wellAnyPracticeCounts => 'Any practice counts.';

  @override
  String get wellEverythingToday => 'That is everything for today.';

  @override
  String wellProgressToday(String done, String total) {
    return 'That is $done of $total for today.';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'none',
      '1': 'one',
      '2': 'two',
      '3': 'three',
      '4': 'four',
      '5': 'five',
      '6': 'six',
      '7': 'seven',
      '8': 'eight',
      'other': '$n',
    });
    return '$_temp0';
  }

  @override
  String wellDoneBody(String title, int minutes, String progress) {
    return '$title · $minutes min. $progress';
  }

  @override
  String wellDoneBodyQuiet(String title, int minutes, String progress) {
    return '$title · $minutes min. $progress Nothing else to do tonight.';
  }

  @override
  String get wellStoppingFine => 'Stopping is always fine';

  @override
  String wellPractisedFor(int minutes) {
    return 'You practised for $minutes min. That still counts, if you want it to.';
  }

  @override
  String get wellListeningIsPractice =>
      'Listening to what you need is part of the practice.';

  @override
  String get wellCountItToday => 'Count it for today';

  @override
  String get wellBackToToday => 'Back to today';

  @override
  String get wellTalkWithCompanion => 'Talk about it with the companion';

  @override
  String get wellFeedbackPrompt => 'Your answer shapes what we suggest next.';

  @override
  String get wellFeedbackHelpfulReply =>
      'Thank you. We will suggest more like this.';

  @override
  String get wellFeedbackNotHelpfulReply =>
      'Thanks for saying. We will suggest it less often and try something different.';

  @override
  String get wellFeedbackUncomfortableReply =>
      'Thank you for telling us. We will stop suggesting this one. You never need to push through discomfort.';

  @override
  String get wellGentlerOption => 'A gentler option';

  @override
  String get wellHowDidThatFeel => 'How did that feel?';

  @override
  String get wellFeedbackNotSaved =>
      'Your answer did not save. Try again in a moment.';

  @override
  String get wellWorseReply =>
      'We are sorry it made things harder. We will not suggest it again. If the feeling stays with you, talking to someone can help.';

  @override
  String get wellTalkItThrough => 'Talk it through';

  @override
  String get wellTalkItThroughSub => 'AI companion · not a clinician';

  @override
  String get wellFindProfessional => 'Find a professional';

  @override
  String get wellFindProfessionalSub =>
      'Counsellors and psychologists with time this week';

  @override
  String get wellNeedHelpNow => 'Need help right now?';

  @override
  String get wellNeedHelpNowSub => 'Free, immediate support, any time';

  @override
  String get wellMettafyDisclaimer =>
      'Mettafy supports wellbeing. It does not diagnose or treat.';

  @override
  String get wellFeelNow => 'How do you feel now?';

  @override
  String wellFeelBefore(String mood) {
    return 'Before, you said $mood.';
  }

  @override
  String wellFeelUp(String before, String after) {
    return 'From $before to $after.';
  }

  @override
  String get wellFeelUpBody =>
      'A few minutes made a difference today. That\'s yours to keep.';

  @override
  String get wellFeelSame =>
      'You stayed steady. Taking the time counts, whatever the feeling.';

  @override
  String get wellFeelLow =>
      'Thank you for being honest. Some days are heavy, and you don\'t have to carry it alone.';

  @override
  String get wellFeelThanks =>
      'Thanks. That helps Mettafy learn what works for you.';

  @override
  String get wellNewStar => 'A new star in your sky';
}
