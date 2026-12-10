// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class L10nRu extends L10n {
  L10nRu([String locale = 'ru']) : super(locale);

  @override
  String get accountRestoreTitle => 'Восстановить аккаунт?';

  @override
  String get accountRestoreBody =>
      'Этот аккаунт был удалён. Всё, что в нём было, надёжно сохранено и может вернуться прямо сейчас — таким, каким вы его оставили.';

  @override
  String get accountRestoreAction => 'Восстановить мой аккаунт';

  @override
  String get accountRestoreNotNow => 'Не сейчас';

  @override
  String get accountRestoreDeclined =>
      'Ваш аккаунт останется удалённым. Чтобы удалить его навсегда, свяжитесь с нами.';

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
  String get assessScaleOftenNotAtAll => 'Совсем нет';

  @override
  String get assessScaleOftenRarely => 'Редко';

  @override
  String get assessScaleOftenSometimes => 'Иногда';

  @override
  String get assessScaleOftenOften => 'Часто';

  @override
  String get assessScaleOftenMostOfTheTime => 'Почти всё время';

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
      'Настроение задаёт тон большинству дней. Вопросы и о хороших, и о более трудных моментах вместе дают более честную картину, чем каждый по отдельности.';

  @override
  String get assessWbWhySleep =>
      'Сон влияет на энергию, настроение и концентрацию. Ваши ответы помогают нам предложить подходящие занятия для расслабления перед сном.';

  @override
  String get assessWbWhyStress =>
      'Стресс, который не отпускает, обычно сказывается на сне и настроении. Это помогает понять, не накапливается ли он.';

  @override
  String get assessWbWhyConnection =>
      'Чувство связи с другими людьми — одна из самых надёжных опор благополучия.';

  @override
  String get assessInsWellbeingTitle => 'Проверка благополучия';

  @override
  String get assessStemTwoWeeks => 'За последние две недели';

  @override
  String get assessInsWellbeingSummary =>
      'Общий взгляд на четыре повседневные области: настроение, сон, стресс и связь с людьми. Показывает, что идёт хорошо, а чему стоит уделить внимание, с предложениями для каждой области.';

  @override
  String get assessInsWellbeingConcern =>
      'что-то в одной или нескольких областях';

  @override
  String get assessInsWellbeingWhy =>
      'Эта проверка охватывает повседневные области, чтобы ваш план был сосредоточен на том, что сейчас важнее всего для вас.';

  @override
  String get assessWbQ1 => 'Как часто у вас было бодрое и хорошее настроение?';

  @override
  String get assessWbQ2 =>
      'Как часто вам было грустно, безрадостно или тоскливо?';

  @override
  String get assessWbQ3 =>
      'Как часто вам нравилось то, чем вы обычно любите заниматься?';

  @override
  String get assessWbQ4 => 'Как часто вы с надеждой смотрели на ближайшие дни?';

  @override
  String get assessWbQ5 => 'Как часто вы просыпались отдохнувшими?';

  @override
  String get assessWbQ6 =>
      'Как часто вам было трудно заснуть или спать без пробуждений?';

  @override
  String get assessWbQ7 => 'Как часто днём вас клонило в сон или не было сил?';

  @override
  String get assessWbQ8 =>
      'Как часто вы ложились спать примерно в одно и то же время?';

  @override
  String get assessWbQ9 =>
      'Как часто вы чувствовали напряжение или не могли отключиться?';

  @override
  String get assessWbQ10 =>
      'Как часто вам казалось, что вы справляетесь с тем, что требовал день?';

  @override
  String get assessWbQ11 =>
      'Как часто вы чувствовали раздражительность или вспыльчивость?';

  @override
  String get assessWbQ12 =>
      'Как часто у вас было время, которое принадлежало только вам?';

  @override
  String get assessWbQ13 =>
      'Как часто вы чувствовали близость с окружающими людьми?';

  @override
  String get assessWbQ14 =>
      'Как часто вы чувствовали себя одиноко или в стороне от других?';

  @override
  String get assessWbQ15 =>
      'Как часто у вас был человек, с которым можно поговорить, когда это было нужно?';

  @override
  String get assessWbQ16 =>
      'Как часто вам хотелось побыть в одиночестве больше обычного?';

  @override
  String get assessInsPhq9Title => 'Проверка настроения';

  @override
  String get assessInsPhq9Summary =>
      'Показывает, как часто подавленное настроение, усталость и потеря интереса мешали вам. Даёт диапазон с пояснением и предложения, что делать дальше.';

  @override
  String get assessInsPhq9Concern => 'подавленное настроение';

  @override
  String get assessInsPhq9Why =>
      'Эти вопросы входят в широко используемый скрининг настроения. Вместе они показывают, насколько подавленное настроение влияет на повседневную жизнь.';

  @override
  String get assessInsPhq9Topic1 => 'Интерес или удовольствие от занятий';

  @override
  String get assessInsPhq9Topic2 => 'Подавленность или безнадёжность';

  @override
  String get assessInsPhq9Topic3 => 'Сон: слишком мало или слишком много';

  @override
  String get assessInsPhq9Topic4 => 'Усталость или нехватка энергии';

  @override
  String get assessInsPhq9Topic5 =>
      'Аппетит: слишком слабый или слишком сильный';

  @override
  String get assessInsPhq9Topic6 => 'Как вы относились к себе';

  @override
  String get assessInsPhq9Topic7 => 'Концентрация на повседневных делах';

  @override
  String get assessInsPhq9Topic8 =>
      'Замедленные движения или речь либо беспокойство';

  @override
  String get assessInsPhq9Topic9 =>
      'Мысли о том, что лучше бы вас не было, или о том, чтобы навредить себе';

  @override
  String get assessInsGad7Title => 'Проверка тревожности';

  @override
  String get assessInsGad7Summary =>
      'Показывает, как часто беспокойство, нервозность и напряжение мешали вам. Даёт диапазон с пояснением и предложения, что делать дальше.';

  @override
  String get assessInsGad7Concern => 'тревожность';

  @override
  String get assessInsGad7Why =>
      'Эти вопросы входят в широко используемый скрининг тревожности. Они показывают, насколько беспокойство влияет на повседневную жизнь.';

  @override
  String get assessInsGad7Topic1 => 'Нервозность или напряжение';

  @override
  String get assessInsGad7Topic2 =>
      'Способность остановить беспокойство или управлять им';

  @override
  String get assessInsGad7Topic3 => 'Беспокойство о множестве разных вещей';

  @override
  String get assessInsGad7Topic4 => 'Трудности с расслаблением';

  @override
  String get assessInsGad7Topic5 =>
      'Такое беспокойство, что трудно усидеть на месте';

  @override
  String get assessInsGad7Topic6 => 'Лёгкая раздражительность';

  @override
  String get assessInsGad7Topic7 =>
      'Ощущение, что может случиться что-то ужасное';

  @override
  String get assessInsPss10Title => 'Проверка стресса';

  @override
  String get assessStemLastMonth => 'За последний месяц';

  @override
  String get assessInsPss10Summary =>
      'Показывает, насколько непредсказуемой, неподконтрольной и перегруженной в последнее время ощущалась жизнь. Измеряет воспринимаемый стресс, а не болезнь.';

  @override
  String get assessInsPss10Concern => 'стресс';

  @override
  String get assessInsPss10Why =>
      'Эти вопросы измеряют, насколько напряжённой вам казалась жизнь, — это не то же самое, что количество событий.';

  @override
  String get assessInsPss10Topic1 => 'Расстройство из-за чего-то неожиданного';

  @override
  String get assessInsPss10Topic2 =>
      'Ощущение, что не можете влиять на важные вещи';

  @override
  String get assessInsPss10Topic3 => 'Нервозность и стресс';

  @override
  String get assessInsPss10Topic4 => 'Уверенность в решении личных проблем';

  @override
  String get assessInsPss10Topic5 => 'Ощущение, что всё идёт так, как хочется';

  @override
  String get assessInsPss10Topic6 => 'Ощущение, что не справляетесь со всем';

  @override
  String get assessInsPss10Topic7 => 'Способность справляться с раздражением';

  @override
  String get assessInsPss10Topic8 => 'Ощущение, что всё под контролем';

  @override
  String get assessInsPss10Topic9 => 'Злость из-за того, что от вас не зависит';

  @override
  String get assessInsPss10Topic10 =>
      'Трудности, которые накапливаются слишком сильно';

  @override
  String get assessInsIsiTitle => 'Проверка сна';

  @override
  String get assessInsIsiSummary =>
      'Показывает, как вы засыпаете, спите без пробуждений, не просыпаетесь ли слишком рано и как сон влияет на ваши дни. Даёт диапазон и предложения для более спокойных ночей.';

  @override
  String get assessInsIsiConcern => 'плохой сон';

  @override
  String get assessInsIsiWhy =>
      'Эти вопросы входят в широко используемый скрининг сна. Они показывают, насколько сон влияет на ваши дни.';

  @override
  String get assessInsIsiTopic1 => 'Трудности с засыпанием';

  @override
  String get assessInsIsiTopic2 => 'Трудности с непрерывным сном';

  @override
  String get assessInsIsiTopic3 => 'Слишком раннее пробуждение';

  @override
  String get assessInsIsiTopic4 => 'Удовлетворённость нынешним сном';

  @override
  String get assessInsIsiTopic5 => 'Насколько проблемы со сном заметны другим';

  @override
  String get assessInsIsiTopic6 => 'Беспокойство или переживания из-за сна';

  @override
  String get assessInsIsiTopic7 => 'Как сон влияет на ваши повседневные дела';

  @override
  String get assessInsBrsTitle => 'Проверка жизнестойкости';

  @override
  String get assessStemInGeneral => 'Если думать о себе в целом';

  @override
  String get assessInsBrsSummary =>
      'Показывает, как вы обычно восстанавливаетесь после трудных периодов. Описывает силу, которую можно развивать, а не слабость.';

  @override
  String get assessInsBrsConcern =>
      'трудность с восстановлением после тяжёлых периодов';

  @override
  String get assessInsBrsWhy =>
      'Понимание того, как вы обычно восстанавливаетесь после неудач, помогает нам предлагать практики, которые опираются на то, что уже работает.';

  @override
  String get assessInsBrsTopic1 =>
      'Быстрое восстановление после трудных времён';

  @override
  String get assessInsBrsTopic2 =>
      'Трудности с тем, чтобы пережить стрессовые события';

  @override
  String get assessInsBrsTopic3 => 'Восстановление после стрессового события';

  @override
  String get assessInsBrsTopic4 =>
      'Трудно прийти в себя, когда случается что-то плохое';

  @override
  String get assessInsBrsTopic5 => 'Как вы проходите через трудные времена';

  @override
  String get assessInsBrsTopic6 => 'Долгое восстановление после неудач';

  @override
  String get assessInsUcla3Title => 'Проверка одиночества';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary =>
      'Три коротких вопроса о чувстве связи с другими. Одиночество встречается часто, и оно может меняться.';

  @override
  String get assessInsUcla3Concern => 'чувство оторванности от других';

  @override
  String get assessInsUcla3Why =>
      'Чувство оторванности влияет на сон, настроение и стресс. Трёх вопросов достаточно, чтобы понять, стоит ли уделить этому внимание.';

  @override
  String get assessInsUcla3Topic1 => 'Нехватка общения';

  @override
  String get assessInsUcla3Topic2 => 'Ощущение, что вас не включают';

  @override
  String get assessInsUcla3Topic3 => 'Ощущение изоляции от других';

  @override
  String get assessInsWho5Title => 'Индекс благополучия';

  @override
  String get assessInsWho5ShortTitle => 'Индекс благополучия';

  @override
  String get assessInsWho5Summary =>
      'Пять коротких вопросов о позитивном благополучии: настроение, спокойствие, энергия, отдых и интерес. Чем выше ответы, тем лучше благополучие.';

  @override
  String get assessInsWho5Concern => 'низкий уровень благополучия';

  @override
  String get assessInsWho5Why =>
      'Это короткий и широко используемый показатель позитивного благополучия.';

  @override
  String get assessInsWho5Topic1 => 'Бодрое и хорошее настроение';

  @override
  String get assessInsWho5Topic2 => 'Спокойствие и расслабленность';

  @override
  String get assessInsWho5Topic3 => 'Активность и бодрость';

  @override
  String get assessInsWho5Topic4 => 'Бодрое пробуждение с ощущением отдыха';

  @override
  String get assessInsWho5Topic5 =>
      'Повседневная жизнь, наполненная интересным';

  @override
  String get assessInsAsrsTitle => 'Проверка внимания';

  @override
  String get assessInsAsrsSummary =>
      'Показывает, как обстоят дела с вниманием и беспокойством в повседневной жизни.';

  @override
  String get assessInsAsrsConcern => 'рассеянность внимания';

  @override
  String get assessInsPcptsd5Title => 'Проверка последствий травмы';

  @override
  String get assessInsPcptsd5Summary =>
      'Показывает, как трудный опыт из прошлого может до сих пор влиять на вас.';

  @override
  String get assessInsPcptsd5Concern => 'трудный прошлый опыт';

  @override
  String get assessInsMdqTitle => 'Проверка перепадов настроения';

  @override
  String get assessInsMdqSummary =>
      'Показывает периоды необычно высокой энергии или приподнятого настроения.';

  @override
  String get assessInsMdqConcern => 'нестабильность настроения';

  @override
  String get assessAreaWellbeing => 'Благополучие';

  @override
  String get assessAreaMood => 'Настроение';

  @override
  String get assessAreaAnxiety => 'Тревожность';

  @override
  String get assessAreaStress => 'Стресс';

  @override
  String get assessAreaSleep => 'Сон';

  @override
  String get assessAreaResilience => 'Жизнестойкость';

  @override
  String get assessAreaLoneliness => 'Одиночество';

  @override
  String get assessAreaFocused => 'Углублённые';

  @override
  String get assessDomainMood => 'Настроение';

  @override
  String get assessDomainSleep => 'Сон';

  @override
  String get assessDomainStress => 'Стресс';

  @override
  String get assessDomainConnection => 'Связь с людьми';

  @override
  String get assessTimeframeTwoWeeks => 'Последние две недели';

  @override
  String get assessTimeframeMonth => 'Последний месяц';

  @override
  String get assessTimeframeSixMonths => 'Последние полгода';

  @override
  String get assessTimeframeGeneral => 'В целом';

  @override
  String get assessTimeframeEver => 'Когда-либо';

  @override
  String get assessBandTypical => 'Обычный';

  @override
  String get assessBandSomewhatElevated => 'Немного повышенный';

  @override
  String get assessBandElevated => 'Повышенный';

  @override
  String get assessBandTypicalLower => 'обычный';

  @override
  String get assessBandSomewhatElevatedLower => 'немного повышенный';

  @override
  String get assessBandElevatedLower => 'повышенный';

  @override
  String assessBandSentence(String band) {
    return 'Ваш результат — в части диапазона «$band»';
  }

  @override
  String get assessWhenTwoWeeks => 'последние две недели';

  @override
  String get assessWhenMonth => 'последний месяц';

  @override
  String get assessWhenGeneral => 'в целом';

  @override
  String assessNotDiagnosisNote(String when) {
    return 'Это результат скрининга, а не диагноз. Он отражает ваши ответы (период: $when) и может измениться.';
  }

  @override
  String get assessStepTalkTitle => 'Обсудить';

  @override
  String get assessStepTalkDetail => 'С ИИ-собеседником, прямо сейчас';

  @override
  String get assessStepProTitle => 'Подумайте о разговоре со специалистом';

  @override
  String get assessStepProDetail =>
      'Посмотрите, у кого есть время на этой неделе';

  @override
  String get assessStepRemindTitle => 'Пройти снова через две недели';

  @override
  String get assessStepRemindDetail => 'Мы напомним один раз, ненавязчиво';

  @override
  String get assessStepGentlerTitle => 'Более мягкий распорядок на этой неделе';

  @override
  String get assessStepGentlerDetail =>
      'Сеансы покороче, для дней с низкой энергией';

  @override
  String get assessStepRoutineTitle => 'Продолжайте свой распорядок';

  @override
  String get assessStepRoutineReady => 'Ваш план на сегодня готов';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return 'Сегодня: готово $done из $total';
  }

  @override
  String get assessIncompleteHeadline => 'Эта проверка ещё не завершена';

  @override
  String assessIncompleteBody(int answered, int total) {
    return 'Вы ответили на $answered из $total вопросов. Мы не показываем результат по неполным ответам, потому что он может ввести в заблуждение.';
  }

  @override
  String get assessIncompleteNextLabel => 'Что можно сделать';

  @override
  String assessResumeFromQuestion(int number) {
    return 'Продолжить с вопроса $number';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось около $count минуты',
      many: 'Осталось около $count минут',
      few: 'Осталось около $count минут',
      one: 'Осталось около $count минуты',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => 'Начать заново';

  @override
  String get assessStartAgainFresh => 'Начать с первого вопроса';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалит $count сохранённого ответа',
      many: 'Удалит $count сохранённых ответов',
      few: 'Удалит $count сохранённых ответа',
      one: 'Удалит $count сохранённый ответ',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline => 'Ваши ответы в обычном диапазоне';

  @override
  String get assessTypicalBody =>
      'По сравнению с большинством людей, проходящих эту проверку, ваши ответы сейчас не указывают на какую-то особую проблему. Если что-то изменится, можно пройти её снова в любое время.';

  @override
  String get assessNextKeepGoing => 'Так держать';

  @override
  String get assessMildHeadline => 'Ваши ответы в немного повышенном диапазоне';

  @override
  String assessMildBody(String concern, String when) {
    return 'Судя по некоторым ответам, $concern временами мешает вам (период: $when). Стоит понаблюдать за этим, и небольшие изменения часто помогают. Скрининг не может сказать, почему так.';
  }

  @override
  String get assessNextWhatYouCanDo => 'Что можно сделать дальше';

  @override
  String get assessElevatedHeadline => 'Ваши ответы в повышенном диапазоне';

  @override
  String assessElevatedBody(String concern, String when) {
    return 'Судя по ряду ответов, $concern мешает вам (период: $when). На это стоит обратить внимание, и такое случается часто. Скрининг не может сказать, почему так.';
  }

  @override
  String get assessReviewHeadline => 'Рекомендуется консультация специалиста';

  @override
  String get assessReviewBody =>
      'Судя по некоторым ответам, было бы полезно в ближайшее время поговорить с квалифицированным специалистом. Это не диагноз. Это повод нормально поговорить с человеком, который умеет помогать.';

  @override
  String get assessNextMeantime => 'А пока';

  @override
  String get assessStepBreathingResetTitle =>
      'Дыхательная перезагрузка на три минуты';

  @override
  String get assessStepBreathingResetDetail => 'Прямо сейчас';

  @override
  String get assessStepSleepTitle => 'Поддержка сна';

  @override
  String get assessStepSleepDetail =>
      'Аудио для расслабления и мягкие ритуалы перед сном';

  @override
  String get assessStepStressTitle => 'Дыхание от стресса';

  @override
  String get assessStepStressDetail =>
      'Короткие практики, которые помогают отключиться';

  @override
  String get assessStepTakeMoodCheck => 'Пройти проверку настроения';

  @override
  String get assessStepTakeSleepCheck => 'Пройти проверку сна';

  @override
  String get assessStepTakeStressCheck => 'Пройти проверку стресса';

  @override
  String get assessStepTakeLonelinessCheck => 'Пройти проверку одиночества';

  @override
  String assessStepTakeCheckWhy(String area) {
    return 'Предложено, потому что выделилась область «$area»';
  }

  @override
  String get assessAreasReviewBody =>
      'Выделяются сразу несколько областей. Квалифицированный специалист поможет в этом разобраться. Это не диагноз. Это повод нормально поговорить с человеком, который умеет помогать.';

  @override
  String get assessAreasTypicalBody =>
      'По настроению, сну, стрессу и связи с людьми ваши ответы сейчас не указывают на какую-то особую проблему. Если что-то изменится, можно пройти проверку снова в любое время.';

  @override
  String get assessAreasOneHeadline =>
      'Большинство областей в обычном диапазоне';

  @override
  String assessAreasOneBody(String area) {
    return 'Выделяется область «$area» — ей стоит уделить внимание. Скрининг не может сказать, почему так, и подобное часто меняется.';
  }

  @override
  String get assessAreasSomeHeadline =>
      'Нескольким областям не помешает внимание';

  @override
  String assessAreasSomeBody(String areas) {
    return 'Выделяются: $areas. Это часто бывает, и небольшие изменения в одной области нередко помогают и другим. Скрининг не может сказать, почему так.';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first и $last';
  }

  @override
  String get assessListSeparator => ', ';

  @override
  String get assessBadgeCompleted => 'Пройдено';

  @override
  String get assessBadgeIncomplete => 'Не завершено';

  @override
  String get assessBadgeReview => 'Рекомендована консультация';

  @override
  String get assessErrorOffline =>
      'Нет подключения к интернету или сервер недоступен.';

  @override
  String get assessErrorNoSession => 'Эта проверка больше не активна.';

  @override
  String get assessToday => 'Сегодня';

  @override
  String get assessYesterday => 'Вчера';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня назад',
      many: '$count дней назад',
      few: '$count дня назад',
      one: '$count день назад',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count недели назад',
      many: '$count недель назад',
      few: '$count недели назад',
      one: '$count неделю назад',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count месяца назад',
      many: '$count месяцев назад',
      few: '$count месяца назад',
      one: '$count месяц назад',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count вопроса',
      many: '$count вопросов',
      few: '$count вопроса',
      one: '$count вопрос',
    );
    return '$_temp0 · $minutes мин';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count вопроса',
      many: '$count вопросов',
      few: '$count вопроса',
      one: '$count вопрос',
    );
    return '$_temp0 · около $minutes мин';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count вопроса',
      many: '$count вопросов',
      few: '$count вопроса',
      one: '$count вопрос',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => 'В процессе';

  @override
  String get assessStatusNotStarted => 'Не начато';

  @override
  String get assessNotDiagnosisShort => 'Результат скрининга, а не диагноз.';

  @override
  String get assessOfflineTitle => 'Нет подключения';

  @override
  String get assessOfflineBody =>
      'Ваши ответы сохранены на этом устройстве и синхронизируются, когда подключение восстановится.';

  @override
  String get assessRetry => 'Повторить';

  @override
  String assessAnsweredOf(int done, int total) {
    return 'Отвечено $done из $total';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return 'Отвечено $done из $total · ответы сохраняются 7 дней';
  }

  @override
  String get assessResume => 'Продолжить';

  @override
  String assessResumeCheck(String check) {
    return 'Продолжить: $check';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return 'Предложено: $check. $reason';
  }

  @override
  String get assessSuggestedNext => 'СЛЕДУЮЩИЙ ШАГ';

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
      'Скрининги внимания, последствий травмы и другие углублённые проверки открываются после первого разговора со специалистом.';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area: недостаточно ответов для вывода';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area: $band';
  }

  @override
  String get assessDomainNotEnough => 'Недостаточно ответов';

  @override
  String get assessScreeningResultEyebrow => 'РЕЗУЛЬТАТ СКРИНИНГА';

  @override
  String get assessReviewCardTitle =>
      'Поговорите со специалистом в ближайшее время';

  @override
  String get assessReviewCardBody =>
      'При записи можно поделиться этим результатом, чтобы не объяснять всё с самого начала.';

  @override
  String get assessFindProfessional => 'Найти специалиста';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return 'Если вы сейчас чувствуете себя в опасности, обратитесь в местные экстренные службы (112) или в $crisisLine.';
  }

  @override
  String get assessGetHelpNow => 'Получить помощь';

  @override
  String get assessRemindToast => 'Мы напомним один раз, через две недели';

  @override
  String get assessStartAgainTitle => 'Начать заново?';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ваши $count сохранённого ответа будут удалены. Это нельзя отменить.',
      many:
          'Ваши $count сохранённых ответов будут удалены. Это нельзя отменить.',
      few: 'Ваши $count сохранённых ответа будут удалены. Это нельзя отменить.',
      one: 'Ваш $count сохранённый ответ будет удалён. Это нельзя отменить.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => 'Сохранить мои ответы';

  @override
  String assessSharedWith(String name) {
    return 'Доступ открыт: $name';
  }

  @override
  String get assessSharedBody =>
      'Специалист видит этот результат, его дату и версию. Но не ваши исходные ответы.';

  @override
  String get assessStop => 'Закрыть';

  @override
  String get assessStopSharing => 'Закрыть доступ';

  @override
  String get assessSharingStopped => 'Доступ закрыт';

  @override
  String get assessHowWorkedOut => 'Как это рассчитывается';

  @override
  String get assessHowWorkedOutBody =>
      'У каждого ответа есть фиксированное значение. Мы складываем их по проверенным правилам подсчёта, никогда не с помощью ИИ, и относим сумму к одному из трёх диапазонов. Одинаковые ответы всегда дают одинаковый результат.';

  @override
  String get assessHowCheck => 'Проверка';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check ($code)';
  }

  @override
  String get assessHowInstrumentVersion => 'Версия инструмента';

  @override
  String get assessHowScoringVersion => 'Версия подсчёта';

  @override
  String get assessHowWordingVersion => 'Версия формулировок';

  @override
  String get assessHowYourTotal => 'Ваша сумма';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score (возможно от $min до $max)';
  }

  @override
  String get assessHowYourScore => 'Ваш результат';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return 'Среднее $score (возможно от $min до $max)';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent% (сумма $score из $max)';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return 'Выполнено $score из $max критериев скрининга';
  }

  @override
  String get assessHowSource => 'Источник';

  @override
  String get assessHowSkipped => 'Пропущено';

  @override
  String get assessHowCompleted => 'Пройдено';

  @override
  String get assessHowWorkedOutNote =>
      'Сама по себе сумма никогда не используется для постановки диагноза или выбора лечения. Это может сделать только квалифицированный специалист после полноценного разговора.';

  @override
  String get assessShareTitle => 'Поделиться или скачать';

  @override
  String assessShareWith(String name) {
    return 'Поделиться: $name';
  }

  @override
  String get assessYourProfessional => 'ваш специалист';

  @override
  String get assessShareBeforeConsultation =>
      'Перед вашей следующей консультацией';

  @override
  String assessShareAgreeSemantic(String name) {
    return 'Я даю согласие поделиться этим результатом, его датой и версией со специалистом: $name';
  }

  @override
  String assessShareAgree(String name) {
    return 'Я даю согласие поделиться этим результатом, его датой и версией со специалистом: $name. Я могу закрыть доступ в любой момент.';
  }

  @override
  String get assessShareResult => 'Поделиться результатом';

  @override
  String assessShareAlready(String name) {
    return 'Доступ к этому результату открыт: $name.';
  }

  @override
  String get assessDownloadSummary => 'Скачать сводку (PDF)';

  @override
  String get assessSummarySaved => 'Сводка сохранена в загрузки';

  @override
  String get assessShareNote =>
      'Ваши исходные ответы никогда не передаются. Сводка содержит проверку, дату, версию и диапазон, а также примечание о скрининге.';

  @override
  String get assessWhyTitle => 'Почему мы об этом спрашиваем';

  @override
  String assessWhyTopic(String topic) {
    return 'Этот вопрос о следующем: $topic.';
  }

  @override
  String get assessWhyPrivacy =>
      'Ваши ответы видны только вам, если вы сами не решите ими поделиться. Можно сделать паузу в любой момент.';

  @override
  String get assessGotIt => 'Понятно';

  @override
  String get assessLockedTitle => 'Пока это вам недоступно';

  @override
  String get assessLockedBody =>
      'Углублённые скрининги открываются после первого разговора со специалистом, чтобы было кому разобрать результат вместе с вами.';

  @override
  String get assessBackToAssessments => 'Назад к тестам';

  @override
  String get assessNotFoundTitle => 'Не удалось найти эту проверку';

  @override
  String get assessNotFoundBody =>
      'Возможно, её переименовали или убрали. Ваши сохранённые ответы и результаты в безопасности.';

  @override
  String get assessFirstResult => 'Ваш первый результат по этой проверке.';

  @override
  String assessLastTime(String date, String band) {
    return 'В прошлый раз, $date: $band.';
  }

  @override
  String get assessHistoryLink => 'История';

  @override
  String get assessConsentScreening =>
      'Я понимаю, что это скрининг, а не диагноз';

  @override
  String get assessConsentRequired => 'Нужно, чтобы продолжить';

  @override
  String get assessConsentProcess =>
      'Обработать мои ответы, чтобы показать результат';

  @override
  String assessConsentShare(String name) {
    return 'Поделиться этим результатом: $name';
  }

  @override
  String get assessConsentShareDetail =>
      'Необязательно · перед вашей следующей консультацией';

  @override
  String get assessScreeningEyebrow => 'СКРИНИНГ';

  @override
  String assessAboutMinutes(int minutes) {
    return 'Около $minutes мин';
  }

  @override
  String get assessSkipAnyQuestion => 'Любой вопрос можно пропустить';

  @override
  String get assessBoundaryNote =>
      'Результат скрининга — не диагноз. Ставить диагноз и назначать лечение может только квалифицированный специалист.';

  @override
  String get assessExpectPrivate =>
      'Видно только вам. Никто не видит ваши ответы, если вы сами не решите поделиться результатом.';

  @override
  String get assessExpectPause =>
      'Пауза в любой момент. Ответы сохраняются на 7 дней, на любом устройстве.';

  @override
  String get assessExpectOnScreen =>
      'Результат появляется на экране и никогда — в уведомлении.';

  @override
  String get assessBeforeYouStart => 'Перед началом';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title. $detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return 'Вопросы взяты из $code, используются по лицензии и проверены нашей клинической командой.';
  }

  @override
  String get assessSourceOwn =>
      'Вопросы написаны простым языком клинической командой Mettafy.';

  @override
  String get assessStartCheck => 'Начать проверку';

  @override
  String get assessTickToContinue =>
      'Отметьте первые два пункта, чтобы продолжить.';

  @override
  String get assessHistoryNote =>
      'Результаты сравниваются только с вашими собственными прошлыми результатами по той же проверке. Любой из них можно удалить.';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · версия $version';
  }

  @override
  String get assessDeleteTitle => 'Удалить этот результат?';

  @override
  String assessDeleteBody(String check, String date) {
    return 'Результат «$check» от $date будет удалён из вашей истории и из всего, чем вы поделились. Это нельзя отменить.';
  }

  @override
  String get assessKeepIt => 'Оставить';

  @override
  String get assessDelete => 'Удалить';

  @override
  String get assessResultDeleted => 'Результат удалён';

  @override
  String get assessFilterAll => 'Все';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge. Нажмите и удерживайте, чтобы удалить.';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return 'Удалить «$check» от $date';
  }

  @override
  String get assessNoResultsTitle => 'Результатов пока нет';

  @override
  String get assessNoResultsBody =>
      'После первой проверки результаты появятся здесь, и вы сможете видеть, как всё меняется со временем.';

  @override
  String get assessTakeWellbeingCheck => 'Пройти проверку благополучия';

  @override
  String assessNoResultYetBody(String check) {
    return 'Когда вы впервые пройдёте «$check», результат появится здесь, и вы сможете видеть, как всё меняется со временем.';
  }

  @override
  String assessTakeCheck(String check) {
    return 'Пройти: $check';
  }

  @override
  String get assessNewerInProgress => 'Идёт более новая проверка';

  @override
  String assessQuestionOf(int number, int total) {
    return 'Вопрос $number из $total';
  }

  @override
  String get assessPause => 'Пауза';

  @override
  String assessQuestionAbout(String topic) {
    return 'Тема: $topic';
  }

  @override
  String get assessAnswerGroup => 'Ответ';

  @override
  String get assessSkipQuestion => 'Пропустить вопрос';

  @override
  String get assessWhyAsked => 'Почему меня об этом спрашивают?';

  @override
  String get assessPreviousQuestion => 'Предыдущий вопрос';

  @override
  String get assessPauseTitle => 'Сделать паузу?';

  @override
  String get assessPauseNothingSaved =>
      'Пока ничего не сохранено. Начать можно в любой момент.';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ваши $count ответа сохранены на 7 дней. Продолжить с вопроса $question можно на любом устройстве.',
      many:
          'Ваши $count ответов сохранены на 7 дней. Продолжить с вопроса $question можно на любом устройстве.',
      few:
          'Ваши $count ответа сохранены на 7 дней. Продолжить с вопроса $question можно на любом устройстве.',
      one:
          'Ваш $count ответ сохранён на 7 дней. Продолжить с вопроса $question можно на любом устройстве.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => 'Продолжить';

  @override
  String get assessLeave => 'Выйти';

  @override
  String get assessSaveAndExit => 'Сохранить и выйти';

  @override
  String get assessDiscardAnswers => 'Удалить мои ответы';

  @override
  String get assessExpiredTitle =>
      'Вы вышли из аккаунта ради конфиденциальности';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Вас долго не было. Ваши $count ответа сохранены, и вы сразу вернётесь к вопросу $question.',
      many:
          'Вас долго не было. Ваши $count ответов сохранены, и вы сразу вернётесь к вопросу $question.',
      few:
          'Вас долго не было. Ваши $count ответа сохранены, и вы сразу вернётесь к вопросу $question.',
      one:
          'Вас долго не было. Ваш $count ответ сохранён, и вы сразу вернётесь к вопросу $question.',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => 'Войти снова';

  @override
  String get assessNotNow => 'Не сейчас';

  @override
  String get assessSafetyTitle => 'Спасибо, что поделились';

  @override
  String get assessSafetyBody =>
      'В одном из ответов вы сказали, что у вас были мысли о том, чтобы вас не стало, или о том, чтобы навредить себе. Это тяжёлая ноша, и не нужно нести её в одиночку. Разговор с кем-то может помочь — прямо сейчас.';

  @override
  String get assessSafetyTalkNow => 'Поговорить с кем-то сейчас';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return 'Бесплатно и конфиденциально · $crisisLine';
  }

  @override
  String get assessSafetyBookPro => 'Записаться к специалисту';

  @override
  String get assessSafetyDanger =>
      'Если вам угрожает непосредственная опасность, обратитесь в местные экстренные службы (112).';

  @override
  String get assessSafetyPrivacy =>
      'Ваш ответ остаётся в этой проверке, чтобы результат мог подсказать правильный следующий шаг. Он не передаётся без вашего решения.';

  @override
  String get assessSafetyGetSupport => 'Получить поддержку сейчас';

  @override
  String get assessSafetyContinue => 'Продолжить проверку';

  @override
  String get assessProcessingLabel => 'Рассчитываем результат';

  @override
  String get assessProcessingOfflineTitle => 'Ваши ответы сохранены';

  @override
  String get assessProcessingTitle => 'Смотрим ваши ответы';

  @override
  String get assessProcessingOfflineBody =>
      'Нет подключения. Мы рассчитаем результат, как только подключение восстановится. Он появится здесь и никогда — в уведомлении.';

  @override
  String get assessProcessingBody =>
      'Несколько секунд. Результат появится здесь и никогда — в уведомлении.';

  @override
  String get assessTryAgain => 'Попробовать снова';

  @override
  String get assessShowResult => 'Показать результат';

  @override
  String get assessPreviewTitle => 'Превью состояний тестов';

  @override
  String get assessPreviewTypical => 'Результат · обычный диапазон';

  @override
  String get assessPreviewMild => 'Результат · немного повышенный';

  @override
  String get assessPreviewElevated => 'Результат · повышенный';

  @override
  String get assessPreviewIncomplete => 'Результат · не завершено';

  @override
  String get assessPreviewReview => 'Результат · консультация специалиста';

  @override
  String get assessPreviewSafety => 'Вопрос · реакция безопасности';

  @override
  String get assessPreviewSafetyDetail => 'Поддерживающий экран';

  @override
  String get assessPreviewExpired => 'Вопрос · сеанс истёк';

  @override
  String get assessPreviewProcessing => 'Обработка';

  @override
  String get assessPreviewLocked => 'Углублённый скрининг · заблокирован';

  @override
  String get assessPreviewLockedDetail => 'Доступ запрещён';

  @override
  String get assessCentreIntro =>
      'Короткие скрининги, которые показывают, где вы сегодня. Они никогда не являются диагнозом.';

  @override
  String get assessByArea => 'ПО ОБЛАСТЯМ';

  @override
  String get assessTitle => 'Тесты';

  @override
  String get assessHistoryTitle => 'История тестов';

  @override
  String assessSavedToast(int question) {
    return 'Сохранено. Продолжить с вопроса $question можно в любое время.';
  }

  @override
  String get assessLeaveTitle => 'Выйти без сохранения?';

  @override
  String get assessLeaveBody =>
      'Ваши ответы в этой проверке будут удалены. Это нельзя отменить.';

  @override
  String get assessDiscardAndLeave => 'Удалить и выйти';

  @override
  String assessSignedInToast(int question) {
    return 'Вы вошли. Вы снова на вопросе $question.';
  }

  @override
  String get assessSeeMyResult => 'Мой результат';

  @override
  String get assessNext => 'Далее';

  @override
  String get assessByAreaHeader => 'По областям';

  @override
  String get assessAssessments => 'Тесты';

  @override
  String get assessLatestResults => 'Последние результаты';

  @override
  String get assessSeeAll => 'Все';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge';
  }

  @override
  String get assessBoundaryTitle => 'Скрининг, а не диагноз';

  @override
  String get assessBoundaryScoring =>
      'Результаты рассчитываются по фиксированным проверенным правилам, никогда не с помощью ИИ, и сравниваются только с вашими собственными прошлыми результатами.';

  @override
  String get assessFocusedScreenings => 'Углублённые скрининги';

  @override
  String get assessAfterFirstConversation => 'После первого разговора';

  @override
  String get assessTakeItAgain => 'Пройти снова';

  @override
  String get assessHistoryVersionsNote =>
      'Результат скрининга, а не диагноз. Версии показывают, какие утверждённые формулировки и правила подсчёта использовались.';

  @override
  String get assessResultCrumb => 'Результат';

  @override
  String assessResultEyebrow(String date) {
    return 'Результат скрининга · $date';
  }

  @override
  String get assessResultFooter =>
      'Mettafy поддерживает благополучие. Диагнозы приложение не ставит.';

  @override
  String get assessMeansTitle => 'Что это значит';

  @override
  String get assessMeans1 =>
      'Где находятся ваши ответы по сравнению с большинством людей, проходящих эту проверку.';

  @override
  String assessMeans2(String when) {
    return 'Как обстояли дела (период: $when).';
  }

  @override
  String get assessMeans3 =>
      'Отправная точка, чтобы выбрать, что может помочь.';

  @override
  String get assessNotMeansTitle => 'Чего это не значит';

  @override
  String get assessNotMeans1 =>
      'Это не диагноз. Поставить диагноз может только квалифицированный специалист.';

  @override
  String get assessNotMeans2 =>
      'Это не объясняет, почему вы так себя чувствуете.';

  @override
  String get assessNotMeans3 =>
      'Это не навсегда. Результаты часто меняются, и проверку можно пройти снова.';

  @override
  String get assessShareCardBody =>
      'Чтобы не объяснять всё с самого начала. Только с вашего согласия, и закрыть доступ можно в любой момент.';

  @override
  String assessChangeBetter(String date) {
    return 'Лучше, чем $date: изменение достаточно большое, чтобы иметь значение.';
  }

  @override
  String assessChangeWorse(String date) {
    return 'Тяжелее, чем $date: изменение достаточно большое, чтобы иметь значение.';
  }

  @override
  String assessChangeSame(String date) {
    return 'Примерно так же, как $date. Небольшие колебания — это нормально.';
  }

  @override
  String assessRecheckOn(String date) {
    return 'Хорошее время для повторной проверки: $date.';
  }

  @override
  String get assessSuggestStart =>
      'Рекомендуем, потому что это самый быстрый способ понять, с чего начать.';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return 'Рекомендуем, потому что в вашей проверке самочувствия от $date выделялась область «$area».';
  }

  @override
  String assessSuggestRecheck(String date) {
    return 'Рекомендуем, потому что пора посмотреть, как всё изменилось после вашей проверки $date.';
  }

  @override
  String get assessInsDailyLifeTopic =>
      'Насколько эти проблемы затруднили работу, домашнюю жизнь или общение с другими';

  @override
  String get assessHowDailyLife => 'Влияние на повседневную жизнь';

  @override
  String get assessTrendTitle => 'Ваши результаты со временем';

  @override
  String get assessTrendHigherBetter => 'Чем выше, тем лучше.';

  @override
  String get assessTrendHigherHarder => 'Чем выше, тем тяжелее было.';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return '$count результатов с $from по $to. Последний: $value.';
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
  String get billPayOnWeb => 'Пока оплатить можно только на сайте.';

  @override
  String get billCheckoutLoadFailed =>
      'Не удалось загрузить оплату Razorpay. Проверьте подключение и попробуйте ещё раз.';

  @override
  String get billCrisisAlwaysFree => 'Экстренная помощь всегда бесплатна.';

  @override
  String get billFewerThan20 => 'меньше 20';

  @override
  String get billDemoPaymentLabel => 'Демо-платёж — деньги не списываются';

  @override
  String billDemoBody(String amount) {
    return 'Платежи работают в демо-режиме, поэтому ничего не списывается. Выберите, чем должен завершиться этот платёж на сумму $amount.';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return 'Платежи работают в демо-режиме, поэтому ничего не списывается. Выберите, чем должен завершиться этот платёж на сумму $amount за «$description».';
  }

  @override
  String get billDemoSucceeds => 'Платёж проходит';

  @override
  String get billDemoPending => 'Платёж ещё подтверждается';

  @override
  String get billDemoFails => 'Платёж не проходит';

  @override
  String get billWelcomePro => 'Добро пожаловать в Mettafy Pro. Спасибо!';

  @override
  String get billPendingTitle => 'Платёж подтверждается';

  @override
  String get billPendingBody =>
      'Это может занять до минуты. Тариф начнёт действовать, как только платёж будет подтверждён. Если деньги списались, а в течение часа ничего не изменилось, они вернутся автоматически.';

  @override
  String get billLater => 'Позже';

  @override
  String get billCheckAgain => 'Проверить снова';

  @override
  String get billPaymentFailed => 'Платёж не прошёл. Деньги не списаны.';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle => 'Долгосрочные выводы доступны в Mettafy Pro';

  @override
  String get billUpgradeBody =>
      'Обзор за 3 месяца и квартальный отчёт доступны в Mettafy Pro. Неделя и месяц остаются бесплатными.';

  @override
  String get billUpgradeBack => 'Показать последний месяц';

  @override
  String get billSeeMettafyPro => 'О Mettafy Pro';

  @override
  String billSaveWithPro(String amount) {
    return 'Сэкономьте $amount с Pro';
  }

  @override
  String billPlanCardPro(int pct) {
    return 'Скидка $pct% на каждую консультацию';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return 'Скидка $pct% на каждую консультацию · Оплачено до $date';
  }

  @override
  String get billGetMettafyPro => 'Оформить Mettafy Pro';

  @override
  String billPlanCardFree(int pct) {
    return 'Скидка $pct% на консультации и выводы за 3 месяца';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return 'Скидка $pct% на консультации и выводы за 3 месяца · от $price/мес.';
  }

  @override
  String billConsultNote(int pct) {
    return 'Участники Pro экономят $pct% на каждой консультации.';
  }

  @override
  String get billSeePro => 'О Pro';

  @override
  String billSavingsNote(String amount) {
    return 'С Pro вы бы сэкономили $amount на консультациях в этом году.';
  }

  @override
  String get billOfferOptedOut =>
      'Больше не будем показывать предложения. Pro всегда есть в разделе Настройки → Подписка.';

  @override
  String billOfferTitle(int pct) {
    return 'Экономьте $pct% на каждой консультации';
  }

  @override
  String billOfferBody(int pct) {
    return 'Mettafy Pro даёт скидку $pct% на каждую запись и открывает выводы за 3 месяца. Специалист при этом получает полную оплату.';
  }

  @override
  String get billMonthly => 'Ежемесячно';

  @override
  String get billAnnual => 'Ежегодно';

  @override
  String billPriceMonth(String price) {
    return '$price в месяц';
  }

  @override
  String billPriceYear(String price) {
    return '$price в год';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return '$price в год · $monthly/мес.';
  }

  @override
  String billSavePercent(int pct) {
    return 'Скидка $pct%';
  }

  @override
  String get billGetPro => 'Оформить Pro';

  @override
  String get billNotNow => 'Не сейчас';

  @override
  String get billDontShowOffers => 'Не показывать предложения';

  @override
  String get billCrisisFreeAnyPlan =>
      'Экстренная помощь всегда бесплатна, на любом тарифе.';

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
  String get capQuestionToday => 'Как прошёл ваш день?';

  @override
  String get capQuestionLookingForward => 'Чего вы сейчас ждёте с нетерпением?';

  @override
  String get capVoiceCheckInTitle => 'Голосовая отметка';

  @override
  String get capVideoConfirmTitle => 'Записывать и видео?';

  @override
  String get capVideoConfirmBody =>
      'Видео используется только для этого сеанса и никогда не анализируется на эмоции. Оно удаляется после обработки, если вы не решили сохранять записи. Камеру можно выключить в любой момент.';

  @override
  String get capVideoConfirmTurnOn => 'Включить видео';

  @override
  String get capNotNow => 'Не сейчас';

  @override
  String get capMicrophone => 'Микрофон';

  @override
  String get capMicrophoneHint => 'Скажите несколько слов';

  @override
  String get capMicGood => 'Вас слышно';

  @override
  String get capMicCheck => 'Слишком тихо';

  @override
  String get capCamera => 'Камера';

  @override
  String get capCameraHint => 'Для этой отметки необязательно';

  @override
  String get capCameraGood => 'Работает';

  @override
  String get capCameraCheck => 'Не найдена';

  @override
  String get capQualityChecks => 'Проверка качества';

  @override
  String get capCheckAgain => 'Проверить снова';

  @override
  String get capQualityNote =>
      'Помогают тихая комната и ровный свет. Во время этой проверки ничего не записывается, и ни один из пунктов не помешает продолжить.';

  @override
  String get capStartWithVoice => 'Начать с голосом';

  @override
  String get capUseVideo => 'Добавить видео';

  @override
  String get capStepDeviceCheck => 'Проверка устройства';

  @override
  String get capDeviceCheckTitle => 'Проверим микрофон и камеру';

  @override
  String get capDiscardTitle => 'Остановить и удалить?';

  @override
  String get capDiscardBody =>
      'Ничего из этой отметки не сохранится. Можно попробовать снова в любое время или пройти опросник.';

  @override
  String get capDiscardConfirm => 'Остановить и удалить';

  @override
  String get capKeepRecording => 'Продолжить запись';

  @override
  String get capRecordingDiscarded => 'Запись удалена';

  @override
  String get capNoiseHint =>
      'Немного шумно. Продолжайте или перейдите в место потише.';

  @override
  String get capFramingHint =>
      'Сдвиньтесь немного к центру, чтобы лицо было внутри контура.';

  @override
  String get capCameraOff => 'Выключить камеру и продолжить голосом';

  @override
  String get capStartAgain => 'Начать заново';

  @override
  String get capFinishRecording => 'Завершить запись';

  @override
  String get capFinishQuestion => 'Завершить этот вопрос';

  @override
  String get capResumeRecording => 'Возобновить запись';

  @override
  String get capPauseRecording => 'Приостановить запись';

  @override
  String capQuestionOf(int index, int total) {
    return 'Вопрос $index из $total';
  }

  @override
  String get capRecordingTime => 'Время записи';

  @override
  String get capCameraPreviewCaption =>
      'Превью камеры. Держите лицо внутри контура';

  @override
  String get capTalkHint => 'Говорите около минуты. Правильного ответа нет.';

  @override
  String get capProcessing => 'Обработка';

  @override
  String get capListeningBack => 'Прослушиваем запись';

  @override
  String get capProcessingKeep =>
      'Около 20 секунд. Вы решили сохранить запись, поэтому она хранится 7 дней.';

  @override
  String get capProcessingDelete =>
      'Около 20 секунд. Запись удалится сразу после завершения.';

  @override
  String get capSaveFailed => 'Не удалось сохранить эту отметку';

  @override
  String get capSimulatedNote =>
      'В этой версии запись имитируется: звук и видео пока не покидают ваше устройство.';

  @override
  String get capBackToAssessments => 'Назад к тестам';

  @override
  String get capBadgeOptional => 'Необязательно';

  @override
  String get capBadgeExperimental => 'Экспериментально';

  @override
  String get capExplainLooksAtLead => 'Что анализируется.';

  @override
  String get capExplainLooksAtBody =>
      'Темп, паузы и энергия вашего голоса — в сравнении только с вашими же прошлыми записями.';

  @override
  String get capExplainNeverLead => 'Чего никогда не происходит.';

  @override
  String get capExplainNeverBody =>
      'Эмоции по лицу не считываются, и никогда не выдаётся вероятность или диагноз чего-либо.';

  @override
  String get capExplainRecordingLead => 'Что происходит с записью.';

  @override
  String get capExplainRecordingBody =>
      'Она удаляется сразу после обработки, если вы не решите её сохранить.';

  @override
  String get capConsentVoice => 'Записывать мой голос для этой отметки';

  @override
  String get capConsentVoiceHint => 'Нужно, чтобы продолжить';

  @override
  String get capConsentVideo => 'Записывать и видео';

  @override
  String get capConsentVideoHint =>
      'Необязательно. Только для этого сеанса, никогда не анализируется на эмоции.';

  @override
  String get capConsentKeep => 'Сохранить запись после';

  @override
  String get capConsentKeepOn =>
      'Вкл.: хранится 7 дней, затем удаляется. Удалить раньше можно в любой момент.';

  @override
  String get capConsentKeepOff => 'Выкл.: удаляется сразу после обработки';

  @override
  String capConsentShare(String name) {
    return 'Поделиться сводкой: $name';
  }

  @override
  String get capConsentShareGeneric =>
      'Поделиться сводкой с вашим специалистом';

  @override
  String get capConsentShareOn =>
      'Вкл.: специалист видит сводку, но никогда — запись';

  @override
  String get capConsentShareOff => 'Выкл.: видно только вам';

  @override
  String capNotSaved(String error) {
    return 'Не сохранено: $error';
  }

  @override
  String get capPrivacyNote =>
      'Записи зашифрованы, никогда не используются для рекламы и не передаются специалисту, если вы сами это не включите.';

  @override
  String capStepTitle(int step, int total, String label) {
    return 'Шаг $step из $total · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return 'Шаг $step из $total';
  }

  @override
  String get capChecking => 'Проверяем…';

  @override
  String get capCameraPreview => 'Превью камеры';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title: $status';
  }

  @override
  String get capLight => 'Свет';

  @override
  String get capLightGood => 'Ровный свет на лице';

  @override
  String get capLightFix =>
      'Немного темновато. Повернитесь к окну или лампе, если можете.';

  @override
  String get capNoise => 'Фоновый шум';

  @override
  String get capNoiseGood => 'Достаточно тихо';

  @override
  String get capNoiseFix =>
      'Есть шум. В месте потише будет лучше, но можно продолжать.';

  @override
  String get capFraming => 'Кадр';

  @override
  String get capFramingGood => 'Лицо внутри контура';

  @override
  String get capFramingFix => 'Сдвиньтесь немного к центру.';

  @override
  String capRecordingClock(String time) {
    return 'Запись · $time';
  }

  @override
  String capPausedClock(String time) {
    return 'Пауза · $time';
  }

  @override
  String get capDismiss => 'Скрыть';

  @override
  String get capLoadFailed => 'Не удалось загрузить эту отметку';

  @override
  String get capCheckConnection =>
      'Проверьте подключение и попробуйте ещё раз.';

  @override
  String get capEmptyTitle => 'Отметок пока нет';

  @override
  String get capEmptyBody =>
      'Голосовые отметки необязательны. Когда сделаете такую, её сводка появится здесь.';

  @override
  String get capEmptyAction => 'Начать отметку';

  @override
  String get capNoticedEyebrow => 'Что мы заметили';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label: $value. $explain';
  }

  @override
  String get capMeaningEyebrow => 'Что это может значить';

  @override
  String get capCertaintyEyebrow => 'Насколько это точно';

  @override
  String get capLimitsTitle => 'Ограничения этой отметки';

  @override
  String get capLimitExperimental =>
      'Экспериментальная функция, не проверена как клинический инструмент.';

  @override
  String get capLimitAffectedBy =>
      'На результат влияют фоновый шум, простуда и язык, на котором вы говорите.';

  @override
  String get capLimitNoScore =>
      'Никогда не показывается в виде балла или вероятности и никогда не используется сама по себе для вывода о результате.';

  @override
  String get capNotADiagnosis =>
      'Это не диагноз. Ставить диагноз и назначать лечение может только квалифицированный специалист.';

  @override
  String get capTalkSemantics => 'Обсудить это с ИИ-собеседником';

  @override
  String get capAiCompanion => 'ИИ-собеседник';

  @override
  String get capTalkTitle => 'Обсудить';

  @override
  String get capTalkSubtitle => 'С вашим ИИ-собеседником';

  @override
  String capRetentionNote(String note) {
    return '$note Эта сводка хранится, пока вы её не удалите.';
  }

  @override
  String get capKeptTitle => 'Запись хранится 7 дней';

  @override
  String get capKeptBodyAfter7Days =>
      'Вы решили её сохранить. Через 7 дней она удалится автоматически.';

  @override
  String capKeptBodyOn(String date) {
    return 'Вы решили её сохранить. Она удалится автоматически $date.';
  }

  @override
  String get capDeleteNow => 'Удалить сейчас';

  @override
  String get capDeleteRecordingTitle => 'Удалить запись?';

  @override
  String get capDeleteRecordingBody =>
      'Сводка останется. Аудио и видео будут удалены сразу.';

  @override
  String get capDeleteRecordingConfirm => 'Удалить запись';

  @override
  String get capRecordingDeleted => 'Запись удалена';

  @override
  String get capStopSharing => 'Закрыть доступ';

  @override
  String get capShareWithPro => 'Поделиться со специалистом';

  @override
  String get capSharingStopped => 'Доступ закрыт';

  @override
  String get capSummaryShared =>
      'Сводка отправлена вашему специалисту. Запись никогда не передаётся.';

  @override
  String get capDeleteCheckIn => 'Удалить эту отметку';

  @override
  String get capDelete => 'Удалить';

  @override
  String get capDeleteCheckInTitle => 'Удалить эту отметку?';

  @override
  String get capDeleteCheckInBody =>
      'Сводка будет сразу удалена из вашего аккаунта, а из наших резервных копий — в течение 30 дней. Это нельзя отменить.';

  @override
  String get capDeletePermanently => 'Удалить навсегда';

  @override
  String get capKeepIt => 'Оставить';

  @override
  String get capDeletedTitle => 'Отметка удалена';

  @override
  String get capDeletedBody =>
      'Сводка удалена из вашего аккаунта и исчезнет из наших резервных копий в течение 30 дней. Больше ничего не меняется: ваш распорядок и результаты остаются прежними.';

  @override
  String get capContinue => 'Продолжить';

  @override
  String get capUseQuestionnaire => 'Лучше пройти опросник';

  @override
  String get capIntroTitle => 'Голосовая и видеоотметка';

  @override
  String get capIntroBody =>
      'Поговорите минуту вместо того, чтобы нажимать на ответы. Некоторым проще рассказать, как у них дела.';

  @override
  String get capStepConsent => 'Согласие';

  @override
  String get capVoiceNeeded =>
      'Для этой отметки нужна запись голоса. Опросник подойдёт ничуть не хуже.';

  @override
  String get capAgreeContinue => 'Согласиться и продолжить';

  @override
  String get capConsentTitle => 'Вы решаете, что записывать';

  @override
  String get capConsentBody =>
      'Обязателен только первый пункт. Любой из них можно потом изменить в настройках.';

  @override
  String get capHowItWorks => 'Как это работает';

  @override
  String get capHowStep1 => 'Дайте согласие на то, что будет записано';

  @override
  String get capHowStep2 => 'Быстрая проверка микрофона и камеры';

  @override
  String get capHowStep3 => 'Ответьте вслух на два вопроса, примерно по минуте';

  @override
  String get capHowStep4 =>
      'Прочитайте короткую сводку, затем сохраните или удалите её';

  @override
  String get capAssessmentsLink => 'Тесты';

  @override
  String get capWhatNext => 'Что дальше';

  @override
  String get careNoTimesSoon => 'В ближайшее время нет';

  @override
  String get careScopeCardPsychiatrist =>
      'Может проводить оценку, ставить диагноз и назначать лекарства.';

  @override
  String get careScopeCardClinical =>
      'Оценка и психотерапия. Не назначает лекарства.';

  @override
  String get careScopeCardCounsellingPsych =>
      'Разговорная терапия при жизненном стрессе и в отношениях. Не назначает лекарства.';

  @override
  String get careScopeCardCounsellor =>
      'Поддерживающее консультирование. Не ставит диагнозы и не назначает лекарства.';

  @override
  String get careExplainerPsychiatrist =>
      'Врач, который может проводить оценку, ставить диагноз и назначать лекарства, а также может вести терапию.';

  @override
  String get careExplainerClinical =>
      'Психолог, обученный проводить оценку и структурированную психологическую терапию, например КПТ. Не назначает лекарства.';

  @override
  String get careExplainerCounsellingPsych =>
      'Психолог, который ведёт разговорную терапию при жизненном стрессе, в отношениях, при утрате и переменах. Не назначает лекарства и направляет на клиническую оценку.';

  @override
  String get careExplainerCounsellor =>
      'Даёт спокойное, практичное пространство для разговора. Не врач: не ставит диагнозы, не назначает лекарства и направляет дальше, если нужна клиническая оценка.';

  @override
  String get careCanDoPsychiatrist =>
      'Оценка, диагностика и назначение лекарств. Может также вести терапию.';

  @override
  String get careCanDoClinical =>
      'Оценка и структурированная психологическая терапия.';

  @override
  String get careCanDoCounsellingPsych =>
      'Разговорная терапия при жизненном стрессе, в отношениях и при утрате.';

  @override
  String get careCanDoCounsellor =>
      'Выслушать, поддержать и помочь всё обдумать.';

  @override
  String get careCannotDoPsychiatrist =>
      'Обычно повторные встречи реже и короче, чем у психотерапевта.';

  @override
  String get careCannotDoClinical => 'Не назначает лекарства.';

  @override
  String get careCannotDoCounsellingPsych =>
      'Не назначает лекарства. Направляет на клиническую оценку.';

  @override
  String get careCannotDoCounsellor =>
      'Не врач. Не ставит диагнозы и не назначает лекарства.';

  @override
  String get careGoodWhenPsychiatrist =>
      'Сон, настроение или тревога влияют на повседневную жизнь, или вы хотите обсудить лекарства.';

  @override
  String get careGoodWhenClinical =>
      'Вы хотите понять свои закономерности и освоить навыки за несколько сеансов.';

  @override
  String get careGoodWhenCounsellingPsych =>
      'Что-то в жизни тяготит, и вам нужно структурированное пространство для разговора.';

  @override
  String get careGoodWhenCounsellor =>
      'Вам хочется, чтобы кто-то выслушал, пока вы снова обретаете опору.';

  @override
  String get carePluralPsychiatrists => 'Психиатры';

  @override
  String get carePluralClinical => 'Клинические психологи';

  @override
  String get carePluralCounsellingPsych => 'Психологи-консультанты';

  @override
  String get carePluralCounsellors => 'Консультанты';

  @override
  String get careQualificationMdPsychiatry => 'MD (психиатрия)';

  @override
  String get careVerifiedRecently => 'недавно';

  @override
  String careTimeRange(String start, String end) {
    return '$start–$end';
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
  String get careToday => 'Сегодня';

  @override
  String get careTomorrow => 'Завтра';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Через $count дня',
      many: 'Через $count дней',
      few: 'Через $count дня',
      one: 'Через $count день',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => '24 часа';

  @override
  String get careRefundPeriod => '5–7 рабочих дней';

  @override
  String get careWhenToday => 'Сегодня';

  @override
  String get careWhenThisWeek => 'На этой неделе';

  @override
  String get careWhenEvenings => 'Вечером';

  @override
  String get careWhenWeekends => 'В выходные';

  @override
  String get careFeeAny => 'Любая стоимость';

  @override
  String careFeeUpTo(String amount) {
    return 'До $amount';
  }

  @override
  String get careGenderWoman => 'Женщина';

  @override
  String get careGenderMan => 'Мужчина';

  @override
  String get careShareResultsLabel => 'Мои последние результаты скринингов';

  @override
  String get careShareResultsDescription =>
      'Баллы и диапазоны завершённых проверок. Результаты скрининга, а не диагноз.';

  @override
  String get careShareTrendsLabel => 'Мои тренды за четыре недели';

  @override
  String get careShareTrendsDescription =>
      'Настроение, сон и практика за последние 28 дней.';

  @override
  String get careShareAiSummaryLabel => 'Сводка от ИИ-собеседника';

  @override
  String get careShareAiSummaryDescription =>
      'Короткая сводка, которую вы прочитаете первыми. Никогда не сам разговор.';

  @override
  String get careShareNothing => 'Ничего не передаётся';

  @override
  String get careShareResultsShort => 'последние результаты скринингов';

  @override
  String get careShareTrendsShort => 'тренды за четыре недели';

  @override
  String get careShareAiSummaryShort => 'сводка ИИ-собеседника';

  @override
  String get careListSeparator => ', ';

  @override
  String get careTabUpcoming => 'Предстоящие';

  @override
  String get careTabPast => 'Прошедшие';

  @override
  String get careTabCancelled => 'Отменённые';

  @override
  String get careRatingHelpful => 'Полезно';

  @override
  String get careRatingMixed => 'Так себе';

  @override
  String get careRatingNotHelpful => 'Не помогло';

  @override
  String careReviewWeekOf(String date) {
    return 'Пересмотр · неделя с $date';
  }

  @override
  String get careYourProfessional => 'Ваш специалист';

  @override
  String get careProNotFoundTitle => 'Не удалось найти этого специалиста';

  @override
  String get careProNotFoundBody =>
      'Возможно, этот специалист больше не принимает новые записи. Все, кто есть в поиске, проверены и доступны.';

  @override
  String get careFindAProfessional => 'Найти специалиста';

  @override
  String get careAppointmentsTitle => 'Записи';

  @override
  String get careRemindersPrivacyNote =>
      'Напоминания никогда не показывают имя специалиста на экране блокировки.';

  @override
  String get careAppointmentTitle => 'Запись';

  @override
  String get careAppointmentNotFoundTitle => 'Не удалось найти эту запись';

  @override
  String get careAppointmentNotFoundBody =>
      'Возможно, её перенесли или удалили.';

  @override
  String get careAllAppointments => 'Все записи';

  @override
  String get careBookingTitle => 'Запись';

  @override
  String get careBookingClosePending => 'Закрыть, запись останется в ожидании';

  @override
  String get careBookingBackToReview => 'Вернуться к проверке';

  @override
  String get careViewAppointment => 'Открыть запись';

  @override
  String get careBackToHome => 'На главную';

  @override
  String get careYourAppointments => 'Ваши записи';

  @override
  String get careFilters => 'Фильтры';

  @override
  String careFiltersOn(int count) {
    return 'Фильтры, включено: $count';
  }

  @override
  String get careNoMatches => 'Нет совпадений';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count проверенного специалиста',
      many: '$count проверенных специалистов',
      few: '$count проверенных специалиста',
      one: '$count проверенный специалист',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote =>
      'Mettafy проверяет регистрацию каждого специалиста, прежде чем к нему можно будет записаться.';

  @override
  String get careRemoveFromSaved => 'Убрать из сохранённых';

  @override
  String get careSaveProfile => 'Сохранить профиль';

  @override
  String get careSavedToList => 'Сохранено в ваш список';

  @override
  String get careRemovedFromSaved => 'Убрано из сохранённых';

  @override
  String get careSeeAllAvailability => 'Всё свободное время';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return 'Ваш план помощи, автор: $name. Обновлён $date';
  }

  @override
  String get careYourCarePlan => 'Ваш план помощи';

  @override
  String careWrittenByUpdated(String name, String date) {
    return 'Автор: $name · обновлён $date';
  }

  @override
  String get careOfflineTitle => 'Нет подключения';

  @override
  String get careLoadFailedTitle => 'Не удалось загрузить';

  @override
  String get careCheckConnection =>
      'Проверьте подключение и попробуйте ещё раз.';

  @override
  String get careAppointmentMissingTitle => 'Не удалось найти эту запись';

  @override
  String get careAppointmentMissingBody =>
      'Возможно, её отменили или перенесли.';

  @override
  String get careSearchHint => 'Имя, язык или проблема';

  @override
  String get careSearchLabel => 'Поиск по имени, языку или проблеме';

  @override
  String get careTypeOfProfessional => 'Тип специалиста';

  @override
  String get careKindAll => 'Все';

  @override
  String get careClearFilters => 'Сбросить фильтры';

  @override
  String get careClear => 'Сбросить';

  @override
  String get careCredentialsVerified => 'Квалификация подтверждена';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name, $kind. $scope Ближайшее время: $next. $languages. $fee';
  }

  @override
  String careKindQualification(String kind, String qualification) {
    return '$kind · $qualification';
  }

  @override
  String careNextSlot(String time) {
    return 'Ближайшее: $time';
  }

  @override
  String get careKindGuideCardSemantics =>
      'Не знаете, к кому обратиться? Что может и чего не может каждый вид специалиста';

  @override
  String get careNotSureWhoToSee => 'Не знаете, к кому обратиться?';

  @override
  String get careKindGuideCardBody =>
      'Что может и чего не может каждый вид специалиста';

  @override
  String get careKindGuideTitle => 'Какой специалист мне подходит?';

  @override
  String get careKindGuideIntro =>
      'Любой из них — хороший первый шаг. Если сомневаетесь, консультант или психолог поможет определиться и направит дальше.';

  @override
  String get careClinician => 'Клиницист';

  @override
  String get careNotAClinician => 'Не клиницист';

  @override
  String careSeeKind(String kinds) {
    return 'Показать: $kinds';
  }

  @override
  String get careNeedHelpNowLead => 'Нужна помощь прямо сейчас? ';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return 'Откройте «Помощь сейчас» или позвоните в $crisisLine. Это бесплатно и доступно всегда.';
  }

  @override
  String get careFilterProfessional => 'Специалист';

  @override
  String get careFilterConsultationType => 'Тип консультации';

  @override
  String get careFilterLanguage => 'Язык';

  @override
  String get careFilterWhen => 'Когда';

  @override
  String get careFilterFee => 'Стоимость сеанса';

  @override
  String get careFilterPreferToSee => 'Предпочтения по специалисту';

  @override
  String get careNoPreference => 'Без предпочтений';

  @override
  String get careClearAll => 'Сбросить всё';

  @override
  String get careNoMatchesYet => 'Пока нет совпадений';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Показать $count специалиста',
      many: 'Показать $count специалистов',
      few: 'Показать $count специалистов',
      one: 'Показать $count специалиста',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return 'По запросу «$query» ничего не найдено. Попробуйте имя, язык или проблему, например «сон».';
  }

  @override
  String careNoResultsFilters(String filters) {
    return '$filters вместе не дали результатов на этой неделе. Обычно помогает ослабить один фильтр.';
  }

  @override
  String get careNoResultsTitle => 'Никто не подходит под все фильтры';

  @override
  String get careClearSearch => 'Очистить поиск';

  @override
  String careRemoveFilter(String filter) {
    return 'Убрать «$filter»';
  }

  @override
  String get careClearAllFilters => 'Сбросить все фильтры';

  @override
  String careListAnd(String items, String last) {
    return '$items и $last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count отзыва',
      many: '$count отзывов',
      few: '$count отзыва',
      one: '$count отзыв',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years года',
      many: '$years лет',
      few: '$years года',
      one: '$years год',
    );
    return '$rating ($_temp0) · стаж $_temp1';
  }

  @override
  String careWhatKindDoes(String kind) {
    return 'Чем занимается $kind';
  }

  @override
  String get careCompareKinds => 'Сравнить виды специалистов';

  @override
  String get careCredentials => 'Квалификация';

  @override
  String get careQualification => 'Образование';

  @override
  String get careRegistration => 'Регистрация';

  @override
  String get careVerifiedByMettafy => 'Проверено Mettafy';

  @override
  String get careExperience => 'Опыт';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count года',
      many: '$count лет',
      few: '$count года',
      one: '$count год',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => 'Языки';

  @override
  String get careBasedIn => 'Город';

  @override
  String careBasedInValue(String city) {
    return '$city · принимает онлайн по всей Индии';
  }

  @override
  String get careConsultations => 'Консультации';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · $minutes мин';
  }

  @override
  String careFreeCancelBefore(String window) {
    return 'Бесплатная отмена или перенос — не позднее чем за $window до начала.';
  }

  @override
  String get careAbout => 'О специалисте';

  @override
  String get careNextAvailable => 'Ближайшее свободное время';

  @override
  String get careNoOpenTimesThreeWeeks =>
      'В ближайшие три недели свободного времени нет.';

  @override
  String get careWhatPeopleSay => 'Что говорят люди';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count отзыва',
      many: '$count отзывам',
      few: '$count отзывам',
      one: '$count отзыву',
    );
    return 'Оценка $rating из 5 по $_temp0';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote =>
      'Отзывы оставляют люди, прошедшие сеанс. Имена никогда не показываются.';

  @override
  String careQuoted(String text) {
    return '«$text»';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return 'Запись · шаг $step из $total';
  }

  @override
  String careStepOf(int step, int total) {
    return 'Шаг $step из $total';
  }

  @override
  String get careMorning => 'Утро';

  @override
  String get careAfternoon => 'День';

  @override
  String get careEvening => 'Вечер';

  @override
  String get carePreviousWeek => 'Предыдущая неделя';

  @override
  String get careNextWeek => 'Следующая неделя';

  @override
  String get careDotMeansOpen =>
      'Точка означает, что в этот день есть свободное время.';

  @override
  String careSlotJustBooked(String time) {
    return 'Время $time только что занял кто-то другой';
  }

  @override
  String get careSlotJustBookedBody =>
      'Деньги не списаны. Выберите другое время ниже.';

  @override
  String get careDismiss => 'Скрыть';

  @override
  String get careThatDidntWork => 'Не получилось';

  @override
  String careNoTimesLeftOn(String weekday) {
    return '$weekday: свободного времени не осталось';
  }

  @override
  String get carePickDayWithDot =>
      'Выберите день с точкой или попробуйте следующую неделю.';

  @override
  String get careTimesInIst =>
      'Время указано в вашем часовом поясе — индийское стандартное время (IST).';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time, занято';
  }

  @override
  String get careShareBeforeSession => 'Поделиться до сеанса';

  @override
  String careShareConsentNote(String name) {
    return 'Вы выбираете, что увидит $name, и можете закрыть доступ в любой момент. Больше ничего из Mettafy не передаётся.';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => 'Стоимость консультации';

  @override
  String get careProSaving => 'Скидка Pro';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => 'Налоги и сборы';

  @override
  String get careIncluded => 'Включены';

  @override
  String get careYouPay => 'К оплате';

  @override
  String get careProSavingNote =>
      'Скидку покрывает Mettafy: специалист получает полную оплату.';

  @override
  String get carePaymentPending => 'Ожидает оплаты';

  @override
  String get careStatusCancelled => 'Отменено';

  @override
  String get careStatusCompleted => 'Завершено';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · $minutes мин · $name';
  }

  @override
  String get careCheckPayment => 'Проверить оплату';

  @override
  String get careJoinNow => 'Подключиться';

  @override
  String careJoinOpensBefore(int minutes) {
    return 'Подключение за $minutes мин до начала';
  }

  @override
  String get careDetails => 'Подробнее';

  @override
  String get careBookAgain => 'Записаться снова';

  @override
  String get careGiveFeedback => 'Оставить отзыв';

  @override
  String get careBookAnotherTime => 'Записаться на другое время';

  @override
  String get careEmptyUpcomingTitle => 'Записей пока нет';

  @override
  String get careEmptyUpcomingBody =>
      'Когда вы запишетесь на консультацию, она появится здесь, а перед началом придёт напоминание.';

  @override
  String get careEmptyPastTitle => 'Прошедших консультаций нет';

  @override
  String get careEmptyPastBody => 'Здесь будут прошедшие сеансы.';

  @override
  String get careEmptyCancelledTitle => 'Ничего не отменено';

  @override
  String get careEmptyCancelledBody =>
      'Здесь показываются отменённые записи и возвраты по ним.';

  @override
  String get careChooseTimeToContinue => 'Выберите время, чтобы продолжить';

  @override
  String get careConfirmNewTime => 'Подтвердить новое время';

  @override
  String carePayAndConfirm(String amount) {
    return 'Оплатить $amount и подтвердить';
  }

  @override
  String get careContinue => 'Продолжить';

  @override
  String get carePayOnWeb => 'Пока оплатить можно только на сайте.';

  @override
  String get carePaymentsUnavailable =>
      'Оплата сейчас недоступна. Деньги не списаны.';

  @override
  String careMoveAppointmentWith(String name) {
    return 'Перенести запись: $name';
  }

  @override
  String careChooseTimeWith(String name) {
    return 'Выберите время: $name';
  }

  @override
  String careCurrently(String when) {
    return 'Сейчас: $when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return 'Перенос бесплатный не позднее чем за $window до начала.';
  }

  @override
  String careWhatShouldSee(String name) {
    return 'Что вы хотите показать специалисту ($name)?';
  }

  @override
  String careShareStepIntro(String name) {
    return '$name видит только то, что вы здесь включите, и только для этой консультации. Делиться необязательно — сеанс пройдёт в любом случае.';
  }

  @override
  String get careNeverShared => 'Никогда не передаётся';

  @override
  String get careNeverSharedAi => 'Ваши разговоры с ИИ-собеседником';

  @override
  String get careNeverSharedJournal => 'Записи в дневнике и голосовые записи';

  @override
  String get careNeverSharedOther => 'Что-либо из других записей';

  @override
  String get careNoteLabel => 'О чём хотите поговорить? (необязательно)';

  @override
  String get careNoteHint => 'Например: после дедлайна стало труднее спать';

  @override
  String get careNoteHelper =>
      'Видно только вам. Показывается в записи, чтобы вы не забыли.';

  @override
  String get careCheckNewTime => 'Проверьте новое время';

  @override
  String get careReviewAndPay => 'Проверить и оплатить';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · $minutes мин';
  }

  @override
  String careMovingFrom(String when) {
    return 'Было: $when';
  }

  @override
  String careSharingWith(String name) {
    return 'Доступ открыт: $name';
  }

  @override
  String get careChange => 'Изменить';

  @override
  String careProEndsBeforeSession(String date) {
    return 'Ваш тариф Pro заканчивается $date, до этого сеанса. Скидка действует, потому что вы платите сейчас.';
  }

  @override
  String get carePayWith => 'Способ оплаты';

  @override
  String get careRazorpayCheckout => 'Безопасная оплата Razorpay';

  @override
  String get carePayDemoNote =>
      'Платежи работают в демо-режиме. Вы выбираете, чем завершится платёж; деньги не списываются.';

  @override
  String get carePayWebOnlyNote =>
      'Пока оплатить можно только на сайте. Оплата Razorpay открывается в браузерной версии Mettafy.';

  @override
  String get carePayRazorpayNote =>
      'Карта, UPI, интернет-банк или кошелёк. Платёжные данные вводятся на Razorpay, а не в Mettafy.';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return 'Ваше время забронировано на $minutes мин, пока вы оплачиваете.';
  }

  @override
  String get careAddedToCalendar =>
      'Добавлено в календарь. Событие называется просто «Запись».';

  @override
  String get careTryAnotherMethod => 'Другой способ оплаты';

  @override
  String get careTryAgain => 'Попробовать снова';

  @override
  String get carePaymentFailedTitle => 'Платёж не прошёл';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return 'Деньги не списаны. Ваше время у специалиста ($name) забронировано ещё на $minutes мин.';
  }

  @override
  String get carePaymentConfirmingTitle => 'Платёж подтверждается';

  @override
  String get carePaymentConfirmingBody =>
      'Это может занять до минуты. Не закрывайте этот экран: ваше время забронировано.';

  @override
  String get careCheckStatus => 'Проверить статус';

  @override
  String get careNeedHelpWithPayment => 'Нужна помощь с оплатой?';

  @override
  String get careHelpWithPayment => 'Помощь с оплатой';

  @override
  String get careHelpWithPaymentBody =>
      'Если деньги списались, а запись не подтвердилась в течение часа, они вернутся автоматически. Также можно написать в поддержку из настроек, указав время оплаты.';

  @override
  String careMovedTo(String weekday, String time) {
    return 'Перенесено: $weekday, $time';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when. $name в курсе. Всё, чем вы решили поделиться, остаётся без изменений.';
  }

  @override
  String get careAddToCalendar => 'Добавить в календарь';

  @override
  String get careYouAreBooked => 'Вы записаны';

  @override
  String get careBookedBody =>
      'Мы отправили подробности вам на почту. На экране блокировки ничего о записи не появится.';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · $minutes мин';
  }

  @override
  String careSharingSummary(String items) {
    return 'Передаётся: $items';
  }

  @override
  String get careStatusConfirmed => 'Подтверждено';

  @override
  String get carePaymentHeldBody =>
      'Ваше время забронировано. Это может занять до минуты; мы сообщим, когда всё подтвердится.';

  @override
  String get carePaymentReceived => 'Оплата получена. Вы записаны.';

  @override
  String get carePaymentStillConfirming =>
      'Всё ещё подтверждается. Мы сообщим.';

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
      'Подключиться можно после подтверждения оплаты';

  @override
  String get careJoinConsultation => 'Подключиться к консультации';

  @override
  String careJoinOpensAt(String time) {
    return 'Подключение откроется в $time';
  }

  @override
  String get careTestCameraMic => 'Проверить камеру и микрофон';

  @override
  String get careBeforeYouJoin => 'Перед подключением';

  @override
  String get careNoteWhatToTalkAbout => 'Запишите, о чём хотите поговорить';

  @override
  String careYourNoteValue(String note) {
    return 'Ваша заметка: $note';
  }

  @override
  String get careHowToPrepare => 'Как подготовиться';

  @override
  String get careReschedule => 'Перенести';

  @override
  String get careCancel => 'Отменить';

  @override
  String get careCancelAppointment => 'Отменить запись';

  @override
  String careFreeCancelUntil(String when) {
    return 'Бесплатная отмена или перенос до $when. После этого оплата не возвращается.';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return 'До начала осталось меньше, чем $window, поэтому при отмене оплата не возвращается. Перенести один раз всё ещё можно.';
  }

  @override
  String get careLockScreenNote =>
      'На экране блокировки ничего об этой записи не появится. Напоминания говорят только «У вас запись».';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · $minutes мин';
  }

  @override
  String get careHowWasIt => 'Как всё прошло?';

  @override
  String get careThanksForFeedback => 'Спасибо за отзыв';

  @override
  String get careBookFollowUp => 'Записаться на повторную встречу';

  @override
  String get careWhatYouShared => 'Чем вы поделились';

  @override
  String get careNothingIsShared => 'Ничего не передаётся';

  @override
  String careStillShared(String items) {
    return 'Всё ещё передаётся: $items';
  }

  @override
  String get careStop => 'Закрыть';

  @override
  String careNoLongerSees(String name) {
    return '$name больше не видит то, чем вы поделились.';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return 'Ваш план помощи, автор: $name';
  }

  @override
  String get careCancelledTitle => 'Запись отменена';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$when, специалист: $name. Возврат $amount поступит на исходный способ оплаты в течение $period.';
  }

  @override
  String get careTipQuietPlace =>
      'Найдите тихое уединённое место и, если можете, используйте наушники.';

  @override
  String get careTipWifi =>
      'По возможности подключайтесь через Wi-Fi. При слабом соединении работает только аудио.';

  @override
  String get careTipJotDown =>
      'Запишите две-три вещи, которые больше всего хотите обсудить.';

  @override
  String get careTipMedicines =>
      'Подготовьте список лекарств, которые принимаете, если это актуально.';

  @override
  String careNothingPreparedOk(String name) {
    return 'Ничего не готовить — тоже нормально. $name поможет выстроить разговор.';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text. $action';
  }

  @override
  String careWhatCanSee(String name) {
    return 'Что видит $name';
  }

  @override
  String careManageSharingBody(String name) {
    return '$name теряет доступ, как только вы выключаете пункт. Клинические заметки специалиста принадлежат ему, а то, чем вы делитесь, остаётся вашим.';
  }

  @override
  String get careDone => 'Готово';

  @override
  String get careStopSharingEverything => 'Закрыть доступ ко всему';

  @override
  String get careStarterSleep => 'В последнее время стало труднее спать';

  @override
  String get careStarterWorry => 'Тревога после работы';

  @override
  String get careStarterMedication => 'Вопросы о лекарствах';

  @override
  String get careStarterScreening => 'Что значит результат скрининга';

  @override
  String get careWhatToTalkAbout => 'О чём вы хотите поговорить?';

  @override
  String get careNotePrivate =>
      'Эта заметка видна только вам. Поднимите эту тему на сеансе, если захотите.';

  @override
  String get careYourNote => 'Ваша заметка';

  @override
  String get careNoteFewWords => 'Достаточно нескольких слов';

  @override
  String get careSaveNote => 'Сохранить заметку';

  @override
  String get careNoteSaved => 'Заметка сохранена';

  @override
  String get careCancelThisTitle => 'Отменить эту запись?';

  @override
  String careCancelRefundBody(String amount) {
    return 'Вы в пределах периода бесплатной отмены, поэтому $amount вернётся на исходный способ оплаты.';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return 'До начала осталось меньше, чем $window, поэтому оплата не возвращается. Один перенос по-прежнему бесплатный.';
  }

  @override
  String get careKeepAppointment => 'Оставить запись';

  @override
  String get careRescheduleInstead => 'Лучше перенести';

  @override
  String get careCancelFailed => 'Не удалось отменить. Попробуйте чуть позже.';

  @override
  String careCancelDone(String name) {
    return 'Запись отменена. $name в курсе.';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return 'Подключиться можно за $minutes мин до каждой консультации. Вы решаете, что видит каждый специалист.';
  }

  @override
  String get careCarePlan => 'План помощи';

  @override
  String get careAppointmentNotFoundBodyWeb =>
      'Возможно, её перенесли или удалили. Ваши другие записи — ниже.';

  @override
  String get careBook => 'Запись';

  @override
  String get careBackToProfile => 'Вернуться к профилю';

  @override
  String get careBack => 'Назад';

  @override
  String get careYourBooking => 'Ваша запись';

  @override
  String get careSummaryWhen => 'Когда';

  @override
  String get careNotChosenYet => 'Ещё не выбрано';

  @override
  String get careSummaryConsultation => 'Консультация';

  @override
  String get careSummarySharing => 'Доступ';

  @override
  String get careFindWebSubtitle =>
      'Психиатры, психологи и консультанты, каждый проверен. В каждом профиле указано, что специалист может и чего не может.';

  @override
  String careFiltersCount(int count) {
    return 'Фильтры · $count';
  }

  @override
  String carePreviewOf(String name) {
    return 'Превью: $name';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · $minutes мин';
  }

  @override
  String get careViewFullProfile => 'Открыть полный профиль';

  @override
  String get careNoPlanTitle => 'Плана помощи пока нет';

  @override
  String get careNoPlanBody =>
      'После консультации психиатр или психолог может поделиться с вами планом здесь.';

  @override
  String carePlanWebSubtitle(String name) {
    return 'Автор: $name. Только для чтения: Mettafy помогает его придерживаться и никогда его не меняет.';
  }

  @override
  String get careWrittenByClinician => 'Составлен вашим специалистом';

  @override
  String get careReadOnly => 'Только чтение';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · обновлён $date';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return 'Изменить этот план может только $name. Mettafy и ИИ-собеседник могут напоминать о нём, но никогда его не меняют.';
  }

  @override
  String get careThePlan => 'План';

  @override
  String careInAuthorsWords(String name) {
    return 'Как пишет $name';
  }

  @override
  String get careGoalsFourWeeks => 'Цели на ближайшие четыре недели';

  @override
  String get careFollowUpTasks => 'Задачи';

  @override
  String careTasksDoneOf(int done, int total) {
    return 'Ваших выполнено: $done из $total';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {
      'true': ', выполнено',
      'other': '',
    });
    return '$title, для вас, $due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return 'Вы · $due';
  }

  @override
  String careOpenTask(String title) {
    return 'Открыть: $title';
  }

  @override
  String careTaskTheirsSemantics(String title, String name, String due) {
    return '$title, для: $name, $due';
  }

  @override
  String careTaskNameDue(String name, String due) {
    return '$name · $due';
  }

  @override
  String get careTickingNote =>
      'Отмечая задачу, вы отслеживаете свой прогресс. План от этого не меняется.';

  @override
  String get careNextReview => 'Следующий пересмотр';

  @override
  String careReviewNotBooked(String when) {
    return '$when · запись ещё не сделана';
  }

  @override
  String careBookedFor(String when) {
    return 'Запись на $when';
  }

  @override
  String get careFindATime => 'Найти время';

  @override
  String get careBetweenSessions => 'Между сеансами';

  @override
  String get careHelpNow => 'Помощь сейчас';

  @override
  String get careQuestionsAboutPlan =>
      'Есть вопросы о плане? Обсудите их на следующей консультации.';

  @override
  String get careLeaveConsultationTitle => 'Выйти из консультации?';

  @override
  String careLeaveConsultationBody(String time) {
    return 'Вернуться можно из вашей записи до $time.';
  }

  @override
  String get careStay => 'Остаться';

  @override
  String get careLeave => 'Выйти';

  @override
  String get careYourCameraPreview => 'Превью вашей камеры';

  @override
  String get careCameraNotAvailable => 'Камера недоступна';

  @override
  String get careStartingCamera => 'Включаем камеру…';

  @override
  String get careCameraIsOff => 'Камера выключена';

  @override
  String get careCouldntConnect => 'Не удалось подключиться';

  @override
  String get careCameraNotWorkingTitle => 'Камера не работает';

  @override
  String careCameraNotWorkingBody(String name) {
    return 'Пока вы разбираетесь, можно подключиться только со звуком. $name узнает, что вы на аудиосвязи.';
  }

  @override
  String get careCheckCameraMic => 'Проверьте камеру и микрофон';

  @override
  String get careReadyToJoin => 'Готовы подключиться?';

  @override
  String get careDeviceCheckNote =>
      'Ничего не записывается и не отправляется. Это только проверка устройств.';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$when, специалист: $name. Сеансы никогда не записываются.';
  }

  @override
  String get careMicPickingUp => 'Микрофон улавливает звук';

  @override
  String get careMicIsOff => 'Микрофон выключен';

  @override
  String get careMuteMic => 'Выключить микрофон';

  @override
  String get careUnmuteMic => 'Включить микрофон';

  @override
  String get careTurnCameraOff => 'Выключить камеру';

  @override
  String get careTurnCameraOn => 'Включить камеру';

  @override
  String get careJoinWithAudio => 'Подключиться со звуком';

  @override
  String get careTestCameraAgain => 'Проверить камеру снова';

  @override
  String get careEverythingWorks => 'Всё работает';

  @override
  String get careMyCameraNotWorking => 'Моя камера не работает';

  @override
  String get careClose => 'Закрыть';

  @override
  String get careDeviceCheck => 'Проверка устройств';

  @override
  String get careVideoConsultation => 'Видеоконсультация';

  @override
  String get careNetGood => 'Хорошее соединение';

  @override
  String get careNetWeak => 'Слабое соединение';

  @override
  String get careNetReconnecting => 'Переподключение';

  @override
  String carePrivateSessionElapsed(String clock) {
    return 'Приватный сеанс, прошло $clock';
  }

  @override
  String get carePrivateSession => 'Приватный сеанс';

  @override
  String carePrivateClock(String clock) {
    return 'Приватно · $clock';
  }

  @override
  String get carePrivate => 'Приватно';

  @override
  String careNetSemantics(String status) {
    return '$status. Сведения о соединении';
  }

  @override
  String careVideoOf(String name) {
    return 'Видео: $name';
  }

  @override
  String carePeerLeft(String name) {
    return '$name больше не в звонке';
  }

  @override
  String carePeerTold(String name) {
    return '$name знает, что вы здесь';
  }

  @override
  String get careConnecting => 'Подключение…';

  @override
  String carePeerMutedCamOff(String name) {
    return '$name: микрофон выключен · камера выключена';
  }

  @override
  String get careCameraOff => 'Камера выключена';

  @override
  String careStayHereRejoin(String name, String time) {
    return 'Оставайтесь здесь: $name может вернуться до $time.';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return 'Вы в зале ожидания. $name впустит вас в $time.';
  }

  @override
  String get careYourCameraIsOff => 'Ваша камера выключена';

  @override
  String get careYou => 'Вы';

  @override
  String get careYouAreMuted => 'Ваш микрофон выключен';

  @override
  String get careCloseChat => 'Закрыть чат';

  @override
  String get careOpenChat => 'Открыть чат';

  @override
  String get careLeaveConsultation => 'Выйти из консультации';

  @override
  String get careLeaveWaitingRoom => 'Выйти из зала ожидания';

  @override
  String get careSlowConnectionTitle => 'Медленное соединение';

  @override
  String get careSlowConnectionBody =>
      'Видео может прерываться. При слабом соединении хорошо работает только аудио.';

  @override
  String get careAudioOnly => 'Только аудио';

  @override
  String get careOnAudio => 'Аудиосвязь';

  @override
  String get careConnectionProblem => 'Проблема с соединением';

  @override
  String careChatNotReady(String name) {
    return 'Чат подключится вскоре после того, как присоединится $name. Попробуйте чуть позже.';
  }

  @override
  String get careConnection => 'Соединение';

  @override
  String get careNetGoodBody =>
      'Соединение хорошее. Видео и звук должны быть чёткими.';

  @override
  String get careNetWeakBody =>
      'Соединение медленное. Видео может прерываться; обычно помогает переход только на аудио.';

  @override
  String get careNetReconnectingBody =>
      'Соединение ненадолго прервалось, переподключаемся.';

  @override
  String get careSwitchToAudio => 'Перейти только на аудио';

  @override
  String get careTurnVideoOn => 'Снова включить видео';

  @override
  String get careReconnectingEllipsis => 'Переподключение…';

  @override
  String get careReconnectingBody =>
      'Вы всё ещё в сеансе. Обычно это занимает несколько секунд; потерянное время не учитывается.';

  @override
  String get careLeaveInstead => 'Лучше выйти';

  @override
  String careFeedbackTitle(String name) {
    return 'Как прошёл ваш сеанс ($name)?';
  }

  @override
  String careFeedbackIntro(String name) {
    return 'Ваш ответ получает Mettafy, а не лично $name.';
  }

  @override
  String get careFeedbackRatingGroup => 'Как прошёл сеанс';

  @override
  String get careFeedbackCommentLabel => 'Хотите что-нибудь нам сообщить?';

  @override
  String get careOptional => 'Необязательно';

  @override
  String careFollowUpSuggested(String name) {
    return '$name рекомендует повторную встречу через две недели';
  }

  @override
  String get careCarePlanUnderAppointments =>
      'Ваш план помощи находится в разделе «Записи»';

  @override
  String get careConcernSemantics =>
      'Что-то было не так. Попросить команду поддержки связаться со мной';

  @override
  String get careConcernTitle => 'Что-то было не так';

  @override
  String careConcernBody(String name) {
    return 'Команда поддержки Mettafy свяжется с вами конфиденциально. $name не узнает, кто сообщил.';
  }

  @override
  String get careSendFeedback => 'Отправить отзыв';

  @override
  String get careThankYou => 'Спасибо';

  @override
  String get careFeedbackThanksConcern =>
      'Мы получили ваш отзыв. Кто-то из команды поддержки свяжется с вами в течение одного рабочего дня.';

  @override
  String get careFeedbackThanks =>
      'Ваш отзыв помогает сохранять помощь в Mettafy безопасной и полезной.';

  @override
  String get careViewCarePlan => 'Открыть план помощи';

  @override
  String get careSkip => 'Пропустить';

  @override
  String get careSkipFeedback => 'Пропустить отзыв';

  @override
  String get commonLoading => 'Загрузка';

  @override
  String get commonLoadFailedTitle => 'Не удалось загрузить';

  @override
  String get commonLoadFailedBody =>
      'Проверьте подключение и попробуйте ещё раз.';

  @override
  String get commonRetry => 'Повторить';

  @override
  String get commonClose => 'Закрыть';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonConfirm => 'Подтвердить';

  @override
  String get commonCompanionTyping => 'Собеседник печатает';

  @override
  String get commonScreenBeingBuilt => 'Этот экран ещё в разработке.';

  @override
  String commonNumberCopied(String number) {
    return 'Номер $number скопирован. Позвоните с телефона.';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return '$name · $number скопирован. Позвоните с телефона.';
  }

  @override
  String get commonMoodPrompt => 'Как вы сейчас?';

  @override
  String get commonGetHelpNow => 'Получить помощь';

  @override
  String get shellNotFoundGoStart => 'На главную';

  @override
  String get shellNotFoundBackWorkspace => 'Вернуться в рабочее пространство';

  @override
  String get shellNotFoundBackAdmin => 'Вернуться к обзору администратора';

  @override
  String get shellNotFoundBackHome => 'Вернуться на главную';

  @override
  String get shellNotFoundTitle => 'Не удалось найти эту страницу';

  @override
  String get shellNotFoundBody =>
      'Возможно, ссылка устарела или в ней опечатка. Всё, что вы сохранили, на месте.';

  @override
  String get shellOpenCompanion => 'Открыть ИИ-собеседника';

  @override
  String get commonCategoryYoga => 'Йога';

  @override
  String get commonCategoryYogaLong => 'Йога и мягкое движение';

  @override
  String get commonCategoryMeditation => 'Медитация';

  @override
  String get commonCategoryBreathing => 'Дыхание';

  @override
  String get commonCategorySleep => 'Сон';

  @override
  String get commonCategorySleepLong => 'Поддержка сна';

  @override
  String get commonCategoryStress => 'Стресс';

  @override
  String get commonCategoryStressLong => 'Управление стрессом';

  @override
  String get commonCategoryActivation => 'Активация';

  @override
  String get commonCategoryActivationLong => 'Поведенческая активация';

  @override
  String get commonCategoryReflection => 'Рефлексия';

  @override
  String get commonCategoryReflectionLong => 'Рефлексия и дневник';

  @override
  String get commonCategoryLearning => 'Знания';

  @override
  String get commonCategoryLearningLong => 'Об образе жизни';

  @override
  String get commonSlotMorning => 'Утро';

  @override
  String get commonSlotMidday => 'Полдень';

  @override
  String get commonSlotAfternoon => 'День';

  @override
  String get commonSlotEvening => 'Вечер';

  @override
  String get commonSlotBeforeSleep => 'Перед сном';

  @override
  String get commonFormatVideo => 'Видео';

  @override
  String get commonFormatAudioTranscript => 'Аудио с расшифровкой';

  @override
  String get commonFormatGuided => 'С ведущим';

  @override
  String commonActivityMeta(int minutes, String format) {
    return '$minutes мин · $format';
  }

  @override
  String get commonProPsychiatrist => 'Психиатр';

  @override
  String get commonProPsychiatristScope =>
      'Может проводить оценку, ставить диагноз и назначать лечение.';

  @override
  String get commonProClinicalPsychologist => 'Клинический психолог';

  @override
  String get commonProClinicalPsychologistScope =>
      'Может проводить оценку и психологическую терапию.';

  @override
  String get commonProCounsellingPsychologist => 'Психолог-консультант';

  @override
  String get commonProCounsellingPsychologistScope =>
      'Разговорная терапия и структурированная поддержка.';

  @override
  String get commonProCounsellor => 'Консультант';

  @override
  String get commonProCounsellorScope =>
      'Поддержка в разговоре при повседневных трудностях.';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => 'Видео';

  @override
  String get commonModeAudio => 'Аудио';

  @override
  String get commonModeInPerson => 'Очно';

  @override
  String get commonModeChat => 'Чат';

  @override
  String get commonMoodRough => 'Тяжело';

  @override
  String get commonMoodLow => 'Грустно';

  @override
  String get commonMoodOkay => 'Нормально';

  @override
  String get commonMoodGood => 'Хорошо';

  @override
  String get commonMoodGreat => 'Отлично';

  @override
  String get commonBandTypical => 'Обычный диапазон';

  @override
  String get commonBandMild => 'Есть признаки';

  @override
  String get commonBandElevated => 'Стоит присмотреться';

  @override
  String get shellNavHome => 'Главная';

  @override
  String get shellNavExplore => 'Обзор';

  @override
  String get shellNavAssess => 'Тесты';

  @override
  String get shellNavInsights => 'Выводы';

  @override
  String get shellNavProfile => 'Профиль';

  @override
  String get shellNavMyWellness => 'Моё благополучие';

  @override
  String get shellNavAssessments => 'Тесты';

  @override
  String get shellNavAiCompanion => 'ИИ-собеседник';

  @override
  String get shellNavDailyRoutine => 'Распорядок дня';

  @override
  String get shellNavYogaMeditation => 'Йога и медитация';

  @override
  String get shellNavBreathing => 'Дыхание';

  @override
  String get shellNavSleepStress => 'Сон и стресс';

  @override
  String get shellNavProgressInsights => 'Прогресс и выводы';

  @override
  String get shellNavFindProfessional => 'Найти специалиста';

  @override
  String get shellNavAppointments => 'Записи';

  @override
  String get shellNavResources => 'Материалы';

  @override
  String get shellNavSettings => 'Настройки';

  @override
  String get shellNavOverview => 'Обзор';

  @override
  String get shellNavMyClients => 'Мои клиенты';

  @override
  String get shellNavClientInsights => 'Данные клиентов';

  @override
  String get shellNavClinicalNotes => 'Клинические заметки';

  @override
  String get shellNavCarePlans => 'Планы помощи';

  @override
  String get shellNavMessages => 'Сообщения';

  @override
  String get shellNavAvailability => 'Расписание';

  @override
  String get shellNavReports => 'Отчёты';

  @override
  String get shellNavUsers => 'Пользователи';

  @override
  String get shellNavProfessionals => 'Специалисты';

  @override
  String get shellNavClinicalContent => 'Клинический контент';

  @override
  String get shellNavAssessmentInstruments => 'Инструменты оценки';

  @override
  String get shellNavWellnessLibrary => 'Библиотека практик';

  @override
  String get shellNavAiGovernance => 'Контроль ИИ';

  @override
  String get shellNavSafetyEvents => 'События безопасности';

  @override
  String get shellNavSubscriptions => 'Подписки';

  @override
  String get shellNavPayments => 'Платежи';

  @override
  String get shellNavAnalytics => 'Аналитика';

  @override
  String get shellNavAuditLogs => 'Журналы аудита';

  @override
  String get shellNavPrimary => 'Основная';

  @override
  String get shellNavMain => 'Главное меню';

  @override
  String get shellSearchHint => 'Поиск по сеансам, результатам, людям';

  @override
  String get shellSearchHintAdmin => 'Поиск по людям, контенту, событиям';

  @override
  String get shellSearchHintPro => 'Поиск по клиентам, заметкам, записям';

  @override
  String get shellSwitchTheme => 'Сменить тему';

  @override
  String get shellNotifications => 'Уведомления';

  @override
  String get shellYourProfile => 'Ваш профиль';

  @override
  String get shellUrgentHelp => 'Срочная помощь';

  @override
  String get shellRoleAdmin => 'Админ';

  @override
  String get shellRoleProfessional => 'Специалист';

  @override
  String get commonSignOut => 'Выйти';

  @override
  String get apiOffline => 'Нет подключения к интернету или сервер недоступен.';

  @override
  String get apiTimeout =>
      'Это занимает больше времени, чем обычно. Попробуйте чуть позже.';

  @override
  String get apiForbidden => 'У вас нет доступа к этому.';

  @override
  String get apiNotFound => 'Не удалось это найти.';

  @override
  String get apiServerError =>
      'Что-то пошло не так на нашей стороне. Попробуйте чуть позже.';

  @override
  String get apiGenericError => 'Что-то пошло не так. Попробуйте ещё раз.';

  @override
  String get flagCompanionPausedTitle => 'ИИ-собеседник временно приостановлен';

  @override
  String get flagCompanionPausedBody =>
      'Мы ненадолго приостановили собеседника. Ваши разговоры в безопасности. Дыхание, практики и отметки настроения по-прежнему работают.';

  @override
  String get flagCapturePausedTitle => 'Видеоотметки приостановлены';

  @override
  String get flagCapturePausedBody =>
      'Мы ненадолго приостановили видеоотметки. Сегодня можно отметиться текстом — это ничуть не хуже.';

  @override
  String get flagVideoCallsPausedTitle => 'Видеоконсультации приостановлены';

  @override
  String get flagVideoCallsPausedBody =>
      'Мы ненадолго приостановили видеоконсультации. Ваша запись в силе: специалист свяжется с вами и подскажет, как встретиться.';

  @override
  String get flagBookingPausedTitle => 'Новые записи приостановлены';

  @override
  String get flagBookingPausedBody =>
      'Мы ненадолго приостановили новые записи. Ваши текущие записи не изменились.';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\nЕсли вам нужна помощь прямо сейчас, поддержка доступна всегда.';
  }

  @override
  String callChatWith(String name) {
    return 'Чат с $name';
  }

  @override
  String get callChat => 'Чат';

  @override
  String get callCloseChat => 'Закрыть чат';

  @override
  String callChatPrivacy(String name) {
    return 'Эти сообщения видите только вы и $name. Они не сохраняются.';
  }

  @override
  String get callChatEmpty =>
      'Пишите здесь, если что-то проще написать, чем сказать.';

  @override
  String get callWriteMessage => 'Написать сообщение';

  @override
  String get callSendMessage => 'Отправить сообщение';

  @override
  String get callMicUnavailable =>
      'Нет доступа к микрофону. Проверьте, что браузеру или приложению разрешено его использовать, и попробуйте ещё раз.';

  @override
  String get callStartFailed =>
      'Не удалось начать звонок на этом устройстве. Попробуйте подключиться ещё раз.';

  @override
  String get callConnectionLost =>
      'Соединение потеряно. Выйдите и подключитесь снова или проверьте интернет.';

  @override
  String get commonShowPassword => 'Показать пароль';

  @override
  String get commonHidePassword => 'Скрыть пароль';

  @override
  String get commonSearch => 'Поиск';

  @override
  String get commonBack => 'Назад';

  @override
  String get commonBreadcrumb => 'Навигационная цепочка';

  @override
  String commonRemoveItem(String item) {
    return 'Удалить: $item';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$position из $duration';
  }

  @override
  String get commonAiCompanion => 'ИИ-собеседник';

  @override
  String commonStepOf(int current, int total) {
    return 'Шаг $current из $total';
  }

  @override
  String get compSourceReviewed =>
      'Общая информация о благополучии, подготовленная для Mettafy · не медицинская консультация';

  @override
  String get compSourceFallback => 'Источник';

  @override
  String get compTopicDifficultDay => 'Тяжёлый день';

  @override
  String get compTopicDifficultDayOpener =>
      'У меня был тяжёлый день на работе.';

  @override
  String get compTopicSleep => 'Проблемы со сном';

  @override
  String get compTopicSleepOpener => 'У меня проблемы со сном.';

  @override
  String get compTopicWorry => 'Не отпускает тревога';

  @override
  String get compTopicWorryOpener => 'Меня не отпускает одна тревога.';

  @override
  String get compTopicLow => 'На душе тяжело';

  @override
  String get compTopicLowOpener => 'Мне сейчас тяжело на душе.';

  @override
  String get compTopicGood => 'Случилось что-то хорошее';

  @override
  String get compTopicGoodOpener => 'Сегодня случилось кое-что хорошее.';

  @override
  String get compTopicUnsure => 'Не знаю, с чего начать';

  @override
  String get compTopicUnsureOpener => 'Не знаю, с чего начать.';

  @override
  String get compPromptCantSwitchOff =>
      'Сегодня никак не получается отключиться';

  @override
  String get compPromptPlanTomorrow => 'Помоги спланировать завтра';

  @override
  String get compPromptFeelingLow => 'Мне немного грустно';

  @override
  String get compPromptTellMore => 'Расскажи подробнее';

  @override
  String get compPromptGuideMe => 'Проведи меня по шагам';

  @override
  String get compPromptSomethingElse => 'Другое';

  @override
  String get compReflect1 =>
      'Как бы вы описали сегодняшний день в нескольких словах?';

  @override
  String get compReflect2 => 'Что из сегодняшнего дня всё ещё не отпускает?';

  @override
  String get compReflect3 =>
      'Что бы вы сказали другу, который чувствует то же самое?';

  @override
  String get compReflect4 =>
      'Какая одна небольшая вещь могла бы помочь завтра?';

  @override
  String get compMoodTense => 'Напряжённо';

  @override
  String get compMoodTired => 'Усталость';

  @override
  String get compMoodFlat => 'Безразличие';

  @override
  String get compMoodRestless => 'Беспокойство';

  @override
  String get compMoodHopeful => 'Надежда';

  @override
  String get compMoodCalm => 'Спокойствие';

  @override
  String get compToday => 'Сегодня';

  @override
  String get compYesterday => 'Вчера';

  @override
  String get compConversationFallback => 'Разговор';

  @override
  String get compVoiceIdleTitle => 'Начнём, когда будете готовы';

  @override
  String get compVoiceIdleCaption => 'Напишите ниже то, что хотели бы сказать.';

  @override
  String get compVoiceMicUnavailable => 'Речь пока недоступна';

  @override
  String get compVoiceListeningTitle => 'Слушаю';

  @override
  String get compVoiceListeningCaption => 'Слушаю.';

  @override
  String get compVoiceProcessingTitle => 'Думаю';

  @override
  String get compVoiceProcessingCaption => 'Секунду.';

  @override
  String get compVoiceMute => 'Выключить микрофон';

  @override
  String get compVoiceSpeakingTitle => 'Говорю';

  @override
  String get compVoiceSpeakingCaption =>
      'Ответ появляется здесь в виде субтитров.';

  @override
  String get compVoiceInterrupt => 'Перебить и сказать';

  @override
  String get compVoiceMutedTitle => 'Микрофон выключен';

  @override
  String get compVoiceMutedCaption =>
      'Собеседник вас не слышит. Нажмите на микрофон, чтобы включить его.';

  @override
  String get compVoiceUnmute => 'Включить микрофон';

  @override
  String get compVoiceErrorTitle => 'Не удалось расслышать';

  @override
  String get compVoiceErrorCaption =>
      'Возникла проблема со звуком. Ничего не потеряно.';

  @override
  String get compVoiceTryAgain => 'Попробовать снова';

  @override
  String get compVoiceDisconnectedTitle => 'Соединение потеряно';

  @override
  String get compVoiceDisconnectedCaption =>
      'Разговор сохранён. Можно переподключиться или продолжить текстом.';

  @override
  String get compVoiceReconnect => 'Переподключиться';

  @override
  String get compVoiceModeIdle => 'Ожидание';

  @override
  String get compVoiceModeListening => 'Слушает';

  @override
  String get compVoiceModeProcessing => 'Обработка';

  @override
  String get compVoiceModeSpeaking => 'Говорит';

  @override
  String get compVoiceModeMuted => 'Без звука';

  @override
  String get compVoiceModeError => 'Ошибка';

  @override
  String get compVoiceModeDisconnected => 'Отключено';

  @override
  String get compVoiceTextOnlyNotice =>
      'Речь пока не включена. Напишите ниже то, что хотели бы сказать; ответ появится в виде субтитров.';

  @override
  String get compVoiceGreeting =>
      'Здравствуйте. Расскажите, что у вас на душе, когда будете готовы.';

  @override
  String get compVoiceNeedsConsent =>
      'Сначала собеседнику нужно ваше разрешение на использование ИИ. Нажмите «Лучше написать», чтобы его дать.';

  @override
  String get compVoiceNothingLost =>
      'Ничего не потеряно. Попробуйте чуть позже.';

  @override
  String get compSourceSheetTitle => 'Источник';

  @override
  String get compExplainsTitle =>
      'Собеседник объясняет, но не ставит диагнозов';

  @override
  String get compExplainsBody =>
      'Ответы основаны на проверенных источниках и написаны ИИ. Ставить диагноз и назначать лечение может только квалифицированный специалист.';

  @override
  String get compUrgentHelp => 'Срочная помощь';

  @override
  String compUrgentBody(String crisisLine) {
    return 'Если вы чувствуете себя в опасности или в кризисе, не нужно ждать. Обратитесь в местные экстренные службы или позвоните в $crisisLine. Там отвечают днём и ночью, бесплатно и конфиденциально.';
  }

  @override
  String get compUrgentAiNote =>
      'Собеседник — это ИИ, и отправить к вам помощь не может.';

  @override
  String get compOpenHelpNow => 'Открыть «Помощь сейчас»';

  @override
  String get compTalkToProfessional => 'Поговорить со специалистом';

  @override
  String get compMenuTitle => 'Разговоры и конфиденциальность';

  @override
  String get compPrivateConversation => 'Приватный разговор';

  @override
  String get compPrivateOn =>
      'Вкл.: этот разговор не сохраняется, и сводка не создаётся.';

  @override
  String get compPrivateOff =>
      'Выкл.: сохраняется в истории, видна только вам.';

  @override
  String get compConversationHistory => 'История разговоров';

  @override
  String get compNewConversation => 'Новый разговор';

  @override
  String get compEndSummarise => 'Завершить и подвести итог';

  @override
  String get compShownOnceDiscarded => 'Показывается один раз, затем удаляется';

  @override
  String get compDeleteThisConversation => 'Удалить этот разговор';

  @override
  String get compConversationDeleted => 'Разговор удалён';

  @override
  String get compDeleteAllTitle => 'Удалить все разговоры?';

  @override
  String get compDeleteOneTitle => 'Удалить этот разговор?';

  @override
  String get compDeleteAllBody =>
      'Все разговоры и сводки будут сразу удалены из вашего аккаунта. Это нельзя отменить.';

  @override
  String get compDeleteOneBody =>
      'Сообщения и сводка будут сразу удалены из вашего аккаунта. Это нельзя отменить.';

  @override
  String get compDeleteAll => 'Удалить все';

  @override
  String get compDelete => 'Удалить';

  @override
  String get compStopSharing => 'Закрыть доступ к сводке';

  @override
  String compShareWith(String name) {
    return 'Поделиться сводкой: $name';
  }

  @override
  String get compYourProfessional => 'ваш специалист';

  @override
  String get compSharedSubtitle =>
      'Ваш специалист видит эту сводку, но не сообщения.';

  @override
  String get compShareSubtitle =>
      'Передаётся только сводка, сообщения — никогда.';

  @override
  String get compShareNeedsSummary =>
      'Поделиться можно только сохранённой сводкой. Сначала завершите разговор и подведите итог.';

  @override
  String get compSharingStopped => 'Доступ закрыт';

  @override
  String get compSummaryShared => 'Сводка отправлена';

  @override
  String get compDeleteConversation => 'Удалить разговор';

  @override
  String get compPreviewStateTitle => 'Превью состояния собеседника';

  @override
  String get compPrevIntro => 'Знакомство';

  @override
  String get compPrevStreaming => 'Ответ в процессе';

  @override
  String get compPrevStreamingDesc => 'Точки набора, затем появляются слова';

  @override
  String get compPrevFailed => 'Ответ не удался';

  @override
  String get compPrevFailedDesc => 'Нет сети или ошибка провайдера, с повтором';

  @override
  String get compPrevSafety => 'Экран безопасности';

  @override
  String get compPrevSafetyDesc =>
      'Показывается, когда сообщение вызывает опасения за безопасность';

  @override
  String get compPrevNewDesc => 'Пустой чат с подсказками';

  @override
  String get compPrevPrivateDesc => 'Не сохраняется в истории';

  @override
  String get compPrevTopics => 'Предложенные темы';

  @override
  String get compPrevReflectDesc => '4 вопроса';

  @override
  String get compPrevSummaryDesc => 'Сводка, занятие, направление';

  @override
  String get compClose => 'Закрыть';

  @override
  String get compOrbIntroLabel => 'Сфера собеседника';

  @override
  String get compIntroTitle => 'Знакомьтесь: ваш собеседник';

  @override
  String get compIntroBody =>
      'ИИ, чтобы думать вслух. Слушает, отражает услышанное и предлагает небольшие следующие шаги.';

  @override
  String get compDiscAiLead => 'Это ИИ, а не врач.';

  @override
  String get compDiscAiBody =>
      'Не может ставить диагнозы, назначать лечение или менять план помощи от вашего специалиста.';

  @override
  String get compDiscPrivateLead => 'Разговоры видны только вам.';

  @override
  String get compDiscPrivateBody =>
      'Удаляйте любые из них или все сразу, когда захотите.';

  @override
  String get compDiscUrgentLead => 'Если ситуация срочная,';

  @override
  String get compDiscUrgentBody =>
      'сразу появятся контакты тех, кто может помочь.';

  @override
  String get compStartTalking => 'Начать разговор';

  @override
  String get compUseVoice => 'Говорить голосом';

  @override
  String get compIntroConsent =>
      'Начиная, вы разрешаете ИИ обрабатывать то, что вы пишете или говорите. Это можно отключить в разделе «Конфиденциальность» в любой момент.';

  @override
  String get compStartConversation => 'Начните разговор';

  @override
  String get compWhatsOnMind => 'Что у вас на душе?';

  @override
  String get compFollowGuide => 'Или выберите практику';

  @override
  String get compGuidedReflection => 'Рефлексия с подсказками';

  @override
  String get compReflectMeta => '4 вопроса · 5 мин';

  @override
  String get compMoodCheckIn => 'Отметка настроения';

  @override
  String get compOneMin => '1 мин';

  @override
  String get compMoodQuestion => 'Как вы себя сейчас чувствуете?';

  @override
  String get compMoodWordsQuestion => 'Какие слова подходят?';

  @override
  String get compMoodNoteLabel => 'Добавьте заметку, если хотите';

  @override
  String get compMoodNoteHint => 'Что за этим стоит?';

  @override
  String get compMoodNoteHelper => 'Это видите только вы.';

  @override
  String get compSaveCheckIn => 'Сохранить отметку';

  @override
  String compMoodMessage(String mood) {
    return 'Отметка настроения: $mood.';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return 'Отметка настроения: $mood. Подходящие слова: $words.';
  }

  @override
  String get compCheckInSaved => 'Отметка сохранена';

  @override
  String compReflectProgress(int current, int total) {
    return 'Рефлексия с подсказками · $current из $total';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return 'Вопрос $current из $total';
  }

  @override
  String get compFinish => 'Завершить';

  @override
  String get compCompanion => 'Собеседник';

  @override
  String get compReflectNote =>
      'Достаточно одного предложения. Правильного ответа нет.';

  @override
  String get compReflectHint => 'Пишите сколько хотите — много или мало';

  @override
  String get compSayItInstead => 'Сказать голосом';

  @override
  String get compSkipThis => 'Пропустить';

  @override
  String get compFinishReflection => 'Завершить рефлексию';

  @override
  String get compNextPrompt => 'Следующий вопрос';

  @override
  String get compSummaryPrivateBody =>
      'Эта сводка показывается один раз и не сохраняется.';

  @override
  String get compSummaryWriting =>
      'Пишем короткую сводку. ИИ работает на собственном сервере Mettafy, поэтому это может занять до минуты.';

  @override
  String get compSummaryErrorTitle => 'Не удалось составить сводку';

  @override
  String get compNothingToSummarise => 'Пока нечего подытожить';

  @override
  String get compNothingToSummariseBody =>
      'Сначала расскажите что-нибудь собеседнику, а потом возвращайтесь сюда.';

  @override
  String get compBackToConversation => 'Вернуться к разговору';

  @override
  String get compThisConversation => 'Этот разговор';

  @override
  String get compRecommendedNext => 'Что дальше';

  @override
  String compActivityLine(String title, int minutes) {
    return '$title · $minutes мин';
  }

  @override
  String compActivityLineReason(String title, int minutes, String reason) {
    return '$title · $minutes мин · $reason';
  }

  @override
  String compMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String compMinutesReason(int minutes, String reason) {
    return '$minutes мин · $reason';
  }

  @override
  String compActivitySuggested(int minutes) {
    return '$minutes мин · предложено собеседником';
  }

  @override
  String get compTalkPersonTitle => 'Может, поможет поговорить с человеком?';

  @override
  String get compTalkPersonBody =>
      'Если это возвращается снова и снова, психолог или консультант может поработать над этим вместе с вами. Собеседник этого не заменит.';

  @override
  String get compSeeProfessionals => 'Смотреть специалистов';

  @override
  String compSummaryLabelAi(String label) {
    return '$label. Написано ИИ по этому разговору.';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label. Составлено по шаблону из-за недоступности ИИ.';
  }

  @override
  String compLabelSentence(String label) {
    return '$label.';
  }

  @override
  String get compSummariesDisclaimer =>
      'Сводки пишет ИИ. Это не клиническая оценка.';

  @override
  String get compSessionSummary => 'Сводка сеанса';

  @override
  String get compAutomaticSummary => 'Автоматическая сводка';

  @override
  String get compAiSummary => 'Сводка ИИ';

  @override
  String get compSaveToInsights => 'Сохранить в выводы';

  @override
  String get compDone => 'Готово';

  @override
  String get compSavedToInsights => 'Сохранено в выводы';

  @override
  String compIdentitySemantics(String title) {
    return '$title. ИИ, не врач.';
  }

  @override
  String get compOrbLabel => 'Сфера собеседника';

  @override
  String get compPrivateAiNotClinician => 'Приватно · ИИ · не врач';

  @override
  String get compAiNotClinician => 'ИИ · не врач';

  @override
  String get compSources => 'Источники';

  @override
  String compSourceSemantics(String label) {
    return 'Источник: $label. Открыть подробности';
  }

  @override
  String get compNeedHelpTitle => 'Нужна помощь прямо сейчас?';

  @override
  String compNeedHelpBody(String crisisLine) {
    return 'Если вы чувствуете себя в опасности или в кризисе, обратитесь в местные экстренные службы или в $crisisLine. Там отвечают днём и ночью.';
  }

  @override
  String get compSafetyQuestion => 'Вы сейчас в безопасности?';

  @override
  String compSafetyBody(String crisisLine) {
    return 'Не нужно справляться с этим в одиночку. Обученный специалист может поговорить с вами прямо сейчас, бесплатно и конфиденциально: $crisisLine.';
  }

  @override
  String get compGetHelpNow => 'Получить помощь';

  @override
  String get compFindProfessional => 'Найти специалиста';

  @override
  String get compSafeForNow => 'Сейчас я в безопасности';

  @override
  String get compPrivateNotSaved =>
      'Приватный разговор · не сохраняется в истории';

  @override
  String compPrivateToYou(String when) {
    return 'Видно только вам · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String get compThinking => 'Собеседник думает';

  @override
  String get compAiRestingTitle => 'ИИ сейчас отдыхает';

  @override
  String get compAiRestingBody =>
      'Это был заготовленный ответ, а не ИИ. Ваше сообщение сохранено. Попробуйте через минуту-другую.';

  @override
  String get compCouldNotReplyTitle => 'Собеседнику не удалось ответить';

  @override
  String get compCouldNotReplyBody =>
      'Ваше сообщение сохранено. Попробуйте ещё раз или вернитесь позже.';

  @override
  String get compRetry => 'Повторить';

  @override
  String get compEmptyBody =>
      'Пишите или говорите голосом. Если хотите, выберите, с чего начать.';

  @override
  String get compSafetyFirst => 'Безопасность прежде всего';

  @override
  String get compFixedReply => 'Заготовленный ответ · из-за недоступности ИИ';

  @override
  String get compYouSaid => 'Вы сказали';

  @override
  String get compCompanionSaid => 'Ответ собеседника';

  @override
  String get compConsentTitle => 'Разрешить ИИ читать ваши сообщения?';

  @override
  String get compConsentBody =>
      'Собеседнику нужно ваше разрешение, чтобы обрабатывать ваши сообщения с помощью ИИ. Обработка идёт на собственном сервере Mettafy, никогда не используется для постановки диагнозов, и её можно отключить в разделе «Конфиденциальность» в любой момент.';

  @override
  String get compSaving => 'Сохранение…';

  @override
  String get compAllowContinue => 'Разрешить и продолжить';

  @override
  String get compHelpNow => 'Помощь сейчас';

  @override
  String get compMessageField => 'Сообщение собеседнику';

  @override
  String get compSwitchToVoice => 'Перейти на голос';

  @override
  String get compShowWholeReply => 'Показать ответ полностью';

  @override
  String get compSend => 'Отправить';

  @override
  String get compHistoryPrivacy =>
      'Это видите только вы. Специалист увидит разговор, только если вы решите поделиться его сводкой.';

  @override
  String get compConvoActions => 'Удалить разговор или поделиться им';

  @override
  String get compNoConversations => 'Разговоров нет';

  @override
  String get compNoConversationsBody =>
      'Сохранённые разговоры появятся здесь. Приватные разговоры никогда не сохраняются.';

  @override
  String get compAllDeleted => 'Все разговоры удалены';

  @override
  String get compDeleteAllConversations => 'Удалить все разговоры';

  @override
  String get compNotSummarised => 'Без сводки';

  @override
  String get compNotSummarisedBody =>
      'Откройте разговор и выберите «Завершить и подвести итог», чтобы добавить короткую сводку.';

  @override
  String get compContinueConversation => 'Продолжить разговор';

  @override
  String get compHistoryLoadError => 'Не удалось загрузить разговоры';

  @override
  String get compCheckConnection =>
      'Проверьте подключение и попробуйте ещё раз.';

  @override
  String get compConversations => 'Разговоры';

  @override
  String get compHistorySubtitle =>
      'Сводки того, о чём вы говорили. Удаляйте любые из них, когда захотите.';

  @override
  String get compBackToChat => 'Вернуться в чат';

  @override
  String get compVoicePreviewTitle => 'Превью голосового режима';

  @override
  String get compPreviewVoiceModes => 'Превью голосовых режимов';

  @override
  String get compMinimiseVoice => 'Свернуть голос';

  @override
  String get compVoiceSemantics => 'Голос. ИИ, не врач.';

  @override
  String get compVoice => 'Голос';

  @override
  String get compCaptionsOn => 'Субтитры вкл.';

  @override
  String get compCaptionsOff => 'Субтитры выкл.';

  @override
  String compQuoteLive(String caption) {
    return '«$caption…»';
  }

  @override
  String compQuote(String caption) {
    return '«$caption»';
  }

  @override
  String compVoiceGetHelp(String crisisLine) {
    return 'Получить помощь · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => 'Лучше написать';

  @override
  String get compEndVoice => 'Завершить голосовой разговор';

  @override
  String get compTranscript => 'Расшифровка';

  @override
  String get compTranscriptNote =>
      'Сохраняется вместе с разговором. Аудио не хранится.';

  @override
  String get compYou => 'Вы';

  @override
  String get compTypeWhatYouWouldSay => 'Напишите, что хотели бы сказать';

  @override
  String get compBackToHome => 'На главную';

  @override
  String get compAiCompanion => 'ИИ-собеседник';

  @override
  String get compPreviewStates => 'Превью состояний собеседника';

  @override
  String get compAnAiNotClinician => 'ИИ, а не врач';

  @override
  String get compPanelBody =>
      'Слушает и предлагает небольшие следующие шаги. Не может ставить диагнозы, назначать лечение или менять ваш план помощи. В ответах указаны источники.';

  @override
  String get compGuides => 'Практики';

  @override
  String get compSummaryOfConversation => 'Сводка этого разговора от ИИ';

  @override
  String get compSuggestedForYou => 'Предложено для вас';

  @override
  String get compPrivacy => 'Конфиденциальность';

  @override
  String get compPrivateShort => 'Не сохраняется в истории, без сводки.';

  @override
  String get compWellbeingDisclaimer =>
      'Mettafy поддерживает благополучие. Диагнозы приложение не ставит.';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => 'Индийские языки';

  @override
  String get languageGlobalGroup => 'Другие языки';

  @override
  String get languageCrisisTitle => 'Экстренная информация остаётся местной';

  @override
  String languageCrisisBody(String crisisLine) {
    return 'В разделе «Помощь сейчас» всегда есть $crisisLine и экстренные службы Индии, какой бы язык вы ни выбрали.';
  }

  @override
  String get languageAiTitle => 'Собеседник говорит на вашем языке';

  @override
  String get languageAiNote =>
      'Собеседник отвечает на выбранном вами языке. Пока мы работаем над улучшениями, некоторые ответы могут быть проще, чем на английском.';

  @override
  String get languageSaveFailed =>
      'Изменено на этом устройстве. Сохранить в аккаунте не удалось — попробуем ещё раз в следующий раз.';

  @override
  String engageWelcomeDay(int day, int total) {
    return 'День $day из $total';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return 'Готово $done из $total';
  }

  @override
  String get engageMilestoneThanks => 'Спасибо';

  @override
  String get engageRecapSee => 'Посмотреть выводы';

  @override
  String get engageProgrammes => 'Программы';

  @override
  String get engageProgrammesIntro =>
      'Несколько минут в день в течение заданного числа дней. Двигайтесь в своём темпе: каждый день подождёт, пока вы будете готовы.';

  @override
  String get engageProgrammesExploreBody =>
      'Дни с подсказками для сна, спокойствия и работы со стрессом.';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return 'Дней: $days · $minutes мин в день';
  }

  @override
  String get engageWhyCheck =>
      'Предложено по вашей недавней проверке самочувствия';

  @override
  String get engageWhyGoal => 'Подходит к выбранной вами цели';

  @override
  String get engageDraft => 'Черновик · на клинической проверке';

  @override
  String get engageStart => 'Начать программу';

  @override
  String get engageContinue => 'Продолжить';

  @override
  String engageProgress(int done, int total) {
    return 'Дней: $done из $total';
  }

  @override
  String engageDay(int n) {
    return 'День $n';
  }

  @override
  String get engageDayOpens => 'Откроется после предыдущего дня';

  @override
  String get engageOpenPractice => 'Открыть практику';

  @override
  String get engageReflectOn => 'Над чем подумать';

  @override
  String engageMarkDone(int n) {
    return 'Отметить день $n пройденным';
  }

  @override
  String engageDayDone(int n) {
    return 'День $n пройден.';
  }

  @override
  String get engageFinished => 'Готово. Оставьте себе то, что помогло.';

  @override
  String get engageStartAgain => 'Начать заново';

  @override
  String get engageLeave => 'Остановить программу';

  @override
  String engageLeaveTitle(String title) {
    return 'Остановить «$title»?';
  }

  @override
  String get engageLeaveBody =>
      'Если начать её снова позже, она начнётся с 1-го дня.';

  @override
  String get engageLeaveYes => 'Остановить';

  @override
  String engageSwitchTitle(String title) {
    return 'Начать «$title»?';
  }

  @override
  String engageSwitchBody(String current) {
    return 'Это остановит «$current». Одна программа за раз — так легче.';
  }

  @override
  String get engageSwitchYes => 'Начать эту';

  @override
  String get engageTodayInProgramme => 'Сегодня в вашей программе';

  @override
  String engageTry(String title) {
    return 'Попробовать «$title»';
  }

  @override
  String get engageNotNow => 'Не сейчас';

  @override
  String get engageNoProgrammes => 'Программ пока нет';

  @override
  String get engageNoProgrammesBody =>
      'Новые программы появятся здесь после проверки.';

  @override
  String homeGoodMorning(String name) {
    return 'Доброе утро, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'Добрый день, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'Добрый вечер, $name';
  }

  @override
  String homeWelcomeName(String name) {
    return 'Добро пожаловать, $name';
  }

  @override
  String get homeGoodMorningPlain => 'Доброе утро';

  @override
  String get homeGoodAfternoonPlain => 'Добрый день';

  @override
  String get homeGoodEveningPlain => 'Добрый вечер';

  @override
  String get homeWelcomePlain => 'Добро пожаловать';

  @override
  String get homeNotifications => 'Уведомления';

  @override
  String get homeYourProfile => 'Ваш профиль';

  @override
  String get homeWebSubtitleNew =>
      'Несколько небольших шагов, чтобы настроить Mettafy под себя. В любом порядке.';

  @override
  String get homeWebSubtitle =>
      'Сегодня осталось одно занятие, а консультация в четверг подтверждена.';

  @override
  String get homeDailyCheckIn => 'Ежедневная отметка';

  @override
  String get homeContinueRoutine => 'Продолжить распорядок';

  @override
  String get homePreviewStates => 'Превью состояний главной';

  @override
  String get homePreviewState => 'Превью состояния главной';

  @override
  String get homeNotDiagnoseFooter =>
      'Mettafy поддерживает благополучие. Диагнозы приложение не ставит.';

  @override
  String get homeSignInToContinue => 'Войдите, чтобы продолжить';

  @override
  String get homeLeadNewUser => 'Новый пользователь';

  @override
  String get homeLeadReturning => 'Вернувшийся пользователь';

  @override
  String get homeLeadIncomplete => 'Незавершённый тест';

  @override
  String get homeLeadCompleted => 'Завершённый тест';

  @override
  String get homeLeadAppointment => 'Предстоящая запись';

  @override
  String get homeLeadInactive => 'Нет недавней активности';

  @override
  String get homeLeadReview => 'Рекомендована консультация специалиста';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return 'Отметок на этой неделе: $count из $total';
  }

  @override
  String get homeOverviewEyebrowWide => 'Обзор благополучия · эта неделя';

  @override
  String get homeThisWeek => 'Эта неделя';

  @override
  String get homeHeroTitle => 'Более спокойные вечера';

  @override
  String homeHeroBodyWide(int count, int days) {
    return 'Вы отмечались $count дн. из последних $days, а на расслабление перед сном уходит меньше времени, чем две недели назад.';
  }

  @override
  String homeHeroBody(int count, int days) {
    return 'Вы отмечались $count дн. из последних $days, а на расслабление перед сном уходит меньше времени.';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$count из $total';
  }

  @override
  String get homeStatCheckIns => 'Отметки';

  @override
  String homeMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String get homeStatPractice => 'Практика';

  @override
  String get homeStatAverageSleep => 'Средний сон';

  @override
  String get homeSeeInsights => 'Смотреть выводы';

  @override
  String get homeFirstStepsTitle =>
      'Три небольших шага, чтобы всё настроить под себя';

  @override
  String get homeFirstStepsBody =>
      'В любом порядке — или вернитесь к ним позже.';

  @override
  String get homeFirstStepAccount => 'Создать аккаунт';

  @override
  String get homeFirstStepCheck => 'Пройти проверку благополучия';

  @override
  String get homeFirstStepBreathing => 'Попробовать дыхательную перезагрузку';

  @override
  String homeStepsDone(int done, int total) {
    return 'Выполнено шагов: $done из $total';
  }

  @override
  String get homeResumeCheckTitle => 'Продолжите проверку благополучия';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return 'Отвечено $answered из $total · осталось около $minutes мин';
  }

  @override
  String homeAnswered(int answered, int total) {
    return 'Отвечено $answered из $total';
  }

  @override
  String get homeResumeCheckSaved => 'Ваши ответы сохранены в аккаунте.';

  @override
  String get homeResume => 'Продолжить';

  @override
  String get homeResultReadyTitle => 'Результат проверки благополучия готов';

  @override
  String get homeCompletedToday => 'Пройдено сегодня';

  @override
  String get homeResultReadyBody =>
      'Большинство показателей в обычном диапазоне. Сон выделяется — ему стоит уделить внимание.';

  @override
  String get homeScreeningNotDiagnosis => 'Результат скрининга, а не диагноз.';

  @override
  String get homeViewResults => 'Смотреть результаты';

  @override
  String get homeNoCatchUpTitle => 'Ничего не нужно навёрстывать';

  @override
  String get homeNoCatchUpBody =>
      'Прошло немного времени, и это нормально. Ничего не потеряно. Начните с одной минуты.';

  @override
  String get homeOneMinuteReset => 'Перезагрузка за минуту';

  @override
  String get homeLighterPlan => 'Облегчённый план';

  @override
  String get homeLighterPlanToast =>
      'На сегодня осталось одно короткое занятие';

  @override
  String get homeReviewTitle => 'Взгляд специалиста может помочь';

  @override
  String get homeReviewBody =>
      'Судя по недавнему скринингу, возможно, стоит всё обсудить с квалифицированным специалистом. Это предложение, а не диагноз.';

  @override
  String get homeFindProfessional => 'Найти специалиста';

  @override
  String get homeNotNow => 'Не сейчас';

  @override
  String get homeToday => 'Сегодня';

  @override
  String get homeTomorrow => 'Завтра';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Через $days дня',
      many: 'Через $days дней',
      few: 'Через $days дня',
      one: 'Через $days день',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return 'Запись · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return 'Видеоконсультация · $minutes мин';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · Видео, $minutes мин';
  }

  @override
  String get homeDetails => 'Подробнее';

  @override
  String get homeReschedule => 'Перенести';

  @override
  String get homeJoinOpens => 'Подключиться можно за 10 минут до начала.';

  @override
  String get homeAppointmentsEyebrow => 'Записи';

  @override
  String get homeNothingBooked => 'Записей нет';

  @override
  String get homeNothingBookedBody =>
      'Когда захотите с кем-то поговорить, здесь можно выбрать время.';

  @override
  String get homeMoodQuestion => 'Как вы сейчас?';

  @override
  String get homeTapToCheckIn => 'Нажмите, чтобы отметиться';

  @override
  String homeCheckInSavedMood(String mood) {
    return 'Отметка сохранена · $mood';
  }

  @override
  String get homeAddDetail => 'Добавить детали';

  @override
  String get homeRoutineLoadError => 'Не удалось загрузить распорядок';

  @override
  String get homeDailyPlan => 'План занятий на день';

  @override
  String get homeTodaysRoutine => 'Распорядок на сегодня';

  @override
  String homeDoneCount(int done, int total) {
    return 'Готово $done из $total';
  }

  @override
  String get homeSeeAll => 'Все';

  @override
  String get homeNothingPlanned =>
      'На сегодня ничего не запланировано. Отдых тоже считается.';

  @override
  String homeRoutineMeta(String slot, int minutes) {
    return '$slot · $minutes мин';
  }

  @override
  String homeRoutineMetaWeb(String slot, int minutes, String category) {
    return '$slot · $minutes мин · $category';
  }

  @override
  String homeRoutineRowLabel(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String homeRoutineSkipped(String meta) {
    return '$meta · пропущено';
  }

  @override
  String get homeReplaceOrSkip => 'Заменить или пропустить';

  @override
  String get homeNotTodayTitle => 'Не сегодня?';

  @override
  String get homeSwapShorter => 'Заменить на что-то покороче';

  @override
  String get homeSwappedToast => 'Заменено на 3-минутное заземление';

  @override
  String get homeSkipKeepWeek => 'Пропустить сегодня';

  @override
  String get homeSkippedToast => 'Пропущено. Это совершенно нормально.';

  @override
  String get homeTalkItThrough => 'Обсудить';

  @override
  String get homeTalkPrompt => 'Хотите поговорить об этом?';

  @override
  String get homeAiCompanion => 'ИИ-собеседник';

  @override
  String get homeHumanSupport => 'Поддержка человека';

  @override
  String get homeAiNotClinician => 'ИИ · не врач';

  @override
  String get homeCompanionPrompt =>
      'Что бы ни было у вас на душе, здесь можно проговорить это своими словами.';

  @override
  String get homeContinueConversation => 'Продолжить разговор';

  @override
  String get homeTalkByVoice => 'Поговорить голосом';

  @override
  String get homeMoodWeekFew =>
      'Отмечайтесь ещё несколько дней, чтобы увидеть картину недели.';

  @override
  String get homeMoodWeekSteady => 'Ровно во все дни с отметками.';

  @override
  String homeMoodWeekRange(String low, String high) {
    return 'Ниже всего — $low, выше всего — $high.';
  }

  @override
  String get homeMoodMonthFew =>
      'Ещё несколько недель отметок — и станет виден тренд.';

  @override
  String get homeMoodMonthUp => 'Плавный рост за последние несколько недель.';

  @override
  String get homeMoodMonthDown => 'Немного ниже, чем несколько недель назад.';

  @override
  String get homeMoodMonthSteady =>
      'Довольно ровно за последние несколько недель.';

  @override
  String get homeMoodThisWeek => 'Настроение за неделю';

  @override
  String get homeMoodThisMonth => 'Настроение за месяц';

  @override
  String get homeRangeWeek => 'Неделя';

  @override
  String get homeRangeMonth => 'Месяц';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title. $summary';
  }

  @override
  String get homeAssessmentSummary => 'Итоги тестов';

  @override
  String get homeMoodCheckTypical => 'Проверка настроения · обычный диапазон';

  @override
  String get homeTodayScreening => 'Сегодня · скрининг, а не диагноз';

  @override
  String get homeResultTypicalLabel => 'Результат в обычной части диапазона';

  @override
  String get homeWellbeingCheck => 'Проверка благополучия';

  @override
  String get homeSleepThisWeek => 'Сон за неделю';

  @override
  String get homeSleep => 'Сон';

  @override
  String get homeAverage => 'в среднем';

  @override
  String homeSleepChartLabel(String average) {
    return 'Сон по ночам за эту неделю, по вашим отметкам. В среднем $average.';
  }

  @override
  String homeSleepLongest(String day) {
    return 'Дольше всего — $day, по вашим ответам в отметках.';
  }

  @override
  String get homeSleepEmpty =>
      'Отвечайте на вопрос о сне в отметке, чтобы видеть здесь свои ночи.';

  @override
  String get homeSupportTitle => 'Поддержка, когда она нужна';

  @override
  String get homeSupportBody =>
      'Психиатры, психологи и консультанты, у которых есть время на этой неделе.';

  @override
  String get homeNeedHelpNow => 'Нужна помощь прямо сейчас?';

  @override
  String homeContactEmergency(String crisisLine) {
    return 'Обратитесь в местные экстренные службы или в $crisisLine.';
  }

  @override
  String get homeEyebrow => 'Главная';

  @override
  String get homeCheckInSubtitle =>
      'Минута, чтобы заметить, как вы. Нужно только настроение, остальное — по желанию.';

  @override
  String get homeCancel => 'Отмена';

  @override
  String get homeSaveCheckIn => 'Сохранить отметку';

  @override
  String get homeScaleEnergyQuestion => 'Сколько у вас энергии?';

  @override
  String get homeEnergyLow => 'Мало';

  @override
  String get homeEnergySteady => 'Ровно';

  @override
  String get homeEnergyHigh => 'Много';

  @override
  String get homeScaleSleepQuestion => 'Как вам спалось прошлой ночью?';

  @override
  String get homeSleepPoorly => 'Плохо';

  @override
  String get homeSleepLightly => 'Чутко';

  @override
  String get homeSleepOkay => 'Нормально';

  @override
  String get homeSleepWell => 'Хорошо';

  @override
  String get homeScaleStressQuestion => 'Сколько стресса было сегодня?';

  @override
  String get homeStressVeryLittle => 'Совсем мало';

  @override
  String get homeStressSome => 'Немного';

  @override
  String get homeStressQuiteALot => 'Довольно много';

  @override
  String get homeChooseOne => 'Выберите вариант';

  @override
  String get homeOptional => 'Необязательно';

  @override
  String get homeNoteLabel => 'Хотите что-то запомнить? (необязательно)';

  @override
  String get homeNoteHint => 'Слово или пара строк о сегодняшнем дне';

  @override
  String get homeNoteHelper => 'Эту заметку видите только вы.';

  @override
  String get homeCheckInPrivacy =>
      'Отметки помогают со временем замечать закономерности. Они видны только вам и не являются диагнозом. Пропускайте всё, что хотите.';

  @override
  String get homeSupportSheetTitle => 'Не нужно справляться с этим в одиночку';

  @override
  String get homeSupportSheetBody =>
      'Ваша отметка сохранена. То, что вы написали, звучит очень тяжело. Если вы можете поддаться мыслям о том, чтобы навредить себе, или вы сейчас не в безопасности, пожалуйста, поговорите с кем-нибудь прямо сейчас.';

  @override
  String get homeCall => 'Позвонить';

  @override
  String get homeMoreHelp => 'Другие способы получить помощь';

  @override
  String get homeBackToHome => 'На главную';

  @override
  String get homeNotEmergency =>
      'Mettafy — не экстренная служба и не отслеживает отметки.';

  @override
  String get homeConnectionError =>
      'Проверьте подключение и попробуйте ещё раз.';

  @override
  String get homeMarkAllRead => 'Отметить все как прочитанные';

  @override
  String get homeNotificationSettings => 'Настройки уведомлений';

  @override
  String get homeNotificationsNew => 'Новые';

  @override
  String get homeNotificationsEarlier => 'Ранее';

  @override
  String get homeAllCaughtUpSentence => 'Вы всё просмотрели.';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count новых с вашего последнего визита.',
      many: '$count новых с вашего последнего визита.',
      few: '$count новых с вашего последнего визита.',
      one: '$count новое с вашего последнего визита.',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title. $body. $when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return 'Не прочитано. $title. $body. $when';
  }

  @override
  String get homeNotificationPrivacy =>
      'Уведомления на экране блокировки никогда не показывают результаты, имена специалистов или текст разговоров.';

  @override
  String get homeFilterAll => 'Все';

  @override
  String get homeFilterUnread => 'Непрочитанные';

  @override
  String homeFilterUnreadCount(int count) {
    return 'Непрочитанные · $count';
  }

  @override
  String get homeAllCaughtUp => 'Вы всё просмотрели';

  @override
  String get homeAllCaughtUpBody =>
      'Здесь появятся новые напоминания и обновления.';

  @override
  String get homeNothingHereYet => 'Здесь пока пусто';

  @override
  String get homeNothingHereYetBody =>
      'Здесь появятся напоминания, новости о записях и еженедельный обзор.';

  @override
  String get homeShowAll => 'Показать все';

  @override
  String get homeNotificationsLoadError => 'Не удалось загрузить уведомления';

  @override
  String get homeJustNow => 'Только что';

  @override
  String homeMinutesAgo(int minutes) {
    return '$minutes мин назад';
  }

  @override
  String homeHoursAgo(int hours) {
    return '$hours ч назад';
  }

  @override
  String get homeYesterday => 'Вчера';

  @override
  String get homeSkyNoteWaiting =>
      'Ниже вас ждёт записка, которую вы оставили себе вчера вечером.';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минута',
    );
    return '$_temp0 практики на этой неделе. Всё складывается.';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count дней',
      few: '$count дня',
      one: '$count день',
    );
    return 'На этой неделе вы отмечались $_temp0.';
  }

  @override
  String get homeSkyFresh => 'Сегодня достаточно одного маленького шага.';

  @override
  String get homeSkyCaredToday => 'Сегодня вы уже нашли время для себя.';

  @override
  String get homeMoodReplyLow =>
      'Спасибо, что рассказали. Пусть сегодняшний день будет простым и бережным.';

  @override
  String get homeMoodReplyOkay =>
      'Спасибо за отметку. Вот кое-что, чтобы почувствовать опору.';

  @override
  String get homeMoodReplyHigh =>
      'Чудесно. Давайте поможем этому чувству задержаться.';

  @override
  String get homeSupportStripTitle => 'Хотите с кем-то поговорить?';

  @override
  String get homeSupportStripBody =>
      'Бесплатная конфиденциальная поддержка доступна в любое время.';

  @override
  String get homeSupportStripAction => 'Поддержка';

  @override
  String get homeMomentEyebrow => 'Ваш момент на сегодня';

  @override
  String get homeMomentWhyLow =>
      'Что-то небольшое и спокойное, когда на душе тяжело. Здесь нельзя ошибиться.';

  @override
  String get homeMomentWhyHigh =>
      'Хорошие моменты длятся дольше, если остановиться и заметить их.';

  @override
  String get homeMomentDone =>
      'На сегодня готово. Всё, что сверху, — приятный бонус.';

  @override
  String get homeMomentBegin => 'Начать';

  @override
  String get homeMomentOtherIdeas => 'Другие идеи';

  @override
  String get homeMomentFewerIdeas => 'Меньше идей';

  @override
  String get homeMomentOrIfYouPrefer => 'Или, если хотите';

  @override
  String get homeMomentAllDone =>
      'План на сегодня выполнен. Всё, что сверху, — приятный бонус.';

  @override
  String get homeMomentExplore => 'Все практики';

  @override
  String get homeSkyTitle => 'Ваше небо';

  @override
  String get homeSkyStay => 'Звёзды остаются. Навсегда.';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count момента заботы о себе',
      many: '$count моментов заботы о себе',
      few: '$count момента заботы о себе',
      one: '$count момент заботы о себе',
      zero: 'До первой звезды — всего один момент',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return 'Каждая практика и отметка добавляют звезду. Новое созвездие появится, когда звёзд станет $next.';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count звезды',
      many: '$count звёзд',
      few: '$count звезды',
      one: '$count звезда',
    );
    return '$_temp0, по одной на каждый момент заботы';
  }

  @override
  String get homeFollowEyebrow => 'Возвращаемся к прошлому разговору';

  @override
  String get homeFollowBetter => 'Лучше, чем ожидалось';

  @override
  String get homeFollowStill => 'Всё ещё на душе';

  @override
  String get homeFollowTalk => 'Обсудить';

  @override
  String get homeFollowBetterReply =>
      'Хорошо, что всё прошло лучше, чем вы опасались. Это стоит запомнить на следующий раз.';

  @override
  String get homeFollowStillReply =>
      'Это нормально. Иногда помогает отложить это на несколько минут, а можно и поговорить об этом.';

  @override
  String get homePatternEyebrow => 'Ваша закономерность складывается';

  @override
  String get homePatternBadge => 'Что помогает вам больше всего · скоро';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count отметки',
      many: '$count отметок',
      few: '$count отметки',
      one: '$count отметка',
    );
    return 'Ещё $_temp0 — и здесь появится ваша первая закономерность, например, какая практика делает ваши вечера лучше.';
  }

  @override
  String get homePatternReadyTitle => 'Ваша первая закономерность готова';

  @override
  String get homePatternReadyBody =>
      'Посмотрите, что обычно делает ваши дни лучше, по вашим собственным отметкам.';

  @override
  String get homeThoughtEyebrow => 'Мысль дня';

  @override
  String get homeThoughtAnother => 'Другая мысль';

  @override
  String get homeThought1Head => 'Назовите чувство — и станет легче.';

  @override
  String get homeThought1Body =>
      'Когда чувство облечено в слова, оно может показаться чуть меньше.';

  @override
  String get homeThought2Head => 'Отдых — тоже часть пути.';

  @override
  String get homeThought2Body =>
      'Пауза сейчас — это то, что позволяет идти дальше потом.';

  @override
  String get homeThought3Head => 'Дыхание всегда с вами.';

  @override
  String get homeThought3Body => 'Медленный выдох помогает телу успокоиться.';

  @override
  String get homeThought4Head => 'Малое тоже считается.';

  @override
  String get homeThought4Body =>
      'Две минуты доброты к себе — это всё равно доброта.';

  @override
  String get homeThought5Head => 'Чувства — гости.';

  @override
  String get homeThought5Body => 'Они приходят, остаются ненадолго и уходят.';

  @override
  String get homeThought6Head => 'Будьте себе другом.';

  @override
  String get homeThought6Body =>
      'Что бы вы сказали близкому человеку, у которого был такой же день? Попробуйте сказать это себе.';

  @override
  String get homeThought7Head => 'Заметьте что-то хорошее.';

  @override
  String get homeThought7Body =>
      'Не обязательно большое. Тёплая чашка, доброе слово, кусочек неба.';

  @override
  String get homeNoteEyebrowWrite => 'Записка себе на завтра';

  @override
  String get homeNoteEyebrowRead => 'Записка со вчерашнего вечера';

  @override
  String get homeNotePrompt => 'Оставьте одну тёплую строчку на утро';

  @override
  String get homeTomorrowNoteHint => 'Сегодня всё получилось. Не торопитесь.';

  @override
  String get homeNoteSave => 'Сохранить на завтра';

  @override
  String get homeNoteSaved => 'Сохранено. Записка будет ждать вас утром.';

  @override
  String get homeNoteChange => 'Написать новую';

  @override
  String homeNoteWritten(String time) {
    return 'Вы написали это в $time';
  }

  @override
  String get homeNoteNotSaved =>
      'Записку не удалось сохранить. Попробуйте ещё раз.';

  @override
  String get homeRhythmTitle => 'Когда вам удобно получать мягкое напоминание?';

  @override
  String get homeRhythmBody =>
      'Только в выбранное вами время и не чаще двух раз в день. Это можно изменить в любой момент в Настройках.';

  @override
  String get homeRhythmMornings => 'Утром';

  @override
  String get homeRhythmEvenings => 'Вечером';

  @override
  String get homeRhythmBoth => 'Оба';

  @override
  String get homeRhythmNotNow => 'Не сейчас';

  @override
  String get homeRhythmSaved =>
      'Готово. Время можно изменить в любой момент в Настройках.';

  @override
  String get homeRhythmOff =>
      'Без напоминаний. Mettafy рядом, когда бы вы его ни открыли.';

  @override
  String homeCompany(int count) {
    return 'За последний час людей, нашедших спокойную минуту с Mettafy: $count';
  }

  @override
  String get homeWeekMoodDays => 'Настроение в дни отметок';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day: $mood';
  }

  @override
  String get homeWeekNoCheckIn => 'без отметки';

  @override
  String homeTomorrowEyebrow(String day) {
    return 'Завтра · $day';
  }

  @override
  String get homeTomorrowWaits => 'Это будет здесь, когда вам будет удобно.';

  @override
  String get insRangeWeek => 'Неделя';

  @override
  String get insRangeMonth => 'Месяц';

  @override
  String get insRangeQuarter => '3 месяца';

  @override
  String get insRangeWeekPhrase => 'эту неделю';

  @override
  String get insRangeMonthPhrase => 'последние четыре недели';

  @override
  String get insRangeQuarterPhrase => 'последние три месяца';

  @override
  String insPeriod(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insMetricMood => 'Настроение';

  @override
  String get insMetricSleep => 'Сон';

  @override
  String get insMetricStress => 'Стресс';

  @override
  String get insMetricEnergy => 'Энергия';

  @override
  String get insMetricPractice => 'Практика';

  @override
  String get insMetricCheckins => 'Отметки';

  @override
  String get insLegendMood => 'Настроение, самооценка';

  @override
  String get insLegendSleep => 'Сон, часы (примерно)';

  @override
  String get insLegendStress => 'Стресс, самооценка';

  @override
  String get insLegendEnergy => 'Энергия, самооценка';

  @override
  String get insLegendPractice => 'Практика, минуты';

  @override
  String get insLegendCheckins => 'Отметки';

  @override
  String insMinutes(int count) {
    return '$count мин';
  }

  @override
  String get insCheckedIn => 'Отметка есть';

  @override
  String get insNoCheckIn => 'Без отметки';

  @override
  String insDaysOfTotal(int count, int total) {
    return '$count из $total дн.';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$count из $total';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String get insYouAddedNote => 'Вы добавили заметку.';

  @override
  String get insUsualForming => 'Ваш обычный диапазон ещё формируется.';

  @override
  String insUsualClose(String value) {
    return 'Близко к вашему обычному уровню ($value).';
  }

  @override
  String insUsualLower(String value) {
    return 'Немного ниже вашего обычного уровня ($value).';
  }

  @override
  String insUsualHigher(String value) {
    return 'Немного выше вашего обычного уровня ($value).';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric: нет записей за $range.';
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
    return '$metric за $range. Минимум $low — $lowDay, максимум $high — $highDay. $baseline';
  }

  @override
  String insChartEvent(String day, String note) {
    return '$day, $note';
  }

  @override
  String insChartWithMarkers(String summary, String markers) {
    return '$summary Отмечено: $markers';
  }

  @override
  String get insSeeTrend => 'Смотреть тренд';

  @override
  String get insFindProfessional => 'Найти специалиста';

  @override
  String get insSignInToContinue => 'Войдите, чтобы продолжить';

  @override
  String get insStateReady => 'Обзор с данными';

  @override
  String get insStateLoading => 'Загрузка';

  @override
  String get insStateEmpty => 'Пусто · отметок пока нет';

  @override
  String get insStateInsufficient => 'Формируется база · меньше 3 отметок';

  @override
  String get insStateConsent => 'Нужно согласие на тренды';

  @override
  String get insStateUpgrade => 'Нужен Mettafy Pro · обзор за 3 месяца';

  @override
  String get insStateError => 'Ошибка';

  @override
  String get insSectionMoodStress => 'Настроение и стресс';

  @override
  String get insSectionMoodStressDesc =>
      'Средние значения и число дней с заметками (сами заметки — никогда)';

  @override
  String get insSectionSleep => 'Сон';

  @override
  String get insSectionSleepDesc =>
      'Среднее число часов и ночи ниже вашего обычного уровня';

  @override
  String get insSectionPractice => 'Практика и распорядок';

  @override
  String get insSectionPracticeDesc => 'Сеансы и минуты';

  @override
  String get insSectionCheckins => 'Регулярность отметок';

  @override
  String get insSectionCheckinsDesc => 'Сколько дней вы отмечались';

  @override
  String get insSectionNotes => 'Ваши заметки в отметках';

  @override
  String get insSectionNotesDesc =>
      'По умолчанию выключено. Заметки остаются личными, если вы их не добавите';

  @override
  String get insSectionScreenings => 'Результаты скринингов';

  @override
  String get insSectionScreeningsDesc =>
      'Только последние результаты. Результат скрининга, а не диагноз';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary В сравнении с показателем «$metric»: $reading';
  }

  @override
  String get insLegendUsualRange => 'Ваш обычный диапазон';

  @override
  String get insLegendNoted => 'Ваша заметка';

  @override
  String get insTableUsualForming => 'Обычный уровень формируется';

  @override
  String get insTableNearUsual => 'Около обычного';

  @override
  String get insTableAboveUsual => 'Выше обычного';

  @override
  String get insTableBelowUsual => 'Ниже обычного';

  @override
  String get insTableDay => 'День';

  @override
  String get insTableDate => 'Дата';

  @override
  String get insTableCompared => 'По сравнению с обычным';

  @override
  String get insTableNoEntry => 'Нет записи';

  @override
  String get insTableNotEstimated => 'Не оценивается';

  @override
  String get insTimeRange => 'Период';

  @override
  String get insCaptionWeek => 'Эта неделя';

  @override
  String get insCaptionMonth => 'Последние 4 недели';

  @override
  String get insCaptionQuarter => 'Последние 3 месяца';

  @override
  String insOpenTrend(String metric) {
    return '$metric, открыть подробный тренд';
  }

  @override
  String insCheckinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count отметки',
      many: '$count отметок',
      few: '$count отметки',
      one: '$count отметка',
    );
    return '$_temp0';
  }

  @override
  String insTwoSentences(String first, String second) {
    return '$first $second';
  }

  @override
  String get insOutOfFive => 'из 5';

  @override
  String insUsualFormingProgress(String progress) {
    return 'Обычный диапазон формируется · $progress';
  }

  @override
  String get insHeatLess => 'Меньше';

  @override
  String get insHeatMoreMinutes => 'Больше минут';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return 'Практика в $days дн. из последних $total';
  }

  @override
  String get insCheckinConsistency => 'Регулярность отметок';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return 'Отметки в $days дн. из последних $total';
  }

  @override
  String get insMissedDaysNote =>
      'Пропущенные дни — это нормально. Тренды строятся по тому, что есть, и никогда не заполняют пробелы догадками.';

  @override
  String get insPersonalGoals => 'Личные цели';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title: $caption';
  }

  @override
  String get insHowWorkedOut => 'Как это рассчитано';

  @override
  String get insHideHowWorkedOut => 'Скрыть, как это рассчитано';

  @override
  String get insFactUsed => 'Что учтено';

  @override
  String get insFactWhen => 'Когда';

  @override
  String get insFactMayMean => 'Что это может значить';

  @override
  String get insFactCannotTell => 'О чём это не скажет';

  @override
  String get insNotNow => 'Не сейчас';

  @override
  String get insReviewPromptNote =>
      'Это предложение, а не диагноз. Ничего не передаётся без вашего решения.';

  @override
  String get insInsufficientTitle => 'Почти хватает для тренда';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count отметки',
      many: '$count отметок',
      few: '$count отметки',
      one: '$count отметка',
      two: 'Две отметки',
      zero: 'Отметок нет',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё $count',
      many: 'Ещё $count',
      few: 'Ещё $count',
      one: 'Ещё $count',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return '$soFar — пока что. $more — и мы сможем нарисовать вашу первую линию без догадок.';
  }

  @override
  String get insCheckInNow => 'Отметиться сейчас';

  @override
  String get insInsufficientNote =>
      'Мы никогда не заполняем пробелы догадками.';

  @override
  String get insConsentTitle => 'Включите тренды и выводы';

  @override
  String get insConsentBody =>
      'Выводы сравнивают ваши отметки и практики с вашим обычным уровнем и подсказывают закономерности. Никому ничего не передаётся.';

  @override
  String get insConsentCta => 'Включить выводы';

  @override
  String get insConsentNote =>
      'Это можно выключить в любой момент в настройках конфиденциальности.';

  @override
  String get insErrorTitle => 'Не удалось загрузить выводы';

  @override
  String get insErrorBody =>
      'Проблема на нашей стороне или с подключением. Ваши данные в безопасности.';

  @override
  String get insTryAgain => 'Попробовать снова';

  @override
  String get insErrorNote =>
      'Всё ещё не работает? Отметки, сделанные сейчас, добавятся, когда всё восстановится.';

  @override
  String get insEmptyTitle => 'Ваши тренды начинаются здесь';

  @override
  String get insEmptyBody =>
      'Отметьтесь несколько раз, и эта страница наполнится вашими собственными закономерностями: настроение, сон и практика.';

  @override
  String get insEmptyCta => 'Сделать первую отметку';

  @override
  String get insEmptyNote => 'Это займёт около десяти секунд.';

  @override
  String insCheckinsDone(int done, int total) {
    return 'Сделано отметок: $done из $total';
  }

  @override
  String get insLoading => 'Загружаем выводы';

  @override
  String get insStatePickerTitle => 'Превью состояния выводов';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first и $second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day: $note';
  }

  @override
  String get insCompareWith => 'Сравнить с';

  @override
  String get insUsualFormingTitle => 'Ваш обычный диапазон ещё формируется';

  @override
  String insUsualFormingBody(String metric) {
    return 'Мы рассчитываем его по 14 дням ваших оценок (показатель: $metric). До тех пор линия показывает только то, что вы ввели, и мы ничего не сравниваем.';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return 'Обычный диапазон: $progress';
  }

  @override
  String insDaysAWeek(String count) {
    return '$count дн. в неделю';
  }

  @override
  String insPerWeek(String value) {
    return '$value в неделю';
  }

  @override
  String get insComparedWithUsual => 'По сравнению с обычным';

  @override
  String get insYourUsual => 'Ваш обычный уровень';

  @override
  String get insUsualExplained =>
      'Ваш обычный уровень — это середина ваших собственных записей за четыре недели до текущей.';

  @override
  String get insExplainShows => 'Что это показывает';

  @override
  String get insExplainNotShow => 'Чего это не показывает';

  @override
  String get insExplainNext => 'Что можно сделать дальше';

  @override
  String get insThingsNoted => 'Ваши заметки';

  @override
  String get insNothingNoted =>
      'За этот период заметок нет. Дни, когда вы добавляете заметку к отметке, отмечаются здесь и на графике; сама заметка остаётся личной.';

  @override
  String get insKeepItGoing => 'Так держать';

  @override
  String get insRelatedActivities => 'Похожие занятия';

  @override
  String insActivityMeta(int minutes, String category) {
    return '$minutes мин · $category';
  }

  @override
  String get insShareView => 'Поделиться этим со специалистом';

  @override
  String get insReportWeekly => 'Недельный отчёт';

  @override
  String get insReportMonthly => 'Месячный отчёт';

  @override
  String get insReportQuarterly => 'Сводка за три месяца';

  @override
  String get insExportCopied =>
      'Сводка скопирована. Экспорт в PDF в этой версии пока недоступен.';

  @override
  String get insQuarterlyUpgradeTitle =>
      'Квартальный отчёт доступен в Mettafy Pro';

  @override
  String get insUseMonthlyReport => 'Открыть месячный отчёт';

  @override
  String get insReportLoadFailed => 'Не удалось загрузить отчёт';

  @override
  String get insCheckConnection =>
      'Проверьте подключение и попробуйте ещё раз.';

  @override
  String get insReportLoading => 'Загружаем отчёт';

  @override
  String get insStatCheckins => 'Отметки';

  @override
  String get insStatPractice => 'Практика';

  @override
  String get insStatAvgSleep => 'Средний сон';

  @override
  String get insWentWell => 'Что получилось';

  @override
  String get insWorthNoticing => 'На что обратить внимание';

  @override
  String get insSuggestionNextWeek => 'ИДЕЯ НА СЛЕДУЮЩУЮ НЕДЕЛЮ';

  @override
  String get insSuggestion => 'ИДЕЯ';

  @override
  String get insUpdateRoutine => 'Обновить распорядок';

  @override
  String get insTryIt => 'Попробовать';

  @override
  String get insReportFootnote =>
      'Составлено по вашим отметкам и активности. Не клиническая оценка. Отчёты за неделю, месяц и три месяца имеют одинаковый формат.';

  @override
  String get insShareWithPro => 'Поделиться со специалистом';

  @override
  String get insShareIntro =>
      'Выберите, что включить. Ничего не будет отправлено, пока вы не дадите согласие ниже, а доступ можно отозвать позже.';

  @override
  String insSharedWith(String name) {
    return 'Доступ открыт: $name';
  }

  @override
  String get insSharedWithGeneric => 'Доступ открыт вашему специалисту';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видны только $count выбранного вами раздела за период $period.',
      many: 'Видны только $count выбранных вами разделов за период $period.',
      few: 'Видны только $count выбранных вами раздела за период $period.',
      one: 'Виден только $count выбранный вами раздел за период $period.',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => 'Отозвать';

  @override
  String get insWithdrawn => 'Доступ отозван. Сводка больше не доступна.';

  @override
  String get insWhatToInclude => 'Что включить';

  @override
  String get insSendTo => 'Кому отправить';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · ваша команда помощи';
  }

  @override
  String get insNobodyDownload => 'Никому — скачаю себе';

  @override
  String get insKeepCopy => 'Сохранить копию для себя';

  @override
  String get insPreviewWhatTheySee => 'Посмотреть, что увидит специалист';

  @override
  String get insPreview => 'Предпросмотр';

  @override
  String get insChooseOneSection =>
      'Чтобы продолжить, выберите хотя бы один раздел.';

  @override
  String get insShareSummary => 'Поделиться сводкой';

  @override
  String get insExportPdf => 'Экспорт в PDF';

  @override
  String insConsentAgree(String name) {
    return 'Я даю согласие поделиться этой сводкой со специалистом: $name.';
  }

  @override
  String get insConsentDetail =>
      'Будут видны только разделы выше. Я могу отозвать доступ в любой момент в настройках конфиденциальности.';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => 'Отмечено';

  @override
  String get insNotChecked => 'Не отмечено';

  @override
  String get insPreviewNotes =>
      'Ваши заметки в отметках за этот период, полностью.';

  @override
  String get insPreviewScreenings =>
      'Ваши последние результаты скринингов. Результат скрининга, а не диагноз.';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return 'Данные самонаблюдения, переданные с согласия ($name). Не клиническая оценка.';
  }

  @override
  String insNotIncluded(String sections) {
    return 'Не включено: $sections.';
  }

  @override
  String get insNotIncludedNothing => 'Не включено: ничего, всё на месте.';

  @override
  String get insTitle => 'Выводы';

  @override
  String get insWhatWeNoticed => 'Что мы заметили';

  @override
  String get insOverviewFootnote =>
      'Составлено по вашим отметкам и активности. Не клиническая оценка.';

  @override
  String get insViewAsChart => 'Показать графиком';

  @override
  String get insViewAsTable => 'Показать таблицей';

  @override
  String get insDownloadPdf => 'Скачать PDF';

  @override
  String get insWebSubtitle =>
      'Ваши собственные закономерности в сравнении с обычным уровнем. По вашим отметкам и активности.';

  @override
  String get insPreviewStates => 'Превью состояний выводов';

  @override
  String get insStatCheckinDays => 'Дни с отметками';

  @override
  String get insStatAverageSleep => 'Средний сон';

  @override
  String get insStatAverageMood => 'Среднее настроение, из 5';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source. $period.';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period. Сохраните для себя или поделитесь с кем-то из вашей команды помощи.';
  }

  @override
  String get insDownloadPdfShort => 'Скачать PDF';

  @override
  String get onbTagline => 'Больше устойчивости — день за днём';

  @override
  String get onbSplashOpening => 'Mettafy открывается';

  @override
  String onbStepOf(int step, int total) {
    return 'Шаг $step из $total';
  }

  @override
  String get onbBack => 'Назад';

  @override
  String get onbSkip => 'Пропустить';

  @override
  String get onbContinue => 'Продолжить';

  @override
  String get onbOptional => 'Необязательно';

  @override
  String get onbDone => 'Готово';

  @override
  String get onbWelcomeOrbLabel => 'Собеседник Mettafy';

  @override
  String get onbWelcomeBody =>
      'Спутник для вашего душевного состояния: отмечайте настроение, занимайтесь практиками и обращайтесь к специалисту, когда захотите.';

  @override
  String get onbCreateAccount => 'Создать аккаунт';

  @override
  String get onbHaveAccount => 'У меня уже есть аккаунт';

  @override
  String get onbWelcomeAdultsNote =>
      'Для взрослых от 18 лет. Mettafy поддерживает ваше благополучие и не заменяет профессиональную помощь.';

  @override
  String get onbProSignInLink => 'Вход для специалистов';

  @override
  String get onbAdminSignInLink => 'Вход для администраторов';

  @override
  String get onbWelcomeStoryTitle =>
      'Умный спутник для ежедневного психологического благополучия';

  @override
  String get onbWelcomeStoryBody =>
      'Скрининг, ежедневные практики и помощь живых специалистов — в одном спокойном месте. На телефоне, планшете или компьютере.';

  @override
  String get onbStoryTitle => 'Несколько вопросов, чтобы всё было под вас';

  @override
  String get onbStoryBody =>
      'Около пяти минут. Пропускайте всё, на что не хочется отвечать, и продолжайте позже на телефоне.';

  @override
  String get onbStoryPointPrivate => 'Ваши ответы видны только вам';

  @override
  String get onbStoryPointScreening =>
      'Скрининг вас поддерживает. Он никогда не ставит диагноз';

  @override
  String get onbStoryPointDevices =>
      'Начните здесь, закончите на любом устройстве';

  @override
  String get onbStoryPointTwoStep => 'Двухэтапная проверка при каждом входе';

  @override
  String get onbAccountEye => 'Аккаунт';

  @override
  String get onbAccountTitle => 'Создайте аккаунт';

  @override
  String get onbAccountBody =>
      'По электронной почте вы входите и восстанавливаете аккаунт. Её больше никто не видит.';

  @override
  String get onbAccountCta => 'Создать аккаунт';

  @override
  String get onbAccountErrorTitle => 'Не удалось создать аккаунт';

  @override
  String get onbFirstNameLabel => 'Имя';

  @override
  String get onbFirstNameHint => 'Как к вам обращаться?';

  @override
  String get onbEmailLabel => 'Электронная почта';

  @override
  String get onbEmailHint => 'you@example.com';

  @override
  String get onbPasswordLabel => 'Пароль';

  @override
  String get onbPasswordHint => 'Придумайте пароль';

  @override
  String get onbPasswordHelper =>
      'Не менее 12 символов. Хорошо подойдёт короткая фраза.';

  @override
  String get onbNameError => 'Скажите, как к вам обращаться';

  @override
  String get onbEmailRequired => 'Введите адрес электронной почты';

  @override
  String get onbEmailInvalid =>
      'Проверьте адрес. Он должен выглядеть так: you@example.com';

  @override
  String get onbPasswordError =>
      'Используйте не менее 12 символов. Хорошо подойдёт короткая фраза.';

  @override
  String get onbLoginEye => 'Вход';

  @override
  String get onbLoginTitle => 'С возвращением';

  @override
  String get onbLoginBody => 'Продолжите с того места, где остановились.';

  @override
  String get onbLoginCta => 'Войти';

  @override
  String get onbLoginForgot => 'Забыли пароль?';

  @override
  String get onbSignInStoryBody =>
      'Продолжите с того места, где остановились: ваш распорядок, отметки и всё, что вы сохранили.';

  @override
  String get onbSignInEmailInvalid => 'Проверьте адрес электронной почты';

  @override
  String get onbPasswordRequired => 'Введите пароль';

  @override
  String get onbRecoveryCodeError => 'Введите код восстановления полностью';

  @override
  String get onbCodeError => 'Введите 6 цифр из приложения-аутентификатора';

  @override
  String get onbForgotToast =>
      'Если для этой почты есть аккаунт, ссылка для сброса уже в пути.';

  @override
  String get onbProStoryTitle =>
      'Ваши клиенты — и только то, чем они решили поделиться';

  @override
  String get onbProStoryBody =>
      'Войдите в рабочее пространство Mettafy, чтобы видеть записи, переданные результаты скринингов и планы помощи.';

  @override
  String get onbProStoryPointClients => 'Клиенты решают, что вам видно';

  @override
  String get onbProStoryPointRecorded => 'Каждый доступ фиксируется';

  @override
  String get onbAdminStoryTitle => 'Управляйте Mettafy безопасно';

  @override
  String get onbAdminStoryBody =>
      'Контент, инструменты, люди и правила. Администраторы никогда не видят текст заметок и разговоров.';

  @override
  String get onbAdminStoryPointRoles =>
      'Доступ по ролям, с проверкой на сервере';

  @override
  String get onbAdminStoryPointAudit =>
      'Каждое действие записывается в журнал аудита';

  @override
  String get onbProSignInEye => 'Рабочее пространство специалиста';

  @override
  String get onbProSignInTitle => 'Вход в рабочее пространство';

  @override
  String get onbProSignInBody =>
      'Используйте подтверждённый рабочий аккаунт. Затем последует второй шаг — для защиты ваших клиентов.';

  @override
  String get onbAdminSignInEye => 'Администрирование';

  @override
  String get onbAdminSignInTitle => 'Вход в консоль администратора';

  @override
  String get onbAdminSignInBody =>
      'Используйте аккаунт администратора. При каждом входе последует второй шаг.';

  @override
  String get onbSignInErrorTitle => 'Не получилось';

  @override
  String get onbWorkEmailLabel => 'Рабочая почта';

  @override
  String get onbSignInPasswordHint => 'Ваш пароль';

  @override
  String get onbNewToMettafy => 'Впервые в Mettafy?';

  @override
  String get onbCreateAnAccount => 'Создать аккаунт';

  @override
  String get onbWorkspaceAccountsNote =>
      'Рабочие аккаунты создаёт Mettafy после проверки. Если вам нужен доступ, обратитесь к администратору вашей организации.';

  @override
  String get onbTwoStepTitle => 'Двухэтапная проверка';

  @override
  String get onbVerifyAndSignIn => 'Подтвердить и войти';

  @override
  String get onbUseAuthenticator => 'Использовать приложение-аутентификатор';

  @override
  String get onbUseRecoveryCode => 'Использовать код восстановления';

  @override
  String get onbSecondStepEye => 'Второй шаг';

  @override
  String get onbRecoveryTitle => 'Введите код восстановления';

  @override
  String get onbCodeTitle => 'Введите код из приложения';

  @override
  String get onbRecoveryBody =>
      'Используйте один из кодов восстановления, сохранённых при настройке проверки. Каждый код работает один раз.';

  @override
  String get onbCodeBody =>
      'Откройте приложение-аутентификатор и введите 6-значный код для Mettafy.';

  @override
  String get onbRecoveryCodeLabel => 'Код восстановления';

  @override
  String get onbCodeLabel => '6-значный код';

  @override
  String get onbAdminTwoStepNote =>
      'Аккаунты администраторов всегда используют двухэтапную проверку. Вход с нового устройства записывается в журнал аудита.';

  @override
  String get onbProTwoStepNote =>
      'Аккаунты специалистов всегда используют двухэтапную проверку, потому что открывают информацию, которой поделились другие люди.';

  @override
  String get onbAgeEye => 'Возраст';

  @override
  String get onbAgeTitle => 'Вам уже есть 18 лет?';

  @override
  String get onbAgeBody =>
      'Mettafy создан для взрослых. Мы спрашиваем один раз и сохраняем только ваш ответ.';

  @override
  String get onbAgeYes => 'Да, мне 18 или больше';

  @override
  String get onbAgeNo => 'Нет, мне меньше 18';

  @override
  String get onbUnderageTitle => 'Mettafy создан для взрослых';

  @override
  String get onbUnderageBody =>
      'Спасибо, что сказали. Mettafy предназначен для людей от 18 лет, поэтому мы не можем создать для вас аккаунт. Введённые вами данные не сохранены.';

  @override
  String get onbUnderageSupportTitle => 'Есть с кем поговорить — в любое время';

  @override
  String get onbUnderageSupportBody =>
      'Если на душе тяжело, бесплатная и конфиденциальная поддержка доступна прямо сейчас.';

  @override
  String get onbGetHelp => 'Получить помощь';

  @override
  String get onbUnderageBackToStart => 'Вернуться в начало';

  @override
  String get onbUnderageWrongAnswer => 'Ответ выбран по ошибке';

  @override
  String get onbLanguageEye => 'Язык';

  @override
  String get onbLanguageTitle => 'Какой язык для вас самый естественный?';

  @override
  String get onbLanguageBody =>
      'Его можно изменить в любой момент в настройках.';

  @override
  String get onbAccessTitle => 'Удобство и доступность';

  @override
  String get onbAccessBody =>
      'Настройте сейчас или в любое время в настройках.';

  @override
  String get onbAccessLargerText => 'Крупный текст';

  @override
  String get onbAccessLargerTextBody =>
      'Более крупный шрифт во всём приложении';

  @override
  String get onbAccessReduceMotion => 'Меньше анимации';

  @override
  String get onbAccessReduceMotionBody =>
      'Спокойные экраны с меньшим количеством анимации';

  @override
  String get onbAccessCaptions => 'Субтитры и расшифровки';

  @override
  String get onbAccessCaptionsBody => 'Во всех аудио- и видеосеансах';

  @override
  String get onbIntroEye => 'Как это работает';

  @override
  String get onbIntroTitle => 'Что Mettafy может делать вместе с вами';

  @override
  String get onbIntroBody =>
      'Четыре вида поддержки — вместе или по отдельности.';

  @override
  String get onbIntroUnderstandTitle => 'Понять, где вы сейчас';

  @override
  String get onbIntroUnderstandBody =>
      'Короткие проверки благополучия, которые дают общую картину, но никогда не диагноз.';

  @override
  String get onbIntroPractiseTitle => 'Практиковать понемногу каждый день';

  @override
  String get onbIntroPractiseBody =>
      'Йога, дыхание, медитация и поддержка сна — под ваш день.';

  @override
  String get onbIntroThinkTitle => 'Подумать вслух';

  @override
  String get onbIntroThinkBody =>
      'ИИ-собеседник, с которым можно всё обсудить в любое время.';

  @override
  String get onbIntroPersonTitle => 'Обратиться к человеку';

  @override
  String get onbIntroPersonBody =>
      'Психиатры, психологи и консультанты — когда нужна помощь живого человека.';

  @override
  String get onbGoalsEye => 'Ваши цели';

  @override
  String get onbGoalsTitle => 'Чего бы вам хотелось больше?';

  @override
  String get onbGoalsBody =>
      'Выберите всё, что подходит. От этого зависит ваш первый распорядок.';

  @override
  String get onbGoalSleep => 'Лучше спать';

  @override
  String get onbGoalCalm => 'Быть спокойнее';

  @override
  String get onbGoalStress => 'Справляться со стрессом';

  @override
  String get onbGoalMood => 'Поднять настроение';

  @override
  String get onbGoalFocus => 'Лучше сосредотачиваться';

  @override
  String get onbGoalHabit => 'Выработать ежедневную привычку';

  @override
  String get onbConcernsEye => 'Сейчас';

  @override
  String get onbConcernsTitle => 'Что-то тяготит вас в последнее время?';

  @override
  String get onbConcernsBody => 'Необязательно. Выберите, что подходит.';

  @override
  String get onbConcernsWhy =>
      'Зачем мы спрашиваем: эти ответы только помогают подобрать предложения. Это не диагноз, и они никому не передаются без вашего решения.';

  @override
  String get onbConcernWindingDown => 'Трудно расслабиться';

  @override
  String get onbConcernWorry => 'Тревога, которую трудно отключить';

  @override
  String get onbConcernLowEnergy => 'Мало энергии или плохое настроение';

  @override
  String get onbConcernLonely => 'Чувство одиночества';

  @override
  String get onbConcernPressure => 'Давление на работе или в учёбе';

  @override
  String get onbDayEye => 'Ваш день';

  @override
  String get onbDayTitle => 'Как выглядит ваш обычный день?';

  @override
  String get onbDayBody =>
      'Чтобы предложения приходили в удобное для вас время.';

  @override
  String get onbDayDesk => 'В основном за столом';

  @override
  String get onbDayOnFeet => 'Почти весь день на ногах';

  @override
  String get onbDayShifts => 'Смены или ненормированный график';

  @override
  String get onbDayCaring => 'Забота о близких дома';

  @override
  String get onbDayStudying => 'Учёба';

  @override
  String get onbSleepEye => 'Сон';

  @override
  String get onbSleepTitle => 'Как вам спалось в этом месяце?';

  @override
  String get onbSleepBody => 'Выберите то, что больше всего на вас похоже.';

  @override
  String get onbSleepWhy =>
      'Ответы о сне помогают подобрать время для вечернего расслабления. Можно пропустить и добавить позже.';

  @override
  String get onbSleepEasily => 'Засыпаю легко';

  @override
  String get onbSleepSlow => 'Засыпаю не сразу';

  @override
  String get onbSleepWakeNight => 'Просыпаюсь ночью';

  @override
  String get onbSleepWakeEarly => 'Просыпаюсь слишком рано';

  @override
  String get onbSleepVaries => 'По-разному';

  @override
  String get onbExperienceEye => 'Опыт';

  @override
  String get onbExperienceTitle => 'Вы пробовали йогу или медитацию?';

  @override
  String get onbExperienceBody =>
      'Правильного уровня нет. Начнём с того, где вы сейчас.';

  @override
  String get onbExperienceNew => 'Пока ни то, ни другое';

  @override
  String get onbExperienceYoga => 'Немного йоги';

  @override
  String get onbExperienceMeditation => 'Немного медитации';

  @override
  String get onbExperienceRegular => 'Практикую регулярно';

  @override
  String get onbExperienceChair => 'Предпочитаю практики сидя или на стуле';

  @override
  String get onbExperienceChairNote => 'Сначала предложим варианты на стуле';

  @override
  String get onbPrefsEye => 'Предпочтения';

  @override
  String get onbPrefsTitle => 'Чем вам было бы приятно заниматься?';

  @override
  String get onbPrefsBody =>
      'Выберите несколько для начала. Ваш распорядок будет опираться на них.';

  @override
  String get onbPrefBreathing => 'Дыхательные упражнения';

  @override
  String get onbPrefMeditation => 'Медитация с ведущим';

  @override
  String get onbPrefYoga => 'Мягкая йога';

  @override
  String get onbPrefSleepAudio => 'Аудио для сна';

  @override
  String get onbPrefJournalling => 'Вопросы для дневника';

  @override
  String get onbPrefWalks => 'Короткие прогулки';

  @override
  String get onbCheckEye => 'Проверка благополучия';

  @override
  String get onbAssessTitle => 'Короткая проверка для начала';

  @override
  String get onbAssessBody =>
      'Шестнадцать вопросов, около пяти минут. Это даёт первую картину и помогает настроить план под вас.';

  @override
  String get onbAssessCta => 'Начать проверку';

  @override
  String get onbAssessLater => 'Сделать позже';

  @override
  String get onbAssessScreeningTitle => 'Скрининг, а не диагноз';

  @override
  String get onbAssessScreeningBody =>
      'Поставить диагноз может только квалифицированный специалист.';

  @override
  String get onbAssessPauseTitle => 'Делайте паузу, когда нужно';

  @override
  String get onbAssessPauseBody =>
      'Ваши ответы сохраняются, и можно вернуться позже.';

  @override
  String get onbAssessPrivateTitle => 'Видно только вам';

  @override
  String get onbAssessPrivateBody =>
      'Никто не видит ваши ответы, если вы ими не поделитесь.';

  @override
  String get onbConsentEye => 'Согласие и конфиденциальность';

  @override
  String get onbConsentTitle => 'Ваши данные — ваш выбор';

  @override
  String get onbConsentBody =>
      'Первые два пункта нужны для работы проверки. Остальное — на ваше усмотрение.';

  @override
  String get onbConsentCta => 'Согласиться и продолжить';

  @override
  String get onbConsentWhy =>
      'Любой из пунктов можно изменить в настройках, а данные — удалить, когда захотите.';

  @override
  String get onbConsentProcess =>
      'Обрабатывать мои ответы, чтобы показать результаты';

  @override
  String get onbConsentProcessNote => 'Нужно для проверки благополучия';

  @override
  String get onbConsentPersonalise =>
      'Использовать мои ответы для персональных предложений';

  @override
  String get onbConsentPersonaliseNote => 'Нужно для персонализации';

  @override
  String get onbConsentCompanion =>
      'Разрешить ИИ-собеседнику учитывать мои результаты';

  @override
  String get onbConsentResearch =>
      'Помогать улучшать Mettafy с помощью обезличенных данных';

  @override
  String get onbConsentNeeded =>
      'Для проверки благополучия нужны первые два пункта. Продолжить можно и без проверки.';

  @override
  String get onbContinueWithoutCheck => 'Продолжить без проверки';

  @override
  String get onbMediaConsentTitle => 'Голосовые и видеоотметки';

  @override
  String get onbMediaConsentNote => 'Необязательно · спросим отдельно';

  @override
  String get onbMediaConsentBody =>
      'Позже можно будет попробовать короткие записи с подсказками. Ничего не записывается, пока вы сами не начнёте; отсутствие записи ни на что не влияет, а согласие можно отозвать в любой момент в настройках.';

  @override
  String onbQuestionOf(int number, int total) {
    return 'Вопрос $number из $total';
  }

  @override
  String get onbNextQuestion => 'Следующий вопрос';

  @override
  String get onbPauseCheck => 'Пауза — закончить позже';

  @override
  String get onbSkipQuestion => 'Пропустить вопрос';

  @override
  String get onbFinishCheck => 'Завершить проверку';

  @override
  String get onbCheckPausedToast =>
      'Ваши ответы сохранены. Вернуться к проверке можно в любой момент в разделе «Тесты».';

  @override
  String get onbAnalysingTitle => 'Сводим ваши ответы воедино';

  @override
  String get onbAnalysingBody =>
      'Это займёт несколько секунд. Ничего не покидает ваш аккаунт.';

  @override
  String get onbAnalysingCta => 'Посмотреть исходную картину';

  @override
  String get onbAnalysingReadyLabel => 'Ваша исходная картина готова';

  @override
  String get onbAnalysingWorking => 'Обработка';

  @override
  String get onbAnalysingReady => 'Готово';

  @override
  String get onbProfileEye => 'Ваш профиль благополучия';

  @override
  String get onbProfileTitle => 'Ваша исходная картина';

  @override
  String get onbProfileBody =>
      'По тому, что вы рассказали сегодня. Это скрининг, а не диагноз.';

  @override
  String get onbProfileUnavailable =>
      'Сейчас не удалось подсчитать результат проверки. Пройти её можно в любой момент в разделе «Тесты».';

  @override
  String get onbRecsEye => 'Рекомендовано для вас';

  @override
  String get onbRecsTitle => 'С чего мы предлагаем начать';

  @override
  String get onbRecsBody =>
      'Ваш план на день строится на том, что вы нам рассказали. У каждого предложения в нём указано, почему оно там.';

  @override
  String get onbRecsGoalBody =>
      'Вы выбрали это. Ваш план на день это учитывает.';

  @override
  String get onbRecsNoGoals =>
      'Вы не выбрали цель, поэтому план начинается с мягкого набора практик. У каждого предложения всё равно указано, почему оно там.';

  @override
  String get onbRoutineEye => 'Ваш первый распорядок';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'День, который укладывается в $minutes минуты',
      many: 'День, который укладывается в $minutes минут',
      few: 'День, который укладывается в $minutes минуты',
      one: 'День, который укладывается в $minutes минуту',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => 'Пока — облегчённый день';

  @override
  String get onbRoutineBody =>
      'Заменяйте или пропускайте что угодно в любой день. Облегчённый план всегда в одном касании.';

  @override
  String onbRoutineSlotBody(int minutes) {
    return 'Около $minutes мин';
  }

  @override
  String get onbRoutineCta => 'Всё отлично';

  @override
  String get onbRoutineEdit => 'Изменить распорядок';

  @override
  String get onbRoutineEmpty =>
      'Пока ничего не запланировано. Добавьте что-нибудь небольшое в разделе «Моё благополучие», когда захотите.';

  @override
  String get onbEditRoutineTitle => 'Измените первый распорядок';

  @override
  String get onbEditRoutineBody =>
      'Оставьте то, что помогает. Позже можно заменить или пропустить что угодно в любой день.';

  @override
  String get onbDoneEye => 'Всё готово';

  @override
  String get onbDoneTitleShort => 'Можно начинать';

  @override
  String onbDoneTitle(String name) {
    return 'Можно начинать, $name';
  }

  @override
  String get onbDoneBody =>
      'Ваш распорядок начинается сегодня, а собеседник рядом, когда захочется поговорить.';

  @override
  String get onbGoHome => 'На главную';

  @override
  String get onbChapterAccount => 'Аккаунт';

  @override
  String get onbChapterAboutYou => 'О вас';

  @override
  String get onbChapterCheck => 'Проверка';

  @override
  String get onbChapterPlan => 'Ваш план';

  @override
  String get setupCardTitle => 'Настройте Mettafy под себя';

  @override
  String get setupCardBody =>
      'Три коротких раздела, чтобы советы подходили именно вам. В любом порядке, когда удобно.';

  @override
  String get setupAboutTime => 'Около 2 минут';

  @override
  String get setupCheckTime => 'Около 5 минут';

  @override
  String get setupRoutineTime => 'Около 1 минуты';

  @override
  String setupProgress(int done, int total) {
    return 'Готово: $done из $total';
  }

  @override
  String get setupNotNow => 'Не сейчас';

  @override
  String get setupDoneTitle => 'Всё готово';

  @override
  String get setupDoneBody =>
      'Теперь Mettafy учитывает то, что вы рассказали. Изменить можно в любое время в настройках.';

  @override
  String get setupGotIt => 'Понятно';

  @override
  String get setupSaved => 'Сохранено. Теперь советы учитывают это.';

  @override
  String get profSlotMorning => 'Утро';

  @override
  String get profSlotMorningDetail => 'Мягкая растяжка и отметка';

  @override
  String get profSlotMidday => 'Полдень';

  @override
  String get profSlotMiddayDetail => 'Короткая дыхательная перезагрузка';

  @override
  String get profSlotEvening => 'Вечер';

  @override
  String get profSlotEveningDetail => 'Как прошёл день?';

  @override
  String get profSlotWindDown => 'Перед сном';

  @override
  String get profSlotWindDownDetail => 'Сканирование тела для сна';

  @override
  String get profTopicAppointments => 'Напоминания о записях';

  @override
  String get profTopicAppointmentsDetail => 'За день и за 10 минут до начала';

  @override
  String get profTopicResults => 'Готовые результаты';

  @override
  String get profTopicResultsDetail =>
      'Когда результат проверки или отчёт готов';

  @override
  String get profTopicInsights => 'Обзор недели';

  @override
  String get profTopicInsightsDetail =>
      'В воскресенье вечером — короткий взгляд на вашу неделю';

  @override
  String get profTopicCompanion => 'Напоминания от собеседника';

  @override
  String get profTopicCompanionDetail =>
      'Иногда — предложение продолжить разговор';

  @override
  String get profConsentAccountTitle => 'Работа аккаунта';

  @override
  String get profConsentAccountBody =>
      'Хранить мой профиль, отметки и результаты, чтобы Mettafy работал для меня.';

  @override
  String get profConsentPersonalisationTitle => 'Персональные предложения';

  @override
  String get profConsentPersonalisationBody =>
      'Использовать мои ответы и активность для распорядка, предложений и трендов.';

  @override
  String get profConsentClinicalTitle => 'Доступ для моего специалиста';

  @override
  String profConsentClinicalBody(String pro) {
    return 'Доступ для: $pro. Только результаты и сводки, которые я выберу, и только для записанных консультаций.';
  }

  @override
  String get profConsentAiTitle => 'Обработка с помощью ИИ';

  @override
  String get profConsentAiBody =>
      'Разрешить ИИ-собеседнику читать мои результаты и отметки, чтобы отвечать мне. Это не врач.';

  @override
  String get profConsentAudioTitle => 'Запись голоса';

  @override
  String get profConsentAudioBody =>
      'Записывать мой голос для голосовых отметок. Не хранится, если я не решу иначе; в этом случае удаляется через 7 дней.';

  @override
  String get profConsentVideoTitle => 'Запись видео';

  @override
  String get profConsentVideoBody =>
      'Записывать видео для отметки. Только для этого сеанса, никогда не анализируется на эмоции.';

  @override
  String get profConsentRemindersTitle => 'Напоминания';

  @override
  String get profConsentRemindersBody =>
      'Присылать мне мягкие напоминания о распорядке и записях.';

  @override
  String get profConsentImprovementTitle => 'Помощь в улучшении Mettafy';

  @override
  String get profConsentImprovementBody =>
      'Использовать обезличенные агрегированные данные для исследований и улучшения продукта. Мои клинические данные и медиафайлы никогда не используются для обучения моделей.';

  @override
  String get profYourProfessional => 'ваш специалист';

  @override
  String get profViaOnboarding => 'Знакомство';

  @override
  String get profViaSettings => 'Настройки';

  @override
  String get profViaVoiceCheckIn => 'Голосовая отметка';

  @override
  String get profViaBooking => 'Запись';

  @override
  String get profViaCompanion => 'Собеседник';

  @override
  String get profRetRecordings => 'Голосовые и видеозаписи';

  @override
  String get profRetRecordingsKept => 'Не хранятся, если вы не решите иначе';

  @override
  String get profRetRecordingsDetail =>
      'Если вы сохраните запись, она удалится через 7 дней.';

  @override
  String get profRetConversations => 'Разговоры с собеседником';

  @override
  String get profRetConversationsKept => 'Пока вы их не удалите';

  @override
  String get profRetConversationsDetail =>
      'Удаляйте любой или все сразу в любой момент.';

  @override
  String get profRetCheckIns => 'Отметки и настроение';

  @override
  String get profRetWhileOpen => 'Пока ваш аккаунт активен';

  @override
  String get profRetDeletedWithAccount => 'Удаляются вместе с аккаунтом.';

  @override
  String get profRetScreening => 'Результаты скринингов';

  @override
  String get profRetClinicalNotes => 'Клинические заметки';

  @override
  String get profRetClinicalNotesKept => 'Как требует закон';

  @override
  String get profRetClinicalNotesDetail =>
      'Пишет и хранит ваш специалист по правилам ведения медицинской документации.';

  @override
  String get profSeeYou => 'Вы';

  @override
  String get profSeeYouSees => 'Всё в вашем аккаунте.';

  @override
  String get profSeePro => 'Ваш специалист';

  @override
  String get profSeeProSees =>
      'Только то, чем вы поделились для записанной консультации. Доступ прекращается, когда вы его закрываете.';

  @override
  String get profSeeProNever =>
      'Ваши разговоры с собеседником, если вы не поделились сводкой.';

  @override
  String get profSeeAi => 'ИИ-собеседник';

  @override
  String get profSeeAiSees =>
      'Ваши результаты и отметки, пока включена обработка с помощью ИИ.';

  @override
  String get profSeeAiNever =>
      'Клинические заметки. Может читать план помощи, которым поделились, но никогда его не меняет.';

  @override
  String get profSeeAdmins => 'Администраторы Mettafy';

  @override
  String get profSeeAdminsSees =>
      'Статус аккаунта и события безопасности — для контроля.';

  @override
  String get profSeeAdminsNever =>
      'Содержание любых заметок, результатов или разговоров.';

  @override
  String get profSeeOthers => 'Работодатели и другие';

  @override
  String get profSeeOthersSees => 'Ничего о вас.';

  @override
  String get profSeeOthersNever => 'Никаких индивидуальных данных, никогда.';

  @override
  String get profGrantNothing => 'Сейчас ничего';

  @override
  String get profGrantCatScreening => 'результаты скринингов';

  @override
  String get profGrantCatTrends => 'тренды';

  @override
  String get profGrantCatAiSummaries => 'сводки ИИ';

  @override
  String get profGrantCatCheckIns => 'отметки';

  @override
  String get profGoalSleep => 'Лучше спать';

  @override
  String get profGoalCalm => 'Быть спокойнее';

  @override
  String get profGoalStress => 'Справляться со стрессом';

  @override
  String get profGoalMood => 'Поднять настроение';

  @override
  String get profGoalFocus => 'Лучше сосредотачиваться';

  @override
  String get profGoalHabit => 'Выработать ежедневную привычку';

  @override
  String get profDeviceBrowser => 'Этот браузер';

  @override
  String get profDevicePhone => 'Этот телефон';

  @override
  String get profDeviceIos => 'Этот iPhone или iPad';

  @override
  String get profDeviceWindows => 'Этот компьютер с Windows';

  @override
  String get profDeviceMac => 'Этот Mac';

  @override
  String get profDeviceOther => 'Это устройство';

  @override
  String get profDeviceActiveNow => 'Активно сейчас';

  @override
  String get profTopicAll => 'Все';

  @override
  String get profTopicSleep => 'Сон';

  @override
  String get profTopicStress => 'Стресс';

  @override
  String get profTopicMood => 'Настроение';

  @override
  String get profTopicCare => 'Получение помощи';

  @override
  String get profTopicPrivacy => 'Конфиденциальность';

  @override
  String get profGuideSleepTitle =>
      'Почему на расслабление перед сном нужно время';

  @override
  String get profGuideSleepSummary =>
      'Что происходит за час до сна и три небольших способа помочь этому.';

  @override
  String get profGuideSleepBody1 =>
      'Тело начинает готовиться ко сну задолго до того, как вы ложитесь. Яркие экраны, рабочие сообщения и суетливые мысли могут сдвинуть этот процесс.';

  @override
  String get profGuideSleepBody2 =>
      'Попробуйте фиксированное время для расслабления, приглушённый свет после него и короткое сканирование тела, когда уже лежите в постели.';

  @override
  String get profGuideSleepBody3 =>
      'Если проблемы со сном длятся несколько недель или влияют на ваши дни, поговорите со специалистом.';

  @override
  String get profGuideStressTitle => 'Стресс: что это и что помогает';

  @override
  String get profGuideStressSummary =>
      'Стресс — нормальная реакция. Вот как заметить его вовремя и снизить.';

  @override
  String get profGuideStressBody1 =>
      'Короткие вспышки стресса помогают действовать. Когда он не отпускает, страдают сон, настроение и концентрация.';

  @override
  String get profGuideStressBody2 =>
      'Медленное дыхание с удлинённым выдохом, короткая прогулка или попытка назвать свои чувства могут снизить его за несколько минут.';

  @override
  String get profGuideLowTitle => 'Тяжёлые дни и как их встречать';

  @override
  String get profGuideLowSummary =>
      'Маленькие шаги для дней, когда всё кажется тяжёлым.';

  @override
  String get profGuideLowBody1 =>
      'В тяжёлый день ставьте маленькие цели: стакан воды, одно сообщение другу, пять минут на улице.';

  @override
  String get profGuideLowBody2 =>
      'Если подавленное настроение держится большую часть дней две недели или дольше, специалист может помочь.';

  @override
  String get profGuideChooseTitle => 'Как выбрать специалиста';

  @override
  String get profGuideChooseSummary =>
      'Психиатр, психолог или консультант? Чем занимается каждый и как выбрать.';

  @override
  String get profGuideChooseBody1 =>
      'Психиатры — врачи, которые могут ставить диагноз и назначать лекарства. Психологи и консультанты ведут разговорную терапию.';

  @override
  String get profGuideChooseBody2 =>
      'Можно фильтровать по языку, времени суток и формату, а также сменить специалиста в любой момент.';

  @override
  String get profGuideScreeningTitle => 'Что значит результат скрининга';

  @override
  String get profGuideScreeningSummary =>
      'Результат скрининга — отправная точка для разговора, а не диагноз.';

  @override
  String get profGuideScreeningBody1 =>
      'Опросники указывают на области, которым стоит уделить внимание. Поставить диагноз может только квалифицированный специалист.';

  @override
  String get profGuideScreeningBody2 =>
      'Результаты показываются в нейтральных диапазонах, и вы решаете, кто их увидит.';

  @override
  String get profGuideDataTitle => 'Ваши данные — ваш выбор';

  @override
  String get profGuideDataSummary =>
      'Что хранит Mettafy, как долго и как забрать данные с собой.';

  @override
  String get profGuideDataBody1 =>
      'Для каждого использования ваших данных есть отдельное согласие, и любое необязательное можно выключить.';

  @override
  String get profGuideDataBody2 =>
      'Экспортируйте копию или запросите удаление в разделе Настройки → Конфиденциальность и данные.';

  @override
  String get profFaqTherapyQ => 'Заменяет ли Mettafy терапию?';

  @override
  String get profFaqTherapyA =>
      'Нет. Mettafy поддерживает ваше благополучие каждый день и помогает обратиться к квалифицированным специалистам. Приложение не ставит диагнозы и не лечит.';

  @override
  String get profFaqClinicianQ => 'ИИ-собеседник — это врач?';

  @override
  String get profFaqClinicianA =>
      'Нет. Собеседник — это ИИ. Может помочь поразмышлять и подобрать занятия, а когда это будет полезно, направит вас к людям.';

  @override
  String get profFaqWatchQ => 'Кто-нибудь следит за моими разговорами?';

  @override
  String get profFaqWatchA =>
      'Никто не отслеживает ваши разговоры в реальном времени. Mettafy — не экстренная служба. Если нужна срочная помощь, откройте «Помощь сейчас».';

  @override
  String get profFaqResultsQ => 'Кто видит мои результаты?';

  @override
  String get profFaqResultsA =>
      'Только вы, если вы сами не решите поделиться ими со специалистом для записанной консультации. Закрыть доступ можно в любой момент.';

  @override
  String get profFaqCrisisQ => 'Экстренная поддержка входит в Pro?';

  @override
  String get profFaqCrisisA =>
      'Нет. «Помощь сейчас», горячие линии и упражнения на заземление бесплатны для всех, всегда.';

  @override
  String get profFaqDeleteQ => 'Как удалить мои данные?';

  @override
  String get profFaqDeleteA =>
      'Откройте Настройки → Конфиденциальность и данные. Записи, разговоры и результаты можно удалить в один шаг, или можно удалить весь аккаунт.';

  @override
  String get profProfileTitle => 'Профиль';

  @override
  String get profSettingsTitle => 'Настройки';

  @override
  String get profDisclaimer =>
      'Mettafy поддерживает благополучие. Диагнозы приложение не ставит.';

  @override
  String get profResourcesTitle => 'Материалы';

  @override
  String get profResourcesSubtitle => 'Статьи, ответы и куда позвонить.';

  @override
  String get profGuidesHeader => 'Статьи';

  @override
  String get profCommonQuestions => 'Частые вопросы';

  @override
  String profAccountCardLabel(String name) {
    return 'Аккаунт, $name';
  }

  @override
  String get profGroupAccount => 'Аккаунт';

  @override
  String get profPlanProSubtitle =>
      'Mettafy Pro. «Помощь сейчас» всегда бесплатна';

  @override
  String get profPlanFreeSubtitle =>
      'Бесплатный тариф. «Помощь сейчас» всегда бесплатна';

  @override
  String get profGroupPrivacy => 'Конфиденциальность';

  @override
  String get profGroupPreferences => 'Предпочтения';

  @override
  String get profAppearance => 'Оформление';

  @override
  String get profGroupSupport => 'Поддержка';

  @override
  String get profHelpNow => 'Помощь сейчас';

  @override
  String get profHelpNowSubtitle =>
      'Горячие линии и заземление. Всегда бесплатно.';

  @override
  String get profSecAccount => 'Аккаунт';

  @override
  String get profSecAccountSub => 'Имя, почта, вход и устройства';

  @override
  String get profSecAccountIntro =>
      'Данные, по которым вас узнают, и устройства, на которых выполнен вход.';

  @override
  String get profSecNotifications => 'Уведомления';

  @override
  String get profSecNotificationsSub => 'Напоминания, тихие часы, пауза';

  @override
  String get profSecNotificationsIntro =>
      'Выберите, когда Mettafy может вам напоминать. Уведомления на экране блокировки никогда не показывают результаты, имена специалистов или текст разговоров.';

  @override
  String get profSecPrivacy => 'Конфиденциальность и данные';

  @override
  String get profSecPrivacySub => 'Доступ, экспорт, удаление и хранение';

  @override
  String get profSecPrivacyIntro =>
      'Ваши данные принадлежат вам. Посмотрите, что хранится, скачайте копию или попросите нас их удалить.';

  @override
  String get profSecConsents => 'Согласия';

  @override
  String get profSecConsentsSub =>
      'На что вы согласились, когда и как это изменить';

  @override
  String get profSecConsentsIntro =>
      'Для каждого использования ваших данных есть отдельное согласие. Необязательные можно выключить в любой момент, и каждое изменение фиксируется.';

  @override
  String get profSecAccessibility => 'Доступность';

  @override
  String get profSecAccessibilitySub =>
      'Размер текста, анимация, субтитры, контраст';

  @override
  String get profSecAccessibilityIntro =>
      'Сделайте Mettafy удобнее для чтения, восприятия на слух и использования. Настройки вашего устройства тоже всегда учитываются.';

  @override
  String get profSecSubscription => 'Подписка';

  @override
  String get profSecSubscriptionSub =>
      'Ваш тариф. «Помощь сейчас» всегда бесплатна';

  @override
  String get profSecSubscriptionIntro =>
      'Выберите подходящий тариф. Поддержка в экстренных ситуациях никогда не входит в тариф.';

  @override
  String get profSecLanguage => 'Язык';

  @override
  String get profSecLanguageSub => 'Язык, на котором говорит Mettafy';

  @override
  String get profSecLanguageIntro =>
      'Ещё не переведённый контент показывается на английском.';

  @override
  String get profSecAppearance => 'Оформление';

  @override
  String get profSecAppearanceSub => 'Светлая, тёмная или как на устройстве';

  @override
  String get profSecAppearanceIntro =>
      'Тёмная тема — полноценная тема, а не инверсия цветов.';

  @override
  String get profSecHelp => 'Помощь и правовая информация';

  @override
  String get profSecHelpSub =>
      'Поддержка, условия и уведомление о конфиденциальности';

  @override
  String get profSecHelpIntro =>
      'Ответы, к кому обратиться и документы, по которым работает Mettafy.';

  @override
  String get profSaveIdle => 'Сохраняется в аккаунте, на всех устройствах.';

  @override
  String get profSaveSaving => 'Сохранение…';

  @override
  String get profSaveSaved => 'Сохранено в аккаунте.';

  @override
  String get profSaveFailed =>
      'Пока не сохранено в аккаунте. На этом устройстве настройка уже действует; измените её ещё раз, когда появится подключение.';

  @override
  String get profSearchGuides => 'Поиск по статьям';

  @override
  String get profA11yTextSize => 'Размер текста';

  @override
  String profPercent(int percent) {
    return '$percent%';
  }

  @override
  String profPercentSpoken(int percent) {
    return '$percent процентов';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent%. Размер текста на устройстве добавляется сверху.';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent% · по умолчанию. Размер текста на устройстве добавляется сверху.';
  }

  @override
  String get profA11yMotion => 'Анимация';

  @override
  String get profA11yReduceMotion => 'Меньше анимации';

  @override
  String get profA11yReduceMotionSystem =>
      'Включено в настройках устройства, поэтому Mettafy уже работает без лишнего движения.';

  @override
  String get profA11yReduceMotionBody =>
      'Останавливает зацикленные анимации и заменяет перелистывание мягким появлением.';

  @override
  String get profA11yBreathCount => 'Счёт вдохов на экране';

  @override
  String get profA11yBreathCountBody =>
      'Визуальный счёт рядом с дыхательным кругом.';

  @override
  String get profA11yHearing => 'Слух';

  @override
  String get profA11yCaptions => 'Субтитры по умолчанию';

  @override
  String get profA11yCaptionsBody =>
      'Для всех видеосеансов и записей консультаций.';

  @override
  String get profA11yTranscripts => 'Показывать расшифровки';

  @override
  String get profA11yTranscriptsBody =>
      'Текстовая расшифровка под каждым аудиосеансом.';

  @override
  String get profA11ySeeing => 'Зрение и касание';

  @override
  String get profA11yContrast => 'Высокий контраст';

  @override
  String get profA11yContrastBody =>
      'Более чёткие границы и текст. Цвет никогда не передаёт смысл сам по себе.';

  @override
  String get profA11yHaptics => 'Вибрация';

  @override
  String get profA11yHapticsBody =>
      'Мягкая вибрация для подсказок дыхания и подтверждений.';

  @override
  String get profA11yScreenReaders =>
      'Mettafy работает с TalkBack, VoiceOver и навигацией с клавиатуры. У каждого элемента управления есть подпись и видимая рамка фокуса.';

  @override
  String profA11yPreviewLabel(int percent) {
    return 'Превью при $percent процентах';
  }

  @override
  String get profA11yPreview => 'ПРЕВЬЮ';

  @override
  String get profA11yPreviewTitle => 'Более спокойные вечера';

  @override
  String get profA11yPreviewBody =>
      'Вы отмечались 5 дн. из последних 7, а на расслабление перед сном уходит меньше времени.';

  @override
  String get profErrorGeneric => 'Что-то пошло не так. Попробуйте ещё раз.';

  @override
  String get profYourDetails => 'Ваши данные';

  @override
  String get profChangePassword => 'Сменить пароль';

  @override
  String get profTwoStepSetupTitle => 'Настройка двухэтапной проверки';

  @override
  String get profNameRequired => 'Скажите, как к вам обращаться';

  @override
  String get profDetailsSaved => 'Данные сохранены';

  @override
  String get profCallYouLabel => 'Как к вам обращаться?';

  @override
  String get profFullName => 'Полное имя';

  @override
  String get profFullNameHelper =>
      'Видно специалисту, к которому вы записались.';

  @override
  String get profChangeEmailNote =>
      'Чтобы изменить почту, обратитесь в поддержку.';

  @override
  String get profSave => 'Сохранить';

  @override
  String get profCurrentPasswordRequired => 'Введите текущий пароль';

  @override
  String get profPasswordRule =>
      'Не менее 12 символов. Хорошо подойдёт короткая фраза.';

  @override
  String get profPasswordsDiffer => 'Новые пароли не совпадают';

  @override
  String get profPasswordChanged => 'Пароль изменён';

  @override
  String get profCurrentPassword => 'Текущий пароль';

  @override
  String get profNewPassword => 'Новый пароль';

  @override
  String get profNewPasswordAgain => 'Новый пароль ещё раз';

  @override
  String get profCodeRequired => 'Введите 6-значный код';

  @override
  String get profTwoStepOn => 'Двухэтапная проверка включена';

  @override
  String get profTwoStepLoadError => 'Не удалось начать настройку';

  @override
  String get profTwoStepStep1 =>
      '1. В приложении-аутентификаторе (например, Google Authenticator или Microsoft Authenticator) добавьте аккаунт и выберите ввод ключа настройки.';

  @override
  String get profSetupKeyCaption => 'Ключ настройки · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return 'Ключ настройки $key';
  }

  @override
  String get profCopySetupKey => 'Скопировать ключ настройки';

  @override
  String get profKeyCopied => 'Ключ скопирован';

  @override
  String get profTwoStepTimeBased =>
      'Если спросят, выберите «по времени». Никому не показывайте этот ключ.';

  @override
  String get profTwoStepStep2 =>
      '2. Введите 6-значный код, который покажет приложение.';

  @override
  String get profCode => 'Код';

  @override
  String get profChecking => 'Проверяем…';

  @override
  String get profTurnOn => 'Включить';

  @override
  String get profConsentsLoadError => 'Не удалось загрузить ваши согласия';

  @override
  String get profCheckConnection =>
      'Проверьте подключение и попробуйте ещё раз.';

  @override
  String get profConsentsIntro =>
      'Если выключить согласие, это использование прекратится с этого момента. Уже сохранённое не удаляется — это можно сделать в разделе «Конфиденциальность и данные».';

  @override
  String get profAuditTrail => 'Журнал изменений';

  @override
  String get profAuditTrailBody => 'Все ваши решения, сначала новые.';

  @override
  String get profShowFewer => 'Показать меньше';

  @override
  String profShowAllChanges(int count) {
    return 'Показать все изменения ($count)';
  }

  @override
  String get profConsentOffPersonalisation =>
      'Предложения и распорядок перестанут подстраиваться под вас, а тренды — обновляться. Ваш распорядок останется как есть.';

  @override
  String profConsentOffClinical(String pro) {
    return 'Доступ закроется: $pro больше не увидит ничего из того, чем вы поделились. Ваша запись остаётся в силе.';
  }

  @override
  String get profConsentOffAi =>
      'Собеседник перестанет читать ваши результаты и отметки, но говорить с вами на общие темы по-прежнему сможет.';

  @override
  String get profConsentOffAudio =>
      'Голосовые отметки станут недоступны. Всегда можно написать текстом.';

  @override
  String get profConsentOffVideo =>
      'Видеоотметки станут недоступны. Больше ничего не изменится.';

  @override
  String get profConsentOffReminders =>
      'Mettafy перестанет присылать вам напоминания. Подтверждения записей по-прежнему будут приходить на почту.';

  @override
  String get profConsentOffImprovement =>
      'Ваши обезличенные данные больше не будут использоваться для исследований и улучшения Mettafy.';

  @override
  String profConsentTurnOffTitle(String consent) {
    return 'Выключить: $consent?';
  }

  @override
  String get profTurnOff => 'Выключить';

  @override
  String get profKeepOn => 'Оставить включённым';

  @override
  String profConsentTurnedOnToast(String consent) {
    return '$consent: включено. Записано в журнал изменений.';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return '$consent: выключено. Записано в журнал изменений.';
  }

  @override
  String get profRequired => 'Обязательно';

  @override
  String get profStatusOn => 'Вкл.';

  @override
  String get profStatusOff => 'Выкл.';

  @override
  String profStatusOnSince(String stamp, String via) {
    return 'Вкл. с $stamp · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return 'Выкл. с $stamp · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return 'Скрыть историю: $consent';
  }

  @override
  String profShowHistoryOf(String consent) {
    return 'Показать историю: $consent';
  }

  @override
  String get profHistory => 'История';

  @override
  String get profConsentRequiredNote =>
      'Нужно, пока у вас есть аккаунт. Чтобы отозвать, удалите аккаунт в разделе «Конфиденциальность и данные».';

  @override
  String get profTurnedOn => 'Включено';

  @override
  String get profTurnedOff => 'Выключено';

  @override
  String profConsentTurnedOn(String consent) {
    return '$consent: включено';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return '$consent: выключено';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => 'Приостановить все напоминания';

  @override
  String get profPauseAllOn =>
      'Приостановлено, пока вы снова их не включите. Подтверждения записей по-прежнему приходят на почту.';

  @override
  String get profPauseAllOff =>
      'Отдохните от всех напоминаний. Ничего не потеряется.';

  @override
  String get profRoutineReminders => 'Напоминания о распорядке';

  @override
  String get profRoutineRemindersBody =>
      'Одно мягкое напоминание на каждую часть дня.';

  @override
  String profSlotReminder(String slot) {
    return 'Напоминание: $slot';
  }

  @override
  String get profOtherNotifications => 'Другие уведомления';

  @override
  String get profQuietHours => 'Тихие часы';

  @override
  String get profQuietHoursBody => 'В это время напоминаний не будет.';

  @override
  String get profQuietFrom => 'С';

  @override
  String get profQuietStart => 'Начало тихих часов';

  @override
  String get profQuietUntil => 'До';

  @override
  String get profQuietEnd => 'Конец тихих часов';

  @override
  String get profLockScreenNote =>
      'Уведомления на экране блокировки никогда не показывают результаты, имена специалистов или текст разговоров.';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return 'Время напоминания ($slot): $time. Изменить';
  }

  @override
  String get profOwnDataTitle => 'Ваши данные принадлежат вам';

  @override
  String get profOwnDataBody =>
      'Специалист видит ваши результаты, только когда вы делитесь ими для записанной консультации, и теряет доступ, когда вы его закрываете.';

  @override
  String get profRequestsLoadError =>
      'Не удалось загрузить ваши запросы по данным';

  @override
  String get profYourData => 'Ваши данные';

  @override
  String get profSeeWhatWeHold => 'Что мы храним';

  @override
  String get profSeeWhatWeHoldSub => 'Все типы данных в вашем аккаунте';

  @override
  String get profManageConsents => 'Управлять согласиями';

  @override
  String get profManageConsentsSub =>
      'Включайте и выключайте каждое использование ваших данных';

  @override
  String get profDeleteOneStep => 'Удаление в один шаг';

  @override
  String get profDeleteOneStepBody =>
      'Каждый из этих пунктов удаляется сразу — с этого устройства и с наших серверов.';

  @override
  String get profKeptRecordings => 'Сохранённые записи';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary. Сводки отметок останутся';
  }

  @override
  String get profEverySavedConversation => 'Все сохранённые разговоры';

  @override
  String get profEveryResult => 'Все результаты';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary. Доступ к переданным копиям тоже закроется';
  }

  @override
  String get profDeletionRequested => 'Удаление запрошено';

  @override
  String get profDeleteAccountData => 'Удалить мой аккаунт и данные';

  @override
  String profCancelBefore(String date) {
    return 'Можно отменить до $date';
  }

  @override
  String get profDeleteAccountDataSub =>
      'Выполняется через 30 дней после запроса, если вы не отмените';

  @override
  String get profDeleteConfirmTitle => 'Удалить аккаунт и данные?';

  @override
  String get profDeleteConfirmBody =>
      'Мы удалим ваш аккаунт через 30 дней. До этого вы можете войти и отменить удаление. Затем ваши данные переместятся из Mettafy в защищённое хранилище: войдите с той же почтой и паролем, чтобы восстановить их, или попросите нас удалить их навсегда.';

  @override
  String get profRequestDeletion => 'Запросить удаление';

  @override
  String get profKeepMyAccount => 'Сохранить аккаунт';

  @override
  String get profDeletionRequestedToast =>
      'Удаление запрошено. Чтобы отменить, войдите в течение 30 дней.';

  @override
  String get profWhatWeHold => 'Что мы храним';

  @override
  String get profLoadErrorThis => 'Не удалось загрузить';

  @override
  String get profWhatWeHoldNote =>
      'Экспортируйте копию, чтобы увидеть содержимое. Ничего из этого не используется для обучения моделей ИИ.';

  @override
  String get profYourExport => 'Ваш экспорт';

  @override
  String profExportCopied(int kb) {
    return 'Копия ваших данных (JSON, $kb КБ) в буфере обмена. Вставьте её в файл, чтобы сохранить.';
  }

  @override
  String get profNotIncludedYet => 'Пока не включено';

  @override
  String get profDone => 'Готово';

  @override
  String get profExportCopy => 'Экспортировать копию';

  @override
  String get profExportCopySub => 'Файл со всем, что есть в вашем аккаунте';

  @override
  String get profExportRequested => 'Экспорт запрошен';

  @override
  String get profExportPreparing => 'Готовим экспорт';

  @override
  String profExportPreparingSub(String date) {
    return 'Запрошено $date. Нажмите, чтобы проверить готовность.';
  }

  @override
  String get profCancel => 'Отмена';

  @override
  String get profCancelExport => 'Отменить экспорт';

  @override
  String get profExportCancelled => 'Экспорт отменён';

  @override
  String get profExportReady => 'Экспорт готов';

  @override
  String get profExportAvailable7 => 'Доступен 7 дней';

  @override
  String profExportAvailableUntil(String date) {
    return 'Доступен до $date';
  }

  @override
  String get profRemove => 'Удалить';

  @override
  String get profRemoveExport => 'Удалить этот экспорт';

  @override
  String get profExportRemoved => 'Экспорт удалён';

  @override
  String get profDownload => 'Скачать';

  @override
  String profDeleteWhatTitle(String what) {
    return 'Удалить: $what?';
  }

  @override
  String get profDeleteWhatBody =>
      'Это нельзя отменить. Всё остальное останется как есть.';

  @override
  String get profDelete => 'Удалить';

  @override
  String profDeletedToast(String what) {
    return '$what: удалено';
  }

  @override
  String get profDeleting => 'Удаление…';

  @override
  String profDeleteWhatLabel(String what) {
    return 'Удалить: $what';
  }

  @override
  String get profDeletionCancelled => 'Удаление отменено. Ничего не удалено.';

  @override
  String profDeletionPendingTitle(String date) {
    return 'Ваш аккаунт будет удалён $date';
  }

  @override
  String get profDeletionPendingBody =>
      'До этого всё работает как обычно. Отмените, если передумаете.';

  @override
  String get profCancelDeletion => 'Отменить запрос на удаление';

  @override
  String get profRetentionTitle => 'Как долго мы храним данные';

  @override
  String get profWhoSeesTitle => 'Кто что видит';

  @override
  String profSees(String what) {
    return 'Видит: $what';
  }

  @override
  String profNever(String what) {
    return 'Никогда: $what';
  }

  @override
  String get profNoGrants => 'Сейчас ни один специалист не видит ваших данных.';

  @override
  String get profGrantPaused =>
      'Приостановлено. Доступ для специалистов выключен в разделе «Согласия»';

  @override
  String profGrantSees(String categories) {
    return 'Видит: $categories';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return 'Видит: $categories · до $date';
  }

  @override
  String get profGrantsError =>
      'Не удалось проверить, у кого есть доступ. Повторить';

  @override
  String get profFreePlan => 'Бесплатный тариф';

  @override
  String profSince(String date) {
    return 'С $date';
  }

  @override
  String get profEditProfile => 'Изменить профиль';

  @override
  String get profPrivacyButton => 'Конфиденциальность';

  @override
  String get profYourGoals => 'Ваши цели';

  @override
  String get profEdit => 'Изменить';

  @override
  String get profGoalsBody => 'От них зависят ваш распорядок и предложения.';

  @override
  String get profGoalsEmpty =>
      'Цели не выбраны. Пока вы не выберете хотя бы одну, предложения будут общими.';

  @override
  String get profGoalsSheetTitle => 'Чего бы вам хотелось больше?';

  @override
  String get profGoalsSheetBody =>
      'Выберите всё, что подходит. От этого зависит ваш распорядок.';

  @override
  String get profYourCare => 'Ваша помощь';

  @override
  String get profAppointments => 'Записи';

  @override
  String get profNothingBooked => 'Записей нет';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day, $time · $name';
  }

  @override
  String get profCarePlan => 'План помощи';

  @override
  String get profCarePlanNone =>
      'Ваш специалист может поделиться им после консультации';

  @override
  String profSharedBy(String name) {
    return 'Автор: $name';
  }

  @override
  String get profFindProfessional => 'Найти специалиста';

  @override
  String get profFindProfessionalSub => 'Психиатры, психологи и консультанты';

  @override
  String get profMore => 'Ещё';

  @override
  String get profResourcesLinkSub => 'Статьи, вопросы и горячие линии';

  @override
  String get profSettingsLinkSub =>
      'Аккаунт, конфиденциальность, уведомления, доступность';

  @override
  String get profSignOut => 'Выйти';

  @override
  String get profSignOutTitle => 'Выйти из Mettafy?';

  @override
  String get profSignOutBody =>
      'Всё остаётся сохранённым в вашем аккаунте. «Помощь сейчас» работает и без входа.';

  @override
  String get profNeedHelpNow => 'Нужна помощь прямо сейчас?';

  @override
  String get profFreeOnEveryPlan => 'Бесплатно на любом тарифе, всегда.';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return 'Позвонить: $name, $number';
  }

  @override
  String get profOpenHelpNow => 'Открыть «Помощь сейчас»';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title. Чтение: $minutes мин.';
  }

  @override
  String profMinRead(int minutes) {
    return '$minutes мин чтения';
  }

  @override
  String get profNotMedicalAdvice =>
      'Общая информация, не медицинская консультация.';

  @override
  String get profClose => 'Закрыть';

  @override
  String get profNoGuidesTitle => 'Подходящих статей нет';

  @override
  String get profNoGuidesBody =>
      'Попробуйте другое слово или тему. «Помощь сейчас» всегда в одном касании.';

  @override
  String get profClearSearch => 'Очистить поиск';

  @override
  String get profCancelProTitle => 'Отменить Mettafy Pro?';

  @override
  String get profCancelProNoRenew => 'Ваш тариф не будет продлён.';

  @override
  String profCancelProBody(String date) {
    return 'Pro действует до $date, затем аккаунт перейдёт на бесплатный тариф. Ничего не удалится, а экстренная помощь останется бесплатной.';
  }

  @override
  String get profKeepPro => 'Оставить Pro';

  @override
  String get profCancelPro => 'Отменить Pro';

  @override
  String get profProCancelled => 'Pro отменён';

  @override
  String profProCancelledUntil(String date) {
    return 'Pro отменён. Он действует до $date.';
  }

  @override
  String get profCrisisFreeTitle => 'Экстренная помощь всегда бесплатна';

  @override
  String get profCrisisFreeBody =>
      'Для «Помощи сейчас», горячих линий и упражнений на заземление никогда не нужна подписка — на любом тарифе, с входом в аккаунт или без. Отметки, ваши записи, экспорт и удаление данных тоже никогда не требуют Pro.';

  @override
  String profYearlySave(int percent) {
    return 'На год · скидка $percent%';
  }

  @override
  String get profYearly => 'На год';

  @override
  String get profMonthly => 'На месяц';

  @override
  String get profPlanFree => 'Бесплатный';

  @override
  String get profPerAlways => 'навсегда';

  @override
  String get profPerYear => 'в год';

  @override
  String get profPerMonth => 'в месяц';

  @override
  String profAboutPerMonth(String amount) {
    return 'Около $amount в месяц';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return 'Экономия $amount по сравнению с помесячной оплатой';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return 'Экономия $amount по сравнению с 12 × $monthly';
  }

  @override
  String get profPrepaidNote => 'Предоплата: не продлевается автоматически.';

  @override
  String get profPaymentsUnavailable => 'Оплата сейчас недоступна.';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months месяца',
      many: '$months месяцев',
      few: '$months месяца',
      one: '$months месяц',
    );
    return 'Добавить $_temp0';
  }

  @override
  String get profGetProYearly => 'Оформить Pro на год';

  @override
  String get profGetProMonthly => 'Оформить Pro на месяц';

  @override
  String get profConsultSeparate => 'Консультации оплачиваются отдельно';

  @override
  String profConsultSubPro(String percent) {
    return 'Оплата за каждую запись. С Pro скидка $percent%; специалист при этом получает полную оплату.';
  }

  @override
  String profConsultSubFree(String percent) {
    return 'Оплата за каждую запись, на любом тарифе. С Pro скидка $percent%.';
  }

  @override
  String profEndsRenewYearly(String date) {
    return 'Заканчивается $date · Продлить на год';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return 'Заканчивается $date · Продлить на месяц';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return 'Ваш тариф заканчивается $date, как вы и выбрали.';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months месяца',
      many: '$months месяцев',
      few: '$months месяца',
      one: '$months месяц',
    );
    return 'Продление добавит $_temp0 начиная с $date и сохранит скидку $percent% на консультации. В любом случае ничего из сохранённого не потеряется.';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return 'Продлить на год · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return 'Продлить на месяц · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return 'Отменено. Pro действует до $date, затем аккаунт перейдёт на бесплатный тариф.';
  }

  @override
  String profPaidUntilYearly(String date) {
    return 'Оплачено до $date (годовой тариф). Не продлевается автоматически; добавляйте время, когда захотите.';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return 'Оплачено до $date (месячный тариф). Не продлевается автоматически; добавляйте время, когда захотите.';
  }

  @override
  String get profBillingHistory => 'История платежей';

  @override
  String get profNoPayments =>
      'Платежей пока нет. Здесь появятся чеки за Pro и консультации.';

  @override
  String profReceipt(String id) {
    return 'Чек $id';
  }

  @override
  String get profDemoNoMoney => 'демо, деньги не списаны';

  @override
  String get profStatusPaid => 'Оплачено';

  @override
  String get profStatusRefunded => 'Возвращено';

  @override
  String get profStatusFailed => 'Не прошло';

  @override
  String get profStatusPending => 'Подтверждается';

  @override
  String get profYourPlan => 'Ваш тариф';

  @override
  String get profMoreSupport => 'Больше поддержки';

  @override
  String get profProfileWebSubtitle =>
      'Ваши данные, цели и всё, что связано с вашей помощью.';

  @override
  String get profResourcesWebSubtitle =>
      'Статьи, проверенные специалистами, ответы на частые вопросы и куда позвонить.';

  @override
  String get profHelpNowAlwaysFree => '«Помощь сейчас» — всегда бесплатно';

  @override
  String get profSettingsWebSubtitle =>
      'Ваш аккаунт, конфиденциальность и то, как Mettafy работает для вас.';

  @override
  String get profDetailName => 'Имя';

  @override
  String get profDetailEmail => 'Почта';

  @override
  String get profDetailPhone => 'Телефон';

  @override
  String get profDetailAge => 'Возраст';

  @override
  String get profNotAdded => 'Не добавлено';

  @override
  String get profAgeConfirmed => 'Возраст 18+ (подтверждено)';

  @override
  String get profAgeNotConfirmed => 'Не подтверждено';

  @override
  String get profMemberSince => 'С нами с';

  @override
  String get profSignInSecurity => 'Вход и безопасность';

  @override
  String get profTwoStep => 'Двухэтапная проверка';

  @override
  String get profTwoStepOnBody =>
      'Включена. При входе мы запрашиваем код из приложения-аутентификатора.';

  @override
  String get profTwoStepOffBody =>
      'Запрашивать при входе код из приложения-аутентификатора.';

  @override
  String get profTwoStepOffToast =>
      'Чтобы выключить двухэтапную проверку, обратитесь в поддержку. С ней ваш аккаунт защищён лучше.';

  @override
  String get profAppLock => 'Блокировка при бездействии';

  @override
  String get profAppLockBody =>
      'Запрашивать отпечаток пальца или PIN-код через 5 минут отсутствия.';

  @override
  String get profBlurPreview => 'Скрывать в списке приложений';

  @override
  String get profBlurPreviewBody =>
      'Размывать Mettafy при переключении между приложениями.';

  @override
  String get profSignedInDevices => 'Устройства со входом';

  @override
  String get profThisDevice => 'Это устройство';

  @override
  String get profDeleteAccount => 'Удалить аккаунт';

  @override
  String get profDeleteAccountSub => 'Запросить удаление аккаунта и данных';

  @override
  String get profThemeLight => 'Светлая';

  @override
  String get profThemeLightBody => 'Светлые поверхности для дневного времени';

  @override
  String get profThemeDark => 'Тёмная';

  @override
  String get profThemeDarkBody =>
      'Ступенчатые тёмные поверхности, комфортнее ночью';

  @override
  String get profThemeMatchDevice => 'Как на устройстве';

  @override
  String get profThemeMatchDeviceBody =>
      'Следует настройке телефона или компьютера';

  @override
  String get profThemeSystem => 'Системная';

  @override
  String profOpensHere(String what) {
    return 'Здесь откроется: $what';
  }

  @override
  String get profGuidesAndQuestions => 'Статьи и вопросы';

  @override
  String get profGuidesAndQuestionsSub => 'Статьи, ответы и экстренные ресурсы';

  @override
  String get profContactSupport => 'Связаться с поддержкой';

  @override
  String get profContactSupportSub =>
      'Обычно отвечаем в течение одного рабочего дня';

  @override
  String get profReportProblem => 'Сообщить о проблеме';

  @override
  String get profLegal => 'Правовая информация';

  @override
  String get profTerms => 'Условия использования';

  @override
  String get profPrivacyNotice => 'Уведомление о конфиденциальности';

  @override
  String get profClinicalSafety => 'Заявление о клинической безопасности';

  @override
  String get profLicences => 'Лицензии открытого ПО';

  @override
  String profVersion(String version) {
    return 'Версия $version';
  }

  @override
  String get safetyEmergencyServicesName => 'Экстренные службы';

  @override
  String get safetyEmergencyServicesDetail =>
      'Если вы в опасности прямо сейчас или можете поддаться мыслям о том, чтобы навредить себе.';

  @override
  String get safetyCrisisLineDetail =>
      'Бесплатная конфиденциальная поддержка от обученных консультантов, работает при правительстве Индии. Можно говорить на своём языке.';

  @override
  String safetyCallNumber(String number) {
    return 'Позвонить $number';
  }

  @override
  String get safetyTrustedMessage =>
      'Мне сейчас плохо, и мне бы не помешала компания. Можешь позвонить мне или приехать?';

  @override
  String get safetyCrisisTitle => 'Вы не одни';

  @override
  String get safetyCrisisIntro =>
      'Если сейчас всего слишком много, обратитесь к живому человеку. Не нужно подбирать правильные слова и не нужно всё объяснять.';

  @override
  String get safetyCrisisHeader => 'Помощь сейчас';

  @override
  String get safetyCrisisClose => 'Закрыть «Помощь сейчас»';

  @override
  String safetyNumberSemantics(String digits) {
    return 'Номер $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action, $name';
  }

  @override
  String get safetyTrustedTitle => 'Поговорите с тем, кому доверяете';

  @override
  String get safetyTrustedBody =>
      'Друг, родственник, сосед или коллега. Попросите позвонить вам или побыть рядом какое-то время.';

  @override
  String get safetyTrustedEyebrow => 'МОЖНО ОТПРАВИТЬ';

  @override
  String safetyQuoted(String text) {
    return '«$text»';
  }

  @override
  String get safetyTrustedCopy => 'Скопировать сообщение';

  @override
  String get safetyTrustedCopied =>
      'Сообщение скопировано. Вставьте его в любой чат.';

  @override
  String get safetyGroundTitle => 'Заземлитесь на минутку';

  @override
  String get safetyGroundBody =>
      'Пять вещей, которые вы видите, четыре — которые слышите, три — которых можете коснуться. 3 мин, с открытыми глазами.';

  @override
  String get safetyGroundSemantics =>
      'Заземлитесь на минутку. Пять чувств, 3 минуты.';

  @override
  String get safetyNoteFree =>
      '«Помощь сейчас» бесплатна для всех, на любом тарифе. Подписка для неё никогда не нужна.';

  @override
  String get safetyNoteNotEmergency =>
      'Mettafy — не экстренная служба и не отслеживает разговоры. За пределами Индии звоните в местную экстренную службу.';

  @override
  String get wellTagBeginner => 'Для начинающих';

  @override
  String get wellTagGentle => 'Мягко';

  @override
  String get wellTagChair => 'На стуле';

  @override
  String get wellTagRestorative => 'Восстановление';

  @override
  String get wellTagMobility => 'Подвижность';

  @override
  String get wellTagMorning => 'Утро';

  @override
  String get wellTagEvening => 'Вечер';

  @override
  String get wellCatYoga => 'Йога';

  @override
  String get wellCatMeditation => 'Медитация';

  @override
  String get wellCatBreathing => 'Дыхание';

  @override
  String wellStageOwnPace(String step) {
    return '$step. В своём темпе.';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return 'вдох $inhale с · выдох $exhale с';
  }

  @override
  String get wellNeedsYoga =>
      'Коврик или устойчивый стул и достаточно места, чтобы развести руки.';

  @override
  String get wellNeedsMeditation =>
      'Место, где удобно сидеть или лежать. Наушники помогут.';

  @override
  String get wellNeedsBreathing => 'Ничего. Сидите или стойте, как удобно.';

  @override
  String get wellNeedsReflection => 'На чём писать — или просто ваши мысли.';

  @override
  String get wellNeedsOther =>
      'Ничего особенного. Подстройте под своё пространство и силы.';

  @override
  String get wellSafetyYoga =>
      'Двигайтесь в комфортной амплитуде. Если что-то болит, ослабьте нагрузку или пропустите эту позу.';

  @override
  String get wellSafetyBreathing =>
      'Дышите мягко и никогда не задерживайте дыхание. Если появилось головокружение, лёгкость в голове или стало тревожнее, остановитесь и дышите как обычно.';

  @override
  String get wellSafetyMeditation =>
      'Можно держать глаза открытыми, двигаться или остановиться в любой момент. Если сосредоточиться на внутреннем неприятно, попробуйте вариант с открытыми глазами.';

  @override
  String get wellSafetySleep =>
      'Если проблемы со сном длятся неделями или влияют на ваши дни, стоит поговорить со специалистом.';

  @override
  String get wellSafetyOther =>
      'Подстраивайте всё под то, что сегодня позволяют тело и силы.';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf Эта практика поддерживает общее благополучие и не является лечением.';
  }

  @override
  String get wellPracticeFallback => 'Практика';

  @override
  String get wellOfflineNotSaved => 'Нет подключения. Изменение не сохранено.';

  @override
  String get wellDurationAny => 'Любая длительность';

  @override
  String get wellDurationShort => 'До 5 мин';

  @override
  String get wellDurationMedium => '5–15 мин';

  @override
  String get wellDurationLong => 'Больше 15 мин';

  @override
  String get wellFormatAny => 'Любой формат';

  @override
  String get wellFormatVideo => 'Видео';

  @override
  String get wellFormatAudio => 'Аудио';

  @override
  String get wellFormatGuided => 'С ведущим';

  @override
  String get wellFormatRead => 'Для чтения';

  @override
  String get wellFeedbackHelpful => 'Помогло';

  @override
  String get wellFeedbackNotHelpful => 'Не помогло';

  @override
  String get wellFeedbackUncomfortable => 'Было некомфортно';

  @override
  String get wellFeedbackWorse => 'Стало хуже';

  @override
  String get wellSleepRestless => 'Беспокойно';

  @override
  String get wellSleepOkay => 'Нормально';

  @override
  String get wellSleepRested => 'Выспались';

  @override
  String get wellBreathingTitle => 'Дыхание';

  @override
  String get wellForSleep => 'Для сна';

  @override
  String get wellDayFeelsHeavy => 'Когда день тяжёлый';

  @override
  String get wellDayFeelsHeavySub =>
      'Короткие инструменты против стресса, в основном с открытыми глазами.';

  @override
  String get wellSleepStressTitle => 'Сон и стресс';

  @override
  String get wellSleepSettings => 'Настройки сна';

  @override
  String get wellBack => 'Назад';

  @override
  String get wellOtherWays => 'Другие способы практиковать';

  @override
  String get wellPreferDifferent => 'Хотите что-то другое?';

  @override
  String get wellNotToday => 'Не сегодня?';

  @override
  String get wellStartSession => 'Начать сеанс';

  @override
  String get wellExploreTitle => 'Обзор';

  @override
  String get wellSavedSessions => 'Сохранённые сеансы';

  @override
  String get wellSearchHint => 'Поиск: йога, дыхание, сон';

  @override
  String get wellSearching => 'Ищем…';

  @override
  String get wellNoSessionsFound => 'Сеансы не найдены';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сеанса',
      many: '$count сеансов',
      few: '$count сеанса',
      one: '$count сеанс',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return 'По запросу «$query» ничего не найдено';
  }

  @override
  String get wellNothingMatchesBody =>
      'Попробуйте слово покороче или просмотрите библиотеку по категориям.';

  @override
  String get wellOpenLibrary => 'Открыть библиотеку';

  @override
  String get wellLoadPracticesFailed => 'Не удалось загрузить практики';

  @override
  String wellNothingTagged(String tag) {
    return 'С меткой «$tag» сейчас ничего нет';
  }

  @override
  String get wellNothingTaggedBody =>
      'Попробуйте другую метку или откройте всю библиотеку.';

  @override
  String get wellBrowseLibrary => 'Открыть всю библиотеку';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return 'Распорядок на сегодня, готово $done из $total';
  }

  @override
  String get wellTodaysRoutine => 'Распорядок на сегодня';

  @override
  String wellDoneOf(int done, int total) {
    return 'Готово $done из $total';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return 'Готово $done из $total · осталось около $minutes мин';
  }

  @override
  String get wellLibraryTitle => 'Йога и медитация';

  @override
  String get wellSearchLibrary => 'Поиск по библиотеке';

  @override
  String get wellFilters => 'Фильтры';

  @override
  String wellFiltersCount(int count) {
    return 'Фильтры · $count';
  }

  @override
  String get wellChairFriendly => 'Можно на стуле';

  @override
  String get wellEyesOpen => 'С открытыми глазами';

  @override
  String get wellLoadLibraryFailed => 'Не удалось загрузить библиотеку';

  @override
  String get wellEditRoutine => 'Изменить распорядок';

  @override
  String get wellDone => 'Готово';

  @override
  String get wellEditRoutineIntro =>
      'Выберите, что подходит для каждой части дня. Оставить время свободным — нормально.';

  @override
  String get wellSaveRoutine => 'Сохранить распорядок';

  @override
  String get wellNothingPlanned => 'На сегодня ничего не запланировано';

  @override
  String get wellNothingPlannedBody =>
      'Свободный день — это нормально. Добавьте что-нибудь небольшое, если хочется.';

  @override
  String get wellPlanSomething => 'Запланировать';

  @override
  String get wellNotTodaySwapSkip => 'Не сегодня? Замените или пропустите';

  @override
  String get wellMyWellness => 'Моё благополучие';

  @override
  String get wellBreathingSubtitle =>
      'Короткий мягкий ритм, который можно изменить в любой момент. Ничего не нужно задерживать, нечего делать неправильно.';

  @override
  String get wellExercises => 'Упражнения';

  @override
  String get wellSleepStressSubtitle =>
      'Спокойное расслабление перед сном, взгляд на вашу неделю и короткие инструменты для тяжёлых моментов.';

  @override
  String get wellWindDownTime => 'Время расслабления';

  @override
  String get wellExploreWebSubtitle =>
      'Ваш план на сегодня и практики, к которым можно обратиться, когда захочется.';

  @override
  String get wellSaved => 'Сохранённое';

  @override
  String get wellExploreByNeed => 'Выберите по потребности';

  @override
  String get wellSessions => 'Сеансы';

  @override
  String get wellSeeAll => 'Все';

  @override
  String get wellTodaysPlan => 'План на сегодня';

  @override
  String get wellOpenRoutine => 'Открыть распорядок';

  @override
  String get wellNothingPlannedShort =>
      'На сегодня ничего не запланировано. Свободный день — это нормально.';

  @override
  String get wellForThisEvening => 'На этот вечер';

  @override
  String get wellGentleClose => 'Мягкий способ завершить день.';

  @override
  String get wellStart => 'Начать';

  @override
  String wellStartNamed(String title) {
    return 'Начать: $title';
  }

  @override
  String get wellDetails => 'Подробнее';

  @override
  String wellDetailsFor(String title) {
    return 'Подробнее: $title';
  }

  @override
  String get wellClear => 'Сбросить';

  @override
  String get wellLibrary => 'Библиотека';

  @override
  String get wellLibrarySubtitle =>
      'По умолчанию подходит для начинающих, везде есть варианты на стуле и с открытыми глазами.';

  @override
  String get wellEditEachPart => 'Настройте каждую часть дня';

  @override
  String get wellYourDay => 'Ваш день';

  @override
  String get wellDailyRoutine => 'Распорядок дня';

  @override
  String get wellDailyRoutineSubtitle =>
      'Короткий план на сегодня с учётом вашего времени и сил. Заменяйте или пропускайте что угодно.';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String get wellYouWillNeed => 'Что понадобится';

  @override
  String get wellThePoses => 'Позы';

  @override
  String get wellWhatHappens => 'Как это проходит';

  @override
  String get wellComfortSafety => 'Комфорт и безопасность';

  @override
  String get wellRemoveFromSaved => 'Убрать из сохранённого';

  @override
  String get wellSaveForLater => 'Сохранить на потом';

  @override
  String get wellSavedForLater => 'Сохранено на потом';

  @override
  String get wellRemovedFromSaved => 'Убрано из сохранённого';

  @override
  String get wellLoadPracticeFailed => 'Не удалось загрузить эту практику';

  @override
  String get wellPracticeUnavailable => 'Эта практика недоступна';

  @override
  String get wellPracticeUnavailableBody =>
      'Возможно, после проверки её обновили или убрали. В библиотеке есть похожие сеансы.';

  @override
  String get wellOneMinute => 'Одна минута';

  @override
  String get wellPauseAnywhere => 'Пауза, которую можно сделать где угодно';

  @override
  String get wellSixBreaths =>
      'Шесть медленных вдохов. С открытыми или закрытыми глазами, сидя или стоя.';

  @override
  String get wellStartOneMinuteReset => 'Начать перезагрузку за минуту';

  @override
  String wellBreathCardSemantic(String title, String pattern, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минута',
    );
    return '$title, $pattern, $_temp0';
  }

  @override
  String wellPatternMinutes(String pattern, int minutes) {
    return '$pattern · $minutes мин';
  }

  @override
  String get wellGentleByDesign => 'Мягко по задумке';

  @override
  String get wellGentleByDesignBody =>
      'Никаких задержек дыхания и ничего через силу. Если появилось головокружение, лёгкость в голове или стало тревожнее, остановитесь и дышите как обычно.';

  @override
  String get wellPreferNotBreath => 'Не хочется сосредотачиваться на дыхании?';

  @override
  String get wellPreferNotBreathBody =>
      'Это бывает часто. Заземление через органы чувств удерживает внимание вне тела.';

  @override
  String get wellAll => 'Все';

  @override
  String get wellLength => 'Длительность';

  @override
  String get wellFormat => 'Формат';

  @override
  String get wellComfort => 'Комфорт';

  @override
  String get wellChairFriendlyDesc => 'У каждого движения есть вариант сидя.';

  @override
  String get wellEyesOpenDesc =>
      'Не нужно закрывать глаза или погружаться в себя.';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Показать $count сеанса',
      many: 'Показать $count сеансов',
      few: 'Показать $count сеанса',
      one: 'Показать $count сеанс',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => 'Под эти фильтры ничего не подходит';

  @override
  String get wellNoFilterMatchesBody =>
      'Попробуйте меньше фильтров или другое слово. У большинства сеансов есть варианты на стуле и с открытыми глазами.';

  @override
  String get wellClearFilters => 'Сбросить фильтры';

  @override
  String get wellLoading => 'Загрузка';

  @override
  String get wellOffline => 'Нет подключения';

  @override
  String get wellLoadFailed => 'Не удалось загрузить';

  @override
  String get wellCheckConnection =>
      'Проверьте подключение и попробуйте ещё раз.';

  @override
  String get wellLoadRoutineFailed =>
      'Не удалось загрузить распорядок на сегодня';

  @override
  String get wellMetaAudioTranscript => 'аудио с расшифровкой';

  @override
  String get wellMetaChairOption => 'вариант на стуле';

  @override
  String get wellMetaEyesOpen => 'с открытыми глазами';

  @override
  String get wellFormatReadShort => 'Текст';

  @override
  String get wellBadgeChairOption => 'Вариант на стуле';

  @override
  String get wellBadgeEyesOpen => 'Глаза открыты';

  @override
  String get wellBadgeEyesOpenOption => 'Вариант с открытыми глазами';

  @override
  String get wellBadgeCaptions => 'Субтитры';

  @override
  String get wellBadgeTranscript => 'Расшифровка';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label. $caption';
  }

  @override
  String get wellTileYogaCaption => 'Мягкое движение, варианты на стуле';

  @override
  String get wellTileMeditationCaption =>
      'Везде есть вариант с открытыми глазами';

  @override
  String get wellTileBreathingCaption => 'Мягкий ритм, без задержек';

  @override
  String get wellTileSleepCaption => 'Расслабление и заземление';

  @override
  String wellSuggestedBecause(String reason) {
    return 'Предложено, потому что: $reason';
  }

  @override
  String get wellFootnote =>
      'Практики для благополучия поддерживают общее самочувствие. Они не лечат никаких заболеваний и не заменяют профессиональную помощь.';

  @override
  String get wellNothingSaved => 'Пока ничего не сохранено';

  @override
  String get wellNothingSavedBody =>
      'Нажмите на закладку у любого сеанса, чтобы сохранить его здесь.';

  @override
  String get wellPause => 'Пауза';

  @override
  String get wellPlay => 'Воспроизвести';

  @override
  String wellTimeOf(String position, String total) {
    return '$position из $total';
  }

  @override
  String get wellStopWhenever => 'Останавливайтесь, когда нужно';

  @override
  String get wellUnsafeHelp =>
      'Если вы чувствуете себя в опасности или вам слишком тяжело, помощь доступна прямо сейчас. Она всегда бесплатна.';

  @override
  String get wellStopSession => 'Остановить сеанс';

  @override
  String get wellGetHelpNow => 'Получить помощь';

  @override
  String get wellClose => 'Закрыть';

  @override
  String get wellOpenPracticeFailed => 'Не удалось открыть эту практику';

  @override
  String get wellLoadingPractice => 'Загружаем практику';

  @override
  String get wellAllDoneToday => 'На сегодня всё сделано';

  @override
  String wellMinLeftToday(int minutes) {
    return 'На сегодня осталось около $minutes мин';
  }

  @override
  String get wellNothingElsePlanned =>
      'На сегодня больше ничего не запланировано';

  @override
  String get wellMinimumDay => 'День минимальных усилий';

  @override
  String get wellMinimumDayDesc =>
      'Остаётся одно короткое занятие. Ваша неделя не прерывается.';

  @override
  String get wellMinimumDayOn => 'На сегодня осталось одно короткое занятие';

  @override
  String get wellMinimumDayOff => 'Полный план снова в силе';

  @override
  String get wellMetaAudio => 'аудио';

  @override
  String wellMarkDone(String title) {
    return 'Отметить как выполненное: $title';
  }

  @override
  String wellMarkNotDone(String title) {
    return 'Снять отметку о выполнении: $title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title, $meta, пропущено на сегодня';
  }

  @override
  String get wellSkippedTomorrowFresh =>
      'Пропущено на сегодня · завтра всё с чистого листа';

  @override
  String get wellUndo => 'Отменить';

  @override
  String wellUndoSkip(String title) {
    return 'Отменить пропуск: $title';
  }

  @override
  String get wellReplaceOrSkip => 'Заменить или пропустить';

  @override
  String get wellSwapAudioOnly => 'только аудио';

  @override
  String get wellSwapSimilar => 'похожий успокаивающий эффект';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · $minutes мин. Сегодня не то настроение?';
  }

  @override
  String wellSwapFor(String title) {
    return 'Заменить на: $title';
  }

  @override
  String wellSwappedFor(String title) {
    return 'Заменено на: $title';
  }

  @override
  String get wellSkipForToday => 'Пропустить сегодня';

  @override
  String get wellSkipForTodayDesc =>
      'Никакой серии не прервётся. Завтра всё с чистого листа.';

  @override
  String get wellSkippedToast => 'Пропущено на сегодня. Ничего не потеряно.';

  @override
  String get wellEditWholeRoutine => 'Изменить весь распорядок';

  @override
  String wellChooseFor(String slot) {
    return 'Выбор на время: $slot';
  }

  @override
  String get wellLoadOptionsFailed => 'Не удалось загрузить варианты';

  @override
  String get wellNothingSuitsSlot =>
      'Для этого времени сейчас ничего не подходит';

  @override
  String get wellLeavingFreeFine => 'Оставить его свободным — нормально.';

  @override
  String wellLeaveSlotFree(String slot) {
    return 'Оставить свободным: $slot';
  }

  @override
  String get wellSlotIntentMorning =>
      'Утро · 3–10 мин. Посильное начало с небольшим движением.';

  @override
  String get wellSlotIntentMidday =>
      'Полдень · 2–5 мин. Пауза, которая впишется в работу.';

  @override
  String get wellSlotIntentAfternoon =>
      'День · 5–15 мин. Что-то активное или значимое.';

  @override
  String get wellSlotIntentEvening =>
      'Вечер · 5–15 мин. Мягкий переход к завершению дня.';

  @override
  String get wellSlotIntentBeforeSleep =>
      'Перед сном · 3–10 мин. Помогает ложиться спать в одно и то же время.';

  @override
  String wellAddSomethingFor(String slot) {
    return 'Добавить занятие: $slot';
  }

  @override
  String get wellFreeSlotFine =>
      'Необязательно. Свободное время — это нормально.';

  @override
  String get wellChange => 'Изменить';

  @override
  String wellChangeSlotActivity(String slot) {
    return 'Изменить занятие: $slot';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return 'Убрать: $slot';
  }

  @override
  String wellSlotNowFree(String slot) {
    return '$slot: теперь свободно';
  }

  @override
  String get wellLighterDay => 'Облегчённый день';

  @override
  String get wellLighterDayBody =>
      'Остальная часть плана на сегодня отдыхает, а не потеряна. Выключите этот режим, когда захотите.';

  @override
  String get wellTodayDone => 'На сегодня всё';

  @override
  String get wellRestIsPlan => 'Отдых — тоже часть плана.';

  @override
  String get wellHowPlanned => 'Как составлен план на сегодня';

  @override
  String get wellHowPlannedGoals =>
      'По вашим целям: более спокойные вечера и меньше ежедневного стресса.';

  @override
  String get wellHowPlannedTime =>
      'С учётом времени, которое, по вашим словам, есть у вас в будни.';

  @override
  String get wellHowPlannedRatings =>
      'С учётом того, что вы отметили как полезное, и меньше того, что не помогло.';

  @override
  String get wellHowPlannedNoStreak =>
      'Пропуски никогда не засчитываются против вас. Нет серии, которую можно прервать.';

  @override
  String get wellTonight => 'Сегодня вечером';

  @override
  String get wellTonightWindDownOn => 'Сегодня вечером · расслабление включено';

  @override
  String get wellTakeItSlowly => 'Не торопитесь';

  @override
  String wellWindDownStartsAt(String time) {
    return 'Расслабление начинается в $time';
  }

  @override
  String get wellWindDownOnBody =>
      'Приглушите свет, выключите звук телефона. Начните сканирование тела, когда будете готовы, или просто отдохните.';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return 'Около $minutes мин, свет выключается в $time.';
  }

  @override
  String get wellBeginBodyScan => 'Начать сканирование тела';

  @override
  String get wellEndWindDown => 'Завершить расслабление';

  @override
  String get wellStartWindDownNow => 'Начать расслабление сейчас';

  @override
  String get wellWindDownChecklist => 'Чек-лист перед сном';

  @override
  String get wellHowDidYouSleep => 'Как вам спалось?';

  @override
  String get wellLastNight => 'Прошлая ночь';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String get wellLoadSleepWeekFailed =>
      'Не удалось загрузить данные о сне за неделю';

  @override
  String get wellRateFewNights =>
      'Оцените несколько ночей, и здесь появится ваша неделя.';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return 'Сон на этой неделе: от $low до $high за ночь';
  }

  @override
  String wellSleepAverage(String average) {
    return 'В среднем на этой неделе $average, по вашим отметкам.';
  }

  @override
  String get wellSteadyBedtimeFallback =>
      'Почему помогает ложиться в одно время';

  @override
  String wellMinRead(int minutes) {
    return '$minutes мин чтения';
  }

  @override
  String get wellPoorSleepTitle => 'Если плохой сон не проходит';

  @override
  String get wellPoorSleepBody =>
      'Когда проблемы со сном длятся неделями или влияют на ваши дни, специалист может помочь разобраться в причинах. Эти практики поддерживают режим, но не лечат бессонницу.';

  @override
  String get wellFindHelp => 'Найти помощь';

  @override
  String get wellWindDownReminder =>
      'Мягкое напоминание за 20 минут до отбоя. Оно тихое и никогда не повторяется.';

  @override
  String wellStartAt(String time) {
    return 'Начало в $time';
  }

  @override
  String wellLightsOutAt(String time) {
    return 'Отбой в $time';
  }

  @override
  String get wellBreatheIn => 'Вдох';

  @override
  String get wellBreatheOut => 'Выдох';

  @override
  String get wellBreatheRest => 'Пауза';

  @override
  String get wellPaused => 'Пауза';

  @override
  String get wellSlower => 'Медленнее';

  @override
  String get wellFaster => 'Быстрее';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return 'Ваш ритм: вдох $inhale с, выдох $exhale с';
  }

  @override
  String get wellYourPace => 'Ваш ритм';

  @override
  String get wellResume => 'Продолжить';

  @override
  String get wellFinish => 'Завершить';

  @override
  String get wellLightHeaded =>
      'Кружится голова? Остановитесь и дышите как обычно.';

  @override
  String get wellTryGrounding => 'Попробовать заземление';

  @override
  String get wellStopAndClose => 'Остановить и закрыть';

  @override
  String get wellSafetyInfo => 'Информация о безопасности';

  @override
  String get wellBreathStopInfo =>
      'Дышите мягко и никогда не задерживайте дыхание. Если появилось головокружение, лёгкость в голове, нехватка воздуха, паника или стало хуже, остановитесь и дышите как обычно.';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return 'Вдыхайте, пока идёт счёт на «$inCue», и выдыхайте на «$outCue». Через нос, если так удобно.';
  }

  @override
  String get wellBreathHow =>
      'Вдох — когда круг растёт, выдох — когда уменьшается. Дышите через нос, если так удобно.';

  @override
  String get wellTranscript => 'Расшифровка';

  @override
  String get wellSleepTimer => 'Таймер сна';

  @override
  String get wellSleepTimerOff => 'Выкл. · до конца';

  @override
  String wellPauseAfter(int minutes) {
    return 'Пауза через $minutes мин';
  }

  @override
  String get wellCloseSession => 'Закрыть сеанс';

  @override
  String get wellCaptionsOn => 'Субтитры вкл.';

  @override
  String get wellCaptionsOff => 'Субтитры выкл.';

  @override
  String get wellClosePlayer => 'Закрыть плеер';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Таймер сна, $minutes минуты',
      many: 'Таймер сна, $minutes минут',
      few: 'Таймер сна, $minutes минуты',
      one: 'Таймер сна, $minutes минута',
    );
    return '$_temp0';
  }

  @override
  String wellPoseOf(int current, int total) {
    return 'Поза $current из $total';
  }

  @override
  String wellStageOf(int current, int total) {
    return 'Этап $current из $total';
  }

  @override
  String wellSeated(String line) {
    return 'Сидя: $line';
  }

  @override
  String get wellBack10 => 'Назад на 10 секунд';

  @override
  String get wellForward10 => 'Вперёд на 10 секунд';

  @override
  String get wellStandingVersion => 'Вариант стоя';

  @override
  String get wellChairVersion => 'Вариант на стуле';

  @override
  String get wellNextPose => 'Следующая поза';

  @override
  String get wellBackgroundSound => 'Фоновый звук';

  @override
  String get wellBackgroundSoundOn => 'Фоновый звук вкл.';

  @override
  String get wellBackgroundSoundOff => 'Фоновый звук выкл.';

  @override
  String wellPlaybackSpeed(String speed) {
    return 'Скорость воспроизведения $speed';
  }

  @override
  String get wellSafetyWhenStop => 'Безопасность: когда остановиться';

  @override
  String get wellPainDizziness =>
      'Боль, головокружение или сильный дискомфорт?';

  @override
  String get wellStopAnyTime => 'Остановитесь в любой момент';

  @override
  String get wellHideTranscript => 'Скрыть расшифровку';

  @override
  String wellVideoSemantic(String title) {
    return 'Видео: $title';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return 'Видео: $title, вариант на стуле';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time, $title. $line';
  }

  @override
  String get wellRestWell => 'Хорошего отдыха';

  @override
  String get wellNicelyDone => 'Отлично получилось';

  @override
  String get wellAnyPracticeCounts => 'Любая практика засчитывается.';

  @override
  String get wellEverythingToday => 'На сегодня это всё.';

  @override
  String wellProgressToday(String done, String total) {
    return 'Это $done из $total на сегодня.';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': '0',
      '1': '1',
      '2': '2',
      '3': '3',
      '4': '4',
      '5': '5',
      '6': '6',
      '7': '7',
      '8': '8',
      'other': '$n',
    });
    return '$_temp0';
  }

  @override
  String wellDoneBody(String title, int minutes, String progress) {
    return '$title · $minutes мин. $progress';
  }

  @override
  String wellDoneBodyQuiet(String title, int minutes, String progress) {
    return '$title · $minutes мин. $progress На сегодня вечером больше ничего не нужно.';
  }

  @override
  String get wellStoppingFine => 'Остановиться — всегда нормально';

  @override
  String wellPractisedFor(int minutes) {
    return 'Вы практиковали $minutes мин. Это тоже засчитывается, если хотите.';
  }

  @override
  String get wellListeningIsPractice =>
      'Прислушиваться к своим потребностям — тоже часть практики.';

  @override
  String get wellCountItToday => 'Засчитать на сегодня';

  @override
  String get wellBackToToday => 'Вернуться к сегодняшнему дню';

  @override
  String get wellTalkWithCompanion => 'Обсудить с собеседником';

  @override
  String get wellFeedbackPrompt =>
      'Ваш ответ влияет на то, что мы предложим дальше.';

  @override
  String get wellFeedbackHelpfulReply =>
      'Спасибо. Будем предлагать больше похожего.';

  @override
  String get wellFeedbackNotHelpfulReply =>
      'Спасибо, что сказали. Будем предлагать это реже и попробуем что-то другое.';

  @override
  String get wellFeedbackUncomfortableReply =>
      'Спасибо, что сказали. Больше не будем это предлагать. Никогда не нужно терпеть дискомфорт через силу.';

  @override
  String get wellGentlerOption => 'Более мягкий вариант';

  @override
  String get wellHowDidThatFeel => 'Как ощущения?';

  @override
  String get wellFeedbackNotSaved =>
      'Ответ не сохранился. Попробуйте чуть позже.';

  @override
  String get wellWorseReply =>
      'Нам жаль, что стало тяжелее. Больше не будем это предлагать. Если это чувство не проходит, может помочь разговор с кем-нибудь.';

  @override
  String get wellTalkItThrough => 'Обсудить';

  @override
  String get wellTalkItThroughSub => 'ИИ-собеседник · не врач';

  @override
  String get wellFindProfessional => 'Найти специалиста';

  @override
  String get wellFindProfessionalSub =>
      'Консультанты и психологи, у которых есть время на этой неделе';

  @override
  String get wellNeedHelpNow => 'Нужна помощь прямо сейчас?';

  @override
  String get wellNeedHelpNowSub => 'Бесплатная поддержка сразу, в любое время';

  @override
  String get wellMettafyDisclaimer =>
      'Mettafy поддерживает благополучие. Приложение не ставит диагнозы и не лечит.';

  @override
  String get wellFeelNow => 'Как вы себя чувствуете сейчас?';

  @override
  String wellFeelBefore(String mood) {
    return 'До этого вы отметили: $mood.';
  }

  @override
  String wellFeelUp(String before, String after) {
    return 'Было: $before. Стало: $after.';
  }

  @override
  String get wellFeelUpBody =>
      'Сегодня несколько минут кое-что изменили. Это ваше.';

  @override
  String get wellFeelSame =>
      'Ваше состояние осталось ровным. Время для себя важно, какое бы ни было чувство.';

  @override
  String get wellFeelLow =>
      'Спасибо за честность. Бывают тяжёлые дни, и вам не нужно справляться с ними в одиночку.';

  @override
  String get wellFeelThanks =>
      'Спасибо. Так Mettafy лучше понимает, что вам помогает.';

  @override
  String get wellNewStar => 'Новая звезда на вашем небе';
}
