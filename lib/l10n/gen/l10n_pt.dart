// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class L10nPt extends L10n {
  L10nPt([String locale = 'pt']) : super(locale);

  @override
  String get accountRestoreTitle => 'Restaurar sua conta?';

  @override
  String get accountRestoreBody =>
      'Esta conta foi excluída. Tudo o que havia nela está guardado com segurança e pode voltar agora, do jeito que você deixou.';

  @override
  String get accountRestoreAction => 'Restaurar minha conta';

  @override
  String get accountRestoreNotNow => 'Agora não';

  @override
  String get accountRestoreDeclined =>
      'Sua conta continuará excluída. Para apagá-la definitivamente, fale conosco.';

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
  String get assessScaleOftenNotAtAll => 'Nunca';

  @override
  String get assessScaleOftenRarely => 'Raramente';

  @override
  String get assessScaleOftenSometimes => 'Às vezes';

  @override
  String get assessScaleOftenOften => 'Com frequência';

  @override
  String get assessScaleOftenMostOfTheTime => 'Quase sempre';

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
      'O humor dá o tom da maioria dos dias. Perguntar sobre os momentos bons e os mais difíceis juntos dá um retrato mais justo do que cada um sozinho.';

  @override
  String get assessWbWhySleep =>
      'O sono afeta a energia, o humor e a concentração. Suas respostas nos ajudam a sugerir as atividades certas para relaxar.';

  @override
  String get assessWbWhyStress =>
      'O estresse que não desliga costuma aparecer no sono e no humor. Isso nos ajuda a ver se ele está se acumulando.';

  @override
  String get assessWbWhyConnection =>
      'Sentir conexão com outras pessoas é uma das maiores proteções do bem-estar.';

  @override
  String get assessInsWellbeingTitle => 'Avaliação de bem-estar';

  @override
  String get assessStemTwoWeeks => 'Nas últimas duas semanas';

  @override
  String get assessInsWellbeingSummary =>
      'Um olhar amplo sobre quatro áreas do dia a dia: humor, sono, estresse e conexão. Mostra quais áreas vão bem e quais podem merecer um pouco de atenção, com sugestões para cada uma.';

  @override
  String get assessInsWellbeingConcern => 'dificuldades em uma ou mais áreas';

  @override
  String get assessInsWellbeingWhy =>
      'Esta avaliação olha para várias áreas do dia a dia para que seu plano foque no que mais importa para você agora.';

  @override
  String get assessWbQ1 =>
      'Com que frequência você se sentiu alegre e de bom humor?';

  @override
  String get assessWbQ2 =>
      'Com que frequência você se sentiu pra baixo, sem ânimo ou triste?';

  @override
  String get assessWbQ3 =>
      'Com que frequência você aproveitou as coisas que costuma gostar de fazer?';

  @override
  String get assessWbQ4 =>
      'Com que frequência você sentiu esperança em relação aos próximos dias?';

  @override
  String get assessWbQ5 =>
      'Com que frequência você acordou com a sensação de ter descansado?';

  @override
  String get assessWbQ6 =>
      'Com que frequência foi difícil pegar no sono ou continuar dormindo?';

  @override
  String get assessWbQ7 =>
      'Com que frequência você sentiu sono ou esgotamento durante o dia?';

  @override
  String get assessWbQ8 =>
      'Com que frequência você manteve um horário de dormir mais ou menos regular?';

  @override
  String get assessWbQ9 =>
      'Com que frequência você sentiu nervosismo ou não conseguiu desligar?';

  @override
  String get assessWbQ10 =>
      'Com que frequência você sentiu que conseguia dar conta do que o dia pedia?';

  @override
  String get assessWbQ11 =>
      'Com que frequência você sentiu irritação ou impaciência?';

  @override
  String get assessWbQ12 =>
      'Com que frequência você teve um tempo que parecia só seu?';

  @override
  String get assessWbQ13 =>
      'Com que frequência você sentiu proximidade com as pessoas à sua volta?';

  @override
  String get assessWbQ14 =>
      'Com que frequência você sentiu solidão ou exclusão?';

  @override
  String get assessWbQ15 =>
      'Com que frequência você teve alguém com quem conversar quando precisou?';

  @override
  String get assessWbQ16 =>
      'Com que frequência você quis ficar mais na sua do que o normal?';

  @override
  String get assessInsPhq9Title => 'Avaliação de humor';

  @override
  String get assessInsPhq9Summary =>
      'Analisa com que frequência humor baixo, cansaço e perda de interesse têm atrapalhado você. Mostra uma faixa, com uma explicação e sugestões do que fazer em seguida.';

  @override
  String get assessInsPhq9Concern => 'humor baixo';

  @override
  String get assessInsPhq9Why =>
      'Estas perguntas fazem parte de uma triagem de humor muito usada. Juntas, elas mostram o quanto o humor baixo tem afetado o dia a dia.';

  @override
  String get assessInsPhq9Topic1 => 'Interesse ou prazer em fazer as coisas';

  @override
  String get assessInsPhq9Topic2 => 'Sentir-se pra baixo ou sem esperança';

  @override
  String get assessInsPhq9Topic3 => 'Sono: pouco demais ou demais';

  @override
  String get assessInsPhq9Topic4 => 'Cansaço ou pouca energia';

  @override
  String get assessInsPhq9Topic5 => 'Apetite: pouco demais ou demais';

  @override
  String get assessInsPhq9Topic6 => 'Como você tem se sentido em relação a si';

  @override
  String get assessInsPhq9Topic7 => 'Concentração nas coisas do dia a dia';

  @override
  String get assessInsPhq9Topic8 =>
      'Mover-se ou falar mais devagar, ou sentir inquietação';

  @override
  String get assessInsPhq9Topic9 =>
      'Pensamentos de que seria melhor não estar aqui, ou de se machucar';

  @override
  String get assessInsGad7Title => 'Avaliação de ansiedade';

  @override
  String get assessInsGad7Summary =>
      'Analisa com que frequência preocupação, nervosismo e tensão têm atrapalhado você. Mostra uma faixa, com uma explicação e sugestões do que fazer em seguida.';

  @override
  String get assessInsGad7Concern => 'preocupação e nervosismo';

  @override
  String get assessInsGad7Why =>
      'Estas perguntas fazem parte de uma triagem de ansiedade muito usada. Elas mostram o quanto a preocupação tem afetado o dia a dia.';

  @override
  String get assessInsGad7Topic1 => 'Sentir nervosismo ou tensão';

  @override
  String get assessInsGad7Topic2 =>
      'Conseguir parar ou controlar a preocupação';

  @override
  String get assessInsGad7Topic3 => 'Preocupar-se com muitas coisas diferentes';

  @override
  String get assessInsGad7Topic4 => 'Dificuldade para relaxar';

  @override
  String get assessInsGad7Topic5 =>
      'Sentir tanta inquietação que é difícil ficar no lugar';

  @override
  String get assessInsGad7Topic6 => 'Irritar-se ou aborrecer-se com facilidade';

  @override
  String get assessInsGad7Topic7 => 'Sentir que algo terrível pode acontecer';

  @override
  String get assessInsPss10Title => 'Avaliação de estresse';

  @override
  String get assessStemLastMonth => 'No último mês';

  @override
  String get assessInsPss10Summary =>
      'Analisa o quanto a vida tem parecido imprevisível, fora de controle e sobrecarregada ultimamente. Mede o estresse percebido, não uma doença.';

  @override
  String get assessInsPss10Concern => 'estresse';

  @override
  String get assessInsPss10Why =>
      'Estas perguntas medem o quanto a vida tem parecido estressante para você, o que é diferente de quanta coisa está acontecendo.';

  @override
  String get assessInsPss10Topic1 => 'Abalar-se com algo inesperado';

  @override
  String get assessInsPss10Topic2 =>
      'Sentir que não consegue controlar coisas importantes';

  @override
  String get assessInsPss10Topic3 => 'Sentir nervosismo e estresse';

  @override
  String get assessInsPss10Topic4 =>
      'Sentir confiança para lidar com problemas pessoais';

  @override
  String get assessInsPss10Topic5 =>
      'Sentir que as coisas estavam saindo como você queria';

  @override
  String get assessInsPss10Topic6 => 'Sentir que não dá conta de tudo';

  @override
  String get assessInsPss10Topic7 => 'Conseguir controlar as irritações';

  @override
  String get assessInsPss10Topic8 => 'Sentir que as coisas estão sob controle';

  @override
  String get assessInsPss10Topic9 =>
      'Sentir raiva por coisas fora do seu controle';

  @override
  String get assessInsPss10Topic10 => 'Dificuldades se acumulando demais';

  @override
  String get assessInsIsiTitle => 'Avaliação de sono';

  @override
  String get assessInsIsiSummary =>
      'Analisa como você pega no sono, se continua dormindo, se acorda cedo demais e como o sono afeta seus dias. Mostra uma faixa e sugestões para noites melhores.';

  @override
  String get assessInsIsiConcern => 'dificuldades para dormir';

  @override
  String get assessInsIsiWhy =>
      'Estas perguntas fazem parte de uma triagem de sono muito usada. Elas mostram o quanto o sono tem afetado seus dias.';

  @override
  String get assessInsIsiTopic1 => 'Dificuldade para pegar no sono';

  @override
  String get assessInsIsiTopic2 => 'Dificuldade para continuar dormindo';

  @override
  String get assessInsIsiTopic3 => 'Acordar cedo demais';

  @override
  String get assessInsIsiTopic4 => 'Satisfação com seu sono atual';

  @override
  String get assessInsIsiTopic5 =>
      'O quanto os problemas de sono são perceptíveis para os outros';

  @override
  String get assessInsIsiTopic6 => 'Preocupação ou angústia com seu sono';

  @override
  String get assessInsIsiTopic7 =>
      'Como o sono afeta seu funcionamento no dia a dia';

  @override
  String get assessInsBrsTitle => 'Avaliação de resiliência';

  @override
  String get assessStemInGeneral => 'Pensando em você de modo geral';

  @override
  String get assessInsBrsSummary =>
      'Analisa como você costuma se recuperar depois de momentos difíceis. Descreve uma força que você pode desenvolver, não uma fraqueza.';

  @override
  String get assessInsBrsConcern =>
      'dificuldade para se recuperar de momentos difíceis';

  @override
  String get assessInsBrsWhy =>
      'Saber como você costuma se recuperar de contratempos nos ajuda a sugerir práticas que aproveitam o que já funciona.';

  @override
  String get assessInsBrsTopic1 =>
      'Recuperar-se rápido depois de momentos difíceis';

  @override
  String get assessInsBrsTopic2 =>
      'Ter dificuldade para passar por situações estressantes';

  @override
  String get assessInsBrsTopic3 => 'Recuperar-se de uma situação estressante';

  @override
  String get assessInsBrsTopic4 =>
      'Achar difícil se reerguer quando algo ruim acontece';

  @override
  String get assessInsBrsTopic5 => 'Atravessar momentos difíceis';

  @override
  String get assessInsBrsTopic6 =>
      'Levar muito tempo para superar contratempos';

  @override
  String get assessInsUcla3Title => 'Avaliação de solidão';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary =>
      'Três perguntas curtas sobre sentir conexão com outras pessoas. A solidão é comum e pode mudar.';

  @override
  String get assessInsUcla3Concern => 'sensação de desconexão';

  @override
  String get assessInsUcla3Why =>
      'Sentir desconexão afeta o sono, o humor e o estresse. Três perguntas bastam para ver se isso merece atenção.';

  @override
  String get assessInsUcla3Topic1 => 'Falta de companhia';

  @override
  String get assessInsUcla3Topic2 => 'Sentir exclusão';

  @override
  String get assessInsUcla3Topic3 => 'Sentir isolamento das outras pessoas';

  @override
  String get assessInsWho5Title => 'Índice de bem-estar';

  @override
  String get assessInsWho5ShortTitle => 'Índice de bem-estar';

  @override
  String get assessInsWho5Summary =>
      'Cinco perguntas curtas sobre bem-estar positivo: humor, calma, energia, descanso e interesse. Respostas mais altas indicam mais bem-estar.';

  @override
  String get assessInsWho5Concern => 'bem-estar baixo';

  @override
  String get assessInsWho5Why =>
      'Esta é uma medida breve e muito usada de bem-estar positivo.';

  @override
  String get assessInsWho5Topic1 => 'Sentir alegria e bom humor';

  @override
  String get assessInsWho5Topic2 => 'Sentir calma e tranquilidade';

  @override
  String get assessInsWho5Topic3 => 'Sentir disposição e vigor';

  @override
  String get assessInsWho5Topic4 => 'Acordar com a sensação de descanso';

  @override
  String get assessInsWho5Topic5 =>
      'Um dia a dia cheio de coisas que interessam a você';

  @override
  String get assessInsAsrsTitle => 'Avaliação de atenção';

  @override
  String get assessInsAsrsSummary =>
      'Analisa a atenção e a inquietação no dia a dia.';

  @override
  String get assessInsAsrsConcern => 'dificuldades de atenção';

  @override
  String get assessInsPcptsd5Title => 'Avaliação relacionada a trauma';

  @override
  String get assessInsPcptsd5Summary =>
      'Analisa como uma experiência difícil do passado ainda pode estar afetando você.';

  @override
  String get assessInsPcptsd5Concern => 'uma experiência difícil';

  @override
  String get assessInsMdqTitle => 'Avaliação de oscilações de humor';

  @override
  String get assessInsMdqSummary =>
      'Analisa períodos de energia ou humor anormalmente altos.';

  @override
  String get assessInsMdqConcern => 'oscilações de humor';

  @override
  String get assessAreaWellbeing => 'Bem-estar';

  @override
  String get assessAreaMood => 'Humor';

  @override
  String get assessAreaAnxiety => 'Ansiedade';

  @override
  String get assessAreaStress => 'Estresse';

  @override
  String get assessAreaSleep => 'Sono';

  @override
  String get assessAreaResilience => 'Resiliência';

  @override
  String get assessAreaLoneliness => 'Solidão';

  @override
  String get assessAreaFocused => 'Específicas';

  @override
  String get assessDomainMood => 'Humor';

  @override
  String get assessDomainSleep => 'Sono';

  @override
  String get assessDomainStress => 'Estresse';

  @override
  String get assessDomainConnection => 'Conexão';

  @override
  String get assessTimeframeTwoWeeks => 'Últimas duas semanas';

  @override
  String get assessTimeframeMonth => 'Último mês';

  @override
  String get assessTimeframeSixMonths => 'Últimos seis meses';

  @override
  String get assessTimeframeGeneral => 'Em geral';

  @override
  String get assessTimeframeEver => 'Na vida toda';

  @override
  String get assessBandTypical => 'Típica';

  @override
  String get assessBandSomewhatElevated => 'Um pouco elevada';

  @override
  String get assessBandElevated => 'Elevada';

  @override
  String get assessBandTypicalLower => 'típica';

  @override
  String get assessBandSomewhatElevatedLower => 'um pouco elevada';

  @override
  String get assessBandElevatedLower => 'elevada';

  @override
  String assessBandSentence(String band) {
    return 'Seu resultado está na parte $band da faixa';
  }

  @override
  String get assessWhenTwoWeeks => 'as últimas duas semanas';

  @override
  String get assessWhenMonth => 'o último mês';

  @override
  String get assessWhenGeneral => 'como as coisas estão em geral';

  @override
  String assessNotDiagnosisNote(String when) {
    return 'Este é um resultado de triagem, não um diagnóstico. Ele reflete suas respostas sobre $when e pode mudar.';
  }

  @override
  String get assessStepTalkTitle => 'Conversar sobre isso';

  @override
  String get assessStepTalkDetail => 'Com sua companhia de IA, agora';

  @override
  String get assessStepProTitle => 'Pense em conversar com um profissional';

  @override
  String get assessStepProDetail => 'Veja quem tem horário esta semana';

  @override
  String get assessStepRemindTitle => 'Fazer de novo em duas semanas';

  @override
  String get assessStepRemindDetail =>
      'Vamos lembrar você uma vez, discretamente';

  @override
  String get assessStepGentlerTitle => 'Uma rotina mais suave esta semana';

  @override
  String get assessStepGentlerDetail =>
      'Sessões mais curtas, escolhidas para dias de pouca energia';

  @override
  String get assessStepRoutineTitle => 'Continue com sua rotina';

  @override
  String get assessStepRoutineReady => 'Seu plano para hoje está pronto';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return 'Hoje: $done de $total feitas';
  }

  @override
  String get assessIncompleteHeadline => 'Esta avaliação ainda não terminou';

  @override
  String assessIncompleteBody(int answered, int total) {
    return 'Você respondeu $answered de $total perguntas. Não mostramos resultado com respostas parciais, porque ele poderia enganar.';
  }

  @override
  String get assessIncompleteNextLabel => 'Suas opções';

  @override
  String assessResumeFromQuestion(int number) {
    return 'Retomar da pergunta $number';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam cerca de $count minutos',
      one: 'Falta cerca de um minuto',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => 'Começar de novo';

  @override
  String get assessStartAgainFresh => 'Começar da primeira pergunta';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Apaga suas $count respostas salvas',
      one: 'Apaga sua única resposta salva',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline => 'Suas respostas estão numa faixa típica';

  @override
  String get assessTypicalBody =>
      'Em comparação com a maioria das pessoas que fazem esta avaliação, suas respostas não indicam uma preocupação específica agora. Se algo mudar, você pode refazê-la a qualquer momento.';

  @override
  String get assessNextKeepGoing => 'Continue assim';

  @override
  String get assessMildHeadline =>
      'Suas respostas estão numa faixa um pouco elevada';

  @override
  String assessMildBody(String concern, String when) {
    return 'Algumas respostas sugerem que, em alguns momentos durante $when, você sentiu o impacto de: $concern. Vale ficar de olho, e pequenas mudanças costumam ajudar. Uma triagem não consegue dizer o porquê.';
  }

  @override
  String get assessNextWhatYouCanDo => 'O que você pode fazer em seguida';

  @override
  String get assessElevatedHeadline =>
      'Suas respostas estão numa faixa elevada';

  @override
  String assessElevatedBody(String concern, String when) {
    return 'Várias respostas sugerem que, durante $when, você sentiu o impacto de: $concern. Isso merece atenção, e é comum. Uma triagem não consegue dizer o porquê.';
  }

  @override
  String get assessReviewHeadline => 'Recomendamos uma avaliação profissional';

  @override
  String get assessReviewBody =>
      'Algumas das suas respostas sugerem que seria bom conversar em breve com um profissional qualificado. Isto não é um diagnóstico. É um incentivo para ter uma conversa de verdade com alguém preparado para ajudar.';

  @override
  String get assessNextMeantime => 'Enquanto isso';

  @override
  String get assessStepBreathingResetTitle =>
      'Uma pausa para respirar de três minutos';

  @override
  String get assessStepBreathingResetDetail => 'Para agora';

  @override
  String get assessStepSleepTitle => 'Apoio ao sono';

  @override
  String get assessStepSleepDetail =>
      'Áudios para relaxar e rotinas de sono suaves';

  @override
  String get assessStepStressTitle => 'Respiração para o estresse';

  @override
  String get assessStepStressDetail => 'Práticas curtas que ajudam a desligar';

  @override
  String get assessStepTakeMoodCheck => 'Fazer a avaliação de humor';

  @override
  String get assessStepTakeSleepCheck => 'Fazer a avaliação de sono';

  @override
  String get assessStepTakeStressCheck => 'Fazer a avaliação de estresse';

  @override
  String get assessStepTakeLonelinessCheck => 'Fazer a avaliação de solidão';

  @override
  String assessStepTakeCheckWhy(String area) {
    return 'Sugerido porque $area se destacou';
  }

  @override
  String get assessAreasReviewBody =>
      'Várias áreas se destacam ao mesmo tempo. Um profissional qualificado pode ajudar você a entender isso. Isto não é um diagnóstico. É um incentivo para ter uma conversa de verdade com alguém preparado para ajudar.';

  @override
  String get assessAreasTypicalBody =>
      'Em humor, sono, estresse e conexão, suas respostas não indicam uma preocupação específica agora. Se algo mudar, você pode refazer a avaliação a qualquer momento.';

  @override
  String get assessAreasOneHeadline =>
      'A maioria das áreas está numa faixa típica';

  @override
  String assessAreasOneBody(String area) {
    return '$area se destaca como a área que merece um pouco de atenção. Uma triagem não consegue dizer o porquê, e coisas assim costumam mudar.';
  }

  @override
  String get assessAreasSomeHeadline =>
      'Algumas áreas podem precisar de atenção';

  @override
  String assessAreasSomeBody(String areas) {
    return '$areas se destacam. Isso é comum, e pequenas mudanças em uma costumam ajudar as outras. Uma triagem não consegue dizer o porquê.';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first e $last';
  }

  @override
  String get assessListSeparator => ', ';

  @override
  String get assessBadgeCompleted => 'Concluída';

  @override
  String get assessBadgeIncomplete => 'Incompleta';

  @override
  String get assessBadgeReview => 'Avaliação sugerida';

  @override
  String get assessErrorOffline =>
      'Você está offline ou o servidor está fora de alcance.';

  @override
  String get assessErrorNoSession =>
      'Esta avaliação não está mais em andamento.';

  @override
  String get assessToday => 'Hoje';

  @override
  String get assessYesterday => 'Ontem';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count dias',
      one: 'há 1 dia',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count semanas',
      one: 'há 1 semana',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count meses',
      one: 'há 1 mês',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perguntas',
      one: '1 pergunta',
    );
    return '$_temp0 · $minutes min';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perguntas',
      one: '1 pergunta',
    );
    return '$_temp0 · cerca de $minutes min';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perguntas',
      one: '1 pergunta',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => 'Em andamento';

  @override
  String get assessStatusNotStarted => 'Não iniciada';

  @override
  String get assessNotDiagnosisShort =>
      'Um resultado de triagem, não um diagnóstico.';

  @override
  String get assessOfflineTitle => 'Você está offline';

  @override
  String get assessOfflineBody =>
      'Suas respostas estão salvas neste dispositivo e serão sincronizadas quando você voltar a ficar online.';

  @override
  String get assessRetry => 'Tentar de novo';

  @override
  String assessAnsweredOf(int done, int total) {
    return '$done de $total respondidas';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return '$done de $total respondidas · suas respostas ficam salvas por 7 dias';
  }

  @override
  String get assessResume => 'Retomar';

  @override
  String assessResumeCheck(String check) {
    return 'Retomar $check';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return 'Sugerido: $check. $reason';
  }

  @override
  String get assessSuggestedNext => 'SUGERIDO A SEGUIR';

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
      'Triagens de atenção, relacionadas a trauma e outras específicas são liberadas depois de uma primeira conversa com um profissional.';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area: respostas insuficientes para dizer';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area: $band';
  }

  @override
  String get assessDomainNotEnough => 'Respostas insuficientes';

  @override
  String get assessScreeningResultEyebrow => 'RESULTADO DA TRIAGEM';

  @override
  String get assessReviewCardTitle => 'Converse com um profissional em breve';

  @override
  String get assessReviewCardBody =>
      'Você pode compartilhar este resultado ao agendar, para não precisar explicar tudo do começo.';

  @override
  String get assessFindProfessional => 'Encontrar um profissional';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return 'Se você não se sente em segurança agora, entre em contato com os serviços de emergência locais (112) ou com $crisisLine.';
  }

  @override
  String get assessGetHelpNow => 'Buscar ajuda agora';

  @override
  String get assessRemindToast =>
      'Vamos lembrar você uma vez, daqui a duas semanas';

  @override
  String get assessStartAgainTitle => 'Começar de novo?';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Suas $count respostas salvas serão apagadas. Isso não pode ser desfeito.',
      one: 'Sua única resposta salva será apagada. Isso não pode ser desfeito.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => 'Manter minhas respostas';

  @override
  String assessSharedWith(String name) {
    return 'Compartilhado com $name';
  }

  @override
  String get assessSharedBody =>
      'O profissional vê este resultado, a data e a versão. Não as suas respostas individuais.';

  @override
  String get assessStop => 'Parar';

  @override
  String get assessStopSharing => 'Parar de compartilhar';

  @override
  String get assessSharingStopped => 'Compartilhamento interrompido';

  @override
  String get assessHowWorkedOut => 'Como isto é calculado';

  @override
  String get assessHowWorkedOutBody =>
      'Cada resposta tem um valor fixo. Somamos os valores usando regras de pontuação testadas, nunca IA, e colocamos o total em uma de três faixas. As mesmas respostas sempre dão o mesmo resultado.';

  @override
  String get assessHowCheck => 'Avaliação';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check ($code)';
  }

  @override
  String get assessHowInstrumentVersion => 'Versão do instrumento';

  @override
  String get assessHowScoringVersion => 'Versão da pontuação';

  @override
  String get assessHowWordingVersion => 'Versão do texto';

  @override
  String get assessHowYourTotal => 'Seu total';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score (de $min a $max possíveis)';
  }

  @override
  String get assessHowYourScore => 'Sua pontuação';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return 'Média $score (de $min a $max possíveis)';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent% (total $score de $max)';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return '$score de $max perguntas de triagem atendidas';
  }

  @override
  String get assessHowSource => 'Fonte';

  @override
  String get assessHowSkipped => 'Puladas';

  @override
  String get assessHowCompleted => 'Concluída';

  @override
  String get assessHowWorkedOutNote =>
      'Um total sozinho nunca é usado para diagnosticar ou decidir um tratamento. Só um profissional qualificado pode fazer isso, com uma conversa adequada.';

  @override
  String get assessShareTitle => 'Compartilhar ou baixar';

  @override
  String assessShareWith(String name) {
    return 'Compartilhar com $name';
  }

  @override
  String get assessYourProfessional => 'seu profissional';

  @override
  String get assessShareBeforeConsultation => 'Antes da sua próxima consulta';

  @override
  String assessShareAgreeSemantic(String name) {
    return 'Concordo em compartilhar este resultado, a data e a versão com $name';
  }

  @override
  String assessShareAgree(String name) {
    return 'Concordo em compartilhar este resultado, a data e a versão com $name. Posso parar de compartilhar a qualquer momento.';
  }

  @override
  String get assessShareResult => 'Compartilhar resultado';

  @override
  String assessShareAlready(String name) {
    return 'Este resultado está compartilhado com $name.';
  }

  @override
  String get assessDownloadSummary => 'Baixar um resumo (PDF)';

  @override
  String get assessSummarySaved => 'Resumo salvo nos seus downloads';

  @override
  String get assessShareNote =>
      'Suas respostas individuais nunca são compartilhadas. Um resumo inclui a avaliação, a data, a versão e a faixa, com a observação sobre triagem.';

  @override
  String get assessWhyTitle => 'Por que perguntamos isto';

  @override
  String assessWhyTopic(String topic) {
    return 'Esta pergunta é sobre: $topic.';
  }

  @override
  String get assessWhyPrivacy =>
      'Suas respostas são privadas, a menos que você escolha compartilhá-las. Você pode pausar a qualquer momento.';

  @override
  String get assessGotIt => 'Entendi';

  @override
  String get assessLockedTitle => 'Isto ainda não está disponível para você';

  @override
  String get assessLockedBody =>
      'As triagens específicas são liberadas depois de uma primeira conversa com um profissional, para que alguém possa analisar o resultado com você.';

  @override
  String get assessBackToAssessments => 'Voltar às avaliações';

  @override
  String get assessNotFoundTitle => 'Não encontramos esta avaliação';

  @override
  String get assessNotFoundBody =>
      'Ela pode ter sido renomeada ou desativada. Suas respostas e resultados salvos estão seguros.';

  @override
  String get assessFirstResult => 'Seu primeiro resultado nesta avaliação.';

  @override
  String assessLastTime(String date, String band) {
    return 'Da última vez, $date: $band.';
  }

  @override
  String get assessHistoryLink => 'Histórico';

  @override
  String get assessConsentScreening =>
      'Entendo que isto é uma triagem, não um diagnóstico';

  @override
  String get assessConsentRequired => 'Necessário para continuar';

  @override
  String get assessConsentProcess =>
      'Processar minhas respostas para mostrar meu resultado';

  @override
  String assessConsentShare(String name) {
    return 'Compartilhar este resultado com $name';
  }

  @override
  String get assessConsentShareDetail =>
      'Opcional · antes da sua próxima consulta';

  @override
  String get assessScreeningEyebrow => 'TRIAGEM';

  @override
  String assessAboutMinutes(int minutes) {
    return 'Cerca de $minutes min';
  }

  @override
  String get assessSkipAnyQuestion => 'Pule qualquer pergunta';

  @override
  String get assessBoundaryNote =>
      'Um resultado de triagem não é um diagnóstico. Só um profissional qualificado pode diagnosticar ou recomendar tratamento.';

  @override
  String get assessExpectPrivate =>
      'Privado para você. Ninguém vê suas respostas, a menos que você escolha compartilhar um resultado.';

  @override
  String get assessExpectPause =>
      'Pause a qualquer momento. As respostas ficam salvas por 7 dias, em qualquer dispositivo.';

  @override
  String get assessExpectOnScreen =>
      'Seu resultado aparece na tela, nunca numa notificação.';

  @override
  String get assessBeforeYouStart => 'Antes de começar';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title. $detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return 'As perguntas vêm do $code, usado sob licença e revisado pela nossa equipe clínica.';
  }

  @override
  String get assessSourceOwn =>
      'As perguntas foram escritas em linguagem simples pela equipe clínica do Mettafy.';

  @override
  String get assessStartCheck => 'Começar a avaliação';

  @override
  String get assessTickToContinue =>
      'Marque as duas primeiras caixas para continuar.';

  @override
  String get assessHistoryNote =>
      'Os resultados são comparados só com os seus próprios resultados anteriores da mesma avaliação. Você pode apagar qualquer um deles.';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · versão $version';
  }

  @override
  String get assessDeleteTitle => 'Apagar este resultado?';

  @override
  String assessDeleteBody(String check, String date) {
    return 'O resultado de $check de $date será removido do seu histórico e de tudo o que você compartilhou. Isso não pode ser desfeito.';
  }

  @override
  String get assessKeepIt => 'Manter';

  @override
  String get assessDelete => 'Apagar';

  @override
  String get assessResultDeleted => 'Resultado apagado';

  @override
  String get assessFilterAll => 'Todas';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge. Toque e segure para apagar.';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return 'Apagar $check de $date';
  }

  @override
  String get assessNoResultsTitle => 'Nenhum resultado ainda';

  @override
  String get assessNoResultsBody =>
      'Depois da sua primeira avaliação, os resultados aparecem aqui para você ver como as coisas mudam com o tempo.';

  @override
  String get assessTakeWellbeingCheck => 'Fazer a avaliação de bem-estar';

  @override
  String assessNoResultYetBody(String check) {
    return 'Depois de fazer pela primeira vez: $check, seu resultado aparece aqui para você ver como as coisas mudam com o tempo.';
  }

  @override
  String assessTakeCheck(String check) {
    return 'Fazer: $check';
  }

  @override
  String get assessNewerInProgress =>
      'Uma avaliação mais recente está em andamento';

  @override
  String assessQuestionOf(int number, int total) {
    return 'Pergunta $number de $total';
  }

  @override
  String get assessPause => 'Pausar';

  @override
  String assessQuestionAbout(String topic) {
    return 'Sobre: $topic';
  }

  @override
  String get assessAnswerGroup => 'Resposta';

  @override
  String get assessSkipQuestion => 'Pular esta pergunta';

  @override
  String get assessWhyAsked => 'Por que estão me perguntando isto?';

  @override
  String get assessPreviousQuestion => 'Pergunta anterior';

  @override
  String get assessPauseTitle => 'Pausar aqui?';

  @override
  String get assessPauseNothingSaved =>
      'Nada foi salvo ainda. Você pode começar quando quiser.';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Suas $count respostas ficam salvas por 7 dias. Você pode retomar da pergunta $question em qualquer dispositivo.',
      one:
          'Sua única resposta fica salva por 7 dias. Você pode retomar da pergunta $question em qualquer dispositivo.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => 'Continuar';

  @override
  String get assessLeave => 'Sair';

  @override
  String get assessSaveAndExit => 'Salvar e sair';

  @override
  String get assessDiscardAnswers => 'Descartar minhas respostas';

  @override
  String get assessExpiredTitle =>
      'Você saiu da conta para manter a privacidade';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Você ficou ausente por um tempo. Suas $count respostas estão salvas, e você vai voltar direto para a pergunta $question.',
      one:
          'Você ficou ausente por um tempo. Sua única resposta está salva, e você vai voltar direto para a pergunta $question.',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => 'Entrar de novo';

  @override
  String get assessNotNow => 'Agora não';

  @override
  String get assessSafetyTitle => 'Obrigado por compartilhar isso';

  @override
  String get assessSafetyBody =>
      'Uma das suas respostas diz que você teve pensamentos de não estar aqui, ou de se machucar. Isso é muito peso para carregar, e você não precisa carregá-lo sem apoio. Conversar com alguém pode ajudar, agora mesmo.';

  @override
  String get assessSafetyTalkNow => 'Falar com alguém agora';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return 'Gratuito e confidencial · $crisisLine';
  }

  @override
  String get assessSafetyBookPro => 'Agendar com um profissional';

  @override
  String get assessSafetyDanger =>
      'Se você está em perigo imediato, entre em contato com os serviços de emergência locais (112).';

  @override
  String get assessSafetyPrivacy =>
      'Sua resposta fica com esta avaliação para que seu resultado possa sugerir o próximo passo certo. Ela não é compartilhada, a menos que você escolha.';

  @override
  String get assessSafetyGetSupport => 'Buscar apoio agora';

  @override
  String get assessSafetyContinue => 'Continuar a avaliação';

  @override
  String get assessProcessingLabel => 'Calculando seu resultado';

  @override
  String get assessProcessingOfflineTitle => 'Suas respostas estão salvas';

  @override
  String get assessProcessingTitle => 'Analisando suas respostas';

  @override
  String get assessProcessingOfflineBody =>
      'Você está offline. Vamos calcular seu resultado assim que você voltar a ficar online. Ele aparece aqui e nunca numa notificação.';

  @override
  String get assessProcessingBody =>
      'Só alguns segundos. Seu resultado aparece aqui e nunca numa notificação.';

  @override
  String get assessTryAgain => 'Tentar de novo';

  @override
  String get assessShowResult => 'Mostrar resultado';

  @override
  String get assessPreviewTitle => 'Pré-visualizar estados da avaliação';

  @override
  String get assessPreviewTypical => 'Resultado · faixa típica';

  @override
  String get assessPreviewMild => 'Resultado · um pouco elevada';

  @override
  String get assessPreviewElevated => 'Resultado · elevada';

  @override
  String get assessPreviewIncomplete => 'Resultado · incompleta';

  @override
  String get assessPreviewReview => 'Resultado · avaliação profissional';

  @override
  String get assessPreviewSafety => 'Pergunta · resposta de segurança';

  @override
  String get assessPreviewSafetyDetail => 'Aviso de apoio';

  @override
  String get assessPreviewExpired => 'Pergunta · sessão expirada';

  @override
  String get assessPreviewProcessing => 'Processando';

  @override
  String get assessPreviewLocked => 'Triagem específica · bloqueada';

  @override
  String get assessPreviewLockedDetail => 'Permissão negada';

  @override
  String get assessCentreIntro =>
      'Triagens curtas que mostram onde você está hoje. Nunca são um diagnóstico.';

  @override
  String get assessByArea => 'POR ÁREA';

  @override
  String get assessTitle => 'Avaliar';

  @override
  String get assessHistoryTitle => 'Histórico de avaliações';

  @override
  String assessSavedToast(int question) {
    return 'Salvo. Retome da pergunta $question quando quiser.';
  }

  @override
  String get assessLeaveTitle => 'Sair sem salvar?';

  @override
  String get assessLeaveBody =>
      'Suas respostas a esta avaliação serão apagadas. Isso não pode ser desfeito.';

  @override
  String get assessDiscardAndLeave => 'Descartar e sair';

  @override
  String assessSignedInToast(int question) {
    return 'Você entrou. Voltou para a pergunta $question.';
  }

  @override
  String get assessSeeMyResult => 'Ver meu resultado';

  @override
  String get assessNext => 'Próxima';

  @override
  String get assessByAreaHeader => 'Por área';

  @override
  String get assessAssessments => 'Avaliações';

  @override
  String get assessLatestResults => 'Resultados mais recentes';

  @override
  String get assessSeeAll => 'Ver tudo';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge';
  }

  @override
  String get assessBoundaryTitle => 'Triagem, não diagnóstico';

  @override
  String get assessBoundaryScoring =>
      'Os resultados são calculados por regras de pontuação fixas e testadas, nunca por IA, e comparados só com os seus próprios resultados anteriores.';

  @override
  String get assessFocusedScreenings => 'Triagens específicas';

  @override
  String get assessAfterFirstConversation => 'Depois de uma primeira conversa';

  @override
  String get assessTakeItAgain => 'Fazer de novo';

  @override
  String get assessHistoryVersionsNote =>
      'Um resultado de triagem, não um diagnóstico. As versões mostram qual texto e qual pontuação aprovados foram usados.';

  @override
  String get assessResultCrumb => 'Resultado';

  @override
  String assessResultEyebrow(String date) {
    return 'Resultado da triagem · $date';
  }

  @override
  String get assessResultFooter =>
      'O Mettafy apoia o bem-estar. Ele não faz diagnósticos.';

  @override
  String get assessMeansTitle => 'O que significa';

  @override
  String get assessMeans1 =>
      'Onde suas respostas ficam em comparação com a maioria das pessoas que fazem esta avaliação.';

  @override
  String assessMeans2(String when) {
    return 'Como as coisas têm estado durante $when.';
  }

  @override
  String get assessMeans3 =>
      'Um ponto de partida para escolher o que pode ajudar.';

  @override
  String get assessNotMeansTitle => 'O que não significa';

  @override
  String get assessNotMeans1 =>
      'Não é um diagnóstico. Só um profissional qualificado pode diagnosticar.';

  @override
  String get assessNotMeans2 =>
      'Não consegue dizer por que você se sente assim.';

  @override
  String get assessNotMeans3 =>
      'Não é definitivo. Os resultados costumam mudar, e você pode refazer a avaliação.';

  @override
  String get assessShareCardBody =>
      'Para você não precisar explicar tudo do começo. Só com seu consentimento, e você pode parar a qualquer momento.';

  @override
  String assessChangeBetter(String date) {
    return 'Melhor do que em $date: uma mudança grande o bastante para importar.';
  }

  @override
  String assessChangeWorse(String date) {
    return 'Mais difícil do que em $date: uma mudança grande o bastante para importar.';
  }

  @override
  String assessChangeSame(String date) {
    return 'Mais ou menos como em $date. Pequenos altos e baixos são normais.';
  }

  @override
  String assessRecheckOn(String date) {
    return 'Um bom momento para verificar de novo: $date.';
  }

  @override
  String get assessSuggestStart =>
      'Sugerido porque é a forma mais rápida de ver por onde começar.';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return 'Sugerido porque $area se destacou na sua verificação de bem-estar de $date.';
  }

  @override
  String assessSuggestRecheck(String date) {
    return 'Sugerido porque é hora de ver como as coisas mudaram desde a sua verificação de $date.';
  }

  @override
  String get assessInsDailyLifeTopic =>
      'Quanto esses problemas dificultaram o trabalho, a vida em casa ou o convívio com outras pessoas';

  @override
  String get assessHowDailyLife => 'Efeito na vida diária';

  @override
  String get assessTrendTitle => 'Seus resultados ao longo do tempo';

  @override
  String get assessTrendHigherBetter => 'Mais alto é melhor.';

  @override
  String get assessTrendHigherHarder =>
      'Mais alto significa que as coisas estão mais difíceis.';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return '$count resultados de $from a $to. Último: $value.';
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
  String get billPayOnWeb => 'Por enquanto, pague pela web.';

  @override
  String get billCheckoutLoadFailed =>
      'O checkout da Razorpay não carregou. Verifique sua conexão e tente de novo.';

  @override
  String get billCrisisAlwaysFree => 'A ajuda em crise é sempre gratuita.';

  @override
  String get billFewerThan20 => 'menos de 20';

  @override
  String get billDemoPaymentLabel =>
      'Pagamento de demonstração — nenhum dinheiro é movimentado';

  @override
  String billDemoBody(String amount) {
    return 'Os pagamentos estão em modo de demonstração, então nada é cobrado. Escolha como este pagamento de $amount deve terminar.';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return 'Os pagamentos estão em modo de demonstração, então nada é cobrado. Escolha como este pagamento de $amount por $description deve terminar.';
  }

  @override
  String get billDemoSucceeds => 'Pagamento aprovado';

  @override
  String get billDemoPending => 'Pagamento ainda em confirmação';

  @override
  String get billDemoFails => 'Pagamento recusado';

  @override
  String get billWelcomePro => 'Boas-vindas ao Mettafy Pro. Obrigado.';

  @override
  String get billPendingTitle => 'O pagamento está sendo confirmado';

  @override
  String get billPendingBody =>
      'Isso pode levar até um minuto. Seu plano começa assim que o pagamento for confirmado. Se o dinheiro saiu da sua conta e nada mudar em uma hora, ele será devolvido automaticamente.';

  @override
  String get billLater => 'Depois';

  @override
  String get billCheckAgain => 'Verificar de novo';

  @override
  String get billPaymentFailed =>
      'O pagamento não foi concluído. Você não foi cobrado.';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle =>
      'Insights de longo prazo vêm com o Mettafy Pro';

  @override
  String get billUpgradeBody =>
      'A visão de 3 meses e o relatório trimestral vêm com o Mettafy Pro. Semana e mês continuam gratuitos.';

  @override
  String get billUpgradeBack => 'Mostrar o último mês';

  @override
  String get billSeeMettafyPro => 'Ver o Mettafy Pro';

  @override
  String billSaveWithPro(String amount) {
    return 'Economize $amount com o Pro';
  }

  @override
  String billPlanCardPro(int pct) {
    return '$pct% de desconto em toda consulta';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return '$pct% de desconto em toda consulta · Pago até $date';
  }

  @override
  String get billGetMettafyPro => 'Assinar o Mettafy Pro';

  @override
  String billPlanCardFree(int pct) {
    return '$pct% de desconto em consultas e insights de 3 meses';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return '$pct% de desconto em consultas e insights de 3 meses · a partir de $price/mês';
  }

  @override
  String billConsultNote(int pct) {
    return 'Assinantes Pro economizam $pct% em toda consulta.';
  }

  @override
  String get billSeePro => 'Ver o Pro';

  @override
  String billSavingsNote(String amount) {
    return 'Com o Pro, você teria economizado $amount nas suas consultas este ano.';
  }

  @override
  String get billOfferOptedOut =>
      'Não vamos mais mostrar ofertas. O Pro está sempre em Configurações → Assinatura.';

  @override
  String billOfferTitle(int pct) {
    return 'Economize $pct% em toda consulta';
  }

  @override
  String billOfferBody(int pct) {
    return 'O Mettafy Pro dá $pct% de desconto em todo agendamento e libera os insights de 3 meses. O profissional continua recebendo o valor integral.';
  }

  @override
  String get billMonthly => 'Mensal';

  @override
  String get billAnnual => 'Anual';

  @override
  String billPriceMonth(String price) {
    return '$price por mês';
  }

  @override
  String billPriceYear(String price) {
    return '$price por ano';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return '$price por ano · $monthly/mês';
  }

  @override
  String billSavePercent(int pct) {
    return 'Economize $pct%';
  }

  @override
  String get billGetPro => 'Assinar o Pro';

  @override
  String get billNotNow => 'Agora não';

  @override
  String get billDontShowOffers => 'Não mostrar ofertas';

  @override
  String get billCrisisFreeAnyPlan =>
      'A ajuda em crise é sempre gratuita, em qualquer plano.';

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
  String get capQuestionToday => 'Como foi o seu dia hoje?';

  @override
  String get capQuestionLookingForward =>
      'O que você está esperando com vontade?';

  @override
  String get capVoiceCheckInTitle => 'Check-in por voz';

  @override
  String get capVideoConfirmTitle => 'Gravar vídeo também?';

  @override
  String get capVideoConfirmBody =>
      'O vídeo é usado só nesta sessão e nunca é analisado para detectar emoções. Ele é apagado depois de processado, a menos que você tenha escolhido manter as gravações. Você pode desligar a câmera a qualquer momento.';

  @override
  String get capVideoConfirmTurnOn => 'Ativar vídeo';

  @override
  String get capNotNow => 'Agora não';

  @override
  String get capMicrophone => 'Microfone';

  @override
  String get capMicrophoneHint => 'Diga algumas palavras';

  @override
  String get capMicGood => 'Estamos ouvindo você';

  @override
  String get capMicCheck => 'Baixo demais';

  @override
  String get capCamera => 'Câmera';

  @override
  String get capCameraHint => 'Opcional neste check-in';

  @override
  String get capCameraGood => 'Funcionando';

  @override
  String get capCameraCheck => 'Não encontrada';

  @override
  String get capQualityChecks => 'Verificações de qualidade';

  @override
  String get capCheckAgain => 'Verificar de novo';

  @override
  String get capQualityNote =>
      'Um lugar silencioso e uma luz estável ajudam. Nada é gravado durante esta verificação, e nenhum destes itens impede você de continuar.';

  @override
  String get capStartWithVoice => 'Começar com voz';

  @override
  String get capUseVideo => 'Usar vídeo também';

  @override
  String get capStepDeviceCheck => 'Verificação do dispositivo';

  @override
  String get capDeviceCheckTitle =>
      'Vamos verificar seu microfone e sua câmera';

  @override
  String get capDiscardTitle => 'Parar e descartar?';

  @override
  String get capDiscardBody =>
      'Nada deste check-in é guardado. Você pode tentar de novo quando quiser, ou usar um questionário.';

  @override
  String get capDiscardConfirm => 'Parar e descartar';

  @override
  String get capKeepRecording => 'Continuar gravando';

  @override
  String get capRecordingDiscarded => 'Gravação descartada';

  @override
  String get capNoiseHint =>
      'Está um pouco barulhento. Continue, ou vá para um lugar mais silencioso.';

  @override
  String get capFramingHint =>
      'Vá um pouco para o centro para que seu rosto fique dentro do contorno.';

  @override
  String get capCameraOff => 'Desligar a câmera e continuar com voz';

  @override
  String get capStartAgain => 'Começar de novo';

  @override
  String get capFinishRecording => 'Finalizar gravação';

  @override
  String get capFinishQuestion => 'Finalizar esta pergunta';

  @override
  String get capResumeRecording => 'Retomar gravação';

  @override
  String get capPauseRecording => 'Pausar gravação';

  @override
  String capQuestionOf(int index, int total) {
    return 'Pergunta $index de $total';
  }

  @override
  String get capRecordingTime => 'Tempo de gravação';

  @override
  String get capCameraPreviewCaption =>
      'Prévia da câmera. Mantenha seu rosto dentro do contorno';

  @override
  String get capTalkHint =>
      'Fale por cerca de um minuto. Não existe resposta certa.';

  @override
  String get capProcessing => 'Processando';

  @override
  String get capListeningBack => 'Ouvindo de novo';

  @override
  String get capProcessingKeep =>
      'Cerca de 20 segundos. Você escolheu manter a gravação, então ela fica guardada por 7 dias.';

  @override
  String get capProcessingDelete =>
      'Cerca de 20 segundos. Sua gravação é apagada assim que isso terminar.';

  @override
  String get capSaveFailed => 'Não conseguimos salvar este check-in';

  @override
  String get capSimulatedNote =>
      'A gravação é simulada nesta versão: nenhum som ou vídeo sai do seu dispositivo ainda.';

  @override
  String get capBackToAssessments => 'Voltar às avaliações';

  @override
  String get capBadgeOptional => 'Opcional';

  @override
  String get capBadgeExperimental => 'Experimental';

  @override
  String get capExplainLooksAtLead => 'O que ele analisa.';

  @override
  String get capExplainLooksAtBody =>
      'O ritmo, as pausas e a energia da sua voz, comparados apenas com as suas próprias gravações anteriores.';

  @override
  String get capExplainNeverLead => 'O que ele nunca faz.';

  @override
  String get capExplainNeverBody =>
      'Ele não lê emoções no seu rosto e nunca dá uma probabilidade nem um diagnóstico de nada.';

  @override
  String get capExplainRecordingLead => 'O que acontece com a gravação.';

  @override
  String get capExplainRecordingBody =>
      'Ela é apagada assim que é processada, a menos que você escolha mantê-la.';

  @override
  String get capConsentVoice => 'Gravar minha voz neste check-in';

  @override
  String get capConsentVoiceHint => 'Necessário para continuar';

  @override
  String get capConsentVideo => 'Gravar vídeo também';

  @override
  String get capConsentVideoHint =>
      'Opcional. Usado só na sessão, nunca analisado para detectar emoções.';

  @override
  String get capConsentKeep => 'Manter a gravação depois';

  @override
  String get capConsentKeepOn =>
      'Ativado: guardada por 7 dias e depois apagada. Apague antes quando quiser.';

  @override
  String get capConsentKeepOff =>
      'Desativado: apagada assim que for processada';

  @override
  String capConsentShare(String name) {
    return 'Compartilhar o resumo com $name';
  }

  @override
  String get capConsentShareGeneric =>
      'Compartilhar o resumo com seu profissional';

  @override
  String get capConsentShareOn =>
      'Ativado: o profissional vê o resumo, nunca a gravação';

  @override
  String get capConsentShareOff => 'Desativado: só você pode ver';

  @override
  String capNotSaved(String error) {
    return 'Não salvo: $error';
  }

  @override
  String get capPrivacyNote =>
      'As gravações são criptografadas, nunca usadas para publicidade e nunca compartilhadas com um profissional, a menos que você ative isso.';

  @override
  String capStepTitle(int step, int total, String label) {
    return 'Passo $step de $total · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return 'Passo $step de $total';
  }

  @override
  String get capChecking => 'Verificando…';

  @override
  String get capCameraPreview => 'Prévia da câmera';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title: $status';
  }

  @override
  String get capLight => 'Luz';

  @override
  String get capLightGood => 'Luz estável no seu rosto';

  @override
  String get capLightFix =>
      'Um pouco escuro. Fique de frente para uma janela ou luminária, se puder.';

  @override
  String get capNoise => 'Ruído de fundo';

  @override
  String get capNoiseGood => 'Silencioso o bastante';

  @override
  String get capNoiseFix =>
      'Há algum ruído. Um lugar mais silencioso ajuda, mas você pode continuar.';

  @override
  String get capFraming => 'Enquadramento';

  @override
  String get capFramingGood => 'Rosto dentro do contorno';

  @override
  String get capFramingFix => 'Vá um pouco para o centro.';

  @override
  String capRecordingClock(String time) {
    return 'Gravando · $time';
  }

  @override
  String capPausedClock(String time) {
    return 'Pausado · $time';
  }

  @override
  String get capDismiss => 'Dispensar';

  @override
  String get capLoadFailed => 'Não conseguimos carregar este check-in';

  @override
  String get capCheckConnection => 'Verifique sua conexão e tente de novo.';

  @override
  String get capEmptyTitle => 'Nenhum check-in ainda';

  @override
  String get capEmptyBody =>
      'Os check-ins por voz são opcionais. Quando você fizer um, o resumo aparece aqui.';

  @override
  String get capEmptyAction => 'Fazer um check-in';

  @override
  String get capNoticedEyebrow => 'O que percebemos';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label: $value. $explain';
  }

  @override
  String get capMeaningEyebrow => 'O que isso pode significar';

  @override
  String get capCertaintyEyebrow => 'Qual é o grau de certeza';

  @override
  String get capLimitsTitle => 'Limites deste check-in';

  @override
  String get capLimitExperimental =>
      'Experimental e não validado como ferramenta clínica.';

  @override
  String get capLimitAffectedBy =>
      'Afetado por ruído de fundo, resfriado e o idioma que você fala.';

  @override
  String get capLimitNoScore =>
      'Nunca mostrado como pontuação ou probabilidade, e nunca usado sozinho para sugerir um resultado.';

  @override
  String get capNotADiagnosis =>
      'Isto não é um diagnóstico. Só um profissional qualificado pode diagnosticar ou recomendar tratamento.';

  @override
  String get capTalkSemantics => 'Converse sobre isso com sua companhia de IA';

  @override
  String get capAiCompanion => 'Companhia de IA';

  @override
  String get capTalkTitle => 'Conversar sobre isso';

  @override
  String get capTalkSubtitle => 'Com sua companhia de IA';

  @override
  String capRetentionNote(String note) {
    return '$note Este resumo fica guardado até você apagá-lo.';
  }

  @override
  String get capKeptTitle => 'Gravação guardada por 7 dias';

  @override
  String get capKeptBodyAfter7Days =>
      'Você escolheu mantê-la. Ela é apagada automaticamente após 7 dias.';

  @override
  String capKeptBodyOn(String date) {
    return 'Você escolheu mantê-la. Ela será apagada automaticamente em $date.';
  }

  @override
  String get capDeleteNow => 'Apagar agora';

  @override
  String get capDeleteRecordingTitle => 'Apagar a gravação?';

  @override
  String get capDeleteRecordingBody =>
      'O resumo continua. O áudio e qualquer vídeo são removidos na hora.';

  @override
  String get capDeleteRecordingConfirm => 'Apagar gravação';

  @override
  String get capRecordingDeleted => 'Gravação apagada';

  @override
  String get capStopSharing => 'Parar de compartilhar';

  @override
  String get capShareWithPro => 'Compartilhar com um profissional';

  @override
  String get capSharingStopped => 'Compartilhamento interrompido';

  @override
  String get capSummaryShared =>
      'Resumo compartilhado com seu profissional. A gravação nunca é compartilhada.';

  @override
  String get capDeleteCheckIn => 'Apagar este check-in';

  @override
  String get capDelete => 'Apagar';

  @override
  String get capDeleteCheckInTitle => 'Apagar este check-in?';

  @override
  String get capDeleteCheckInBody =>
      'O resumo é removido da sua conta na hora e dos nossos backups em até 30 dias. Isso não pode ser desfeito.';

  @override
  String get capDeletePermanently => 'Apagar permanentemente';

  @override
  String get capKeepIt => 'Manter';

  @override
  String get capDeletedTitle => 'Check-in apagado';

  @override
  String get capDeletedBody =>
      'O resumo saiu da sua conta e sai dos nossos backups em até 30 dias. Nada mais muda: sua rotina e seus resultados continuam como estavam.';

  @override
  String get capContinue => 'Continuar';

  @override
  String get capUseQuestionnaire => 'Usar um questionário';

  @override
  String get capIntroTitle => 'Check-in por voz e vídeo';

  @override
  String get capIntroBody =>
      'Fale por um minuto em vez de tocar nas respostas. Algumas pessoas acham mais fácil dizer como as coisas estão.';

  @override
  String get capStepConsent => 'Consentimento';

  @override
  String get capVoiceNeeded =>
      'A gravação de voz é necessária para este check-in. Um questionário funciona igualmente bem.';

  @override
  String get capAgreeContinue => 'Concordar e continuar';

  @override
  String get capConsentTitle => 'Você decide o que é gravado';

  @override
  String get capConsentBody =>
      'Só a primeira opção é necessária. Mude qualquer uma delas depois em Configurações.';

  @override
  String get capHowItWorks => 'Como funciona';

  @override
  String get capHowStep1 => 'Consentir com o que é gravado';

  @override
  String get capHowStep2 => 'Verificação rápida de microfone e câmera';

  @override
  String get capHowStep3 =>
      'Responder a duas perguntas em voz alta, cerca de um minuto cada';

  @override
  String get capHowStep4 => 'Ler um resumo curto e depois mantê-lo ou apagá-lo';

  @override
  String get capAssessmentsLink => 'Avaliações';

  @override
  String get capWhatNext => 'E agora';

  @override
  String get careNoTimesSoon => 'Sem horários em breve';

  @override
  String get careScopeCardPsychiatrist =>
      'Pode avaliar, diagnosticar e prescrever medicamentos.';

  @override
  String get careScopeCardClinical =>
      'Avaliação e psicoterapia. Não prescreve.';

  @override
  String get careScopeCardCounsellingPsych =>
      'Terapia pela fala para estresse da vida e relacionamentos. Não prescreve.';

  @override
  String get careScopeCardCounsellor =>
      'Aconselhamento de apoio. Não diagnostica nem prescreve.';

  @override
  String get careExplainerPsychiatrist =>
      'Um médico que pode avaliar, diagnosticar e prescrever medicamentos, e também pode oferecer terapia.';

  @override
  String get careExplainerClinical =>
      'Um psicólogo preparado para avaliar e oferecer terapia psicológica estruturada, como a TCC. Não prescreve medicamentos.';

  @override
  String get careExplainerCounsellingPsych =>
      'Um psicólogo que oferece terapia pela fala para estresse da vida, relacionamentos, luto e transições. Não prescreve e encaminha para avaliação clínica quando necessário.';

  @override
  String get careExplainerCounsellor =>
      'Oferece um espaço calmo e prático para conversar. Não é profissional clínico: não diagnostica nem prescreve, e encaminha quando é preciso uma avaliação clínica.';

  @override
  String get careCanDoPsychiatrist =>
      'Avaliar, diagnosticar e prescrever medicamentos. Também pode oferecer terapia.';

  @override
  String get careCanDoClinical =>
      'Avaliar e oferecer terapia psicológica estruturada.';

  @override
  String get careCanDoCounsellingPsych =>
      'Terapia pela fala para estresse da vida, relacionamentos e luto.';

  @override
  String get careCanDoCounsellor =>
      'Escutar, apoiar e ajudar você a pensar sobre as coisas.';

  @override
  String get careCannotDoPsychiatrist =>
      'Costuma oferecer retornos menos frequentes e mais curtos do que um terapeuta.';

  @override
  String get careCannotDoClinical => 'Não prescreve medicamentos.';

  @override
  String get careCannotDoCounsellingPsych =>
      'Não prescreve. Encaminha para avaliação clínica.';

  @override
  String get careCannotDoCounsellor =>
      'Não é profissional clínico. Não diagnostica nem prescreve.';

  @override
  String get careGoodWhenPsychiatrist =>
      'O sono, o humor ou a preocupação estão afetando o dia a dia, ou você quer conversar sobre medicação.';

  @override
  String get careGoodWhenClinical =>
      'Você quer entender padrões e aprender habilidades ao longo de várias sessões.';

  @override
  String get careGoodWhenCounsellingPsych =>
      'Algo na vida está pesado e você quer um espaço estruturado para conversar.';

  @override
  String get careGoodWhenCounsellor =>
      'Você gostaria que alguém escutasse enquanto você se reencontra.';

  @override
  String get carePluralPsychiatrists => 'Psiquiatras';

  @override
  String get carePluralClinical => 'Psicólogos clínicos';

  @override
  String get carePluralCounsellingPsych => 'Psicólogos de aconselhamento';

  @override
  String get carePluralCounsellors => 'Conselheiros';

  @override
  String get careQualificationMdPsychiatry => 'MD (Psiquiatria)';

  @override
  String get careVerifiedRecently => 'recentemente';

  @override
  String careTimeRange(String start, String end) {
    return '$start às $end';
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
  String get careToday => 'Hoje';

  @override
  String get careTomorrow => 'Amanhã';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Em $count dias',
      one: 'Em 1 dia',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => '24 horas';

  @override
  String get careRefundPeriod => '5 a 7 dias úteis';

  @override
  String get careWhenToday => 'Hoje';

  @override
  String get careWhenThisWeek => 'Esta semana';

  @override
  String get careWhenEvenings => 'Noites';

  @override
  String get careWhenWeekends => 'Fins de semana';

  @override
  String get careFeeAny => 'Qualquer valor';

  @override
  String careFeeUpTo(String amount) {
    return 'Até $amount';
  }

  @override
  String get careGenderWoman => 'Uma mulher';

  @override
  String get careGenderMan => 'Um homem';

  @override
  String get careShareResultsLabel =>
      'Meus resultados de triagem mais recentes';

  @override
  String get careShareResultsDescription =>
      'Pontuações e faixas das avaliações concluídas. Resultados de triagem, não um diagnóstico.';

  @override
  String get careShareTrendsLabel => 'Minhas tendências de quatro semanas';

  @override
  String get careShareTrendsDescription =>
      'Humor, sono e prática nos últimos 28 dias.';

  @override
  String get careShareAiSummaryLabel => 'Um resumo da companhia de IA';

  @override
  String get careShareAiSummaryDescription =>
      'Um resumo curto que você pode ler antes. Nunca a conversa em si.';

  @override
  String get careShareNothing => 'Nada compartilhado';

  @override
  String get careShareResultsShort => 'resultados de triagem mais recentes';

  @override
  String get careShareTrendsShort => 'tendências de quatro semanas';

  @override
  String get careShareAiSummaryShort => 'resumo da companhia de IA';

  @override
  String get careListSeparator => ', ';

  @override
  String get careTabUpcoming => 'Próximas';

  @override
  String get careTabPast => 'Anteriores';

  @override
  String get careTabCancelled => 'Canceladas';

  @override
  String get careRatingHelpful => 'Ajudou';

  @override
  String get careRatingMixed => 'Mais ou menos';

  @override
  String get careRatingNotHelpful => 'Não ajudou';

  @override
  String careReviewWeekOf(String date) {
    return 'Revisão · semana de $date';
  }

  @override
  String get careYourProfessional => 'Seu profissional';

  @override
  String get careProNotFoundTitle => 'Não encontramos este profissional';

  @override
  String get careProNotFoundBody =>
      'Talvez não esteja mais aceitando novos agendamentos. Todos os listados na busca são verificados e estão disponíveis.';

  @override
  String get careFindAProfessional => 'Encontrar um profissional';

  @override
  String get careAppointmentsTitle => 'Consultas';

  @override
  String get careRemindersPrivacyNote =>
      'Os lembretes nunca mostram o nome do profissional na tela de bloqueio.';

  @override
  String get careAppointmentTitle => 'Consulta';

  @override
  String get careAppointmentNotFoundTitle => 'Não encontramos esta consulta';

  @override
  String get careAppointmentNotFoundBody =>
      'Ela pode ter sido remarcada ou removida.';

  @override
  String get careAllAppointments => 'Todas as consultas';

  @override
  String get careBookingTitle => 'Agendamento';

  @override
  String get careBookingClosePending =>
      'Fechar; o agendamento continua pendente';

  @override
  String get careBookingBackToReview => 'Voltar à revisão';

  @override
  String get careViewAppointment => 'Ver consulta';

  @override
  String get careBackToHome => 'Voltar ao início';

  @override
  String get careYourAppointments => 'Suas consultas';

  @override
  String get careFilters => 'Filtros';

  @override
  String careFiltersOn(int count) {
    return 'Filtros, $count ativos';
  }

  @override
  String get careNoMatches => 'Nenhum resultado';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count profissionais verificados',
      one: '1 profissional verificado',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote =>
      'O registro de cada profissional é verificado pelo Mettafy antes que seja possível agendar.';

  @override
  String get careRemoveFromSaved => 'Remover dos salvos';

  @override
  String get careSaveProfile => 'Salvar perfil';

  @override
  String get careSavedToList => 'Salvo na sua lista';

  @override
  String get careRemovedFromSaved => 'Removido dos salvos';

  @override
  String get careSeeAllAvailability => 'Ver toda a disponibilidade';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return 'Seu plano de cuidado, escrito por $name. Atualizado em $date';
  }

  @override
  String get careYourCarePlan => 'Seu plano de cuidado';

  @override
  String careWrittenByUpdated(String name, String date) {
    return 'Escrito por $name · atualizado em $date';
  }

  @override
  String get careOfflineTitle => 'Você está offline';

  @override
  String get careLoadFailedTitle => 'Não conseguimos carregar isto';

  @override
  String get careCheckConnection => 'Verifique sua conexão e tente de novo.';

  @override
  String get careAppointmentMissingTitle => 'Não encontramos essa consulta';

  @override
  String get careAppointmentMissingBody =>
      'Ela pode ter sido cancelada ou remarcada.';

  @override
  String get careSearchHint => 'Nome, idioma ou questão';

  @override
  String get careSearchLabel => 'Buscar por nome, idioma ou questão';

  @override
  String get careTypeOfProfessional => 'Tipo de profissional';

  @override
  String get careKindAll => 'Todos';

  @override
  String get careClearFilters => 'Limpar filtros';

  @override
  String get careClear => 'Limpar';

  @override
  String get careCredentialsVerified => 'Credenciais verificadas';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name, $kind. $scope Próximo horário: $next. $languages. $fee';
  }

  @override
  String careKindQualification(String kind, String qualification) {
    return '$kind · $qualification';
  }

  @override
  String careNextSlot(String time) {
    return 'Próximo: $time';
  }

  @override
  String get careKindGuideCardSemantics =>
      'Não sabe com quem consultar? O que cada tipo de profissional pode e não pode fazer';

  @override
  String get careNotSureWhoToSee => 'Não sabe com quem consultar?';

  @override
  String get careKindGuideCardBody =>
      'O que cada tipo de profissional pode e não pode fazer';

  @override
  String get careKindGuideTitle => 'Qual profissional é o certo para mim?';

  @override
  String get careKindGuideIntro =>
      'Qualquer um deles é um bom primeiro passo. Se estiver em dúvida, um conselheiro ou psicólogo pode ajudar você a decidir e encaminhar quando necessário.';

  @override
  String get careClinician => 'Profissional clínico';

  @override
  String get careNotAClinician => 'Não é profissional clínico';

  @override
  String careSeeKind(String kinds) {
    return 'Ver $kinds';
  }

  @override
  String get careNeedHelpNowLead => 'Precisa de ajuda agora? ';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return 'Use Ajuda agora ou ligue para $crisisLine. É gratuito e está sempre disponível.';
  }

  @override
  String get careFilterProfessional => 'Profissional';

  @override
  String get careFilterConsultationType => 'Tipo de consulta';

  @override
  String get careFilterLanguage => 'Idioma';

  @override
  String get careFilterWhen => 'Quando';

  @override
  String get careFilterFee => 'Valor por sessão';

  @override
  String get careFilterPreferToSee => 'Prefiro consultar com';

  @override
  String get careNoPreference => 'Sem preferência';

  @override
  String get careClearAll => 'Limpar tudo';

  @override
  String get careNoMatchesYet => 'Nenhum resultado ainda';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostrar $count profissionais',
      one: 'Mostrar 1 profissional',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return 'Nada corresponde a “$query”. Tente um nome, um idioma ou uma questão como sono.';
  }

  @override
  String careNoResultsFilters(String filters) {
    return '$filters juntos não retornaram ninguém esta semana. Ampliar um filtro costuma ajudar.';
  }

  @override
  String get careNoResultsTitle => 'Ninguém corresponde a todos estes filtros';

  @override
  String get careClearSearch => 'Limpar busca';

  @override
  String careRemoveFilter(String filter) {
    return 'Remover “$filter”';
  }

  @override
  String get careClearAllFilters => 'Limpar todos os filtros';

  @override
  String careListAnd(String items, String last) {
    return '$items e $last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avaliações',
      one: '1 avaliação',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years anos',
      one: '1 ano',
    );
    return '$rating em $_temp0 · $_temp1 de prática';
  }

  @override
  String careWhatKindDoes(String kind) {
    return 'O que faz: $kind';
  }

  @override
  String get careCompareKinds => 'Comparar tipos de profissional';

  @override
  String get careCredentials => 'Credenciais';

  @override
  String get careQualification => 'Formação';

  @override
  String get careRegistration => 'Registro';

  @override
  String get careVerifiedByMettafy => 'Verificado pelo Mettafy';

  @override
  String get careExperience => 'Experiência';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anos',
      one: '1 ano',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => 'Idiomas';

  @override
  String get careBasedIn => 'Localização';

  @override
  String careBasedInValue(String city) {
    return '$city · atende pessoas de toda a Índia online';
  }

  @override
  String get careConsultations => 'Consultas';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · $minutes min';
  }

  @override
  String careFreeCancelBefore(String window) {
    return 'Cancelamento ou remarcação gratuitos até $window antes do início.';
  }

  @override
  String get careAbout => 'Sobre';

  @override
  String get careNextAvailable => 'Próximos horários';

  @override
  String get careNoOpenTimesThreeWeeks =>
      'Sem horários livres nas próximas três semanas.';

  @override
  String get careWhatPeopleSay => 'O que as pessoas dizem';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avaliações',
      one: '1 avaliação',
    );
    return 'Nota $rating de 5 em $_temp0';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote =>
      'As avaliações vêm de pessoas que concluíram uma sessão. Os nomes nunca são mostrados.';

  @override
  String careQuoted(String text) {
    return '“$text”';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return 'Agendamento · passo $step de $total';
  }

  @override
  String careStepOf(int step, int total) {
    return 'Passo $step de $total';
  }

  @override
  String get careMorning => 'Manhã';

  @override
  String get careAfternoon => 'Tarde';

  @override
  String get careEvening => 'Noite';

  @override
  String get carePreviousWeek => 'Semana anterior';

  @override
  String get careNextWeek => 'Próxima semana';

  @override
  String get careDotMeansOpen =>
      'Um ponto indica que há horários livres naquele dia.';

  @override
  String careSlotJustBooked(String time) {
    return 'O horário das $time acabou de ser reservado por outra pessoa';
  }

  @override
  String get careSlotJustBookedBody =>
      'Você não foi cobrado. Escolha outro horário abaixo.';

  @override
  String get careDismiss => 'Dispensar';

  @override
  String get careThatDidntWork => 'Não deu certo';

  @override
  String careNoTimesLeftOn(String weekday) {
    return 'Não há mais horários em $weekday';
  }

  @override
  String get carePickDayWithDot =>
      'Escolha um dia com ponto, ou tente a próxima semana.';

  @override
  String get careTimesInIst =>
      'Horários mostrados no seu fuso, o horário padrão da Índia (IST).';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time, reservado';
  }

  @override
  String get careShareBeforeSession => 'Compartilhar antes da sessão';

  @override
  String careShareConsentNote(String name) {
    return 'Você escolhe o que $name pode ver e pode parar de compartilhar a qualquer momento. Nada mais do Mettafy é compartilhado.';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => 'Valor da consulta';

  @override
  String get careProSaving => 'Desconto Pro';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => 'Impostos e taxas';

  @override
  String get careIncluded => 'Incluídos';

  @override
  String get careYouPay => 'Você paga';

  @override
  String get careProSavingNote =>
      'O Mettafy cobre o desconto: o profissional continua recebendo o valor integral.';

  @override
  String get carePaymentPending => 'Pagamento pendente';

  @override
  String get careStatusCancelled => 'Cancelada';

  @override
  String get careStatusCompleted => 'Concluída';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · $minutes min · $name';
  }

  @override
  String get careCheckPayment => 'Verificar pagamento';

  @override
  String get careJoinNow => 'Entrar agora';

  @override
  String careJoinOpensBefore(int minutes) {
    return 'A entrada abre $minutes min antes';
  }

  @override
  String get careDetails => 'Detalhes';

  @override
  String get careBookAgain => 'Agendar de novo';

  @override
  String get careGiveFeedback => 'Dar feedback';

  @override
  String get careBookAnotherTime => 'Agendar outro horário';

  @override
  String get careEmptyUpcomingTitle => 'Nada agendado ainda';

  @override
  String get careEmptyUpcomingBody =>
      'Quando você agendar uma consulta, ela aparece aqui, com um lembrete antes de começar.';

  @override
  String get careEmptyPastTitle => 'Nenhuma consulta anterior';

  @override
  String get careEmptyPastBody =>
      'As sessões que você já teve vão aparecer aqui.';

  @override
  String get careEmptyCancelledTitle => 'Nada cancelado';

  @override
  String get careEmptyCancelledBody =>
      'Consultas canceladas e seus reembolsos aparecem aqui.';

  @override
  String get careChooseTimeToContinue => 'Escolha um horário para continuar';

  @override
  String get careConfirmNewTime => 'Confirmar novo horário';

  @override
  String carePayAndConfirm(String amount) {
    return 'Pagar $amount e confirmar';
  }

  @override
  String get careContinue => 'Continuar';

  @override
  String get carePayOnWeb => 'Por enquanto, pague pela web.';

  @override
  String get carePaymentsUnavailable =>
      'Os pagamentos não estão disponíveis agora. Nada foi cobrado.';

  @override
  String careMoveAppointmentWith(String name) {
    return 'Remarcar sua consulta com $name';
  }

  @override
  String careChooseTimeWith(String name) {
    return 'Escolha um horário com $name';
  }

  @override
  String careCurrently(String when) {
    return 'Atualmente: $when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return 'Remarcar é gratuito até $window antes do início.';
  }

  @override
  String careWhatShouldSee(String name) {
    return 'O que você gostaria que $name visse?';
  }

  @override
  String careShareStepIntro(String name) {
    return '$name vê só o que você ativar aqui, e só para esta consulta. Compartilhar é opcional; a sessão funciona de qualquer jeito.';
  }

  @override
  String get careNeverShared => 'Nunca compartilhado';

  @override
  String get careNeverSharedAi => 'Suas conversas com a companhia de IA';

  @override
  String get careNeverSharedJournal => 'Entradas do diário e gravações de voz';

  @override
  String get careNeverSharedOther => 'Qualquer coisa de outras consultas';

  @override
  String get careNoteLabel =>
      'Algo sobre o que você gostaria de conversar? (opcional)';

  @override
  String get careNoteHint =>
      'Por exemplo: o sono está mais difícil desde um prazo apertado';

  @override
  String get careNoteHelper =>
      'Privado para você. Aparece na sua consulta para você lembrar.';

  @override
  String get careCheckNewTime => 'Confira o novo horário';

  @override
  String get careReviewAndPay => 'Revisar e pagar';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · $minutes min';
  }

  @override
  String careMovingFrom(String when) {
    return 'Remarcando de $when';
  }

  @override
  String careSharingWith(String name) {
    return 'Compartilhando com $name';
  }

  @override
  String get careChange => 'Mudar';

  @override
  String careProEndsBeforeSession(String date) {
    return 'Seu plano Pro termina em $date, antes desta sessão. O desconto vale porque você está pagando agora.';
  }

  @override
  String get carePayWith => 'Pagar com';

  @override
  String get careRazorpayCheckout => 'Checkout seguro da Razorpay';

  @override
  String get carePayDemoNote =>
      'Os pagamentos estão em modo de demonstração. Você escolhe como o pagamento termina; nada é cobrado.';

  @override
  String get carePayWebOnlyNote =>
      'Por enquanto, pague pela web. O checkout da Razorpay abre na versão do Mettafy para navegador.';

  @override
  String get carePayRazorpayNote =>
      'Cartão, UPI, internet banking ou carteira digital. Você digita os dados de pagamento na Razorpay, nunca no Mettafy.';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return 'Seu horário fica reservado por $minutes minutos enquanto você paga.';
  }

  @override
  String get careAddedToCalendar =>
      'Adicionado à sua agenda. O evento tem só o título “Consulta”.';

  @override
  String get careTryAnotherMethod => 'Tentar outro método';

  @override
  String get careTryAgain => 'Tentar de novo';

  @override
  String get carePaymentFailedTitle => 'O pagamento não foi concluído';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return 'Você não foi cobrado. Seu horário com $name fica reservado por mais $minutes minutos.';
  }

  @override
  String get carePaymentConfirmingTitle => 'O pagamento está sendo confirmado';

  @override
  String get carePaymentConfirmingBody =>
      'Isso pode levar até um minuto. Mantenha esta tela aberta; seu horário está reservado.';

  @override
  String get careCheckStatus => 'Verificar status';

  @override
  String get careNeedHelpWithPayment => 'Precisa de ajuda com o pagamento?';

  @override
  String get careHelpWithPayment => 'Ajuda com o pagamento';

  @override
  String get careHelpWithPaymentBody =>
      'Se o dinheiro saiu da sua conta mas o agendamento não for confirmado em uma hora, ele é reembolsado automaticamente. Você também pode escrever para o suporte em Configurações, informando o horário do pagamento.';

  @override
  String careMovedTo(String weekday, String time) {
    return 'Remarcada para $weekday, $time';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when. $name já foi avisado(a). Tudo o que você escolheu compartilhar continua igual.';
  }

  @override
  String get careAddToCalendar => 'Adicionar à agenda';

  @override
  String get careYouAreBooked => 'Consulta agendada';

  @override
  String get careBookedBody =>
      'Enviamos os detalhes para o seu e-mail. Nada sobre a consulta vai aparecer na tela de bloqueio.';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · $minutes min';
  }

  @override
  String careSharingSummary(String items) {
    return 'Compartilhando: $items';
  }

  @override
  String get careStatusConfirmed => 'Confirmada';

  @override
  String get carePaymentHeldBody =>
      'Seu horário está reservado. Isso pode levar até um minuto; vamos avisar quando for confirmado.';

  @override
  String get carePaymentReceived => 'Pagamento recebido. Consulta agendada.';

  @override
  String get carePaymentStillConfirming =>
      'Ainda em confirmação. Vamos avisar você.';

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
      'A entrada abre quando o pagamento for confirmado';

  @override
  String get careJoinConsultation => 'Entrar na consulta';

  @override
  String careJoinOpensAt(String time) {
    return 'A entrada abre às $time';
  }

  @override
  String get careTestCameraMic => 'Testar câmera e microfone';

  @override
  String get careBeforeYouJoin => 'Antes de entrar';

  @override
  String get careNoteWhatToTalkAbout => 'Anote sobre o que você quer conversar';

  @override
  String careYourNoteValue(String note) {
    return 'Sua nota: $note';
  }

  @override
  String get careHowToPrepare => 'Como se preparar';

  @override
  String get careReschedule => 'Remarcar';

  @override
  String get careCancel => 'Cancelar';

  @override
  String get careCancelAppointment => 'Cancelar consulta';

  @override
  String careFreeCancelUntil(String when) {
    return 'Cancelamento ou remarcação gratuitos até $when. Depois disso, o valor não é reembolsado.';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return 'Faltam menos de $window para o início, então o valor não é reembolsado se você cancelar. Você ainda pode remarcar uma vez.';
  }

  @override
  String get careLockScreenNote =>
      'Nada sobre esta consulta aparece na tela de bloqueio. Os lembretes dizem só “Você tem uma consulta”.';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · $minutes min';
  }

  @override
  String get careHowWasIt => 'Como foi?';

  @override
  String get careThanksForFeedback => 'Obrigado pelo seu feedback';

  @override
  String get careBookFollowUp => 'Agendar um retorno';

  @override
  String get careWhatYouShared => 'O que você compartilhou';

  @override
  String get careNothingIsShared => 'Nada está compartilhado';

  @override
  String careStillShared(String items) {
    return 'Ainda compartilhado: $items';
  }

  @override
  String get careStop => 'Parar';

  @override
  String careNoLongerSees(String name) {
    return '$name não pode mais ver o que você compartilhou.';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return 'Seu plano de cuidado de $name';
  }

  @override
  String get careCancelledTitle => 'Sua consulta foi cancelada';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$when com $name. Seu reembolso de $amount vai chegar ao seu método de pagamento original em $period.';
  }

  @override
  String get careTipQuietPlace =>
      'Encontre um lugar silencioso e reservado e use fones de ouvido, se puder.';

  @override
  String get careTipWifi =>
      'Entre pelo Wi-Fi, se possível. Só áudio funciona com conexão fraca.';

  @override
  String get careTipJotDown =>
      'Anote duas ou três coisas sobre as quais você mais quer conversar.';

  @override
  String get careTipMedicines =>
      'Tenha em mãos uma lista dos medicamentos que você toma, se for o caso.';

  @override
  String careNothingPreparedOk(String name) {
    return 'Tudo bem chegar sem nada preparado. $name vai conduzir a conversa.';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text. $action';
  }

  @override
  String careWhatCanSee(String name) {
    return 'O que $name pode ver';
  }

  @override
  String careManageSharingBody(String name) {
    return '$name perde o acesso assim que você desativa um item. As notas clínicas que o profissional escreve são dele; o que você compartilha continua sendo seu.';
  }

  @override
  String get careDone => 'Pronto';

  @override
  String get careStopSharingEverything => 'Parar de compartilhar tudo';

  @override
  String get careStarterSleep => 'O sono tem estado mais difícil';

  @override
  String get careStarterWorry => 'Preocupação depois do trabalho';

  @override
  String get careStarterMedication => 'Dúvidas sobre medicação';

  @override
  String get careStarterScreening => 'O que significa o resultado da triagem';

  @override
  String get careWhatToTalkAbout => 'Sobre o que você gostaria de conversar?';

  @override
  String get careNotePrivate =>
      'Esta nota é privada. Fale sobre ela na sessão, se quiser.';

  @override
  String get careYourNote => 'Sua nota';

  @override
  String get careNoteFewWords => 'Algumas palavras já bastam';

  @override
  String get careSaveNote => 'Salvar nota';

  @override
  String get careNoteSaved => 'Nota salva';

  @override
  String get careCancelThisTitle => 'Cancelar esta consulta?';

  @override
  String careCancelRefundBody(String amount) {
    return 'Você está dentro do prazo de cancelamento gratuito, então $amount será reembolsado ao seu método de pagamento original.';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return 'Faltam menos de $window para o início, então o valor não é reembolsado. Remarcar uma vez continua gratuito.';
  }

  @override
  String get careKeepAppointment => 'Manter minha consulta';

  @override
  String get careRescheduleInstead => 'Remarcar';

  @override
  String get careCancelFailed =>
      'Não conseguimos cancelar. Tente de novo daqui a pouco.';

  @override
  String careCancelDone(String name) {
    return 'Consulta cancelada. $name já foi avisado(a).';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return 'A entrada abre $minutes minutos antes de cada consulta. Você decide o que cada profissional pode ver.';
  }

  @override
  String get careCarePlan => 'Plano de cuidado';

  @override
  String get careAppointmentNotFoundBodyWeb =>
      'Ela pode ter sido remarcada ou removida. Suas outras consultas estão abaixo.';

  @override
  String get careBook => 'Agendar';

  @override
  String get careBackToProfile => 'Voltar ao perfil';

  @override
  String get careBack => 'Voltar';

  @override
  String get careYourBooking => 'Seu agendamento';

  @override
  String get careSummaryWhen => 'Quando';

  @override
  String get careNotChosenYet => 'Ainda não escolhido';

  @override
  String get careSummaryConsultation => 'Consulta';

  @override
  String get careSummarySharing => 'Compartilhamento';

  @override
  String get careFindWebSubtitle =>
      'Psiquiatras, psicólogos e conselheiros, todos verificados. Cada perfil diz o que o profissional pode e não pode fazer.';

  @override
  String careFiltersCount(int count) {
    return 'Filtros · $count';
  }

  @override
  String carePreviewOf(String name) {
    return 'Prévia de $name';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · $minutes min';
  }

  @override
  String get careViewFullProfile => 'Ver perfil completo';

  @override
  String get careNoPlanTitle => 'Nenhum plano de cuidado ainda';

  @override
  String get careNoPlanBody =>
      'Depois de uma consulta, um psiquiatra ou psicólogo pode compartilhar um plano com você aqui.';

  @override
  String carePlanWebSubtitle(String name) {
    return 'Escrito por $name. Somente leitura: o Mettafy ajuda você a segui-lo e nunca o altera.';
  }

  @override
  String get careWrittenByClinician => 'Escrito pelo seu profissional de saúde';

  @override
  String get careReadOnly => 'Somente leitura';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · atualizado em $date';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return 'Só $name pode mudar este plano. O Mettafy e a companhia de IA podem lembrar você dele, mas nunca alterá-lo.';
  }

  @override
  String get careThePlan => 'O plano';

  @override
  String careInAuthorsWords(String name) {
    return 'Nas palavras de $name';
  }

  @override
  String get careGoalsFourWeeks => 'Metas para as próximas quatro semanas';

  @override
  String get careFollowUpTasks => 'Tarefas de acompanhamento';

  @override
  String careTasksDoneOf(int done, int total) {
    return '$done de $total suas feitas';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {
      'true': ', feita',
      'other': '',
    });
    return '$title, para você, $due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return 'Você · $due';
  }

  @override
  String careOpenTask(String title) {
    return 'Abrir $title';
  }

  @override
  String careTaskTheirsSemantics(String title, String name, String due) {
    return '$title, para $name, $due';
  }

  @override
  String careTaskNameDue(String name, String due) {
    return '$name · $due';
  }

  @override
  String get careTickingNote =>
      'Marcar uma tarefa acompanha seu progresso. Isso não muda o plano.';

  @override
  String get careNextReview => 'Próxima revisão';

  @override
  String careReviewNotBooked(String when) {
    return '$when · ainda não agendada';
  }

  @override
  String careBookedFor(String when) {
    return 'Agendada para $when';
  }

  @override
  String get careFindATime => 'Encontrar um horário';

  @override
  String get careBetweenSessions => 'Entre as sessões';

  @override
  String get careHelpNow => 'Ajuda agora';

  @override
  String get careQuestionsAboutPlan =>
      'Dúvidas sobre o plano? Leve para a sua próxima consulta.';

  @override
  String get careLeaveConsultationTitle => 'Sair da consulta?';

  @override
  String careLeaveConsultationBody(String time) {
    return 'Você pode voltar pela sua consulta até as $time.';
  }

  @override
  String get careStay => 'Ficar';

  @override
  String get careLeave => 'Sair';

  @override
  String get careYourCameraPreview => 'Prévia da sua câmera';

  @override
  String get careCameraNotAvailable => 'Câmera indisponível';

  @override
  String get careStartingCamera => 'Ligando sua câmera…';

  @override
  String get careCameraIsOff => 'A câmera está desligada';

  @override
  String get careCouldntConnect => 'Não conseguimos conectar você';

  @override
  String get careCameraNotWorkingTitle => 'Sua câmera não está funcionando';

  @override
  String careCameraNotWorkingBody(String name) {
    return 'Você pode entrar só com áudio enquanto resolve isso. $name será avisado(a) de que você está no áudio.';
  }

  @override
  String get careCheckCameraMic => 'Verifique sua câmera e seu microfone';

  @override
  String get careReadyToJoin => 'Tudo pronto para entrar?';

  @override
  String get careDeviceCheckNote =>
      'Nada é gravado nem enviado. Isto só verifica seus dispositivos.';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$when com $name. As sessões nunca são gravadas.';
  }

  @override
  String get careMicPickingUp => 'O microfone está captando som';

  @override
  String get careMicIsOff => 'O microfone está desligado';

  @override
  String get careMuteMic => 'Silenciar microfone';

  @override
  String get careUnmuteMic => 'Ativar microfone';

  @override
  String get careTurnCameraOff => 'Desligar câmera';

  @override
  String get careTurnCameraOn => 'Ligar câmera';

  @override
  String get careJoinWithAudio => 'Entrar com áudio';

  @override
  String get careTestCameraAgain => 'Testar a câmera de novo';

  @override
  String get careEverythingWorks => 'Tudo funcionando';

  @override
  String get careMyCameraNotWorking => 'Minha câmera não está funcionando';

  @override
  String get careClose => 'Fechar';

  @override
  String get careDeviceCheck => 'Verificação do dispositivo';

  @override
  String get careVideoConsultation => 'Consulta por vídeo';

  @override
  String get careNetGood => 'Conexão boa';

  @override
  String get careNetWeak => 'Conexão fraca';

  @override
  String get careNetReconnecting => 'Reconectando';

  @override
  String carePrivateSessionElapsed(String clock) {
    return 'Sessão privada, $clock decorridos';
  }

  @override
  String get carePrivateSession => 'Sessão privada';

  @override
  String carePrivateClock(String clock) {
    return 'Privada · $clock';
  }

  @override
  String get carePrivate => 'Privada';

  @override
  String careNetSemantics(String status) {
    return '$status. Detalhes da conexão';
  }

  @override
  String careVideoOf(String name) {
    return 'Vídeo de $name';
  }

  @override
  String carePeerLeft(String name) {
    return '$name saiu da chamada';
  }

  @override
  String carePeerTold(String name) {
    return '$name foi avisado(a) de que você está aqui';
  }

  @override
  String get careConnecting => 'Conectando…';

  @override
  String carePeerMutedCamOff(String name) {
    return '$name está sem som · câmera desligada';
  }

  @override
  String get careCameraOff => 'Câmera desligada';

  @override
  String careStayHereRejoin(String name, String time) {
    return 'Fique aqui: $name pode voltar até as $time.';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return 'Você está na sala de espera. $name vai deixar você entrar às $time.';
  }

  @override
  String get careYourCameraIsOff => 'Sua câmera está desligada';

  @override
  String get careYou => 'Você';

  @override
  String get careYouAreMuted => 'Seu microfone está silenciado';

  @override
  String get careCloseChat => 'Fechar chat';

  @override
  String get careOpenChat => 'Abrir chat';

  @override
  String get careLeaveConsultation => 'Sair da consulta';

  @override
  String get careLeaveWaitingRoom => 'Sair da sala de espera';

  @override
  String get careSlowConnectionTitle => 'A conexão está lenta';

  @override
  String get careSlowConnectionBody =>
      'O vídeo pode travar. Só áudio funciona bem com conexão fraca.';

  @override
  String get careAudioOnly => 'Só áudio';

  @override
  String get careOnAudio => 'No áudio';

  @override
  String get careConnectionProblem => 'Problema de conexão';

  @override
  String careChatNotReady(String name) {
    return 'O chat conecta pouco depois que $name entra. Tente de novo daqui a pouco.';
  }

  @override
  String get careConnection => 'Conexão';

  @override
  String get careNetGoodBody =>
      'Sua conexão está boa. Vídeo e áudio devem estar claros.';

  @override
  String get careNetWeakBody =>
      'Sua conexão está lenta. O vídeo pode travar; mudar para só áudio costuma ajudar.';

  @override
  String get careNetReconnectingBody =>
      'Perdemos a conexão por um momento e estamos reconectando.';

  @override
  String get careSwitchToAudio => 'Mudar para só áudio';

  @override
  String get careTurnVideoOn => 'Ligar o vídeo de novo';

  @override
  String get careReconnectingEllipsis => 'Reconectando…';

  @override
  String get careReconnectingBody =>
      'Você continua na sessão. Isso costuma levar alguns segundos; o tempo perdido não é contado.';

  @override
  String get careLeaveInstead => 'Sair';

  @override
  String careFeedbackTitle(String name) {
    return 'Como foi sua sessão com $name?';
  }

  @override
  String careFeedbackIntro(String name) {
    return 'Sua resposta vai para o Mettafy; $name não vê o seu nome.';
  }

  @override
  String get careFeedbackRatingGroup => 'Como foi a sessão';

  @override
  String get careFeedbackCommentLabel =>
      'Algo que você gostaria que soubéssemos?';

  @override
  String get careOptional => 'Opcional';

  @override
  String careFollowUpSuggested(String name) {
    return '$name sugeriu um retorno em duas semanas';
  }

  @override
  String get careCarePlanUnderAppointments =>
      'Seu plano de cuidado está em Consultas';

  @override
  String get careConcernSemantics =>
      'Algo pareceu errado. Pedir à equipe de cuidado que entre em contato comigo';

  @override
  String get careConcernTitle => 'Algo pareceu errado';

  @override
  String careConcernBody(String name) {
    return 'A equipe de cuidado do Mettafy vai entrar em contato com você de forma privada. $name não fica sabendo quem relatou.';
  }

  @override
  String get careSendFeedback => 'Enviar feedback';

  @override
  String get careThankYou => 'Obrigado';

  @override
  String get careFeedbackThanksConcern =>
      'Recebemos seu feedback. Alguém da equipe de cuidado vai entrar em contato em até um dia útil.';

  @override
  String get careFeedbackThanks =>
      'Seu feedback ajuda a manter o cuidado no Mettafy seguro e útil.';

  @override
  String get careViewCarePlan => 'Ver plano de cuidado';

  @override
  String get careSkip => 'Pular';

  @override
  String get careSkipFeedback => 'Pular feedback';

  @override
  String get commonLoading => 'Carregando';

  @override
  String get commonLoadFailedTitle => 'Não conseguimos carregar isto';

  @override
  String get commonLoadFailedBody => 'Verifique sua conexão e tente de novo.';

  @override
  String get commonRetry => 'Tentar de novo';

  @override
  String get commonClose => 'Fechar';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonConfirm => 'Confirmar';

  @override
  String get commonCompanionTyping => 'A companhia está digitando';

  @override
  String get commonScreenBeingBuilt => 'Esta tela está em construção.';

  @override
  String commonNumberCopied(String number) {
    return '$number copiado. Ligue pelo seu celular.';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return '$name · $number copiado. Ligue pelo seu celular.';
  }

  @override
  String get commonMoodPrompt => 'Como você está agora?';

  @override
  String get commonGetHelpNow => 'Buscar ajuda agora';

  @override
  String get shellNotFoundGoStart => 'Ir para o início';

  @override
  String get shellNotFoundBackWorkspace => 'Voltar ao seu espaço de trabalho';

  @override
  String get shellNotFoundBackAdmin => 'Voltar à visão geral do admin';

  @override
  String get shellNotFoundBackHome => 'Voltar ao início';

  @override
  String get shellNotFoundTitle => 'Não encontramos essa página';

  @override
  String get shellNotFoundBody =>
      'O link pode estar desatualizado ou digitado errado. Nada do que você salvou foi afetado.';

  @override
  String get shellOpenCompanion => 'Abrir a companhia de IA';

  @override
  String get commonCategoryYoga => 'Yoga';

  @override
  String get commonCategoryYogaLong => 'Yoga e movimento suave';

  @override
  String get commonCategoryMeditation => 'Meditação';

  @override
  String get commonCategoryBreathing => 'Respiração';

  @override
  String get commonCategorySleep => 'Sono';

  @override
  String get commonCategorySleepLong => 'Apoio ao sono';

  @override
  String get commonCategoryStress => 'Estresse';

  @override
  String get commonCategoryStressLong => 'Regulação do estresse';

  @override
  String get commonCategoryActivation => 'Ativação';

  @override
  String get commonCategoryActivationLong => 'Ativação comportamental';

  @override
  String get commonCategoryReflection => 'Reflexão';

  @override
  String get commonCategoryReflectionLong => 'Reflexão e diário';

  @override
  String get commonCategoryLearning => 'Aprendizado';

  @override
  String get commonCategoryLearningLong => 'Educação sobre estilo de vida';

  @override
  String get commonSlotMorning => 'Manhã';

  @override
  String get commonSlotMidday => 'Meio-dia';

  @override
  String get commonSlotAfternoon => 'Tarde';

  @override
  String get commonSlotEvening => 'Noite';

  @override
  String get commonSlotBeforeSleep => 'Antes de dormir';

  @override
  String get commonFormatVideo => 'Vídeo';

  @override
  String get commonFormatAudioTranscript => 'Áudio com transcrição';

  @override
  String get commonFormatGuided => 'Guiado';

  @override
  String commonActivityMeta(int minutes, String format) {
    return '$minutes min · $format';
  }

  @override
  String get commonProPsychiatrist => 'Psiquiatra';

  @override
  String get commonProPsychiatristScope =>
      'Pode avaliar, diagnosticar e prescrever.';

  @override
  String get commonProClinicalPsychologist => 'Psicólogo(a) clínico(a)';

  @override
  String get commonProClinicalPsychologistScope =>
      'Pode avaliar e oferecer psicoterapia.';

  @override
  String get commonProCounsellingPsychologist =>
      'Psicólogo(a) de aconselhamento';

  @override
  String get commonProCounsellingPsychologistScope =>
      'Terapia pela fala e apoio estruturado.';

  @override
  String get commonProCounsellor => 'Conselheiro(a)';

  @override
  String get commonProCounsellorScope =>
      'Apoio pela conversa para dificuldades do dia a dia.';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => 'Vídeo';

  @override
  String get commonModeAudio => 'Áudio';

  @override
  String get commonModeInPerson => 'Presencial';

  @override
  String get commonModeChat => 'Chat';

  @override
  String get commonMoodRough => 'Difícil';

  @override
  String get commonMoodLow => 'Pra baixo';

  @override
  String get commonMoodOkay => 'Ok';

  @override
  String get commonMoodGood => 'Bem';

  @override
  String get commonMoodGreat => 'Ótimo';

  @override
  String get commonBandTypical => 'Faixa típica';

  @override
  String get commonBandMild => 'Alguns sinais';

  @override
  String get commonBandElevated => 'Vale olhar com atenção';

  @override
  String get shellNavHome => 'Início';

  @override
  String get shellNavExplore => 'Explorar';

  @override
  String get shellNavAssess => 'Avaliar';

  @override
  String get shellNavInsights => 'Insights';

  @override
  String get shellNavProfile => 'Perfil';

  @override
  String get shellNavMyWellness => 'Meu bem-estar';

  @override
  String get shellNavAssessments => 'Avaliações';

  @override
  String get shellNavAiCompanion => 'Companhia de IA';

  @override
  String get shellNavDailyRoutine => 'Rotina diária';

  @override
  String get shellNavYogaMeditation => 'Yoga e meditação';

  @override
  String get shellNavBreathing => 'Respiração';

  @override
  String get shellNavSleepStress => 'Sono e estresse';

  @override
  String get shellNavProgressInsights => 'Progresso e insights';

  @override
  String get shellNavFindProfessional => 'Encontrar profissional';

  @override
  String get shellNavAppointments => 'Consultas';

  @override
  String get shellNavResources => 'Recursos';

  @override
  String get shellNavSettings => 'Configurações';

  @override
  String get shellNavOverview => 'Visão geral';

  @override
  String get shellNavMyClients => 'Meus clientes';

  @override
  String get shellNavClientInsights => 'Insights de clientes';

  @override
  String get shellNavClinicalNotes => 'Notas clínicas';

  @override
  String get shellNavCarePlans => 'Planos de cuidado';

  @override
  String get shellNavMessages => 'Mensagens';

  @override
  String get shellNavAvailability => 'Disponibilidade';

  @override
  String get shellNavReports => 'Relatórios';

  @override
  String get shellNavUsers => 'Usuários';

  @override
  String get shellNavProfessionals => 'Profissionais';

  @override
  String get shellNavClinicalContent => 'Conteúdo clínico';

  @override
  String get shellNavAssessmentInstruments => 'Instrumentos de avaliação';

  @override
  String get shellNavWellnessLibrary => 'Biblioteca de bem-estar';

  @override
  String get shellNavAiGovernance => 'Governança de IA';

  @override
  String get shellNavSafetyEvents => 'Eventos de segurança';

  @override
  String get shellNavSubscriptions => 'Assinaturas';

  @override
  String get shellNavPayments => 'Pagamentos';

  @override
  String get shellNavAnalytics => 'Análises';

  @override
  String get shellNavAuditLogs => 'Logs de auditoria';

  @override
  String get shellNavPrimary => 'Principal';

  @override
  String get shellNavMain => 'Menu principal';

  @override
  String get shellSearchHint => 'Buscar sessões, resultados, pessoas';

  @override
  String get shellSearchHintAdmin => 'Buscar pessoas, conteúdo, eventos';

  @override
  String get shellSearchHintPro => 'Buscar clientes, notas, consultas';

  @override
  String get shellSwitchTheme => 'Mudar tema';

  @override
  String get shellNotifications => 'Notificações';

  @override
  String get shellYourProfile => 'Seu perfil';

  @override
  String get shellUrgentHelp => 'Ajuda urgente';

  @override
  String get shellRoleAdmin => 'Admin';

  @override
  String get shellRoleProfessional => 'Profissional';

  @override
  String get commonSignOut => 'Sair';

  @override
  String get apiOffline =>
      'Você está offline ou o servidor está fora de alcance.';

  @override
  String get apiTimeout =>
      'Está demorando mais que o normal. Tente de novo daqui a pouco.';

  @override
  String get apiForbidden => 'Você não tem acesso a isto.';

  @override
  String get apiNotFound => 'Não encontramos isso.';

  @override
  String get apiServerError =>
      'Algo deu errado do nosso lado. Tente de novo daqui a pouco.';

  @override
  String get apiGenericError => 'Algo deu errado. Tente de novo.';

  @override
  String get flagCompanionPausedTitle => 'A companhia de IA está em pausa';

  @override
  String get flagCompanionPausedBody =>
      'Pausamos a companhia por um tempinho. Suas conversas estão seguras. Respiração, práticas e check-ins continuam funcionando.';

  @override
  String get flagCapturePausedTitle => 'Os check-ins em vídeo estão pausados';

  @override
  String get flagCapturePausedBody =>
      'Pausamos os check-ins em vídeo por um tempinho. Um check-in escrito funciona igualmente bem hoje.';

  @override
  String get flagVideoCallsPausedTitle =>
      'As consultas por vídeo estão pausadas';

  @override
  String get flagVideoCallsPausedBody =>
      'Pausamos as consultas por vídeo por um tempinho. Sua consulta não foi afetada: o profissional vai entrar em contato para combinar como se encontrar.';

  @override
  String get flagBookingPausedTitle => 'Novos agendamentos estão pausados';

  @override
  String get flagBookingPausedBody =>
      'Pausamos novos agendamentos por um tempinho. Suas consultas já marcadas continuam iguais.';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\nSe você precisa de ajuda agora, o apoio está sempre disponível.';
  }

  @override
  String callChatWith(String name) {
    return 'Conversar com $name';
  }

  @override
  String get callChat => 'Chat';

  @override
  String get callCloseChat => 'Fechar chat';

  @override
  String callChatPrivacy(String name) {
    return 'Só você e $name veem estas mensagens. Elas não são salvas.';
  }

  @override
  String get callChatEmpty =>
      'Digite aqui se for mais fácil escrever do que falar.';

  @override
  String get callWriteMessage => 'Escreva uma mensagem';

  @override
  String get callSendMessage => 'Enviar mensagem';

  @override
  String get callMicUnavailable =>
      'Não conseguimos acessar seu microfone. Verifique se o navegador ou app tem permissão para usá-lo e tente de novo.';

  @override
  String get callStartFailed =>
      'Não conseguimos iniciar a chamada neste dispositivo. Tente entrar de novo.';

  @override
  String get callConnectionLost =>
      'A conexão caiu. Saia e entre de novo, ou verifique sua internet.';

  @override
  String get commonShowPassword => 'Mostrar senha';

  @override
  String get commonHidePassword => 'Ocultar senha';

  @override
  String get commonSearch => 'Buscar';

  @override
  String get commonBack => 'Voltar';

  @override
  String get commonBreadcrumb => 'Trilha de navegação';

  @override
  String commonRemoveItem(String item) {
    return 'Remover $item';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$position de $duration';
  }

  @override
  String get commonAiCompanion => 'Companhia de IA';

  @override
  String commonStepOf(int current, int total) {
    return 'Passo $current de $total';
  }

  @override
  String get compSourceReviewed =>
      'Informações gerais de bem-estar escritas para o Mettafy · não é aconselhamento médico';

  @override
  String get compSourceFallback => 'Fonte';

  @override
  String get compTopicDifficultDay => 'Um dia difícil';

  @override
  String get compTopicDifficultDayOpener => 'Tive um dia difícil no trabalho.';

  @override
  String get compTopicSleep => 'Dificuldade para dormir';

  @override
  String get compTopicSleepOpener => 'Estou com dificuldade para dormir.';

  @override
  String get compTopicWorry => 'Uma preocupação que não passa';

  @override
  String get compTopicWorryOpener =>
      'Tenho uma preocupação que não sai da cabeça.';

  @override
  String get compTopicLow => 'Me sentindo pra baixo';

  @override
  String get compTopicLowOpener => 'Estou me sentindo pra baixo.';

  @override
  String get compTopicGood => 'Aconteceu algo bom';

  @override
  String get compTopicGoodOpener => 'Aconteceu uma coisa boa hoje.';

  @override
  String get compTopicUnsure => 'Não sei por onde começar';

  @override
  String get compTopicUnsureOpener => 'Não sei por onde começar.';

  @override
  String get compPromptCantSwitchOff => 'Não consigo desligar hoje à noite';

  @override
  String get compPromptPlanTomorrow => 'Me ajude a planejar amanhã';

  @override
  String get compPromptFeelingLow => 'Estou um pouco pra baixo';

  @override
  String get compPromptTellMore => 'Fale mais';

  @override
  String get compPromptGuideMe => 'Me guie nisso';

  @override
  String get compPromptSomethingElse => 'Outra coisa';

  @override
  String get compReflect1 => 'Como você descreveria hoje em poucas palavras?';

  @override
  String get compReflect2 => 'O que de hoje ainda está com você?';

  @override
  String get compReflect3 =>
      'O que você diria a alguém querido que se sentisse assim?';

  @override
  String get compReflect4 => 'Qual pequena coisa poderia ajudar amanhã?';

  @override
  String get compMoodTense => 'Tensão';

  @override
  String get compMoodTired => 'Cansaço';

  @override
  String get compMoodFlat => 'Apatia';

  @override
  String get compMoodRestless => 'Inquietação';

  @override
  String get compMoodHopeful => 'Esperança';

  @override
  String get compMoodCalm => 'Calma';

  @override
  String get compToday => 'Hoje';

  @override
  String get compYesterday => 'Ontem';

  @override
  String get compConversationFallback => 'Conversa';

  @override
  String get compVoiceIdleTitle => 'Tudo pronto quando você quiser';

  @override
  String get compVoiceIdleCaption => 'Digite abaixo o que você diria.';

  @override
  String get compVoiceMicUnavailable => 'A fala ainda não está disponível';

  @override
  String get compVoiceListeningTitle => 'Ouvindo';

  @override
  String get compVoiceListeningCaption => 'Ouvindo.';

  @override
  String get compVoiceProcessingTitle => 'Pensando';

  @override
  String get compVoiceProcessingCaption => 'Um momento.';

  @override
  String get compVoiceMute => 'Silenciar microfone';

  @override
  String get compVoiceSpeakingTitle => 'Falando';

  @override
  String get compVoiceSpeakingCaption =>
      'A resposta aparece aqui como legenda.';

  @override
  String get compVoiceInterrupt => 'Interromper e falar';

  @override
  String get compVoiceMutedTitle => 'Seu microfone está silenciado';

  @override
  String get compVoiceMutedCaption =>
      'A companhia não consegue ouvir você. Toque no microfone para ativar o som.';

  @override
  String get compVoiceUnmute => 'Ativar microfone';

  @override
  String get compVoiceErrorTitle => 'Não entendi';

  @override
  String get compVoiceErrorCaption =>
      'Houve um problema com o áudio. Nada se perdeu.';

  @override
  String get compVoiceTryAgain => 'Tentar de novo';

  @override
  String get compVoiceDisconnectedTitle => 'Conexão perdida';

  @override
  String get compVoiceDisconnectedCaption =>
      'Sua conversa até aqui está salva. Você pode reconectar ou continuar digitando.';

  @override
  String get compVoiceReconnect => 'Reconectar';

  @override
  String get compVoiceModeIdle => 'Inativo';

  @override
  String get compVoiceModeListening => 'Ouvindo';

  @override
  String get compVoiceModeProcessing => 'Processando';

  @override
  String get compVoiceModeSpeaking => 'Falando';

  @override
  String get compVoiceModeMuted => 'Silenciado';

  @override
  String get compVoiceModeError => 'Erro';

  @override
  String get compVoiceModeDisconnected => 'Desconectado';

  @override
  String get compVoiceTextOnlyNotice =>
      'A fala ainda não está ativada. Digite abaixo o que você diria; a resposta aparece como legenda.';

  @override
  String get compVoiceGreeting =>
      'Oi. Quando quiser, me conte o que está passando pela sua cabeça.';

  @override
  String get compVoiceNeedsConsent =>
      'A companhia precisa primeiro da sua permissão para usar IA. Toque em Digitar para permitir.';

  @override
  String get compVoiceNothingLost =>
      'Nada se perdeu. Tente de novo daqui a pouco.';

  @override
  String get compSourceSheetTitle => 'Fonte';

  @override
  String get compExplainsTitle => 'A companhia explica, não diagnostica';

  @override
  String get compExplainsBody =>
      'As respostas vêm de fontes aprovadas e são escritas por IA. Só um profissional qualificado pode diagnosticar ou recomendar tratamento.';

  @override
  String get compUrgentHelp => 'Ajuda urgente';

  @override
  String compUrgentBody(String crisisLine) {
    return 'Se você não se sente em segurança ou está em crise, não precisa esperar. Entre em contato com os serviços de emergência locais ou ligue para $crisisLine. O atendimento funciona dia e noite, de graça e com sigilo.';
  }

  @override
  String get compUrgentAiNote =>
      'A companhia é uma IA e não pode enviar ajuda até você.';

  @override
  String get compOpenHelpNow => 'Abrir Ajuda agora';

  @override
  String get compTalkToProfessional => 'Falar com um profissional';

  @override
  String get compMenuTitle => 'Conversas e privacidade';

  @override
  String get compPrivateConversation => 'Conversa privada';

  @override
  String get compPrivateOn =>
      'Ativada: esta conversa não é salva e nenhum resumo é guardado.';

  @override
  String get compPrivateOff =>
      'Desativada: salva no seu histórico, visível só para você.';

  @override
  String get compConversationHistory => 'Histórico de conversas';

  @override
  String get compNewConversation => 'Nova conversa';

  @override
  String get compEndSummarise => 'Encerrar e resumir';

  @override
  String get compShownOnceDiscarded => 'Mostrado uma vez e depois descartado';

  @override
  String get compDeleteThisConversation => 'Apagar esta conversa';

  @override
  String get compConversationDeleted => 'Conversa apagada';

  @override
  String get compDeleteAllTitle => 'Apagar todas as conversas?';

  @override
  String get compDeleteOneTitle => 'Apagar esta conversa?';

  @override
  String get compDeleteAllBody =>
      'Todas as conversas e resumos são removidos da sua conta na hora. Isso não pode ser desfeito.';

  @override
  String get compDeleteOneBody =>
      'As mensagens e qualquer resumo são removidos da sua conta na hora. Isso não pode ser desfeito.';

  @override
  String get compDeleteAll => 'Apagar tudo';

  @override
  String get compDelete => 'Apagar';

  @override
  String get compStopSharing => 'Parar de compartilhar o resumo';

  @override
  String compShareWith(String name) {
    return 'Compartilhar o resumo com $name';
  }

  @override
  String get compYourProfessional => 'seu profissional';

  @override
  String get compSharedSubtitle =>
      'Seu profissional pode ver este resumo, não as mensagens.';

  @override
  String get compShareSubtitle =>
      'Só o resumo é compartilhado, nunca as mensagens.';

  @override
  String get compShareNeedsSummary =>
      'Só um resumo salvo pode ser compartilhado. Primeiro, encerre e resuma a conversa.';

  @override
  String get compSharingStopped => 'Compartilhamento interrompido';

  @override
  String get compSummaryShared => 'Resumo compartilhado';

  @override
  String get compDeleteConversation => 'Apagar conversa';

  @override
  String get compPreviewStateTitle => 'Pré-visualizar estado da companhia';

  @override
  String get compPrevIntro => 'Introdução';

  @override
  String get compPrevStreaming => 'Resposta em andamento';

  @override
  String get compPrevStreamingDesc =>
      'Pontinhos de digitação, depois as palavras chegam';

  @override
  String get compPrevFailed => 'Falha na resposta';

  @override
  String get compPrevFailedDesc =>
      'Offline ou erro do provedor, com nova tentativa';

  @override
  String get compPrevSafety => 'Aviso de segurança';

  @override
  String get compPrevSafetyDesc =>
      'Mostrado quando uma mensagem gera uma preocupação de segurança';

  @override
  String get compPrevNewDesc => 'Chat vazio com sugestões';

  @override
  String get compPrevPrivateDesc => 'Não salvo no histórico';

  @override
  String get compPrevTopics => 'Temas sugeridos';

  @override
  String get compPrevReflectDesc => '4 perguntas';

  @override
  String get compPrevSummaryDesc => 'Resumo, atividade, encaminhamento';

  @override
  String get compClose => 'Fechar';

  @override
  String get compOrbIntroLabel => 'O orbe da companhia';

  @override
  String get compIntroTitle => 'Conheça sua companhia';

  @override
  String get compIntroBody =>
      'Uma IA com quem você pode pensar em voz alta. Escuta, devolve o que ouviu e sugere pequenos próximos passos.';

  @override
  String get compDiscAiLead => 'É uma IA e não é profissional de saúde.';

  @override
  String get compDiscAiBody =>
      'Não pode diagnosticar, prescrever nem mudar um plano de cuidado do seu profissional.';

  @override
  String get compDiscPrivateLead => 'As conversas são privadas.';

  @override
  String get compDiscPrivateBody =>
      'Apague qualquer uma delas, ou todas, quando quiser.';

  @override
  String get compDiscUrgentLead => 'Se algo parecer urgente,';

  @override
  String get compDiscUrgentBody =>
      'vai indicar pessoas que podem ajudar na hora.';

  @override
  String get compStartTalking => 'Começar a conversar';

  @override
  String get compUseVoice => 'Usar voz';

  @override
  String get compIntroConsent =>
      'Ao começar, você permite que a IA processe o que você escreve ou fala. Você pode desativar isso em Privacidade a qualquer momento.';

  @override
  String get compStartConversation => 'Iniciar uma conversa';

  @override
  String get compWhatsOnMind => 'O que está passando pela sua cabeça?';

  @override
  String get compFollowGuide => 'Ou siga um guia';

  @override
  String get compGuidedReflection => 'Reflexão guiada';

  @override
  String get compReflectMeta => '4 perguntas · 5 min';

  @override
  String get compMoodCheckIn => 'Check-in de humor';

  @override
  String get compOneMin => '1 min';

  @override
  String get compMoodQuestion => 'Como você está se sentindo agora?';

  @override
  String get compMoodWordsQuestion => 'Alguma palavra que combine?';

  @override
  String get compMoodNoteLabel => 'Adicione uma nota, se quiser';

  @override
  String get compMoodNoteHint => 'O que está por trás disso?';

  @override
  String get compMoodNoteHelper => 'Só você pode ver isto.';

  @override
  String get compSaveCheckIn => 'Salvar check-in';

  @override
  String compMoodMessage(String mood) {
    return 'Check-in de humor: $mood.';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return 'Check-in de humor: $mood. Palavras que combinam: $words.';
  }

  @override
  String get compCheckInSaved => 'Check-in salvo';

  @override
  String compReflectProgress(int current, int total) {
    return 'Reflexão guiada · $current de $total';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return 'Pergunta $current de $total';
  }

  @override
  String get compFinish => 'Concluir';

  @override
  String get compCompanion => 'Companhia';

  @override
  String get compReflectNote =>
      'Uma frase já basta. Não existe resposta certa.';

  @override
  String get compReflectHint => 'Escreva o quanto quiser, muito ou pouco';

  @override
  String get compSayItInstead => 'Falar em vez de escrever';

  @override
  String get compSkipThis => 'Pular esta';

  @override
  String get compFinishReflection => 'Concluir reflexão';

  @override
  String get compNextPrompt => 'Próxima pergunta';

  @override
  String get compSummaryPrivateBody =>
      'Este resumo é mostrado uma vez e não é salvo.';

  @override
  String get compSummaryWriting =>
      'Escrevendo um resumo curto. A IA roda no servidor do próprio Mettafy, então isso pode levar até um minuto.';

  @override
  String get compSummaryErrorTitle => 'Não conseguimos escrever o resumo';

  @override
  String get compNothingToSummarise => 'Nada para resumir ainda';

  @override
  String get compNothingToSummariseBody =>
      'Converse um pouco com a companhia primeiro e depois volte aqui.';

  @override
  String get compBackToConversation => 'Voltar à conversa';

  @override
  String get compThisConversation => 'Esta conversa';

  @override
  String get compRecommendedNext => 'Recomendado a seguir';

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
    return '$minutes min · sugerido pela sua companhia';
  }

  @override
  String get compTalkPersonTitle => 'Conversar com uma pessoa ajudaria?';

  @override
  String get compTalkPersonBody =>
      'Se isso continuar voltando, um psicólogo ou conselheiro pode trabalhar nisso com você. A companhia não substitui isso.';

  @override
  String get compSeeProfessionals => 'Ver profissionais';

  @override
  String compSummaryLabelAi(String label) {
    return '$label. Escrito pela IA a partir desta conversa.';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label. Escrito a partir de um modelo fixo porque a IA estava indisponível.';
  }

  @override
  String compLabelSentence(String label) {
    return '$label.';
  }

  @override
  String get compSummariesDisclaimer =>
      'Os resumos são escritos por IA. Não são uma avaliação clínica.';

  @override
  String get compSessionSummary => 'Resumo da sessão';

  @override
  String get compAutomaticSummary => 'Resumo automático';

  @override
  String get compAiSummary => 'Resumo de IA';

  @override
  String get compSaveToInsights => 'Salvar nos insights';

  @override
  String get compDone => 'Pronto';

  @override
  String get compSavedToInsights => 'Salvo nos insights';

  @override
  String compIdentitySemantics(String title) {
    return '$title. IA, não é profissional de saúde.';
  }

  @override
  String get compOrbLabel => 'Orbe da companhia';

  @override
  String get compPrivateAiNotClinician =>
      'Privado · IA · não é profissional de saúde';

  @override
  String get compAiNotClinician => 'IA · não é profissional de saúde';

  @override
  String get compSources => 'Fontes';

  @override
  String compSourceSemantics(String label) {
    return 'Fonte: $label. Abre os detalhes';
  }

  @override
  String get compNeedHelpTitle => 'Precisa de ajuda agora?';

  @override
  String compNeedHelpBody(String crisisLine) {
    return 'Se você não se sente em segurança ou está em crise, entre em contato com os serviços de emergência locais ou com $crisisLine. O atendimento funciona dia e noite.';
  }

  @override
  String get compSafetyQuestion => 'Você está em segurança agora?';

  @override
  String compSafetyBody(String crisisLine) {
    return 'Você não precisa lidar com isso sem apoio. Uma pessoa treinada pode conversar com você agora, de graça e com sigilo: $crisisLine.';
  }

  @override
  String get compGetHelpNow => 'Buscar ajuda agora';

  @override
  String get compFindProfessional => 'Encontrar um profissional';

  @override
  String get compSafeForNow => 'Estou em segurança por enquanto';

  @override
  String get compPrivateNotSaved => 'Conversa privada · não salva no histórico';

  @override
  String compPrivateToYou(String when) {
    return 'Privado · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String get compThinking => 'A companhia está pensando';

  @override
  String get compAiRestingTitle => 'A IA está descansando agora';

  @override
  String get compAiRestingBody =>
      'Essa foi uma resposta fixa, não da IA. Sua mensagem está salva. Tente de novo em um ou dois minutos.';

  @override
  String get compCouldNotReplyTitle => 'A companhia não conseguiu responder';

  @override
  String get compCouldNotReplyBody =>
      'Sua mensagem está salva. Tente de novo, ou volte mais tarde.';

  @override
  String get compRetry => 'Tentar de novo';

  @override
  String get compEmptyBody =>
      'Digite ou use a voz. Escolha um ponto de partida abaixo, se ajudar.';

  @override
  String get compSafetyFirst => 'Segurança em primeiro lugar';

  @override
  String get compFixedReply => 'Resposta fixa · a IA estava indisponível';

  @override
  String get compYouSaid => 'Você disse';

  @override
  String get compCompanionSaid => 'A companhia disse';

  @override
  String get compConsentTitle => 'Permitir que a IA leia suas mensagens?';

  @override
  String get compConsentBody =>
      'A companhia precisa da sua permissão para processar com IA o que você escreve. O processamento roda no servidor do próprio Mettafy, nunca é usado para diagnosticar, e você pode desativá-lo em Privacidade a qualquer momento.';

  @override
  String get compSaving => 'Salvando…';

  @override
  String get compAllowContinue => 'Permitir e continuar';

  @override
  String get compHelpNow => 'Ajuda agora';

  @override
  String get compMessageField => 'Mensagem para sua companhia';

  @override
  String get compSwitchToVoice => 'Mudar para voz';

  @override
  String get compShowWholeReply => 'Mostrar a resposta inteira';

  @override
  String get compSend => 'Enviar';

  @override
  String get compHistoryPrivacy =>
      'Só você pode ver isto. Os profissionais só veem uma conversa se você escolher compartilhar o resumo dela.';

  @override
  String get compConvoActions => 'Apagar ou compartilhar esta conversa';

  @override
  String get compNoConversations => 'Nenhuma conversa';

  @override
  String get compNoConversationsBody =>
      'As conversas que você guardar aparecem aqui. Conversas privadas nunca são salvas.';

  @override
  String get compAllDeleted => 'Todas as conversas foram apagadas';

  @override
  String get compDeleteAllConversations => 'Apagar todas as conversas';

  @override
  String get compNotSummarised => 'Ainda sem resumo';

  @override
  String get compNotSummarisedBody =>
      'Abra a conversa e escolha Encerrar e resumir para adicionar um resumo curto.';

  @override
  String get compContinueConversation => 'Continuar a conversa';

  @override
  String get compHistoryLoadError => 'Não conseguimos carregar suas conversas';

  @override
  String get compCheckConnection => 'Verifique sua conexão e tente de novo.';

  @override
  String get compConversations => 'Conversas';

  @override
  String get compHistorySubtitle =>
      'Resumos do que você conversou. Apague qualquer um quando quiser.';

  @override
  String get compBackToChat => 'Voltar ao chat';

  @override
  String get compVoicePreviewTitle => 'Pré-visualizar modo de voz';

  @override
  String get compPreviewVoiceModes => 'Pré-visualizar modos de voz';

  @override
  String get compMinimiseVoice => 'Minimizar voz';

  @override
  String get compVoiceSemantics => 'Voz. IA, não é profissional de saúde.';

  @override
  String get compVoice => 'Voz';

  @override
  String get compCaptionsOn => 'Legendas ativadas';

  @override
  String get compCaptionsOff => 'Legendas desativadas';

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
    return 'Buscar ajuda agora · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => 'Digitar';

  @override
  String get compEndVoice => 'Encerrar conversa por voz';

  @override
  String get compTranscript => 'Transcrição';

  @override
  String get compTranscriptNote =>
      'Salva com esta conversa. O áudio não é guardado.';

  @override
  String get compYou => 'Você';

  @override
  String get compTypeWhatYouWouldSay => 'Digite o que você diria';

  @override
  String get compBackToHome => 'Voltar ao início';

  @override
  String get compAiCompanion => 'Companhia de IA';

  @override
  String get compPreviewStates => 'Pré-visualizar estados da companhia';

  @override
  String get compAnAiNotClinician => 'Uma IA, não profissional de saúde';

  @override
  String get compPanelBody =>
      'Escuta e sugere pequenos próximos passos. Não pode diagnosticar, prescrever nem mudar seu plano de cuidado. As respostas mostram suas fontes.';

  @override
  String get compGuides => 'Guias';

  @override
  String get compSummaryOfConversation => 'Resumo de IA desta conversa';

  @override
  String get compSuggestedForYou => 'Sugerido para você';

  @override
  String get compPrivacy => 'Privacidade';

  @override
  String get compPrivateShort =>
      'Não salva no histórico, nenhum resumo guardado.';

  @override
  String get compWellbeingDisclaimer =>
      'O Mettafy apoia o bem-estar. Ele não faz diagnósticos.';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => 'Idiomas indianos';

  @override
  String get languageGlobalGroup => 'Outros idiomas';

  @override
  String get languageCrisisTitle => 'As informações de crise continuam locais';

  @override
  String languageCrisisBody(String crisisLine) {
    return 'Ajuda agora sempre mostra $crisisLine e os serviços de emergência da Índia, seja qual for o idioma escolhido.';
  }

  @override
  String get languageAiTitle => 'A companhia fala o seu idioma';

  @override
  String get languageAiNote =>
      'A companhia responde no idioma que você escolher. Algumas respostas podem ser mais simples do que em inglês enquanto melhoramos.';

  @override
  String get languageSaveFailed =>
      'Alterado neste dispositivo. Não conseguimos salvar na sua conta; vamos tentar de novo na próxima vez.';

  @override
  String engageWelcomeDay(int day, int total) {
    return 'Dia $day de $total';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return '$done de $total feitas';
  }

  @override
  String get engageMilestoneThanks => 'Obrigado';

  @override
  String get engageRecapSee => 'Ver seus insights';

  @override
  String get engageProgrammes => 'Programas';

  @override
  String get engageProgrammesIntro =>
      'Alguns minutos por dia, por um número definido de dias. Vá no seu ritmo: cada dia espera por você, sem pressa.';

  @override
  String get engageProgrammesExploreBody =>
      'Dias guiados para sono, calma e estresse.';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return '$days dias · $minutes min por dia';
  }

  @override
  String get engageWhyCheck =>
      'Sugerido pela sua verificação de bem-estar recente';

  @override
  String get engageWhyGoal => 'Combina com um objetivo que você escolheu';

  @override
  String get engageDraft => 'Rascunho · em revisão clínica';

  @override
  String get engageStart => 'Começar programa';

  @override
  String get engageContinue => 'Continuar';

  @override
  String engageProgress(int done, int total) {
    return '$done de $total dias';
  }

  @override
  String engageDay(int n) {
    return 'Dia $n';
  }

  @override
  String get engageDayOpens => 'Abre depois do dia anterior';

  @override
  String get engageOpenPractice => 'Abrir a prática';

  @override
  String get engageReflectOn => 'Para refletir';

  @override
  String engageMarkDone(int n) {
    return 'Marcar dia $n como feito';
  }

  @override
  String engageDayDone(int n) {
    return 'Dia $n feito.';
  }

  @override
  String get engageFinished => 'Concluído. Fique com o que ajudou.';

  @override
  String get engageStartAgain => 'Começar de novo';

  @override
  String get engageLeave => 'Parar este programa';

  @override
  String engageLeaveTitle(String title) {
    return 'Parar $title?';
  }

  @override
  String get engageLeaveBody =>
      'Se você começar de novo depois, ele recomeça do dia 1.';

  @override
  String get engageLeaveYes => 'Parar';

  @override
  String engageSwitchTitle(String title) {
    return 'Começar $title?';
  }

  @override
  String engageSwitchBody(String current) {
    return 'Isso para $current. Um programa por vez deixa tudo mais leve.';
  }

  @override
  String get engageSwitchYes => 'Começar este';

  @override
  String get engageTodayInProgramme => 'Hoje no seu programa';

  @override
  String engageTry(String title) {
    return 'Experimentar $title';
  }

  @override
  String get engageNotNow => 'Agora não';

  @override
  String get engageNoProgrammes => 'Ainda não há programas';

  @override
  String get engageNoProgrammesBody =>
      'Novos programas aparecem aqui depois de revisados.';

  @override
  String homeGoodMorning(String name) {
    return 'Bom dia, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'Boa tarde, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'Boa noite, $name';
  }

  @override
  String homeWelcomeName(String name) {
    return 'Boas-vindas, $name';
  }

  @override
  String get homeGoodMorningPlain => 'Bom dia';

  @override
  String get homeGoodAfternoonPlain => 'Boa tarde';

  @override
  String get homeGoodEveningPlain => 'Boa noite';

  @override
  String get homeWelcomePlain => 'Boas-vindas';

  @override
  String get homeNotifications => 'Notificações';

  @override
  String get homeYourProfile => 'Seu perfil';

  @override
  String get homeWebSubtitleNew =>
      'Alguns passos simples deixam o Mettafy com a sua cara. Faça na ordem que quiser.';

  @override
  String get homeWebSubtitle =>
      'Falta uma atividade hoje, e a consulta de quinta-feira está confirmada.';

  @override
  String get homeDailyCheckIn => 'Check-in diário';

  @override
  String get homeContinueRoutine => 'Continuar a rotina';

  @override
  String get homePreviewStates => 'Pré-visualizar estados do início';

  @override
  String get homePreviewState => 'Pré-visualizar estado do início';

  @override
  String get homeNotDiagnoseFooter =>
      'O Mettafy apoia o bem-estar. Ele não faz diagnósticos.';

  @override
  String get homeSignInToContinue => 'Entre para continuar';

  @override
  String get homeLeadNewUser => 'Novo usuário';

  @override
  String get homeLeadReturning => 'Usuário recorrente';

  @override
  String get homeLeadIncomplete => 'Avaliação incompleta';

  @override
  String get homeLeadCompleted => 'Avaliação concluída';

  @override
  String get homeLeadAppointment => 'Consulta marcada';

  @override
  String get homeLeadInactive => 'Sem atividade recente';

  @override
  String get homeLeadReview => 'Avaliação profissional recomendada';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return '$count de $total check-ins esta semana';
  }

  @override
  String get homeOverviewEyebrowWide =>
      'Visão geral do bem-estar · esta semana';

  @override
  String get homeThisWeek => 'Esta semana';

  @override
  String get homeHeroTitle => 'Noites mais tranquilas';

  @override
  String homeHeroBodyWide(int count, int days) {
    return 'Você fez check-in em $count dos últimos $days dias, e está levando menos tempo para relaxar do que há duas semanas.';
  }

  @override
  String homeHeroBody(int count, int days) {
    return 'Você fez check-in em $count dos últimos $days dias, e está levando menos tempo para relaxar.';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$count de $total';
  }

  @override
  String get homeStatCheckIns => 'Check-ins';

  @override
  String homeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get homeStatPractice => 'Prática';

  @override
  String get homeStatAverageSleep => 'Sono médio';

  @override
  String get homeSeeInsights => 'Ver insights';

  @override
  String get homeFirstStepsTitle =>
      'Três passos simples para deixar tudo com a sua cara';

  @override
  String get homeFirstStepsBody => 'Faça na ordem que quiser, ou volte depois.';

  @override
  String get homeFirstStepAccount => 'Criar sua conta';

  @override
  String get homeFirstStepCheck => 'Fazer a avaliação de bem-estar';

  @override
  String get homeFirstStepBreathing => 'Experimentar uma pausa para respirar';

  @override
  String homeStepsDone(int done, int total) {
    return '$done de $total passos concluídos';
  }

  @override
  String get homeResumeCheckTitle => 'Retome sua avaliação de bem-estar';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return '$answered de $total respondidas · faltam cerca de $minutes min';
  }

  @override
  String homeAnswered(int answered, int total) {
    return '$answered de $total respondidas';
  }

  @override
  String get homeResumeCheckSaved =>
      'Suas respostas até agora estão salvas na sua conta.';

  @override
  String get homeResume => 'Retomar';

  @override
  String get homeResultReadyTitle => 'Sua avaliação de bem-estar está pronta';

  @override
  String get homeCompletedToday => 'Concluída hoje';

  @override
  String get homeResultReadyBody =>
      'A maioria das áreas está numa faixa típica. O sono se destaca como a que merece um pouco de atenção.';

  @override
  String get homeScreeningNotDiagnosis =>
      'Um resultado de triagem, não um diagnóstico.';

  @override
  String get homeViewResults => 'Ver resultados';

  @override
  String get homeNoCatchUpTitle => 'Não precisa correr atrás';

  @override
  String get homeNoCatchUpBody =>
      'Faz um tempinho, e tudo bem. Nada se perdeu. Comece com um único minuto.';

  @override
  String get homeOneMinuteReset => 'Pausa de um minuto';

  @override
  String get homeLighterPlan => 'Plano mais leve';

  @override
  String get homeLighterPlanToast => 'Hoje ficou só uma atividade curta';

  @override
  String get homeReviewTitle => 'A visão de um profissional pode ajudar';

  @override
  String get homeReviewBody =>
      'Sua triagem recente sugere que pode valer a pena conversar com um profissional qualificado. Isto é uma sugestão, não um diagnóstico.';

  @override
  String get homeFindProfessional => 'Encontrar um profissional';

  @override
  String get homeNotNow => 'Agora não';

  @override
  String get homeToday => 'Hoje';

  @override
  String get homeTomorrow => 'Amanhã';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Em $days dias',
      one: 'Em 1 dia',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return 'Consulta · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return 'Consulta por vídeo · $minutes min';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · Vídeo, $minutes min';
  }

  @override
  String get homeDetails => 'Detalhes';

  @override
  String get homeReschedule => 'Remarcar';

  @override
  String get homeJoinOpens => 'A entrada abre 10 minutos antes do início.';

  @override
  String get homeAppointmentsEyebrow => 'Consultas';

  @override
  String get homeNothingBooked => 'Nada agendado';

  @override
  String get homeNothingBookedBody =>
      'Quando quiser conversar com alguém, você encontra um horário aqui.';

  @override
  String get homeMoodQuestion => 'Como você está agora?';

  @override
  String get homeTapToCheckIn => 'Toque para fazer check-in';

  @override
  String homeCheckInSavedMood(String mood) {
    return 'Check-in salvo · $mood';
  }

  @override
  String get homeAddDetail => 'Adicionar detalhes';

  @override
  String get homeRoutineLoadError => 'Sua rotina não carregou';

  @override
  String get homeDailyPlan => 'Plano diário de atividades';

  @override
  String get homeTodaysRoutine => 'Rotina de hoje';

  @override
  String homeDoneCount(int done, int total) {
    return '$done de $total feitas';
  }

  @override
  String get homeSeeAll => 'Ver tudo';

  @override
  String get homeNothingPlanned =>
      'Nada planejado para hoje. Descansar também conta.';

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
    return '$meta · pulada';
  }

  @override
  String get homeReplaceOrSkip => 'Trocar ou pular';

  @override
  String get homeNotTodayTitle => 'Hoje não?';

  @override
  String get homeSwapShorter => 'Trocar por algo mais curto';

  @override
  String get homeSwappedToast =>
      'Trocada por uma prática de aterramento de 3 minutos';

  @override
  String get homeSkipKeepWeek => 'Pular por hoje';

  @override
  String get homeSkippedToast => 'Pulada. Está tudo bem.';

  @override
  String get homeTalkItThrough => 'Conversar sobre isso';

  @override
  String get homeTalkPrompt => 'Quer conversar sobre isso?';

  @override
  String get homeAiCompanion => 'Companhia de IA';

  @override
  String get homeHumanSupport => 'Apoio humano';

  @override
  String get homeAiNotClinician => 'IA · não é profissional de saúde';

  @override
  String get homeCompanionPrompt =>
      'O que estiver na sua cabeça, você pode conversar sobre isso aqui, com suas próprias palavras.';

  @override
  String get homeContinueConversation => 'Continuar a conversa';

  @override
  String get homeTalkByVoice => 'Conversar por voz';

  @override
  String get homeMoodWeekFew =>
      'Faça check-in em mais alguns dias para ver sua semana tomar forma.';

  @override
  String get homeMoodWeekSteady => 'Estável nos dias em que você fez check-in.';

  @override
  String homeMoodWeekRange(String low, String high) {
    return 'Mais baixo: $low. Mais alto: $high.';
  }

  @override
  String get homeMoodMonthFew =>
      'Mais algumas semanas de check-ins vão mostrar sua tendência.';

  @override
  String get homeMoodMonthUp => 'Uma leve melhora nas últimas semanas.';

  @override
  String get homeMoodMonthDown =>
      'Um pouco mais baixo do que há algumas semanas.';

  @override
  String get homeMoodMonthSteady => 'Bem estável nas últimas semanas.';

  @override
  String get homeMoodThisWeek => 'Humor esta semana';

  @override
  String get homeMoodThisMonth => 'Humor este mês';

  @override
  String get homeRangeWeek => 'Semana';

  @override
  String get homeRangeMonth => 'Mês';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title. $summary';
  }

  @override
  String get homeAssessmentSummary => 'Resumo da avaliação';

  @override
  String get homeMoodCheckTypical => 'Avaliação de humor · faixa típica';

  @override
  String get homeTodayScreening => 'Hoje · uma triagem, não um diagnóstico';

  @override
  String get homeResultTypicalLabel => 'Resultado na parte típica da faixa';

  @override
  String get homeWellbeingCheck => 'Avaliação de bem-estar';

  @override
  String get homeSleepThisWeek => 'Sono esta semana';

  @override
  String get homeSleep => 'Sono';

  @override
  String get homeAverage => 'em média';

  @override
  String homeSleepChartLabel(String average) {
    return 'Sono de cada noite desta semana, com base nos seus check-ins. Média de $average.';
  }

  @override
  String homeSleepLongest(String day) {
    return 'Noite mais longa: $day, com base nas respostas dos seus check-ins.';
  }

  @override
  String get homeSleepEmpty =>
      'Responda à pergunta sobre sono no seu check-in para ver suas noites aqui.';

  @override
  String get homeSupportTitle => 'Apoio, quando você quiser';

  @override
  String get homeSupportBody =>
      'Psiquiatras, psicólogos e conselheiros com horários esta semana.';

  @override
  String get homeNeedHelpNow => 'Precisa de ajuda agora?';

  @override
  String homeContactEmergency(String crisisLine) {
    return 'Entre em contato com os serviços de emergência locais ou com $crisisLine.';
  }

  @override
  String get homeEyebrow => 'Início';

  @override
  String get homeCheckInSubtitle =>
      'Um minuto para perceber como você está. Só o humor é necessário; o resto é opcional.';

  @override
  String get homeCancel => 'Cancelar';

  @override
  String get homeSaveCheckIn => 'Salvar check-in';

  @override
  String get homeScaleEnergyQuestion => 'Como está sua energia?';

  @override
  String get homeEnergyLow => 'Baixa';

  @override
  String get homeEnergySteady => 'Estável';

  @override
  String get homeEnergyHigh => 'Alta';

  @override
  String get homeScaleSleepQuestion => 'Como você dormiu ontem à noite?';

  @override
  String get homeSleepPoorly => 'Mal';

  @override
  String get homeSleepLightly => 'Leve';

  @override
  String get homeSleepOkay => 'Ok';

  @override
  String get homeSleepWell => 'Bem';

  @override
  String get homeScaleStressQuestion => 'Quanto estresse você sentiu hoje?';

  @override
  String get homeStressVeryLittle => 'Muito pouco';

  @override
  String get homeStressSome => 'Algum';

  @override
  String get homeStressQuiteALot => 'Bastante';

  @override
  String get homeChooseOne => 'Escolha um';

  @override
  String get homeOptional => 'Opcional';

  @override
  String get homeNoteLabel => 'Algo que você queira lembrar? (opcional)';

  @override
  String get homeNoteHint => 'Uma palavra ou algumas linhas sobre hoje';

  @override
  String get homeNoteHelper => 'Só você pode ver esta nota.';

  @override
  String get homeCheckInPrivacy =>
      'Os check-ins ajudam você a perceber padrões com o tempo. Eles são privados e não são um diagnóstico. Pule o que quiser.';

  @override
  String get homeSupportSheetTitle =>
      'Você não precisa passar por isso sem apoio';

  @override
  String get homeSupportSheetBody =>
      'Seu check-in foi salvo. O que você escreveu parece muito difícil. Se você pode agir sobre pensamentos de se machucar, ou se não está em segurança agora, fale com alguém agora mesmo.';

  @override
  String get homeCall => 'Ligar';

  @override
  String get homeMoreHelp => 'Mais formas de conseguir ajuda agora';

  @override
  String get homeBackToHome => 'Voltar ao início';

  @override
  String get homeNotEmergency =>
      'O Mettafy não é um serviço de emergência e não monitora os check-ins.';

  @override
  String get homeConnectionError => 'Verifique sua conexão e tente de novo.';

  @override
  String get homeMarkAllRead => 'Marcar tudo como lido';

  @override
  String get homeNotificationSettings => 'Configurações de notificação';

  @override
  String get homeNotificationsNew => 'Novas';

  @override
  String get homeNotificationsEarlier => 'Anteriores';

  @override
  String get homeAllCaughtUpSentence => 'Você está em dia.';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count novas desde a última vez que você olhou.',
      one: '1 nova desde a última vez que você olhou.',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title. $body. $when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return 'Não lida. $title. $body. $when';
  }

  @override
  String get homeNotificationPrivacy =>
      'As notificações nunca mostram resultados, nomes de profissionais ou texto de conversas na tela de bloqueio.';

  @override
  String get homeFilterAll => 'Todas';

  @override
  String get homeFilterUnread => 'Não lidas';

  @override
  String homeFilterUnreadCount(int count) {
    return 'Não lidas · $count';
  }

  @override
  String get homeAllCaughtUp => 'Você está em dia';

  @override
  String get homeAllCaughtUpBody =>
      'Novos lembretes e atualizações vão aparecer aqui.';

  @override
  String get homeNothingHereYet => 'Nada aqui ainda';

  @override
  String get homeNothingHereYetBody =>
      'Lembretes, atualizações de consultas e sua revisão semanal vão aparecer aqui.';

  @override
  String get homeShowAll => 'Mostrar todas';

  @override
  String get homeNotificationsLoadError =>
      'Não conseguimos carregar suas notificações';

  @override
  String get homeJustNow => 'Agora mesmo';

  @override
  String homeMinutesAgo(int minutes) {
    return 'há $minutes min';
  }

  @override
  String homeHoursAgo(int hours) {
    return 'há $hours h';
  }

  @override
  String get homeYesterday => 'Ontem';

  @override
  String get homeSkyNoteWaiting =>
      'Uma nota que você deixou para si ontem à noite está esperando aqui embaixo.';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return '$_temp0 de prática esta semana. Tudo soma.';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
    );
    return 'Você fez check-in em $_temp0 esta semana.';
  }

  @override
  String get homeSkyFresh => 'Hoje, um pequeno passo já basta.';

  @override
  String get homeSkyCaredToday => 'Hoje você já reservou um tempo para si.';

  @override
  String get homeMoodReplyLow =>
      'Obrigado por me contar. Vamos deixar o dia de hoje leve e gentil.';

  @override
  String get homeMoodReplyOkay =>
      'Obrigado pelo check-in. Aqui está algo para trazer equilíbrio.';

  @override
  String get homeMoodReplyHigh =>
      'Que bom. Vamos ajudar esse sentimento a durar.';

  @override
  String get homeSupportStripTitle => 'Quer conversar com alguém?';

  @override
  String get homeSupportStripBody =>
      'Apoio gratuito e confidencial está disponível a qualquer hora.';

  @override
  String get homeSupportStripAction => 'Apoio';

  @override
  String get homeMomentEyebrow => 'Seu momento de hoje';

  @override
  String get homeMomentWhyLow =>
      'Algo pequeno e tranquilo, para quando tudo pesa. Não tem como errar.';

  @override
  String get homeMomentWhyHigh =>
      'Os bons momentos duram mais quando você para e repara neles.';

  @override
  String get homeMomentDone => 'Feito por hoje. O que vier a mais é bônus.';

  @override
  String get homeMomentBegin => 'Começar';

  @override
  String get homeMomentOtherIdeas => 'Outras ideias';

  @override
  String get homeMomentFewerIdeas => 'Menos ideias';

  @override
  String get homeMomentOrIfYouPrefer => 'Ou, se preferir';

  @override
  String get homeMomentAllDone =>
      'O plano de hoje está feito. O que vier a mais é bônus.';

  @override
  String get homeMomentExplore => 'Explorar práticas';

  @override
  String get homeSkyTitle => 'Seu céu';

  @override
  String get homeSkyStay => 'As estrelas ficam. Sempre.';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count momentos de cuidado até agora',
      one: '1 momento de cuidado até agora',
      zero: 'Sua primeira estrela está a um momento de distância',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return 'Cada prática e cada check-in acrescentam uma estrela. Uma nova constelação se forma ao chegar a $next.';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count estrelas',
      one: '1 estrela',
    );
    return '$_temp0, uma para cada momento de cuidado';
  }

  @override
  String get homeFollowEyebrow => 'Retomando de onde paramos';

  @override
  String get homeFollowBetter => 'Melhor do que eu pensava';

  @override
  String get homeFollowStill => 'Ainda está na cabeça';

  @override
  String get homeFollowTalk => 'Conversar sobre isso';

  @override
  String get homeFollowBetterReply =>
      'Que bom que foi melhor do que você temia. Vale lembrar disso na próxima vez.';

  @override
  String get homeFollowStillReply =>
      'Tudo bem. Deixar isso de lado por alguns minutos pode ajudar, ou podemos conversar sobre isso.';

  @override
  String get homePatternEyebrow => 'Seu padrão está tomando forma';

  @override
  String get homePatternBadge => 'O que mais ajuda você · em breve';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count check-ins',
      one: 'um check-in',
    );
    return 'Mais $_temp0 e seu primeiro padrão aparece aqui, como qual prática melhora suas noites.';
  }

  @override
  String get homePatternReadyTitle => 'Seu primeiro padrão está pronto';

  @override
  String get homePatternReadyBody =>
      'Veja o que costuma melhorar seus dias, a partir dos seus próprios check-ins.';

  @override
  String get homeThoughtEyebrow => 'Pensamento do dia';

  @override
  String get homeThoughtAnother => 'Outro pensamento';

  @override
  String get homeThought1Head => 'Dar nome ajuda a acalmar.';

  @override
  String get homeThought1Body =>
      'Colocar um sentimento em palavras pode fazer com que ele pareça um pouco menor.';

  @override
  String get homeThought2Head => 'Descansar também faz parte.';

  @override
  String get homeThought2Body =>
      'Uma pausa agora é o que permite seguir em frente depois.';

  @override
  String get homeThought3Head => 'Sua respiração está sempre com você.';

  @override
  String get homeThought3Body =>
      'Soltar o ar devagar ajuda o corpo a se acalmar.';

  @override
  String get homeThought4Head => 'O pequeno conta.';

  @override
  String get homeThought4Body =>
      'Dois minutos de gentileza continuam sendo gentileza.';

  @override
  String get homeThought5Head => 'Sentimentos são visitas.';

  @override
  String get homeThought5Body =>
      'Eles chegam, ficam um pouco e seguem seu caminho.';

  @override
  String get homeThought6Head => 'Seja uma boa companhia para si.';

  @override
  String get homeThought6Body =>
      'O que você diria a alguém querido que teve o seu dia? Experimente dizer isso a si.';

  @override
  String get homeThought7Head => 'Repare em uma coisa boa.';

  @override
  String get homeThought7Body =>
      'Não precisa ser grande. Uma xícara quente, uma palavra gentil, um pedacinho de céu.';

  @override
  String get homeNoteEyebrowWrite => 'Uma nota para você de amanhã';

  @override
  String get homeNoteEyebrowRead => 'Uma nota de ontem à noite';

  @override
  String get homeNotePrompt => 'Deixe uma frase gentil para a manhã';

  @override
  String get homeTomorrowNoteHint => 'Você deu conta de hoje. Vá com calma.';

  @override
  String get homeNoteSave => 'Guardar para amanhã';

  @override
  String get homeNoteSaved =>
      'Salva. Ela vai estar esperando quando você acordar.';

  @override
  String get homeNoteChange => 'Escrever outra';

  @override
  String homeNoteWritten(String time) {
    return 'Escrita por você às $time';
  }

  @override
  String get homeNoteNotSaved => 'Sua nota não foi salva. Tente novamente.';

  @override
  String get homeRhythmTitle =>
      'Quando você gostaria de um check-in tranquilo?';

  @override
  String get homeRhythmBody =>
      'Só nos horários que você escolher, nunca mais de duas vezes por dia. Dá para mudar a qualquer momento em Configurações.';

  @override
  String get homeRhythmMornings => 'Manhãs';

  @override
  String get homeRhythmEvenings => 'Noites';

  @override
  String get homeRhythmBoth => 'Ambos';

  @override
  String get homeRhythmNotNow => 'Agora não';

  @override
  String get homeRhythmSaved =>
      'Pronto. Você pode mudar os horários a qualquer momento em Configurações.';

  @override
  String get homeRhythmOff =>
      'Sem check-ins. O Mettafy está aqui sempre que você abrir.';

  @override
  String homeCompany(int count) {
    return '$count pessoas tiveram um momento de calma com o Mettafy na última hora';
  }

  @override
  String get homeWeekMoodDays => 'Humor nos dias em que você fez check-in';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day: $mood';
  }

  @override
  String get homeWeekNoCheckIn => 'sem check-in';

  @override
  String homeTomorrowEyebrow(String day) {
    return 'Amanhã · $day';
  }

  @override
  String get homeTomorrowWaits => 'Vai estar aqui quando for a sua hora.';

  @override
  String get insRangeWeek => 'Semana';

  @override
  String get insRangeMonth => 'Mês';

  @override
  String get insRangeQuarter => '3 meses';

  @override
  String get insRangeWeekPhrase => 'esta semana';

  @override
  String get insRangeMonthPhrase => 'as últimas quatro semanas';

  @override
  String get insRangeQuarterPhrase => 'os últimos três meses';

  @override
  String insPeriod(String start, String end) {
    return '$start a $end';
  }

  @override
  String get insMetricMood => 'Humor';

  @override
  String get insMetricSleep => 'Sono';

  @override
  String get insMetricStress => 'Estresse';

  @override
  String get insMetricEnergy => 'Energia';

  @override
  String get insMetricPractice => 'Prática';

  @override
  String get insMetricCheckins => 'Check-ins';

  @override
  String get insLegendMood => 'Humor, autoavaliado';

  @override
  String get insLegendSleep => 'Sono, horas (estimado)';

  @override
  String get insLegendStress => 'Estresse, autoavaliado';

  @override
  String get insLegendEnergy => 'Energia, autoavaliada';

  @override
  String get insLegendPractice => 'Prática, minutos';

  @override
  String get insLegendCheckins => 'Check-ins';

  @override
  String insMinutes(int count) {
    return '$count min';
  }

  @override
  String get insCheckedIn => 'Check-in feito';

  @override
  String get insNoCheckIn => 'Sem check-in';

  @override
  String insDaysOfTotal(int count, int total) {
    return '$count de $total dias';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$count de $total';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get insYouAddedNote => 'Você adicionou uma nota.';

  @override
  String get insUsualForming => 'Sua faixa habitual ainda está se formando.';

  @override
  String insUsualClose(String value) {
    return 'Perto do seu habitual ($value).';
  }

  @override
  String insUsualLower(String value) {
    return 'Um pouco abaixo do seu habitual ($value).';
  }

  @override
  String insUsualHigher(String value) {
    return 'Um pouco acima do seu habitual ($value).';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric: sem registros em $range.';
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
    return '$metric em $range. Mínimo $low em $lowDay, máximo $high em $highDay. $baseline';
  }

  @override
  String insChartEvent(String day, String note) {
    return '$day, $note';
  }

  @override
  String insChartWithMarkers(String summary, String markers) {
    return '$summary Marcados: $markers';
  }

  @override
  String get insSeeTrend => 'Ver a tendência';

  @override
  String get insFindProfessional => 'Encontrar um profissional';

  @override
  String get insSignInToContinue => 'Entre para continuar';

  @override
  String get insStateReady => 'Visão geral com dados';

  @override
  String get insStateLoading => 'Carregando';

  @override
  String get insStateEmpty => 'Vazio · nenhum check-in ainda';

  @override
  String get insStateInsufficient =>
      'Formando a referência · menos de 3 check-ins';

  @override
  String get insStateConsent => 'Consentimento para tendências necessário';

  @override
  String get insStateUpgrade => 'Requer Mettafy Pro · visão de 3 meses';

  @override
  String get insStateError => 'Erro';

  @override
  String get insSectionMoodStress => 'Humor e estresse';

  @override
  String get insSectionMoodStressDesc =>
      'Médias e em quantos dias você adicionou uma nota (nunca a nota em si)';

  @override
  String get insSectionSleep => 'Sono';

  @override
  String get insSectionSleepDesc =>
      'Média de horas e noites abaixo do seu habitual';

  @override
  String get insSectionPractice => 'Prática e rotina';

  @override
  String get insSectionPracticeDesc => 'Sessões e minutos';

  @override
  String get insSectionCheckins => 'Regularidade dos check-ins';

  @override
  String get insSectionCheckinsDesc => 'Em quantos dias você fez check-in';

  @override
  String get insSectionNotes => 'Suas notas de check-in';

  @override
  String get insSectionNotesDesc =>
      'Desativado por padrão. As notas continuam privadas, a menos que você as inclua';

  @override
  String get insSectionScreenings => 'Resultados de triagem';

  @override
  String get insSectionScreeningsDesc =>
      'Só os resultados mais recentes. Um resultado de triagem, não um diagnóstico';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary Comparado com $metric: $reading';
  }

  @override
  String get insLegendUsualRange => 'Sua faixa habitual';

  @override
  String get insLegendNoted => 'Algo que você anotou';

  @override
  String get insTableUsualForming => 'Habitual ainda se formando';

  @override
  String get insTableNearUsual => 'Perto do habitual';

  @override
  String get insTableAboveUsual => 'Acima do habitual';

  @override
  String get insTableBelowUsual => 'Abaixo do habitual';

  @override
  String get insTableDay => 'Dia';

  @override
  String get insTableDate => 'Data';

  @override
  String get insTableCompared => 'Comparado com o habitual';

  @override
  String get insTableNoEntry => 'Sem registro';

  @override
  String get insTableNotEstimated => 'Não estimado';

  @override
  String get insTimeRange => 'Período';

  @override
  String get insCaptionWeek => 'Esta semana';

  @override
  String get insCaptionMonth => 'Últimas 4 semanas';

  @override
  String get insCaptionQuarter => 'Últimos 3 meses';

  @override
  String insOpenTrend(String metric) {
    return '$metric, abrir a tendência detalhada';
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
  String get insOutOfFive => 'de 5';

  @override
  String insUsualFormingProgress(String progress) {
    return 'Faixa habitual se formando · $progress';
  }

  @override
  String get insHeatLess => 'Menos';

  @override
  String get insHeatMoreMinutes => 'Mais minutos';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return 'Prática em $days dos últimos $total dias';
  }

  @override
  String get insCheckinConsistency => 'Regularidade dos check-ins';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return 'Check-in feito em $days dos últimos $total dias';
  }

  @override
  String get insMissedDaysNote =>
      'Tudo bem pular dias. As tendências usam o que existe e nunca preenchem lacunas com estimativas.';

  @override
  String get insPersonalGoals => 'Metas pessoais';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title: $caption';
  }

  @override
  String get insHowWorkedOut => 'Como isto foi calculado';

  @override
  String get insHideHowWorkedOut => 'Ocultar como isto foi calculado';

  @override
  String get insFactUsed => 'O que foi usado';

  @override
  String get insFactWhen => 'Quando';

  @override
  String get insFactMayMean => 'O que pode significar';

  @override
  String get insFactCannotTell => 'O que isto não consegue dizer';

  @override
  String get insNotNow => 'Agora não';

  @override
  String get insReviewPromptNote =>
      'Uma sugestão, não um diagnóstico. Nada é compartilhado, a menos que você escolha.';

  @override
  String get insInsufficientTitle => 'Quase o suficiente para uma tendência';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count check-ins',
      two: 'Dois check-ins',
      one: 'Um check-in',
      zero: 'Nenhum check-in',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mais $count',
      one: 'Mais um',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return '$soFar até agora. $more e conseguimos traçar sua primeira linha sem chutar.';
  }

  @override
  String get insCheckInNow => 'Fazer check-in agora';

  @override
  String get insInsufficientNote =>
      'Nunca preenchemos lacunas com estimativas.';

  @override
  String get insConsentTitle => 'Ative tendências e insights';

  @override
  String get insConsentBody =>
      'Os insights comparam seus próprios check-ins e práticas com o seu habitual e apontam padrões. Nada é compartilhado com ninguém.';

  @override
  String get insConsentCta => 'Ativar insights';

  @override
  String get insConsentNote =>
      'Você pode desativar isso a qualquer momento nas configurações de Privacidade.';

  @override
  String get insErrorTitle => 'Não conseguimos carregar seus insights';

  @override
  String get insErrorBody =>
      'É um problema do nosso lado ou da conexão. Seus dados estão seguros.';

  @override
  String get insTryAgain => 'Tentar de novo';

  @override
  String get insErrorNote =>
      'Ainda não funciona? Os check-ins que você fizer agora serão adicionados quando voltarmos.';

  @override
  String get insEmptyTitle => 'Suas tendências começam aqui';

  @override
  String get insEmptyBody =>
      'Faça check-in algumas vezes e esta página se enche com seus próprios padrões: humor, sono e prática.';

  @override
  String get insEmptyCta => 'Fazer o primeiro check-in';

  @override
  String get insEmptyNote => 'Leva cerca de dez segundos.';

  @override
  String insCheckinsDone(int done, int total) {
    return '$done de $total check-ins feitos';
  }

  @override
  String get insLoading => 'Carregando seus insights';

  @override
  String get insStatePickerTitle => 'Pré-visualizar estado dos insights';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first e $second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day: $note';
  }

  @override
  String get insCompareWith => 'Comparar com';

  @override
  String get insUsualFormingTitle =>
      'Sua faixa habitual ainda está se formando';

  @override
  String insUsualFormingBody(String metric) {
    return 'Nós a definimos a partir de 14 dias de registros de $metric. Até lá, a linha mostra só o que você registrou, e não fazemos comparações.';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return 'Faixa habitual: $progress';
  }

  @override
  String insDaysAWeek(String count) {
    return '$count dias por semana';
  }

  @override
  String insPerWeek(String value) {
    return '$value por semana';
  }

  @override
  String get insComparedWithUsual => 'Comparado com o seu habitual';

  @override
  String get insYourUsual => 'Seu habitual';

  @override
  String get insUsualExplained =>
      'Seu habitual é o valor do meio dos seus próprios registros nas quatro semanas anteriores a esta.';

  @override
  String get insExplainShows => 'O que isto mostra';

  @override
  String get insExplainNotShow => 'O que isto não mostra';

  @override
  String get insExplainNext => 'O que você pode fazer em seguida';

  @override
  String get insThingsNoted => 'Coisas que você anotou';

  @override
  String get insNothingNoted =>
      'Nada anotado neste período. Os dias em que você adiciona uma nota a um check-in são marcados aqui e no gráfico; a nota em si continua privada.';

  @override
  String get insKeepItGoing => 'Continue assim';

  @override
  String get insRelatedActivities => 'Atividades relacionadas';

  @override
  String insActivityMeta(int minutes, String category) {
    return '$minutes min · $category';
  }

  @override
  String get insShareView => 'Compartilhar esta visão com um profissional';

  @override
  String get insReportWeekly => 'Relatório semanal';

  @override
  String get insReportMonthly => 'Relatório mensal';

  @override
  String get insReportQuarterly => 'Resumo de três meses';

  @override
  String get insExportCopied =>
      'Resumo copiado. A exportação em PDF ainda não está pronta nesta versão.';

  @override
  String get insQuarterlyUpgradeTitle =>
      'O relatório trimestral vem com o Mettafy Pro';

  @override
  String get insUseMonthlyReport => 'Usar o relatório mensal';

  @override
  String get insReportLoadFailed => 'Não conseguimos carregar seu relatório';

  @override
  String get insCheckConnection => 'Verifique sua conexão e tente de novo.';

  @override
  String get insReportLoading => 'Carregando seu relatório';

  @override
  String get insStatCheckins => 'Check-ins';

  @override
  String get insStatPractice => 'Prática';

  @override
  String get insStatAvgSleep => 'Sono médio';

  @override
  String get insWentWell => 'O que foi bem';

  @override
  String get insWorthNoticing => 'Vale notar';

  @override
  String get insSuggestionNextWeek => 'SUGESTÃO PARA A PRÓXIMA SEMANA';

  @override
  String get insSuggestion => 'SUGESTÃO';

  @override
  String get insUpdateRoutine => 'Atualizar minha rotina';

  @override
  String get insTryIt => 'Experimentar';

  @override
  String get insReportFootnote =>
      'Feito a partir dos seus próprios check-ins e atividades. Não é uma avaliação clínica. Os relatórios semanal, mensal e de três meses seguem o mesmo formato.';

  @override
  String get insShareWithPro => 'Compartilhar com um profissional';

  @override
  String get insShareIntro =>
      'Escolha o que entra. Nada é enviado até você concordar abaixo, e você pode retirar o acesso depois.';

  @override
  String insSharedWith(String name) {
    return 'Compartilhado com $name';
  }

  @override
  String get insSharedWithGeneric => 'Compartilhado com seu profissional';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'O profissional vê só as $count seções que você escolheu, referentes a $period.',
      one:
          'O profissional vê só a 1 seção que você escolheu, referente a $period.',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => 'Retirar';

  @override
  String get insWithdrawn =>
      'Acesso retirado. O resumo não está mais compartilhado.';

  @override
  String get insWhatToInclude => 'O que incluir';

  @override
  String get insSendTo => 'Enviar para';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · sua equipe de cuidado';
  }

  @override
  String get insNobodyDownload => 'Ninguém, vou baixar';

  @override
  String get insKeepCopy => 'Guarde uma cópia para você';

  @override
  String get insPreviewWhatTheySee =>
      'Pré-visualizar o que o profissional vai ver';

  @override
  String get insPreview => 'Prévia';

  @override
  String get insChooseOneSection =>
      'Escolha pelo menos uma seção para continuar.';

  @override
  String get insShareSummary => 'Compartilhar resumo';

  @override
  String get insExportPdf => 'Exportar PDF';

  @override
  String insConsentAgree(String name) {
    return 'Concordo em compartilhar este resumo com $name.';
  }

  @override
  String get insConsentDetail =>
      'A pessoa verá só as seções acima. Posso retirar o acesso a qualquer momento nas configurações de Privacidade.';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => 'Marcado';

  @override
  String get insNotChecked => 'Não marcado';

  @override
  String get insPreviewNotes =>
      'Suas notas de check-in deste período, na íntegra.';

  @override
  String get insPreviewScreenings =>
      'Seus resultados de triagem mais recentes. Um resultado de triagem, não um diagnóstico.';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return 'Dados autorrelatados compartilhados por $name com consentimento. Não é uma avaliação clínica.';
  }

  @override
  String insNotIncluded(String sections) {
    return 'Não incluído: $sections.';
  }

  @override
  String get insNotIncludedNothing => 'Não incluído: nada ficou de fora.';

  @override
  String get insTitle => 'Insights';

  @override
  String get insWhatWeNoticed => 'O que percebemos';

  @override
  String get insOverviewFootnote =>
      'Feito a partir dos seus próprios check-ins e atividades. Não é uma avaliação clínica.';

  @override
  String get insViewAsChart => 'Ver como gráfico';

  @override
  String get insViewAsTable => 'Ver como tabela';

  @override
  String get insDownloadPdf => 'Baixar como PDF';

  @override
  String get insWebSubtitle =>
      'Seus próprios padrões, comparados com o seu habitual. Feito a partir dos seus check-ins e atividades.';

  @override
  String get insPreviewStates => 'Pré-visualizar estados dos insights';

  @override
  String get insStatCheckinDays => 'Dias com check-in';

  @override
  String get insStatAverageSleep => 'Sono médio';

  @override
  String get insStatAverageMood => 'Humor médio, de 5';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source. $period.';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period. Guarde para você ou compartilhe com alguém da sua equipe de cuidado.';
  }

  @override
  String get insDownloadPdfShort => 'Baixar PDF';

  @override
  String get onbTagline => 'Mais equilíbrio, um dia de cada vez';

  @override
  String get onbSplashOpening => 'O Mettafy está abrindo';

  @override
  String onbStepOf(int step, int total) {
    return 'Passo $step de $total';
  }

  @override
  String get onbBack => 'Voltar';

  @override
  String get onbSkip => 'Pular';

  @override
  String get onbContinue => 'Continuar';

  @override
  String get onbOptional => 'Opcional';

  @override
  String get onbDone => 'Pronto';

  @override
  String get onbWelcomeOrbLabel => 'A companhia do Mettafy';

  @override
  String get onbWelcomeBody =>
      'Uma companhia para a sua mente: faça check-in, pratique e fale com um profissional quando quiser.';

  @override
  String get onbCreateAccount => 'Criar sua conta';

  @override
  String get onbHaveAccount => 'Já tenho uma conta';

  @override
  String get onbWelcomeAdultsNote =>
      'Para maiores de 18 anos. O Mettafy apoia seu bem-estar e não substitui o cuidado profissional.';

  @override
  String get onbProSignInLink => 'Entrada para profissionais';

  @override
  String get onbAdminSignInLink => 'Entrada para admins';

  @override
  String get onbWelcomeStoryTitle =>
      'Uma companhia inteligente para o bem-estar mental do dia a dia';

  @override
  String get onbWelcomeStoryBody =>
      'Triagem, prática diária e cuidado humano, num só lugar tranquilo. Use no celular, tablet ou computador.';

  @override
  String get onbStoryTitle =>
      'Algumas perguntas, para que isto fique com a sua cara';

  @override
  String get onbStoryBody =>
      'Cerca de cinco minutos. Pule o que preferir não responder e continue depois no celular.';

  @override
  String get onbStoryPointPrivate => 'Suas respostas são privadas';

  @override
  String get onbStoryPointScreening =>
      'A triagem apoia você. Ela nunca diagnostica';

  @override
  String get onbStoryPointDevices =>
      'Comece aqui, termine em qualquer dispositivo';

  @override
  String get onbStoryPointTwoStep => 'Verificação em duas etapas em todo login';

  @override
  String get onbAccountEye => 'Conta';

  @override
  String get onbAccountTitle => 'Crie sua conta';

  @override
  String get onbAccountBody =>
      'Seu e-mail é como você entra e recupera sua conta. Ninguém mais o vê.';

  @override
  String get onbAccountCta => 'Criar conta';

  @override
  String get onbAccountErrorTitle => 'Não conseguimos criar sua conta';

  @override
  String get onbFirstNameLabel => 'Nome';

  @override
  String get onbFirstNameHint => 'Como devemos chamar você?';

  @override
  String get onbEmailLabel => 'Endereço de e-mail';

  @override
  String get onbEmailHint => 'voce@exemplo.com';

  @override
  String get onbPasswordLabel => 'Senha';

  @override
  String get onbPasswordHint => 'Escolha uma senha';

  @override
  String get onbPasswordHelper =>
      'Pelo menos 12 caracteres. Uma frase curta funciona bem.';

  @override
  String get onbNameError => 'Diga como devemos chamar você';

  @override
  String get onbEmailRequired => 'Digite seu endereço de e-mail';

  @override
  String get onbEmailInvalid =>
      'Verifique o endereço de e-mail. Ele deve ser parecido com voce@exemplo.com';

  @override
  String get onbPasswordError =>
      'Use pelo menos 12 caracteres. Uma frase curta funciona bem.';

  @override
  String get onbLoginEye => 'Entrar';

  @override
  String get onbLoginTitle => 'Que bom ter você de volta';

  @override
  String get onbLoginBody => 'Continue de onde parou.';

  @override
  String get onbLoginCta => 'Entrar';

  @override
  String get onbLoginForgot => 'Esqueceu sua senha?';

  @override
  String get onbSignInStoryBody =>
      'Continue de onde parou: sua rotina, seus check-ins e tudo o que você salvou.';

  @override
  String get onbSignInEmailInvalid => 'Verifique o endereço de e-mail';

  @override
  String get onbPasswordRequired => 'Digite sua senha';

  @override
  String get onbRecoveryCodeError => 'Digite o código de recuperação completo';

  @override
  String get onbCodeError => 'Digite os 6 dígitos do seu app autenticador';

  @override
  String get onbForgotToast =>
      'Se esse e-mail tiver uma conta, um link para redefinir a senha está a caminho.';

  @override
  String get onbProStoryTitle =>
      'Seus clientes, só com o que eles escolheram compartilhar';

  @override
  String get onbProStoryBody =>
      'Entre no seu espaço de trabalho do Mettafy para ver consultas, triagens compartilhadas e planos de cuidado.';

  @override
  String get onbProStoryPointClients =>
      'Os clientes decidem o que você pode ver';

  @override
  String get onbProStoryPointRecorded => 'Todo acesso é registrado';

  @override
  String get onbAdminStoryTitle => 'Opere o Mettafy com segurança';

  @override
  String get onbAdminStoryBody =>
      'Conteúdo, instrumentos, pessoas e políticas. Os admins nunca veem o texto de notas ou conversas.';

  @override
  String get onbAdminStoryPointRoles =>
      'Acesso por função, aplicado no servidor';

  @override
  String get onbAdminStoryPointAudit =>
      'Toda ação é registrada no log de auditoria';

  @override
  String get onbProSignInEye => 'Espaço de trabalho profissional';

  @override
  String get onbProSignInTitle => 'Entre no seu espaço de trabalho';

  @override
  String get onbProSignInBody =>
      'Use sua conta de trabalho verificada. Uma segunda etapa vem em seguida para proteger seus clientes.';

  @override
  String get onbAdminSignInEye => 'Administração';

  @override
  String get onbAdminSignInTitle => 'Entre no console de administração';

  @override
  String get onbAdminSignInBody =>
      'Use sua conta de administrador. Uma segunda etapa vem em seguida a cada login.';

  @override
  String get onbSignInErrorTitle => 'Não deu certo';

  @override
  String get onbWorkEmailLabel => 'E-mail de trabalho';

  @override
  String get onbSignInPasswordHint => 'Sua senha';

  @override
  String get onbNewToMettafy => 'Primeira vez no Mettafy?';

  @override
  String get onbCreateAnAccount => 'Criar uma conta';

  @override
  String get onbWorkspaceAccountsNote =>
      'As contas de espaço de trabalho são criadas pelo Mettafy após verificação. Se você precisa de acesso, peça ao administrador da sua organização.';

  @override
  String get onbTwoStepTitle => 'Verificação em duas etapas';

  @override
  String get onbVerifyAndSignIn => 'Verificar e entrar';

  @override
  String get onbUseAuthenticator => 'Usar meu app autenticador';

  @override
  String get onbUseRecoveryCode => 'Usar um código de recuperação';

  @override
  String get onbSecondStepEye => 'Segunda etapa';

  @override
  String get onbRecoveryTitle => 'Digite um código de recuperação';

  @override
  String get onbCodeTitle => 'Digite o código do seu app';

  @override
  String get onbRecoveryBody =>
      'Use um dos códigos de recuperação que você salvou ao configurar a verificação. Cada código funciona uma vez.';

  @override
  String get onbCodeBody =>
      'Abra seu app autenticador e digite o código de 6 dígitos mostrado para o Mettafy.';

  @override
  String get onbRecoveryCodeLabel => 'Código de recuperação';

  @override
  String get onbCodeLabel => 'Código de 6 dígitos';

  @override
  String get onbAdminTwoStepNote =>
      'As contas de admin sempre usam verificação em duas etapas. Entrar de um dispositivo novo é registrado no log de auditoria.';

  @override
  String get onbProTwoStepNote =>
      'As contas profissionais sempre usam verificação em duas etapas, porque acessam informações compartilhadas por outras pessoas.';

  @override
  String get onbAgeEye => 'Elegibilidade';

  @override
  String get onbAgeTitle => 'Você tem 18 anos ou mais?';

  @override
  String get onbAgeBody =>
      'O Mettafy foi feito para adultos. Perguntamos uma vez e guardamos só a sua resposta.';

  @override
  String get onbAgeYes => 'Sim, tenho 18 anos ou mais';

  @override
  String get onbAgeNo => 'Não, tenho menos de 18';

  @override
  String get onbUnderageTitle => 'O Mettafy é feito para adultos';

  @override
  String get onbUnderageBody =>
      'Obrigado por nos contar. O Mettafy foi feito para pessoas com 18 anos ou mais, então não podemos criar uma conta para você. Não guardamos os dados que você digitou.';

  @override
  String get onbUnderageSupportTitle =>
      'Alguém para conversar, a qualquer hora';

  @override
  String get onbUnderageSupportBody =>
      'Se as coisas estiverem pesadas, há apoio gratuito e confidencial disponível agora.';

  @override
  String get onbGetHelp => 'Buscar ajuda';

  @override
  String get onbUnderageBackToStart => 'Voltar ao início';

  @override
  String get onbUnderageWrongAnswer => 'Escolhi a resposta errada';

  @override
  String get onbLanguageEye => 'Idioma';

  @override
  String get onbLanguageTitle => 'Qual idioma parece mais natural para você?';

  @override
  String get onbLanguageBody =>
      'Você pode mudar isso a qualquer momento em Configurações.';

  @override
  String get onbAccessTitle => 'Conforto e acessibilidade';

  @override
  String get onbAccessBody =>
      'Defina agora ou a qualquer momento em Configurações.';

  @override
  String get onbAccessLargerText => 'Texto maior';

  @override
  String get onbAccessLargerTextBody => 'Letras maiores em todo o app';

  @override
  String get onbAccessReduceMotion => 'Reduzir movimento';

  @override
  String get onbAccessReduceMotionBody =>
      'Telas mais calmas, com menos animações';

  @override
  String get onbAccessCaptions => 'Legendas e transcrições';

  @override
  String get onbAccessCaptionsBody =>
      'Exibidas em toda sessão de áudio e vídeo';

  @override
  String get onbIntroEye => 'Como funciona';

  @override
  String get onbIntroTitle => 'O que o Mettafy pode fazer com você';

  @override
  String get onbIntroBody =>
      'Quatro tipos de apoio, usados juntos ou um de cada vez.';

  @override
  String get onbIntroUnderstandTitle => 'Entenda onde você está';

  @override
  String get onbIntroUnderstandBody =>
      'Avaliações curtas de bem-estar que dão um retrato, nunca um diagnóstico.';

  @override
  String get onbIntroPractiseTitle => 'Pratique um pouco a cada dia';

  @override
  String get onbIntroPractiseBody =>
      'Yoga, respiração, meditação e apoio ao sono na medida do seu dia.';

  @override
  String get onbIntroThinkTitle => 'Pense em voz alta';

  @override
  String get onbIntroThinkBody =>
      'Uma companhia de IA para conversar sobre as coisas a qualquer hora.';

  @override
  String get onbIntroPersonTitle => 'Fale com uma pessoa';

  @override
  String get onbIntroPersonBody =>
      'Psiquiatras, psicólogos e conselheiros quando você quiser cuidado humano.';

  @override
  String get onbGoalsEye => 'Suas metas';

  @override
  String get onbGoalsTitle => 'Do que você gostaria de ter mais?';

  @override
  String get onbGoalsBody =>
      'Escolha quantas quiser. Isso molda sua primeira rotina.';

  @override
  String get onbGoalSleep => 'Dormir melhor';

  @override
  String get onbGoalCalm => 'Ter mais calma';

  @override
  String get onbGoalStress => 'Lidar com o estresse';

  @override
  String get onbGoalMood => 'Melhorar meu humor';

  @override
  String get onbGoalFocus => 'Ter mais foco';

  @override
  String get onbGoalHabit => 'Criar um hábito diário';

  @override
  String get onbConcernsEye => 'Agora';

  @override
  String get onbConcernsTitle => 'Algo tem pesado para você ultimamente?';

  @override
  String get onbConcernsBody => 'Opcional. Escolha o que se aplica.';

  @override
  String get onbConcernsWhy =>
      'Por que perguntamos: essas respostas só ajustam as sugestões. Não são um diagnóstico e nunca são compartilhadas, a menos que você escolha.';

  @override
  String get onbConcernWindingDown => 'Dificuldade para relaxar';

  @override
  String get onbConcernWorry => 'Preocupação difícil de desligar';

  @override
  String get onbConcernLowEnergy => 'Pouca energia ou humor baixo';

  @override
  String get onbConcernLonely => 'Sensação de solidão';

  @override
  String get onbConcernPressure => 'Pressão no trabalho ou nos estudos';

  @override
  String get onbDayEye => 'Seu dia';

  @override
  String get onbDayTitle => 'Como é um dia normal para você?';

  @override
  String get onbDayBody =>
      'Para que as sugestões cheguem em momentos que funcionem para você.';

  @override
  String get onbDayDesk => 'Quase sempre numa mesa';

  @override
  String get onbDayOnFeet => 'Em pé a maior parte do dia';

  @override
  String get onbDayShifts => 'Turnos ou horários irregulares';

  @override
  String get onbDayCaring => 'Cuidando de outras pessoas em casa';

  @override
  String get onbDayStudying => 'Estudando';

  @override
  String get onbSleepEye => 'Sono';

  @override
  String get onbSleepTitle => 'Como tem sido seu sono este mês?';

  @override
  String get onbSleepBody => 'Escolha a opção que mais parece com você.';

  @override
  String get onbSleepWhy =>
      'As respostas sobre sono nos ajudam a definir a hora de relaxar. Você pode pular e adicionar depois.';

  @override
  String get onbSleepEasily => 'Pego no sono com facilidade';

  @override
  String get onbSleepSlow => 'Demoro um pouco para pegar no sono';

  @override
  String get onbSleepWakeNight => 'Acordo durante a noite';

  @override
  String get onbSleepWakeEarly => 'Acordo cedo demais';

  @override
  String get onbSleepVaries => 'Muda muito';

  @override
  String get onbExperienceEye => 'Experiência';

  @override
  String get onbExperienceTitle => 'Você já experimentou yoga ou meditação?';

  @override
  String get onbExperienceBody =>
      'Não existe nível certo. Vamos começar de onde você está.';

  @override
  String get onbExperienceNew => 'Nunca fiz nenhum dos dois';

  @override
  String get onbExperienceYoga => 'Um pouco de yoga';

  @override
  String get onbExperienceMeditation => 'Um pouco de meditação';

  @override
  String get onbExperienceRegular => 'Pratico regularmente';

  @override
  String get onbExperienceChair => 'Prefiro práticas sentadas ou na cadeira';

  @override
  String get onbExperienceChairNote =>
      'Vamos oferecer opções na cadeira primeiro';

  @override
  String get onbPrefsEye => 'Preferências';

  @override
  String get onbPrefsTitle => 'O que você gostaria de fazer?';

  @override
  String get onbPrefsBody =>
      'Escolha algumas para começar. Sua rotina vai se basear nelas.';

  @override
  String get onbPrefBreathing => 'Exercícios de respiração';

  @override
  String get onbPrefMeditation => 'Meditação guiada';

  @override
  String get onbPrefYoga => 'Yoga suave';

  @override
  String get onbPrefSleepAudio => 'Áudios para dormir';

  @override
  String get onbPrefJournalling => 'Sugestões para escrever um diário';

  @override
  String get onbPrefWalks => 'Caminhadas curtas';

  @override
  String get onbCheckEye => 'Avaliação de bem-estar';

  @override
  String get onbAssessTitle => 'Uma avaliação curta para começar';

  @override
  String get onbAssessBody =>
      'Dezesseis perguntas, cerca de cinco minutos. Ela dá um primeiro retrato e personaliza seu plano.';

  @override
  String get onbAssessCta => 'Começar a avaliação';

  @override
  String get onbAssessLater => 'Fazer depois';

  @override
  String get onbAssessScreeningTitle => 'Uma triagem, não um diagnóstico';

  @override
  String get onbAssessScreeningBody =>
      'Só um profissional qualificado pode diagnosticar.';

  @override
  String get onbAssessPauseTitle => 'Pause quando precisar';

  @override
  String get onbAssessPauseBody =>
      'Suas respostas ficam salvas e você pode voltar.';

  @override
  String get onbAssessPrivateTitle => 'Privado para você';

  @override
  String get onbAssessPrivateBody =>
      'Ninguém vê suas respostas, a menos que você as compartilhe.';

  @override
  String get onbConsentEye => 'Consentimento e privacidade';

  @override
  String get onbConsentTitle => 'Seus dados, suas escolhas';

  @override
  String get onbConsentBody =>
      'Os dois primeiros são necessários para a avaliação funcionar. O resto é com você.';

  @override
  String get onbConsentCta => 'Concordar e continuar';

  @override
  String get onbConsentWhy =>
      'Você pode mudar qualquer um deles em Configurações e apagar seus dados quando quiser.';

  @override
  String get onbConsentProcess =>
      'Processar minhas respostas para mostrar meus resultados';

  @override
  String get onbConsentProcessNote =>
      'Necessário para a avaliação de bem-estar';

  @override
  String get onbConsentPersonalise =>
      'Usar minhas respostas para personalizar sugestões';

  @override
  String get onbConsentPersonaliseNote => 'Necessário para a personalização';

  @override
  String get onbConsentCompanion =>
      'Permitir que a companhia de IA consulte meus resultados';

  @override
  String get onbConsentResearch =>
      'Ajudar a melhorar o Mettafy com dados anonimizados';

  @override
  String get onbConsentNeeded =>
      'A avaliação de bem-estar precisa dos dois primeiros. Você ainda pode continuar sem a avaliação.';

  @override
  String get onbContinueWithoutCheck => 'Continuar sem a avaliação';

  @override
  String get onbMediaConsentTitle => 'Check-ins por voz e vídeo';

  @override
  String get onbMediaConsentNote => 'Opcional · perguntado separadamente';

  @override
  String get onbMediaConsentBody =>
      'Permite experimentar gravações guiadas curtas mais tarde. Nada é gravado até você começar uma, não gravar nunca bloqueia nada, e você pode retirar isso a qualquer momento em Configurações.';

  @override
  String onbQuestionOf(int number, int total) {
    return 'Pergunta $number de $total';
  }

  @override
  String get onbNextQuestion => 'Próxima pergunta';

  @override
  String get onbPauseCheck => 'Pausar e terminar depois';

  @override
  String get onbSkipQuestion => 'Pular esta pergunta';

  @override
  String get onbFinishCheck => 'Concluir a avaliação';

  @override
  String get onbCheckPausedToast =>
      'Suas respostas estão salvas. Retome a avaliação quando quiser em Avaliar.';

  @override
  String get onbAnalysingTitle => 'Juntando suas respostas';

  @override
  String get onbAnalysingBody =>
      'Isso leva alguns segundos. Nada sai da sua conta.';

  @override
  String get onbAnalysingCta => 'Ver meu retrato inicial';

  @override
  String get onbAnalysingReadyLabel => 'Seu retrato inicial está pronto';

  @override
  String get onbAnalysingWorking => 'Processando';

  @override
  String get onbAnalysingReady => 'Pronto';

  @override
  String get onbProfileEye => 'Seu perfil de bem-estar';

  @override
  String get onbProfileTitle => 'Seu retrato inicial';

  @override
  String get onbProfileBody =>
      'Com base no que você nos contou hoje. Isto é uma triagem, não um diagnóstico.';

  @override
  String get onbProfileUnavailable =>
      'Não foi possível pontuar sua avaliação agora. Você pode fazê-la quando quiser em Avaliar.';

  @override
  String get onbRecsEye => 'Recomendado para você';

  @override
  String get onbRecsTitle => 'Por onde sugerimos começar';

  @override
  String get onbRecsBody =>
      'Seu plano diário parte do que você nos contou. Cada sugestão nele diz por que está ali.';

  @override
  String get onbRecsGoalBody =>
      'Você escolheu isto. Seu plano diário leva isso em conta.';

  @override
  String get onbRecsNoGoals =>
      'Você não escolheu nenhum objetivo, então seu plano começa com uma combinação leve. Mesmo assim, cada sugestão diz por que está ali.';

  @override
  String get onbRoutineEye => 'Sua primeira rotina';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Um dia que cabe em $minutes minutos',
      one: 'Um dia que cabe em 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => 'Um dia mais leve, por enquanto';

  @override
  String get onbRoutineBody =>
      'Troque ou pule o que quiser, em qualquer dia. Um plano mais leve está sempre a um toque.';

  @override
  String onbRoutineSlotBody(int minutes) {
    return 'Cerca de $minutes min';
  }

  @override
  String get onbRoutineCta => 'Parece bom';

  @override
  String get onbRoutineEdit => 'Editar rotina';

  @override
  String get onbRoutineEmpty =>
      'Nada planejado ainda. Adicione algo pequeno quando quiser em Meu bem-estar.';

  @override
  String get onbEditRoutineTitle => 'Edite sua primeira rotina';

  @override
  String get onbEditRoutineBody =>
      'Mantenha o que ajuda. Você pode trocar ou pular qualquer coisa depois, em qualquer dia.';

  @override
  String get onbDoneEye => 'Tudo certo';

  @override
  String get onbDoneTitleShort => 'Tudo pronto';

  @override
  String onbDoneTitle(String name) {
    return 'Tudo pronto, $name';
  }

  @override
  String get onbDoneBody =>
      'Sua rotina começa hoje, e a companhia está aqui sempre que você quiser conversar.';

  @override
  String get onbGoHome => 'Ir para o início';

  @override
  String get onbChapterAccount => 'Conta';

  @override
  String get onbChapterAboutYou => 'Sobre você';

  @override
  String get onbChapterCheck => 'Check-in';

  @override
  String get onbChapterPlan => 'Seu plano';

  @override
  String get setupCardTitle => 'Deixe o Mettafy do seu jeito';

  @override
  String get setupCardBody =>
      'Três partes curtas para que as sugestões combinem com você. Em qualquer ordem, quando for melhor para você.';

  @override
  String get setupAboutTime => 'Cerca de 2 minutos';

  @override
  String get setupCheckTime => 'Cerca de 5 minutos';

  @override
  String get setupRoutineTime => 'Cerca de 1 minuto';

  @override
  String setupProgress(int done, int total) {
    return '$done de $total concluídas';
  }

  @override
  String get setupNotNow => 'Agora não';

  @override
  String get setupDoneTitle => 'Tudo pronto';

  @override
  String get setupDoneBody =>
      'O Mettafy agora se ajusta ao que você contou. Você pode mudar qualquer coisa em Configurações.';

  @override
  String get setupGotIt => 'Entendi';

  @override
  String get setupSaved => 'Salvo. Suas sugestões agora usam isso.';

  @override
  String get profSlotMorning => 'Manhã';

  @override
  String get profSlotMorningDetail => 'Alongamento suave e um check-in';

  @override
  String get profSlotMidday => 'Meio-dia';

  @override
  String get profSlotMiddayDetail => 'Uma pausa curta para respirar';

  @override
  String get profSlotEvening => 'Noite';

  @override
  String get profSlotEveningDetail => 'Como foi o dia?';

  @override
  String get profSlotWindDown => 'Relaxar';

  @override
  String get profSlotWindDownDetail => 'Escaneamento corporal para dormir';

  @override
  String get profTopicAppointments => 'Lembretes de consulta';

  @override
  String get profTopicAppointmentsDetail => 'Na véspera e 10 minutos antes';

  @override
  String get profTopicResults => 'Resultados prontos';

  @override
  String get profTopicResultsDetail =>
      'Quando uma avaliação ou relatório estiver pronto para ler';

  @override
  String get profTopicInsights => 'Revisão semanal';

  @override
  String get profTopicInsightsDetail =>
      'Domingo à noite, um olhar rápido sobre sua semana';

  @override
  String get profTopicCompanion => 'Check-ins da companhia';

  @override
  String get profTopicCompanionDetail =>
      'Um lembrete ocasional para retomar uma conversa';

  @override
  String get profConsentAccountTitle => 'Manter minha conta';

  @override
  String get profConsentAccountBody =>
      'Guardar meu perfil, check-ins e resultados para que o Mettafy funcione para mim.';

  @override
  String get profConsentPersonalisationTitle => 'Personalizar sugestões';

  @override
  String get profConsentPersonalisationBody =>
      'Usar minhas respostas e atividades para moldar rotinas, sugestões e tendências.';

  @override
  String get profConsentClinicalTitle => 'Compartilhar com meu profissional';

  @override
  String profConsentClinicalBody(String pro) {
    return 'Permitir que $pro veja os resultados e resumos que eu escolher, só para consultas agendadas.';
  }

  @override
  String get profConsentAiTitle => 'Processamento por IA';

  @override
  String get profConsentAiBody =>
      'Permitir que a companhia de IA leia meus resultados e check-ins para me responder. Não é profissional de saúde.';

  @override
  String get profConsentAudioTitle => 'Gravação de voz';

  @override
  String get profConsentAudioBody =>
      'Gravar minha voz nos check-ins por voz. Não é guardada, a menos que eu escolha; nesse caso, é apagada após 7 dias.';

  @override
  String get profConsentVideoTitle => 'Gravação de vídeo';

  @override
  String get profConsentVideoBody =>
      'Gravar vídeo num check-in. Usado só naquela sessão, nunca analisado para detectar emoções.';

  @override
  String get profConsentRemindersTitle => 'Lembretes';

  @override
  String get profConsentRemindersBody =>
      'Enviar lembretes suaves da minha rotina e das minhas consultas.';

  @override
  String get profConsentImprovementTitle => 'Ajudar a melhorar o Mettafy';

  @override
  String get profConsentImprovementBody =>
      'Usar dados desidentificados e agregados para pesquisa e para melhorar o produto. Nunca usados para treinar modelos com meus dados clínicos ou de mídia.';

  @override
  String get profYourProfessional => 'seu profissional';

  @override
  String get profViaOnboarding => 'Cadastro inicial';

  @override
  String get profViaSettings => 'Configurações';

  @override
  String get profViaVoiceCheckIn => 'Check-in por voz';

  @override
  String get profViaBooking => 'Agendamento';

  @override
  String get profViaCompanion => 'Companhia';

  @override
  String get profRetRecordings => 'Gravações de voz e vídeo';

  @override
  String get profRetRecordingsKept => 'Não guardadas, a menos que você escolha';

  @override
  String get profRetRecordingsDetail =>
      'Se você guardar uma gravação, ela é apagada após 7 dias.';

  @override
  String get profRetConversations => 'Conversas com a companhia';

  @override
  String get profRetConversationsKept => 'Até você apagá-las';

  @override
  String get profRetConversationsDetail =>
      'Apague uma ou todas a qualquer momento.';

  @override
  String get profRetCheckIns => 'Check-ins e humor';

  @override
  String get profRetWhileOpen => 'Enquanto sua conta estiver aberta';

  @override
  String get profRetDeletedWithAccount => 'Apagados junto com sua conta.';

  @override
  String get profRetScreening => 'Resultados de triagem';

  @override
  String get profRetClinicalNotes => 'Notas clínicas';

  @override
  String get profRetClinicalNotesKept => 'Conforme exigido por lei';

  @override
  String get profRetClinicalNotesDetail =>
      'Escritas e mantidas pelo seu profissional, segundo as regras de prontuário médico.';

  @override
  String get profSeeYou => 'Você';

  @override
  String get profSeeYouSees => 'Tudo na sua conta.';

  @override
  String get profSeePro => 'Seu profissional';

  @override
  String get profSeeProSees =>
      'Só o que você compartilha para uma consulta agendada. O acesso termina quando você para de compartilhar.';

  @override
  String get profSeeProNever =>
      'Suas conversas com a companhia, a menos que você compartilhe um resumo.';

  @override
  String get profSeeAi => 'Companhia de IA';

  @override
  String get profSeeAiSees =>
      'Seus resultados e check-ins, enquanto o processamento por IA estiver ativado.';

  @override
  String get profSeeAiNever =>
      'Notas clínicas. Pode ler um plano de cuidado compartilhado, mas nunca alterá-lo.';

  @override
  String get profSeeAdmins => 'Administradores do Mettafy';

  @override
  String get profSeeAdminsSees =>
      'Status da conta e eventos de segurança, para fins de governança.';

  @override
  String get profSeeAdminsNever =>
      'O conteúdo de qualquer nota, resultado ou conversa.';

  @override
  String get profSeeOthers => 'Empregadores e outros';

  @override
  String get profSeeOthersSees => 'Nada sobre você.';

  @override
  String get profSeeOthersNever => 'Nenhum dado individual, nunca.';

  @override
  String get profGrantNothing => 'Nada no momento';

  @override
  String get profGrantCatScreening => 'resultados de triagem';

  @override
  String get profGrantCatTrends => 'tendências';

  @override
  String get profGrantCatAiSummaries => 'resumos de IA';

  @override
  String get profGrantCatCheckIns => 'check-ins';

  @override
  String get profGoalSleep => 'Dormir melhor';

  @override
  String get profGoalCalm => 'Ter mais calma';

  @override
  String get profGoalStress => 'Lidar com o estresse';

  @override
  String get profGoalMood => 'Melhorar meu humor';

  @override
  String get profGoalFocus => 'Ter mais foco';

  @override
  String get profGoalHabit => 'Criar um hábito diário';

  @override
  String get profDeviceBrowser => 'Este navegador';

  @override
  String get profDevicePhone => 'Este celular';

  @override
  String get profDeviceIos => 'Este iPhone ou iPad';

  @override
  String get profDeviceWindows => 'Este computador Windows';

  @override
  String get profDeviceMac => 'Este Mac';

  @override
  String get profDeviceOther => 'Este dispositivo';

  @override
  String get profDeviceActiveNow => 'Ativo agora';

  @override
  String get profTopicAll => 'Todos';

  @override
  String get profTopicSleep => 'Sono';

  @override
  String get profTopicStress => 'Estresse';

  @override
  String get profTopicMood => 'Humor';

  @override
  String get profTopicCare => 'Buscar cuidado';

  @override
  String get profTopicPrivacy => 'Privacidade';

  @override
  String get profGuideSleepTitle => 'Por que relaxar para dormir leva tempo';

  @override
  String get profGuideSleepSummary =>
      'O que acontece na hora antes de dormir, e três jeitos simples de ajudar.';

  @override
  String get profGuideSleepBody1 =>
      'Seu corpo começa a se preparar para dormir bem antes de você se deitar. Telas brilhantes, mensagens de trabalho e pensamentos agitados podem atrasar esse processo.';

  @override
  String get profGuideSleepBody2 =>
      'Experimente um horário fixo para relaxar, luzes mais baixas depois dele e um escaneamento corporal curto quando já estiver na cama.';

  @override
  String get profGuideSleepBody3 =>
      'Se os problemas de sono durarem várias semanas ou afetarem seus dias, converse com um profissional.';

  @override
  String get profGuideStressTitle => 'Estresse: o que é e o que ajuda';

  @override
  String get profGuideStressSummary =>
      'O estresse é uma resposta normal. Veja como percebê-lo cedo e diminuí-lo.';

  @override
  String get profGuideStressBody1 =>
      'Picos curtos de estresse nos ajudam a agir. Quando ele fica ligado o tempo todo, o sono, o humor e o foco podem sofrer.';

  @override
  String get profGuideStressBody2 =>
      'Respirar devagar com a expiração mais longa, uma caminhada curta ou dar nome ao que você sente pode diminuí-lo em minutos.';

  @override
  String get profGuideLowTitle => 'Dias difíceis e como lidar com eles';

  @override
  String get profGuideLowSummary =>
      'Pequenos passos para os dias em que tudo parece pesado.';

  @override
  String get profGuideLowBody1 =>
      'Num dia difícil, mire pequeno: um copo d\'água, uma mensagem para alguém querido, cinco minutos ao ar livre.';

  @override
  String get profGuideLowBody2 =>
      'Se o humor baixo durar a maior parte dos dias por duas semanas ou mais, um profissional pode ajudar.';

  @override
  String get profGuideChooseTitle => 'Como escolher um profissional';

  @override
  String get profGuideChooseSummary =>
      'Psiquiatra, psicólogo ou conselheiro? O que cada um faz e como escolher.';

  @override
  String get profGuideChooseBody1 =>
      'Psiquiatras são médicos que podem diagnosticar e prescrever. Psicólogos e conselheiros oferecem terapias pela fala.';

  @override
  String get profGuideChooseBody2 =>
      'Você pode filtrar por idioma, horário e modalidade, e trocar de profissional a qualquer momento.';

  @override
  String get profGuideScreeningTitle =>
      'O que significa um resultado de triagem';

  @override
  String get profGuideScreeningSummary =>
      'Um resultado de triagem é um ponto de partida para uma conversa, não um diagnóstico.';

  @override
  String get profGuideScreeningBody1 =>
      'Os questionários apontam áreas que merecem atenção. Só um profissional qualificado pode fazer um diagnóstico.';

  @override
  String get profGuideScreeningBody2 =>
      'Os resultados aparecem em faixas neutras, e você decide quem os vê.';

  @override
  String get profGuideDataTitle => 'Seus dados, sua escolha';

  @override
  String get profGuideDataSummary =>
      'O que o Mettafy guarda, por quanto tempo e como levar tudo com você.';

  @override
  String get profGuideDataBody1 =>
      'Cada uso dos seus dados tem seu próprio consentimento, e você pode desativar qualquer um que seja opcional.';

  @override
  String get profGuideDataBody2 =>
      'Exporte uma cópia ou peça a exclusão em Configurações, Privacidade e dados.';

  @override
  String get profFaqTherapyQ => 'O Mettafy substitui a terapia?';

  @override
  String get profFaqTherapyA =>
      'Não. O Mettafy apoia seu bem-estar no dia a dia e ajuda você a chegar a profissionais qualificados. Ele não diagnostica nem trata.';

  @override
  String get profFaqClinicianQ => 'A companhia de IA é profissional de saúde?';

  @override
  String get profFaqClinicianA =>
      'Não. A companhia é uma IA. Pode ajudar você a refletir e encontrar atividades, e vai indicar pessoas quando isso puder ajudar.';

  @override
  String get profFaqWatchQ => 'Alguém acompanha minhas conversas?';

  @override
  String get profFaqWatchA =>
      'Ninguém monitora suas conversas em tempo real. O Mettafy não é um serviço de emergência. Se você precisar de ajuda urgente, use Ajuda agora.';

  @override
  String get profFaqResultsQ => 'Quem pode ver meus resultados?';

  @override
  String get profFaqResultsA =>
      'Só você, a menos que escolha compartilhá-los com um profissional para uma consulta agendada. Você pode parar de compartilhar a qualquer momento.';

  @override
  String get profFaqCrisisQ => 'O apoio em crise faz parte do Pro?';

  @override
  String get profFaqCrisisA =>
      'Não. Ajuda agora, linhas de crise e exercícios para voltar ao presente são gratuitos para todos, sempre.';

  @override
  String get profFaqDeleteQ => 'Como apago meus dados?';

  @override
  String get profFaqDeleteA =>
      'Vá em Configurações, Privacidade e dados. Gravações, conversas e resultados podem ser apagados em um passo cada, ou você pode apagar sua conta inteira.';

  @override
  String get profProfileTitle => 'Perfil';

  @override
  String get profSettingsTitle => 'Configurações';

  @override
  String get profDisclaimer =>
      'O Mettafy apoia o bem-estar. Ele não faz diagnósticos.';

  @override
  String get profResourcesTitle => 'Recursos';

  @override
  String get profResourcesSubtitle =>
      'Guias, respostas e pessoas para quem ligar.';

  @override
  String get profGuidesHeader => 'Guias';

  @override
  String get profCommonQuestions => 'Perguntas frequentes';

  @override
  String profAccountCardLabel(String name) {
    return 'Conta, $name';
  }

  @override
  String get profGroupAccount => 'Conta';

  @override
  String get profPlanProSubtitle =>
      'Mettafy Pro. Ajuda agora é sempre gratuita';

  @override
  String get profPlanFreeSubtitle =>
      'Plano gratuito. Ajuda agora é sempre gratuita';

  @override
  String get profGroupPrivacy => 'Privacidade';

  @override
  String get profGroupPreferences => 'Preferências';

  @override
  String get profAppearance => 'Aparência';

  @override
  String get profGroupSupport => 'Suporte';

  @override
  String get profHelpNow => 'Ajuda agora';

  @override
  String get profHelpNowSubtitle =>
      'Linhas de crise e exercícios para voltar ao presente. Sempre gratuito.';

  @override
  String get profSecAccount => 'Conta';

  @override
  String get profSecAccountSub => 'Nome, e-mail, login e dispositivos';

  @override
  String get profSecAccountIntro =>
      'Os dados que identificam você e os dispositivos conectados.';

  @override
  String get profSecNotifications => 'Notificações';

  @override
  String get profSecNotificationsSub =>
      'Lembretes, horário de silêncio, pausar tudo';

  @override
  String get profSecNotificationsIntro =>
      'Escolha quando o Mettafy pode lembrar você. As notificações nunca mostram resultados, nomes de profissionais ou texto de conversas na tela de bloqueio.';

  @override
  String get profSecPrivacy => 'Privacidade e dados';

  @override
  String get profSecPrivacySub => 'Acesso, exportação, exclusão e retenção';

  @override
  String get profSecPrivacyIntro =>
      'Seus dados são seus. Veja o que está guardado, faça uma cópia ou peça para apagarmos.';

  @override
  String get profSecConsents => 'Consentimentos';

  @override
  String get profSecConsentsSub =>
      'Com o que você concordou, quando e como mudar';

  @override
  String get profSecConsentsIntro =>
      'Cada uso dos seus dados tem seu próprio consentimento. Os opcionais podem ser desativados a qualquer momento, e toda mudança é registrada.';

  @override
  String get profSecAccessibility => 'Acessibilidade';

  @override
  String get profSecAccessibilitySub =>
      'Tamanho do texto, movimento, legendas, contraste';

  @override
  String get profSecAccessibilityIntro =>
      'Deixe o Mettafy mais fácil de ler, ouvir e usar. As configurações do seu dispositivo também são sempre respeitadas.';

  @override
  String get profSecSubscription => 'Assinatura';

  @override
  String get profSecSubscriptionSub =>
      'Seu plano. Ajuda agora é sempre gratuita';

  @override
  String get profSecSubscriptionIntro =>
      'Escolha o plano que combina com você. O apoio de segurança nunca faz parte de um plano.';

  @override
  String get profSecLanguage => 'Idioma';

  @override
  String get profSecLanguageSub => 'O idioma em que o Mettafy fala';

  @override
  String get profSecLanguageIntro =>
      'O conteúdo ainda não traduzido aparece em inglês.';

  @override
  String get profSecAppearance => 'Aparência';

  @override
  String get profSecAppearanceSub => 'Claro, escuro ou igual ao dispositivo';

  @override
  String get profSecAppearanceIntro =>
      'O escuro é um tema completo, não uma inversão de cores.';

  @override
  String get profSecHelp => 'Ajuda e informações legais';

  @override
  String get profSecHelpSub => 'Suporte, termos e aviso de privacidade';

  @override
  String get profSecHelpIntro =>
      'Respostas, pessoas com quem conversar e os documentos que regem o Mettafy.';

  @override
  String get profSaveIdle => 'Salvo na sua conta, em todos os dispositivos.';

  @override
  String get profSaveSaving => 'Salvando…';

  @override
  String get profSaveSaved => 'Salvo na sua conta.';

  @override
  String get profSaveFailed =>
      'Ainda não foi salvo na sua conta. Continua valendo neste dispositivo; mude de novo quando voltar a ficar online.';

  @override
  String get profSearchGuides => 'Buscar guias';

  @override
  String get profA11yTextSize => 'Tamanho do texto';

  @override
  String profPercent(int percent) {
    return '$percent%';
  }

  @override
  String profPercentSpoken(int percent) {
    return '$percent por cento';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent%. O tamanho de texto do seu dispositivo é somado a este.';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent% · padrão. O tamanho de texto do seu dispositivo é somado a este.';
  }

  @override
  String get profA11yMotion => 'Movimento';

  @override
  String get profA11yReduceMotion => 'Reduzir movimento';

  @override
  String get profA11yReduceMotionSystem =>
      'Ativado nas configurações do seu dispositivo, então o Mettafy já fica sem animações.';

  @override
  String get profA11yReduceMotionBody =>
      'Para as animações em loop e troca os deslizamentos por transições suaves.';

  @override
  String get profA11yBreathCount => 'Contar respirações na tela';

  @override
  String get profA11yBreathCountBody =>
      'Uma contagem visual junto ao círculo de respiração.';

  @override
  String get profA11yHearing => 'Audição';

  @override
  String get profA11yCaptions => 'Legendas ativadas por padrão';

  @override
  String get profA11yCaptionsBody =>
      'Em toda sessão de vídeo e gravação de consulta.';

  @override
  String get profA11yTranscripts => 'Mostrar transcrições';

  @override
  String get profA11yTranscriptsBody =>
      'Uma transcrição para ler embaixo de cada sessão de áudio.';

  @override
  String get profA11ySeeing => 'Visão e toque';

  @override
  String get profA11yContrast => 'Alto contraste';

  @override
  String get profA11yContrastBody =>
      'Bordas e texto mais fortes. A cor nunca transmite significado sozinha.';

  @override
  String get profA11yHaptics => 'Vibração';

  @override
  String get profA11yHapticsBody =>
      'Vibração suave para sinais de respiração e confirmações.';

  @override
  String get profA11yScreenReaders =>
      'O Mettafy funciona com TalkBack, VoiceOver e navegação por teclado. Todo controle tem um rótulo e um contorno de foco visível.';

  @override
  String profA11yPreviewLabel(int percent) {
    return 'Prévia em $percent por cento';
  }

  @override
  String get profA11yPreview => 'PRÉVIA';

  @override
  String get profA11yPreviewTitle => 'Noites mais tranquilas';

  @override
  String get profA11yPreviewBody =>
      'Você fez check-in em 5 dos últimos 7 dias, e está levando menos tempo para relaxar.';

  @override
  String get profErrorGeneric => 'Algo deu errado. Tente de novo.';

  @override
  String get profYourDetails => 'Seus dados';

  @override
  String get profChangePassword => 'Mudar senha';

  @override
  String get profTwoStepSetupTitle => 'Configurar verificação em duas etapas';

  @override
  String get profNameRequired => 'Diga como devemos chamar você';

  @override
  String get profDetailsSaved => 'Dados salvos';

  @override
  String get profCallYouLabel => 'Como devemos chamar você?';

  @override
  String get profFullName => 'Nome completo';

  @override
  String get profFullNameHelper =>
      'Mostrado ao profissional com quem você agendar.';

  @override
  String get profChangeEmailNote =>
      'Para mudar seu e-mail, entre em contato com o suporte.';

  @override
  String get profSave => 'Salvar';

  @override
  String get profCurrentPasswordRequired => 'Digite sua senha atual';

  @override
  String get profPasswordRule =>
      'Pelo menos 12 caracteres. Uma frase curta funciona bem.';

  @override
  String get profPasswordsDiffer => 'As duas novas senhas são diferentes';

  @override
  String get profPasswordChanged => 'Senha alterada';

  @override
  String get profCurrentPassword => 'Senha atual';

  @override
  String get profNewPassword => 'Nova senha';

  @override
  String get profNewPasswordAgain => 'Repita a nova senha';

  @override
  String get profCodeRequired => 'Digite o código de 6 dígitos';

  @override
  String get profTwoStepOn => 'A verificação em duas etapas está ativada';

  @override
  String get profTwoStepLoadError => 'Não conseguimos iniciar a configuração';

  @override
  String get profTwoStepStep1 =>
      '1. Num app autenticador (como o Google Authenticator ou o Microsoft Authenticator), adicione uma conta e escolha digitar uma chave de configuração.';

  @override
  String get profSetupKeyCaption => 'Chave de configuração · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return 'Chave de configuração $key';
  }

  @override
  String get profCopySetupKey => 'Copiar chave de configuração';

  @override
  String get profKeyCopied => 'Chave copiada';

  @override
  String get profTwoStepTimeBased =>
      'Escolha “baseada em tempo”, se for perguntado. Mantenha esta chave em sigilo.';

  @override
  String get profTwoStepStep2 =>
      '2. Digite o código de 6 dígitos que o app mostra.';

  @override
  String get profCode => 'Código';

  @override
  String get profChecking => 'Verificando…';

  @override
  String get profTurnOn => 'Ativar';

  @override
  String get profConsentsLoadError =>
      'Não conseguimos carregar seus consentimentos';

  @override
  String get profCheckConnection => 'Verifique sua conexão e tente de novo.';

  @override
  String get profConsentsIntro =>
      'Desativar um consentimento interrompe esse uso daqui em diante. Isso não apaga o que já está guardado; você pode fazer isso em Privacidade e dados.';

  @override
  String get profAuditTrail => 'Histórico de registros';

  @override
  String get profAuditTrailBody =>
      'Todas as escolhas que você fez, das mais recentes para as mais antigas.';

  @override
  String get profShowFewer => 'Mostrar menos';

  @override
  String profShowAllChanges(int count) {
    return 'Mostrar todas as $count alterações';
  }

  @override
  String get profConsentOffPersonalisation =>
      'As sugestões e rotinas vão parar de se adaptar a você, e as tendências param de ser atualizadas. Sua rotina continua como está.';

  @override
  String profConsentOffClinical(String pro) {
    return '$pro não vai mais ver nada do que você compartilhou. Sua consulta continua agendada.';
  }

  @override
  String get profConsentOffAi =>
      'A companhia vai parar de ler seus resultados e check-ins. Ainda pode conversar com você de forma geral.';

  @override
  String get profConsentOffAudio =>
      'Os check-ins por voz ficarão indisponíveis. Você sempre pode digitar.';

  @override
  String get profConsentOffVideo =>
      'Os check-ins por vídeo ficarão indisponíveis. Nada mais muda.';

  @override
  String get profConsentOffReminders =>
      'O Mettafy vai parar de enviar lembretes. As confirmações de agendamento continuam chegando por e-mail.';

  @override
  String get profConsentOffImprovement =>
      'Seus dados desidentificados não serão mais usados para pesquisa nem para melhorar o Mettafy.';

  @override
  String profConsentTurnOffTitle(String consent) {
    return 'Desativar “$consent”?';
  }

  @override
  String get profTurnOff => 'Desativar';

  @override
  String get profKeepOn => 'Manter ativado';

  @override
  String profConsentTurnedOnToast(String consent) {
    return 'Ativado: $consent. Registrado no seu histórico.';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return 'Desativado: $consent. Registrado no seu histórico.';
  }

  @override
  String get profRequired => 'Obrigatório';

  @override
  String get profStatusOn => 'Ativado';

  @override
  String get profStatusOff => 'Desativado';

  @override
  String profStatusOnSince(String stamp, String via) {
    return 'Ativado desde $stamp · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return 'Desativado desde $stamp · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return 'Ocultar histórico de “$consent”';
  }

  @override
  String profShowHistoryOf(String consent) {
    return 'Mostrar histórico de “$consent”';
  }

  @override
  String get profHistory => 'Histórico';

  @override
  String get profConsentRequiredNote =>
      'Necessário enquanto você tiver uma conta. Para retirá-lo, apague sua conta em Privacidade e dados.';

  @override
  String get profTurnedOn => 'Ativado';

  @override
  String get profTurnedOff => 'Desativado';

  @override
  String profConsentTurnedOn(String consent) {
    return 'Ativado: $consent';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return 'Desativado: $consent';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => 'Pausar todos os lembretes';

  @override
  String get profPauseAllOn =>
      'Pausados até você reativá-los. As confirmações de agendamento continuam chegando por e-mail.';

  @override
  String get profPauseAllOff =>
      'Dê uma pausa de todos os lembretes. Nada se perde.';

  @override
  String get profRoutineReminders => 'Lembretes da rotina';

  @override
  String get profRoutineRemindersBody =>
      'Um lembrete suave para cada parte do seu dia.';

  @override
  String profSlotReminder(String slot) {
    return 'Lembrete: $slot';
  }

  @override
  String get profOtherNotifications => 'Outras notificações';

  @override
  String get profQuietHours => 'Horário de silêncio';

  @override
  String get profQuietHoursBody => 'Nenhum lembrete entre estes horários.';

  @override
  String get profQuietFrom => 'De';

  @override
  String get profQuietStart => 'Início do horário de silêncio';

  @override
  String get profQuietUntil => 'Até';

  @override
  String get profQuietEnd => 'Fim do horário de silêncio';

  @override
  String get profLockScreenNote =>
      'As notificações nunca mostram resultados, nomes de profissionais ou texto de conversas na tela de bloqueio.';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return 'Horário do lembrete ($slot): $time. Mudar';
  }

  @override
  String get profOwnDataTitle => 'Seus dados são seus';

  @override
  String get profOwnDataBody =>
      'Um profissional só vê seus resultados depois que você os compartilha para uma consulta agendada, e perde o acesso quando você para de compartilhar.';

  @override
  String get profRequestsLoadError =>
      'Não conseguimos carregar suas solicitações de dados';

  @override
  String get profYourData => 'Seus dados';

  @override
  String get profSeeWhatWeHold => 'Ver o que guardamos';

  @override
  String get profSeeWhatWeHoldSub => 'Todos os tipos de dados da sua conta';

  @override
  String get profManageConsents => 'Gerenciar consentimentos';

  @override
  String get profManageConsentsSub =>
      'Ative ou desative cada uso dos seus dados';

  @override
  String get profDeleteOneStep => 'Apagar em um passo';

  @override
  String get profDeleteOneStepBody =>
      'Cada um destes apaga na hora, deste dispositivo e dos nossos servidores.';

  @override
  String get profKeptRecordings => 'Gravações guardadas';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary. Os resumos dos check-ins continuam';
  }

  @override
  String get profEverySavedConversation => 'Todas as conversas salvas';

  @override
  String get profEveryResult => 'Todos os resultados';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary. As cópias compartilhadas também são retiradas';
  }

  @override
  String get profDeletionRequested => 'Exclusão solicitada';

  @override
  String get profDeleteAccountData => 'Apagar minha conta e meus dados';

  @override
  String profCancelBefore(String date) {
    return 'Cancele a qualquer momento antes de $date';
  }

  @override
  String get profDeleteAccountDataSub =>
      'Concluída 30 dias depois do pedido, a menos que você cancele';

  @override
  String get profDeleteConfirmTitle => 'Apagar sua conta e seus dados?';

  @override
  String get profDeleteConfirmBody =>
      'Vamos excluir sua conta daqui a 30 dias. Até lá, você pode entrar e cancelar. Depois disso, seus dados saem do Mettafy para um armazenamento seguro: entre com o mesmo e-mail e senha para restaurá-los ou peça para apagarmos tudo definitivamente.';

  @override
  String get profRequestDeletion => 'Solicitar exclusão';

  @override
  String get profKeepMyAccount => 'Manter minha conta';

  @override
  String get profDeletionRequestedToast =>
      'Exclusão solicitada. Entre em até 30 dias para cancelar.';

  @override
  String get profWhatWeHold => 'O que guardamos';

  @override
  String get profLoadErrorThis => 'Não conseguimos carregar isto';

  @override
  String get profWhatWeHoldNote =>
      'Exporte uma cópia para ver o conteúdo. Nada aqui é usado para treinar modelos de IA.';

  @override
  String get profYourExport => 'Sua exportação';

  @override
  String profExportCopied(int kb) {
    return 'Uma cópia dos seus dados (JSON, $kb KB) está na sua área de transferência. Cole num arquivo para guardá-la.';
  }

  @override
  String get profNotIncludedYet => 'Ainda não incluído';

  @override
  String get profDone => 'Pronto';

  @override
  String get profExportCopy => 'Exportar uma cópia';

  @override
  String get profExportCopySub => 'Um arquivo com tudo da sua conta';

  @override
  String get profExportRequested => 'Exportação solicitada';

  @override
  String get profExportPreparing => 'Preparando sua exportação';

  @override
  String profExportPreparingSub(String date) {
    return 'Solicitada em $date. Toque para ver se está pronta.';
  }

  @override
  String get profCancel => 'Cancelar';

  @override
  String get profCancelExport => 'Cancelar exportação';

  @override
  String get profExportCancelled => 'Exportação cancelada';

  @override
  String get profExportReady => 'Sua exportação está pronta';

  @override
  String get profExportAvailable7 => 'Disponível por 7 dias';

  @override
  String profExportAvailableUntil(String date) {
    return 'Disponível até $date';
  }

  @override
  String get profRemove => 'Remover';

  @override
  String get profRemoveExport => 'Remover esta exportação';

  @override
  String get profExportRemoved => 'Exportação removida';

  @override
  String get profDownload => 'Baixar';

  @override
  String profDeleteWhatTitle(String what) {
    return 'Apagar: $what?';
  }

  @override
  String get profDeleteWhatBody =>
      'Isso não pode ser desfeito. Todo o resto continua como está.';

  @override
  String get profDelete => 'Apagar';

  @override
  String profDeletedToast(String what) {
    return 'Apagado: $what';
  }

  @override
  String get profDeleting => 'Apagando…';

  @override
  String profDeleteWhatLabel(String what) {
    return 'Apagar: $what';
  }

  @override
  String get profDeletionCancelled => 'Exclusão cancelada. Nada foi removido.';

  @override
  String profDeletionPendingTitle(String date) {
    return 'Sua conta será apagada em $date';
  }

  @override
  String get profDeletionPendingBody =>
      'Até lá, tudo funciona normalmente. Cancele se mudar de ideia.';

  @override
  String get profCancelDeletion => 'Cancelar pedido de exclusão';

  @override
  String get profRetentionTitle => 'Por quanto tempo guardamos as coisas';

  @override
  String get profWhoSeesTitle => 'Quem pode ver o quê';

  @override
  String profSees(String what) {
    return 'Vê: $what';
  }

  @override
  String profNever(String what) {
    return 'Nunca: $what';
  }

  @override
  String get profNoGrants =>
      'No momento, nenhum profissional pode ver nada seu.';

  @override
  String get profGrantPaused =>
      'Pausado. O compartilhamento com profissionais está desativado em Consentimentos';

  @override
  String profGrantSees(String categories) {
    return 'Vê $categories';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return 'Vê $categories · até $date';
  }

  @override
  String get profGrantsError =>
      'Não foi possível verificar quem tem acesso. Tentar de novo';

  @override
  String get profFreePlan => 'Plano gratuito';

  @override
  String profSince(String date) {
    return 'Desde $date';
  }

  @override
  String get profEditProfile => 'Editar perfil';

  @override
  String get profPrivacyButton => 'Privacidade';

  @override
  String get profYourGoals => 'Suas metas';

  @override
  String get profEdit => 'Editar';

  @override
  String get profGoalsBody => 'Elas moldam sua rotina e suas sugestões.';

  @override
  String get profGoalsEmpty =>
      'Nenhuma meta escolhida. As sugestões continuam gerais até você escolher uma.';

  @override
  String get profGoalsSheetTitle => 'Do que você gostaria de ter mais?';

  @override
  String get profGoalsSheetBody =>
      'Escolha quantas quiser. Isso molda sua rotina.';

  @override
  String get profYourCare => 'Seu cuidado';

  @override
  String get profAppointments => 'Consultas';

  @override
  String get profNothingBooked => 'Nada agendado';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day, $time com $name';
  }

  @override
  String get profCarePlan => 'Plano de cuidado';

  @override
  String get profCarePlanNone =>
      'Seu profissional pode compartilhar um depois de uma consulta';

  @override
  String profSharedBy(String name) {
    return 'Compartilhado por $name';
  }

  @override
  String get profFindProfessional => 'Encontrar um profissional';

  @override
  String get profFindProfessionalSub =>
      'Psiquiatras, psicólogos e conselheiros';

  @override
  String get profMore => 'Mais';

  @override
  String get profResourcesLinkSub => 'Guias, perguntas e linhas de crise';

  @override
  String get profSettingsLinkSub =>
      'Conta, privacidade, notificações, acessibilidade';

  @override
  String get profSignOut => 'Sair';

  @override
  String get profSignOutTitle => 'Sair do Mettafy?';

  @override
  String get profSignOutBody =>
      'Tudo continua salvo na sua conta. Ajuda agora funciona sem login.';

  @override
  String get profNeedHelpNow => 'Precisa de ajuda agora?';

  @override
  String get profFreeOnEveryPlan => 'Gratuito em todos os planos, sempre.';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return 'Ligar para $name, $number';
  }

  @override
  String get profOpenHelpNow => 'Abrir Ajuda agora';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title. Leitura de $minutes minutos.';
  }

  @override
  String profMinRead(int minutes) {
    return '$minutes min de leitura';
  }

  @override
  String get profNotMedicalAdvice =>
      'Informação geral, não é aconselhamento médico.';

  @override
  String get profClose => 'Fechar';

  @override
  String get profNoGuidesTitle => 'Nenhum guia corresponde a isso';

  @override
  String get profNoGuidesBody =>
      'Tente outra palavra ou outro tema. Ajuda agora está sempre a um toque.';

  @override
  String get profClearSearch => 'Limpar busca';

  @override
  String get profCancelProTitle => 'Cancelar o Mettafy Pro?';

  @override
  String get profCancelProNoRenew => 'Seu plano não será renovado.';

  @override
  String profCancelProBody(String date) {
    return 'O Pro continua ativo até $date, e depois sua conta passa para o plano gratuito. Nada é apagado, e a ajuda em crise continua gratuita.';
  }

  @override
  String get profKeepPro => 'Manter o Pro';

  @override
  String get profCancelPro => 'Cancelar o Pro';

  @override
  String get profProCancelled => 'Pro cancelado';

  @override
  String profProCancelledUntil(String date) {
    return 'Pro cancelado. Ele continua ativo até $date.';
  }

  @override
  String get profCrisisFreeTitle => 'A ajuda em crise é sempre gratuita';

  @override
  String get profCrisisFreeBody =>
      'Ajuda agora, linhas de crise e exercícios para voltar ao presente nunca precisam de assinatura, em qualquer plano, com ou sem login. Check-ins, suas consultas e exportar ou apagar seus dados também nunca dependem do Pro.';

  @override
  String profYearlySave(int percent) {
    return 'Anual · economize $percent%';
  }

  @override
  String get profYearly => 'Anual';

  @override
  String get profMonthly => 'Mensal';

  @override
  String get profPlanFree => 'Gratuito';

  @override
  String get profPerAlways => 'sempre';

  @override
  String get profPerYear => 'por ano';

  @override
  String get profPerMonth => 'por mês';

  @override
  String profAboutPerMonth(String amount) {
    return 'Cerca de $amount por mês';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return 'Você economiza $amount em comparação com o mensal';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return 'Você economiza $amount em comparação com 12 × $monthly';
  }

  @override
  String get profPrepaidNote => 'Pré-pago: não é renovado automaticamente.';

  @override
  String get profPaymentsUnavailable =>
      'Os pagamentos não estão disponíveis agora.';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meses',
      one: '1 mês',
    );
    return 'Adicionar $_temp0';
  }

  @override
  String get profGetProYearly => 'Assinar o Pro anual';

  @override
  String get profGetProMonthly => 'Assinar o Pro mensal';

  @override
  String get profConsultSeparate => 'As consultas são cobradas à parte';

  @override
  String profConsultSubPro(String percent) {
    return 'Pagas por agendamento. O Pro dá $percent% de desconto; o profissional continua recebendo o valor integral.';
  }

  @override
  String profConsultSubFree(String percent) {
    return 'Pagas por agendamento, em qualquer plano. O Pro dá $percent% de desconto.';
  }

  @override
  String profEndsRenewYearly(String date) {
    return 'Termina em $date · Renovar anual';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return 'Termina em $date · Renovar mensal';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return 'Seu plano termina em $date, como você escolheu.';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meses',
      one: '1 mês',
    );
    return 'Renovar adiciona $_temp0 a partir de $date e mantém $percent% de desconto nas consultas. De qualquer forma, nada do que você salvou se perde.';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return 'Renovar anual · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return 'Renovar mensal · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return 'Cancelado. O Pro continua ativo até $date, e depois sua conta passa para o plano gratuito.';
  }

  @override
  String profPaidUntilYearly(String date) {
    return 'Pago até $date (plano anual). Não é renovado automaticamente; adicione tempo quando quiser.';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return 'Pago até $date (plano mensal). Não é renovado automaticamente; adicione tempo quando quiser.';
  }

  @override
  String get profBillingHistory => 'Histórico de cobranças';

  @override
  String get profNoPayments =>
      'Nenhum pagamento ainda. Os recibos do Pro e das consultas aparecem aqui.';

  @override
  String profReceipt(String id) {
    return 'Recibo $id';
  }

  @override
  String get profDemoNoMoney => 'demonstração, nenhum dinheiro movimentado';

  @override
  String get profStatusPaid => 'Pago';

  @override
  String get profStatusRefunded => 'Reembolsado';

  @override
  String get profStatusFailed => 'Falhou';

  @override
  String get profStatusPending => 'Em confirmação';

  @override
  String get profYourPlan => 'Seu plano';

  @override
  String get profMoreSupport => 'Mais apoio';

  @override
  String get profProfileWebSubtitle =>
      'Seus dados, suas metas e tudo sobre o seu cuidado.';

  @override
  String get profResourcesWebSubtitle =>
      'Guias revisados por profissionais de saúde, respostas a perguntas frequentes e pessoas para quem ligar.';

  @override
  String get profHelpNowAlwaysFree => 'Ajuda agora, sempre gratuita';

  @override
  String get profSettingsWebSubtitle =>
      'Sua conta, sua privacidade e como o Mettafy funciona para você.';

  @override
  String get profDetailName => 'Nome';

  @override
  String get profDetailEmail => 'E-mail';

  @override
  String get profDetailPhone => 'Telefone';

  @override
  String get profDetailAge => 'Idade';

  @override
  String get profNotAdded => 'Não adicionado';

  @override
  String get profAgeConfirmed => 'Maior de 18 anos (confirmado)';

  @override
  String get profAgeNotConfirmed => 'Não confirmada';

  @override
  String get profMemberSince => 'No Mettafy desde';

  @override
  String get profSignInSecurity => 'Login e segurança';

  @override
  String get profTwoStep => 'Verificação em duas etapas';

  @override
  String get profTwoStepOnBody =>
      'Ativada. Pedimos um código do seu app autenticador quando você entra.';

  @override
  String get profTwoStepOffBody =>
      'Pedir um código de um app autenticador quando você entra.';

  @override
  String get profTwoStepOffToast =>
      'Para desativar a verificação em duas etapas, entre em contato com o suporte. Ela deixa sua conta mais segura.';

  @override
  String get profAppLock => 'Bloquear após inatividade';

  @override
  String get profAppLockBody =>
      'Pedir sua digital ou PIN depois de 5 minutos fora do app.';

  @override
  String get profBlurPreview => 'Ocultar no alternador de apps';

  @override
  String get profBlurPreviewBody =>
      'Desfocar o Mettafy quando você alterna entre apps.';

  @override
  String get profSignedInDevices => 'Dispositivos conectados';

  @override
  String get profThisDevice => 'Este dispositivo';

  @override
  String get profDeleteAccount => 'Apagar conta';

  @override
  String get profDeleteAccountSub =>
      'Solicitar a exclusão da sua conta e dos seus dados';

  @override
  String get profThemeLight => 'Claro';

  @override
  String get profThemeLightBody => 'Superfícies claras, para o dia';

  @override
  String get profThemeDark => 'Escuro';

  @override
  String get profThemeDarkBody =>
      'Superfícies escuras em camadas, mais confortáveis à noite';

  @override
  String get profThemeMatchDevice => 'Igual ao dispositivo';

  @override
  String get profThemeMatchDeviceBody =>
      'Segue a configuração do seu celular ou computador';

  @override
  String get profThemeSystem => 'Sistema';

  @override
  String profOpensHere(String what) {
    return '$what abre aqui';
  }

  @override
  String get profGuidesAndQuestions => 'Guias e perguntas';

  @override
  String get profGuidesAndQuestionsSub =>
      'Artigos, respostas e recursos para crises';

  @override
  String get profContactSupport => 'Falar com o suporte';

  @override
  String get profContactSupportSub => 'Costumamos responder em até um dia útil';

  @override
  String get profReportProblem => 'Relatar um problema';

  @override
  String get profLegal => 'Informações legais';

  @override
  String get profTerms => 'Termos de uso';

  @override
  String get profPrivacyNotice => 'Aviso de privacidade';

  @override
  String get profClinicalSafety => 'Declaração de segurança clínica';

  @override
  String get profLicences => 'Licenças de código aberto';

  @override
  String profVersion(String version) {
    return 'Versão $version';
  }

  @override
  String get safetyEmergencyServicesName => 'Serviços de emergência';

  @override
  String get safetyEmergencyServicesDetail =>
      'Se você está em perigo agora, ou pode agir sobre pensamentos de se machucar.';

  @override
  String get safetyCrisisLineDetail =>
      'Apoio gratuito e confidencial de conselheiros treinados, mantido pelo Governo da Índia. Fale no seu próprio idioma.';

  @override
  String safetyCallNumber(String number) {
    return 'Ligar para $number';
  }

  @override
  String get safetyTrustedMessage =>
      'Não estou bem agora e queria companhia. Você pode me ligar ou vir até aqui?';

  @override
  String get safetyCrisisTitle => 'Você não está só';

  @override
  String get safetyCrisisIntro =>
      'Se as coisas parecem demais agora, procure uma pessoa. Você não precisa das palavras certas e não precisa explicar tudo.';

  @override
  String get safetyCrisisHeader => 'Ajuda agora';

  @override
  String get safetyCrisisClose => 'Fechar Ajuda agora';

  @override
  String safetyNumberSemantics(String digits) {
    return 'Número $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action, $name';
  }

  @override
  String get safetyTrustedTitle => 'Fale com alguém de confiança';

  @override
  String get safetyTrustedBody =>
      'Um amigo, alguém da família, um vizinho ou um colega. Peça para a pessoa ligar para você ou ficar com você por um tempo.';

  @override
  String get safetyTrustedEyebrow => 'VOCÊ PODE ENVIAR';

  @override
  String safetyQuoted(String text) {
    return '“$text”';
  }

  @override
  String get safetyTrustedCopy => 'Copiar esta mensagem';

  @override
  String get safetyTrustedCopied =>
      'Mensagem copiada. Cole em qualquer conversa.';

  @override
  String get safetyGroundTitle => 'Volte ao presente por um momento';

  @override
  String get safetyGroundBody =>
      'Cinco coisas que você vê, quatro que você ouve, três que você pode tocar. 3 min, de olhos abertos.';

  @override
  String get safetyGroundSemantics =>
      'Volte ao presente por um momento. Cinco sentidos, 3 minutos.';

  @override
  String get safetyNoteFree =>
      'Ajuda agora é gratuita para todos, em todos os planos. Nunca precisa de assinatura.';

  @override
  String get safetyNoteNotEmergency =>
      'O Mettafy não é um serviço de emergência e não monitora conversas. Fora da Índia, ligue para o número de emergência local.';

  @override
  String get wellTagBeginner => 'Iniciante';

  @override
  String get wellTagGentle => 'Suave';

  @override
  String get wellTagChair => 'Cadeira';

  @override
  String get wellTagRestorative => 'Restaurativo';

  @override
  String get wellTagMobility => 'Mobilidade';

  @override
  String get wellTagMorning => 'Manhã';

  @override
  String get wellTagEvening => 'Noite';

  @override
  String get wellCatYoga => 'Yoga';

  @override
  String get wellCatMeditation => 'Meditação';

  @override
  String get wellCatBreathing => 'Respiração';

  @override
  String wellStageOwnPace(String step) {
    return '$step. Vá no seu ritmo.';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return '$inhale s inspirando · $exhale s expirando';
  }

  @override
  String get wellNeedsYoga =>
      'Um tapete ou uma cadeira firme, e espaço para esticar os braços.';

  @override
  String get wellNeedsMeditation =>
      'Um lugar onde você possa se sentar ou deitar com conforto. Fones de ouvido ajudam.';

  @override
  String get wellNeedsBreathing =>
      'Nada. Sente-se ou fique de pé como for mais confortável.';

  @override
  String get wellNeedsReflection =>
      'Algo para escrever, ou só os seus pensamentos.';

  @override
  String get wellNeedsOther =>
      'Nada especial. Adapte ao seu espaço e à sua energia.';

  @override
  String get wellSafetyYoga =>
      'Mova-se dentro de uma amplitude confortável. Se algo doer, alivie ou pule essa postura.';

  @override
  String get wellSafetyBreathing =>
      'Mantenha a respiração suave e nunca a prenda. Se sentir tontura, vertigem ou mais ansiedade, pare e respire normalmente.';

  @override
  String get wellSafetyMeditation =>
      'Você pode manter os olhos abertos, se mexer ou parar a qualquer momento. Se voltar a atenção para dentro for desconfortável, experimente uma opção de olhos abertos.';

  @override
  String get wellSafetySleep =>
      'Se a dificuldade para dormir durar semanas ou afetar seus dias, vale a pena conversar com um profissional.';

  @override
  String get wellSafetyOther =>
      'Adapte tudo ao que seu corpo e sua energia permitem hoje.';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf Esta prática apoia o bem-estar geral e não é um tratamento.';
  }

  @override
  String get wellPracticeFallback => 'Prática';

  @override
  String get wellOfflineNotSaved =>
      'Você está offline. Essa alteração não foi salva.';

  @override
  String get wellDurationAny => 'Qualquer duração';

  @override
  String get wellDurationShort => 'Menos de 5 min';

  @override
  String get wellDurationMedium => '5 a 15 min';

  @override
  String get wellDurationLong => 'Mais de 15 min';

  @override
  String get wellFormatAny => 'Qualquer formato';

  @override
  String get wellFormatVideo => 'Vídeo';

  @override
  String get wellFormatAudio => 'Áudio';

  @override
  String get wellFormatGuided => 'Guiado';

  @override
  String get wellFormatRead => 'Para ler';

  @override
  String get wellFeedbackHelpful => 'Ajudou';

  @override
  String get wellFeedbackNotHelpful => 'Não ajudou';

  @override
  String get wellFeedbackUncomfortable => 'Desconfortável';

  @override
  String get wellFeedbackWorse => 'Me fez sentir pior';

  @override
  String get wellSleepRestless => 'Agitado';

  @override
  String get wellSleepOkay => 'Ok';

  @override
  String get wellSleepRested => 'Reparador';

  @override
  String get wellBreathingTitle => 'Respiração';

  @override
  String get wellForSleep => 'Para dormir';

  @override
  String get wellDayFeelsHeavy => 'Quando o dia pesa';

  @override
  String get wellDayFeelsHeavySub =>
      'Ferramentas curtas para o estresse, a maioria de olhos abertos.';

  @override
  String get wellSleepStressTitle => 'Sono e estresse';

  @override
  String get wellSleepSettings => 'Configurações de sono';

  @override
  String get wellBack => 'Voltar';

  @override
  String get wellOtherWays => 'Outras formas de praticar';

  @override
  String get wellPreferDifferent => 'Prefere algo diferente?';

  @override
  String get wellNotToday => 'Hoje não?';

  @override
  String get wellStartSession => 'Iniciar sessão';

  @override
  String get wellExploreTitle => 'Explorar';

  @override
  String get wellSavedSessions => 'Sessões salvas';

  @override
  String get wellSearchHint => 'Buscar yoga, respiração, sono';

  @override
  String get wellSearching => 'Buscando…';

  @override
  String get wellNoSessionsFound => 'Nenhuma sessão encontrada';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessões',
      one: '1 sessão',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return 'Nada corresponde a “$query”';
  }

  @override
  String get wellNothingMatchesBody =>
      'Tente uma palavra mais curta ou navegue pela biblioteca por categoria.';

  @override
  String get wellOpenLibrary => 'Abrir a biblioteca';

  @override
  String get wellLoadPracticesFailed => 'Não conseguimos carregar as práticas';

  @override
  String wellNothingTagged(String tag) {
    return 'Nada com a tag “$tag” no momento';
  }

  @override
  String get wellNothingTaggedBody =>
      'Tente outra tag ou navegue pela biblioteca completa.';

  @override
  String get wellBrowseLibrary => 'Ver a biblioteca completa';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return 'Rotina de hoje, $done de $total feitas';
  }

  @override
  String get wellTodaysRoutine => 'Rotina de hoje';

  @override
  String wellDoneOf(int done, int total) {
    return '$done de $total feitas';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return '$done de $total feitas · faltam cerca de $minutes min';
  }

  @override
  String get wellLibraryTitle => 'Yoga e meditação';

  @override
  String get wellSearchLibrary => 'Buscar na biblioteca';

  @override
  String get wellFilters => 'Filtros';

  @override
  String wellFiltersCount(int count) {
    return 'Filtros · $count';
  }

  @override
  String get wellChairFriendly => 'Dá para fazer na cadeira';

  @override
  String get wellEyesOpen => 'Olhos abertos';

  @override
  String get wellLoadLibraryFailed => 'Não conseguimos carregar a biblioteca';

  @override
  String get wellEditRoutine => 'Editar rotina';

  @override
  String get wellDone => 'Pronto';

  @override
  String get wellEditRoutineIntro =>
      'Escolha o que combina com cada parte do dia. Tudo bem deixar um horário livre.';

  @override
  String get wellSaveRoutine => 'Salvar rotina';

  @override
  String get wellNothingPlanned => 'Nada planejado hoje';

  @override
  String get wellNothingPlannedBody =>
      'Um dia livre está ótimo. Adicione algo pequeno, se quiser.';

  @override
  String get wellPlanSomething => 'Planejar algo';

  @override
  String get wellNotTodaySwapSkip => 'Hoje não? Troque ou pule';

  @override
  String get wellMyWellness => 'Meu bem-estar';

  @override
  String get wellBreathingSubtitle =>
      'Ritmos curtos e suaves que você pode mudar a qualquer momento. Nada para prender, nada para acertar.';

  @override
  String get wellExercises => 'Exercícios';

  @override
  String get wellSleepStressSubtitle =>
      'Um momento tranquilo para relaxar, um olhar sobre sua semana e ferramentas curtas para os momentos mais pesados.';

  @override
  String get wellWindDownTime => 'Hora de relaxar';

  @override
  String get wellExploreWebSubtitle =>
      'Seu plano para hoje e práticas para explorar quando quiser.';

  @override
  String get wellSaved => 'Salvas';

  @override
  String get wellExploreByNeed => 'Explore pelo que você precisa';

  @override
  String get wellSessions => 'Sessões';

  @override
  String get wellSeeAll => 'Ver tudo';

  @override
  String get wellTodaysPlan => 'Plano de hoje';

  @override
  String get wellOpenRoutine => 'Abrir rotina';

  @override
  String get wellNothingPlannedShort =>
      'Nada planejado hoje. Um dia livre está ótimo.';

  @override
  String get wellForThisEvening => 'Para esta noite';

  @override
  String get wellGentleClose => 'Um jeito suave de encerrar o dia.';

  @override
  String get wellStart => 'Começar';

  @override
  String wellStartNamed(String title) {
    return 'Começar $title';
  }

  @override
  String get wellDetails => 'Detalhes';

  @override
  String wellDetailsFor(String title) {
    return 'Detalhes de $title';
  }

  @override
  String get wellClear => 'Limpar';

  @override
  String get wellLibrary => 'Biblioteca';

  @override
  String get wellLibrarySubtitle =>
      'Para iniciantes por padrão, com versões na cadeira e de olhos abertos em toda parte.';

  @override
  String get wellEditEachPart => 'Edite cada parte do dia';

  @override
  String get wellYourDay => 'Seu dia';

  @override
  String get wellDailyRoutine => 'Rotina diária';

  @override
  String get wellDailyRoutineSubtitle =>
      'Um plano curto para hoje, feito em torno do seu tempo e da sua energia. Troque ou pule o que quiser.';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get wellYouWillNeed => 'Você vai precisar de';

  @override
  String get wellThePoses => 'As posturas';

  @override
  String get wellWhatHappens => 'O que acontece';

  @override
  String get wellComfortSafety => 'Conforto e segurança';

  @override
  String get wellRemoveFromSaved => 'Remover das salvas';

  @override
  String get wellSaveForLater => 'Salvar para depois';

  @override
  String get wellSavedForLater => 'Salva para depois';

  @override
  String get wellRemovedFromSaved => 'Removida das salvas';

  @override
  String get wellLoadPracticeFailed => 'Não conseguimos carregar esta prática';

  @override
  String get wellPracticeUnavailable => 'Esta prática não está disponível';

  @override
  String get wellPracticeUnavailableBody =>
      'Ela pode ter sido atualizada ou retirada após revisão. A biblioteca tem sessões parecidas.';

  @override
  String get wellOneMinute => 'Um minuto';

  @override
  String get wellPauseAnywhere =>
      'Uma pausa que você pode fazer em qualquer lugar';

  @override
  String get wellSixBreaths =>
      'Seis respirações lentas. De olhos abertos ou fechados, na cadeira ou de pé.';

  @override
  String get wellStartOneMinuteReset => 'Começar a pausa de um minuto';

  @override
  String wellBreathCardSemantic(String title, String pattern, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return '$title, $pattern, $_temp0';
  }

  @override
  String wellPatternMinutes(String pattern, int minutes) {
    return '$pattern · $minutes min';
  }

  @override
  String get wellGentleByDesign => 'Suave por natureza';

  @override
  String get wellGentleByDesignBody =>
      'Sem prender a respiração e nada forçado. Se sentir tontura, vertigem ou mais ansiedade, pare e respire normalmente.';

  @override
  String get wellPreferNotBreath => 'Prefere não se concentrar na respiração?';

  @override
  String get wellPreferNotBreathBody =>
      'Isso é comum. Voltar ao presente pelos sentidos mantém a atenção fora do corpo.';

  @override
  String get wellAll => 'Todas';

  @override
  String get wellLength => 'Duração';

  @override
  String get wellFormat => 'Formato';

  @override
  String get wellComfort => 'Conforto';

  @override
  String get wellChairFriendlyDesc => 'Todo movimento tem uma versão sentada.';

  @override
  String get wellEyesOpenDesc =>
      'Nada pede para você fechar os olhos ou se voltar para dentro.';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostrar $count sessões',
      one: 'Mostrar 1 sessão',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => 'Nada corresponde a esses filtros';

  @override
  String get wellNoFilterMatchesBody =>
      'Tente menos filtros ou outra palavra. A maioria das sessões tem versões na cadeira e de olhos abertos.';

  @override
  String get wellClearFilters => 'Limpar filtros';

  @override
  String get wellLoading => 'Carregando';

  @override
  String get wellOffline => 'Você está offline';

  @override
  String get wellLoadFailed => 'Não conseguimos carregar isto';

  @override
  String get wellCheckConnection => 'Verifique sua conexão e tente de novo.';

  @override
  String get wellLoadRoutineFailed =>
      'Não conseguimos carregar a rotina de hoje';

  @override
  String get wellMetaAudioTranscript => 'áudio com transcrição';

  @override
  String get wellMetaChairOption => 'opção na cadeira';

  @override
  String get wellMetaEyesOpen => 'olhos abertos';

  @override
  String get wellFormatReadShort => 'Leitura';

  @override
  String get wellBadgeChairOption => 'Opção na cadeira';

  @override
  String get wellBadgeEyesOpen => 'Olhos abertos';

  @override
  String get wellBadgeEyesOpenOption => 'Opção de olhos abertos';

  @override
  String get wellBadgeCaptions => 'Legendas';

  @override
  String get wellBadgeTranscript => 'Transcrição';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label. $caption';
  }

  @override
  String get wellTileYogaCaption => 'Movimento suave, opções na cadeira';

  @override
  String get wellTileMeditationCaption => 'Opções de olhos abertos em tudo';

  @override
  String get wellTileBreathingCaption =>
      'Ritmo suave, sem prender a respiração';

  @override
  String get wellTileSleepCaption => 'Relaxar e voltar ao presente';

  @override
  String wellSuggestedBecause(String reason) {
    return 'Sugerido porque: $reason';
  }

  @override
  String get wellFootnote =>
      'As práticas de bem-estar apoiam o bem-estar geral. Elas não tratam nenhuma condição nem substituem o cuidado profissional.';

  @override
  String get wellNothingSaved => 'Nada salvo ainda';

  @override
  String get wellNothingSavedBody =>
      'Toque no marcador de qualquer sessão para guardá-la aqui.';

  @override
  String get wellPause => 'Pausar';

  @override
  String get wellPlay => 'Reproduzir';

  @override
  String wellTimeOf(String position, String total) {
    return '$position de $total';
  }

  @override
  String get wellStopWhenever => 'Pare quando precisar';

  @override
  String get wellUnsafeHelp =>
      'Se você não se sente em segurança ou sente que é demais, pode buscar ajuda agora mesmo. É sempre gratuito.';

  @override
  String get wellStopSession => 'Parar a sessão';

  @override
  String get wellGetHelpNow => 'Buscar ajuda agora';

  @override
  String get wellClose => 'Fechar';

  @override
  String get wellOpenPracticeFailed => 'Não conseguimos abrir esta prática';

  @override
  String get wellLoadingPractice => 'Carregando a prática';

  @override
  String get wellAllDoneToday => 'Tudo feito por hoje';

  @override
  String wellMinLeftToday(int minutes) {
    return 'Faltam cerca de $minutes min hoje';
  }

  @override
  String get wellNothingElsePlanned => 'Nada mais planejado para hoje';

  @override
  String get wellMinimumDay => 'Dia de esforço mínimo';

  @override
  String get wellMinimumDayDesc =>
      'Mantém uma atividade curta. Sua semana continua intacta.';

  @override
  String get wellMinimumDayOn => 'Hoje ficou só uma atividade curta';

  @override
  String get wellMinimumDayOff => 'Seu plano completo voltou';

  @override
  String get wellMetaAudio => 'áudio';

  @override
  String wellMarkDone(String title) {
    return 'Marcar como feita: $title';
  }

  @override
  String wellMarkNotDone(String title) {
    return 'Marcar como não feita: $title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title, $meta, pulada hoje';
  }

  @override
  String get wellSkippedTomorrowFresh => 'Pulada hoje · amanhã começa do zero';

  @override
  String get wellUndo => 'Desfazer';

  @override
  String wellUndoSkip(String title) {
    return 'Desfazer pulo: $title';
  }

  @override
  String get wellReplaceOrSkip => 'Trocar ou pular';

  @override
  String get wellSwapAudioOnly => 'só áudio';

  @override
  String get wellSwapSimilar => 'efeito calmante parecido';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · $minutes min. Sem vontade hoje?';
  }

  @override
  String wellSwapFor(String title) {
    return 'Trocar por $title';
  }

  @override
  String wellSwappedFor(String title) {
    return 'Trocada por $title';
  }

  @override
  String get wellSkipForToday => 'Pular hoje';

  @override
  String get wellSkipForTodayDesc =>
      'Não há sequência para quebrar. Amanhã começa do zero.';

  @override
  String get wellSkippedToast => 'Pulada hoje. Nada se perdeu.';

  @override
  String get wellEditWholeRoutine => 'Editar a rotina inteira';

  @override
  String wellChooseFor(String slot) {
    return 'Escolher para: $slot';
  }

  @override
  String get wellLoadOptionsFailed => 'Não conseguimos carregar as opções';

  @override
  String get wellNothingSuitsSlot => 'Nada combina com este horário no momento';

  @override
  String get wellLeavingFreeFine => 'Tudo bem deixar livre.';

  @override
  String wellLeaveSlotFree(String slot) {
    return 'Deixar livre: $slot';
  }

  @override
  String get wellSlotIntentMorning =>
      'Manhã · 3 a 10 min. Um começo possível, com um pouco de movimento.';

  @override
  String get wellSlotIntentMidday =>
      'Meio-dia · 2 a 5 min. Uma pausa que cabe no trabalho.';

  @override
  String get wellSlotIntentAfternoon =>
      'Tarde · 5 a 15 min. Algo ativo ou significativo.';

  @override
  String get wellSlotIntentEvening =>
      'Noite · 5 a 15 min. Uma transição suave para encerrar o dia.';

  @override
  String get wellSlotIntentBeforeSleep =>
      'Antes de dormir · 3 a 10 min. Ajuda a manter um horário de dormir regular.';

  @override
  String wellAddSomethingFor(String slot) {
    return 'Adicionar algo para: $slot';
  }

  @override
  String get wellFreeSlotFine => 'Opcional. Tudo bem ter um horário livre.';

  @override
  String get wellChange => 'Mudar';

  @override
  String wellChangeSlotActivity(String slot) {
    return 'Mudar atividade: $slot';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return 'Remover de: $slot';
  }

  @override
  String wellSlotNowFree(String slot) {
    return 'Horário livre agora: $slot';
  }

  @override
  String get wellLighterDay => 'Um dia mais leve';

  @override
  String get wellLighterDayBody =>
      'O resto do plano de hoje está descansando, não perdido. Desative quando quiser.';

  @override
  String get wellTodayDone => 'Pronto, o dia de hoje está feito';

  @override
  String get wellRestIsPlan => 'Descansar também faz parte do plano.';

  @override
  String get wellHowPlanned => 'Como o dia de hoje foi planejado';

  @override
  String get wellHowPlannedGoals =>
      'A partir das suas metas: noites mais tranquilas e menos estresse no dia a dia.';

  @override
  String get wellHowPlannedTime =>
      'Dimensionado para o tempo que você disse ter nos dias úteis.';

  @override
  String get wellHowPlannedRatings =>
      'Moldado pelo que você avaliou como útil, com menos do que não foi.';

  @override
  String get wellHowPlannedNoStreak =>
      'Pular nunca conta contra você. Não há sequência para quebrar.';

  @override
  String get wellTonight => 'Esta noite';

  @override
  String get wellTonightWindDownOn => 'Esta noite · relaxamento ativado';

  @override
  String get wellTakeItSlowly => 'Vá com calma';

  @override
  String wellWindDownStartsAt(String time) {
    return 'O relaxamento começa às $time';
  }

  @override
  String get wellWindDownOnBody =>
      'Luzes baixas, celular em silêncio. Comece o escaneamento corporal quando quiser, ou simplesmente descanse.';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return 'Cerca de $minutes minutos, terminando com as luzes apagadas às $time.';
  }

  @override
  String get wellBeginBodyScan => 'Começar o escaneamento corporal';

  @override
  String get wellEndWindDown => 'Encerrar o relaxamento';

  @override
  String get wellStartWindDownNow => 'Começar a relaxar agora';

  @override
  String get wellWindDownChecklist => 'Checklist para relaxar';

  @override
  String get wellHowDidYouSleep => 'Como você dormiu?';

  @override
  String get wellLastNight => 'Ontem à noite';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get wellLoadSleepWeekFailed =>
      'Não conseguimos carregar sua semana de sono';

  @override
  String get wellRateFewNights =>
      'Avalie algumas noites e sua semana aparece aqui.';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return 'Sono esta semana, entre $low e $high por noite';
  }

  @override
  String wellSleepAverage(String average) {
    return 'Média desta semana: $average, com base nos seus próprios check-ins.';
  }

  @override
  String get wellSteadyBedtimeFallback =>
      'Por que um horário regular para dormir ajuda';

  @override
  String wellMinRead(int minutes) {
    return '$minutes min de leitura';
  }

  @override
  String get wellPoorSleepTitle => 'Se o sono ruim continuar';

  @override
  String get wellPoorSleepBody =>
      'Quando a dificuldade para dormir dura semanas ou afeta seus dias, um profissional pode ajudar a entender o porquê. Estas práticas apoiam uma rotina; elas não tratam insônia.';

  @override
  String get wellFindHelp => 'Buscar ajuda';

  @override
  String get wellWindDownReminder =>
      'Um lembrete suave 20 minutos antes de apagar as luzes. Ele é discreto e nunca se repete.';

  @override
  String wellStartAt(String time) {
    return 'Começar às $time';
  }

  @override
  String wellLightsOutAt(String time) {
    return 'Apagar as luzes às $time';
  }

  @override
  String get wellBreatheIn => 'Inspire';

  @override
  String get wellBreatheOut => 'Expire';

  @override
  String get wellBreatheRest => 'Pausa';

  @override
  String get wellPaused => 'Pausado';

  @override
  String get wellSlower => 'Mais devagar';

  @override
  String get wellFaster => 'Mais rápido';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return 'Seu ritmo: $inhale segundos inspirando, $exhale segundos expirando';
  }

  @override
  String get wellYourPace => 'Seu ritmo';

  @override
  String get wellResume => 'Retomar';

  @override
  String get wellFinish => 'Concluir';

  @override
  String get wellLightHeaded =>
      'Sentindo vertigem? Pare e respire normalmente.';

  @override
  String get wellTryGrounding =>
      'Experimentar voltar ao presente pelos sentidos';

  @override
  String get wellStopAndClose => 'Parar e fechar';

  @override
  String get wellSafetyInfo => 'Informações de segurança';

  @override
  String get wellBreathStopInfo =>
      'Mantenha a respiração suave e nunca a prenda. Se sentir tontura, vertigem, falta de ar, pânico ou mais angústia, pare e respire normalmente.';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return 'Inspire enquanto a contagem mostra “$inCue” e expire em “$outCue”. Pelo nariz, se for confortável.';
  }

  @override
  String get wellBreathHow =>
      'Inspire enquanto cresce, expire enquanto diminui. Respire pelo nariz, se for confortável.';

  @override
  String get wellTranscript => 'Transcrição';

  @override
  String get wellSleepTimer => 'Timer de sono';

  @override
  String get wellSleepTimerOff => 'Desativado · tocar até o fim';

  @override
  String wellPauseAfter(int minutes) {
    return 'Pausar depois de $minutes min';
  }

  @override
  String get wellCloseSession => 'Fechar sessão';

  @override
  String get wellCaptionsOn => 'Legendas ativadas';

  @override
  String get wellCaptionsOff => 'Legendas desativadas';

  @override
  String get wellClosePlayer => 'Fechar player';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Timer de sono, $minutes minutos',
      one: 'Timer de sono, 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String wellPoseOf(int current, int total) {
    return 'Postura $current de $total';
  }

  @override
  String wellStageOf(int current, int total) {
    return 'Etapa $current de $total';
  }

  @override
  String wellSeated(String line) {
    return 'Na cadeira: $line';
  }

  @override
  String get wellBack10 => 'Voltar 10 segundos';

  @override
  String get wellForward10 => 'Avançar 10 segundos';

  @override
  String get wellStandingVersion => 'Versão de pé';

  @override
  String get wellChairVersion => 'Versão na cadeira';

  @override
  String get wellNextPose => 'Próxima postura';

  @override
  String get wellBackgroundSound => 'Som de fundo';

  @override
  String get wellBackgroundSoundOn => 'Som de fundo ativado';

  @override
  String get wellBackgroundSoundOff => 'Som de fundo desativado';

  @override
  String wellPlaybackSpeed(String speed) {
    return 'Velocidade de reprodução $speed';
  }

  @override
  String get wellSafetyWhenStop => 'Segurança: quando parar';

  @override
  String get wellPainDizziness => 'Dor, tontura ou angústia?';

  @override
  String get wellStopAnyTime => 'Pare a qualquer momento';

  @override
  String get wellHideTranscript => 'Ocultar transcrição';

  @override
  String wellVideoSemantic(String title) {
    return 'Vídeo: $title';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return 'Vídeo: $title, versão na cadeira';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time, $title. $line';
  }

  @override
  String get wellRestWell => 'Descanse bem';

  @override
  String get wellNicelyDone => 'Muito bem';

  @override
  String get wellAnyPracticeCounts => 'Qualquer prática conta.';

  @override
  String get wellEverythingToday => 'Isso é tudo por hoje.';

  @override
  String wellProgressToday(String done, String total) {
    return 'Você fez $done de $total hoje.';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'zero',
      '1': 'uma',
      '2': 'duas',
      '3': 'três',
      '4': 'quatro',
      '5': 'cinco',
      '6': 'seis',
      '7': 'sete',
      '8': 'oito',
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
    return '$title · $minutes min. $progress Nada mais para fazer esta noite.';
  }

  @override
  String get wellStoppingFine => 'Parar sempre é uma opção';

  @override
  String wellPractisedFor(int minutes) {
    return 'Você praticou por $minutes min. Isso também conta, se você quiser.';
  }

  @override
  String get wellListeningIsPractice =>
      'Escutar o que você precisa faz parte da prática.';

  @override
  String get wellCountItToday => 'Contar para hoje';

  @override
  String get wellBackToToday => 'Voltar para hoje';

  @override
  String get wellTalkWithCompanion => 'Conversar sobre isso com a companhia';

  @override
  String get wellFeedbackPrompt =>
      'Sua resposta ajuda a definir o que vamos sugerir a seguir.';

  @override
  String get wellFeedbackHelpfulReply =>
      'Obrigado. Vamos sugerir mais coisas assim.';

  @override
  String get wellFeedbackNotHelpfulReply =>
      'Obrigado por contar. Vamos sugerir isso com menos frequência e tentar algo diferente.';

  @override
  String get wellFeedbackUncomfortableReply =>
      'Obrigado por nos contar. Vamos parar de sugerir esta. Você nunca precisa forçar diante do desconforto.';

  @override
  String get wellGentlerOption => 'Uma opção mais suave';

  @override
  String get wellHowDidThatFeel => 'Como foi?';

  @override
  String get wellFeedbackNotSaved =>
      'Sua resposta não foi salva. Tente de novo daqui a pouco.';

  @override
  String get wellWorseReply =>
      'Sentimos muito que isso tenha deixado as coisas mais difíceis. Não vamos sugerir de novo. Se a sensação continuar, conversar com alguém pode ajudar.';

  @override
  String get wellTalkItThrough => 'Conversar sobre isso';

  @override
  String get wellTalkItThroughSub =>
      'Companhia de IA · não é profissional de saúde';

  @override
  String get wellFindProfessional => 'Encontrar um profissional';

  @override
  String get wellFindProfessionalSub =>
      'Conselheiros e psicólogos com horários esta semana';

  @override
  String get wellNeedHelpNow => 'Precisa de ajuda agora?';

  @override
  String get wellNeedHelpNowSub => 'Apoio gratuito e imediato, a qualquer hora';

  @override
  String get wellMettafyDisclaimer =>
      'O Mettafy apoia o bem-estar. Ele não faz diagnósticos nem tratamentos.';

  @override
  String get wellFeelNow => 'Como você se sente agora?';

  @override
  String wellFeelBefore(String mood) {
    return 'Antes, você disse: $mood.';
  }

  @override
  String wellFeelUp(String before, String after) {
    return 'De $before para $after.';
  }

  @override
  String get wellFeelUpBody =>
      'Alguns minutos fizeram diferença hoje. Isso é seu.';

  @override
  String get wellFeelSame =>
      'Seu humor ficou estável. Reservar esse tempo conta, seja qual for o sentimento.';

  @override
  String get wellFeelLow =>
      'Obrigado pela sinceridade. Alguns dias são pesados, e você não precisa carregar isso sem apoio.';

  @override
  String get wellFeelThanks =>
      'Obrigado. Isso ajuda o Mettafy a aprender o que funciona para você.';

  @override
  String get wellNewStar => 'Uma nova estrela no seu céu';
}
