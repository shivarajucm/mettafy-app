// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class L10nZh extends L10n {
  L10nZh([String locale = 'zh']) : super(locale);

  @override
  String get accountRestoreTitle => '恢复你的账户？';

  @override
  String get accountRestoreBody => '这个账户已被删除。其中的一切都已妥善保存，现在可以原样恢复。';

  @override
  String get accountRestoreAction => '恢复我的账户';

  @override
  String get accountRestoreNotNow => '暂不';

  @override
  String get accountRestoreDeclined => '你的账户将保持删除状态。如需永久清除，请联系我们。';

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
  String get assessScaleOftenNotAtAll => '完全没有';

  @override
  String get assessScaleOftenRarely => '很少';

  @override
  String get assessScaleOftenSometimes => '有时';

  @override
  String get assessScaleOftenOften => '经常';

  @override
  String get assessScaleOftenMostOfTheTime => '大部分时间';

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
  String get assessWbWhyMood => '心情决定了大多数日子的基调。同时询问好的时刻和难熬的时刻，比只问其中一种更能反映真实情况。';

  @override
  String get assessWbWhySleep => '睡眠会影响精力、心情和专注力。你的回答能帮我们推荐合适的睡前放松活动。';

  @override
  String get assessWbWhyStress => '无法放下的压力往往会体现在睡眠和心情上。这能帮我们看出压力是否在累积。';

  @override
  String get assessWbWhyConnection => '与他人的联结感，是保护身心健康最有力的因素之一。';

  @override
  String get assessInsWellbeingTitle => '身心健康自测';

  @override
  String get assessStemTwoWeeks => '在过去两周里';

  @override
  String get assessInsWellbeingSummary =>
      '全面了解四个日常方面：心情、睡眠、压力和人际联结。它会显示哪些方面状态不错、哪些可能值得关注，并为每个方面提供建议。';

  @override
  String get assessInsWellbeingConcern => '一个或多个方面';

  @override
  String get assessInsWellbeingWhy => '这项自测涵盖多个日常方面，让你的计划能专注于你现在最在意的事。';

  @override
  String get assessWbQ1 => '你有多常感到开心、心情不错？';

  @override
  String get assessWbQ2 => '你有多常感到低落、没劲或沮丧？';

  @override
  String get assessWbQ3 => '你有多常享受平时喜欢做的事？';

  @override
  String get assessWbQ4 => '你有多常对接下来的日子抱有希望？';

  @override
  String get assessWbQ5 => '你有多常醒来时感觉休息好了？';

  @override
  String get assessWbQ6 => '你有多常难以入睡或难以保持睡眠？';

  @override
  String get assessWbQ7 => '你有多常在白天感到困倦或精疲力尽？';

  @override
  String get assessWbQ8 => '你有多常保持比较规律的就寝时间？';

  @override
  String get assessWbQ9 => '你有多常感到紧绷或无法放松下来？';

  @override
  String get assessWbQ10 => '你有多常觉得自己能应付当天的事情？';

  @override
  String get assessWbQ11 => '你有多常感到烦躁或容易发脾气？';

  @override
  String get assessWbQ12 => '你有多常拥有属于自己的时间？';

  @override
  String get assessWbQ13 => '你有多常感到与身边的人亲近？';

  @override
  String get assessWbQ14 => '你有多常感到孤独或被冷落？';

  @override
  String get assessWbQ15 => '你有多常在需要时有人可以倾诉？';

  @override
  String get assessWbQ16 => '你有多常比平时更想一个人待着？';

  @override
  String get assessInsPhq9Title => '心情自测';

  @override
  String get assessInsPhq9Summary =>
      '了解心情低落、疲倦和失去兴趣对你造成困扰的频率。它会给出一个范围和解释，以及下一步的建议。';

  @override
  String get assessInsPhq9Concern => '心情低落';

  @override
  String get assessInsPhq9Why => '这些问题来自一项广泛使用的心情筛查。它们一起显示心情低落对日常生活的影响程度。';

  @override
  String get assessInsPhq9Topic1 => '做事的兴趣或乐趣';

  @override
  String get assessInsPhq9Topic2 => '感到低落或没有希望';

  @override
  String get assessInsPhq9Topic3 => '睡眠：太少或太多';

  @override
  String get assessInsPhq9Topic4 => '疲倦或精力不足';

  @override
  String get assessInsPhq9Topic5 => '食欲：太少或太多';

  @override
  String get assessInsPhq9Topic6 => '你对自己的感受';

  @override
  String get assessInsPhq9Topic7 => '专注于日常事务';

  @override
  String get assessInsPhq9Topic8 => '动作或说话变慢，或感到坐立不安';

  @override
  String get assessInsPhq9Topic9 => '觉得自己不在了会更好，或想伤害自己的念头';

  @override
  String get assessInsGad7Title => '焦虑自测';

  @override
  String get assessInsGad7Summary =>
      '了解担忧、紧张和紧绷感对你造成困扰的频率。它会给出一个范围和解释，以及下一步的建议。';

  @override
  String get assessInsGad7Concern => '担忧和紧张';

  @override
  String get assessInsGad7Why => '这些问题来自一项广泛使用的焦虑筛查。它们显示担忧对日常生活的影响程度。';

  @override
  String get assessInsGad7Topic1 => '感到紧张或紧绷';

  @override
  String get assessInsGad7Topic2 => '能否停止或控制担忧';

  @override
  String get assessInsGad7Topic3 => '对很多不同的事情感到担忧';

  @override
  String get assessInsGad7Topic4 => '难以放松';

  @override
  String get assessInsGad7Topic5 => '坐立不安到难以静坐';

  @override
  String get assessInsGad7Topic6 => '容易烦恼或急躁';

  @override
  String get assessInsGad7Topic7 => '感觉好像会有可怕的事情发生';

  @override
  String get assessInsPss10Title => '压力自测';

  @override
  String get assessStemLastMonth => '在过去一个月里';

  @override
  String get assessInsPss10Summary =>
      '了解最近生活让你感到多么难以预料、难以掌控和不堪重负。它衡量的是感知到的压力，而不是疾病。';

  @override
  String get assessInsPss10Concern => '压力';

  @override
  String get assessInsPss10Why => '这些问题衡量的是你感受到的生活压力，这和实际发生了多少事是两回事。';

  @override
  String get assessInsPss10Topic1 => '因意外的事而心烦';

  @override
  String get assessInsPss10Topic2 => '感觉无法掌控重要的事情';

  @override
  String get assessInsPss10Topic3 => '感到紧张和有压力';

  @override
  String get assessInsPss10Topic4 => '对处理个人问题有信心';

  @override
  String get assessInsPss10Topic5 => '感觉事情进展顺利';

  @override
  String get assessInsPss10Topic6 => '感觉无法应对所有事情';

  @override
  String get assessInsPss10Topic7 => '能够控制烦躁情绪';

  @override
  String get assessInsPss10Topic8 => '感觉一切尽在掌握';

  @override
  String get assessInsPss10Topic9 => '因无法控制的事情而生气';

  @override
  String get assessInsPss10Topic10 => '困难堆积如山';

  @override
  String get assessInsIsiTitle => '睡眠自测';

  @override
  String get assessInsIsiSummary =>
      '了解入睡、保持睡眠、早醒的情况，以及睡眠对你白天的影响。它会给出一个范围，以及改善睡眠的建议。';

  @override
  String get assessInsIsiConcern => '睡眠困难';

  @override
  String get assessInsIsiWhy => '这些问题来自一项广泛使用的睡眠筛查。它们显示睡眠对你白天生活的影响程度。';

  @override
  String get assessInsIsiTopic1 => '难以入睡';

  @override
  String get assessInsIsiTopic2 => '难以保持睡眠';

  @override
  String get assessInsIsiTopic3 => '醒得太早';

  @override
  String get assessInsIsiTopic4 => '对目前睡眠的满意度';

  @override
  String get assessInsIsiTopic5 => '睡眠问题在别人眼中有多明显';

  @override
  String get assessInsIsiTopic6 => '对睡眠的担忧或苦恼';

  @override
  String get assessInsIsiTopic7 => '睡眠对日常生活的影响';

  @override
  String get assessInsBrsTitle => '复原力自测';

  @override
  String get assessStemInGeneral => '从总体上看你自己';

  @override
  String get assessInsBrsSummary => '了解你在经历困难后通常如何恢复。它描述的是一种可以培养的力量，而不是弱点。';

  @override
  String get assessInsBrsConcern => '从困难中恢复';

  @override
  String get assessInsBrsWhy => '了解你通常如何从挫折中恢复，能帮我们推荐基于你已有优势的练习。';

  @override
  String get assessInsBrsTopic1 => '困难过后能很快恢复';

  @override
  String get assessInsBrsTopic2 => '很难熬过有压力的事件';

  @override
  String get assessInsBrsTopic3 => '从有压力的事件中恢复';

  @override
  String get assessInsBrsTopic4 => '发生不好的事情后很难振作起来';

  @override
  String get assessInsBrsTopic5 => '挺过艰难时期';

  @override
  String get assessInsBrsTopic6 => '需要很长时间才能走出挫折';

  @override
  String get assessInsUcla3Title => '孤独感自测';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary => '三个关于与他人联结感的简短问题。孤独很常见，而且是可以改变的。';

  @override
  String get assessInsUcla3Concern => '感到疏离';

  @override
  String get assessInsUcla3Why => '疏离感会影响睡眠、心情和压力。三个问题就足以看出它是否值得关注。';

  @override
  String get assessInsUcla3Topic1 => '缺少陪伴';

  @override
  String get assessInsUcla3Topic2 => '感到被冷落';

  @override
  String get assessInsUcla3Topic3 => '感到与他人隔绝';

  @override
  String get assessInsWho5Title => '身心健康指数';

  @override
  String get assessInsWho5ShortTitle => '身心健康指数';

  @override
  String get assessInsWho5Summary =>
      '五个关于积极身心状态的简短问题：心情、平静、精力、休息和兴趣。回答越高，代表身心状态越好。';

  @override
  String get assessInsWho5Concern => '身心状态欠佳';

  @override
  String get assessInsWho5Why => '这是一项简短且广泛使用的积极身心状态测量。';

  @override
  String get assessInsWho5Topic1 => '感到开心、心情不错';

  @override
  String get assessInsWho5Topic2 => '感到平静放松';

  @override
  String get assessInsWho5Topic3 => '感到积极有活力';

  @override
  String get assessInsWho5Topic4 => '醒来时神清气爽';

  @override
  String get assessInsWho5Topic5 => '日常生活中充满感兴趣的事';

  @override
  String get assessInsAsrsTitle => '注意力自测';

  @override
  String get assessInsAsrsSummary => '了解日常生活中的注意力和坐立不安情况。';

  @override
  String get assessInsAsrsConcern => '注意力';

  @override
  String get assessInsPcptsd5Title => '创伤相关自测';

  @override
  String get assessInsPcptsd5Summary => '了解过去的艰难经历可能仍在如何影响你。';

  @override
  String get assessInsPcptsd5Concern => '一段艰难的经历';

  @override
  String get assessInsMdqTitle => '情绪波动自测';

  @override
  String get assessInsMdqSummary => '了解精力或心情异常高涨的时期。';

  @override
  String get assessInsMdqConcern => '情绪波动';

  @override
  String get assessAreaWellbeing => '身心健康';

  @override
  String get assessAreaMood => '心情';

  @override
  String get assessAreaAnxiety => '焦虑';

  @override
  String get assessAreaStress => '压力';

  @override
  String get assessAreaSleep => '睡眠';

  @override
  String get assessAreaResilience => '复原力';

  @override
  String get assessAreaLoneliness => '孤独感';

  @override
  String get assessAreaFocused => '专项';

  @override
  String get assessDomainMood => '心情';

  @override
  String get assessDomainSleep => '睡眠';

  @override
  String get assessDomainStress => '压力';

  @override
  String get assessDomainConnection => '人际联结';

  @override
  String get assessTimeframeTwoWeeks => '过去两周';

  @override
  String get assessTimeframeMonth => '过去一个月';

  @override
  String get assessTimeframeSixMonths => '过去六个月';

  @override
  String get assessTimeframeGeneral => '总体';

  @override
  String get assessTimeframeEver => '曾经';

  @override
  String get assessBandTypical => '正常';

  @override
  String get assessBandSomewhatElevated => '略偏高';

  @override
  String get assessBandElevated => '偏高';

  @override
  String get assessBandTypicalLower => '正常';

  @override
  String get assessBandSomewhatElevatedLower => '略偏高';

  @override
  String get assessBandElevatedLower => '偏高';

  @override
  String assessBandSentence(String band) {
    return '你的结果处于$band区间';
  }

  @override
  String get assessWhenTwoWeeks => '过去两周';

  @override
  String get assessWhenMonth => '过去一个月';

  @override
  String get assessWhenGeneral => '总体情况';

  @override
  String assessNotDiagnosisNote(String when) {
    return '这是筛查结果，不是诊断。它反映的是你关于$when的回答，而且是可以变化的。';
  }

  @override
  String get assessStepTalkTitle => '聊一聊';

  @override
  String get assessStepTalkDetail => '现在就和你的 AI 伙伴聊';

  @override
  String get assessStepProTitle => '考虑和专业人士谈谈';

  @override
  String get assessStepProDetail => '看看本周谁有空';

  @override
  String get assessStepRemindTitle => '两周后再测一次';

  @override
  String get assessStepRemindDetail => '我们只会轻轻提醒你一次';

  @override
  String get assessStepGentlerTitle => '本周换一个更轻松的计划';

  @override
  String get assessStepGentlerDetail => '更短的练习，专为精力不足的日子挑选';

  @override
  String get assessStepRoutineTitle => '继续你的计划';

  @override
  String get assessStepRoutineReady => '你今天的计划已准备好';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return '今天：已完成 $done/$total';
  }

  @override
  String get assessIncompleteHeadline => '这项自测还没有完成';

  @override
  String assessIncompleteBody(int answered, int total) {
    return '你已回答 $total 题中的 $answered 题。我们不会根据部分答案显示结果，因为那可能会产生误导。';
  }

  @override
  String get assessIncompleteNextLabel => '你可以选择';

  @override
  String assessResumeFromQuestion(int number) {
    return '从第 $number 题继续';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '大约还剩 $count 分钟',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => '重新开始';

  @override
  String get assessStartAgainFresh => '从第一题开始';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '将清除你已保存的 $count 个答案',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline => '你的回答处于正常范围';

  @override
  String get assessTypicalBody =>
      '与大多数做过这项自测的人相比，你的回答目前没有显示出特别需要关注的问题。如果情况有变化，你随时可以再测一次。';

  @override
  String get assessNextKeepGoing => '继续保持';

  @override
  String get assessMildHeadline => '你的回答处于略偏高的范围';

  @override
  String assessMildBody(String concern, String when) {
    return '部分回答显示，在$when里，$concern有时会对你造成困扰。这值得留意，一些小改变通常会有帮助。筛查无法告诉你原因。';
  }

  @override
  String get assessNextWhatYouCanDo => '接下来你可以做什么';

  @override
  String get assessElevatedHeadline => '你的回答处于偏高的范围';

  @override
  String assessElevatedBody(String concern, String when) {
    return '多个回答显示，在$when里，$concern一直在对你造成困扰。这值得关注，而且这种情况很常见。筛查无法告诉你原因。';
  }

  @override
  String get assessReviewHeadline => '建议请专业人士评估';

  @override
  String get assessReviewBody =>
      '你的部分回答显示，尽快和合格的专业人士谈谈会有帮助。这不是诊断，而是提醒你和受过专业训练的人好好聊一聊。';

  @override
  String get assessNextMeantime => '在此期间';

  @override
  String get assessStepBreathingResetTitle => '三分钟呼吸调节';

  @override
  String get assessStepBreathingResetDetail => '适合此刻';

  @override
  String get assessStepSleepTitle => '睡眠支持';

  @override
  String get assessStepSleepDetail => '睡前放松音频和舒缓的睡眠习惯';

  @override
  String get assessStepStressTitle => '缓解压力的呼吸练习';

  @override
  String get assessStepStressDetail => '帮你放松下来的简短练习';

  @override
  String get assessStepTakeMoodCheck => '做心情自测';

  @override
  String get assessStepTakeSleepCheck => '做睡眠自测';

  @override
  String get assessStepTakeStressCheck => '做压力自测';

  @override
  String get assessStepTakeLonelinessCheck => '做孤独感自测';

  @override
  String assessStepTakeCheckWhy(String area) {
    return '因为$area比较突出，所以推荐';
  }

  @override
  String get assessAreasReviewBody =>
      '有好几个方面同时比较突出。合格的专业人士可以帮你理清头绪。这不是诊断，而是提醒你和受过专业训练的人好好聊一聊。';

  @override
  String get assessAreasTypicalBody =>
      '在心情、睡眠、压力和人际联结方面，你的回答目前没有显示出特别需要关注的问题。如果情况有变化，你随时可以再测一次。';

  @override
  String get assessAreasOneHeadline => '大部分方面处于正常范围';

  @override
  String assessAreasOneBody(String area) {
    return '$area是比较值得关注的一项。筛查无法告诉你原因，而且这类情况经常会变化。';
  }

  @override
  String get assessAreasSomeHeadline => '有几个方面值得多加关注';

  @override
  String assessAreasSomeBody(String areas) {
    return '$areas比较突出。这很常见，在其中一方面做些小改变，往往也会对其他方面有帮助。筛查无法告诉你原因。';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first和$last';
  }

  @override
  String get assessListSeparator => '、';

  @override
  String get assessBadgeCompleted => '已完成';

  @override
  String get assessBadgeIncomplete => '未完成';

  @override
  String get assessBadgeReview => '建议专业评估';

  @override
  String get assessErrorOffline => '你已离线，或无法连接到服务器。';

  @override
  String get assessErrorNoSession => '这项自测已不在进行中。';

  @override
  String get assessToday => '今天';

  @override
  String get assessYesterday => '昨天';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天前',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 周前',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个月前',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 道题',
    );
    return '$_temp0 · $minutes 分钟';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 道题',
    );
    return '$_temp0 · 约 $minutes 分钟';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 道题',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => '进行中';

  @override
  String get assessStatusNotStarted => '未开始';

  @override
  String get assessNotDiagnosisShort => '这是筛查结果，不是诊断。';

  @override
  String get assessOfflineTitle => '你已离线';

  @override
  String get assessOfflineBody => '你的答案已保存在此设备上，恢复联网后会自动同步。';

  @override
  String get assessRetry => '重试';

  @override
  String assessAnsweredOf(int done, int total) {
    return '已答 $done/$total 题';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return '已答 $done/$total 题 · 你的答案会保存 7 天';
  }

  @override
  String get assessResume => '继续';

  @override
  String assessResumeCheck(String check) {
    return '继续$check';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return '推荐：$check。$reason';
  }

  @override
  String get assessSuggestedNext => '推荐下一步';

  @override
  String assessTitleWithMeta(String check, String meta) {
    return '$check · $meta';
  }

  @override
  String assessCatalogueRowSemantic(String check, String meta, String status) {
    return '$check，$meta，$status';
  }

  @override
  String get assessFocusedNote => '注意力、创伤相关及其他专项筛查，会在你与专业人士首次交谈后开放。';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area：回答不足，无法判断';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area：$band';
  }

  @override
  String get assessDomainNotEnough => '回答不足';

  @override
  String get assessScreeningResultEyebrow => '筛查结果';

  @override
  String get assessReviewCardTitle => '尽快和专业人士谈谈';

  @override
  String get assessReviewCardBody => '预约时可以分享这个结果，这样你就不必从头解释。';

  @override
  String get assessFindProfessional => '寻找专业人士';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return '如果你现在感到不安全，请联系当地紧急服务（112）或 $crisisLine。';
  }

  @override
  String get assessGetHelpNow => '立即求助';

  @override
  String get assessRemindToast => '我们会在两周后提醒你一次';

  @override
  String get assessStartAgainTitle => '重新开始？';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你已保存的 $count 个答案将被清除。此操作无法撤销。',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => '保留我的答案';

  @override
  String assessSharedWith(String name) {
    return '已与 $name 分享';
  }

  @override
  String get assessSharedBody => '对方能看到这个结果、日期和版本，但看不到你的原始答案。';

  @override
  String get assessStop => '停止';

  @override
  String get assessStopSharing => '停止分享';

  @override
  String get assessSharingStopped => '已停止分享';

  @override
  String get assessHowWorkedOut => '结果是如何得出的';

  @override
  String get assessHowWorkedOutBody =>
      '每个答案都有固定的分值。我们使用经过验证的计分规则把分值相加，绝不使用 AI，然后把总分归入三个区间之一。相同的答案总会得到相同的结果。';

  @override
  String get assessHowCheck => '自测';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check（$code）';
  }

  @override
  String get assessHowInstrumentVersion => '量表版本';

  @override
  String get assessHowScoringVersion => '计分版本';

  @override
  String get assessHowWordingVersion => '措辞版本';

  @override
  String get assessHowYourTotal => '你的总分';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score（范围 $min 至 $max）';
  }

  @override
  String get assessHowYourScore => '你的分数';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return '平均 $score（范围 $min 至 $max）';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent%（总分 $score，满分 $max）';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return '$max 项筛查问题中符合 $score 项';
  }

  @override
  String get assessHowSource => '来源';

  @override
  String get assessHowSkipped => '已跳过';

  @override
  String get assessHowCompleted => '完成日期';

  @override
  String get assessHowWorkedOutNote =>
      '仅凭总分绝不能用于诊断或决定治疗。只有合格的专业人士通过认真交谈才能做到这一点。';

  @override
  String get assessShareTitle => '分享或下载';

  @override
  String assessShareWith(String name) {
    return '与 $name 分享';
  }

  @override
  String get assessYourProfessional => '你的专业人士';

  @override
  String get assessShareBeforeConsultation => '在你下一次咨询之前';

  @override
  String assessShareAgreeSemantic(String name) {
    return '我同意与 $name 分享这个结果、日期和版本';
  }

  @override
  String assessShareAgree(String name) {
    return '我同意与 $name 分享这个结果、日期和版本。我可以随时停止分享。';
  }

  @override
  String get assessShareResult => '分享结果';

  @override
  String assessShareAlready(String name) {
    return '这个结果已与 $name 分享。';
  }

  @override
  String get assessDownloadSummary => '下载摘要（PDF）';

  @override
  String get assessSummarySaved => '摘要已保存到你的下载内容中';

  @override
  String get assessShareNote => '你的原始答案绝不会被分享。摘要包含自测名称、日期、版本和区间，并附有筛查说明。';

  @override
  String get assessWhyTitle => '为什么问这个';

  @override
  String assessWhyTopic(String topic) {
    return '这道题是关于$topic的。';
  }

  @override
  String get assessWhyPrivacy => '除非你选择分享，否则你的答案只有你自己能看到。你可以随时暂停。';

  @override
  String get assessGotIt => '知道了';

  @override
  String get assessLockedTitle => '你暂时还不能使用此功能';

  @override
  String get assessLockedBody => '专项筛查会在你与专业人士首次交谈后开放，这样就有人能和你一起解读结果。';

  @override
  String get assessBackToAssessments => '返回评估';

  @override
  String get assessNotFoundTitle => '找不到这项自测';

  @override
  String get assessNotFoundBody => '它可能已被重命名或停用。你保存的答案和结果都是安全的。';

  @override
  String get assessFirstResult => '这是你这项自测的第一个结果。';

  @override
  String assessLastTime(String date, String band) {
    return '上次（$date）：$band。';
  }

  @override
  String get assessHistoryLink => '历史记录';

  @override
  String get assessConsentScreening => '我了解这是筛查，不是诊断';

  @override
  String get assessConsentRequired => '继续所必需';

  @override
  String get assessConsentProcess => '处理我的答案以显示结果';

  @override
  String assessConsentShare(String name) {
    return '与 $name 分享这个结果';
  }

  @override
  String get assessConsentShareDetail => '可选 · 在你下一次咨询之前';

  @override
  String get assessScreeningEyebrow => '筛查';

  @override
  String assessAboutMinutes(int minutes) {
    return '约 $minutes 分钟';
  }

  @override
  String get assessSkipAnyQuestion => '任何问题都可跳过';

  @override
  String get assessBoundaryNote => '筛查结果不是诊断。只有合格的专业人士才能做出诊断或建议治疗方案。';

  @override
  String get assessExpectPrivate => '仅你可见。除非你选择分享结果，否则没有人能看到你的答案。';

  @override
  String get assessExpectPause => '随时可以暂停。答案会保存 7 天，在任何设备上都能继续。';

  @override
  String get assessExpectOnScreen => '结果只会显示在屏幕上，绝不会出现在通知中。';

  @override
  String get assessBeforeYouStart => '开始之前';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title。$detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return '问题来自 $code，经授权使用，并由我们的临床团队审核。';
  }

  @override
  String get assessSourceOwn => '问题由 Mettafy 临床团队用通俗的语言编写。';

  @override
  String get assessStartCheck => '开始自测';

  @override
  String get assessTickToContinue => '勾选前两项即可继续。';

  @override
  String get assessHistoryNote => '结果只会与你自己在同一项自测中的历史结果比较。你可以删除其中任何一条。';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · 版本 $version';
  }

  @override
  String get assessDeleteTitle => '删除这个结果？';

  @override
  String assessDeleteBody(String check, String date) {
    return '你在 $date 完成的$check将从你的历史记录及你分享过的所有内容中删除。此操作无法撤销。';
  }

  @override
  String get assessKeepIt => '保留';

  @override
  String get assessDelete => '删除';

  @override
  String get assessResultDeleted => '结果已删除';

  @override
  String get assessFilterAll => '全部';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check，$date，$badge。长按可删除。';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return '删除 $date 的$check';
  }

  @override
  String get assessNoResultsTitle => '还没有结果';

  @override
  String get assessNoResultsBody => '完成第一次自测后，结果会显示在这里，你可以看到随时间的变化。';

  @override
  String get assessTakeWellbeingCheck => '做身心健康自测';

  @override
  String assessNoResultYetBody(String check) {
    return '完成第一次$check后，结果会显示在这里，你可以看到随时间的变化。';
  }

  @override
  String assessTakeCheck(String check) {
    return '做$check';
  }

  @override
  String get assessNewerInProgress => '有一项更新的自测正在进行中';

  @override
  String assessQuestionOf(int number, int total) {
    return '第 $number 题，共 $total 题';
  }

  @override
  String get assessPause => '暂停';

  @override
  String assessQuestionAbout(String topic) {
    return '关于：$topic';
  }

  @override
  String get assessAnswerGroup => '答案';

  @override
  String get assessSkipQuestion => '跳过这一题';

  @override
  String get assessWhyAsked => '为什么问我这个？';

  @override
  String get assessPreviousQuestion => '上一题';

  @override
  String get assessPauseTitle => '在这里暂停？';

  @override
  String get assessPauseNothingSaved => '目前还没有保存任何内容。你随时可以开始。';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你的 $count 个答案会保存 7 天。你可以在任何设备上从第 $question 题继续。',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => '继续作答';

  @override
  String get assessLeave => '离开';

  @override
  String get assessSaveAndExit => '保存并退出';

  @override
  String get assessDiscardAnswers => '舍弃我的答案';

  @override
  String get assessExpiredTitle => '为保护隐私，已自动退出登录';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你离开了一段时间。你的 $count 个答案已保存，重新登录后会直接回到第 $question 题。',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => '重新登录';

  @override
  String get assessNotNow => '暂不需要';

  @override
  String get assessSafetyTitle => '谢谢你告诉我们';

  @override
  String get assessSafetyBody =>
      '你的一个回答提到，你有过不想活下去或想伤害自己的念头。这是很沉重的负担，你不必独自承受。和人谈谈会有帮助，就是现在。';

  @override
  String get assessSafetyTalkNow => '现在就找人谈谈';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return '免费且保密 · $crisisLine';
  }

  @override
  String get assessSafetyBookPro => '预约专业人士';

  @override
  String get assessSafetyDanger => '如果你正面临紧迫的危险，请联系当地紧急服务（112）。';

  @override
  String get assessSafetyPrivacy =>
      '你的这个回答会保留在本次自测中，以便结果能推荐合适的下一步。除非你选择分享，否则不会被分享。';

  @override
  String get assessSafetyGetSupport => '立即获得支持';

  @override
  String get assessSafetyContinue => '继续自测';

  @override
  String get assessProcessingLabel => '正在计算你的结果';

  @override
  String get assessProcessingOfflineTitle => '你的答案已保存';

  @override
  String get assessProcessingTitle => '正在查看你的答案';

  @override
  String get assessProcessingOfflineBody =>
      '你已离线。恢复联网后我们会立即计算你的结果。结果会显示在这里，绝不会出现在通知中。';

  @override
  String get assessProcessingBody => '只需几秒钟。结果会显示在这里，绝不会出现在通知中。';

  @override
  String get assessTryAgain => '再试一次';

  @override
  String get assessShowResult => '显示结果';

  @override
  String get assessPreviewTitle => '预览评估状态';

  @override
  String get assessPreviewTypical => '结果 · 正常范围';

  @override
  String get assessPreviewMild => '结果 · 略偏高';

  @override
  String get assessPreviewElevated => '结果 · 偏高';

  @override
  String get assessPreviewIncomplete => '结果 · 未完成';

  @override
  String get assessPreviewReview => '结果 · 专业评估';

  @override
  String get assessPreviewSafety => '问题 · 安全响应';

  @override
  String get assessPreviewSafetyDetail => '支持性过渡页';

  @override
  String get assessPreviewExpired => '问题 · 登录已过期';

  @override
  String get assessPreviewProcessing => '处理中';

  @override
  String get assessPreviewLocked => '专项筛查 · 已锁定';

  @override
  String get assessPreviewLockedDetail => '无权限';

  @override
  String get assessCentreIntro => '简短的筛查，帮你了解自己今天的状态。它们绝不是诊断。';

  @override
  String get assessByArea => '按方面';

  @override
  String get assessTitle => '评估';

  @override
  String get assessHistoryTitle => '评估记录';

  @override
  String assessSavedToast(int question) {
    return '已保存。随时可以从第 $question 题继续。';
  }

  @override
  String get assessLeaveTitle => '不保存就离开？';

  @override
  String get assessLeaveBody => '你在这项自测中的答案将被清除。此操作无法撤销。';

  @override
  String get assessDiscardAndLeave => '舍弃并离开';

  @override
  String assessSignedInToast(int question) {
    return '已登录。你回到了第 $question 题。';
  }

  @override
  String get assessSeeMyResult => '查看我的结果';

  @override
  String get assessNext => '下一题';

  @override
  String get assessByAreaHeader => '按方面';

  @override
  String get assessAssessments => '评估';

  @override
  String get assessLatestResults => '最新结果';

  @override
  String get assessSeeAll => '查看全部';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check，$date，$badge';
  }

  @override
  String get assessBoundaryTitle => '是筛查，不是诊断';

  @override
  String get assessBoundaryScoring =>
      '结果由固定且经过验证的计分规则得出，绝不使用 AI，并且只与你自己的历史结果比较。';

  @override
  String get assessFocusedScreenings => '专项筛查';

  @override
  String get assessAfterFirstConversation => '首次交谈后开放';

  @override
  String get assessTakeItAgain => '再测一次';

  @override
  String get assessHistoryVersionsNote => '这是筛查结果，不是诊断。版本号表示所使用的已审批措辞和计分方法。';

  @override
  String get assessResultCrumb => '结果';

  @override
  String assessResultEyebrow(String date) {
    return '筛查结果 · $date';
  }

  @override
  String get assessResultFooter => 'Mettafy 帮助你照顾身心健康，但不提供诊断。';

  @override
  String get assessMeansTitle => '它意味着什么';

  @override
  String get assessMeans1 => '与大多数做过这项自测的人相比，你的回答处于什么位置。';

  @override
  String assessMeans2(String when) {
    return '$when里你的状态如何。';
  }

  @override
  String get assessMeans3 => '帮你选择可能有用的方法的起点。';

  @override
  String get assessNotMeansTitle => '它不意味着什么';

  @override
  String get assessNotMeans1 => '它不是诊断。只有合格的专业人士才能做出诊断。';

  @override
  String get assessNotMeans2 => '它无法告诉你为什么会有这种感受。';

  @override
  String get assessNotMeans3 => '它不是一成不变的。结果经常会变化，你也可以再测一次。';

  @override
  String get assessShareCardBody => '这样你就不必从头解释。只有在你同意时才会分享，而且你可以随时停止。';

  @override
  String assessChangeBetter(String date) {
    return '比 $date 时更好：变化幅度足以说明问题。';
  }

  @override
  String assessChangeWorse(String date) {
    return '比 $date 时更困难：变化幅度足以说明问题。';
  }

  @override
  String assessChangeSame(String date) {
    return '与 $date 时大致相同。小的起伏很正常。';
  }

  @override
  String assessRecheckOn(String date) {
    return '建议下次自测时间：$date。';
  }

  @override
  String get assessSuggestStart => '推荐原因：这是了解从哪里开始的最快方式。';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return '推荐原因：在你 $date 的身心健康自测中，$area比较突出。';
  }

  @override
  String assessSuggestRecheck(String date) {
    return '推荐原因：距离你 $date 的自测已有一段时间，可以看看情况有什么变化。';
  }

  @override
  String get assessInsDailyLifeTopic => '这些问题让工作、家庭生活或与他人相处变得有多困难';

  @override
  String get assessHowDailyLife => '对日常生活的影响';

  @override
  String get assessTrendTitle => '你的结果变化';

  @override
  String get assessTrendHigherBetter => '越高越好。';

  @override
  String get assessTrendHigherHarder => '越高表示这段时间越困难。';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return '$from 至 $to 共 $count 次结果。最近一次：$value。';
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
  String get billPayOnWeb => '目前请在网页端付款。';

  @override
  String get billCheckoutLoadFailed => 'Razorpay 支付页面无法加载。请检查网络连接后重试。';

  @override
  String get billCrisisAlwaysFree => '危机求助始终免费。';

  @override
  String get billFewerThan20 => '少于 20';

  @override
  String get billDemoPaymentLabel => '演示付款 — 不会产生实际扣款';

  @override
  String billDemoBody(String amount) {
    return '付款处于演示模式，不会扣款。请选择这笔 $amount 的付款结果。';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return '付款处于演示模式，不会扣款。请选择这笔用于 $description 的 $amount 付款结果。';
  }

  @override
  String get billDemoSucceeds => '付款成功';

  @override
  String get billDemoPending => '付款仍在确认中';

  @override
  String get billDemoFails => '付款失败';

  @override
  String get billWelcomePro => '欢迎加入 Mettafy Pro，谢谢你。';

  @override
  String get billPendingTitle => '付款确认中';

  @override
  String get billPendingBody =>
      '这最多需要一分钟。付款确认后，你的方案会立即生效。如果钱已从你的账户扣除，但一小时内没有任何变化，款项会自动退回。';

  @override
  String get billLater => '稍后';

  @override
  String get billCheckAgain => '再查一次';

  @override
  String get billPaymentFailed => '付款未成功，你没有被扣款。';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle => 'Mettafy Pro 提供长期洞察';

  @override
  String get billUpgradeBody => '3 个月视图和季度报告属于 Mettafy Pro。周视图和月视图仍然免费。';

  @override
  String get billUpgradeBack => '显示最近一个月';

  @override
  String get billSeeMettafyPro => '了解 Mettafy Pro';

  @override
  String billSaveWithPro(String amount) {
    return '使用 Pro 可省 $amount';
  }

  @override
  String billPlanCardPro(int pct) {
    return '每次咨询享 $pct% 折扣';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return '每次咨询享 $pct% 折扣 · 已付费至 $date';
  }

  @override
  String get billGetMettafyPro => '获取 Mettafy Pro';

  @override
  String billPlanCardFree(int pct) {
    return '咨询享 $pct% 折扣，并解锁 3 个月洞察';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return '咨询享 $pct% 折扣，并解锁 3 个月洞察 · $price/月起';
  }

  @override
  String billConsultNote(int pct) {
    return 'Pro 会员每次咨询可省 $pct%。';
  }

  @override
  String get billSeePro => '了解 Pro';

  @override
  String billSavingsNote(String amount) {
    return '如果使用 Pro，你今年的咨询费用可以省下 $amount。';
  }

  @override
  String get billOfferOptedOut => '我们不会再向你展示优惠。你随时可以在“设置 → 订阅”中找到 Pro。';

  @override
  String billOfferTitle(int pct) {
    return '每次咨询省 $pct%';
  }

  @override
  String billOfferBody(int pct) {
    return 'Mettafy Pro 为每次预约减免 $pct%，并解锁 3 个月洞察。你的专业人士仍会获得全额费用。';
  }

  @override
  String get billMonthly => '按月';

  @override
  String get billAnnual => '按年';

  @override
  String billPriceMonth(String price) {
    return '每月 $price';
  }

  @override
  String billPriceYear(String price) {
    return '每年 $price';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return '每年 $price · $monthly/月';
  }

  @override
  String billSavePercent(int pct) {
    return '省 $pct%';
  }

  @override
  String get billGetPro => '获取 Pro';

  @override
  String get billNotNow => '暂不需要';

  @override
  String get billDontShowOffers => '不再显示优惠';

  @override
  String get billCrisisFreeAnyPlan => '无论哪种方案，危机求助始终免费。';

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
  String get capQuestionToday => '你今天过得怎么样？';

  @override
  String get capQuestionLookingForward => '有什么事是你期待的吗？说一件就好。';

  @override
  String get capVoiceCheckInTitle => '语音打卡';

  @override
  String get capVideoConfirmTitle => '同时录制视频？';

  @override
  String get capVideoConfirmBody =>
      '视频仅用于本次打卡，绝不会用于情绪分析。处理完成后即会删除，除非你选择保留录音录像。你可以随时关闭摄像头。';

  @override
  String get capVideoConfirmTurnOn => '开启视频';

  @override
  String get capNotNow => '暂不需要';

  @override
  String get capMicrophone => '麦克风';

  @override
  String get capMicrophoneHint => '说几句话';

  @override
  String get capMicGood => '能听到你的声音';

  @override
  String get capMicCheck => '声音太小';

  @override
  String get capCamera => '摄像头';

  @override
  String get capCameraHint => '本次打卡可不开启';

  @override
  String get capCameraGood => '正常';

  @override
  String get capCameraCheck => '未找到';

  @override
  String get capQualityChecks => '质量检查';

  @override
  String get capCheckAgain => '再检查一次';

  @override
  String get capQualityNote => '安静的房间和稳定的光线会有帮助。检查过程中不会录制任何内容，以下任何一项都不会妨碍你继续。';

  @override
  String get capStartWithVoice => '用语音开始';

  @override
  String get capUseVideo => '同时使用视频';

  @override
  String get capStepDeviceCheck => '设备检查';

  @override
  String get capDeviceCheckTitle => '来检查一下你的麦克风和摄像头';

  @override
  String get capDiscardTitle => '停止并舍弃？';

  @override
  String get capDiscardBody => '本次打卡的内容都不会保留。你可以随时再试，或改用问卷。';

  @override
  String get capDiscardConfirm => '停止并舍弃';

  @override
  String get capKeepRecording => '继续录制';

  @override
  String get capRecordingDiscarded => '录制内容已舍弃';

  @override
  String get capNoiseHint => '周围有点吵。可以继续，也可以换个安静点的地方。';

  @override
  String get capFramingHint => '稍微往中间移一点，让你的脸在轮廓框内。';

  @override
  String get capCameraOff => '关闭摄像头，继续用语音';

  @override
  String get capStartAgain => '重新开始';

  @override
  String get capFinishRecording => '结束录制';

  @override
  String get capFinishQuestion => '完成这一题';

  @override
  String get capResumeRecording => '继续录制';

  @override
  String get capPauseRecording => '暂停录制';

  @override
  String capQuestionOf(int index, int total) {
    return '第 $index 题，共 $total 题';
  }

  @override
  String get capRecordingTime => '录制时长';

  @override
  String get capCameraPreviewCaption => '摄像头预览。请让你的脸保持在轮廓框内';

  @override
  String get capTalkHint => '说大约一分钟就好，没有标准答案。';

  @override
  String get capProcessing => '处理中';

  @override
  String get capListeningBack => '正在回听';

  @override
  String get capProcessingKeep => '大约 20 秒。你选择了保留录音，它会保存 7 天。';

  @override
  String get capProcessingDelete => '大约 20 秒。处理完成后，你的录音会立即删除。';

  @override
  String get capSaveFailed => '无法保存本次打卡';

  @override
  String get capSimulatedNote => '此版本中的录制是模拟的：目前没有任何声音或视频离开你的设备。';

  @override
  String get capBackToAssessments => '返回评估';

  @override
  String get capBadgeOptional => '可选';

  @override
  String get capBadgeExperimental => '实验性';

  @override
  String get capExplainLooksAtLead => '它会分析什么。';

  @override
  String get capExplainLooksAtBody => '你说话的语速、停顿和能量，只与你自己之前的录音进行比较。';

  @override
  String get capExplainNeverLead => '它绝不会做什么。';

  @override
  String get capExplainNeverBody => '它不会从你的面部读取情绪，也绝不会给出任何概率或诊断。';

  @override
  String get capExplainRecordingLead => '录音会如何处理。';

  @override
  String get capExplainRecordingBody => '处理完成后立即删除，除非你选择保留。';

  @override
  String get capConsentVoice => '为本次打卡录制我的声音';

  @override
  String get capConsentVoiceHint => '继续所必需';

  @override
  String get capConsentVideo => '同时录制视频';

  @override
  String get capConsentVideoHint => '可选。仅用于本次打卡，绝不用于情绪分析。';

  @override
  String get capConsentKeep => '之后保留录音';

  @override
  String get capConsentKeepOn => '开启：保留 7 天后删除。你随时可以提前删除。';

  @override
  String get capConsentKeepOff => '关闭：处理完成后立即删除';

  @override
  String capConsentShare(String name) {
    return '与 $name 分享摘要';
  }

  @override
  String get capConsentShareGeneric => '与你的专业人士分享摘要';

  @override
  String get capConsentShareOn => '开启：对方能看到摘要，但绝对看不到录音';

  @override
  String get capConsentShareOff => '关闭：只有你能看到';

  @override
  String capNotSaved(String error) {
    return '未保存：$error';
  }

  @override
  String get capPrivacyNote => '录音都经过加密，绝不用于广告，除非你开启分享，否则绝不会分享给专业人士。';

  @override
  String capStepTitle(int step, int total, String label) {
    return '第 $step 步，共 $total 步 · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return '第 $step 步，共 $total 步';
  }

  @override
  String get capChecking => '检查中…';

  @override
  String get capCameraPreview => '摄像头预览';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title：$status';
  }

  @override
  String get capLight => '光线';

  @override
  String get capLightGood => '脸部光线稳定';

  @override
  String get capLightFix => '有点暗。如果可以，请面向窗户或台灯。';

  @override
  String get capNoise => '背景噪音';

  @override
  String get capNoiseGood => '足够安静';

  @override
  String get capNoiseFix => '有些噪音。换个安静点的地方会更好，但你也可以继续。';

  @override
  String get capFraming => '取景';

  @override
  String get capFramingGood => '脸在轮廓框内';

  @override
  String get capFramingFix => '稍微往中间移一点。';

  @override
  String capRecordingClock(String time) {
    return '录制中 · $time';
  }

  @override
  String capPausedClock(String time) {
    return '已暂停 · $time';
  }

  @override
  String get capDismiss => '关闭';

  @override
  String get capLoadFailed => '无法加载本次打卡';

  @override
  String get capCheckConnection => '请检查网络连接后重试。';

  @override
  String get capEmptyTitle => '还没有打卡记录';

  @override
  String get capEmptyBody => '语音打卡是可选的。完成一次后，摘要会显示在这里。';

  @override
  String get capEmptyAction => '开始打卡';

  @override
  String get capNoticedEyebrow => '我们注意到';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label：$value。$explain';
  }

  @override
  String get capMeaningEyebrow => '这可能意味着';

  @override
  String get capCertaintyEyebrow => '可信程度';

  @override
  String get capLimitsTitle => '本次打卡的局限';

  @override
  String get capLimitExperimental => '属于实验性功能，未经临床工具验证。';

  @override
  String get capLimitAffectedBy => '会受到背景噪音、感冒以及你所说语言的影响。';

  @override
  String get capLimitNoScore => '绝不会以分数或概率的形式显示，也绝不会单独用来提示结果。';

  @override
  String get capNotADiagnosis => '这不是诊断。只有合格的专业人士才能做出诊断或建议治疗方案。';

  @override
  String get capTalkSemantics => '和你的 AI 伙伴聊一聊';

  @override
  String get capAiCompanion => 'AI 伙伴';

  @override
  String get capTalkTitle => '聊一聊';

  @override
  String get capTalkSubtitle => '和你的 AI 伙伴';

  @override
  String capRetentionNote(String note) {
    return '$note此摘要会一直保留，直到你删除它。';
  }

  @override
  String get capKeptTitle => '录音已保留 7 天';

  @override
  String get capKeptBodyAfter7Days => '你选择了保留。7 天后会自动删除。';

  @override
  String capKeptBodyOn(String date) {
    return '你选择了保留。它会在 $date 自动删除。';
  }

  @override
  String get capDeleteNow => '立即删除';

  @override
  String get capDeleteRecordingTitle => '删除录音？';

  @override
  String get capDeleteRecordingBody => '摘要会保留。音频和视频会立即删除。';

  @override
  String get capDeleteRecordingConfirm => '删除录音';

  @override
  String get capRecordingDeleted => '录音已删除';

  @override
  String get capStopSharing => '停止分享';

  @override
  String get capShareWithPro => '与专业人士分享';

  @override
  String get capSharingStopped => '已停止分享';

  @override
  String get capSummaryShared => '摘要已分享给你的专业人士。录音绝不会被分享。';

  @override
  String get capDeleteCheckIn => '删除本次打卡';

  @override
  String get capDelete => '删除';

  @override
  String get capDeleteCheckInTitle => '删除本次打卡？';

  @override
  String get capDeleteCheckInBody => '摘要会立即从你的账户中删除，并在 30 天内从我们的备份中删除。此操作无法撤销。';

  @override
  String get capDeletePermanently => '永久删除';

  @override
  String get capKeepIt => '保留';

  @override
  String get capDeletedTitle => '打卡已删除';

  @override
  String get capDeletedBody =>
      '摘要已从你的账户中删除，并将在 30 天内从我们的备份中删除。其他内容不变：你的计划和结果都保持原样。';

  @override
  String get capContinue => '继续';

  @override
  String get capUseQuestionnaire => '改用问卷';

  @override
  String get capIntroTitle => '语音和视频打卡';

  @override
  String get capIntroBody => '说一分钟话，代替点选答案。有些人觉得说出来更容易表达自己的状态。';

  @override
  String get capStepConsent => '同意';

  @override
  String get capVoiceNeeded => '本次打卡需要录音。用问卷也同样有效。';

  @override
  String get capAgreeContinue => '同意并继续';

  @override
  String get capConsentTitle => '录制什么由你决定';

  @override
  String get capConsentBody => '只有第一项是必需的。之后可以随时在“设置”中更改。';

  @override
  String get capHowItWorks => '如何进行';

  @override
  String get capHowStep1 => '同意录制的内容';

  @override
  String get capHowStep2 => '快速检查麦克风和摄像头';

  @override
  String get capHowStep3 => '大声回答两个问题，每题大约一分钟';

  @override
  String get capHowStep4 => '阅读简短摘要，然后选择保留或删除';

  @override
  String get capAssessmentsLink => '评估';

  @override
  String get capWhatNext => '下一步';

  @override
  String get careNoTimesSoon => '近期无空闲时间';

  @override
  String get careScopeCardPsychiatrist => '可进行评估、诊断和开药。';

  @override
  String get careScopeCardClinical => '评估与心理治疗。不开药。';

  @override
  String get careScopeCardCounsellingPsych => '针对生活压力和人际关系的谈话治疗。不开药。';

  @override
  String get careScopeCardCounsellor => '支持性咨询。不做诊断，也不开药。';

  @override
  String get careExplainerPsychiatrist => '医学医生，可以评估、诊断和开药，也可能提供心理治疗。';

  @override
  String get careExplainerClinical =>
      '受过专业训练的心理学家，能进行评估并提供结构化的心理治疗，例如认知行为疗法（CBT）。不开药。';

  @override
  String get careExplainerCounsellingPsych =>
      '提供谈话治疗的心理学家，帮助应对生活压力、人际关系、哀伤和人生转变。不开药，需要临床评估时会转介。';

  @override
  String get careExplainerCounsellor =>
      '提供一个平静、务实的倾诉空间。不是临床人员：不做诊断，也不开药，需要临床评估时会转介。';

  @override
  String get careCanDoPsychiatrist => '评估、诊断和开药，也可能提供心理治疗。';

  @override
  String get careCanDoClinical => '评估并提供结构化的心理治疗。';

  @override
  String get careCanDoCounsellingPsych => '针对生活压力、人际关系和哀伤的谈话治疗。';

  @override
  String get careCanDoCounsellor => '倾听、支持，并帮你理清思路。';

  @override
  String get careCannotDoPsychiatrist => '复诊通常比治疗师次数少、时间短。';

  @override
  String get careCannotDoClinical => '不开药。';

  @override
  String get careCannotDoCounsellingPsych => '不开药。需要临床评估时会转介。';

  @override
  String get careCannotDoCounsellor => '不是临床人员。不做诊断，也不开药。';

  @override
  String get careGoodWhenPsychiatrist => '睡眠、心情或担忧影响到了日常生活，或者你想谈谈药物。';

  @override
  String get careGoodWhenClinical => '你想通过几次会谈了解自己的模式并学习技巧。';

  @override
  String get careGoodWhenCounsellingPsych => '生活中有些事让你感到沉重，你想要一个有条理的倾诉空间。';

  @override
  String get careGoodWhenCounsellor => '你希望有人倾听，陪你重新站稳脚跟。';

  @override
  String get carePluralPsychiatrists => '精神科医生';

  @override
  String get carePluralClinical => '临床心理学家';

  @override
  String get carePluralCounsellingPsych => '咨询心理学家';

  @override
  String get carePluralCounsellors => '心理咨询师';

  @override
  String get careQualificationMdPsychiatry => '医学博士（精神病学）';

  @override
  String get careVerifiedRecently => '近期';

  @override
  String careTimeRange(String start, String end) {
    return '$start至$end';
  }

  @override
  String careDateTimeLong(String date, String time) {
    return '$date，$time';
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
  String get careToday => '今天';

  @override
  String get careTomorrow => '明天';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天后',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => '24 小时';

  @override
  String get careRefundPeriod => '5 到 7 个工作日';

  @override
  String get careWhenToday => '今天';

  @override
  String get careWhenThisWeek => '本周';

  @override
  String get careWhenEvenings => '晚上';

  @override
  String get careWhenWeekends => '周末';

  @override
  String get careFeeAny => '不限费用';

  @override
  String careFeeUpTo(String amount) {
    return '最高 $amount';
  }

  @override
  String get careGenderWoman => '女性';

  @override
  String get careGenderMan => '男性';

  @override
  String get careShareResultsLabel => '我最新的筛查结果';

  @override
  String get careShareResultsDescription => '已完成自测的分数和区间。这是筛查结果，不是诊断。';

  @override
  String get careShareTrendsLabel => '我四周的趋势';

  @override
  String get careShareTrendsDescription => '过去 28 天的心情、睡眠和练习。';

  @override
  String get careShareAiSummaryLabel => 'AI 伙伴生成的摘要';

  @override
  String get careShareAiSummaryDescription => '一份你可以先阅读的简短摘要。绝不包含对话本身。';

  @override
  String get careShareNothing => '不分享任何内容';

  @override
  String get careShareResultsShort => '最新筛查结果';

  @override
  String get careShareTrendsShort => '四周趋势';

  @override
  String get careShareAiSummaryShort => 'AI 伙伴摘要';

  @override
  String get careListSeparator => '、';

  @override
  String get careTabUpcoming => '即将到来';

  @override
  String get careTabPast => '已结束';

  @override
  String get careTabCancelled => '已取消';

  @override
  String get careRatingHelpful => '有帮助';

  @override
  String get careRatingMixed => '一般';

  @override
  String get careRatingNotHelpful => '没帮助';

  @override
  String careReviewWeekOf(String date) {
    return '复查 · $date当周';
  }

  @override
  String get careYourProfessional => '你的专业人士';

  @override
  String get careProNotFoundTitle => '找不到这位专业人士';

  @override
  String get careProNotFoundBody => '对方可能已不再接受新预约。搜索中列出的每一位都已通过验证且可预约。';

  @override
  String get careFindAProfessional => '寻找专业人士';

  @override
  String get careAppointmentsTitle => '预约';

  @override
  String get careRemindersPrivacyNote => '提醒绝不会在锁屏上显示专业人士的姓名。';

  @override
  String get careAppointmentTitle => '预约详情';

  @override
  String get careAppointmentNotFoundTitle => '找不到这个预约';

  @override
  String get careAppointmentNotFoundBody => '它可能已被改期或删除。';

  @override
  String get careAllAppointments => '所有预约';

  @override
  String get careBookingTitle => '预约';

  @override
  String get careBookingClosePending => '关闭，预约保持待确认';

  @override
  String get careBookingBackToReview => '返回确认页';

  @override
  String get careViewAppointment => '查看预约';

  @override
  String get careBackToHome => '返回首页';

  @override
  String get careYourAppointments => '你的预约';

  @override
  String get careFilters => '筛选';

  @override
  String careFiltersOn(int count) {
    return '筛选，已启用 $count 项';
  }

  @override
  String get careNoMatches => '没有匹配结果';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 位已验证的专业人士',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote => '每位专业人士的执业注册都经过 Mettafy 核查后才能被预约。';

  @override
  String get careRemoveFromSaved => '取消收藏';

  @override
  String get careSaveProfile => '收藏资料';

  @override
  String get careSavedToList => '已收藏到你的列表';

  @override
  String get careRemovedFromSaved => '已取消收藏';

  @override
  String get careSeeAllAvailability => '查看所有可预约时间';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return '你的照护计划，由$name撰写。更新于 $date';
  }

  @override
  String get careYourCarePlan => '你的照护计划';

  @override
  String careWrittenByUpdated(String name, String date) {
    return '由$name撰写 · 更新于 $date';
  }

  @override
  String get careOfflineTitle => '你已离线';

  @override
  String get careLoadFailedTitle => '无法加载此内容';

  @override
  String get careCheckConnection => '请检查网络连接后重试。';

  @override
  String get careAppointmentMissingTitle => '找不到该预约';

  @override
  String get careAppointmentMissingBody => '它可能已被取消或改期。';

  @override
  String get careSearchHint => '姓名、语言或困扰';

  @override
  String get careSearchLabel => '按姓名、语言或困扰搜索';

  @override
  String get careTypeOfProfessional => '专业人士类型';

  @override
  String get careKindAll => '全部';

  @override
  String get careClearFilters => '清除筛选';

  @override
  String get careClear => '清除';

  @override
  String get careCredentialsVerified => '资质已验证';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name，$kind。$scope 最近可约：$next。$languages。$fee';
  }

  @override
  String careKindQualification(String kind, String qualification) {
    return '$kind · $qualification';
  }

  @override
  String careNextSlot(String time) {
    return '最近可约：$time';
  }

  @override
  String get careKindGuideCardSemantics => '不确定该找谁？了解每类专业人士能做什么、不能做什么';

  @override
  String get careNotSureWhoToSee => '不确定该找谁？';

  @override
  String get careKindGuideCardBody => '每类专业人士能做什么、不能做什么';

  @override
  String get careKindGuideTitle => '哪类专业人士适合我？';

  @override
  String get careKindGuideIntro =>
      '选择其中任何一位都是很好的第一步。如果不确定，心理咨询师或心理学家可以帮你判断，并为你转介。';

  @override
  String get careClinician => '临床人员';

  @override
  String get careNotAClinician => '非临床人员';

  @override
  String careSeeKind(String kinds) {
    return '查看$kinds';
  }

  @override
  String get careNeedHelpNowLead => '现在就需要帮助？';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return '请使用“立即求助”，或拨打 $crisisLine。免费且随时可用。';
  }

  @override
  String get careFilterProfessional => '专业人士';

  @override
  String get careFilterConsultationType => '咨询方式';

  @override
  String get careFilterLanguage => '语言';

  @override
  String get careFilterWhen => '时间';

  @override
  String get careFilterFee => '每次费用';

  @override
  String get careFilterPreferToSee => '我更希望对方是';

  @override
  String get careNoPreference => '无偏好';

  @override
  String get careClearAll => '全部清除';

  @override
  String get careNoMatchesYet => '暂无匹配结果';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '显示 $count 位专业人士',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return '没有与“$query”匹配的结果。试试姓名、语言或某种困扰，例如睡眠。';
  }

  @override
  String careNoResultsFilters(String filters) {
    return '本周没有同时符合$filters的人选。放宽一个条件通常就会有结果。';
  }

  @override
  String get careNoResultsTitle => '没有人同时符合所有筛选条件';

  @override
  String get careClearSearch => '清除搜索';

  @override
  String careRemoveFilter(String filter) {
    return '移除“$filter”';
  }

  @override
  String get careClearAllFilters => '清除所有筛选';

  @override
  String careListAnd(String items, String last) {
    return '$items和$last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条评价',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years 年',
    );
    return '$rating 分（$_temp0）· 从业 $_temp1';
  }

  @override
  String careWhatKindDoes(String kind) {
    return '$kind做什么';
  }

  @override
  String get careCompareKinds => '比较各类专业人士';

  @override
  String get careCredentials => '资质';

  @override
  String get careQualification => '学历';

  @override
  String get careRegistration => '执业注册';

  @override
  String get careVerifiedByMettafy => '已由 Mettafy 验证';

  @override
  String get careExperience => '经验';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 年',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => '语言';

  @override
  String get careBasedIn => '所在地';

  @override
  String careBasedInValue(String city) {
    return '$city · 为印度各地的人提供线上服务';
  }

  @override
  String get careConsultations => '咨询';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · $minutes 分钟';
  }

  @override
  String careFreeCancelBefore(String window) {
    return '开始前 $window 以前可免费取消或改期。';
  }

  @override
  String get careAbout => '简介';

  @override
  String get careNextAvailable => '最近可约时间';

  @override
  String get careNoOpenTimesThreeWeeks => '未来三周没有可预约的时间。';

  @override
  String get careWhatPeopleSay => '大家的评价';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条评价',
    );
    return '评分 $rating（满分 5），共 $_temp0';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote => '评价来自完成过会谈的人，绝不显示姓名。';

  @override
  String careQuoted(String text) {
    return '“$text”';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return '预约 · 第 $step 步，共 $total 步';
  }

  @override
  String careStepOf(int step, int total) {
    return '第 $step 步，共 $total 步';
  }

  @override
  String get careMorning => '上午';

  @override
  String get careAfternoon => '下午';

  @override
  String get careEvening => '晚上';

  @override
  String get carePreviousWeek => '上一周';

  @override
  String get careNextWeek => '下一周';

  @override
  String get careDotMeansOpen => '带圆点表示当天有可预约的时间。';

  @override
  String careSlotJustBooked(String time) {
    return '$time 刚刚被其他人预约了';
  }

  @override
  String get careSlotJustBookedBody => '你没有被扣款。请在下方选择其他时间。';

  @override
  String get careDismiss => '关闭';

  @override
  String get careThatDidntWork => '操作未成功';

  @override
  String careNoTimesLeftOn(String weekday) {
    return '$weekday已没有可预约的时间';
  }

  @override
  String get carePickDayWithDot => '请选择带圆点的日期，或看看下一周。';

  @override
  String get careTimesInIst => '时间按你的时区显示，即印度标准时间。';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time，已被预约';
  }

  @override
  String get careShareBeforeSession => '会谈前分享';

  @override
  String careShareConsentNote(String name) {
    return '你决定$name能看到什么，也可以随时停止分享。Mettafy 不会分享其他任何内容。';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => '咨询费';

  @override
  String get careProSaving => 'Pro 优惠';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => '税费';

  @override
  String get careIncluded => '已包含';

  @override
  String get careYouPay => '你需支付';

  @override
  String get careProSavingNote => '优惠由 Mettafy 承担：你的专业人士仍会获得全额费用。';

  @override
  String get carePaymentPending => '待付款';

  @override
  String get careStatusCancelled => '已取消';

  @override
  String get careStatusCompleted => '已完成';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · $minutes 分钟 · $name';
  }

  @override
  String get careCheckPayment => '查看付款';

  @override
  String get careJoinNow => '立即加入';

  @override
  String careJoinOpensBefore(int minutes) {
    return '开始前 $minutes 分钟可以加入';
  }

  @override
  String get careDetails => '详情';

  @override
  String get careBookAgain => '再次预约';

  @override
  String get careGiveFeedback => '提供反馈';

  @override
  String get careBookAnotherTime => '预约其他时间';

  @override
  String get careEmptyUpcomingTitle => '还没有预约';

  @override
  String get careEmptyUpcomingBody => '预约咨询后会显示在这里，开始前会提醒你。';

  @override
  String get careEmptyPastTitle => '没有已结束的咨询';

  @override
  String get careEmptyPastBody => '你参加过的会谈会列在这里。';

  @override
  String get careEmptyCancelledTitle => '没有已取消的预约';

  @override
  String get careEmptyCancelledBody => '已取消的预约及其退款会显示在这里。';

  @override
  String get careChooseTimeToContinue => '选择一个时间以继续';

  @override
  String get careConfirmNewTime => '确认新时间';

  @override
  String carePayAndConfirm(String amount) {
    return '支付 $amount 并确认';
  }

  @override
  String get careContinue => '继续';

  @override
  String get carePayOnWeb => '目前请在网页端付款。';

  @override
  String get carePaymentsUnavailable => '付款功能暂不可用。没有产生任何扣款。';

  @override
  String careMoveAppointmentWith(String name) {
    return '更改与$name的预约时间';
  }

  @override
  String careChooseTimeWith(String name) {
    return '选择与$name会谈的时间';
  }

  @override
  String careCurrently(String when) {
    return '当前时间：$when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return '开始前 $window 以前可免费改期。';
  }

  @override
  String careWhatShouldSee(String name) {
    return '你希望$name看到什么？';
  }

  @override
  String careShareStepIntro(String name) {
    return '$name只能看到你在这里开启的内容，而且仅限本次咨询。分享是可选的，无论是否分享，会谈都能正常进行。';
  }

  @override
  String get careNeverShared => '绝不分享';

  @override
  String get careNeverSharedAi => '你与 AI 伙伴的对话';

  @override
  String get careNeverSharedJournal => '日记和录音';

  @override
  String get careNeverSharedOther => '其他预约的任何内容';

  @override
  String get careNoteLabel => '有什么想聊的吗？（可选）';

  @override
  String get careNoteHint => '例如：截止日期过后，睡眠变得更困难了';

  @override
  String get careNoteHelper => '仅你可见。会显示在你的预约中，方便你记起。';

  @override
  String get careCheckNewTime => '确认新时间';

  @override
  String get careReviewAndPay => '确认并付款';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · $minutes 分钟';
  }

  @override
  String careMovingFrom(String when) {
    return '原时间：$when';
  }

  @override
  String careSharingWith(String name) {
    return '与$name分享';
  }

  @override
  String get careChange => '更改';

  @override
  String careProEndsBeforeSession(String date) {
    return '你的 Pro 方案将于 $date 到期，早于本次会谈。由于你现在付款，优惠依然适用。';
  }

  @override
  String get carePayWith => '付款方式';

  @override
  String get careRazorpayCheckout => 'Razorpay 安全支付';

  @override
  String get carePayDemoNote => '付款处于演示模式。你可以选择付款结果，不会产生任何扣款。';

  @override
  String get carePayWebOnlyNote => '目前请在网页端付款。Razorpay 支付会在 Mettafy 的浏览器版本中打开。';

  @override
  String get carePayRazorpayNote =>
      '银行卡、UPI、网银或电子钱包。付款信息在 Razorpay 上输入，绝不在 Mettafy 中输入。';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return '付款期间，你的时段会保留 $minutes 分钟。';
  }

  @override
  String get careAddedToCalendar => '已添加到你的日历。日程标题仅为“预约”。';

  @override
  String get careTryAnotherMethod => '换一种付款方式';

  @override
  String get careTryAgain => '再试一次';

  @override
  String get carePaymentFailedTitle => '付款未成功';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return '你没有被扣款。你与$name的时段会再保留 $minutes 分钟。';
  }

  @override
  String get carePaymentConfirmingTitle => '付款确认中';

  @override
  String get carePaymentConfirmingBody => '这最多需要一分钟。请保持此页面打开，你的时段正在为你保留。';

  @override
  String get careCheckStatus => '查看状态';

  @override
  String get careNeedHelpWithPayment => '付款遇到问题？';

  @override
  String get careHelpWithPayment => '付款帮助';

  @override
  String get careHelpWithPaymentBody =>
      '如果钱已从你的账户扣除，但预约在一小时内仍未确认，款项会自动退回。你也可以在“设置”中联系客服，并注明付款时间。';

  @override
  String careMovedTo(String weekday, String time) {
    return '已改到$weekday $time';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when。已通知$name。你选择分享的内容保持不变。';
  }

  @override
  String get careAddToCalendar => '添加到日历';

  @override
  String get careYouAreBooked => '预约成功';

  @override
  String get careBookedBody => '我们已将详情发送到你的邮箱。锁屏上不会显示任何预约信息。';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · $minutes 分钟';
  }

  @override
  String careSharingSummary(String items) {
    return '分享内容：$items';
  }

  @override
  String get careStatusConfirmed => '已确认';

  @override
  String get carePaymentHeldBody => '你的时段正在为你保留。这最多需要一分钟，确认后我们会通知你。';

  @override
  String get carePaymentReceived => '已收到付款，预约成功。';

  @override
  String get carePaymentStillConfirming => '仍在确认中，我们会通知你。';

  @override
  String careRangeMode(String range, String mode) {
    return '$range · $mode';
  }

  @override
  String careKindLanguages(String kind, String languages) {
    return '$kind · $languages';
  }

  @override
  String get careJoinAfterPayment => '付款确认后即可加入';

  @override
  String get careJoinConsultation => '加入咨询';

  @override
  String careJoinOpensAt(String time) {
    return '$time 起可以加入';
  }

  @override
  String get careTestCameraMic => '测试摄像头和麦克风';

  @override
  String get careBeforeYouJoin => '加入之前';

  @override
  String get careNoteWhatToTalkAbout => '记下你想聊的内容';

  @override
  String careYourNoteValue(String note) {
    return '你的备注：$note';
  }

  @override
  String get careHowToPrepare => '如何准备';

  @override
  String get careReschedule => '改期';

  @override
  String get careCancel => '取消';

  @override
  String get careCancelAppointment => '取消预约';

  @override
  String careFreeCancelUntil(String when) {
    return '在 $when 之前可免费取消或改期。之后取消，费用将不予退还。';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return '现在距离开始已不足 $window，如果取消，费用将不予退还。你仍可以改期一次。';
  }

  @override
  String get careLockScreenNote => '锁屏上不会显示这次预约的任何信息。提醒只会显示“你有一个预约”。';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · $minutes 分钟';
  }

  @override
  String get careHowWasIt => '感觉怎么样？';

  @override
  String get careThanksForFeedback => '感谢你的反馈';

  @override
  String get careBookFollowUp => '预约复诊';

  @override
  String get careWhatYouShared => '你分享的内容';

  @override
  String get careNothingIsShared => '没有分享任何内容';

  @override
  String careStillShared(String items) {
    return '仍在分享：$items';
  }

  @override
  String get careStop => '停止';

  @override
  String careNoLongerSees(String name) {
    return '$name已无法再看到你分享的内容。';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return '$name为你制定的照护计划';
  }

  @override
  String get careCancelledTitle => '你的预约已取消';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$when，与$name。你的退款 $amount 将在 $period内退回原付款方式。';
  }

  @override
  String get careTipQuietPlace => '找一个安静、私密的地方，如果可以，请戴上耳机。';

  @override
  String get careTipWifi => '尽量用 Wi-Fi 加入。网络较弱时，纯音频也能正常使用。';

  @override
  String get careTipJotDown => '记下两三件你最想聊的事。';

  @override
  String get careTipMedicines => '如有需要，准备好你正在服用的药物清单。';

  @override
  String careNothingPreparedOk(String name) {
    return '什么都不准备也没关系。$name会引导对话。';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text。$action';
  }

  @override
  String careWhatCanSee(String name) {
    return '$name能看到的内容';
  }

  @override
  String careManageSharingBody(String name) {
    return '你关闭某一项后，$name会立即失去访问权限。对方撰写的临床记录归对方所有；你分享的内容仍归你所有。';
  }

  @override
  String get careDone => '完成';

  @override
  String get careStopSharingEverything => '停止分享所有内容';

  @override
  String get careStarterSleep => '最近睡眠变差了';

  @override
  String get careStarterWorry => '下班后的担忧';

  @override
  String get careStarterMedication => '关于药物的问题';

  @override
  String get careStarterScreening => '筛查结果意味着什么';

  @override
  String get careWhatToTalkAbout => '你想聊些什么？';

  @override
  String get careNotePrivate => '这条备注仅你可见。如果愿意，可以在会谈中提出。';

  @override
  String get careYourNote => '你的备注';

  @override
  String get careNoteFewWords => '几句话就够了';

  @override
  String get careSaveNote => '保存备注';

  @override
  String get careNoteSaved => '备注已保存';

  @override
  String get careCancelThisTitle => '取消这个预约？';

  @override
  String careCancelRefundBody(String amount) {
    return '你仍在免费取消期内，$amount 将退回到你的原付款方式。';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return '现在距离开始已不足 $window，费用将不予退还。改期一次仍然免费。';
  }

  @override
  String get careKeepAppointment => '保留我的预约';

  @override
  String get careRescheduleInstead => '改为改期';

  @override
  String get careCancelFailed => '无法取消。请稍后再试。';

  @override
  String careCancelDone(String name) {
    return '预约已取消。已通知$name。';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return '每次咨询开始前 $minutes 分钟可以加入。你决定每位专业人士能看到什么。';
  }

  @override
  String get careCarePlan => '照护计划';

  @override
  String get careAppointmentNotFoundBodyWeb => '它可能已被改期或删除。你的其他预约在下方。';

  @override
  String get careBook => '预约';

  @override
  String get careBackToProfile => '返回资料页';

  @override
  String get careBack => '返回';

  @override
  String get careYourBooking => '你的预约';

  @override
  String get careSummaryWhen => '时间';

  @override
  String get careNotChosenYet => '尚未选择';

  @override
  String get careSummaryConsultation => '咨询';

  @override
  String get careSummarySharing => '分享';

  @override
  String get careFindWebSubtitle =>
      '精神科医生、心理学家和心理咨询师，每一位都经过验证。每份资料都会说明这位专业人士能做什么、不能做什么。';

  @override
  String careFiltersCount(int count) {
    return '筛选 · $count';
  }

  @override
  String carePreviewOf(String name) {
    return '$name的预览';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · $minutes 分钟';
  }

  @override
  String get careViewFullProfile => '查看完整资料';

  @override
  String get careNoPlanTitle => '还没有照护计划';

  @override
  String get careNoPlanBody => '咨询后，精神科医生或心理学家可能会在这里与你分享计划。';

  @override
  String carePlanWebSubtitle(String name) {
    return '由$name撰写。只读：Mettafy 帮助你坚持执行，绝不会修改它。';
  }

  @override
  String get careWrittenByClinician => '由你的临床医生撰写';

  @override
  String get careReadOnly => '只读';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · 更新于 $date';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return '只有$name可以修改这份计划。Mettafy 和 AI 伙伴可以提醒你，但绝不会修改它。';
  }

  @override
  String get careThePlan => '计划内容';

  @override
  String careInAuthorsWords(String name) {
    return '$name的原话';
  }

  @override
  String get careGoalsFourWeeks => '未来四周的目标';

  @override
  String get careFollowUpTasks => '后续任务';

  @override
  String careTasksDoneOf(int done, int total) {
    return '你的任务已完成 $done/$total';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {'true': '，已完成', 'other': ''});
    return '$title，你的任务，$due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return '你 · $due';
  }

  @override
  String careOpenTask(String title) {
    return '打开$title';
  }

  @override
  String careTaskTheirsSemantics(String title, String name, String due) {
    return '$title，$name的任务，$due';
  }

  @override
  String careTaskNameDue(String name, String due) {
    return '$name · $due';
  }

  @override
  String get careTickingNote => '勾选任务只会记录你的进度，不会改变计划。';

  @override
  String get careNextReview => '下次复查';

  @override
  String careReviewNotBooked(String when) {
    return '$when · 尚未预约';
  }

  @override
  String careBookedFor(String when) {
    return '已预约 $when';
  }

  @override
  String get careFindATime => '找个时间';

  @override
  String get careBetweenSessions => '会谈之间';

  @override
  String get careHelpNow => '立即求助';

  @override
  String get careQuestionsAboutPlan => '对计划有疑问？可以在下次咨询时提出。';

  @override
  String get careLeaveConsultationTitle => '离开咨询？';

  @override
  String careLeaveConsultationBody(String time) {
    return '在 $time 之前，你可以从预约页面重新加入。';
  }

  @override
  String get careStay => '留下';

  @override
  String get careLeave => '离开';

  @override
  String get careYourCameraPreview => '你的摄像头预览';

  @override
  String get careCameraNotAvailable => '摄像头不可用';

  @override
  String get careStartingCamera => '正在启动摄像头…';

  @override
  String get careCameraIsOff => '摄像头已关闭';

  @override
  String get careCouldntConnect => '无法为你接通';

  @override
  String get careCameraNotWorkingTitle => '你的摄像头无法使用';

  @override
  String careCameraNotWorkingBody(String name) {
    return '在解决问题期间，你可以先用纯音频加入。我们会告知$name你正在使用音频。';
  }

  @override
  String get careCheckCameraMic => '检查你的摄像头和麦克风';

  @override
  String get careReadyToJoin => '准备好加入了吗？';

  @override
  String get careDeviceCheckNote => '不会录制或发送任何内容，这只是检查你的设备。';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$when，与$name。会谈绝不会被录制。';
  }

  @override
  String get careMicPickingUp => '麦克风能收到声音';

  @override
  String get careMicIsOff => '麦克风已关闭';

  @override
  String get careMuteMic => '麦克风静音';

  @override
  String get careUnmuteMic => '取消麦克风静音';

  @override
  String get careTurnCameraOff => '关闭摄像头';

  @override
  String get careTurnCameraOn => '开启摄像头';

  @override
  String get careJoinWithAudio => '用音频加入';

  @override
  String get careTestCameraAgain => '再次测试摄像头';

  @override
  String get careEverythingWorks => '一切正常';

  @override
  String get careMyCameraNotWorking => '我的摄像头无法使用';

  @override
  String get careClose => '关闭';

  @override
  String get careDeviceCheck => '设备检查';

  @override
  String get careVideoConsultation => '视频咨询';

  @override
  String get careNetGood => '连接良好';

  @override
  String get careNetWeak => '连接较弱';

  @override
  String get careNetReconnecting => '正在重新连接';

  @override
  String carePrivateSessionElapsed(String clock) {
    return '私密会谈，已进行 $clock';
  }

  @override
  String get carePrivateSession => '私密会谈';

  @override
  String carePrivateClock(String clock) {
    return '私密 · $clock';
  }

  @override
  String get carePrivate => '私密';

  @override
  String careNetSemantics(String status) {
    return '$status。连接详情';
  }

  @override
  String careVideoOf(String name) {
    return '$name的视频';
  }

  @override
  String carePeerLeft(String name) {
    return '$name已离开通话';
  }

  @override
  String carePeerTold(String name) {
    return '已告知$name你已到达';
  }

  @override
  String get careConnecting => '正在连接…';

  @override
  String carePeerMutedCamOff(String name) {
    return '$name已静音 · 摄像头已关闭';
  }

  @override
  String get careCameraOff => '摄像头已关闭';

  @override
  String careStayHereRejoin(String name, String time) {
    return '请留在这里：$name在 $time 之前可以重新加入。';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return '你在等候室中。$name会在 $time 让你进入。';
  }

  @override
  String get careYourCameraIsOff => '你的摄像头已关闭';

  @override
  String get careYou => '你';

  @override
  String get careYouAreMuted => '你已静音';

  @override
  String get careCloseChat => '关闭聊天';

  @override
  String get careOpenChat => '打开聊天';

  @override
  String get careLeaveConsultation => '离开咨询';

  @override
  String get careLeaveWaitingRoom => '离开等候室';

  @override
  String get careSlowConnectionTitle => '网络连接较慢';

  @override
  String get careSlowConnectionBody => '视频可能会暂停。网络较弱时，纯音频效果很好。';

  @override
  String get careAudioOnly => '纯音频';

  @override
  String get careOnAudio => '使用音频中';

  @override
  String get careConnectionProblem => '连接问题';

  @override
  String careChatNotReady(String name) {
    return '$name加入后不久，聊天就会接通。请稍后再试。';
  }

  @override
  String get careConnection => '连接';

  @override
  String get careNetGoodBody => '你的网络连接良好，视频和音频应该都很清晰。';

  @override
  String get careNetWeakBody => '你的网络连接较慢。视频可能会暂停，切换到纯音频通常会有帮助。';

  @override
  String get careNetReconnectingBody => '连接短暂中断，正在重新连接。';

  @override
  String get careSwitchToAudio => '切换到纯音频';

  @override
  String get careTurnVideoOn => '重新开启视频';

  @override
  String get careReconnectingEllipsis => '正在重新连接…';

  @override
  String get careReconnectingBody => '你仍在会谈中。这通常只需几秒钟，中断的时间不会计入。';

  @override
  String get careLeaveInstead => '改为离开';

  @override
  String careFeedbackTitle(String name) {
    return '你与$name的会谈怎么样？';
  }

  @override
  String careFeedbackIntro(String name) {
    return '你的回答会发送给 Mettafy，不会以你的名义发给$name。';
  }

  @override
  String get careFeedbackRatingGroup => '会谈感受';

  @override
  String get careFeedbackCommentLabel => '有什么想让我们知道的吗？';

  @override
  String get careOptional => '可选';

  @override
  String careFollowUpSuggested(String name) {
    return '$name建议两周后复诊';
  }

  @override
  String get careCarePlanUnderAppointments => '你的照护计划在“预约”中';

  @override
  String get careConcernSemantics => '有些地方感觉不对。请照护团队联系我';

  @override
  String get careConcernTitle => '有些地方感觉不对';

  @override
  String careConcernBody(String name) {
    return 'Mettafy 的照护团队会私下联系你。$name不会知道是谁提出的。';
  }

  @override
  String get careSendFeedback => '发送反馈';

  @override
  String get careThankYou => '谢谢你';

  @override
  String get careFeedbackThanksConcern => '我们已收到你的反馈。照护团队的人员会在一个工作日内联系你。';

  @override
  String get careFeedbackThanks => '你的反馈有助于让 Mettafy 上的照护保持安全、有用。';

  @override
  String get careViewCarePlan => '查看照护计划';

  @override
  String get careSkip => '跳过';

  @override
  String get careSkipFeedback => '跳过反馈';

  @override
  String get commonLoading => '加载中';

  @override
  String get commonLoadFailedTitle => '无法加载此内容';

  @override
  String get commonLoadFailedBody => '请检查网络连接后重试。';

  @override
  String get commonRetry => '重试';

  @override
  String get commonClose => '关闭';

  @override
  String get commonCancel => '取消';

  @override
  String get commonConfirm => '确认';

  @override
  String get commonCompanionTyping => 'AI 伙伴正在输入';

  @override
  String get commonScreenBeingBuilt => '此页面正在建设中。';

  @override
  String commonNumberCopied(String number) {
    return '已复制 $number。请用手机拨打。';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return '已复制 $name · $number。请用手机拨打。';
  }

  @override
  String get commonMoodPrompt => '你现在感觉怎么样？';

  @override
  String get commonGetHelpNow => '立即求助';

  @override
  String get shellNotFoundGoStart => '返回起始页';

  @override
  String get shellNotFoundBackWorkspace => '返回工作台';

  @override
  String get shellNotFoundBackAdmin => '返回管理概览';

  @override
  String get shellNotFoundBackHome => '返回首页';

  @override
  String get shellNotFoundTitle => '找不到该页面';

  @override
  String get shellNotFoundBody => '链接可能已过期或输入有误。你保存的内容不受影响。';

  @override
  String get shellOpenCompanion => '打开 AI 伙伴';

  @override
  String get commonCategoryYoga => '瑜伽';

  @override
  String get commonCategoryYogaLong => '瑜伽与舒缓运动';

  @override
  String get commonCategoryMeditation => '冥想';

  @override
  String get commonCategoryBreathing => '呼吸';

  @override
  String get commonCategorySleep => '睡眠';

  @override
  String get commonCategorySleepLong => '睡眠支持';

  @override
  String get commonCategoryStress => '压力';

  @override
  String get commonCategoryStressLong => '压力调节';

  @override
  String get commonCategoryActivation => '行为激活';

  @override
  String get commonCategoryActivationLong => '行为激活练习';

  @override
  String get commonCategoryReflection => '反思';

  @override
  String get commonCategoryReflectionLong => '反思与日记';

  @override
  String get commonCategoryLearning => '学习';

  @override
  String get commonCategoryLearningLong => '生活方式知识';

  @override
  String get commonSlotMorning => '早上';

  @override
  String get commonSlotMidday => '中午';

  @override
  String get commonSlotAfternoon => '下午';

  @override
  String get commonSlotEvening => '晚上';

  @override
  String get commonSlotBeforeSleep => '睡前';

  @override
  String get commonFormatVideo => '视频';

  @override
  String get commonFormatAudioTranscript => '音频（附文字稿）';

  @override
  String get commonFormatGuided => '引导式';

  @override
  String commonActivityMeta(int minutes, String format) {
    return '$minutes 分钟 · $format';
  }

  @override
  String get commonProPsychiatrist => '精神科医生';

  @override
  String get commonProPsychiatristScope => '可进行评估、诊断和开药。';

  @override
  String get commonProClinicalPsychologist => '临床心理学家';

  @override
  String get commonProClinicalPsychologistScope => '可进行评估并提供心理治疗。';

  @override
  String get commonProCounsellingPsychologist => '咨询心理学家';

  @override
  String get commonProCounsellingPsychologistScope => '谈话治疗与结构化支持。';

  @override
  String get commonProCounsellor => '心理咨询师';

  @override
  String get commonProCounsellorScope => '针对日常困扰的谈话支持。';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => '视频';

  @override
  String get commonModeAudio => '语音';

  @override
  String get commonModeInPerson => '线下面谈';

  @override
  String get commonModeChat => '文字聊天';

  @override
  String get commonMoodRough => '很糟';

  @override
  String get commonMoodLow => '低落';

  @override
  String get commonMoodOkay => '还行';

  @override
  String get commonMoodGood => '不错';

  @override
  String get commonMoodGreat => '很好';

  @override
  String get commonBandTypical => '正常范围';

  @override
  String get commonBandMild => '有些迹象';

  @override
  String get commonBandElevated => '值得进一步了解';

  @override
  String get shellNavHome => '首页';

  @override
  String get shellNavExplore => '探索';

  @override
  String get shellNavAssess => '评估';

  @override
  String get shellNavInsights => '洞察';

  @override
  String get shellNavProfile => '我的';

  @override
  String get shellNavMyWellness => '我的身心健康';

  @override
  String get shellNavAssessments => '评估';

  @override
  String get shellNavAiCompanion => 'AI 伙伴';

  @override
  String get shellNavDailyRoutine => '每日计划';

  @override
  String get shellNavYogaMeditation => '瑜伽与冥想';

  @override
  String get shellNavBreathing => '呼吸练习';

  @override
  String get shellNavSleepStress => '睡眠与压力';

  @override
  String get shellNavProgressInsights => '进展与洞察';

  @override
  String get shellNavFindProfessional => '寻找专业人士';

  @override
  String get shellNavAppointments => '预约';

  @override
  String get shellNavResources => '资源';

  @override
  String get shellNavSettings => '设置';

  @override
  String get shellNavOverview => '概览';

  @override
  String get shellNavMyClients => '我的来访者';

  @override
  String get shellNavClientInsights => '来访者洞察';

  @override
  String get shellNavClinicalNotes => '临床记录';

  @override
  String get shellNavCarePlans => '照护计划';

  @override
  String get shellNavMessages => '消息';

  @override
  String get shellNavAvailability => '可预约时间';

  @override
  String get shellNavReports => '报告';

  @override
  String get shellNavUsers => '用户';

  @override
  String get shellNavProfessionals => '专业人士';

  @override
  String get shellNavClinicalContent => '临床内容';

  @override
  String get shellNavAssessmentInstruments => '评估量表';

  @override
  String get shellNavWellnessLibrary => '身心健康资源库';

  @override
  String get shellNavAiGovernance => 'AI 治理';

  @override
  String get shellNavSafetyEvents => '安全事件';

  @override
  String get shellNavSubscriptions => '订阅';

  @override
  String get shellNavPayments => '付款';

  @override
  String get shellNavAnalytics => '数据分析';

  @override
  String get shellNavAuditLogs => '审计日志';

  @override
  String get shellNavPrimary => '主导航';

  @override
  String get shellNavMain => '主菜单';

  @override
  String get shellSearchHint => '搜索练习、结果、人员';

  @override
  String get shellSearchHintAdmin => '搜索人员、内容、事件';

  @override
  String get shellSearchHintPro => '搜索来访者、记录、预约';

  @override
  String get shellSwitchTheme => '切换主题';

  @override
  String get shellNotifications => '通知';

  @override
  String get shellYourProfile => '你的个人资料';

  @override
  String get shellUrgentHelp => '紧急求助';

  @override
  String get shellRoleAdmin => '管理员';

  @override
  String get shellRoleProfessional => '专业人士';

  @override
  String get commonSignOut => '退出登录';

  @override
  String get apiOffline => '你已离线，或无法连接到服务器。';

  @override
  String get apiTimeout => '这次比平时慢一些，请稍后再试。';

  @override
  String get apiForbidden => '你没有访问权限。';

  @override
  String get apiNotFound => '找不到该内容。';

  @override
  String get apiServerError => '我们这边出了点问题，请稍后再试。';

  @override
  String get apiGenericError => '出了点问题，请重试。';

  @override
  String get flagCompanionPausedTitle => 'AI 伙伴已暂停';

  @override
  String get flagCompanionPausedBody =>
      '我们暂时停用了 AI 伙伴。你的对话是安全的。呼吸、练习和打卡功能都可以正常使用。';

  @override
  String get flagCapturePausedTitle => '视频打卡已暂停';

  @override
  String get flagCapturePausedBody => '我们暂时停用了视频打卡。今天用文字打卡也一样好。';

  @override
  String get flagVideoCallsPausedTitle => '视频咨询已暂停';

  @override
  String get flagVideoCallsPausedBody =>
      '我们暂时停用了视频咨询。你的预约不受影响：你的专业人士会联系你商量见面方式。';

  @override
  String get flagBookingPausedTitle => '新预约已暂停';

  @override
  String get flagBookingPausedBody => '我们暂时停止接受新预约。你已有的预约保持不变。';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\n如果你现在需要帮助，随时都可以获得支持。';
  }

  @override
  String callChatWith(String name) {
    return '与 $name 聊天';
  }

  @override
  String get callChat => '聊天';

  @override
  String get callCloseChat => '关闭聊天';

  @override
  String callChatPrivacy(String name) {
    return '只有你和 $name 能看到这些消息。消息不会被保存。';
  }

  @override
  String get callChatEmpty => '如果有些话写下来比说出口更容易，可以在这里输入。';

  @override
  String get callWriteMessage => '输入消息';

  @override
  String get callSendMessage => '发送消息';

  @override
  String get callMicUnavailable => '无法使用你的麦克风。请确认浏览器或应用已获得麦克风权限，然后重试。';

  @override
  String get callStartFailed => '无法在此设备上开始通话。请重新加入。';

  @override
  String get callConnectionLost => '连接已断开。请退出后重新加入，或检查你的网络。';

  @override
  String get commonShowPassword => '显示密码';

  @override
  String get commonHidePassword => '隐藏密码';

  @override
  String get commonSearch => '搜索';

  @override
  String get commonBack => '返回';

  @override
  String get commonBreadcrumb => '导航路径';

  @override
  String commonRemoveItem(String item) {
    return '移除 $item';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$position / $duration';
  }

  @override
  String get commonAiCompanion => 'AI 伙伴';

  @override
  String commonStepOf(int current, int total) {
    return '第 $current 步，共 $total 步';
  }

  @override
  String get compSourceReviewed => '为 Mettafy 编写的一般身心健康信息 · 不构成医疗建议';

  @override
  String get compSourceFallback => '来源';

  @override
  String get compTopicDifficultDay => '难熬的一天';

  @override
  String get compTopicDifficultDayOpener => '我今天上班过得很难熬。';

  @override
  String get compTopicSleep => '睡不好';

  @override
  String get compTopicSleepOpener => '我最近睡不好。';

  @override
  String get compTopicWorry => '甩不掉的担忧';

  @override
  String get compTopicWorryOpener => '有件事让我一直放不下心。';

  @override
  String get compTopicLow => '心情低落';

  @override
  String get compTopicLowOpener => '我心情有点低落。';

  @override
  String get compTopicGood => '发生了好事';

  @override
  String get compTopicGoodOpener => '今天发生了一件好事。';

  @override
  String get compTopicUnsure => '不知道从哪说起';

  @override
  String get compTopicUnsureOpener => '我不知道该从哪说起。';

  @override
  String get compPromptCantSwitchOff => '我今晚静不下来';

  @override
  String get compPromptPlanTomorrow => '帮我安排一下明天';

  @override
  String get compPromptFeelingLow => '我有点低落';

  @override
  String get compPromptTellMore => '多说一点';

  @override
  String get compPromptGuideMe => '带我一步步来';

  @override
  String get compPromptSomethingElse => '别的话题';

  @override
  String get compReflect1 => '你会用哪几个词来形容今天？';

  @override
  String get compReflect2 => '今天有什么事还萦绕在你心里？';

  @override
  String get compReflect3 => '如果朋友也有这种感受，你会对他说什么？';

  @override
  String get compReflect4 => '明天有什么小事可能会有帮助？';

  @override
  String get compMoodTense => '紧绷';

  @override
  String get compMoodTired => '疲惫';

  @override
  String get compMoodFlat => '麻木';

  @override
  String get compMoodRestless => '不安';

  @override
  String get compMoodHopeful => '有希望';

  @override
  String get compMoodCalm => '平静';

  @override
  String get compToday => '今天';

  @override
  String get compYesterday => '昨天';

  @override
  String get compConversationFallback => '对话';

  @override
  String get compVoiceIdleTitle => '准备好了就开始吧';

  @override
  String get compVoiceIdleCaption => '在下方输入你想说的话。';

  @override
  String get compVoiceMicUnavailable => '语音功能暂不可用';

  @override
  String get compVoiceListeningTitle => '正在聆听';

  @override
  String get compVoiceListeningCaption => '正在聆听。';

  @override
  String get compVoiceProcessingTitle => '思考中';

  @override
  String get compVoiceProcessingCaption => '请稍等。';

  @override
  String get compVoiceMute => '麦克风静音';

  @override
  String get compVoiceSpeakingTitle => '正在说话';

  @override
  String get compVoiceSpeakingCaption => '回复会以字幕形式显示在这里。';

  @override
  String get compVoiceInterrupt => '打断并说话';

  @override
  String get compVoiceMutedTitle => '你已静音';

  @override
  String get compVoiceMutedCaption => 'AI 伙伴听不到你的声音。点按麦克风即可取消静音。';

  @override
  String get compVoiceUnmute => '取消麦克风静音';

  @override
  String get compVoiceErrorTitle => '我没听清';

  @override
  String get compVoiceErrorCaption => '音频出了点问题。没有丢失任何内容。';

  @override
  String get compVoiceTryAgain => '再试一次';

  @override
  String get compVoiceDisconnectedTitle => '连接已断开';

  @override
  String get compVoiceDisconnectedCaption => '目前的对话已保存。你可以重新连接，或改为打字继续。';

  @override
  String get compVoiceReconnect => '重新连接';

  @override
  String get compVoiceModeIdle => '空闲';

  @override
  String get compVoiceModeListening => '聆听中';

  @override
  String get compVoiceModeProcessing => '处理中';

  @override
  String get compVoiceModeSpeaking => '说话中';

  @override
  String get compVoiceModeMuted => '已静音';

  @override
  String get compVoiceModeError => '出错';

  @override
  String get compVoiceModeDisconnected => '已断开';

  @override
  String get compVoiceTextOnlyNotice => '语音功能尚未开启。请在下方输入你想说的话，回复会以字幕形式显示。';

  @override
  String get compVoiceGreeting => '你好。准备好了，就告诉我你在想什么吧。';

  @override
  String get compVoiceNeedsConsent => 'AI 伙伴需要先获得你的许可才能使用 AI。点按“改为打字”即可授权。';

  @override
  String get compVoiceNothingLost => '没有丢失任何内容。请稍后再试。';

  @override
  String get compSourceSheetTitle => '来源';

  @override
  String get compExplainsTitle => 'AI 伙伴只做解释，不做诊断';

  @override
  String get compExplainsBody => '回答取自经审核的来源，由 AI 撰写。只有合格的专业人士才能做出诊断或建议治疗方案。';

  @override
  String get compUrgentHelp => '紧急求助';

  @override
  String compUrgentBody(String crisisLine) {
    return '如果你感到不安全或处于危机中，不必等待。请联系当地紧急服务，或拨打 $crisisLine。他们日夜接听，免费且保密。';
  }

  @override
  String get compUrgentAiNote => 'AI 伙伴是 AI，无法为你派出救援。';

  @override
  String get compOpenHelpNow => '打开“立即求助”';

  @override
  String get compTalkToProfessional => '和专业人士谈谈';

  @override
  String get compMenuTitle => '对话与隐私';

  @override
  String get compPrivateConversation => '私密对话';

  @override
  String get compPrivateOn => '开启：这段对话不会被保存，也不会保留摘要。';

  @override
  String get compPrivateOff => '关闭：保存到你的历史记录，仅你可见。';

  @override
  String get compConversationHistory => '对话记录';

  @override
  String get compNewConversation => '新对话';

  @override
  String get compEndSummarise => '结束并生成摘要';

  @override
  String get compShownOnceDiscarded => '仅显示一次，随后舍弃';

  @override
  String get compDeleteThisConversation => '删除这段对话';

  @override
  String get compConversationDeleted => '对话已删除';

  @override
  String get compDeleteAllTitle => '删除所有对话？';

  @override
  String get compDeleteOneTitle => '删除这段对话？';

  @override
  String get compDeleteAllBody => '所有对话和摘要会立即从你的账户中删除。此操作无法撤销。';

  @override
  String get compDeleteOneBody => '消息和摘要会立即从你的账户中删除。此操作无法撤销。';

  @override
  String get compDeleteAll => '全部删除';

  @override
  String get compDelete => '删除';

  @override
  String get compStopSharing => '停止分享摘要';

  @override
  String compShareWith(String name) {
    return '与$name分享摘要';
  }

  @override
  String get compYourProfessional => '你的专业人士';

  @override
  String get compSharedSubtitle => '你的专业人士能看到这份摘要，但看不到消息。';

  @override
  String get compShareSubtitle => '只分享摘要，绝不分享消息。';

  @override
  String get compShareNeedsSummary => '只有已保存的摘要才能分享。请先结束对话并生成摘要。';

  @override
  String get compSharingStopped => '已停止分享';

  @override
  String get compSummaryShared => '摘要已分享';

  @override
  String get compDeleteConversation => '删除对话';

  @override
  String get compPreviewStateTitle => '预览 AI 伙伴状态';

  @override
  String get compPrevIntro => '介绍';

  @override
  String get compPrevStreaming => '流式回复';

  @override
  String get compPrevStreamingDesc => '先显示输入中的圆点，然后文字逐渐出现';

  @override
  String get compPrevFailed => '回复失败';

  @override
  String get compPrevFailedDesc => '离线或服务商错误，可重试';

  @override
  String get compPrevSafety => '安全提示页';

  @override
  String get compPrevSafetyDesc => '当消息引发安全担忧时显示';

  @override
  String get compPrevNewDesc => '带推荐话题的空白聊天';

  @override
  String get compPrevPrivateDesc => '不保存到历史记录';

  @override
  String get compPrevTopics => '推荐话题';

  @override
  String get compPrevReflectDesc => '4 个提示';

  @override
  String get compPrevSummaryDesc => '摘要、活动、转介';

  @override
  String get compClose => '关闭';

  @override
  String get compOrbIntroLabel => 'AI 伙伴光球';

  @override
  String get compIntroTitle => '认识你的 AI 伙伴';

  @override
  String get compIntroBody => '一个可以陪你把想法说出来的 AI。它会倾听，把听到的内容反馈给你，并建议一些小小的下一步。';

  @override
  String get compDiscAiLead => '它是 AI，不是临床医生。';

  @override
  String get compDiscAiBody => '它不能诊断、开药，也不能更改专业人士为你制定的照护计划。';

  @override
  String get compDiscPrivateLead => '对话仅你可见。';

  @override
  String get compDiscPrivateBody => '你可以随时删除其中任何一段，或全部删除。';

  @override
  String get compDiscUrgentLead => '如果情况紧急，';

  @override
  String get compDiscUrgentBody => '它会立即引导你联系能提供帮助的人。';

  @override
  String get compStartTalking => '开始聊天';

  @override
  String get compUseVoice => '改用语音';

  @override
  String get compIntroConsent => '开始即表示你允许 AI 处理你写下或说出的内容。你可以随时在“隐私”中关闭。';

  @override
  String get compStartConversation => '开始对话';

  @override
  String get compWhatsOnMind => '你在想什么？';

  @override
  String get compFollowGuide => '或者跟着引导来';

  @override
  String get compGuidedReflection => '引导式反思';

  @override
  String get compReflectMeta => '4 个提示 · 5 分钟';

  @override
  String get compMoodCheckIn => '心情打卡';

  @override
  String get compOneMin => '1 分钟';

  @override
  String get compMoodQuestion => '你现在感觉怎么样？';

  @override
  String get compMoodWordsQuestion => '有贴切的词吗？';

  @override
  String get compMoodNoteLabel => '愿意的话，可以写点备注';

  @override
  String get compMoodNoteHint => '背后是什么原因？';

  @override
  String get compMoodNoteHelper => '只有你能看到。';

  @override
  String get compSaveCheckIn => '保存打卡';

  @override
  String compMoodMessage(String mood) {
    return '心情打卡：$mood。';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return '心情打卡：$mood。贴切的词：$words。';
  }

  @override
  String get compCheckInSaved => '打卡已保存';

  @override
  String compReflectProgress(int current, int total) {
    return '引导式反思 · $current/$total';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return '第 $current 个提示，共 $total 个';
  }

  @override
  String get compFinish => '完成';

  @override
  String get compCompanion => 'AI 伙伴';

  @override
  String get compReflectNote => '写一句话就够了，没有标准答案。';

  @override
  String get compReflectHint => '想写多少都可以';

  @override
  String get compSayItInstead => '改为说出来';

  @override
  String get compSkipThis => '跳过这个';

  @override
  String get compFinishReflection => '完成反思';

  @override
  String get compNextPrompt => '下一个提示';

  @override
  String get compSummaryPrivateBody => '这份摘要只显示一次，不会被保存。';

  @override
  String get compSummaryWriting => '正在撰写简短摘要。AI 运行在 Mettafy 自己的服务器上，最多可能需要一分钟。';

  @override
  String get compSummaryErrorTitle => '无法生成摘要';

  @override
  String get compNothingToSummarise => '还没有可总结的内容';

  @override
  String get compNothingToSummariseBody => '先和 AI 伙伴聊几句，再回到这里。';

  @override
  String get compBackToConversation => '返回对话';

  @override
  String get compThisConversation => '这段对话';

  @override
  String get compRecommendedNext => '推荐下一步';

  @override
  String compActivityLine(String title, int minutes) {
    return '$title · $minutes 分钟';
  }

  @override
  String compActivityLineReason(String title, int minutes, String reason) {
    return '$title · $minutes 分钟 · $reason';
  }

  @override
  String compMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String compMinutesReason(int minutes, String reason) {
    return '$minutes 分钟 · $reason';
  }

  @override
  String compActivitySuggested(int minutes) {
    return '$minutes 分钟 · 由你的 AI 伙伴推荐';
  }

  @override
  String get compTalkPersonTitle => '和真人谈谈会有帮助吗？';

  @override
  String get compTalkPersonBody => '如果这种情况反复出现，心理学家或心理咨询师可以和你一起解决。AI 伙伴无法替代他们。';

  @override
  String get compSeeProfessionals => '查看专业人士';

  @override
  String compSummaryLabelAi(String label) {
    return '$label。由 AI 根据这段对话撰写。';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label。由于 AI 暂不可用，按固定模板撰写。';
  }

  @override
  String compLabelSentence(String label) {
    return '$label。';
  }

  @override
  String get compSummariesDisclaimer => '摘要由 AI 撰写，不是临床评估。';

  @override
  String get compSessionSummary => '对话摘要';

  @override
  String get compAutomaticSummary => '自动摘要';

  @override
  String get compAiSummary => 'AI 摘要';

  @override
  String get compSaveToInsights => '保存到洞察';

  @override
  String get compDone => '完成';

  @override
  String get compSavedToInsights => '已保存到洞察';

  @override
  String compIdentitySemantics(String title) {
    return '$title。AI，不是临床医生。';
  }

  @override
  String get compOrbLabel => 'AI 伙伴光球';

  @override
  String get compPrivateAiNotClinician => '私密 · AI · 非临床医生';

  @override
  String get compAiNotClinician => 'AI · 非临床医生';

  @override
  String get compSources => '来源';

  @override
  String compSourceSemantics(String label) {
    return '来源：$label。打开详情';
  }

  @override
  String get compNeedHelpTitle => '现在就需要帮助？';

  @override
  String compNeedHelpBody(String crisisLine) {
    return '如果你感到不安全或处于危机中，请联系当地紧急服务或 $crisisLine。他们日夜接听。';
  }

  @override
  String get compSafetyQuestion => '你现在安全吗？';

  @override
  String compSafetyBody(String crisisLine) {
    return '你不必独自面对。受过训练的人现在就可以和你交谈，免费且保密：$crisisLine。';
  }

  @override
  String get compGetHelpNow => '立即求助';

  @override
  String get compFindProfessional => '寻找专业人士';

  @override
  String get compSafeForNow => '我目前是安全的';

  @override
  String get compPrivateNotSaved => '私密对话 · 不保存到历史记录';

  @override
  String compPrivateToYou(String when) {
    return '仅你可见 · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day，$time';
  }

  @override
  String get compThinking => 'AI 伙伴正在思考';

  @override
  String get compAiRestingTitle => 'AI 正在休息';

  @override
  String get compAiRestingBody => '这是一条固定回复，不是 AI 生成的。你的消息已保存。请过一两分钟再试。';

  @override
  String get compCouldNotReplyTitle => 'AI 伙伴无法回复';

  @override
  String get compCouldNotReplyBody => '你的消息已保存。请重试，或稍后再来。';

  @override
  String get compRetry => '重试';

  @override
  String get compEmptyBody => '可以打字，也可以用语音。如果有帮助，可以从下面选一个话题开始。';

  @override
  String get compSafetyFirst => '安全第一';

  @override
  String get compFixedReply => '固定回复 · AI 暂不可用';

  @override
  String get compYouSaid => '你说';

  @override
  String get compCompanionSaid => 'AI 伙伴说';

  @override
  String get compConsentTitle => '允许 AI 读取你的消息？';

  @override
  String get compConsentBody =>
      'AI 伙伴需要你的许可，才能用 AI 处理你写下的内容。它运行在 Mettafy 自己的服务器上，绝不用于诊断，你可以随时在“隐私”中关闭。';

  @override
  String get compSaving => '保存中…';

  @override
  String get compAllowContinue => '允许并继续';

  @override
  String get compHelpNow => '立即求助';

  @override
  String get compMessageField => '给 AI 伙伴发消息';

  @override
  String get compSwitchToVoice => '切换到语音';

  @override
  String get compShowWholeReply => '显示完整回复';

  @override
  String get compSend => '发送';

  @override
  String get compHistoryPrivacy => '只有你能看到这些。只有在你选择分享摘要时，专业人士才能看到对应的对话。';

  @override
  String get compConvoActions => '删除或分享这段对话';

  @override
  String get compNoConversations => '没有对话';

  @override
  String get compNoConversationsBody => '你保留的对话会显示在这里。私密对话永远不会被保存。';

  @override
  String get compAllDeleted => '所有对话已删除';

  @override
  String get compDeleteAllConversations => '删除所有对话';

  @override
  String get compNotSummarised => '尚未生成摘要';

  @override
  String get compNotSummarisedBody => '打开对话并选择“结束并生成摘要”，即可添加简短摘要。';

  @override
  String get compContinueConversation => '继续对话';

  @override
  String get compHistoryLoadError => '无法加载你的对话';

  @override
  String get compCheckConnection => '请检查网络连接后重试。';

  @override
  String get compConversations => '对话';

  @override
  String get compHistorySubtitle => '你们聊过的内容摘要。你可以随时删除其中任何一条。';

  @override
  String get compBackToChat => '返回聊天';

  @override
  String get compVoicePreviewTitle => '预览语音模式';

  @override
  String get compPreviewVoiceModes => '预览语音模式';

  @override
  String get compMinimiseVoice => '最小化语音';

  @override
  String get compVoiceSemantics => '语音。AI，不是临床医生。';

  @override
  String get compVoice => '语音';

  @override
  String get compCaptionsOn => '字幕已开启';

  @override
  String get compCaptionsOff => '字幕已关闭';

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
    return '立即求助 · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => '改为打字';

  @override
  String get compEndVoice => '结束语音对话';

  @override
  String get compTranscript => '文字记录';

  @override
  String get compTranscriptNote => '随这段对话一起保存。音频不会保留。';

  @override
  String get compYou => '你';

  @override
  String get compTypeWhatYouWouldSay => '输入你想说的话';

  @override
  String get compBackToHome => '返回首页';

  @override
  String get compAiCompanion => 'AI 伙伴';

  @override
  String get compPreviewStates => '预览 AI 伙伴状态';

  @override
  String get compAnAiNotClinician => 'AI，不是临床医生';

  @override
  String get compPanelBody => '它会倾听并建议一些小小的下一步。它不能诊断、开药或更改你的照护计划。回答会注明来源。';

  @override
  String get compGuides => '引导';

  @override
  String get compSummaryOfConversation => '这段对话的 AI 摘要';

  @override
  String get compSuggestedForYou => '为你推荐';

  @override
  String get compPrivacy => '隐私';

  @override
  String get compPrivateShort => '不保存到历史记录，不保留摘要。';

  @override
  String get compWellbeingDisclaimer => 'Mettafy 帮助你照顾身心健康，但不提供诊断。';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => '印度语言';

  @override
  String get languageGlobalGroup => '其他语言';

  @override
  String get languageCrisisTitle => '危机信息保持本地化';

  @override
  String languageCrisisBody(String crisisLine) {
    return '无论你选择哪种语言，“立即求助”都会显示 $crisisLine 和印度的紧急服务。';
  }

  @override
  String get languageAiTitle => 'AI 伙伴会说你的语言';

  @override
  String get languageAiNote => 'AI 伙伴会用你选择的语言回复。在我们改进期间，部分回答可能比英文版更简单。';

  @override
  String get languageSaveFailed => '已在此设备上更改。暂时无法保存到你的账户，下次会自动重试。';

  @override
  String engageWelcomeDay(int day, int total) {
    return '第 $day 天，共 $total 天';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return '已完成 $done/$total';
  }

  @override
  String get engageMilestoneThanks => '谢谢你';

  @override
  String get engageRecapSee => '查看你的洞察';

  @override
  String get engageProgrammes => '课程';

  @override
  String get engageProgrammesIntro => '在设定的天数里，每天只需几分钟。按自己的节奏来：每一天都会等你准备好。';

  @override
  String get engageProgrammesExploreBody => '围绕睡眠、平静与压力的引导练习。';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return '$days 天 · 每天 $minutes 分钟';
  }

  @override
  String get engageWhyCheck => '根据你最近的身心健康自测推荐';

  @override
  String get engageWhyGoal => '符合你选择的目标';

  @override
  String get engageDraft => '草稿 · 临床审核中';

  @override
  String get engageStart => '开始课程';

  @override
  String get engageContinue => '继续';

  @override
  String engageProgress(int done, int total) {
    return '已完成 $done/$total 天';
  }

  @override
  String engageDay(int n) {
    return '第 $n 天';
  }

  @override
  String get engageDayOpens => '前一天完成后开放';

  @override
  String get engageOpenPractice => '打开练习';

  @override
  String get engageReflectOn => '想一想';

  @override
  String engageMarkDone(int n) {
    return '标记第 $n 天已完成';
  }

  @override
  String engageDayDone(int n) {
    return '第 $n 天已完成。';
  }

  @override
  String get engageFinished => '已完成。留下对你有帮助的部分。';

  @override
  String get engageStartAgain => '重新开始';

  @override
  String get engageLeave => '停止这个课程';

  @override
  String engageLeaveTitle(String title) {
    return '停止 $title？';
  }

  @override
  String get engageLeaveBody => '以后重新开始时，会从第 1 天开始。';

  @override
  String get engageLeaveYes => '停止';

  @override
  String engageSwitchTitle(String title) {
    return '开始 $title？';
  }

  @override
  String engageSwitchBody(String current) {
    return '这会停止 $current。一次只进行一个课程，会更轻松。';
  }

  @override
  String get engageSwitchYes => '开始这个';

  @override
  String get engageTodayInProgramme => '今天的课程内容';

  @override
  String engageTry(String title) {
    return '试试 $title';
  }

  @override
  String get engageNotNow => '以后再说';

  @override
  String get engageNoProgrammes => '暂无课程';

  @override
  String get engageNoProgrammesBody => '新课程审核通过后会显示在这里。';

  @override
  String homeGoodMorning(String name) {
    return '早上好，$name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return '下午好，$name';
  }

  @override
  String homeGoodEvening(String name) {
    return '晚上好，$name';
  }

  @override
  String homeWelcomeName(String name) {
    return '欢迎你，$name';
  }

  @override
  String get homeGoodMorningPlain => '早上好';

  @override
  String get homeGoodAfternoonPlain => '下午好';

  @override
  String get homeGoodEveningPlain => '晚上好';

  @override
  String get homeWelcomePlain => '欢迎你';

  @override
  String get homeNotifications => '通知';

  @override
  String get homeYourProfile => '你的个人资料';

  @override
  String get homeWebSubtitleNew => '几个小步骤，让 Mettafy 更适合你。顺序随你。';

  @override
  String get homeWebSubtitle => '今天还剩一项活动，周四的咨询已确认。';

  @override
  String get homeDailyCheckIn => '每日打卡';

  @override
  String get homeContinueRoutine => '继续今日计划';

  @override
  String get homePreviewStates => '预览首页状态';

  @override
  String get homePreviewState => '预览首页状态';

  @override
  String get homeNotDiagnoseFooter => 'Mettafy 帮助你照顾身心健康，但不提供诊断。';

  @override
  String get homeSignInToContinue => '登录以继续';

  @override
  String get homeLeadNewUser => '新用户';

  @override
  String get homeLeadReturning => '回访用户';

  @override
  String get homeLeadIncomplete => '评估未完成';

  @override
  String get homeLeadCompleted => '评估已完成';

  @override
  String get homeLeadAppointment => '即将到来的预约';

  @override
  String get homeLeadInactive => '近期无活动';

  @override
  String get homeLeadReview => '建议专业评估';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return '本周打卡 $count/$total 次';
  }

  @override
  String get homeOverviewEyebrowWide => '身心健康概览 · 本周';

  @override
  String get homeThisWeek => '本周';

  @override
  String get homeHeroTitle => '夜晚更平稳了';

  @override
  String homeHeroBodyWide(int count, int days) {
    return '在过去 $days 天里，你有 $count 天打了卡，而且放松下来所需的时间比两周前更短了。';
  }

  @override
  String homeHeroBody(int count, int days) {
    return '在过去 $days 天里，你有 $count 天打了卡，而且放松下来所需的时间更短了。';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$count/$total';
  }

  @override
  String get homeStatCheckIns => '打卡';

  @override
  String homeMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get homeStatPractice => '练习';

  @override
  String get homeStatAverageSleep => '平均睡眠';

  @override
  String get homeSeeInsights => '查看洞察';

  @override
  String get homeFirstStepsTitle => '三个小步骤，让这里更适合你';

  @override
  String get homeFirstStepsBody => '顺序随你，也可以稍后再来。';

  @override
  String get homeFirstStepAccount => '创建账户';

  @override
  String get homeFirstStepCheck => '完成身心健康自测';

  @override
  String get homeFirstStepBreathing => '试试呼吸调节';

  @override
  String homeStepsDone(int done, int total) {
    return '已完成 $done/$total 步';
  }

  @override
  String get homeResumeCheckTitle => '继续你的身心健康自测';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return '已答 $answered/$total 题 · 约剩 $minutes 分钟';
  }

  @override
  String homeAnswered(int answered, int total) {
    return '已答 $answered/$total 题';
  }

  @override
  String get homeResumeCheckSaved => '你目前的答案已保存在账户中。';

  @override
  String get homeResume => '继续';

  @override
  String get homeResultReadyTitle => '你的身心健康自测结果已出';

  @override
  String get homeCompletedToday => '今天完成';

  @override
  String get homeResultReadyBody => '大部分方面都在正常范围内。睡眠是比较值得关注的一项。';

  @override
  String get homeScreeningNotDiagnosis => '这是筛查结果，不是诊断。';

  @override
  String get homeViewResults => '查看结果';

  @override
  String get homeNoCatchUpTitle => '不用补上落下的';

  @override
  String get homeNoCatchUpBody => '有一阵子没来了，这没关系。什么都没有丢失。从一分钟开始就好。';

  @override
  String get homeOneMinuteReset => '一分钟放松';

  @override
  String get homeLighterPlan => '轻松一点的计划';

  @override
  String get homeLighterPlanToast => '今天只保留一项简短活动';

  @override
  String get homeReviewTitle => '专业人士的意见可能有帮助';

  @override
  String get homeReviewBody => '你最近的筛查结果显示，和合格的专业人士聊聊可能会有帮助。这只是建议，不是诊断。';

  @override
  String get homeFindProfessional => '寻找专业人士';

  @override
  String get homeNotNow => '暂不需要';

  @override
  String get homeToday => '今天';

  @override
  String get homeTomorrow => '明天';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days 天后',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return '预约 · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return '视频咨询 · $minutes 分钟';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · 视频，$minutes 分钟';
  }

  @override
  String get homeDetails => '详情';

  @override
  String get homeReschedule => '改期';

  @override
  String get homeJoinOpens => '开始前 10 分钟可以加入。';

  @override
  String get homeAppointmentsEyebrow => '预约';

  @override
  String get homeNothingBooked => '暂无预约';

  @override
  String get homeNothingBookedBody => '当你想找人聊聊时，可以在这里约个时间。';

  @override
  String get homeMoodQuestion => '你现在感觉怎么样？';

  @override
  String get homeTapToCheckIn => '点按打卡';

  @override
  String homeCheckInSavedMood(String mood) {
    return '打卡已保存 · $mood';
  }

  @override
  String get homeAddDetail => '补充详情';

  @override
  String get homeRoutineLoadError => '你的计划没有加载出来';

  @override
  String get homeDailyPlan => '每日活动计划';

  @override
  String get homeTodaysRoutine => '今日计划';

  @override
  String homeDoneCount(int done, int total) {
    return '已完成 $done/$total';
  }

  @override
  String get homeSeeAll => '查看全部';

  @override
  String get homeNothingPlanned => '今天没有安排。休息也很重要。';

  @override
  String homeRoutineMeta(String slot, int minutes) {
    return '$slot · $minutes 分钟';
  }

  @override
  String homeRoutineMetaWeb(String slot, int minutes, String category) {
    return '$slot · $minutes 分钟 · $category';
  }

  @override
  String homeRoutineRowLabel(String title, String meta) {
    return '$title，$meta';
  }

  @override
  String homeRoutineSkipped(String meta) {
    return '$meta · 已跳过';
  }

  @override
  String get homeReplaceOrSkip => '替换或跳过';

  @override
  String get homeNotTodayTitle => '今天不想做？';

  @override
  String get homeSwapShorter => '换成更短的活动';

  @override
  String get homeSwappedToast => '已换成 3 分钟的着陆练习';

  @override
  String get homeSkipKeepWeek => '今天先跳过';

  @override
  String get homeSkippedToast => '已跳过。完全没关系。';

  @override
  String get homeTalkItThrough => '聊一聊';

  @override
  String get homeTalkPrompt => '想聊一聊吗？';

  @override
  String get homeAiCompanion => 'AI 伙伴';

  @override
  String get homeHumanSupport => '真人支持';

  @override
  String get homeAiNotClinician => 'AI · 非临床医生';

  @override
  String get homeCompanionPrompt => '心里有什么，都可以在这里用你自己的话慢慢聊。';

  @override
  String get homeContinueConversation => '继续对话';

  @override
  String get homeTalkByVoice => '语音聊天';

  @override
  String get homeMoodWeekFew => '再多打卡几天，就能看到你这一周的变化。';

  @override
  String get homeMoodWeekSteady => '你打卡的这些天里，心情都比较平稳。';

  @override
  String homeMoodWeekRange(String low, String high) {
    return '$low最低，$high最高。';
  }

  @override
  String get homeMoodMonthFew => '再打卡几周，就能看到你的趋势。';

  @override
  String get homeMoodMonthUp => '过去几周心情在慢慢变好。';

  @override
  String get homeMoodMonthDown => '比几周前稍低一些。';

  @override
  String get homeMoodMonthSteady => '过去几周相当平稳。';

  @override
  String get homeMoodThisWeek => '本周心情';

  @override
  String get homeMoodThisMonth => '本月心情';

  @override
  String get homeRangeWeek => '周';

  @override
  String get homeRangeMonth => '月';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title。$summary';
  }

  @override
  String get homeAssessmentSummary => '评估摘要';

  @override
  String get homeMoodCheckTypical => '心情自测 · 正常范围';

  @override
  String get homeTodayScreening => '今天 · 这是筛查，不是诊断';

  @override
  String get homeResultTypicalLabel => '结果处于正常范围';

  @override
  String get homeWellbeingCheck => '身心健康自测';

  @override
  String get homeSleepThisWeek => '本周睡眠';

  @override
  String get homeSleep => '睡眠';

  @override
  String get homeAverage => '平均';

  @override
  String homeSleepChartLabel(String average) {
    return '根据你的打卡记录，本周每晚的睡眠情况。平均 $average。';
  }

  @override
  String homeSleepLongest(String day) {
    return '根据你的打卡回答，$day睡得最久。';
  }

  @override
  String get homeSleepEmpty => '在打卡时回答睡眠问题，就能在这里看到你每晚的睡眠。';

  @override
  String get homeSupportTitle => '需要时，支持就在这里';

  @override
  String get homeSupportBody => '本周有空的精神科医生、心理学家和心理咨询师。';

  @override
  String get homeNeedHelpNow => '现在就需要帮助？';

  @override
  String homeContactEmergency(String crisisLine) {
    return '请联系当地紧急服务或 $crisisLine。';
  }

  @override
  String get homeEyebrow => '首页';

  @override
  String get homeCheckInSubtitle => '花一分钟，留意一下自己的状态。只需选择心情，其他都是可选的。';

  @override
  String get homeCancel => '取消';

  @override
  String get homeSaveCheckIn => '保存打卡';

  @override
  String get homeScaleEnergyQuestion => '你的精力怎么样？';

  @override
  String get homeEnergyLow => '低';

  @override
  String get homeEnergySteady => '平稳';

  @override
  String get homeEnergyHigh => '充沛';

  @override
  String get homeScaleSleepQuestion => '你昨晚睡得怎么样？';

  @override
  String get homeSleepPoorly => '很差';

  @override
  String get homeSleepLightly => '睡得浅';

  @override
  String get homeSleepOkay => '还行';

  @override
  String get homeSleepWell => '很好';

  @override
  String get homeScaleStressQuestion => '你今天感到多大的压力？';

  @override
  String get homeStressVeryLittle => '很少';

  @override
  String get homeStressSome => '有一些';

  @override
  String get homeStressQuiteALot => '相当多';

  @override
  String get homeChooseOne => '请选择一项';

  @override
  String get homeOptional => '可选';

  @override
  String get homeNoteLabel => '有什么想记下来的吗？（可选）';

  @override
  String get homeNoteHint => '用一个词或几句话记录今天';

  @override
  String get homeNoteHelper => '只有你能看到这条笔记。';

  @override
  String get homeCheckInPrivacy => '打卡能帮你慢慢发现自己的规律。打卡内容只有你能看到，也不是诊断。任何问题都可以跳过。';

  @override
  String get homeSupportSheetTitle => '你不必独自面对';

  @override
  String get homeSupportSheetBody =>
      '你的打卡已保存。你写下的内容听起来真的很难受。如果你可能会按照伤害自己的念头去行动，或者你现在不安全，请立即找人谈谈。';

  @override
  String get homeCall => '拨打';

  @override
  String get homeMoreHelp => '更多立即求助的方式';

  @override
  String get homeBackToHome => '返回首页';

  @override
  String get homeNotEmergency => 'Mettafy 不是紧急服务，也不会监控打卡内容。';

  @override
  String get homeConnectionError => '请检查网络连接后重试。';

  @override
  String get homeMarkAllRead => '全部标为已读';

  @override
  String get homeNotificationSettings => '通知设置';

  @override
  String get homeNotificationsNew => '新通知';

  @override
  String get homeNotificationsEarlier => '更早';

  @override
  String get homeAllCaughtUpSentence => '你已看完所有通知。';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '自上次查看以来有 $count 条新通知。',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title。$body。$when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return '未读。$title。$body。$when';
  }

  @override
  String get homeNotificationPrivacy => '通知绝不会在锁屏上显示结果、专业人士姓名或对话内容。';

  @override
  String get homeFilterAll => '全部';

  @override
  String get homeFilterUnread => '未读';

  @override
  String homeFilterUnreadCount(int count) {
    return '未读 · $count';
  }

  @override
  String get homeAllCaughtUp => '你已看完所有通知';

  @override
  String get homeAllCaughtUpBody => '新的提醒和动态会显示在这里。';

  @override
  String get homeNothingHereYet => '这里还没有内容';

  @override
  String get homeNothingHereYetBody => '提醒、预约动态和你的每周回顾会显示在这里。';

  @override
  String get homeShowAll => '显示全部';

  @override
  String get homeNotificationsLoadError => '无法加载你的通知';

  @override
  String get homeJustNow => '刚刚';

  @override
  String homeMinutesAgo(int minutes) {
    return '$minutes 分钟前';
  }

  @override
  String homeHoursAgo(int hours) {
    return '$hours 小时前';
  }

  @override
  String get homeYesterday => '昨天';

  @override
  String get homeSkyNoteWaiting => '昨晚你写给自己的小纸条，就在下面等你。';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分钟',
    );
    return '本周练习了 $_temp0。点点滴滴，都在累积。';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '本周你有 $_temp0打了卡。';
  }

  @override
  String get homeSkyFresh => '今天，迈出一小步就够了。';

  @override
  String get homeSkyCaredToday => '今天你已经为自己留出了时间。';

  @override
  String get homeMoodReplyLow => '谢谢你告诉我。今天就简单一点、温柔一点吧。';

  @override
  String get homeMoodReplyOkay => '谢谢你来打卡。这里有一个让你安稳下来的小练习。';

  @override
  String get homeMoodReplyHigh => '真好。让这份感觉停留得久一点吧。';

  @override
  String get homeSupportStripTitle => '想找人聊聊吗？';

  @override
  String get homeSupportStripBody => '免费、保密的支持随时都在。';

  @override
  String get homeSupportStripAction => '支持';

  @override
  String get homeMomentEyebrow => '今天属于你的片刻';

  @override
  String get homeMomentWhyLow => '心里沉重的时候，小小的、稳稳的就好。没有对错之分。';

  @override
  String get homeMomentWhyHigh => '停下来留意一下，美好的时刻会停留得更久。';

  @override
  String get homeMomentDone => '今天的已完成。再多做一点，都是额外的收获。';

  @override
  String get homeMomentBegin => '开始';

  @override
  String get homeMomentOtherIdeas => '其他建议';

  @override
  String get homeMomentFewerIdeas => '收起建议';

  @override
  String get homeMomentOrIfYouPrefer => '或者，如果你更想';

  @override
  String get homeMomentAllDone => '今天的计划已完成。再多做一点，都是额外的收获。';

  @override
  String get homeMomentExplore => '浏览练习';

  @override
  String get homeSkyTitle => '你的星空';

  @override
  String get homeSkyStay => '星星会一直都在。';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '至今已有 $count 个关爱自己的片刻',
      zero: '离你的第一颗星，只差一个片刻',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return '每次练习和打卡都会点亮一颗星。满 $next 颗星时，会形成一个新的星座。';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 颗星',
    );
    return '$_temp0，每一颗代表一个关爱自己的片刻';
  }

  @override
  String get homeFollowEyebrow => '接着上次聊的';

  @override
  String get homeFollowBetter => '比我想的要好';

  @override
  String get homeFollowStill => '还在心上';

  @override
  String get homeFollowTalk => '聊一聊';

  @override
  String get homeFollowBetterReply => '很高兴事情比你担心的要好。下次可以记起这一点。';

  @override
  String get homeFollowStillReply => '没关系。先放下几分钟可能会有帮助，或者我们可以聊一聊。';

  @override
  String get homePatternEyebrow => '你的规律正在形成';

  @override
  String get homePatternBadge => '什么最能帮到你 · 即将推出';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
    );
    return '再打卡 $_temp0，你的第一个规律就会出现在这里，比如哪种练习能让你的傍晚轻松一些。';
  }

  @override
  String get homePatternReadyTitle => '你的第一个规律已经出来了';

  @override
  String get homePatternReadyBody => '从你自己的打卡中，看看什么常常让你的日子更好一些。';

  @override
  String get homeThoughtEyebrow => '今日一念';

  @override
  String get homeThoughtAnother => '换一个';

  @override
  String get homeThought1Head => '说出来，就好驾驭了。';

  @override
  String get homeThought1Body => '把感受说成话，它可能就显得小一点了。';

  @override
  String get homeThought2Head => '休息也是功课的一部分。';

  @override
  String get homeThought2Body => '现在停一停，是为了之后能继续走下去。';

  @override
  String get homeThought3Head => '呼吸一直与你同在。';

  @override
  String get homeThought3Body => '慢慢地呼气，能帮身体安定下来。';

  @override
  String get homeThought4Head => '小事也算数。';

  @override
  String get homeThought4Body => '对自己温柔两分钟，也是温柔。';

  @override
  String get homeThought5Head => '情绪是过客。';

  @override
  String get homeThought5Body => '它们来了，待一会儿，然后离开。';

  @override
  String get homeThought6Head => '做自己的朋友。';

  @override
  String get homeThought6Body => '假如一位朋友过了和你一样的一天，你会对对方说些什么？试着把这些话也说给自己听。';

  @override
  String get homeThought7Head => '留意一件好事。';

  @override
  String get homeThought7Body => '不必是大事。一杯热饮、一句暖心的话、一小片天空。';

  @override
  String get homeNoteEyebrowWrite => '写给明天的自己';

  @override
  String get homeNoteEyebrowRead => '昨晚的一张小纸条';

  @override
  String get homeNotePrompt => '给早上的自己留一句温柔的话';

  @override
  String get homeTomorrowNoteHint => '今天你应付过来了。慢慢来。';

  @override
  String get homeNoteSave => '留到明天';

  @override
  String get homeNoteSaved => '已保存。你醒来时，它会在这里等你。';

  @override
  String get homeNoteChange => '重新写一张';

  @override
  String homeNoteWritten(String time) {
    return '你写于 $time';
  }

  @override
  String get homeNoteNotSaved => '纸条没有保存成功，请再试一次。';

  @override
  String get homeRhythmTitle => '你希望什么时候收到一句轻轻的问候？';

  @override
  String get homeRhythmBody => '只在你选的时间，每天最多两次。随时可以在设置中更改。';

  @override
  String get homeRhythmMornings => '早上';

  @override
  String get homeRhythmEvenings => '晚上';

  @override
  String get homeRhythmBoth => '都要';

  @override
  String get homeRhythmNotNow => '暂不';

  @override
  String get homeRhythmSaved => '好了。随时可以在设置中更改时间。';

  @override
  String get homeRhythmOff => '不发送问候。你随时打开，Mettafy 都在。';

  @override
  String homeCompany(int count) {
    return '过去一小时里，有 $count 人和 Mettafy 一起度过了平静的片刻';
  }

  @override
  String get homeWeekMoodDays => '你打卡那几天的心情';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day：$mood';
  }

  @override
  String get homeWeekNoCheckIn => '当天无记录';

  @override
  String homeTomorrowEyebrow(String day) {
    return '明天 · $day';
  }

  @override
  String get homeTomorrowWaits => '它会一直在这里，等你准备好。';

  @override
  String get insRangeWeek => '周';

  @override
  String get insRangeMonth => '月';

  @override
  String get insRangeQuarter => '3 个月';

  @override
  String get insRangeWeekPhrase => '本周';

  @override
  String get insRangeMonthPhrase => '过去四周';

  @override
  String get insRangeQuarterPhrase => '过去三个月';

  @override
  String insPeriod(String start, String end) {
    return '$start至$end';
  }

  @override
  String get insMetricMood => '心情';

  @override
  String get insMetricSleep => '睡眠';

  @override
  String get insMetricStress => '压力';

  @override
  String get insMetricEnergy => '精力';

  @override
  String get insMetricPractice => '练习';

  @override
  String get insMetricCheckins => '打卡';

  @override
  String get insLegendMood => '心情（自评）';

  @override
  String get insLegendSleep => '睡眠（小时，估算）';

  @override
  String get insLegendStress => '压力（自评）';

  @override
  String get insLegendEnergy => '精力（自评）';

  @override
  String get insLegendPractice => '练习（分钟）';

  @override
  String get insLegendCheckins => '打卡';

  @override
  String insMinutes(int count) {
    return '$count 分钟';
  }

  @override
  String get insCheckedIn => '已打卡';

  @override
  String get insNoCheckIn => '未打卡';

  @override
  String insDaysOfTotal(int count, int total) {
    return '$count/$total 天';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$count/$total';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return '$hours 小时 $minutes 分';
  }

  @override
  String get insYouAddedNote => '你添加了一条备注。';

  @override
  String get insUsualForming => '你的常规范围仍在形成中。';

  @override
  String insUsualClose(String value) {
    return '接近你的常规水平（$value）。';
  }

  @override
  String insUsualLower(String value) {
    return '比你的常规水平（$value）稍低一些。';
  }

  @override
  String insUsualHigher(String value) {
    return '比你的常规水平（$value）稍高一些。';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric：$range没有记录。';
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
    return '$range的$metric。最低 $low（$lowDay），最高 $high（$highDay）。$baseline';
  }

  @override
  String insChartEvent(String day, String note) {
    return '$day，$note';
  }

  @override
  String insChartWithMarkers(String summary, String markers) {
    return '$summary 已标记：$markers';
  }

  @override
  String get insSeeTrend => '查看趋势';

  @override
  String get insFindProfessional => '寻找专业人士';

  @override
  String get insSignInToContinue => '登录以继续';

  @override
  String get insStateReady => '有数据的概览';

  @override
  String get insStateLoading => '加载中';

  @override
  String get insStateEmpty => '空白 · 还没有打卡';

  @override
  String get insStateInsufficient => '建立基线中 · 打卡少于 3 次';

  @override
  String get insStateConsent => '需要同意开启趋势';

  @override
  String get insStateUpgrade => '需要 Mettafy Pro · 3 个月视图';

  @override
  String get insStateError => '出错';

  @override
  String get insSectionMoodStress => '心情与压力';

  @override
  String get insSectionMoodStressDesc => '平均值，以及你添加备注的天数（绝不包含备注内容）';

  @override
  String get insSectionSleep => '睡眠';

  @override
  String get insSectionSleepDesc => '平均时长，以及低于常规水平的夜晚';

  @override
  String get insSectionPractice => '练习与计划';

  @override
  String get insSectionPracticeDesc => '练习次数和分钟数';

  @override
  String get insSectionCheckins => '打卡规律性';

  @override
  String get insSectionCheckinsDesc => '你打卡的天数';

  @override
  String get insSectionNotes => '你的打卡备注';

  @override
  String get insSectionNotesDesc => '默认关闭。除非你选择包含，否则备注保持私密';

  @override
  String get insSectionScreenings => '筛查结果';

  @override
  String get insSectionScreeningsDesc => '仅限最新结果。这是筛查结果，不是诊断';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary 与$metric比较：$reading';
  }

  @override
  String get insLegendUsualRange => '你的常规范围';

  @override
  String get insLegendNoted => '你记录的内容';

  @override
  String get insTableUsualForming => '常规范围仍在形成';

  @override
  String get insTableNearUsual => '接近常规水平';

  @override
  String get insTableAboveUsual => '高于常规水平';

  @override
  String get insTableBelowUsual => '低于常规水平';

  @override
  String get insTableDay => '星期';

  @override
  String get insTableDate => '日期';

  @override
  String get insTableCompared => '与常规水平比较';

  @override
  String get insTableNoEntry => '无记录';

  @override
  String get insTableNotEstimated => '不做估算';

  @override
  String get insTimeRange => '时间范围';

  @override
  String get insCaptionWeek => '本周';

  @override
  String get insCaptionMonth => '过去 4 周';

  @override
  String get insCaptionQuarter => '过去 3 个月';

  @override
  String insOpenTrend(String metric) {
    return '$metric，打开详细趋势';
  }

  @override
  String insCheckinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次打卡',
    );
    return '$_temp0';
  }

  @override
  String insTwoSentences(String first, String second) {
    return '$first$second';
  }

  @override
  String get insOutOfFive => '/5';

  @override
  String insUsualFormingProgress(String progress) {
    return '常规范围形成中 · $progress';
  }

  @override
  String get insHeatLess => '少';

  @override
  String get insHeatMoreMinutes => '时长更多';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return '过去 $total 天中有 $days 天做了练习';
  }

  @override
  String get insCheckinConsistency => '打卡规律性';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return '过去 $total 天中有 $days 天打了卡';
  }

  @override
  String get insMissedDaysNote => '漏掉几天没关系。趋势只使用已有的数据，绝不会用估算来填补空缺。';

  @override
  String get insPersonalGoals => '个人目标';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title：$caption';
  }

  @override
  String get insHowWorkedOut => '这是如何得出的';

  @override
  String get insHideHowWorkedOut => '隐藏计算方式';

  @override
  String get insFactUsed => '使用的数据';

  @override
  String get insFactWhen => '时间';

  @override
  String get insFactMayMean => '可能意味着';

  @override
  String get insFactCannotTell => '无法告诉你的';

  @override
  String get insNotNow => '暂不需要';

  @override
  String get insReviewPromptNote => '这是建议，不是诊断。除非你选择分享，否则不会分享任何内容。';

  @override
  String get insInsufficientTitle => '快要能看出趋势了';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已打卡 $count 次',
      zero: '还没有打卡',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '再打卡 $count 次',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return '目前$soFar。$more，我们就能不靠猜测画出你的第一条趋势线。';
  }

  @override
  String get insCheckInNow => '立即打卡';

  @override
  String get insInsufficientNote => '我们绝不会用估算来填补空缺。';

  @override
  String get insConsentTitle => '开启趋势与洞察';

  @override
  String get insConsentBody => '洞察会把你自己的打卡和练习与你的常规水平进行比较，并指出其中的规律。不会与任何人分享。';

  @override
  String get insConsentCta => '开启洞察';

  @override
  String get insConsentNote => '你可以随时在隐私设置中关闭。';

  @override
  String get insErrorTitle => '无法加载你的洞察';

  @override
  String get insErrorBody => '这是我们这边或网络连接的问题。你的数据是安全的。';

  @override
  String get insTryAgain => '再试一次';

  @override
  String get insErrorNote => '还是不行？你现在的打卡会在恢复后添加进来。';

  @override
  String get insEmptyTitle => '你的趋势从这里开始';

  @override
  String get insEmptyBody => '打卡几次后，这个页面就会显示你自己的规律：心情、睡眠和练习。';

  @override
  String get insEmptyCta => '完成第一次打卡';

  @override
  String get insEmptyNote => '大约只需十秒钟。';

  @override
  String insCheckinsDone(int done, int total) {
    return '已完成 $done/$total 次打卡';
  }

  @override
  String get insLoading => '正在加载你的洞察';

  @override
  String get insStatePickerTitle => '预览洞察状态';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first与$second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day：$note';
  }

  @override
  String get insCompareWith => '比较对象';

  @override
  String get insUsualFormingTitle => '你的常规范围仍在形成中';

  @override
  String insUsualFormingBody(String metric) {
    return '我们会根据 14 天的$metric评分来确定它。在此之前，曲线只显示你输入的内容，我们不做任何比较。';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return '常规范围：$progress';
  }

  @override
  String insDaysAWeek(String count) {
    return '每周 $count 天';
  }

  @override
  String insPerWeek(String value) {
    return '每周 $value';
  }

  @override
  String get insComparedWithUsual => '与你的常规水平比较';

  @override
  String get insYourUsual => '你的常规水平';

  @override
  String get insUsualExplained => '你的常规水平是本周之前四周里你自己记录的中间值。';

  @override
  String get insExplainShows => '这显示了什么';

  @override
  String get insExplainNotShow => '这没有显示什么';

  @override
  String get insExplainNext => '接下来你可以做什么';

  @override
  String get insThingsNoted => '你记录的内容';

  @override
  String get insNothingNoted => '这段时间没有记录。你在打卡中添加备注的日子会在这里和图表上标记出来；备注内容本身保持私密。';

  @override
  String get insKeepItGoing => '继续保持';

  @override
  String get insRelatedActivities => '相关活动';

  @override
  String insActivityMeta(int minutes, String category) {
    return '$minutes 分钟 · $category';
  }

  @override
  String get insShareView => '与专业人士分享此视图';

  @override
  String get insReportWeekly => '每周报告';

  @override
  String get insReportMonthly => '每月报告';

  @override
  String get insReportQuarterly => '三个月总结';

  @override
  String get insExportCopied => '摘要已复制。此版本暂不支持导出 PDF。';

  @override
  String get insQuarterlyUpgradeTitle => '季度报告属于 Mettafy Pro';

  @override
  String get insUseMonthlyReport => '使用每月报告';

  @override
  String get insReportLoadFailed => '无法加载你的报告';

  @override
  String get insCheckConnection => '请检查网络连接后重试。';

  @override
  String get insReportLoading => '正在加载你的报告';

  @override
  String get insStatCheckins => '打卡';

  @override
  String get insStatPractice => '练习';

  @override
  String get insStatAvgSleep => '平均睡眠';

  @override
  String get insWentWell => '进展顺利的方面';

  @override
  String get insWorthNoticing => '值得留意的方面';

  @override
  String get insSuggestionNextWeek => '下周建议';

  @override
  String get insSuggestion => '建议';

  @override
  String get insUpdateRoutine => '更新我的计划';

  @override
  String get insTryIt => '试一试';

  @override
  String get insReportFootnote => '根据你自己的打卡和活动生成，不是临床评估。每周、每月和三个月报告的格式相同。';

  @override
  String get insShareWithPro => '与专业人士分享';

  @override
  String get insShareIntro => '选择要包含的内容。在你于下方同意之前不会发送任何内容，之后你也可以撤回访问权限。';

  @override
  String insSharedWith(String name) {
    return '已与 $name 分享';
  }

  @override
  String get insSharedWithGeneric => '已与你的专业人士分享';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '对方只能看到你选择的 $count 个部分，时间范围为 $period。',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => '撤回';

  @override
  String get insWithdrawn => '访问权限已撤回。摘要已不再分享。';

  @override
  String get insWhatToInclude => '包含的内容';

  @override
  String get insSendTo => '发送给';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · 你的照护团队';
  }

  @override
  String get insNobodyDownload => '不发送，我自己下载';

  @override
  String get insKeepCopy => '为自己保留一份副本';

  @override
  String get insPreviewWhatTheySee => '预览对方将看到的内容';

  @override
  String get insPreview => '预览';

  @override
  String get insChooseOneSection => '请至少选择一个部分才能继续。';

  @override
  String get insShareSummary => '分享摘要';

  @override
  String get insExportPdf => '导出 PDF';

  @override
  String insConsentAgree(String name) {
    return '我同意与 $name 分享这份摘要。';
  }

  @override
  String get insConsentDetail => '对方只能看到上面选择的部分。我可以随时在隐私设置中撤回访问权限。';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => '已勾选';

  @override
  String get insNotChecked => '未勾选';

  @override
  String get insPreviewNotes => '你在这段时间的打卡备注，完整显示。';

  @override
  String get insPreviewScreenings => '你最新的筛查结果。这是筛查结果，不是诊断。';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return '$name 经同意分享的自我报告数据，不是临床评估。';
  }

  @override
  String insNotIncluded(String sections) {
    return '未包含：$sections。';
  }

  @override
  String get insNotIncludedNothing => '未包含：无，全部已包含。';

  @override
  String get insTitle => '洞察';

  @override
  String get insWhatWeNoticed => '我们注意到';

  @override
  String get insOverviewFootnote => '根据你自己的打卡和活动生成，不是临床评估。';

  @override
  String get insViewAsChart => '以图表查看';

  @override
  String get insViewAsTable => '以表格查看';

  @override
  String get insDownloadPdf => '下载为 PDF';

  @override
  String get insWebSubtitle => '你自己的规律，与你的常规水平进行比较。根据你的打卡和活动生成。';

  @override
  String get insPreviewStates => '预览洞察状态';

  @override
  String get insStatCheckinDays => '打卡天数';

  @override
  String get insStatAverageSleep => '平均睡眠';

  @override
  String get insStatAverageMood => '平均心情（满分 5）';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source。$period。';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period。可以自己保留，也可以分享给你照护团队中的人。';
  }

  @override
  String get insDownloadPdfShort => '下载 PDF';

  @override
  String get onbTagline => '一天一点，更加安稳';

  @override
  String get onbSplashOpening => 'Mettafy 正在打开';

  @override
  String onbStepOf(int step, int total) {
    return '第 $step 步，共 $total 步';
  }

  @override
  String get onbBack => '返回';

  @override
  String get onbSkip => '跳过';

  @override
  String get onbContinue => '继续';

  @override
  String get onbOptional => '可选';

  @override
  String get onbDone => '完成';

  @override
  String get onbWelcomeOrbLabel => 'Mettafy AI 伙伴';

  @override
  String get onbWelcomeBody => '照顾内心的好伙伴：打卡、练习，需要时还能联系专业人士。';

  @override
  String get onbCreateAccount => '创建账户';

  @override
  String get onbHaveAccount => '我已有账户';

  @override
  String get onbWelcomeAdultsNote =>
      '适用于 18 岁及以上的成年人。Mettafy 帮助你照顾身心健康，但不能替代专业照护。';

  @override
  String get onbProSignInLink => '专业人士登录';

  @override
  String get onbAdminSignInLink => '管理员登录';

  @override
  String get onbWelcomeStoryTitle => '照顾日常心理健康的智能伙伴';

  @override
  String get onbWelcomeStoryBody => '筛查、日常练习和真人照护，都在一个平静的地方。手机、平板或电脑都能使用。';

  @override
  String get onbStoryTitle => '回答几个问题，让这里更适合你';

  @override
  String get onbStoryBody => '大约五分钟。不想回答的问题都可以跳过，之后也可以在手机上继续。';

  @override
  String get onbStoryPointPrivate => '你的答案仅你可见';

  @override
  String get onbStoryPointScreening => '筛查是为了帮助你，绝不做诊断';

  @override
  String get onbStoryPointDevices => '在这里开始，在任何设备上完成';

  @override
  String get onbStoryPointTwoStep => '每次登录都有两步验证';

  @override
  String get onbAccountEye => '账户';

  @override
  String get onbAccountTitle => '创建账户';

  @override
  String get onbAccountBody => '你的邮箱用于登录和找回账户，其他人看不到。';

  @override
  String get onbAccountCta => '创建账户';

  @override
  String get onbAccountErrorTitle => '无法创建你的账户';

  @override
  String get onbFirstNameLabel => '名字';

  @override
  String get onbFirstNameHint => '我们该怎么称呼你？';

  @override
  String get onbEmailLabel => '邮箱地址';

  @override
  String get onbEmailHint => 'you@example.com';

  @override
  String get onbPasswordLabel => '密码';

  @override
  String get onbPasswordHint => '设置密码';

  @override
  String get onbPasswordHelper => '至少 12 个字符。用一句短语就很好。';

  @override
  String get onbNameError => '告诉我们该怎么称呼你';

  @override
  String get onbEmailRequired => '请输入邮箱地址';

  @override
  String get onbEmailInvalid => '请检查邮箱地址，格式应类似 you@example.com';

  @override
  String get onbPasswordError => '请至少使用 12 个字符。用一句短语就很好。';

  @override
  String get onbLoginEye => '登录';

  @override
  String get onbLoginTitle => '欢迎回来';

  @override
  String get onbLoginBody => '从上次离开的地方继续。';

  @override
  String get onbLoginCta => '登录';

  @override
  String get onbLoginForgot => '忘记密码？';

  @override
  String get onbSignInStoryBody => '从上次离开的地方继续：你的计划、打卡和所有已保存的内容。';

  @override
  String get onbSignInEmailInvalid => '请检查邮箱地址';

  @override
  String get onbPasswordRequired => '请输入密码';

  @override
  String get onbRecoveryCodeError => '请输入完整的恢复码';

  @override
  String get onbCodeError => '请输入身份验证器应用中的 6 位数字';

  @override
  String get onbForgotToast => '如果该邮箱已注册账户，重置链接正在发送中。';

  @override
  String get onbProStoryTitle => '你的来访者，只显示他们选择分享的内容';

  @override
  String get onbProStoryBody => '登录你的 Mettafy 工作台，查看预约、已分享的筛查和照护计划。';

  @override
  String get onbProStoryPointClients => '来访者决定你能看到什么';

  @override
  String get onbProStoryPointRecorded => '每次访问都会被记录';

  @override
  String get onbAdminStoryTitle => '安全地运营 Mettafy';

  @override
  String get onbAdminStoryBody => '内容、量表、人员和政策。管理员绝不会看到备注或对话内容。';

  @override
  String get onbAdminStoryPointRoles => '基于角色的访问控制，在服务器端执行';

  @override
  String get onbAdminStoryPointAudit => '每项操作都会记录在审计日志中';

  @override
  String get onbProSignInEye => '专业人士工作台';

  @override
  String get onbProSignInTitle => '登录你的工作台';

  @override
  String get onbProSignInBody => '请使用已验证的工作账户。为保护你的来访者，之后还需进行第二步验证。';

  @override
  String get onbAdminSignInEye => '管理';

  @override
  String get onbAdminSignInTitle => '登录管理控制台';

  @override
  String get onbAdminSignInBody => '请使用你的管理员账户。每次登录都需要进行第二步验证。';

  @override
  String get onbSignInErrorTitle => '登录未成功';

  @override
  String get onbWorkEmailLabel => '工作邮箱';

  @override
  String get onbSignInPasswordHint => '你的密码';

  @override
  String get onbNewToMettafy => '第一次使用 Mettafy？';

  @override
  String get onbCreateAnAccount => '创建账户';

  @override
  String get onbWorkspaceAccountsNote =>
      '工作台账户由 Mettafy 在验证后创建。如需访问权限，请联系你所在机构的管理员。';

  @override
  String get onbTwoStepTitle => '两步验证';

  @override
  String get onbVerifyAndSignIn => '验证并登录';

  @override
  String get onbUseAuthenticator => '改用身份验证器应用';

  @override
  String get onbUseRecoveryCode => '改用恢复码';

  @override
  String get onbSecondStepEye => '第二步';

  @override
  String get onbRecoveryTitle => '输入恢复码';

  @override
  String get onbCodeTitle => '输入应用中的验证码';

  @override
  String get onbRecoveryBody => '使用你在设置验证时保存的恢复码之一。每个恢复码只能使用一次。';

  @override
  String get onbCodeBody => '打开你的身份验证器应用，输入 Mettafy 对应的 6 位验证码。';

  @override
  String get onbRecoveryCodeLabel => '恢复码';

  @override
  String get onbCodeLabel => '6 位验证码';

  @override
  String get onbAdminTwoStepNote => '管理员账户始终使用两步验证。从新设备登录会记录在审计日志中。';

  @override
  String get onbProTwoStepNote => '专业人士账户始终使用两步验证，因为这些账户会打开他人分享的信息。';

  @override
  String get onbAgeEye => '使用资格';

  @override
  String get onbAgeTitle => '你是否已满 18 岁？';

  @override
  String get onbAgeBody => 'Mettafy 专为成年人设计。我们只问一次，并且只保留你的回答。';

  @override
  String get onbAgeYes => '是，我已满 18 岁';

  @override
  String get onbAgeNo => '不，我未满 18 岁';

  @override
  String get onbUnderageTitle => 'Mettafy 是为成年人设计的';

  @override
  String get onbUnderageBody =>
      '谢谢你告诉我们。Mettafy 专为 18 岁及以上的人设计，所以我们无法为你创建账户。我们没有保留你输入的信息。';

  @override
  String get onbUnderageSupportTitle => '随时都有人可以倾诉';

  @override
  String get onbUnderageSupportBody => '如果你感到压力很大，现在就可以获得免费、保密的支持。';

  @override
  String get onbGetHelp => '获取帮助';

  @override
  String get onbUnderageBackToStart => '返回开头';

  @override
  String get onbUnderageWrongAnswer => '我选错了';

  @override
  String get onbLanguageEye => '语言';

  @override
  String get onbLanguageTitle => '哪种语言让你感觉最自然？';

  @override
  String get onbLanguageBody => '你可以随时在“设置”中更改。';

  @override
  String get onbAccessTitle => '舒适与无障碍';

  @override
  String get onbAccessBody => '现在设置，或之后随时在“设置”中调整。';

  @override
  String get onbAccessLargerText => '大字体';

  @override
  String get onbAccessLargerTextBody => '整个应用使用更大的字体';

  @override
  String get onbAccessReduceMotion => '减少动态效果';

  @override
  String get onbAccessReduceMotionBody => '更平静的界面，动画更少';

  @override
  String get onbAccessCaptions => '字幕和文字稿';

  @override
  String get onbAccessCaptionsBody => '在所有音频和视频练习中显示';

  @override
  String get onbIntroEye => '如何使用';

  @override
  String get onbIntroTitle => 'Mettafy 能陪你做什么';

  @override
  String get onbIntroBody => '四种支持方式，可以一起用，也可以一次用一种。';

  @override
  String get onbIntroUnderstandTitle => '了解自己的状态';

  @override
  String get onbIntroUnderstandBody => '简短的身心健康自测，帮你了解全貌，绝不做诊断。';

  @override
  String get onbIntroPractiseTitle => '每天练习一点点';

  @override
  String get onbIntroPractiseBody => '瑜伽、呼吸、冥想和睡眠支持，根据你的一天安排。';

  @override
  String get onbIntroThinkTitle => '把想法说出来';

  @override
  String get onbIntroThinkBody => 'AI 伙伴随时陪你聊聊心事。';

  @override
  String get onbIntroPersonTitle => '联系真人';

  @override
  String get onbIntroPersonBody => '当你需要真人照护时，有精神科医生、心理学家和心理咨询师。';

  @override
  String get onbGoalsEye => '你的目标';

  @override
  String get onbGoalsTitle => '你希望在哪些方面变得更好？';

  @override
  String get onbGoalsBody => '选择所有符合的项。这会决定你的第一份计划。';

  @override
  String get onbGoalSleep => '睡得更好';

  @override
  String get onbGoalCalm => '更加平静';

  @override
  String get onbGoalStress => '应对压力';

  @override
  String get onbGoalMood => '提升心情';

  @override
  String get onbGoalFocus => '更加专注';

  @override
  String get onbGoalHabit => '养成日常习惯';

  @override
  String get onbConcernsEye => '此刻';

  @override
  String get onbConcernsTitle => '最近有什么事压在你心上吗？';

  @override
  String get onbConcernsBody => '可选。选择符合的项。';

  @override
  String get onbConcernsWhy => '我们为什么问：这些回答只用于调整建议。它们不是诊断，除非你选择分享，否则绝不会被分享。';

  @override
  String get onbConcernWindingDown => '难以放松下来';

  @override
  String get onbConcernWorry => '难以放下的担忧';

  @override
  String get onbConcernLowEnergy => '精力或心情低落';

  @override
  String get onbConcernLonely => '感到孤独';

  @override
  String get onbConcernPressure => '工作或学习压力';

  @override
  String get onbDayEye => '你的一天';

  @override
  String get onbDayTitle => '你平常的一天是什么样的？';

  @override
  String get onbDayBody => '这样建议就能在适合你的时候出现。';

  @override
  String get onbDayDesk => '大部分时间坐在桌前';

  @override
  String get onbDayOnFeet => '一天中大部分时间站着或走动';

  @override
  String get onbDayShifts => '轮班或作息不规律';

  @override
  String get onbDayCaring => '在家照顾他人';

  @override
  String get onbDayStudying => '在上学';

  @override
  String get onbSleepEye => '睡眠';

  @override
  String get onbSleepTitle => '这个月你睡得怎么样？';

  @override
  String get onbSleepBody => '选择最符合你的一项。';

  @override
  String get onbSleepWhy => '睡眠相关的回答能帮我们安排你的睡前放松时间。你可以跳过，之后再补充。';

  @override
  String get onbSleepEasily => '我很容易入睡';

  @override
  String get onbSleepSlow => '我需要一段时间才能入睡';

  @override
  String get onbSleepWakeNight => '我会在夜里醒来';

  @override
  String get onbSleepWakeEarly => '我醒得太早';

  @override
  String get onbSleepVaries => '变化很大';

  @override
  String get onbExperienceEye => '经验';

  @override
  String get onbExperienceTitle => '你练过瑜伽或冥想吗？';

  @override
  String get onbExperienceBody => '没有所谓正确的水平。我们会从你现在的状态开始。';

  @override
  String get onbExperienceNew => '都没练过';

  @override
  String get onbExperienceYoga => '练过一些瑜伽';

  @override
  String get onbExperienceMeditation => '练过一些冥想';

  @override
  String get onbExperienceRegular => '我经常练习';

  @override
  String get onbExperienceChair => '我更喜欢坐姿或椅子练习';

  @override
  String get onbExperienceChairNote => '我们会优先提供椅子练习选项';

  @override
  String get onbPrefsEye => '偏好';

  @override
  String get onbPrefsTitle => '你喜欢做哪些事？';

  @override
  String get onbPrefsBody => '先选几项。你的计划会以这些为主。';

  @override
  String get onbPrefBreathing => '呼吸练习';

  @override
  String get onbPrefMeditation => '引导式冥想';

  @override
  String get onbPrefYoga => '舒缓瑜伽';

  @override
  String get onbPrefSleepAudio => '助眠音频';

  @override
  String get onbPrefJournalling => '日记提示';

  @override
  String get onbPrefWalks => '短途散步';

  @override
  String get onbCheckEye => '身心健康自测';

  @override
  String get onbAssessTitle => '从一个简短的自测开始';

  @override
  String get onbAssessBody => '十六道题，大约五分钟。它会给你一个初步的了解，并为你定制计划。';

  @override
  String get onbAssessCta => '开始自测';

  @override
  String get onbAssessLater => '稍后再做';

  @override
  String get onbAssessScreeningTitle => '是筛查，不是诊断';

  @override
  String get onbAssessScreeningBody => '只有合格的专业人士才能做出诊断。';

  @override
  String get onbAssessPauseTitle => '需要时随时暂停';

  @override
  String get onbAssessPauseBody => '你的答案会被保存，你可以随时回来继续。';

  @override
  String get onbAssessPrivateTitle => '仅你可见';

  @override
  String get onbAssessPrivateBody => '除非你选择分享，否则没有人能看到你的答案。';

  @override
  String get onbConsentEye => '同意与隐私';

  @override
  String get onbConsentTitle => '你的数据，由你决定';

  @override
  String get onbConsentBody => '前两项是自测正常运行所必需的，其余由你决定。';

  @override
  String get onbConsentCta => '同意并继续';

  @override
  String get onbConsentWhy => '你可以在“设置”中更改任何一项，也可以随时删除你的数据。';

  @override
  String get onbConsentProcess => '处理我的答案以显示结果';

  @override
  String get onbConsentProcessNote => '身心健康自测所必需';

  @override
  String get onbConsentPersonalise => '使用我的答案来个性化建议';

  @override
  String get onbConsentPersonaliseNote => '个性化所必需';

  @override
  String get onbConsentCompanion => '允许 AI 伙伴参考我的结果';

  @override
  String get onbConsentResearch => '用匿名数据帮助改进 Mettafy';

  @override
  String get onbConsentNeeded => '身心健康自测需要前两项。不做自测你也可以继续。';

  @override
  String get onbContinueWithoutCheck => '不做自测，继续';

  @override
  String get onbMediaConsentTitle => '语音和视频打卡';

  @override
  String get onbMediaConsentNote => '可选 · 单独询问';

  @override
  String get onbMediaConsentBody =>
      '让你之后可以尝试简短的引导式录制。在你开始之前不会录制任何内容，没有录制也绝不会影响任何功能，你可以随时在“设置”中撤回此项同意。';

  @override
  String onbQuestionOf(int number, int total) {
    return '第 $number 题，共 $total 题';
  }

  @override
  String get onbNextQuestion => '下一题';

  @override
  String get onbPauseCheck => '暂停，稍后完成';

  @override
  String get onbSkipQuestion => '跳过这一题';

  @override
  String get onbFinishCheck => '完成自测';

  @override
  String get onbCheckPausedToast => '你的答案已保存。随时可以在“评估”中继续自测。';

  @override
  String get onbAnalysingTitle => '正在整理你的答案';

  @override
  String get onbAnalysingBody => '只需几秒钟。所有内容都不会离开你的账户。';

  @override
  String get onbAnalysingCta => '查看我的初步概况';

  @override
  String get onbAnalysingReadyLabel => '你的初步概况已准备好';

  @override
  String get onbAnalysingWorking => '处理中';

  @override
  String get onbAnalysingReady => '已就绪';

  @override
  String get onbProfileEye => '你的身心健康概况';

  @override
  String get onbProfileTitle => '你的初步概况';

  @override
  String get onbProfileBody => '基于你今天告诉我们的内容。这是筛查，不是诊断。';

  @override
  String get onbProfileUnavailable => '暂时无法为你的自测计分。你可以随时在“评估”中完成它。';

  @override
  String get onbRecsEye => '为你推荐';

  @override
  String get onbRecsTitle => '我们建议你从这里开始';

  @override
  String get onbRecsBody => '你的每日计划从你告诉我们的内容开始。其中每条建议都会说明它为什么在那里。';

  @override
  String get onbRecsGoalBody => '这是你选的。你的每日计划会考虑到它。';

  @override
  String get onbRecsNoGoals => '你没有选择目标，所以你的计划从一组温和的练习开始。每条建议仍会说明它为什么在那里。';

  @override
  String get onbRoutineEye => '你的第一份计划';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '每天只需 $minutes 分钟',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => '暂时轻松一点的一天';

  @override
  String get onbRoutineBody => '任何一天都可以替换或跳过任何活动。轻松一点的计划只需点一下。';

  @override
  String onbRoutineSlotBody(int minutes) {
    return '约 $minutes 分钟';
  }

  @override
  String get onbRoutineCta => '看起来不错';

  @override
  String get onbRoutineEdit => '编辑计划';

  @override
  String get onbRoutineEmpty => '还没有安排。你随时可以在“我的身心健康”中添加一件小事。';

  @override
  String get onbEditRoutineTitle => '编辑你的第一份计划';

  @override
  String get onbEditRoutineBody => '保留对你有帮助的。之后任何一天都可以替换或跳过任何活动。';

  @override
  String get onbDoneEye => '一切就绪';

  @override
  String get onbDoneTitleShort => '你已准备好了';

  @override
  String onbDoneTitle(String name) {
    return '你已准备好了，$name';
  }

  @override
  String get onbDoneBody => '你的计划从今天开始，想聊天时，AI 伙伴随时都在。';

  @override
  String get onbGoHome => '前往首页';

  @override
  String get onbChapterAccount => '账户';

  @override
  String get onbChapterAboutYou => '关于你';

  @override
  String get onbChapterCheck => '自我检查';

  @override
  String get onbChapterPlan => '你的计划';

  @override
  String get setupCardTitle => '让 Mettafy 更懂你';

  @override
  String get setupCardBody => '三个简短部分，让建议更适合你。顺序随意，方便时再做。';

  @override
  String get setupAboutTime => '约 2 分钟';

  @override
  String get setupCheckTime => '约 5 分钟';

  @override
  String get setupRoutineTime => '约 1 分钟';

  @override
  String setupProgress(int done, int total) {
    return '已完成 $done/$total';
  }

  @override
  String get setupNotNow => '以后再说';

  @override
  String get setupDoneTitle => '一切就绪';

  @override
  String get setupDoneBody => 'Mettafy 已根据你的回答调整。你可以随时在设置中更改。';

  @override
  String get setupGotIt => '知道了';

  @override
  String get setupSaved => '已保存。你的建议现在会参考这些信息。';

  @override
  String get profSlotMorning => '早上';

  @override
  String get profSlotMorningDetail => '轻柔拉伸和打卡';

  @override
  String get profSlotMidday => '中午';

  @override
  String get profSlotMiddayDetail => '简短的呼吸调节';

  @override
  String get profSlotEvening => '晚上';

  @override
  String get profSlotEveningDetail => '今天过得怎么样？';

  @override
  String get profSlotWindDown => '睡前放松';

  @override
  String get profSlotWindDownDetail => '助眠身体扫描';

  @override
  String get profTopicAppointments => '预约提醒';

  @override
  String get profTopicAppointmentsDetail => '前一天和开始前 10 分钟';

  @override
  String get profTopicResults => '结果已出';

  @override
  String get profTopicResultsDetail => '当自测结果或报告可以查看时';

  @override
  String get profTopicInsights => '每周回顾';

  @override
  String get profTopicInsightsDetail => '周日晚上，简单回顾你的一周';

  @override
  String get profTopicCompanion => 'AI 伙伴问候';

  @override
  String get profTopicCompanionDetail => '偶尔提醒你继续之前的对话';

  @override
  String get profConsentAccountTitle => '运行我的账户';

  @override
  String get profConsentAccountBody => '存储我的个人资料、打卡和结果，让 Mettafy 能为我服务。';

  @override
  String get profConsentPersonalisationTitle => '个性化建议';

  @override
  String get profConsentPersonalisationBody => '使用我的回答和活动来调整计划、建议和趋势。';

  @override
  String get profConsentClinicalTitle => '与我的专业人士分享';

  @override
  String profConsentClinicalBody(String pro) {
    return '允许$pro查看我选择的结果和摘要，仅限已预约的咨询。';
  }

  @override
  String get profConsentAiTitle => 'AI 处理';

  @override
  String get profConsentAiBody => '允许 AI 伙伴读取我的结果和打卡来回复我。它不是临床医生。';

  @override
  String get profConsentAudioTitle => '录音';

  @override
  String get profConsentAudioBody => '在语音打卡时录制我的声音。除非我选择保留，否则不会保存；如果保留，7 天后删除。';

  @override
  String get profConsentVideoTitle => '录像';

  @override
  String get profConsentVideoBody => '在打卡时录制视频。仅用于本次打卡，绝不用于情绪分析。';

  @override
  String get profConsentRemindersTitle => '提醒';

  @override
  String get profConsentRemindersBody => '为我的计划和预约发送温和的提醒。';

  @override
  String get profConsentImprovementTitle => '帮助改进 Mettafy';

  @override
  String get profConsentImprovementBody =>
      '使用去标识化的汇总数据进行研究和改进产品。绝不会用我的临床数据或音视频数据训练模型。';

  @override
  String get profYourProfessional => '你的专业人士';

  @override
  String get profViaOnboarding => '新手引导';

  @override
  String get profViaSettings => '设置';

  @override
  String get profViaVoiceCheckIn => '语音打卡';

  @override
  String get profViaBooking => '预约';

  @override
  String get profViaCompanion => 'AI 伙伴';

  @override
  String get profRetRecordings => '录音和录像';

  @override
  String get profRetRecordingsKept => '除非你选择，否则不保留';

  @override
  String get profRetRecordingsDetail => '如果你选择保留录音，7 天后会删除。';

  @override
  String get profRetConversations => 'AI 伙伴对话';

  @override
  String get profRetConversationsKept => '直到你删除为止';

  @override
  String get profRetConversationsDetail => '随时可以删除一条或全部。';

  @override
  String get profRetCheckIns => '打卡和心情';

  @override
  String get profRetWhileOpen => '账户存续期间';

  @override
  String get profRetDeletedWithAccount => '随账户一起删除。';

  @override
  String get profRetScreening => '筛查结果';

  @override
  String get profRetClinicalNotes => '临床记录';

  @override
  String get profRetClinicalNotesKept => '按法律要求保留';

  @override
  String get profRetClinicalNotesDetail => '由你的专业人士按照病历规定撰写和保管。';

  @override
  String get profSeeYou => '你';

  @override
  String get profSeeYouSees => '你账户中的所有内容。';

  @override
  String get profSeePro => '你的专业人士';

  @override
  String get profSeeProSees => '只能看到你为已预约咨询分享的内容。你停止分享后，访问权限即失效。';

  @override
  String get profSeeProNever => '你与 AI 伙伴的对话，除非你分享摘要。';

  @override
  String get profSeeAi => 'AI 伙伴';

  @override
  String get profSeeAiSees => '在 AI 处理开启期间，可以看到你的结果和打卡。';

  @override
  String get profSeeAiNever => '临床记录。它可以读取已分享的照护计划，但绝不能修改。';

  @override
  String get profSeeAdmins => 'Mettafy 管理员';

  @override
  String get profSeeAdminsSees => '账户状态和安全事件，用于治理。';

  @override
  String get profSeeAdminsNever => '任何备注、结果或对话的正文。';

  @override
  String get profSeeOthers => '雇主及其他人';

  @override
  String get profSeeOthersSees => '看不到你的任何信息。';

  @override
  String get profSeeOthersNever => '任何个人数据，永远看不到。';

  @override
  String get profGrantNothing => '目前没有';

  @override
  String get profGrantCatScreening => '筛查结果';

  @override
  String get profGrantCatTrends => '趋势';

  @override
  String get profGrantCatAiSummaries => 'AI 摘要';

  @override
  String get profGrantCatCheckIns => '打卡';

  @override
  String get profGoalSleep => '睡得更好';

  @override
  String get profGoalCalm => '更加平静';

  @override
  String get profGoalStress => '应对压力';

  @override
  String get profGoalMood => '提升心情';

  @override
  String get profGoalFocus => '更加专注';

  @override
  String get profGoalHabit => '养成日常习惯';

  @override
  String get profDeviceBrowser => '此浏览器';

  @override
  String get profDevicePhone => '此手机';

  @override
  String get profDeviceIos => '此 iPhone 或 iPad';

  @override
  String get profDeviceWindows => '此 Windows 电脑';

  @override
  String get profDeviceMac => '此 Mac';

  @override
  String get profDeviceOther => '此设备';

  @override
  String get profDeviceActiveNow => '当前在线';

  @override
  String get profTopicAll => '全部';

  @override
  String get profTopicSleep => '睡眠';

  @override
  String get profTopicStress => '压力';

  @override
  String get profTopicMood => '心情';

  @override
  String get profTopicCare => '获取照护';

  @override
  String get profTopicPrivacy => '隐私';

  @override
  String get profGuideSleepTitle => '为什么放松下来需要时间';

  @override
  String get profGuideSleepSummary => '入睡前一小时里发生了什么，以及三个帮助入睡的小方法。';

  @override
  String get profGuideSleepBody1 =>
      '早在你躺下之前，身体就开始为睡眠做准备了。明亮的屏幕、工作消息和纷乱的思绪都可能推迟这个过程。';

  @override
  String get profGuideSleepBody2 => '试着固定一个睡前放松时间，之后调暗灯光，躺下后做一次简短的身体扫描。';

  @override
  String get profGuideSleepBody3 => '如果睡眠问题持续数周或影响到你的白天，请和专业人士谈谈。';

  @override
  String get profGuideStressTitle => '压力：是什么，什么有帮助';

  @override
  String get profGuideStressSummary => '压力是正常的反应。下面介绍如何及早察觉并缓解它。';

  @override
  String get profGuideStressBody1 => '短暂的压力能帮助我们行动。但如果它一直不消退，睡眠、心情和专注力都可能受到影响。';

  @override
  String get profGuideStressBody2 => '呼气比吸气更长的缓慢呼吸、短暂散步，或说出自己的感受，几分钟内就能让压力降下来。';

  @override
  String get profGuideLowTitle => '如何度过低落的日子';

  @override
  String get profGuideLowSummary => '在一切都感觉沉重的日子里，迈出小小的步伐。';

  @override
  String get profGuideLowBody1 => '在低落的日子里，目标定得小一点：喝一杯水，给朋友发一条消息，到户外待五分钟。';

  @override
  String get profGuideLowBody2 => '如果两周或更长时间里大多数日子都心情低落，专业人士可以提供帮助。';

  @override
  String get profGuideChooseTitle => '如何选择专业人士';

  @override
  String get profGuideChooseSummary => '精神科医生、心理学家还是心理咨询师？他们各自做什么，以及如何选择。';

  @override
  String get profGuideChooseBody1 => '精神科医生是医学医生，可以诊断和开药。心理学家和心理咨询师提供谈话治疗。';

  @override
  String get profGuideChooseBody2 => '你可以按语言、时段和方式筛选，也可以随时更换专业人士。';

  @override
  String get profGuideScreeningTitle => '筛查结果意味着什么';

  @override
  String get profGuideScreeningSummary => '筛查结果是一次对话的起点，而不是诊断。';

  @override
  String get profGuideScreeningBody1 => '问卷会指出值得关注的方面。只有合格的专业人士才能做出诊断。';

  @override
  String get profGuideScreeningBody2 => '结果以中性的区间显示，由你决定谁能看到。';

  @override
  String get profGuideDataTitle => '你的数据，由你决定';

  @override
  String get profGuideDataSummary => 'Mettafy 保存哪些数据、保存多久，以及如何带走它们。';

  @override
  String get profGuideDataBody1 => '数据的每一种用途都有单独的同意项，任何可选项你都可以关闭。';

  @override
  String get profGuideDataBody2 => '在“设置”的“隐私与数据”中导出副本或申请删除。';

  @override
  String get profFaqTherapyQ => 'Mettafy 能替代心理治疗吗？';

  @override
  String get profFaqTherapyA =>
      '不能。Mettafy 在日常生活中支持你的身心健康，并帮助你联系合格的专业人士。它不提供诊断或治疗。';

  @override
  String get profFaqClinicianQ => 'AI 伙伴是临床医生吗？';

  @override
  String get profFaqClinicianA =>
      '不是。AI 伙伴是 AI。它可以帮你反思、找到适合的活动，在有需要时也会引导你去找真人。';

  @override
  String get profFaqWatchQ => '会有人查看我的对话吗？';

  @override
  String get profFaqWatchA => '没有人实时监控你的对话。Mettafy 不是紧急服务。如果你需要紧急帮助，请使用“立即求助”。';

  @override
  String get profFaqResultsQ => '谁能看到我的结果？';

  @override
  String get profFaqResultsA => '只有你自己，除非你选择为已预约的咨询与专业人士分享。你可以随时停止分享。';

  @override
  String get profFaqCrisisQ => '危机支持属于 Pro 吗？';

  @override
  String get profFaqCrisisA => '不属于。“立即求助”、危机热线和着陆练习对所有人永久免费。';

  @override
  String get profFaqDeleteQ => '如何删除我的数据？';

  @override
  String get profFaqDeleteA => '前往“设置”中的“隐私与数据”。录音、对话和结果都可以一步删除，你也可以删除整个账户。';

  @override
  String get profProfileTitle => '我的';

  @override
  String get profSettingsTitle => '设置';

  @override
  String get profDisclaimer => 'Mettafy 帮助你照顾身心健康，但不提供诊断。';

  @override
  String get profResourcesTitle => '资源';

  @override
  String get profResourcesSubtitle => '指南、问答和可以拨打的电话。';

  @override
  String get profGuidesHeader => '指南';

  @override
  String get profCommonQuestions => '常见问题';

  @override
  String profAccountCardLabel(String name) {
    return '账户，$name';
  }

  @override
  String get profGroupAccount => '账户';

  @override
  String get profPlanProSubtitle => 'Mettafy Pro。“立即求助”始终免费';

  @override
  String get profPlanFreeSubtitle => '免费方案。“立即求助”始终免费';

  @override
  String get profGroupPrivacy => '隐私';

  @override
  String get profGroupPreferences => '偏好';

  @override
  String get profAppearance => '外观';

  @override
  String get profGroupSupport => '支持';

  @override
  String get profHelpNow => '立即求助';

  @override
  String get profHelpNowSubtitle => '危机热线和着陆练习。始终免费。';

  @override
  String get profSecAccount => '账户';

  @override
  String get profSecAccountSub => '姓名、邮箱、登录和设备';

  @override
  String get profSecAccountIntro => '用于识别你身份的信息，以及已登录的设备。';

  @override
  String get profSecNotifications => '通知';

  @override
  String get profSecNotificationsSub => '提醒、勿扰时段、全部暂停';

  @override
  String get profSecNotificationsIntro =>
      '选择 Mettafy 什么时候可以提醒你。通知绝不会在锁屏上显示结果、专业人士姓名或对话内容。';

  @override
  String get profSecPrivacy => '隐私与数据';

  @override
  String get profSecPrivacySub => '访问、导出、删除和保留期限';

  @override
  String get profSecPrivacyIntro => '你的数据归你所有。查看我们保存了什么、获取副本，或要求我们删除。';

  @override
  String get profSecConsents => '同意项';

  @override
  String get profSecConsentsSub => '你同意了什么、何时同意，以及如何更改';

  @override
  String get profSecConsentsIntro => '数据的每一种用途都有单独的同意项。可选项可以随时关闭，每次更改都会被记录。';

  @override
  String get profSecAccessibility => '无障碍';

  @override
  String get profSecAccessibilitySub => '字体大小、动态效果、字幕、对比度';

  @override
  String get profSecAccessibilityIntro => '让 Mettafy 更易读、易听、易用。你的设备设置也始终会被遵循。';

  @override
  String get profSecSubscription => '订阅';

  @override
  String get profSecSubscriptionSub => '你的方案。“立即求助”始终免费';

  @override
  String get profSecSubscriptionIntro => '选择适合你的方案。安全支持永远不属于任何付费方案。';

  @override
  String get profSecLanguage => '语言';

  @override
  String get profSecLanguageSub => 'Mettafy 使用的语言';

  @override
  String get profSecLanguageIntro => '尚未翻译的内容会以英文显示。';

  @override
  String get profSecAppearance => '外观';

  @override
  String get profSecAppearanceSub => '浅色、深色或跟随设备';

  @override
  String get profSecAppearanceIntro => '深色是完整的主题，而不是简单的反色。';

  @override
  String get profSecHelp => '帮助与法律信息';

  @override
  String get profSecHelpSub => '客服、使用条款和隐私声明';

  @override
  String get profSecHelpIntro => '问答、可以倾诉的人，以及约束 Mettafy 的各项文件。';

  @override
  String get profSaveIdle => '已保存到你的账户，在所有设备上生效。';

  @override
  String get profSaveSaving => '保存中…';

  @override
  String get profSaveSaved => '已保存到你的账户。';

  @override
  String get profSaveFailed => '尚未保存到你的账户。它仍在此设备上生效；恢复联网后请再更改一次。';

  @override
  String get profSearchGuides => '搜索指南';

  @override
  String get profA11yTextSize => '字体大小';

  @override
  String profPercent(int percent) {
    return '$percent%';
  }

  @override
  String profPercentSpoken(int percent) {
    return '百分之 $percent';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent%。会在你设备的字体大小基础上叠加。';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent% · 默认。会在你设备的字体大小基础上叠加。';
  }

  @override
  String get profA11yMotion => '动态效果';

  @override
  String get profA11yReduceMotion => '减少动态效果';

  @override
  String get profA11yReduceMotionSystem => '你已在设备设置中开启，所以 Mettafy 已保持静止。';

  @override
  String get profA11yReduceMotionBody => '停止循环动画，并将滑动切换改为柔和的淡入淡出。';

  @override
  String get profA11yBreathCount => '在屏幕上显示呼吸计数';

  @override
  String get profA11yBreathCountBody => '在呼吸圆圈旁显示可视计数。';

  @override
  String get profA11yHearing => '听觉';

  @override
  String get profA11yCaptions => '默认开启字幕';

  @override
  String get profA11yCaptionsBody => '适用于所有视频练习和咨询录像。';

  @override
  String get profA11yTranscripts => '显示文字稿';

  @override
  String get profA11yTranscriptsBody => '每个音频练习下方都有可阅读的文字稿。';

  @override
  String get profA11ySeeing => '视觉与触控';

  @override
  String get profA11yContrast => '高对比度';

  @override
  String get profA11yContrastBody => '更醒目的边框和文字。绝不只靠颜色来传达含义。';

  @override
  String get profA11yHaptics => '触感反馈';

  @override
  String get profA11yHapticsBody => '用轻微的振动提示呼吸节奏和确认操作。';

  @override
  String get profA11yScreenReaders =>
      'Mettafy 支持 TalkBack、VoiceOver 和键盘导航。每个控件都有标签和可见的焦点框。';

  @override
  String profA11yPreviewLabel(int percent) {
    return '以百分之 $percent 预览';
  }

  @override
  String get profA11yPreview => '预览';

  @override
  String get profA11yPreviewTitle => '夜晚更平稳了';

  @override
  String get profA11yPreviewBody => '在过去 7 天里，你有 5 天打了卡，而且放松下来所需的时间更短了。';

  @override
  String get profErrorGeneric => '出了点问题，请重试。';

  @override
  String get profYourDetails => '你的资料';

  @override
  String get profChangePassword => '更改密码';

  @override
  String get profTwoStepSetupTitle => '设置两步验证';

  @override
  String get profNameRequired => '告诉我们该怎么称呼你';

  @override
  String get profDetailsSaved => '资料已保存';

  @override
  String get profCallYouLabel => '我们该怎么称呼你？';

  @override
  String get profFullName => '全名';

  @override
  String get profFullNameHelper => '会显示给你预约的专业人士。';

  @override
  String get profChangeEmailNote => '如需更改邮箱，请联系客服。';

  @override
  String get profSave => '保存';

  @override
  String get profCurrentPasswordRequired => '请输入当前密码';

  @override
  String get profPasswordRule => '至少 12 个字符。用一句短语就很好。';

  @override
  String get profPasswordsDiffer => '两次输入的新密码不一致';

  @override
  String get profPasswordChanged => '密码已更改';

  @override
  String get profCurrentPassword => '当前密码';

  @override
  String get profNewPassword => '新密码';

  @override
  String get profNewPasswordAgain => '再次输入新密码';

  @override
  String get profCodeRequired => '请输入 6 位验证码';

  @override
  String get profTwoStepOn => '两步验证已开启';

  @override
  String get profTwoStepLoadError => '无法开始设置';

  @override
  String get profTwoStepStep1 =>
      '1. 在身份验证器应用（例如 Google Authenticator 或 Microsoft Authenticator）中添加账户，并选择输入设置密钥。';

  @override
  String get profSetupKeyCaption => '设置密钥 · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return '设置密钥 $key';
  }

  @override
  String get profCopySetupKey => '复制设置密钥';

  @override
  String get profKeyCopied => '密钥已复制';

  @override
  String get profTwoStepTimeBased => '如有提示，请选择“基于时间”。请妥善保管此密钥。';

  @override
  String get profTwoStepStep2 => '2. 输入应用中显示的 6 位验证码。';

  @override
  String get profCode => '验证码';

  @override
  String get profChecking => '检查中…';

  @override
  String get profTurnOn => '开启';

  @override
  String get profConsentsLoadError => '无法加载你的同意项';

  @override
  String get profCheckConnection => '请检查网络连接后重试。';

  @override
  String get profConsentsIntro =>
      '关闭某项同意后，从现在起将停止该用途。已存储的内容不会被删除；你可以在“隐私与数据”中删除。';

  @override
  String get profAuditTrail => '审计记录';

  @override
  String get profAuditTrailBody => '你做过的每一项选择，最新的在前。';

  @override
  String get profShowFewer => '收起';

  @override
  String profShowAllChanges(int count) {
    return '显示全部 $count 项更改';
  }

  @override
  String get profConsentOffPersonalisation =>
      '建议和计划将不再根据你调整，趋势也会停止更新。你的计划保持不变。';

  @override
  String profConsentOffClinical(String pro) {
    return '$pro将无法再看到你分享的任何内容。你的预约仍然有效。';
  }

  @override
  String get profConsentOffAi => 'AI 伙伴将不再读取你的结果和打卡。它仍然可以和你进行一般性的聊天。';

  @override
  String get profConsentOffAudio => '语音打卡将无法使用。你随时可以改为打字。';

  @override
  String get profConsentOffVideo => '视频打卡将无法使用。其他内容不变。';

  @override
  String get profConsentOffReminders => 'Mettafy 将停止向你发送提醒。预约确认仍会通过邮件发送。';

  @override
  String get profConsentOffImprovement => '你的去标识化数据将不再用于研究或改进 Mettafy。';

  @override
  String profConsentTurnOffTitle(String consent) {
    return '关闭“$consent”？';
  }

  @override
  String get profTurnOff => '关闭';

  @override
  String get profKeepOn => '保持开启';

  @override
  String profConsentTurnedOnToast(String consent) {
    return '已开启“$consent”。已记录在你的审计记录中。';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return '已关闭“$consent”。已记录在你的审计记录中。';
  }

  @override
  String get profRequired => '必需';

  @override
  String get profStatusOn => '开启';

  @override
  String get profStatusOff => '关闭';

  @override
  String profStatusOnSince(String stamp, String via) {
    return '自 $stamp 起开启 · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return '自 $stamp 起关闭 · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return '隐藏“$consent”的历史记录';
  }

  @override
  String profShowHistoryOf(String consent) {
    return '显示“$consent”的历史记录';
  }

  @override
  String get profHistory => '历史记录';

  @override
  String get profConsentRequiredNote => '只要你有账户，此项就是必需的。如需撤回，请在“隐私与数据”中删除你的账户。';

  @override
  String get profTurnedOn => '已开启';

  @override
  String get profTurnedOff => '已关闭';

  @override
  String profConsentTurnedOn(String consent) {
    return '已开启“$consent”';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return '已关闭“$consent”';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => '暂停所有提醒';

  @override
  String get profPauseAllOn => '已暂停，直到你重新开启。预约确认仍会通过邮件发送。';

  @override
  String get profPauseAllOff => '暂时不接收任何提醒。什么都不会丢失。';

  @override
  String get profRoutineReminders => '计划提醒';

  @override
  String get profRoutineRemindersBody => '一天中的每个时段一条温和的提醒。';

  @override
  String profSlotReminder(String slot) {
    return '$slot提醒';
  }

  @override
  String get profOtherNotifications => '其他通知';

  @override
  String get profQuietHours => '勿扰时段';

  @override
  String get profQuietHoursBody => '在这段时间内不发送提醒。';

  @override
  String get profQuietFrom => '从';

  @override
  String get profQuietStart => '勿扰开始时间';

  @override
  String get profQuietUntil => '到';

  @override
  String get profQuietEnd => '勿扰结束时间';

  @override
  String get profLockScreenNote => '通知绝不会在锁屏上显示结果、专业人士姓名或对话内容。';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return '$slot提醒时间，$time。更改';
  }

  @override
  String get profOwnDataTitle => '你的数据归你所有';

  @override
  String get profOwnDataBody => '只有在你为已预约的咨询分享结果后，专业人士才能看到它们；你停止分享后，对方即失去访问权限。';

  @override
  String get profRequestsLoadError => '无法加载你的数据请求';

  @override
  String get profYourData => '你的数据';

  @override
  String get profSeeWhatWeHold => '查看我们保存的内容';

  @override
  String get profSeeWhatWeHoldSub => '你账户中的每一类数据';

  @override
  String get profManageConsents => '管理同意项';

  @override
  String get profManageConsentsSub => '开启或关闭数据的每一种用途';

  @override
  String get profDeleteOneStep => '一步删除';

  @override
  String get profDeleteOneStepBody => '以下每一项都会立即从此设备和我们的服务器中删除。';

  @override
  String get profKeptRecordings => '已保留的录音';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary。打卡摘要会保留';
  }

  @override
  String get profEverySavedConversation => '所有已保存的对话';

  @override
  String get profEveryResult => '所有结果';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary。已分享的副本也会被撤回';
  }

  @override
  String get profDeletionRequested => '已申请删除';

  @override
  String get profDeleteAccountData => '删除我的账户和数据';

  @override
  String profCancelBefore(String date) {
    return '$date 之前可随时取消';
  }

  @override
  String get profDeleteAccountDataSub => '在你申请 30 天后完成，除非你取消';

  @override
  String get profDeleteConfirmTitle => '删除你的账户和数据？';

  @override
  String get profDeleteConfirmBody =>
      '我们将在 30 天后删除你的账户。在此之前，你可以登录并取消。之后，你的数据会移出 Mettafy，进入安全存储：用同一邮箱和密码登录即可恢复，或请我们永久清除。';

  @override
  String get profRequestDeletion => '申请删除';

  @override
  String get profKeepMyAccount => '保留我的账户';

  @override
  String get profDeletionRequestedToast => '已申请删除。在 30 天内登录即可取消。';

  @override
  String get profWhatWeHold => '我们保存的内容';

  @override
  String get profLoadErrorThis => '无法加载此内容';

  @override
  String get profWhatWeHoldNote => '导出副本即可查看具体内容。这里的任何数据都不会用于训练 AI 模型。';

  @override
  String get profYourExport => '你的导出';

  @override
  String profExportCopied(int kb) {
    return '你的数据副本（JSON，$kb KB）已复制到剪贴板。粘贴到文件中即可保存。';
  }

  @override
  String get profNotIncludedYet => '暂未包含';

  @override
  String get profDone => '完成';

  @override
  String get profExportCopy => '导出副本';

  @override
  String get profExportCopySub => '一个包含你账户所有内容的文件';

  @override
  String get profExportRequested => '已申请导出';

  @override
  String get profExportPreparing => '正在准备你的导出';

  @override
  String profExportPreparingSub(String date) {
    return '申请于 $date。点按查看是否已准备好。';
  }

  @override
  String get profCancel => '取消';

  @override
  String get profCancelExport => '取消导出';

  @override
  String get profExportCancelled => '导出已取消';

  @override
  String get profExportReady => '你的导出已准备好';

  @override
  String get profExportAvailable7 => '可下载 7 天';

  @override
  String profExportAvailableUntil(String date) {
    return '可下载至 $date';
  }

  @override
  String get profRemove => '移除';

  @override
  String get profRemoveExport => '移除此导出';

  @override
  String get profExportRemoved => '导出已移除';

  @override
  String get profDownload => '下载';

  @override
  String profDeleteWhatTitle(String what) {
    return '删除$what？';
  }

  @override
  String get profDeleteWhatBody => '此操作无法撤销。其他内容保持不变。';

  @override
  String get profDelete => '删除';

  @override
  String profDeletedToast(String what) {
    return '$what已删除';
  }

  @override
  String get profDeleting => '删除中…';

  @override
  String profDeleteWhatLabel(String what) {
    return '删除$what';
  }

  @override
  String get profDeletionCancelled => '删除已取消。没有删除任何内容。';

  @override
  String profDeletionPendingTitle(String date) {
    return '你的账户将于 $date 删除';
  }

  @override
  String get profDeletionPendingBody => '在此之前一切照常。如果改变主意，可以取消。';

  @override
  String get profCancelDeletion => '取消删除申请';

  @override
  String get profRetentionTitle => '我们保存多久';

  @override
  String get profWhoSeesTitle => '谁能看到什么';

  @override
  String profSees(String what) {
    return '可见：$what';
  }

  @override
  String profNever(String what) {
    return '绝不可见：$what';
  }

  @override
  String get profNoGrants => '目前没有任何专业人士能看到你的内容。';

  @override
  String get profGrantPaused => '已暂停。“同意项”中已关闭与专业人士分享';

  @override
  String profGrantSees(String categories) {
    return '可见$categories';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return '可见$categories · 至 $date';
  }

  @override
  String get profGrantsError => '无法确认谁有访问权限。重试';

  @override
  String get profFreePlan => '免费方案';

  @override
  String profSince(String date) {
    return '自 $date 起';
  }

  @override
  String get profEditProfile => '编辑资料';

  @override
  String get profPrivacyButton => '隐私';

  @override
  String get profYourGoals => '你的目标';

  @override
  String get profEdit => '编辑';

  @override
  String get profGoalsBody => '这些会影响你的计划和建议。';

  @override
  String get profGoalsEmpty => '还没有选择目标。在你选择之前，建议会保持通用。';

  @override
  String get profGoalsSheetTitle => '你希望在哪些方面变得更好？';

  @override
  String get profGoalsSheetBody => '选择所有符合的项。这会影响你的计划。';

  @override
  String get profYourCare => '你的照护';

  @override
  String get profAppointments => '预约';

  @override
  String get profNothingBooked => '暂无预约';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day $time，与$name';
  }

  @override
  String get profCarePlan => '照护计划';

  @override
  String get profCarePlanNone => '咨询后，你的专业人士可以与你分享';

  @override
  String profSharedBy(String name) {
    return '由$name分享';
  }

  @override
  String get profFindProfessional => '寻找专业人士';

  @override
  String get profFindProfessionalSub => '精神科医生、心理学家和心理咨询师';

  @override
  String get profMore => '更多';

  @override
  String get profResourcesLinkSub => '指南、问答和危机热线';

  @override
  String get profSettingsLinkSub => '账户、隐私、通知、无障碍';

  @override
  String get profSignOut => '退出登录';

  @override
  String get profSignOutTitle => '退出 Mettafy？';

  @override
  String get profSignOutBody => '所有内容都保存在你的账户中。无需登录也能使用“立即求助”。';

  @override
  String get profNeedHelpNow => '现在就需要帮助？';

  @override
  String get profFreeOnEveryPlan => '所有方案永久免费。';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return '拨打$name，$number';
  }

  @override
  String get profOpenHelpNow => '打开“立即求助”';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title。阅读需 $minutes 分钟。';
  }

  @override
  String profMinRead(int minutes) {
    return '阅读需 $minutes 分钟';
  }

  @override
  String get profNotMedicalAdvice => '一般信息，不构成医疗建议。';

  @override
  String get profClose => '关闭';

  @override
  String get profNoGuidesTitle => '没有匹配的指南';

  @override
  String get profNoGuidesBody => '试试其他词或主题。“立即求助”始终一点即达。';

  @override
  String get profClearSearch => '清除搜索';

  @override
  String get profCancelProTitle => '取消 Mettafy Pro？';

  @override
  String get profCancelProNoRenew => '你的方案将不会续订。';

  @override
  String profCancelProBody(String date) {
    return 'Pro 将保持到 $date，之后你的账户会转为免费方案。不会删除任何内容，危机求助仍然免费。';
  }

  @override
  String get profKeepPro => '保留 Pro';

  @override
  String get profCancelPro => '取消 Pro';

  @override
  String get profProCancelled => 'Pro 已取消';

  @override
  String profProCancelledUntil(String date) {
    return 'Pro 已取消，将保持到 $date。';
  }

  @override
  String get profCrisisFreeTitle => '危机求助始终免费';

  @override
  String get profCrisisFreeBody =>
      '无论哪种方案、是否登录，“立即求助”、危机热线和着陆练习都不需要订阅。打卡、你的预约以及导出或删除数据，也从不需要 Pro。';

  @override
  String profYearlySave(int percent) {
    return '按年 · 省 $percent%';
  }

  @override
  String get profYearly => '按年';

  @override
  String get profMonthly => '按月';

  @override
  String get profPlanFree => '免费';

  @override
  String get profPerAlways => '永久';

  @override
  String get profPerYear => '每年';

  @override
  String get profPerMonth => '每月';

  @override
  String profAboutPerMonth(String amount) {
    return '约每月 $amount';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return '比按月付费节省 $amount';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return '比 12 × $monthly 节省 $amount';
  }

  @override
  String get profPrepaidNote => '预付：不会自动续订。';

  @override
  String get profPaymentsUnavailable => '付款功能暂不可用。';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '增加 $months 个月',
    );
    return '$_temp0';
  }

  @override
  String get profGetProYearly => '按年获取 Pro';

  @override
  String get profGetProMonthly => '按月获取 Pro';

  @override
  String get profConsultSeparate => '咨询单独付费';

  @override
  String profConsultSubPro(String percent) {
    return '按次预约付费。Pro 可减免 $percent%；专业人士仍会获得全额费用。';
  }

  @override
  String profConsultSubFree(String percent) {
    return '任何方案都按次预约付费。Pro 可减免 $percent%。';
  }

  @override
  String profEndsRenewYearly(String date) {
    return '于 $date 到期 · 按年续订';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return '于 $date 到期 · 按月续订';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return '按照你的选择，你的方案将于 $date 到期。';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months 个月',
    );
    return '续订会从 $date 起增加 $_temp0，并继续享受咨询 $percent% 折扣。无论是否续订，你保存的内容都不会丢失。';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return '按年续订 · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return '按月续订 · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return '已取消。Pro 将保持到 $date，之后你的账户会转为免费方案。';
  }

  @override
  String profPaidUntilYearly(String date) {
    return '已付费至 $date（按年方案）。不会自动续订；你随时可以增加时长。';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return '已付费至 $date（按月方案）。不会自动续订；你随时可以增加时长。';
  }

  @override
  String get profBillingHistory => '账单记录';

  @override
  String get profNoPayments => '还没有付款记录。Pro 和咨询的收据会显示在这里。';

  @override
  String profReceipt(String id) {
    return '收据 $id';
  }

  @override
  String get profDemoNoMoney => '演示，未产生实际扣款';

  @override
  String get profStatusPaid => '已付款';

  @override
  String get profStatusRefunded => '已退款';

  @override
  String get profStatusFailed => '失败';

  @override
  String get profStatusPending => '确认中';

  @override
  String get profYourPlan => '你的方案';

  @override
  String get profMoreSupport => '更多支持';

  @override
  String get profProfileWebSubtitle => '你的资料、你的目标，以及与你的照护相关的一切。';

  @override
  String get profResourcesWebSubtitle => '经临床人员审核的指南、常见问题解答，以及可以拨打的电话。';

  @override
  String get profHelpNowAlwaysFree => '立即求助，始终免费';

  @override
  String get profSettingsWebSubtitle => '你的账户、你的隐私，以及 Mettafy 如何为你服务。';

  @override
  String get profDetailName => '姓名';

  @override
  String get profDetailEmail => '邮箱';

  @override
  String get profDetailPhone => '电话';

  @override
  String get profDetailAge => '年龄';

  @override
  String get profNotAdded => '未添加';

  @override
  String get profAgeConfirmed => '成年人，已满 18 岁（已确认）';

  @override
  String get profAgeNotConfirmed => '未确认';

  @override
  String get profMemberSince => '注册时间';

  @override
  String get profSignInSecurity => '登录与安全';

  @override
  String get profTwoStep => '两步验证';

  @override
  String get profTwoStepOnBody => '已开启。登录时我们会要求你输入身份验证器应用中的验证码。';

  @override
  String get profTwoStepOffBody => '登录时要求输入身份验证器应用中的验证码。';

  @override
  String get profTwoStepOffToast => '如需关闭两步验证，请联系客服。它能让你的账户更安全。';

  @override
  String get profAppLock => '闲置后锁定';

  @override
  String get profAppLockBody => '离开 5 分钟后，需要指纹或 PIN 码解锁。';

  @override
  String get profBlurPreview => '在应用切换器中隐藏';

  @override
  String get profBlurPreviewBody => '在应用之间切换时模糊显示 Mettafy。';

  @override
  String get profSignedInDevices => '已登录的设备';

  @override
  String get profThisDevice => '此设备';

  @override
  String get profDeleteAccount => '删除账户';

  @override
  String get profDeleteAccountSub => '申请删除你的账户和数据';

  @override
  String get profThemeLight => '浅色';

  @override
  String get profThemeLightBody => '明亮的界面，适合白天';

  @override
  String get profThemeDark => '深色';

  @override
  String get profThemeDarkBody => '层次分明的深色界面，夜间更舒适';

  @override
  String get profThemeMatchDevice => '跟随设备';

  @override
  String get profThemeMatchDeviceBody => '跟随你的手机或电脑设置';

  @override
  String get profThemeSystem => '系统';

  @override
  String profOpensHere(String what) {
    return '$what会在这里打开';
  }

  @override
  String get profGuidesAndQuestions => '指南与问答';

  @override
  String get profGuidesAndQuestionsSub => '文章、问答和危机资源';

  @override
  String get profContactSupport => '联系客服';

  @override
  String get profContactSupportSub => '我们通常会在一个工作日内回复';

  @override
  String get profReportProblem => '报告问题';

  @override
  String get profLegal => '法律信息';

  @override
  String get profTerms => '使用条款';

  @override
  String get profPrivacyNotice => '隐私声明';

  @override
  String get profClinicalSafety => '临床安全声明';

  @override
  String get profLicences => '开源许可';

  @override
  String profVersion(String version) {
    return '版本 $version';
  }

  @override
  String get safetyEmergencyServicesName => '紧急服务';

  @override
  String get safetyEmergencyServicesDetail => '如果你现在身处危险，或者可能会按照伤害自己的念头去行动。';

  @override
  String get safetyCrisisLineDetail =>
      '由印度政府运营，经过培训的心理咨询师提供免费、保密的支持。可以用你自己的语言交谈。';

  @override
  String safetyCallNumber(String number) {
    return '拨打 $number';
  }

  @override
  String get safetyTrustedMessage => '我现在不太好，想有人陪陪我。你能给我打个电话，或者过来一趟吗？';

  @override
  String get safetyCrisisTitle => '你并不孤单';

  @override
  String get safetyCrisisIntro =>
      '如果此刻一切让你难以承受，请联系一个人。你不需要找到合适的措辞，也不必把一切都解释清楚。';

  @override
  String get safetyCrisisHeader => '立即求助';

  @override
  String get safetyCrisisClose => '关闭立即求助';

  @override
  String safetyNumberSemantics(String digits) {
    return '号码 $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action，$name';
  }

  @override
  String get safetyTrustedTitle => '和你信任的人谈谈';

  @override
  String get safetyTrustedBody => '可以是朋友、家人、邻居或同事。请他们给你打电话，或者陪你待一会儿。';

  @override
  String get safetyTrustedEyebrow => '你可以发送';

  @override
  String safetyQuoted(String text) {
    return '“$text”';
  }

  @override
  String get safetyTrustedCopy => '复制这条消息';

  @override
  String get safetyTrustedCopied => '消息已复制。可以粘贴到任何聊天中。';

  @override
  String get safetyGroundTitle => '让自己稳定片刻';

  @override
  String get safetyGroundBody => '说出你能看到的五样东西、能听到的四种声音、能触摸到的三样东西。3 分钟，睁着眼睛做。';

  @override
  String get safetyGroundSemantics => '让自己稳定片刻。五感练习，3 分钟。';

  @override
  String get safetyNoteFree => '“立即求助”对所有人、所有方案都免费，永远不需要订阅。';

  @override
  String get safetyNoteNotEmergency =>
      'Mettafy 不是紧急服务，也不会监控对话。如果你在印度以外，请拨打当地的紧急电话。';

  @override
  String get wellTagBeginner => '入门';

  @override
  String get wellTagGentle => '舒缓';

  @override
  String get wellTagChair => '椅子';

  @override
  String get wellTagRestorative => '修复';

  @override
  String get wellTagMobility => '灵活性';

  @override
  String get wellTagMorning => '早上';

  @override
  String get wellTagEvening => '晚上';

  @override
  String get wellCatYoga => '瑜伽';

  @override
  String get wellCatMeditation => '冥想';

  @override
  String get wellCatBreathing => '呼吸';

  @override
  String wellStageOwnPace(String step) {
    return '$step。按你自己的节奏来。';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return '吸气 $inhale 秒 · 呼气 $exhale 秒';
  }

  @override
  String get wellNeedsYoga => '一张垫子或一把结实的椅子，以及足够伸展手臂的空间。';

  @override
  String get wellNeedsMeditation => '一个可以舒服地坐着或躺着的地方。戴上耳机会更好。';

  @override
  String get wellNeedsBreathing => '什么都不需要。怎么舒服就怎么坐或站。';

  @override
  String get wellNeedsReflection => '可以写字的东西，或者只需要你的思绪。';

  @override
  String get wellNeedsOther => '不需要特别准备。根据你的空间和精力调整即可。';

  @override
  String get wellSafetyYoga => '在感觉舒适的范围内活动。如果有任何疼痛，请放轻动作或跳过该体式。';

  @override
  String get wellSafetyBreathing => '保持呼吸轻柔，绝不要屏气。如果感到头晕、头重脚轻或更加焦虑，请停下来，正常呼吸。';

  @override
  String get wellSafetyMeditation => '你可以随时睁开眼睛、活动身体或停下来。如果向内专注让你不舒服，可以试试睁眼练习。';

  @override
  String get wellSafetySleep => '如果睡眠困难持续数周或影响到你的白天，值得和专业人士谈谈。';

  @override
  String get wellSafetyOther => '一切都根据你今天的身体和精力状况来调整。';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf 此练习用于支持一般身心健康，不是治疗。';
  }

  @override
  String get wellPracticeFallback => '练习';

  @override
  String get wellOfflineNotSaved => '你已离线，刚才的更改没有保存。';

  @override
  String get wellDurationAny => '任意时长';

  @override
  String get wellDurationShort => '5 分钟以内';

  @override
  String get wellDurationMedium => '5 到 15 分钟';

  @override
  String get wellDurationLong => '15 分钟以上';

  @override
  String get wellFormatAny => '任意形式';

  @override
  String get wellFormatVideo => '视频';

  @override
  String get wellFormatAudio => '音频';

  @override
  String get wellFormatGuided => '引导式';

  @override
  String get wellFormatRead => '阅读';

  @override
  String get wellFeedbackHelpful => '有帮助';

  @override
  String get wellFeedbackNotHelpful => '没帮助';

  @override
  String get wellFeedbackUncomfortable => '不舒服';

  @override
  String get wellFeedbackWorse => '让我感觉更糟';

  @override
  String get wellSleepRestless => '不安稳';

  @override
  String get wellSleepOkay => '还行';

  @override
  String get wellSleepRested => '睡得好';

  @override
  String get wellBreathingTitle => '呼吸练习';

  @override
  String get wellForSleep => '助眠';

  @override
  String get wellDayFeelsHeavy => '当一天感觉很沉重时';

  @override
  String get wellDayFeelsHeavySub => '简短的减压工具，大多可以睁着眼睛做。';

  @override
  String get wellSleepStressTitle => '睡眠与压力';

  @override
  String get wellSleepSettings => '睡眠设置';

  @override
  String get wellBack => '返回';

  @override
  String get wellOtherWays => '其他练习方式';

  @override
  String get wellPreferDifferent => '想换点别的？';

  @override
  String get wellNotToday => '今天不想做？';

  @override
  String get wellStartSession => '开始练习';

  @override
  String get wellExploreTitle => '探索';

  @override
  String get wellSavedSessions => '已收藏的练习';

  @override
  String get wellSearchHint => '搜索瑜伽、呼吸、睡眠';

  @override
  String get wellSearching => '搜索中…';

  @override
  String get wellNoSessionsFound => '没有找到练习';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个练习',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return '没有与“$query”匹配的内容';
  }

  @override
  String get wellNothingMatchesBody => '试试更短的词，或按类别浏览资源库。';

  @override
  String get wellOpenLibrary => '打开资源库';

  @override
  String get wellLoadPracticesFailed => '无法加载练习';

  @override
  String wellNothingTagged(String tag) {
    return '目前没有标记为“$tag”的内容';
  }

  @override
  String get wellNothingTaggedBody => '试试其他标签，或浏览完整资源库。';

  @override
  String get wellBrowseLibrary => '浏览完整资源库';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return '今日计划，已完成 $done/$total';
  }

  @override
  String get wellTodaysRoutine => '今日计划';

  @override
  String wellDoneOf(int done, int total) {
    return '已完成 $done/$total';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return '已完成 $done/$total · 约剩 $minutes 分钟';
  }

  @override
  String get wellLibraryTitle => '瑜伽与冥想';

  @override
  String get wellSearchLibrary => '搜索资源库';

  @override
  String get wellFilters => '筛选';

  @override
  String wellFiltersCount(int count) {
    return '筛选 · $count';
  }

  @override
  String get wellChairFriendly => '适合坐椅子';

  @override
  String get wellEyesOpen => '可睁眼';

  @override
  String get wellLoadLibraryFailed => '无法加载资源库';

  @override
  String get wellEditRoutine => '编辑计划';

  @override
  String get wellDone => '完成';

  @override
  String get wellEditRoutineIntro => '为一天中的每个时段选择合适的活动。留空也没关系。';

  @override
  String get wellSaveRoutine => '保存计划';

  @override
  String get wellNothingPlanned => '今天没有安排';

  @override
  String get wellNothingPlannedBody => '空出一天也很好。想的话，可以加一件小事。';

  @override
  String get wellPlanSomething => '安排点什么';

  @override
  String get wellNotTodaySwapSkip => '今天不想做？替换或跳过';

  @override
  String get wellMyWellness => '我的身心健康';

  @override
  String get wellBreathingSubtitle => '简短、轻柔的节奏，随时可以调整。不用屏气，也没有对错。';

  @override
  String get wellExercises => '练习';

  @override
  String get wellSleepStressSubtitle => '平稳的睡前放松、回顾你的一周，以及应对沉重时刻的简短工具。';

  @override
  String get wellWindDownTime => '睡前放松时间';

  @override
  String get wellExploreWebSubtitle => '你今天的计划，以及想做时可以探索的练习。';

  @override
  String get wellSaved => '已收藏';

  @override
  String get wellExploreByNeed => '按需求探索';

  @override
  String get wellSessions => '练习';

  @override
  String get wellSeeAll => '查看全部';

  @override
  String get wellTodaysPlan => '今日计划';

  @override
  String get wellOpenRoutine => '打开计划';

  @override
  String get wellNothingPlannedShort => '今天没有安排。空出一天也很好。';

  @override
  String get wellForThisEvening => '今晚推荐';

  @override
  String get wellGentleClose => '温柔地结束这一天。';

  @override
  String get wellStart => '开始';

  @override
  String wellStartNamed(String title) {
    return '开始$title';
  }

  @override
  String get wellDetails => '详情';

  @override
  String wellDetailsFor(String title) {
    return '$title的详情';
  }

  @override
  String get wellClear => '清除';

  @override
  String get wellLibrary => '资源库';

  @override
  String get wellLibrarySubtitle => '默认适合入门，并且全部提供椅子版和睁眼版。';

  @override
  String get wellEditEachPart => '编辑一天中的每个时段';

  @override
  String get wellYourDay => '你的一天';

  @override
  String get wellDailyRoutine => '每日计划';

  @override
  String get wellDailyRoutineSubtitle => '根据你的时间和精力，为今天制定的简短计划。任何活动都可以替换或跳过。';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get wellYouWillNeed => '你需要准备';

  @override
  String get wellThePoses => '体式';

  @override
  String get wellWhatHappens => '练习内容';

  @override
  String get wellComfortSafety => '舒适与安全';

  @override
  String get wellRemoveFromSaved => '取消收藏';

  @override
  String get wellSaveForLater => '收藏，稍后再做';

  @override
  String get wellSavedForLater => '已收藏';

  @override
  String get wellRemovedFromSaved => '已取消收藏';

  @override
  String get wellLoadPracticeFailed => '无法加载这个练习';

  @override
  String get wellPracticeUnavailable => '这个练习暂不可用';

  @override
  String get wellPracticeUnavailableBody => '它可能在审核后已更新或下架。资源库中有类似的练习。';

  @override
  String get wellOneMinute => '一分钟';

  @override
  String get wellPauseAnywhere => '随时随地都能做的停歇';

  @override
  String get wellSixBreaths => '六次缓慢的呼吸。睁眼闭眼、坐着站着都可以。';

  @override
  String get wellStartOneMinuteReset => '开始一分钟放松';

  @override
  String wellBreathCardSemantic(String title, String pattern, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分钟',
    );
    return '$title，$pattern，$_temp0';
  }

  @override
  String wellPatternMinutes(String pattern, int minutes) {
    return '$pattern · $minutes 分钟';
  }

  @override
  String get wellGentleByDesign => '以温和为原则';

  @override
  String get wellGentleByDesignBody => '不屏气，也不用力。如果感到头晕、头重脚轻或更加焦虑，请停下来，正常呼吸。';

  @override
  String get wellPreferNotBreath => '不想专注于呼吸？';

  @override
  String get wellPreferNotBreathBody => '这很常见。通过感官进行着陆练习，可以让注意力停留在身体之外。';

  @override
  String get wellAll => '全部';

  @override
  String get wellLength => '时长';

  @override
  String get wellFormat => '形式';

  @override
  String get wellComfort => '舒适度';

  @override
  String get wellChairFriendlyDesc => '每个动作都有坐姿版本。';

  @override
  String get wellEyesOpenDesc => '不需要闭眼，也不需要向内专注。';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '显示 $count 个练习',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => '没有符合这些筛选条件的内容';

  @override
  String get wellNoFilterMatchesBody => '试试减少筛选条件或换个词。大多数练习都有椅子版和睁眼版。';

  @override
  String get wellClearFilters => '清除筛选';

  @override
  String get wellLoading => '加载中';

  @override
  String get wellOffline => '你已离线';

  @override
  String get wellLoadFailed => '无法加载此内容';

  @override
  String get wellCheckConnection => '请检查网络连接后重试。';

  @override
  String get wellLoadRoutineFailed => '无法加载今日计划';

  @override
  String get wellMetaAudioTranscript => '音频附文字稿';

  @override
  String get wellMetaChairOption => '可选椅子版';

  @override
  String get wellMetaEyesOpen => '可睁眼';

  @override
  String get wellFormatReadShort => '阅读';

  @override
  String get wellBadgeChairOption => '椅子版';

  @override
  String get wellBadgeEyesOpen => '可睁眼';

  @override
  String get wellBadgeEyesOpenOption => '睁眼版';

  @override
  String get wellBadgeCaptions => '字幕';

  @override
  String get wellBadgeTranscript => '文字稿';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label。$caption';
  }

  @override
  String get wellTileYogaCaption => '舒缓运动，可选椅子版';

  @override
  String get wellTileMeditationCaption => '全部提供睁眼版';

  @override
  String get wellTileBreathingCaption => '轻柔节奏，无需屏气';

  @override
  String get wellTileSleepCaption => '睡前放松与着陆练习';

  @override
  String wellSuggestedBecause(String reason) {
    return '推荐原因：$reason';
  }

  @override
  String get wellFootnote => '身心健康练习用于支持一般身心健康，不能治疗任何疾病，也不能替代专业照护。';

  @override
  String get wellNothingSaved => '还没有收藏内容';

  @override
  String get wellNothingSavedBody => '点按任意练习上的书签图标，即可收藏在这里。';

  @override
  String get wellPause => '暂停';

  @override
  String get wellPlay => '播放';

  @override
  String wellTimeOf(String position, String total) {
    return '$position / $total';
  }

  @override
  String get wellStopWhenever => '需要时随时停下';

  @override
  String get wellUnsafeHelp => '如果你感到不安全或不堪重负，现在就可以获得帮助。始终免费。';

  @override
  String get wellStopSession => '停止练习';

  @override
  String get wellGetHelpNow => '立即求助';

  @override
  String get wellClose => '关闭';

  @override
  String get wellOpenPracticeFailed => '无法打开这个练习';

  @override
  String get wellLoadingPractice => '正在加载练习';

  @override
  String get wellAllDoneToday => '今天全部完成';

  @override
  String wellMinLeftToday(int minutes) {
    return '今天约剩 $minutes 分钟';
  }

  @override
  String get wellNothingElsePlanned => '今天没有其他安排';

  @override
  String get wellMinimumDay => '最低强度日';

  @override
  String get wellMinimumDayDesc => '只保留一项简短活动。你本周的记录不受影响。';

  @override
  String get wellMinimumDayOn => '今天只保留一项简短活动';

  @override
  String get wellMinimumDayOff => '你的完整计划已恢复';

  @override
  String get wellMetaAudio => '音频';

  @override
  String wellMarkDone(String title) {
    return '标记为已完成：$title';
  }

  @override
  String wellMarkNotDone(String title) {
    return '标记为未完成：$title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title，$meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title，$meta，今天已跳过';
  }

  @override
  String get wellSkippedTomorrowFresh => '今天已跳过 · 明天重新开始';

  @override
  String get wellUndo => '撤销';

  @override
  String wellUndoSkip(String title) {
    return '撤销跳过：$title';
  }

  @override
  String get wellReplaceOrSkip => '替换或跳过';

  @override
  String get wellSwapAudioOnly => '仅音频';

  @override
  String get wellSwapSimilar => '类似的放松效果';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · $minutes 分钟。今天不太想做？';
  }

  @override
  String wellSwapFor(String title) {
    return '换成$title';
  }

  @override
  String wellSwappedFor(String title) {
    return '已换成$title';
  }

  @override
  String get wellSkipForToday => '今天跳过';

  @override
  String get wellSkipForTodayDesc => '没有连续记录会中断。明天重新开始。';

  @override
  String get wellSkippedToast => '今天已跳过。什么都不会丢失。';

  @override
  String get wellEditWholeRoutine => '编辑整个计划';

  @override
  String wellChooseFor(String slot) {
    return '为$slot选择';
  }

  @override
  String get wellLoadOptionsFailed => '无法加载选项';

  @override
  String get wellNothingSuitsSlot => '目前没有适合这个时段的活动';

  @override
  String get wellLeavingFreeFine => '留空也没关系。';

  @override
  String wellLeaveSlotFree(String slot) {
    return '$slot留空';
  }

  @override
  String get wellSlotIntentMorning => '早上 · 3 到 10 分钟。轻松可行的开始，带一点活动。';

  @override
  String get wellSlotIntentMidday => '中午 · 2 到 5 分钟。工作间隙的短暂停歇。';

  @override
  String get wellSlotIntentAfternoon => '下午 · 5 到 15 分钟。做点活动或有意义的事。';

  @override
  String get wellSlotIntentEvening => '晚上 · 5 到 15 分钟。温和地从一天中抽离。';

  @override
  String get wellSlotIntentBeforeSleep => '睡前 · 3 到 10 分钟。帮助你保持规律的就寝时间。';

  @override
  String wellAddSomethingFor(String slot) {
    return '为$slot添加活动';
  }

  @override
  String get wellFreeSlotFine => '可选。留空也没关系。';

  @override
  String get wellChange => '更换';

  @override
  String wellChangeSlotActivity(String slot) {
    return '更换$slot的活动';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return '从$slot移除';
  }

  @override
  String wellSlotNowFree(String slot) {
    return '$slot现在空出来了';
  }

  @override
  String get wellLighterDay => '轻松一点的一天';

  @override
  String get wellLighterDayBody => '今天剩下的计划只是暂停，并没有丢失。你随时可以关闭此模式。';

  @override
  String get wellTodayDone => '今天的计划完成了';

  @override
  String get wellRestIsPlan => '休息也是计划的一部分。';

  @override
  String get wellHowPlanned => '今天的计划是如何制定的';

  @override
  String get wellHowPlannedGoals => '根据你的目标：让夜晚更平稳，减少日常压力。';

  @override
  String get wellHowPlannedTime => '根据你说的工作日可用时间来安排。';

  @override
  String get wellHowPlannedRatings => '多安排你评为有帮助的内容，少安排没帮助的。';

  @override
  String get wellHowPlannedNoStreak => '跳过永远不会对你不利。没有连续记录会中断。';

  @override
  String get wellTonight => '今晚';

  @override
  String get wellTonightWindDownOn => '今晚 · 睡前放松已开启';

  @override
  String get wellTakeItSlowly => '慢慢来';

  @override
  String wellWindDownStartsAt(String time) {
    return '睡前放松从 $time 开始';
  }

  @override
  String get wellWindDownOnBody => '调暗灯光，让手机安静下来。准备好了就开始身体扫描，或者只是休息。';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return '大约 $minutes 分钟，在 $time 熄灯结束。';
  }

  @override
  String get wellBeginBodyScan => '开始身体扫描';

  @override
  String get wellEndWindDown => '结束睡前放松';

  @override
  String get wellStartWindDownNow => '现在开始睡前放松';

  @override
  String get wellWindDownChecklist => '睡前放松清单';

  @override
  String get wellHowDidYouSleep => '你睡得怎么样？';

  @override
  String get wellLastNight => '昨晚';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return '$hours 小时 $minutes 分';
  }

  @override
  String get wellLoadSleepWeekFailed => '无法加载你本周的睡眠';

  @override
  String get wellRateFewNights => '给几个晚上的睡眠打分，你的一周就会显示在这里。';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return '本周睡眠，每晚 $low 到 $high';
  }

  @override
  String wellSleepAverage(String average) {
    return '本周平均 $average，来自你自己的打卡。';
  }

  @override
  String get wellSteadyBedtimeFallback => '为什么规律的就寝时间有帮助';

  @override
  String wellMinRead(int minutes) {
    return '阅读需 $minutes 分钟';
  }

  @override
  String get wellPoorSleepTitle => '如果睡眠不好的情况持续';

  @override
  String get wellPoorSleepBody =>
      '当睡眠困难持续数周或影响到你的白天时，专业人士可以帮你找出原因。这些练习有助于建立作息习惯，但不能治疗失眠。';

  @override
  String get wellFindHelp => '寻求帮助';

  @override
  String get wellWindDownReminder => '熄灯前 20 分钟会有一条温和的提醒。它很安静，绝不会重复。';

  @override
  String wellStartAt(String time) {
    return '$time 开始';
  }

  @override
  String wellLightsOutAt(String time) {
    return '$time 熄灯';
  }

  @override
  String get wellBreatheIn => '吸气';

  @override
  String get wellBreatheOut => '呼气';

  @override
  String get wellBreatheRest => '停顿';

  @override
  String get wellPaused => '已暂停';

  @override
  String get wellSlower => '慢一点';

  @override
  String get wellFaster => '快一点';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return '你的节奏：吸气 $inhale 秒，呼气 $exhale 秒';
  }

  @override
  String get wellYourPace => '你的节奏';

  @override
  String get wellResume => '继续';

  @override
  String get wellFinish => '完成';

  @override
  String get wellLightHeaded => '感到头重脚轻？请停下来，正常呼吸。';

  @override
  String get wellTryGrounding => '改做着陆练习';

  @override
  String get wellStopAndClose => '停止并关闭';

  @override
  String get wellSafetyInfo => '安全信息';

  @override
  String get wellBreathStopInfo =>
      '保持呼吸轻柔，绝不要屏气。如果感到头晕、头重脚轻、呼吸急促、恐慌或更加难受，请停下来，正常呼吸。';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return '计时显示“$inCue”时吸气，显示“$outCue”时呼气。如果舒服的话，用鼻子呼吸。';
  }

  @override
  String get wellBreathHow => '圆圈变大时吸气，变小时呼气。如果舒服的话，用鼻子呼吸。';

  @override
  String get wellTranscript => '文字稿';

  @override
  String get wellSleepTimer => '睡眠定时';

  @override
  String get wellSleepTimerOff => '关闭 · 播放到结束';

  @override
  String wellPauseAfter(int minutes) {
    return '$minutes 分钟后暂停';
  }

  @override
  String get wellCloseSession => '关闭练习';

  @override
  String get wellCaptionsOn => '字幕已开启';

  @override
  String get wellCaptionsOff => '字幕已关闭';

  @override
  String get wellClosePlayer => '关闭播放器';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '睡眠定时，$minutes 分钟',
    );
    return '$_temp0';
  }

  @override
  String wellPoseOf(int current, int total) {
    return '第 $current 个体式，共 $total 个';
  }

  @override
  String wellStageOf(int current, int total) {
    return '第 $current 阶段，共 $total 阶段';
  }

  @override
  String wellSeated(String line) {
    return '坐姿：$line';
  }

  @override
  String get wellBack10 => '后退 10 秒';

  @override
  String get wellForward10 => '快进 10 秒';

  @override
  String get wellStandingVersion => '站姿版';

  @override
  String get wellChairVersion => '椅子版';

  @override
  String get wellNextPose => '下一个体式';

  @override
  String get wellBackgroundSound => '背景音';

  @override
  String get wellBackgroundSoundOn => '背景音已开启';

  @override
  String get wellBackgroundSoundOff => '背景音已关闭';

  @override
  String wellPlaybackSpeed(String speed) {
    return '播放速度 $speed';
  }

  @override
  String get wellSafetyWhenStop => '安全：何时停止';

  @override
  String get wellPainDizziness => '疼痛、头晕或难受？';

  @override
  String get wellStopAnyTime => '随时可以停止';

  @override
  String get wellHideTranscript => '隐藏文字稿';

  @override
  String wellVideoSemantic(String title) {
    return '$title视频';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return '$title视频，椅子版';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time，$title。$line';
  }

  @override
  String get wellRestWell => '好好休息';

  @override
  String get wellNicelyDone => '做得很好';

  @override
  String get wellAnyPracticeCounts => '任何练习都算数。';

  @override
  String get wellEverythingToday => '今天的计划都完成了。';

  @override
  String wellProgressToday(String done, String total) {
    return '今天已完成$total项中的$done项。';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': '零',
      '1': '一',
      '2': '两',
      '3': '三',
      '4': '四',
      '5': '五',
      '6': '六',
      '7': '七',
      '8': '八',
      'other': '$n',
    });
    return '$_temp0';
  }

  @override
  String wellDoneBody(String title, int minutes, String progress) {
    return '$title · $minutes 分钟。$progress';
  }

  @override
  String wellDoneBodyQuiet(String title, int minutes, String progress) {
    return '$title · $minutes 分钟。$progress今晚没有其他事要做了。';
  }

  @override
  String get wellStoppingFine => '停下来永远没关系';

  @override
  String wellPractisedFor(int minutes) {
    return '你练习了 $minutes 分钟。如果你愿意，这也算数。';
  }

  @override
  String get wellListeningIsPractice => '倾听自己的需要，本身就是练习的一部分。';

  @override
  String get wellCountItToday => '算作今天的练习';

  @override
  String get wellBackToToday => '返回今天';

  @override
  String get wellTalkWithCompanion => '和 AI 伙伴聊聊';

  @override
  String get wellFeedbackPrompt => '你的回答会影响我们接下来的推荐。';

  @override
  String get wellFeedbackHelpfulReply => '谢谢你。我们会推荐更多类似的内容。';

  @override
  String get wellFeedbackNotHelpfulReply => '谢谢你告诉我们。我们会少推荐它，并尝试一些不同的内容。';

  @override
  String get wellFeedbackUncomfortableReply =>
      '谢谢你告诉我们。我们不会再推荐这个练习。你永远不需要强忍不适。';

  @override
  String get wellGentlerOption => '更温和的选择';

  @override
  String get wellHowDidThatFeel => '感觉怎么样？';

  @override
  String get wellFeedbackNotSaved => '你的回答没有保存。请稍后再试。';

  @override
  String get wellWorseReply => '很抱歉它让情况变得更难了。我们不会再推荐它。如果这种感觉一直挥之不去，和人谈谈会有帮助。';

  @override
  String get wellTalkItThrough => '聊一聊';

  @override
  String get wellTalkItThroughSub => 'AI 伙伴 · 非临床医生';

  @override
  String get wellFindProfessional => '寻找专业人士';

  @override
  String get wellFindProfessionalSub => '本周有空的心理咨询师和心理学家';

  @override
  String get wellNeedHelpNow => '现在就需要帮助？';

  @override
  String get wellNeedHelpNowSub => '免费、即时的支持，随时可用';

  @override
  String get wellMettafyDisclaimer => 'Mettafy 帮助你照顾身心健康，但不提供诊断或治疗。';

  @override
  String get wellFeelNow => '你现在感觉怎么样？';

  @override
  String wellFeelBefore(String mood) {
    return '之前你说的是：$mood。';
  }

  @override
  String wellFeelUp(String before, String after) {
    return '从$before到$after。';
  }

  @override
  String get wellFeelUpBody => '今天这几分钟带来了变化。这份收获属于你。';

  @override
  String get wellFeelSame => '你的状态很平稳。无论感受如何，花这点时间都是有意义的。';

  @override
  String get wellFeelLow => '谢谢你的坦诚。有些日子很沉重，你不必独自承受。';

  @override
  String get wellFeelThanks => '谢谢。这能帮 Mettafy 了解什么对你有用。';

  @override
  String get wellNewStar => '你的星空里多了一颗新星';
}
